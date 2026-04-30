import router from '@ohos.router'

@Entry
@Component
struct LoginPhonePage {
  @State captcha:string = '1234'
  @State InputCaptcha:string=''
  @State username:string=''
  @State password:string=''
  @State IsCheck:boolean=false

  build() {
    Column(){

      // logo+文字展示
      Column(){
        Image($r('app.media.APPicon')).width(80)
        Text('智慧景区')
          .fontWeight(FontWeight.Bold)
          .letterSpacing(3)
          .fontSize(19)
          .margin({top:15})
        // .fontColor(Color.White)

      }.margin({top:160})
      Text('手机号登录').fontSize(26).fontWeight(FontWeight.Bold).margin({top:28})


      //登录模块
      Column(){
        //账号
        TextInput({placeholder:'请输入账号'})
          .type(InputType.Normal)
          .backgroundColor('#b0eeeeee')
          .onChange((val)=>{
            this.username=val
          })
          .margin({bottom:10})
          .margin({bottom:10})
        //验证码
        Row(){
          TextInput({placeholder:'请输入验证码'})
            .width('66%')
            .backgroundColor('#b0eeeeee')
            .onChange((val)=>{
              this.InputCaptcha=val
            })

          Text('获取验证码').height(34.66).backgroundColor('#eee').fontSize(14).width(89).textAlign(TextAlign.Center).borderRadius(20)

        }.width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
      }.padding({ top:25,left:25,right:25 })
      Row(){
        Text('没有账号？创建一个').fontSize(14).fontColor('#999').onClick(()=>{
          router.replaceUrl({url:'pages/Login/OrderLoginPage/RegistPage'})
        })
        Text('忘记密码').fontSize(14).fontColor('#999')
      }.width('100%').padding({left:'7.5%',right:'7.5%'}).justifyContent(FlexAlign.SpaceBetween).margin({top:5})
      Row() {
        Checkbox()
          .width(15)
          .onChange((val)=>{
            this.IsCheck=val
          })


        Text('我已阅读并同意').fontSize(12)
        Text('《用户服务协议》').fontColor('#56a133').fontSize(12).onClick(()=>{
          router.replaceUrl({url:'pages/Login/UserAgreementPage'})
        })
      }.width('100%').padding({left:25}).margin({top:10})

      Button('确认登录')
        .enabled(this.IsCheck)
        .onClick(()=>{
          if (this.InputCaptcha==this.captcha) {
            router.pushUrl({url:'pages/Index'})
          }
        })
        .backgroundColor('#56a133')
        .margin({top:15})



      //其他方式登录
      Column(){
        Text('其他方式登录')
          .fontSize(13)
          .letterSpacing(5)
        Row(){
          Image($r('app.media.login_telephone')).width(36).fillColor('#999').onClick(()=>{
            router.replaceUrl({url:'pages/Login/OrderLoginPage/LoginPhonePage'})
          })
          Image($r('app.media.login_huawei')).width(42).fillColor('#999').onClick(()=>{
            router.replaceUrl({url:'pages/Login/OrderLoginPage/LoginHuaweiPage'})
          })
          Image($r('app.media.login_weixin')).width(42).fillColor('#999').onClick(()=>{
            router.replaceUrl({url:'pages/Login/OrderLoginPage/LoginWeChatPage'})
          })
          Image($r('app.media.login_qq')).width(42).fillColor('#999').onClick(()=>{
            router.replaceUrl({url:'pages/Login/OrderLoginPage/LoginQQPage'})
          })
          Image($r('app.media.login_zhifubao')).width(36).fillColor('#999').onClick(()=>{
            router.replaceUrl({url:'pages/Login/OrderLoginPage/LoginPayPage'})
          })
          Image($r('app.media.login_weibo')).width(42).fillColor('#999').onClick(()=>{
            router.replaceUrl({url:'pages/Login/OrderLoginPage/LoginWeiboPage'})
          })
        }.justifyContent(FlexAlign.SpaceBetween).width('80%')

      }.margin({top:160})

    }.width('100%')
    .height('100%')
    .padding(15)
  }
}