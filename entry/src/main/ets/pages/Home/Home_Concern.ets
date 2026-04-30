import { HomeConcernData } from './HomeConcernData'

@Preview
@Component
export  struct Home_Concern {
  @State message: string = 'Hello World'

  build() {
    Column(){




      Swiper(){
        ForEach(HomeConcernData,(item)=>{
          Column(){
            Column(){
              Image(item.imgUrl).width('100%').height('100%').borderRadius(6)
            }.width('98%').layoutWeight(1).margin({bottom:10})

            Column(){
              Text(item.title).width('100%').fontSize(18).fontWeight(FontWeight.Bold).textAlign(TextAlign.Start).margin({bottom:5})
              Text(item.content).fontColor('#666').fontSize(13.2).width('100%').maxLines(3).textOverflow({overflow:TextOverflow.Ellipsis}).margin({bottom:9})
              Row(){
                Text(item.time).fontSize(12.5).fontColor('#999')
                Row(){
                  Text(item.username).fontSize(12.5).fontColor('#999')
                  Image('/pages/Home/images/home_tab_forget.svg').height(15).width(15).borderRadius(15).backgroundColor(Color.White).margin({left:5})
                }


              }.width('100%').justifyContent(FlexAlign.SpaceBetween)
            }.width('100%')
          }.width('100%').height('100%').backgroundColor("#fff5f5f5").borderRadius(10).padding(8)
        })
      }.indicator(false).autoPlay(true).borderRadius(10)

    }.padding(10).width('100%').height('100%').borderRadius(10)
  }
}