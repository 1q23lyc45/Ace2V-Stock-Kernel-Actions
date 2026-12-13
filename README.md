# Ace2V-Stock-Kernel-Actions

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
- **SukiSU Ultra & SuSFS Support**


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

- **Manager & Module Compatibility Note**: Please use **[SukiSU-Ultra Manager v4.0.0](https://github.com/1q23lyc45/SukiSU-Ultra/releases)** along with compatible **SuSFS** userspace/module components matching the integrated kernel patch version. Mismatched versions may cause root management or hiding features to fail or misbehave.
