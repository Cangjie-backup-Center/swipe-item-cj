/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package swipeitem

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.resource_manager.*
import ohos.prompt_action.*
import std.math.abs
import ohos.display.*
import ohos.hilog.*

@Component
public class SwipeItemLayout {
    @Link
    var itemContent: String = ""
    @Link
    var itemId: Int64 = 0
    var mWidth: Float64 = 100.0
    var mHeight: Float64 = 90.0
    var swipeLeftWidth: Float64 = 120.0
    var swipeRightWidth: Float64 = 120.0
    var mDuration: Int32 = 200
    var leftDisable: Bool = false
    var rightDisable: Bool = false

    @BuilderParam
    let surfaceView: (String, Int64) -> Unit
    @BuilderParam
    let swipeLeftView: (Int64) -> Unit
    @BuilderParam
    let swipeRightView: (Int64) -> Unit

    private var sX: Float64 = 0.0
    private var sY: Float64 = 0.0
    @State
    var offsetX: Float64 = 0.0
    @State
    var offsetY: Float64 = 0.0
    var rightSlideEnable: Bool = true
    var leftSlideEnable: Bool = true
    private var previousX: Float64 = 0.0

    protected override func aboutToAppear() {
        var screenW: Float64 = px2vp(Length(Float64(getDefaultDisplaySync().width), unitType: LengthType.px)).getOrThrow(
            ).value
        this.swipeRightWidth = if (swipeRightWidth >= screenW) {
            screenW
        } else if (swipeRightWidth < 0.0) {
            0.0
        } else {
            this.swipeRightWidth
        }
        this.swipeLeftWidth = if (swipeLeftWidth >= screenW) {
            screenW
        } else if (swipeLeftWidth < 0.0) {
            0.0
        } else {
            this.swipeLeftWidth
        }
        this.mWidth = if (this.mWidth > 100.0) {
            100.0
        } else {
            this.mWidth
        }
    }

    func build() {
        Row() {
            if (!leftDisable) {
                Row() {
                    this.swipeLeftView(itemId)
                }.width(this.swipeLeftWidth).position(x: -this.swipeLeftWidth, y: 0.0).onTouch(
                    {
                        event =>
                        if (event.eventType.toString() == "Down") {
                            this.sX = event.touches[0].screenX
                            this.sY = event.touches[0].screenY
                        }

                        if (event.eventType.toString() == "Move") {
                            let moveX = event.touches[0].screenX - this.sX
                            let moveY = event.touches[0].screenY - this.sY
                            if (abs(moveX) > abs(moveY)) {
                                if (this.offsetY == 0.0) {
                                    if (moveX < 0.0 && moveY < 30.0 && moveY > -30.0) {
                                        if (this.offsetX > 0.0) {
                                            this.rightSlideEnable = false
                                            if (-moveX <= this.swipeLeftWidth) {
                                                this.offsetX = moveX + this.swipeLeftWidth
                                                return
                                            } else {
                                                this.offsetX = 0.0
                                            }
                                        }
                                    }
                                }
                            }
                            this.previousX = event.touches[0].screenX
                        }

                        if (event.eventType.toString() == "Up") {
                            let moveX = event.touches[0].screenX - this.sX
                            animateTo(
                                AnimateParam(
                                    duration: this.mDuration,
                                    tempo: 1.0,
                                    curve: Curve.FastOutLinearIn,
                                    iterations: 1,
                                    playMode: PlayMode.Normal,
                                    onFinish: {
                                        =>
                                        this.rightSlideEnable = true
                                        this.leftSlideEnable = true
                                    }
                                ),
                                {
                                    => if (this.offsetX > 0.0 && this.leftSlideEnable) {
                                        if (moveX >= 40.0) {
                                            this.offsetX = this.swipeLeftWidth
                                        } else if (moveX > 0.0) {
                                            this.offsetX = 0.0
                                        }

                                        if (moveX <= -40.0) {
                                            this.offsetX = 0.0
                                        } else if (moveX < 0.0) {
                                            this.offsetX = this.swipeLeftWidth
                                        }
                                        return
                                    }
                                }
                            )
                        }
                    }
                )
            }

            Row() {
                this.surfaceView(itemContent, itemId)
            }.onTouch(
                {
                    event =>
                    if (event.eventType.toString() == "Down") {
                        this.sX = event.touches[0].screenX
                        this.sY = event.touches[0].screenY
                    }

                    if (event.eventType.toString() == "Move") {
                        let moveX = event.touches[0].screenX - this.sX
                        let moveY = event.touches[0].screenY - this.sY
                        if (abs(moveX) > abs(moveY)) {
                            if (this.offsetY == 0.0) {
                                if (!rightDisable && moveX < 0.0 && moveY < 30.0 && moveY > -30.0) {
                                    if (this.offsetX > 0.0) {
                                        this.rightSlideEnable = false
                                        if (-moveX < this.swipeLeftWidth) {
                                            this.offsetX = moveX + this.swipeLeftWidth
                                        } else {
                                            this.offsetX = 0.0
                                        }
                                        return
                                    }

                                    if (this.rightSlideEnable) {
                                        if (this.offsetX <= 0.0 && this.offsetX > -this.swipeRightWidth && -moveX <= this.
                                            swipeRightWidth) {
                                            this.offsetX = moveX
                                        } else if (-moveX > this.swipeRightWidth) {
                                            this.offsetX = -this.swipeRightWidth
                                            this.sX = event.touches[0].screenX
                                            this.leftSlideEnable = false
                                        }
                                    }
                                } else if (!leftDisable && moveX > 0.0 && moveY < 30.0 && moveY > -30.0) { //右滑
                                    if (this.offsetX < 0.0) {
                                        this.leftSlideEnable = false
                                        if (moveX <= this.swipeRightWidth) {
                                            this.offsetX = moveX - this.swipeRightWidth
                                            return
                                        } else {
                                            this.offsetX = 0.0
                                        }
                                    }

                                    if (this.leftSlideEnable) {
                                        if (this.offsetX >= 0.0 && this.offsetX < this.swipeLeftWidth && moveX <= this.
                                            swipeLeftWidth) {
                                            this.offsetX = moveX
                                        } else if (moveX > this.swipeRightWidth) {
                                            this.offsetX = this.swipeLeftWidth
                                            this.sX = event.touches[0].screenX
                                            this.rightSlideEnable = false
                                        }
                                    }
                                }
                            }
                        }
                        this.previousX = event.touches[0].screenX
                    }

                    if (event.eventType.toString() == "Up") {
                        let moveX = event.touches[0].screenX - this.sX
                        let moveY = event.touches[0].screenY - this.sY
                        animateTo(
                            AnimateParam(
                                duration: this.mDuration,
                                tempo: 1.0,
                                curve: Curve.FastOutLinearIn,
                                iterations: 1,
                                playMode: PlayMode.Normal,
                                onFinish: {
                                    =>
                                    this.rightSlideEnable = true
                                    this.leftSlideEnable = true
                                }
                            ),
                            {
                                =>
                                if (this.offsetX > 0.0 && this.leftSlideEnable) {
                                    if (moveX >= 40.0) {
                                        this.offsetX = this.swipeLeftWidth
                                    } else if (moveX > 0.0) {
                                        this.offsetX = 0.0
                                    }
                                    if (moveX < -40.0) {
                                        this.offsetX = 0.0
                                    } else if (moveX < 0.0) {
                                        this.offsetX = this.swipeLeftWidth
                                    }
                                    return
                                }

                                if (this.offsetX < 0.0 && this.rightSlideEnable) {
                                    if (moveX >= 40.0) {
                                        this.offsetX = 0.0
                                    } else if (moveX > 0.0) {
                                        this.offsetX = -this.swipeRightWidth
                                    }

                                    if (moveX <= -40.0) {
                                        this.offsetX = -this.swipeRightWidth
                                    } else if (moveX < 0.0) {
                                        this.offsetX = 0.0
                                    }
                                    return
                                }
                            }
                        )
                    }
                }
            )
            if (!rightDisable) {
                Row() {
                    this.swipeRightView(itemId)
                }.height(this.mHeight).width(this.swipeRightWidth).onTouch(
                    {
                        event =>
                        if (event.eventType.toString() == "Down") {
                            this.sX = event.touches[0].screenX
                            this.sY = event.touches[0].screenY
                        }

                        if (event.eventType.toString() == "Move") {
                            let moveX = event.touches[0].screenX - this.sX
                            let moveY = event.touches[0].screenY - this.sY
                            if (abs(moveX) > abs(moveY)) {
                                if (this.offsetY == 0.0) {
                                    if (moveX < 0.0 && moveY < 30.0 && moveY > -30.0) {
                                    } else if (moveX > 0.0 && moveY < 30.0 && moveY > -30.0) {
                                        if (this.offsetX < 0.0) {
                                            this.leftSlideEnable = false
                                            if (moveX <= this.swipeRightWidth) {
                                                this.offsetX = moveX - this.swipeRightWidth
                                                return
                                            } else {
                                                this.offsetX = 0.0
                                            }
                                        }
                                    }
                                }
                            }
                            this.previousX = event.touches[0].screenX
                        }

                        if (event.eventType.toString() == "Up") {
                            let moveX = event.touches[0].screenX - this.sX
                            animateTo(
                                AnimateParam(
                                    duration: this.mDuration,
                                    tempo: 1.0,
                                    curve: Curve.FastOutLinearIn,
                                    iterations: 1,
                                    playMode: PlayMode.Normal,
                                    onFinish: {
                                        =>
                                        this.rightSlideEnable = true
                                        this.leftSlideEnable = true
                                    }
                                ),
                                {
                                    => if (this.offsetX < 0.0 && this.rightSlideEnable) {
                                        if (moveX >= 40.0) {
                                            this.offsetX = 0.0
                                        } else if (moveX > 0.0) {
                                            this.offsetX = -this.swipeRightWidth
                                        }

                                        if (moveX <= -40.0) {
                                            this.offsetX = -this.swipeRightWidth
                                        } else if (moveX < 0.0) {
                                            this.offsetX = 0.0
                                        }
                                        return
                                    }
                                }
                            )
                        }
                    }
                )
            }
        }.width(this.mWidth.percent).height(this.mHeight).position(x: this.offsetX, y: this.offsetY)
    }
}
