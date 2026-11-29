# Ace2V-Stock-Kernel-Actions

## Project Overview

This repository provides a high-performance, streamlined kernel build setup tailored primarily for stock ColorOS 13–15 environments on the OnePlus Ace 2V / Nord 3.

> **Warning**: This kernel is primarily designed for **stock ColorOS 13–15** on the OnePlus Ace 2V / Nord 3. **ColorOS 16 and AOSP-based custom ROMs (such as LineageOS 22) are not guaranteed to work**, and flashing across incompatible system versions carries bootloop or brick risks. Please verify your exact ROM and Android/ColorOS base version before flashing!
> *(Renamed from `Ace2V-GKI-Actions` to better reflect its focus on stock ColorOS kernels.)*

## Download & Installation

### 1. Download Pre-built Kernel

You can go directly to this repository's **[Releases](../../releases)** page to download the packaged AnyKernel3 zip archive.

### 2. Build the Kernel Yourself

If you want to customize configurations and compile the kernel yourself:

1. **Fork the Repository**: Click the **Fork** button in the top-right corner to copy this repository to your own GitHub account.
2. **Trigger the Build**: Go to the **[Actions](../../actions)** tab of your forked repository and manually trigger the build workflow.
3. **Download Artifacts**: Once the build completes, download the generated AnyKernel3 zip archive from the workflow run details page.

### 3. Flash the Kernel

After downloading the AnyKernel3 zip archive, you can flash it using either of the following methods:

- Flash directly within the system using [KernelFlasher](https://github.com/fatalcoder524/KernelFlasher/releases).
- Flash via a custom recovery (such as **TWRP**, **CWM**, **OrangeFox**, etc.).

---

## Core Features & Architecture

- **Kernel Security Hardening**
- **BBR Congestion Control**
- **Extended TMPFS Support**
- **IPSet Enhancements**
- **[KernelSU-Next](https://github.com/KernelSU-Next/KernelSU-Next) Support**

---

## Kernel Features & Configuration Guide

### 1. Core Security & System Protection

- **Ghostlock Patch**: Force-integrated and locked at the kernel level to ensure higher-grade system security protection.
- **Kernel-Level Unicode Zero-Width Vulnerability Fix**: Provided as an optional feature. Enable on demand; **Note: Enabling this feature may cause a drop in small-file I/O performance**. Compared to traditional LSPosed module workarounds, enabling the kernel-level fix provided by this repository is recommended when needed.

### 2. Network & Storage Performance Configuration

- **BBRv1 Congestion Control**: Built with BBRv1 support by default. Enabling it during compilation only adds kernel-level support and does not override the default congestion control algorithm at boot. To use it as your primary algorithm in daily usage, configure it automatically at boot via a Magisk script (`service.sh`), or switch it dynamically at runtime using `sysctl` in Termux.
- **Extended TMPFS Support**:
  - `CONFIG_TMPFS_XATTR=y`: Enables TMPFS extended attributes support, allowing user and security extended attributes on in-memory filesystems—typically used for containerized environments (such as Docker) or advanced permission management.
  - `CONFIG_TMPFS_POSIX_ACL=y`: Enables POSIX Access Control Lists (ACL) for TMPFS, allowing finer-grained permission control over in-memory filesystems.
- **IPSet Enhancements** (Optional, enabled via workflow inputs):
  - Enables the core kernel IPSet framework, common Hash and Bitmap set types (such as IP, port, MAC, and network ranges), Netfilter match and target actions (such as `CONFIG_NETFILTER_XT_SET`), as well as IPv6 NAT and TTL/HL adjustment support. Designed to support complex firewall rules, split-tunneling proxies, and network policy routing optimizations.

### 3. Root & KernelSU-Next Management

- **KernelSU-Next Integration** (Optional, disabled by default; enabled via workflow inputs):
  - Integrates **KernelSU-Next (`v1.1.1`)** directly into the kernel on demand to provide kernel-level root management without modifying the system partition. Disabled by default to keep stock builds clean.
  - **Manager Compatibility Note**: Please use the matching **[KernelSU-Next v1.1.1 Manager](https://github.com/KernelSU-Next/KernelSU-Next/releases/tag/v1.1.1)**. Newer versions of the manager app are incompatible with this kernel integration.

---

## Author's Notes

Feel free to open Issues to report bugs, and Pull Requests from developers to help maintain the project are warmly welcomed! This repository focuses on extreme minimalism and smooth performance primarily for **stock ColorOS 13–15** on the OnePlus Ace 2V / Nord 3. Please double-check your ROM environment before flashing (ColorOS 16 and AOSP are not guaranteed to work).
