#!/bin/sh
set -e

passwd_file=$PASSWORD_FILE
admin_passwd_file=$ADMIN_PASSWORD_FILE

# Copy default file
if [ ! -f /etc/cups/cupsd.conf ]; then
	install -o root -g lp -m 0640 /etc/cups/cupsd.conf.docker /etc/cups/cupsd.conf
fi

# Create users
if [ -f "$passwd_file" ]; then
	cut -d : -f 1 "$passwd_file" | while read user; do
		adduser -D -H -s /sbin/nologin "$user" || true
	done

	chpasswd <"$passwd_file" >/dev/null 2>&1
fi

# Create admins
if [ -f "$admin_passwd_file" ]; then
	cut -d : -f 1 "$admin_passwd_file" | while read user; do
		adduser -D -H -s /sbin/nologin "$user" || true
		adduser "$user" lpadmin
	done

	chpasswd <"$admin_passwd_file" >/dev/null 2>&1
fi

exec /usr/sbin/cupsd -f "$@"
