#!/system/bin/sh
SKIPMOUNT=false
PROPFILE=false
POSTFSDATA=true
LATESTARTSERVICE=true
CLEANSERVICE=true
DEBUG=false

REPLACE=""

print_modname() {
  ui_print "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  ui_print ""
  ui_print " Powered by STRATOSPHERE"
  ui_print ""
  ui_print " ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  sleep 1.5
  ui_print ""
  ui_print "▌UNIVERSAL ▌"
  ui_print ""
  sleep 1
  ui_print "▌VERSION ▰ v1.0"
  ui_print "▌CODENAME ▰ AZURE"
  ui_print "▌DEVICE INFORMATIONS..:"
  sleep 2
  ui_print "▌MODEL ▰ $(getprop ro.build.product)"
  ui_print "▌DEVICE ▰ $(getprop ro.product.model)"
  ui_print "▌BRAND ▰ $(getprop ro.product.system.manufacturer)"
  ui_print "▌PROCESSOR ▰ $(getprop ro.product.board)"
  ui_print "▌CPU ▰ $(getprop ro.hardware)"
  ui_print "▌ANDROID VERSION ▰ $(getprop ro.build.version.release)"
  ui_print "▌KERNEL ▰ $(uname -r)"
  ui_print "▌RAM ▰ $(free | grep Mem |  awk '{print $2}')"
  sleep 2
  ui_print ""
  ui_print "▌Join Android Root Modules Community"
  ui_print "▌On Telegram For More!!"
  ui_print ""
  ui_print " ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  ui_print ""
  sleep 1.5
  ui_print "▌STRP x AZURE Magisk Module"
  ui_print ""
  ui_print " ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  sleep 2
  ui_print ""
  ui_print "║"
  ui_print "╠▌Checking device architecture..."
  sleep 2
  ui_print "║"
  ui_print "╠▌Device Architecture ▰ $(getprop ro.product.cpu.abi)"
  sleep 1
  ui_print "║"
  ui_print "╠▌Extracting and moving files for ▰ $(getprop ro.product.cpu.abi)"
  [[ "$IS64BIT" == "true" ]] && tar -xf "$MODPATH/azure64.tar.xz" -C "$MODPATH" || tar -xf "$MODPATH/azure32.tar.xz" -C "$MODPATH"
  sleep 2.5
  ui_print "║"
  ui_print "╚══⇒ Done! Installation successful."
  ui_print ""
  ui_print " ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  sleep 2
  ui_print ""
  ui_print "▌This Module is UNIVERSAL for All Devices"
  ui_print ""
  ui_print " ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  ui_print ""
  sleep 2
  ui_print "▌Disclaimer: Use at your own risk."
  ui_print ""
  ui_print " ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  sleep 1
}

on_install() {
  ui_print ""
  ui_print "▌Installing STRP x AZURE Module..."
  ui_print ""
  ui_print "▌Ready to enhance your display!"
  ui_print "▌Optimize colors for a better visual experience."
  ui_print " "
  sleep 2
  ui_print ""
  ui_print "▌Installing STRATOSPHERE TOAST App..."
  ui_print "(Necessary for The Menu!)"
  pm install $MODPATH/StratosphereToast.apk
    ui_print ""
  ui_print "▌Installation Complete ▌"
  ui_print ""
  ui_print ""
  ui_print "▌Choose the Preset you deserve!"
  ui_print ""
  sleep 2
  ui_print "▌Open up the Menu with Termux:"
  ui_print ""
  ui_print "▌▰ su -c AZURE"
  ui_print ""
  ui_print ""
  sleep 2
  rm -rf $MODPATH/azure32.tar.xz
  rm -rf $MODPATH/azure64.tar.xz
}

set_permissions() {
  set_perm_recursive $MODPATH 0 0 0755 0644
  set_perm_recursive $MODPATH/system/bin 0 0 0755 0755
}

SKIPUNZIP=0
unzip -qjo "$ZIPFILE" 'common/functions.sh' -d $TMPDIR >&2
. $TMPDIR/functions.sh