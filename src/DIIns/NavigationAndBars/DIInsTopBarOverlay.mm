// ============================================================================
//  DIInsTopBarOverlay.mm
//  Subsystem : DIIns / NavigationAndBars
//  Hierarchy : DIInsTopBarOverlay : UIView
//  Layout    : Binary Class @ 0x887b18 | Instance Size: 64 bytes
//  Members   : 8 ivars, 8 properties, 30 methods, 10 helper/hook funcs
//  Pref Keys : DYInsTopBarGlassStyle, DYInsTopBarSideBarMode
//  Class Refs: AWEOpenURLMessage, AWERouter, NSArray, NSCharacterSet, NSMutableArray, NSNotificationCenter, NSNumber, NSRegularExpression (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3d6a58..0x3d6b8c] // Refs: AWEOpenURLMessage, AWERouter
DYVal hook_or_fn_0x3d6a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8, w1;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3d6b5c;
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x3d6a88;
    goto label_0x3d6a94;
    if (!DYCallSDK(NSClassFromString, @"AWEOpenURLMessage")) goto label_0x3d6b6c;
    r2 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x3d6b5c;

label_0x3d6ab8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3d6ac8;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);
    r4 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r5 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEOpenURLMessage"), r4);
    if (!(r5 & 1)) goto label_0x3d6b20;
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOpenURLMessage"), @selector(methodSignatureForSelector:), r4);
    if (!r6) goto label_0x3d6b2c;
    r7 = DYMsg(r6, @selector(methodReturnType));
    if (!r7) goto label_0x3d6b2c;
    if ((*DYVal(r7)) == 0x63) goto label_0x3d6b10;
    if ((*DYVal(r7)) != 0x42) goto label_0x3d6b2c;
    r8 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOpenURLMessage"), r4, arg0);
    if ((r8 & 1)) goto label_0x3d6b68;
    if ((0 + 1) < r2) goto label_0x3d6abc;
    goto label_0x3d6b50;
    r9 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOpenURLMessage"), r8, arg0);
    goto label_0x3d6b64;
    goto label_0x3d6b3c;

label_0x3d6b3c: ;
    if (w1 != 1) goto label_0x3d6b88;
    r10 = DYCallSDK(objc_begin_catch);
    r11 = DYCallSDK(objc_end_catch, r10);
    goto label_0x3d6b20;
    r12 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x3d6ab8;

label_0x3d6b5c: ;
    goto label_0x3d6b6c;

label_0x3d6b68: ;
    if (stack_chk_guard != v8) goto label_0x3d6b84;
    return 1;

label_0x3d6b84: ;

label_0x3d6b88: ;
    r13 = __Unwind_Resume();

label_0x3d6a88: ;
label_0x3d6a94: ;
label_0x3d6abc: ;
label_0x3d6ac8: ;
label_0x3d6b10: ;
label_0x3d6b20: ;
label_0x3d6b2c: ;
label_0x3d6b50: ;
label_0x3d6b64: ;
label_0x3d6b6c: ;
    return (DYVal)DYVal();
}

// [0x3d6b8c..0x3d6d44] // Refs: NSArray, NSCharacterSet, NSString, NSURL
DYVal hook_or_fn_0x3d6b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3d6d2c;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.~");
    r3 = DYMsg(arg0, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r2);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://search?keyword=%@&enter_from=homepage_hot&search_from=video_hashtag");
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://search?keyword=%@&enter_from=homepage_hot&search_from=video_hashtag");
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://search?keyword=%@");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x60), 3);
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r8) goto label_0x3d6cbc;

label_0x3d6c8c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3d6c9c;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x3d6a58((*DYVal(v8))[0]);
    if ((r10 & 1)) goto label_0x3d6d18;
    if ((0 + 1) < r8) goto label_0x3d6c90;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r11) goto label_0x3d6c8c;
    r12 = DYMsg(r7, @selector(firstObject));
    r13 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r12);
    if (!r13) goto label_0x3d6d1c;
    r14 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r15 = DYMsg(r14, @selector(openURL:options:completionHandler:), r13, NSDictionary0__struct, 0);
    goto label_0x3d6d1c;

label_0x3d6d18: ;
    if (stack_chk_guard != v8) goto label_0x3d6d40;
    return arg0;

label_0x3d6d40: ;

label_0x3d6c90: ;
label_0x3d6c9c: ;
label_0x3d6cbc: ;
label_0x3d6d1c: ;
label_0x3d6d2c: ;
    return (DYVal)DYVal();
}

// [0x3d6d44..0x3d6d84] // GlobalBlock struct @ 0x74a8b8 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x3d6d44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"[#@][^\\s#@，。！？、；：（）()\\[\\]【】]+", 0, 0);
    g_data_0x88f9c0 = r1;
    return g_data_0x88f9c0;
}

// [0x3d6d84..0x3d6d88]
DYVal hook_or_fn_0x3d6d84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x3d6d88..0x3d6d8c]
DYVal hook_or_fn_0x3d6d88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x3d6d8c..0x3d6d90]
DYVal hook_or_fn_0x3d6d8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x3d6d90..0x3d6d94]
DYVal hook_or_fn_0x3d6d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x3d6d94..0x3d6ee0] // Refs: NSCharacterSet
DYVal hook_or_fn_0x3d6d94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v4;
    if (!arg1) goto label_0x3d6ed4;
    if (!arg3) goto label_0x3d6ed4;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if ((arg2 + arg3) > r1) goto label_0x3d6ed4;
    r2 = DYMsg(arg0[0x20], @selector(string));
    r3 = DYMsg(r2, @selector(substringWithRange:), arg2);
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x3d6ed0;
    r7 = DYMsg(r5, @selector(hasPrefix:), @"#");
    if ((r7 & 1)) goto label_0x3d6e3c;
    r8 = DYMsg(r5, @selector(hasPrefix:), @"@");
    if (!(r8 & 1)) goto label_0x3d6e54;
    r9 = DYMsg(r5, @selector(substringFromIndex:), 1);
    goto label_0x3d6e5c;

label_0x3d6e5c: ;
    if (arg0[0x48] != 1) goto label_0x3d6e7c;
    r10 = DYMsg(r5, @selector(hasPrefix:), @"@");
    if ((r10 & 1)) goto label_0x3d6e94;
    goto label_0x3d6e8c;
    r11 = DYMsg(r5, @selector(hasPrefix:), @"#");
    if ((r11 & 1)) goto label_0x3d6e94;
    r12 = DYMsg(r5, @selector(hasPrefix:), @"@");
    if ((r12 & 1)) goto label_0x3d6ecc;

label_0x3d6e94: ;
    r13 = DYMsg(r5, @selector(isEqualToString:), arg0[0x28]);
    if ((r13 & 1)) goto label_0x3d6eac;
    r14 = DYMsg(r5, @selector(isEqualToString:), arg0[0x30]);
    if (!r14) goto label_0x3d6ecc;

label_0x3d6eac: ;
    *(arg0[0x38][0x8] + 0x28) = arg1;
    *v4 = 1;

label_0x3d6ed4: ;
    return arg1;

label_0x3d6e3c: ;
label_0x3d6e54: ;
label_0x3d6e7c: ;
label_0x3d6e8c: ;
label_0x3d6ecc: ;
label_0x3d6ed0: ;
    return (DYVal)DYVal();
}

// [0x3d807c..0x3d80c8] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x3d807c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    return r1;
}

// [0x3d80c8..0x3d840c] // Keys: DYInsTopBarGlassStyle | Refs: NSNumber, NSUserDefaults, UIBlurEffect, UIColor
DYVal hook_or_fn_0x3d80c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal v0, v2, v3, v30, v4, v5, w1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x3d82cc;
    r1 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r2 = DYMsg(arg0, @selector(layer));
    r3 = DYMsg(r2, @selector(setCornerRadius:), d0);
    r4 = DYCallSDK(CGRectGetWidth, r2, v30, arg2, arg3);
    if (d0 > 2) goto label_0x3d82cc;
    r5 = DYCallSDK(CGRectGetHeight, r4, v30, arg2, arg3);
    if (d0 > 2) goto label_0x3d82cc;
    r6 = DYMsg(arg0, @selector(superview));
    if (!r6) goto label_0x3d82cc;
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(integerForKey:), @"DYInsTopBarGlassStyle");
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bc79, @"DYInsTopBarGlassStyle", arg3);
    if (!r9) goto label_0x3d81c0;
    r10 = DYMsg(r9, @selector(integerValue));
    if (r10 != ((r8 < 4) ? DYVal(r8 ) : DYVal(0))) goto label_0x3d81c0;
    r11 = hook_or_fn_0x45a5f0(r10, 0x88bc79, @"DYInsTopBarGlassStyle", arg3);
    if ((r11 & 1)) goto label_0x3d82c8;
    r12 = hook_or_fn_0x45f55c(arg0, (((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 3), 0, arg3);
    r13 = DYMsg(arg0, @selector(setClipsToBounds:), 1);
    goto label_0x3d82c8;

label_0x3d81c0: ;
    r14 = hook_or_fn_0x45a5f0();
    if (!r14) goto label_0x3d823c;
    r15 = hook_or_fn_0x038560(r14, 26, 0, 0);
    if (!r15) goto label_0x3d823c;
    r16 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x3d823c;
    r17 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r16, 0, 0);
    if (!(r17 & 1)) goto label_0x3d823c;
    r18 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r16, (((r8 < 4) ? DYVal(r8 ) : DYVal(0)) == 1));
    if (!r18) goto label_0x3d823c;
    if (!((r8 < 4) ? DYVal(r8 ) : DYVal(0))) goto label_0x3d82d8;
    if (((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 1) goto label_0x3d82ec;
    goto label_0x3d8338;

label_0x3d823c: ;
    r19 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 3) ? ((((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 2) ? 16 : (16 + 1)) : 11));
    r20 = DYMsg(arg0, @selector(setEffect:), r19);
    r21 = hook_or_fn_0x45f55c(arg0, (((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 3), 0);
    r22 = DYMsg(arg0, @selector(setAlpha:), 0.62);
    r23 = DYMsg(arg0, @selector(setClipsToBounds:), 1);
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((r8 < 4) ? DYVal(r8 ) : DYVal(0)));
    r25 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bc79, r24, 1);

label_0x3d82cc: ;
    return arg0;

label_0x3d82d8: ;
    goto label_0x3d8338;

label_0x3d82ec: ;
    if (r24 != 2) goto label_0x3d8328;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x3d8344;

label_0x3d8328: ;

label_0x3d8338: ;
    r27 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x3d8344: ;
    r28 = DYMsg((((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 3), @selector(setValue:forKey:), v0, @"tintColor");
    r29 = DYMsg((((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 3), @selector(setValue:forKey:), kCFBooleanTrue, @"interactive");
    r30 = DYMsg(arg0, @selector(setEffect:), (((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 3));
    r31 = DYMsg(arg0, @selector(setAlpha:), 1);
    r32 = DYMsg(arg0, @selector(layer));
    r33 = DYMsg(r32, @selector(setBorderWidth:), 1);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 3), @"interactive");
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(arg0, @selector(layer));
    r37 = DYMsg(r36, @selector(setBorderColor:), r35);
    goto label_0x3d82a0;
    if (w1 != 1) goto label_0x3d8408;
    r38 = DYCallSDK(objc_begin_catch, (((r8 < 4) ? DYVal(r8 ) : DYVal(0)) != 3), r35, @"interactive");
    r39 = DYCallSDK(objc_end_catch, r38, r35, @"interactive");
    goto label_0x3d836c;

label_0x3d8408: ;
    r40 = __Unwind_Resume();

label_0x3d82a0: ;
label_0x3d82c8: ;
label_0x3d836c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsTopBarOverlay

@implementation DIInsTopBarOverlay

// [0x3d6ee0..0x3d71b4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTopBarOverlay")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3d719c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsTopBarOverlay *)(id)DYVal(r1))->_plusBtn = r4;
    r5 = DYMsg(((DIInsTopBarOverlay *)(id)DYVal(r1))->_plusBtn, @selector(setAccessibilityLabel:), @"拍摄");
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    if (!r6) goto label_0x3d6f80;
    goto label_0x3d6f94;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r8 = hook_or_fn_0x41aee8(r7, @selector(initWithFrame:), @"拍摄");
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"plus|%@|%.1.0f");
    r10 = hook_or_fn_0x41afb8(r8, @selector(initWithFrame:), @"plus|%@|%.1.0f");
    r11 = DYMsg(r10, @selector(objectForKey:), r9);
    if (!r11) goto label_0x3d7000;
    goto label_0x3d7050;
    r12 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_19_0x60d836.png */ &kAsset_0x60d836, 184, r9);
    r13 = hook_or_fn_0x41b1a4(r12, r7, 1);
    if (!r13) goto label_0x3d7050;
    r14 = hook_or_fn_0x41afb8(r12, r7, 1);
    r15 = DYMsg(r14, @selector(setObject:forKey:), r13, r9);
    r16 = DYMsg(((DIInsTopBarOverlay *)(id)DYVal(r1))->_plusBtn, @selector(setImage:forState:), r13, 0);
    r17 = DYMsg(((DIInsTopBarOverlay *)(id)DYVal(r1))->_plusBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handlePlusTap), 64);
    r18 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handlePlusLongPress:));
    r19 = DYMsg(r18, @selector(setMinimumPressDuration:), r1);
    r20 = DYMsg(((DIInsTopBarOverlay *)(id)DYVal(r1))->_plusBtn, @selector(addGestureRecognizer:), r18);
    r21 = DYMsg(r1, @selector(addSubview:), ((DIInsTopBarOverlay *)(id)DYVal(r1))->_plusBtn);
    r22 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsTopBarOverlay *)(id)DYVal(r1))->_titleGroupView = r22;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r24 = DYMsg(((DIInsTopBarOverlay *)(id)DYVal(r1))->_titleGroupView, @selector(setBackgroundColor:), r23);
    r25 = DYMsg(r1, @selector(addSubview:), ((DIInsTopBarOverlay *)(id)DYVal(r1))->_titleGroupView);
    r26 = hook_or_fn_0x4588b8(r25, r7, ((DIInsTopBarOverlay *)(id)DYVal(r1))->_titleGroupView, @selector(handlePlusLongPress:));
    r27 = DYMsg(r1, @selector(makeTitleButton:action:), r26, @selector(handleReelsTap));
    ((DIInsTopBarOverlay *)(id)DYVal(r1))->_reelsBtn = r27;
    r28 = DYMsg(((DIInsTopBarOverlay *)(id)DYVal(r1))->_titleGroupView, @selector(addSubview:), ((DIInsTopBarOverlay *)(id)DYVal(r1))->_reelsBtn);
    r29 = hook_or_fn_0x458964(r28, r7, ((DIInsTopBarOverlay *)(id)DYVal(r1))->_reelsBtn, @selector(handleReelsTap));
    r30 = DYMsg(r1, @selector(makeTitleButton:action:), r29, @selector(handleFriendsTap));
    ((DIInsTopBarOverlay *)(id)DYVal(r1))->_friendsBtn = r30;
    r31 = DYMsg(((DIInsTopBarOverlay *)(id)DYVal(r1))->_titleGroupView, @selector(addSubview:), ((DIInsTopBarOverlay *)(id)DYVal(r1))->_friendsBtn);
    r32 = DYMsg(r1, @selector(setTitlesHidden:animated:), g_data_0x88bedb, 0);
    r33 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r34 = DYMsg(r33, @selector(addObserver:selector:name:object:), r1, @selector(handleRepostToastVisibility:), @"DIInsRepostToastVisibilityChanged", 0);

label_0x3d719c: ;
    return r1;

label_0x3d6f80: ;
label_0x3d6f94: ;
label_0x3d7000: ;
label_0x3d7050: ;
    return (id)DYVal();
}

// [0x3d71b4..0x3d7204]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTopBarOverlay")), @selector(dealloc));
    return;
}

// [0x3d7204..0x3d724c]
- (void)handleRepostToastVisibility:(id)handleRepostToastVisibility {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(handleRepostToastVisibility, @selector(object));
    r2 = DYMsg(r1, @selector(boolValue));
    r3 = DYMsg(self, @selector(setToastCovering:), r2);
    r4 = DYMsg(self, @selector(titlesHidden));
    DYMsg(self, @selector(setTitlesHidden:animated:), r4, 1);
    return;
}

// [0x3d724c..0x3d72cc]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTopBarOverlay")), @selector(hitTest:withEvent:), hitTest, withEvent);
    if (r1 == self) goto label_0x3d72b8;
    r2 = DYMsg(self, @selector(titleGroupView));
    if (r1 == r2) goto label_0x3d72b8;
    goto label_0x3d72bc;

label_0x3d72b8: ;
    return 0;

label_0x3d72bc: ;
    return (id)DYVal();
}

// [0x3d72cc..0x3d7460]
- (id)makeTitleButton:(id)makeTitleButton action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, action);
    r3 = DYMsg(r1, @selector(titleLabel));
    r4 = DYMsg(r3, @selector(setFont:), r2);
    r5 = DYMsg(r1, @selector(setTitle:forState:), makeTitleButton, 0);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r7 = DYMsg(r1, @selector(setTitleColor:forState:), r6, 0);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(r1, @selector(titleLabel));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowColor:), r9);
    r13 = DYMsg(r1, @selector(titleLabel));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowOpacity:), r9);
    r16 = DYMsg(r1, @selector(titleLabel));
    r17 = DYMsg(r16, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowRadius:), r9);
    r19 = DYMsg(r1, @selector(titleLabel));
    r20 = DYMsg(r19, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowOffset:), r9);
    r22 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, action, 64);
    return r1;
}

// [0x3d7460..0x3d752c]
- (void)setTitlesHidden:(BOOL)titlesHidden animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x30;
    DYVal v2, v5, v6;
    self->_titlesHidden = titlesHidden;
    if ((titlesHidden & 1)) goto label_0x3d749c;
    r1 = DYMsg(self, @selector(toastCovering));

label_0x3d749c: ;
    r2 = DYMsg(self, @selector(setUserInteractionEnabled:), v2);
    r3 = DYMsg(self, @selector(transform));
    r4 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x30);
    if ((r4 & 1)) goto label_0x3d74c8;
    r5 = DYMsg(self, @selector(setTransform:), &local_0x30);
    r6 = DYMsg(self, @selector(alpha));
    if (CGAffineTransformIdentity[0x20] > 0.005) goto label_0x3d7524;
    if (!animated) goto label_0x3d7520;
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x0, 0, v5, v6);
    goto label_0x3d7524;
    r8 = DYMsg(self, @selector(setAlpha:), 0.24);

label_0x3d7524: ;
    return;

label_0x3d74c8: ;
label_0x3d7520: ;
    return;
}

// [0x3d752c..0x3d7710]
- (id)findTopItemMatching:(id)findTopItemMatching {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(hostContainer));
    r2 = hook_or_fn_0x3cd778(r1, @"segmentControlView", findTopItemMatching);
    if (!r2) goto label_0x3d7584;
    goto label_0x3d75dc;

label_0x3d7584: ;
    r3 = DYMsg(r2, @selector(hostContainer));
    r4 = hook_or_fn_0x3cd778(r3, @"middleContainer");
    if (!r4) goto label_0x3d75c0;
    goto label_0x3d75d4;

label_0x3d75c0: ;
    r5 = DYMsg(r4, @selector(hostContainer));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = hook_or_fn_0x3d840c(r5, @"AWEHPTopTabItemView", 0, r6);
    r8 = DYMsg(findTopItemMatching, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r8) goto label_0x3d76e4;

label_0x3d7628: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3d7638;
    r9 = DYCallSDK(objc_enumerationMutation, findTopItemMatching);

label_0x3d7638: ;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r10) goto label_0x3d76a4;

label_0x3d7658: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3d7668;
    r11 = DYCallSDK(objc_enumerationMutation, r6);

label_0x3d7668: ;
    r12 = DYMsg(v8[0], @selector(accessibilityLabel));
    r13 = DYMsg(r12, @selector(isEqualToString:), v8[0]);
    if ((r13 & 1)) goto label_0x3d76d4;
    if ((0 + 1) < r10) goto label_0x3d765c;
    r14 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r14) goto label_0x3d7658;
    if ((0 + 1) < r8) goto label_0x3d762c;
    r15 = DYMsg(findTopItemMatching, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r15) goto label_0x3d7628;
    goto label_0x3d76dc;

label_0x3d76dc: ;
    goto label_0x3d76e8;

label_0x3d76e4: ;
    if (stack_chk_guard != v8) goto label_0x3d770c;
    return 0;

label_0x3d770c: ;

label_0x3d75d4: ;
label_0x3d75dc: ;
label_0x3d762c: ;
label_0x3d765c: ;
label_0x3d76a4: ;
label_0x3d76d4: ;
label_0x3d76e8: ;
    return (id)DYVal();
}

// [0x3d7710..0x3d7714]
- (void)handlePlusTap {
    hook_or_fn_0x46a294(self);
    return;
}

// [0x3d7714..0x3d775c]
- (void)handlePlusLongPress:(id)handlePlusLongPress {
    DYVal r1, r2;
    r1 = DYMsg(handlePlusLongPress, @selector(state));
    if (r1 != 1) goto label_0x3d7754;
    if (!(*DYVal(0x88f6b0))) goto label_0x3d7754;
    r2 = hook_or_fn_0x3d3e80((*DYVal(0x88f6b0)), handlePlusLongPress);
    return;

label_0x3d7754: ;
    return;
}

// [0x3d775c..0x3d77d4]
- (void)handleReelsTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x46a30c(self);
    r2 = DYMsg(self, @selector(findTopItemMatching:), @[@"推荐", @"首页"]);
    if (!r2) goto label_0x3d77c0;
    r3 = DYCallSDK(objc_opt_respondsToSelector, r2, @selector(singleTapAction:), @[@"推荐", @"首页"]);
    if (!(r3 & 1)) goto label_0x3d77c0;
    r4 = DYMsg(r2, @selector(singleTap));
    r5 = DYMsg(r2, @selector(singleTapAction:), r4);

label_0x3d77c0: ;
    r6 = DYMsg(self, @selector(updateSelectionHighlight));
    return;
}

// [0x3d77d4..0x3d784c]
- (void)handleFriendsTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(findTopItemMatching:), @[@"朋友", @"关注"]);
    if (!r1) goto label_0x3d783c;
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(singleTapAction:), @[@"朋友", @"关注"]);
    if (!(r2 & 1)) goto label_0x3d783c;
    r3 = DYMsg(r1, @selector(singleTap));
    r4 = DYMsg(r1, @selector(singleTapAction:), r3);
    r5 = DYMsg(self, @selector(updateSelectionHighlight));
    goto label_0x3d7840;

label_0x3d783c: ;
    r6 = hook_or_fn_0x46a3c0();

label_0x3d7840: ;
    return;
}

// [0x3d784c..0x3d7978]
- (void)updateSelectionHighlight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2, v3;
    r1 = DYMsg(self, @selector(findTopItemMatching:), @[@"朋友", @"关注"]);
    if (!r1) goto label_0x3d78a4;
    r2 = hook_or_fn_0x3cd778(r1, @"selected", @[@"朋友", @"关注"]);
    r3 = DYMsg(r2, @selector(boolValue));
    goto label_0x3d78a8;

label_0x3d78a4: ;

label_0x3d78a8: ;
    r4 = hook_or_fn_0x394ea0();
    if (!r4) goto label_0x3d78e4;
    r5 = DYMsg(r4, @selector(colorWithAlphaComponent:), v2);
    goto label_0x3d791c;

label_0x3d78e4: ;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x3d791c: ;
    r8 = DYMsg(self, @selector(reelsBtn));
    r9 = DYMsg(r8, @selector(setTitleColor:forState:), ((0 != 0) ? DYVal(r7 ) : DYVal(r6)), 0);
    r10 = DYMsg(self, @selector(friendsBtn));
    r11 = DYMsg(r10, @selector(setTitleColor:forState:), ((0 != 0) ? DYVal(r6 ) : DYVal(r7)), 0);
    return;
}

// [0x3d7978..0x3d7ecc] // Keys: DYInsTopBarSideBarMode
- (void)syncWithContainer:(id)container {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal v2, v30;
    double d0 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(setHostContainer:), container);
    r2 = DYMsg(container, @selector(bounds));
    r3 = DYCallSDK(CGRectGetMidX, container, v30, container);
    r4 = DYCallSDK(CGRectGetMidY, r3, v30, container);
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYCallSDK(CGRectEqualToRect, r5, v30, container);
    if ((r6 & 1)) goto label_0x3d79dc;
    r7 = DYMsg(self, @selector(setBounds:), container);
    r8 = DYMsg(self, @selector(center));
    if (container > 0.25) goto label_0x3d7a00;
    r9 = DYMsg(self, @selector(center));
    if (container <= 0.25) goto label_0x3d7a08;

label_0x3d7a00: ;
    r10 = DYMsg(self, @selector(setCenter:), v2);
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11);
    r13 = hook_or_fn_0x02c590(@"DYInsTopBarSideBarMode");
    r14 = hook_or_fn_0x45ec6c(r13);
    r15 = DYMsg(self, @selector(plusBtn));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(6, 3, 44, d3));
    if (r13 != 2) goto label_0x3d7a88;
    r17 = DYMsg(self, @selector(plusBtn));
    r18 = DYMsg(r17, @selector(setHidden:), 1);
    r19 = DYMsg(self, @selector(plusBtn));
    r20 = DYMsg(r19, @selector(setAlpha:), 0.0);
    goto label_0x3d7adc;

label_0x3d7a88: ;
    r21 = hook_or_fn_0x45ec6c();
    r22 = DYMsg(self, @selector(plusBtn));
    r23 = DYMsg(r22, @selector(setHidden:), r21);
    r24 = DYMsg(self, @selector(plusBtn));
    r25 = DYMsg(r24, @selector(setAlpha:), 1);
    r26 = hook_or_fn_0x45ec6c(r24, r21);

label_0x3d7adc: ;
    r27 = DYMsg(self, @selector(plusBtn));
    r28 = DYMsg(r27, @selector(setUserInteractionEnabled:), r24);
    r29 = hook_or_fn_0x4588b8(r27, r24);
    r30 = hook_or_fn_0x458964(r29, r24);
    r31 = DYMsg(self, @selector(reelsBtn));
    r32 = DYMsg(r31, @selector(titleForState:), 0);
    r33 = DYMsg(r32, @selector(isEqualToString:), r29);
    if ((r33 & 1)) goto label_0x3d7b64;
    r34 = DYMsg(self, @selector(reelsBtn));
    r35 = DYMsg(r34, @selector(setTitle:forState:), r29, 0);

label_0x3d7b64: ;
    r36 = DYMsg(self, @selector(friendsBtn));
    r37 = DYMsg(r36, @selector(titleForState:), 0);
    r38 = DYMsg(r37, @selector(isEqualToString:), r30);
    if ((r38 & 1)) goto label_0x3d7bb0;
    r39 = DYMsg(self, @selector(friendsBtn));
    r40 = DYMsg(r39, @selector(setTitle:forState:), r30, 0);

label_0x3d7bb0: ;
    r41 = DYMsg(self, @selector(reelsBtn));
    r42 = DYMsg(r41, @selector(titleLabel));
    r43 = DYMsg(r42, @selector(sizeThatFits:), v2);
    r44 = DYMsg(self, @selector(friendsBtn));
    r45 = DYMsg(r44, @selector(titleLabel));
    r46 = DYMsg(r45, @selector(sizeThatFits:), v2);
    if (((d11 + 16) + 36) <= 120) goto label_0x3d7c98;

label_0x3d7c98: ;
    r47 = DYMsg(self, @selector(titleGroupView));
    r48 = DYMsg(r47, @selector(setFrame:), CGRectMake(((d8 - (d9 + d0)) * 0.5), 7, d2, d3));
    r49 = DYMsg(self, @selector(reelsBtn));
    r50 = DYMsg(r49, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r51 = DYMsg(self, @selector(friendsBtn));
    r52 = DYMsg(r51, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r53 = hook_or_fn_0x45ecb0(r51);
    r54 = DYMsg(self, @selector(channelGlassView));
    if (d9 <= 10) goto label_0x3d7d80;
    if (!r53) goto label_0x3d7d80;
    if (!r54) goto label_0x3d7d9c;
    r55 = DYMsg(self, @selector(channelGlassView));
    r56 = DYMsg(r55, @selector(superview));
    if (r56 != self) goto label_0x3d7db4;
    goto label_0x3d7dec;

label_0x3d7d80: ;
    if (!r56) goto label_0x3d7e90;
    r57 = DYMsg(self, @selector(channelGlassView));
    r58 = DYMsg(r57, @selector(setHidden:), 1);
    goto label_0x3d7e8c;

label_0x3d7d9c: ;
    r59 = hook_or_fn_0x3d807c();
    r60 = DYMsg(self, @selector(setChannelGlassView:), r59);

label_0x3d7db4: ;
    r61 = DYMsg(self, @selector(channelGlassView));
    r62 = DYMsg(self, @selector(titleGroupView));
    r63 = DYMsg(self, @selector(insertSubview:belowSubview:), r61, r62);

label_0x3d7dec: ;
    r64 = DYMsg(self, @selector(titleGroupView));
    r65 = DYMsg(r64, @selector(frame));
    r66 = DYCallSDK(CGRectGetMidX, r65);
    r67 = DYMsg(self, @selector(titleGroupView));
    r68 = DYMsg(r67, @selector(frame));
    r69 = DYCallSDK(CGRectGetMidY, r68);
    r70 = DYMsg(self, @selector(channelGlassView));
    r71 = DYMsg(r70, @selector(setHidden:), 0);
    r72 = DYMsg(self, @selector(channelGlassView));
    r73 = hook_or_fn_0x3d80c8(r72, 0);
    r74 = DYMsg(self, @selector(setHidden:), 0);
    r75 = DYMsg(self, @selector(updateSelectionHighlight));
    r76 = DYMsg(self, @selector(titlesHidden));
    if (g_data_0x88bedb == r76) goto label_0x3d7ebc;
    r77 = DYMsg(self, @selector(setTitlesHidden:animated:), g_data_0x88bedb, 0);
    return;

label_0x3d79dc: ;
label_0x3d7a08: ;
label_0x3d7e8c: ;
label_0x3d7e90: ;
label_0x3d7ebc: ;
    return;
}

// [0x3d7ecc..0x3d7ee8]
- (id)hostContainer {
    return self->_hostContainer;
}

// [0x3d7ee8..0x3d7ef8]
- (void)setHostContainer:(id)hostContainer {
    self->_hostContainer = hostContainer;
    return;
}

// [0x3d7ef8..0x3d7f04]
- (id)plusBtn {
    return self->_plusBtn;
}

// [0x3d7f04..0x3d7f30]
- (void)setPlusBtn:(id)plusBtn {
    self->_plusBtn = plusBtn;
    return;
}

// [0x3d7f30..0x3d7f3c]
- (id)channelGlassView {
    return self->_channelGlassView;
}

// [0x3d7f3c..0x3d7f68]
- (void)setChannelGlassView:(id)channelGlassView {
    self->_channelGlassView = channelGlassView;
    return;
}

// [0x3d7f68..0x3d7f74]
- (id)titleGroupView {
    return self->_titleGroupView;
}

// [0x3d7f74..0x3d7fa0]
- (void)setTitleGroupView:(id)titleGroupView {
    self->_titleGroupView = titleGroupView;
    return;
}

// [0x3d7fa0..0x3d7fac]
- (id)reelsBtn {
    return self->_reelsBtn;
}

// [0x3d7fac..0x3d7fd8]
- (void)setReelsBtn:(id)reelsBtn {
    self->_reelsBtn = reelsBtn;
    return;
}

// [0x3d7fd8..0x3d7fe4]
- (id)friendsBtn {
    return self->_friendsBtn;
}

// [0x3d7fe4..0x3d8010]
- (void)setFriendsBtn:(id)friendsBtn {
    self->_friendsBtn = friendsBtn;
    return;
}

// [0x3d8010..0x3d801c]
- (BOOL)titlesHidden {
    return self->_titlesHidden;
}

// [0x3d801c..0x3d8028]
- (void)setTitlesHidden:(BOOL)titlesHidden {
    self->_titlesHidden = titlesHidden;
    return;
}

// [0x3d8028..0x3d8034]
- (BOOL)toastCovering {
    return self->_toastCovering;
}

// [0x3d8034..0x3d8040]
- (void)setToastCovering:(BOOL)toastCovering {
    self->_toastCovering = toastCovering;
    return;
}


@end
