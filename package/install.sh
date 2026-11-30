#!/bin/sh
# Deduko KPM install hook. KPM runs it from the unpacked package folder,
# with "upgrade" as $1 when this install is part of an upgrade.

if [ "$1" = "upgrade" ]; then
    echo "Deduko: upgrading"
fi

# The scriptlet makes Deduko appear in the Kindle library.
cp scriptlet/deduko.sh /mnt/us/documents/deduko.sh || exit 1

# Folder for user case packs (USB storage root, not indexed by the Kindle).
mkdir -p /mnt/us/deduko/packs

# Ask the library to scan documents/ again, so the item shows up at once (it
# may otherwise appear late, or not at all if an item with the same name was
# removed from the library before). Not available on every firmware: a
# failure is reported and ignored; restarting the Kindle has the same effect.
if lipc-set-prop com.lab126.scanner doFullScan 1 >/dev/null 2>&1; then
    echo "Deduko: library rescan requested"
else
    echo "Deduko: library rescan not available; restart the Kindle if \"Deduko\" does not appear"
fi

echo "Deduko: installed. Open \"Deduko\" from the library to play."
exit 0
