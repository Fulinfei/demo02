@Entry
@Component
struct TestPage {

  @State tabBarArray: string[] = ["景区详情","游玩攻略"]
  @State currentIndex: number = 0;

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
    .padding({ left: 0, right: 12})
  }

  build() {
    Tabs() {
      ForEach(this.tabBarArray, (tabsItem: string, index: number) => {
        TabContent() {
          Column() {
            Text(tabsItem)
          }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
        }.tabBar(this.TabBuilder(index))
      })
    }
    .barHeight("7.2%")
    .barMode(BarMode.Scrollable)
    // .barWidth("100%")
    .onChange((index: number) => {
      this.currentIndex = index
    })
    .vertical(false)
  }
}
