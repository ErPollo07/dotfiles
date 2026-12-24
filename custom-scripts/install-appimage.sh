#!/bin/bash
# this script install AppImage in ~/Applications folder and create the desktop entry file


# Ask for the <programName> if left blank use the name of the app image file.
# Move the app image in ~/Applications
# Extract the app image in /tmp
# Search for the icon
#   - icon doesn't get found: ask the user to insert the path of the icon if he has one
#   - icon does get found: move the icon in .local/share/icons and rename it as `<programName>.png`.
# Ask the user in what category should be put the application and valorize the <category> variable.
# Create the file `.local/share/applications/<programName>.desktop` and write this content:
# ```desktop
# [Desktop Entry]
# Type=Application
# Name=<programName>
# Exec=/home/debian/Applications/<fileName>.AppImage
# Icon=/home/debian/.local/share/icons/<programName>.png
# Categories=<category>;
# ```
# Get rid of the folder created in /tmp

