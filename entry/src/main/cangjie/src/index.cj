/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import swipeitem.*
import ohos.prompt_action.*
import ohos.hilog.Hilog
import ohos.router.*

@Entry
@Component
class EntryView {
    let arr =[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
    func build() {
        Stack(Alignment.TopStart){
            Column() {
                Text("左右侧滑动示例")
                .fontSize(15)
                .width(100.percent)
                .textAlign(TextAlign.Center)
                .fontColor(Color.WHITE)
                .height(50)
                .backgroundColor(Color(0x666060)).margin(bottom: 10)
                List( space: 20, initialIndex: 0 ) {
                    ListItem() {
                        Text("one list")
                        .width(100.percent).height(50).fontSize(16)
                        .textAlign(TextAlign.Center).borderRadius(10).backgroundColor(0xFFFFFF)
                        .onClick({ _ =>
                             Router.push(url: "NormalView")
                        })
                    }
                    ListItem() {
                        Text("more list")
                        .width(100.percent).height(50).fontSize(16)
                        .textAlign(TextAlign.Center).borderRadius(10).backgroundColor(0xFFFFFF)
                        .onClick({ _ =>
                             Router.push(url: "MoreList")
                        })
                    }
                    ListItem() {
                        Text("large Width")
                        .width(100.percent).height(50).fontSize(16)
                        .textAlign(TextAlign.Center).borderRadius(10).backgroundColor(0xFFFFFF)
                        .onClick({ _ =>
                             Router.push(url: "LargrWidthView")
                        })
                    }
                }.id("list")
                .listDirection(Axis.Vertical) // 排列方向
                .scrollBar(BarState.Off)
                .divider(strokeWidth: 2.px, color: Color(0xFFFFFF), startMargin: 10.px, endMargin: 10.px) // 每行之间的分界线
                .edgeEffect(EdgeEffect.Spring) // 边缘效果设置为Spring
                .onScrollIndex({firstIndex: Int32, lastIndex: Int32 =>
                        BaseLog.info("first" + firstIndex.toString())
                        BaseLog.info("last" + lastIndex.toString())
                      })
                .width(90.percent)
                }
            .width(100.percent)
            .height(100.percent)
            .backgroundColor(0xDCDCDC)
            .padding(top: 5.px )
        }

    }
}
