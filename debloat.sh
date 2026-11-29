#!/system/bin/sh
LOG="/data/local/tmp/A06-EF.log"

#deBLOATER
echo "DEBLOATER" >> "$LOG"
echo "" >> "$LOG"

REM=0
UNINSTALLED_PACKAGES=""

for package in \
  com.sec.android.RilServiceModeApp \
  com.samsung.oda.service \
  com.sec.android.iaft \
  com.samsung.android.app.telephonyui.esimclient \
  com.samsung.android.dsms \
  com.samsung.android.mcfds \
  com.samsung.android.knox.kpecore \
  com.facebook.appmanager \
  com.android.credentialmanager \
  com.google.android.printservice.recommendation \
  com.google.android.overlay.gmsconfig.asi \
  com.samsung.android.accessibility.talkback \
  com.google.android.ondevicepersonalization.services \
  com.google.android.overlay.modules.healthfitness.forframework \
  com.osp.app.signin \
  com.samsung.android.knox.attestation \
  com.knox.vpn.proxyhandler \
  com.samsung.android.smartcallprovider \
  com.sec.bcservice \
  com.google.android.overlay.modules.permissioncontroller \
  com.google.android.gms.location.history \
  com.sec.android.app.setupwizardlegalprovider \
  com.google.android.gm \
  com.aura.oobe.samsung.gl \
  com.samsung.android.mdm \
  com.google.android.apps.tachyon \
  com.hiya.star \
  com.android.phone.auto_generated_characteristics_rro \
  com.android.theme.font.notoserifsource \
  com.samsung.android.bbc.bbcagent \
  com.samsung.android.shortcutbackupservice \
  com.samsung.android.mcfserver \
  com.samsung.android.app.parentalcare \
  com.sec.android.app.factorykeystring \
  com.sec.android.app.bluetoothagent \
  com.samsung.android.app.watchmanagerstub \
  com.google.android.federatedcompute \
  com.sec.modem.settings \
  com.sec.android.easyMover.Agent \
  com.samsung.android.dbsc \
  com.sec.epdg \
  com.mediatek.mdmconfig \
  com.android.se \
  com.sec.location.nfwlocationprivacy \
  com.android.stk \
  com.google.android.projection.gearhead \
  com.sec.android.easyonehand \
  com.google.android.feedback \
  com.samsung.android.sm.devicesecurity \
  com.samsung.safetyinformation \
  com.google.android.healthconnect.controller \
  com.sec.android.app.camera.sticker \
  com.samsung.sec.android.application.csc \
  com.google.android.setupwizard \
  com.sec.app.RilErrorNotifier \
  com.sec.phone \
  com.samsung.android.location \
  com.samsung.android.app.routines \
  com.samsung.ims.smk \
  com.samsung.android.knox.sandbox \
  com.google.android.googlequicksearchbox \
  com.samsung.android.knox.containercore \
  com.samsung.android.forest \
  com.google.android.gms.supervision \
  com.google.android.server.deviceconfig.resources \
  com.sec.android.app.soundalive \
  com.samsung.android.securefolder \
  com.samsung.android.smartcallprovider \
  com.google.android.overlay.modules.permissioncontroller \
  com.samsung.android.knox.sandbox \
  com.sec.android.easyMover \
  com.facebook.system \
  com.google.mainline.telemetry \
  com.sec.android.app.billing \
  com.android.providers.telephony.auto_generated_characteristics_rro \
  com.samsung.android.mdx.kit \
  com.samsung.android.da.daagent \
  com.android.companiondevicemanager.auto_generated_characteristics_rro \
  com.sec.imslogger \
  com.sec.android.app.servicemodeapp \
  com.wssyncmldm \
  com.sec.android.app.samsungapps \
  com.sec.android.diagmonagent \
  com.sec.android.autodoodle.service \
  com.samsung.android.app.sharelive \
  com.google.android.adservices.api \
  com.samsung.android.themestore \
  com.val.hardware \
  com.google.android.onetimeinitializer \
  com.samsung.android.sdk.handwriting \
  com.samsung.android.networkdiagnostic \
  com.samsung.advp.imssettings \
  com.samsung.crane \
  com.samsung.sait.sohservice \
  com.samsung.knox.securefolder \
  com.sec.epdgtestapp \
  com.android.stk2 \
  com.samsung.android.scloud \
  com.microsoft.skydrive \
  com.samsung.android.beaconmanager \
  com.android.role.notes.enabled \
  com.silead.fingerprint \
  com.samsung.android.appseparation \
  com.google.mainline.adservices \
  com.monotype.android.font.samsungone \
  com.wsomacp \
  com.samsung.android.app.omcagent \
  com.samsung.android.knox.app.networkfilter \
  com.sec.android.app.volumemonitorprovider \
  com.android.rkpdapp \
  com.samsung.android.privateaccesstokens \
  com.samsung.android.knox.er \
  com.sec.android.CcInfo \
  com.sec.enterprise.knox.cloudmdm.smdms \
  com.samsung.android.knox.zt.framework \
  com.android.cameraextensions \
  com.sec.android.app.SecSetupWizard \
  com.android.carrierconfig \
  com.android.chrome \
  com.samsung.android.rampart \
  com.facebook.services \
  com.google.android.apps.maps \
  com.sec.android.app.ve.vebgm \
  com.samsung.android.knox.kfbp \
  com.google.android.as \
  com.samsung.android.samsungpositioning \
  com.samsung.android.server.wifi.mobilewips \
  com.samsung.android.smartswitchassistant \
  com.samsung.android.dqagent \
  com.samsung.android.fmm \
  com.samsung.aasaservice \
  com.google.android.apps.restore \
  com.sec.android.app.chromecustomizations \
  com.samsung.android.easysetup \
  com.samsung.android.stickercenter \
  com.sec.spp.push \
  com.monotype.android.font.roboto \
  com.google.android.as.oss \
  com.monotype.android.font.foundation \
  com.samsung.android.visualars \
  com.samsung.android.app.updatecenter \
  com.samsung.android.sdm.config \
  com.sec.android.daemonapp \
  com.google.android.overlay.modules.captiveportallogin.forframework \
  com.samsung.android.mapsagent \
  com.samsung.android.mobileservice \
  com.google.android.overlay.gmsconfig.gsa \
  com.samsung.android.knox.knnr \
  com.samsung.android.service.stplatform \
  com.sec.vsim.ericssonnsds.webapp \
  com.android.providers.contactkeys \
  com.samsung.storyservice \
  com.skms.android.agent \
  com.sec.android.soagent \
  com.android.providers.partnerbookmarks \
  com.samsung.android.kidsinstaller \
  com.mediatek.gbaservice \
  com.samsung.android.mdecservice \
  com.samsung.android.rubin.app \
  com.samsung.android.gru \
  com.samsung.android.scpm
do
  [ "$package" = "com.samsung.android.securefolder" ] && continue
  case " $UNINSTALLED_PACKAGES " in
    *" $package "*) continue ;;
  esac
  UNINSTALLED_PACKAGES="$UNINSTALLED_PACKAGES $package"
  pm uninstall --user 0 "$package" >/dev/null 2>&1 && REM=$((REM+1))
done

echo "Packages removed: $REM" >> "$LOG"

# The former debloat list is retained below for reference only and is unreachable.
exit 0