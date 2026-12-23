################################################################################
# Automatically-generated file. Do not edit!
################################################################################

SHELL = cmd.exe

# Each subdirectory must supply rules for building sources it contributes
build-2124840782: ../simple_peripheral.syscfg
	@echo 'SysConfig - building file: "$<"'
	"C:/ti/sysconfig_1.21.1/sysconfig_cli.bat" -s "C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/.metadata/product.json" -d "CC2652R1FRGZ" -p "RGZ" -r "Default" --script "C:/Users/user/workspace_ccstheia/simple_peripheral/simple_peripheral.syscfg" --context "system" -o "syscfg" --compiler ticlang
	@echo 'Finished building: "$<"'
	@echo ' '

syscfg/ti_ble_config.h: build-2124840782 ../simple_peripheral.syscfg
syscfg/ti_ble_config.c: build-2124840782
syscfg/ti_devices_config.c: build-2124840782
syscfg/ti_radio_config.c: build-2124840782
syscfg/ti_radio_config.h: build-2124840782
syscfg/ti_drivers_config.c: build-2124840782
syscfg/ti_drivers_config.h: build-2124840782
syscfg/ti_utils_build_linker.cmd.genlibs: build-2124840782
syscfg/ti_utils_build_linker.cmd.genmap: build-2124840782
syscfg/ti_utils_build_compiler.opt: build-2124840782
syscfg/syscfg_c.rov.xs: build-2124840782
syscfg/ti_sysbios_config.h: build-2124840782
syscfg/ti_sysbios_config.c: build-2124840782
syscfg: build-2124840782

syscfg/%.o: ./syscfg/%.c $(GEN_OPTS) | $(GEN_FILES) $(GEN_MISC_FILES)
	@echo 'Arm Compiler - building file: "$<"'
	"C:/ti/ti_cgt_arm_llvm_4.0.4.LTS/bin/tiarmclang.exe" -c @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/build_components.opt" @"C:/ti/simplelink_cc13xx_cc26xx_sdk_8_33_00_16/source/ti/ble5stack/config/factory_config.opt" @"ccsIncludes.opt"  -mcpu=cortex-m4 -mfloat-abi=hard -mfpu=fpv4-sp-d16 -mlittle-endian -mthumb -Oz -DFLASH_ROM_BUILD -DNVOCMP_NWSAMEITEM=1 -DHEAPMGR_CONFIG=0x80 -DHEAPMGR_SIZE=0x0 -DNPI_FLOW_CTRL=0 -gdwarf-3 -march=armv7e-m -MMD -MP -MF"syscfg/$(basename $(<F)).d_raw" -MT"$(@)" -I"C:/Users/user/workspace_ccstheia/simple_peripheral/Release/syscfg" -std=gnu9x $(GEN_OPTS__FLAG) -o"$@" "$<"
	@echo 'Finished building: "$<"'
	@echo ' '


