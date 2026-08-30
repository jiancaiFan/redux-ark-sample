import { Action, Dispatch, Middleware, MiddlewareAPI } from 'redux_ark'
import { CounterAction, CounterAsyncAddAction } from './CounterAction'
import { CounterMapper } from './CounterMapper'
import { CounterState } from './CounterState'

export class CounterSideEffect implements Middleware<CounterState> {
  private delayMillis: number

  constructor(delayMillis: number = 500) {
    this.delayMillis = delayMillis
  }

  dispatch(store: MiddlewareAPI<CounterState>, next: Dispatch<Action>, action: Action): Action {
    const result = next.dispatch(action)

    switch (action.type) {
      case 'CounterAsyncAdd':
        const asyncAction = action as CounterAsyncAddAction
        store.dispatch(CounterAction.CounterLoading())
        setTimeout(() => {
          const uiModel = store.getState().uiModel
          store.dispatch(CounterAction.CounterLoad(CounterMapper.toUIModel(asyncAction, uiModel)))
        }, this.delayMillis)
        break
      default:
        break
    }

    return result
  }
}
