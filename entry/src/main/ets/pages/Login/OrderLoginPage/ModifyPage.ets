import router from '@ohos.router'

@Entry
@Component
struct ModifyPage {
  @State captcha:string = '1234'
  @State InputCaptcha:string=''
  @State username:string=''
  @State password:string=''
  @State IsCheck:boolean=false

  build() {
    Column(){
      Row(){
        Image($r('app.media.left')).width(15).onClick(()=>{
          router.replaceUrl({url:'pages/Login/Login'})
        })
      }.width('100%').justifyContent(FlexAlign.Start)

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
      Text('忘记密码').fontSize(26).fontWeight(FontWeight.Bold).margin({top:28})


      //登录模块
      Column(){
        //账号
        TextInput({placeholder:'请输入手机号'})
          .type(InputType.Normal)
          .backgroundColor('#b0eeeeee')
          .onChange((val)=>{
            this.username=val
          })
          .margin({bottom:10})

        TextInput({placeholder:'请输入用户名'})
          .type(InputType.Normal)
          .backgroundColor('#b0eeeeee')
          .onChange((val)=>{
            this.username=val
          })
          .margin({bottom:10})

        TextInput({placeholder:'请输入密码'})
          .type(InputType.Normal)
          .backgroundColor('#b0eeeeee')
          .onChange((val)=>{
            this.username=val
          })
          .margin({bottom:10})

        TextInput({placeholder:'再次输入'})
          .type(InputType.Normal)
          .backgroundColor('#b0eeeeee')
          .onChange((val)=>{
            this.username=val
          })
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


    }.width('100%')
    .height('100%')
    .padding(15)
  }
}