import router from '@ohos.router'
import { UserDiaryData } from './UserDiaryData'

@Preview
@Component
export struct User {
  @Prop name:string
  build() {
    Column(){

      Column(){
        Row(){
          Column(){
            Image($r('app.media.IndexAd')).width(110).height(110).borderRadius(100)
          }.width(110)


          Column(){
            Row(){
              Column(){
                Text(this.name == null ? '符麟飞' : this.name).textAlign(TextAlign.Start).width('100%').fontSize(21).fontWeight(FontWeight.Bold).fontColor('#e8ffffff')
                Text('18777171473').textAlign(TextAlign.Start).width('100%').fontSize(14).fontColor('#e8ffffff')
              }.layoutWeight(1)
              Column(){
                Text('退出登录').margin({bottom:22}).fontSize(14).fontColor('#fff').onClick(()=>{
                  router.pushUrl({url:'pages/Login/Login'})
                })
              }

            }.justifyContent(FlexAlign.SpaceBetween).margin({top:20})


            Row(){
              Column(){
                Text('68').fontColor('#b7ffffff').fontSize(12)
                Text('访问').fontColor('#b7ffffff').fontSize(14)
              }.width('25%').border({width:{left:2,right:2},color:'#fff'})
              Column(){
                Text('41').fontColor('#b7ffffff').fontSize(12)
                Text('关注').fontColor('#b7ffffff').fontSize(14)
              }.width('25%').border({width:{right:2},color:'#fff'})
              Column(){
                Text('53').fontColor('#b7ffffff').fontSize(12)
                Text('喜爱').fontColor('#b7ffffff').fontSize(14)
              }.width('25%').border({width:{right:2},color:'#fff'})
              Column(){
                Text('21').fontColor('#b7ffffff').fontSize(12)
                Text('点赞').fontColor('#b7ffffff').fontSize(14)
              }.width('25%').border({width:{right:2},color:'#fff'})
            }.margin({top:43})
          }.layoutWeight(1).margin({left:8}).height(160)
        }.height('100%').width('100%').backgroundColor('#6ec014').borderRadius(5).padding(8)
      }.height(160).shadow({ radius: 10, color: `rgba(0,0,0,0.5)`, offsetY:0, offsetX:0, })
      .width('100%').borderRadius(5)



      Row(){
        Row(){
          Column(){
            Text('143').width('100%').fontSize(48).fontWeight(FontWeight.Bold).letterSpacing(1).fontColor('#eee')
            Text('浏览景点').width('100%').textAlign(TextAlign.End).fontSize(24).fontWeight(FontWeight.Bold).letterSpacing(1).fontColor('#fff')
          }.height('100%').justifyContent(FlexAlign.SpaceBetween)
        }.width('48%').height(150).borderRadius(10).shadow({ radius: 10, color: `rgba(0,0,0,0.3)`, offsetY:0, offsetX:0, }).padding(8).backgroundImage($r('app.media.user_card_1')).backgroundImageSize({width:'100%',height:'100%'})
        Row(){
          Column(){
            Text('24').width('100%').fontSize(48).fontWeight(FontWeight.Bold).letterSpacing(1).fontColor('#eee')
            Text('浏览酒店').width('100%').textAlign(TextAlign.End).fontSize(24).fontWeight(FontWeight.Bold).letterSpacing(1).fontColor('#fff')
          }.height('100%').justifyContent(FlexAlign.SpaceBetween)
        }.width('48%').height(150).borderRadius(10).shadow({ radius: 10, color: `rgba(0,0,0,0.3)`, offsetY:0, offsetX:0, }).backgroundImage($r('app.media.user_card_2')).backgroundImageSize({width:'100%',height:'100%'}).padding(8)
      }.justifyContent(FlexAlign.SpaceBetween).width('100%').margin({top:20})


      Column(){
        Text('游玩回忆').width('100%').textAlign(TextAlign.Start).border({width:{bottom:1},color:{bottom:'#6ec014'}}).fontColor('#6ec014').fontSize(18).fontWeight(FontWeight.Bold)
        
        Swiper(){

            ForEach(UserDiaryData,(item)=>{
              Stack({alignContent:Alignment.BottomEnd}){
              Image(item.img).borderRadius(8)
              Text(item.date).padding(10).fontColor('#eee').fontSize(25).fontWeight(FontWeight.Bold)
            }.width('100%').height(350).borderRadius(10)
            })

        }.autoPlay(true).interval(2000).indicator(false).margin({top:10})
      }.width('100%').margin({top:20})






    }.width('100%').height('100%').padding(12)
  }
}