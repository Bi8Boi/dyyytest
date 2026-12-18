// ============================================================================
//  DIFollowProgressOverlayView.mm
//  Subsystem : DI / Features
//  Hierarchy : DIFollowProgressOverlayView : UIView
//  Layout    : Binary Class @ 0x888e00 | Instance Size: 88 bytes
//  Members   : 10 ivars, 10 properties, 28 methods, 161 helper/hook funcs
//  Pref Keys : DYInsChatInputGlass, DYInsChatInputGlassClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear, DYInsChatTopBlur, DYInsCommentGlass, DYInsCommentGlassAlpha, DYInsCommentGlassClear (+25 more)
//  Class Refs: AWECommentInputViewContainer, AWECommentInputViewSwiftImpl.CommentInputContainerView, AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController, AWELivePrestreamGuideView, AWENavigationBar, AWENetworkService, AWEUserService, CAAnimationGroup (+42 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x477af8..0x477b04] // Keys: DYInsLiveInRoomDuration
DYVal hook_or_fn_0x477af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsLiveInRoomDuration", arg1, arg2, arg3);
}

// [0x477b04..0x477b4c]
DYVal hook_or_fn_0x477b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!g_data_0x8908b0) goto label_0x477b2c;
    r1 = [(id)g_data_0x8908b0 invalidate];
    g_data_0x8908b0 = 0;

label_0x477b2c: ;
    if (!g_data_0x8908a8) goto label_0x477b44;
    return [(id)g_data_0x8908a8 setHidden:1];

label_0x477b44: ;
    return v0;
}

// [0x477b4c..0x477f94] // Refs: NSArray, NSDate, NSNull
DYVal hook_or_fn_0x477b4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x120, local_0x160, local_0x1e0, local_0x1f0, local_0x20, local_0x270, local_0x2f0, local_0x300, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d8 = 0.0;
    if (!arg0) goto label_0x477f04;
    r1 = [NSNull null];
    if (arg0 == r1) goto label_0x477f04;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, v30, arg2, arg3);
    r4 = [@[@"Cell", @"Item", @"Aisle", @"Context", @"Config", @"Controller", @"View", @"Factory"] countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xf0) count:16];
    if (!r4) goto label_0x477c24;

label_0x477be0: ;

label_0x477be4: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x477bf4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"Cell", @"Item", @"Aisle", @"Context", @"Config", @"Controller", @"View", @"Factory"]);

label_0x477bf4: ;
    r6 = [((r3 == 0) ? @"" : r3) rangeOfString:v8[0] options:1];
    if (r6 != 9223372036854775807) goto label_0x477f00;
    if ((0 + 1) < r4) goto label_0x477be4;
    r7 = [@[@"Cell", @"Item", @"Aisle", @"Context", @"Config", @"Controller", @"View", @"Factory"] countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xf0) count:16];
    if (r7) goto label_0x477be0;

label_0x477c24: ;
    r8 = [((r3 == 0) ? @"" : r3) rangeOfString:@"LiveRoom" options:1];
    if (r8 != 9223372036854775807) goto label_0x477cac;
    r9 = [((r3 == 0) ? @"" : r3) rangeOfString:@"RoomModel" options:1];
    if (r9 != 9223372036854775807) goto label_0x477cac;
    r10 = [((r3 == 0) ? @"" : r3) rangeOfString:@"WebcastRoom" options:1];
    if (r10 != 9223372036854775807) goto label_0x477cac;
    r11 = hook_or_fn_0x47810c(arg0, @"roomID", @"WebcastRoom", 1);
    if (r11) goto label_0x477ca8;
    r12 = hook_or_fn_0x47810c(arg0, @"roomIDStr", @"WebcastRoom", 1);
    if (!r12) goto label_0x477f64;

label_0x477ca8: ;

label_0x477cb4: ;
    r13 = hook_or_fn_0x47810c(arg0, @"rawRoom");
    r14 = [NSArray arrayWithObjects:&local_0x2f0 count:2];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0xe0 objects:&local_0x300 count:16];
    if (!r15) goto label_0x477de0;

label_0x477d20: ;

label_0x477d24: ;
    if ((*v8) == (*v8)) goto label_0x477d34;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x477d34: ;
    r17 = [@[@"startTime", @"createTime", @"liveStartTime", @"start_time", @"create_time"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x270 count:16];
    if (!r17) goto label_0x477db8;

label_0x477d58: ;

label_0x477d5c: ;
    if ((*v8) == (*v8)) goto label_0x477d6c;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"startTime", @"createTime", @"liveStartTime", @"start_time", @"create_time"]);

label_0x477d6c: ;
    r19 = hook_or_fn_0x47810c(v8[0], v8[0]);
    r20 = hook_or_fn_0x478168(r19, v8[0]);
    r21 = hook_or_fn_0x4781ec(r20, v8[0]);
    if (d8 > 0.0) goto label_0x477f54;
    if ((0 + 1) < r17) goto label_0x477d5c;
    r22 = [@[@"startTime", @"createTime", @"liveStartTime", @"start_time", @"create_time"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x270 count:16];
    if (r22) goto label_0x477d58;
    if ((0 + 1) < r15) goto label_0x477d24;
    r23 = [(id)r14 countByEnumeratingWithState:&local_0xe0 objects:&local_0x300 count:16];
    if (r23) goto label_0x477d20;
    r24 = [NSArray arrayWithObjects:&local_0x1e0 count:2];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x60 objects:&local_0x1f0 count:16];
    if (!r25) goto label_0x477f58;

label_0x477e38: ;
    if ((*v8) == (*v8)) goto label_0x477e48;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x477e48: ;
    r27 = [@[@"liveDuration", @"liveTime", @"duration", @"totalDuration"] countByEnumeratingWithState:&local_0x20 objects:&local_0x160 count:16];
    if (!r27) goto label_0x477ed0;

label_0x477e70: ;
    if ((*v8) == (*v8)) goto label_0x477e80;
    r28 = DY_SDK_CALL(objc_enumerationMutation, @[@"liveDuration", @"liveTime", @"duration", @"totalDuration"]);

label_0x477e80: ;
    r29 = hook_or_fn_0x47810c(v8[0], v8[0]);
    r30 = hook_or_fn_0x478168(r29, v8[0]);
    if ((r30 + 0x-1e13380) >= (0x-1e13380 + 1)) goto label_0x477f34;
    if ((0 + 1) < r27) goto label_0x477e74;
    r31 = [@[@"liveDuration", @"liveTime", @"duration", @"totalDuration"] countByEnumeratingWithState:&local_0x20 objects:&local_0x160 count:16];
    if (r31) goto label_0x477e70;

label_0x477ed0: ;
    if ((v8[0] + 1) < v8) goto label_0x477e3c;
    r32 = [(id)r24 countByEnumeratingWithState:&local_0x60 objects:&local_0x1f0 count:16];
    if (r32) goto label_0x477e38;
    goto label_0x477f58;

label_0x477f08: ;
    if ((*stack_chk_guard) != v8) goto label_0x477f90;
    return v30;
    r33 = [NSDate date];
    r34 = [(id)r33 timeIntervalSince1970];

label_0x477f54: ;
    goto label_0x477f0c;

label_0x477f64: ;
    r35 = hook_or_fn_0x47810c(arg0, @"idStr");
    if (r35) goto label_0x477cb4;
    goto label_0x477f08;

label_0x477f90: ;

label_0x477cac: ;
label_0x477db8: ;
label_0x477de0: ;
label_0x477e3c: ;
label_0x477e74: ;
label_0x477f00: ;
label_0x477f04: ;
label_0x477f0c: ;
label_0x477f34: ;
label_0x477f58: ;
    return (DYVal)DYVal();
}

// [0x477f94..0x478020] // Refs: NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x477f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d8 = 0.0;
    r1 = [(id)arg0 length];
    if (d8 == 1e+09) goto label_0x478014;
    if (g_data_0x890898) goto label_0x477ff0;
    r2 = [NSMutableDictionary dictionary];
    g_data_0x890898 = r2;
    r3 = [NSNumber numberWithDouble:1e+09];
    r4 = [(id)g_data_0x890898 setObject:r3 forKeyedSubscript:arg0];

label_0x478014: ;
    return arg0;

label_0x477ff0: ;
    return (DYVal)DYVal();
}

// [0x478020..0x47810c] // Refs: NSDate, NSString
DYVal hook_or_fn_0x478020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v21;
    double d8 = 0.0;
    if (d8 ls 1e+09) goto label_0x4780d0;
    r1 = [NSDate date];
    r2 = [(id)r1 timeIntervalSince1970];
    if (v21 <= (0x15180 - 1)) goto label_0x4780d8;
    goto label_0x4780ec;

label_0x4780d0: ;
    goto label_0x4780f8;

label_0x4780d8: ;

label_0x4780ec: ;
    r3 = [(id)v0 stringWithFormat:v2];

label_0x4780f8: ;
    return v0;
}

// [0x47810c..0x478168]
DYVal hook_or_fn_0x47810c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x478150;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x478150;
    r2 = [(id)arg0 valueForKey:arg1];
    goto label_0x478154;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg1, arg3);

label_0x478150: ;
    return 0;

label_0x478154: ;
    return (DYVal)DYVal();
}

// [0x478168..0x4781e8] // Refs: NSString
DYVal hook_or_fn_0x478168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x4781d4;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x47819c;
    r2 = [(id)arg0 longLongValue];
    goto label_0x4781d8;
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4781d4;
    r5 = [(id)arg0 stringByReplacingOccurrencesOfString:@"," withString:@""];
    r6 = [(id)r5 longLongValue];
    goto label_0x4781d8;

label_0x4781d4: ;
    return 0;

label_0x47819c: ;
label_0x4781d8: ;
    return (DYVal)DYVal();
}

// [0x4781e8..0x4781ec] // GlobalBlock struct @ 0x74e630
DYVal __global_block_invoke_0x4781e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4774c4(arg0, arg1, arg2, arg3);
}

// [0x4781ec..0x478270] // Refs: NSDate
DYVal hook_or_fn_0x4781ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (arg0 < 1) goto label_0x47826c;
    r1 = [NSDate date];
    r2 = [(id)r1 timeIntervalSince1970];
    return r1;
    return r1;

label_0x47826c: ;
    return (DYVal)DYVal();
}

// [0x478270..0x478274] // GlobalBlock struct @ 0x74e5f0
DYVal __global_block_invoke_0x478270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4774c4(arg0, arg1, arg2, arg3);
}

// [0x478274..0x478544] // Refs: NSNumber, UIColor, UIView, UIVisualEffectView
DYVal hook_or_fn_0x478274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x4782c8;
    r1 = hook_or_fn_0x47810c(arg0, @"landscapeContainer", arg2, arg3);
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x478538;
    r4 = hook_or_fn_0x4797b4(r3, r2, arg2, arg3);
    if (!r4) goto label_0x4782cc;
    r5 = [(id)r1 setHidden:1];
    r6 = [(id)r1 setAlpha:0.0];
    r7 = [(id)r1 setUserInteractionEnabled:0];
    goto label_0x478538;

label_0x4782c8: ;
    return v0;
    r8 = [(id)r1 alpha];
    if (d0 <= 0.01) goto label_0x4782e4;
    r9 = [(id)r1 setAlpha:1];
    r10 = [(id)r1 setUserInteractionEnabled:1];
    r11 = [(id)r1 viewWithTag:0xf0494];
    r12 = hook_or_fn_0x4797c0(r11, 0xf0494);
    if (!(r12 & 1)) goto label_0x4783e8;
    r13 = [(id)r1 bounds];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, 0xf0494);
    r15 = [(id)r1 bounds];
    r16 = DY_SDK_CALL(CGRectGetHeight, r15, 0xf0494);
    if (d8 > 20) goto label_0x478534;
    r17 = hook_or_fn_0x4797cc(r16, 0xf0494);
    r18 = [UIColor clearColor];
    r19 = [(id)r1 setBackgroundColor:r18];
    r20 = [(id)r1 layer];
    r21 = [(id)r20 setBorderWidth:0.0];
    r22 = [(id)r1 layer];
    r23 = [(id)r22 setCornerRadius:0.0];
    r24 = [(id)r1 setClipsToBounds:1];
    r25 = [(id)r1 layer];
    r26 = [(id)r25 setCornerCurve:(*kCACornerCurveContinuous)];
    if (!r11) goto label_0x4783f8;
    r27 = [(id)r1 subviews];
    r28 = [(id)r27 firstObject];
    if (r28 == r11) goto label_0x478420;
    r29 = [(id)r1 sendSubviewToBack:r11];
    goto label_0x478420;

label_0x4783e8: ;
    if (!r11) goto label_0x478534;
    r30 = hook_or_fn_0x45f328(r11);
    r31 = [(id)r11 removeFromSuperview];
    goto label_0x478534;
    r32 = [[UIVisualEffectView alloc] initWithEffect:0];
    r33 = [(id)r32 setTag:0xf0494];
    r34 = [(id)r32 setUserInteractionEnabled:0];
    r35 = [(id)r32 setClipsToBounds:1];
    r36 = hook_or_fn_0x45f284(r32, 1);
    r37 = [(id)r1 insertSubview:r32 atIndex:0];
    r38 = [(id)r32 setOverrideUserInterfaceStyle:0];
    r39 = [(id)r1 bounds];
    r40 = [(id)r32 setFrame:CGRectMake(d0, d1, d2, d3)];
    r41 = [(id)r32 layer];
    r42 = [(id)r41 setCornerRadius:d0];
    r43 = [(id)r32 layer];
    r44 = [(id)r43 setCornerCurve:(*kCACornerCurveContinuous)];
    r45 = DY_SDK_CALL(objc_getAssociatedObject, r32, 0x88bf1c, (*kCACornerCurveContinuous), 0);
    r46 = hook_or_fn_0x45a5f0(r45, 0x88bf1c, (*kCACornerCurveContinuous), 0);
    if (!r46) goto label_0x4784b4;
    r47 = [(id)r32 effect];
    if (!r47) goto label_0x4784e8;
    if (!r45) goto label_0x4784e8;
    r48 = [(id)r45 boolValue];
    if (r17 != r48) goto label_0x4784ec;
    goto label_0x478530;

label_0x4784b4: ;
    r49 = [(id)r1 traitCollection];
    r50 = [(id)r49 userInterfaceStyle];
    r51 = hook_or_fn_0x45f55c(r32, (r50 == 2), r17);
    goto label_0x478508;

label_0x4784ec: ;
    r52 = hook_or_fn_0x474624(r17);
    r53 = [(id)r32 setEffect:r52];
    r54 = [NSNumber numberWithBool:r17];
    r55 = DY_SDK_CALL(objc_setAssociatedObject, r32, 0x88bf1c, r54, 1);

label_0x478538: ;
    return r1;

label_0x4782cc: ;
label_0x4782e4: ;
label_0x4783f8: ;
label_0x478420: ;
label_0x4784e8: ;
label_0x478508: ;
label_0x478530: ;
label_0x478534: ;
    return (DYVal)DYVal();
}

// [0x478544..0x478550] // Keys: DYInsLivePrestreamViewerCount
DYVal hook_or_fn_0x478544(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsLivePrestreamViewerCount", arg1, arg2, arg3);
}

// [0x478550..0x47855c] // Keys: DYInsLivePrestreamDuration
DYVal hook_or_fn_0x478550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsLivePrestreamDuration", arg1, arg2, arg3);
}

// [0x47855c..0x4785e0]
DYVal hook_or_fn_0x47855c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x4785d4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf22, arg2, arg3);
    if (!r1) goto label_0x4785a0;
    r2 = [(id)r1 invalidate];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf22, 0, 1);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf1d, 0, 1);
    if (!r4) goto label_0x4785cc;
    r5 = [(id)r4 invalidate];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1d, 0, 1);

label_0x4785d4: ;
    return arg0;

label_0x4785a0: ;
label_0x4785cc: ;
    return (DYVal)DYVal();
}

// [0x4785e0..0x478644] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x4785e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x478608;
    goto label_0x478634;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x478630;
    r5 = [(id)arg0 stringValue];
    goto label_0x478634;

label_0x478630: ;
    return 0;

label_0x478608: ;
label_0x478634: ;
    return (DYVal)DYVal();
}

// [0x478644..0x478804] // Refs: NSDictionary
DYVal hook_or_fn_0x478644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30, v9;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x478750;
    if (!arg1) goto label_0x4786c4;
    r3 = [(id)arg0 objectForKeyedSubscript:@"user_count"];
    r4 = hook_or_fn_0x478168(r3, r1, @"user_count", arg3);
    if (r4) goto label_0x4786b8;
    r5 = [(id)arg0 objectForKeyedSubscript:@"online_user_count"];
    r6 = hook_or_fn_0x478168(r5, r1, @"online_user_count", arg3);
    if (r6 > 0) goto label_0x4787f4;

label_0x4786c4: ;
    r7 = [(id)arg0 objectForKeyedSubscript:@"room_view_stats"];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"room_view_stats");
    if (!(r9 & 1)) goto label_0x47878c;
    r10 = [(id)r7 objectForKeyedSubscript:@"display_long"];
    r11 = hook_or_fn_0x4785e0(r10, r8, @"display_long");
    r12 = [((r11 == 0) ? @"" : r11) containsString:@"看过"];
    if (!r12) goto label_0x478758;
    goto label_0x47878c;

label_0x478750: ;
    goto label_0x4787f4;

label_0x478758: ;
    r13 = [(id)r7 objectForKeyedSubscript:@"display_value"];
    r14 = hook_or_fn_0x478168(r13, @"display_value");
    if (r14 > 0) goto label_0x4787f0;

label_0x47878c: ;
    r15 = [(id)arg0 objectForKeyedSubscript:@"user_count"];
    r16 = hook_or_fn_0x478168(r15, @"user_count");
    if (r16) goto label_0x4787d8;
    r17 = [(id)arg0 objectForKeyedSubscript:@"online_user_count"];
    r18 = hook_or_fn_0x478168(r17, @"online_user_count");
    return ((((r18 == 40) ? arg1 : (0 + 1)) != 0) ? v9 : 0);

label_0x4786b8: ;
label_0x4787d8: ;
label_0x4787f0: ;
label_0x4787f4: ;
    return (DYVal)DYVal();
}

// [0x478804..0x478984] // Refs: NSDate, NSDictionary
DYVal hook_or_fn_0x478804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    double d9 = 0.0;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x478958;
    r3 = [@[@"create_time", @"start_time", @"live_start_time", @"createTime", @"startTime"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (!r3) goto label_0x4788b0;

label_0x478858: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x478868;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"create_time", @"start_time", @"live_start_time", @"createTime", @"startTime"]);

label_0x478868: ;
    r5 = [(id)arg0 objectForKeyedSubscript:v8[0]];
    r6 = hook_or_fn_0x478168(r5, v8[0]);
    r7 = hook_or_fn_0x4781ec(r6, v8[0]);
    if (d9 > 0.0) goto label_0x478930;
    if ((0 + 1) < r3) goto label_0x47885c;
    r8 = [@[@"create_time", @"start_time", @"live_start_time", @"createTime", @"startTime"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (r8) goto label_0x478858;
    r9 = [@[@"live_duration", @"liveDuration", @"duration", @"total_duration"] countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r9) goto label_0x478958;

label_0x4788dc: ;
    if ((*v8) == (*v8)) goto label_0x4788ec;
    r10 = DY_SDK_CALL(objc_enumerationMutation, @[@"live_duration", @"liveDuration", @"duration", @"total_duration"]);
    r11 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    r12 = hook_or_fn_0x478168(r11, (*v8)[0]);
    if ((r12 + 0x-1e13380) >= (0x-1e13380 + 1)) goto label_0x478938;
    if ((0 + 1) < r9) goto label_0x4788e0;
    r13 = [@[@"live_duration", @"liveDuration", @"duration", @"total_duration"] countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r13) goto label_0x4788dc;
    goto label_0x478958;

label_0x478930: ;
    goto label_0x478958;
    r14 = [NSDate date];
    r15 = [(id)r14 timeIntervalSince1970];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x478980;
    return v30;

label_0x478980: ;

label_0x47885c: ;
label_0x4788b0: ;
label_0x4788e0: ;
label_0x4788ec: ;
label_0x478938: ;
label_0x478958: ;
    return (DYVal)DYVal();
}

// [0x478984..0x478a54] // Refs: NSNull
DYVal hook_or_fn_0x478984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x478a34;
    r1 = [NSNull null];
    if (arg0 == r1) goto label_0x478a34;
    r2 = [@[@"roomIDStr", @"roomID", @"id_p", @"idStr", @"roomId", @"liveRoomID"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x478a34;

label_0x4789dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4789ec;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"roomIDStr", @"roomID", @"id_p", @"idStr", @"roomId", @"liveRoomID"]);
    r4 = hook_or_fn_0x47810c(arg0, (*v8)[0]);
    r5 = hook_or_fn_0x4785e0(r4, (*v8)[0]);
    r6 = [(id)r5 length];
    if (r6 hi 5) goto label_0x478a38;
    if ((0 + 1) < r2) goto label_0x4789e0;
    r7 = [@[@"roomIDStr", @"roomID", @"id_p", @"idStr", @"roomId", @"liveRoomID"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x4789dc;

label_0x478a34: ;
    if ((*stack_chk_guard) != v8) goto label_0x478a50;
    return 0;

label_0x478a50: ;

label_0x4789e0: ;
label_0x4789ec: ;
label_0x478a38: ;
    return (DYVal)DYVal();
}

// [0x478a54..0x478b14] // Refs: NSNumber, NSNumberFormatter, NSString
DYVal hook_or_fn_0x478a54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [[NSNumberFormatter alloc] init];
    r2 = [(id)r1 setNumberStyle:1];
    r3 = [NSNumber numberWithLongLong:arg0];
    r4 = [(id)r1 stringFromNumber:r3];
    if (!r4) goto label_0x478abc;
    goto label_0x478adc;

label_0x478abc: ;
    r5 = [NSString stringWithFormat:@"%lld"];
    r6 = [NSString stringWithFormat:@"%@ 人在线"];
    return r6;

label_0x478adc: ;
    return (DYVal)DYVal();
}

// [0x478b14..0x478b20] // Keys: DYInsLivePrestreamViewerCountClear
DYVal hook_or_fn_0x478b14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsLivePrestreamViewerCountClear", arg1, arg2, arg3);
}

// [0x478b20..0x478c14] // Keys: DYInsLivePrestreamDurationClear
DYVal hook_or_fn_0x478b20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d8 = 0.0;
    r1 = hook_or_fn_0x478550(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x478c08;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf21, arg2, arg3);
    r3 = [(id)r2 doubleValue];
    if (d8 hi 1e+09) goto label_0x478bac;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf1e, arg2, arg3);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x478ba8;
    r6 = [(id)g_data_0x890898 objectForKeyedSubscript:r4];
    r7 = [(id)r6 doubleValue];

label_0x478bac: ;
    r8 = [(id)arg0 viewWithTag:0xf0495];
    if (!r8) goto label_0x478c04;
    r9 = hook_or_fn_0x478020(r8, 0xf0495);
    r10 = DKPrefBool(@"DYInsLivePrestreamDurationClear", 0xf0495);
    r11 = [(id)r8 updateDisplayText:r9 clear:r10];
    r12 = hook_or_fn_0x478c14(arg0, r9, r10);

label_0x478c08: ;
    return arg0;

label_0x478ba8: ;
label_0x478c04: ;
    return (DYVal)DYVal();
}

// [0x478c14..0x478e40] // Refs: UIScreen, UIView
DYVal hook_or_fn_0x478c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal v3, v30;
    double d0 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, arg2, arg3);
    if (d8 <= 80) goto label_0x478c5c;
    r3 = UIScreen.mainScreen;
    r4 = [(id)r3 bounds];

label_0x478c5c: ;
    r5 = hook_or_fn_0x47810c(arg0, @"centerLabel");
    r6 = [UIView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x478cc8;
    r8 = [(id)r5 bounds];
    r9 = DY_SDK_CALL(CGRectGetWidth, r8, r6);
    if (d0 < 40) goto label_0x478cc8;
    r10 = [(id)r5 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, r6);
    if (d0 < 20) goto label_0x478cc8;
    r12 = [(id)r5 bounds];
    r13 = [(id)r5 convertRect:arg0 toView:v3];

label_0x478cc8: ;
    r14 = DY_SDK_CALL(CGRectGetWidth);
    if (d0 > 40) goto label_0x478cf0;
    r15 = DY_SDK_CALL(CGRectGetMidX, r14);
    if (d0 <= 40) goto label_0x478d14;

label_0x478cf0: ;

label_0x478d14: ;
    r16 = DY_SDK_CALL(CGRectGetMinY);
    r17 = [(id)arg0 viewWithTag:0xf0493];
    if (!r17) goto label_0x478dac;
    r18 = [(id)r17 isHidden];
    if ((r18 & 1)) goto label_0x478dac;
    r19 = [(id)r17 sizeThatFits:0xf0493];
    r20 = DY_SDK_CALL(CGRectGetMidX, r19, 0xf0493);
    r21 = [(id)r17 setFrame:CGRectMake((d8 - 240), ((d0 + -8) - d14), d2, d3)];
    r22 = [(id)arg0 bringSubviewToFront:r17];
    r23 = [(id)r17 frame];
    r24 = DY_SDK_CALL(CGRectGetMinY, r23, r17);

label_0x478dac: ;
    r25 = [(id)arg0 viewWithTag:(0xf0493 + 2)];
    if (!r25) goto label_0x478e28;
    r26 = [(id)r25 isHidden];
    if ((r26 & 1)) goto label_0x478e28;
    r27 = [(id)r25 sizeThatFits:(0xf0493 + 2)];
    r28 = DY_SDK_CALL(CGRectGetMidX, r27, (0xf0493 + 2));
    r29 = [(id)r25 setFrame:CGRectMake((260 - d13), (d15 - d14), d2, d3)];
    r30 = [(id)arg0 bringSubviewToFront:r25];
    return arg0;

label_0x478e28: ;
    return (DYVal)DYVal();
}

// [0x478e40..0x478efc]
DYVal hook_or_fn_0x478e40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    if (!*(arg0 + 0x28)) goto label_0x478ee4;
    r1 = [(id)*(arg0 + 0x28) window];
    if (!r1) goto label_0x478ee4;
    r2 = hook_or_fn_0x478544(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x478e88;
    goto label_0x478e94;

label_0x478e88: ;
    r3 = hook_or_fn_0x478550();
    if (!(r3 & 1)) goto label_0x478ee4;
    r4 = hook_or_fn_0x479050(arg0[0x20], &local_0x0);
    goto label_0x478ee8;
    r5 = hook_or_fn_0x47855c(*(arg0 + 0x28), &local_0x0);
    return *(arg0 + 0x28);
    r6 = __Unwind_Resume(*(arg0 + 0x28), &local_0x0);

label_0x478e94: ;
label_0x478ee4: ;
label_0x478ee8: ;
    return (DYVal)DYVal();
}

// [0x478efc..0x478f00]
DYVal hook_or_fn_0x478efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x478f00..0x478f74]
DYVal hook_or_fn_0x478f00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x478f60;
    r1 = [(id)*(arg0 + 0x20) window];
    if (!r1) goto label_0x478f50;
    r2 = hook_or_fn_0x478550(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x478f50;
    r3 = hook_or_fn_0x478b20(*(arg0 + 0x20), arg1, arg2, arg3);
    goto label_0x478f64;
    r4 = [(id)arg1 invalidate];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x20), 0x88bf1d, 0, 1);
    goto label_0x478f64;
    r6 = [(id)arg1 invalidate];
    return arg1;

label_0x478f50: ;
label_0x478f60: ;
label_0x478f64: ;
    return (DYVal)DYVal();
}

// [0x478f74..0x479050] // Refs: NSNumber
DYVal hook_or_fn_0x478f74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    double d8 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x479040;
    r1 = [(id)*(arg0 + 0x28) window];
    if (!r1) goto label_0x479040;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bf1e, arg2, v30);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x478fe0;
    r4 = [(id)r2 isEqualToString:arg0[0x20]];
    if (!r4) goto label_0x47903c;

label_0x478fe0: ;
    if (d8 <= 1e+09) goto label_0x479020;
    r5 = [NSNumber numberWithDouble:1e+09];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x28), 0x88bf21, r5, 1);
    r7 = hook_or_fn_0x478b20(*(arg0 + 0x28), 0x88bf21, r5, 1);

label_0x479020: ;
    if (arg1 < 1) goto label_0x47903c;
    r8 = hook_or_fn_0x478544();
    if (!r8) goto label_0x47903c;
    r9 = hook_or_fn_0x479614(*(arg0 + 0x28), arg0[0x20], arg1, arg2);
    return arg2;

label_0x47903c: ;
label_0x479040: ;
    return (DYVal)DYVal();
}

// [0x479050..0x47913c] // Refs: NSDictionary
DYVal hook_or_fn_0x479050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x38, local_0x8;
    DYVal stack_chk_guard, v29;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x47911c;
    r2 = [NSDictionary dictionaryWithObjects:(v29 - 0x40) forKeys:&local_0x38 count:3];
    r3 = hook_or_fn_0x4792dc(@"https://webcast.amemv.com/webcast/room/info/", r2, &local_0x8, &local_0x38);
    if ((*stack_chk_guard) != &hook_or_fn_0x47913c) goto label_0x479138;
    return arg0;

label_0x479138: ;

label_0x47911c: ;
    return (DYVal)DYVal();
}

// [0x47913c..0x4792dc] // Refs: NSDictionary
DYVal hook_or_fn_0x47913c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x38, local_0x40;
    DYVal stack_chk_guard;
    double d0 = 0.0;
    r1 = [(id)arg1 objectForKeyedSubscript:@"data"];
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"data", arg3);
    if (!(r3 & 1)) goto label_0x4791a4;
    r4 = [(id)arg1 objectForKeyedSubscript:@"data"];
    goto label_0x4791a8;

label_0x4791a4: ;
    r5 = [0 objectForKeyedSubscript:@"room"];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"room");
    if (!(r7 & 1)) goto label_0x4791f4;
    r8 = [0 objectForKeyedSubscript:@"room"];
    goto label_0x4791fc;
    r9 = hook_or_fn_0x478644(0, 1, @"room");
    r10 = hook_or_fn_0x478804(0, 1, @"room");
    if (d0 <= 0.0) goto label_0x479230;
    r11 = hook_or_fn_0x477f94(arg0[0x20], 1, @"room");
    return (arg0[0x28][0x10])(arg0[0x28], r9, @"awenet.room_info");
    if (r9 <= 0) goto label_0x479240;
    goto label_0x4792bc;

label_0x479230: ;
    if (r9 <= 0) goto label_0x479240;
    return (arg0[0x28][0x10])(arg0[0x28], r9, @"awenet.room_info");
    goto label_0x4792bc;

label_0x479240: ;
    r12 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x38 count:1];
    r13 = hook_or_fn_0x4792dc(@"https://webcast.amemv.com/webcast/room/stats/", r12, &local_0x0, &local_0x38);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4792d8;
    return arg1;

label_0x4792d8: ;

label_0x4791a8: ;
label_0x4791f4: ;
label_0x4791fc: ;
label_0x4792bc: ;
    return (DYVal)DYVal();
}

// [0x4792dc..0x479414] // Refs: AWENetworkService
DYVal hook_or_fn_0x4792dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v30, w1;
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x479398;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x479398;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:", arg1, arg2, v30);
    r3 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:headers:completion:", arg1, arg2, v30);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r2, arg2, v30);
    if (!(r4 & 1)) goto label_0x4793a0;
    r5 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r2, arg0);
    goto label_0x4793d8;
    return (arg2[0x10])(arg2, 0, arg0, ((arg1 == 0) ? NSDictionary0__struct : arg1));
    goto label_0x4793fc;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), &local_0x8, arg0, ((arg1 == 0) ? NSDictionary0__struct : arg1));
    if (!(r6 & 1)) goto label_0x4793f0;
    r7 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), &local_0x8, arg0);

label_0x4793d8: ;
    goto label_0x4793f4;
    if (w1 != 1) goto label_0x479410;
    r8 = DY_SDK_CALL(objc_begin_catch);
    r9 = DY_SDK_CALL(objc_end_catch, r8);
    return (arg2[0x10])(arg2, 0);
    return arg0;

label_0x479410: ;
    r10 = __Unwind_Resume();

label_0x479398: ;
label_0x4793a0: ;
label_0x4793f0: ;
label_0x4793f4: ;
label_0x4793fc: ;
    return (DYVal)DYVal();
}

// [0x479414..0x4794ec] // Refs: NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x479414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal cond, v30;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (((cond != 0) ? arg1 : 0)) goto label_0x4794a0;
    r3 = [NSData class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x47949c;
    r5 = [NSJSONSerialization JSONObjectWithData:arg1 options:0 error:0];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, arg1, 0);
    if (!(r7 & 1)) goto label_0x479494;
    goto label_0x4794a0;

label_0x47949c: ;

label_0x4794a0: ;
    if (!arg0[0x20]) goto label_0x4794dc;
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x479494: ;
label_0x4794dc: ;
    return (DYVal)DYVal();
}

// [0x4794ec..0x4794f0]
DYVal hook_or_fn_0x4794ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x4794f0..0x479614] // Refs: NSArray, NSDictionary
DYVal hook_or_fn_0x4794f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [(id)arg1 objectForKeyedSubscript:@"data"];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"data", arg3);
    if (!(r3 & 1)) goto label_0x479568;
    r4 = [(id)r1 count];
    if (!r4) goto label_0x479568;
    r5 = [(id)r1 firstObject];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"data", arg3);
    if (!(r7 & 1)) goto label_0x4795d0;
    goto label_0x4795d4;

label_0x479568: ;
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r8);
    if (!(r9 & 1)) goto label_0x4795bc;
    r10 = [(id)r1 objectForKeyedSubscript:arg0[0x20]];
    r11 = [NSDictionary class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, arg0[0x20]);
    if (!(r12 & 1)) goto label_0x4795c4;
    r13 = [(id)r1 objectForKeyedSubscript:arg0[0x20]];
    goto label_0x4795d4;

label_0x4795bc: ;
    goto label_0x4795d8;
    goto label_0x4795d4;

label_0x4795d0: ;
    r14 = hook_or_fn_0x478644(0, 1);
    if (r14 < 1) goto label_0x479604;
    r15 = (arg0[0x28][0x10])(arg0[0x28], r14, @"awenet.room_stats");
    return r1;

label_0x4795c4: ;
label_0x4795d4: ;
label_0x4795d8: ;
label_0x479604: ;
    return (DYVal)DYVal();
}

// [0x479614..0x4797b4] // Refs: NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x479614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    if (!arg0) goto label_0x4797a4;
    if (arg2 < 1) goto label_0x4797a4;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x47969c;
    if (g_data_0x890890) goto label_0x479678;
    r2 = [NSMutableDictionary dictionary];
    g_data_0x890890 = r2;

label_0x479678: ;
    r3 = [NSNumber numberWithLongLong:arg2];
    r4 = [(id)g_data_0x890890 setObject:r3 forKeyedSubscript:arg1];

label_0x47969c: ;
    r5 = hook_or_fn_0x478a54(arg2);
    r6 = [NSNumber numberWithLongLong:arg2];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1f, r6, 1);
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf20, r5, 3);
    if (g_data_0x8908a0) goto label_0x479710;
    r9 = [NSMutableDictionary dictionary];
    g_data_0x8908a0 = r9;

label_0x479710: ;
    r10 = [(id)v0 setObject:((arg1 == 0) ? @"" : arg1) forKeyedSubscript:@"roomID"];
    r11 = [(id)g_data_0x8908a0 setObject:((r5 == 0) ? @"" : r5) forKeyedSubscript:@"text"];
    r12 = [(id)g_data_0x8908a0 setObject:((arg3 == 0) ? @"realtime" : arg3) forKeyedSubscript:@"source"];
    r13 = [(id)arg0 viewWithTag:0xf0493];
    if (!r13) goto label_0x47979c;
    r14 = hook_or_fn_0x478544(r13, 0xf0493, @"source");
    if (!r14) goto label_0x47979c;
    r15 = hook_or_fn_0x478b14(r14, 0xf0493, @"source");
    r16 = [(id)r13 updateDisplayText:r5 clear:r15];
    r17 = hook_or_fn_0x478c14(arg0, r5, r15);
    return arg0;

label_0x47979c: ;
label_0x4797a4: ;
    return (DYVal)DYVal();
}

// [0x4797b4..0x4797c0] // Keys: DYInsLivePrestreamHideLandscape
DYVal hook_or_fn_0x4797b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsLivePrestreamHideLandscape", arg1, arg2, arg3);
}

// [0x4797c0..0x4797cc] // Keys: DYInsLivePrestreamEnterGlass
DYVal hook_or_fn_0x4797c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsLivePrestreamEnterGlass", arg1, arg2, arg3);
}

// [0x4797cc..0x4797d8] // Keys: DYInsLivePrestreamEnterGlassClear
DYVal hook_or_fn_0x4797cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsLivePrestreamEnterGlassClear", arg1, arg2, arg3);
}

// [0x4797d8..0x479830] // GlobalBlock struct @ 0x74e7b0 | Keys: DYInsLiveInRoomDurationAttachMode
DYVal __global_block_invoke_0x4797d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsLiveInRoomDurationAttachMode", @"开播时长显示位置", @[@"吸附悬浮菜单下方", @"吸附悬浮菜单上方", @"独立自由拖动"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x479830, @[@"吸附悬浮菜单下方", @"吸附悬浮菜单上方", @"独立自由拖动"], arg3);
    return r1;
}

// [0x479830..0x479834] // GlobalBlock struct @ 0x74e7d0
DYVal __global_block_invoke_0x479830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4774c4(arg0, arg1, arg2, arg3);
}

// [0x479834..0x479888] // GlobalBlock struct @ 0x74e770 | Keys: DYInsLiveInRoomDuration
DYVal __global_block_invoke_0x479834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsLiveInRoomDuration", @"直播间内显示已开播时长", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x479888, 0, arg3);
    return r1;
}

// [0x479888..0x47989c] // GlobalBlock struct @ 0x74e790
DYVal __global_block_invoke_0x479888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x475c60(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x47989c..0x4798f4] // GlobalBlock struct @ 0x74e730 | Keys: DYInsLivePrestreamDuration, DYInsLivePrestreamDurationClear
DYVal __global_block_invoke_0x47989c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsLivePrestreamDuration", @"DYInsLivePrestreamDurationClear", @"直播外液态显示已开播时长", __global_block_0x4798f4);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsLivePrestreamDurationClear", @"直播外液态显示已开播时长", __global_block_0x4798f4);
    return r1;
}

// [0x4798f4..0x4798f8] // GlobalBlock struct @ 0x74e750
DYVal __global_block_invoke_0x4798f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x475c60(arg0, arg1, arg2, arg3);
}

// [0x4798f8..0x479950] // GlobalBlock struct @ 0x74e6f0 | Keys: DYInsLivePrestreamViewerCount, DYInsLivePrestreamViewerCountClear
DYVal __global_block_invoke_0x4798f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsLivePrestreamViewerCount", @"DYInsLivePrestreamViewerCountClear", @"直播外液态显示实时人数", __global_block_0x479950);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsLivePrestreamViewerCountClear", @"直播外液态显示实时人数", __global_block_0x479950);
    return r1;
}

// [0x479950..0x47996c] // GlobalBlock struct @ 0x74e710 | Refs: DAILiveLocalGift
DYVal __global_block_invoke_0x479950(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x478544(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x479964;
    r2 = [DAILiveLocalGift ensureLiveDispatcherObserverInstalled];

label_0x479964: ;
    return hook_or_fn_0x475c60();
}

// [0x47996c..0x4799c4] // GlobalBlock struct @ 0x74e6b0 | Keys: DYInsLivePrestreamEnterGlass, DYInsLivePrestreamEnterGlassClear
DYVal __global_block_invoke_0x47996c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsLivePrestreamEnterGlass", @"DYInsLivePrestreamEnterGlassClear", @"「点击进入直播间」液态玻璃", __global_block_0x4799c4);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsLivePrestreamEnterGlassClear", @"「点击进入直播间」液态玻璃", __global_block_0x4799c4);
    return r1;
}

// [0x4799c4..0x4799c8] // GlobalBlock struct @ 0x74e6d0
DYVal __global_block_invoke_0x4799c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x475c60(arg0, arg1, arg2, arg3);
}

// [0x4799c8..0x4799f4] // GlobalBlock struct @ 0x74e690
DYVal __global_block_invoke_0x4799c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!g_data_0x8908a0) goto label_0x4799e8;
    r1 = [(id)g_data_0x8908a0 copy];
    return r1;

label_0x4799e8: ;
    return NSDictionary0__struct;
}

// [0x4799f4..0x479adc] // GlobalBlock struct @ 0x74e650 | Refs: NSString
DYVal __global_block_invoke_0x4799f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg1 userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:@"count"];
    r3 = [(id)r2 longLongValue];
    r4 = [(id)arg1 userInfo];
    r5 = [(id)r4 objectForKeyedSubscript:@"roomID"];
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"roomID", arg3);
    if (!(r7 & 1)) goto label_0x479aa8;
    r8 = [(id)arg1 userInfo];
    r9 = [(id)r8 objectForKeyedSubscript:@"roomID"];
    goto label_0x479aac;

label_0x479aa8: ;
    if (r3 < 1) goto label_0x479acc;
    r10 = hook_or_fn_0x479adc(r3, 0, @"im.dispatcher");
    return arg1;

label_0x479aac: ;
label_0x479acc: ;
    return (DYVal)DYVal();
}

// [0x479adc..0x479b48]
DYVal hook_or_fn_0x479adc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x478544(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x479b38;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;

label_0x479b38: ;
    return (DYVal)DYVal();
}

// [0x479b48..0x479c9c] // Refs: NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x479b48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] length];
    if (!r1) goto label_0x479bc0;
    if (g_data_0x890890) goto label_0x479b98;
    r2 = [NSMutableDictionary dictionary];
    g_data_0x890890 = r2;
    r3 = [NSNumber numberWithLongLong:arg0[0x30]];
    r4 = [(id)g_data_0x890890 setObject:r3 forKeyedSubscript:arg0[0x20]];
    r5 = [(id)g_data_0x890888 allObjects];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x479c84;

label_0x479bf4: ;
    if ((*v8) == g_data_0x890000) goto label_0x479c04;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] window];
    if (!r8) goto label_0x479c70;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bf1e);
    r10 = [arg0[0x20] length];
    if (!r10) goto label_0x479c4c;
    r11 = [(id)r9 length];
    if (!r11) goto label_0x479c4c;
    r12 = [arg0[0x20] isEqualToString:r9];
    if (!r12) goto label_0x479c6c;

label_0x479c4c: ;
    if (r9) goto label_0x479c58;

label_0x479c58: ;
    r13 = hook_or_fn_0x479614((*v8)[0], ((v8 == 0) ? @"im.realtime" : v8));
    if ((0 + 1) < r6) goto label_0x479bf8;
    r14 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r14) goto label_0x479bf4;
    if ((*stack_chk_guard) != v8) goto label_0x479c98;
    return r5;

label_0x479c98: ;

label_0x479b98: ;
label_0x479bc0: ;
label_0x479bf8: ;
label_0x479c04: ;
label_0x479c6c: ;
label_0x479c70: ;
label_0x479c84: ;
    return (DYVal)DYVal();
}

// [0x479c9c..0x479d1c] // Refs: NSThread
DYVal hook_or_fn_0x479c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x479cf8;
    return (&local_0x0[0x10])(&local_0x0, arg1, arg2, arg3);
    goto label_0x479d00;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x479cf8: ;
label_0x479d00: ;
    return (DYVal)DYVal();
}

// [0x479d1c..0x479f14] // Refs: UIViewController
DYVal hook_or_fn_0x479d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x30, local_0x40, local_0x48;
    DYVal v0, v20;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x479f14(arg0[0x20], 0, &local_0x40, &local_0x48);
    r2 = [(id)v20 length];
    if (!r2) goto label_0x479d78;
    if (d0 hi 1e+09) goto label_0x479e00;

label_0x479d78: ;
    if (!arg0[0x28]) goto label_0x479e00;
    r3 = [arg0[0x28] nextResponder];
    if (!r3) goto label_0x479dfc;

label_0x479d98: ;
    r4 = [UIViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x479dc8;
    r6 = [(id)r3 nextResponder];
    if (!r6) goto label_0x479dfc;
    goto label_0x479d98;

label_0x479dc8: ;
    r7 = hook_or_fn_0x479f14(r6, 0, &local_0x30, &local_0x48);
    r8 = [(id)r6 length];
    if (!r8) goto label_0x479e2c;
    r9 = [(id)r6 isEqualToString:g_data_0x8908b8];
    if ((r9 & 1)) goto label_0x479e2c;
    r10 = [(id)r6 copy];
    g_data_0x8908b8 = r10;
    g_data_0x8908c8 = 0;

label_0x479e2c: ;
    if (!v20) goto label_0x479e3c;
    *0x8908c0 = /* weak */ v20;

label_0x479e3c: ;
    if (d0 <= 1e+09) goto label_0x479e64;
    r11 = hook_or_fn_0x477f94(r6);
    g_data_0x8908c8 = d0;
    goto label_0x479f00;

label_0x479e64: ;
    r12 = [(id)v0 length];
    if (!r12) goto label_0x479ebc;
    r13 = [(id)g_data_0x890898 objectForKeyedSubscript:r6];
    r14 = [(id)r13 doubleValue];
    if (d8 <= d9) goto label_0x479ebc;
    r15 = [(id)g_data_0x890898 objectForKeyedSubscript:r6];
    r16 = [(id)r15 doubleValue];
    g_data_0x8908c8 = d0;
    goto label_0x479efc;
    r17 = [(id)r6 length];
    if (!r17) goto label_0x479f00;
    r18 = [(id)r6 copy];
    r19 = hook_or_fn_0x479050(r18, &local_0x0, r6);

label_0x479f00: ;
    r20 = hook_or_fn_0x4774c4();
    return r6;

label_0x479dfc: ;
label_0x479e00: ;
label_0x479ebc: ;
label_0x479efc: ;
    return (DYVal)DYVal();
}

// [0x479f14..0x47a0e8] // Refs: NSNull
DYVal hook_or_fn_0x479f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v4, v8, w1;
    if (!arg0) goto label_0x47a0b8;
    r1 = [NSNull null];
    if (arg1 == 3) goto label_0x47a0b8;
    r2 = [(*arg2) length];
    if (r2) goto label_0x479f8c;
    r3 = hook_or_fn_0x478984(arg0, arg1, arg2, arg3);
    r4 = [(id)r3 length];
    if (r4 < 6) goto label_0x479f88;
    *arg2 = r3;

label_0x479f8c: ;
    if ((*arg3) hi 0.0) goto label_0x479fbc;
    r5 = hook_or_fn_0x477b4c(arg0);
    if ((*arg3) <= 0.0) goto label_0x479fbc;
    *arg3 = (*arg3);
    if ((*v4)) goto label_0x479fbc;
    *v4 = arg0;

label_0x479fbc: ;
    r6 = [(*arg2) length];
    if (!r6) goto label_0x479fd4;
    if ((*arg3) > 0.0) goto label_0x47a0b8;
    r7 = [@[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"roomModel", @"rawRoom", @"liveRoom", @"room", @"currentRoom", @"containerContext", @"roomDI", @"roomConfig", @"roomAisle", @"itemModel", /* +4 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r7) goto label_0x47a06c;

label_0x479ff8: ;
    if ((*v8) == (*v8)) goto label_0x47a008;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"roomModel", @"rawRoom", @"liveRoom", @"room", @"currentRoom", @"containerContext", @"roomDI", @"roomConfig", @"roomAisle", @"itemModel", /* +4 more */]);

label_0x47a008: ;
    r9 = hook_or_fn_0x47810c(arg0, v8[0]);
    if (r9 == 0) goto label_0x47a054;
    r10 = hook_or_fn_0x479f14(r9, (arg1 + 1), arg2, arg3);
    r11 = [(*arg2) length];
    if (!r11) goto label_0x47a054;
    if ((*arg3) > 0.0) goto label_0x47a0b4;
    if ((0 + 1) < r7) goto label_0x479ffc;
    r12 = [@[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"roomModel", @"rawRoom", @"liveRoom", @"room", @"currentRoom", @"containerContext", @"roomDI", @"roomConfig", @"roomAisle", @"itemModel", /* +4 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r12) goto label_0x479ff8;

label_0x47a06c: ;
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(liveRoomModel));
    if (!(r13 & 1)) goto label_0x47a0b8;
    r14 = [(id)arg0 liveRoomModel];
    if (!r14) goto label_0x47a0ac;
    if (r14 == arg0) goto label_0x47a0ac;
    r15 = hook_or_fn_0x479f14(r14, (arg1 + 1), arg2, arg3);
    goto label_0x47a0b8;
    if ((*stack_chk_guard) != @selector(searchChanged)) goto label_0x47a0cc;
    return arg0;

label_0x47a0cc: ;
    if (w1 != 1) goto label_0x47a0e4;
    r16 = DY_SDK_CALL(objc_begin_catch);
    r17 = DY_SDK_CALL(objc_end_catch, r16);
    goto label_0x47a0b8;

label_0x47a0e4: ;
    r18 = __Unwind_Resume();

label_0x479f88: ;
label_0x479fd4: ;
label_0x479ffc: ;
label_0x47a054: ;
label_0x47a0ac: ;
label_0x47a0b4: ;
label_0x47a0b8: ;
    return (DYVal)DYVal();
}

// [0x47a0e8..0x47a144]
DYVal hook_or_fn_0x47a0e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d8 = 0.0;
    if (d8 ls 1e+09) goto label_0x47a13c;
    r1 = hook_or_fn_0x477f94(arg0[0x20], arg1, arg2, arg3);
    r2 = [(id)g_data_0x8908b8 isEqualToString:arg0[0x20]];
    if (!r2) goto label_0x47a13c;
    g_data_0x8908c8 = d8;
    return hook_or_fn_0x4774c4(r2, arg1, arg0[0x20], arg3);

label_0x47a13c: ;
    return v0;
}

// [0x47a144..0x47a148] // GlobalBlock struct @ 0x74e990
DYVal __global_block_invoke_0x47a144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4774c4(arg0, arg1, arg2, arg3);
}

// [0x47a148..0x47a204] // Refs: UIViewController
DYVal hook_or_fn_0x47a148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x47a1f8;
    r1 = hook_or_fn_0x47810c(arg0, @"audienceViewController", arg2, arg3);
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if ((r3 & 1)) goto label_0x47a1b0;
    r4 = [UIViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x47a1b0;
    goto label_0x47a1b4;

label_0x47a1b0: ;
    if (!arg0) goto label_0x47a1f4;
    r6 = [(id)arg0 isViewLoaded];
    if (!r6) goto label_0x47a1f4;
    r7 = [(id)arg0 view];
    r8 = hook_or_fn_0x47810c(arg0, @"roomModel");
    r9 = hook_or_fn_0x479c9c(r7, ((r8 == 0) ? arg0 : r8));

label_0x47a1f8: ;
    return arg0;

label_0x47a1b4: ;
label_0x47a1f4: ;
    return (DYVal)DYVal();
}

// [0x47a204..0x47a228]
DYVal hook_or_fn_0x47a204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47a148(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x47a228..0x47a2dc] // Refs: UIViewController
DYVal hook_or_fn_0x47a228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal cond;
    r1 = hook_or_fn_0x47810c(arg0, @"audienceVC", arg2, arg3);
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if ((r3 & 1)) goto label_0x47a298;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"audienceViewController", r2, arg2, arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x47a298;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"audienceViewController", r4, arg2, arg3);
    r7 = objc_msgSend(arg0, r6, arg2);

label_0x47a298: ;
    r8 = [UIViewController class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8);
    return ((cond != 0) ? r7 : 0);
    if (r8 != 1) goto label_0x47a2d8;
    r10 = DY_SDK_CALL(objc_begin_catch, ((cond != 0) ? r7 : 0), r8);
    r11 = DY_SDK_CALL(objc_end_catch, r7, r8);
    goto label_0x47a298;

label_0x47a2d8: ;
    r12 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x47a2dc..0x47a2f4]
DYVal hook_or_fn_0x47a2dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x47a2f4, arg2, arg3);
}

// [0x47a2f4..0x47a2f8] // GlobalBlock struct @ 0x74e970
DYVal __global_block_invoke_0x47a2f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4774c4(arg0, arg1, arg2, arg3);
}

// [0x47a2f8..0x47a378]
DYVal hook_or_fn_0x47a2f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x47a36c;
    r1 = hook_or_fn_0x47a228(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47a368;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x47a368;
    r3 = [(id)r1 view];
    r4 = hook_or_fn_0x47810c(arg0, @"roomModel", arg2, arg3);
    r5 = hook_or_fn_0x479c9c(r3, ((r4 == 0) ? arg0 : r4), arg2, arg3);

label_0x47a36c: ;
    return arg0;

label_0x47a368: ;
    return (DYVal)DYVal();
}

// [0x47a378..0x47a398]
DYVal hook_or_fn_0x47a378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47a2f8(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x47a398..0x47a3b8]
DYVal hook_or_fn_0x47a398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47a2f8(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x47a3b8..0x47a3d8]
DYVal hook_or_fn_0x47a3b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47a2f8(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x47a3d8..0x47a3f8]
DYVal hook_or_fn_0x47a3d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47a2f8(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x47a3f8..0x47a418]
DYVal hook_or_fn_0x47a3f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47a2f8(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x47a418..0x47a438]
DYVal hook_or_fn_0x47a418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47a2f8(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x47a438..0x47a550] // Refs: AWELivePrestreamGuideView, NSMutableArray
DYVal hook_or_fn_0x47a438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x47a528;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x47a528;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELivePrestreamGuideView")) goto label_0x47a528;
    r2 = [(id)arg0 view];
    r3 = [NSMutableArray arrayWithObject:r2];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x47a544;
    if (0 hi 0x117) goto label_0x47a544;
    r5 = [(id)r3 firstObject];
    r6 = [(id)r3 removeObjectAtIndex:0];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, DY_SDK_CALL(NSClassFromString, @"AWELivePrestreamGuideView"), 0, arg3);
    if ((r7 & 1)) goto label_0x47a544;
    r8 = [(id)r5 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x47a518;

label_0x47a4ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x47a4fc;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r9) goto label_0x47a4f0;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x47a4ec;

label_0x47a518: ;
    goto label_0x47a498;

label_0x47a528: ;
    if ((*stack_chk_guard) != v8) goto label_0x47a54c;
    return 0;
    goto label_0x47a52c;

label_0x47a54c: ;

label_0x47a498: ;
label_0x47a4f0: ;
label_0x47a4fc: ;
label_0x47a52c: ;
label_0x47a544: ;
    return (DYVal)DYVal();
}

// [0x47a550..0x47a554] // GlobalBlock struct @ 0x74e920
DYVal __global_block_invoke_0x47a550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3bb500(arg0, arg1, arg2, arg3);
}

// [0x47a554..0x47a5f0]
DYVal hook_or_fn_0x47a554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x47a5e4;
    r1 = hook_or_fn_0x47855c(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1e, 0, 3);
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1f, 0, 1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf20, 0, 3);
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf21, 0, 1);
    r6 = [(id)arg0 viewWithTag:0xf0493];
    if (!r6) goto label_0x47a5bc;
    r7 = [(id)r6 setHidden:1];

label_0x47a5bc: ;
    r8 = [(id)arg0 viewWithTag:(0xf0493 + 2)];
    if (!r8) goto label_0x47a5dc;
    r9 = [(id)r8 setHidden:1];

label_0x47a5e4: ;
    return arg0;

label_0x47a5dc: ;
    return (DYVal)DYVal();
}

// [0x47c04c..0x47c0f8] // Refs: UIView
DYVal hook_or_fn_0x47c04c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x38, local_0x8;
    DYVal v4;
    if (!*(arg0 + 0x28)) goto label_0x47c0e0;
    r1 = [UIView animateWithDuration:&local_0x38 animations:&local_0x8 completion:v4];
    goto label_0x47c0ec;

label_0x47c0e0: ;
    if (!arg0[0x20][0x20]) goto label_0x47c0ec;
    return (arg0[0x20][0x20][0x10])(arg0[0x20][0x20]);
    return *(arg0 + 0x28);

label_0x47c0ec: ;
    return (DYVal)DYVal();
}

// [0x47c0f8..0x47c0fc]
DYVal hook_or_fn_0x47c0f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setAlpha:0.0];
}

// [0x47c0fc..0x47c128]
DYVal hook_or_fn_0x47c0fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] removeFromSuperview];
    if (!arg0[0x28]) goto label_0x47c120;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x47c120: ;
    return v0;
}

// [0x47c128..0x47c178]
DYVal hook_or_fn_0x47c128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [arg0[0x20] avatarView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = [arg0[0x20] avatarView];
    r5 = [(id)r4 setTransform:&local_0x0];
    return r4;
}

// [0x47c178..0x47c1a8]
DYVal hook_or_fn_0x47c178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] ringHost];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x47c1a8..0x47c254] // Refs: UIView
DYVal hook_or_fn_0x47c1a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x38, local_0x8;
    DYVal v4;
    if (!*(arg0 + 0x28)) goto label_0x47c23c;
    r1 = [UIView animateWithDuration:&local_0x38 animations:&local_0x8 completion:v4];
    goto label_0x47c248;

label_0x47c23c: ;
    if (!arg0[0x20][0x20]) goto label_0x47c248;
    return (arg0[0x20][0x20][0x10])(arg0[0x20][0x20]);
    return *(arg0 + 0x28);

label_0x47c248: ;
    return (DYVal)DYVal();
}

// [0x47c254..0x47c2b0]
DYVal hook_or_fn_0x47c254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = ___sincos_stret(arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setCenter:arg2];
    r3 = [arg0[0x20] setAlpha:0.0];
    r4 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r5 = [arg0[0x20] setTransform:&local_0x0];
    return r5;
}

// [0x47c2b0..0x47c2b4]
DYVal hook_or_fn_0x47c2b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x47c2b4..0x47c2f4]
DYVal hook_or_fn_0x47c2b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] cardView];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x47c2f4..0x47c320]
DYVal hook_or_fn_0x47c2f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] removeFromSuperview];
    if (!arg0[0x28]) goto label_0x47c318;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x47c318: ;
    return v0;
}

// [0x47c320..0x47c368]
DYVal hook_or_fn_0x47c320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v20;
    r1 = [(id)arg0 titleLabel];
    r2 = [(id)r1 setText:v20];
    r3 = [arg0[0x20] subLabel];
    r4 = [(id)r3 setText:arg0[0x30]];
    return r3;
}

// [0x47c368..0x47c3a0]
DYVal hook_or_fn_0x47c368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] cardView];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x47c3a0..0x47c424] // Refs: UIImage
DYVal hook_or_fn_0x47c3a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x47c418;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x47c418;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x47c414;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x47c414: ;
label_0x47c418: ;
    return (DYVal)DYVal();
}

// [0x47c424..0x47c4b0] // Refs: UIView
DYVal hook_or_fn_0x47c424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v6;
    if (!*(arg0 + 0x28)) goto label_0x47c4a4;
    r1 = [(id)*(arg0 + 0x28) avatarView];
    r2 = [UIView transitionWithView:r1 duration:0x500000 options:&local_0x0 animations:0 completion:v6];
    return *(arg0 + 0x28);

label_0x47c4a4: ;
    return (DYVal)DYVal();
}

// [0x47c4b0..0x47c4dc]
DYVal hook_or_fn_0x47c4b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = [(id)arg0 avatarView];
    r2 = [(id)r1 setImage:v19];
    return r1;
}

// [0x47c698..0x47c69c] // GlobalBlock struct @ 0x74eab0
DYVal __global_block_invoke_0x47c698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x382558(arg0, arg1, arg2, arg3);
}

// [0x47c69c..0x47c6bc] // GlobalBlock struct @ 0x74ea70
DYVal __global_block_invoke_0x47c69c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(dispatch_time, 0, 0x23c34600, arg2, arg3);
    return DY_SDK_CALL(dispatch_after, r1, dispatch_main_q, __global_block_0x47c6bc, arg3);
}

// [0x47c6bc..0x47c6c0] // GlobalBlock struct @ 0x74ea90
DYVal __global_block_invoke_0x47c6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x382558(arg0, arg1, arg2, arg3);
}

// [0x47c6c0..0x47c6e0] // GlobalBlock struct @ 0x74ea30
DYVal __global_block_invoke_0x47c6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(dispatch_time, 0, 0x47868c00, arg2, arg3);
    return DY_SDK_CALL(dispatch_after, r1, dispatch_main_q, __global_block_0x47c6e0, arg3);
}

// [0x47c6e0..0x47c6e4] // GlobalBlock struct @ 0x74ea50
DYVal __global_block_invoke_0x47c6e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x382558(arg0, arg1, arg2, arg3);
}

// [0x47c6e4..0x47c6e8] // GlobalBlock struct @ 0x74ea10
DYVal __global_block_invoke_0x47c6e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x47c6e8(arg0, arg1, arg2, arg3);
}

// [0x47c6e8..0x47c754] // Refs: NSNotificationCenter, NSThread
DYVal hook_or_fn_0x47c6e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x47c740;
    r2 = hook_or_fn_0x443c6c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x487404(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x4684d8(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x41a81c(r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x45686c(r5, arg1, arg2, arg3);
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 postNotificationName:@"TKKSConfigDidChangeNotification" object:0];
    return hook_or_fn_0x4b5278(r7, arg1, @"TKKSConfigDidChangeNotification", 0);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x47c754, @"TKKSConfigDidChangeNotification", 0);

label_0x47c740: ;
    return (DYVal)DYVal();
}

// [0x47c754..0x47c758] // GlobalBlock struct @ 0x74ead0
DYVal __global_block_invoke_0x47c754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x47c6e8(arg0, arg1, arg2, arg3);
}

// [0x47c758..0x47c788]
DYVal hook_or_fn_0x47c758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    return ((r1 != 0) ? @"已授权" : @"未关注作者");
}

// [0x47c788..0x47c97c] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSProcessInfo
DYVal hook_or_fn_0x47c788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x38, local_0x8;
    DYVal v30;
    double d8 = 0.0;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x47c928;
    r2 = hook_or_fn_0x3812a4(r1, v30, arg2, arg3);
    if (!arg0) goto label_0x47c954;
    if ((r2 & 1)) goto label_0x47c954;
    r3 = [(id)arg0 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x47c954;
    r5 = [(id)arg0 presentedViewController];
    if (r5) goto label_0x47c954;
    r6 = [NSProcessInfo processInfo];
    r7 = [(id)r6 systemUptime];
    if (0 > 0.0) goto label_0x47c954;
    g_data_0x88bce8 = d8;
    r8 = [(id)arg0 viewIfLoaded];
    r9 = [(id)r8 window];
    *&local_0x30 = /* weak */ r9;
    r10 = [NSMutableArray array];
    r11 = [DAIInsDialogAction actionWithTitle:@"立即关注" style:0 handler:&local_0x8];
    r12 = [(id)r10 addObject:r11];
    r13 = [DAIInsDialogAction actionWithTitle:@"关闭" style:3 handler:0];
    r14 = [(id)r10 addObject:r13];
    r15 = [DAITheme presentInsActionsDialogFromViewController:arg0 symbolName:@"lock" title:@"暂无权限" message:@"请关注作者后再尝试" actions:r10];
    goto label_0x47c954;
    r16 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x38, arg0, @"lock");
    return arg0;
    goto label_0x47c970;
    goto label_0x47c974;
    goto label_0x47c970;
    r17 = __Unwind_Resume(arg0, &local_0x38, arg0, @"lock");

label_0x47c928: ;
label_0x47c954: ;
label_0x47c970: ;
label_0x47c974: ;
    return (DYVal)DYVal();
}

// [0x47c97c..0x47c984]
DYVal hook_or_fn_0x47c97c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x47c788(arg0[0x20], arg1, arg2, arg3);
}

// [0x47c984..0x47cab0] // Refs: DIFollowProgressOverlayView, UIApplication
DYVal hook_or_fn_0x47c984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x78, local_0x8;
    DYVal stack_chk_guard, v8;
    if (*(arg0 + 0x20)) goto label_0x47ca38;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 windows];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r3) goto label_0x47ca28;

label_0x47c9ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x47c9fc;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x47c9fc: ;
    r5 = [v8[0] isKeyWindow];
    if (r5) goto label_0x47ca30;
    if ((0 + 1) < r3) goto label_0x47c9f0;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r6) goto label_0x47c9ec;

label_0x47ca28: ;
    goto label_0x47ca34;

label_0x47ca38: ;
    r7 = [DIFollowProgressOverlayView new];
    r8 = [(id)r7 setStageText:@"关注中…" sub:@"正在核验关注状态，请稍候"];
    r9 = [(id)r7 showInWindow:0];
    r10 = hook_or_fn_0x38246c(&local_0x8, 0, @"正在核验关注状态，请稍候");
    if ((*stack_chk_guard) != &hook_or_fn_0x47cab0) goto label_0x47caac;
    return 0;

label_0x47caac: ;

label_0x47c9f0: ;
label_0x47ca30: ;
label_0x47ca34: ;
    return (DYVal)DYVal();
}

// [0x47cab0..0x47cb10]
DYVal hook_or_fn_0x47cab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47caec;
    return [arg0[0x20] playSuccessWithTitle:@"授权成功" sub:@"已解锁全部功能" completion:__global_block_0x47cb14];

label_0x47caec: ;
    return [(id)v0 playFailureWithTitle:@"关注未完成" sub:@"请检查网络或登录后重试" completion:__global_block_0x47cb10];
}

// [0x47cb10..0x47cb14] // GlobalBlock struct @ 0x74e9f0
DYVal __global_block_invoke_0x47cb10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x47c6e8(arg0, arg1, arg2, arg3);
}

// [0x47cb14..0x47cb18] // GlobalBlock struct @ 0x74e9d0
DYVal __global_block_invoke_0x47cb14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x47c6e8(arg0, arg1, arg2, arg3);
}

// [0x47cb18..0x47cd38] // Refs: NSCharacterSet, NSNumber, NSString
DYVal hook_or_fn_0x47cb18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8, w1;
    if (!arg0) goto label_0x47ccbc;
    r1 = [@[@"userID", @"uid"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x47ccbc;

label_0x47cb5c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x47cb74;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"userID", @"uid"]);
    r3 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x47cc70;
    r5 = [(id)arg0 methodSignatureForSelector:r3];
    if (!r5) goto label_0x47cc60;
    r6 = [(id)r5 numberOfArguments];
    if (r6 != 2) goto label_0x47cc60;
    r7 = objc_msgSend(arg0, r3, r3);
    r8 = [NSNumber class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, r3);
    if (!(r9 & 1)) goto label_0x47cbf0;
    r10 = [(id)r7 stringValue];

label_0x47cbf0: ;
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x47cc68;
    r13 = [(id)r10 length];
    if (!r13) goto label_0x47cc68;
    r14 = [NSCharacterSet decimalDigitCharacterSet];
    r15 = [(id)r14 invertedSet];
    r16 = [(id)r10 rangeOfCharacterFromSet:r15];
    if (!((r16 == 9223372036854775807) & 1)) goto label_0x47cc68;
    r17 = [(id)r10 copy];
    goto label_0x47ccc8;
    goto label_0x47cc70;
    if ((0 + 1) < r1) goto label_0x47cb60;
    goto label_0x47cca0;
    goto label_0x47cc88;
    goto label_0x47cc84;

label_0x47cc84: ;

label_0x47cc88: ;
    if (w1 != 1) goto label_0x47cd34;
    r18 = DY_SDK_CALL(objc_begin_catch);
    r19 = DY_SDK_CALL(objc_end_catch, r18);
    goto label_0x47cc70;
    r20 = [@[@"userID", @"uid"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r20) goto label_0x47cb5c;
    goto label_0x47ccd4;

label_0x47ccbc: ;
    goto label_0x47ccd4;
    r21 = [(id)v0 length];
    if (!r21) goto label_0x47cd18;
    r22 = [(id)v0 length];
    if (!r22) goto label_0x47cd14;
    r23 = hook_or_fn_0x380e08(r22);
    if ((r23 & 1)) goto label_0x47cd14;
    r24 = hook_or_fn_0x380db0(r23);
    r25 = [(id)r24 containsObject:v0];
    if (!r25) goto label_0x47cd14;
    r26 = hook_or_fn_0x382558(r24, v0);
    if ((*stack_chk_guard) != v8) goto label_0x47cd30;
    return arg0;

label_0x47cd30: ;

label_0x47cd34: ;
    r27 = __Unwind_Resume();

label_0x47cb60: ;
label_0x47cb74: ;
label_0x47cc60: ;
label_0x47cc68: ;
label_0x47cc70: ;
label_0x47cca0: ;
label_0x47ccc8: ;
label_0x47ccd4: ;
label_0x47cd14: ;
label_0x47cd18: ;
    return (DYVal)DYVal();
}

// [0x47d014..0x47d050] // Refs: NSThread
DYVal hook_or_fn_0x47d014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890a80)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d048;
    return hook_or_fn_0x47e298(arg0, arg1, arg2, arg3);

label_0x47d048: ;
    return v0;
}

// [0x47d050..0x47d08c] // Refs: NSThread
DYVal hook_or_fn_0x47d050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890a88)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d084;
    return hook_or_fn_0x47e298(arg0, arg1, arg2, arg3);

label_0x47d084: ;
    return v0;
}

// [0x47d08c..0x47d11c] // Keys: DYInsCommentGlass | Refs: UIColor
DYVal hook_or_fn_0x47d08c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf25, arg2, arg3);
    if (!r1) goto label_0x47d100;
    r2 = DKPrefBool(@"DYInsCommentGlass", 0x88bf25, arg2, arg3);
    if (!r2) goto label_0x47d100;
    r3 = hook_or_fn_0x47df98(arg2, 0x88bf25, arg2, arg3);
    if (!r3) goto label_0x47d104;
    r4 = [UIColor clearColor];
    return (g_data_0x890a98)(arg0, arg1, r4, arg3);
    goto label_0x47d110;

label_0x47d104: ;
    return (g_data_0x890a98)(arg0, arg1, arg2);

label_0x47d110: ;
    return arg2;

label_0x47d100: ;
    return (DYVal)DYVal();
}

// [0x47d11c..0x47d160] // Keys: DYInsCommentGlass | Refs: NSThread
DYVal hook_or_fn_0x47d11c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890aa8)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d158;
    r3 = DKPrefBool(@"DYInsCommentGlass", arg1, arg2, arg3);
    if (!r3) goto label_0x47d158;
    return hook_or_fn_0x47e010(arg0, 1, arg2, arg3);

label_0x47d158: ;
    return v0;
}

// [0x47d160..0x47d1d0] // Keys: DYInsCommentGlass | Refs: UIColor
DYVal hook_or_fn_0x47d160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DKPrefBool(@"DYInsCommentGlass", arg1, arg2, arg3);
    if (!r1) goto label_0x47d1b8;
    r2 = hook_or_fn_0x47df98(arg2, arg1, arg2, arg3);
    if (!r2) goto label_0x47d1b8;
    r3 = hook_or_fn_0x47e010(arg0, 1, arg2, arg3);
    r4 = [UIColor clearColor];
    return (g_data_0x890ab8)(arg0, arg1, r4, arg3);
    goto label_0x47d1c4;

label_0x47d1b8: ;
    return (g_data_0x890ab8)(arg0, arg1, arg2);

label_0x47d1c4: ;
    return arg2;
}

// [0x47d1d0..0x47d298] // Keys: DYInsSharePanelGlass, DYInsSharePanelGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d1d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = (g_data_0x890ac8)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d27c;
    r3 = DKPrefBool(@"DYInsSharePanelGlass", arg1, arg2, arg3);
    r4 = [(id)arg0 view];
    if (!(r3 & 1)) goto label_0x47d284;
    r5 = [(id)arg0 view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, arg1, arg2, arg3);
    r8 = hook_or_fn_0x47db90(r4, 3, arg2, arg3);
    r9 = [(id)arg0 view];
    r10 = DKPrefBool(@"DYInsSharePanelGlassClear", 3, arg2, arg3);
    r11 = hook_or_fn_0x47dba4(r9, r10, 3, arg3);
    goto label_0x47d28c;

label_0x47d27c: ;
    return v0;

label_0x47d284: ;
    r12 = hook_or_fn_0x47db40(r9);

label_0x47d28c: ;
    return r9;
}

// [0x47d298..0x47d404] // Keys: DYInsSharePanelGlass, DYInsSharePanelGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0;
    r1 = (g_data_0x890ad8)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d330;
    r3 = DKPrefBool(@"DYInsSharePanelGlass", arg1, arg2, arg3);
    if (!r3) goto label_0x47d330;
    r4 = [(id)arg0 childViewControllers];
    r5 = [(id)r4 firstObject];
    if (!r5) goto label_0x47d338;
    r6 = [(id)arg0 childViewControllers];
    r7 = [(id)r6 firstObject];
    r8 = [(id)r7 class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8, arg1, arg2, arg3);
    goto label_0x47d340;

label_0x47d330: ;
    return v0;

label_0x47d338: ;
    r10 = [@"" containsString:@"Share"];
    if (!r10) goto label_0x47d3f8;
    r11 = [(id)arg0 childViewControllers];
    r12 = [(id)r11 firstObject];
    r13 = [(id)r12 view];
    if (!r13) goto label_0x47d39c;
    goto label_0x47d3b0;

label_0x47d39c: ;
    r14 = [(id)r13 view];
    r15 = [(id)r14 bounds];
    r16 = DY_SDK_CALL(CGRectGetWidth, r15);
    r17 = hook_or_fn_0x47db90(r14, 3);
    r18 = DKPrefBool(@"DYInsSharePanelGlassClear", 3);
    r19 = hook_or_fn_0x47dba4(r14, r18, 3);

label_0x47d3f8: ;
    return @"";

label_0x47d340: ;
label_0x47d3b0: ;
    return (DYVal)DYVal();
}

// [0x47d404..0x47d4d4] // Keys: DYInsChatInputGlass, DYInsChatInputGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = (g_data_0x890ae8)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d4b8;
    r3 = DKPrefBool(@"DYInsChatInputGlass", arg1, arg2, arg3);
    r4 = [(id)arg0 view];
    if (!(r3 & 1)) goto label_0x47d4c0;
    r5 = [(id)arg0 view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, arg1, arg2, arg3);
    r8 = hook_or_fn_0x47db90(r4, 3, arg2, arg3);
    r9 = [(id)arg0 view];
    r10 = DKPrefBool(@"DYInsChatInputGlassClear", 3, arg2, arg3);
    r11 = hook_or_fn_0x47dba4(r9, r10, 3, arg3);
    goto label_0x47d4c8;

label_0x47d4b8: ;
    return v0;

label_0x47d4c0: ;
    r12 = hook_or_fn_0x47db40(r9);

label_0x47d4c8: ;
    return r9;
}

// [0x47d4d4..0x47d5e0] // Keys: DYInsChatInputGlass, DYInsChatInputGlassClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d4d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    r1 = (g_data_0x890af8)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d5c0;
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x47d55c;
    r4 = [(id)r3 class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4, arg1, arg2, arg3);
    r6 = [(id)r5 containsString:@"CommentInputContainerView"];
    if ((r6 & 1)) goto label_0x47d56c;
    r7 = [(id)r3 superview];
    if (r7) goto label_0x47d520;
    r8 = DKPrefBool(@"DYInsChatInputGlass", arg1, @"CommentInputContainerView", arg3);
    if (!(r8 & 1)) goto label_0x47d578;
    goto label_0x47d580;

label_0x47d56c: ;
    return r7;
    r9 = DKPrefBool(@"DYInsChatPanelGlass");
    r10 = DKPrefBool(@"DYInsChatPanelGlass");
    r11 = DKPrefBool(((r10 != 0) ? @"DYInsChatPanelGlassClear" : @"DYInsChatInputGlassClear"));
    if (!(r9 & 1)) goto label_0x47d5c8;
    r12 = [(id)arg0 bounds];
    r13 = DY_SDK_CALL(CGRectGetWidth, r12);
    r14 = hook_or_fn_0x47db90(arg0, 2);
    r15 = hook_or_fn_0x47dba4(arg0, r11, 0);

label_0x47d5c0: ;
    return v0;

label_0x47d5c8: ;
    return hook_or_fn_0x47db40(arg0);

label_0x47d520: ;
label_0x47d55c: ;
label_0x47d578: ;
label_0x47d580: ;
    return (DYVal)DYVal();
}

// [0x47d5e0..0x47d67c] // Keys: DYInsChatInputGlass, DYInsChatInputGlassClear, DYInsChatPanelGlass, DYInsChatPanelGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = (g_data_0x890b08)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d660;
    r3 = DKPrefBool(@"DYInsChatInputGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d618;
    goto label_0x47d620;
    r4 = DKPrefBool(@"DYInsChatPanelGlass", arg1, arg2, arg3);
    r5 = DKPrefBool(@"DYInsChatPanelGlass", arg1, arg2, arg3);
    r6 = DKPrefBool(((r5 != 0) ? @"DYInsChatPanelGlassClear" : @"DYInsChatInputGlassClear"), arg1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x47d668;
    r7 = [(id)arg0 bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, arg1, arg2, arg3);
    r9 = hook_or_fn_0x47db90(arg0, 2, arg2, arg3);
    r10 = hook_or_fn_0x47dba4(arg0, r6, 0, arg3);

label_0x47d660: ;
    return v0;

label_0x47d668: ;
    return hook_or_fn_0x47db40(arg0);

label_0x47d618: ;
label_0x47d620: ;
    return (DYVal)DYVal();
}

// [0x47d67c..0x47d79c] // Keys: DYInsChatTopBlur | Refs: AWENavigationBar, NSThread
DYVal hook_or_fn_0x47d67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x890b18)(arg0, arg1, v30, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d788;
    r3 = [(id)arg0 view];
    r4 = [(id)r3 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x47d720;

label_0x47d6e8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x47d6f8;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x47d6f8: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWENavigationBar")) goto label_0x47d70c;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWENavigationBar"));
    if ((r7 & 1)) goto label_0x47d728;
    if ((0 + 1) < r5) goto label_0x47d6ec;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x47d6e8;

label_0x47d720: ;
    goto label_0x47d784;
    if (!r4) goto label_0x47d788;
    r9 = DKPrefBool(@"DYInsChatTopBlur");
    if (!(r9 & 1)) goto label_0x47d77c;
    r10 = [(id)r4 bounds];
    r11 = DY_SDK_CALL(CGRectGetWidth, r10);
    r12 = hook_or_fn_0x47db90(r4, 2);
    r13 = hook_or_fn_0x47dba4(r4, 1, 0);
    goto label_0x47d784;

label_0x47d77c: ;
    r14 = hook_or_fn_0x47db40(r4);
    if ((*stack_chk_guard) != v8) goto label_0x47d798;
    return r4;

label_0x47d798: ;

label_0x47d6ec: ;
label_0x47d70c: ;
label_0x47d728: ;
label_0x47d784: ;
label_0x47d788: ;
    return (DYVal)DYVal();
}

// [0x47d79c..0x47d828] // Keys: DYInsListenFeedGlass, DYInsListenFeedGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = (g_data_0x890b28)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d814;
    r3 = DKPrefBool(@"DYInsListenFeedGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d81c;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x47db90(arg0, 3, arg2, arg3);
    r7 = DKPrefBool(@"DYInsListenFeedGlassClear", 3, arg2, arg3);
    r8 = hook_or_fn_0x47dba4(arg0, r7, 0, arg3);

label_0x47d814: ;
    return v0;

label_0x47d81c: ;
    return hook_or_fn_0x47db40(arg0);
}

// [0x47d828..0x47d8b0] // Keys: DYInsInnerNotiGlass, DYInsInnerNotiGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = (g_data_0x890b38)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d89c;
    r3 = DKPrefBool(@"DYInsInnerNotiGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d8a4;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x47db90(arg0, 2, arg2, arg3);
    r7 = DKPrefBool(@"DYInsInnerNotiGlassClear", 2, arg2, arg3);
    r8 = hook_or_fn_0x47dba4(arg0, r7, 0, arg3);

label_0x47d89c: ;
    return v0;

label_0x47d8a4: ;
    return hook_or_fn_0x47db40(arg0);
}

// [0x47d8b0..0x47d928] // Keys: DYInsTipsGlass, DYInsTipsGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d8b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = (g_data_0x890b48)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d914;
    r3 = DKPrefBool(@"DYInsTipsGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d91c;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x47db90(arg0, 2, arg2, arg3);
    r7 = DKPrefBool(@"DYInsTipsGlassClear", 2, arg2, arg3);
    r8 = hook_or_fn_0x47dba4(arg0, r7, 0, arg3);

label_0x47d914: ;
    return v0;

label_0x47d91c: ;
    return hook_or_fn_0x47db40(arg0);
}

// [0x47d928..0x47d9a0] // Keys: DYInsTipsGlass, DYInsTipsGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47d928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = (g_data_0x890b58)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47d98c;
    r3 = DKPrefBool(@"DYInsTipsGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d994;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x47db90(arg0, 2, arg2, arg3);
    r7 = DKPrefBool(@"DYInsTipsGlassClear", 2, arg2, arg3);
    r8 = hook_or_fn_0x47dba4(arg0, r7, 0, arg3);

label_0x47d98c: ;
    return v0;

label_0x47d994: ;
    return hook_or_fn_0x47db40(arg0);
}

// [0x47d9a0..0x47d9e8] // Keys: DYInsCommentGlass
DYVal hook_or_fn_0x47d9a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(@"DYInsCommentGlass", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x47d9c4;
    goto label_0x47d9d8;

label_0x47d9c4: ;
    r2 = (g_data_0x890b68)(arg0, 0, arg2);
    return r2;

label_0x47d9d8: ;
    return (DYVal)DYVal();
}

// [0x47d9e8..0x47da34] // Keys: DYInsCommentGlass | Refs: UIColor
DYVal hook_or_fn_0x47d9e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DKPrefBool(@"DYInsCommentGlass", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x47da14;
    r2 = [UIColor clearColor];
    goto label_0x47da2c;

label_0x47da14: ;
    r3 = (g_data_0x890b78)(arg0, arg1);

label_0x47da2c: ;
    return v0;
}

// [0x47da34..0x47dab8] // Keys: DYInsNoteDetailGlass, DYInsNoteDetailGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47da34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = (g_data_0x890b88)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47da9c;
    r3 = DKPrefBool(@"DYInsNoteDetailGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47daa4;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x47db90(arg0, 2, arg2, arg3);
    r7 = DKPrefBool(@"DYInsNoteDetailGlassClear", 2, arg2, arg3);
    r8 = hook_or_fn_0x47dba4(arg0, r7, 0, arg3);
    goto label_0x47daac;

label_0x47da9c: ;
    return v0;

label_0x47daa4: ;
    r9 = hook_or_fn_0x47db40(arg0);

label_0x47daac: ;
    return arg0;
}

// [0x47dab8..0x47db40] // Keys: DYInsNoteDetailGlass, DYInsNoteDetailGlassClear | Refs: NSThread
DYVal hook_or_fn_0x47dab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = (g_data_0x890b98)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47db24;
    r3 = DKPrefBool(@"DYInsNoteDetailGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47db2c;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x47db90(arg0, 2, arg2, arg3);
    r7 = DKPrefBool(@"DYInsNoteDetailGlassClear", 2, arg2, arg3);
    r8 = hook_or_fn_0x47dba4(arg0, r7, 3, arg3);
    goto label_0x47db34;

label_0x47db24: ;
    return v0;

label_0x47db2c: ;
    r9 = hook_or_fn_0x47db40(arg0);

label_0x47db34: ;
    return arg0;
}

// [0x47db40..0x47db90]
DYVal hook_or_fn_0x47db40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!arg0) goto label_0x47db8c;
    r1 = [(id)arg0 viewWithTag:0xf0d2b];
    if (!r1) goto label_0x47db80;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bf24, 0, 3);
    r3 = hook_or_fn_0x45f328(r1, 0x88bf24, 0, 3);
    r4 = [(id)r1 removeFromSuperview];

label_0x47db80: ;
    return r1;

label_0x47db8c: ;
    return v0;
}

// [0x47db90..0x47dba4]
DYVal hook_or_fn_0x47db90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x47e0e8(arg0, 0, arg1, 0);
}

// [0x47dba4..0x47df98] // Refs: NSString, UIColor, UIVisualEffectView
DYVal hook_or_fn_0x47dba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x47dc18;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, arg1, arg2, v30);
    if (d0 > 20) goto label_0x47dc18;
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, arg1, arg2, v30);
    if (d0 > 16) goto label_0x47dc18;
    r5 = [(id)arg0 viewWithTag:(0xf0d2b + 0x38f)];
    if (!r5) goto label_0x47dc3c;

label_0x47dc18: ;
    return 0;

label_0x47dc3c: ;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf26);
    r7 = [(id)r6 boolValue];
    if (!r7) goto label_0x47dc80;
    r8 = [(id)arg0 viewWithTag:0xf0d2b];
    goto label_0x47dc1c;

label_0x47dc80: ;
    r9 = hook_or_fn_0x457224();
    if (d8 <= 0.0) goto label_0x47dc9c;
    r10 = [(id)arg0 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10);

label_0x47dc9c: ;
    r12 = [(id)arg0 viewWithTag:0xf0d2b];
    r13 = [(id)arg0 bounds];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, 0xf0d2b);
    r15 = [(id)arg0 bounds];
    r16 = DY_SDK_CALL(CGRectGetHeight, r15, 0xf0d2b);
    r17 = [NSString stringWithFormat:@"%d|%d|%.1f|%.2f|%lu|%.0fx%.0f"];
    if (!r12) goto label_0x47dd64;
    r18 = [(id)r12 superview];
    if (r18 != arg0) goto label_0x47dd60;
    r19 = [(id)arg0 subviews];
    r20 = [(id)r19 firstObject];
    if (r20 == r12) goto label_0x47df38;

label_0x47dd64: ;
    r21 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf26, kCFBooleanTrue, 1);
    r22 = [(id)arg0 backgroundColor];
    r23 = hook_or_fn_0x47df98(r22, 0x88bf26, kCFBooleanTrue, 1);
    if (!r23) goto label_0x47dd98;
    r24 = hook_or_fn_0x47e010(arg0, 1, kCFBooleanTrue, 1);

label_0x47dd98: ;
    if (!r12) goto label_0x47ddd8;
    r25 = [(id)arg0 subviews];
    r26 = [(id)r25 firstObject];
    if (r26 == r12) goto label_0x47de0c;
    r27 = [(id)arg0 sendSubviewToBack:r12];
    goto label_0x47de0c;

label_0x47ddd8: ;
    r28 = [[UIVisualEffectView alloc] initWithEffect:0];
    r29 = [(id)r28 setTag:0xf0d2b];
    r30 = [(id)r28 setUserInteractionEnabled:0];
    r31 = [(id)r28 setClipsToBounds:1];
    r32 = [(id)r28 setAutoresizingMask:18];
    r33 = [(id)arg0 insertSubview:r28 atIndex:0];
    r34 = [(id)r28 frame];
    r35 = [(id)arg0 bounds];
    r36 = DY_SDK_CALL(CGRectEqualToRect, r35, r28, 0);
    if ((r36 & 1)) goto label_0x47de30;
    r37 = [(id)arg0 bounds];
    r38 = [(id)r28 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x47de30: ;
    r39 = [(id)r28 layer];
    r40 = [(id)r39 setCornerRadius:d0];
    r41 = [(id)r28 layer];
    r42 = [(id)r41 setCornerCurve:(*kCACornerCurveContinuous)];
    r43 = [(id)r28 layer];
    r44 = [(id)r43 setMaskedCorners:((r8 == 0) ? 15 : r8)];
    if (d9 >= 0.0) goto label_0x47deac;
    r45 = [(id)r28 setAlpha:1];
    goto label_0x47dee0;

label_0x47deac: ;
    if (d9 ls 0.01) goto label_0x47dee8;
    r46 = [(id)r28 setAlpha:1];
    r47 = hook_or_fn_0x45f55c(r28, r9, 1);
    goto label_0x47df14;

label_0x47dee8: ;
    r48 = hook_or_fn_0x45f328(r28);
    r49 = [(id)r28 setEffect:0];
    r50 = [UIColor clearColor];
    r51 = [(id)r28 setBackgroundColor:r50];
    r52 = [(id)r28 setAlpha:0.0];
    r53 = DY_SDK_CALL(objc_setAssociatedObject, r28, 0x88bf24, r17, 3);
    r54 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf26, 0, 1);
    goto label_0x47dc1c;

label_0x47df38: ;
    r55 = [(id)arg0 backgroundColor];
    r56 = hook_or_fn_0x47df98(r55);
    if ((r56 & 1)) goto label_0x47dd64;
    r57 = DY_SDK_CALL(objc_getAssociatedObject, r28, 0x88bf24);
    r58 = [(id)r57 isEqualToString:r17];
    if (!r58) goto label_0x47dd60;
    goto label_0x47df2c;

label_0x47dc1c: ;
label_0x47dd60: ;
label_0x47de0c: ;
label_0x47dee0: ;
label_0x47df14: ;
label_0x47df2c: ;
    return (DYVal)DYVal();
}

// [0x47df98..0x47e010]
DYVal hook_or_fn_0x47df98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    double d0 = 0.0;
    if (!arg0) goto label_0x47dfdc;
    r1 = [(id)arg0 getRed:0 green:0 blue:0 alpha:&local_0x8];
    if (r1) goto label_0x47dfd4;
    r2 = [(id)arg0 getWhite:0 alpha:&local_0x8];
    if (!r2) goto label_0x47dfe4;

label_0x47dfd4: ;
    goto label_0x47dff0;

label_0x47dfdc: ;
    goto label_0x47e000;
    r3 = [(id)arg0 CGColor];
    r4 = DY_SDK_CALL(CGColorGetAlpha, r3);

label_0x47dff0: ;
    return (d0 >= 0.85);

label_0x47dfe4: ;
label_0x47e000: ;
    return (DYVal)DYVal();
}

// [0x47e010..0x47e0e8] // Refs: NSHashTable, UIColor
DYVal hook_or_fn_0x47e010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x47e0dc;
    r1 = [(id)arg0 backgroundColor];
    r2 = hook_or_fn_0x47df98(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x47e0dc;
    if (!arg1) goto label_0x47e0c4;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf25, arg2, arg3);
    if (r3) goto label_0x47e0c4;
    r4 = [(id)arg0 backgroundColor];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf25, r4, 1);
    if (g_data_0x890a70) goto label_0x47e0c0;
    r6 = [NSHashTable weakObjectsHashTable];
    g_data_0x890a70 = r6;
    r7 = [(id)g_data_0x890a70 addObject:arg0];
    r8 = [UIColor clearColor];
    r9 = [(id)arg0 setBackgroundColor:r8];

label_0x47e0dc: ;
    return arg0;

label_0x47e0c0: ;
label_0x47e0c4: ;
    return (DYVal)DYVal();
}

// [0x47e0e8..0x47e298] // Refs: UIControl, UIImageView, UILabel, UIVisualEffectView
DYVal hook_or_fn_0x47e0e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0;
    if (!arg0) goto label_0x47e278;
    if (arg1 hi arg2) goto label_0x47e278;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x47e274;

label_0x47e160: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x47e170;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] tag];
    if (r4 == 0xf0d2b) goto label_0x47e234;
    r5 = [(*v8)[0] tag];
    if (r5 == (0xf0d2b + 0x38f)) goto label_0x47e234;
    r6 = [UIVisualEffectView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6);
    if ((r7 & 1)) goto label_0x47e234;
    r8 = [UILabel class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if ((r9 & 1)) goto label_0x47e234;
    r10 = [UIImageView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r10);
    if ((r11 & 1)) goto label_0x47e234;
    r12 = [UIControl class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r12);
    if ((r13 & 1)) goto label_0x47e234;
    r14 = [(*v8)[0] backgroundColor];
    r15 = hook_or_fn_0x47df98(r14, r12);
    if (!r15) goto label_0x47e208;
    r16 = [(*v8)[0] bounds];
    r17 = DY_SDK_CALL(CGRectGetWidth, r16, r12);
    if (d0 >= d11) goto label_0x47e240;

label_0x47e20c: ;
    r18 = hook_or_fn_0x47e0e8((*v8)[0], (arg1 + 1), arg2, arg3);
    if ((0 + 1) < r2) goto label_0x47e164;
    goto label_0x47e268;
    r19 = [(*v8)[0] bounds];
    r20 = DY_SDK_CALL(CGRectGetHeight, r19, (arg1 + 1), arg2, arg3);
    if (d10 < d12) goto label_0x47e20c;
    r21 = hook_or_fn_0x47e010((*v8)[0], arg3, arg2, arg3);
    goto label_0x47e20c;
    r22 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r22) goto label_0x47e160;
    if ((*stack_chk_guard) != arg1) goto label_0x47e294;
    return v30;

label_0x47e294: ;

label_0x47e164: ;
label_0x47e170: ;
label_0x47e208: ;
label_0x47e234: ;
label_0x47e240: ;
label_0x47e268: ;
label_0x47e274: ;
label_0x47e278: ;
    return (DYVal)DYVal();
}

// [0x47e298..0x47e7f8] // Keys: DYInsCommentGlass, DYInsCommentGlassAlpha, DYInsCommentGlassClear, DYInsCommentGlassCustom | Refs: AWECommentInputViewContainer, AWECommentInputViewSwiftImpl.CommentInputContainerView, AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController, NSUserDefaults
DYVal hook_or_fn_0x47e298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x47e7c8;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x47e7c8;
    r2 = [(id)arg0 isViewLoaded];
    if (!r2) goto label_0x47e3ac;
    r3 = [(id)arg0 childViewControllers];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x47e3c8;

label_0x47e304: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x47e314;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x47e314: ;
    r6 = [v8[0] isViewLoaded];
    if (!r6) goto label_0x47e394;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController")) goto label_0x47e334;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"));
    if ((r7 & 1)) goto label_0x47e7dc;
    r8 = [v8[0] class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8, DY_SDK_CALL(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"));
    r10 = [((r9 == 0) ? @"" : r9) containsString:@"CommentContainerInner"];
    if ((r10 & 1)) goto label_0x47e3b4;
    r11 = [((r9 == 0) ? @"" : r9) containsString:@"CommentList"];
    if ((r11 & 1)) goto label_0x47e3b4;
    r12 = [((r9 == 0) ? @"" : r9) containsString:@"CommentPanel"];
    if ((r12 & 1)) goto label_0x47e3b4;
    if ((0 + 1) < r4) goto label_0x47e308;
    r13 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r13) goto label_0x47e304;
    goto label_0x47e3c8;

label_0x47e3ac: ;
    goto label_0x47e3cc;

label_0x47e3b4: ;
    r14 = [v8[0] view];
    r15 = [(id)arg0 isViewLoaded];
    if (!r15) goto label_0x47e4dc;
    r16 = [(id)arg0 view];
    r17 = [(id)r16 subviews];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r18) goto label_0x47e4e4;

label_0x47e434: ;
    if ((*v8) == (*v8)) goto label_0x47e444;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x47e444: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView")) goto label_0x47e45c;
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"));
    if ((r20 & 1)) goto label_0x47e4f8;

label_0x47e45c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentInputViewContainer")) goto label_0x47e46c;
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWECommentInputViewContainer"));
    if ((r21 & 1)) goto label_0x47e4f8;
    r22 = [v8[0] class];
    r23 = DY_SDK_CALL(NSStringFromClass, r22, DY_SDK_CALL(NSClassFromString, @"AWECommentInputViewContainer"));
    r24 = [((r23 == 0) ? @"" : r23) containsString:@"CommentInputContainerView"];
    if ((r24 & 1)) goto label_0x47e4ec;
    r25 = [((r23 == 0) ? @"" : r23) containsString:@"CommentInputViewContainer"];
    if (r25) goto label_0x47e4ec;
    if ((0 + 1) < r18) goto label_0x47e438;
    r26 = [(id)r17 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r26) goto label_0x47e434;
    goto label_0x47e4fc;

label_0x47e4dc: ;
    goto label_0x47e504;

label_0x47e4e4: ;
    goto label_0x47e500;
    goto label_0x47e4fc;

label_0x47e4fc: ;
    r27 = DKPrefBool(@"DYInsCommentGlass");
    if (!r27) goto label_0x47e520;
    r28 = hook_or_fn_0x45cbb0(r27);
    if (!r28) goto label_0x47e5d4;
    r29 = hook_or_fn_0x3a3a50(arg0);
    if (!r29) goto label_0x47e5d4;

label_0x47e520: ;
    r30 = hook_or_fn_0x47db40(r14);
    r31 = hook_or_fn_0x47db40(0);
    r32 = [(id)g_data_0x890a70 allObjects];
    r33 = [(id)g_data_0x890a70 removeAllObjects];
    r34 = [(id)r32 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r34) goto label_0x47e5c4;

label_0x47e570: ;
    if ((*v8) == (*v8)) goto label_0x47e580;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r32);

label_0x47e580: ;
    r36 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf25);
    r37 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf25, 0, 1);
    if (!r36) goto label_0x47e5ac;
    r38 = [v8[0] setBackgroundColor:r36];
    if ((0 + 1) < r34) goto label_0x47e574;
    r39 = [(id)r32 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r39) goto label_0x47e570;
    goto label_0x47e7c0;

label_0x47e5d4: ;
    r40 = DKPrefBool(@"DYInsCommentGlassCustom");
    if (!r40) goto label_0x47e650;
    r41 = NSUserDefaults.standardUserDefaults;
    r42 = [(id)r41 objectForKey:@"DYInsCommentGlassAlpha"];
    if (!r42) goto label_0x47e630;
    r43 = [(id)r41 integerForKey:@"DYInsCommentGlassAlpha"];
    goto label_0x47e634;

label_0x47e630: ;

label_0x47e650: ;
    r44 = DKPrefBool(@"DYInsCommentGlassClear");
    r45 = hook_or_fn_0x45cc34(r44);
    if (!r14) goto label_0x47e6c4;
    r46 = [(id)r14 bounds];
    r47 = DY_SDK_CALL(CGRectGetWidth, r46);
    r48 = hook_or_fn_0x47e0e8(r14, 0, 14, 1);
    r49 = hook_or_fn_0x47dba4(r14, r44, 3, 1);
    if (0) goto label_0x47e6cc;
    goto label_0x47e7bc;

label_0x47e6c4: ;
    if (!0) goto label_0x47e7bc;
    r50 = [0 isHidden];
    if ((r50 & 1)) goto label_0x47e7bc;
    r51 = [0 alpha];
    if (d0 <= 0.01) goto label_0x47e7bc;
    r52 = [0 bounds];
    r53 = DY_SDK_CALL(CGRectGetWidth, r52);
    r54 = hook_or_fn_0x47e0e8(0, 0, 8, 1);
    r55 = hook_or_fn_0x47dba4(0, r44, 0, 1);
    if (!r14) goto label_0x47e7bc;
    if (!0) goto label_0x47e7bc;
    r56 = [0 window];
    if (!r56) goto label_0x47e7bc;
    r57 = [0 window];
    r58 = [(id)r14 window];
    if (r57 != r58) goto label_0x47e7bc;
    r59 = [0 bounds];
    r60 = [0 convertRect:r14 toView:1];
    r61 = DY_SDK_CALL(CGRectGetMinY, r60, r44, r14, 1);
    if (d8 <= 20) goto label_0x47e7bc;
    r62 = [(id)r14 bounds];
    r63 = DY_SDK_CALL(CGRectGetHeight, r62, r44, r14, 1);
    if (d8 <= (20 + -1)) goto label_0x47e7bc;
    r64 = [(id)r14 bounds];
    r65 = DY_SDK_CALL(CGRectGetWidth, r64, r44, r14, 1);
    r66 = [0 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x47e7f4;
    return arg0;

label_0x47e7dc: ;
    r67 = [(id)r36 view];
    goto label_0x47e3c8;

label_0x47e7f4: ;

label_0x47e308: ;
label_0x47e334: ;
label_0x47e394: ;
label_0x47e3c8: ;
label_0x47e3cc: ;
label_0x47e438: ;
label_0x47e46c: ;
label_0x47e4ec: ;
label_0x47e4f8: ;
label_0x47e500: ;
label_0x47e504: ;
label_0x47e574: ;
label_0x47e5ac: ;
label_0x47e5c4: ;
label_0x47e634: ;
label_0x47e6cc: ;
label_0x47e7bc: ;
label_0x47e7c0: ;
label_0x47e7c8: ;
    return (DYVal)DYVal();
}

// [0x47e9bc..0x47e9fc]
DYVal hook_or_fn_0x47e9bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47e9dc;
    r2 = hook_or_fn_0x47ed68(0, arg1, arg2, arg3);
    goto label_0x47e9f4;

label_0x47e9dc: ;
    r3 = (g_data_0x890ba8)(arg0, arg1);

label_0x47e9f4: ;
    return v0;
}

// [0x47e9fc..0x47ea30]
DYVal hook_or_fn_0x47e9fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47ea1c;
    return hook_or_fn_0x47ed68(0, arg1, arg2, arg3);

label_0x47ea1c: ;
    return (g_data_0x890bb0)(arg0, arg1, g_data_0x890bb0);
}

// [0x47ea30..0x47ea64]
DYVal hook_or_fn_0x47ea30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47ea50;
    return hook_or_fn_0x47ed68(0, arg1, arg2, arg3);

label_0x47ea50: ;
    return (g_data_0x890bb8)(arg0, arg1, g_data_0x890bb8);
}

// [0x47ea64..0x47eaa4]
DYVal hook_or_fn_0x47ea64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47ea84;
    r2 = hook_or_fn_0x47ed68(0, arg1, arg2, arg3);
    goto label_0x47ea9c;

label_0x47ea84: ;
    r3 = (g_data_0x890bc8)(arg0, arg1);

label_0x47ea9c: ;
    return v0;
}

// [0x47eaa4..0x47eae0]
DYVal hook_or_fn_0x47eaa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x47ed5c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x47eac8;
    r2 = hook_or_fn_0x47ed68(0, arg1, arg2, arg3);
    goto label_0x47ead4;

label_0x47eac8: ;
    return (g_data_0x890bd0)(arg0, arg1, arg2);

label_0x47ead4: ;
    return arg2;
}

// [0x47eae0..0x47eb1c]
DYVal hook_or_fn_0x47eae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x47ed5c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x47eb04;
    r2 = hook_or_fn_0x47ed68(0, arg1, arg2, arg3);
    goto label_0x47eb10;

label_0x47eb04: ;
    return (g_data_0x890bd8)(arg0, arg1, arg2);

label_0x47eb10: ;
    return arg2;
}

// [0x47eb1c..0x47eb50]
DYVal hook_or_fn_0x47eb1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47eb3c;
    return hook_or_fn_0x47ed68(0, arg1, arg2, arg3);

label_0x47eb3c: ;
    return (g_data_0x890be0)(arg0, arg1, g_data_0x890be0);
}

// [0x47eb50..0x47eb94]
DYVal hook_or_fn_0x47eb50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47eb80;
    return hook_or_fn_0x47ed68(0, arg1, arg2, arg3);

label_0x47eb80: ;
    return (g_data_0x890be8)(arg0, arg1, arg2, g_data_0x890be8);
}

// [0x47eb94..0x47ebc8]
DYVal hook_or_fn_0x47eb94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47ebb4;
    return hook_or_fn_0x47ed68(0, arg1, arg2, arg3);

label_0x47ebb4: ;
    return (g_data_0x890bf0)(arg0, arg1, g_data_0x890bf0);
}

// [0x47ebc8..0x47ec04]
DYVal hook_or_fn_0x47ebc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x47ed5c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x47ebec;
    r2 = hook_or_fn_0x47ed68(0, arg1, arg2, arg3);
    goto label_0x47ebf8;

label_0x47ebec: ;
    return (g_data_0x890c00)(arg0, arg1, arg2);

label_0x47ebf8: ;
    return arg2;
}

// [0x47ec04..0x47ec40]
DYVal hook_or_fn_0x47ec04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x47ed5c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x47ec28;
    r2 = hook_or_fn_0x47ed68(0, arg1, arg2, arg3);
    goto label_0x47ec34;

label_0x47ec28: ;
    return (g_data_0x890c08)(arg0, arg1, arg2);

label_0x47ec34: ;
    return arg2;
}

// [0x47ec40..0x47ec74]
DYVal hook_or_fn_0x47ec40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47ec60;
    return hook_or_fn_0x47ed68(0, arg1, arg2, arg3);

label_0x47ec60: ;
    return (g_data_0x890c10)(arg0, arg1, g_data_0x890c10);
}

// [0x47ec74..0x47ecac]
DYVal hook_or_fn_0x47ec74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ee7c(arg2, arg1, arg2, arg3);
    return (g_data_0x890c20)(arg0, arg1, ((r1 != 0) ? 0 : arg2), arg3);
    return arg2;
}

// [0x47ecac..0x47ece0]
DYVal hook_or_fn_0x47ecac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ee7c(arg0, arg1, arg2, arg3);
    return (g_data_0x890c28)(arg0, arg1, ((r1 != 0) ? 0 : arg2), g_data_0x890c28);
}

// [0x47ece0..0x47ed38] // GlobalBlock struct @ 0x74eaf0 | Keys: DYInsDisableNowPlayingInfo
DYVal __global_block_invoke_0x47ece0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDisableNowPlayingInfo", @"屏蔽灵动岛抖音播放信息", @"开启后阻止抖音向系统媒体中心写入播放卡片，彻底屏蔽灵动岛与锁屏上的抖音播放信息（不影响刷视频声音）。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x47ed38, @"开启后阻止抖音向系统媒体中心写入播放卡片，彻底屏蔽灵动岛与锁屏上的抖音播放信息（不影响刷视频声音）。", arg3);
    return r1;
}

// [0x47ed38..0x47ed5c] // GlobalBlock struct @ 0x74eb10
DYVal __global_block_invoke_0x47ed38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47ed54;
    return hook_or_fn_0x47ed68(1, arg1, arg2, arg3);

label_0x47ed54: ;
    return v0;
}

// [0x47ed5c..0x47ed68] // Keys: DYInsDisableNowPlayingInfo
DYVal hook_or_fn_0x47ed5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsDisableNowPlayingInfo", arg1, arg2, arg3);
}

// [0x47ed68..0x47ee7c] // Refs: MPNowPlayingInfoCenter
DYVal hook_or_fn_0x47ed68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0, v1, v2, v8;
    double d0 = 0.0, d1 = 0.0;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47ee3c;
    if ((g_data_0x88bf27 & 1)) goto label_0x47ee3c;
    r2 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r1, arg1, arg2, arg3);
    if ((arg0 & 1)) goto label_0x47eda8;
    if ((d0 - d1) > 0.25) goto label_0x47ee3c;

label_0x47eda8: ;
    *(v8 + 0xc30) = d0;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"defaultCenter");
    if (!DY_SDK_CALL(NSClassFromString, @"MPNowPlayingInfoCenter")) goto label_0x47ee3c;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"MPNowPlayingInfoCenter"), r3);
    if (!(r4 & 1)) goto label_0x47ee3c;
    r5 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"MPNowPlayingInfoCenter"), r3, v2);
    if (!r5) goto label_0x47ee30;
    g_data_0x88bf27 = 1;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"setNowPlayingInfo:", r3);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x47ee10;
    r8 = objc_msgSend(r5, r6, 0);

label_0x47ee10: ;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"setPlaybackState:");
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r9);
    if (!(r10 & 1)) goto label_0x47ee2c;
    r11 = objc_msgSend(r5, r9, 0);

label_0x47ee2c: ;
    g_data_0x88bf27 = 0;

label_0x47ee30: ;
    return r5;

label_0x47ee3c: ;
    return v0;
    goto label_0x47ee48;

label_0x47ee48: ;
    r12 = DY_SDK_CALL(objc_begin_catch);
    if (v1 != 2) goto label_0x47ee60;
    r13 = DY_SDK_CALL(objc_end_catch, r12);
    goto label_0x47ee2c;

label_0x47ee60: ;
    g_data_0x88bf27 = 0;
    r14 = DY_SDK_CALL(objc_exception_rethrow);
    r15 = DY_SDK_CALL(objc_end_catch, r14);
    r16 = __Unwind_Resume(r14);
    r17 = hook_or_fn_0x53d99c(r16);
    return (DYVal)DYVal();
}

// [0x47ee7c..0x47eea0]
DYVal hook_or_fn_0x47ee7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ed5c(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x47efa8..0x47f020]
DYVal hook_or_fn_0x47efa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x890c40)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x47f1cc(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x47efd4;
    r3 = hook_or_fn_0x47f1f4(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x47efe4;

label_0x47efd4: ;
    return hook_or_fn_0x47f2c4(arg0);

label_0x47efe4: ;
    r4 = [(id)arg0 contentView];
    r5 = [(id)r4 viewWithTag:0xe22ca];
    if (!r5) goto label_0x47f014;
    r6 = [(id)r5 setHidden:1];

label_0x47f014: ;
    return r5;
}

// [0x47f020..0x47f08c]
DYVal hook_or_fn_0x47f020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890c48)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x47f084;
    r3 = hook_or_fn_0x47f1cc(r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47f068;
    goto label_0x47f074;

label_0x47f068: ;
    r4 = hook_or_fn_0x47f1f4();
    if (!(r4 & 1)) goto label_0x47f084;
    r5 = hook_or_fn_0x47f2c4(arg0);
    return hook_or_fn_0x47f21c(arg0);

label_0x47f084: ;
    return v0;

label_0x47f074: ;
    return (DYVal)DYVal();
}

// [0x47f08c..0x47f0f4]
DYVal hook_or_fn_0x47f08c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = [(id)arg0 isHidden];
    return (g_data_0x890c50)(arg0, arg1, arg2, arg3);
    if (!(arg2 & 1)) goto label_0x47f0c8;

label_0x47f0c0: ;
    return v0;

label_0x47f0c8: ;
    r2 = hook_or_fn_0x47f1cc();
    if ((r2 & 1)) goto label_0x47f0d8;
    r3 = hook_or_fn_0x47f1f4(r2);
    if (!r3) goto label_0x47f0c0;

label_0x47f0d8: ;
    if (!r1) goto label_0x47f0e4;
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2a, 0, 1);
    r5 = hook_or_fn_0x47f2c4(arg0, 0x88bf2a, 0, 1);
    return hook_or_fn_0x47f21c(arg0, 0x88bf2a, 0, 1);

label_0x47f0e4: ;
    return (DYVal)DYVal();
}

// [0x47f0f4..0x47f138]
DYVal hook_or_fn_0x47f0f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890c58)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x47f1cc(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x47f120;
    r3 = hook_or_fn_0x47f1f4(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x47f130;

label_0x47f120: ;
    return hook_or_fn_0x47f21c(arg0);

label_0x47f130: ;
    return v0;
}

// [0x47f138..0x47f1cc]
DYVal hook_or_fn_0x47f138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = (g_data_0x890c60)(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf28, 0, 3);
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf29, 0, 3);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2a, 0, 1);
    r5 = [(id)arg0 contentView];
    r6 = [(id)r5 viewWithTag:0xe22ca];
    if (!r6) goto label_0x47f1a8;
    r7 = [(id)r6 setHidden:1];

label_0x47f1a8: ;
    r8 = hook_or_fn_0x47f1cc();
    if ((r8 & 1)) goto label_0x47f1b8;
    r9 = hook_or_fn_0x47f1f4(r8);
    if (!r9) goto label_0x47f1c0;

label_0x47f1b8: ;
    r10 = hook_or_fn_0x47f21c(arg0);

label_0x47f1c0: ;
    return r6;
}

// [0x47f1cc..0x47f1f4] // Keys: DYInsProfileCoverMetaMy
DYVal hook_or_fn_0x47f1cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47f1ec;
    return DKPrefBool(@"DYInsProfileCoverMetaMy", arg1, arg2, arg3);

label_0x47f1ec: ;
    return v0;
}

// [0x47f1f4..0x47f21c] // Keys: DYInsProfileCoverMetaOther
DYVal hook_or_fn_0x47f1f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47f214;
    return DKPrefBool(@"DYInsProfileCoverMetaOther", arg1, arg2, arg3);

label_0x47f214: ;
    return v0;
}

// [0x47f21c..0x47f278]
DYVal hook_or_fn_0x47f21c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    if (!arg0) goto label_0x47f26c;
    r1 = hook_or_fn_0x47f1cc(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x47f244;
    r2 = hook_or_fn_0x47f1f4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x47f26c;
    *(v29 - 0x18) = /* weak */ arg0;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x47f244: ;
label_0x47f26c: ;
    return (DYVal)DYVal();
}

// [0x47f278..0x47f2c4]
DYVal hook_or_fn_0x47f278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x47f2b8;
    r1 = [(id)*(arg0 + 0x20) window];
    if (!r1) goto label_0x47f2b8;
    r2 = [(id)*(arg0 + 0x20) isHidden];
    if ((r2 & 1)) goto label_0x47f2b8;
    r3 = hook_or_fn_0x47f2c4(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x47f2b8: ;
    return *(arg0 + 0x20);
}

// [0x47f2c4..0x480f80] // Keys: DYInsDYskinProfileGridGlass, DYInsDYskinProfileGridGlow | Refs: NSArray, NSCharacterSet, NSDate, NSHashTable
DYVal hook_or_fn_0x47f2c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322;
    DYVal local_0x120, local_0x14c, local_0x150, local_0x19c, local_0x1a0, local_0x1e0, local_0x260, local_0x2e0, local_0x360, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v10, v2, v3, v30, v8, w1;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x47f4bc;
    r1 = [(id)arg0 contentView];
    if (!r1) goto label_0x47f4bc;
    r2 = [(id)arg0 contentView];
    r3 = [(id)r2 viewWithTag:0xe22ca];
    r4 = hook_or_fn_0x47f1cc(r2, v30, 0xe22ca, arg3);
    r5 = hook_or_fn_0x47f1f4(r4, v30, 0xe22ca, arg3);
    if ((r4 & 1)) goto label_0x47f34c;
    if (!(r5 & 1)) goto label_0x47f4a8;
    r6 = [(id)arg0 class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6, v30, 0xe22ca, arg3);
    r8 = [(id)r7 containsString:@"Header"];
    if ((r8 & 1)) goto label_0x47f424;
    r9 = [(id)r7 containsString:@"Footer"];
    if ((r9 & 1)) goto label_0x47f424;
    r10 = [(id)r7 containsString:@"Empty"];
    if ((r10 & 1)) goto label_0x47f424;
    r11 = [(id)r7 containsString:@"Mix"];
    if ((r11 & 1)) goto label_0x47f424;
    r12 = [(id)r7 containsString:@"MonthCell"];
    if ((r12 & 1)) goto label_0x47f424;
    r13 = [(id)r7 containsString:@"SwitchLoading"];
    if ((r13 & 1)) goto label_0x47f424;
    r14 = [(id)r7 containsString:@"Separator"];
    if ((r14 & 1)) goto label_0x47f424;
    r15 = [(id)r7 containsString:@"Shortcut"];
    if ((r15 & 1)) goto label_0x47f424;
    r16 = [(id)r7 containsString:@"Guide"];
    if ((r16 & 1)) goto label_0x47f424;
    r17 = [(id)r7 containsString:@"TabContainer"];
    if ((r17 & 1)) goto label_0x47f424;
    r18 = [(id)r7 containsString:@"Filter"];
    if ((r18 & 1)) goto label_0x47f424;
    r19 = [(id)r7 containsString:@"Banner"];
    if (!(r19 & 1)) goto label_0x4809d0;

label_0x47f424: ;
    if (!((0 != 1) & 1)) goto label_0x47f4a8;
    if (!0) goto label_0x47f4a8;
    if (!((0 != 2) & 1)) goto label_0x47f4a8;
    r20 = [(id)arg0 contentView];
    r21 = [(id)r20 bounds];
    r22 = DY_SDK_CALL(CGRectGetWidth, r21);
    r23 = [(id)arg0 contentView];
    r24 = [(id)r23 bounds];
    r25 = DY_SDK_CALL(CGRectGetHeight, r24);
    if (d8 <= 60) goto label_0x47f4d4;

label_0x47f4a8: ;
    if (!r3) goto label_0x47f4b4;
    r26 = [(id)r3 setHidden:1];
    if ((*stack_chk_guard) != v8) goto label_0x480ecc;
    return arg0;

label_0x47f4d4: ;
    r27 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf28);
    r28 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf29);
    r29 = [(id)r27 length];
    if (r29) goto label_0x47f518;
    r30 = [(id)r29 length];
    if (!r30) goto label_0x47fdac;
    r31 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2a, 0, 1);
    r32 = [(id)r31 length];
    if (r32) goto label_0x47f530;
    r33 = [(id)r32 length];
    if (!r33) goto label_0x47fe00;
    if (r3) goto label_0x47f7ac;
    r34 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r35 = [(id)r34 setTag:0xe22ca];
    r36 = [(id)r34 setUserInteractionEnabled:0];
    r37 = [UIColor clearColor];
    r38 = [(id)r34 setBackgroundColor:r37];
    r39 = [(id)r34 setClipsToBounds:0];
    r40 = hook_or_fn_0x4818d4(@"mappin.and.ellipse", 0x88bf2a, 0, 1);
    r41 = [[UIImageView alloc] initWithImage:r40];
    r42 = [(id)r41 setTag:(0xe22ca + 2)];
    r43 = [UIColor colorWithWhite:(0xe22ca + 2) alpha:1];
    r44 = [(id)r41 setTintColor:r43];
    r45 = [(id)r41 setContentMode:1];
    r46 = hook_or_fn_0x481970(r41, 0x88bf2a, 1, 1);
    r47 = [(id)r34 addSubview:r41];
    r48 = [[UILabel alloc] initWithFrame:CGRectMake(1, d1, d2, d3)];
    r49 = [(id)r48 setTag:(0xe22ca + 3)];
    r50 = [UIFont systemFontOfSize:(0xe22ca + 3) weight:1];
    r51 = [(id)r48 setFont:r50];
    r52 = [UIColor colorWithWhite:r50 alpha:1];
    r53 = [(id)r48 setTextColor:r52];
    r54 = [(id)r48 setLineBreakMode:4];
    r55 = [(id)r48 setAdjustsFontSizeToFitWidth:1];
    r56 = [(id)r48 setMinimumScaleFactor:1];
    r57 = hook_or_fn_0x481970(r48, 0x88bf2a, 1, 1);
    r58 = [(id)r34 addSubview:r48];
    r59 = hook_or_fn_0x4818d4(@"clock", 0x88bf2a, r48, 1);
    r60 = [[UIImageView alloc] initWithImage:r59];
    r61 = [(id)r60 setTag:(0xe22ca + 4)];
    r62 = [UIColor colorWithWhite:(0xe22ca + 4) alpha:1];
    r63 = [(id)r60 setTintColor:r62];
    r64 = [(id)r60 setContentMode:1];
    r65 = hook_or_fn_0x481970(r60, 0x88bf2a, 1, 1);
    r66 = [(id)r34 addSubview:r60];
    r67 = [[UILabel alloc] initWithFrame:CGRectMake(1, d1, d2, d3)];
    r68 = [(id)r67 setTag:(0xe22ca + 5)];
    r69 = [UIFont monospacedDigitSystemFontOfSize:(0xe22ca + 5) weight:1];
    r70 = [(id)r67 setFont:r69];
    r71 = [UIColor colorWithWhite:r69 alpha:1];
    r72 = [(id)r67 setTextColor:r71];
    r73 = [(id)r67 setLineBreakMode:2];
    r74 = [(id)r67 setAdjustsFontSizeToFitWidth:1];
    r75 = [(id)r67 setMinimumScaleFactor:1];
    r76 = hook_or_fn_0x481970(r67, 0x88bf2a, 1, 1);
    r77 = [(id)r34 addSubview:r67];
    r78 = [(id)arg0 contentView];
    r79 = [(id)r78 addSubview:r34];

label_0x47f7ac: ;
    r80 = [(id)v0 setHidden:0];
    r81 = [(id)r80 length];
    r82 = [(id)r81 length];
    r83 = [NSMutableArray array];
    r84 = [(id)arg0 contentView];
    r85 = [(id)r84 subviews];
    r86 = [(id)r85 countByEnumeratingWithState:&local_0xe0 objects:&local_0x260 count:16];
    if (!r86) goto label_0x47f89c;

label_0x47f844: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x47f854;
    r87 = DY_SDK_CALL(objc_enumerationMutation, r85);

label_0x47f854: ;
    r88 = [v8[0] tag];
    if (r88 == 0xe22ca) goto label_0x47f884;
    r89 = [v8[0] isHidden];
    if ((r89 & 1)) goto label_0x47f884;
    r90 = [v8[0] alpha];
    if (d0 > d8) goto label_0x47f884;
    r91 = [(id)r83 addObject:v8[0]];
    if ((0 + 1) < r86) goto label_0x47f848;
    r92 = [(id)r85 countByEnumeratingWithState:&local_0xe0 objects:&local_0x260 count:16];
    if (r92) goto label_0x47f844;
    r93 = [(id)r83 count];
    if (0 >= r93) goto label_0x47fab8;
    if (0 >= 48) goto label_0x47fab8;
    r94 = [(id)r83 objectAtIndexedSubscript:0];
    r95 = [(id)r94 bounds];
    r96 = [(id)arg0 contentView];
    r97 = [(id)r94 convertRect:r96 toView:&local_0x260];
    r98 = [(id)r94 class];
    r99 = DY_SDK_CALL(NSStringFromClass, r98, r96, &local_0x260);
    r100 = [(id)r99 containsString:@"WaterFallBottom"];
    if ((r100 & 1)) goto label_0x47f980;
    r101 = [(id)r99 containsString:@"WaterfallBottom"];
    if ((r101 & 1)) goto label_0x47f980;
    r102 = [(id)r99 containsString:@"BottomContainer"];
    if (!r102) goto label_0x47fa4c;

label_0x47f980: ;
    if (d10 < 80) goto label_0x47f99c;
    r103 = [(id)r83 count];
    if (r103 hi 47) goto label_0x47fa3c;
    r104 = [(id)r94 subviews];
    r105 = [(id)r104 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (!r105) goto label_0x47fa38;

label_0x47f9d4: ;

label_0x47f9d8: ;
    if ((*v8) == (*0x4054000000000000)) goto label_0x47f9e8;
    r106 = DY_SDK_CALL(objc_enumerationMutation, r104);

label_0x47f9e8: ;
    r107 = [v8[0] tag];
    if (r107 == 0xe22ca) goto label_0x47fa20;
    r108 = [v8[0] isHidden];
    if ((r108 & 1)) goto label_0x47fa20;
    r109 = [v8[0] alpha];
    if (d0 > d9) goto label_0x47fa20;
    r110 = [(id)r83 addObject:v8[0]];
    r111 = [(id)r83 count];
    if (r111 hi 47) goto label_0x47fa38;
    if ((0 + 1) < r105) goto label_0x47f9d8;
    r112 = [(id)r104 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (r112) goto label_0x47f9d4;
    goto label_0x47f8dc;

label_0x47fa4c: ;
    r113 = [UIImageView class];
    r114 = DY_SDK_CALL(objc_opt_isKindOfClass, r94, r113);
    if ((r114 & 1)) goto label_0x47fa78;
    r115 = [(id)r99 containsString:@"BDImageView"];
    if (!r115) goto label_0x47f99c;
    r116 = DY_SDK_CALL(CGRectGetMaxY, r115, r113, @"BDImageView");
    if (d10 hi 12) goto label_0x47f99c;
    goto label_0x47f99c;

label_0x47fab8: ;
    r117 = NSUserDefaults.standardUserDefaults;
    if (!((d1 <= 160) & 1)) goto label_0x47fb2c;
    goto label_0x47fb70;

label_0x47fb2c: ;
    r118 = [(id)r117 boolForKey:@"DYInsDYskinProfileGridGlass"];
    if (!(r118 & 1)) goto label_0x47fb4c;
    goto label_0x47fb70;

label_0x47fb4c: ;
    r119 = [(id)r117 boolForKey:@"DYInsDYskinProfileGridGlow"];
    r120 = [(id)v0 setFrame:CGRectMake(0.0, 0.0, d2, (d8 - 0.0))];
    r121 = [(id)v0 viewWithTag:(0xe22ca + 2)];
    r122 = [(id)v0 viewWithTag:(0xe22ca + 3)];
    r123 = [(id)v0 viewWithTag:(0xe22ca + 4)];
    r124 = [(id)v0 viewWithTag:(0xe22ca + 5)];
    r125 = [(id)v0 bounds];
    r126 = DY_SDK_CALL(CGRectGetHeight, r125, (0xe22ca + 5));
    r127 = [(id)r121 setHidden:(0xe22ca + 5)];
    r128 = [(id)r122 setHidden:(0xe22ca + 5)];
    if (!(r81 != 0)) goto label_0x47fcec;
    r129 = [(id)r122 setText:(0xe22ca + 5)];
    r130 = [UIColor colorWithWhite:(0xe22ca + 5) alpha:v3];
    r131 = [(id)r122 setTextColor:r130];
    r132 = [(id)r121 setFrame:CGRectMake(1.25, (((d11 - d12) - 24) + 1.25), 12, 12)];
    r133 = [(id)r122 setFrame:CGRectMake(1.25, (((d11 - d12) - 24) + 1.25), 12, 14.5)];

label_0x47fcec: ;
    r134 = [(id)r123 setHidden:(r82 == 0)];
    r135 = [(id)r124 setHidden:(r82 == 0)];
    if (!(r82 != 0)) goto label_0x47fd64;
    r136 = [(id)r124 setText:(r82 == 0)];
    r137 = [UIColor colorWithWhite:(r82 == 0) alpha:v3];
    r138 = [(id)r124 setTextColor:r137];
    r139 = [(id)r123 setFrame:CGRectMake(1.25, (d11 + 1.25), 12, 12)];
    r140 = [(id)r124 setFrame:CGRectMake(1.25, (d11 + 1.25), 12, 14.5)];

label_0x47fd64: ;
    r141 = [(id)arg0 contentView];
    r142 = [(id)r141 bringSubviewToFront:v0];
    goto label_0x47f4b4;
    r143 = [NSHashTable weakObjectsHashTable];
    r144 = hook_or_fn_0x480f80(r3, 0, r143, &local_0x14c);
    if (!r144) goto label_0x47fe14;
    goto label_0x48054c;

label_0x47fe00: ;
    if (!r3) goto label_0x47fd9c;
    r145 = [(id)r3 setHidden:1];
    goto label_0x47fd9c;
    r146 = [(id)arg0 superview];

label_0x47fe30: ;
    if (!r146) goto label_0x47fe68;
    r147 = [UICollectionView class];
    r148 = DY_SDK_CALL(objc_opt_isKindOfClass, r146, r147);
    if ((r148 & 1)) goto label_0x47fe74;
    r149 = [(id)r146 superview];
    goto label_0x47fe30;

label_0x47fe68: ;
    goto label_0x48053c;
    r150 = [(id)r146 indexPathForCell:arg0];
    if (!r150) goto label_0x480014;
    r151 = [NSMutableArray array];
    r152 = [(id)r146 dataSource];
    if (((r152 == 0) & 1)) goto label_0x47feec;
    r153 = [(id)r146 dataSource];
    r154 = [(id)r151 addObject:r153];

label_0x47feec: ;
    r155 = [(id)r146 delegate];
    if (!r155) goto label_0x47ff58;
    r156 = [(id)r146 delegate];
    r157 = [(id)r146 dataSource];
    if (((r156 == r157) & 1)) goto label_0x47ff58;
    r158 = [(id)r146 delegate];
    r159 = [(id)r151 addObject:r158];

label_0x47ff58: ;
    r160 = [(id)r146 nextResponder];

label_0x47ff84: ;
    if (!r160) goto label_0x480020;
    if (0 hi 15) goto label_0x480020;
    r161 = [UIViewController class];
    r162 = DY_SDK_CALL(objc_opt_isKindOfClass, r160, r161);
    if (!(r162 & 1)) goto label_0x47fff4;
    r163 = [(id)r151 containsObject:r160];
    if ((r163 & 1)) goto label_0x47ffc4;
    r164 = [(id)r151 addObject:r160];

label_0x47ffc4: ;
    r165 = [(id)r160 class];
    r166 = DY_SDK_CALL(NSStringFromClass, r165);
    r167 = [(id)r166 containsString:@"AWEUserHomeViewController"];
    if ((r167 & 1)) goto label_0x48001c;
    r168 = [(id)r166 containsString:@"AWEUserDetailViewController"];
    if ((r168 & 1)) goto label_0x48001c;

label_0x47fff4: ;
    r169 = [(id)r160 nextResponder];
    goto label_0x47ff84;

label_0x480014: ;
    goto label_0x480534;
    r170 = [(id)r151 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x360 count:16];
    if (!r170) goto label_0x48051c;

label_0x480044: ;

label_0x480048: ;
    if ((*v8) == (*r170)) goto label_0x480060;
    r171 = DY_SDK_CALL(objc_enumerationMutation, r151);

label_0x480060: ;
    r172 = hook_or_fn_0x481360(v8[v10], @"sectionControllerArray");
    if (!r172) goto label_0x480098;
    goto label_0x480188;

label_0x480098: ;
    r173 = hook_or_fn_0x481360(v8[v10], @"sectionControllers");
    if (!r173) goto label_0x4800c4;
    goto label_0x480184;
    r174 = hook_or_fn_0x481360(v8[v10], @"viewModel");
    r175 = hook_or_fn_0x481360(r174, @"sectionControllerArray");
    if (!r175) goto label_0x480100;
    goto label_0x48017c;
    r176 = hook_or_fn_0x481360(v8[v10], @"viewModel");
    r177 = hook_or_fn_0x481360(r176, @"sectionViewModelsArray");
    if (!r177) goto label_0x48013c;
    goto label_0x480174;

label_0x48013c: ;
    r178 = hook_or_fn_0x481360(v8[v10], @"listAdapter");
    r179 = hook_or_fn_0x481360(r178, @"sectionControllers");
    r180 = [NSArray class];
    r181 = DY_SDK_CALL(objc_opt_isKindOfClass, r179, r180);
    if (!(r181 & 1)) goto label_0x48034c;
    r182 = [(id)r150 section];
    r183 = [(id)r179 count];
    if (r182 >= r183) goto label_0x48034c;
    r184 = [(id)r150 section];
    r185 = [(id)r179 objectAtIndexedSubscript:r184];
    r186 = hook_or_fn_0x481360(r185, @"modelsArray", r184);
    if (!r186) goto label_0x480204;
    goto label_0x480298;

label_0x480204: ;
    r187 = hook_or_fn_0x481360(r185, @"dataSource");
    if (!r187) goto label_0x480230;
    goto label_0x480294;

label_0x480230: ;
    r188 = hook_or_fn_0x481360(r185, @"items");
    if (!r188) goto label_0x48025c;
    goto label_0x480290;

label_0x48025c: ;
    r189 = hook_or_fn_0x481360(r185, @"viewModel");
    r190 = hook_or_fn_0x481360(r189, @"modelsArray");
    r191 = [NSArray class];
    r192 = DY_SDK_CALL(objc_opt_isKindOfClass, r190, r191);
    if (!(r192 & 1)) goto label_0x48033c;
    r193 = [(id)r150 item];
    r194 = [(id)r190 count];
    if (r193 >= r194) goto label_0x48033c;
    r195 = [(id)r150 item];
    r196 = [(id)r190 objectAtIndexedSubscript:r195];
    r197 = [NSHashTable weakObjectsHashTable];
    r198 = hook_or_fn_0x480f80(r196, 0, r197, &local_0x19c);
    if (!r198) goto label_0x48032c;
    goto label_0x480340;

label_0x48033c: ;
    if (!(1 & 1)) goto label_0x480524;

label_0x48034c: ;
    r199 = hook_or_fn_0x481360(v8[v10], @"dataController");
    if (!r199) goto label_0x480378;
    goto label_0x4803b4;
    r200 = hook_or_fn_0x481360(v8[v10], @"viewModel");
    r201 = hook_or_fn_0x481360(r200, @"dataController");
    r202 = [@[@"dataSource", @"postWorkList", @"awemeList", @"modelsArray", @"items", @"filteredDataSource"] countByEnumeratingWithState:&local_0x150 objects:&local_0x2e0 count:16];
    if (!r202) goto label_0x4804e4;

label_0x4803dc: ;

label_0x4803e0: ;
    if ((*v8) == (*v8)) goto label_0x4803f8;
    r203 = DY_SDK_CALL(objc_enumerationMutation, @[@"dataSource", @"postWorkList", @"awemeList", @"modelsArray", @"items", @"filteredDataSource"]);

label_0x4803f8: ;
    r204 = hook_or_fn_0x481360(((r201 == 0) ? v8[v10] : r201), v8[0]);
    r205 = [NSArray class];
    r206 = DY_SDK_CALL(objc_opt_isKindOfClass, r204, r205);
    if (!(r206 & 1)) goto label_0x4804c0;
    r207 = [(id)r150 item];
    r208 = [(id)r204 count];
    if (r207 >= r208) goto label_0x4804c0;
    r209 = [(id)r150 item];
    r210 = [(id)r204 objectAtIndexedSubscript:r209];
    r211 = [NSHashTable weakObjectsHashTable];
    r212 = hook_or_fn_0x480f80(r210, 0, r211, &local_0x19c);
    if (!r212) goto label_0x4804a0;

label_0x4804a0: ;
    if (!(r212 == 0)) goto label_0x4804e8;
    goto label_0x4804c4;
    if ((0 + 1) < r202) goto label_0x4803e0;
    r213 = [@[@"dataSource", @"postWorkList", @"awemeList", @"modelsArray", @"items", @"filteredDataSource"] countByEnumeratingWithState:&local_0x150 objects:&local_0x2e0 count:16];
    if (r213) goto label_0x4803dc;

label_0x4804e4: ;
    if (!1) goto label_0x480528;
    if ((v10 + 1) < r170) goto label_0x480048;
    r214 = [(id)r151 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x360 count:16];
    if (r214) goto label_0x480044;

label_0x48051c: ;
    goto label_0x480528;
    if (!0) goto label_0x4805ec;
    r215 = hook_or_fn_0x48141c(0);
    if (r215 < 0x3b9aca01) goto label_0x4805f8;
    r216 = [NSDate dateWithTimeIntervalSince1970:v2];
    if (g_data_0x890c90 != -1) goto label_0x480f50;

label_0x4805c0: ;
    r217 = [(id)g_data_0x890c88 stringFromDate:r216];
    goto label_0x4805fc;

label_0x4805ec: ;
    goto label_0x480a34;

label_0x4805f8: ;

label_0x4805fc: ;
    r218 = hook_or_fn_0x481360(0, @"poiInfo");
    r219 = hook_or_fn_0x481360(0, @"author");
    r220 = hook_or_fn_0x481588(0, @"cityCode");
    if (!r220) goto label_0x480660;
    goto label_0x4806ac;

label_0x480660: ;
    r221 = hook_or_fn_0x481588(0, @"city");
    if (!r221) goto label_0x48068c;
    goto label_0x4806a8;

label_0x48068c: ;
    r222 = hook_or_fn_0x481588(r218, @"cityCode");
    r223 = hook_or_fn_0x02b5ac(r222, @"cityCode");
    r224 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r225 = [((r223 == 0) ? @"" : r223) stringByTrimmingCharactersInSet:r224];
    r226 = [(id)r225 length];
    if (!r226) goto label_0x4807b8;
    r227 = [(id)r225 componentsSeparatedByString:@" "];
    r228 = [(id)r227 count];
    if (r228 < 2) goto label_0x4807c0;
    r229 = [(id)r227 objectAtIndexedSubscript:0];
    r230 = [(id)r227 objectAtIndexedSubscript:1];
    r231 = [(id)r230 length];
    if (!r231) goto label_0x4807a4;
    r232 = [(id)r230 isEqualToString:@"市辖区"];
    if ((r232 & 1)) goto label_0x4807a4;
    r233 = [(id)r230 isEqualToString:@"县"];
    if ((r233 & 1)) goto label_0x4807a4;
    r234 = hook_or_fn_0x4815f8(r229, @"cityCode", @"县");
    r235 = hook_or_fn_0x4815f8(r230, @"cityCode", @"县");
    r236 = [(id)r234 isEqualToString:r235];
    if (!r236) goto label_0x4809a8;
    goto label_0x4807c8;

label_0x4807b8: ;
    goto label_0x4807cc;
    r237 = hook_or_fn_0x481588(r218, @"city");
    r238 = hook_or_fn_0x481700(r237, @"city");
    r239 = hook_or_fn_0x481588(0, @"ipAttribution");
    r240 = hook_or_fn_0x481700(r239, @"ipAttribution");
    if (!r240) goto label_0x480840;
    goto label_0x4808b0;

label_0x480840: ;
    r241 = hook_or_fn_0x481588(0, @"ipLocation");
    r242 = hook_or_fn_0x481700(r241, @"ipLocation");
    if (!r242) goto label_0x48087c;
    goto label_0x4808a8;

label_0x48087c: ;
    r243 = hook_or_fn_0x481588(r219, @"ipLocation");
    r244 = hook_or_fn_0x481700(r243, @"ipLocation");
    r245 = hook_or_fn_0x481588(0, @"region");
    r246 = hook_or_fn_0x02b9b8(r245, @"region");
    r247 = [(id)r225 length];
    if (!r247) goto label_0x4808f8;
    goto label_0x480a10;
    r248 = [(id)r244 length];
    if (!r248) goto label_0x48093c;
    r249 = [(id)r238 length];
    if (!r249) goto label_0x48093c;
    r250 = hook_or_fn_0x4815f8(r244, @"region");
    r251 = hook_or_fn_0x4815f8(r238, @"region");
    r252 = [(id)r250 isEqualToString:r251];
    if (!(r252 & 1)) goto label_0x480964;
    r253 = [(id)r238 length];
    if (!r253) goto label_0x480950;
    goto label_0x480a10;
    r254 = [(id)r244 length];
    if (!r254) goto label_0x480994;
    goto label_0x480a10;

label_0x480964: ;
    r255 = [NSString stringWithFormat:@"%@ · %@"];
    goto label_0x480a10;
    r256 = [(id)r246 length];
    if (!r256) goto label_0x480a0c;
    goto label_0x480a10;

label_0x4809a8: ;
    r257 = [NSString stringWithFormat:@"%@ · %@"];
    goto label_0x4807ac;

label_0x4809d0: ;
    r258 = [(id)r251 containsString:@"Draft"];
    if ((r258 & 1)) goto label_0x480a00;
    r259 = [(id)r251 containsString:@"Recommend"];
    if ((r259 & 1)) goto label_0x480a00;
    r260 = [(id)r251 containsString:@"Story"];
    if (!(r260 & 1)) goto label_0x480b9c;

label_0x480a00: ;

label_0x480a04: ;
    goto label_0x47f428;

label_0x480a0c: ;
    r261 = [0 length];
    if (!r261) goto label_0x480a60;
    r262 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf28, 0, 3);
    r263 = [0 length];
    if (!r263) goto label_0x480a7c;
    r264 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf29, 0, 3);
    r265 = [0 length];
    if (r265) goto label_0x480a8c;
    r266 = [0 length];
    if (!r266) goto label_0x480a9c;
    goto label_0x47f520;

label_0x480a9c: ;
    r267 = [(id)arg0 window];
    if (!r267) goto label_0x480a8c;
    r268 = [(id)arg0 isHidden];
    if ((r268 & 1)) goto label_0x480a8c;
    r269 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf2a);
    r270 = [(id)r269 integerValue];
    if (r270 > 3) goto label_0x480a8c;
    r271 = [NSNumber numberWithInteger:(r270 + 1)];
    r272 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2a, r271, 1);
    *&local_0x360 = /* weak */ arg0;
    r273 = DY_SDK_CALL(dispatch_time, 0, arg0, r271, 1);
    r274 = DY_SDK_CALL(dispatch_after, r273, dispatch_main_q, &local_0x120, 1);
    goto label_0x480a8c;

label_0x480b9c: ;
    r275 = [(id)r251 containsString:@"AWEUserWorkCollectionView"];
    if ((r275 & 1)) goto label_0x480c2c;
    r276 = [(id)r251 containsString:@"AWEUserWorkCell"];
    if ((r276 & 1)) goto label_0x480c2c;
    r277 = [(id)r251 containsString:@"AWEPostWork"];
    if ((r277 & 1)) goto label_0x480c2c;
    r278 = [(id)r251 containsString:@"AWEProfilePostWork"];
    if ((r278 & 1)) goto label_0x480c2c;
    r279 = [(id)r251 containsString:@"AWEProfileWork"];
    if ((r279 & 1)) goto label_0x480c2c;
    r280 = [(id)r251 containsString:@"AWELikeWork"];
    if ((r280 & 1)) goto label_0x480c2c;
    r281 = [(id)r251 containsString:@"AWEFavoriteWork"];
    if ((r281 & 1)) goto label_0x480c2c;
    r282 = [(id)r251 containsString:@"AWEUserAweme"];
    if ((r282 & 1)) goto label_0x480c2c;
    r283 = [(id)r251 containsString:@"AWEProfileAweme"];
    if (!(r283 & 1)) goto label_0x480f68;

label_0x480c30: ;
    r284 = [(id)arg0 nextResponder];
    if (!r284) goto label_0x480ed8;

label_0x480c5c: ;
    if (0 hi 63) goto label_0x480ed8;
    r285 = [(id)r284 class];
    r286 = DY_SDK_CALL(NSStringFromClass, r285);
    r287 = [(id)r286 containsString:@"AWESearch"];
    if ((r287 & 1)) goto label_0x480eb8;
    r288 = [(id)r286 containsString:@"Cachalot"];
    if ((r288 & 1)) goto label_0x480eb8;
    r289 = [(id)r286 containsString:@"Message"];
    if ((r289 & 1)) goto label_0x480eb8;
    r290 = [(id)r286 containsString:@"Chat"];
    if ((r290 & 1)) goto label_0x480eb8;
    r291 = [(id)r286 containsString:@"AWEUserHomeViewController"];
    if ((r291 & 1)) goto label_0x480ec4;
    r292 = [(id)r286 containsString:@"AWEProfileHeaderMyProfile"];
    if ((r292 & 1)) goto label_0x480ec4;
    r293 = [(id)r286 containsString:@"AWEMyProfile"];
    if ((r293 & 1)) goto label_0x480ec4;
    r294 = [(id)r286 containsString:@"AWEUserDetailViewController"];
    if ((r294 & 1)) goto label_0x480ed0;
    if (0) goto label_0x480e74;
    r295 = [(id)r286 containsString:@"AWEPostWorkViewController"];
    if ((r295 & 1)) goto label_0x480d7c;
    r296 = [(id)r286 containsString:@"AWELikeWorkViewController"];
    if ((r296 & 1)) goto label_0x480d7c;
    r297 = [(id)r286 containsString:@"AWEUserWorkViewController"];
    if ((r297 & 1)) goto label_0x480d7c;
    r298 = [(id)r286 containsString:@"AWEProfileWorkViewController"];
    if ((r298 & 1)) goto label_0x480d7c;
    r299 = [(id)r286 containsString:@"AWEFavorite"];
    if (!r299) goto label_0x480e04;
    r300 = DY_SDK_CALL(NSSelectorFromString, @"isCurrentUser", @"AWEFavorite");
    r301 = DY_SDK_CALL(objc_opt_respondsToSelector, r284, r300, @"AWEFavorite");
    if (!(r301 & 1)) goto label_0x480e04;
    r302 = [@"isCurrentUser" length];
    if (!r302) goto label_0x480e6c;
    r303 = DY_SDK_CALL(NSSelectorFromString, @"isCurrentUser", r300, @"AWEFavorite");
    r304 = DY_SDK_CALL(objc_opt_respondsToSelector, r284, r303, @"AWEFavorite");
    if (!(r304 & 1)) goto label_0x480e6c;
    r305 = [(id)r284 methodSignatureForSelector:r303];
    if (!r305) goto label_0x480e0c;
    r306 = [(id)r305 numberOfArguments];
    if (r306 != 2) goto label_0x480e0c;
    r307 = [(id)r305 methodReturnType];
    if (!r307) goto label_0x480e0c;
    if (((*r307) - 0x42) < 2) goto label_0x480df4;
    if ((*r307) == 64) goto label_0x480e24;
    if ((*r307) != 0x63) goto label_0x480e68;
    r308 = objc_msgSend(r284, r303, r303);
    goto label_0x480e10;

label_0x480e04: ;
    goto label_0x480e74;

label_0x480e0c: ;
    if (!(0 & 1)) goto label_0x480e70;

label_0x480e1c: ;
    goto label_0x480e74;
    r309 = objc_msgSend(r284, 1, v2);
    r310 = DY_SDK_CALL(objc_opt_respondsToSelector, r309, @selector(boolValue));
    if (!(r310 & 1)) goto label_0x480e4c;
    r311 = [(id)r309 boolValue];
    if (!(r310 & 1)) goto label_0x480e6c;
    if ((r311 & 1)) goto label_0x480e1c;
    goto label_0x480e70;

label_0x480e70: ;
    r312 = [(id)r284 nextResponder];
    if (!r312) goto label_0x480ed8;
    goto label_0x480c5c;
    goto label_0x480ea4;
    goto label_0x480ea4;

label_0x480ea4: ;
    if (w1 != 1) goto label_0x480f7c;
    r313 = DY_SDK_CALL(objc_begin_catch);
    r314 = DY_SDK_CALL(objc_end_catch, r313);
    goto label_0x480e6c;

label_0x480ebc: ;
    goto label_0x480f48;

label_0x480ec4: ;
    goto label_0x480ed4;

label_0x480ecc: ;

label_0x480ed0: ;

label_0x480ed8: ;
    if (((2 == 0) & 1)) goto label_0x480f48;
    r315 = [(id)arg0 bounds];
    r316 = DY_SDK_CALL(CGRectGetWidth, r315);
    r317 = [(id)arg0 bounds];
    r318 = DY_SDK_CALL(CGRectGetHeight, r317);
    if (2 < 1) goto label_0x480ebc;
    if (d8 < 220) goto label_0x480ebc;
    r319 = [(id)r251 hasPrefix:@"AWE"];
    if (!(r319 & 1)) goto label_0x480ebc;
    goto label_0x480a04;

label_0x480f50: ;
    r320 = DY_SDK_CALL(dispatch_once, 0x890c90, __global_block_0x481a34);
    goto label_0x4805c0;

label_0x480f68: ;
    r321 = [(id)r251 containsString:@"WorkCollectionViewCell"];
    goto label_0x480c30;

label_0x480f7c: ;
    r322 = __Unwind_Resume();

label_0x47f34c: ;
label_0x47f428: ;
label_0x47f4b4: ;
label_0x47f4bc: ;
label_0x47f518: ;
label_0x47f520: ;
label_0x47f530: ;
label_0x47f848: ;
label_0x47f884: ;
label_0x47f89c: ;
label_0x47f8dc: ;
label_0x47f99c: ;
label_0x47fa20: ;
label_0x47fa38: ;
label_0x47fa3c: ;
label_0x47fa78: ;
label_0x47fb70: ;
label_0x47fd9c: ;
label_0x47fdac: ;
label_0x47fe14: ;
label_0x47fe74: ;
label_0x48001c: ;
label_0x480020: ;
label_0x4800c4: ;
label_0x480100: ;
label_0x480174: ;
label_0x48017c: ;
label_0x480184: ;
label_0x480188: ;
label_0x480290: ;
label_0x480294: ;
label_0x480298: ;
label_0x48032c: ;
label_0x480340: ;
label_0x480378: ;
label_0x4803b4: ;
label_0x4804c0: ;
label_0x4804c4: ;
label_0x4804e8: ;
label_0x480524: ;
label_0x480528: ;
label_0x480534: ;
label_0x48053c: ;
label_0x48054c: ;
label_0x4806a8: ;
label_0x4806ac: ;
label_0x4807a4: ;
label_0x4807ac: ;
label_0x4807c0: ;
label_0x4807c8: ;
label_0x4807cc: ;
label_0x4808a8: ;
label_0x4808b0: ;
label_0x4808f8: ;
label_0x48093c: ;
label_0x480950: ;
label_0x480994: ;
label_0x480a10: ;
label_0x480a34: ;
label_0x480a60: ;
label_0x480a7c: ;
label_0x480a8c: ;
label_0x480c2c: ;
label_0x480d7c: ;
label_0x480df4: ;
label_0x480e10: ;
label_0x480e24: ;
label_0x480e4c: ;
label_0x480e68: ;
label_0x480e6c: ;
label_0x480e74: ;
label_0x480eb8: ;
label_0x480ed4: ;
label_0x480f48: ;
    return (DYVal)DYVal();
}

// [0x480f80..0x481360]
DYVal hook_or_fn_0x480f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x10, local_0x50, local_0xc;
    DYVal stack_chk_guard, v8, w1;
    if (!arg0) goto label_0x480fdc;
    if ((*arg3) < 1) goto label_0x480fdc;
    r1 = hook_or_fn_0x481a70(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x480fd0;
    goto label_0x480fe0;

label_0x480fd0: ;
    r2 = [(id)arg2 containsObject:arg0];
    if (!(r2 & 1)) goto label_0x480ffc;

label_0x480fdc: ;
    if ((*stack_chk_guard) != v8) goto label_0x481358;
    return 0;

label_0x480ffc: ;
    r3 = [(id)arg2 addObject:arg0];
    *arg3 = ((*arg3) - 1);
    if (g_data_0x890c70 != -1) goto label_0x481340;
    r4 = [(id)g_data_0x890c68 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x4810e4;

label_0x481048: ;
    if ((*v8) == g_data_0x890000) goto label_0x481058;
    r5 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x890c68);
    r6 = hook_or_fn_0x481360(arg0, (*v8)[0]);
    if (!r6) goto label_0x4810b4;
    r7 = hook_or_fn_0x481a70(r6, (*v8)[0]);
    if (r7) goto label_0x4810d0;
    if (arg1 == 3) goto label_0x4810b4;
    r8 = hook_or_fn_0x481b2c(r6, (*v8)[0]);
    if ((r8 & 1)) goto label_0x4810b4;
    r9 = hook_or_fn_0x480f80(r6, (arg1 + 1), arg2, arg3);
    if (r9) goto label_0x4810d8;
    if ((0 + 1) < r4) goto label_0x48104c;
    r10 = [(id)g_data_0x890c68 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r10) goto label_0x481048;
    goto label_0x4810ec;
    goto label_0x480fe0;

label_0x4810e4: ;
    r11 = DY_SDK_CALL(object_getClass, arg0);

label_0x481100: ;
    if (!r11) goto label_0x480fe0;
    if (0 hi 1) goto label_0x480fe0;
    if ((*arg3) < 1) goto label_0x480fdc;
    r12 = DY_SDK_CALL(NSStringFromClass, r11);
    r13 = [(id)r12 hasPrefix:@"UI"];
    if ((r13 & 1)) goto label_0x481318;
    r14 = [(id)r12 hasPrefix:@"NS"];
    if ((r14 & 1)) goto label_0x481318;
    r15 = [(id)r12 hasPrefix:@"CA"];
    if ((r15 & 1)) goto label_0x481318;
    r16 = DY_SDK_CALL(class_copyIvarList, r11, &local_0xc, @"CA");
    if (!r16) goto label_0x4812fc;

label_0x481188: ;
    if (0 >= 0) goto label_0x4812f8;
    if ((*arg3) < 1) goto label_0x4812f8;
    r17 = DY_SDK_CALL(ivar_getTypeEncoding, r16[0]);
    if (!r17) goto label_0x4812d8;
    if ((*r17) != 64) goto label_0x4812d8;
    r18 = DY_SDK_CALL(ivar_getName, r16[0]);
    if (!r18) goto label_0x481278;
    r19 = DY_SDK_CALL(strstr, r18, "delegate");
    if (r19) goto label_0x4812d8;
    r20 = DY_SDK_CALL(strstr, r18, "Delegate");
    if (r20) goto label_0x4812d8;
    r21 = DY_SDK_CALL(strstr, r18, "superview");
    if (r21) goto label_0x4812d8;
    r22 = DY_SDK_CALL(strstr, r18, "window");
    if (r22) goto label_0x4812d8;
    r23 = DY_SDK_CALL(strstr, r18, "View");
    if (r23) goto label_0x4812d8;
    r24 = DY_SDK_CALL(strstr, r18, "Layer");
    if (r24) goto label_0x4812d8;
    r25 = DY_SDK_CALL(strstr, r18, "Label");
    if (r25) goto label_0x4812d8;
    r26 = DY_SDK_CALL(strstr, r18, "Button");
    if (r26) goto label_0x4812d8;
    r27 = DY_SDK_CALL(strstr, r18, "Image");
    if (r27) goto label_0x4812d8;

label_0x481278: ;
    r28 = DY_SDK_CALL(object_getIvar, arg0, r16[0]);
    if (!r28) goto label_0x4812d4;
    r29 = hook_or_fn_0x481a70(r28, r16[0]);
    if (r29) goto label_0x481320;
    if (arg1 hi 1) goto label_0x4812d4;
    r30 = hook_or_fn_0x481b2c(r28, r16[0]);
    if ((r30 & 1)) goto label_0x4812d4;
    r31 = hook_or_fn_0x480f80(r28, (arg1 + 1), arg2, arg3);
    if (r31) goto label_0x481338;

label_0x4812d8: ;
    goto label_0x481188;
    if (w1 != 1) goto label_0x48135c;
    r32 = DY_SDK_CALL(objc_begin_catch);
    r33 = DY_SDK_CALL(objc_end_catch, r32);
    goto label_0x4812d4;
    r34 = DY_SDK_CALL(free, r16);
    r35 = DY_SDK_CALL(class_getSuperclass, r11);
    goto label_0x481100;
    goto label_0x480fdc;
    r36 = DY_SDK_CALL(free, r16);
    goto label_0x480fe0;
    r37 = DY_SDK_CALL(free, r16);
    goto label_0x48132c;

label_0x481340: ;
    r38 = DY_SDK_CALL(dispatch_once, 0x890c70, __global_block_0x481c60);
    goto label_0x481020;

label_0x481358: ;

label_0x48135c: ;
    r39 = __Unwind_Resume();

label_0x480fe0: ;
label_0x481020: ;
label_0x48104c: ;
label_0x481058: ;
label_0x4810b4: ;
label_0x4810d0: ;
label_0x4810d8: ;
label_0x4810ec: ;
label_0x4812d4: ;
label_0x4812f8: ;
label_0x4812fc: ;
label_0x481318: ;
label_0x481320: ;
label_0x48132c: ;
label_0x481338: ;
    return (DYVal)DYVal();
}

// [0x481360..0x48141c]
DYVal hook_or_fn_0x481360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    if (!arg0) goto label_0x481400;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x481400;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x481400;
    r4 = [(id)arg0 methodSignatureForSelector:r2];
    if (!r4) goto label_0x4813e0;
    r5 = [(id)r4 numberOfArguments];
    if (r5 != 2) goto label_0x4813e0;
    r6 = [(id)r4 methodReturnType];
    if (!r6) goto label_0x4813e0;
    if ((*r6) != 64) goto label_0x4813e0;
    r7 = objc_msgSend(arg0, r2, r2);
    goto label_0x4813e4;

label_0x4813e0: ;
    goto label_0x481404;
    goto label_0x4813f0;

label_0x4813f0: ;
    if (w1 != 1) goto label_0x481418;
    r8 = DY_SDK_CALL(objc_begin_catch);
    r9 = DY_SDK_CALL(objc_end_catch, r8);

label_0x481400: ;
    return 0;

label_0x481418: ;
    r10 = __Unwind_Resume();

label_0x4813e4: ;
label_0x481404: ;
    return (DYVal)DYVal();
}

// [0x48141c..0x481588]
DYVal hook_or_fn_0x48141c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2, v9, w1;
    r1 = [@"createTime" length];
    if (!r1) goto label_0x481538;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"createTime", arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x481538;
    r4 = [(id)arg0 methodSignatureForSelector:r2];
    if (!r4) goto label_0x4814e8;
    r5 = [(id)r4 numberOfArguments];
    if (r5 != 2) goto label_0x4814e8;
    r6 = [(id)r4 methodReturnType];
    if (!r6) goto label_0x4814e8;
    if (((*r6) - 0x64) ls 8) goto label_0x4814f4;
    if ((*r6) == 0x71) goto label_0x48151c;
    if ((*r6) == 0x49) goto label_0x481528;
    if ((*r6) == 0x4c) goto label_0x48151c;
    if ((*r6) == 0x51) goto label_0x48151c;
    if ((*r6) != 64) goto label_0x481534;
    r7 = objc_msgSend(arg0, r2, r2);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, @selector(longLongValue), r2, arg3);
    if (!(r8 & 1)) goto label_0x48155c;
    r9 = [(id)r7 longLongValue];
    goto label_0x481560;

label_0x4814e8: ;
    goto label_0x48153c;

label_0x4814f4: ;
    return ((0x48150c + (0x5c23f0[v9] << 2)))();
    r10 = objc_msgSend(arg0, 0, v2);
    goto label_0x4814ec;
    r11 = objc_msgSend(arg0, 0, v2);
    goto label_0x4814ec;
    r12 = objc_msgSend(arg0, r11, v2);
    goto label_0x4814ec;

label_0x481538: ;
    return 0;
    r13 = objc_msgSend(arg0, 0, v2);
    goto label_0x4814ec;

label_0x48155c: ;
    goto label_0x4814ec;
    goto label_0x481570;
    goto label_0x481570;

label_0x481570: ;
    if (w1 != 1) goto label_0x481584;
    r14 = DY_SDK_CALL(objc_begin_catch);
    r15 = DY_SDK_CALL(objc_end_catch, r14);
    goto label_0x481538;

label_0x481584: ;
    r16 = __Unwind_Resume();

label_0x4814ec: ;
label_0x48151c: ;
label_0x481528: ;
label_0x481534: ;
label_0x48153c: ;
label_0x481560: ;
    return (DYVal)DYVal();
}

// [0x481588..0x4815f8] // Refs: NSString
DYVal hook_or_fn_0x481588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x481360(arg0, arg1, arg2, arg3);
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4815bc;
    goto label_0x4815e8;

label_0x4815bc: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(stringValue));
    if (!(r4 & 1)) goto label_0x4815e4;
    r5 = [(id)r1 stringValue];
    goto label_0x4815e8;

label_0x4815e4: ;
    return 0;

label_0x4815e8: ;
    return (DYVal)DYVal();
}

// [0x4815f8..0x481700] // Refs: NSCharacterSet
DYVal hook_or_fn_0x4815f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [((arg0 == 0) ? @"" : arg0) stringByTrimmingCharactersInSet:r1];
    r3 = [@[@"特别行政区", @"自治区", @"自治州", @"省", @"市"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4816b0;

label_0x481668: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x481678;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"特别行政区", @"自治区", @"自治州", @"省", @"市"]);
    r5 = [(id)r2 length];
    r6 = [(*v8)[0] length];
    if (r5 ls r6) goto label_0x48169c;
    r7 = [(id)r2 hasSuffix:(*v8)[0]];
    if ((r7 & 1)) goto label_0x4816bc;
    if ((0 + 1) < r3) goto label_0x48166c;
    r8 = [@[@"特别行政区", @"自治区", @"自治州", @"省", @"市"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x481668;
    goto label_0x4816e0;
    r9 = [(id)r2 length];
    r10 = [(*v8)[0] length];
    r11 = [(id)r2 substringToIndex:(r9 - r10)];
    if ((*stack_chk_guard) != (*v8)) goto label_0x4816fc;
    return r11;

label_0x4816fc: ;

label_0x48166c: ;
label_0x481678: ;
label_0x48169c: ;
label_0x4816b0: ;
label_0x4816bc: ;
label_0x4816e0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIFollowProgressOverlayView

@implementation DIFollowProgressOverlayView

// [0x47a5f0..0x47ade4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122;
    DYVal local_0x18;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x47adcc;
    r2 = [UIColor colorWithWhite:frame alpha:v3];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = UIScreen.mainScreen;
    r5 = [(id)r4 traitCollection];
    r6 = [(id)r5 userInterfaceStyle];
    r7 = [UIBlurEffect effectWithStyle:((r6 == 2) ? 16 : 11)];
    r8 = [[UIVisualEffectView alloc] initWithEffect:r7];
    r1->_bgBlur = r8;
    r9 = [(id)r1 bounds];
    r10 = [r1->_bgBlur setFrame:CGRectMake(0.0, 0.28, d2, d3)];
    r11 = [r1->_bgBlur setAutoresizingMask:18];
    r12 = [(id)r1 addSubview:r1->_bgBlur];
    r13 = [UIView new];
    r1->_cardView = r13;
    if (r6 != 2) goto label_0x47a72c;
    r14 = [UIColor colorWithRed:r1->_bgBlur green:v3 blue:v4 alpha:v5];
    goto label_0x47a744;

label_0x47a72c: ;
    r15 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r16 = [r1->_cardView setBackgroundColor:r15];
    r17 = [r1->_cardView layer];
    r18 = [(id)r17 setCornerRadius:26];
    r19 = [r1->_cardView layer];
    r20 = [(id)r19 setCornerCurve:(*kCACornerCurveContinuous)];
    r21 = [r1->_cardView layer];
    r22 = [(id)r21 setBorderWidth:0.5];
    if (r6 != 2) goto label_0x47a7d8;
    r23 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:v3];
    goto label_0x47a7fc;

label_0x47a7d8: ;
    r24 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r25 = [(id)r24 CGColor];
    r26 = [r1->_cardView layer];
    r27 = [(id)r26 setBorderColor:r25];
    r28 = [UIColor blackColor];
    r29 = [(id)r28 CGColor];
    r30 = [r1->_cardView layer];
    r31 = [(id)r30 setShadowColor:r29];
    r32 = [r1->_cardView layer];
    r33 = [(id)r32 setShadowOpacity:r29];
    r34 = [r1->_cardView layer];
    r35 = [(id)r34 setShadowRadius:r29];
    r36 = [r1->_cardView layer];
    r37 = [(id)r36 setShadowOffset:r29];
    r38 = [(id)r1 addSubview:r1->_cardView];
    r39 = [UIView new];
    r1->_pulseRing = r39;
    r40 = [UIColor clearColor];
    r41 = [r1->_pulseRing setBackgroundColor:r40];
    r42 = [r1->_pulseRing layer];
    r43 = [(id)r42 setBorderWidth:1.6];
    r44 = [UIColor colorWithRed:r40 green:v3 blue:v4 alpha:v5];
    r45 = [(id)r44 CGColor];
    r46 = [r1->_pulseRing layer];
    r47 = [(id)r46 setBorderColor:r45];
    r48 = [r1->_pulseRing layer];
    r49 = [(id)r48 setCornerRadius:38];
    r50 = [r1->_cardView addSubview:r1->_pulseRing];
    r51 = [UIImageView new];
    r1->_avatarView = r51;
    r52 = [UIColor colorWithWhite:r1->_pulseRing alpha:v3];
    r53 = [r1->_avatarView setBackgroundColor:r52];
    r54 = [r1->_avatarView setContentMode:2];
    r55 = [r1->_avatarView setClipsToBounds:1];
    r56 = [r1->_avatarView layer];
    r57 = [(id)r56 setCornerRadius:27];
    r58 = [r1->_cardView addSubview:r1->_avatarView];
    r59 = [(id)r1 loadCurrentUserAvatar];
    r60 = [UIView new];
    r1->_ringHost = r60;
    r61 = [UIColor clearColor];
    r62 = [r1->_ringHost setBackgroundColor:r61];
    r63 = [r1->_cardView addSubview:r1->_ringHost];
    r64 = CAGradientLayer.layer;
    r1->_ringGrad = r64;
    r65 = [r1->_ringGrad setStartPoint:r1->_ringHost];
    r66 = [r1->_ringGrad setEndPoint:r1->_ringHost];
    r67 = [UIColor colorWithRed:r1->_ringHost green:v3 blue:v4 alpha:v5];
    r68 = [(id)r67 CGColor];
    r69 = [UIColor colorWithRed:r1->_ringHost green:v3 blue:v4 alpha:v5];
    r70 = [(id)r69 CGColor];
    r71 = [UIColor colorWithRed:r1->_ringHost green:v3 blue:v4 alpha:v5];
    r72 = [(id)r71 CGColor];
    r73 = [UIColor colorWithRed:r1->_ringHost green:v3 blue:v4 alpha:v5];
    r74 = [(id)r73 CGColor];
    r75 = [NSArray arrayWithObjects:&local_0x18 count:4];
    r76 = [r1->_ringGrad setColors:r75];
    r77 = [r1->_ringGrad setLocations:@[@(0.14), @(0.38), @(0.62), @(0.86)]];
    r78 = CAShapeLayer.layer;
    r1->_ringArc = r78;
    r79 = [UIColor clearColor];
    r80 = [(id)r79 CGColor];
    r81 = [r1->_ringArc setFillColor:r80];
    r82 = [UIColor whiteColor];
    r83 = [(id)r82 CGColor];
    r84 = [r1->_ringArc setStrokeColor:r83];
    r85 = [r1->_ringArc setLineWidth:r83];
    r86 = [r1->_ringArc setLineCap:(*kCALineCapRound)];
    r87 = [r1->_ringArc setStrokeStart:(*kCALineCapRound)];
    r88 = [r1->_ringArc setStrokeEnd:(*kCALineCapRound)];
    r89 = [r1->_ringGrad setMask:r1->_ringArc];
    r90 = [r1->_ringHost layer];
    r91 = [(id)r90 addSublayer:r1->_ringGrad];
    r92 = CAShapeLayer.layer;
    r1->_checkLayer = r92;
    r93 = [UIColor clearColor];
    r94 = [(id)r93 CGColor];
    r95 = [r1->_checkLayer setFillColor:r94];
    if (r6 != 2) goto label_0x47ac3c;
    r96 = [UIColor whiteColor];
    goto label_0x47ac54;

label_0x47ac3c: ;
    r97 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r98 = [(id)r97 CGColor];
    r99 = [r1->_checkLayer setStrokeColor:r98];
    r100 = [r1->_checkLayer setLineWidth:r98];
    r101 = [r1->_checkLayer setLineCap:(*kCALineCapRound)];
    r102 = [r1->_checkLayer setLineJoin:(*kCALineJoinRound)];
    r103 = [r1->_checkLayer setStrokeEnd:(*kCALineJoinRound)];
    r104 = [r1->_cardView layer];
    r105 = [(id)r104 addSublayer:r1->_checkLayer];
    r106 = [UILabel new];
    r1->_titleLabel = r106;
    r107 = [UIFont systemFontOfSize:r1->_checkLayer weight:v3];
    r108 = [r1->_titleLabel setFont:r107];
    if (r6 != 2) goto label_0x47ad0c;
    r109 = [UIColor whiteColor];
    goto label_0x47ad24;

label_0x47ad0c: ;
    r110 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r111 = [r1->_titleLabel setTextColor:r110];
    r112 = [r1->_titleLabel setTextAlignment:1];
    r113 = [r1->_cardView addSubview:r1->_titleLabel];
    r114 = [UILabel new];
    r1->_subLabel = r114;
    r115 = [UIFont systemFontOfSize:r1->_titleLabel weight:v3];
    r116 = [r1->_subLabel setFont:r115];
    if (r6 != 2) goto label_0x47ad94;
    r117 = [UIColor colorWithWhite:r115 alpha:v3];
    goto label_0x47adb4;

label_0x47ad94: ;
    r118 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r119 = [r1->_subLabel setTextColor:r118];
    r120 = [r1->_subLabel setTextAlignment:1];
    r121 = [r1->_subLabel setNumberOfLines:2];
    r122 = [r1->_cardView addSubview:r1->_subLabel];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x47ade0;
    return r1;

label_0x47ade0: ;

label_0x47a744: ;
label_0x47a7fc: ;
label_0x47ac54: ;
label_0x47ad24: ;
label_0x47adb4: ;
label_0x47adcc: ;
    return (id)DYVal();
}

// [0x47ade4..0x47b0d0]
- (void)loadCurrentUserAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x18, local_0x40, local_0x80;
    DYVal stack_chk_guard, v2, v30, v8, w1;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"sharedService", v30);
    r2 = DY_SDK_CALL(NSSelectorFromString, @"currentLoginUser", v30);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserService")) goto label_0x47af7c;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r1);
    if (!(r3 & 1)) goto label_0x47af7c;
    r4 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r1, v2);
    if (!r4) goto label_0x47af78;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r2);
    if (!(r5 & 1)) goto label_0x47af78;
    r6 = objc_msgSend(r4, r2, v2);
    if (!r6) goto label_0x47b030;
    r7 = [@[@"avatarThumb", @"avatarMedium", @"avatarLarger"] countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r7) goto label_0x47af70;

label_0x47aea8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x47aeb8;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarThumb", @"avatarMedium", @"avatarLarger"]);

label_0x47aeb8: ;
    r9 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, r9);
    if (!(r10 & 1)) goto label_0x47af58;
    r11 = objc_msgSend(r6, r9, v2);
    if (!r11) goto label_0x47af54;
    r12 = DY_SDK_CALL(NSSelectorFromString, @"originURLList", r9);
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, r11, r12);
    if (!(r13 & 1)) goto label_0x47af54;
    r14 = objc_msgSend(r11, r12, v2);
    r15 = [NSArray class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x47af50;
    r17 = [(id)r14 firstObject];
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18);
    if ((r19 & 1)) goto label_0x47b03c;
    if ((0 + 1) < r7) goto label_0x47aeac;
    r20 = [@[@"avatarThumb", @"avatarMedium", @"avatarLarger"] countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r20) goto label_0x47aea8;

label_0x47af70: ;
    goto label_0x47b058;

label_0x47af7c: ;
    r21 = [0 length];
    if (!r21) goto label_0x47b01c;
    r22 = [NSURL URLWithString:0];
    if (!r22) goto label_0x47b018;
    *&local_0x80 = /* weak */ self;
    r23 = [NSURLSession sharedSession];
    r24 = [(id)r23 dataTaskWithURL:r22 completionHandler:&local_0x18];
    r25 = [(id)r24 resume];
    if ((*stack_chk_guard) != &hook_or_fn_0x47c3a0) goto label_0x47b068;
    return;

label_0x47b030: ;
    goto label_0x47b058;

label_0x47b03c: ;
    r26 = [(id)r14 firstObject];
    if (0) goto label_0x47af7c;
    goto label_0x47af80;

label_0x47b068: ;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    goto label_0x47b090;
    goto label_0x47b0bc;
    goto label_0x47b0b8;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    goto label_0x47b0bc;
    r27 = __Unwind_Resume(&local_0x80);
    if (w1 != 1) goto label_0x47b0b8;
    r28 = DY_SDK_CALL(objc_begin_catch, r27);
    r29 = DY_SDK_CALL(objc_end_catch, r28);
    goto label_0x47af7c;

label_0x47aeac: ;
label_0x47af50: ;
label_0x47af54: ;
label_0x47af58: ;
label_0x47af78: ;
label_0x47af80: ;
label_0x47b018: ;
label_0x47b01c: ;
label_0x47b058: ;
label_0x47b090: ;
label_0x47b0b8: ;
label_0x47b0bc: ;
    return;
}

// [0x47b0d0..0x47b3d0]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v2;
    double d0 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self cardView];
    r7 = [(id)r6 setFrame:CGRectMake((d0 + -228), -228, 266, 228)];
    r8 = [self ringHost];
    r9 = [(id)r8 setFrame:CGRectMake(99, 36, 68, 228)];
    r10 = [self avatarView];
    r11 = [(id)r10 setFrame:CGRectMake(106, 43, 54, 228)];
    r12 = [self avatarView];
    r13 = [(id)r12 layer];
    r14 = [(id)r13 setCornerRadius:27];
    r15 = [self pulseRing];
    r16 = [(id)r15 setFrame:CGRectMake(95, 32, 76, 228)];
    r17 = [self ringHost];
    r18 = [(id)r17 bounds];
    r19 = [self ringGrad];
    r20 = [(id)r19 setFrame:CGRectMake(95, 32, 76, 228)];
    r21 = [self ringHost];
    r22 = [(id)r21 bounds];
    r23 = [self ringArc];
    r24 = [(id)r23 setFrame:CGRectMake(95, 32, 76, 228)];
    r25 = [self ringHost];
    r26 = [(id)r25 bounds];
    r27 = DY_SDK_CALL(CGRectInset, r26, @selector(layoutSubviews));
    r28 = [UIBezierPath bezierPathWithOvalInRect:v2];
    r29 = [(id)r28 CGPath];
    r30 = [self ringArc];
    r31 = [(id)r30 setPath:r29];
    r32 = [UIBezierPath bezierPath];
    r33 = [(id)r32 moveToPoint:r29];
    r34 = [(id)r32 addLineToPoint:r29];
    r35 = [(id)r32 addLineToPoint:r29];
    r36 = [(id)r32 CGPath];
    r37 = [self checkLayer];
    r38 = [(id)r37 setPath:r36];
    r39 = [self titleLabel];
    r40 = [(id)r39 setFrame:CGRectMake(18, 128, 230, 24)];
    r41 = [self titleLabel];
    r42 = [(id)r41 frame];
    r43 = DY_SDK_CALL(CGRectGetMaxY, r42, @selector(layoutSubviews), r36);
    r44 = [self subLabel];
    r45 = [(id)r44 setFrame:CGRectMake(20, 8, 226, 40)];
    return;
}

// [0x47b3d0..0x47b664]
- (void)showInWindow:(id)showInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard, v29, v30, v5, v6, v7;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!showInWindow) goto label_0x47b650;
    r1 = showInWindow.bounds;
    r2 = [self setFrame:CGRectMake(showInWindow, d1, d2, d3)];
    r3 = [self setNeedsLayout];
    r4 = [self layoutIfNeeded];
    r5 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r6 = [(id)r5 setFromValue:@(0.0)];
    r7 = [(id)r5 setToValue:@(6.283185307179586)];
    r8 = [(id)r5 setDuration:@(6.283185307179586)];
    r9 = [(id)r5 setRepeatCount:@(6.283185307179586)];
    r10 = [(id)r5 setRemovedOnCompletion:0];
    r11 = [self ringHost];
    r12 = [(id)r11 layer];
    r13 = [(id)r12 addAnimation:r5 forKey:@"di_auth_spin"];
    r14 = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    r15 = [(id)r14 setFromValue:@(0.96)];
    r16 = [(id)r14 setToValue:@(1.26)];
    r17 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r18 = [(id)r17 setFromValue:@(0.65)];
    r19 = [(id)r17 setToValue:@(0.0)];
    r20 = [CAAnimationGroup animation];
    r21 = [NSArray arrayWithObjects:(v29 - 0x78) count:2];
    r22 = [(id)r20 setAnimations:r21];
    r23 = [(id)r20 setDuration:r21];
    r24 = [(id)r20 setRepeatCount:r21];
    r25 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseOut)];
    r26 = [(id)r20 setTimingFunction:r25];
    r27 = [(id)r20 setRemovedOnCompletion:0];
    r28 = [self pulseRing];
    r29 = [(id)r28 layer];
    r30 = [(id)r29 addAnimation:r20 forKey:@"di_auth_pulse"];
    r31 = [self setAlpha:0.0];
    r32 = DY_SDK_CALL(CGAffineTransformMakeScale, r31, v30, r20, @"di_auth_pulse");
    r33 = [self cardView];
    r34 = [(id)r33 setTransform:&local_0x30];
    r35 = [showInWindow addSubview:self];
    r36 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x47b660;
    return;

label_0x47b660: ;

label_0x47b650: ;
    return;
}

// [0x47b664..0x47b6ec]
- (void)setStageText:(id)stageText sub:(id)sub {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v6;
    r1 = [self cardView];
    r2 = [UIView transitionWithView:r1 duration:0x500000 options:&local_0x8 animations:0 completion:v6];
    return;
}

// [0x47b6ec..0x47bcbc]
- (void)playSuccessWithTitle:(id)title sub:(id)sub completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x110, local_0x138, local_0x58, local_0x88, local_0xb0;
    DYVal stack_chk_guard, v2, v29, v5, v6, v7;
    double d2 = 0.0, d3 = 0.0;
    r1 = [UINotificationFeedbackGenerator new];
    r2 = [(id)r1 notificationOccurred:0];
    r3 = [self ringHost];
    r4 = [(id)r3 layer];
    r5 = [(id)r4 removeAnimationForKey:@"di_auth_spin"];
    r6 = [self pulseRing];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 removeAnimationForKey:@"di_auth_pulse"];
    r9 = [self pulseRing];
    r10 = [(id)r9 setHidden:1];
    r11 = [UIView animateWithDuration:(v29 - 0xf0) animations:sub];
    r12 = [CABasicAnimation animationWithKeyPath:@"strokeEnd"];
    r13 = [(id)r12 setFromValue:@(0.76)];
    r14 = [(id)r12 setToValue:@(1.0)];
    r15 = [(id)r12 setDuration:@(1.0)];
    r16 = [self ringArc];
    r17 = [(id)r16 setStrokeEnd:@(1.0)];
    r18 = [self ringArc];
    r19 = [(id)r18 addAnimation:r12 forKey:@"close"];
    r20 = [CABasicAnimation animationWithKeyPath:@"strokeEnd"];
    r21 = [(id)r20 setFromValue:@(0.0)];
    r22 = [(id)r20 setToValue:@(1.0)];
    r23 = [(id)r20 setDuration:@(1.0)];
    r24 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseOut)];
    r25 = [(id)r20 setTimingFunction:r24];
    r26 = [self checkLayer];
    r27 = [(id)r26 setStrokeEnd:r24];
    r28 = [self checkLayer];
    r29 = [(id)r28 addAnimation:r20 forKey:@"check"];
    r30 = [self ringHost];
    r31 = [(id)r30 center];
    r32 = [UIColor colorWithRed:r20 green:@"check" blue:completion alpha:v5];
    r33 = [UIColor colorWithRed:r20 green:@"check" blue:completion alpha:v5];
    r34 = [UIColor colorWithRed:r20 green:@"check" blue:completion alpha:v5];
    r35 = [UIColor colorWithRed:r20 green:@"check" blue:completion alpha:v5];
    r36 = [NSArray arrayWithObjects:(v29 - 0xc8) count:4];

label_0x47ba5c: ;
    if (0 == 14) goto label_0x47bb8c;
    r37 = [UIView new];
    r38 = [(id)r37 setFrame:CGRectMake(4, 6, d2, d3)];
    r39 = [(id)r37 layer];
    r40 = [(id)r39 setCornerRadius:4];
    r41 = [(id)r36 count];
    r42 = [(id)r36 objectAtIndexedSubscript:v2];
    r43 = [(id)r37 setBackgroundColor:r42];
    r44 = [self cardView];
    r45 = [(id)r44 addSubview:r37];
    r46 = [UIView animateWithDuration:0x20000 delay:&local_0x138 options:&local_0x110 animations:v5 completion:v6];
    goto label_0x47ba5c;

label_0x47bb8c: ;
    r47 = [self setStageText:&hook_or_fn_0x47c2b0 sub:(0 + 1)];
    r48 = DY_SDK_CALL(CGAffineTransformMakeScale, r47, &hook_or_fn_0x47c2b0, (0 + 1));
    r49 = [self ringHost];
    r50 = [(id)r49 setTransform:&local_0xb0];
    r51 = [UIView animateWithDuration:0 delay:&local_0x88 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    *&local_0xb0 = /* weak */ self;
    r52 = DY_SDK_CALL(dispatch_time, 0, 0x566d3e80, 0, &local_0x88);
    r53 = DY_SDK_CALL(dispatch_after, r52, dispatch_main_q, &local_0x58, &local_0x88);
    if ((*stack_chk_guard) != &hook_or_fn_0x47c1a8) goto label_0x47bcb8;
    return;

label_0x47bcb8: ;
    return;
}

// [0x47bcbc..0x47bdd0]
- (void)playFailureWithTitle:(id)title sub:(id)sub completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x38, local_0x8;
    r1 = [UINotificationFeedbackGenerator new];
    r2 = [(id)r1 notificationOccurred:2];
    r3 = [self ringHost];
    r4 = [(id)r3 layer];
    r5 = [(id)r4 removeAnimationForKey:@"di_auth_spin"];
    r6 = [self pulseRing];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 removeAnimationForKey:@"di_auth_pulse"];
    r9 = [self pulseRing];
    r10 = [(id)r9 setHidden:1];
    r11 = [self setStageText:title sub:sub];
    *&local_0x38 = /* weak */ self;
    r12 = DY_SDK_CALL(dispatch_time, 0, 0x5f5e1000, title, sub);
    r13 = DY_SDK_CALL(dispatch_after, r12, dispatch_main_q, &local_0x8, sub);
    return;
}

// [0x47bdd0..0x47bddc]
- (id)bgBlur {
    return self->_bgBlur;
}

// [0x47bddc..0x47be08]
- (void)setBgBlur:(id)bgBlur {
    self->_bgBlur = bgBlur;
    return;
}

// [0x47be08..0x47be14]
- (id)cardView {
    return self->_cardView;
}

// [0x47be14..0x47be40]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x47be40..0x47be4c]
- (id)ringHost {
    return self->_ringHost;
}

// [0x47be4c..0x47be78]
- (void)setRingHost:(id)ringHost {
    self->_ringHost = ringHost;
    return;
}

// [0x47be78..0x47be84]
- (id)ringGrad {
    return self->_ringGrad;
}

// [0x47be84..0x47beb0]
- (void)setRingGrad:(id)ringGrad {
    self->_ringGrad = ringGrad;
    return;
}

// [0x47beb0..0x47bebc]
- (id)ringArc {
    return self->_ringArc;
}

// [0x47bebc..0x47bee8]
- (void)setRingArc:(id)ringArc {
    self->_ringArc = ringArc;
    return;
}

// [0x47bee8..0x47bef4]
- (id)pulseRing {
    return self->_pulseRing;
}

// [0x47bef4..0x47bf20]
- (void)setPulseRing:(id)pulseRing {
    self->_pulseRing = pulseRing;
    return;
}

// [0x47bf20..0x47bf2c]
- (id)avatarView {
    return self->_avatarView;
}

// [0x47bf2c..0x47bf58]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x47bf58..0x47bf64]
- (id)checkLayer {
    return self->_checkLayer;
}

// [0x47bf64..0x47bf90]
- (void)setCheckLayer:(id)checkLayer {
    self->_checkLayer = checkLayer;
    return;
}

// [0x47bf90..0x47bf9c]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x47bf9c..0x47bfc8]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x47bfc8..0x47bfd4]
- (id)subLabel {
    return self->_subLabel;
}

// [0x47bfd4..0x47c000]
- (void)setSubLabel:(id)subLabel {
    self->_subLabel = subLabel;
    return;
}

// [0x47c000..0x47c04c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
