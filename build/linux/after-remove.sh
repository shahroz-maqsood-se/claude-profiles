#!/bin/bash

# Delete the link to the binary
if type update-alternatives >/dev/null 2>&1; then
    update-alternatives --remove '${executable}' '/usr/bin/${executable}'
else
    rm -f '/usr/bin/${executable}'
fi

# On upgrade the new package's after-install rewrites the profile, so only clean up on removal.
case "$1" in
    remove|purge)
        if [ -f '/etc/apparmor.d/${executable}' ]; then
            if hash apparmor_parser 2>/dev/null; then
                apparmor_parser -R '/etc/apparmor.d/${executable}' >/dev/null 2>&1 || true
            fi
            rm -f '/etc/apparmor.d/${executable}'
        fi
        ;;
esac

if hash gtk-update-icon-cache 2>/dev/null; then
    gtk-update-icon-cache -f -t /usr/share/icons/hicolor >/dev/null 2>&1 || true
fi
