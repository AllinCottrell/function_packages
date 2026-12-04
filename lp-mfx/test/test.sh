#!/bin/sh

cat /dev/null > diffs

for f in *.inp ; do
  echo "$f"
  if ! gretlcli -b $f > newout/${f%.inp}.out ; then
    echo "Failed"
  fi
  if [ -f orig/${f%.inp}.ok ] ; then
    echo "## $f ##" >> diffs
    diff -bB orig/${f%.inp}.ok newout/${f%.inp}.out >> diffs
  fi
done


