#Clean up  log files
[ -f "/data/local/tmp/A06-EF.log" ] && rm -f "/data/local/tmp/A06-EF.log"
[ -f "/data/local/tmp/.tweaks_applied" ] && rm -f "/data/local/tmp/.tweaks_applied"

#mmt framework [do not tamper]
if [ -f $INFO ]; then
  while read LINE; do
    if [ "$(echo -n $LINE | tail -c 1)" == "~" ]; then
      continue
    elif [ -f "$LINE~" ]; then
      mv -f $LINE~ $LINE
    else
      rm -f $LINE
      while true; do
        LINE=$(dirname $LINE)
        [ "$(ls -A $LINE 2>/dev/null)" ] && break 1 || rm -rf $LINE
      done
    fi
  done < $INFO
  rm -f $INFO
fi