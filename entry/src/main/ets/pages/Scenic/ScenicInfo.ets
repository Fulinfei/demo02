import router from '@ohos.router'
import { ScenicData, ScenicDataAppraiseNew, ScenicDataTabs } from './ScenicData'

@Entry
@Component
struct ScenicInfo {
  @State scenicId: number = 1
  @State scenicinfo:any[]=[]
  @State scenictabs:any[]=[]
  @State scenicappraise:any[]=[]
  @State xinjisz:any[]=[]
  @State tabBarArray: string[] = ["景区详情","游玩攻略"]
  @State currentIndex: number = 0
  @State start:number=0

  @Builder
  TabBuilder(index: number) {
    Column() {
      Text(this.tabBarArray[index])
        .textAlign(TextAlign.Start)
        .lineHeight(22)
        .fontSize(this.currentIndex == index ? 16 : 16)
        .fontWeight(this.currentIndex == index ? 600 : 400)
        .fontColor((this.currentIndex == index ? "#6EC014" : "#999"))

      Image(null)
        .backgroundColor("#6EC014")
        .width(50)
        .height(2)
        .margin({ top: 6 })
        .visibility(this.currentIndex == index ? Visibility.Visible : Visibility.Hidden)
    }.alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
    .margin({
      right: index == this.tabBarArray.length - 1 ? 180 : 0
    })
    .padding({ left: 12, right: 12})
  }


  onPageShow(){
    if (router.getParams()!= undefined) {
      this.scenicId=router.getParams()['scenicId']
    }

    for (let i = 0; i < ScenicData.length; i++) {
      if (ScenicData[i].id == this.scenicId) {
        this.scenicinfo.pop()
        this.scenicinfo.push(ScenicData[i])
      }

      if (ScenicDataTabs[i].id == this.scenicId) {
        this.scenictabs.pop()
        this.scenictabs.push(ScenicDataTabs[i])
      }

      if (ScenicDataAppraiseNew[i].id == this.scenicId) {
        this.scenicappraise.pop()
        this.scenicappraise.push(ScenicDataAppraiseNew[i])
        for (let i = 0; i <  this.scenicappraise.length; i++) {
          console.info(JSON.stringify(this.scenicappraise).toString());
        }
      }
    }

  }

  build() {
    Column(){
      Row(){
        Row(){
          Image('/pages/Scenic/images/arrow-left-bold.svg').width(16).fillColor(Color.White).margin({right:3}).onClick(()=>{
            router.back()
          })
        }.width(26).height(26).borderRadius(15).border({width:1,color:'#fff'}).justifyContent(FlexAlign.Center).margin({left:10})
        Text('景区详情').fontColor(Color.White).fontSize(17).margin({left:22})
        Row(){
          Row(){
            Image('/pages/Scenic/images/favorite.svg').width(16).fillColor(Color.White)
          }.width(26).height(26).borderRadius(15).border({width:1,color:'#fff'}).justifyContent(FlexAlign.Center).margin({right:8})
          Row(){
            Image('/pages/Scenic/images/elipsis.svg').width(16).fillColor(Color.White)
          }.width(26).height(26).borderRadius(15).border({width:1,color:'#fff'}).justifyContent(FlexAlign.Center).margin({right:10})
        }
      }.height(44).width('100%').backgroundColor('#6ec014').justifyContent(FlexAlign.SpaceBetween)


      ForEach(this.scenicinfo,(item)=>{
        Column(){

          Image(item.img).width('100%').height(120)
          Column(){
            Row(){
              Text(item.name).fontWeight(FontWeight.Bold).fontSize(20)
              Text(item.epithet+'A').backgroundColor('#ffe9e9e9').width(25).textAlign(TextAlign.Center).fontSize(14).lineHeight(18).height(18).borderRadius(4).margin({left:5})
            }.width('100%').margin({bottom:8})
            Row(){

              Row(){
                Text(item.start+'星').width(30).fontSize(12).backgroundColor('#efd95c').height(18).textAlign(TextAlign.Center).borderRadius(20).fontColor(Color.White)

                Image('/pages/Scenic/images/favorite-filling.svg').width(12).margin({left:2,right:2}).fillColor(Color.Yellow)
                Image('/pages/Scenic/images/favorite-filling.svg').width(12).margin({left:2,right:2}).fillColor(Color.Yellow)
                Image('/pages/Scenic/images/favorite-filling.svg').width(12).margin({left:2,right:2}).fillColor(Color.Yellow)
                Image('/pages/Scenic/images/favorite-filling.svg').width(12).margin({left:2,right:2}).fillColor(Color.Yellow)
                Image('/pages/Scenic/images/favorite-filling.svg').width(12).margin({left:2,right:8})
              }.border({width:1,color:'#efd95c'}).borderRadius(20)
            }.width('100%').margin({bottom:8})

            Row(){
              Image('/pages/Scenic/images/time.svg').width(15)
              Text('营业时间：'+item.opentime).fontSize(12).margin({left:5})
            }.width('100%')
          }.padding(10)

        }



        Tabs() {
            TabContent() {
              Column() {
                Column(){
                  Column(){
                    Row(){
                      Image('/pages/Scenic/images/discount.svg').height(20)
                      Text('景区标签：').fontSize(15).margin({left:6})
                    }.width('100%').margin({bottom:5})
                    Row(){
                      ForEach(this.scenictabs,(itemtab)=>{

                        Text('#'+itemtab.title1).width(60).fontSize(14).backgroundColor('#f0f0f0').textAlign(TextAlign.Center).height(24).borderRadius(12).margin({right:8}).fontColor('#666')
                        Text('#'+itemtab.title2).width(60).fontSize(14).backgroundColor('#f0f0f0').textAlign(TextAlign.Center).height(24).borderRadius(12).margin({right:8}).fontColor('#666')
                        Text('#'+itemtab.title3).width(60).fontSize(14).backgroundColor('#f0f0f0').textAlign(TextAlign.Center).height(24).borderRadius(12).margin({right:8}).fontColor('#666')
                        Text('#'+itemtab.title4).width(60).fontSize(14).backgroundColor('#f0f0f0').textAlign(TextAlign.Center).height(24).borderRadius(12).margin({right:8}).fontColor('#666')

                      })
                    }.width('100%').margin({left:55})

                  }.width('100%').margin({bottom:15})

                  Column(){
                    Row(){
                      Image('/pages/Scenic/images/map.svg').height(20)
                      Text('景区地址：').fontSize(15).margin({left:6})
                    }.width('100%').margin({bottom:5})
                    Text(item.address).width('100%').margin({left:55}).fontSize(14).fontColor('#666')
                  }.width('100%').margin({bottom:15})

                  Column(){
                    Row(){
                      Image('/pages/Scenic/images/task.svg').height(20)
                      Text('景区介绍：').fontSize(15).margin({left:6})
                    }.width('100%').margin({bottom:5})
                    Column(){
                      Text(item.introduce).width('100%').fontSize(14).fontColor('#666')

                    }.padding({left:26})
                  }.width('100%')
                }.height('100%').width('100%').margin({bottom:15}).padding(10)
              }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
            }.tabBar(this.TabBuilder(0))

          TabContent() {
            Column() {
              List({space:10}){
                ForEach(this.scenicappraise,(appreaise)=>{
                  ForEach(appreaise.content,(i)=>{
                    ListItem(){
                      Row(){
                        Image(i.img).width(95).height(60).borderRadius(5)
                        Column(){
                          Text(i.title).maxLines(1).textOverflow({overflow:TextOverflow.Ellipsis}).fontWeight(FontWeight.Bold)
                          Row(){
                            Text(i.username)
                            Text(i.look+'')
                          }.width('100%').justifyContent(FlexAlign.SpaceBetween)
                        }.width('100%')
                        .padding({left:8})
                        .height(60)
                        .justifyContent(FlexAlign.SpaceBetween)
                        .layoutWeight(1)

                      }.width('100%')
                    }.width('100%')
                  })

                })
              }.padding(10)
            }.justifyContent(FlexAlign.Center)
          }.tabBar(this.TabBuilder(1))
          .align(Alignment.TopStart)
        }
        .barHeight("7.2%")
        .barMode(BarMode.Scrollable)
        .barWidth("100%")
        .onChange((index: number) => {
          this.currentIndex = index
        })
        .vertical(false)

      })



    }.height('100%').width('100%')
  }
}