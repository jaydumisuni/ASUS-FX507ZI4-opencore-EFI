# asus-tuf-15-opencore
OpenCore files for Asus TUF 15 

use this to download os for isnaller gibmacOS-master https://github.com/corpnewt/gibMacOS
Catalina version 10.15

# Asus TUF 15 FX507ZI4 OpenCore OSX EFI Intel 12gen Alder Lake

![Image](https://github.com/user-attachments/assets/29c29db2-38da-4ab0-9bd9-40cb91c15146)

This repo was created after I was able to boot with the laptop Intel 12gen Alder Lake platform.
Most of the work to get this to work was done by MaLd0n, which can be found here:
https://www.olarila.com/topic/12233-eblogexitbsstart-error-opencore-big-sur-111/?tab=comments#comment-138034
All credits for the DSDT file go to him.

**macOS Version: Catalina 10.15.7 (19H15)**

**OpenCore Version: [1.0.4 Offical](https://github.com/acidanthera/OpenCorePkg/releases/tag/1.0.4)**

Historical notes from earlier ASUS TUF configurations (not current FX507ZI4 validation)

 MacOS Catalina 10.15 tested,  11.1 Big Sur should work as the insaller loads
 :-------------------------:
my efi goes from Asus FX507ZI4 Alder lake 1.7z to Asus FX507ZI4 Alder lake 2.7z
 woriking on with 3 with a few patch will upload it 
 
## Current Catalina qualification (2026-12-26)

The latest external EFI was physically booted on the FX507ZI4 with Catalina 10.15.7 (19H15). The results below are for this tested machine and candidate, not a claim that every older EFI archive or every feature works.

### USB port qualification

All four physical USB ports negotiated **5 Gbps SuperSpeed simultaneously** using external storage. Both USB-A ports and both USB-C ports passed conventional USB data-link testing, including the USB port on the Thunderbolt 4 connector.

| Physical port | OEM maximum | Observed on Catalina | Status |
| --- | --- | --- | --- |
| USB-A 1 | USB 3.2 Gen 1, 5 Gbps | 5 Gbps | ✅ Verified |
| USB-A 2 | USB 3.2 Gen 1, 5 Gbps | 5 Gbps | ✅ Verified |
| USB-C (USB 3.2 Gen 2 / DisplayPort) | 10 Gbps | 5 Gbps | ✅ SuperSpeed; 10 Gbps not yet verified |
| USB-C (Thunderbolt 4 / DisplayPort) | 40 Gbps Thunderbolt | 5 Gbps conventional USB | ✅ USB SuperSpeed; Thunderbolt tunneling not yet verified |

- USB 2.0 backward compatibility was also observed: a connected Redmi Note 12R negotiated 480 Mbps.
- The Lexar USB3 flash drive initially negotiated 480 Mbps on one port but later negotiated 5 Gbps on the same USB-A path; a known SuperSpeed SanDisk device also passed on that path. The port is not capped at USB 2.0.
- Both USB controllers are recognized; the current USBToolBox/UTBMap configuration matches the active port map. The HS companion ports remain enabled for backwards compatibility.
- These figures are **negotiated link rates**, not measured file transfer speeds. 10 Gbps USB-C, 40 Gbps Thunderbolt/USB4 tunneling, DisplayPort and HDMI routing remain separate qualification items.
- Port specifications: [ASUS FX507Z service guide](https://dlcdnets.asus.com/pub/ASUS/GamingNB/FX507ZI/FX507Z_Service_guide_v1.5_20231129_FX507VI_V_U_FX507ZI_V_U--NR-R2R.pdf), [ASUS TUF Gaming F15 tech specs](https://www.asus.com/wa/laptops/for-gaming/tuf-gaming/asus-tuf-gaming-f15-2023/techspec/).

### Ethernet qualification (2026-12-26)

- The Realtek RTL8111H / RTL8168H controller was physically tested with a 100 Mbps Ethernet peer. The original 2.5.0 driver attached but Auto failed to establish a link; restricting the advertised speed to 100 Mbps worked.
- A narrowly corrected native RealtekRTL8111 2.5.0 engineering candidate preserves the requested Auto medium separately from the negotiated speed. On Catalina the corrected driver automatically negotiated **100 Mbps full duplex with flow control**, acquired a DHCP lease, passed three gateway pings (0% loss), and completed a wired-interface-bound HTTPS request (HTTP 200, TLS verification successful).
- This is a verified physical link and connectivity result, not a measured 100 Mbps throughput claim. Gigabit negotiation, repeat reconnects and throughput benchmarking remain to be qualified. The candidate is still under development; older published EFI archives do not automatically contain this fix.

### Other current verified progress

- Native Intel Wi-Fi autojoin, native CPU profile and keyboard illumination brightness were physically validated. Static blue keyboard lighting and native Aura button cycling were physically verified. User-selectable colours and native illumination settings/OSD remain pending.
- Touchpad cursor movement, gestures, physical clicks and both supported secondary-click modes (bottom-right and two-finger, selectable in native settings) passed physical tests. Speaker output, volume/mute keys and webcam were also observed working. The owner confirmed built-in microphone operation.
- Native Iris Xe graphics acceleration/Metal, display brightness, external display routing, full AirDrop/Thunderbolt functionality, and final battery efficiency remain under development. The 80% charge limit was physically verified: charging resumed below the threshold and stopped at 80% with AC connected. Native macOS percentage scaling was corrected through EFI; the displayed and raw battery readings now agree. Battery reporting is not equivalent to qualified battery life.

## Updates (historical)
- 2021-06-03
Upgraded to MacOS 11.4 - USBports kext added - needed to make USB work
Updated OpenCore to 0.6.9 , Lilu 1.5.3 and WhateverGreen - modified config.plist for black screen delay
 
- 2021-01-16
Change layout id to 17 - headphones + headphones mic now work

- 2021-01-15 (later :) )
Added older WhateverGreen to fix backlight black for 3 minutes.
 
- 2021-01-15:

  * Initial release .

 ## Guide
 
 * Go to https://chriswayg.gitbook.io/opencore-visual-beginners-guide/advanced-topics/using-alder-lake (**Official Guide**)

 ## System Information 💻

Current physical qualification: macOS Catalina 10.15.7 (19H15). ✅ = verified function; ⚠️ = partial or not fully qualified; 🚫 = unsupported/not working.

 | Part | Functional | Model |
 | --- | --- | --- |
 | Machine | ✅ External EFI boot verified | Asus TUF 15 FX507ZI4 |
 | BIOS | ✅ | 329 |
 | CPU | ✅ Native CPU profile validated | 12th Gen Intel® Core™ i7-12700H Processor (14 cores, 20 threads) |
 | RAM | ✅ | 50GB DDR4-3200 / PC4-25600 DDR4 SDRAM SO-DIMM |
 | SSD | ✅ | 512GB NVMe |
 | iGPU | ⚠️ Basic framebuffer display only; native acceleration/Metal pending | Intel Iris Xe Graphics (Alder Lake-P 682 GT2) |
 | WLAN | ✅ Native Wi-Fi and autojoin verified | Intel AX201 Wi-Fi 6 Card |
 | Bluetooth | ⚠️ Stereo audio verified; full reconnection and AirDrop/continuity pending | Intel Bluetooth |
 | Ethernet | ✅ Auto-negotiated 100 Mbps full duplex; DHCP and wired HTTPS verified; gigabit/throughput pending | Realtek 8111 Gigabit Ethernet |
 | Webcam | ✅ Camera physically confirmed working | Integrated 720P Webcam |
 | Audio | ✅ Speakers and volume/mute keys verified; other audio routes pending | Realtek HDA |
 | Microphone | ✅ Built-in microphone operation confirmed by owner | Integrated Microphone |
 | Internal Screen | ⚠️ 1920×1080 basic output verified; native acceleration, display brightness and 144Hz operation pending | 15.6" 1920x1080 144Hz |
 | Trackpad | ✅ Cursor, gestures, clicks and selectable two-finger/bottom-right secondary click verified; Force Click disabled | I2C ASUF1204 (2808:0202) |
 | Keyboard | ✅ Keyboard and volume keys working; illumination brightness verified | Integrated keyboard |
 | Keyboard RGB | ⚠️ Brightness keys, static blue and native Aura cycling verified; colour selection and native settings/OSD pending | ASUS keyboard lighting |
 | USB | ✅ All four physical ports negotiated 5 Gbps simultaneously; 480 Mbps backward compatibility verified | 2 × USB-A, 2 × USB-C |
 | USB-C DisplayPort | ⚠️ Conventional USB SuperSpeed works; 10 Gbps and external display routing pending | USB 3.2 Gen 2 Type-C / DP |
 | Thunderbolt 4 | ⚠️ Conventional USB SuperSpeed and ten firmware diagnostic fields verified; native controller ownership and 40 Gbps tunneling pending | Intel Alder Lake-P Thunderbolt 4 |
 | Battery | ✅ Battery health matches Windows; physical 80% charge cutoff and accurate native percentage verified; final battery-life tuning pending | Internal battery |
 | dGPU | 🚫 Current native Catalina driver unsupported | NVIDIA® GeForce RTX™ 4070 Laptop GPU (321 AI TOPs) |

## Feature status

- [x] Native Hardware NVRAM
- [x] USB 5 Gbps SuperSpeed (all four physical ports)
- [x] Web Camera
- [x] Battery percentage (efficiency and charging behavior still being qualified)
- [x] Audio
- [x] Ethernet automatic negotiation, DHCP and wired connectivity (100 Mbps peer)
- [ ] Native Thunderbolt 4 / USB4 tunneling (conventional USB data works)
  
## Issues & Solutions — current qualification pending
- [ ] Native Intel Iris Xe acceleration / Metal
- [ ] Display brightness control and retention
- [ ] Native display refresh rate settings
- [ ] Sleep & wake qualification
- [ ] 10 Gbps USB-C and 40 Gbps Thunderbolt/USB4
- [ ] User-selectable RGB colours and native illumination settings/OSD
- [ ] AirDrop
 ### macOS
 * [Hackintool: The Swiss army knife of vanilla Hackintoshing.](https://github.com/headkaze/Hackintool)
 * [How to download a full ‘Install macOS’ gibMacOS https://www.youtube.com/watch?v=8F8URyHxkaE
 
 ## Generate your own SMbios

   Platforminfo

   For setting up the SMBIOS info, we'll use CorpNewt's GenSMBIOS and ProperTree application. https://github.com/corpnewt/GenSMBIOS https://github.com/corpnewt/ProperTree

   Because of the Comet Lake (10th Gen), we'll choose the MacBookPro16,4 SMBIOS:

   Run GenSMBIOS, pick option 1 for downloading MacSerial and Option 3 for selecting out SMBIOS. This will give us an output similar to the following:
   (do not use these values, they are unvalid - use your own so you will have unique values)
   Type: MacBookPro16,4

   Serial: C02WXXX2HV2B

   Board Serial: C02826303CDHXXC8B

   SmUUID: 88AA1336-8DF9-477A-A39F-03D016ED0807

   The order is Product | Serial | Board Serial (MLB)

   The Type part gets copied to Generic -> SystemProductName.

   The Serial part gets copied to Generic -> SystemSerialNumber.

   The Board Serial part gets copied to Generic -> MLB.

   The SmUUID part gets copied toto Generic -> SystemUUID.

   We set Generic -> ROM to either an Apple ROM (dumped from a real Mac), your NIC MAC address, or any random MAC address (could be just 6 random bytes, for this guide we'll use 11223300 0000. After install follow the Fixing iServices page on how to find your real MAC Address)

   Reminder that you want either an invalid serial or valid serial numbers but those not in use, you want to get a message back like: "Invalid Serial" or "Purchase Date not Validated"

   Apple Check Coverage page https://checkcoverage.apple.com/cn/zh/

### Monitor
* [Intel® Power Gadget](https://software.intel.com/en-us/articles/intel-power-gadget)
* [IO Registry Explorer](https://download.developer.apple.com/Developer_Tools/Additional_Tools_for_Xcode_11/Additional_Tools_for_Xcode_11.dmg)
* [iStat Menus](https://bjango.com/mac/istatmenus/)
* [HWSensors](https://github.com/kozlek/HWSensors)

### NTFS Writer
* [Mounty](http://enjoygineering.com/mounty/)
 
 ### Audio
 * KEXT required to enable Audio support : `AppleALC.kext`
 * Make sure you inject audio `layout-id = 17` in OpenCore - this is in the current config.plist
 
 ### ELAN Trackpad (TPAD) — historical setup notes 
 * Using the latest VoodooI2C as of now 2.6.3 with VoodooI2CHID
 * The touchpad works mostly fine, but the buttons only work when the tochpad is touched. both buttons work as left button, so can be used for drag and drop.
 * occassionally there is some delay/tear, right click works by enabling double finger click 
 
 ### Wifi & Bluetooth — historical setup notes
 * Current qualification: native Wi-Fi autojoin works. Bluetooth pairing, AirDrop and full continuity testing remain separate checks.
 * In order to get Bluetooth and Wifi working, you can use the drivers from https://github.com/OpenIntelWireless/itlwm for wifi
 * For bluetooth https://github.com/OpenIntelWireless/IntelBluetoothFirmware
 * For the UI, there is HeliPort: https://github.com/OpenIntelWireless/HeliPort
 * I like to hide the wireless icon for the builtin card, dozer is a great tool for that: https://github.com/Mortennn/Dozer
 * add heliport to your startup items under login and hide the orginal with dozer and it's hard to see the difference
 
 ### GPU

 ##### iGPU

 * The built-in 1920×1080 display currently works through basic framebuffer output; native Intel Iris Xe acceleration and Metal are not yet qualified.
 * HDMI, USB-C DisplayPort Alt Mode and Thunderbolt DisplayPort tunneling must be validated separately. The captured Intel graphics firmware describes an internal panel and DisplayPort/Type-C paths, but no native Intel HDMI output. The actual external connector GPU routing remains unverified on this candidate.

 ##### dGPU

 * NVIDIA GeForce RTX 4070 Laptop GPU is not supported by the current Catalina graphics drivers and remains disabled for this EFI qualification.

 ### Power Management
 * seems ok, can be improved by
   [CPUFriendFriend](https://github.com/corpnewt/CPUFriendFriend)

   Instructions on how to build a power management profile for any other CPU types can be found here:

   https://github.com/PMheart/CPUFriend/blob/master/Instructions.md
   
 ### Sleep script
 To have the laptop go to sleep when the battery is low, try:
 https://www.tonymacx86.com/threads/release-sleeponlowbattery-solb.264785/
 

## Credits

- [acidanthera](https://github.com/acidanthera) for providing almost all kexts and drivers
- [alexandred](https://github.com/alexandred) for providing VoodooI2C
- [headkaze](https://github.com/headkaze) for providing the very useful [Hackintool](https://www.tonymacx86.com/threads/release-hackintool-v2-8-6.254559/)
- [daliansky](https://github.com/daliansky) for providing the awesome hotpatch guide [OC-little](https://github.com/daliansky/OC-little/) and the always up-to-date hackintosh solutions [XiaoMi-Pro-Hackintosh](https://github.com/daliansky/XiaoMi-Pro-Hackintosh) [黑果小兵的部落阁](https://blog.daliansky.net/)
- [RehabMan](https://github.com/RehabMan) for providing numbers of [hotpatches](https://github.com/RehabMan/OS-X-Clover-Laptop-Config/tree/master/hotpatch) and hotpatch guides
- [corpnewt](https://github.com/corpnewt/CPUFriendFriend) for CPUFriendFriend
- And all other authors that mentioned or not mentioned in this repo
 
