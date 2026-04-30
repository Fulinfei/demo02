import { Hotel } from './Hotel'

@Entry
@Component
struct Hotel_List {
  @State message: string = 'Hello World'

  build() {
    Column(){
      Hotel()
    }.width('100%').height('100%')
  }
}