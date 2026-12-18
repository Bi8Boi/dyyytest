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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3d6b5c;
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x3d6a88;
    goto label_0x3d6a94;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage")) goto label_0x3d6b6c;
    r2 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x3d6b5c;

label_0x3d6ab8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3d6ac8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);
    r4 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage"), r4);
    if (!(r5 & 1)) goto label_0x3d6b20;
    r6 = [DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage") methodSignatureForSelector:r4];
    if (!r6) goto label_0x3d6b2c;
    r7 = [(id)r6 methodReturnType];
    if (!r7) goto label_0x3d6b2c;
    if ((*r7) == 0x63) goto label_0x3d6b10;
    if ((*r7) != 0x42) goto label_0x3d6b2c;
    r8 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage"), r4, arg0);
    if ((r8 & 1)) goto label_0x3d6b68;
    if ((0 + 1) < r2) goto label_0x3d6abc;
    goto label_0x3d6b50;
    r9 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage"), r8, arg0);
    goto label_0x3d6b64;
    goto label_0x3d6b3c;

label_0x3d6b3c: ;
    if (w1 != 1) goto label_0x3d6b88;
    r10 = DY_SDK_CALL(objc_begin_catch);
    r11 = DY_SDK_CALL(objc_end_catch, r10);
    goto label_0x3d6b20;
    r12 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x3d6ab8;

label_0x3d6b5c: ;
    goto label_0x3d6b6c;

label_0x3d6b68: ;
    if ((*stack_chk_guard) != v8) goto label_0x3d6b84;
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3d6d2c;
    r2 = [NSCharacterSet characterSetWithCharactersInString:@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.~"];
    r3 = [(id)arg0 stringByAddingPercentEncodingWithAllowedCharacters:r2];
    r4 = [NSString stringWithFormat:@"snssdk1128://search?keyword=%@&enter_from=homepage_hot&search_from=video_hashtag"];
    r5 = [NSString stringWithFormat:@"aweme://search?keyword=%@&enter_from=homepage_hot&search_from=video_hashtag"];
    r6 = [NSString stringWithFormat:@"aweme://search?keyword=%@"];
    r7 = [NSArray arrayWithObjects:(v29 - 0x60) count:3];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r8) goto label_0x3d6cbc;

label_0x3d6c8c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3d6c9c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x3d6a58((*v8)[0]);
    if ((r10 & 1)) goto label_0x3d6d18;
    if ((0 + 1) < r8) goto label_0x3d6c90;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r11) goto label_0x3d6c8c;
    r12 = [(id)r7 firstObject];
    r13 = [NSURL URLWithString:r12];
    if (!r13) goto label_0x3d6d1c;
    r14 = UIApplication.sharedApplication;
    r15 = [(id)r14 openURL:r13 options:NSDictionary0__struct completionHandler:0];
    goto label_0x3d6d1c;

label_0x3d6d18: ;
    if ((*stack_chk_guard) != v8) goto label_0x3d6d40;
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
    r1 = [NSRegularExpression regularExpressionWithPattern:@"[#@][^\\s#@，。！？、；：（）()\\[\\]【】]+" options:0 error:0];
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
    r1 = [arg0[0x20] length];
    if ((arg2 + arg3) hi r1) goto label_0x3d6ed4;
    r2 = [arg0[0x20] string];
    r3 = [(id)r2 substringWithRange:arg2];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x3d6ed0;
    r7 = [(id)r5 hasPrefix:@"#"];
    if ((r7 & 1)) goto label_0x3d6e3c;
    r8 = [(id)r5 hasPrefix:@"@"];
    if (!(r8 & 1)) goto label_0x3d6e54;
    r9 = [(id)r5 substringFromIndex:1];
    goto label_0x3d6e5c;

label_0x3d6e5c: ;
    if (arg0[0x48] != 1) goto label_0x3d6e7c;
    r10 = [(id)r5 hasPrefix:@"@"];
    if ((r10 & 1)) goto label_0x3d6e94;
    goto label_0x3d6e8c;
    r11 = [(id)r5 hasPrefix:@"#"];
    if ((r11 & 1)) goto label_0x3d6e94;
    r12 = [(id)r5 hasPrefix:@"@"];
    if ((r12 & 1)) goto label_0x3d6ecc;

label_0x3d6e94: ;
    r13 = [(id)r5 isEqualToString:arg0[0x28]];
    if ((r13 & 1)) goto label_0x3d6eac;
    r14 = [(id)r5 isEqualToString:arg0[0x30]];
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
    r1 = [[UIVisualEffectView alloc] initWithEffect:0];
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setClipsToBounds:1];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerCurve:(*kCACornerCurveContinuous)];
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
    r1 = [(id)arg0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r2 = [(id)arg0 layer];
    r3 = [(id)r2 setCornerRadius:d0];
    r4 = DY_SDK_CALL(CGRectGetWidth, r2, v30, arg2, arg3);
    if (d0 > 2) goto label_0x3d82cc;
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, v30, arg2, arg3);
    if (d0 > 2) goto label_0x3d82cc;
    r6 = [(id)arg0 superview];
    if (!r6) goto label_0x3d82cc;
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 integerForKey:@"DYInsTopBarGlassStyle"];
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bc79, @"DYInsTopBarGlassStyle", arg3);
    if (!r9) goto label_0x3d81c0;
    r10 = [(id)r9 integerValue];
    if (r10 != ((r8 < 4) ? r8 : 0)) goto label_0x3d81c0;
    r11 = hook_or_fn_0x45a5f0(r10, 0x88bc79, @"DYInsTopBarGlassStyle", arg3);
    if ((r11 & 1)) goto label_0x3d82c8;
    r12 = hook_or_fn_0x45f55c(arg0, (((r8 < 4) ? r8 : 0) != 3), 0, arg3);
    r13 = [(id)arg0 setClipsToBounds:1];
    goto label_0x3d82c8;

label_0x3d81c0: ;
    r14 = hook_or_fn_0x45a5f0();
    if (!r14) goto label_0x3d823c;
    r15 = hook_or_fn_0x038560(r14, 26, 0, 0);
    if (!r15) goto label_0x3d823c;
    r16 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x3d823c;
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r16, 0, 0);
    if (!(r17 & 1)) goto label_0x3d823c;
    r18 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r16, (((r8 < 4) ? r8 : 0) == 1));
    if (!r18) goto label_0x3d823c;
    if (!((r8 < 4) ? r8 : 0)) goto label_0x3d82d8;
    if (((r8 < 4) ? r8 : 0) != 1) goto label_0x3d82ec;
    goto label_0x3d8338;

label_0x3d823c: ;
    r19 = [UIBlurEffect effectWithStyle:((((r8 < 4) ? r8 : 0) != 3) ? ((((r8 < 4) ? r8 : 0) != 2) ? 16 : (16 + 1)) : 11)];
    r20 = [(id)arg0 setEffect:r19];
    r21 = hook_or_fn_0x45f55c(arg0, (((r8 < 4) ? r8 : 0) != 3), 0);
    r22 = [(id)arg0 setAlpha:0.62];
    r23 = [(id)arg0 setClipsToBounds:1];
    r24 = [NSNumber numberWithInteger:((r8 < 4) ? r8 : 0)];
    r25 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bc79, r24, 1);

label_0x3d82cc: ;
    return arg0;

label_0x3d82d8: ;
    goto label_0x3d8338;

label_0x3d82ec: ;
    if (r24 != 2) goto label_0x3d8328;
    r26 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x3d8344;

label_0x3d8328: ;

label_0x3d8338: ;
    r27 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x3d8344: ;
    r28 = [(((r8 < 4) ? r8 : 0) != 3) setValue:v0 forKey:@"tintColor"];
    r29 = [(((r8 < 4) ? r8 : 0) != 3) setValue:kCFBooleanTrue forKey:@"interactive"];
    r30 = [(id)arg0 setEffect:(((r8 < 4) ? r8 : 0) != 3)];
    r31 = [(id)arg0 setAlpha:1];
    r32 = [(id)arg0 layer];
    r33 = [(id)r32 setBorderWidth:1];
    r34 = [UIColor colorWithWhite:(((r8 < 4) ? r8 : 0) != 3) alpha:@"interactive"];
    r35 = [(id)r34 CGColor];
    r36 = [(id)arg0 layer];
    r37 = [(id)r36 setBorderColor:r35];
    goto label_0x3d82a0;
    if (w1 != 1) goto label_0x3d8408;
    r38 = DY_SDK_CALL(objc_begin_catch, (((r8 < 4) ? r8 : 0) != 3), r35, @"interactive");
    r39 = DY_SDK_CALL(objc_end_catch, r38, r35, @"interactive");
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3d719c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIButton buttonWithType:0];
    r1->_plusBtn = r4;
    r5 = [r1->_plusBtn setAccessibilityLabel:@"拍摄"];
    r6 = [UIColor whiteColor];
    if (!r6) goto label_0x3d6f80;
    goto label_0x3d6f94;
    r7 = [UIColor whiteColor];
    r8 = hook_or_fn_0x41aee8(r7, @selector(initWithFrame:), @"拍摄");
    r9 = [NSString stringWithFormat:@"plus|%@|%.1f"];
    r10 = hook_or_fn_0x41afb8(r8, @selector(initWithFrame:), @"plus|%@|%.1f");
    r11 = [(id)r10 objectForKey:r9];
    if (!r11) goto label_0x3d7000;
    goto label_0x3d7050;
    r12 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_19_0x60d836.png */ &kAsset_0x60d836, 184, r9);
    r13 = hook_or_fn_0x41b1a4(r12, r7, 1);
    if (!r13) goto label_0x3d7050;
    r14 = hook_or_fn_0x41afb8(r12, r7, 1);
    r15 = [(id)r14 setObject:r13 forKey:r9];
    r16 = [r1->_plusBtn setImage:r13 forState:0];
    r17 = [r1->_plusBtn addTarget:r1 action:@selector(handlePlusTap) forControlEvents:64];
    r18 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handlePlusLongPress:)];
    r19 = [(id)r18 setMinimumPressDuration:r1];
    r20 = [r1->_plusBtn addGestureRecognizer:r18];
    r21 = [(id)r1 addSubview:r1->_plusBtn];
    r22 = [UIView new];
    r1->_titleGroupView = r22;
    r23 = [UIColor clearColor];
    r24 = [r1->_titleGroupView setBackgroundColor:r23];
    r25 = [(id)r1 addSubview:r1->_titleGroupView];
    r26 = hook_or_fn_0x4588b8(r25, r7, r1->_titleGroupView, @selector(handlePlusLongPress:));
    r27 = [(id)r1 makeTitleButton:r26 action:@selector(handleReelsTap)];
    r1->_reelsBtn = r27;
    r28 = [r1->_titleGroupView addSubview:r1->_reelsBtn];
    r29 = hook_or_fn_0x458964(r28, r7, r1->_reelsBtn, @selector(handleReelsTap));
    r30 = [(id)r1 makeTitleButton:r29 action:@selector(handleFriendsTap)];
    r1->_friendsBtn = r30;
    r31 = [r1->_titleGroupView addSubview:r1->_friendsBtn];
    r32 = [(id)r1 setTitlesHidden:g_data_0x88bedb animated:0];
    r33 = NSNotificationCenter.defaultCenter;
    r34 = [(id)r33 addObserver:r1 selector:@selector(handleRepostToastVisibility:) name:@"DIInsRepostToastVisibilityChanged" object:0];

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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x3d7204..0x3d724c]
- (void)handleRepostToastVisibility:(id)handleRepostToastVisibility {
    DYVal r1, r2, r3, r4;
    r1 = [handleRepostToastVisibility object];
    r2 = [(id)r1 boolValue];
    r3 = [self setToastCovering:r2];
    r4 = [self titlesHidden];
    [self setTitlesHidden:r4 animated:1];
    return;
}

// [0x3d724c..0x3d72cc]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [super hitTest:hitTest withEvent:withEvent];
    if (r1 == self) goto label_0x3d72b8;
    r2 = [self titleGroupView];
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
    r1 = [UIButton buttonWithType:0];
    r2 = [UIFont systemFontOfSize:0 weight:action];
    r3 = [(id)r1 titleLabel];
    r4 = [(id)r3 setFont:r2];
    r5 = [(id)r1 setTitle:makeTitleButton forState:0];
    r6 = [UIColor whiteColor];
    r7 = [(id)r1 setTitleColor:r6 forState:0];
    r8 = [UIColor blackColor];
    r9 = [(id)r8 CGColor];
    r10 = [(id)r1 titleLabel];
    r11 = [(id)r10 layer];
    r12 = [(id)r11 setShadowColor:r9];
    r13 = [(id)r1 titleLabel];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setShadowOpacity:r9];
    r16 = [(id)r1 titleLabel];
    r17 = [(id)r16 layer];
    r18 = [(id)r17 setShadowRadius:r9];
    r19 = [(id)r1 titleLabel];
    r20 = [(id)r19 layer];
    r21 = [(id)r20 setShadowOffset:r9];
    r22 = [(id)r1 addTarget:self action:action forControlEvents:64];
    return r1;
}

// [0x3d7460..0x3d752c]
- (void)setTitlesHidden:(BOOL)titlesHidden animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x30;
    DYVal v2, v5, v6;
    self->_titlesHidden = titlesHidden;
    if ((titlesHidden & 1)) goto label_0x3d749c;
    r1 = [self toastCovering];

label_0x3d749c: ;
    r2 = [self setUserInteractionEnabled:v2];
    r3 = [self transform];
    r4 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x30);
    if ((r4 & 1)) goto label_0x3d74c8;
    r5 = [self setTransform:&local_0x30];
    r6 = [self alpha];
    if (CGAffineTransformIdentity[0x20] > 0.005) goto label_0x3d7524;
    if (!animated) goto label_0x3d7520;
    r7 = [UIView animateWithDuration:6 delay:&local_0x0 options:0 animations:v5 completion:v6];
    goto label_0x3d7524;
    r8 = [self setAlpha:0.24];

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
    r1 = [self hostContainer];
    r2 = hook_or_fn_0x3cd778(r1, @"segmentControlView", findTopItemMatching);
    if (!r2) goto label_0x3d7584;
    goto label_0x3d75dc;

label_0x3d7584: ;
    r3 = [(id)r2 hostContainer];
    r4 = hook_or_fn_0x3cd778(r3, @"middleContainer");
    if (!r4) goto label_0x3d75c0;
    goto label_0x3d75d4;

label_0x3d75c0: ;
    r5 = [(id)r4 hostContainer];
    r6 = [NSMutableArray array];
    r7 = hook_or_fn_0x3d840c(r5, @"AWEHPTopTabItemView", 0, r6);
    r8 = [findTopItemMatching countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r8) goto label_0x3d76e4;

label_0x3d7628: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3d7638;
    r9 = DY_SDK_CALL(objc_enumerationMutation, findTopItemMatching);

label_0x3d7638: ;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r10) goto label_0x3d76a4;

label_0x3d7658: ;
    if ((*v8) == (*v8)) goto label_0x3d7668;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x3d7668: ;
    r12 = [v8[0] accessibilityLabel];
    r13 = [(id)r12 isEqualToString:v8[0]];
    if ((r13 & 1)) goto label_0x3d76d4;
    if ((0 + 1) < r10) goto label_0x3d765c;
    r14 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r14) goto label_0x3d7658;
    if ((0 + 1) < r8) goto label_0x3d762c;
    r15 = [findTopItemMatching countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x3d7628;
    goto label_0x3d76dc;

label_0x3d76dc: ;
    goto label_0x3d76e8;

label_0x3d76e4: ;
    if ((*stack_chk_guard) != v8) goto label_0x3d770c;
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
    r1 = [handlePlusLongPress state];
    if (r1 != 1) goto label_0x3d7754;
    if (!*0x88f6b0) goto label_0x3d7754;
    r2 = hook_or_fn_0x3d3e80(*0x88f6b0, handlePlusLongPress);
    return;

label_0x3d7754: ;
    return;
}

// [0x3d775c..0x3d77d4]
- (void)handleReelsTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x46a30c(self);
    r2 = [self findTopItemMatching:@[@"推荐", @"首页"]];
    if (!r2) goto label_0x3d77c0;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, @selector(singleTapAction:), @[@"推荐", @"首页"]);
    if (!(r3 & 1)) goto label_0x3d77c0;
    r4 = [(id)r2 singleTap];
    r5 = [(id)r2 singleTapAction:r4];

label_0x3d77c0: ;
    r6 = [self updateSelectionHighlight];
    return;
}

// [0x3d77d4..0x3d784c]
- (void)handleFriendsTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self findTopItemMatching:@[@"朋友", @"关注"]];
    if (!r1) goto label_0x3d783c;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(singleTapAction:), @[@"朋友", @"关注"]);
    if (!(r2 & 1)) goto label_0x3d783c;
    r3 = [(id)r1 singleTap];
    r4 = [(id)r1 singleTapAction:r3];
    r5 = [self updateSelectionHighlight];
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
    r1 = [self findTopItemMatching:@[@"朋友", @"关注"]];
    if (!r1) goto label_0x3d78a4;
    r2 = hook_or_fn_0x3cd778(r1, @"selected", @[@"朋友", @"关注"]);
    r3 = [(id)r2 boolValue];
    goto label_0x3d78a8;

label_0x3d78a4: ;

label_0x3d78a8: ;
    r4 = hook_or_fn_0x394ea0();
    if (!r4) goto label_0x3d78e4;
    r5 = [(id)r4 colorWithAlphaComponent:v2];
    goto label_0x3d791c;

label_0x3d78e4: ;
    r6 = [UIColor whiteColor];
    r7 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x3d791c: ;
    r8 = [self reelsBtn];
    r9 = [(id)r8 setTitleColor:((0 != 0) ? r7 : r6) forState:0];
    r10 = [self friendsBtn];
    r11 = [(id)r10 setTitleColor:((0 != 0) ? r6 : r7) forState:0];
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
    r1 = [self setHostContainer:container];
    r2 = container.bounds;
    r3 = DY_SDK_CALL(CGRectGetMidX, container, v30, container);
    r4 = DY_SDK_CALL(CGRectGetMidY, r3, v30, container);
    r5 = [self bounds];
    r6 = DY_SDK_CALL(CGRectEqualToRect, r5, v30, container);
    if ((r6 & 1)) goto label_0x3d79dc;
    r7 = [self setBounds:container];
    r8 = [self center];
    if (container > 0.25) goto label_0x3d7a00;
    r9 = [self center];
    if (container <= 0.25) goto label_0x3d7a08;

label_0x3d7a00: ;
    r10 = [self setCenter:v2];
    r11 = [self bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11);
    r13 = hook_or_fn_0x02c590(@"DYInsTopBarSideBarMode");
    r14 = hook_or_fn_0x45ec6c(r13);
    r15 = [self plusBtn];
    r16 = [(id)r15 setFrame:CGRectMake(6, 3, 44, d3)];
    if (r13 != 2) goto label_0x3d7a88;
    r17 = [self plusBtn];
    r18 = [(id)r17 setHidden:1];
    r19 = [self plusBtn];
    r20 = [(id)r19 setAlpha:0.0];
    goto label_0x3d7adc;

label_0x3d7a88: ;
    r21 = hook_or_fn_0x45ec6c();
    r22 = [self plusBtn];
    r23 = [(id)r22 setHidden:r21];
    r24 = [self plusBtn];
    r25 = [(id)r24 setAlpha:1];
    r26 = hook_or_fn_0x45ec6c(r24, r21);

label_0x3d7adc: ;
    r27 = [self plusBtn];
    r28 = [(id)r27 setUserInteractionEnabled:r24];
    r29 = hook_or_fn_0x4588b8(r27, r24);
    r30 = hook_or_fn_0x458964(r29, r24);
    r31 = [self reelsBtn];
    r32 = [(id)r31 titleForState:0];
    r33 = [(id)r32 isEqualToString:r29];
    if ((r33 & 1)) goto label_0x3d7b64;
    r34 = [self reelsBtn];
    r35 = [(id)r34 setTitle:r29 forState:0];

label_0x3d7b64: ;
    r36 = [self friendsBtn];
    r37 = [(id)r36 titleForState:0];
    r38 = [(id)r37 isEqualToString:r30];
    if ((r38 & 1)) goto label_0x3d7bb0;
    r39 = [self friendsBtn];
    r40 = [(id)r39 setTitle:r30 forState:0];

label_0x3d7bb0: ;
    r41 = [self reelsBtn];
    r42 = [(id)r41 titleLabel];
    r43 = [(id)r42 sizeThatFits:v2];
    r44 = [self friendsBtn];
    r45 = [(id)r44 titleLabel];
    r46 = [(id)r45 sizeThatFits:v2];
    if (((d11 + 16) + 36) <= 120) goto label_0x3d7c98;

label_0x3d7c98: ;
    r47 = [self titleGroupView];
    r48 = [(id)r47 setFrame:CGRectMake(((d8 - (d9 + d0)) * 0.5), 7, d2, d3)];
    r49 = [self reelsBtn];
    r50 = [(id)r49 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r51 = [self friendsBtn];
    r52 = [(id)r51 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r53 = hook_or_fn_0x45ecb0(r51);
    r54 = [self channelGlassView];
    if (d9 <= 10) goto label_0x3d7d80;
    if (!r53) goto label_0x3d7d80;
    if (!r54) goto label_0x3d7d9c;
    r55 = [self channelGlassView];
    r56 = [(id)r55 superview];
    if (r56 != self) goto label_0x3d7db4;
    goto label_0x3d7dec;

label_0x3d7d80: ;
    if (!r56) goto label_0x3d7e90;
    r57 = [self channelGlassView];
    r58 = [(id)r57 setHidden:1];
    goto label_0x3d7e8c;

label_0x3d7d9c: ;
    r59 = hook_or_fn_0x3d807c();
    r60 = [self setChannelGlassView:r59];

label_0x3d7db4: ;
    r61 = [self channelGlassView];
    r62 = [self titleGroupView];
    r63 = [self insertSubview:r61 belowSubview:r62];

label_0x3d7dec: ;
    r64 = [self titleGroupView];
    r65 = [(id)r64 frame];
    r66 = DY_SDK_CALL(CGRectGetMidX, r65);
    r67 = [self titleGroupView];
    r68 = [(id)r67 frame];
    r69 = DY_SDK_CALL(CGRectGetMidY, r68);
    r70 = [self channelGlassView];
    r71 = [(id)r70 setHidden:0];
    r72 = [self channelGlassView];
    r73 = hook_or_fn_0x3d80c8(r72, 0);
    r74 = [self setHidden:0];
    r75 = [self updateSelectionHighlight];
    r76 = [self titlesHidden];
    if (g_data_0x88bedb == r76) goto label_0x3d7ebc;
    r77 = [self setTitlesHidden:g_data_0x88bedb animated:0];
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

// [0x3d8040..0x3d807c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
