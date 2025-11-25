//import webview from '@ohos.web.webview';
//import type { BusinessError } from '@ohos.base'

import { webview } from '@kit.ArkWeb';
import { BusinessError } from '@kit.BasicServicesKit';

@Entry
@Component
struct Index {
  private webCtrl: webview.WebviewController = new webview.WebviewController()

  build() {
    Column({ space: 10 }) {
      Web({ src: 'http://www.google.com', controller: this.webCtrl })
        .javaScriptAccess(true)
        .domStorageAccess(true)
        .width('100%')
        .height('100%')
        .borderRadius(12)
    }
    .padding(18)
  }
}
