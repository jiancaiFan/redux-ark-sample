import { Action, Reducer } from 'redux_ark'
import { CounterAddAction, CounterLoadAction } from './CounterAction'
import { CounterState, createCounterState } from './CounterState'
import { CounterUIModel } from './CounterUIModel'

function logs(uiModel: CounterUIModel, text: string): string[] {
  return ['#' + (uiModel.dispatchCount + 1).toString() + ' ' + text]
    .concat(uiModel.logs)
    .slice(0, 8)
}

export class CounterReducer implements Reducer<CounterState> {
  reduce(state: CounterState | undefined, action: Action): CounterState {
    const currentState = state === undefined ? createCounterState() : state

    switch (action.type) {
      case 'CounterLoading':
        return new CounterState(
          currentState.uiModel,
          true,
          false,
          false,
          ''
        )

      case 'CounterAdd':
        const addAction = action as CounterAddAction
        const nextCount = currentState.uiModel.count + addAction.amount
        return new CounterState(
          new CounterUIModel(
            nextCount,
            currentState.uiModel.dispatchCount + 1,
            action.type,
            logs(
              currentState.uiModel,
              action.type + '(' + addAction.amount.toString() + ') -> count=' + nextCount.toString()
            )
          ),
          false,
          true,
          false,
          ''
        )

      case 'CounterLoad':
        const loadAction = action as CounterLoadAction
        return new CounterState(
          loadAction.uiModel,
          false,
          true,
          false,
          ''
        )

      case 'CounterReset':
        return new CounterState(
          new CounterUIModel(
            0,
            currentState.uiModel.dispatchCount + 1,
            action.type,
            logs(currentState.uiModel, action.type + ' -> count=0')
          ),
          false,
          false,
          false,
          ''
        )

      default:
        return currentState
    }
  }
}
