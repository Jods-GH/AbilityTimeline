"""Edition routing; WCL catalogs, captures and addon loaders never cross editions."""
EDITIONS = {
    'Retail': {'host': 'www.warcraftlogs.com', 'gameVersion': 1},
    'Forever': {'host': 'forever.warcraftlogs.com'},
    'Mists': {'host': 'classic.warcraftlogs.com', 'expansion': 'Mists of Pandaria'},
    'Wrath': {'host': 'classic.warcraftlogs.com', 'expansion': 'Wrath of the Lich King', 'gameVersion': 4},
    'TBC': {'host': 'classic.warcraftlogs.com', 'expansion': 'The Burning Crusade', 'gameVersion': 3},
    'Vanilla': {'host': 'vanilla.warcraftlogs.com', 'gameVersion': 2},
}


def report_matches(report, target):
    edition = target['edition']
    settings = EDITIONS[edition]
    version = report['masterData']['gameVersion']
    return (type(version) is int and version > 0
            and ('gameVersion' not in settings or version == settings['gameVersion'])
            # A Retail report's zone is its main zone; mixed raid/dungeon logs still hold
            # verified kills, since fights are checked by encounter and difficulty.
            and (edition == 'Retail' or report['zone']['id'] == target['zoneID']))
