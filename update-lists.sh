#!/bin/sh
# Downloads the public lists of who owns which domain and of trackers in apps,
# and keeps of them only what Guardian needs, in lists/. Run it by hand
# and commit the result: ./update-lists.sh
set -eu
cd "$(dirname "$0")"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
get() { curl -fsSL --max-time 120 -o "$TMP/$1" "$2"; }
get map.json https://raw.githubusercontent.com/duckduckgo/tracker-radar/main/build-data/generated/domain_map.json
get android.json https://raw.githubusercontent.com/duckduckgo/tracker-blocklists/main/app/android-tds.json
python3 -I - "$TMP" lists <<'PY'
import datetime, json, re, sys

source, target = sys.argv[1:]
domains = json.load(open(f'{source}/map.json'))
android = json.load(open(f'{source}/android.json'))
name = {}  # of a company, as people know it
owned = {}
clean = lambda s: re.sub(r'\s+', ' ', s).strip()
for domain, who in domains.items():
    name[who['entityName']] = clean(who.get('displayName') or who['entityName'])
    owned.setdefault(name[who['entityName']], []).append(domain)
trackers = {}
for domain, t in android['trackers'].items():
    name.setdefault(t['owner']['name'], clean(t['owner']['displayName']))
    # Apps break without the others, and many are not there to track.
    if t['default'] == 'block':
        trackers[domain] = clean(t['owner']['displayName'])

def write(file, rows):
    with open(f'{target}/{file}', 'w') as f:
        f.writelines('\t'.join(r) + '\n' for r in sorted(rows))

write('owners.tsv', [(company, ' '.join(sorted(d))) for company, d in owned.items()])
write('trackers.tsv', trackers.items())
write('packages.tsv', [(p, name.get(o, clean(o))) for p, o in android['packageNames'].items()])
made = datetime.date.fromtimestamp(int(android['version']) / 1000)
print(f'{len(domains)} domains, {len(trackers)} trackers (of {made}), {len(android["packageNames"])} apps')
PY
