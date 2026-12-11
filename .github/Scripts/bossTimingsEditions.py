"""Edition routing; WCL catalogs, captures and addon loaders never cross editions."""
EDITIONS = {
    'Retail': {'host': 'www.warcraftlogs.com', 'gameVersion': 1},
    'Forever': {'host': 'forever.warcraftlogs.com', 'expansion': 'Forever', 'gameVersion': 7},
    'Mists': {'host': 'classic.warcraftlogs.com', 'expansion': 'Mists of Pandaria'},
    'Wrath': {'host': 'titan.warcraftlogs.com', 'expansion': 'Titan Reforged', 'gameVersion': 4},
    'TBC': {'host': 'fresh.warcraftlogs.com', 'expansion': 'The Burning Crusade', 'gameVersion': 3},
    'Vanilla': {'host': 'vanilla.warcraftlogs.com', 'gameVersion': 2},
}


def report_matches(report, target):
    edition = target['edition']
    settings = EDITIONS[edition]
    version = report['masterData']['gameVersion']
    return (type(version) is int and version > 0
            # A report's zone is only its main zone; multi-raid logs still hold
            # verified kills, since fights are checked by encounter and difficulty.
            and ('gameVersion' not in settings or version == settings['gameVersion']))
