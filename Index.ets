interface SongItemType {
  img: string
  name: string
  author: string
}
@Entry
@ComponentV2
struct Index {
  @Local playIndex: number = -1
  songs: SongItemType[] = [
    {
      img: 'app.media.newearth',
      name: '新地球',
      author: '林俊杰',
    },
    {
      img: 'app.media.ksongking',
      name: 'K歌之王',
      author: '陈奕迅',
    },
    {
      img: 'app.media.theone',
      name: '唯一',
      author: '邓紫棋',
    },
    {
      img: 'app.media.suyan',
      name: '素颜',
      author: '许嵩',
    },
    {
      img: 'app.media.night',
      name: '不眠之夜',
      author: '张杰',
    },
    {
      img: 'app.media.twotwo',
      name: '二十二',
      author: '陶喆',
    },
    {
      img: 'app.media.danger',
      name: '危险世界',
      author: '方大同',
    },
    {
      img: 'app.media.think',
      name: '突然好想你',
      author: '五月天',
    },
    {
      img: 'app.media.xiaochou',
      name: '消愁',
      author: '毛不易',
    },
    {
      img: 'app.media.xiangni',
      name: '想你时风起',
      author: '单依纯',
    },
    {
      img: 'app.media.hai',
      name: '海阔天空',
      author: 'BEYOND',
    }
  ]
  build() {
    Column() {
      Text('猜你喜欢')
        .fontColor('#000000')
        .width('100%')
        .margin({ bottom: 10 })
      List() {
        ForEach(this.songs,(item: SongItemType, index: number) =>{
          ListItem() {
            Row() {
              Stack(){
                // 图
                Image($r(item.img))
                  .width(80)
                  .border({ radius: 8 })
                  .margin({ right: 10 })
                if(this.playIndex == index)
                Image($r('app.media.sound'))
                  .width(48)
              }

              // 字
              Column() {
                Text(item.name)
                  .fontColor('#000000')
                  .width('100%')
                  .fontWeight(800)
                  .margin({ bottom: 15 })
                Row() {
                  Text('VIP')
                    .fontColor('#Ff0000')
                    .border({width:1,color:'#Ff0000',radius: 12})
                    .padding({left: 5,right: 5,top: 3,bottom: 3})
                    .margin({right: 10})
                  Text(item.author)
                }
                .width('100%')
              }.layoutWeight(1)
              // 更多
              Image($r('app.media.more'))
                .width(24)
                .fillColor('#000000')
            }
            .width('100%')
            .height(80)
            //.backgroundColor(Color.Pink)
            .margin({ bottom: 10 })
          }
          .onClick(() =>{
            this.playIndex = index
          })
        })


      }
      .width('100%')
      .height('100%')
      //.backgroundColor('#131313')
      .padding({ left: 10, right: 10 })
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
    }
  }
}