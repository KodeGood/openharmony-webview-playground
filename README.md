# OpenHarmony Webview Playground

The OpenHarmony WebView Playground demonstrates how to embed custom Chromium libraries inside an OpenHarmony application.
This allows deploying a custom Chromium build without replacing system libraries.

Note: This feature This supports only single-process rendering mode.

## Prerequisites

- Ubuntu 24.04 or later (or compatible Linux distribution)
- OpenHarmony 6.0 SDK
- HiHope HH-SCDAYU200 development board (or compatible device)
- OpenHarmony 6.0 arm64 image flashed on the device
- `python3`
- `npm`
- `nodejs`

## Building Chromium libraries

### 1. Create the Development Environment for Building Chromium

Create and enter the directory where Chromium will be placed:

```
mkdir chromium && cd chromium
git clone https://github.com/KodeGood/openharmony-dev-sdk.git
openharmony-dev-sdk/openharmony-dev-create
openharmony-dev-sdk/openharmony-dev-enter
```

### 2. Fetch Chromium Source Code

```
repo init -u https://gitcode.com/openharmony-tpc/manifest -b 132_trunk_6.0-Release -m developer.xml --no-repo-verify
repo sync -c
repo forall -c 'git lfs pull'
```

### 3. Download Prebuilt Toolchains and SDK

```
./prebuilts_download.sh
```

### 4. Build Chromium Libraries for OpenHarmony

```
./build_arkweb.sh -t w -A rk3568_64
./sign.sh rk3568_64
```

This produces:

```
src/out/rk3568_64/arkweb/NWeb-rk3568_64.hap
```

## Building Webview Playground Sample Application

Perform the following steps outside the Chromium container development environment.

### 1. Install OpenHarmony SDK

Download the OpenHarmony 6.0 SDK from the official OpenHarmony website. See [OpenHarmony-v6.0-release.md](https://gitee.com/openharmony/docs/blob/master/en/release-notes/OpenHarmony-v6.0-release.md) for more details.

Install the SDK using the provided script:

```bash
tools/install-ohos-sdk.sh <openharmony-sdk-package>/ohos-sdk-windows_linux-public.tar.gz linux <target-directory>
```

Add the following environment variables to your shell profile (e.g., `~/.bashrc` or `~/.zshrc`):

```bash
export OHOS_BASE_SDK_HOME=<path-to-your-openharmony-sdk>
export OHOS_SDK_NATIVE=${OHOS_BASE_SDK_HOME}/20/native
export OHOS_SDK_TOOLCHAINS=${OHOS_BASE_SDK_HOME}/20/toolchains
export PATH=$PATH:$OHOS_SDK_TOOLCHAINS:$OHOS_SDK_NATIVE/llvm/bin
```


###  2. Import Chromium Libraries


```
tools/import_nweb_hap.sh <path_to_chromium_source>/src/out/rk3568_64/NWeb-rk3568_64.hap
```

### 3. Build the Webview Playground Sample Application

```
./hvigorw assembleHap
./install-webview-playground
./launch-webview-playground
```

*Notes*

- Ensure your device is connected and visible to hdc before running installation scripts.
- Single-process mode means the application and rendering logic run within the same process
