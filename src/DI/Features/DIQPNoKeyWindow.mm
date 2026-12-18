// ============================================================================
//  DIQPNoKeyWindow.mm
//  Subsystem : DI / Features
//  Hierarchy : DIQPNoKeyWindow : UIWindow
//  Layout    : Binary Class @ 0x888720 | Instance Size: 9 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 9 helper/hook funcs
//  Pref Keys : DYInsCommentCornerRadius, DYInsProgressPlayedOnly, DYInsProgressStyle, DYInsSpeedLockGlass, DYInsSpeedLockGlassClear
//  Class Refs: DIInsCustomProgressOverlayView, NSHashTable, NSUserDefaults, UIBlurEffect, UIColor, UIGlassEffect
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x43dc00..0x43dc9c] // Refs: UIBlurEffect, UIColor, UIGlassEffect
DYVal hook_or_fn_0x43dc00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x43dc74;
    r2 = hook_or_fn_0x02b0e4(r1, 26, 0, 0);
    if (!r2) goto label_0x43dc74;
    r3 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), arg0);
    r4 = DYMsg(r3, @selector(setInteractive:), 1);
    if (!arg0) goto label_0x43dc90;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, 0);
    r6 = DYMsg(r3, @selector(setTintColor:), r5);
    goto label_0x43dc90;

label_0x43dc74: ;
    r7 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 16);

label_0x43dc90: ;
    return r7;
}

// [0x43dc9c..0x43e0cc] // Keys: DYInsProgressPlayedOnly | Refs: DIInsCustomProgressOverlayView, NSHashTable, NSUserDefaults, UIColor
DYVal hook_or_fn_0x43dc9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x0, local_0x108, local_0x40, local_0x88;
    DYVal stack_chk_guard, v2, v30, v8, w1;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x43e070;
    if (g_data_0x8901c0) goto label_0x43dcf0;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8901c0 = r1;
    r2 = DYMsg(g_data_0x8901c0, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x45cc94(r2, v30, arg0, arg3);
    r4 = DYMsg(arg0, @selector(valueForKey:), @"containerView");

label_0x43dd18: ;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf02);
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(boolForKey:), @"DYInsProgressPlayedOnly");
    if (!r3) goto label_0x43def0;
    if (r7) goto label_0x43def0;
    r8 = DYMsg(arg0, @selector(clipsToBounds));
    if (!r8) goto label_0x43dd70;
    r9 = DYMsg(arg0, @selector(setClipsToBounds:), 0);

label_0x43dd70: ;
    r10 = DYMsg(arg0, @selector(layer));
    r11 = DYMsg(r10, @selector(masksToBounds));
    if (!r11) goto label_0x43ddac;
    r12 = DYMsg(arg0, @selector(layer));
    r13 = DYMsg(r12, @selector(setMasksToBounds:), 0);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(arg0, @selector(setBackgroundColor:), r14);
    if (r5) goto label_0x43ddf0;
    r16 = DYMsg(arg0, @selector(bounds));
    r17 = DYMsg(DYMsg(objc_getClass("DIInsCustomProgressOverlayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r18 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf02, r17, 1);
    r19 = DYMsg(arg0, @selector(addSubview:), r17);

label_0x43ddf0: ;
    r20 = DYMsg(r17, @selector(superview));
    if (r20 == arg0) goto label_0x43de10;
    r21 = DYMsg(arg0, @selector(addSubview:), r17);
    r22 = DYMsg(arg0, @selector(bringSubviewToFront:), r17);
    if (!r4) goto label_0x43de1c;
    r23 = DYMsg(r4, @selector(setHidden:), 1);
    r24 = DYMsg(arg0, @selector(subviews));
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r25) goto label_0x43de7c;

label_0x43de40: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43de50;
    r26 = DYCallSDK(objc_enumerationMutation, r24);
    if ((*DYVal(v8))[0] == r17) goto label_0x43de64;
    r27 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 1);
    r28 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r25) goto label_0x43de44;
    r29 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r29) goto label_0x43de40;

label_0x43de7c: ;
    r30 = DYMsg(arg0, @selector(bounds));
    r31 = DYCallSDK(CGRectGetWidth, r30);
    r32 = DYMsg(arg0, @selector(bounds));
    r33 = DYCallSDK(CGRectGetHeight, r32);
    if (((r4 == 0) & 1)) goto label_0x43ded4;
    r34 = DYMsg(r4, @selector(frame));
    r35 = DYCallSDK(CGRectGetHeight, r34);
    if ((d0 - d9) <= 0.5) goto label_0x43ded4;
    r36 = DYMsg(r4, @selector(frame));
    r37 = DYCallSDK(CGRectGetMidY, r36);
    r38 = DYMsg(r17, @selector(setFrame:), CGRectMake(0.0, -0.5, 14, d3));
    r39 = DYMsg(arg0, @selector(isHidden));
    if (!(r39 & 1)) goto label_0x43df84;
    goto label_0x43df98;

label_0x43def0: ;
    if (!r17) goto label_0x43df10;
    r40 = DYMsg(r17, @selector(setHidden:), 1);
    r41 = DYMsg(r17, @selector(syncDisplayLinkState));
    r42 = DYMsg(r17, @selector(removeFromSuperview));
    r43 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf02, 0, 1);

label_0x43df10: ;
    if ((r24 & 1)) goto label_0x43e068;
    if (!r4) goto label_0x43df1c;
    r44 = DYMsg(r4, @selector(setHidden:), 0);
    r45 = DYMsg(arg0, @selector(subviews));
    r46 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (!r46) goto label_0x43df7c;

label_0x43df44: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43df54;
    r47 = DYCallSDK(objc_enumerationMutation, r45);
    if ((*DYVal(v8))[0] == r17) goto label_0x43df64;
    r48 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 1);
    if ((0 + 1) < r46) goto label_0x43df48;
    r49 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (r49) goto label_0x43df44;
    goto label_0x43e068;
    r50 = DYMsg(arg0, @selector(alpha));
    r51 = DYMsg(r17, @selector(setHidden:), (1 > 0.02));
    r52 = DYMsg(r17, @selector(setStyleMode:), r45);
    r53 = DYMsg(arg0, @selector(valueForKey:), @"value");
    r54 = DYMsg(r53, @selector(floatValue));
    r55 = DYMsg(arg0, @selector(valueForKey:), @"minimumValue");
    r56 = DYMsg(r55, @selector(floatValue));
    r57 = DYMsg(arg0, @selector(valueForKey:), @"maximumValue");
    r58 = DYMsg(r57, @selector(floatValue));

label_0x43e03c: ;
    if (d10 <= d9) goto label_0x43e058;

label_0x43e058: ;
    r59 = DYMsg(r17, @selector(setProgress:), v2);
    r60 = DYMsg(r17, @selector(syncDisplayLinkState));
    if (stack_chk_guard != v8) goto label_0x43e08c;
    return arg0;

label_0x43e08c: ;
    if (w1 != 1) goto label_0x43e0c8;
    r61 = DYCallSDK(objc_begin_catch);
    r62 = DYCallSDK(objc_end_catch, r61);
    goto label_0x43dd18;
    if (w1 != 1) goto label_0x43e0c8;
    r63 = DYCallSDK(objc_begin_catch, r62);
    r64 = DYCallSDK(objc_end_catch, r63);
    goto label_0x43e03c;

label_0x43e0c8: ;
    r65 = __Unwind_Resume();

label_0x43dcf0: ;
label_0x43ddac: ;
label_0x43de10: ;
label_0x43de1c: ;
label_0x43de44: ;
label_0x43de50: ;
label_0x43de64: ;
label_0x43ded4: ;
label_0x43df1c: ;
label_0x43df48: ;
label_0x43df54: ;
label_0x43df64: ;
label_0x43df7c: ;
label_0x43df84: ;
label_0x43df98: ;
label_0x43e068: ;
label_0x43e070: ;
    return (DYVal)DYVal();
}

// [0x43e0cc..0x43e124] // GlobalBlock struct @ 0x74c6f8 | Keys: DYInsSpeedLockGlass, DYInsSpeedLockGlassClear
DYVal __global_block_invoke_0x43e0cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsSpeedLockGlass", @"DYInsSpeedLockGlassClear", @"长按倍速液态", __global_block_0x43e124);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsSpeedLockGlassClear", @"长按倍速液态", __global_block_0x43e124);
    return r1;
}

// [0x43e124..0x43e128] // GlobalBlock struct @ 0x74c718
DYVal __global_block_invoke_0x43e124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x43e128(arg0, arg1, arg2, arg3);
}

// [0x43e128..0x43e200]
DYVal hook_or_fn_0x43e128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x8901c0, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (!r2) goto label_0x43e190;

label_0x43e164: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x43e174;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x43dc9c((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x43e168;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (r5) goto label_0x43e164;
    r6 = DYMsg(g_data_0x8901c8, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r7) goto label_0x43e1e8;

label_0x43e1bc: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x43e1cc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x43d664((*DYVal(v8))[0]);
    if ((0 + 1) < r7) goto label_0x43e1c0;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r10) goto label_0x43e1bc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x43e1fc;
    return r6;

label_0x43e1fc: ;

label_0x43e168: ;
label_0x43e174: ;
label_0x43e190: ;
label_0x43e1c0: ;
label_0x43e1cc: ;
label_0x43e1e8: ;
    return (DYVal)DYVal();
}

// [0x43e200..0x43e258] // GlobalBlock struct @ 0x74c6b8 | Keys: DYInsProgressStyle
DYVal __global_block_invoke_0x43e200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsProgressStyle", @"视频进度条样式", @[@"原生", @"灵动波浪", @"Ins 渐变胶囊", @"极简发光丝线", @"律动音浪柱", @"霓虹渐变波浪", @"星点虚线", @"极光双轨", @"液态水珠"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x43e258, @[@"原生", @"灵动波浪", @"Ins 渐变胶囊", @"极简发光丝线", @"律动音浪柱", @"霓虹渐变波浪", @"星点虚线", @"极光双轨", @"液态水珠"], arg3);
    return r1;
}

// [0x43e258..0x43e25c] // GlobalBlock struct @ 0x74c6d8
DYVal __global_block_invoke_0x43e258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x43e128(arg0, arg1, arg2, arg3);
}

// [0x43e25c..0x43e2c8] // GlobalBlock struct @ 0x74c678 | Keys: DYInsCommentCornerRadius
DYVal __global_block_invoke_0x43e25c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c3d6c(@"DYInsCommentCornerRadius", @"评论区圆角调节", @"0 为系统原生圆角；支持原生评论区与 Liquid Glass 液态评论实时生效。", 0);
    r2 = hook_or_fn_0x4c30b8(r1, @"评论区圆角调节", @"0 为系统原生圆角；支持原生评论区与 Liquid Glass 液态评论实时生效。", 0);
    return r1;
}

// [0x43e2c8..0x43e2f4] // GlobalBlock struct @ 0x74c698
DYVal __global_block_invoke_0x43e2c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!(*DYVal(0x88e088))) goto label_0x43e2e4;
    r1 = DYMsg((*DYVal(0x88e088)), @selector(setNeedsLayout));

label_0x43e2e4: ;
    r2 = hook_or_fn_0x45686c();
    return (*DYVal(0x88e088));
}

#pragma mark - @implementation DIQPNoKeyWindow

@implementation DIQPNoKeyWindow

// [0x43e2f4..0x43e2f8]
- (BOOL)canBecomeKeyWindow {
    return DYMsg(self, @selector(allowKeyInput));
}

// [0x43e2f8..0x43e304]
- (BOOL)allowKeyInput {
    return self->_allowKeyInput;
}

// [0x43e304..0x43e310]
- (void)setAllowKeyInput:(BOOL)allowKeyInput {
    self->_allowKeyInput = allowKeyInput;
    return;
}

@end
