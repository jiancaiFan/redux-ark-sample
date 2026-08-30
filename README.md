# redux_ark sample

`redux_ark` 是面向 HarmonyOS ArkTS / ArkUI 全新设计的 Redux 状态管理库，核心行为以官方 [`redux@5.0.1`](https://github.com/reduxjs/redux/tree/v5.0.1) 为功能基线。本示例通过 OHPM 安装 `redux_ark@1.0.0`，并提供简洁的 `createConcurrentStore` Store 创建入口。

库的完整介绍、优势和接入指南见 [`redux-ark`](https://github.com/jiancaiFan/redux-ark)。

## 工程位置与依赖

- DevEco Studio 工程：`/Users/ericfan/DevEcoStudioProjects/redux_sample`
- OHPM 依赖：`redux_ark@1.0.0`
- 包名：`redux_ark`
- 版本：`1.0.0`
- 入口：`redux_ark/index.ets`
- 当前工程 SDK：HarmonyOS `6.1.1(24)`

`entry/oh-package.json5`：

```json5
{
  "dependencies": {
    "redux_ark": "1.0.0"
  }
}
```

## redux@5.0.1 core 迁移清单

### 官方公开函数

- [x] `createStore`：支持 reducer 初始化、可选 preloaded state、第二或第三参数 enhancer、dispatch、getState、subscribe、replaceReducer。
- [x] `createConcurrentStore`：面向鸿蒙业务的简洁入口，与 `createStore` 保持相同 Redux 语义。
- [x] `combineReducers`：支持 slice 初始化探测、未知 action 探测、undefined 返回检查、引用相等、未知 state key 清理和一次性警告。
- [x] `bindActionCreators`：支持单个 creator 与 creator map，并把创建结果交给 dispatch。
- [x] `applyMiddleware`：保持声明顺序、完整 next 链、最新 getState，以及递归 dispatch 重新经过 middleware 链。
- [x] `compose`：保持从右到左组合；ArkTS 以 `Operator<T>.apply()` 表示可组合函数，store enhancer 也是一个 Operator。
- [x] `isAction`：校验 ArkTS typed action 及字符串 `type`。
- [x] `isPlainObject`：排除 null、数组、Date、Error、Map、Set，并接受 ArkTS class 表达的 typed action。

### Store 行为

- [x] 创建时派发等价 INIT 行为并由 reducer 生成默认 state。
- [x] reducer 执行期间禁止 dispatch、getState、subscribe 和 unsubscribe。
- [x] reducer 抛错后恢复 dispatch 状态。
- [x] subscribe/unsubscribe 幂等。
- [x] dispatch 前对订阅者做快照；当前通知期间新增或删除监听者只影响下一次 dispatch。
- [x] 支持监听者中的嵌套 dispatch，并使用当时最新订阅快照。
- [x] dispatch 返回传入的同一个 action。
- [x] replaceReducer 保留已有 state，并触发等价 REPLACE 行为。
- [x] Observable 首次订阅立即发送当前 state，之后发送更新，并支持 unsubscribe。

### 官方源码文件对照

- [x] `src/createStore.ts` → `redux/createStore.ets`
- [x] `src/applyMiddleware.ts` → `redux/applyMiddleware.ets`
- [x] `src/bindActionCreators.ts` → `redux/bindActionCreators.ets`
- [x] `src/combineReducers.ts` → `redux/combineReducers.ets`
- [x] `src/compose.ts` → `redux/compose.ets`
- [x] `src/types/actions.ts` → `redux/types/actions.ets`
- [x] `src/types/middleware.ts` → `redux/types/middleware.ets`
- [x] `src/types/reducers.ts` → `redux/types/reducers.ets`
- [x] `src/types/store.ts` → `redux/types/store.ets`
- [x] `src/utils/actionTypes.ts`、`isAction.ts`、`isPlainObject.ts`、`kindOf.ts`、`warning.ts` → 对应 ArkTS utils 文件。
- [x] 未迁入 `formatProdErrorMessage.ts`：鸿蒙版直接保留完整错误信息，不使用 Web/npm 生产构建的压缩错误码。
- [x] 未迁入 `symbol-observable.ts`：ArkTS 不支持 `Symbol.observable`，由显式 `store.observable()` 完整替代。
- [x] `src/index.ts` 的 Redux 功能导出 → `redux_ark/index.ets`；历史兼容别名不进入鸿蒙公共 API。

### 有意移除的兼容接口

- [x] 未保留 `legacy_createStore`：它只是 `createStore` 的历史别名，不提供额外运行能力。
- [x] 未保留 `AnyAction`、`UnknownAction`：鸿蒙端统一使用显式 `Action`，内部泛型也不再依赖兼容类型。
- [x] 未公开 `__DO_NOT_USE__ActionTypes`：INIT、REPLACE、PROBE 仍由库内部完整使用，但不暴露给业务代码。
- [x] 未保留 `UnknownIfNonSpecific`：它只服务于 TypeScript 条件类型推导，ArkTS 公共 API 不需要。

## ArkTS 必要适配

这里的“完整迁移”指 Redux 5.0.1 core 的功能和可观察行为完整，不代表把 JavaScript 动态类型 API 原样复制。以下差异是为了遵守华为当前 ArkTS 静态语法规则：

- 官方的 `any`、`unknown` 改为 `Action`、`ReduxValue` 或明确泛型，生产 `.ets` 中没有 `any`/`unknown`。
- reducer、dispatch、middleware、listener 等调用签名改为具名接口方法，避免对象调用签名和动态函数属性。
- 官方动态对象 map 改为 `ReducersMapObject`、`ActionCreatorsMapObject` 和 `StateObject`，避免 index signature、动态属性和 `for...in`。
- 官方任意函数 `compose` 改为组合 `Operator<T>`；实现 `apply(value)` 即可参与组合。
- `Symbol.observable` 在 ArkTS 中不可用，因此改为显式的 `store.observable()`，其订阅行为与官方一致。
- ArkTS action 通常由 class 表达；因此 `isPlainObject` 把 typed class action 当作合法 action，同时排除常见内建容器对象。
- 官方依靠 conditional、mapped、intersection type 推导出的类型，在 ArkTS 中使用显式 class/interface 和可导出的适配类型表达。
- `createConcurrentStore` 是 `createStore` 的鸿蒙友好别名；它不承诺跨 Worker 共享同一个 store。

对齐依据：[华为《从 TypeScript 到 ArkTS 的适配指导》](https://developer.huawei.com/consumer/cn/doc/doccenter-getting-started/typescript-to-arkts-migration)和[适配指导案例](https://developer.huawei.com/consumer/cn/doc/doccenter-getting-started/arkts-more-cases)。

## HarmonyOS 示例结构

- `entry/src/main/ets/reduxsample/counter/CounterAction.ets`
- `entry/src/main/ets/reduxsample/counter/CounterMapper.ets`
- `entry/src/main/ets/reduxsample/counter/CounterUIModel.ets`
- `entry/src/main/ets/reduxsample/counter/CounterState.ets`
- `entry/src/main/ets/reduxsample/counter/CounterReducer.ets`
- `entry/src/main/ets/reduxsample/counter/CounterSideEffect.ets`
- `entry/src/main/ets/reduxsample/counter/CounterStoreProvider.ets`
- `entry/src/main/ets/viewmodel/CounterViewModel.ets`
- `entry/src/main/ets/pages/Index.ets`

Store 创建方式：

```typescript
return createConcurrentStore<CounterState, Action>(
  new CounterReducer(),
  createCounterState(),
  applyMiddleware<CounterState, Action>(new CounterSideEffect())
)
```

首页提供 `+1`、`-1`、`+5`、`Reset`、`Async +1`，并显示当前 state、dispatch 次数和 action log。`Async +1` 使用延时展示 middleware 的异步能力，完成后由 `CounterMapper.toUIModel()` 处理 Action 数据，再派发携带 UIModel 的 load action；示例不模拟网络请求，也不会再次派发 add action。

## 验证

ArkTS 全量非增量构建：

```shell
DEVECO_SDK_HOME=/Applications/DevEco-Studio.app/Contents/sdk \
PATH=/Applications/DevEco-Studio.app/Contents/tools/ohpm/bin:/Applications/DevEco-Studio.app/Contents/tools/hvigor/bin:$PATH \
/Applications/DevEco-Studio.app/Contents/tools/hvigor/bin/hvigorw \
assembleHap --mode module -p module=entry@default -p product=default --no-incremental
```

行为回归用例位于 [`redux-ark/test/ReduxCoreBehavior.ets`](https://github.com/jiancaiFan/redux-ark/blob/main/test/ReduxCoreBehavior.ets)，覆盖 store、subscription snapshot、nested dispatch、middleware、compose、observable、bindActionCreators 和 combineReducers。

当前验证结果：ArkTS 编译 `0 error`，行为回归全部通过。未配置签名时，Hvigor 只会提示跳过 HAP 签名；DevEco SDK 打包工具还可能输出自身的 JDK Unsafe 弃用警告，均不是项目源码或 ArkTS 语法错误。
