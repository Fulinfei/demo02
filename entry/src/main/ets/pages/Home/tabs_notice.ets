import router from '@ohos.router'
import { HomeNoticeData, HomeNoticeTitleData } from './HomeNoticeData'

@Entry
@Component
struct Tabs_notice {

  build() {
 Column(){
   Row(){
     Image($r('app.media.left')).height(16).fillColor('#6ec014').onClick(()=>{
       router.back()
     })
     Text('返回首页').fontColor('#6ec014').margin({left:5})
   }.width('100%').justifyContent(FlexAlign.Start).padding(10)
   Swiper(){
     ForEach(HomeNoticeTitleData,(i)=>{
       Row(){
         Text('热').fontColor(Color.Red).fontWeight(FontWeight.Bold).margin({left:10})
         Text(i.title).height(32).margin({left:7})
       }.width('100%').borderRadius(20).backgroundColor('#eee')
     })
   }.indicator(false).autoPlay(true).borderRadius(10).padding(12).vertical(false)
   
   Swiper(){
     ForEach(HomeNoticeData,(item)=>{
       Column(){
         Text(item.title).width('100%').textAlign(TextAlign.Center).fontSize(20).fontWeight(FontWeight.Bold)
         Text(item.person).textAlign(TextAlign.Start).width('100%').margin({top:12}).fontSize(14)
         Text('      '+item.content).width('100%').fontSize(14).lineHeight(25)
         Column(){
           Text(item.sender).textAlign(TextAlign.End).width('100%').fontSize(14)
           Text(item.time).textAlign(TextAlign.End).width('100%').margin({right:20}).fontSize(14)
         }.width('100%').margin({top:10})
       }.height('100%').width('100%')
     })
   }.height('100%').width('100%').padding(12)
 }
  }
}