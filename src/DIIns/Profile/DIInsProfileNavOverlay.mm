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
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGContextScaleCTM, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextSetLineCap, r1, 1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextSetLineJoin, r1, 1, arg2, arg3);
    r5 = [arg0[0x20] isEqualToString:@"close"];
    if (!r5) goto label_0x42adb0;
    r6 = [arg0[0x28] CGColor];
    r7 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r6, @"close", arg3);
    r8 = DY_SDK_CALL(CGContextSetLineWidth, r1, r6, @"close", arg3);
    r9 = DY_SDK_CALL(CGContextMoveToPoint, r1, r6, @"close", arg3);
    r10 = DY_SDK_CALL(CGContextAddLineToPoint, r1, r6, @"close", arg3);
    r11 = DY_SDK_CALL(CGContextMoveToPoint, r1, r6, @"close", arg3);
    r12 = DY_SDK_CALL(CGContextAddLineToPoint, r1, r6, @"close", arg3);
    return DY_SDK_CALL(CGContextStrokePath, r1, r6, @"close", arg3);

label_0x42adb0: ;
    r13 = [arg0[0x20] isEqualToString:@"music"];
    if (!r13) goto label_0x42ae70;
    r14 = [arg0[0x28] CGColor];
    r15 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r14, @"music");
    r16 = [arg0[0x28] CGColor];
    r17 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r16, @"music");
    r18 = DY_SDK_CALL(CGContextSetLineWidth, r1, r16, @"music");
    r19 = DY_SDK_CALL(CGContextMoveToPoint, r1, r16, @"music");
    r20 = DY_SDK_CALL(CGContextAddLineToPoint, r1, r16, @"music");
    r21 = DY_SDK_CALL(CGContextAddLineToPoint, r1, r16, @"music");
    r22 = DY_SDK_CALL(CGContextAddLineToPoint, r1, r16, @"music");
    r23 = DY_SDK_CALL(CGContextStrokePath, r1, r16, @"music");
    r24 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, r16, @"music");

label_0x42ae58: ;

label_0x42ae5c: ;
    return DY_SDK_CALL(CGContextFillEllipseInRect);

label_0x42ae70: ;
    r25 = [arg0[0x20] isEqualToString:@"location"];
    if (!r25) goto label_0x42af14;
    r26 = [arg0[0x28] CGColor];
    r27 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r26, @"location");
    r28 = [arg0[0x28] CGColor];
    r29 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r28, @"location");
    r30 = DY_SDK_CALL(CGContextSetLineWidth, r1, r28, @"location");
    r31 = [UIBezierPath bezierPath];
    r32 = [(id)r31 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r33 = [(id)r31 addLineToPoint:1];
    r34 = [(id)r31 closePath];
    r35 = [(id)r31 stroke];
    goto label_0x42b080;

label_0x42af14: ;
    r36 = [r31[0x20] isEqualToString:@"palette"];
    if (!r36) goto label_0x42b090;
    r37 = [UIBezierPath bezierPathWithArcCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r38 = [(id)r37 addQuadCurveToPoint:1 controlPoint:v3];
    r39 = [(id)r37 closePath];
    r40 = [(id)r37 setLineWidth:1];
    r41 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r42 = [(id)r41 setStroke];
    r43 = [(id)r37 stroke];
    r44 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r45 = [(id)r44 setFill];
    r46 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, 1);
    r47 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r48 = [(id)r47 setFill];
    r49 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, 1);
    r50 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r51 = [(id)r50 setFill];

label_0x42b080: ;
    r52 = DY_SDK_CALL(CGContextFillEllipseInRect);
    return r37;

label_0x42b090: ;
    r53 = [r37[0x20] isEqualToString:@"friends_small"];
    if (!r53) goto label_0x42b124;
    r54 = [r37[0x28] CGColor];
    r55 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r54, @"friends_small");
    r56 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, r54, @"friends_small");
    r57 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, r54, @"friends_small");
    r58 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, r54, @"friends_small");
    goto label_0x42ae5c;

label_0x42b124: ;
    r59 = [r37[0x20] isEqualToString:@"more_dots"];
    if (!r59) goto label_0x42b180;
    r60 = [r37[0x28] CGColor];
    r61 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r60, @"more_dots");
    r62 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, r60, @"more_dots");
    r63 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, r60, @"more_dots");
    goto label_0x42ae58;

label_0x42b180: ;
    return v0;
}

// [0x42b188..0x42b190]
DYVal hook_or_fn_0x42b188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutComposer];
}

// [0x42b190..0x42b1c8] // GlobalBlock struct @ 0x74c418 | Refs: UIColor
DYVal __global_block_invoke_0x42b190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x42b1b4;
    r2 = [UIColor blackColor];
    goto label_0x42b1c0;

label_0x42b1b4: ;
    r3 = [(id)v0 whiteColor];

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
    r2 = [NSMutableArray arrayWithObject:arg0];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x42c7ec;
    r4 = [(id)r2 firstObject];
    r5 = [(id)r2 removeObjectAtIndex:0];
    r6 = hook_or_fn_0x42cb80(r4, @"AWELeftSideBarEntranceView", 0);
    if ((r6 & 1)) goto label_0x42c7f0;
    r7 = [(id)r4 subviews];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x42c7e0;

label_0x42c7b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x42c7c4;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(id)r2 addObject:(*v8)[0]];
    if ((0 + 1) < r8) goto label_0x42c7b8;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x42c7b4;
    goto label_0x42c76c;

label_0x42c7ec: ;
    if ((*stack_chk_guard) != v8) goto label_0x42c80c;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x42c854;
    r2 = [(id)arg0 valueForKey:arg1];
    goto label_0x42c858;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg1, arg3);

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
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x42c8ac;
    r3 = [(id)arg0 sendActionsForControlEvents:64];

label_0x42c8a4: ;
    goto label_0x42cb58;
    r4 = [(id)arg0 gestureRecognizers];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x42cab8;

label_0x42c8f8: ;

label_0x42c900: ;
    if ((*v8) == (*v8)) goto label_0x42c910;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x42c910: ;
    r7 = [UILongPressGestureRecognizer class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r7);
    if ((r8 & 1)) goto label_0x42caa0;
    r9 = [UIPanGestureRecognizer class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if ((r10 & 1)) goto label_0x42caa0;
    r11 = hook_or_fn_0x42c810(v8[0], @"_targets");
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (!r12) goto label_0x42ca88;

label_0x42c97c: ;
    if ((*v8) == (*v8)) goto label_0x42c990;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x42c990: ;
    r14 = hook_or_fn_0x42c810(v8[0], @"_target");
    r15 = [v8[0] description];
    r16 = [((r15 == 0) ? @"" : r15) rangeOfString:@"action="];
    if (r14 == 0) goto label_0x42ca68;
    r17 = [((r15 == 0) ? @"" : r15) substringFromIndex:(r16 + @"_target")];
    r18 = [NSCharacterSet characterSetWithCharactersInString:@", )>"];
    r19 = [(id)r17 rangeOfCharacterFromSet:r18];
    if (r19 != 9223372036854775807) goto label_0x42ca34;
    goto label_0x42ca48;

label_0x42ca34: ;
    r20 = [(id)v0 substringToIndex:r17];
    r21 = DY_SDK_CALL(NSSelectorFromString, r20, r17);
    if (!r21) goto label_0x42ca5c;
    r22 = DY_SDK_CALL(objc_opt_respondsToSelector, r14, r21, r17);
    if ((r22 & 1)) goto label_0x42cb28;
    if ((0 + 1) < r12) goto label_0x42c984;
    r23 = [(id)r11 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (r23) goto label_0x42c97c;
    if ((r23 + 1) < (*v8)) goto label_0x42c900;
    r24 = [(id)r11 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r24) goto label_0x42c8f8;
    r25 = [(id)arg0 subviews];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (!r26) goto label_0x42cb1c;

label_0x42cae8: ;
    if ((*v8) == (*v8)) goto label_0x42caf8;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);
    r28 = hook_or_fn_0x42c86c((*v8)[0]);
    if ((r28 & 1)) goto label_0x42cb74;
    if ((0 + 1) < r26) goto label_0x42caec;
    r29 = [(id)r25 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (r29) goto label_0x42cae8;

label_0x42cb20: ;
    goto label_0x42cb58;
    r30 = [(0 + 1) performSelector:@"_target" withObject:v8[0]];
    if ((*stack_chk_guard) != v8) goto label_0x42cb7c;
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x42b390;
    r2 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIButton buttonWithType:0];
    r1->_leftBtn = r4;
    r5 = [r1->_leftBtn addTarget:r1 action:@selector(handleLeftTap) forControlEvents:64];
    r6 = [(id)r1 addSubview:r1->_leftBtn];
    r7 = [UIButton buttonWithType:0];
    r1->_titleBtn = r7;
    r8 = [UIFont systemFontOfSize:0 weight:@selector(handleLeftTap)];
    r9 = [r1->_titleBtn titleLabel];
    r10 = [(id)r9 setFont:r8];
    r11 = [r1->_titleBtn titleLabel];
    r12 = [(id)r11 setLineBreakMode:4];
    r13 = [r1->_titleBtn addTarget:r1 action:@selector(handleTitleTap) forControlEvents:64];
    r14 = [(id)r1 addSubview:r1->_titleBtn];
    r15 = [UIImageView new];
    r1->_chevronView = r15;
    r16 = [r1->_chevronView setContentMode:1];
    r17 = [r1->_chevronView setUserInteractionEnabled:0];
    r18 = [(id)r1 addSubview:r1->_chevronView];
    r19 = [UIButton buttonWithType:0];
    r1->_starBtn = r19;
    r20 = [r1->_starBtn addTarget:r1 action:@selector(handleStarTap) forControlEvents:64];
    r21 = [r1->_starBtn setHidden:1];
    r22 = [(id)r1 addSubview:r1->_starBtn];
    r23 = [UIButton buttonWithType:0];
    r1->_searchBtn = r23;
    r24 = [r1->_searchBtn addTarget:r1 action:@selector(handleSearchTap) forControlEvents:64];
    r25 = [(id)r1 addSubview:r1->_searchBtn];
    r26 = [UIButton buttonWithType:0];
    r1->_rightBtn = r26;
    r27 = [r1->_rightBtn addTarget:r1 action:@selector(handleRightTap) forControlEvents:64];
    r28 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleRightLongPress:)];
    r29 = [(id)r28 setMinimumPressDuration:r1];
    r30 = [r1->_rightBtn addGestureRecognizer:r28];
    r31 = [(id)r1 addSubview:r1->_rightBtn];

label_0x42b390: ;
    return r1;
}

// [0x42b39c..0x42b3f8]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [self bridge];
    if (!r2) goto label_0x42b3f0;
    r3 = [self bridge];
    r4 = [self refreshWithBridge:r3];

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
    r1 = [self setBridge:bridge];
    r2 = [bridge isMine];
    r3 = [UIColor colorWithDynamicProvider:__global_block_0x427560];
    r4 = [self traitCollection];
    r5 = [(id)r3 resolvedColorWithTraitCollection:r4];
    r6 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r7 = [self traitCollection];
    r8 = [(id)r6 resolvedColorWithTraitCollection:r7];
    r9 = [self setBackgroundColor:r8];
    r10 = hook_or_fn_0x42ce7c(r6, v30, r8);
    r11 = [self leftBtn];
    if (!r2) goto label_0x42b5c0;
    r12 = hook_or_fn_0x41eef4(@"plus", r5, r8);
    r13 = [(id)r11 setImage:r12 forState:0];
    r14 = [self searchBtn];
    r15 = hook_or_fn_0x41eef4(@"threads", r5, r12, 0);
    r16 = [(id)r14 setImage:r15 forState:0];
    r17 = [self rightBtn];
    r18 = hook_or_fn_0x41eef4(@"menu", r5, r15, 0);
    r19 = [(id)r17 setImage:r18 forState:0];
    r20 = hook_or_fn_0x41eef4(@"chevron_down", r5, r18, 0);
    r21 = [self chevronView];
    r22 = [(id)r21 setImage:r20];
    r23 = [self chevronView];
    r24 = [(id)r23 setHidden:0];
    if (!(r10 & 1)) goto label_0x42b5d8;
    goto label_0x42b5ec;
    if (!r5) goto label_0x42b618;
    goto label_0x42b62c;

label_0x42b5d8: ;
    r25 = hook_or_fn_0x02c5e4(@"DYInsProfileSearchMode");

label_0x42b5ec: ;
    r26 = [self searchBtn];
    r27 = [(id)r26 setHidden:(r25 != 0)];
    r28 = hook_or_fn_0x02c5e4(@"DYInsProfileSideBarMode", (r25 != 0));
    goto label_0x42b830;
    r29 = [UIColor labelColor];

label_0x42b62c: ;
    r30 = hook_or_fn_0x41aee8(r29);
    r31 = [NSString stringWithFormat:@"back|%@|%.1f"];
    r32 = hook_or_fn_0x41afb8(r30, @"back|%@|%.1f");
    r33 = [(id)r32 objectForKey:r31];
    if (!r33) goto label_0x42b69c;
    goto label_0x42b6f0;

label_0x42b69c: ;
    r34 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_20_0x60d8ee.png */ &kAsset_0x60d8ee, 257);
    r35 = hook_or_fn_0x41b1a4(r34, r29, 0);
    if (!r35) goto label_0x42b6f0;
    r36 = hook_or_fn_0x41afb8(r34, r29, 0);
    r37 = [(id)r36 setObject:r35 forKey:r31];
    r38 = [(id)r26 setImage:r35 forState:0];
    r39 = [self searchBtn];
    r40 = hook_or_fn_0x41eef4(@"search", r5, r35, 0);
    r41 = [(id)r39 setImage:r40 forState:0];
    r42 = [self rightBtn];
    r43 = hook_or_fn_0x41eef4(@"more_dots", r5, r40, 0);
    r44 = [(id)r42 setImage:r43 forState:0];
    r45 = [self chevronView];
    r46 = [(id)r45 setHidden:1];
    if (!((r28 == 2) & 1)) goto label_0x42b7bc;
    goto label_0x42b800;

label_0x42b7bc: ;
    r47 = [bridge navSearchCtrl];
    if (!r47) goto label_0x42b7e4;
    goto label_0x42b800;

label_0x42b7e4: ;
    r48 = [bridge nativeSearchView];

label_0x42b800: ;
    r49 = [self searchBtn];
    r50 = [(id)r49 setHidden:(r48 == 0)];
    if (!1) goto label_0x42b824;

label_0x42b824: ;
    if (((r28 == 2) & 1)) goto label_0x42b82c;

label_0x42b82c: ;

label_0x42b830: ;
    r51 = [self rightBtn];
    r52 = [(id)r51 setHidden:0];
    r53 = hook_or_fn_0x190cc4(@"fans.enabled", 0);
    r54 = [self starBtn];
    r55 = [(id)r54 setHidden:r51];
    if ((r51 & 1)) goto label_0x42b90c;
    r56 = [UIImageSymbolConfiguration configurationWithPointSize:4 weight:v3];
    r57 = [UIImage systemImageNamed:@"star.circle" withConfiguration:r56];
    r58 = [(id)r57 imageWithRenderingMode:2];
    r59 = [self starBtn];
    r60 = [(id)r59 setImage:r58 forState:0];
    r61 = [self starBtn];
    r62 = [(id)r61 setTintColor:r5];

label_0x42b90c: ;
    r63 = [self titleBtn];
    r64 = [(id)r63 setTitleColor:r5 forState:0];
    r65 = hook_or_fn_0x42cbb8(bridge, r5, 0);
    r66 = hook_or_fn_0x42ce88(bridge, r65, r5, 0);
    r67 = hook_or_fn_0x42c810(r65, @"nickname", r5, 0);
    if (!r67) goto label_0x42b978;
    goto label_0x42b9b8;
    r68 = [bridge ownerVC];
    r69 = hook_or_fn_0x42c810(r68, @"nickname", r5, 0);
    r70 = [NSString class];
    r71 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r69 == 0) ? @"" : r69), r70, r5, 0);
    if ((r71 & 1)) goto label_0x42b9d0;

label_0x42b9d0: ;
    if (!r2) goto label_0x42b9f8;
    r72 = [(id)r66 length];
    if (r72) goto label_0x42ba18;
    r73 = [@"" length];
    goto label_0x42ba18;
    r74 = [@"" length];
    if (r74) goto label_0x42ba18;
    r75 = [(id)r66 length];
    r76 = [self titleBtn];
    r77 = [(id)r76 setTitle:((r75 == 0) ? @"主页" : r66) forState:0];
    r78 = [self setNeedsLayout];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self window];
    r7 = [(id)r6 safeAreaInsets];
    r8 = [self leftBtn];
    r9 = [(id)r8 setFrame:CGRectMake(16, (d8 + -46), 44, d3)];
    r10 = [self rightBtn];
    r11 = [(id)r10 isHidden];
    if ((r11 & 1)) goto label_0x42bb5c;
    r12 = [self rightBtn];
    r13 = [(id)r12 setFrame:CGRectMake(-44, (d8 + -46), 44, d3)];
    r14 = [self rightBtn];
    r15 = [(id)r14 frame];
    r16 = DY_SDK_CALL(CGRectGetMinX, r15, @selector(layoutSubviews));

label_0x42bb5c: ;
    r17 = [self searchBtn];
    r18 = [(id)r17 isHidden];
    if ((r18 & 1)) goto label_0x42bbc0;
    r19 = [self searchBtn];
    r20 = [(id)r19 setFrame:CGRectMake(-44, d1, 44, d3)];
    r21 = [self searchBtn];
    r22 = [(id)r21 frame];
    r23 = DY_SDK_CALL(CGRectGetMinX, r22);

label_0x42bbc0: ;
    r24 = [self starBtn];
    r25 = [(id)r24 isHidden];
    if ((r25 & 1)) goto label_0x42bc2c;
    r26 = [self starBtn];
    r27 = [(id)r26 setFrame:CGRectMake(-40, d1, 40, 44)];
    r28 = [self starBtn];
    r29 = [(id)r28 frame];
    r30 = DY_SDK_CALL(CGRectGetMinX, r29);

label_0x42bc2c: ;
    r31 = [self bridge];
    r32 = [(id)r31 isMine];
    if (!r32) goto label_0x42bdac;
    r33 = [UIFont systemFontOfSize:v2 weight:v3];
    r34 = [self titleBtn];
    r35 = [(id)r34 titleLabel];
    r36 = [(id)r35 setFont:r33];
    r37 = [self titleBtn];
    r38 = [(id)r37 titleLabel];
    r39 = [(id)r38 sizeThatFits:r33];
    r40 = [self titleBtn];
    r41 = [(id)r40 setContentHorizontalAlignment:0];
    r42 = [self titleBtn];
    r43 = [(id)r42 setFrame:CGRectMake(8, 66, (d12 + -76), 28)];
    r44 = [self chevronView];
    goto label_0x42be38;

label_0x42bdac: ;
    r45 = [(id)v0 systemFontOfSize:v2 weight:v3];
    r46 = [(id)r44 titleBtn];
    r47 = [(id)r46 titleLabel];
    r48 = [(id)r47 setFont:r45];
    r49 = [(id)r44 titleBtn];
    r50 = [(id)r49 setContentHorizontalAlignment:1];
    r51 = [(id)r44 titleBtn];

label_0x42be38: ;
    r52 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    return;
}

// [0x42be48..0x42bfb0]
- (void)handleLeftTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v30;
    r1 = [self bridge];
    r2 = [(id)r1 isMine];
    if (!r2) goto label_0x42be8c;
    hook_or_fn_0x46a294(v30, v30);
    return;

label_0x42be8c: ;
    r3 = [self bridge];
    r4 = [(id)r3 navBackCtrl];
    r5 = DY_SDK_CALL(NSSelectorFromString, @"backBtnClicked:");
    if (!r4) goto label_0x42bee4;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x42bee4;
    r7 = objc_msgSend(r4, r5, 0);
    goto label_0x42bfa0;
    if (r5 != 1) goto label_0x42bfac;
    r8 = DY_SDK_CALL(objc_begin_catch, r7, r5, 0);
    r9 = DY_SDK_CALL(objc_end_catch, r8, r5, 0);

label_0x42bee4: ;
    r10 = [self bridge];
    r11 = [(id)r10 ownerVC];
    r12 = [(id)r11 navigationController];
    r13 = [(id)r12 viewControllers];
    r14 = [(id)r13 count];
    r15 = [self bridge];
    if (r14 < 2) goto label_0x42bf88;
    r16 = [(id)r15 ownerVC];
    r17 = [(id)r16 navigationController];
    r18 = [(id)r17 popViewControllerAnimated:1];
    goto label_0x42bf98;

label_0x42bf88: ;
    r19 = [(id)v0 nativeBackView];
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
    r1 = [self bridge];
    r2 = [(id)r1 isMine];
    if (!r2) goto label_0x42c030;
    r3 = [self bridge];
    r4 = [(id)r3 nativeSwitchAccountBtn];
    if (!r4) goto label_0x42c03c;
    r5 = [self bridge];
    r6 = [(id)r5 nativeSwitchAccountBtn];
    r7 = hook_or_fn_0x42c86c(r6);

label_0x42c030: ;
    return;

label_0x42c03c: ;
    return;
}

// [0x42c044..0x42c09c]
- (void)handleStarTap {
    DYVal r1, r2, r3, r4;
    r1 = [self bridge];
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
    r1 = [self bridge];
    r2 = [(id)r1 navSearchCtrl];
    r3 = DY_SDK_CALL(NSSelectorFromString, @"searchButtonClicked");
    if (!r2) goto label_0x42c104;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r3);
    if (!(r4 & 1)) goto label_0x42c104;
    r5 = objc_msgSend(r2, r3, v2);
    goto label_0x42c130;
    if (r3 != 1) goto label_0x42c13c;
    r6 = DY_SDK_CALL(objc_begin_catch, r5, r3);
    r7 = DY_SDK_CALL(objc_end_catch, r6, r3);

label_0x42c104: ;
    r8 = [self bridge];
    r9 = [(id)r8 nativeSearchView];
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
    r1 = [self bridge];
    r2 = [(id)r1 navMoreCtrl];
    r3 = [self bridge];
    r4 = [(id)r3 isMine];
    if (!r4) goto label_0x42c1dc;
    r5 = [self bridge];
    r6 = [(id)r5 nativeSideBarView];
    r7 = hook_or_fn_0x42c708(r6, v30);
    if (!r7) goto label_0x42c1f8;
    goto label_0x42c21c;

label_0x42c1dc: ;
    if (!r2) goto label_0x42c3c8;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"moreButtonClicked:");
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r8);
    if (!(r9 & 1)) goto label_0x42c3c8;
    r10 = objc_msgSend(r2, r8, 0);
    goto label_0x42c424;

label_0x42c1f8: ;
    r11 = [self superview];
    r12 = hook_or_fn_0x42c708(r11);
    if (r12) goto label_0x42c258;
    if (!r2) goto label_0x42c258;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"p_sidebarEntranceView");
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r13);
    if (!(r14 & 1)) goto label_0x42c2ec;
    r15 = objc_msgSend(r2, r13, v2);

label_0x42c258: ;
    if (!r15) goto label_0x42c2d4;
    r16 = DY_SDK_CALL(NSSelectorFromString, @"leftSideBarEntranceViewTapped:");
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, r15, r16);
    if (!(r17 & 1)) goto label_0x42c28c;
    r18 = objc_msgSend(r15, r16, 0);
    goto label_0x42c420;
    if (r16 != 1) goto label_0x42c444;
    r19 = DY_SDK_CALL(objc_begin_catch, r18, r16, 0);
    r20 = DY_SDK_CALL(objc_end_catch, r19, r16, 0);

label_0x42c28c: ;
    r21 = hook_or_fn_0x42c810(r15, @"delegate");
    r22 = DY_SDK_CALL(NSSelectorFromString, @"leftSideBarEntranceViewClick:", @"delegate");
    if (!r21) goto label_0x42c2d0;
    r23 = DY_SDK_CALL(objc_opt_respondsToSelector, r21, r22);
    if (!(r23 & 1)) goto label_0x42c2d0;
    r24 = objc_msgSend(r21, r22, r15);
    goto label_0x42c41c;
    if (r22 != 1) goto label_0x42c444;
    r25 = DY_SDK_CALL(objc_begin_catch, r24, r22, r15);
    r26 = DY_SDK_CALL(objc_end_catch, r25, r22, r15);

label_0x42c2d4: ;
    if (r2) goto label_0x42c2f0;
    goto label_0x42c35c;
    if (w1 != 1) goto label_0x42c444;
    r27 = DY_SDK_CALL(objc_begin_catch);
    r28 = DY_SDK_CALL(objc_end_catch, r27);

label_0x42c2ec: ;

label_0x42c2f0: ;
    r29 = DY_SDK_CALL(NSSelectorFromString, @"p_sideBarAmbienceObject");
    r30 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r29);
    if (!(r30 & 1)) goto label_0x42c334;
    r31 = objc_msgSend(r2, r29, v2);
    r32 = DY_SDK_CALL(NSSelectorFromString, @"leftSideBarEntranceViewClick:", r29);
    if (!r31) goto label_0x42c330;
    r33 = DY_SDK_CALL(objc_opt_respondsToSelector, r31, r32);
    if (!(r33 & 1)) goto label_0x42c330;
    r34 = objc_msgSend(r31, r32, 0);
    goto label_0x42c41c;
    r35 = DY_SDK_CALL(NSSelectorFromString, @"moreButtonClicked:", r32, 0);
    r36 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r35, 0);
    if (!(r36 & 1)) goto label_0x42c35c;
    r37 = objc_msgSend(r2, r35, 0);
    goto label_0x42c420;
    if (r35 != 1) goto label_0x42c444;
    r38 = DY_SDK_CALL(objc_begin_catch, r37, r35, 0);
    r39 = DY_SDK_CALL(objc_end_catch, r38, r35, 0);

label_0x42c35c: ;
    r40 = [self bridge];
    r41 = [(id)r40 nativeSideBarView];
    if (!r41) goto label_0x42c420;
    r42 = [self bridge];
    r43 = [(id)r42 nativeSideBarView];
    r44 = hook_or_fn_0x42c86c(r43);
    goto label_0x42c41c;
    goto label_0x42c430;
    if (w1 != 1) goto label_0x42c444;
    r45 = DY_SDK_CALL(objc_begin_catch, r43);
    r46 = DY_SDK_CALL(objc_end_catch, r45);

label_0x42c3c8: ;
    r47 = [(id)r43 bridge];
    r48 = [(id)r47 nativeSideBarView];
    if (!r48) goto label_0x42c424;
    r49 = [(id)r43 bridge];
    r50 = [(id)r49 nativeSideBarView];
    r51 = hook_or_fn_0x42c86c(r50);

label_0x42c424: ;
    return;

label_0x42c430: ;
    if (w1 != 1) goto label_0x42c444;
    r52 = DY_SDK_CALL(objc_begin_catch);
    r53 = DY_SDK_CALL(objc_end_catch, r52);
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
    r1 = [self bridge];
    r2 = [(id)r1 isMine];
    if (!r2) goto label_0x42c540;
    r3 = [handleRightLongPress state];
    if (r3 != 1) goto label_0x42c544;
    r4 = hook_or_fn_0x45c5d0(r1, handleRightLongPress);
    if (!r4) goto label_0x42c4a4;
    r5 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r6 = [(id)r5 impactOccurred];

label_0x42c4a4: ;
    r7 = [self bridge];
    r8 = [(id)r7 ownerVC];
    if (!r8) goto label_0x42c544;
    r9 = [self bridge];
    r10 = [(id)r9 ownerVC];
    r11 = [(id)r10 navigationController];
    if (!r11) goto label_0x42c538;
    r12 = hook_or_fn_0x4c2434(r11);
    r13 = [(id)r10 navigationController];
    r14 = [(id)r13 pushViewController:r12 animated:1];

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

// [0x42c6cc..0x42c708]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
