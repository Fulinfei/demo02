import router from '@ohos.router'

@Entry
@Component
struct RegistPage {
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
      Text('用户注册').fontSize(26).fontWeight(FontWeight.Bold).margin({top:28})


      //登录模块
      Column(){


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
            this.password=val
          })
          .margin({bottom:10})

        TextInput({placeholder:'确认密码'})
          .type(InputType.Normal)
          .backgroundColor('#b0eeeeee')
          .onChange((val)=>{
            this.password=val
          })
          .margin({bottom:10})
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

      Button('确认注册')
        .enabled(this.IsCheck)
        .onClick(()=>{
            router.pushUrl({url:'pages/Login/Login',params:{
              'username':this.username,
              'password':this.password
            }})

        })
        .backgroundColor('#56a133')
        .margin({top:15})




    }.width('100%')
    .height('100%')
    .padding(15)
  }
}