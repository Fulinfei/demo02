import router from '@ohos.router'
import Prompt from '@system.prompt'

@Entry
@Component
struct Login {
  @State captcha1:number = Math.floor(Math.random() * (9 - 0) + 1)
  @State captcha2:number = Math.floor(Math.random() * (9 - 0) + 1)
  @State captcha3:number = Math.floor(Math.random() * (9 - 0) + 1)
  @State captcha4:number = Math.floor(Math.random() * (9 - 0) + 1)
  @State captcha:string = this.captcha1+''+this.captcha2+''+this.captcha3+''+this.captcha4+''
  @State InputCaptcha:string=''
  @State username:string=''
  @State password:string=''
  @State inUsername:string=''
  @State inPassword:string=''
  @State IsCheck:boolean=false

  onPageShow(){
    if (router.getParams() != undefined) {
      this.inUsername=router.getParams()['username']
      this.inPassword=router.getParams()['password']
    }
  }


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
        //密码
        TextInput({placeholder:'请输入密码'})
          .type(InputType.Password)
          .backgroundColor('#b0eeeeee')
          .onChange((val)=>{
            this.password=val
          })
          .margin({bottom:10})
        //验证码
        Row(){
          TextInput({placeholder:'请输入验证码'})
            .width('76%')
            .backgroundColor('#b0eeeeee')
            .onChange((val)=>{
              this.InputCaptcha=val
            })

          Row(){
            Text(this.captcha1+'')
              .fontSize(20)
              .fontColor(Color.Red)
              .letterSpacing(-3)
              .decoration({
                type: TextDecorationType.LineThrough,
                color: Color.Black
              })
              .fontStyle(FontStyle.Italic)
            // .border({ width: 2, color: '#f1c4c8', style: BorderStyle.Dashed })
            // .backgroundColor('#ff7c48b0')
            Text(this.captcha2+'')
              .baselineOffset(-5)
              .fontColor(Color.Orange)
              .decoration({
                type: TextDecorationType.LineThrough,
                color: Color.Red
              })
              .fontStyle(FontStyle.Italic)
            // .border({ width: 1, color: 'blue', style: BorderStyle.Dashed })
            // .backgroundColor('#ff287d91')
            Text(this.captcha3+'')
              .letterSpacing(5)
              .baselineOffset(1)
              .decoration({
                type: TextDecorationType.LineThrough,
                color: Color.Red
              })
            // .border({ width: 2, color: 'red', style: BorderStyle.Dotted })
            // .backgroundColor('#ff48fd00')
            Text(this.captcha4+'')
              .baselineOffset(2)
              .fontSize(20)
              .fontColor(Color.Pink)
              .decoration({
                type: TextDecorationType.LineThrough,
                color: Color.Red,
              })
            // .border({ width: 1, color: '#333', style: BorderStyle.Dashed })
            // .backgroundColor('#ffdeb92f')
          }
          .height(35)
          .padding({left:10,right:10})
          .borderRadius(35)
          .backgroundColor('#f3f3f3')
          .onClick(()=>{
            this.captcha1 = Math.floor(Math.random() * (9 - 0) + 1)
            this.captcha2 = Math.floor(Math.random() * (9 - 0) + 1)
            this.captcha3 = Math.floor(Math.random() * (9 - 0) + 1)
            this.captcha4 = Math.floor(Math.random() * (9 - 0) + 1)
            this.captcha = this.captcha1+''+this.captcha2+''+this.captcha3+''+this.captcha4+''
          })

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
          if (this.inUsername ==this.username && this.inPassword == this.password){
            if (this.InputCaptcha==this.captcha) {
              router.pushUrl({url:'pages/Index',params:{
                'name': this.username
              }})
            }else {
              Prompt.showToast({message:'验证码错误'})
            }
          }else {
            Prompt.showToast({message:'用户或密码错误'})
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