# Display product definitions
include hardware/qcom/display/config/display-modules.mk

BUILD_DISPLAY_TECHPACK_SOURCE := true
BUILD_DISPLAY_TECHPACK_SOURCE_VARIANT := true
PRODUCT_PACKAGES += $(DISPLAY_MODULES_HARDWARE)

ifneq ($(TARGET_HAS_LOW_RAM),true)
#Clstc library config xml file
ifeq (,$(wildcard $(QCPATH)/display-prebuilts-noship))
    PRODUCT_COPY_FILES += hardware/qcom/display/config/clstc_config_library.xml:$(TARGET_COPY_OUT_VENDOR)/etc/clstc_config_library.xml
endif
endif

#QDCM calibration json file for r66451 panel
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_r66451_amoled_cmd_mode_dsi_visionox_panel_with_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_r66451_amoled_cmd_mode_dsi_visionox_panel_with_DSC.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_r66451_amoled_video_mode_dsi_visionox_panel_with_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_r66451_amoled_video_mode_dsi_visionox_panel_with_DSC.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_r66451_amoled_cmd_mode_dsi_visionox_panel_without_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_r66451_amoled_cmd_mode_dsi_visionox_panel_without_DSC.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_r66451_amoled_video_mode_dsi_visionox_panel_without_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_r66451_amoled_video_mode_dsi_visionox_panel_without_DSC.json

#QDCM calibration json file for Sharp panel
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_Sharp_4k_cmd_mode_dsc_dsi_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_Sharp_4k_cmd_mode_dsc_dsi_panel.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_Sharp_4k_video_mode_dsc_dsi_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_Sharp_4k_video_mode_dsc_dsi_panel.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_Sharp_2k_cmd_mode_qsync_dsi_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_Sharp_2k_cmd_mode_qsync_dsi_panel.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_Sharp_2k_video_mode_qsync_dsi_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_Sharp_2k_video_mode_qsync_dsi_panel.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_Sharp_qhd_cmd_mode_dsi_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_Sharp_qhd_cmd_mode_dsi_panel.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_Sharp_qhd_video_mode_dsi_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_Sharp_qhd_video_mode_dsi_panel.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_sharp_1080p_cmd_mode_dsi_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_sharp_1080p_cmd_mode_dsi_panel.json

#QDCM calibration JSON file for nt36672e LCD video mode single dsi with DSC panel.
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_nt36672e_lcd_video_mode_dsi_novatek_panel_with_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_nt36672e_lcd_video_mode_dsi_novatek_panel_with_DSC.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_nt36672e_lcd_video_mode_dsi_novatek_panel_without_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_nt36672e_lcd_video_mode_dsi_novatek_panel_without_DSC.json

#Backlight calibration xml file for r66451 amoled panels
PRODUCT_COPY_FILES += hardware/qcom/display/config/backlight_calib_r66451_amoled_cmd_mode_dsi_visionox_panel_with_DSC.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display/backlight_calib_r66451_amoled_cmd_mode_dsi_visionox_panel_with_DSC.xml
PRODUCT_COPY_FILES += hardware/qcom/display/config/backlight_calib_r66451_amoled_cmd_mode_dsi_visionox_panel_with_DSC.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display/backlight_calib_r66451_amoled_video_mode_dsi_visionox_panel_with_DSC.xml

#QDCM calibration json file for vtdr6130 panel
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_vtdr6130_amoled_cmd_mode_dsi_visionox_panel_with_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_vtdr6130_amoled_cmd_mode_dsi_visionox_panel_with_DSC.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_vtdr6130_amoled_video_mode_dsi_visionox_panel_with_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_vtdr6130_amoled_video_mode_dsi_visionox_panel_with_DSC.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_vtdr6130_amoled_qsync_cmd_mode_dsi_visionox_panel_with_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_vtdr6130_amoled_qsync_cmd_mode_dsi_visionox_panel_with_DSC.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_vtdr6130_amoled_qsync_video_mode_dsi_visionox_panel_with_DSC.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_vtdr6130_amoled_qsync_video_mode_dsi_visionox_panel_with_DSC.json

#QDCM calibration json file for td4330 panel
ifeq ($(filter bengal khaje, $(TARGET_BOARD_PLATFORM)),$(TARGET_BOARD_PLATFORM))
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_td4330_v2_video_mode_dsi_truly_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_td4330_v2_video_mode_dsi_truly_panel.json
PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_td4330_v2_cmd_mode_dsi_truly_panel.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_td4330_v2_cmd_mode_dsi_truly_panel.json
endif

ifeq ($(TARGET_BOARD_PLATFORM),niobe)
    #TBD: derived from qdcm_calib_data_sy103_amoled_video_mode_panel_with_DSC.json
    PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_sony_amoled_video_mode_panel_with_DSC_left.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_sony_amoled_video_mode_panel_with_DSC_left.json
    PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_sony_amoled_video_mode_panel_with_DSC_right.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_sony_amoled_video_mode_panel_with_DSC_right.json

    PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_sy103_amoled_video_mode_panel_with_DSC_left.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_sy103_amoled_video_mode_panel_with_DSC_left.json
    PRODUCT_COPY_FILES += hardware/qcom/display/config/qdcm_calib_data_sy103_amoled_video_mode_panel_with_DSC_right.json:$(TARGET_COPY_OUT_VENDOR)/etc/display/qdcm_calib_data_sy103_amoled_video_mode_panel_with_DSC_right.json
endif

#Backlight calibration xml file for vtdr6130 amoled panels
PRODUCT_COPY_FILES += hardware/qcom/display/config/backlight_calib_vtdr6130_amoled_cmd_mode_dsi_visionox_panel_with_DSC.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display/backlight_calib_vtdr6130_amoled_cmd_mode_dsi_visionox_panel_with_DSC.xml
PRODUCT_COPY_FILES += hardware/qcom/display/config/backlight_calib_vtdr6130_amoled_cmd_mode_dsi_visionox_panel_with_DSC.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display/backlight_calib_vtdr6130_amoled_video_mode_dsi_visionox_panel_with_DSC.xml
PRODUCT_COPY_FILES += hardware/qcom/display/config/backlight_calib_vtdr6130_amoled_cmd_mode_dsi_visionox_panel_with_DSC.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display/backlight_calib_vtdr6130_amoled_qsync_cmd_mode_dsi_visionox_panel_with_DSC.xml
PRODUCT_COPY_FILES += hardware/qcom/display/config/backlight_calib_vtdr6130_amoled_cmd_mode_dsi_visionox_panel_with_DSC.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display/backlight_calib_vtdr6130_amoled_qsync_video_mode_dsi_visionox_panel_with_DSC.xml

#Smomo config xml file
PRODUCT_COPY_FILES += hardware/qcom/display/config/smomo_setting.xml:$(TARGET_COPY_OUT_VENDOR)/etc/smomo_setting.xml

#Dynamic Cac config file
PRODUCT_COPY_FILES += hardware/qcom/display/config/dynamic_cac_polynomials.json:$(TARGET_COPY_OUT_VENDOR)/etc/dynamic_cac_polynomials.json

#SDR Dimming config file for vtdr6130, display id is 4630947039571902851
PRODUCT_COPY_FILES += hardware/qcom/display/config/display_id_sample.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947039571902851.xml

PRODUCT_PROPERTY_OVERRIDES += \
    persist.demo.hdmirotationlock=false \
    persist.sys.sf.color_saturation=1.0 \
    persist.sys.sf.color_mode=9 \
    debug.sf.hw=0 \
    debug.egl.hw=0 \
    debug.sf.latch_unsignaled=0 \
    debug.sf.auto_latch_unsignaled=1 \
    debug.mdpcomp.logs=0 \
    vendor.gralloc.disable_ubwc=0 \
    vendor.gralloc.enable_logs=0 \
    vendor.display.disable_scaler=0 \
    vendor.display.disable_excl_rect=0 \
    vendor.display.disable_excl_rect_partial_fb=1 \
    vendor.display.comp_mask=0 \
    vendor.display.enable_optimize_refresh=0 \
    vendor.display.use_smooth_motion=1 \
    vendor.display.disable_stc_dimming=1 \
    debug.sf.disable_client_composition_cache=1 \
    debug.sf.enable_gl_backpressure=1 \
    vendor.display.vds_allow_hwc=1 \
    vendor.display.enable_async_vds_creation=1 \
    vendor.display.enable_rounded_corner=1 \
    vendor.display.disable_3d_adaptive_tm=1 \
    vendor.display.disable_sdr_dimming=0 \
    vendor.display.enable_rc_support=1 \
    vendor.display.disable_sdr_histogram=1 \
    vendor.display.enable_hdr10_gpu_target=1 \
    debug.sf.predict_hwc_composition_strategy=0 \
    debug.sf.treat_170m_as_sRGB=1 \
    debug.graphics.game_default_frame_rate.disabled=1 \
    vendor.display.enable_display_extensions=1 \
    vendor.gralloc.enable_snapalloc=1 \
    vendor.display.disable_fp16_support=1 \
    vendor.display.disable_luts_overlay_support=1

ifneq ($(TARGET_DEFINES_AXR_CONFIGURATION), true)
PRODUCT_PROPERTY_OVERRIDES += \
    debug.sf.enable_advanced_sf_phase_offset=1 \
    debug.sf.use_phase_offsets_as_durations=1
endif

# Begin Android XR
# On Android XR, we don't want negative SurfaceFlinger phase offsets, because
# they do not make sense and because they lead to problems such as "early present".
# PRODUCT_PROPERTY_OVERRIDES += \
#    debug.sf.enable_advanced_sf_phase_offset=1 \
#    debug.sf.use_phase_offsets_as_durations=1 \
#    debug.sf.late.app.duration=13666666 \
#    debug.sf.early.app.duration=13666666 \
#    debug.sf.earlyGl.app.duration=13666666 \
#    debug.sf.early.sf.duration=10500000 \
#    debug.sf.earlyGl.sf.duration=10500000 \
#    debug.sf.late.sf.duration=10500000
# End Android XR

ifneq ($(TARGET_DEFINES_AXR_CONFIGURATION), true)
ifeq ($(filter vienna vienna64, $(TARGET_BOARD_PLATFORM)),$(TARGET_BOARD_PLATFORM))
PRODUCT_PROPERTY_OVERRIDES += \
    debug.sf.early.sf.duration=18000000 \
    debug.sf.earlyGl.sf.duration=18000000 \
    debug.sf.late.sf.duration=18000000 \
    debug.sf.early.app.duration=18000000 \
    debug.sf.earlyGl.app.duration=18000000 \
    debug.sf.late.app.duration=18000000
else
PRODUCT_PROPERTY_OVERRIDES += \
    debug.sf.early.sf.duration=10500000 \
    debug.sf.earlyGl.sf.duration=10500000 \
    debug.sf.late.sf.duration=10500000 \
    debug.sf.early.app.duration=13666666 \
    debug.sf.earlyGl.app.duration=13666666 \
    debug.sf.late.app.duration=13666666
endif
endif

# Enable offline rotator for Bengal, Khaje and Monaco
ifneq ($(filter bengal khaje monaco, $(TARGET_BOARD_PLATFORM)),$(TARGET_BOARD_PLATFORM))
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.disable_offline_rotator=1
else
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.disable_rotator_ubwc=1 \
    debug.sf.enable_hwc_vds=0
endif

ifeq ($(TARGET_BOARD_PLATFORM),monaco)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.disable_layer_stitch=1 \
    vendor.display.secure_preview_buffer_format=420_sp \
    vendor.gralloc.secure_preview_buffer_format=420_sp \
    vendor.display.disable_idle_time_hdr=1 \
    vendor.display.disable_idle_time_video=1 \
    vendor.display.enable_camera_smooth=1 \
    vendor.display.enable_posted_start_dyn=1 \
    vendor.display.enhance_idle_time=1 \
    vendor.display.lcd_density=160
endif

ifeq ($(TARGET_BOARD_PLATFORM),sun)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.hdmi_cec=pluggable
endif

ifeq ($(TARGET_BOARD_PLATFORM),holi)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.secure_preview_buffer_format=420_sp \
    vendor.gralloc.secure_preview_buffer_format=420_sp \
    vendor.gralloc.secure_preview_only=1
    PRODUCT_PROPERTY_OVERRIDES += vendor.display.enable_rounded_corner=1
    PRODUCT_PROPERTY_OVERRIDES += vendor.display.disable_rounded_corner_thread=0
endif

# Bypass demura license validation for art platform
ifeq ($(TARGET_BOARD_PLATFORM),art)
PRODUCT_PROPERTY_OVERRIDES += vendor.display.bypass_demura_license=1
endif

ifneq ($(PLATFORM_VERSION), 10)
    PRODUCT_PROPERTY_OVERRIDES +=  vendor.display.enable_async_powermode=0
endif

#Set WCG properties
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.has_wide_color_display=true
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.has_HDR_display=true
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.use_color_management=true
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.wcg_composition_dataspace=143261696
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.protected_contents=true
ifneq ($(TARGET_DEFINES_AXR_CONFIGURATION), true)
ifeq ($(filter vienna vienna64, $(TARGET_BOARD_PLATFORM)),$(TARGET_BOARD_PLATFORM))
  PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
      ro.surface_flinger.use_content_detection_for_refresh_rate=false
else
  PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
      ro.surface_flinger.use_content_detection_for_refresh_rate=true
endif
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.set_touch_timer_ms=200
endif
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.force_hwc_copy_for_virtual_displays=true
ifeq ($(TARGET_QCOM_IOT_LOW_RAM), true)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.disable_cache_manager=1 \
    vendor.display.disable_layer_stitch=1 \
    ro.surface_flinger.max_frame_buffer_acquired_buffers=2 \
    vendor.display.disable_dynamic_fps=1 \
    vendor.display.disable_metadata_dynamic_fps=1 \
    vendor.display.enable_dpps_dynamic_fps=0 \
    vendor.display.disable_dpps_features=1
else
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.max_frame_buffer_acquired_buffers=3
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.enable_dpps_dynamic_fps=1
endif
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.max_virtual_display_dimension=4096
ifeq ($(TARGET_BOARD_PLATFORM),canoe)
  PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.supports_background_blur=1
endif
ifeq ($(filter $(TARGET_BOARD_PLATFORM), chora malabar), $(TARGET_BOARD_PLATFORM))
  PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.supports_background_blur=0
endif
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.clear_slots_with_set_layer_buffer=false
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.game_default_frame_rate_override=60

ifeq ($(TARGET_DEFINES_AXR_CONFIGURATION), true)
# VRR
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += ro.surface_flinger.enable_frame_rate_override=false
endif

ifneq (,$(filter userdebug eng, $(TARGET_BUILD_VARIANT)))
# Recovery is enabled, logging is enabled
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.disable_hw_recovery_dump=0
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.hw_recovery_threshold=5
else
# Recovery is enabled, logging is disabled
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.display.disable_hw_recovery_dump=1
endif

TARGET_IS_HEADLESS := false

ifeq ($(TARGET_USES_QMAA),true)
    ifneq ($(TARGET_USES_QMAA_OVERRIDE_DISPLAY),true)
        #QMAA Mode is enabled
        TARGET_IS_HEADLESS := true
    endif
endif

# Soong Namespace Keys Values
$(call soong_config_set, qtidisplay, neo, false )
$(call soong_config_set, qtidisplay, drmpp, true )
$(call soong_config_set, qtidisplay, headless, false )
$(call soong_config_set, qtidisplay, llvmsa, false )
$(call soong_config_set, qtidisplay, gralloc4, true )
$(call soong_config_set, qtidisplay, displayconfig_enabled, false )
$(call soong_config_set, qtidisplay, default, true )
$(call soong_config_set, qtidisplay, var1, false )
$(call soong_config_set, qtidisplay, var2, false )
$(call soong_config_set, qtidisplay, var3, false )
$(call soong_config_set, qtidisplay, hwasan, false )
$(call soong_config_set, qtidisplay, hy11, false )
$(call soong_config_set, qtidisplay, hy22, false )
$(call soong_config_set, qtidisplay, hy33, false )
$(call soong_config_set, qtidisplay, llvmcov, false )
$(call soong_config_set, qtidisplay, smmu_proxy, false )
$(call soong_config_set, qtidisplay, ubwcp_headers, true )
$(call soong_config_set, qtidisplay, composer_version, v3_6 )
$(call soong_config_set, qtidisplay, gralloc_version, v7 )
$(call soong_config_set, qtidisplay, mapper_ext, true )
$(call soong_config_set, qtidisplay, hw_fence_disabled, false)
$(call soong_config_set, qtidisplay, snapallocext_enabled, true)
$(call soong_config_set, qtidisplay, enable_demura, true )

# Config for using different idle timeout value on vienna
$(call soong_config_set, qtidisplay, idle_timeout, false )


# Two key build properties: PLATFORM_VERSION_CODENAME and PLATFORM_VERSION.
# PLATFORM_VERSION_CODENAME holds the string codename of the current Android version.
# PLATFORM_VERSION contains the version number of the current Android version.
# Before FRC, PLATFORM_VERSION matches with PLATFORM_VERSION_CODENAME.
# Example:
# Android V (After FRC)
#   PLATFORM_VERSION_CODENAME = VanillaIceCream, PLATFORM_VERSION = 15
# Android W (Before FRC)
#   PLATFORM_VERSION_CODENAME = W, PLATFORM_VERSION = W
# Android W (After FRC)
#   PLATFORM_VERSION_CODENAME = W, PLATFORM_VERSION = 16

# BEFORE FRC
ifeq ($(PLATFORM_VERSION_CODENAME), $(PLATFORM_VERSION))
    ifeq ($(PLATFORM_VERSION), $(filter $(PLATFORM_VERSION), Baklava))
        ifeq ($(TARGET_DEFINES_MXR_CONFIG),true)
            ifeq ($(filter $(TARGET_BOARD_PLATFORM), seraph), $(TARGET_BOARD_PLATFORM))
                $(call soong_config_set, qtidisplay, composer_version, v3_4_lsr )
                $(call soong_config_set, qtidisplay, gralloc_version, lt_v7 )
            else
                $(call soong_config_set, qtidisplay, composer_version, v3_4 )
                $(call soong_config_set, qtidisplay, gralloc_version, lt_v7 )
            endif
        else
            $(call soong_config_set, qtidisplay, composer_version, v3_5 )
            $(call soong_config_set, qtidisplay, gralloc_version, v7 )
        endif
    else ifeq ($(PLATFORM_VERSION), $(filter $(PLATFORM_VERSION), CinnamonBun DEV))
      $(call soong_config_set, qtidisplay, composer_version, v3_6 )
      $(call soong_config_set, qtidisplay, gralloc_version, v7 )
    endif
# AFTER FRC
else
    ifeq ($(PLATFORM_VERSION), $(filter $(PLATFORM_VERSION), 14))
      $(call soong_config_set, qtidisplay, composer_version, v3_2 )
      $(call soong_config_set, qtidisplay, snapallocext_enabled, false)
      $(call soong_config_set, qtidisplay, gralloc_version, lt_v7 )
    else ifeq ($(PLATFORM_VERSION), $(filter $(PLATFORM_VERSION), 15))
      $(call soong_config_set, qtidisplay, composer_version, v3_3 )
      $(call soong_config_set, qtidisplay, snapallocext_enabled, false)
      $(call soong_config_set, qtidisplay, gralloc_version, lt_v7 )
    else ifeq ($(PLATFORM_VERSION), $(filter $(PLATFORM_VERSION), 16))
      ifeq ($(filter $(TARGET_BOARD_PLATFORM), seraph), $(TARGET_BOARD_PLATFORM))
        $(call soong_config_set, qtidisplay, composer_version, v3_4_lsr )
        $(call soong_config_set, qtidisplay, gralloc_version, lt_v7 )
      else
        $(call soong_config_set, qtidisplay, composer_version, v3_4 )
        $(call soong_config_set, qtidisplay, gralloc_version, lt_v7 )
      endif
    else ifeq ($(PLATFORM_VERSION), $(filter $(PLATFORM_VERSION), 17))
      $(call soong_config_set, qtidisplay, composer_version, v3_5 )
      $(call soong_config_set, qtidisplay, gralloc_version, v7 )
    else ifeq ($(PLATFORM_VERSION), $(filter $(PLATFORM_VERSION), 18))
      $(call soong_config_set, qtidisplay, composer_version, v3_6 )
      $(call soong_config_set, qtidisplay, gralloc_version, v7 )
    endif
endif

ifeq ($(TARGET_USES_SMMU_PROXY),true)
    $(call soong_config_set, qtidisplay, smmu_proxy, true )
    $(warning "Using smmu proxy")
endif

ifneq (,$(call is-vendor-board-qcom))
    $(call soong_config_set, qtidisplay, displayconfig_enabled, true )
endif

ifeq ($(filter $(TARGET_BOARD_PLATFORM), kalama niobe), $(TARGET_BOARD_PLATFORM))
    $(call soong_config_set, qtidisplay, ubwcp_headers, false )
endif

ifeq ($(filter $(TARGET_BOARD_PLATFORM), neo61), $(TARGET_BOARD_PLATFORM))
    $(call soong_config_set, qtidisplay, neo, true )
endif

ifeq ($(filter $(TARGET_BOARD_PLATFORM), monaco neo61 vienna malabar hamoa shikra sa2390), $(TARGET_BOARD_PLATFORM))
    $(call soong_config_set, qtidisplay, hw_fence_disabled, true )
endif

ifeq ($(filter $(TARGET_BOARD_PLATFORM), vienna), $(TARGET_BOARD_PLATFORM))
    $(call soong_config_set, qtidisplay, enable_demura, false )
endif

# Techpack values
ifeq ($(TARGET_IS_HEADLESS), true)
    # TODO: QMAA prebuilts
    PRODUCT_SOONG_NAMESPACES += hardware/qcom/display/qmaa
    $(call soong_config_set, qtidisplay, headless, true )
    $(call soong_config_set, qtidisplay, default, false )
else
    #Packages that should not be installed in QMAA are enabled here.
    PRODUCT_PACKAGES += libdrmutils
    PRODUCT_PACKAGES += libsdedrm
    PRODUCT_PACKAGES += libgpu_tonemapper
    #Properties that should not be set in QMAA are enabled here.
    PRODUCT_PROPERTY_OVERRIDES += \
        vendor.display.enable_early_wakeup=1
    ifneq ($(BUILD_DISPLAY_TECHPACK_SOURCE), true)
        $(call soong_config_set, qtidisplay, var1, true )
        $(call soong_config_set, qtidisplay, var2, true )
        $(call soong_config_set, qtidisplay, var3, true )
        $(call soong_config_set, qtidisplay, hy11, true )
        $(call soong_config_set, qtidisplay, hy22, true )
        $(call soong_config_set, qtidisplay, hy33, true )
    endif
    ifneq ($(BUILD_DISPLAY_TECHPACK_SOURCE_VARIANT), true)
        $(call soong_config_set, qtidisplay, var1, true )
        $(call soong_config_set, qtidisplay, var2, true )
        $(call soong_config_set, qtidisplay, hy11, true )
        $(call soong_config_set, qtidisplay, hy22, true )
    endif

    ifeq ($(PROFILE_COVERAGE_DATA), true)
        $(call soong_config_set, qtidisplay, llvmcov, true )
    endif

    ifneq ($(filter hwaddress,$(SANITIZE_TARGET)),)
        $(call soong_config_set, qtidisplay, hwasan, true )
    endif

    ifeq (,$(wildcard $(QCPATH)/display-noship))
        $(call soong_config_set, qtidisplay, var1, true )
        $(call soong_config_set, qtidisplay, var2, true )
        $(call soong_config_set, qtidisplay, hy11, true )
        $(call soong_config_set, qtidisplay, hy22, true )
    endif
endif


ifeq ($(TARGET_SUPPORTS_WEARABLES),true)
    $(call soong_config_set, qtidisplay, idle_timeout, true )
endif



QMAA_ENABLED_HAL_MODULES += display

# Properties using default value:
#    vendor.display.disable_hw_recovery=0
