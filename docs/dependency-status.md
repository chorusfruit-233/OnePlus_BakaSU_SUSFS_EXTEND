# OP13 ColorOS 17 构建依赖

2026-12-27 核对了以下构建依赖。当前目标为 `PJZ110_17.0.1.202(CN01)` / android15-6.6.118。两条项目上游的最新提交均已合入 `main`。

| 上游 / 依赖 | 核对的提交或版本 |
| --- | --- |
| huangdihd/OnePlus_BakaSU_SUSFS | `e5bc3d49eddbf36ca0f258c216f4952a581df1c0` |
| WildKernels/OnePlus_KernelSU_SUSFS | `215e7674c9df4386151c033afa3c0e27183e4efd` |
| Baka-SU/BakaSU main | `591cb52819a0c2fb5f4e3d1cf239eba5a201a842`，v1.0.0 / 35353 |
| tiann/KernelSU main | `11cfc23265e6ba30b03134492932e062aed378ba`，32783 |
| KernelSU 备用构建 | `a142d89611cdc1accbb633da050fee30673f4a2b`，32777 |
| simonpunk/susfs4ksu gki-android15-6.6 | `07b2a14499589df95de0cec1acb9d65054ba118e`，v2.4.0 |
| WildKernels/kernel_patches main | `7f5ba866e73342202c57ab5ad5f158dc293a504b` |
| vc-teahouse/Baseband-guard main | `48d9fdea643bcb41d204541400e9d8656b97a54f` |
| huangdihd/AnyKernel3 gki-2.0 | `ea531d03965f702a45e1b0ab7c5db8d196c975c3` |
| Hybrid Mount VFS | v6.3.0 / `7eee62df700f66d6f2cb59e0dfd5cf2086ec48b5`，归档 SHA-256 `af2217203268408c67e3158b90f8664124765426708c6b0f49182c61ac32b376` |
| OnePlusOSS OP13 common / modules & DT | `e1b346b6b4f4096eb342ae3684838a942fd6f6c4` / `d50b305f7da9e14715a25120a4ac7b1a4b8b97c3` |
| OnePlusOSS OP13 vendor kernel | `6028f47faddaa27700f8dd3a1d83906ea8f27170` |
| OnePlusOSS kernel_manifest oneplus/sm8750 | `f8e50677874c65b6da41057d2f39be7b4ef3c08a` |
| 官方 manifest 的 build-tools / Android Clang | `434f141b6d22a773a163fa9c707b19b4d254d989` / `b099698c583b8361ca771f3cc8d6af6f729f39b3` |
| 实际编译器 | ZyC Clang `19.0.0git-20240723-release`，当前 19 系列的最终标签 |
| linux-firmware | 发布 `20261224` / `6569e83cfaab540272bc7ae4a28957a00e9f8d1a`，Git 根树与 WHENCE 哈希已复核 |
| wireless-regdb / ZD1211 | `2026.09.03` / `1.5`，保留 `2023.09.01` 监管数据库以匹配旧签名证书 |
| kconfiglib | PyPI `14.1.0` |
| GitHub Actions | checkout `v7.0.1`、cache `v6.1.0`、setup-python `v7.1.0`、github-script `v9.0.0`、upload-artifact `v7.0.2`、download-artifact `v8.0.2` |
| OpenCode GitHub Action | 带 `github/action.yml` 的最新版本 `v1.19.6` |

本轮合入 WildKernels 的 20 个提交，采用构建超时、缓存故障回退、依赖预下载、Droidspaces 原厂设备号顺序和 ABI 对比。仍只维护一加 13 的 C17 配置。原厂 66 项 CRC 不匹配时停止打包，GKI 和上次同类发布的符号差异另存为 `abi-symvers.tar.gz`，仅供核对。上次发布没有该附件时跳过自动跨版本比较。

BakaSU 主线新增 12 个提交。KernelSU 主线新增 8 个提交，但 32783 和当前 SUSFS 的 Android 15 / 6.6 正式与开发分支均有补丁冲突。备用构建默认选用能完整应用该补丁的最新提交 32777，指定其他提交时校验实际签出结果及补丁完整性。BakaSU 使用自己的内核集成，无需应用此 KernelSU 补丁。

管理器的开发版归档按内核提交匹配，并校验 GitHub 公布的 SHA-256。跨仓库下载受限时可通过 nightly.link 获取同一份公开归档，校验失败则不附加 APK。OpenCode CLI v2.6.7 缺少工作流调用的 `github/action.yml`，保留兼容的 Action 版本。

分支跟踪依赖以每次构建实际解析结果为准。Hybrid Mount 与固件归档在构建时校验，Release 附实编刷机包的 SHA-256 与来源提交。[上次发布的依赖核对](https://github.com/chorusfruit-233/OnePlus_BakaSU_SUSFS_EXTEND/blob/9a120216b393607a56e8f8db1982306da4815d9b/docs/dependency-status.md)
