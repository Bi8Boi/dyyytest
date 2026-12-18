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
    r3 = [UIGlassEffect effectWithStyle:arg0];
    r4 = [(id)r3 setInteractive:1];
    if (!arg0) goto label_0x43dc90;
    r5 = [UIColor colorWithWhite:1 alpha:0];
    r6 = [(id)r3 setTintColor:r5];
    goto label_0x43dc90;

label_0x43dc74: ;
    r7 = [UIBlurEffect effectWithStyle:16];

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
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x8901c0 = r1;
    r2 = [(id)g_data_0x8901c0 addObject:arg0];
    r3 = hook_or_fn_0x45cc94(r2, v30, arg0, arg3);
    r4 = [(id)arg0 valueForKey:@"containerView"];

label_0x43dd18: ;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf02);
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 boolForKey:@"DYInsProgressPlayedOnly"];
    if (!r3) goto label_0x43def0;
    if (r7) goto label_0x43def0;
    r8 = [(id)arg0 clipsToBounds];
    if (!r8) goto label_0x43dd70;
    r9 = [(id)arg0 setClipsToBounds:0];

label_0x43dd70: ;
    r10 = [(id)arg0 layer];
    r11 = [(id)r10 masksToBounds];
    if (!r11) goto label_0x43ddac;
    r12 = [(id)arg0 layer];
    r13 = [(id)r12 setMasksToBounds:0];
    r14 = [UIColor clearColor];
    r15 = [(id)arg0 setBackgroundColor:r14];
    if (r5) goto label_0x43ddf0;
    r16 = [(id)arg0 bounds];
    r17 = [[DIInsCustomProgressOverlayView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r18 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf02, r17, 1);
    r19 = [(id)arg0 addSubview:r17];

label_0x43ddf0: ;
    r20 = [(id)r17 superview];
    if (r20 == arg0) goto label_0x43de10;
    r21 = [(id)arg0 addSubview:r17];
    r22 = [(id)arg0 bringSubviewToFront:r17];
    if (!r4) goto label_0x43de1c;
    r23 = [(id)r4 setHidden:1];
    r24 = [(id)arg0 subviews];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r25) goto label_0x43de7c;

label_0x43de40: ;
    if ((*v8) == (*v8)) goto label_0x43de50;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);
    if ((*v8)[0] == r17) goto label_0x43de64;
    r27 = [(*v8)[0] setHidden:1];
    r28 = [(*v8)[0] setAlpha:0.0];
    if ((0 + 1) < r25) goto label_0x43de44;
    r29 = [(id)r24 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r29) goto label_0x43de40;

label_0x43de7c: ;
    r30 = [(id)arg0 bounds];
    r31 = DY_SDK_CALL(CGRectGetWidth, r30);
    r32 = [(id)arg0 bounds];
    r33 = DY_SDK_CALL(CGRectGetHeight, r32);
    if (((r4 == 0) & 1)) goto label_0x43ded4;
    r34 = [(id)r4 frame];
    r35 = DY_SDK_CALL(CGRectGetHeight, r34);
    if ((d0 - d9) <= 0.5) goto label_0x43ded4;
    r36 = [(id)r4 frame];
    r37 = DY_SDK_CALL(CGRectGetMidY, r36);
    r38 = [(id)r17 setFrame:CGRectMake(0.0, -0.5, 14, d3)];
    r39 = [(id)arg0 isHidden];
    if (!(r39 & 1)) goto label_0x43df84;
    goto label_0x43df98;

label_0x43def0: ;
    if (!r17) goto label_0x43df10;
    r40 = [(id)r17 setHidden:1];
    r41 = [(id)r17 syncDisplayLinkState];
    r42 = [(id)r17 removeFromSuperview];
    r43 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf02, 0, 1);

label_0x43df10: ;
    if ((r24 & 1)) goto label_0x43e068;
    if (!r4) goto label_0x43df1c;
    r44 = [(id)r4 setHidden:0];
    r45 = [(id)arg0 subviews];
    r46 = [(id)r45 countByEnumeratingWithState:&local_0x40 objects:&local_0x108 count:16];
    if (!r46) goto label_0x43df7c;

label_0x43df44: ;
    if ((*v8) == (*v8)) goto label_0x43df54;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r45);
    if ((*v8)[0] == r17) goto label_0x43df64;
    r48 = [(*v8)[0] setAlpha:1];
    if ((0 + 1) < r46) goto label_0x43df48;
    r49 = [(id)r45 countByEnumeratingWithState:&local_0x40 objects:&local_0x108 count:16];
    if (r49) goto label_0x43df44;
    goto label_0x43e068;
    r50 = [(id)arg0 alpha];
    r51 = [(id)r17 setHidden:(1 > 0.02)];
    r52 = [(id)r17 setStyleMode:r45];
    r53 = [(id)arg0 valueForKey:@"value"];
    r54 = [(id)r53 floatValue];
    r55 = [(id)arg0 valueForKey:@"minimumValue"];
    r56 = [(id)r55 floatValue];
    r57 = [(id)arg0 valueForKey:@"maximumValue"];
    r58 = [(id)r57 floatValue];

label_0x43e03c: ;
    if (d10 <= d9) goto label_0x43e058;

label_0x43e058: ;
    r59 = [(id)r17 setProgress:v2];
    r60 = [(id)r17 syncDisplayLinkState];
    if ((*stack_chk_guard) != v8) goto label_0x43e08c;
    return arg0;

label_0x43e08c: ;
    if (w1 != 1) goto label_0x43e0c8;
    r61 = DY_SDK_CALL(objc_begin_catch);
    r62 = DY_SDK_CALL(objc_end_catch, r61);
    goto label_0x43dd18;
    if (w1 != 1) goto label_0x43e0c8;
    r63 = DY_SDK_CALL(objc_begin_catch, r62);
    r64 = DY_SDK_CALL(objc_end_catch, r63);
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
    r1 = [(id)g_data_0x8901c0 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (!r2) goto label_0x43e190;

label_0x43e164: ;
    if ((*v8) == g_data_0x890000) goto label_0x43e174;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x43dc9c((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x43e168;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (r5) goto label_0x43e164;
    r6 = [(id)g_data_0x8901c8 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r7) goto label_0x43e1e8;

label_0x43e1bc: ;
    if ((*v8) == g_data_0x890000) goto label_0x43e1cc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x43d664((*v8)[0]);
    if ((0 + 1) < r7) goto label_0x43e1c0;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r10) goto label_0x43e1bc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x43e1fc;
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
    if (!*0x88e088) goto label_0x43e2e4;
    r1 = [*0x88e088 setNeedsLayout];

label_0x43e2e4: ;
    r2 = hook_or_fn_0x45686c();
    return *0x88e088;
}

#pragma mark - @implementation DIQPNoKeyWindow

@implementation DIQPNoKeyWindow

// [0x43e2f4..0x43e2f8]
- (BOOL)canBecomeKeyWindow {
    return [self allowKeyInput];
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
