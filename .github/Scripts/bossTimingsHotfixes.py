"""Blizzard hotfix fingerprints, adapted from Mythistone's fetchHotfixes.py.

Source: https://github.com/MythiStone/mythistone.github.io/blob/main/backend_scripts/fetchHotfixes.py
Only encounter/instance notes are retained. No WCL points are used.
"""
import hashlib
import json
import logging
import re
from datetime import datetime, timezone

import requests
from bs4 import BeautifulSoup

SITE = "https://worldofwarcraft.blizzard.com/en-us"
MONTHS = "January February March April May June July August September October November December".split()
DATES = re.compile(r"\b(" + "|".join(MONTHS) + r")\s+(\d{1,2}),?\s+(20\d{2})\b")
log = logging.getLogger('boss-timings')


def name_key(text):
    return re.sub(r"\s+", " ", text.replace("’", "'").strip()).casefold()


def date_value(text):
    match = DATES.search(text)
    if not match:
        return None
    month, day, year = match.groups()
    return int(datetime(int(year), MONTHS.index(month) + 1, int(day), tzinfo=timezone.utc).timestamp())


def discover_article(html, edition='Retail'):
    prefix = 'wow-forever-hotfixes' if edition == 'Forever' else 'hotfixes'
    links = re.findall(r'href="((?:/en-us)?/news/\d+/' + prefix + r'[a-z0-9-]*)"', html, re.I)
    if not links:
        raise ValueError("No Blizzard hotfix article links; keeping existing hotfix state")
    link = max(links, key=lambda value: date_value(value.replace("-", " ")) or 0)
    return "https://worldofwarcraft.blizzard.com" + (link if link.startswith('/en-us/') else '/en-us' + link)


def names_encounter(heading, encounter):
    """Notes shorten boss names (Nythus for Nythus the Dreambound) or use another one, configured as alias."""
    names = [name_key(name) for name in (encounter['name'], encounter['instanceName'], *encounter.get('aliases', []))]
    return any(re.match(re.escape(heading) + r'(?!\w)', name) for name in names)


def parse_notes(html, encounters, edition='Retail'):
    detail = BeautifulSoup(html, "html.parser").find("div", class_="detail")
    if detail is None:
        raise ValueError("Blizzard hotfix markup changed: no article detail")
    by_instance = {}
    for encounter in encounters.values():
        by_instance.setdefault(name_key(encounter['instanceName']), []).append(encounter)
    result, day, found, sections = {}, None, False, {}
    for child in detail.children:
        if getattr(child, 'name', None) != 'p':
            continue
        text = child.get_text(' ', strip=True)
        parsed = date_value(text)
        if parsed and DATES.fullmatch(text.rstrip('.')):
            day = parsed
            sections[text] = []
            continue
        strong = child.find('strong')
        category = name_key(strong.get_text()) if strong else ''
        if day is not None and category:
            sections[list(sections)[-1]].append(category)
        if not (category.startswith('dungeons and raid') or edition == 'Forever' and category in ('dungeons', 'raids')) or day is None:
            continue
        ul = child.find_next_sibling()
        if ul is None or ul.name != 'ul':
            raise ValueError("Blizzard hotfix category has no bullet list")
        found = True
        for li in ul.find_all('li', recursive=False):
            label = li.find('strong')
            if label is None:
                continue
            instance = name_key(label.get_text(' ', strip=True))
            scoped = by_instance.get(instance, [])
            # System-wide dungeon changes can affect every Mythic+ boss.
            if instance in ('mythic+', 'mythic plus', 'mythic keystone dungeons'):
                scoped = list(encounters.values())
            nested = li.find('ul')
            if not scoped or nested is None:
                continue
            for bullet in nested.find_all('li', recursive=False):
                text = bullet.get_text(' ', strip=True)
                # A note can list further bosses below the first one.
                headings = [h for h in (name_key(strong.get_text(' ', strip=True)) for strong in bullet.find_all('strong')) if h]
                named = [e for e in scoped if any(names_encounter(h, e) for h in headings)]
                if not named and headings and headings[0] != 'general' and name_key(text).startswith(headings[0]):
                    log.warning('Hotfix note names no tracked boss and is ignored: %s (%s). If it is one, add it to "aliases" '
                                'of its encounter in bossTimingsConfig.json', bullet.find('strong').get_text(' ', strip=True), label.get_text(' ', strip=True))
                    continue
                # Notes without a name conservatively invalidate the whole instance.
                affected = named or scoped
                for encounter in affected:
                    key = str(encounter['encounterID'])
                    result.setdefault(key, []).append({'date': day, 'text': text})
    if not sections:
        raise ValueError("Blizzard hotfix markup changed: no dated entries in article")
    newest = next(iter(sections))
    log.info('Hotfix article: %d dated entries, newest %s (%s)', len(sections), newest, ', '.join(sections[newest]) or 'no sections')
    if not found:
        # Weekly articles often contain no dungeon changes; that is no hotfix, not markup drift.
        log.info('Hotfix article has no dated dungeon/raid section; no encounter hotfixes announced')
    log.info('Hotfix notes affect %d tracked encounters: %s', len(result), ', '.join(sorted(result)) or 'none')
    return result


def refresh(previous, encounters, edition='Retail'):
    def get(url):
        response = requests.get(url, headers={'User-Agent': 'BetterTimeline-static-collector'}, timeout=30)
        response.raise_for_status()
        return response.text
    article = discover_article(get(SITE + '/news'), edition)
    log.info('Reading %s hotfixes from %s', edition, article)
    notes = parse_notes(get(article), encounters, edition)
    # Retain older notes when Blizzard rotates its living article. Disappearance
    # is not a new hotfix and must not invalidate every collected encounter.
    merged = dict(previous.get('encounters', {}))
    for key, entries in notes.items():
        old = merged.get(key, {})
        newest = max(e['date'] for e in entries)
        if newest < old.get('date', 0):
            continue
        texts = sorted({name_key(e['text']) for e in entries if e['date'] == newest})
        # Neither is a day with fewer notes than before.
        if newest == old.get('date') and set(texts) <= set(old.get('notes', [])):
            continue
        digest = hashlib.sha256(json.dumps([newest, texts], ensure_ascii=False).encode()).hexdigest()
        merged[key] = {'date': newest, 'digest': digest, 'notes': texts, 'source': article}
    return {'encounters': merged, 'source': article}
