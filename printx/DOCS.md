# Print X Printer App

Makes an **Evebot Print X** handheld printer available to every device in your home as a
normal network printer. Windows, macOS, Linux, Android and iOS find it automatically
(IPP Everywhere / AirPrint / Mopria) and print with their built-in drivers.

## Before you start

The Print X has to be on your home network. Flash the AP+STA patch from
[printx-firmware](https://github.com/theNorr/printx-firmware) and give the printer a fixed
address (DHCP reservation) in your router.

## Configuration

The only option is **Print X address**: the printer's IP address, e.g. `192.168.1.55`.
Restart the add-on after changing it.

Everything else is in the **Print X** panel in the sidebar (or *Open Web UI*): the job being
printed with its sweep progress and a cancel button, recent jobs, and the printer settings:

| Setting | |
|---|---|
| **Cartridge** | Black or tri-color - which cartridge is installed. Phones and PCs only offer colour when tri-color is set |
| **Page margins** | Trim (default) crops white margins, Keep prints the page as is |
| **Size** | Actual (default) keeps the real size if it fits 180 mm, Full width always uses 180 mm |

The panel uses your Home Assistant login. The same page on `http://<home-assistant>:8631/`
is read-only for other devices.

## Printing

* **Windows:** Settings > Printers & scanners > Add device. It appears as *Print X*. If not:
  *Add manually* > *Add a printer using an IP address or hostname* > *IPP Device*,
  `http://<home-assistant-ip>:8631/ipp/print/Print_X`.
* **Android:** the system print dialog (Default Print Service / Mopria).
* **iOS / macOS:** AirPrint.
* **Home Assistant:** the [IPP integration](https://www.home-assistant.io/integrations/ipp/)
  discovers the printer and shows its state.

After pressing *Print*, hold the Print X on the paper and sweep once per 12.5 mm strip. The
job status shows the next pass. Each pass waits up to 5 minutes.

## Notes

* Port 8631 on the host must be free.
* The add-on runs its own mDNS responder under the name `printx-ha.local`.
* Source: [printx-printer-app](https://github.com/theNorr/printx-printer-app). Part of
  [printx-liberated](https://github.com/theNorr/printx-liberated). Not affiliated with Evebot.
