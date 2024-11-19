/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.page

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