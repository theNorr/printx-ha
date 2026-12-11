# printx-ha

Home Assistant add-on repository for the **Evebot Print X**: runs the
[printx-printer-app](https://github.com/theNorr/printx-printer-app) inside Home Assistant,
so every device in your home can print to the Print X as a normal network printer
(Windows, macOS, Linux, Android, iOS - IPP Everywhere / AirPrint / Mopria).

Part of [**printx-liberated**](https://github.com/theNorr/printx-liberated) - start there
for the overview.

[![Add repository to Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FtheNorr%2Fprintx-ha)

Or *Settings > Add-ons > Add-on store > ⋮ > Repositories* and add
`https://github.com/theNorr/printx-ha`. Then install **Print X Printer App**.

Requires a Print X on your home network, see
[printx-firmware](https://github.com/theNorr/printx-firmware). Documentation:
[printx/DOCS.md](printx/DOCS.md).

| Add-on | Version | Architectures |
|---|---|---|
| [Print X Printer App](printx) | 0.2.0 | amd64, aarch64 |

The add-on is built on your Home Assistant host at install time (a few minutes).

## License

MIT, see [LICENSE](LICENSE).
