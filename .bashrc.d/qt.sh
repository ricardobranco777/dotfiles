
# Useful if you have unprivileged user namespaces disabled and if you use KDE apps
#
# From https://doc-snapshots.qt.io/qtwebengine/qtwebengine-platform-notes.html#sandboxing-support
#
# Setuid sandboxes are not needed if anonymous namespaces are available, but can used instead when
# the instructions above are not possible. Qt WebEngine does not ship with a setuid sandbox, but
# you can set the environment variable CHROME_DEVEL_SANDBOX to a setuid sandbox binary from a Chrome
# or Chromium install, and that can be used if anonymous namespaces are blocked.

for f in /opt/google/chrome/chrome-sandbox ; do
	if [ -u "$f" ] ; then
		export CHROME_DEVEL_SANDBOX="$f"
	fi
done
unset f
