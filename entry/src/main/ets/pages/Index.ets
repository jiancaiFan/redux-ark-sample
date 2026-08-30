import { CounterViewModel } from '../viewmodel/CounterViewModel'

@Entry
@ComponentV2
struct Index {
  @Local viewModel: CounterViewModel = new CounterViewModel()

  aboutToAppear(): void {
    this.viewModel.start()
  }

  aboutToDisappear(): void {
    this.viewModel.onCleared()
  }

  build() {
    Column({ space: 18 }) {
      Column({ space: 8 }) {
        Text('Redux Counter')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .fontColor('#182431')

        Text('redux_ark 1.0.0 for ArkUI')
          .fontSize(14)
          .fontColor('#6B7280')
      }
      .alignItems(HorizontalAlign.Start)
      .width('100%')

      Column({ space: 8 }) {
        Text(this.viewModel.state.uiModel.count.toString())
          .fontSize(64)
          .fontWeight(FontWeight.Bold)
          .fontColor('#0A59F7')

        Text('dispatch count: ' + this.viewModel.state.uiModel.dispatchCount.toString())
          .fontSize(15)
          .fontColor('#4B5563')
      }
      .width('100%')
      .padding(20)
      .backgroundColor('#F3F7FF')
      .borderRadius(12)

      Row({ space: 10 }) {
        Button('-1')
          .layoutWeight(1)
          .onClick(() => {
            this.viewModel.add(-1)
          })

        Button('+1')
          .layoutWeight(1)
          .onClick(() => {
            this.viewModel.add(1)
          })

        Button('+5')
          .layoutWeight(1)
          .onClick(() => {
            this.viewModel.add(5)
          })
      }
      .width('100%')

      Row({ space: 10 }) {
        Button('Async +1')
          .layoutWeight(1)
          .onClick(() => {
            this.viewModel.asyncAdd(1)
          })

        Button('Reset')
          .layoutWeight(1)
          .onClick(() => {
            this.viewModel.reset()
          })
      }
      .width('100%')

      Column({ space: 8 }) {
        Text('Action Log')
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .fontColor('#182431')
          .width('100%')

        ForEach(this.viewModel.state.uiModel.logs, (item: string) => {
          Text(item)
            .fontSize(14)
            .fontColor('#374151')
            .width('100%')
            .padding(10)
            .backgroundColor('#FFFFFF')
            .borderRadius(8)
        }, (item: string) => item)
      }
      .width('100%')
      .layoutWeight(1)
      .padding(12)
      .backgroundColor('#F7F8FA')
      .borderRadius(12)
      .alignItems(HorizontalAlign.Start)
    }
    .height('100%')
    .width('100%')
    .padding(20)
    .backgroundColor('#FFFFFF')
  }
}
