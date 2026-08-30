import {
  Action,
  Store,
  applyMiddleware,
  createConcurrentStore
} from 'redux_ark'
import { CounterReducer } from './CounterReducer'
import { CounterSideEffect } from './CounterSideEffect'
import { CounterState, createCounterState } from './CounterState'

export class CounterStoreProvider {
  static create(): Store<CounterState, Action> {
    const middleware = new CounterSideEffect()

    return createConcurrentStore<CounterState, Action>(
      new CounterReducer(),
      createCounterState(),
      applyMiddleware<CounterState, Action>(middleware)
    )
  }
}
