import { CounterAsyncAddAction } from './CounterAction'
import { CounterUIModel } from './CounterUIModel'

export class CounterMapper {
  static toUIModel(action: CounterAsyncAddAction, uiModel: CounterUIModel): CounterUIModel {
    const count = uiModel.count + action.amount
    const text = action.type + '(' + action.amount.toString() + ') -> count=' + count.toString()
    const logs = ['#' + (uiModel.dispatchCount + 1).toString() + ' ' + text]
      .concat(uiModel.logs)
      .slice(0, 8)

    return new CounterUIModel(
      count,
      uiModel.dispatchCount + 1,
      action.type,
      logs
    )
  }
}
