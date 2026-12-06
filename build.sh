#!/bin/sh
set -eu
umask 022

cd "$(dirname "$0")"
version=0.1.0
staging=$(mktemp -d)
trap 'rm -rf "$staging"' EXIT HUP INT TERM

catalog="$staging/esrgo-course-catalog"
examples="$staging/esrgo-course-examples"
mkdir -p "$catalog/DEBIAN" "$catalog/usr/bin" \
  "$examples/DEBIAN" "$examples/usr/share/esrgo-course-catalog" dist

cat > "$catalog/DEBIAN/control" <<EOF
Package: esrgo-course-catalog
Version: $version
Section: education
Priority: optional
Architecture: all
Maintainer: ESRgo <ESRgo@users.noreply.github.com>
Depends: awk
Suggests: esrgo-course-examples
Description: List example courses and their suggested study order
 Small command-line Debian packaging demonstration for ESRgo.
EOF

cat > "$examples/DEBIAN/control" <<EOF
Package: esrgo-course-examples
Version: $version
Section: education
Priority: optional
Architecture: all
Maintainer: ESRgo <ESRgo@users.noreply.github.com>
Enhances: esrgo-course-catalog
Description: Example course data for the ESRgo catalog
 Fictional sample records for demonstrating a separate data package.
EOF

install -m 755 src/esrgo-course-catalog "$catalog/usr/bin/esrgo-course-catalog"
install -m 644 data/courses.tsv "$examples/usr/share/esrgo-course-catalog/courses.tsv"

for package in esrgo-course-catalog esrgo-course-examples; do
  dpkg-deb --root-owner-group --build "$staging/$package" "dist/${package}_${version}_all.deb"
done
