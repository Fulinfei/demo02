import router from '@ohos.router'

@Entry
@Component
struct UserAgreementPage {

  build() {
    Column(){
      Row(){
        Image($r('app.media.left')).width(15).onClick(()=>{
          router.replaceUrl({url:'pages/Login/Login'})
        })
      }.width('100%').justifyContent(FlexAlign.Start)
      Text('用户服务协议').fontWeight(FontWeight.Bold).fontSize(24).margin({bottom:20})
      Column(){
        Text('一、协议的接受与变更').fontWeight(FontWeight.Bold).fontSize(16)
        Row(){
          Text('1.').fontSize(12)
          Text('本协议是用户（以下简称 “您”）与 [服务提供方名称]（以下简称 “本公司”）之间关于使用本公司提供的服务所订立的协议。在您使用本公司服务之前，请仔细阅读本协议的全部内容。您使用本公司服务的行为将被视为您已充分理解并完全接受本协议的约束。')
            .fontSize(12)
            .padding({right:10})
        }.alignItems(VerticalAlign.Top).padding({left:16}).width('100%')
        Row(){
          Text('2.').fontSize(12)
          Text('本公司有权根据业务发展的需要，不时修订本协议的内容，并以修订后的协议版本完全替代修订前的协议版本。本公司将在相关页面上公布修订后的协议内容，修订后的协议自公布之日起生效。若您在协议修订后继续使用本公司服务，则视为您已同意接受修订后的协议约束；若您不同意修订后的协议内容，您应停止使用本公司服务。').width('100%')
            .fontSize(12)
            .padding({right:10})
        }.alignItems(VerticalAlign.Top).padding({left:16}).width('100%')
      }.alignItems(HorizontalAlign.Start)
      Column(){
        Text('二、服务内容').fontWeight(FontWeight.Bold).fontSize(16)
        Row(){
          Text('1.').fontSize(12)
          Text('本公司向您提供的服务包括但不限于 [具体服务项目列举，如网站访问、软件使用、在线咨询等]，具体服务内容以本公司实际提供的为准。')
            .fontSize(12)
            .padding({right:10})
        }.alignItems(VerticalAlign.Top).padding({left:16}).width('100%')
        Row(){
          Text('2.').fontSize(12)
          Text('本公司将尽力维护服务的稳定性和安全性，但由于技术限制、网络故障、不可抗力等原因，服务可能会出现中断、延迟或其他异常情况，本公司将在合理范围内采取措施尽快恢复服务，但不承担由此给您造成的任何直接或间接损失。').width('100%')
            .fontSize(12)
            .padding({right:10})
        }.alignItems(VerticalAlign.Top).padding({left:16}).width('100%')
      }.alignItems(HorizontalAlign.Start)
      Column(){
        Text('三、用户账号与密码').fontWeight(FontWeight.Bold).fontSize(16)
        Row(){
          Text('1.').fontSize(12)
          Text('您在使用本公司部分服务时可能需要注册账号并设置密码。您应妥善保管您的账号和密码，不得将其转借、转让或泄露给任何第三方。因您账号和密码保管不善导致的任何损失，由您自行承担。')
            .fontSize(12)
            .padding({right:10})
        }.alignItems(VerticalAlign.Top).padding({left:16}).width('100%')
        Row(){
          Text('2.').fontSize(12)
          Text('您应确保您注册账号时提供的信息真实、准确、完整且符合法律法规的要求。若本公司发现您提供的信息存在虚假、错误或不完整等情况，本公司有权暂停或终止您的账号使用权限，并要求您更正信息。').width('100%')
            .fontSize(12)
            .padding({right:10})
        }.alignItems(VerticalAlign.Top).padding({left:16}).width('100%')
        Row(){
          Text('3.').fontSize(12)
          Text('您同意本公司有权根据自身判断，对您的账号进行安全检查、验证等操作，以保障服务的安全和正常运行。').width('100%')
            .fontSize(12)
            .padding({right:10})
        }.alignItems(VerticalAlign.Top).padding({left:16}).width('100%')
      }.alignItems(HorizontalAlign.Start)
    }.width('100%').padding(15)
  }
}