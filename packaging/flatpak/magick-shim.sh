#!/bin/sh
# Stand-in for the two ImageMagick calls of tools/prepare_package_assets.py,
# using tools the GNOME SDK provides (it has no ImageMagick):
#   magick-shim INPUT OUTPUT.png
#   magick-shim INPUT -resize WxH OUTPUT.png
set -eu
case "$#" in
  2)
    case "$1" in
      *.webp) exec dwebp -quiet "$1" -o "$2" ;;
      *) exec ffmpeg -loglevel error -y -i "$1" "$2" ;;
    esac ;;
  4)
    [ "$2" = -resize ] || { echo "Unsupported arguments: $*" >&2; exit 2; }
    w="${3%x*}" h="${3#*x}"
    exec ffmpeg -loglevel error -y -i "$1" -vf "scale=$w:$h:flags=lanczos" -pix_fmt rgba "$4" ;;
  *) echo "Unsupported arguments: $*" >&2; exit 2 ;;
esac
