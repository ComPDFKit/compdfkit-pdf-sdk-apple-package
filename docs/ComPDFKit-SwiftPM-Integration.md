# Integrate ComPDFKit with Swift Package Manager (iOS)

Add the **`ComPDFKit`** product once to your app target. It includes both `ComPDFKit.framework` (Core) and `ComPDFKit_Tools.framework` (Tools). Swift files can import either module or both. Xcode lists only one product; this is expected.

## Add the package in Xcode

1. Open your iOS app project and set its deployment target to **iOS 15.0 or later**. The package manifest uses Swift tools 5.5 (Xcode 13 or later).
2. Choose **File → Add Package Dependencies…** (**File → Add Packages…** in Xcode 13) and enter:

   ```text
   https://github.com/ComPDFKit/compdfkit-pdf-sdk-apple-package
   ```

3. To verify the single-product integration, set **Dependency Rule** to **Branch** and enter `spm/3.2.1-dual-binary`. The [single-product commit `4e68fd0`](https://github.com/ComPDFKit/compdfkit-pdf-sdk-apple-package/commit/4e68fd08fdfc3a16e08574151f388b30795787a3) is on this branch. This is a validation branch, not a `3.2.1` release tag. For production, pin a published release that includes the single-product manifest.
4. Select **`ComPDFKit`** for your app target and confirm. Do not add either framework manually or create a separate **Embed Frameworks** entry.
5. Follow the [licensing guide](https://www.compdf.com/guides/pdf-sdk/ios/apply-the-license-key) before using features that require a license.

## Use Core and Tools

To verify that Core is available, call this function after the app starts:

```swift
import ComPDFKit

func printComPDFKitVersion() {
    let version = CPDFKit.sharedInstance().versionNumber
    print("ComPDFKit version: \(version)")
}
```

To verify that Tools can load its bundled interface, present this view controller from the same app target. It opens the **Select A Digital ID** view; it does not perform a signature.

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

## Update an existing integration

- Update the existing package dependency rather than adding the repository again. For a branch dependency, use **File → Packages → Update to Latest Package Versions**. For a pinned release, change **Exact Version** to the new published version.
- If your target selected the former `ComPDFKit_Tools` **product**, replace it with `ComPDFKit`. Leave `import ComPDFKit_Tools` statements unchanged: the Tools module is still included.
- If you are migrating from CocoaPods or manually installed XCFrameworks, remove the old dependencies and embedding entries from the same target to avoid duplicate framework copies.

## Verify the remote integration

Use an independent iOS app that resolves the package directly from GitHub. A local package or manually embedded framework does not validate remote integration.

1. Check the GitHub URL, branch or release, and resolved revision in Xcode's generated `Package.resolved`. For branch validation, verify that the revision is `4e68fd0` or a later revision that retains the single-product manifest. Seeing one `ComPDFKit` row in Xcode does not by itself confirm that you have the new revision.
2. Build for an **iOS simulator or device**, not **My Mac**. Check that the new `MyApp.app/Frameworks` directory contains both `ComPDFKit.framework` and `ComPDFKit_Tools.framework`.
3. Run the app. Check the console for the SDK version, then open the Tools test view and confirm that **Select A Digital ID** appears. If the app builds but the view fails to load, inspect the Xcode console and check for `CDigitalTypeSelectView.nib` in the embedded Tools framework.

If `ComPDFKit_Tools` cannot be imported, verify both the resolved revision and the `ComPDFKit` product's target membership. If package downloads fail, check access to `file.compdf.com` and the package resolution log; do not bypass the checksum check.
