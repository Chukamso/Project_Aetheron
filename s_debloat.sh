#!/system/bin/sh
LOG="/data/local/tmp/A06-EF.log"
#s_deBLOATER
echo "S_DEBLOATER" >> "$LOG"
echo "" >> "$LOG"

REM=0
UNINSTALLED_PACKAGES=""

for package in \
  com.samsung.android.sm.devicesecurity \
  com.samsung.android.mdecservice \
  com.wsomacp \
  com.samsung.android.da.daagent \
  com.samsung.android.themestore \
  com.samsung.android.app.routines \
  com.osp.app.signin \
  com.sec.android.app.billing \
  com.samsung.android.scloud \
  com.samsung.android.scpm
  
do
  case " $UNINSTALLED_PACKAGES " in *" $package "*) continue ;; esac
  UNINSTALLED_PACKAGES="$UNINSTALLED_PACKAGES $package"
  pm uninstall --user 0 "$package" >/dev/null 2>&1 && REM=$((REM+1))
done
echo "Packages removed: $REM" >> "$LOG"
