import router from '@ohos.router'

@Entry
@Component
struct GuidePage {

  textTimerController: TextTimerController = new TextTimerController()
  @State format: string = 'ss'
  @State ttt: number = 0
  @State ad:string='跳'
  onPageShow(){
    this.textTimerController.start()
  }
  build() {
    Column() {
      //倒计时
      Stack({ alignContent: Alignment.TopEnd }){
        Image($r('app.media.IndexAd')).height('80%').width('100%')
        Row(){
          TextTimer({ isCountDown: true, count: 5000, controller: this.textTimerController })
            .format(this.format)
            .fontColor(Color.White)
            .fontSize(18)
            .onTimer((utc: number, elapsedTime: number) => {
              this.ttt = elapsedTime
              if (this.ttt >= 5000 && this.ad=='跳') {
                router.pushUrl({url:'pages/Login/Login'})
              }
            })
          Text('| 跳过').margin({left:5}).fontColor('#fff').onClick(()=>{
            this.ad='不跳'
            router.pushUrl({url:'pages/Login/Login'})

          })
        }.backgroundColor('#ba666666')
        .border({ width: 1, color: '#333', radius: 10, style: BorderStyle.Solid })
        .padding({left:11,right:11,top:5,bottom:5})
        .borderRadius(50)
        .margin({top:20,right:20})
      }

      Row(){
        Image($r('app.media.APPicon')).width(60)
        Column(){
          Text('Smart Scenic Area').fontSize(11)
          Text('智慧景区').fontSize(20).letterSpacing(6).fontWeight(FontWeight.Bold)
        }.margin({left:15})

      }.margin({top:'14%'})


      Text('Copyright 2024 符麟飞.AllRightsReserved').fontSize(10).margin({top:45}).fontColor('#999')


    }
  }
}