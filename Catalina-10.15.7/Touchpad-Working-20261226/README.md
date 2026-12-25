# Catalina 10.15.7 (19H15) — working touchpad checkpoint

**Hardware:** ASUS TUF FX507ZI4, Intel Alder Lake i7-12700H, PCI I2C controller 8086:51e8, ASUF1204 / PNP0C50 precision touchpad (address 0x38).

**Physically qualified 26 December 2026:** boot from external EFI, pointer, multitouch gestures, physical primary click, two-finger secondary click. OpenCore 1.0.6. The observed original EFI had no touchpad; this checkpoint's rebuilt VoodooI2C Lake-class driver initializes the controller and the polling configuration permits the HID/Input chain to attach. The installed Catalina device registered as ASUF1204 with Interrupt Mode = Polling and a native Apple multitouch stack.

## Reproducible changes

- Source: [VoodooI2C tag v2.9.1](https://github.com/VoodooI2C/VoodooI2C/tree/v2.9.1) commit `e3ac3ed207170c39db88d6a67a76cc9fd3a1895a`. Apply `VoodooI2C-51e8.patch` against that exact commit. The patch includes a host regression test, unique 8086:51e8 Lake match and bounded PCI capability/D0 check. Do not reuse the old conflicting base-class match. VoodooGPIO dependency pin `733dc8063f5ef07288a7bc648fff5348df6d8f65`; VoodooInput 1.1.6 pin `8a8ac2bd7f0c3a153e2e5e20340ab31a00459660`. Build for Catalina x86_64, verify dependencies and ABI; matching kernel imports was checked on 19H15. The VoodooI2C patch follows upstream GPL-3.0; see the accompanying upstream license and complete GPL v3 text. The conditional timing SSDT source is provided under GPL-3.0 alongside the patch. The included AML is compiled solely from that DSL, not extracted vendor firmware. This folder is not a complete ready-to-boot EFI or a binary distribution.
- Use the included conditional I2C0 timing SSDT only after verifying the target ACPI namespace. Disable superseded SSDT-TPD0-ON, SSDT-GPI0-ON and the incorrect TPD0/I2C1 override on this particular baseline. Do not apply blindly to other firmware.
- Configure kernel Add in dependency order: VoodooInput.kext, VoodooI2C.kext/Contents/PlugIns/VoodooI2CServices.kext, VoodooI2C.kext/Contents/PlugIns/VoodooGPIO.kext, VoodooI2C.kext, VoodooI2CHID.kext. Retain working PS2 keyboard and the rest of verified local baseline.
- Set controller-specific `DeviceProperties/Add/PciRoot(0x0)/Pci(0x15,0x0)/force-polling` (Data `01000000`), not a global boot flag. The native GPIO provider does not attach on this checkpoint; native interrupt-mode repair remains separate.
- In Catalina System Preferences > Trackpad, disable **Force Click and haptic feedback**. Retain Tap to Click and select two-finger Secondary Click. The synthetic Force Click pressure had caused physical clicks to behave like Quick Look; switching it off restored normal physical left click. Bottom-right secondary click is an alternative native preference, not simultaneous in the standard UI.

## Compatibility boundaries

This is a working touchpad engineering milestone, not a claim that every laptop feature works. The graphics framebuffer is 1920x1080 with only 7MB reported and no accelerated graphics kext; Iris Xe/Metal acceleration remains open. Battery reporting was improved, but power draw, sleep/wake, battery cell telemetry and final RGB/audio routing remain unqualified. Do not change internal EFI during qualification: keep a bootable backup, use a dedicated external test EFI, validate exact OpenCore version, and retain rollback.

The exact machine-specific boot-tested 196-file EFI and physical receipts are retained separately in the owner's private checkpoint. They are deliberately not uploaded here: serial/MLB/UUID/ROM identity, system-specific logs and nonredistributable firmware material do not belong in a public repository. The final public EFI will need identity-neutral assembly and separate full hardware qualification. Generate your own platform identity; never copy another device's.

See `SHA256SUMS` for the public engineering artifacts in this folder.
