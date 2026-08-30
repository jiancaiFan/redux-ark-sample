export class CounterUIModel {
  count: number
  dispatchCount: number
  lastAction: string
  logs: string[]

  constructor(
    count: number = 0,
    dispatchCount: number = 0,
    lastAction: string = 'Init',
    logs: string[] = []
  ) {
    this.count = count
    this.dispatchCount = dispatchCount
    this.lastAction = lastAction
    this.logs = logs
  }
}
