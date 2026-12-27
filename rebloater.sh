#!/system/bin/sh
ui_print " - Checking currently installed packages for user 0..."
ACTIVE_PACKAGES=$(pm list packages --user 0 2>/dev/null | sed 's/package://g' | tr -d '\r')


RESTORED_COUNT=0

for PKG in \
    com.samsung.android.wifi.resources \
    com.monotype.android.font.RivieraRegular \
    com.google.android.providers.media.module \
    com.sec.android.gallery3d \
    com.samsung.android.widget.pictureframe \
    com.google.android.overlay.modules.permissioncontroller.forframework \
    com.sec.automation \
    com.mediatek.MtkSettingsResOverlay \
    com.samsung.android.providers.trash \
    com.samsung.android.wifi.decrease.scan.interval.resources \
    com.android.calllogbackup \
    com.google.android.overlay.modules.cellbroadcastreceiver \
    com.monotype.android.font.ChamberiSuperDisplayBold \
    com.android.dreams.phototable \
    com.sec.android.app.camerasaver \
    com.samsung.internal.systemui.navbar.sec_gestural_no_hint \
    com.android.dreams.basic \
    com.sec.android.app.GeminiOverlaySecSetupWizard \
    com.android.companiondevicemanager \
    com.android.cts.priv.ctsshim \
    com.samsung.android.lool \
    com.android.mms.service \
    com.google.android.cellbroadcastreceiver \
    com.android.providers.downloads \
    com.sec.android.app.parser \
    com.android.bluetoothmidiservice \
    com.google.android.photopicker \
    com.google.android.captiveportallogin \
    com.google.android.networkstack \
    com.monotype.android.font.GeistMonoRegular \
    com.android.keychain \
    com.samsung.SMT.lang_es_us_f00 \
    com.mediatek.networkstack.tethering.googleoverlay \
    com.android.virtualmachine.res \
    com.android.shell \
    com.android.inputdevices \
    com.google.android.appsearch.apk \
    com.samsung.android.incallui \
    com.android.bookmarkprovider \
    com.mediatek.FrameworkResOverlayExt \
    com.samsung.android.wifi.softapwpathree.resources \
    com.sec.sve \
    com.samsung.android.app.contacts \
    com.google.android.permissioncontroller \
    com.android.sharedstoragebackup \
    com.mediatek.SettingsProviderResOverlay \
    com.samsung.SMT.lang_en_gb_f00 \
    com.android.providers.media \
    com.sec.android.sdhms \
    com.mediatek.networkstack.tethering.overlay \
    com.android.providers.calendar \
    com.pixel.screensaver.charge \
    com.google.assistant.hubui \
    com.android.providers.blockednumber \
    com.google.android.documentsui \
    com.google.android.overlay.modules.documentsui \
    com.sec.android.app.RilPhoneNumberService \
    com.android.proxyhandler \
    com.samsung.app.newtrim \
    com.android.managedprovisioning \
    com.samsung.SMT.lang_ru_ru_f00 \
    com.samsung.android.intellivoiceservice \
    com.sec.android.app.launcher \
    com.samsung.android.biometrics.app.setting \
    com.samsung.crane \
    com.android.carrierdefaultapp \
    dedeadend.killmyapps \
    com.android.backupconfirm \
    com.samsung.android.ConnectivityUxOverlay \
    com.android.mtp \
    com.google.android.gsf \
    com.sec.android.app.personalization \
    com.android.internal.display.cutout.emulation.double \
    com.mediatek.frameworkresoverlay \
    com.samsung.android.displayassistant \
    com.samsung.android.providers.contacts \
    com.samsung.SMT.lang_es_es_f00 \
    com.monotype.android.font.BodoniModa \
    com.google.android.health.connect.backuprestore \
    com.google.android.syncadapters.calendar \
    com.samsung.android.cidmanager \
    com.google.android.overlay.modules.cellbroadcastservice \
    com.android.systemui \
    com.android.wallpapercropper \
    com.samsung.accessibility \
    com.monotype.android.font.BadeenDisplayRegular \
    com.samsung.android.app.parentalcare \
    com.google.android.overlay.gmsconfig.geotz \
    com.monotype.android.font.oppobigsansshortnocolon \
    com.android.internal.systemui.navbar.gestural \
    com.samsung.android.mtp \
    com.android.settings.intelligence \
    com.android.devicediagnostics \
    com.monotype.android.font.samsungone \
    com.samsung.android.video \
    com.samsung.android.audiomirroring \
    com.wsomacp \
    com.samsung.internal.systemui.navbar.sec_gestural \
    com.samsung.SMT.lang_de_de_f00 \
    com.samsung.android.incall.contentprovider \
    com.samsung.SMT.lang_en_us_l03 \
    com.google.android.webview \
    com.google.android.sdksandbox \
    com.monotype.android.font.CreatoDisplayRegular \
    com.android.wallpaperbackup \
    com.google.android.cellbroadcastservice \
    com.samsung.android.app.soundpicker \
    com.android.internal.systemui.navbar.threebutton \
    com.android.egg \
    com.samsung.android.wifi.softap.resources \
    com.android.localtransport \
    com.samsung.SMT \
    android \
    com.samsung.cmh \
    com.samsung.android.visual.cloudcore \
    com.samsung.android.networkstack \
    com.mediatek.cellbroadcastuiresoverlay \
    com.samsung.SMT.lang_hi_in_f00 \
    com.google.android.overlay.modules.modulemetadata.forframework \
    com.samsung.android.callbgprovider \
    com.samsung.android.aware.service \
    com.samsung.android.container \
    com.samsung.android.bluelightfilter \
    com.samsung.android.wcmurlsnetworkstack \
    com.monotype.android.font.NType \
    com.google.android.packageinstaller \
    com.android.pacprocessor \
    com.samsung.SMT.lang_vi_vn_f00 \
    com.samsung.android.app.clockpack \
    com.google.android.safetycenter.resources \
    com.google.android.overlay.gmsconfig.searchselector \
    com.android.internal.display.cutout.emulation.hole \
    com.samsung.android.callassistant \
    com.android.settings \
    com.android.bips \
    com.google.android.partnersetup \
    com.android.internal.display.cutout.emulation.tall \
    com.google.android.networkstack.tethering \
    com.mediatek.systemuiresoverlay \
    com.mediatek.networkstack.gooverlay \
    com.samsung.android.app.telephonyui \
    com.sec.android.emergencylauncher \
    com.samsung.android.scs \
    com.google.android.apps.carrier.carrierwifi \
    com.google.android.ext.shared \
    com.samsung.android.setting.multisound \
    com.samsung.android.networkstack.tethering.overlay \
    com.samsung.android.wifi.h2e.resources \
    com.monotype.android.font.DMSerifDisplay \
    com.sec.unifiedwfc \
    com.sec.android.app.myfiles \
    com.samsung.android.wifi.resources.jdm \
    com.sec.android.provider.badge \
    com.samsung.android.app.dressroom \
    android.auto_generated_rro_product__ \
    com.android.internal.systemui.navbar.transparent \
    com.sec.android.app.camera \
    com.samsung.android.honeyboard \
    mobi.omegacentauri.red_pro \
    com.android.providers.downloads.ui \
    com.android.ons \
    com.google.android.networkstack.tethering.overlay \
    com.samsung.SMT.lang_fr_fr_f00 \
    com.samsung.android.wallpaper.res \
    com.android.intentresolver \
    com.android.certinstaller \
    com.samsung.android.secsoundpicker \
    com.mediatek.datachannel.service \
    com.sec.mhs.smarttethering \
    com.android.wifi.resources \
    com.android.wifi.dialog \
    com.sec.android.app.safetyassurance \
    com.monotype.android.font.CookieRunBold \
    com.mediatek.networkstack.overlay \
    com.monotype.android.font.oppobigsansshort \
    com.android.simappdialog \
    com.android.providers.telephony \
    com.android.wallpaper.livepicker \
    com.samsung.android.dynamiclock \
    com.samsung.SMT.lang_pl_pl_f00 \
    com.monotype.android.font.roboto \
    com.android.internal.display.cutout.emulation.waterfall \
    com.samsung.android.privacydashboard \
    com.android.providers.settings \
    com.android.phone \
    com.google.android.overlay.modules.ext.services \
    com.android.traceur \
    com.samsung.android.app.routines \
    com.samsung.android.wifi.increase.scan.interval.resources \
    com.samsung.android.dialer \
    com.google.android.apps.messaging \
    com.samsung.SMT.lang_th_th_f00 \
    com.monotype.android.font.foundation\
    com.mediatek.networkstack.nongooverlay\
    com.android.location.fused\
    com.android.vpndialogs\
    com.android.uwb.resources\
    com.mediatek.op07.wfo\
    com.google.android.overlay.gmsconfig.photos\
    com.google.android.tts\
    com.monotype.android.font.NDot\
    com.google.android.modulemetadata\
    com.android.htmlviewer\
    com.mediatek.entitlement.o2\
    com.android.vending\
    com.google.android.ext.services\
    com.samsung.android.themecenter\
    com.google.android.configupdater\
    com.samsung.SMT.lang_it_it_f00\
    com.samsung.android.forest\
    com.google.android.apps.turbo\
    com.samsung.android.messaging\
    com.monotype.android.font.CreatoDisplayBold\
    com.samsung.android.wifi.p2paware.resources\
    com.sec.usbsettings\
    com.android.providers.userdictionary\
    com.google.android.overlay.gmsconfig.common\
    com.android.cts.ctsshim\
    com.android.bluetooth\
    com.android.internal.display.cutout.emulation.corner\
    com.google.android.gms\
    com.android.storagemanager\
    com.samsung.android.settingshelper\
    com.samsung.internal.systemui.navbar.gestural_no_hint\
    com.monotype.android.font.XiaomiNeuRounded\
    com.android.printspooler\
    com.mediatek.MtkTelephonyServiceResOverlay\
    com.sec.android.app.qsfastpairoverlay\
    com.samsung.android.app.smartcapture\
    com.samsung.android.ConnectivityOverlay\
    com.samsung.android.mdecservice\
    com.android.dynsystem\
    com.samsung.android.providers.media\
    com.android.hotspot2.osulogin\
    com.samsung.android.kgclient\
    com.google.android.connectivity.resources\
    com.sec.android.mimage.photoretouching\
    com.google.android.youtube\
    com.android.externalstorage\
    com.android.server.telecom
do
    if ! echo "$ACTIVE_PACKAGES" | grep -qx "$PKG"; then
        ui_print "Missing: $PKG -> Reinstalling..."
        cmd package install-existing "$PKG"
        RESTORED_COUNT=$((RESTORED_COUNT + 1))
    fi
done

ui_print ""
ui_print "Finished! Attempted to restore $RESTORED_COUNT package(s)."

