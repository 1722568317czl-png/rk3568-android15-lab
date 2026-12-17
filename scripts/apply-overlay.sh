set -euo pipefail
SDK="${1:-$HOME/workspace/Android15}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cp -a "$HERE/overlay/." "$SDK/"
echo "overlay applied to $SDK"
echo "next: source build/envsetup.sh && lunch 2 && ./build.sh -K -J16 && ./build.sh -A -J16 && ./build.sh -u -J16"