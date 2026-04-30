export class Comments{
  id: number
  title: string
  score: string
  content: string
  time:string

  constructor(id,title,score,content,time) {
    this.id = id
    this.title = title
    this.score = score
    this.content = content
    this.time = time
  }

  toString() {
    return this.id+''+this.title+''+this.score+''+this.content+''+this.time+'\n'
  }
}