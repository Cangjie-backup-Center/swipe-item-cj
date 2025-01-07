# swipe-item-cj 特性文档

## 介绍

swipe-item-cj 支持组件左右滑动。

## 1 左右滑动容器

### 1.1 SwipeItemLayout Component API Description

- surfaceView 滑动组件宽度、高度推荐和组件宽度、高度（ mWidth、mHeight）保持一致。
- 用户自定义 bottomViewRight 右滑动组件宽度推荐和 SwipeLayout 组件参数（bottomViewRightW）保持一致。
- 用户自定义 bottomViewLeft 左滑动组件宽度推荐和 SwipeLayout 组件参数（bottomViewLeftW）保持一致。

```cangjie
@Component
public class SwipeItemLayout {
    @BuilderParam
    let surfaceView: (String, Int64) -> Unit     // 滑动组件
    @Link
    var itemContent: String = ""                 // 组件内容
    @Link
    var itemId: Int64 = 0                        // 组件索引
    @BuilderParam
    let swipeRightView: (Int64) -> Unit          // 设置右侧滑动布局样式
    @BuilderParam
    let swipeLeftView: (Int64) -> Unit           // 设置左侧滑动布局样式
    var mWidth: Float64                          // 设置组件宽度，单位 百分比，范围（0 ~ 100.0）
    var mHeight: Float64                         // 设置组件高度，单位 vp，当小于 0.0 时，取 0.0
    var swipeRightWidth: Float64                 // 设置右侧布局宽度，单位 vp，范围（0 ~ 当前设备屏幕宽度）
    var swipeLeftWidth: Float64                  // 设置左侧布局宽度，单位 vp，范围（0 ~ 当前设备屏幕宽度）
    var rightDisable: Bool                       // 是否禁用右侧滑动，默认 false
    var leftDisable: Bool                        // 是否禁用左侧滑动，默认 false
    var mDuration: Int32                        // 设置动画持续时间，默认 200 ms
}
```
### 1.2 示例

```cangjie
import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import swipeitem.*
import ohos.prompt_action.*
import ohos.hilog.Hilog

@Entry
@Component
class NormalView {
    var content: String = "侧滑内容子组件侧滑内容子组件侧滑内容子组件"
    protected override func aboutToAppear() {
        AppLog.info("aboutToAppear")
    }

    @Builder
    func surfaceView(itemContent: String, itemId: Int64) {
        Text(itemContent).fontSize(16).width(100.percent).height(45).fontColor(Color(0x999999)).backgroundColor(
            Color(0xEBEBEB)).padding(left: 10.0)
    }
    @Builder
    func swipeRightView(itemId: Int64) {
        Text("删除").fontSize(14).backgroundColor(0xFFFF1E38).fontColor(Color.WHITE).width(100.percent).height(
            100.percent).textAlign(TextAlign.Center).onClick(
            {
            evt => PromptAction.showToast(
                message: "delete",
                duration: 1500,
            )
        })
    }
    @Builder
    func swipeLeftView(itemId: Int64) {
        Text("选择").fontSize(14).backgroundColor(0x317aff).fontColor(Color.WHITE).width(100.percent).height(
            100.percent).textAlign(TextAlign.Center).onClick(
            {
            evt => PromptAction.showToast(
                message: "choose",
                duration: 1500,
            )
        })
    }

    func build() {
        Row {
            Column() {
                ColumnSplit() {
                    SwipeItemLayout(
                        mWidth: 100.0,
                        mHeight: 45.0,
                        swipeLeftWidth: 85.0,
                        swipeRightWidth: 85.0,
                        surfaceView: surfaceView,
                        swipeLeftView: this.swipeLeftView,
                        swipeRightView: this.swipeRightView,
                        itemContent: content,
                        itemId: 0
                    )
                }.height(10.percent)
            }.width(100.percent)
        }.height(100.percent)
    }
}  
```