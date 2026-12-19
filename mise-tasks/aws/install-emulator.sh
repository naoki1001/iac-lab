#!/usr/bin/env bash
#MISE description="Install AWS Emulator"

set -euo pipefail

INSTALL_PATH="$AWS_EMULATOR_PATH/$AWS_EMULATOR_VERSION"
echo "Checking installed AWS Emulator..."
if [[ -x "$INSTALL_PATH/bin/aws-emulator" ]]; then
  echo "$INSTALL_PATH already exists."
  exit 0
fi

mkdir -p "$AWS_EMULATOR_PATH"
WORK_DIR="$(mktemp -d -p "$AWS_EMULATOR_PATH")"
trap 'rm -rf -- "$WORK_DIR"' EXIT
cd "$WORK_DIR"

export GNUPGHOME="$WORK_DIR/gnupg"
mkdir -m 700 "$GNUPGHOME"

arch="$(dpkg --print-architecture)"
case "$arch" in
  "amd64" | "arm64")
    ;;
  *)
    echo "Unsupported architecture: $arch" >&2
    exit 1
    ;;
esac

BASE_URL=https://downloads.aws.com/aws-emulator/packages/aws-emulator/LTS
PACKAGE_FILE="aws-emulator_${AWS_EMULATOR_VERSION}-1_${arch}.deb"

echo "Downloading AWS Emulator..."
curl -fsSLO "$BASE_URL/$PACKAGE_FILE"
curl -fsSLO "$BASE_URL/$PACKAGE_FILE.sig"
curl -fsSLo aws-publishing.asc https://downloads.aws.com/keys/gpg/current.asc

echo "Verifying package signature..."
gpg --import aws-publishing.asc

FINGERPRINT="98BCF336A3BE53B734E967C52E5BF49BD940F624"
gpg --assert-signer "$FINGERPRINT" \
  --verify "$PACKAGE_FILE.sig" "$PACKAGE_FILE"

echo "Extracting package..."
dpkg-deb --extract "$PACKAGE_FILE" extracted

cd "$WORK_DIR/extracted/opt/aws-emulator/bin"
test -x aws-emulator
./aws-emulator -v

mv -T "$WORK_DIR/extracted/opt/aws-emulator" "$INSTALL_PATH"

echo "AWS Emulator $AWS_EMULATOR_VERSION installed successfully."
