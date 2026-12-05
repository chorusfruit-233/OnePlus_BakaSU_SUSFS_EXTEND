# OP13 ColorOS 17 构建依赖

2026-12-05 核对了以下构建依赖。当前目标为 `PJZ110_17.0.1.202(CN01)` / android15-6.6.118。两条项目上游的最新提交均已合入 `main`。

| 上游 / 依赖 | 核对的提交或版本 |
| --- | --- |
| huangdihd/OnePlus_BakaSU_SUSFS | `4cdf2311bc02555da0898a7de187cd63e239ff12` |
| WildKernels/OnePlus_KernelSU_SUSFS | `34eae44087999a2d5d1371b3fb1551fad711d32b` |
| Baka-SU/BakaSU main | `8b98ae9133db451b18069e162fd888742f7d2dd3`，35304 |
| tiann/KernelSU main | `3435170b47730b49f13ef7523db479bb6ea727d0`，32748 |
| simonpunk/susfs4ksu gki-android15-6.6 | `4f030429ac86e832948578010e163ff07914a321`，v2.4.0 |
| WildKernels/kernel_patches main | `70c394f16d82b0f85a4f07617630d82dde6d203c` |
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

BakaSU 和 KernelSU 分别新增 19 和 13 个提交。SUSFS 更新了 KernelSU 集成补丁和 `fs/susfs.c`，android15-6.6 内核补丁沿用原版本。上游 OpenCode CLI v2.4.5 缺少现有工作流调用的 Action 入口。公开 OnePlusOSS 与工具链版本沿用当前源码清单。

分支跟踪依赖以每次构建实际解析结果为准。Hybrid Mount 与固件归档在构建时校验，Release 附实编刷机包的 SHA-256 与来源提交。[上次发布的依赖核对](https://github.com/chorusfruit-233/OnePlus_BakaSU_SUSFS_EXTEND/blob/3ed31c178d711312ea350f04c3752683113c748d/docs/dependency-status.md)
