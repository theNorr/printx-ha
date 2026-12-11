# printx-ha

Home Assistant add-on that turns an **Evebot Print X** into a normal network printer for
every device in your home (Windows, macOS, Linux, Android, iOS), running the
[printx-printer-app](https://github.com/theNorr/printx-printer-app) inside Home Assistant.

Part of [**printx-liberated**](https://github.com/theNorr/printx-liberated) - start there
for the overview.

> **Status: planned.** The add-on will be added here once printx-printer-app publishes a
> container image. Until then, see the
> [Python bridge](https://github.com/theNorr/printx-liberated#quick-network-printer-bridge-python).

## Planned

* Add-on repository you can add to Home Assistant with one click
* Settings for printer address and installed cartridge (black / tri-color)
* Advertised via mDNS (host network), so phones and PCs find the printer automatically
* Printer status in Home Assistant through the built-in
  [IPP integration](https://www.home-assistant.io/integrations/ipp/)

Requires a Print X that is on your home network, see
[printx-firmware](https://github.com/theNorr/printx-firmware).

## License

MIT, see [LICENSE](LICENSE).
