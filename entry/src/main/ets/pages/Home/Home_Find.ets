import router from '@ohos.router'
import { ScenicList } from '../Scenic/ScenicList'

@Preview
@Component
export struct Home_Find{
  build(){
    Column(){
      Row(){
        Column(){
          Image('/pages/Home/images/home_tab_hotel.svg').width('50%')
          Text('找酒店').margin({top:5}).fontSize(14)
        }.width('25%').onClick(()=>{
          router.pushUrl({url:'pages/Home/tabs_hotel'})
        })

        Column(){
          Image('/pages/Home/images/home_tab_scenic.svg').width('50%')
          Text('景区查询').margin({top:5}).fontSize(14)
        }.width('25%').onClick(()=>{
          router.pushUrl({url:'pages/Home/tabs_scenic'})
        })

        Column(){
          Image('/pages/Home/images/home_tab_hot.svg').width('50%')
          Text('景区动态').margin({top:5}).fontSize(14)
        }.width('25%').onClick(()=>{
          router.pushUrl({url:'pages/Home/tabs_notice'})
        })

        Column(){
          Image('/pages/Home/images/home_tab_forget.svg').width('50%')
          Text('失误招领').margin({top:5}).fontSize(14)
        }.width('25%').onClick(()=>{
          router.pushUrl({url:'pages/Home/tabs_LostFound'})
        })
      }.width('100%').margin({top:15})

      Column(){
        Swiper(){
          Image('/images/banner1.jpg')
          Image('/images/banner2.jpg')
          Image('/images/banner3.jpg')
        }.width('100%').height(150).borderRadius(15).margin({top:20}).autoPlay(true)
      }.padding({left:10,right:10}).borderRadius(15)

      Column(){
        Text('热门景区').textAlign(TextAlign.Start).width('100%').margin({top:12}).height(35).border({width:{bottom:2},color:{bottom:Color.Green}}).margin({bottom:10,top:15})
        ScenicList()
      }.width('100%').padding({left:10,right:10})

    }.height('100%').width('100%').backgroundColor(Color.White).borderRadius({topLeft:8,topRight:8})
  }
}