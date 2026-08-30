import { Action } from 'redux_ark'
import { CounterUIModel } from './CounterUIModel'

export class CounterAddAction implements Action<'CounterAdd'> {
  type: 'CounterAdd' = 'CounterAdd'
  amount: number

  constructor(amount: number) {
    this.amount = amount
  }
}

export class CounterAsyncAddAction implements Action<'CounterAsyncAdd'> {
  type: 'CounterAsyncAdd' = 'CounterAsyncAdd'
  amount: number

  constructor(amount: number) {
    this.amount = amount
  }
}

export class CounterLoadingAction implements Action<'CounterLoading'> {
  type: 'CounterLoading' = 'CounterLoading'
}

export class CounterLoadAction implements Action<'CounterLoad'> {
  type: 'CounterLoad' = 'CounterLoad'
  uiModel: CounterUIModel

  constructor(uiModel: CounterUIModel) {
    this.uiModel = uiModel
  }
}

export class CounterResetAction implements Action<'CounterReset'> {
  type: 'CounterReset' = 'CounterReset'
}

export class CounterAction {
  static CounterAdd(amount: number): CounterAddAction {
    return new CounterAddAction(amount)
  }

  static CounterAsyncAdd(amount: number): CounterAsyncAddAction {
    return new CounterAsyncAddAction(amount)
  }

  static CounterLoading(): CounterLoadingAction {
    return new CounterLoadingAction()
  }

  static CounterLoad(uiModel: CounterUIModel): CounterLoadAction {
    return new CounterLoadAction(uiModel)
  }

  static CounterReset(): CounterResetAction {
    return new CounterResetAction()
  }
}
