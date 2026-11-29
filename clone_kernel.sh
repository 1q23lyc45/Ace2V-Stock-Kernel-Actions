#!/usr/bin/env bash
set -e


echo "=== Starting clone ==="


# ---------------------------------------------------------------------------
# 1. Clone android_kernel_modules_oneplus_mt6983 into the current directory (path="./") first
# ---------------------------------------------------------------------------
echo ">>> [1/3] Cloning android_kernel_modules_oneplus_mt6983 into the current directory..."
git init
git remote add origin https://github.com/1q23lyc45/android_kernel_modules_oneplus_mt6983.git
git fetch origin oos15 --depth=1
git checkout -b oos15 origin/oos15


# ---------------------------------------------------------------------------
# 2. Clone android_kernel_oneplus_mt6983 into path="kernel-5.10"
#    and handle linkfile: dest="kernel_platform/common" src="."
# ---------------------------------------------------------------------------
echo ">>> [2/3] Cloning android_kernel_oneplus_mt6983 into kernel-5.10..."
mkdir -p kernel-5.10
git clone --single-branch --depth=1 --branch 5.10.226 \
    https://github.com/1q23lyc45/android_kernel_oneplus_mt6983.git \
    kernel-5.10

# Create linkfile symlink
echo ">>> Creating linkfile symlink (kernel_platform/common -> ../kernel-5.10)..."
mkdir -p kernel_platform
rm -rf kernel_platform/common
ln -sf ../kernel-5.10 kernel_platform/common




# ---------------------------------------------------------------------------
# 3. Fetch only the specified commit (avoid full clone) - clang/host/linux-x86
# ---------------------------------------------------------------------------
echo ">>> [3/3] Fetching specified commit for clang host linux-x86..."
mkdir -p kernel_platform/prebuilts-master/clang/host/linux-x86
cd kernel_platform/prebuilts-master/clang/host/linux-x86
git init
git remote add origin https://git.codelinaro.org/clo/la/kernelplatform/prebuilts-master/clang/host/linux-x86.git
git fetch origin 0fc3d01a780023469b7acc18c56a9cf5099a6d6c --depth=1
git checkout FETCH_HEAD
cd - > /dev/null


echo "=== All repositories synced and symlinks created! ==="
