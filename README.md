# ComPDF SDK for Apple (Swift Package Manager)

As part of the KDAN ecosystem, [ComPDF SDK for Apple](https://github.com/ComPDFKit/compdfkit-pdf-sdk-apple-package) helps you integrate the Swift-based ComPDF PDF Library into iOS applications through Swift Package Manager.

It provides a straightforward package-based distribution path for teams that want native iOS PDF capabilities without maintaining manual framework integration steps.

> If you find ComPDF SDK useful, please consider giving us a ⭐ **Star** on GitHub — it helps us grow and improve! Got questions or ideas? Join the conversation in our [Discussions](https://github.com/ComPDFKit/compdfkit-pdf-sdk-apple-package/discussions).

**Why ComPDF SDK Apple Package?**

* **Easy to Integrate:** Integrate PDF functionalities easily with our powerful SDK and clear documentation and guides with few lines of code.
  
* **Fully Customizable UI:** Design a unique interface for your products with fully customizable UI source code by a high-performing SDK.
  
* **[Comprehensive PDF Features:](https://www.compdf.com/pdf-sdk/features-list?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit)** Supports generation, viewing, annotation, page editing, content editing, conversion, OCR, redaction, signing, forms, parsing, measurement, compression, comparison, color separation, batch processing, and more.
  
* **Faster Time-to-Market:** Comprehensive SDK libraries save your time and expenses and roll out your applications and projects.
  
* **High-quality Service:** We provide 24/7 professional one-to-one technical support, including onsite service and remote assistance via phone and email.
  

## Table of Contents


- [Supported Features](#supported-features)
- [Requirements](#requirements)
- [Apply the License Key](#apply-the-license-key)
- [How to Make an iOS PDF Editor with Swift Package Manager](#how-to-make-an-ios-pdf-editor-with-swift-package-manager)
- [Add Required Permissions](#add-required-permissions)
- [Free Trial and License](#free-trial-and-license)
- [Support](#support)
- [Changelog](#changelog)
- [Related](#related)


## Supported Features

**Viewer**: Fast and smooth PDF rendering and viewing

* Display Modes - single/double page, vertical & horizontal scrolling, cover mode, crop mode
* Text Search & Selection
* PDF Navigation - outlines, bookmarks

**Annotations**:

* Notes - add longer comments with adjustable icon shape and color

* Ink - freehand drawing with customizable color, opacity, line thickness

* Text - add, move, resize text directly on page

* Inspector - adjust annotation looks (line styles, borders, colors, opacity, font)

* Comment on Annotations and Update Status

* Import & Export & Flatten Annotations (XFDF, FDF, JSON)

* Highlight, Underline, Strikeout, Squiggly

* Shapes - Rectangle, Oval, Line, Arrow, Polygon, Polyline, Cloud

* Stamps, Sound, Movie, File Attachment, Link, Distance, Perimeter, Area

**Forms**:

* Process fillable and static PDF forms

* Form filling, form creation, form flattening

**Document Editor**:

* Page manipulation - insert, delete, rotate, reorder, extract, crop

* Split PDF, Merge PDF

**Content Editor**: Edit PDF text and images directly like in Word

**Security**:

* Encryption - set open password, permission password

* Restrict printing, copying, editing

**Signatures**:

* Electronic Signatures - draw, type, image signatures

* Digital Signatures - certificate-based signature validation

**Watermark:**

* Add Text or Image Watermarks

* Delete Watermarks

* Customize Watermarks

**OCR:**

* AI OCR

* Recognize Tables, Graphics, Images

* Support recognition in 80+ Languages

**Compare Documents**: Side-by-side document comparison to highlight differences

**Redaction**: Permanently remove sensitive content from PDFs

**Measurement**: Distance, area, perimeter measurement tools

**Compress**: Optimize and reduce PDF file size

**PDF/A, PDF/X, PDF/E, PDF/UA**: Standards compliance for archiving, printing, engineering, and accessibility

**Convert Files**:

* Convert PDF to Word, Excel, PPT, HTML, CSV, images (PNG,JPEG, JPEG, JPEG2000, BMP, TIFF, TGA, GIF), RTF, TXT, JSON, XML, markdown, searchable PDF, searchable OFD.

* Convert images (PNG,JPEG, JPEG, JPEG2000, BMP, TIFF, TGA, GIF) to Word, Excel, PPT, HTML, CSV, RTF, TXT, JSON, XML.

* Convert Word, Excel, PPT, HTML, CSV, PNG, RTF, TXT to PDF

**UI Customization**:

* Toolbar Customization

* UI Personalization

* Ready-Made UI Options

* Out-of-the-box Source Code

## Requirements

- iOS 15.0 or later as the app target’s deployment target.
- [Xcode](https://developer.apple.com/xcode/) 13.0 or later (Swift tools version 5.5 or later).

## Apply the License Key

ComPDF SDK for Apple supports flexible licensing options, including online and offline licenses. You can apply for a [free trial license](https://www.compdf.com/pricing?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) on our website or contact [our sales team](mailto:support@compdf.com) to get the offline license. Each license is only valid for a root domain name and any of its subdomains. However, any documents, sample code, or source code distribution from the released package of ComPDF SDK to any third party is prohibited.

To learn how to [copy and apply the license key](https://www.compdf.com/guides/pdf-sdk/ios/apply-the-license-key?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) and more details about our license, please visit our comprehensive documentation.



## How to Make an iOS PDF Editor with Swift Package Manager
It's easy to embed ComPDF into an iOS application with a few lines of Swift or Objective-C code. Take a few minutes to get started.

The following sections explain how to run integration with Swift Package into your project


## Creating a New Xcode Project

1. Open Xcode and select **File** > **New** > **Project…** to create a new project for your application:

   <img src="image/1.png" style="zoom:50%;" />

2. Choose the **App** template for your project:

   <img src="image/2.png" style="zoom:50%;" />

3. When prompted, enter your app name (ComPDFKit-Demo) and your organization identifier (com.example) and choose **Storyboard** for the interface:

   <img src="image/3.png" style="zoom:50%;" />

4. Click **Next** and select the location to save the project.

5. Click **Create** to finish.

   

## Integrate ComPDFKit Apple Package into SPM

1. Open your app project in Xcode and choose **File** > **Add Package Dependencies…** (**File** > **Add Packages…** in Xcode 13).
2. Enter the official repository URL in the search field:

   ```text
   https://github.com/ComPDFKit/compdfkit-pdf-sdk-apple-package
   ```

3. Under **Dependency Rule**, choose a published version that contains the product you need, then click **Add Package**.
4. In the product selection dialog, add one of these products to your app target:
   - **`ComPDFKit`** for the core PDF SDK only. Use `import ComPDFKit` in Swift files that call Core APIs.
   - **`ComPDFKit_Tools`** for Tools and the core PDF SDK. This product already includes `ComPDFKit`; do not add the Core product separately to the same app target. Use `import ComPDFKit_Tools` for Tools APIs and `import ComPDFKit` in files that also call Core APIs.

### Verify the development branch

To verify the local `spm/3.2.1-dual-binary` branch before release, use **Add Local…** in Xcode’s package dialog and select the repository checkout with that branch active. Choose the product for your app target as described above. This checks the branch contents and does not require a published `3.2.1` tag.

### Migrate from another installation method

Before adding the Swift package, remove any previous ComPDFKit or ComPDFKit_Tools installations from the same app target, including CocoaPods dependencies and manually linked or embedded XCFrameworks. If switching an existing SwiftPM integration from `ComPDFKit` to `ComPDFKit_Tools`, replace the Core product rather than keeping both. This avoids linking or embedding the same framework twice.

## Display a PDF Document

After adding the package product and applying your license key, use `import ComPDFKit` in your Swift source to build a simple PDF viewer. The same Core APIs are available whether you selected `ComPDFKit` or `ComPDFKit_Tools`.

1. Prepare a test PDF file, drag and drop it into the newly created **PDFView** project. By this way, you can load and preview the local PDF document using `NSBundle`. The following image shows an example of importing a PDF document named `Online5` into the project.

   <img src="image/2-7-2.jpg" style="zoom:50%;" />

   

2. Create a `CPDFDocument` object through **NSURL**, and create a `CPDFView` to display it. The following code shows how to load PDF data using a local PDF path and display it by `CPDFView`.

   ```swift
   guard let filePath = Bundle.main.path(forResource: "Online5", ofType: "pdf") else { return  }
   let url = URL(fileURLWithPath: filePath)
   let document = CPDFDocument(url: url)
   
   let rect = self.view.bounds
   let pdfView = CPDFView(frame: self.view.bounds)
   pdfView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
   pdfView.document = document
   ```

3. Add the created `CPDFView` to the view of the current controller. The sample code shows below.

   ```swift
   self.view.addSubview(pdfView)
   ```

   The code shown here is a collection of the steps mentioned above:

   ```swift
   override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
           
        guard let filePath = Bundle.main.path(forResource: "Online5", ofType: "pdf") else { return  }
        let url = URL(fileURLWithPath: filePath)
        let document = CPDFDocument(url: url)
   
        let rect = self.view.bounds
        let pdfView = CPDFView(frame: self.view.bounds)
        pdfView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        pdfView.document = document
        self.view.addSubview(pdfView)
   }
   ```

4. Connect your device or simulator, and use shortcut **Command_R** to run the App. The PDF file will be opened and displayed.

   <img src="image/2-7-3-swift.jpg" style="zoom:50%;" />


## Add Required Permissions

Before using SDK features that access the camera, microphone, or photo library, add the corresponding usage descriptions to your app target’s **Info** settings (`Info.plist`), as shown below.

<img src="image/7.png" style="zoom:50%;" />

```objective-c
<key>NSCameraUsageDescription</key>
<string>Your consent is required before you could access the function.</string>

<key>NSMicrophoneUsageDescription</key>
<string>Your consent is required before you could access the function.</string>

<key>NSPhotoLibraryAddUsageDescription</key>
<string>Your consent is required before you could access the function.</string>

<key>NSPhotoLibraryUsageDescription</key>
<string>Your consent is required before you could access the function.</string>
```

## Free Trial and License

[ComPDF SDK](https://www.compdf.com/?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) offers a **30-day free trial** so you can evaluate core PDF capabilities in your own application.

To get started:

1. Apply for a [free trial](https://www.compdf.com/pricing?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit)
2. Review supported trial features and licensing details
3. Follow the integration and [license steps](https://www.compdf.com/guides/pdf-sdk/ios/apply-the-license-key?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) to activate the SDK in your project

For custom deployments, advanced features, or volume licensing, please [contact our sales team](https://www.compdf.com/contact-sales?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit)

## Support

[ComPDF](https://www.compdf.com/?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) has a professional R&D team that produces comprehensive technical documentation and guides to help developers. Also, you can get an immediate response when reporting your problems to our support team.

* For detailed information, please visit our [Guides](https://www.compdf.com/guides/pdf-sdk/ios/overview?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) page.
* For technical assistance, please reach out to our [Technical Support](https://www.compdf.com/support?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit).
* To get more details and an accurate quote, please contact our [Sales Team](https://www.compdf.com/contact-sales?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) or [send an email](mailto:support@compdf.com).


## Changelog

Keep up with the latest updates, improvements, and bug fixes for ComPDF SDK for iOS: [View iOS Changelog](https://www.compdf.com/pdf-sdk/changelog-ios?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit).

## Related

* More Guides:
  
  - [API Reference for ComPDF SDK (iOS)](https://developers.compdf.com/guides/pdf-sdk/ios/api-reference/index)
  
  - [ComPDF SDK for iOS Documentation Guide](https://www.compdf.com/guides/pdf-sdk/ios/overview?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit)
  
  - [How to Build an iOS PDF Viewer or Editor in Swift](https://www.compdf.com/blog/build-an-ios-pdf-viewer-or-editor-in-swift?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit)
  
  - [ComPDF SDK for iOS (Objective-C)](https://github.com/ComPDFKit/compdfkit-pdf-sdk-ios-objective-c)
- More Platforms and Frameworks: [ComPDF SDK](https://www.compdf.com/?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) seamlessly operates on [Web](https://www.compdf.com/web?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit), [Windows](https://www.compdf.com/windows?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit), [Android](https://www.compdf.com/android?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit), [iOS](https://www.compdf.com/ios?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit), [Mac](https://www.compdf.com/contact-sales?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit), and [Server](https://www.compdf.com/server?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit), with support for cross-platform frameworks such as [React Native](https://www.compdf.com/react-native?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit), [Flutter](https://www.compdf.com/flutter?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit), etc.

- ComPDF Cloud: We also provide Open API for developers. You can [register a free API account](https://api.compdf.com/signup?utm_source=github&utm_medium=compdfkit-pdf-sdk-apple-package&utm_campaign=compdfkit_pdf_sdk_apple_package_repo&ref_platform_id=github_compdfkit) to get up to 200+ API calls monthly for free.
