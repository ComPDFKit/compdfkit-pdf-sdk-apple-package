# 用 SwiftPM 集成 ComPDFKit（iOS）

新版清单只公开一个 SwiftPM 产品 `ComPDFKit`，其中包含 `ComPDFKit`（Core）和 `ComPDFKit_Tools`（Tools）两个二进制模块。**同一个 App target 只需添加一次 `ComPDFKit` 产品**。Swift 文件直接调用哪个模块的 API，就导入哪个模块；同一文件也可以同时导入两者。

**适用范围：** 本文适用于包含单产品清单的 GitHub 分支提交或发布版本。旧远程版本仍按各自的清单解析，不能用来验收新版。

## 1. 在外部 App 中添加 GitHub 远程包

1. 用 Xcode 打开独立的 iOS App 工程，将 App target 的 **Minimum Deployments** 或 **iOS Deployment Target** 设为 **iOS 15.0 或更高**。包清单使用 Swift tools 5.5，要求 Xcode 13 或更新版本。
2. 选择 **File → Add Package Dependencies…**（Xcode 13 为 **File → Add Packages…**），在搜索框输入：

   ```text
   https://github.com/ComPDFKit/compdfkit-pdf-sdk-apple-package
   ```

3. 在 **Dependency Rule** 中选择已包含单产品清单的 GitHub 版本或提交。使用正式标签时，建议选择 **Exact Version** 来固定版本；验收时记录实际解析的提交。
4. 点击 **Add Package**，在产品选择窗口将唯一的 **`ComPDFKit`** 产品添加到 App target。无需单独添加 Tools，也不要手动拖入 XCFramework 或补加 **Embed Frameworks** 条目。
5. 按[官方授权说明](https://www.compdf.com/guides/pdf-sdk/ios/apply-the-license-key)配置你的 SDK License，再运行需要授权的 PDF 功能。不要把实际 License 写进共享教程或公共仓库。

## 2. 在同一个 App 中检查两个模块

### Core：读取 SDK 版本

在 App target 的 Swift 文件中加入下列函数，在 App 启动后调用。

```swift
import ComPDFKit

func printComPDFKitVersion() {
    let version = CPDFKit.sharedInstance().versionNumber
    print("ComPDFKit version: \(version)")
}
```

### Tools：加载 SDK 自带界面

在同一个 App target 中，把下面的控制器设为测试页面，打开它可检查 Tools 的 NIB 加载和视图显示。这是接入检查，不是完整的签署流程。

```swift
import UIKit
import ComPDFKit_Tools

final class ToolsSmokeViewController: UIViewController {
    private var didShowSelector = false

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !didShowSelector else { return }
        didShowSelector = true

        let selector = CDigitalTypeSelectView.loadFromNib()
        selector.frame = view.bounds
        selector.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        selector.show(in: view)
    }
}
```

## 3. 迁移和排查

如果 App target 曾显式选择旧版 `ComPDFKit_Tools` 产品，请在更新远程依赖的同时，将该产品依赖替换为 `ComPDFKit`。如果已选择 `ComPDFKit`，保留它并移除旧的 Tools 产品条目即可。旧版只选过 `ComPDFKit` 的项目可保留该产品依赖。`import ComPDFKit_Tools` 不用改：取消公开的是旧产品，不是 Tools 模块。

| 现象 | 先检查什么 |
| --- | --- |
| 产品列表仍有 `ComPDFKit_Tools`，或只看到 Core API | 检查 `Package.resolved` 里的实际提交是否已包含同时声明两个目标的单产品清单；仅看到 `ComPDFKit` 这个产品名不能确认已升级。 |
| `No such module 'ComPDFKit_Tools'` | 确认解析到了新版清单，并且 `ComPDFKit` 产品已添加到该 Swift 文件所属的 App target。 |
| 同一框架重复链接、出现 `Multiple commands produce` | 移除同一个 target 原有的 CocoaPods 或手工框架链接、嵌入条目，再检查是否仍有旧 SwiftPM 产品条目。 |
| 二进制下载失败或 checksum 不匹配 | 确认可访问 `file.compdf.com`，检查 Xcode 解析日志和所选版本；不要改校验和绕过校验。 |
| Tools 编译通过但页面打不开 | 先确认 App 能启动，再在产物 `Frameworks/ComPDFKit_Tools.framework` 中检查 `CDigitalTypeSelectView.nib` 等资源，并查看 Xcode 控制台。框架打包成功不代表界面已显示。 |

## 4. 外部集成验收清单

单产品清单发布到 GitHub 后，在 SDK 仓库之外的独立 iOS App 中按上面的 URL 接入。**只添加 `ComPDFKit` 产品，在同一个 App target 中验证两个模块。** 本地包、手动嵌入框架、`dump-package` 清单检查以及历史双产品远程版本的构建或运行结果，都不能代替本次远程验收。

| 验收项 | 通过标准 |
| --- | --- |
| 远程解析 | 在独立消费工程中解析依赖，在生成的 `Package.resolved` 中核对官方 GitHub URL 和实际解析的提交，确认该提交包含新版清单；不预填锁定文件，不使用本地覆盖。 |
| 编译与打包 | 同一个 App target 仅依赖 `ComPDFKit` 产品，两个模块均可导入；Xcode 构建成功，App 产物包含 `ComPDFKit.framework` 和 `ComPDFKit_Tools.framework`。 |
| 运行 | 在设备或模拟器上启动同一个 App，确认控制台输出 SDK 版本，并打开测试页面，确认 Tools 数字签名类型选择界面实际显示。 |
| 留存证据 | 记录 Xcode 版本、设备或模拟器系统版本、远程解析的提交、构建结果、Core 控制台输出和 Tools 页面截图；若未完成，注明阻塞阶段。 |
