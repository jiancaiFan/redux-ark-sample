import { CounterUIModel } from './CounterUIModel'

export class CounterState {
  uiModel: CounterUIModel
  isLoading: boolean
  isSuccess: boolean
  isError: boolean
  errorMessage: string

  constructor(
    uiModel: CounterUIModel = new CounterUIModel(),
    isLoading: boolean = false,
    isSuccess: boolean = false,
    isError: boolean = false,
    errorMessage: string = ''
  ) {
    this.uiModel = uiModel
    this.isLoading = isLoading
    this.isSuccess = isSuccess
    this.isError = isError
    this.errorMessage = errorMessage
  }
}

export function createCounterState(): CounterState {
  return new CounterState()
}
