import router from '@ohos.router';
import Prompt from '@system.prompt';
import { Comments } from '../../db/Comments';
import CommentsAPI from '../../db/CommentsAPI';


@Entry
@Component
struct Addcomments {
  @State commentsId: number = 0
  @State commentsTitle: string = '';
  @State commentsScore: string  = '';
  @State commentsContent: string = '';
  @State commentsTime: string = '';
  @State action:string='添加'

  private selectedDate: Date = new Date('2021-08-08')



  onPageShow(){
    if (router.getParams()!=undefined) {
      this.action = router.getParams()['action']
      this.commentsId = router.getParams()['id']
      this.commentsTitle = router.getParams()['title']
      this.commentsScore = router.getParams()['score']
      this.commentsContent = router.getParams()['content']
      this.commentsTime = router.getParams()['time']
    }
  }


  build() {
    Column({space:10}){
      Row(){
        Image($r('app.media.left')).width(18).onClick(()=>{
          router.back()
        })
        Text('新增评论').width('100%').textAlign(TextAlign.Center).fontColor('#fff')
      }.backgroundColor('#83bc3a').height(40).padding({left:10,right:30})

      Column({space:15}){
        TextInput({placeholder:'请输入标题',text:this.commentsTitle}).onChange((val)=>{
          this.commentsTitle=val
        })

        TextInput({placeholder:'请输入评分',text:this.commentsScore}).onChange((val)=>{
          this.commentsScore=val
        })
        TextInput({placeholder:'请输入评价内容',text:this.commentsContent}).onChange((val)=>{
          this.commentsContent=val
        })
        TextInput({placeholder:'请输入时间',text:this.commentsTime}).onChange((val)=>{
          this.commentsTime=val
        })




        Button(this.action).width('100%').margin({top:20}).backgroundColor('#83bc3a')
          .onClick(()=>{
            if (!this.checkCommentsData()) {
              return
            }

            if (this.action=='添加') {
              this.addComments()
            }else {
              this.UpdateComments()
            }
          })
      }.padding(10)




    }
  }

  checkCommentsData(){
    if (this.commentsTitle=='') {
      Prompt.showToast({message:'标题不能为空！'})
      return false
    }
    if (this.commentsScore=='') {
      Prompt.showToast({message:'评分不能为空！'})
      return false
    }
    if (this.commentsContent=='') {
      Prompt.showToast({message:'评价内容不能为空！'})
      return false
    }
    if (this.commentsTime=='') {
      Prompt.showToast({message:'日期不能为空！'})
      return false
    }
    return true
  }

  addComments(){
    let comments = new Comments(null,this.commentsTitle,this.commentsScore,this.commentsContent,this.commentsTime)
    CommentsAPI.insertComments(comments)
  }

  UpdateComments(){
    let comments = new Comments(this.commentsId,this.commentsTitle,this.commentsScore,this.commentsContent,this.commentsTime)
    CommentsAPI.updateComments(comments)
  }







}