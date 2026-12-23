################################################################################
# Automatically-generated file. Do not edit!
################################################################################

SHELL = cmd.exe

# Each subdirectory must supply rules for building sources it contributes
NPI/npi_frame_hci.o: C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/npi/src/npi_frame_hci.c $(GEN_OPTS) | $(GEN_FILES) $(GEN_MISC_FILES)
	@echo 'Arm Compiler - building file: "$<"'
	"C:/ti/ti_cgt_arm_llvm_4.0.4.LTS/bin/tiarmclang.exe" -c @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/build_components.opt" @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/factory_config.opt" @"ccsIncludes.opt"  -mcpu=cortex-m4 -mfloat-abi=hard -mfpu=fpv4-sp-d16 -mlittle-endian -mthumb -Oz -DFLASH_ROM_BUILD -DNVOCMP_NWSAMEITEM=1 -DHEAPMGR_CONFIG=0x80 -DHEAPMGR_SIZE=0x0 -DNPI_FLOW_CTRL=0 -gdwarf-3 -march=armv7e-m -MMD -MP -MF"NPI/$(basename $(<F)).d_raw" -MT"$(@)" -I"C:/Users/user/workspace_ccstheia/simple_peripheral/Release/syscfg" -std=gnu9x $(GEN_OPTS__FLAG) -o"$@" "$<"
	@echo 'Finished building: "$<"'
	@echo ' '

NPI/npi_rxbuf.o: C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/npi/src/npi_rxbuf.c $(GEN_OPTS) | $(GEN_FILES) $(GEN_MISC_FILES)
	@echo 'Arm Compiler - building file: "$<"'
	"C:/ti/ti_cgt_arm_llvm_4.0.4.LTS/bin/tiarmclang.exe" -c @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/build_components.opt" @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/factory_config.opt" @"ccsIncludes.opt"  -mcpu=cortex-m4 -mfloat-abi=hard -mfpu=fpv4-sp-d16 -mlittle-endian -mthumb -Oz -DFLASH_ROM_BUILD -DNVOCMP_NWSAMEITEM=1 -DHEAPMGR_CONFIG=0x80 -DHEAPMGR_SIZE=0x0 -DNPI_FLOW_CTRL=0 -gdwarf-3 -march=armv7e-m -MMD -MP -MF"NPI/$(basename $(<F)).d_raw" -MT"$(@)" -I"C:/Users/user/workspace_ccstheia/simple_peripheral/Release/syscfg" -std=gnu9x $(GEN_OPTS__FLAG) -o"$@" "$<"
	@echo 'Finished building: "$<"'
	@echo ' '

NPI/npi_task.o: C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/npi/src/npi_task.c $(GEN_OPTS) | $(GEN_FILES) $(GEN_MISC_FILES)
	@echo 'Arm Compiler - building file: "$<"'
	"C:/ti/ti_cgt_arm_llvm_4.0.4.LTS/bin/tiarmclang.exe" -c @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/build_components.opt" @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/factory_config.opt" @"ccsIncludes.opt"  -mcpu=cortex-m4 -mfloat-abi=hard -mfpu=fpv4-sp-d16 -mlittle-endian -mthumb -Oz -DFLASH_ROM_BUILD -DNVOCMP_NWSAMEITEM=1 -DHEAPMGR_CONFIG=0x80 -DHEAPMGR_SIZE=0x0 -DNPI_FLOW_CTRL=0 -gdwarf-3 -march=armv7e-m -MMD -MP -MF"NPI/$(basename $(<F)).d_raw" -MT"$(@)" -I"C:/Users/user/workspace_ccstheia/simple_peripheral/Release/syscfg" -std=gnu9x $(GEN_OPTS__FLAG) -o"$@" "$<"
	@echo 'Finished building: "$<"'
	@echo ' '

NPI/npi_tl.o: C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/npi/src/npi_tl.c $(GEN_OPTS) | $(GEN_FILES) $(GEN_MISC_FILES)
	@echo 'Arm Compiler - building file: "$<"'
	"C:/ti/ti_cgt_arm_llvm_4.0.4.LTS/bin/tiarmclang.exe" -c @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/build_components.opt" @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/factory_config.opt" @"ccsIncludes.opt"  -mcpu=cortex-m4 -mfloat-abi=hard -mfpu=fpv4-sp-d16 -mlittle-endian -mthumb -Oz -DFLASH_ROM_BUILD -DNVOCMP_NWSAMEITEM=1 -DHEAPMGR_CONFIG=0x80 -DHEAPMGR_SIZE=0x0 -DNPI_FLOW_CTRL=0 -gdwarf-3 -march=armv7e-m -MMD -MP -MF"NPI/$(basename $(<F)).d_raw" -MT"$(@)" -I"C:/Users/user/workspace_ccstheia/simple_peripheral/Release/syscfg" -std=gnu9x $(GEN_OPTS__FLAG) -o"$@" "$<"
	@echo 'Finished building: "$<"'
	@echo ' '

NPI/npi_tl_uart.o: C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/npi/src/npi_tl_uart.c $(GEN_OPTS) | $(GEN_FILES) $(GEN_MISC_FILES)
	@echo 'Arm Compiler - building file: "$<"'
	"C:/ti/ti_cgt_arm_llvm_4.0.4.LTS/bin/tiarmclang.exe" -c @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/build_components.opt" @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/factory_config.opt" @"ccsIncludes.opt"  -mcpu=cortex-m4 -mfloat-abi=hard -mfpu=fpv4-sp-d16 -mlittle-endian -mthumb -Oz -DFLASH_ROM_BUILD -DNVOCMP_NWSAMEITEM=1 -DHEAPMGR_CONFIG=0x80 -DHEAPMGR_SIZE=0x0 -DNPI_FLOW_CTRL=0 -gdwarf-3 -march=armv7e-m -MMD -MP -MF"NPI/$(basename $(<F)).d_raw" -MT"$(@)" -I"C:/Users/user/workspace_ccstheia/simple_peripheral/Release/syscfg" -std=gnu9x $(GEN_OPTS__FLAG) -o"$@" "$<"
	@echo 'Finished building: "$<"'
	@echo ' '


