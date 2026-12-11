# Changelog

## 0.2.2
- The printer no longer beeps every 15 seconds while the web page is open: the status
  check doesn't connect to the print port any more.

## 0.2.1
- Fix the sidebar panel staying empty: the printer app forbids being shown in a frame,
  and its "304 Not Modified" answers broke the ingress proxy.

## 0.2.0
- New web interface in the Home Assistant sidebar (ingress): status, sweep progress,
  cancel, recent jobs and printer settings. No more password prompts.
- Cartridge, margins and size moved from the add-on options to the web interface.
- Devices only offer colour printing when a tri-color cartridge is set.

## 0.1.0
- First version.
