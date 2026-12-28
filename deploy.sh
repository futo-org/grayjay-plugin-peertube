#!/bin/sh
set -eu

PRE_RELEASE=${PRE_RELEASE:-false}  # Default to false if not set

# Plugin file names (must be set via environment variables)
ICON_FILE=${ICON_FILE:?"ICON_FILE environment variable is required"}
SCRIPT_FILE=${SCRIPT_FILE:?"SCRIPT_FILE environment variable is required"}
CONFIG_FILES=${CONFIG_FILES:?"CONFIG_FILES environment variable is required"} # Space-separated
PLUGIN_NAME=${PLUGIN_NAME:?"PLUGIN_NAME environment variable is required"}

# Determine deployment directory
if [ "$PRE_RELEASE" = "true" ]; then
    RELATIVE_PATH="unstable/$PLUGIN_NAME"
else
    RELATIVE_PATH="$PLUGIN_NAME"
fi

for config_file in $CONFIG_FILES; do
    sh "$(dirname "$0")/publish-r2.sh" "$RELATIVE_PATH" "$config_file" "$(basename "$config_file")" "$SCRIPT_FILE" "$ICON_FILE"
done
