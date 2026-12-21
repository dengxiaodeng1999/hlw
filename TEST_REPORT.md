# HLW 测试报告

## Android 自动构建

- 结果：成功（GitHub Actions 全部步骤通过）
- Workflow Run：50744471916
- Commit：19484c5bafe0dbe203d6c86b41d8e9f98548eb61
- 构建任务：生成 Android 项目、安装 Flutter 依赖、编译 Release APK、上传构建产物，均成功。
- 构建产物：`hlw-android-apk`（GitHub Actions Artifact）
- Artifact ID：17413218119
- 产物大小：约 20.0 MiB（ZIP）；其中 APK 约 41.6 MiB。
- Artifact 有效期至：2027-03-21（以 GitHub 显示为准）。

## 测试范围与限制

- 已验证：GitHub Actions 云端 Android Release APK 编译成功，APK 文件已生成并可从构建产物下载。
- 尚未验证：Android 实体设备安装、启动、网页登录/支付/上传下载等实际交互。
- iOS：本次工作流没有构建 iOS，也没有完成 iPhone 真机签名与安装测试；需要 macOS/Xcode 和 Apple 签名配置。

因此，本报告记录的是 Android 云端构建成功，不代表 Android/iOS 双平台真机测试全部完成。

## 构建记录

- GitHub Actions：https://github.com/dengxiaodeng1999/hlw/actions/runs/50744471916
- 仓库：https://github.com/dengxiaodeng1999/hlw
