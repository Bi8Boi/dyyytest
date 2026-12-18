// ============================================================================
//  DIInsRepostRowView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsRepostRowView : UIView
//  Layout    : Binary Class @ 0x887988 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 24 methods, 8 helper/hook funcs
//  Class Refs: AWEFeedVideoButton, NSCharacterSet, NSDictionary, NSHashTable, NSString, UIButton, UIColor, UIFont (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3cd184..0x3cd268] // Refs: NSString
DYVal hook_or_fn_0x3cd184(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x3cd778(arg0, @"model", arg2, arg3);
    if (!r1) goto label_0x3cd1c4;
    goto label_0x3cd1dc;
    r2 = hook_or_fn_0x3cd778(arg0, @"awemeModel", arg2, arg3);
    r3 = hook_or_fn_0x3cd778(r2, @"itemID", arg2, arg3);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x3cd224;
    r6 = DYMsg(r3, @selector(length));
    if (!r6) goto label_0x3cd224;
    goto label_0x3cd250;

label_0x3cd224: ;
    if (!r2) goto label_0x3cd24c;
    r7 = DYMsg(r3[0xb88], @selector(stringWithFormat:), @"%p");
    goto label_0x3cd250;

label_0x3cd24c: ;
    return 0;

label_0x3cd1c4: ;
label_0x3cd1dc: ;
label_0x3cd250: ;
    return (DYVal)DYVal();
}

// [0x3cd268..0x3cd464] // Refs: AWEFeedVideoButton
DYVal hook_or_fn_0x3cd268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x8;
    DYVal v29, v4;
    double d0 = 0.0;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x3cd2b0;
    if (!(arg3 & 1)) goto label_0x3cd2d4;

label_0x3cd2a8: ;
    goto label_0x3cd2dc;

label_0x3cd2b0: ;
    r2 = hook_or_fn_0x3cd184(arg0);
    if ((arg3 & 1)) goto label_0x3cd2a8;

label_0x3cd2d4: ;
    r3 = hook_or_fn_0x45ede0();

label_0x3cd2dc: ;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, DYCallSDK(NSClassFromString, @"AWEFeedVideoButton"));
    r5 = hook_or_fn_0x45edbc(((r2 != 0) ? DYVal(arg1 ) : DYVal(0)), DYCallSDK(NSClassFromString, @"AWEFeedVideoButton"));
    if (!r5) goto label_0x3cd320;
    r6 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));
    if (!r6) goto label_0x3cd320;
    r7 = hook_or_fn_0x444e6c(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), DYCallSDK(NSClassFromString, @"AWEFeedVideoButton"));
    if (!r7) goto label_0x3cd3cc;
    r8 = hook_or_fn_0x444b5c(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), DYCallSDK(NSClassFromString, @"AWEFeedVideoButton"));
    goto label_0x3cd3d8;
    r9 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));
    if (!r9) goto label_0x3cd338;
    r10 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(copy));
    goto label_0x3cd33c;

label_0x3cd338: ;
    g_data_0x88f6b8 = 0;
    if (!r9) goto label_0x3cd358;

label_0x3cd358: ;
    r11 = DYCallSDK(CACurrentMediaTime);
    g_data_0x88f6d0 = d0;
    g_data_0x88bed1 = 1;
    r12 = DYCallSDK(dispatch_time, 0, 0x5f5e1000);
    r13 = DYCallSDK(dispatch_after, r12, dispatch_main_q, &local_0x8);
    g_data_0x88bed2 = 1;
    r14 = hook_or_fn_0x3cd4e4(((r2 != 0) ? DYVal(arg1 ) : DYVal(0)), arg0, &local_0x8);
    g_data_0x88bed2 = 0;
    if ((r14 & 1)) goto label_0x3cd444;
    g_data_0x88bed1 = 0;
    g_data_0x88f6c0 = 0;
    goto label_0x3cd444;
    r15 = hook_or_fn_0x44914c(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), arg0, v4);

label_0x3cd3d8: ;
    if (0x88bed0 > 1) goto label_0x3cd444;
    *(v29 - 0x58) = /* weak */ arg0;
    r16 = DYCallSDK(dispatch_time, 0, 0x2faf080);
    r17 = DYCallSDK(dispatch_after, r16, dispatch_main_q, &local_0x30);
    return arg0;

label_0x3cd320: ;
label_0x3cd33c: ;
label_0x3cd3cc: ;
label_0x3cd444: ;
    return (DYVal)DYVal();
}

// [0x3cd464..0x3cd4c0]
DYVal hook_or_fn_0x3cd464(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (arg0[0x30] != 1) goto label_0x3cd48c;
    r1 = hook_or_fn_0x3cdab8(arg0, arg1, arg2, arg3);
    goto label_0x3cd490;

label_0x3cd48c: ;
    r2 = hook_or_fn_0x3cdb14();

label_0x3cd490: ;
    g_data_0x88bed2 = 1;
    r3 = hook_or_fn_0x3cd4e4(arg0[0x20], *(arg0 + 0x28));
    g_data_0x88bed2 = 0;
    if ((r3 & 1)) goto label_0x3cd4b8;
    g_data_0x88bed1 = 0;
    g_data_0x88f6c0 = 0;

label_0x3cd4b8: ;
    return v0;
}

// [0x3cd4c0..0x3cd4e4]
DYVal hook_or_fn_0x3cd4c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (g_data_0x88f6c8 != arg0[0x20]) goto label_0x3cd4e0;
    g_data_0x88bed1 = 0;
    g_data_0x88f6c0 = 0;

label_0x3cd4e0: ;
    return v0;
}

// [0x3cd4e4..0x3cd740]
DYVal hook_or_fn_0x3cd4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v2, w1;
    if (!arg0) goto label_0x3cd574;

label_0x3cd51c: ;
    r1 = DYMsg(arg0, @selector(window));
    if (arg0 == r1) goto label_0x3cd574;
    r2 = hook_or_fn_0x3cd740(arg0, @"AWEBaseElementView");
    if (!r2) goto label_0x3cd558;
    r3 = hook_or_fn_0x3cd778(arg0, @"element");
    if (r3) goto label_0x3cd59c;

label_0x3cd558: ;
    r4 = DYMsg(arg0, @selector(superview));
    if (r4) goto label_0x3cd51c;

label_0x3cd574: ;
    r5 = DYCallSDK(NSSelectorFromString, @"showSharePanel");
    if (!arg1) goto label_0x3cd68c;
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg1, r5);
    if (!(r6 & 1)) goto label_0x3cd68c;
    r7 = DYMsg(arg1, r5, v2);
    goto label_0x3cd69c;
    r8 = DYCallSDK(NSSelectorFromString, @"onShareButtonClicked", r5);
    r9 = DYCallSDK(objc_opt_respondsToSelector, r7, r8);
    if (!(r9 & 1)) goto label_0x3cd5cc;
    r10 = DYMsg(r7, r8, v2);
    goto label_0x3cd69c;
    if (r8 != 1) goto label_0x3cd73c;
    r11 = DYCallSDK(objc_begin_catch, r10, r8);
    r12 = DYCallSDK(objc_end_catch, r11, r8);

label_0x3cd5cc: ;
    r13 = DYCallSDK(NSSelectorFromString, @"onShareTapped");
    r14 = DYCallSDK(objc_opt_respondsToSelector, r7, r13);
    if (!(r14 & 1)) goto label_0x3cd5f8;
    r15 = DYMsg(r7, r13, v2);
    goto label_0x3cd69c;
    if (r13 != 1) goto label_0x3cd73c;
    r16 = DYCallSDK(objc_begin_catch, r15, r13);
    r17 = DYCallSDK(objc_end_catch, r16, r13);
    r18 = hook_or_fn_0x3cd778(r7, @"viewModel");
    if (!r18) goto label_0x3cd578;
    r19 = DYCallSDK(NSSelectorFromString, @"onShareButtonTapped:", @"viewModel");
    r20 = DYCallSDK(objc_opt_respondsToSelector, r18, r19);
    if (!(r20 & 1)) goto label_0x3cd644;
    r21 = DYMsg(r18, r19, arg0);
    goto label_0x3cd660;
    if (r19 != 1) goto label_0x3cd73c;
    r22 = DYCallSDK(objc_begin_catch, r21, r19, arg0);
    r23 = DYCallSDK(objc_end_catch, r22, r19, arg0);

label_0x3cd644: ;
    r24 = DYCallSDK(NSSelectorFromString, @"showSharePanelWithShareButton:");
    r25 = DYCallSDK(objc_opt_respondsToSelector, r18, r24);
    if (!(r25 & 1)) goto label_0x3cd578;
    r26 = DYMsg(r18, r24, arg0);

label_0x3cd660: ;
    goto label_0x3cd720;
    if (w1 != 1) goto label_0x3cd73c;
    r27 = DYCallSDK(objc_begin_catch);
    r28 = DYCallSDK(objc_end_catch, r27);
    goto label_0x3cd578;
    if (w1 != 1) goto label_0x3cd73c;
    r29 = DYCallSDK(objc_begin_catch, r28);
    r30 = DYCallSDK(objc_end_catch, r29);

label_0x3cd68c: ;
    if (!arg0) goto label_0x3cd6a4;
    r31 = hook_or_fn_0x3cd810(arg0);
    if (!(r31 & 1)) goto label_0x3cd6ac;

label_0x3cd69c: ;
    goto label_0x3cd724;

label_0x3cd6a4: ;
    goto label_0x3cd724;

label_0x3cd6ac: ;
    r32 = DYMsg(arg0, @selector(superview));
    if (!r32) goto label_0x3cd71c;

label_0x3cd6cc: ;
    r33 = DYMsg(arg0, @selector(window));
    if (r32 == r33) goto label_0x3cd71c;
    r34 = hook_or_fn_0x3cd810(r32);
    if ((r34 & 1)) goto label_0x3cd660;
    r35 = hook_or_fn_0x3cd740(r32, @"AWEElementStackView");
    if ((r35 & 1)) goto label_0x3cd71c;
    r36 = DYMsg(r32, @selector(superview));
    if (r36) goto label_0x3cd6cc;

label_0x3cd71c: ;
    return 0;

label_0x3cd73c: ;
    r37 = __Unwind_Resume();

label_0x3cd578: ;
label_0x3cd59c: ;
label_0x3cd5f8: ;
label_0x3cd720: ;
label_0x3cd724: ;
    return (DYVal)DYVal();
}

// [0x3cd740..0x3cd778] // Refs: arg1
DYVal hook_or_fn_0x3cd740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!DYCallSDK(NSClassFromString, arg1)) goto label_0x3cd764;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    goto label_0x3cd768;

label_0x3cd764: ;
    return arg0;

label_0x3cd768: ;
    return (DYVal)DYVal();
}

// [0x3cd778..0x3cd810] // Refs: NSDictionary
DYVal hook_or_fn_0x3cd778(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    if (!arg0) goto label_0x3cd7f4;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3cd7f4;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3cd7bc;
    r4 = DYMsg(arg0, @selector(objectForKey:), arg1);
    goto label_0x3cd7dc;
    r5 = DYCallSDK(NSSelectorFromString, arg1, r2, arg1, arg3);
    if (!r5) goto label_0x3cd7f4;
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5, arg1, arg3);
    if (!(r6 & 1)) goto label_0x3cd7f4;
    r7 = DYMsg(arg0, @selector(valueForKey:), arg1);

label_0x3cd7dc: ;
    goto label_0x3cd7f8;
    if (w1 != 1) goto label_0x3cd80c;
    r8 = DYCallSDK(objc_begin_catch);
    r9 = DYCallSDK(objc_end_catch, r8);

label_0x3cd7f4: ;
    return 0;

label_0x3cd80c: ;
    r10 = __Unwind_Resume();

label_0x3cd7bc: ;
label_0x3cd7f8: ;
    return (DYVal)DYVal();
}

// [0x3cd810..0x3cdab8] // Refs: NSCharacterSet, UILongPressGestureRecognizer, UIPanGestureRecognizer
DYVal hook_or_fn_0x3cd810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v8;
    if (!arg0) goto label_0x3cda88;
    r1 = DYMsg(arg0, @selector(gestureRecognizers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r2) goto label_0x3cda90;

label_0x3cd88c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3cd8a0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x3cd8a0: ;
    r4 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r4);
    if ((r5 & 1)) goto label_0x3cda30;
    r6 = DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if ((r7 & 1)) goto label_0x3cda30;
    r8 = hook_or_fn_0x3cd778(v8[0], @"_targets");
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r9) goto label_0x3cda18;

label_0x3cd90c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3cd920;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x3cd920: ;
    r11 = hook_or_fn_0x3cd778(v8[0], @"_target");
    r12 = DYMsg(v8[0], @selector(description));
    r13 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(rangeOfString:), @"action=");
    if (r11 == 0) goto label_0x3cd9f8;
    r14 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(substringFromIndex:), (r13 + @"_target"));
    r15 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @", )>");
    r16 = DYMsg(r14, @selector(rangeOfCharacterFromSet:), r15);
    if (r16 != 9223372036854775807) goto label_0x3cd9c4;
    goto label_0x3cd9d8;

label_0x3cd9c4: ;
    r17 = DYMsg(v0, @selector(substringToIndex:), r14);
    r18 = DYCallSDK(NSSelectorFromString, r17, r14);
    if (!r18) goto label_0x3cd9ec;
    r19 = DYCallSDK(objc_opt_respondsToSelector, r11, r18, r14);
    if ((r19 & 1)) goto label_0x3cda54;
    if ((0 + 1) < r9) goto label_0x3cd914;
    r20 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r20) goto label_0x3cd90c;
    if ((r20 + 1) < r11) goto label_0x3cd894;
    r21 = DYMsg((*DYVal(v8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r21) goto label_0x3cd88c;
    goto label_0x3cda94;
    r22 = DYMsg(r21, @selector(performSelector:withObject:), @"_target", v8[0]);
    goto label_0x3cda94;

label_0x3cda88: ;
    goto label_0x3cda98;

label_0x3cda90: ;
    if (stack_chk_guard != v8) goto label_0x3cdab4;
    return 0;

label_0x3cdab4: ;

label_0x3cd894: ;
label_0x3cd914: ;
label_0x3cd9d8: ;
label_0x3cd9ec: ;
label_0x3cd9f8: ;
label_0x3cda18: ;
label_0x3cda30: ;
label_0x3cda54: ;
label_0x3cda94: ;
label_0x3cda98: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsRepostRowView

@implementation DIInsRepostRowView

// [0x3cc7e0..0x3cc9e4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsRepostRowView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3cc9d8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsRepostRowView *)(id)DYVal(r1))->_repostBtn = r4;
    r5 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_repostBtn, @selector(setAccessibilityLabel:), @"转发");
    r6 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_repostBtn, @selector(imageView));
    r7 = DYMsg(r6, @selector(setContentMode:), 1);
    r8 = DYMsg(r1, @selector(refreshIcon));
    r9 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_repostBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleRepostTap), 64);
    r10 = DYMsg(r1, @selector(addSubview:), ((DIInsRepostRowView *)(id)DYVal(r1))->_repostBtn);
    r11 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel = r11;
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsRepostRowView *)(id)DYVal(r1))->_repostBtn, @selector(handleRepostTap));
    r13 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(setFont:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r12, @selector(handleRepostTap), 64, v5);
    r15 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(setTextColor:), r14);
    r16 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(setTextAlignment:), 1);
    r17 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r18 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(setMinimumScaleFactor:), 1);
    r19 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(setLineBreakMode:), 2);
    r20 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(setUserInteractionEnabled:), 0);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowColor:), r22);
    r25 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowOpacity:), r22);
    r27 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(layer));
    r28 = DYMsg(r27, @selector(setShadowRadius:), r22);
    r29 = DYMsg(((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel, @selector(layer));
    r30 = DYMsg(r29, @selector(setShadowOffset:), r22);
    r31 = DYMsg(r1, @selector(addSubview:), ((DIInsRepostRowView *)(id)DYVal(r1))->_countLabel);
    if (g_data_0x88f690) goto label_0x3cc9d4;
    r32 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f690 = r32;
    r33 = DYMsg(g_data_0x88f690, @selector(addObject:), r1);

label_0x3cc9d8: ;
    return r1;

label_0x3cc9d4: ;
    return (id)DYVal();
}

// [0x3cc9e4..0x3cca3c]
- (void)refreshIcon {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(reposted));
    r2 = hook_or_fn_0x41b9b8(4, r1);
    r3 = DYMsg(self, @selector(repostBtn));
    r4 = DYMsg(r3, @selector(setImage:forState:), r2, 0);
    return;
}

// [0x3cca3c..0x3ccbb8]
- (void)refreshCountDisplay {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v2, v8, v9;
    r1 = hook_or_fn_0x45ee1c(self);
    if (!(r1 & 1)) goto label_0x3cca9c;
    r2 = DYMsg(self, @selector(baseEstimatedCount));
    r3 = DYMsg(self, @selector(reposted));
    if (v8 < 1) goto label_0x3ccad0;
    if (v9 > 0x270) goto label_0x3ccadc;
    goto label_0x3ccb64;

label_0x3cca9c: ;
    r4 = DYMsg(self, @selector(countLabel));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    r6 = DYMsg(self, @selector(countLabel));
    r7 = DYMsg(r6, @selector(setText:), @"");
    goto label_0x3ccbac;

label_0x3ccad0: ;
    goto label_0x3ccb74;

label_0x3ccadc: ;
    if (v8 < 0xf4240) goto label_0x3ccb0c;
    goto label_0x3ccb58;

label_0x3ccb0c: ;
    if (!10) goto label_0x3ccb50;
    goto label_0x3ccb64;

label_0x3ccb50: ;

label_0x3ccb58: ;

label_0x3ccb64: ;
    r8 = DYMsg(v0, @selector(stringWithFormat:), v2);

label_0x3ccb74: ;
    r9 = DYMsg(self, @selector(countLabel));
    r10 = DYMsg(r9, @selector(setText:), r8);
    r11 = DYMsg(r8, @selector(length));
    r12 = DYMsg(self, @selector(countLabel));
    r13 = DYMsg(r12, @selector(setHidden:), (r11 == 0));

label_0x3ccbac: ;
    return;
}

// [0x3ccbb8..0x3cccc8]
- (void)applyRepostedState:(BOOL)applyRepostedState animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x40, local_0x8;
    DYVal v5, v6;
    self->_reposted = applyRepostedState;
    r1 = DYMsg(self, @selector(refreshCountDisplay));
    if (!animated) goto label_0x3cccac;
    if (self->_reposted == applyRepostedState) goto label_0x3cccac;
    r2 = DYMsg(self, @selector(repostBtn));
    r3 = DYMsg(r2, @selector(layer));
    r4 = DYMsg(r3, @selector(removeAllAnimations));
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x40, &local_0x8, v5, v6);
    return;

label_0x3cccac: ;
    DYMsg(self, @selector(refreshIcon));
    return;
}

// [0x3cccc8..0x3cccd8]
- (void)markRepostedWithAnimation {
    DYMsg(self, @selector(applyRepostedState:animated:), 1, 1);
    return;
}

// [0x3cccd8..0x3cce7c]
- (void)syncForItemID:(id)syncForItemID interactionVC:(id)interactionVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(self, @selector(setInteractionVC:), interactionVC);
    r2 = hook_or_fn_0x3cd778(interactionVC, @"model", interactionVC, interactionVC);
    if (!r2) goto label_0x3ccd2c;
    goto label_0x3ccd44;
    r3 = hook_or_fn_0x3cd778(interactionVC, @"awemeModel", interactionVC, interactionVC);
    r4 = hook_or_fn_0x3cd778(r3, @"statistics", interactionVC, interactionVC);
    r5 = hook_or_fn_0x3cdbb8(r4, @"diggCount", interactionVC, interactionVC);
    r6 = hook_or_fn_0x3cdbb8(r4, @"shareCount", interactionVC, interactionVC);
    r7 = DYMsg(((syncForItemID == 0) ? DYVal(@"" ) : DYVal(syncForItemID)), @selector(length));
    if (!r7) goto label_0x3ccdb0;
    r8 = hook_or_fn_0x3cdc04(r7, @"shareCount", interactionVC, interactionVC);
    r9 = DYMsg(r8, @selector(containsObject:), ((syncForItemID == 0) ? DYVal(@"" ) : DYVal(syncForItemID)));
    if (!(r9 & 1)) goto label_0x3ccdb8;
    goto label_0x3ccdc4;

label_0x3ccdb0: ;
    goto label_0x3ccdc8;

label_0x3ccdb8: ;
    r10 = hook_or_fn_0x444e6c(((syncForItemID == 0) ? DYVal(@"" ) : DYVal(syncForItemID)));
    r11 = DYMsg(((syncForItemID == 0) ? DYVal(@"" ) : DYVal(syncForItemID)), @selector(length));
    if (!r11) goto label_0x3ccdf0;
    r12 = DYMsg(self, @selector(boundItemID));
    r13 = DYMsg(r12, @selector(isEqualToString:), ((syncForItemID == 0) ? DYVal(@"" ) : DYVal(syncForItemID)));
    if (!(r13 & 1)) goto label_0x3cce38;

label_0x3ccdf0: ;
    r14 = DYMsg(self, @selector(reposted));
    if (r10 == r14) goto label_0x3cce0c;
    r15 = DYMsg(self, @selector(setReposted:), r10);
    r16 = DYMsg(self, @selector(refreshIcon));

label_0x3cce0c: ;
    r17 = DYMsg(self, @selector(baseEstimatedCount));
    if (r17) goto label_0x3cce58;
    if (r5 < 29) goto label_0x3cce58;
    r18 = hook_or_fn_0x3cdc50(((syncForItemID == 0) ? DYVal(@"" ) : DYVal(syncForItemID)), r5, r6);
    r19 = DYMsg(self, @selector(setBaseEstimatedCount:), r18);
    goto label_0x3cce58;
    r20 = DYMsg(self, @selector(setBoundItemID:), ((syncForItemID == 0) ? DYVal(@"" ) : DYVal(syncForItemID)));
    r21 = DYMsg(self, @selector(setReposted:), r10);
    r22 = hook_or_fn_0x3cdc50(((syncForItemID == 0) ? DYVal(@"" ) : DYVal(syncForItemID)), r5, r6);
    r23 = DYMsg(self, @selector(setBaseEstimatedCount:), r22);
    r24 = DYMsg(self, @selector(refreshIcon));

label_0x3cce58: ;
    r25 = DYMsg(self, @selector(refreshCountDisplay));
    return;

label_0x3ccd2c: ;
label_0x3ccd44: ;
label_0x3ccdc4: ;
label_0x3ccdc8: ;
label_0x3cce38: ;
    return;
}

// [0x3cce7c..0x3cce94]
- (CGSize)intrinsicContentSize {
    return CGSizeMake(80, 64);
}

// [0x3cce94..0x3ccf48]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsRepostRowView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(repostBtn));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(-22, 3, 44, d3));
    r6 = DYMsg(self, @selector(countLabel));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(-32, 45, 64, 16));
    return;
}

// [0x3ccf48..0x3cd038]
- (void)handleRepostTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = hook_or_fn_0x45c5d0(self);
    if (!r1) goto label_0x3ccf74;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));

label_0x3ccf74: ;
    r4 = DYMsg(self, @selector(interactionVC));
    if (!r4) goto label_0x3ccf98;
    goto label_0x3ccfac;

label_0x3ccf98: ;
    r5 = hook_or_fn_0x02c6b4(self);
    r6 = DYMsg(self, @selector(boundItemID));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x3ccfe0;
    r8 = DYMsg(self, @selector(boundItemID));
    goto label_0x3cd000;

label_0x3ccfe0: ;
    r9 = hook_or_fn_0x3cd184(r5);
    r10 = DYMsg(self, @selector(nativeShareButton));
    r11 = hook_or_fn_0x3cd268(r5, r10, ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), 0);
    return;

label_0x3ccfac: ;
label_0x3cd000: ;
    return;
}

// [0x3cd038..0x3cd044]
- (id)repostBtn {
    return self->_repostBtn;
}

// [0x3cd044..0x3cd070]
- (void)setRepostBtn:(id)repostBtn {
    self->_repostBtn = repostBtn;
    return;
}

// [0x3cd070..0x3cd07c]
- (id)countLabel {
    return self->_countLabel;
}

// [0x3cd07c..0x3cd0a8]
- (void)setCountLabel:(id)countLabel {
    self->_countLabel = countLabel;
    return;
}

// [0x3cd0a8..0x3cd0c4]
- (id)nativeShareButton {
    return self->_nativeShareButton;
}

// [0x3cd0c4..0x3cd0d4]
- (void)setNativeShareButton:(id)nativeShareButton {
    self->_nativeShareButton = nativeShareButton;
    return;
}

// [0x3cd0d4..0x3cd0f0]
- (id)interactionVC {
    return self->_interactionVC;
}

// [0x3cd0f0..0x3cd100]
- (void)setInteractionVC:(id)interactionVC {
    self->_interactionVC = interactionVC;
    return;
}

// [0x3cd100..0x3cd10c]
- (BOOL)reposted {
    return self->_reposted;
}

// [0x3cd10c..0x3cd118]
- (void)setReposted:(BOOL)reposted {
    self->_reposted = reposted;
    return;
}

// [0x3cd118..0x3cd124]
- (NSInteger)baseEstimatedCount {
    return self->_baseEstimatedCount;
}

// [0x3cd124..0x3cd130]
- (void)setBaseEstimatedCount:(NSInteger)baseEstimatedCount {
    self->_baseEstimatedCount = baseEstimatedCount;
    return;
}

// [0x3cd130..0x3cd13c]
- (id)boundItemID {
    return self->_boundItemID;
}

// [0x3cd13c..0x3cd148]
- (void)setBoundItemID:(id)boundItemID {
    self->_boundItemID = boundItemID;
    return;
}


@end
