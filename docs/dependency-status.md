# OP13 ColorOS 17 构建依赖

2026-12-19 核对了以下构建依赖。当前目标为 `PJZ110_17.0.1.202(CN01)` / android15-6.6.118。两条项目上游的最新提交均已合入 `main`。

| 上游 / 依赖 | 核对的提交或版本 |
| --- | --- |
| huangdihd/OnePlus_BakaSU_SUSFS | `e5bc3d49eddbf36ca0f258c216f4952a581df1c0` |
| WildKernels/OnePlus_KernelSU_SUSFS | `d86cbd644e3af53f2a4a5fe3f945acf6156f9fcd` |
| Baka-SU/BakaSU main | `5a0e8dd6cbfe62690d8060a3c3e98d35fe686eac`，v1.0.0 / 35341 |
| tiann/KernelSU main | `aa2bf79f14b2ccb416f6e9cf5cc7ff3d76210e15`，32775 |
| simonpunk/susfs4ksu gki-android15-6.6 | `5391c3b97e52e2b3554893cec6ee57f9f921dd61`，v2.4.0 |
| WildKernels/kernel_patches main | `14baf6a7b405cb60405cbbed4dfa6909003cca33` |
| vc-teahouse/Baseband-guard main | `48d9fdea643bcb41d204541400e9d8656b97a54f` |
| huangdihd/AnyKernel3 gki-2.0 | `ea531d03965f702a45e1b0ab7c5db8d196c975c3` |
| Hybrid Mount VFS | v6.2.6 / `0a047415b795e760bfdb84e98ef7d4b653485c50`，归档 SHA-256 `ab2f2d47c62516eb7c46627e782e563c5a7430dab338ef751cfc07d49a0154b3` |
| OnePlusOSS OP13 common / modules & DT | `e1b346b6b4f4096eb342ae3684838a942fd6f6c4` / `d50b305f7da9e14715a25120a4ac7b1a4b8b97c3` |
| OnePlusOSS OP13 vendor kernel | `6028f47faddaa27700f8dd3a1d83906ea8f27170` |
| OnePlusOSS kernel_manifest oneplus/sm8750 | `f8e50677874c65b6da41057d2f39be7b4ef3c08a` |
| 官方 manifest 的 build-tools / Android Clang | `434f141b6d22a773a163fa9c707b19b4d254d989` / `b099698c583b8361ca771f3cc8d6af6f729f39b3` |
| 实际编译器 | ZyC Clang `19.0.0git-20240723-release`，当前 19 系列的最终标签 |
| linux-firmware | 发布 `20261124` / `c46910a4cbd8332ac45205424c5383dfbcb99ac5`，Git 根树与 WHENCE 哈希已复核 |
| wireless-regdb / ZD1211 | `2026.09.03` / `1.5`，保留 `2023.09.01` 监管数据库以匹配旧签名证书 |
| kconfiglib | PyPI `14.1.0` |
| GitHub Actions | checkout `v7.0.1`、cache `v6.1.0`、setup-python `v7.1.0`、github-script `v9.0.0`、upload-artifact `v7.0.2`、download-artifact `v8.0.2` |
| OpenCode GitHub Action | 带 `github/action.yml` 的最新版本 `v1.19.6` |

本轮合入了上游的 APT 重试、源码归档下载修复、模块缓存处理和按提交匹配管理器的发布逻辑。USB 连接自动切换 ADB 会改写系统设置，C17 默认关闭该选项。二进制模块按目标系统版本匹配。内核符号相关的 Kconfig 选项采用所选 Root 分支的默认值。

BakaSU 和 KernelSU 分别新增 37 和 27 个提交，SUSFS 更新了内核与 KernelSU 两套补丁。Hybrid Mount 主分支新增的两次提交只涉及依赖与审计流程，内建 VFS 驱动继续使用最新版 v6.2.6。OpenCode CLI v2.6.4 缺少当前工作流调用的 `github/action.yml`。

分支跟踪依赖以每次构建实际解析结果为准。Hybrid Mount 与固件归档在构建时校验，Release 附实编刷机包的 SHA-256 与来源提交。[上次发布的依赖核对](https://github.com/chorusfruit-233/OnePlus_BakaSU_SUSFS_EXTEND/blob/b3531b99727ddcf243998876589d8204ad5c389e/docs/dependency-status.md)
