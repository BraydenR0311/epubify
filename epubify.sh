#!/bin/bash

DEFAULT_NOOK_DIR="/run/user/1000/gvfs/mtp:host=BarnesAndNoble_BNRV1300_5043010041317009/Internal shared storage/NOOK"
cd "$HOME/Downloads/"


log() {
	echo "$*" >&2
}

die() {
	log "$*"
	exit 1
}

finish() {
	log "$*"
	exit 0
}

convert_and_send_to_nook() {
	acsmdownloader "$1" || die "Error: Can't convert $1."
	epub_file="$(ls -t1 $HOME/Downloads/*.epub 2>/dev/null | head -n1)"
	[ -f "$epub_file" ] || die "Error: File $epub_file not found. Can't send to Nook."
	cp "$epub_file" "$nook_dir"
	if [ $? -eq 0 ]; then
		finish "Sent $epub_file to Nook!"
	else
		die "Error: Failed to send $epub_file to Nook."
	fi
}

case "${1:-}" in
    -h|--help)
        cat <<'EOF'
Usage: epubify [FILE]
Convert .acsm to .epub and send to Nook. If FILE isn't passed, search $HOME/Downloads for the latest .acsm file. If none are found, the file must be provided manually.
EOF
        exit 0
        ;;
esac

while getopts "d:" opt; do
	case "$opt" in
		d) nook_dir="$OPTARG" ;;
	esac
done


[ -d "$nook_dir" ] || die "Error: Can't find Nook. Is it plugged in?"

if [ $# -gt 0 ]; then
	convert_and_send_to_nook "$1"
fi


to_convert="$(ls -t1 $HOME/Downloads/*.acsm 2>/dev/null | head -n1)"

if [ -n "$to_convert" ]; then
	read -p "$to_convert found. Send to nook as epub? (Yn)" response
	case "$response" in
	    ""|[Yy])
		convert_and_send_to_nook "$to_convert"
		;;
	    *)
		;;
	esac
fi

read -p "Choose a file to convert: " to_convert
convert_and_send_to_nook "$to_convert"
