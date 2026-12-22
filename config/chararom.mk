# Additional props
PRODUCT_PRODUCT_PROPERTIES += \
    dalvik.vm.debug.alloc=0 \
    ro.url.legal=http://www.google.com/intl/%s/mobile/android/basic/phone-legal.html \
    ro.url.legal.android_privacy=http://www.google.com/intl/%s/mobile/android/basic/privacy.html \
    ro.error.receiver.system.apps=com.google.android.gms \
    ro.setupwizard.enterprise_mode=1 \
    ro.atrace.core.services=com.google.android.gms,com.google.android.gms.ui,com.google.android.gms.persistent \
    ro.setupwizard.rotation_locked=true \
    ro.com.google.ime.theme_id=5 \
    ro.opa.eligible_device=true \
    ro.com.android.wifi-watchlist=GoogleGuest \
    ro.setupwizard.network_required=false \
    ro.setupwizard.gservices_delay=-1 \
    ro.setupwizard.mode=OPTIONAL \
    setupwizard.feature.predeferred_enabled=false \
    drm.service.enabled=true \
    persist.sys.dun.override=0 \
    persist.sys.activity_anim_perf_override=true

ifneq ($(TARGET_BUILD_VARIANT),user)
PRODUCT_SYSTEM_PROPERTIES += \
    persist.sys.disable_rescue=true \
    ro.ota.allow_downgrade=true
endif

# Disable touch video heatmap to reduce latency, motion jitter, and CPU usage
# on supported devices with Deep Press input classifier HALs and models
PRODUCT_PRODUCT_PROPERTIES += \
    ro.input.video_enabled=false

# Default notification/alarm sounds
PRODUCT_PRODUCT_PROPERTIES += \
    ro.config.alarm_alert=Krypton.ogg \
    ro.config.ringtone=Champagne_Edition.ogg

# Blur is opt-in. Set TARGET_CAN_USE_BLUR := true before inheriting the
# common CharaROM product configuration. Legacy blur flags do not opt in.
ifeq ($(TARGET_CAN_USE_BLUR),true)
PRODUCT_PRODUCT_PROPERTIES += ro.surface_flinger.supports_background_blur=1
else
PRODUCT_PRODUCT_PROPERTIES += ro.surface_flinger.supports_background_blur=0
endif

# Fingerprint navigation controls are strictly device opt-in.
ifeq ($(TARGET_SUPPORTS_FP_NAV_TOGGLE),true)
PRODUCT_VENDOR_PROPERTIES += ro.vendor.fingerprint.navigation_toggle=true
else
PRODUCT_VENDOR_PROPERTIES += ro.vendor.fingerprint.navigation_toggle=false
endif

# Cloned app exemption
PRODUCT_COPY_FILES += \
    vendor/lineage/prebuilt/common/etc/sysconfig/preinstalled-packages-platform-crdroid-product.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/preinstalled-packages-platform-crdroid-product.xml

# PackageGuard privapp permissions
PRODUCT_COPY_FILES += \
    vendor/lineage/prebuilt/common/etc/permissions/privapp-permissions-packageguard.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-packageguard.xml

# Enable Material Design 3 Expressive
PRODUCT_PRODUCT_PROPERTIES += is_expressive_design_enabled=true

# Enable dex2oat64 to do dexopt
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    dalvik.vm.dex2oat64.enabled=true

# Extra packages
PRODUCT_PACKAGES += \
    BatteryStatsViewer \
    GameSpace \
    LMOFreeform \
    OmniJaws \
    OmniStyle \
    Sandbox \
    ThemeStore \
    CaptiveServerOverlay \
    F-DroidPrivilegedExtension \
    EmergencyButton \
    TriggerResponse \
    FontSanitizer \
    # PackageGuard \ # Not yet ready

# F-Droid XML
PRODUCT_PACKAGES += \
    additional_repos.xml-fdroid \
    additional_repos.json-fdroid

# DeviceAsWebcam
ifeq ($(TARGET_BUILD_DEVICE_AS_WEBCAM), true)
PRODUCT_PACKAGES += \
    DeviceAsWebcam

PRODUCT_VENDOR_PROPERTIES += \
    ro.usb.uvc.enabled=true
endif

# Maintainer prop
PRODUCT_PRODUCT_PROPERTIES += \
    ro.chara.maintainer="$(CHARA_MAINTAINER)"

# Use a generic profile based boot image by default
PRODUCT_USE_PROFILE_FOR_BOOT_IMAGE := true
PRODUCT_COPY_FILES += \
    art/build/boot/preloaded-classes:$(TARGET_COPY_OUT_SYSTEM)/etc/preloaded-classes
PRODUCT_DEX_PREOPT_BOOT_IMAGE_PROFILE_LOCATION := \
    art/build/boot/boot-image-profile.txt

PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/etc/preloaded-classes
