#!/bin/bash
set -euo pipefail
app_root_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
cd $app_root_dir
rm -rf $app_root_dir/custom_config
mkdir $app_root_dir/custom_config
# Download a tarball of the config repo rather than cloning it, since the
# heroku-24 and later runtime images don't include git.
curl --silent --show-error --fail --location "${CUSTOM_CONFIG_REPO%.git}/archive/HEAD.tar.gz" \
    | tar -xz --strip-components=1 -C $app_root_dir/custom_config
cp $app_root_dir/custom_config/config.yml $WATCH_CONFIG_FILE
CUSTOM_TEMPLATES_DIR="$app_root_dir/custom_config/templates"
if [ -d "$CUSTOM_TEMPLATES_DIR" ]; then
    cp $CUSTOM_TEMPLATES_DIR/* $app_root_dir/src/pr_watcher_notifier/templates/.
fi
