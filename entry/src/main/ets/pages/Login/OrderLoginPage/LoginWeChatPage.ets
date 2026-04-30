import router from '@ohos.router'

@Entry
@Component
struct LoginWeChatPage {
  @State message: string = 'Hello World'

  build() {
    Column(){
      Text('微信登录').fontWeight(FontWeight.Bold).fontSize(20).margin({bottom:40})
      Image($r('app.media.RQ')).width(190).margin({bottom:10})
      Text('请打开微信→右上角加号→扫一扫进行登录').fontSize(14).margin({bottom:230})
      Button('返回登录').backgroundColor('#56a132').onClick(()=>{
        router.replaceUrl({url:'pages/Login/Login'})
      })

    }.width('100%').margin({top:200})
  }
}