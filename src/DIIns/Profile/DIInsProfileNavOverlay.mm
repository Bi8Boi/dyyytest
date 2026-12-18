// ============================================================================
//  DIInsProfileNavOverlay.mm
//  Subsystem : DIIns / Profile
//  Hierarchy : DIInsProfileNavOverlay : UIView
//  Layout    : Binary Class @ 0x888478 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 25 methods, 6 helper/hook funcs
//  Pref Keys : DYInsProfileSearchMode, DYInsProfileSideBarMode
//  Class Refs: NSCharacterSet, NSMutableArray, NSString, UIBezierPath, UIButton, UIColor, UIControl, UIFont (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x42ad08..0x42b188] // Refs: UIBezierPath, UIColor
DYVal hook_or_fn_0x42ad08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal v0, v3, v4, v5, v6;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGContextScaleCTM, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextSetLineCap, r1, 1, arg2, arg3);
    r4 = DYCallSDK(CGContextSetLineJoin, r1, 1, arg2, arg3);
    r5 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"close");
    if (!r5) goto label_0x42adb0;
    r6 = DYMsg(arg0[0x28], @selector(CGColor));
    r7 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r6, @"close", arg3);
    r8 = DYCallSDK(CGContextSetLineWidth, r1, r6, @"close", arg3);
    r9 = DYCallSDK(CGContextMoveToPoint, r1, r6, @"close", arg3);
    r10 = DYCallSDK(CGContextAddLineToPoint, r1, r6, @"close", arg3);
    r11 = DYCallSDK(CGContextMoveToPoint, r1, r6, @"close", arg3);
    r12 = DYCallSDK(CGContextAddLineToPoint, r1, r6, @"close", arg3);
    return DYCallSDK(CGContextStrokePath, r1, r6, @"close", arg3);

label_0x42adb0: ;
    r13 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"music");
    if (!r13) goto label_0x42ae70;
    r14 = DYMsg(arg0[0x28], @selector(CGColor));
    r15 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r14, @"music");
    r16 = DYMsg(arg0[0x28], @selector(CGColor));
    r17 = DYCallSDK(CGContextSetFillColorWithColor, r1, r16, @"music");
    r18 = DYCallSDK(CGContextSetLineWidth, r1, r16, @"music");
    r19 = DYCallSDK(CGContextMoveToPoint, r1, r16, @"music");
    r20 = DYCallSDK(CGContextAddLineToPoint, r1, r16, @"music");
    r21 = DYCallSDK(CGContextAddLineToPoint, r1, r16, @"music");
    r22 = DYCallSDK(CGContextAddLineToPoint, r1, r16, @"music");
    r23 = DYCallSDK(CGContextStrokePath, r1, r16, @"music");
    r24 = DYCallSDK(CGContextFillEllipseInRect, r1, r16, @"music");

label_0x42ae58: ;

label_0x42ae5c: ;
    return DYCallSDK(CGContextFillEllipseInRect);

label_0x42ae70: ;
    r25 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"location");
    if (!r25) goto label_0x42af14;
    r26 = DYMsg(arg0[0x28], @selector(CGColor));
    r27 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r26, @"location");
    r28 = DYMsg(arg0[0x28], @selector(CGColor));
    r29 = DYCallSDK(CGContextSetFillColorWithColor, r1, r28, @"location");
    r30 = DYCallSDK(CGContextSetLineWidth, r1, r28, @"location");
    r31 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r32 = DYMsg(r31, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r33 = DYMsg(r31, @selector(addLineToPoint:), 1);
    r34 = DYMsg(r31, @selector(closePath));
    r35 = DYMsg(r31, @selector(stroke));
    goto label_0x42b080;

label_0x42af14: ;
    r36 = DYMsg(r31[0x20], @selector(isEqualToString:), @"palette");
    if (!r36) goto label_0x42b090;
    r37 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r38 = DYMsg(r37, @selector(addQuadCurveToPoint:controlPoint:), 1, v3);
    r39 = DYMsg(r37, @selector(closePath));
    r40 = DYMsg(r37, @selector(setLineWidth:), 1);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r42 = DYMsg(r41, @selector(setStroke));
    r43 = DYMsg(r37, @selector(stroke));
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r45 = DYMsg(r44, @selector(setFill));
    r46 = DYCallSDK(CGContextFillEllipseInRect, r1, 1);
    r47 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r48 = DYMsg(r47, @selector(setFill));
    r49 = DYCallSDK(CGContextFillEllipseInRect, r1, 1);
    r50 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r51 = DYMsg(r50, @selector(setFill));

label_0x42b080: ;
    r52 = DYCallSDK(CGContextFillEllipseInRect);
    return r37;

label_0x42b090: ;
    r53 = DYMsg(r37[0x20], @selector(isEqualToString:), @"friends_small");
    if (!r53) goto label_0x42b124;
    r54 = DYMsg(r37[0x28], @selector(CGColor));
    r55 = DYCallSDK(CGContextSetFillColorWithColor, r1, r54, @"friends_small");
    r56 = DYCallSDK(CGContextFillEllipseInRect, r1, r54, @"friends_small");
    r57 = DYCallSDK(CGContextFillEllipseInRect, r1, r54, @"friends_small");
    r58 = DYCallSDK(CGContextFillEllipseInRect, r1, r54, @"friends_small");
    goto label_0x42ae5c;

label_0x42b124: ;
    r59 = DYMsg(r37[0x20], @selector(isEqualToString:), @"more_dots");
    if (!r59) goto label_0x42b180;
    r60 = DYMsg(r37[0x28], @selector(CGColor));
    r61 = DYCallSDK(CGContextSetFillColorWithColor, r1, r60, @"more_dots");
    r62 = DYCallSDK(CGContextFillEllipseInRect, r1, r60, @"more_dots");
    r63 = DYCallSDK(CGContextFillEllipseInRect, r1, r60, @"more_dots");
    goto label_0x42ae58;

label_0x42b180: ;
    return v0;
}

// [0x42b188..0x42b190]
DYVal hook_or_fn_0x42b188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutComposer));
}

// [0x42b190..0x42b1c8] // GlobalBlock struct @ 0x74c418 | Refs: UIColor
DYVal __global_block_invoke_0x42b190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x42b1b4;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x42b1c0;

label_0x42b1b4: ;
    r3 = DYMsg(v0, @selector(whiteColor));

label_0x42b1c0: ;
    return v0;
}

// [0x42c708..0x42c810] // Refs: NSMutableArray
DYVal hook_or_fn_0x42c708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x42c744;
    r1 = hook_or_fn_0x42cb80(arg0, @"AWELeftSideBarEntranceView", arg2, arg3);
    if (!r1) goto label_0x42c74c;
    goto label_0x42c7f4;

label_0x42c744: ;
    goto label_0x42c7f4;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x42c7ec;
    r4 = DYMsg(r2, @selector(firstObject));
    r5 = DYMsg(r2, @selector(removeObjectAtIndex:), 0);
    r6 = hook_or_fn_0x42cb80(r4, @"AWELeftSideBarEntranceView", 0);
    if ((r6 & 1)) goto label_0x42c7f0;
    r7 = DYMsg(r4, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x42c7e0;

label_0x42c7b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x42c7c4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg(r2, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x42c7b8;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x42c7b4;
    goto label_0x42c76c;

label_0x42c7ec: ;
    if (stack_chk_guard != v8) goto label_0x42c80c;
    return 0;

label_0x42c80c: ;

label_0x42c74c: ;
label_0x42c76c: ;
label_0x42c7b8: ;
label_0x42c7c4: ;
label_0x42c7e0: ;
label_0x42c7f0: ;
label_0x42c7f4: ;
    return (DYVal)DYVal();
}

// [0x42c810..0x42c86c]
DYVal hook_or_fn_0x42c810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x42c854;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x42c854;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x42c858;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x42c854: ;
    return 0;

label_0x42c858: ;
    return (DYVal)DYVal();
}

// [0x42c86c..0x42cb80] // Refs: NSCharacterSet, UIControl, UILongPressGestureRecognizer, UIPanGestureRecognizer
DYVal hook_or_fn_0x42c86c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v8;
    if (!arg0) goto label_0x42cb20;
    r1 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x42c8ac;
    r3 = DYMsg(arg0, @selector(sendActionsForControlEvents:), 64);

label_0x42c8a4: ;
    goto label_0x42cb58;
    r4 = DYMsg(arg0, @selector(gestureRecognizers));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r5) goto label_0x42cab8;

label_0x42c8f8: ;

label_0x42c900: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x42c910;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x42c910: ;
    r7 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if ((r8 & 1)) goto label_0x42caa0;
    r9 = DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if ((r10 & 1)) goto label_0x42caa0;
    r11 = hook_or_fn_0x42c810(v8[0], @"_targets");
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r12) goto label_0x42ca88;

label_0x42c97c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x42c990;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x42c990: ;
    r14 = hook_or_fn_0x42c810(v8[0], @"_target");
    r15 = DYMsg(v8[0], @selector(description));
    r16 = DYMsg(((r15 == 0) ? DYVal(@"" ) : DYVal(r15)), @selector(rangeOfString:), @"action=");
    if (r14 == 0) goto label_0x42ca68;
    r17 = DYMsg(((r15 == 0) ? DYVal(@"" ) : DYVal(r15)), @selector(substringFromIndex:), (r16 + @"_target"));
    r18 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @", )>");
    r19 = DYMsg(r17, @selector(rangeOfCharacterFromSet:), r18);
    if (r19 != 9223372036854775807) goto label_0x42ca34;
    goto label_0x42ca48;

label_0x42ca34: ;
    r20 = DYMsg(v0, @selector(substringToIndex:), r17);
    r21 = DYCallSDK(NSSelectorFromString, r20, r17);
    if (!r21) goto label_0x42ca5c;
    r22 = DYCallSDK(objc_opt_respondsToSelector, r14, r21, r17);
    if ((r22 & 1)) goto label_0x42cb28;
    if ((0 + 1) < r12) goto label_0x42c984;
    r23 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r23) goto label_0x42c97c;
    if ((r23 + 1) < (*DYVal(v8))) goto label_0x42c900;
    r24 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r24) goto label_0x42c8f8;
    r25 = DYMsg(arg0, @selector(subviews));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r26) goto label_0x42cb1c;

label_0x42cae8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x42caf8;
    r27 = DYCallSDK(objc_enumerationMutation, r25);
    r28 = hook_or_fn_0x42c86c((*DYVal(v8))[0]);
    if ((r28 & 1)) goto label_0x42cb74;
    if ((0 + 1) < r26) goto label_0x42caec;
    r29 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r29) goto label_0x42cae8;

label_0x42cb20: ;
    goto label_0x42cb58;
    r30 = DYMsg((0 + 1), @selector(performSelector:withObject:), @"_target", v8[0]);
    if (stack_chk_guard != v8) goto label_0x42cb7c;
    return 1;
    goto label_0x42c8a4;

label_0x42cb7c: ;

label_0x42c8ac: ;
label_0x42c984: ;
label_0x42ca48: ;
label_0x42ca5c: ;
label_0x42ca68: ;
label_0x42ca88: ;
label_0x42caa0: ;
label_0x42cab8: ;
label_0x42caec: ;
label_0x42caf8: ;
label_0x42cb1c: ;
label_0x42cb28: ;
label_0x42cb58: ;
label_0x42cb74: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsProfileNavOverlay

@implementation DIInsProfileNavOverlay

// [0x42b1c8..0x42b39c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileNavOverlay")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x42b390;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_leftBtn = r4;
    r5 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_leftBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleLeftTap), 64);
    r6 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_leftBtn);
    r7 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_titleBtn = r7;
    r8 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleLeftTap));
    r9 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_titleBtn, @selector(titleLabel));
    r10 = DYMsg(r9, @selector(setFont:), r8);
    r11 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_titleBtn, @selector(titleLabel));
    r12 = DYMsg(r11, @selector(setLineBreakMode:), 4);
    r13 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_titleBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleTitleTap), 64);
    r14 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_titleBtn);
    r15 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_chevronView = r15;
    r16 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_chevronView, @selector(setContentMode:), 1);
    r17 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_chevronView, @selector(setUserInteractionEnabled:), 0);
    r18 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_chevronView);
    r19 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_starBtn = r19;
    r20 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_starBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleStarTap), 64);
    r21 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_starBtn, @selector(setHidden:), 1);
    r22 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_starBtn);
    r23 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_searchBtn = r23;
    r24 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_searchBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleSearchTap), 64);
    r25 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_searchBtn);
    r26 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_rightBtn = r26;
    r27 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_rightBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleRightTap), 64);
    r28 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleRightLongPress:));
    r29 = DYMsg(r28, @selector(setMinimumPressDuration:), r1);
    r30 = DYMsg(((DIInsProfileNavOverlay *)(id)DYVal(r1))->_rightBtn, @selector(addGestureRecognizer:), r28);
    r31 = DYMsg(r1, @selector(addSubview:), ((DIInsProfileNavOverlay *)(id)DYVal(r1))->_rightBtn);

label_0x42b390: ;
    return r1;
}

// [0x42b39c..0x42b3f8]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileNavOverlay")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = DYMsg(self, @selector(bridge));
    if (!r2) goto label_0x42b3f0;
    r3 = DYMsg(self, @selector(bridge));
    r4 = DYMsg(self, @selector(refreshWithBridge:), r3);

label_0x42b3f0: ;
    return;
}

// [0x42b3f8..0x42ba5c] // Keys: DYInsProfileSearchMode, DYInsProfileSideBarMode
- (void)refreshWithBridge:(id)bridge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78;
    DYVal v3, v30;
    r1 = DYMsg(self, @selector(setBridge:), bridge);
    r2 = DYMsg(bridge, @selector(isMine));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x427560);
    r4 = DYMsg(self, @selector(traitCollection));
    r5 = DYMsg(r3, @selector(resolvedColorWithTraitCollection:), r4);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r7 = DYMsg(self, @selector(traitCollection));
    r8 = DYMsg(r6, @selector(resolvedColorWithTraitCollection:), r7);
    r9 = DYMsg(self, @selector(setBackgroundColor:), r8);
    r10 = hook_or_fn_0x42ce7c(r6, v30, r8);
    r11 = DYMsg(self, @selector(leftBtn));
    if (!r2) goto label_0x42b5c0;
    r12 = hook_or_fn_0x41eef4(@"plus", r5, r8);
    r13 = DYMsg(r11, @selector(setImage:forState:), r12, 0);
    r14 = DYMsg(self, @selector(searchBtn));
    r15 = hook_or_fn_0x41eef4(@"threads", r5, r12, 0);
    r16 = DYMsg(r14, @selector(setImage:forState:), r15, 0);
    r17 = DYMsg(self, @selector(rightBtn));
    r18 = hook_or_fn_0x41eef4(@"menu", r5, r15, 0);
    r19 = DYMsg(r17, @selector(setImage:forState:), r18, 0);
    r20 = hook_or_fn_0x41eef4(@"chevron_down", r5, r18, 0);
    r21 = DYMsg(self, @selector(chevronView));
    r22 = DYMsg(r21, @selector(setImage:), r20);
    r23 = DYMsg(self, @selector(chevronView));
    r24 = DYMsg(r23, @selector(setHidden:), 0);
    if (!(r10 & 1)) goto label_0x42b5d8;
    goto label_0x42b5ec;
    if (!r5) goto label_0x42b618;
    goto label_0x42b62c;

label_0x42b5d8: ;
    r25 = hook_or_fn_0x02c5e4(@"DYInsProfileSearchMode");

label_0x42b5ec: ;
    r26 = DYMsg(self, @selector(searchBtn));
    r27 = DYMsg(r26, @selector(setHidden:), (r25 != 0));
    r28 = hook_or_fn_0x02c5e4(@"DYInsProfileSideBarMode", (r25 != 0));
    goto label_0x42b830;
    r29 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));

label_0x42b62c: ;
    r30 = hook_or_fn_0x41aee8(r29);
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"back|%@|%.1.0f");
    r32 = hook_or_fn_0x41afb8(r30, @"back|%@|%.1.0f");
    r33 = DYMsg(r32, @selector(objectForKey:), r31);
    if (!r33) goto label_0x42b69c;
    goto label_0x42b6f0;

label_0x42b69c: ;
    r34 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_20_0x60d8ee.png */ &kAsset_0x60d8ee, 257);
    r35 = hook_or_fn_0x41b1a4(r34, r29, 0);
    if (!r35) goto label_0x42b6f0;
    r36 = hook_or_fn_0x41afb8(r34, r29, 0);
    r37 = DYMsg(r36, @selector(setObject:forKey:), r35, r31);
    r38 = DYMsg(r26, @selector(setImage:forState:), r35, 0);
    r39 = DYMsg(self, @selector(searchBtn));
    r40 = hook_or_fn_0x41eef4(@"search", r5, r35, 0);
    r41 = DYMsg(r39, @selector(setImage:forState:), r40, 0);
    r42 = DYMsg(self, @selector(rightBtn));
    r43 = hook_or_fn_0x41eef4(@"more_dots", r5, r40, 0);
    r44 = DYMsg(r42, @selector(setImage:forState:), r43, 0);
    r45 = DYMsg(self, @selector(chevronView));
    r46 = DYMsg(r45, @selector(setHidden:), 1);
    if (!((r28 == 2) & 1)) goto label_0x42b7bc;
    goto label_0x42b800;

label_0x42b7bc: ;
    r47 = DYMsg(bridge, @selector(navSearchCtrl));
    if (!r47) goto label_0x42b7e4;
    goto label_0x42b800;

label_0x42b7e4: ;
    r48 = DYMsg(bridge, @selector(nativeSearchView));

label_0x42b800: ;
    r49 = DYMsg(self, @selector(searchBtn));
    r50 = DYMsg(r49, @selector(setHidden:), (r48 == 0));
    if (!1) goto label_0x42b824;

label_0x42b824: ;
    if (((r28 == 2) & 1)) goto label_0x42b82c;

label_0x42b82c: ;

label_0x42b830: ;
    r51 = DYMsg(self, @selector(rightBtn));
    r52 = DYMsg(r51, @selector(setHidden:), 0);
    r53 = hook_or_fn_0x190cc4(@"fans.enabled", 0);
    r54 = DYMsg(self, @selector(starBtn));
    r55 = DYMsg(r54, @selector(setHidden:), r51);
    if ((r51 & 1)) goto label_0x42b90c;
    r56 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 4, v3);
    r57 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"star.circle", r56);
    r58 = DYMsg(r57, @selector(imageWithRenderingMode:), 2);
    r59 = DYMsg(self, @selector(starBtn));
    r60 = DYMsg(r59, @selector(setImage:forState:), r58, 0);
    r61 = DYMsg(self, @selector(starBtn));
    r62 = DYMsg(r61, @selector(setTintColor:), r5);

label_0x42b90c: ;
    r63 = DYMsg(self, @selector(titleBtn));
    r64 = DYMsg(r63, @selector(setTitleColor:forState:), r5, 0);
    r65 = hook_or_fn_0x42cbb8(bridge, r5, 0);
    r66 = hook_or_fn_0x42ce88(bridge, r65, r5, 0);
    r67 = hook_or_fn_0x42c810(r65, @"nickname", r5, 0);
    if (!r67) goto label_0x42b978;
    goto label_0x42b9b8;
    r68 = DYMsg(bridge, @selector(ownerVC));
    r69 = hook_or_fn_0x42c810(r68, @"nickname", r5, 0);
    r70 = DYMsg(objc_getClass("NSString"), @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, ((r69 == 0) ? DYVal(@"" ) : DYVal(r69)), r70, r5, 0);
    if ((r71 & 1)) goto label_0x42b9d0;

label_0x42b9d0: ;
    if (!r2) goto label_0x42b9f8;
    r72 = DYMsg(r66, @selector(length));
    if (r72) goto label_0x42ba18;
    r73 = DYMsg(@"", @selector(length));
    goto label_0x42ba18;
    r74 = DYMsg(@"", @selector(length));
    if (r74) goto label_0x42ba18;
    r75 = DYMsg(r66, @selector(length));
    r76 = DYMsg(self, @selector(titleBtn));
    r77 = DYMsg(r76, @selector(setTitle:forState:), ((r75 == 0) ? DYVal(@"主页" ) : DYVal(r66)), 0);
    r78 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x42b5c0: ;
label_0x42b618: ;
label_0x42b6f0: ;
label_0x42b978: ;
label_0x42b9b8: ;
label_0x42b9f8: ;
label_0x42ba18: ;
    return;
}

// [0x42ba5c..0x42be48]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal v0, v2, v3;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsProfileNavOverlay")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(window));
    r7 = DYMsg(r6, @selector(safeAreaInsets));
    r8 = DYMsg(self, @selector(leftBtn));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(16, (d8 + -46), 44, d3));
    r10 = DYMsg(self, @selector(rightBtn));
    r11 = DYMsg(r10, @selector(isHidden));
    if ((r11 & 1)) goto label_0x42bb5c;
    r12 = DYMsg(self, @selector(rightBtn));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(-44, (d8 + -46), 44, d3));
    r14 = DYMsg(self, @selector(rightBtn));
    r15 = DYMsg(r14, @selector(frame));
    r16 = DYCallSDK(CGRectGetMinX, r15, @selector(layoutSubviews));

label_0x42bb5c: ;
    r17 = DYMsg(self, @selector(searchBtn));
    r18 = DYMsg(r17, @selector(isHidden));
    if ((r18 & 1)) goto label_0x42bbc0;
    r19 = DYMsg(self, @selector(searchBtn));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(-44, d1, 44, d3));
    r21 = DYMsg(self, @selector(searchBtn));
    r22 = DYMsg(r21, @selector(frame));
    r23 = DYCallSDK(CGRectGetMinX, r22);

label_0x42bbc0: ;
    r24 = DYMsg(self, @selector(starBtn));
    r25 = DYMsg(r24, @selector(isHidden));
    if ((r25 & 1)) goto label_0x42bc2c;
    r26 = DYMsg(self, @selector(starBtn));
    r27 = DYMsg(r26, @selector(setFrame:), CGRectMake(-40, d1, 40, 44));
    r28 = DYMsg(self, @selector(starBtn));
    r29 = DYMsg(r28, @selector(frame));
    r30 = DYCallSDK(CGRectGetMinX, r29);

label_0x42bc2c: ;
    r31 = DYMsg(self, @selector(bridge));
    r32 = DYMsg(r31, @selector(isMine));
    if (!r32) goto label_0x42bdac;
    r33 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r34 = DYMsg(self, @selector(titleBtn));
    r35 = DYMsg(r34, @selector(titleLabel));
    r36 = DYMsg(r35, @selector(setFont:), r33);
    r37 = DYMsg(self, @selector(titleBtn));
    r38 = DYMsg(r37, @selector(titleLabel));
    r39 = DYMsg(r38, @selector(sizeThatFits:), r33);
    r40 = DYMsg(self, @selector(titleBtn));
    r41 = DYMsg(r40, @selector(setContentHorizontalAlignment:), 0);
    r42 = DYMsg(self, @selector(titleBtn));
    r43 = DYMsg(r42, @selector(setFrame:), CGRectMake(8, 66, (d12 + -76), 28));
    r44 = DYMsg(self, @selector(chevronView));
    goto label_0x42be38;

label_0x42bdac: ;
    r45 = DYMsg(v0, @selector(systemFontOfSize:weight:), v2, v3);
    r46 = DYMsg(r44, @selector(titleBtn));
    r47 = DYMsg(r46, @selector(titleLabel));
    r48 = DYMsg(r47, @selector(setFont:), r45);
    r49 = DYMsg(r44, @selector(titleBtn));
    r50 = DYMsg(r49, @selector(setContentHorizontalAlignment:), 1);
    r51 = DYMsg(r44, @selector(titleBtn));

label_0x42be38: ;
    r52 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return;
}

// [0x42be48..0x42bfb0]
- (void)handleLeftTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v30;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(isMine));
    if (!r2) goto label_0x42be8c;
    hook_or_fn_0x46a294(v30, v30);
    return;

label_0x42be8c: ;
    r3 = DYMsg(self, @selector(bridge));
    r4 = DYMsg(r3, @selector(navBackCtrl));
    r5 = DYCallSDK(NSSelectorFromString, @"backBtnClicked:");
    if (!r4) goto label_0x42bee4;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x42bee4;
    r7 = DYMsg(r4, r5, 0);
    goto label_0x42bfa0;
    if (r5 != 1) goto label_0x42bfac;
    r8 = DYCallSDK(objc_begin_catch, r7, r5, 0);
    r9 = DYCallSDK(objc_end_catch, r8, r5, 0);

label_0x42bee4: ;
    r10 = DYMsg(self, @selector(bridge));
    r11 = DYMsg(r10, @selector(ownerVC));
    r12 = DYMsg(r11, @selector(navigationController));
    r13 = DYMsg(r12, @selector(viewControllers));
    r14 = DYMsg(r13, @selector(count));
    r15 = DYMsg(self, @selector(bridge));
    if (r14 < 2) goto label_0x42bf88;
    r16 = DYMsg(r15, @selector(ownerVC));
    r17 = DYMsg(r16, @selector(navigationController));
    r18 = DYMsg(r17, @selector(popViewControllerAnimated:), 1);
    goto label_0x42bf98;

label_0x42bf88: ;
    r19 = DYMsg(v0, @selector(nativeBackView));
    r20 = hook_or_fn_0x42c86c(r19);

label_0x42bfa0: ;
    return;

label_0x42bfac: ;
    r21 = __Unwind_Resume();

label_0x42bf98: ;
    return;
}

// [0x42bfb0..0x42c044]
- (void)handleTitleTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(isMine));
    if (!r2) goto label_0x42c030;
    r3 = DYMsg(self, @selector(bridge));
    r4 = DYMsg(r3, @selector(nativeSwitchAccountBtn));
    if (!r4) goto label_0x42c03c;
    r5 = DYMsg(self, @selector(bridge));
    r6 = DYMsg(r5, @selector(nativeSwitchAccountBtn));
    r7 = hook_or_fn_0x42c86c(r6);

label_0x42c030: ;
    return;

label_0x42c03c: ;
    return;
}

// [0x42c044..0x42c09c]
- (void)handleStarTap {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(bridge));
    r2 = hook_or_fn_0x42cbb8(r1);
    r3 = hook_or_fn_0x23e2a8(r2);
    if (!r3) goto label_0x42c08c;
    r4 = hook_or_fn_0x254d84(r3);
    return;

label_0x42c08c: ;
    return;
}

// [0x42c09c..0x42c140]
- (void)handleSearchTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(navSearchCtrl));
    r3 = DYCallSDK(NSSelectorFromString, @"searchButtonClicked");
    if (!r2) goto label_0x42c104;
    r4 = DYCallSDK(objc_opt_respondsToSelector, r2, r3);
    if (!(r4 & 1)) goto label_0x42c104;
    r5 = DYMsg(r2, r3, v2);
    goto label_0x42c130;
    if (r3 != 1) goto label_0x42c13c;
    r6 = DYCallSDK(objc_begin_catch, r5, r3);
    r7 = DYCallSDK(objc_end_catch, r6, r3);

label_0x42c104: ;
    r8 = DYMsg(self, @selector(bridge));
    r9 = DYMsg(r8, @selector(nativeSearchView));
    r10 = hook_or_fn_0x42c86c(r9);

label_0x42c130: ;
    return;

label_0x42c13c: ;
    r11 = __Unwind_Resume();
    return;
}

// [0x42c140..0x42c448]
- (void)handleRightTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal v2, v30, w1;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(navMoreCtrl));
    r3 = DYMsg(self, @selector(bridge));
    r4 = DYMsg(r3, @selector(isMine));
    if (!r4) goto label_0x42c1dc;
    r5 = DYMsg(self, @selector(bridge));
    r6 = DYMsg(r5, @selector(nativeSideBarView));
    r7 = hook_or_fn_0x42c708(r6, v30);
    if (!r7) goto label_0x42c1f8;
    goto label_0x42c21c;

label_0x42c1dc: ;
    if (!r2) goto label_0x42c3c8;
    r8 = DYCallSDK(NSSelectorFromString, @"moreButtonClicked:");
    r9 = DYCallSDK(objc_opt_respondsToSelector, r2, r8);
    if (!(r9 & 1)) goto label_0x42c3c8;
    r10 = DYMsg(r2, r8, 0);
    goto label_0x42c424;

label_0x42c1f8: ;
    r11 = DYMsg(self, @selector(superview));
    r12 = hook_or_fn_0x42c708(r11);
    if (r12) goto label_0x42c258;
    if (!r2) goto label_0x42c258;
    r13 = DYCallSDK(NSSelectorFromString, @"p_sidebarEntranceView");
    r14 = DYCallSDK(objc_opt_respondsToSelector, r2, r13);
    if (!(r14 & 1)) goto label_0x42c2ec;
    r15 = DYMsg(r2, r13, v2);

label_0x42c258: ;
    if (!r15) goto label_0x42c2d4;
    r16 = DYCallSDK(NSSelectorFromString, @"leftSideBarEntranceViewTapped:");
    r17 = DYCallSDK(objc_opt_respondsToSelector, r15, r16);
    if (!(r17 & 1)) goto label_0x42c28c;
    r18 = DYMsg(r15, r16, 0);
    goto label_0x42c420;
    if (r16 != 1) goto label_0x42c444;
    r19 = DYCallSDK(objc_begin_catch, r18, r16, 0);
    r20 = DYCallSDK(objc_end_catch, r19, r16, 0);

label_0x42c28c: ;
    r21 = hook_or_fn_0x42c810(r15, @"delegate");
    r22 = DYCallSDK(NSSelectorFromString, @"leftSideBarEntranceViewClick:", @"delegate");
    if (!r21) goto label_0x42c2d0;
    r23 = DYCallSDK(objc_opt_respondsToSelector, r21, r22);
    if (!(r23 & 1)) goto label_0x42c2d0;
    r24 = DYMsg(r21, r22, r15);
    goto label_0x42c41c;
    if (r22 != 1) goto label_0x42c444;
    r25 = DYCallSDK(objc_begin_catch, r24, r22, r15);
    r26 = DYCallSDK(objc_end_catch, r25, r22, r15);

label_0x42c2d4: ;
    if (r2) goto label_0x42c2f0;
    goto label_0x42c35c;
    if (w1 != 1) goto label_0x42c444;
    r27 = DYCallSDK(objc_begin_catch);
    r28 = DYCallSDK(objc_end_catch, r27);

label_0x42c2ec: ;

label_0x42c2f0: ;
    r29 = DYCallSDK(NSSelectorFromString, @"p_sideBarAmbienceObject");
    r30 = DYCallSDK(objc_opt_respondsToSelector, r2, r29);
    if (!(r30 & 1)) goto label_0x42c334;
    r31 = DYMsg(r2, r29, v2);
    r32 = DYCallSDK(NSSelectorFromString, @"leftSideBarEntranceViewClick:", r29);
    if (!r31) goto label_0x42c330;
    r33 = DYCallSDK(objc_opt_respondsToSelector, r31, r32);
    if (!(r33 & 1)) goto label_0x42c330;
    r34 = DYMsg(r31, r32, 0);
    goto label_0x42c41c;
    r35 = DYCallSDK(NSSelectorFromString, @"moreButtonClicked:", r32, 0);
    r36 = DYCallSDK(objc_opt_respondsToSelector, r2, r35, 0);
    if (!(r36 & 1)) goto label_0x42c35c;
    r37 = DYMsg(r2, r35, 0);
    goto label_0x42c420;
    if (r35 != 1) goto label_0x42c444;
    r38 = DYCallSDK(objc_begin_catch, r37, r35, 0);
    r39 = DYCallSDK(objc_end_catch, r38, r35, 0);

label_0x42c35c: ;
    r40 = DYMsg(self, @selector(bridge));
    r41 = DYMsg(r40, @selector(nativeSideBarView));
    if (!r41) goto label_0x42c420;
    r42 = DYMsg(self, @selector(bridge));
    r43 = DYMsg(r42, @selector(nativeSideBarView));
    r44 = hook_or_fn_0x42c86c(r43);
    goto label_0x42c41c;
    goto label_0x42c430;
    if (w1 != 1) goto label_0x42c444;
    r45 = DYCallSDK(objc_begin_catch, r43);
    r46 = DYCallSDK(objc_end_catch, r45);

label_0x42c3c8: ;
    r47 = DYMsg(r43, @selector(bridge));
    r48 = DYMsg(r47, @selector(nativeSideBarView));
    if (!r48) goto label_0x42c424;
    r49 = DYMsg(r43, @selector(bridge));
    r50 = DYMsg(r49, @selector(nativeSideBarView));
    r51 = hook_or_fn_0x42c86c(r50);

label_0x42c424: ;
    return;

label_0x42c430: ;
    if (w1 != 1) goto label_0x42c444;
    r52 = DYCallSDK(objc_begin_catch);
    r53 = DYCallSDK(objc_end_catch, r52);
    goto label_0x42c334;

label_0x42c444: ;
    r54 = __Unwind_Resume();

label_0x42c21c: ;
label_0x42c2d0: ;
label_0x42c330: ;
label_0x42c334: ;
label_0x42c41c: ;
label_0x42c420: ;
    return;
}

// [0x42c448..0x42c550]
- (void)handleRightLongPress:(id)handleRightLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(self, @selector(bridge));
    r2 = DYMsg(r1, @selector(isMine));
    if (!r2) goto label_0x42c540;
    r3 = DYMsg(handleRightLongPress, @selector(state));
    if (r3 != 1) goto label_0x42c544;
    r4 = hook_or_fn_0x45c5d0(r1, handleRightLongPress);
    if (!r4) goto label_0x42c4a4;
    r5 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r6 = DYMsg(r5, @selector(impactOccurred));

label_0x42c4a4: ;
    r7 = DYMsg(self, @selector(bridge));
    r8 = DYMsg(r7, @selector(ownerVC));
    if (!r8) goto label_0x42c544;
    r9 = DYMsg(self, @selector(bridge));
    r10 = DYMsg(r9, @selector(ownerVC));
    r11 = DYMsg(r10, @selector(navigationController));
    if (!r11) goto label_0x42c538;
    r12 = hook_or_fn_0x4c2434(r11);
    r13 = DYMsg(r10, @selector(navigationController));
    r14 = DYMsg(r13, @selector(pushViewController:animated:), r12, 1);

label_0x42c544: ;
    return;

label_0x42c538: ;
label_0x42c540: ;
    return;
}

// [0x42c550..0x42c56c]
- (id)bridge {
    return self->_bridge;
}

// [0x42c56c..0x42c57c]
- (void)setBridge:(id)bridge {
    self->_bridge = bridge;
    return;
}

// [0x42c57c..0x42c588]
- (id)leftBtn {
    return self->_leftBtn;
}

// [0x42c588..0x42c5b4]
- (void)setLeftBtn:(id)leftBtn {
    self->_leftBtn = leftBtn;
    return;
}

// [0x42c5b4..0x42c5c0]
- (id)titleBtn {
    return self->_titleBtn;
}

// [0x42c5c0..0x42c5ec]
- (void)setTitleBtn:(id)titleBtn {
    self->_titleBtn = titleBtn;
    return;
}

// [0x42c5ec..0x42c5f8]
- (id)chevronView {
    return self->_chevronView;
}

// [0x42c5f8..0x42c624]
- (void)setChevronView:(id)chevronView {
    self->_chevronView = chevronView;
    return;
}

// [0x42c624..0x42c630]
- (id)starBtn {
    return self->_starBtn;
}

// [0x42c630..0x42c65c]
- (void)setStarBtn:(id)starBtn {
    self->_starBtn = starBtn;
    return;
}

// [0x42c65c..0x42c668]
- (id)searchBtn {
    return self->_searchBtn;
}

// [0x42c668..0x42c694]
- (void)setSearchBtn:(id)searchBtn {
    self->_searchBtn = searchBtn;
    return;
}

// [0x42c694..0x42c6a0]
- (id)rightBtn {
    return self->_rightBtn;
}

// [0x42c6a0..0x42c6cc]
- (void)setRightBtn:(id)rightBtn {
    self->_rightBtn = rightBtn;
    return;
}


@end
