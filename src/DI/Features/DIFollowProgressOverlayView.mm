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
    r1 = DYMsg(g_data_0x8908b0, @selector(invalidate));
    g_data_0x8908b0 = 0;

label_0x477b2c: ;
    if (!g_data_0x8908a8) goto label_0x477b44;
    return DYMsg(g_data_0x8908a8, @selector(setHidden:), 1);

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
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x477f04;
    r2 = DYMsg(arg0, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, v30, arg2, arg3);
    r4 = DYMsg(@[@"Cell", @"Item", @"Aisle", @"Context", @"Config", @"Controller", @"View", @"Factory"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xf0), 16);
    if (!r4) goto label_0x477c24;

label_0x477be0: ;

label_0x477be4: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x477bf4;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"Cell", @"Item", @"Aisle", @"Context", @"Config", @"Controller", @"View", @"Factory"]);

label_0x477bf4: ;
    r6 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(rangeOfString:options:), v8[0], 1);
    if (r6 != 9223372036854775807) goto label_0x477f00;
    if ((0 + 1) < r4) goto label_0x477be4;
    r7 = DYMsg(@[@"Cell", @"Item", @"Aisle", @"Context", @"Config", @"Controller", @"View", @"Factory"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xf0), 16);
    if (r7) goto label_0x477be0;

label_0x477c24: ;
    r8 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(rangeOfString:options:), @"LiveRoom", 1);
    if (r8 != 9223372036854775807) goto label_0x477cac;
    r9 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(rangeOfString:options:), @"RoomModel", 1);
    if (r9 != 9223372036854775807) goto label_0x477cac;
    r10 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(rangeOfString:options:), @"WebcastRoom", 1);
    if (r10 != 9223372036854775807) goto label_0x477cac;
    r11 = hook_or_fn_0x47810c(arg0, @"roomID", @"WebcastRoom", 1);
    if (r11) goto label_0x477ca8;
    r12 = hook_or_fn_0x47810c(arg0, @"roomIDStr", @"WebcastRoom", 1);
    if (!r12) goto label_0x477f64;

label_0x477ca8: ;

label_0x477cb4: ;
    r13 = hook_or_fn_0x47810c(arg0, @"rawRoom");
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2f0, 2);
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x300, 16);
    if (!r15) goto label_0x477de0;

label_0x477d20: ;

label_0x477d24: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x477d34;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x477d34: ;
    r17 = DYMsg(@[@"startTime", @"createTime", @"liveStartTime", @"start_time", @"create_time"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x270, 16);
    if (!r17) goto label_0x477db8;

label_0x477d58: ;

label_0x477d5c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x477d6c;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"startTime", @"createTime", @"liveStartTime", @"start_time", @"create_time"]);

label_0x477d6c: ;
    r19 = hook_or_fn_0x47810c(v8[0], v8[0]);
    r20 = hook_or_fn_0x478168(r19, v8[0]);
    r21 = hook_or_fn_0x4781ec(r20, v8[0]);
    if (d8 > 0.0) goto label_0x477f54;
    if ((0 + 1) < r17) goto label_0x477d5c;
    r22 = DYMsg(@[@"startTime", @"createTime", @"liveStartTime", @"start_time", @"create_time"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x270, 16);
    if (r22) goto label_0x477d58;
    if ((0 + 1) < r15) goto label_0x477d24;
    r23 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x300, 16);
    if (r23) goto label_0x477d20;
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1e0, 2);
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1f0, 16);
    if (!r25) goto label_0x477f58;

label_0x477e38: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x477e48;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x477e48: ;
    r27 = DYMsg(@[@"liveDuration", @"liveTime", @"duration", @"totalDuration"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x160, 16);
    if (!r27) goto label_0x477ed0;

label_0x477e70: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x477e80;
    r28 = DYCallSDK(objc_enumerationMutation, @[@"liveDuration", @"liveTime", @"duration", @"totalDuration"]);

label_0x477e80: ;
    r29 = hook_or_fn_0x47810c(v8[0], v8[0]);
    r30 = hook_or_fn_0x478168(r29, v8[0]);
    if ((r30 + 0x-1e13380) >= (0x-1e13380 + 1)) goto label_0x477f34;
    if ((0 + 1) < r27) goto label_0x477e74;
    r31 = DYMsg(@[@"liveDuration", @"liveTime", @"duration", @"totalDuration"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x160, 16);
    if (r31) goto label_0x477e70;

label_0x477ed0: ;
    if ((v8[0] + 1) < v8) goto label_0x477e3c;
    r32 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1f0, 16);
    if (r32) goto label_0x477e38;
    goto label_0x477f58;

label_0x477f08: ;
    if (stack_chk_guard != v8) goto label_0x477f90;
    return v30;
    r33 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r34 = DYMsg(r33, @selector(timeIntervalSince1970));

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
    r1 = DYMsg(arg0, @selector(length));
    if (d8 == 1e+09) goto label_0x478014;
    if (g_data_0x890898) goto label_0x477ff0;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x890898 = r2;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 1e+09);
    r4 = DYMsg(g_data_0x890898, @selector(setObject:forKeyedSubscript:), r3, arg0);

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
    if (d8 <= 1e+09) goto label_0x4780d0;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
    if (v21 <= (0x15180 - 1)) goto label_0x4780d8;
    goto label_0x4780ec;

label_0x4780d0: ;
    goto label_0x4780f8;

label_0x4780d8: ;

label_0x4780ec: ;
    r3 = DYMsg(v0, @selector(stringWithFormat:), v2);

label_0x4780f8: ;
    return v0;
}

// [0x47810c..0x478168]
DYVal hook_or_fn_0x47810c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x478150;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x478150;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x478154;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x478150: ;
    return 0;

label_0x478154: ;
    return (DYVal)DYVal();
}

// [0x478168..0x4781e8] // Refs: NSString
DYVal hook_or_fn_0x478168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x4781d4;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x47819c;
    r2 = DYMsg(arg0, @selector(longLongValue));
    goto label_0x4781d8;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4781d4;
    r5 = DYMsg(arg0, @selector(stringByReplacingOccurrencesOfString:withString:), @",", @"");
    r6 = DYMsg(r5, @selector(longLongValue));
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
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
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
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x478538;
    r4 = hook_or_fn_0x4797b4(r3, r2, arg2, arg3);
    if (!r4) goto label_0x4782cc;
    r5 = DYMsg(r1, @selector(setHidden:), 1);
    r6 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r7 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    goto label_0x478538;

label_0x4782c8: ;
    return v0;
    r8 = DYMsg(r1, @selector(alpha));
    if (d0 <= 0.01) goto label_0x4782e4;
    r9 = DYMsg(r1, @selector(setAlpha:), 1);
    r10 = DYMsg(r1, @selector(setUserInteractionEnabled:), 1);
    r11 = DYMsg(r1, @selector(viewWithTag:), 0xf0494);
    r12 = hook_or_fn_0x4797c0(r11, 0xf0494);
    if (!(r12 & 1)) goto label_0x4783e8;
    r13 = DYMsg(r1, @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13, 0xf0494);
    r15 = DYMsg(r1, @selector(bounds));
    r16 = DYCallSDK(CGRectGetHeight, r15, 0xf0494);
    if (d8 > 20) goto label_0x478534;
    r17 = hook_or_fn_0x4797cc(r16, 0xf0494);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r19 = DYMsg(r1, @selector(setBackgroundColor:), r18);
    r20 = DYMsg(r1, @selector(layer));
    r21 = DYMsg(r20, @selector(setBorderWidth:), 0.0);
    r22 = DYMsg(r1, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), 0.0);
    r24 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r25 = DYMsg(r1, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (!r11) goto label_0x4783f8;
    r27 = DYMsg(r1, @selector(subviews));
    r28 = DYMsg(r27, @selector(firstObject));
    if (r28 == r11) goto label_0x478420;
    r29 = DYMsg(r1, @selector(sendSubviewToBack:), r11);
    goto label_0x478420;

label_0x4783e8: ;
    if (!r11) goto label_0x478534;
    r30 = hook_or_fn_0x45f328(r11);
    r31 = DYMsg(r11, @selector(removeFromSuperview));
    goto label_0x478534;
    r32 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r33 = DYMsg(r32, @selector(setTag:), 0xf0494);
    r34 = DYMsg(r32, @selector(setUserInteractionEnabled:), 0);
    r35 = DYMsg(r32, @selector(setClipsToBounds:), 1);
    r36 = hook_or_fn_0x45f284(r32, 1);
    r37 = DYMsg(r1, @selector(insertSubview:atIndex:), r32, 0);
    r38 = DYMsg(r32, @selector(setOverrideUserInterfaceStyle:), 0);
    r39 = DYMsg(r1, @selector(bounds));
    r40 = DYMsg(r32, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r41 = DYMsg(r32, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerRadius:), d0);
    r43 = DYMsg(r32, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r45 = DYCallSDK(objc_getAssociatedObject, r32, 0x88bf1c, DYVal(kCACornerCurveContinuous), 0);
    r46 = hook_or_fn_0x45a5f0(r45, 0x88bf1c, DYVal(kCACornerCurveContinuous), 0);
    if (!r46) goto label_0x4784b4;
    r47 = DYMsg(r32, @selector(effect));
    if (!r47) goto label_0x4784e8;
    if (!r45) goto label_0x4784e8;
    r48 = DYMsg(r45, @selector(boolValue));
    if (r17 != r48) goto label_0x4784ec;
    goto label_0x478530;

label_0x4784b4: ;
    r49 = DYMsg(r1, @selector(traitCollection));
    r50 = DYMsg(r49, @selector(userInterfaceStyle));
    r51 = hook_or_fn_0x45f55c(r32, (r50 == 2), r17);
    goto label_0x478508;

label_0x4784ec: ;
    r52 = hook_or_fn_0x474624(r17);
    r53 = DYMsg(r32, @selector(setEffect:), r52);
    r54 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r17);
    r55 = DYCallSDK(objc_setAssociatedObject, r32, 0x88bf1c, r54, 1);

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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf22, arg2, arg3);
    if (!r1) goto label_0x4785a0;
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf22, 0, 1);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf1d, 0, 1);
    if (!r4) goto label_0x4785cc;
    r5 = DYMsg(r4, @selector(invalidate));
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1d, 0, 1);

label_0x4785d4: ;
    return arg0;

label_0x4785a0: ;
label_0x4785cc: ;
    return (DYVal)DYVal();
}

// [0x4785e0..0x478644] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x4785e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x478608;
    goto label_0x478634;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x478630;
    r5 = DYMsg(arg0, @selector(stringValue));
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x478750;
    if (!arg1) goto label_0x4786c4;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user_count");
    r4 = hook_or_fn_0x478168(r3, r1, @"user_count", arg3);
    if (r4) goto label_0x4786b8;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"online_user_count");
    r6 = hook_or_fn_0x478168(r5, r1, @"online_user_count", arg3);
    if (r6 > 0) goto label_0x4787f4;

label_0x4786c4: ;
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room_view_stats");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"room_view_stats");
    if (!(r9 & 1)) goto label_0x47878c;
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"display_long");
    r11 = hook_or_fn_0x4785e0(r10, r8, @"display_long");
    r12 = DYMsg(((r11 == 0) ? DYVal(@"" ) : DYVal(r11)), @selector(containsString:), @"看过");
    if (!r12) goto label_0x478758;
    goto label_0x47878c;

label_0x478750: ;
    goto label_0x4787f4;

label_0x478758: ;
    r13 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"display_value");
    r14 = hook_or_fn_0x478168(r13, @"display_value");
    if (r14 > 0) goto label_0x4787f0;

label_0x47878c: ;
    r15 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"user_count");
    r16 = hook_or_fn_0x478168(r15, @"user_count");
    if (r16) goto label_0x4787d8;
    r17 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"online_user_count");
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x478958;
    r3 = DYMsg(@[@"create_time", @"start_time", @"live_start_time", @"createTime", @"startTime"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (!r3) goto label_0x4788b0;

label_0x478858: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x478868;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"create_time", @"start_time", @"live_start_time", @"createTime", @"startTime"]);

label_0x478868: ;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r6 = hook_or_fn_0x478168(r5, v8[0]);
    r7 = hook_or_fn_0x4781ec(r6, v8[0]);
    if (d9 > 0.0) goto label_0x478930;
    if ((0 + 1) < r3) goto label_0x47885c;
    r8 = DYMsg(@[@"create_time", @"start_time", @"live_start_time", @"createTime", @"startTime"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (r8) goto label_0x478858;
    r9 = DYMsg(@[@"live_duration", @"liveDuration", @"duration", @"total_duration"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r9) goto label_0x478958;

label_0x4788dc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4788ec;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"live_duration", @"liveDuration", @"duration", @"total_duration"]);
    r11 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r12 = hook_or_fn_0x478168(r11, (*DYVal(v8))[0]);
    if ((r12 + 0x-1e13380) >= (0x-1e13380 + 1)) goto label_0x478938;
    if ((0 + 1) < r9) goto label_0x4788e0;
    r13 = DYMsg(@[@"live_duration", @"liveDuration", @"duration", @"total_duration"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r13) goto label_0x4788dc;
    goto label_0x478958;

label_0x478930: ;
    goto label_0x478958;
    r14 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r15 = DYMsg(r14, @selector(timeIntervalSince1970));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x478980;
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
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x478a34;
    r2 = DYMsg(@[@"roomIDStr", @"roomID", @"id_p", @"idStr", @"roomId", @"liveRoomID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x478a34;

label_0x4789dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4789ec;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"roomIDStr", @"roomID", @"id_p", @"idStr", @"roomId", @"liveRoomID"]);
    r4 = hook_or_fn_0x47810c(arg0, (*DYVal(v8))[0]);
    r5 = hook_or_fn_0x4785e0(r4, (*DYVal(v8))[0]);
    r6 = DYMsg(r5, @selector(length));
    if (r6 > 5) goto label_0x478a38;
    if ((0 + 1) < r2) goto label_0x4789e0;
    r7 = DYMsg(@[@"roomIDStr", @"roomID", @"id_p", @"idStr", @"roomId", @"liveRoomID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x4789dc;

label_0x478a34: ;
    if (stack_chk_guard != v8) goto label_0x478a50;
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
    r1 = DYMsg(DYMsg(objc_getClass("NSNumberFormatter"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setNumberStyle:), 1);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), arg0);
    r4 = DYMsg(r1, @selector(stringFromNumber:), r3);
    if (!r4) goto label_0x478abc;
    goto label_0x478adc;

label_0x478abc: ;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 人在线");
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
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf21, arg2, arg3);
    r3 = DYMsg(r2, @selector(doubleValue));
    if (d8 > 1e+09) goto label_0x478bac;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf1e, arg2, arg3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x478ba8;
    r6 = DYMsg(g_data_0x890898, @selector(objectForKeyedSubscript:), r4);
    r7 = DYMsg(r6, @selector(doubleValue));

label_0x478bac: ;
    r8 = DYMsg(arg0, @selector(viewWithTag:), 0xf0495);
    if (!r8) goto label_0x478c04;
    r9 = hook_or_fn_0x478020(r8, 0xf0495);
    r10 = DKPrefBool(@"DYInsLivePrestreamDurationClear", 0xf0495);
    r11 = DYMsg(r8, @selector(updateDisplayText:clear:), r9, r10);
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
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, arg2, arg3);
    if (d8 <= 80) goto label_0x478c5c;
    r3 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r4 = DYMsg(r3, @selector(bounds));

label_0x478c5c: ;
    r5 = hook_or_fn_0x47810c(arg0, @"centerLabel");
    r6 = DYMsg(objc_getClass("UIView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x478cc8;
    r8 = DYMsg(r5, @selector(bounds));
    r9 = DYCallSDK(CGRectGetWidth, r8, r6);
    if (d0 < 40) goto label_0x478cc8;
    r10 = DYMsg(r5, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10, r6);
    if (d0 < 20) goto label_0x478cc8;
    r12 = DYMsg(r5, @selector(bounds));
    r13 = DYMsg(r5, @selector(convertRect:toView:), arg0, v3);

label_0x478cc8: ;
    r14 = DYCallSDK(CGRectGetWidth);
    if (d0 > 40) goto label_0x478cf0;
    r15 = DYCallSDK(CGRectGetMidX, r14);
    if (d0 <= 40) goto label_0x478d14;

label_0x478cf0: ;

label_0x478d14: ;
    r16 = DYCallSDK(CGRectGetMinY);
    r17 = DYMsg(arg0, @selector(viewWithTag:), 0xf0493);
    if (!r17) goto label_0x478dac;
    r18 = DYMsg(r17, @selector(isHidden));
    if ((r18 & 1)) goto label_0x478dac;
    r19 = DYMsg(r17, @selector(sizeThatFits:), 0xf0493);
    r20 = DYCallSDK(CGRectGetMidX, r19, 0xf0493);
    r21 = DYMsg(r17, @selector(setFrame:), CGRectMake((d8 - 240), ((d0 + -8) - d14), d2, d3));
    r22 = DYMsg(arg0, @selector(bringSubviewToFront:), r17);
    r23 = DYMsg(r17, @selector(frame));
    r24 = DYCallSDK(CGRectGetMinY, r23, r17);

label_0x478dac: ;
    r25 = DYMsg(arg0, @selector(viewWithTag:), (0xf0493 + 2));
    if (!r25) goto label_0x478e28;
    r26 = DYMsg(r25, @selector(isHidden));
    if ((r26 & 1)) goto label_0x478e28;
    r27 = DYMsg(r25, @selector(sizeThatFits:), (0xf0493 + 2));
    r28 = DYCallSDK(CGRectGetMidX, r27, (0xf0493 + 2));
    r29 = DYMsg(r25, @selector(setFrame:), CGRectMake((260 - d13), (d15 - d14), d2, d3));
    r30 = DYMsg(arg0, @selector(bringSubviewToFront:), r25);
    return arg0;

label_0x478e28: ;
    return (DYVal)DYVal();
}

// [0x478e40..0x478efc]
DYVal hook_or_fn_0x478e40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    if (!*(arg0 + 0x28)) goto label_0x478ee4;
    r1 = DYMsg(*(arg0 + 0x28), @selector(window));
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x478f50;
    r2 = hook_or_fn_0x478550(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x478f50;
    r3 = hook_or_fn_0x478b20(*(arg0 + 0x20), arg1, arg2, arg3);
    goto label_0x478f64;
    r4 = DYMsg(arg1, @selector(invalidate));
    r5 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x20), 0x88bf1d, 0, 1);
    goto label_0x478f64;
    r6 = DYMsg(arg1, @selector(invalidate));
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
    r1 = DYMsg(*(arg0 + 0x28), @selector(window));
    if (!r1) goto label_0x479040;
    r2 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bf1e, arg2, v30);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x478fe0;
    r4 = DYMsg(r2, @selector(isEqualToString:), arg0[0x20]);
    if (!r4) goto label_0x47903c;

label_0x478fe0: ;
    if (d8 <= 1e+09) goto label_0x479020;
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 1e+09);
    r6 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x28), 0x88bf21, r5, 1);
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
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x47911c;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x40), &local_0x38, 3);
    r3 = hook_or_fn_0x4792dc(@"https://webcast.amemv.com/webcast/room/info/", r2, &local_0x8, &local_0x38);
    if (stack_chk_guard != &hook_or_fn_0x47913c) goto label_0x479138;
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
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"data", arg3);
    if (!(r3 & 1)) goto label_0x4791a4;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    goto label_0x4791a8;

label_0x4791a4: ;
    r5 = DYMsg(0, @selector(objectForKeyedSubscript:), @"room");
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"room");
    if (!(r7 & 1)) goto label_0x4791f4;
    r8 = DYMsg(0, @selector(objectForKeyedSubscript:), @"room");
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
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x38, 1);
    r13 = hook_or_fn_0x4792dc(@"https://webcast.amemv.com/webcast/room/stats/", r12, &local_0x0, &local_0x38);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4792d8;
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
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x479398;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x479398;
    r2 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:", arg1, arg2, v30);
    r3 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:headers:completion:", arg1, arg2, v30);
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r2, arg2, v30);
    if (!(r4 & 1)) goto label_0x4793a0;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r2, arg0);
    goto label_0x4793d8;
    return (arg2[0x10])(arg2, 0, arg0, ((arg1 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg1)));
    goto label_0x4793fc;
    r6 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), &local_0x8, arg0, ((arg1 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg1)));
    if (!(r6 & 1)) goto label_0x4793f0;
    r7 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), &local_0x8, arg0);

label_0x4793d8: ;
    goto label_0x4793f4;
    if (w1 != 1) goto label_0x479410;
    r8 = DYCallSDK(objc_begin_catch);
    r9 = DYCallSDK(objc_end_catch, r8);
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (((cond != 0) ? DYVal(arg1 ) : DYVal(0))) goto label_0x4794a0;
    r3 = DYMsg(objc_getClass("NSData"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x47949c;
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg1, 0, 0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg1, 0);
    if (!(r7 & 1)) goto label_0x479494;
    goto label_0x4794a0;

label_0x47949c: ;

label_0x4794a0: ;
    if (!arg0[0x20]) goto label_0x4794dc;
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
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
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"data", arg3);
    if (!(r3 & 1)) goto label_0x479568;
    r4 = DYMsg(r1, @selector(count));
    if (!r4) goto label_0x479568;
    r5 = DYMsg(r1, @selector(firstObject));
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"data", arg3);
    if (!(r7 & 1)) goto label_0x4795d0;
    goto label_0x4795d4;

label_0x479568: ;
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r1, r8);
    if (!(r9 & 1)) goto label_0x4795bc;
    r10 = DYMsg(r1, @selector(objectForKeyedSubscript:), arg0[0x20]);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, arg0[0x20]);
    if (!(r12 & 1)) goto label_0x4795c4;
    r13 = DYMsg(r1, @selector(objectForKeyedSubscript:), arg0[0x20]);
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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x47969c;
    if (g_data_0x890890) goto label_0x479678;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x890890 = r2;

label_0x479678: ;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), arg2);
    r4 = DYMsg(g_data_0x890890, @selector(setObject:forKeyedSubscript:), r3, arg1);

label_0x47969c: ;
    r5 = hook_or_fn_0x478a54(arg2);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), arg2);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1f, r6, 1);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf20, r5, 3);
    if (g_data_0x8908a0) goto label_0x479710;
    r9 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x8908a0 = r9;

label_0x479710: ;
    r10 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)), @"roomID");
    r11 = DYMsg(g_data_0x8908a0, @selector(setObject:forKeyedSubscript:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @"text");
    r12 = DYMsg(g_data_0x8908a0, @selector(setObject:forKeyedSubscript:), ((arg3 == 0) ? DYVal(@"realtime" ) : DYVal(arg3)), @"source");
    r13 = DYMsg(arg0, @selector(viewWithTag:), 0xf0493);
    if (!r13) goto label_0x47979c;
    r14 = hook_or_fn_0x478544(r13, 0xf0493, @"source");
    if (!r14) goto label_0x47979c;
    r15 = hook_or_fn_0x478b14(r14, 0xf0493, @"source");
    r16 = DYMsg(r13, @selector(updateDisplayText:clear:), r5, r15);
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
    r2 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(ensureLiveDispatcherObserverInstalled));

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
    r1 = DYMsg(g_data_0x8908a0, @selector(copy));
    return r1;

label_0x4799e8: ;
    return NSDictionary0__struct;
}

// [0x4799f4..0x479adc] // GlobalBlock struct @ 0x74e650 | Refs: NSString
DYVal __global_block_invoke_0x4799f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"count");
    r3 = DYMsg(r2, @selector(longLongValue));
    r4 = DYMsg(arg1, @selector(userInfo));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"roomID");
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"roomID", arg3);
    if (!(r7 & 1)) goto label_0x479aa8;
    r8 = DYMsg(arg1, @selector(userInfo));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"roomID");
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
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;

label_0x479b38: ;
    return (DYVal)DYVal();
}

// [0x479b48..0x479c9c] // Refs: NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x479b48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (!r1) goto label_0x479bc0;
    if (g_data_0x890890) goto label_0x479b98;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x890890 = r2;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), arg0[0x30]);
    r4 = DYMsg(g_data_0x890890, @selector(setObject:forKeyedSubscript:), r3, arg0[0x20]);
    r5 = DYMsg(g_data_0x890888, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x479c84;

label_0x479bf4: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x479c04;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(window));
    if (!r8) goto label_0x479c70;
    r9 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bf1e);
    r10 = DYMsg(arg0[0x20], @selector(length));
    if (!r10) goto label_0x479c4c;
    r11 = DYMsg(r9, @selector(length));
    if (!r11) goto label_0x479c4c;
    r12 = DYMsg(arg0[0x20], @selector(isEqualToString:), r9);
    if (!r12) goto label_0x479c6c;

label_0x479c4c: ;
    if (r9) goto label_0x479c58;

label_0x479c58: ;
    r13 = hook_or_fn_0x479614((*DYVal(v8))[0], ((v8 == 0) ? DYVal(@"im.realtime" ) : DYVal(v8)));
    if ((0 + 1) < r6) goto label_0x479bf8;
    r14 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x479bf4;
    if (stack_chk_guard != v8) goto label_0x479c98;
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x479cf8;
    return (DYVal(&local_0x0[0x10]))(&local_0x0, arg1, arg2, arg3);
    goto label_0x479d00;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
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
    r2 = DYMsg(v20, @selector(length));
    if (!r2) goto label_0x479d78;
    if (d0 > 1e+09) goto label_0x479e00;

label_0x479d78: ;
    if (!arg0[0x28]) goto label_0x479e00;
    r3 = DYMsg(arg0[0x28], @selector(nextResponder));
    if (!r3) goto label_0x479dfc;

label_0x479d98: ;
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x479dc8;
    r6 = DYMsg(r3, @selector(nextResponder));
    if (!r6) goto label_0x479dfc;
    goto label_0x479d98;

label_0x479dc8: ;
    r7 = hook_or_fn_0x479f14(r6, 0, &local_0x30, &local_0x48);
    r8 = DYMsg(r6, @selector(length));
    if (!r8) goto label_0x479e2c;
    r9 = DYMsg(r6, @selector(isEqualToString:), g_data_0x8908b8);
    if ((r9 & 1)) goto label_0x479e2c;
    r10 = DYMsg(r6, @selector(copy));
    g_data_0x8908b8 = r10;
    g_data_0x8908c8 = 0;

label_0x479e2c: ;
    if (!v20) goto label_0x479e3c;
    (*DYVal(0x8908c0)) = /* weak */ v20;

label_0x479e3c: ;
    if (d0 <= 1e+09) goto label_0x479e64;
    r11 = hook_or_fn_0x477f94(r6);
    g_data_0x8908c8 = d0;
    goto label_0x479f00;

label_0x479e64: ;
    r12 = DYMsg(v0, @selector(length));
    if (!r12) goto label_0x479ebc;
    r13 = DYMsg(g_data_0x890898, @selector(objectForKeyedSubscript:), r6);
    r14 = DYMsg(r13, @selector(doubleValue));
    if (d8 <= d9) goto label_0x479ebc;
    r15 = DYMsg(g_data_0x890898, @selector(objectForKeyedSubscript:), r6);
    r16 = DYMsg(r15, @selector(doubleValue));
    g_data_0x8908c8 = d0;
    goto label_0x479efc;
    r17 = DYMsg(r6, @selector(length));
    if (!r17) goto label_0x479f00;
    r18 = DYMsg(r6, @selector(copy));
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
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg1 == 3) goto label_0x47a0b8;
    r2 = DYMsg((*DYVal(arg2)), @selector(length));
    if (r2) goto label_0x479f8c;
    r3 = hook_or_fn_0x478984(arg0, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(length));
    if (r4 < 6) goto label_0x479f88;
    *arg2 = r3;

label_0x479f8c: ;
    if ((*DYVal(arg3)) > 0.0) goto label_0x479fbc;
    r5 = hook_or_fn_0x477b4c(arg0);
    if ((*DYVal(arg3)) <= 0.0) goto label_0x479fbc;
    *arg3 = (*DYVal(arg3));
    if ((*DYVal(v4))) goto label_0x479fbc;
    *v4 = arg0;

label_0x479fbc: ;
    r6 = DYMsg((*DYVal(arg2)), @selector(length));
    if (!r6) goto label_0x479fd4;
    if ((*DYVal(arg3)) > 0.0) goto label_0x47a0b8;
    r7 = DYMsg(@[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"roomModel", @"rawRoom", @"liveRoom", @"room", @"currentRoom", @"containerContext", @"roomDI", @"roomConfig", @"roomAisle", @"itemModel", /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r7) goto label_0x47a06c;

label_0x479ff8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x47a008;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"roomModel", @"rawRoom", @"liveRoom", @"room", @"currentRoom", @"containerContext", @"roomDI", @"roomConfig", @"roomAisle", @"itemModel", /* +4 more */]);

label_0x47a008: ;
    r9 = hook_or_fn_0x47810c(arg0, v8[0]);
    if (r9 == 0) goto label_0x47a054;
    r10 = hook_or_fn_0x479f14(r9, (arg1 + 1), arg2, arg3);
    r11 = DYMsg((*DYVal(arg2)), @selector(length));
    if (!r11) goto label_0x47a054;
    if ((*DYVal(arg3)) > 0.0) goto label_0x47a0b4;
    if ((0 + 1) < r7) goto label_0x479ffc;
    r12 = DYMsg(@[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"roomModel", @"rawRoom", @"liveRoom", @"room", @"currentRoom", @"containerContext", @"roomDI", @"roomConfig", @"roomAisle", @"itemModel", /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x479ff8;

label_0x47a06c: ;
    r13 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(liveRoomModel));
    if (!(r13 & 1)) goto label_0x47a0b8;
    r14 = DYMsg(arg0, @selector(liveRoomModel));
    if (!r14) goto label_0x47a0ac;
    if (r14 == arg0) goto label_0x47a0ac;
    r15 = hook_or_fn_0x479f14(r14, (arg1 + 1), arg2, arg3);
    goto label_0x47a0b8;
    if (stack_chk_guard != @selector(searchChanged)) goto label_0x47a0cc;
    return arg0;

label_0x47a0cc: ;
    if (w1 != 1) goto label_0x47a0e4;
    r16 = DYCallSDK(objc_begin_catch);
    r17 = DYCallSDK(objc_end_catch, r16);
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
    if (d8 <= 1e+09) goto label_0x47a13c;
    r1 = hook_or_fn_0x477f94(arg0[0x20], arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x8908b8, @selector(isEqualToString:), arg0[0x20]);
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
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if ((r3 & 1)) goto label_0x47a1b0;
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x47a1b0;
    goto label_0x47a1b4;

label_0x47a1b0: ;
    if (!arg0) goto label_0x47a1f4;
    r6 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r6) goto label_0x47a1f4;
    r7 = DYMsg(arg0, @selector(view));
    r8 = hook_or_fn_0x47810c(arg0, @"roomModel");
    r9 = hook_or_fn_0x479c9c(r7, ((r8 == 0) ? DYVal(arg0 ) : DYVal(r8)));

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
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if ((r3 & 1)) goto label_0x47a298;
    r4 = DYCallSDK(NSSelectorFromString, @"audienceViewController", r2, arg2, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x47a298;
    r6 = DYCallSDK(NSSelectorFromString, @"audienceViewController", r4, arg2, arg3);
    r7 = DYMsg(arg0, r6, arg2);

label_0x47a298: ;
    r8 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    return ((cond != 0) ? DYVal(r7 ) : DYVal(0));
    if (r8 != 1) goto label_0x47a2d8;
    r10 = DYCallSDK(objc_begin_catch, ((cond != 0) ? DYVal(r7 ) : DYVal(0)), r8);
    r11 = DYCallSDK(objc_end_catch, r7, r8);
    goto label_0x47a298;

label_0x47a2d8: ;
    r12 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x47a2dc..0x47a2f4]
DYVal hook_or_fn_0x47a2dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x47a2f4, arg2, arg3);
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
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x47a368;
    r3 = DYMsg(r1, @selector(view));
    r4 = hook_or_fn_0x47810c(arg0, @"roomModel", arg2, arg3);
    r5 = hook_or_fn_0x479c9c(r3, ((r4 == 0) ? DYVal(arg0 ) : DYVal(r4)), arg2, arg3);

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
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x47a528;
    if (!DYCallSDK(NSClassFromString, @"AWELivePrestreamGuideView")) goto label_0x47a528;
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r2);
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x47a544;
    if (0 > 0x117) goto label_0x47a544;
    r5 = DYMsg(r3, @selector(firstObject));
    r6 = DYMsg(r3, @selector(removeObjectAtIndex:), 0);
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, DYCallSDK(NSClassFromString, @"AWELivePrestreamGuideView"), 0, arg3);
    if ((r7 & 1)) goto label_0x47a544;
    r8 = DYMsg(r5, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r9) goto label_0x47a518;

label_0x47a4ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x47a4fc;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = DYMsg(r3, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r9) goto label_0x47a4f0;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x47a4ec;

label_0x47a518: ;
    goto label_0x47a498;

label_0x47a528: ;
    if (stack_chk_guard != v8) goto label_0x47a54c;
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
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1e, 0, 3);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf1f, 0, 1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf20, 0, 3);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf21, 0, 1);
    r6 = DYMsg(arg0, @selector(viewWithTag:), 0xf0493);
    if (!r6) goto label_0x47a5bc;
    r7 = DYMsg(r6, @selector(setHidden:), 1);

label_0x47a5bc: ;
    r8 = DYMsg(arg0, @selector(viewWithTag:), (0xf0493 + 2));
    if (!r8) goto label_0x47a5dc;
    r9 = DYMsg(r8, @selector(setHidden:), 1);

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
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x38, &local_0x8, v4);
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
    return DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
}

// [0x47c0fc..0x47c128]
DYVal hook_or_fn_0x47c0fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if (!arg0[0x28]) goto label_0x47c120;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x47c120: ;
    return v0;
}

// [0x47c128..0x47c178]
DYVal hook_or_fn_0x47c128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(avatarView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(avatarView));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x47c178..0x47c1a8]
DYVal hook_or_fn_0x47c178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(ringHost));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x47c1a8..0x47c254] // Refs: UIView
DYVal hook_or_fn_0x47c1a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x38, local_0x8;
    DYVal v4;
    if (!*(arg0 + 0x28)) goto label_0x47c23c;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x38, &local_0x8, v4);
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
    r2 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r4 = DYCallSDK(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r5 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x47c2b0..0x47c2b4]
DYVal hook_or_fn_0x47c2b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x47c2b4..0x47c2f4]
DYVal hook_or_fn_0x47c2b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(cardView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x47c2f4..0x47c320]
DYVal hook_or_fn_0x47c2f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if (!arg0[0x28]) goto label_0x47c318;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x47c318: ;
    return v0;
}

// [0x47c320..0x47c368]
DYVal hook_or_fn_0x47c320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v20;
    r1 = DYMsg(arg0, @selector(titleLabel));
    r2 = DYMsg(r1, @selector(setText:), v20);
    r3 = DYMsg(arg0[0x20], @selector(subLabel));
    r4 = DYMsg(r3, @selector(setText:), arg0[0x30]);
    return r3;
}

// [0x47c368..0x47c3a0]
DYVal hook_or_fn_0x47c368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(cardView));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x47c3a0..0x47c424] // Refs: UIImage
DYVal hook_or_fn_0x47c3a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x47c418;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x47c418;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x47c414;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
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
    r1 = DYMsg(*(arg0 + 0x28), @selector(avatarView));
    r2 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), r1, 0x500000, &local_0x0, 0, v6);
    return *(arg0 + 0x28);

label_0x47c4a4: ;
    return (DYVal)DYVal();
}

// [0x47c4b0..0x47c4dc]
DYVal hook_or_fn_0x47c4b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(avatarView));
    r2 = DYMsg(r1, @selector(setImage:), v19);
    return r1;
}

// [0x47c698..0x47c69c] // GlobalBlock struct @ 0x74eab0
DYVal __global_block_invoke_0x47c698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x382558(arg0, arg1, arg2, arg3);
}

// [0x47c69c..0x47c6bc] // GlobalBlock struct @ 0x74ea70
DYVal __global_block_invoke_0x47c69c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(dispatch_time, 0, 0x23c34600, arg2, arg3);
    return DYCallSDK(dispatch_after, r1, dispatch_main_q, __global_block_0x47c6bc, arg3);
}

// [0x47c6bc..0x47c6c0] // GlobalBlock struct @ 0x74ea90
DYVal __global_block_invoke_0x47c6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x382558(arg0, arg1, arg2, arg3);
}

// [0x47c6c0..0x47c6e0] // GlobalBlock struct @ 0x74ea30
DYVal __global_block_invoke_0x47c6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(dispatch_time, 0, 0x47868c00, arg2, arg3);
    return DYCallSDK(dispatch_after, r1, dispatch_main_q, __global_block_0x47c6e0, arg3);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x47c740;
    r2 = hook_or_fn_0x443c6c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x487404(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x4684d8(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x41a81c(r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x45686c(r5, arg1, arg2, arg3);
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(postNotificationName:object:), @"TKKSConfigDidChangeNotification", 0);
    return hook_or_fn_0x4b5278(r7, arg1, @"TKKSConfigDidChangeNotification", 0);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x47c754, @"TKKSConfigDidChangeNotification", 0);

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
    return ((r1 != 0) ? DYVal(@"已授权" ) : DYVal(@"未关注作者"));
}

// [0x47c788..0x47c97c] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSProcessInfo
DYVal hook_or_fn_0x47c788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x38, local_0x8;
    DYVal v30;
    double d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x47c928;
    r2 = hook_or_fn_0x3812a4(r1, v30, arg2, arg3);
    if (!arg0) goto label_0x47c954;
    if ((r2 & 1)) goto label_0x47c954;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x47c954;
    r5 = DYMsg(arg0, @selector(presentedViewController));
    if (r5) goto label_0x47c954;
    r6 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r7 = DYMsg(r6, @selector(systemUptime));
    if (0 > 0.0) goto label_0x47c954;
    g_data_0x88bce8 = d8;
    r8 = DYMsg(arg0, @selector(viewIfLoaded));
    r9 = DYMsg(r8, @selector(window));
    *&local_0x30 = /* weak */ r9;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"立即关注", 0, &local_0x8);
    r12 = DYMsg(r10, @selector(addObject:), r11);
    r13 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"关闭", 3, 0);
    r14 = DYMsg(r10, @selector(addObject:), r13);
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg0, @"lock", @"暂无权限", @"请关注作者后再尝试", r10);
    goto label_0x47c954;
    r16 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x38, arg0, @"lock");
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
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(windows));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r3) goto label_0x47ca28;

label_0x47c9ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x47c9fc;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x47c9fc: ;
    r5 = DYMsg(v8[0], @selector(isKeyWindow));
    if (r5) goto label_0x47ca30;
    if ((0 + 1) < r3) goto label_0x47c9f0;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r6) goto label_0x47c9ec;

label_0x47ca28: ;
    goto label_0x47ca34;

label_0x47ca38: ;
    r7 = DYMsg(objc_getClass("DIFollowProgressOverlayView"), @selector(new));
    r8 = DYMsg(r7, @selector(setStageText:sub:), @"关注中…", @"正在核验关注状态，请稍候");
    r9 = DYMsg(r7, @selector(showInWindow:), 0);
    r10 = hook_or_fn_0x38246c(&local_0x8, 0, @"正在核验关注状态，请稍候");
    if (stack_chk_guard != &hook_or_fn_0x47cab0) goto label_0x47caac;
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
    return DYMsg(arg0[0x20], @selector(playSuccessWithTitle:sub:completion:), @"授权成功", @"已解锁全部功能", __global_block_0x47cb14);

label_0x47caec: ;
    return DYMsg(v0, @selector(playFailureWithTitle:sub:completion:), @"关注未完成", @"请检查网络或登录后重试", __global_block_0x47cb10);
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
    r1 = DYMsg(@[@"userID", @"uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x47ccbc;

label_0x47cb5c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x47cb74;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"userID", @"uid"]);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x47cc70;
    r5 = DYMsg(arg0, @selector(methodSignatureForSelector:), r3);
    if (!r5) goto label_0x47cc60;
    r6 = DYMsg(r5, @selector(numberOfArguments));
    if (r6 != 2) goto label_0x47cc60;
    r7 = DYMsg(arg0, r3, r3);
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, r3);
    if (!(r9 & 1)) goto label_0x47cbf0;
    r10 = DYMsg(r7, @selector(stringValue));

label_0x47cbf0: ;
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x47cc68;
    r13 = DYMsg(r10, @selector(length));
    if (!r13) goto label_0x47cc68;
    r14 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r15 = DYMsg(r14, @selector(invertedSet));
    r16 = DYMsg(r10, @selector(rangeOfCharacterFromSet:), r15);
    if (!((r16 == 9223372036854775807) & 1)) goto label_0x47cc68;
    r17 = DYMsg(r10, @selector(copy));
    goto label_0x47ccc8;
    goto label_0x47cc70;
    if ((0 + 1) < r1) goto label_0x47cb60;
    goto label_0x47cca0;
    goto label_0x47cc88;
    goto label_0x47cc84;

label_0x47cc84: ;

label_0x47cc88: ;
    if (w1 != 1) goto label_0x47cd34;
    r18 = DYCallSDK(objc_begin_catch);
    r19 = DYCallSDK(objc_end_catch, r18);
    goto label_0x47cc70;
    r20 = DYMsg(@[@"userID", @"uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r20) goto label_0x47cb5c;
    goto label_0x47ccd4;

label_0x47ccbc: ;
    goto label_0x47ccd4;
    r21 = DYMsg(v0, @selector(length));
    if (!r21) goto label_0x47cd18;
    r22 = DYMsg(v0, @selector(length));
    if (!r22) goto label_0x47cd14;
    r23 = hook_or_fn_0x380e08(r22);
    if ((r23 & 1)) goto label_0x47cd14;
    r24 = hook_or_fn_0x380db0(r23);
    r25 = DYMsg(r24, @selector(containsObject:), v0);
    if (!r25) goto label_0x47cd14;
    r26 = hook_or_fn_0x382558(r24, v0);
    if (stack_chk_guard != v8) goto label_0x47cd30;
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d084;
    return hook_or_fn_0x47e298(arg0, arg1, arg2, arg3);

label_0x47d084: ;
    return v0;
}

// [0x47d08c..0x47d11c] // Keys: DYInsCommentGlass | Refs: UIColor
DYVal hook_or_fn_0x47d08c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf25, arg2, arg3);
    if (!r1) goto label_0x47d100;
    r2 = DKPrefBool(@"DYInsCommentGlass", 0x88bf25, arg2, arg3);
    if (!r2) goto label_0x47d100;
    r3 = hook_or_fn_0x47df98(arg2, 0x88bf25, arg2, arg3);
    if (!r3) goto label_0x47d104;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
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
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d27c;
    r3 = DKPrefBool(@"DYInsSharePanelGlass", arg1, arg2, arg3);
    r4 = DYMsg(arg0, @selector(view));
    if (!(r3 & 1)) goto label_0x47d284;
    r5 = DYMsg(arg0, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, arg1, arg2, arg3);
    r8 = hook_or_fn_0x47db90(r4, 3, arg2, arg3);
    r9 = DYMsg(arg0, @selector(view));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d330;
    r3 = DKPrefBool(@"DYInsSharePanelGlass", arg1, arg2, arg3);
    if (!r3) goto label_0x47d330;
    r4 = DYMsg(arg0, @selector(childViewControllers));
    r5 = DYMsg(r4, @selector(firstObject));
    if (!r5) goto label_0x47d338;
    r6 = DYMsg(arg0, @selector(childViewControllers));
    r7 = DYMsg(r6, @selector(firstObject));
    r8 = DYMsg(r7, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8, arg1, arg2, arg3);
    goto label_0x47d340;

label_0x47d330: ;
    return v0;

label_0x47d338: ;
    r10 = DYMsg(@"", @selector(containsString:), @"Share");
    if (!r10) goto label_0x47d3f8;
    r11 = DYMsg(arg0, @selector(childViewControllers));
    r12 = DYMsg(r11, @selector(firstObject));
    r13 = DYMsg(r12, @selector(view));
    if (!r13) goto label_0x47d39c;
    goto label_0x47d3b0;

label_0x47d39c: ;
    r14 = DYMsg(r13, @selector(view));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYCallSDK(CGRectGetWidth, r15);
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d4b8;
    r3 = DKPrefBool(@"DYInsChatInputGlass", arg1, arg2, arg3);
    r4 = DYMsg(arg0, @selector(view));
    if (!(r3 & 1)) goto label_0x47d4c0;
    r5 = DYMsg(arg0, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, arg1, arg2, arg3);
    r8 = hook_or_fn_0x47db90(r4, 3, arg2, arg3);
    r9 = DYMsg(arg0, @selector(view));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d5c0;
    r3 = DYMsg(arg0, @selector(superview));
    if (!r3) goto label_0x47d55c;
    r4 = DYMsg(r3, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4, arg1, arg2, arg3);
    r6 = DYMsg(r5, @selector(containsString:), @"CommentInputContainerView");
    if ((r6 & 1)) goto label_0x47d56c;
    r7 = DYMsg(r3, @selector(superview));
    if (r7) goto label_0x47d520;
    r8 = DKPrefBool(@"DYInsChatInputGlass", arg1, @"CommentInputContainerView", arg3);
    if (!(r8 & 1)) goto label_0x47d578;
    goto label_0x47d580;

label_0x47d56c: ;
    return r7;
    r9 = DKPrefBool(@"DYInsChatPanelGlass");
    r10 = DKPrefBool(@"DYInsChatPanelGlass");
    r11 = DKPrefBool(((r10 != 0) ? DYVal(@"DYInsChatPanelGlassClear" ) : DYVal(@"DYInsChatInputGlassClear")));
    if (!(r9 & 1)) goto label_0x47d5c8;
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYCallSDK(CGRectGetWidth, r12);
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d660;
    r3 = DKPrefBool(@"DYInsChatInputGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d618;
    goto label_0x47d620;
    r4 = DKPrefBool(@"DYInsChatPanelGlass", arg1, arg2, arg3);
    r5 = DKPrefBool(@"DYInsChatPanelGlass", arg1, arg2, arg3);
    r6 = DKPrefBool(((r5 != 0) ? DYVal(@"DYInsChatPanelGlassClear" ) : DYVal(@"DYInsChatInputGlassClear")), arg1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x47d668;
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7, arg1, arg2, arg3);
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d788;
    r3 = DYMsg(arg0, @selector(view));
    r4 = DYMsg(r3, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x47d720;

label_0x47d6e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x47d6f8;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x47d6f8: ;
    if (!DYCallSDK(NSClassFromString, @"AWENavigationBar")) goto label_0x47d70c;
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWENavigationBar"));
    if ((r7 & 1)) goto label_0x47d728;
    if ((0 + 1) < r5) goto label_0x47d6ec;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x47d6e8;

label_0x47d720: ;
    goto label_0x47d784;
    if (!r4) goto label_0x47d788;
    r9 = DKPrefBool(@"DYInsChatTopBlur");
    if (!(r9 & 1)) goto label_0x47d77c;
    r10 = DYMsg(r4, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10);
    r12 = hook_or_fn_0x47db90(r4, 2);
    r13 = hook_or_fn_0x47dba4(r4, 1, 0);
    goto label_0x47d784;

label_0x47d77c: ;
    r14 = hook_or_fn_0x47db40(r4);
    if (stack_chk_guard != v8) goto label_0x47d798;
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d814;
    r3 = DKPrefBool(@"DYInsListenFeedGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d81c;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, arg1, arg2, arg3);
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d89c;
    r3 = DKPrefBool(@"DYInsInnerNotiGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d8a4;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, arg1, arg2, arg3);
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d914;
    r3 = DKPrefBool(@"DYInsTipsGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d91c;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, arg1, arg2, arg3);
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47d98c;
    r3 = DKPrefBool(@"DYInsTipsGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47d994;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, arg1, arg2, arg3);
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
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47da9c;
    r3 = DKPrefBool(@"DYInsNoteDetailGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47daa4;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, arg1, arg2, arg3);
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x47db24;
    r3 = DKPrefBool(@"DYInsNoteDetailGlass", arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x47db2c;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, arg1, arg2, arg3);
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
    r1 = DYMsg(arg0, @selector(viewWithTag:), 0xf0d2b);
    if (!r1) goto label_0x47db80;
    r2 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bf24, 0, 3);
    r3 = hook_or_fn_0x45f328(r1, 0x88bf24, 0, 3);
    r4 = DYMsg(r1, @selector(removeFromSuperview));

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
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, arg1, arg2, v30);
    if (d0 > 20) goto label_0x47dc18;
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, arg1, arg2, v30);
    if (d0 > 16) goto label_0x47dc18;
    r5 = DYMsg(arg0, @selector(viewWithTag:), (0xf0d2b + 0x38f));
    if (!r5) goto label_0x47dc3c;

label_0x47dc18: ;
    return 0;

label_0x47dc3c: ;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf26);
    r7 = DYMsg(r6, @selector(boolValue));
    if (!r7) goto label_0x47dc80;
    r8 = DYMsg(arg0, @selector(viewWithTag:), 0xf0d2b);
    goto label_0x47dc1c;

label_0x47dc80: ;
    r9 = hook_or_fn_0x457224();
    if (d8 <= 0.0) goto label_0x47dc9c;
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10);

label_0x47dc9c: ;
    r12 = DYMsg(arg0, @selector(viewWithTag:), 0xf0d2b);
    r13 = DYMsg(arg0, @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13, 0xf0d2b);
    r15 = DYMsg(arg0, @selector(bounds));
    r16 = DYCallSDK(CGRectGetHeight, r15, 0xf0d2b);
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%d|%d|%.1.0f|%.2.0f|%lu|%.0fx%.0.0f");
    if (!r12) goto label_0x47dd64;
    r18 = DYMsg(r12, @selector(superview));
    if (r18 != arg0) goto label_0x47dd60;
    r19 = DYMsg(arg0, @selector(subviews));
    r20 = DYMsg(r19, @selector(firstObject));
    if (r20 == r12) goto label_0x47df38;

label_0x47dd64: ;
    r21 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf26, kCFBooleanTrue, 1);
    r22 = DYMsg(arg0, @selector(backgroundColor));
    r23 = hook_or_fn_0x47df98(r22, 0x88bf26, kCFBooleanTrue, 1);
    if (!r23) goto label_0x47dd98;
    r24 = hook_or_fn_0x47e010(arg0, 1, kCFBooleanTrue, 1);

label_0x47dd98: ;
    if (!r12) goto label_0x47ddd8;
    r25 = DYMsg(arg0, @selector(subviews));
    r26 = DYMsg(r25, @selector(firstObject));
    if (r26 == r12) goto label_0x47de0c;
    r27 = DYMsg(arg0, @selector(sendSubviewToBack:), r12);
    goto label_0x47de0c;

label_0x47ddd8: ;
    r28 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r29 = DYMsg(r28, @selector(setTag:), 0xf0d2b);
    r30 = DYMsg(r28, @selector(setUserInteractionEnabled:), 0);
    r31 = DYMsg(r28, @selector(setClipsToBounds:), 1);
    r32 = DYMsg(r28, @selector(setAutoresizingMask:), 18);
    r33 = DYMsg(arg0, @selector(insertSubview:atIndex:), r28, 0);
    r34 = DYMsg(r28, @selector(frame));
    r35 = DYMsg(arg0, @selector(bounds));
    r36 = DYCallSDK(CGRectEqualToRect, r35, r28, 0);
    if ((r36 & 1)) goto label_0x47de30;
    r37 = DYMsg(arg0, @selector(bounds));
    r38 = DYMsg(r28, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x47de30: ;
    r39 = DYMsg(r28, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), d0);
    r41 = DYMsg(r28, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r43 = DYMsg(r28, @selector(layer));
    r44 = DYMsg(r43, @selector(setMaskedCorners:), ((r8 == 0) ? DYVal(15 ) : DYVal(r8)));
    if (d9 >= 0.0) goto label_0x47deac;
    r45 = DYMsg(r28, @selector(setAlpha:), 1);
    goto label_0x47dee0;

label_0x47deac: ;
    if (d9 <= 0.01) goto label_0x47dee8;
    r46 = DYMsg(r28, @selector(setAlpha:), 1);
    r47 = hook_or_fn_0x45f55c(r28, r9, 1);
    goto label_0x47df14;

label_0x47dee8: ;
    r48 = hook_or_fn_0x45f328(r28);
    r49 = DYMsg(r28, @selector(setEffect:), 0);
    r50 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r51 = DYMsg(r28, @selector(setBackgroundColor:), r50);
    r52 = DYMsg(r28, @selector(setAlpha:), 0.0);
    r53 = DYCallSDK(objc_setAssociatedObject, r28, 0x88bf24, r17, 3);
    r54 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf26, 0, 1);
    goto label_0x47dc1c;

label_0x47df38: ;
    r55 = DYMsg(arg0, @selector(backgroundColor));
    r56 = hook_or_fn_0x47df98(r55);
    if ((r56 & 1)) goto label_0x47dd64;
    r57 = DYCallSDK(objc_getAssociatedObject, r28, 0x88bf24);
    r58 = DYMsg(r57, @selector(isEqualToString:), r17);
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
    r1 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x8);
    if (r1) goto label_0x47dfd4;
    r2 = DYMsg(arg0, @selector(getWhite:alpha:), 0, &local_0x8);
    if (!r2) goto label_0x47dfe4;

label_0x47dfd4: ;
    goto label_0x47dff0;

label_0x47dfdc: ;
    goto label_0x47e000;
    r3 = DYMsg(arg0, @selector(CGColor));
    r4 = DYCallSDK(CGColorGetAlpha, r3);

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
    r1 = DYMsg(arg0, @selector(backgroundColor));
    r2 = hook_or_fn_0x47df98(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x47e0dc;
    if (!arg1) goto label_0x47e0c4;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf25, arg2, arg3);
    if (r3) goto label_0x47e0c4;
    r4 = DYMsg(arg0, @selector(backgroundColor));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf25, r4, 1);
    if (g_data_0x890a70) goto label_0x47e0c0;
    r6 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x890a70 = r6;
    r7 = DYMsg(g_data_0x890a70, @selector(addObject:), arg0);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(arg0, @selector(setBackgroundColor:), r8);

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
    if (arg1 > arg2) goto label_0x47e278;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x47e274;

label_0x47e160: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x47e170;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r4 == 0xf0d2b) goto label_0x47e234;
    r5 = DYMsg((*DYVal(v8))[0], @selector(tag));
    if (r5 == (0xf0d2b + 0x38f)) goto label_0x47e234;
    r6 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6);
    if ((r7 & 1)) goto label_0x47e234;
    r8 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if ((r9 & 1)) goto label_0x47e234;
    r10 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r10);
    if ((r11 & 1)) goto label_0x47e234;
    r12 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r12);
    if ((r13 & 1)) goto label_0x47e234;
    r14 = DYMsg((*DYVal(v8))[0], @selector(backgroundColor));
    r15 = hook_or_fn_0x47df98(r14, r12);
    if (!r15) goto label_0x47e208;
    r16 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r17 = DYCallSDK(CGRectGetWidth, r16, r12);
    if (d0 >= d11) goto label_0x47e240;

label_0x47e20c: ;
    r18 = hook_or_fn_0x47e0e8((*DYVal(v8))[0], (arg1 + 1), arg2, arg3);
    if ((0 + 1) < r2) goto label_0x47e164;
    goto label_0x47e268;
    r19 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r20 = DYCallSDK(CGRectGetHeight, r19, (arg1 + 1), arg2, arg3);
    if (d10 < d12) goto label_0x47e20c;
    r21 = hook_or_fn_0x47e010((*DYVal(v8))[0], arg3, arg2, arg3);
    goto label_0x47e20c;
    r22 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r22) goto label_0x47e160;
    if (stack_chk_guard != arg1) goto label_0x47e294;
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
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x47e7c8;
    r2 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r2) goto label_0x47e3ac;
    r3 = DYMsg(arg0, @selector(childViewControllers));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x47e3c8;

label_0x47e304: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x47e314;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x47e314: ;
    r6 = DYMsg(v8[0], @selector(isViewLoaded));
    if (!r6) goto label_0x47e394;
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController")) goto label_0x47e334;
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"));
    if ((r7 & 1)) goto label_0x47e7dc;
    r8 = DYMsg(v8[0], @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8, DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"));
    r10 = DYMsg(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), @selector(containsString:), @"CommentContainerInner");
    if ((r10 & 1)) goto label_0x47e3b4;
    r11 = DYMsg(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), @selector(containsString:), @"CommentList");
    if ((r11 & 1)) goto label_0x47e3b4;
    r12 = DYMsg(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), @selector(containsString:), @"CommentPanel");
    if ((r12 & 1)) goto label_0x47e3b4;
    if ((0 + 1) < r4) goto label_0x47e308;
    r13 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x47e304;
    goto label_0x47e3c8;

label_0x47e3ac: ;
    goto label_0x47e3cc;

label_0x47e3b4: ;
    r14 = DYMsg(v8[0], @selector(view));
    r15 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r15) goto label_0x47e4dc;
    r16 = DYMsg(arg0, @selector(view));
    r17 = DYMsg(r16, @selector(subviews));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r18) goto label_0x47e4e4;

label_0x47e434: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x47e444;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x47e444: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView")) goto label_0x47e45c;
    r20 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"));
    if ((r20 & 1)) goto label_0x47e4f8;

label_0x47e45c: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentInputViewContainer")) goto label_0x47e46c;
    r21 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputViewContainer"));
    if ((r21 & 1)) goto label_0x47e4f8;
    r22 = DYMsg(v8[0], @selector(class));
    r23 = DYCallSDK(NSStringFromClass, r22, DYCallSDK(NSClassFromString, @"AWECommentInputViewContainer"));
    r24 = DYMsg(((r23 == 0) ? DYVal(@"" ) : DYVal(r23)), @selector(containsString:), @"CommentInputContainerView");
    if ((r24 & 1)) goto label_0x47e4ec;
    r25 = DYMsg(((r23 == 0) ? DYVal(@"" ) : DYVal(r23)), @selector(containsString:), @"CommentInputViewContainer");
    if (r25) goto label_0x47e4ec;
    if ((0 + 1) < r18) goto label_0x47e438;
    r26 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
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
    r32 = DYMsg(g_data_0x890a70, @selector(allObjects));
    r33 = DYMsg(g_data_0x890a70, @selector(removeAllObjects));
    r34 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r34) goto label_0x47e5c4;

label_0x47e570: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x47e580;
    r35 = DYCallSDK(objc_enumerationMutation, r32);

label_0x47e580: ;
    r36 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf25);
    r37 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bf25, 0, 1);
    if (!r36) goto label_0x47e5ac;
    r38 = DYMsg(v8[0], @selector(setBackgroundColor:), r36);
    if ((0 + 1) < r34) goto label_0x47e574;
    r39 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r39) goto label_0x47e570;
    goto label_0x47e7c0;

label_0x47e5d4: ;
    r40 = DKPrefBool(@"DYInsCommentGlassCustom");
    if (!r40) goto label_0x47e650;
    r41 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r42 = DYMsg(r41, @selector(objectForKey:), @"DYInsCommentGlassAlpha");
    if (!r42) goto label_0x47e630;
    r43 = DYMsg(r41, @selector(integerForKey:), @"DYInsCommentGlassAlpha");
    goto label_0x47e634;

label_0x47e630: ;

label_0x47e650: ;
    r44 = DKPrefBool(@"DYInsCommentGlassClear");
    r45 = hook_or_fn_0x45cc34(r44);
    if (!r14) goto label_0x47e6c4;
    r46 = DYMsg(r14, @selector(bounds));
    r47 = DYCallSDK(CGRectGetWidth, r46);
    r48 = hook_or_fn_0x47e0e8(r14, 0, 14, 1);
    r49 = hook_or_fn_0x47dba4(r14, r44, 3, 1);
    if (0) goto label_0x47e6cc;
    goto label_0x47e7bc;

label_0x47e6c4: ;
    if (!0) goto label_0x47e7bc;
    r50 = DYMsg(0, @selector(isHidden));
    if ((r50 & 1)) goto label_0x47e7bc;
    r51 = DYMsg(0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x47e7bc;
    r52 = DYMsg(0, @selector(bounds));
    r53 = DYCallSDK(CGRectGetWidth, r52);
    r54 = hook_or_fn_0x47e0e8(0, 0, 8, 1);
    r55 = hook_or_fn_0x47dba4(0, r44, 0, 1);
    if (!r14) goto label_0x47e7bc;
    if (!0) goto label_0x47e7bc;
    r56 = DYMsg(0, @selector(window));
    if (!r56) goto label_0x47e7bc;
    r57 = DYMsg(0, @selector(window));
    r58 = DYMsg(r14, @selector(window));
    if (r57 != r58) goto label_0x47e7bc;
    r59 = DYMsg(0, @selector(bounds));
    r60 = DYMsg(0, @selector(convertRect:toView:), r14, 1);
    r61 = DYCallSDK(CGRectGetMinY, r60, r44, r14, 1);
    if (d8 <= 20) goto label_0x47e7bc;
    r62 = DYMsg(r14, @selector(bounds));
    r63 = DYCallSDK(CGRectGetHeight, r62, r44, r14, 1);
    if (d8 <= (20 + -1)) goto label_0x47e7bc;
    r64 = DYMsg(r14, @selector(bounds));
    r65 = DYCallSDK(CGRectGetWidth, r64, r44, r14, 1);
    r66 = DYMsg(0, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    if (stack_chk_guard != 0x5c0000) goto label_0x47e7f4;
    return arg0;

label_0x47e7dc: ;
    r67 = DYMsg(r36, @selector(view));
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
    return (g_data_0x890c20)(arg0, arg1, ((r1 != 0) ? DYVal(0 ) : DYVal(arg2)), arg3);
    return arg2;
}

// [0x47ecac..0x47ece0]
DYVal hook_or_fn_0x47ecac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47ee7c(arg0, arg1, arg2, arg3);
    return (g_data_0x890c28)(arg0, arg1, ((r1 != 0) ? DYVal(0 ) : DYVal(arg2)), g_data_0x890c28);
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
    r2 = DYCallSDK(CFAbsoluteTimeGetCurrent, r1, arg1, arg2, arg3);
    if ((arg0 & 1)) goto label_0x47eda8;
    if ((d0 - d1) > 0.25) goto label_0x47ee3c;

label_0x47eda8: ;
    *(v8 + 0xc30) = d0;
    r3 = DYCallSDK(NSSelectorFromString, @"defaultCenter");
    if (!DYCallSDK(NSClassFromString, @"MPNowPlayingInfoCenter")) goto label_0x47ee3c;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"MPNowPlayingInfoCenter"), r3);
    if (!(r4 & 1)) goto label_0x47ee3c;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"MPNowPlayingInfoCenter"), r3, v2);
    if (!r5) goto label_0x47ee30;
    g_data_0x88bf27 = 1;
    r6 = DYCallSDK(NSSelectorFromString, @"setNowPlayingInfo:", r3);
    r7 = DYCallSDK(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x47ee10;
    r8 = DYMsg(r5, r6, 0);

label_0x47ee10: ;
    r9 = DYCallSDK(NSSelectorFromString, @"setPlaybackState:");
    r10 = DYCallSDK(objc_opt_respondsToSelector, r5, r9);
    if (!(r10 & 1)) goto label_0x47ee2c;
    r11 = DYMsg(r5, r9, 0);

label_0x47ee2c: ;
    g_data_0x88bf27 = 0;

label_0x47ee30: ;
    return r5;

label_0x47ee3c: ;
    return v0;
    goto label_0x47ee48;

label_0x47ee48: ;
    r12 = DYCallSDK(objc_begin_catch);
    if (v1 != 2) goto label_0x47ee60;
    r13 = DYCallSDK(objc_end_catch, r12);
    goto label_0x47ee2c;

label_0x47ee60: ;
    g_data_0x88bf27 = 0;
    r14 = DYCallSDK(objc_exception_rethrow);
    r15 = DYCallSDK(objc_end_catch, r14);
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
    r4 = DYMsg(arg0, @selector(contentView));
    r5 = DYMsg(r4, @selector(viewWithTag:), 0xe22ca);
    if (!r5) goto label_0x47f014;
    r6 = DYMsg(r5, @selector(setHidden:), 1);

label_0x47f014: ;
    return r5;
}

// [0x47f020..0x47f08c]
DYVal hook_or_fn_0x47f020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890c48)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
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
    r1 = DYMsg(arg0, @selector(isHidden));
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
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf2a, 0, 1);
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
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf28, 0, 3);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf29, 0, 3);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf2a, 0, 1);
    r5 = DYMsg(arg0, @selector(contentView));
    r6 = DYMsg(r5, @selector(viewWithTag:), 0xe22ca);
    if (!r6) goto label_0x47f1a8;
    r7 = DYMsg(r6, @selector(setHidden:), 1);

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
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x47f244: ;
label_0x47f26c: ;
    return (DYVal)DYVal();
}

// [0x47f278..0x47f2c4]
DYVal hook_or_fn_0x47f278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x47f2b8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x47f2b8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(isHidden));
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
    r1 = DYMsg(arg0, @selector(contentView));
    if (!r1) goto label_0x47f4bc;
    r2 = DYMsg(arg0, @selector(contentView));
    r3 = DYMsg(r2, @selector(viewWithTag:), 0xe22ca);
    r4 = hook_or_fn_0x47f1cc(r2, v30, 0xe22ca, arg3);
    r5 = hook_or_fn_0x47f1f4(r4, v30, 0xe22ca, arg3);
    if ((r4 & 1)) goto label_0x47f34c;
    if (!(r5 & 1)) goto label_0x47f4a8;
    r6 = DYMsg(arg0, @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6, v30, 0xe22ca, arg3);
    r8 = DYMsg(r7, @selector(containsString:), @"Header");
    if ((r8 & 1)) goto label_0x47f424;
    r9 = DYMsg(r7, @selector(containsString:), @"Footer");
    if ((r9 & 1)) goto label_0x47f424;
    r10 = DYMsg(r7, @selector(containsString:), @"Empty");
    if ((r10 & 1)) goto label_0x47f424;
    r11 = DYMsg(r7, @selector(containsString:), @"Mix");
    if ((r11 & 1)) goto label_0x47f424;
    r12 = DYMsg(r7, @selector(containsString:), @"MonthCell");
    if ((r12 & 1)) goto label_0x47f424;
    r13 = DYMsg(r7, @selector(containsString:), @"SwitchLoading");
    if ((r13 & 1)) goto label_0x47f424;
    r14 = DYMsg(r7, @selector(containsString:), @"Separator");
    if ((r14 & 1)) goto label_0x47f424;
    r15 = DYMsg(r7, @selector(containsString:), @"Shortcut");
    if ((r15 & 1)) goto label_0x47f424;
    r16 = DYMsg(r7, @selector(containsString:), @"Guide");
    if ((r16 & 1)) goto label_0x47f424;
    r17 = DYMsg(r7, @selector(containsString:), @"TabContainer");
    if ((r17 & 1)) goto label_0x47f424;
    r18 = DYMsg(r7, @selector(containsString:), @"Filter");
    if ((r18 & 1)) goto label_0x47f424;
    r19 = DYMsg(r7, @selector(containsString:), @"Banner");
    if (!(r19 & 1)) goto label_0x4809d0;

label_0x47f424: ;
    if (!((0 != 1) & 1)) goto label_0x47f4a8;
    if (!0) goto label_0x47f4a8;
    if (!((0 != 2) & 1)) goto label_0x47f4a8;
    r20 = DYMsg(arg0, @selector(contentView));
    r21 = DYMsg(r20, @selector(bounds));
    r22 = DYCallSDK(CGRectGetWidth, r21);
    r23 = DYMsg(arg0, @selector(contentView));
    r24 = DYMsg(r23, @selector(bounds));
    r25 = DYCallSDK(CGRectGetHeight, r24);
    if (d8 <= 60) goto label_0x47f4d4;

label_0x47f4a8: ;
    if (!r3) goto label_0x47f4b4;
    r26 = DYMsg(r3, @selector(setHidden:), 1);
    if (stack_chk_guard != v8) goto label_0x480ecc;
    return arg0;

label_0x47f4d4: ;
    r27 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf28);
    r28 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf29);
    r29 = DYMsg(r27, @selector(length));
    if (r29) goto label_0x47f518;
    r30 = DYMsg(r29, @selector(length));
    if (!r30) goto label_0x47fdac;
    r31 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf2a, 0, 1);
    r32 = DYMsg(r31, @selector(length));
    if (r32) goto label_0x47f530;
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x47fe00;
    if (r3) goto label_0x47f7ac;
    r34 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r35 = DYMsg(r34, @selector(setTag:), 0xe22ca);
    r36 = DYMsg(r34, @selector(setUserInteractionEnabled:), 0);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r38 = DYMsg(r34, @selector(setBackgroundColor:), r37);
    r39 = DYMsg(r34, @selector(setClipsToBounds:), 0);
    r40 = hook_or_fn_0x4818d4(@"mappin.and.ellipse", 0x88bf2a, 0, 1);
    r41 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r40);
    r42 = DYMsg(r41, @selector(setTag:), (0xe22ca + 2));
    r43 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (0xe22ca + 2), 1);
    r44 = DYMsg(r41, @selector(setTintColor:), r43);
    r45 = DYMsg(r41, @selector(setContentMode:), 1);
    r46 = hook_or_fn_0x481970(r41, 0x88bf2a, 1, 1);
    r47 = DYMsg(r34, @selector(addSubview:), r41);
    r48 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, d1, d2, d3));
    r49 = DYMsg(r48, @selector(setTag:), (0xe22ca + 3));
    r50 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), (0xe22ca + 3), 1);
    r51 = DYMsg(r48, @selector(setFont:), r50);
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r50, 1);
    r53 = DYMsg(r48, @selector(setTextColor:), r52);
    r54 = DYMsg(r48, @selector(setLineBreakMode:), 4);
    r55 = DYMsg(r48, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r56 = DYMsg(r48, @selector(setMinimumScaleFactor:), 1);
    r57 = hook_or_fn_0x481970(r48, 0x88bf2a, 1, 1);
    r58 = DYMsg(r34, @selector(addSubview:), r48);
    r59 = hook_or_fn_0x4818d4(@"clock", 0x88bf2a, r48, 1);
    r60 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r59);
    r61 = DYMsg(r60, @selector(setTag:), (0xe22ca + 4));
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (0xe22ca + 4), 1);
    r63 = DYMsg(r60, @selector(setTintColor:), r62);
    r64 = DYMsg(r60, @selector(setContentMode:), 1);
    r65 = hook_or_fn_0x481970(r60, 0x88bf2a, 1, 1);
    r66 = DYMsg(r34, @selector(addSubview:), r60);
    r67 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, d1, d2, d3));
    r68 = DYMsg(r67, @selector(setTag:), (0xe22ca + 5));
    r69 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), (0xe22ca + 5), 1);
    r70 = DYMsg(r67, @selector(setFont:), r69);
    r71 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r69, 1);
    r72 = DYMsg(r67, @selector(setTextColor:), r71);
    r73 = DYMsg(r67, @selector(setLineBreakMode:), 2);
    r74 = DYMsg(r67, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r75 = DYMsg(r67, @selector(setMinimumScaleFactor:), 1);
    r76 = hook_or_fn_0x481970(r67, 0x88bf2a, 1, 1);
    r77 = DYMsg(r34, @selector(addSubview:), r67);
    r78 = DYMsg(arg0, @selector(contentView));
    r79 = DYMsg(r78, @selector(addSubview:), r34);

label_0x47f7ac: ;
    r80 = DYMsg(v0, @selector(setHidden:), 0);
    r81 = DYMsg(r80, @selector(length));
    r82 = DYMsg(r81, @selector(length));
    r83 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r84 = DYMsg(arg0, @selector(contentView));
    r85 = DYMsg(r84, @selector(subviews));
    r86 = DYMsg(r85, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x260, 16);
    if (!r86) goto label_0x47f89c;

label_0x47f844: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x47f854;
    r87 = DYCallSDK(objc_enumerationMutation, r85);

label_0x47f854: ;
    r88 = DYMsg(v8[0], @selector(tag));
    if (r88 == 0xe22ca) goto label_0x47f884;
    r89 = DYMsg(v8[0], @selector(isHidden));
    if ((r89 & 1)) goto label_0x47f884;
    r90 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x47f884;
    r91 = DYMsg(r83, @selector(addObject:), v8[0]);
    if ((0 + 1) < r86) goto label_0x47f848;
    r92 = DYMsg(r85, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x260, 16);
    if (r92) goto label_0x47f844;
    r93 = DYMsg(r83, @selector(count));
    if (0 >= r93) goto label_0x47fab8;
    if (0 >= 48) goto label_0x47fab8;
    r94 = DYMsg(r83, @selector(objectAtIndexedSubscript:), 0);
    r95 = DYMsg(r94, @selector(bounds));
    r96 = DYMsg(arg0, @selector(contentView));
    r97 = DYMsg(r94, @selector(convertRect:toView:), r96, &local_0x260);
    r98 = DYMsg(r94, @selector(class));
    r99 = DYCallSDK(NSStringFromClass, r98, r96, &local_0x260);
    r100 = DYMsg(r99, @selector(containsString:), @"WaterFallBottom");
    if ((r100 & 1)) goto label_0x47f980;
    r101 = DYMsg(r99, @selector(containsString:), @"WaterfallBottom");
    if ((r101 & 1)) goto label_0x47f980;
    r102 = DYMsg(r99, @selector(containsString:), @"BottomContainer");
    if (!r102) goto label_0x47fa4c;

label_0x47f980: ;
    if (d10 < 80) goto label_0x47f99c;
    r103 = DYMsg(r83, @selector(count));
    if (r103 > 47) goto label_0x47fa3c;
    r104 = DYMsg(r94, @selector(subviews));
    r105 = DYMsg(r104, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (!r105) goto label_0x47fa38;

label_0x47f9d4: ;

label_0x47f9d8: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4054000000000000)))) goto label_0x47f9e8;
    r106 = DYCallSDK(objc_enumerationMutation, r104);

label_0x47f9e8: ;
    r107 = DYMsg(v8[0], @selector(tag));
    if (r107 == 0xe22ca) goto label_0x47fa20;
    r108 = DYMsg(v8[0], @selector(isHidden));
    if ((r108 & 1)) goto label_0x47fa20;
    r109 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d9) goto label_0x47fa20;
    r110 = DYMsg(r83, @selector(addObject:), v8[0]);
    r111 = DYMsg(r83, @selector(count));
    if (r111 > 47) goto label_0x47fa38;
    if ((0 + 1) < r105) goto label_0x47f9d8;
    r112 = DYMsg(r104, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (r112) goto label_0x47f9d4;
    goto label_0x47f8dc;

label_0x47fa4c: ;
    r113 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r114 = DYCallSDK(objc_opt_isKindOfClass, r94, r113);
    if ((r114 & 1)) goto label_0x47fa78;
    r115 = DYMsg(r99, @selector(containsString:), @"BDImageView");
    if (!r115) goto label_0x47f99c;
    r116 = DYCallSDK(CGRectGetMaxY, r115, r113, @"BDImageView");
    if (d10 > 12) goto label_0x47f99c;
    goto label_0x47f99c;

label_0x47fab8: ;
    r117 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (!((d1 <= 160) & 1)) goto label_0x47fb2c;
    goto label_0x47fb70;

label_0x47fb2c: ;
    r118 = DYMsg(r117, @selector(boolForKey:), @"DYInsDYskinProfileGridGlass");
    if (!(r118 & 1)) goto label_0x47fb4c;
    goto label_0x47fb70;

label_0x47fb4c: ;
    r119 = DYMsg(r117, @selector(boolForKey:), @"DYInsDYskinProfileGridGlow");
    r120 = DYMsg(v0, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, (d8 - 0.0)));
    r121 = DYMsg(v0, @selector(viewWithTag:), (0xe22ca + 2));
    r122 = DYMsg(v0, @selector(viewWithTag:), (0xe22ca + 3));
    r123 = DYMsg(v0, @selector(viewWithTag:), (0xe22ca + 4));
    r124 = DYMsg(v0, @selector(viewWithTag:), (0xe22ca + 5));
    r125 = DYMsg(v0, @selector(bounds));
    r126 = DYCallSDK(CGRectGetHeight, r125, (0xe22ca + 5));
    r127 = DYMsg(r121, @selector(setHidden:), (0xe22ca + 5));
    r128 = DYMsg(r122, @selector(setHidden:), (0xe22ca + 5));
    if (!(r81 != 0)) goto label_0x47fcec;
    r129 = DYMsg(r122, @selector(setText:), (0xe22ca + 5));
    r130 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (0xe22ca + 5), v3);
    r131 = DYMsg(r122, @selector(setTextColor:), r130);
    r132 = DYMsg(r121, @selector(setFrame:), CGRectMake(1.25, (((d11 - d12) - 24) + 1.25), 12, 12));
    r133 = DYMsg(r122, @selector(setFrame:), CGRectMake(1.25, (((d11 - d12) - 24) + 1.25), 12, 14.5));

label_0x47fcec: ;
    r134 = DYMsg(r123, @selector(setHidden:), (r82 == 0));
    r135 = DYMsg(r124, @selector(setHidden:), (r82 == 0));
    if (!(r82 != 0)) goto label_0x47fd64;
    r136 = DYMsg(r124, @selector(setText:), (r82 == 0));
    r137 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (r82 == 0), v3);
    r138 = DYMsg(r124, @selector(setTextColor:), r137);
    r139 = DYMsg(r123, @selector(setFrame:), CGRectMake(1.25, (d11 + 1.25), 12, 12));
    r140 = DYMsg(r124, @selector(setFrame:), CGRectMake(1.25, (d11 + 1.25), 12, 14.5));

label_0x47fd64: ;
    r141 = DYMsg(arg0, @selector(contentView));
    r142 = DYMsg(r141, @selector(bringSubviewToFront:), v0);
    goto label_0x47f4b4;
    r143 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r144 = hook_or_fn_0x480f80(r3, 0, r143, &local_0x14c);
    if (!r144) goto label_0x47fe14;
    goto label_0x48054c;

label_0x47fe00: ;
    if (!r3) goto label_0x47fd9c;
    r145 = DYMsg(r3, @selector(setHidden:), 1);
    goto label_0x47fd9c;
    r146 = DYMsg(arg0, @selector(superview));

label_0x47fe30: ;
    if (!r146) goto label_0x47fe68;
    r147 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r148 = DYCallSDK(objc_opt_isKindOfClass, r146, r147);
    if ((r148 & 1)) goto label_0x47fe74;
    r149 = DYMsg(r146, @selector(superview));
    goto label_0x47fe30;

label_0x47fe68: ;
    goto label_0x48053c;
    r150 = DYMsg(r146, @selector(indexPathForCell:), arg0);
    if (!r150) goto label_0x480014;
    r151 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r152 = DYMsg(r146, @selector(dataSource));
    if (((r152 == 0) & 1)) goto label_0x47feec;
    r153 = DYMsg(r146, @selector(dataSource));
    r154 = DYMsg(r151, @selector(addObject:), r153);

label_0x47feec: ;
    r155 = DYMsg(r146, @selector(delegate));
    if (!r155) goto label_0x47ff58;
    r156 = DYMsg(r146, @selector(delegate));
    r157 = DYMsg(r146, @selector(dataSource));
    if (((r156 == r157) & 1)) goto label_0x47ff58;
    r158 = DYMsg(r146, @selector(delegate));
    r159 = DYMsg(r151, @selector(addObject:), r158);

label_0x47ff58: ;
    r160 = DYMsg(r146, @selector(nextResponder));

label_0x47ff84: ;
    if (!r160) goto label_0x480020;
    if (0 > 15) goto label_0x480020;
    r161 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r162 = DYCallSDK(objc_opt_isKindOfClass, r160, r161);
    if (!(r162 & 1)) goto label_0x47fff4;
    r163 = DYMsg(r151, @selector(containsObject:), r160);
    if ((r163 & 1)) goto label_0x47ffc4;
    r164 = DYMsg(r151, @selector(addObject:), r160);

label_0x47ffc4: ;
    r165 = DYMsg(r160, @selector(class));
    r166 = DYCallSDK(NSStringFromClass, r165);
    r167 = DYMsg(r166, @selector(containsString:), @"AWEUserHomeViewController");
    if ((r167 & 1)) goto label_0x48001c;
    r168 = DYMsg(r166, @selector(containsString:), @"AWEUserDetailViewController");
    if ((r168 & 1)) goto label_0x48001c;

label_0x47fff4: ;
    r169 = DYMsg(r160, @selector(nextResponder));
    goto label_0x47ff84;

label_0x480014: ;
    goto label_0x480534;
    r170 = DYMsg(r151, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x360, 16);
    if (!r170) goto label_0x48051c;

label_0x480044: ;

label_0x480048: ;
    if ((*DYVal(v8)) == (*DYVal(r170))) goto label_0x480060;
    r171 = DYCallSDK(objc_enumerationMutation, r151);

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
    r180 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r181 = DYCallSDK(objc_opt_isKindOfClass, r179, r180);
    if (!(r181 & 1)) goto label_0x48034c;
    r182 = DYMsg(r150, @selector(section));
    r183 = DYMsg(r179, @selector(count));
    if (r182 >= r183) goto label_0x48034c;
    r184 = DYMsg(r150, @selector(section));
    r185 = DYMsg(r179, @selector(objectAtIndexedSubscript:), r184);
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
    r191 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r192 = DYCallSDK(objc_opt_isKindOfClass, r190, r191);
    if (!(r192 & 1)) goto label_0x48033c;
    r193 = DYMsg(r150, @selector(item));
    r194 = DYMsg(r190, @selector(count));
    if (r193 >= r194) goto label_0x48033c;
    r195 = DYMsg(r150, @selector(item));
    r196 = DYMsg(r190, @selector(objectAtIndexedSubscript:), r195);
    r197 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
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
    r202 = DYMsg(@[@"dataSource", @"postWorkList", @"awemeList", @"modelsArray", @"items", @"filteredDataSource"], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x2e0, 16);
    if (!r202) goto label_0x4804e4;

label_0x4803dc: ;

label_0x4803e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4803f8;
    r203 = DYCallSDK(objc_enumerationMutation, @[@"dataSource", @"postWorkList", @"awemeList", @"modelsArray", @"items", @"filteredDataSource"]);

label_0x4803f8: ;
    r204 = hook_or_fn_0x481360(((r201 == 0) ? DYVal(v8[v10] ) : DYVal(r201)), v8[0]);
    r205 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r206 = DYCallSDK(objc_opt_isKindOfClass, r204, r205);
    if (!(r206 & 1)) goto label_0x4804c0;
    r207 = DYMsg(r150, @selector(item));
    r208 = DYMsg(r204, @selector(count));
    if (r207 >= r208) goto label_0x4804c0;
    r209 = DYMsg(r150, @selector(item));
    r210 = DYMsg(r204, @selector(objectAtIndexedSubscript:), r209);
    r211 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r212 = hook_or_fn_0x480f80(r210, 0, r211, &local_0x19c);
    if (!r212) goto label_0x4804a0;

label_0x4804a0: ;
    if (!(r212 == 0)) goto label_0x4804e8;
    goto label_0x4804c4;
    if ((0 + 1) < r202) goto label_0x4803e0;
    r213 = DYMsg(@[@"dataSource", @"postWorkList", @"awemeList", @"modelsArray", @"items", @"filteredDataSource"], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x2e0, 16);
    if (r213) goto label_0x4803dc;

label_0x4804e4: ;
    if (!1) goto label_0x480528;
    if ((v10 + 1) < r170) goto label_0x480048;
    r214 = DYMsg(r151, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x360, 16);
    if (r214) goto label_0x480044;

label_0x48051c: ;
    goto label_0x480528;
    if (!0) goto label_0x4805ec;
    r215 = hook_or_fn_0x48141c(0);
    if (r215 < 0x3b9aca01) goto label_0x4805f8;
    r216 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), v2);
    if (g_data_0x890c90 != -1) goto label_0x480f50;

label_0x4805c0: ;
    r217 = DYMsg(g_data_0x890c88, @selector(stringFromDate:), r216);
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
    r224 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r225 = DYMsg(((r223 == 0) ? DYVal(@"" ) : DYVal(r223)), @selector(stringByTrimmingCharactersInSet:), r224);
    r226 = DYMsg(r225, @selector(length));
    if (!r226) goto label_0x4807b8;
    r227 = DYMsg(r225, @selector(componentsSeparatedByString:), @" ");
    r228 = DYMsg(r227, @selector(count));
    if (r228 < 2) goto label_0x4807c0;
    r229 = DYMsg(r227, @selector(objectAtIndexedSubscript:), 0);
    r230 = DYMsg(r227, @selector(objectAtIndexedSubscript:), 1);
    r231 = DYMsg(r230, @selector(length));
    if (!r231) goto label_0x4807a4;
    r232 = DYMsg(r230, @selector(isEqualToString:), @"市辖区");
    if ((r232 & 1)) goto label_0x4807a4;
    r233 = DYMsg(r230, @selector(isEqualToString:), @"县");
    if ((r233 & 1)) goto label_0x4807a4;
    r234 = hook_or_fn_0x4815f8(r229, @"cityCode", @"县");
    r235 = hook_or_fn_0x4815f8(r230, @"cityCode", @"县");
    r236 = DYMsg(r234, @selector(isEqualToString:), r235);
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
    r247 = DYMsg(r225, @selector(length));
    if (!r247) goto label_0x4808f8;
    goto label_0x480a10;
    r248 = DYMsg(r244, @selector(length));
    if (!r248) goto label_0x48093c;
    r249 = DYMsg(r238, @selector(length));
    if (!r249) goto label_0x48093c;
    r250 = hook_or_fn_0x4815f8(r244, @"region");
    r251 = hook_or_fn_0x4815f8(r238, @"region");
    r252 = DYMsg(r250, @selector(isEqualToString:), r251);
    if (!(r252 & 1)) goto label_0x480964;
    r253 = DYMsg(r238, @selector(length));
    if (!r253) goto label_0x480950;
    goto label_0x480a10;
    r254 = DYMsg(r244, @selector(length));
    if (!r254) goto label_0x480994;
    goto label_0x480a10;

label_0x480964: ;
    r255 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    goto label_0x480a10;
    r256 = DYMsg(r246, @selector(length));
    if (!r256) goto label_0x480a0c;
    goto label_0x480a10;

label_0x4809a8: ;
    r257 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    goto label_0x4807ac;

label_0x4809d0: ;
    r258 = DYMsg(r251, @selector(containsString:), @"Draft");
    if ((r258 & 1)) goto label_0x480a00;
    r259 = DYMsg(r251, @selector(containsString:), @"Recommend");
    if ((r259 & 1)) goto label_0x480a00;
    r260 = DYMsg(r251, @selector(containsString:), @"Story");
    if (!(r260 & 1)) goto label_0x480b9c;

label_0x480a00: ;

label_0x480a04: ;
    goto label_0x47f428;

label_0x480a0c: ;
    r261 = DYMsg(0, @selector(length));
    if (!r261) goto label_0x480a60;
    r262 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf28, 0, 3);
    r263 = DYMsg(0, @selector(length));
    if (!r263) goto label_0x480a7c;
    r264 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf29, 0, 3);
    r265 = DYMsg(0, @selector(length));
    if (r265) goto label_0x480a8c;
    r266 = DYMsg(0, @selector(length));
    if (!r266) goto label_0x480a9c;
    goto label_0x47f520;

label_0x480a9c: ;
    r267 = DYMsg(arg0, @selector(window));
    if (!r267) goto label_0x480a8c;
    r268 = DYMsg(arg0, @selector(isHidden));
    if ((r268 & 1)) goto label_0x480a8c;
    r269 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf2a);
    r270 = DYMsg(r269, @selector(integerValue));
    if (r270 > 3) goto label_0x480a8c;
    r271 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r270 + 1));
    r272 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf2a, r271, 1);
    *&local_0x360 = /* weak */ arg0;
    r273 = DYCallSDK(dispatch_time, 0, arg0, r271, 1);
    r274 = DYCallSDK(dispatch_after, r273, dispatch_main_q, &local_0x120, 1);
    goto label_0x480a8c;

label_0x480b9c: ;
    r275 = DYMsg(r251, @selector(containsString:), @"AWEUserWorkCollectionView");
    if ((r275 & 1)) goto label_0x480c2c;
    r276 = DYMsg(r251, @selector(containsString:), @"AWEUserWorkCell");
    if ((r276 & 1)) goto label_0x480c2c;
    r277 = DYMsg(r251, @selector(containsString:), @"AWEPostWork");
    if ((r277 & 1)) goto label_0x480c2c;
    r278 = DYMsg(r251, @selector(containsString:), @"AWEProfilePostWork");
    if ((r278 & 1)) goto label_0x480c2c;
    r279 = DYMsg(r251, @selector(containsString:), @"AWEProfileWork");
    if ((r279 & 1)) goto label_0x480c2c;
    r280 = DYMsg(r251, @selector(containsString:), @"AWELikeWork");
    if ((r280 & 1)) goto label_0x480c2c;
    r281 = DYMsg(r251, @selector(containsString:), @"AWEFavoriteWork");
    if ((r281 & 1)) goto label_0x480c2c;
    r282 = DYMsg(r251, @selector(containsString:), @"AWEUserAweme");
    if ((r282 & 1)) goto label_0x480c2c;
    r283 = DYMsg(r251, @selector(containsString:), @"AWEProfileAweme");
    if (!(r283 & 1)) goto label_0x480f68;

label_0x480c30: ;
    r284 = DYMsg(arg0, @selector(nextResponder));
    if (!r284) goto label_0x480ed8;

label_0x480c5c: ;
    if (0 > 63) goto label_0x480ed8;
    r285 = DYMsg(r284, @selector(class));
    r286 = DYCallSDK(NSStringFromClass, r285);
    r287 = DYMsg(r286, @selector(containsString:), @"AWESearch");
    if ((r287 & 1)) goto label_0x480eb8;
    r288 = DYMsg(r286, @selector(containsString:), @"Cachalot");
    if ((r288 & 1)) goto label_0x480eb8;
    r289 = DYMsg(r286, @selector(containsString:), @"Message");
    if ((r289 & 1)) goto label_0x480eb8;
    r290 = DYMsg(r286, @selector(containsString:), @"Chat");
    if ((r290 & 1)) goto label_0x480eb8;
    r291 = DYMsg(r286, @selector(containsString:), @"AWEUserHomeViewController");
    if ((r291 & 1)) goto label_0x480ec4;
    r292 = DYMsg(r286, @selector(containsString:), @"AWEProfileHeaderMyProfile");
    if ((r292 & 1)) goto label_0x480ec4;
    r293 = DYMsg(r286, @selector(containsString:), @"AWEMyProfile");
    if ((r293 & 1)) goto label_0x480ec4;
    r294 = DYMsg(r286, @selector(containsString:), @"AWEUserDetailViewController");
    if ((r294 & 1)) goto label_0x480ed0;
    if (0) goto label_0x480e74;
    r295 = DYMsg(r286, @selector(containsString:), @"AWEPostWorkViewController");
    if ((r295 & 1)) goto label_0x480d7c;
    r296 = DYMsg(r286, @selector(containsString:), @"AWELikeWorkViewController");
    if ((r296 & 1)) goto label_0x480d7c;
    r297 = DYMsg(r286, @selector(containsString:), @"AWEUserWorkViewController");
    if ((r297 & 1)) goto label_0x480d7c;
    r298 = DYMsg(r286, @selector(containsString:), @"AWEProfileWorkViewController");
    if ((r298 & 1)) goto label_0x480d7c;
    r299 = DYMsg(r286, @selector(containsString:), @"AWEFavorite");
    if (!r299) goto label_0x480e04;
    r300 = DYCallSDK(NSSelectorFromString, @"isCurrentUser", @"AWEFavorite");
    r301 = DYCallSDK(objc_opt_respondsToSelector, r284, r300, @"AWEFavorite");
    if (!(r301 & 1)) goto label_0x480e04;
    r302 = DYMsg(@"isCurrentUser", @selector(length));
    if (!r302) goto label_0x480e6c;
    r303 = DYCallSDK(NSSelectorFromString, @"isCurrentUser", r300, @"AWEFavorite");
    r304 = DYCallSDK(objc_opt_respondsToSelector, r284, r303, @"AWEFavorite");
    if (!(r304 & 1)) goto label_0x480e6c;
    r305 = DYMsg(r284, @selector(methodSignatureForSelector:), r303);
    if (!r305) goto label_0x480e0c;
    r306 = DYMsg(r305, @selector(numberOfArguments));
    if (r306 != 2) goto label_0x480e0c;
    r307 = DYMsg(r305, @selector(methodReturnType));
    if (!r307) goto label_0x480e0c;
    if (((*DYVal(r307)) - 0x42) < 2) goto label_0x480df4;
    if ((*DYVal(r307)) == 64) goto label_0x480e24;
    if ((*DYVal(r307)) != 0x63) goto label_0x480e68;
    r308 = DYMsg(r284, r303, r303);
    goto label_0x480e10;

label_0x480e04: ;
    goto label_0x480e74;

label_0x480e0c: ;
    if (!(0 & 1)) goto label_0x480e70;

label_0x480e1c: ;
    goto label_0x480e74;
    r309 = DYMsg(r284, 1, v2);
    r310 = DYCallSDK(objc_opt_respondsToSelector, r309, @selector(boolValue));
    if (!(r310 & 1)) goto label_0x480e4c;
    r311 = DYMsg(r309, @selector(boolValue));
    if (!(r310 & 1)) goto label_0x480e6c;
    if ((r311 & 1)) goto label_0x480e1c;
    goto label_0x480e70;

label_0x480e70: ;
    r312 = DYMsg(r284, @selector(nextResponder));
    if (!r312) goto label_0x480ed8;
    goto label_0x480c5c;
    goto label_0x480ea4;
    goto label_0x480ea4;

label_0x480ea4: ;
    if (w1 != 1) goto label_0x480f7c;
    r313 = DYCallSDK(objc_begin_catch);
    r314 = DYCallSDK(objc_end_catch, r313);
    goto label_0x480e6c;

label_0x480ebc: ;
    goto label_0x480f48;

label_0x480ec4: ;
    goto label_0x480ed4;

label_0x480ecc: ;

label_0x480ed0: ;

label_0x480ed8: ;
    if (((2 == 0) & 1)) goto label_0x480f48;
    r315 = DYMsg(arg0, @selector(bounds));
    r316 = DYCallSDK(CGRectGetWidth, r315);
    r317 = DYMsg(arg0, @selector(bounds));
    r318 = DYCallSDK(CGRectGetHeight, r317);
    if (2 < 1) goto label_0x480ebc;
    if (d8 < 220) goto label_0x480ebc;
    r319 = DYMsg(r251, @selector(hasPrefix:), @"AWE");
    if (!(r319 & 1)) goto label_0x480ebc;
    goto label_0x480a04;

label_0x480f50: ;
    r320 = DYCallSDK(dispatch_once, 0x890c90, __global_block_0x481a34);
    goto label_0x4805c0;

label_0x480f68: ;
    r321 = DYMsg(r251, @selector(containsString:), @"WorkCollectionViewCell");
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
    if ((*DYVal(arg3)) < 1) goto label_0x480fdc;
    r1 = hook_or_fn_0x481a70(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x480fd0;
    goto label_0x480fe0;

label_0x480fd0: ;
    r2 = DYMsg(arg2, @selector(containsObject:), arg0);
    if (!(r2 & 1)) goto label_0x480ffc;

label_0x480fdc: ;
    if (stack_chk_guard != v8) goto label_0x481358;
    return 0;

label_0x480ffc: ;
    r3 = DYMsg(arg2, @selector(addObject:), arg0);
    *arg3 = ((*DYVal(arg3)) - 1);
    if (g_data_0x890c70 != -1) goto label_0x481340;
    r4 = DYMsg(g_data_0x890c68, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x4810e4;

label_0x481048: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x481058;
    r5 = DYCallSDK(objc_enumerationMutation, g_data_0x890c68);
    r6 = hook_or_fn_0x481360(arg0, (*DYVal(v8))[0]);
    if (!r6) goto label_0x4810b4;
    r7 = hook_or_fn_0x481a70(r6, (*DYVal(v8))[0]);
    if (r7) goto label_0x4810d0;
    if (arg1 == 3) goto label_0x4810b4;
    r8 = hook_or_fn_0x481b2c(r6, (*DYVal(v8))[0]);
    if ((r8 & 1)) goto label_0x4810b4;
    r9 = hook_or_fn_0x480f80(r6, (arg1 + 1), arg2, arg3);
    if (r9) goto label_0x4810d8;
    if ((0 + 1) < r4) goto label_0x48104c;
    r10 = DYMsg(g_data_0x890c68, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r10) goto label_0x481048;
    goto label_0x4810ec;
    goto label_0x480fe0;

label_0x4810e4: ;
    r11 = DYCallSDK(object_getClass, arg0);

label_0x481100: ;
    if (!r11) goto label_0x480fe0;
    if (0 > 1) goto label_0x480fe0;
    if ((*DYVal(arg3)) < 1) goto label_0x480fdc;
    r12 = DYCallSDK(NSStringFromClass, r11);
    r13 = DYMsg(r12, @selector(hasPrefix:), @"UI");
    if ((r13 & 1)) goto label_0x481318;
    r14 = DYMsg(r12, @selector(hasPrefix:), @"NS");
    if ((r14 & 1)) goto label_0x481318;
    r15 = DYMsg(r12, @selector(hasPrefix:), @"CA");
    if ((r15 & 1)) goto label_0x481318;
    r16 = DYCallSDK(class_copyIvarList, r11, &local_0xc, @"CA");
    if (!r16) goto label_0x4812fc;

label_0x481188: ;
    if (0 >= 0) goto label_0x4812f8;
    if ((*DYVal(arg3)) < 1) goto label_0x4812f8;
    r17 = DYCallSDK(ivar_getTypeEncoding, r16[0]);
    if (!r17) goto label_0x4812d8;
    if ((*DYVal(r17)) != 64) goto label_0x4812d8;
    r18 = DYCallSDK(ivar_getName, r16[0]);
    if (!r18) goto label_0x481278;
    r19 = DYCallSDK(strstr, r18, "delegate");
    if (r19) goto label_0x4812d8;
    r20 = DYCallSDK(strstr, r18, "Delegate");
    if (r20) goto label_0x4812d8;
    r21 = DYCallSDK(strstr, r18, "superview");
    if (r21) goto label_0x4812d8;
    r22 = DYCallSDK(strstr, r18, "window");
    if (r22) goto label_0x4812d8;
    r23 = DYCallSDK(strstr, r18, "View");
    if (r23) goto label_0x4812d8;
    r24 = DYCallSDK(strstr, r18, "Layer");
    if (r24) goto label_0x4812d8;
    r25 = DYCallSDK(strstr, r18, "Label");
    if (r25) goto label_0x4812d8;
    r26 = DYCallSDK(strstr, r18, "Button");
    if (r26) goto label_0x4812d8;
    r27 = DYCallSDK(strstr, r18, "Image");
    if (r27) goto label_0x4812d8;

label_0x481278: ;
    r28 = DYCallSDK(object_getIvar, arg0, r16[0]);
    if (!r28) goto label_0x4812d4;
    r29 = hook_or_fn_0x481a70(r28, r16[0]);
    if (r29) goto label_0x481320;
    if (arg1 > 1) goto label_0x4812d4;
    r30 = hook_or_fn_0x481b2c(r28, r16[0]);
    if ((r30 & 1)) goto label_0x4812d4;
    r31 = hook_or_fn_0x480f80(r28, (arg1 + 1), arg2, arg3);
    if (r31) goto label_0x481338;

label_0x4812d8: ;
    goto label_0x481188;
    if (w1 != 1) goto label_0x48135c;
    r32 = DYCallSDK(objc_begin_catch);
    r33 = DYCallSDK(objc_end_catch, r32);
    goto label_0x4812d4;
    r34 = DYCallSDK(free, r16);
    r35 = DYCallSDK(class_getSuperclass, r11);
    goto label_0x481100;
    goto label_0x480fdc;
    r36 = DYCallSDK(free, r16);
    goto label_0x480fe0;
    r37 = DYCallSDK(free, r16);
    goto label_0x48132c;

label_0x481340: ;
    r38 = DYCallSDK(dispatch_once, 0x890c70, __global_block_0x481c60);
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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x481400;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x481400;
    r4 = DYMsg(arg0, @selector(methodSignatureForSelector:), r2);
    if (!r4) goto label_0x4813e0;
    r5 = DYMsg(r4, @selector(numberOfArguments));
    if (r5 != 2) goto label_0x4813e0;
    r6 = DYMsg(r4, @selector(methodReturnType));
    if (!r6) goto label_0x4813e0;
    if ((*DYVal(r6)) != 64) goto label_0x4813e0;
    r7 = DYMsg(arg0, r2, r2);
    goto label_0x4813e4;

label_0x4813e0: ;
    goto label_0x481404;
    goto label_0x4813f0;

label_0x4813f0: ;
    if (w1 != 1) goto label_0x481418;
    r8 = DYCallSDK(objc_begin_catch);
    r9 = DYCallSDK(objc_end_catch, r8);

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
    r1 = DYMsg(@"createTime", @selector(length));
    if (!r1) goto label_0x481538;
    r2 = DYCallSDK(NSSelectorFromString, @"createTime", arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x481538;
    r4 = DYMsg(arg0, @selector(methodSignatureForSelector:), r2);
    if (!r4) goto label_0x4814e8;
    r5 = DYMsg(r4, @selector(numberOfArguments));
    if (r5 != 2) goto label_0x4814e8;
    r6 = DYMsg(r4, @selector(methodReturnType));
    if (!r6) goto label_0x4814e8;
    if (((*DYVal(r6)) - 0x64) <= 8) goto label_0x4814f4;
    if ((*DYVal(r6)) == 0x71) goto label_0x48151c;
    if ((*DYVal(r6)) == 0x49) goto label_0x481528;
    if ((*DYVal(r6)) == 0x4c) goto label_0x48151c;
    if ((*DYVal(r6)) == 0x51) goto label_0x48151c;
    if ((*DYVal(r6)) != 64) goto label_0x481534;
    r7 = DYMsg(arg0, r2, r2);
    r8 = DYCallSDK(objc_opt_respondsToSelector, r7, @selector(longLongValue), r2, arg3);
    if (!(r8 & 1)) goto label_0x48155c;
    r9 = DYMsg(r7, @selector(longLongValue));
    goto label_0x481560;

label_0x4814e8: ;
    goto label_0x48153c;

label_0x4814f4: ;
    return ((0x48150c + (DYVal(0x5c23f0)[v9] << 2)))();
    r10 = DYMsg(arg0, 0, v2);
    goto label_0x4814ec;
    r11 = DYMsg(arg0, 0, v2);
    goto label_0x4814ec;
    r12 = DYMsg(arg0, r11, v2);
    goto label_0x4814ec;

label_0x481538: ;
    return 0;
    r13 = DYMsg(arg0, 0, v2);
    goto label_0x4814ec;

label_0x48155c: ;
    goto label_0x4814ec;
    goto label_0x481570;
    goto label_0x481570;

label_0x481570: ;
    if (w1 != 1) goto label_0x481584;
    r14 = DYCallSDK(objc_begin_catch);
    r15 = DYCallSDK(objc_end_catch, r14);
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
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4815bc;
    goto label_0x4815e8;

label_0x4815bc: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(stringValue));
    if (!(r4 & 1)) goto label_0x4815e4;
    r5 = DYMsg(r1, @selector(stringValue));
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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(@[@"特别行政区", @"自治区", @"自治州", @"省", @"市"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4816b0;

label_0x481668: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x481678;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"特别行政区", @"自治区", @"自治州", @"省", @"市"]);
    r5 = DYMsg(r2, @selector(length));
    r6 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (r5 <= r6) goto label_0x48169c;
    r7 = DYMsg(r2, @selector(hasSuffix:), (*DYVal(v8))[0]);
    if ((r7 & 1)) goto label_0x4816bc;
    if ((0 + 1) < r3) goto label_0x48166c;
    r8 = DYMsg(@[@"特别行政区", @"自治区", @"自治州", @"省", @"市"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x481668;
    goto label_0x4816e0;
    r9 = DYMsg(r2, @selector(length));
    r10 = DYMsg((*DYVal(v8))[0], @selector(length));
    r11 = DYMsg(r2, @selector(substringToIndex:), (r9 - r10));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4816fc;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIFollowProgressOverlayView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x47adcc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), frame, v3);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r5 = DYMsg(r4, @selector(traitCollection));
    r6 = DYMsg(r5, @selector(userInterfaceStyle));
    r7 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r6 == 2) ? DYVal(16 ) : DYVal(11)));
    r8 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r7);
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_bgBlur = r8;
    r9 = DYMsg(r1, @selector(bounds));
    r10 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_bgBlur, @selector(setFrame:), CGRectMake(0.0, 0.28, d2, d3));
    r11 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_bgBlur, @selector(setAutoresizingMask:), 18);
    r12 = DYMsg(r1, @selector(addSubview:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_bgBlur);
    r13 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView = r13;
    if (r6 != 2) goto label_0x47a72c;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_bgBlur, v3, v4, v5);
    goto label_0x47a744;

label_0x47a72c: ;
    r15 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r16 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerRadius:), 26);
    r19 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r21 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r22 = DYMsg(r21, @selector(setBorderWidth:), 0.5);
    if (r6 != 2) goto label_0x47a7d8;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), v3);
    goto label_0x47a7fc;

label_0x47a7d8: ;
    r24 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r27 = DYMsg(r26, @selector(setBorderColor:), r25);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r31 = DYMsg(r30, @selector(setShadowColor:), r29);
    r32 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowOpacity:), r29);
    r34 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r35 = DYMsg(r34, @selector(setShadowRadius:), r29);
    r36 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowOffset:), r29);
    r38 = DYMsg(r1, @selector(addSubview:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView);
    r39 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_pulseRing = r39;
    r40 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r41 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_pulseRing, @selector(setBackgroundColor:), r40);
    r42 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_pulseRing, @selector(layer));
    r43 = DYMsg(r42, @selector(setBorderWidth:), 1.6);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r40, v3, v4, v5);
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_pulseRing, @selector(layer));
    r47 = DYMsg(r46, @selector(setBorderColor:), r45);
    r48 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_pulseRing, @selector(layer));
    r49 = DYMsg(r48, @selector(setCornerRadius:), 38);
    r50 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_pulseRing);
    r51 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_avatarView = r51;
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_pulseRing, v3);
    r53 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_avatarView, @selector(setBackgroundColor:), r52);
    r54 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r55 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r56 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r57 = DYMsg(r56, @selector(setCornerRadius:), 27);
    r58 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_avatarView);
    r59 = DYMsg(r1, @selector(loadCurrentUserAvatar));
    r60 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost = r60;
    r61 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r62 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost, @selector(setBackgroundColor:), r61);
    r63 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost);
    r64 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringGrad = r64;
    r65 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringGrad, @selector(setStartPoint:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost);
    r66 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringGrad, @selector(setEndPoint:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost);
    r67 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost, v3, v4, v5);
    r68 = DYMsg(r67, @selector(CGColor));
    r69 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost, v3, v4, v5);
    r70 = DYMsg(r69, @selector(CGColor));
    r71 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost, v3, v4, v5);
    r72 = DYMsg(r71, @selector(CGColor));
    r73 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost, v3, v4, v5);
    r74 = DYMsg(r73, @selector(CGColor));
    r75 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    r76 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringGrad, @selector(setColors:), r75);
    r77 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringGrad, @selector(setLocations:), @[@(0.14), @(0.38), @(0.62), @(0.86)]);
    r78 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringArc = r78;
    r79 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r80 = DYMsg(r79, @selector(CGColor));
    r81 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringArc, @selector(setFillColor:), r80);
    r82 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r83 = DYMsg(r82, @selector(CGColor));
    r84 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringArc, @selector(setStrokeColor:), r83);
    r85 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringArc, @selector(setLineWidth:), r83);
    r86 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringArc, @selector(setLineCap:), DYVal(kCALineCapRound));
    r87 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringArc, @selector(setStrokeStart:), DYVal(kCALineCapRound));
    r88 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringArc, @selector(setStrokeEnd:), DYVal(kCALineCapRound));
    r89 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringGrad, @selector(setMask:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringArc);
    r90 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringHost, @selector(layer));
    r91 = DYMsg(r90, @selector(addSublayer:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_ringGrad);
    r92 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer = r92;
    r93 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r94 = DYMsg(r93, @selector(CGColor));
    r95 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer, @selector(setFillColor:), r94);
    if (r6 != 2) goto label_0x47ac3c;
    r96 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x47ac54;

label_0x47ac3c: ;
    r97 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r98 = DYMsg(r97, @selector(CGColor));
    r99 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer, @selector(setStrokeColor:), r98);
    r100 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer, @selector(setLineWidth:), r98);
    r101 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer, @selector(setLineCap:), DYVal(kCALineCapRound));
    r102 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer, @selector(setLineJoin:), DYVal(kCALineJoinRound));
    r103 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer, @selector(setStrokeEnd:), DYVal(kCALineJoinRound));
    r104 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(layer));
    r105 = DYMsg(r104, @selector(addSublayer:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer);
    r106 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_titleLabel = r106;
    r107 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_checkLayer, v3);
    r108 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_titleLabel, @selector(setFont:), r107);
    if (r6 != 2) goto label_0x47ad0c;
    r109 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x47ad24;

label_0x47ad0c: ;
    r110 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r111 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_titleLabel, @selector(setTextColor:), r110);
    r112 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_titleLabel, @selector(setTextAlignment:), 1);
    r113 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_titleLabel);
    r114 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_subLabel = r114;
    r115 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_titleLabel, v3);
    r116 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_subLabel, @selector(setFont:), r115);
    if (r6 != 2) goto label_0x47ad94;
    r117 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r115, v3);
    goto label_0x47adb4;

label_0x47ad94: ;
    r118 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r119 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_subLabel, @selector(setTextColor:), r118);
    r120 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_subLabel, @selector(setTextAlignment:), 1);
    r121 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_subLabel, @selector(setNumberOfLines:), 2);
    r122 = DYMsg(((DIFollowProgressOverlayView *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DIFollowProgressOverlayView *)(id)DYVal(r1))->_subLabel);
    if (stack_chk_guard != stack_chk_guard) goto label_0x47ade0;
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
    r1 = DYCallSDK(NSSelectorFromString, @"sharedService", v30);
    r2 = DYCallSDK(NSSelectorFromString, @"currentLoginUser", v30);
    if (!DYCallSDK(NSClassFromString, @"AWEUserService")) goto label_0x47af7c;
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEUserService"), r1);
    if (!(r3 & 1)) goto label_0x47af7c;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserService"), r1, v2);
    if (!r4) goto label_0x47af78;
    r5 = DYCallSDK(objc_opt_respondsToSelector, r4, r2);
    if (!(r5 & 1)) goto label_0x47af78;
    r6 = DYMsg(r4, r2, v2);
    if (!r6) goto label_0x47b030;
    r7 = DYMsg(@[@"avatarThumb", @"avatarMedium", @"avatarLarger"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r7) goto label_0x47af70;

label_0x47aea8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x47aeb8;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"avatarThumb", @"avatarMedium", @"avatarLarger"]);

label_0x47aeb8: ;
    r9 = DYCallSDK(NSSelectorFromString, v8[0]);
    r10 = DYCallSDK(objc_opt_respondsToSelector, r6, r9);
    if (!(r10 & 1)) goto label_0x47af58;
    r11 = DYMsg(r6, r9, v2);
    if (!r11) goto label_0x47af54;
    r12 = DYCallSDK(NSSelectorFromString, @"originURLList", r9);
    r13 = DYCallSDK(objc_opt_respondsToSelector, r11, r12);
    if (!(r13 & 1)) goto label_0x47af54;
    r14 = DYMsg(r11, r12, v2);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x47af50;
    r17 = DYMsg(r14, @selector(firstObject));
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if ((r19 & 1)) goto label_0x47b03c;
    if ((0 + 1) < r7) goto label_0x47aeac;
    r20 = DYMsg(@[@"avatarThumb", @"avatarMedium", @"avatarLarger"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r20) goto label_0x47aea8;

label_0x47af70: ;
    goto label_0x47b058;

label_0x47af7c: ;
    r21 = DYMsg(0, @selector(length));
    if (!r21) goto label_0x47b01c;
    r22 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), 0);
    if (!r22) goto label_0x47b018;
    *&local_0x80 = /* weak */ self;
    r23 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r24 = DYMsg(r23, @selector(dataTaskWithURL:completionHandler:), r22, &local_0x18);
    r25 = DYMsg(r24, @selector(resume));
    if (stack_chk_guard != &hook_or_fn_0x47c3a0) goto label_0x47b068;
    return;

label_0x47b030: ;
    goto label_0x47b058;

label_0x47b03c: ;
    r26 = DYMsg(r14, @selector(firstObject));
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
    r28 = DYCallSDK(objc_begin_catch, r27);
    r29 = DYCallSDK(objc_end_catch, r28);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIFollowProgressOverlayView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(cardView));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake((d0 + -228), -228, 266, 228));
    r8 = DYMsg(self, @selector(ringHost));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(99, 36, 68, 228));
    r10 = DYMsg(self, @selector(avatarView));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(106, 43, 54, 228));
    r12 = DYMsg(self, @selector(avatarView));
    r13 = DYMsg(r12, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 27);
    r15 = DYMsg(self, @selector(pulseRing));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(95, 32, 76, 228));
    r17 = DYMsg(self, @selector(ringHost));
    r18 = DYMsg(r17, @selector(bounds));
    r19 = DYMsg(self, @selector(ringGrad));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(95, 32, 76, 228));
    r21 = DYMsg(self, @selector(ringHost));
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYMsg(self, @selector(ringArc));
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(95, 32, 76, 228));
    r25 = DYMsg(self, @selector(ringHost));
    r26 = DYMsg(r25, @selector(bounds));
    r27 = DYCallSDK(CGRectInset, r26, @selector(layoutSubviews));
    r28 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), v2);
    r29 = DYMsg(r28, @selector(CGPath));
    r30 = DYMsg(self, @selector(ringArc));
    r31 = DYMsg(r30, @selector(setPath:), r29);
    r32 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r33 = DYMsg(r32, @selector(moveToPoint:), r29);
    r34 = DYMsg(r32, @selector(addLineToPoint:), r29);
    r35 = DYMsg(r32, @selector(addLineToPoint:), r29);
    r36 = DYMsg(r32, @selector(CGPath));
    r37 = DYMsg(self, @selector(checkLayer));
    r38 = DYMsg(r37, @selector(setPath:), r36);
    r39 = DYMsg(self, @selector(titleLabel));
    r40 = DYMsg(r39, @selector(setFrame:), CGRectMake(18, 128, 230, 24));
    r41 = DYMsg(self, @selector(titleLabel));
    r42 = DYMsg(r41, @selector(frame));
    r43 = DYCallSDK(CGRectGetMaxY, r42, @selector(layoutSubviews), r36);
    r44 = DYMsg(self, @selector(subLabel));
    r45 = DYMsg(r44, @selector(setFrame:), CGRectMake(20, 8, 226, 40));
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
    r1 = DYMsg(showInWindow, @selector(bounds));
    r2 = DYMsg(self, @selector(setFrame:), CGRectMake(showInWindow, d1, d2, d3));
    r3 = DYMsg(self, @selector(setNeedsLayout));
    r4 = DYMsg(self, @selector(layoutIfNeeded));
    r5 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r6 = DYMsg(r5, @selector(setFromValue:), @(0.0));
    r7 = DYMsg(r5, @selector(setToValue:), @(6.283185307179586));
    r8 = DYMsg(r5, @selector(setDuration:), @(6.283185307179586));
    r9 = DYMsg(r5, @selector(setRepeatCount:), @(6.283185307179586));
    r10 = DYMsg(r5, @selector(setRemovedOnCompletion:), 0);
    r11 = DYMsg(self, @selector(ringHost));
    r12 = DYMsg(r11, @selector(layer));
    r13 = DYMsg(r12, @selector(addAnimation:forKey:), r5, @"di_auth_spin");
    r14 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.scale");
    r15 = DYMsg(r14, @selector(setFromValue:), @(0.96));
    r16 = DYMsg(r14, @selector(setToValue:), @(1.26));
    r17 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r18 = DYMsg(r17, @selector(setFromValue:), @(0.65));
    r19 = DYMsg(r17, @selector(setToValue:), @(0.0));
    r20 = DYMsg(objc_getClass("CAAnimationGroup"), @selector(animation));
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 2);
    r22 = DYMsg(r20, @selector(setAnimations:), r21);
    r23 = DYMsg(r20, @selector(setDuration:), r21);
    r24 = DYMsg(r20, @selector(setRepeatCount:), r21);
    r25 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseOut));
    r26 = DYMsg(r20, @selector(setTimingFunction:), r25);
    r27 = DYMsg(r20, @selector(setRemovedOnCompletion:), 0);
    r28 = DYMsg(self, @selector(pulseRing));
    r29 = DYMsg(r28, @selector(layer));
    r30 = DYMsg(r29, @selector(addAnimation:forKey:), r20, @"di_auth_pulse");
    r31 = DYMsg(self, @selector(setAlpha:), 0.0);
    r32 = DYCallSDK(CGAffineTransformMakeScale, r31, v30, r20, @"di_auth_pulse");
    r33 = DYMsg(self, @selector(cardView));
    r34 = DYMsg(r33, @selector(setTransform:), &local_0x30);
    r35 = DYMsg(showInWindow, @selector(addSubview:), self);
    r36 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x47b660;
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
    r1 = DYMsg(self, @selector(cardView));
    r2 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), r1, 0x500000, &local_0x8, 0, v6);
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
    r1 = DYMsg(objc_getClass("UINotificationFeedbackGenerator"), @selector(new));
    r2 = DYMsg(r1, @selector(notificationOccurred:), 0);
    r3 = DYMsg(self, @selector(ringHost));
    r4 = DYMsg(r3, @selector(layer));
    r5 = DYMsg(r4, @selector(removeAnimationForKey:), @"di_auth_spin");
    r6 = DYMsg(self, @selector(pulseRing));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(removeAnimationForKey:), @"di_auth_pulse");
    r9 = DYMsg(self, @selector(pulseRing));
    r10 = DYMsg(r9, @selector(setHidden:), 1);
    r11 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), (v29 - 0xf0), sub);
    r12 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"strokeEnd");
    r13 = DYMsg(r12, @selector(setFromValue:), @(0.76));
    r14 = DYMsg(r12, @selector(setToValue:), @(1.0));
    r15 = DYMsg(r12, @selector(setDuration:), @(1.0));
    r16 = DYMsg(self, @selector(ringArc));
    r17 = DYMsg(r16, @selector(setStrokeEnd:), @(1.0));
    r18 = DYMsg(self, @selector(ringArc));
    r19 = DYMsg(r18, @selector(addAnimation:forKey:), r12, @"close");
    r20 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"strokeEnd");
    r21 = DYMsg(r20, @selector(setFromValue:), @(0.0));
    r22 = DYMsg(r20, @selector(setToValue:), @(1.0));
    r23 = DYMsg(r20, @selector(setDuration:), @(1.0));
    r24 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseOut));
    r25 = DYMsg(r20, @selector(setTimingFunction:), r24);
    r26 = DYMsg(self, @selector(checkLayer));
    r27 = DYMsg(r26, @selector(setStrokeEnd:), r24);
    r28 = DYMsg(self, @selector(checkLayer));
    r29 = DYMsg(r28, @selector(addAnimation:forKey:), r20, @"check");
    r30 = DYMsg(self, @selector(ringHost));
    r31 = DYMsg(r30, @selector(center));
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r20, @"check", completion, v5);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r20, @"check", completion, v5);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r20, @"check", completion, v5);
    r35 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r20, @"check", completion, v5);
    r36 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 4);

label_0x47ba5c: ;
    if (0 == 14) goto label_0x47bb8c;
    r37 = DYMsg(objc_getClass("UIView"), @selector(new));
    r38 = DYMsg(r37, @selector(setFrame:), CGRectMake(4, 6, d2, d3));
    r39 = DYMsg(r37, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 4);
    r41 = DYMsg(r36, @selector(count));
    r42 = DYMsg(r36, @selector(objectAtIndexedSubscript:), v2);
    r43 = DYMsg(r37, @selector(setBackgroundColor:), r42);
    r44 = DYMsg(self, @selector(cardView));
    r45 = DYMsg(r44, @selector(addSubview:), r37);
    r46 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20000, &local_0x138, &local_0x110, v5, v6);
    goto label_0x47ba5c;

label_0x47bb8c: ;
    r47 = DYMsg(self, @selector(setStageText:sub:), &hook_or_fn_0x47c2b0, (0 + 1));
    r48 = DYCallSDK(CGAffineTransformMakeScale, r47, &hook_or_fn_0x47c2b0, (0 + 1));
    r49 = DYMsg(self, @selector(ringHost));
    r50 = DYMsg(r49, @selector(setTransform:), &local_0xb0);
    r51 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x88, 0, v5, v6, v7, 0x5c0000);
    *&local_0xb0 = /* weak */ self;
    r52 = DYCallSDK(dispatch_time, 0, 0x566d3e80, 0, &local_0x88);
    r53 = DYCallSDK(dispatch_after, r52, dispatch_main_q, &local_0x58, &local_0x88);
    if (stack_chk_guard != &hook_or_fn_0x47c1a8) goto label_0x47bcb8;
    return;

label_0x47bcb8: ;
    return;
}

// [0x47bcbc..0x47bdd0]
- (void)playFailureWithTitle:(id)title sub:(id)sub completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x38, local_0x8;
    r1 = DYMsg(objc_getClass("UINotificationFeedbackGenerator"), @selector(new));
    r2 = DYMsg(r1, @selector(notificationOccurred:), 2);
    r3 = DYMsg(self, @selector(ringHost));
    r4 = DYMsg(r3, @selector(layer));
    r5 = DYMsg(r4, @selector(removeAnimationForKey:), @"di_auth_spin");
    r6 = DYMsg(self, @selector(pulseRing));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(removeAnimationForKey:), @"di_auth_pulse");
    r9 = DYMsg(self, @selector(pulseRing));
    r10 = DYMsg(r9, @selector(setHidden:), 1);
    r11 = DYMsg(self, @selector(setStageText:sub:), title, sub);
    *&local_0x38 = /* weak */ self;
    r12 = DYCallSDK(dispatch_time, 0, 0x5f5e1000, title, sub);
    r13 = DYCallSDK(dispatch_after, r12, dispatch_main_q, &local_0x8, sub);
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


@end
