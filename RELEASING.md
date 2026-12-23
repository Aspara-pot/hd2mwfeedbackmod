# 版本与发布

main 只接收通过严格验证的版本。日常开发在 codex/ 功能分支进行。按 MAJOR.MINOR.PATCH 编号，标签为 v 加完整版本号。现有 v0.4.170 是按历史包重建的工程基线，不表示原始开发历史已导入。

## 更新锁定内容

- 在版本分支同步更新 release.json 的 version、两份 BUILD.json 的 version、manifest.json 的 Name、README、入口脚本中的实际版本标记、layout.json 的 filename 和 CHANGELOG。不得全局替换数字或更改实体 ID、授权与兼容键。
- 维持布局时先调整 layout.json 的文件名，按实际字节更新 release.json 对 layout.json 的 SHA-256 锁；修改测试、打包器或工具时审查 tools.lock.json 及其上层锁。结构发生变化需要单独更新检查器和预期。
- 用 dev 生成候选。逐项审查源输入差异与成员变化，将核准的 sources.json 映射用作 baseline.json，为 layout.json 的 members 更新每项实际解压字节的 sha256，更新两包 sha256 和 release.json 的 packages、locks。不要自动接受失败回放或用未验证包替换基准。
- 用全新编号执行 ci。只允许同一提交的候选与严格构建字节一致时合并。发布主工程须有全部 LFS 对象，不使用 GitHub 自动生成的源码压缩包作交付包。

## 标签与本地交付

在干净检出目录进行。示例使用已有基线标签；新版本在审核后用 git tag -a 创建新的注释标签，不移动已有标签。

```powershell
git status --short
git lfs fsck
python -I -B pipeline.py release --id rel001
```

发布命令要求 HEAD 与 release.json 的 v 标签匹配，构建前后检查工作区，使用新的严格构建与回放。通过后在 .mw/releases/v版本号/构建编号 生成两个原始 ZIP、SHA256SUMS.txt 和 release.json。最后以 PASS local release 为准。失败保留原目录，下次换编号。动作只在本地暂存。

GitHub Actions 对 PR 运行 dev，在 main 上运行 ci，标签要求 release 并保留 7 天供复核，独立作业将校验过的附件写入草稿。人工核对标签、提交、双语包哈希、依赖与已知限制后才发布。回退按上一稳定标签新建检出，校验双语包哈希，保留问题版本的证据。
