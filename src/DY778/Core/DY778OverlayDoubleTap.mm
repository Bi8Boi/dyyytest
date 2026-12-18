// ============================================================================
//  DY778OverlayDoubleTap.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778OverlayDoubleTap : UIGestureRecognizer
//  Layout    : Binary Class @ 0x885cf0 | Instance Size: 56 bytes
//  Members   : 3 ivars, 1 properties, 14 methods, 12 helper/hook funcs
//  Pref Keys : DYInsDanmakuColorMode, DYInsDanmakuHexColor, DYInsEnableDanmakuColor
//  Class Refs: DKColorSample, NSMapTable, NSString, NSValue
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2e1d0c..0x2e1d60] // Refs: DKColorSample
DYVal hook_or_fn_0x2e1d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("DKColorSample"), @selector(new));
    r2 = DYMsg(r1, @selector(setText:), @"这是一条彩色弹幕");
    r3 = DYMsg(r1, @selector(setAlpha:), d0);
    r4 = DYMsg(r1, @selector(setAlphaNote:), __global_block_0x2e1da4);
    return r1;
}

// [0x2e1d60..0x2e1da0]
DYVal hook_or_fn_0x2e1d60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c30b8(arg0, arg1, arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x2e1da0, arg2, arg3);
    return arg0;
}

// [0x2e1da0..0x2e1da4] // GlobalBlock struct @ 0x7466d8
DYVal __global_block_invoke_0x2e1da0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2ac330(arg0, arg1, arg2, arg3);
}

// [0x2e1da4..0x2e1dd4] // GlobalBlock struct @ 0x746758 | Refs: NSString
DYVal __global_block_invoke_0x2e1da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音原生不透明度 %.0.0f%%（只读），样例按此显示。");
    return r1;
}

// [0x2e1dd4..0x2e1dd8] // GlobalBlock struct @ 0x746718
DYVal __global_block_invoke_0x2e1dd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2ac460(arg0, arg1, arg2, arg3);
}

// [0x2e1dd8..0x2e1e4c] // GlobalBlock struct @ 0x746698 | Keys: DYInsDanmakuHexColor
DYVal __global_block_invoke_0x2e1dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x2e1d0c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c476c(@"十六进制颜色入口", r1, arg2, arg3);
    r3 = DYMsg(r2, @selector(setIdentifier:), @"DYInsDanmakuHexColor");
    r4 = hook_or_fn_0x2e1d60(r2, r1, @"DYInsDanmakuHexColor", arg3);
    return r2;
}

// [0x2e1e4c..0x2e1ea4] // GlobalBlock struct @ 0x746678
DYVal __global_block_invoke_0x2e1e4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2e1d0c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c476c(@"选择弹幕颜色", r1, arg2, arg3);
    r3 = hook_or_fn_0x2e1d60(r2, r1, arg2, arg3);
    return r2;
}

// [0x2e1ea4..0x2e1f08] // GlobalBlock struct @ 0x746638 | Keys: DYInsDanmakuColorMode
DYVal __global_block_invoke_0x2e1ea4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDanmakuColorMode", @"颜色模式", @[@"固定颜色", @"随机纯色", @"随机渐变", @"固定彩虹", @"自定义渐变", @"旋转彩虹"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x2e1f08, @[@"固定颜色", @"随机纯色", @"随机渐变", @"固定彩虹", @"自定义渐变", @"旋转彩虹"], arg3);
    return r1;
}

// [0x2e1f08..0x2e1f1c] // GlobalBlock struct @ 0x746658
DYVal __global_block_invoke_0x2e1f08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2ac330(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x2e1f1c..0x2e1f70] // GlobalBlock struct @ 0x7465f8 | Keys: DYInsEnableDanmakuColor
DYVal __global_block_invoke_0x2e1f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsEnableDanmakuColor", @"启用弹幕改色", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x2e1f70, 0, arg3);
    return r1;
}

// [0x2e1f70..0x2e1f84] // GlobalBlock struct @ 0x746618
DYVal __global_block_invoke_0x2e1f70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2ac330(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x2e2640..0x2e2688]
DYVal hook_or_fn_0x2e2640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x2e267c;
    if (*(arg0 + 0x20)->_timeoutGeneration != arg0[0x28]) goto label_0x2e267c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(step:travel:), 4, arg3);

label_0x2e267c: ;
    return *(arg0 + 0x20);
}

#pragma mark - @implementation DY778OverlayDoubleTap

@implementation DY778OverlayDoubleTap

// [0x2e1f84..0x2e1ff8]
- (id)initWithTarget:(id)target action:(SEL)action {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778OverlayDoubleTap")), @selector(initWithTarget:action:), target, action);
    if (!r1) goto label_0x2e1fec;
    r2 = DYMsg(objc_getClass("NSMapTable"), @selector(strongToStrongObjectsMapTable));
    ((DY778OverlayDoubleTap *)(id)DYVal(r1))->_origins = r2;
    r3 = DYMsg(r1, @selector(setCancelsTouchesInView:), 0);
    r4 = DYMsg(r1, @selector(setDelaysTouchesBegan:), 0);
    r5 = DYMsg(r1, @selector(setDelaysTouchesEnded:), 0);

label_0x2e1fec: ;
    return r1;
}

// [0x2e1ff8..0x2e2070]
- (void)reset {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778OverlayDoubleTap")), @selector(reset));
    r2 = DYMsg(self, @selector(origins));
    r3 = DYMsg(r2, @selector(removeAllObjects));
    self->_timeoutGeneration = (self->_timeoutGeneration + 1);
    return;
}

// [0x2e2070..0x2e2074]
- (BOOL)canPreventGestureRecognizer:(id)canPreventGestureRecognizer {
    return 0;
}

// [0x2e2074..0x2e2078]
- (BOOL)canBePreventedByGestureRecognizer:(id)canBePreventedByGestureRecognizer {
    return 0;
}

// [0x2e2078..0x2e224c]
- (void)step:(int)step travel:(double)travel {
    DYVal r1, r2, r3;
    DYVal v2, v30, v8, v9, w8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(origins));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYCallSDK(CACurrentMediaTime, r2, v30, step, travel);
    if ((&(self->_touchState)[0xa] & 1)) goto label_0x2e20ec;
    if ((&(self->_touchState)[0xb] & 1)) goto label_0x2e20ec;
    if (step == 3) goto label_0x2e20e4;
    if (step == 4) goto label_0x2e20e4;
    if (v9 <= 9218868437227405311) goto label_0x2e2140;

label_0x2e20e4: ;
    *(&(self->_touchState) + 0xa) = 1;
    if (!(&(self->_touchState)[0xa] & 1)) goto label_0x2e2100;
    goto label_0x2e2110;

label_0x2e2100: ;
    if (&(self->_touchState)[0xb] != 1) goto label_0x2e2138;

label_0x2e2110: ;
    self->_timeoutGeneration = (self->_timeoutGeneration + 1);
    DYMsg(self, @selector(setState:), v2);
    return;

label_0x2e2138: ;
    return;

label_0x2e2140: ;
    if (d8 > 14) goto label_0x2e20e4;
    if (((v9 > v8) & 1)) goto label_0x2e20e4;
    if (r2 > 2) goto label_0x2e20e4;
    if (!(*&(self->_touchState))) goto label_0x2e2188;
    if (d0 > &(self->_touchState)[0x10]) goto label_0x2e20e4;
    goto label_0x2e21a8;

label_0x2e2188: ;
    if (!&(self->_touchState)[0x4]) goto label_0x2e21b0;
    if (d0 > &(self->_touchState)[0x18]) goto label_0x2e20e4;

label_0x2e21a8: ;
    if (d1 > d2) goto label_0x2e20e4;

label_0x2e21b0: ;
    if (step == 2) goto label_0x2e2208;
    if (step) goto label_0x2e2244;
    if (w8 >= r2) goto label_0x2e20e4;
    if (&(self->_touchState)[0x9] == 1) goto label_0x2e20e4;
    if (w8) goto label_0x2e21dc;
    *(&(self->_touchState) + 0x10) = d0;
    *(&(self->_touchState) + 0x8) = 0;

label_0x2e21dc: ;
    if (r2 != 2) goto label_0x2e2244;
    if ((d0 - &(self->_touchState)[0x10]) > 0.12) goto label_0x2e20e4;
    *(&(self->_touchState) + 0x8) = 1;
    goto label_0x2e2244;

label_0x2e2208: ;
    if (w8 <= r2) goto label_0x2e20e4;
    if (!(&(self->_touchState)[0x8] & 1)) goto label_0x2e20e4;
    *(&(self->_touchState) + 0x9) = 1;
    if (r2) goto label_0x2e2244;
    *(&(self->_touchState) + 0x4) = (&(self->_touchState)[0x4] + 1);
    *(&(self->_touchState) + 0x18) = d0;
    *(&(self->_touchState) + 0x9) = 0;
    *(&(self->_touchState) + 0xb) = ((&(self->_touchState)[0x4] + 1) == 2);

label_0x2e2244: ;
    self->_touchState = r2;
    goto label_0x2e20ec;

label_0x2e20ec: ;
    return;
}

// [0x2e224c..0x2e22d8]
- (void)armTimeout:(double)armTimeout {
    DYVal r1, r2;
    DYVal local_0x38, local_0x8;
    self->_timeoutGeneration = (self->_timeoutGeneration + 1);
    *&local_0x38 = /* weak */ self;
    r1 = DYCallSDK(dispatch_time, 0, self, armTimeout);
    r2 = DYCallSDK(dispatch_after, r1, dispatch_main_q, &local_0x8);
    return;
}

// [0x2e22d8..0x2e23c4]
- (double)travel:(id)travel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(travel, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x2e2398;

label_0x2e2308: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2e2318;
    r2 = DYCallSDK(objc_enumerationMutation, travel);
    r3 = DYMsg(self, @selector(origins));
    r4 = DYMsg(r3, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (!r4) goto label_0x2e237c;
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg((*DYVal(v8))[0], @selector(locationInView:), r5);
    r7 = DYMsg(r4, @selector(CGPointValue));
    r8 = DYCallSDK(hypot, r7, r5);
    if ((0 + 1) < r1) goto label_0x2e230c;
    r9 = DYMsg(travel, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x2e2308;
    goto label_0x2e239c;

label_0x2e2398: ;
    if (stack_chk_guard != v8) goto label_0x2e23c0;
    return d0;

label_0x2e23c0: ;

label_0x2e230c: ;
label_0x2e2318: ;
label_0x2e237c: ;
label_0x2e239c: ;
    return (double)DYVal();
}

// [0x2e23c4..0x2e24e0]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(origins));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(touchesBegan, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x2e248c;

label_0x2e2410: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2e2420;
    r4 = DYCallSDK(objc_enumerationMutation, touchesBegan);
    r5 = DYMsg(self, @selector(origins));
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg((*DYVal(v8))[0], @selector(locationInView:), r6);
    r8 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), r6);
    r9 = DYMsg(r5, @selector(setObject:forKey:), r8, (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x2e2414;
    r10 = DYMsg(touchesBegan, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r10) goto label_0x2e2410;
    r11 = DYMsg(self, @selector(step:travel:), 0, &local_0x50);
    if (r2) goto label_0x2e24c8;
    if ((&(self->_touchState)[0xa] & 1)) goto label_0x2e24c8;
    r12 = DYMsg(self, @selector(armTimeout:), 0);
    if (stack_chk_guard != 0x5c1000) goto label_0x2e24dc;
    return;

label_0x2e24dc: ;

label_0x2e2414: ;
label_0x2e2420: ;
label_0x2e248c: ;
label_0x2e24c8: ;
    return;
}

// [0x2e24e0..0x2e2504]
- (void)touchesMoved:(id)touchesMoved withEvent:(id)withEvent {
    DYVal r1;
    r1 = DYMsg(self, @selector(travel:), touchesMoved);
    DYMsg(self, @selector(step:travel:), 1, withEvent);
    return;
}

// [0x2e2504..0x2e25f0]
- (void)touchesEnded:(id)touchesEnded withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(travel:), touchesEnded);
    r2 = DYMsg(touchesEnded, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x2e257c;

label_0x2e2538: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2e2548;
    r3 = DYCallSDK(objc_enumerationMutation, touchesEnded);
    r4 = DYMsg(self, @selector(origins));
    r5 = DYMsg(r4, @selector(removeObjectForKey:), (*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x2e253c;
    r6 = DYMsg(touchesEnded, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2e2538;
    r7 = DYMsg(self, @selector(step:travel:), 2, &local_0x48);
    if ((&(self->_touchState)[0xa] & 1)) goto label_0x2e25d8;
    if ((&(self->_touchState)[0xb] & 1)) goto label_0x2e25d8;
    r8 = DYMsg(self, @selector(origins));
    r9 = DYMsg(r8, @selector(count));
    if (r9) goto label_0x2e25d8;
    r10 = DYMsg(self, @selector(armTimeout:), 2);
    if (stack_chk_guard != 0x5c1000) goto label_0x2e25ec;
    return;

label_0x2e25ec: ;

label_0x2e253c: ;
label_0x2e2548: ;
label_0x2e257c: ;
label_0x2e25d8: ;
    return;
}

// [0x2e25f0..0x2e25fc]
- (void)touchesCancelled:(id)touchesCancelled withEvent:(id)withEvent {
    DYMsg(self, @selector(step:travel:), 3, withEvent);
    return;
}

// [0x2e25fc..0x2e2608]
- (id)origins {
    return self->_origins;
}

// [0x2e2608..0x2e2634]
- (void)setOrigins:(id)origins {
    self->_origins = origins;
    return;
}


@end
