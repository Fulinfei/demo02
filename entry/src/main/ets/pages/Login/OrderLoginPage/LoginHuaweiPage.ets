import router from '@ohos.router'

@Entry
@Component
struct LoginHuaweiPage {

  build() {
    Column(){
      Text('华为登录').fontWeight(FontWeight.Bold).fontSize(20).margin({bottom:40})
      Image($r('app.media.RQ')).width(190).margin({bottom:10})
      Text('请打开华为手机→设置→扫一扫进行登录').fontSize(14).margin({bottom:230})
      Button('返回登录').backgroundColor('#56a132').onClick(()=>{
        router.replaceUrl({url:'pages/Login/Login'})
      })

    }.width('100%').margin({top:200})
  }
}