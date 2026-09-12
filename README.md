# CB-C6s-STU GSI Fix (Magisk Module)

A Magisk module for the IFLYTEK CB-C6s-STU device running a GSI.

## Features

1. Sets `persist.sys.qcom-brightness` to `1023` using `resetprop`.
2. Sets `persist.bluetooth.a2dp_offload.disabled` to `true` using `resetprop`.
3. Replaces `/vendor/lib64/hw/sensors.ud710.so` with the patched `sensors.ud710.so` included in this repository.

## Module structure

```
module.prop
service.sh
system.prop
system/
└── vendor/
    └── lib64/
        └── hw/
            └── sensors.ud710.so
```

The patched sensors HAL is shipped under `system/vendor/lib64/hw/`, which Magisk overlays onto `/vendor/lib64/hw/`.

## Requirements

- Magisk 20.4+ (or a recent Magisk version that supports the module format used here).
- A CB C6S STU device, or a compatible device/GSI that uses `sensors.ud710.so`.

## Installation

1. Clone or copy this repository to your device.
2. Zip the module contents. The `module.prop` file must be at the root of the zip.
3. Flash the zip in Magisk, or install the module via Magisk Manager.
4. Reboot.

## Notes

- The two properties are set early by Magisk from `system.prop` and also applied after boot by `service.sh` using `resetprop`.
- The sensors library is installed as a Magisk module file replacement, so the original `/vendor/lib64/hw/sensors.ud710.so` is not modified.

## License

MIT, Copyright (C) 2026 Evarentha. See [LICENSE](LICENSE).
