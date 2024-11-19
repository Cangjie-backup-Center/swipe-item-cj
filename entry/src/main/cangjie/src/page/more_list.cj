/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.page

import ohos.display.*
import swipeitem.*
import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.prompt_action.*

@Entry
@Component
public class MoreList {
    private var arr: Array<Int64> = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23,
    24, 25, 26]
    private var text: String = ".Do not, for one repulse, forgo the purpose that you resolved to effort."

    @Builder
    func surfaceView(itemContent: String, itemId: Int64) {
        Text("${itemContent + this.text}").fontSize(16).width(100.percent).height(60).fontColor(Color(0x999999)).padding(left: 10.0)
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
        Column() {
            List(initialIndex: 0) {
                ForEach(
                    this.arr,
                    itemGeneratorFunc: {
                        item: Int64, index: Int64 => ListItem() {
                            SwipeItemLayout(
                                mWidth: 100.0,
                                mHeight: 60.0,
                                swipeLeftWidth: 85.0,
                                swipeRightWidth: 85.0,
                                surfaceView: surfaceView,
                                swipeLeftView: this.swipeLeftView,
                                swipeRightView: this.swipeRightView,
                                itemContent: item.toString(),
                                itemId: index
                            )
                        }
                    }
                )
            }.divider(strokeWidth: 5.px, color: Color(0xd2d3cc)).width(100.percent)
        }.width(100.percent).height(100.percent).padding(top: 5)
    }
}
