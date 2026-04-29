#!/bin/bash
SIZE=$(du -sh /var/cache/pacman/pkg/ | cut -f1)
echo "Clearing pacman cache ($SIZE)..."
rm -rf /var/cache/pacman/pkg/*

echo "Clearing user cache..."
for user_dir in /home/*; do
	if [ -d "$user_dir/.cache" ]; then
		SIZE=$(du -sh "$user_dir/.cache" | cut -f1)
		echo "Clearing cache for $(basename "$user_dir") ($SIZE)..."
		rm -rf "$user_dir"/.cache/*
	fi
done

echo "Vacuuming journals..."
journalctl --vacuum-time=1week
