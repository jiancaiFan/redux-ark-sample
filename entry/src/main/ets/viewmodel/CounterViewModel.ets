import {
  Action,
  Store,
  StoreSubscriber,
  StoreSubscription
} from 'redux_ark'
import { CounterAction } from '../reduxsample/counter/CounterAction'
import { CounterState } from '../reduxsample/counter/CounterState'
import { CounterStoreProvider } from '../reduxsample/counter/CounterStoreProvider'

@ObservedV2
export class CounterViewModel implements StoreSubscriber {
  private store: Store<CounterState, Action> = CounterStoreProvider.create()
  @Trace public state: CounterState = this.store.getState()
  private subscription?: StoreSubscription

  start(): void {
    if (this.subscription === undefined) {
      this.subscription = this.store.subscribe(this)
    }
  }

  onStateChanged(): void {
    this.state = this.store.getState()
  }

  onCleared(): void {
    if (this.subscription !== undefined) {
      this.subscription.unsubscribe()
      this.subscription = undefined
    }
  }

  add(amount: number): void {
    this.store.dispatch(CounterAction.CounterAdd(amount))
  }

  asyncAdd(amount: number): void {
    this.store.dispatch(CounterAction.CounterAsyncAdd(amount))
  }

  reset(): void {
    this.store.dispatch(CounterAction.CounterReset())
  }
}
