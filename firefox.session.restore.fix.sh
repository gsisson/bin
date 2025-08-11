#!/usr/bin/env bash

cd '/Users/gsisson/Library/Application Support/Firefox/Profiles/og46vxny.default-release'
if [ -f sessionstore.jsonlz4 ]; then
  echo 'sessionstore.jsonlz4 already exists, so you should be able to restore the session'
  exit 1
fi
cd '/Users/gsisson/Library/Application Support/Firefox/Profiles/og46vxny.default-release/sessionstore-backups'
if [ ! -f previous.jsonlz4 ]; then
  echo 'previous.jsonlz4 DNE! ... not sure how to restore the session!'
  exit 1
fi
 
echo "To restore the session from backup:"
echo
echo "1) DO NOT EXIT FIREFOX YET IF IT IS CURRENTLY RUNNING"
echo
echo "2) run the following"
echo '   cd "/Users/gsisson/Library/Application Support/Firefox/Profiles/og46vxny.default-release/sessionstore-backups"'
echo '   cp -rp ../sessionstore-backups ../sessionstore-backups_$(date +%Y-%m-%d_%H.%M.%S)'
echo
echo "3) now you can exit firefox"
echo
echo "4) then run the following"
echo '   cp -p previous.jsonlz4 ../sessionstore.jsonlz4'
echo
echo "5) now you care restart firefox and try hamburger->history->restore-session"
echo
echo "6) if that doesn't work, you can try to restore the backup session from the"
echo "   the last time that firefox updated itself to a new version:"
echo 
echo "6.1) here are the 'upgrade' files:"
ls -l upgrade*
echo
echo "6.2) so try this:"
echo "     cp `ls -t upgrade.jsonlz4-* | head -1` ../sessionstore.jsonlz4"
echo
