set -euo pipefail
mkdir -p out
for target in linux/amd64 linux/arm64 darwin/amd64 darwin/arm64 windows/amd64 windows/arm64; do
  os=${target%/*}; arch=${target#*/}
  name="muhssg_${VERSION}_${os}_${arch}"
  bin=muhssg; [ "$os" = windows ] && bin=muhssg.exe
  mkdir -p "build/$name"
  CGO_ENABLED=0 GOOS=$os GOARCH=$arch go build -trimpath \
    -ldflags "-s -w -X main.version=${VERSION}" -o "build/$name/$bin" .
  cp LICENSE README.md "build/$name/"
  if [ "$os" = windows ]; then
    (cd build && zip -qr "../out/$name.zip" "$name")
  else
    tar -C build -czf "out/$name.tar.gz" "$name"
  fi
done
(cd out && sha256sum * > checksums.txt)
(cd out && sha256sum -c checksums.txt)
for f in out/*.zip; do unzip -tq "$f"; done
for f in out/*.tar.gz; do tar tzf "$f" >/dev/null; done
mkdir -p "$RUNNER_TEMP/download/$VERSION"
cp out/* "$RUNNER_TEMP/download/$VERSION/"
MUHSSG_DOWNLOAD_BASE="file://$RUNNER_TEMP/download" sh install.sh --version "$VERSION" --dir "$RUNNER_TEMP/installed"
"$RUNNER_TEMP/installed/muhssg" version | grep -F "$VERSION"
