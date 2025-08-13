#!/bin/bash

# Run desktop installers
for installer in ~/.local/share/omakub/install/desktop/*.sh; do source $installer; done

# Logout to pickup changes
if [[ "$OMAKUB_REBOOT_AFTER_DONE" == "1" ]] ||
   gum confirm "Ready to reboot for all settings to take effect?";
then
  sudo reboot
fi
