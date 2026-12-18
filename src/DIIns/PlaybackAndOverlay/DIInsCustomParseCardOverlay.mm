// ============================================================================
//  DIInsCustomParseCardOverlay.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsCustomParseCardOverlay : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x887500 | Instance Size: 88 bytes
//  Members   : 11 ivars, 15 properties, 32 methods, 4 helper/hook funcs
//  Pref Keys : DYInsCustomParseHintShown_v1
//  Class Refs: DKMediaCandidate, DKMediaSaveItem, DKPromptContent, NSArray, NSLayoutConstraint, NSMutableString, NSString, NSUserDefaults (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3a8be4..0x3a8c00]
DYVal hook_or_fn_0x3a8be4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutCardWithHeight:), arg2);
}

// [0x3a8c00..0x3a8c40]
DYVal hook_or_fn_0x3a8c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20]->_cardGlass, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x3a8c40..0x3a8c44]
DYVal hook_or_fn_0x3a8c40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x3a8c44..0x3a8c78]
DYVal hook_or_fn_0x3a8c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20]->_cardGlass, @selector(setTransform:), &local_0x0);
    return r2;
}

#pragma mark - @implementation DIInsCustomParseCardOverlay

@implementation DIInsCustomParseCardOverlay

// [0x3a6cb0..0x3a7208]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal v0, v2, v3, v4, v5, w8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCustomParseCardOverlay")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3a71fc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), frame, v3);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r5 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleBgTap:));
    r6 = DYMsg(r5, @selector(setCancelsTouchesInView:), 0);
    r7 = DYMsg(r5, @selector(setDelegate:), r1);
    r8 = DYMsg(r1, @selector(addGestureRecognizer:), r5);
    r9 = hook_or_fn_0x3a8c78(r8, @selector(initWithFrame:), r5, @selector(handleBgTap:));
    r10 = hook_or_fn_0x457224(r1, @selector(initWithFrame:), r5, @selector(handleBgTap:));
    ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_solidTheme = ((r9 - 1) < 3);
    if (r9 != 1) goto label_0x3a6d74;
    goto label_0x3a6d84;

label_0x3a6d74: ;

label_0x3a6d84: ;
    ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_lightTheme = w8;
    if (!(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_solidTheme & 1)) goto label_0x3a6da8;
    goto label_0x3a6e40;
    r11 = hook_or_fn_0x038560(26, 0, 0);
    if (!r11) goto label_0x3a6e18;
    r12 = hook_or_fn_0x02b0e4(r11, 26, 0, 0);
    if (!r12) goto label_0x3a6e18;
    r13 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), (r9 == 4));
    if (r9 != 4) goto label_0x3a6df0;
    goto label_0x3a6dfc;

label_0x3a6df0: ;

label_0x3a6dfc: ;
    r14 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r15 = DYMsg(r13, @selector(setTintColor:), r14);
    if (r13) goto label_0x3a6e40;

label_0x3a6e18: ;
    r16 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r9 == 4) ? DYVal(11 ) : DYVal(16)));
    r17 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r16);
    ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass = r17;
    r18 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 26);
    r20 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, @selector(setClipsToBounds:), 1);
    r21 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_solidTheme != 1) goto label_0x3a6ebc;
    if (((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_lightTheme != 1) goto label_0x3a6ee0;
    goto label_0x3a6ef4;

label_0x3a6ebc: ;
    r23 = hook_or_fn_0x02b0e4();
    if ((r23 & 1)) goto label_0x3a6f84;
    r24 = hook_or_fn_0x45f55c(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, 1, (r9 == 4));
    goto label_0x3a6f84;

label_0x3a6ee0: ;

label_0x3a6ef4: ;
    r25 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r26 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, @selector(setBackgroundColor:), r25);
    r27 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, @selector(layer));
    r28 = DYMsg(r27, @selector(setBorderWidth:), 0.5);
    if (((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_lightTheme != 1) goto label_0x3a6f44;
    goto label_0x3a6f50;

label_0x3a6f44: ;

label_0x3a6f50: ;
    r29 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r30 = DYMsg(r29, @selector(CGColor));
    r31 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, @selector(layer));
    r32 = DYMsg(r31, @selector(setBorderColor:), r30);
    r33 = DYMsg(r1, @selector(addSubview:), ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass);
    r34 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, @selector(contentView));
    ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_contentHost = r34;
    if (!(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_lightTheme & 1)) goto label_0x3a6fc8;
    r35 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_cardGlass, v3);
    goto label_0x3a6fd4;

label_0x3a6fc8: ;
    r36 = DYMsg(v0, @selector(whiteColor));

label_0x3a6fd4: ;
    if (!(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_lightTheme & 1)) goto label_0x3a6ff0;
    goto label_0x3a6ffc;

label_0x3a6ff0: ;

label_0x3a6ffc: ;
    r37 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r38 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r39 = DYMsg(r38, @selector(setText:), @"作品解析");
    r40 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"作品解析", v3);
    r41 = DYMsg(r38, @selector(setFont:), r40);
    r42 = DYMsg(r38, @selector(setTextColor:), v0);
    r43 = DYMsg(r38, @selector(setTag:), 101);
    r44 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_contentHost, @selector(addSubview:), r38);
    r45 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r46 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r47 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"xmark.circle.fill", r46);
    r48 = DYMsg(r45, @selector(setImage:forState:), r47, 0);
    r49 = DYMsg(r45, @selector(setTintColor:), r37);
    r50 = DYMsg(r45, @selector(setTag:), 102);
    r51 = DYMsg(r45, @selector(addTarget:action:forControlEvents:), r1, @selector(dismissAnimated), 64);
    r52 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_contentHost, @selector(addSubview:), r45);
    r53 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_spinner = r53;
    r54 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_spinner, @selector(setColor:), v0);
    r55 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_contentHost, @selector(addSubview:), ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_spinner);
    r56 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_statusLabel = r56;
    r57 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_statusLabel, @selector(setText:), @"正在请求解析接口…");
    r58 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"正在请求解析接口…", @selector(dismissAnimated));
    r59 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_statusLabel, @selector(setFont:), r58);
    r60 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_statusLabel, @selector(setTextColor:), r37);
    r61 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_statusLabel, @selector(setTextAlignment:), 1);
    r62 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_statusLabel, @selector(setNumberOfLines:), 3);
    r63 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_contentHost, @selector(addSubview:), ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_statusLabel);
    r64 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_scrollView = r64;
    r65 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_scrollView, @selector(setShowsVerticalScrollIndicator:), 1);
    r66 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_scrollView, @selector(setHidden:), 1);
    r67 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_contentHost, @selector(addSubview:), ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_scrollView);
    r68 = DYMsg(objc_getClass("UIStackView"), @selector(new));
    ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_stackView = r68;
    r69 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_stackView, @selector(setAxis:), 1);
    r70 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_stackView, @selector(setSpacing:), 1);
    r71 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_stackView, @selector(setAlignment:), 0);
    r72 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_scrollView, @selector(addSubview:), ((DIInsCustomParseCardOverlay *)(id)DYVal(r1))->_stackView);

label_0x3a71fc: ;
    return r1;

label_0x3a6da8: ;
label_0x3a6e40: ;
label_0x3a6f84: ;
    return (id)DYVal();
}

// [0x3a7208..0x3a723c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3;
    r1 = DYMsg(shouldReceiveTouch, @selector(locationInView:), self);
    r2 = DYMsg(self->_cardGlass, @selector(frame));
    r3 = DYCallSDK(CGRectContainsPoint, r2, self, shouldReceiveTouch);
    return r3;
}

// [0x3a723c..0x3a727c]
- (void)handleBgTap:(id)handleBgTap {
    DYVal r1, r2, r3;
    r1 = DYMsg(handleBgTap, @selector(locationInView:), self);
    r2 = DYMsg(self->_cardGlass, @selector(frame));
    r3 = DYCallSDK(CGRectContainsPoint, r2, self);
    if (!(r3 & 1)) goto label_0x3a7268;
    return;

label_0x3a7268: ;
    DYMsg(self, @selector(dismissAnimated));
    return;
}

// [0x3a727c..0x3a7434]
- (void)layoutCardWithHeight:(double)height {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v3, v30, v4;
    double d10 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, height);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30, height);
    r5 = DYMsg(self->_cardGlass, @selector(setFrame:), CGRectMake(((height - d9) * 0.5), ((d10 - d8) * 0.5), 170, d3));
    r6 = hook_or_fn_0x02b0e4(r5, v30, height);
    if ((r6 & 1)) goto label_0x3a732c;
    r7 = hook_or_fn_0x45f670(self->_cardGlass, v30, height);

label_0x3a732c: ;
    r8 = DYMsg(self->_contentHost, @selector(viewWithTag:), 101);
    r9 = DYMsg(self->_contentHost, @selector(viewWithTag:), 102);
    r10 = DYMsg(r8, @selector(setFrame:), CGRectMake(18, 16, (d8 + -64), 24));
    r11 = DYMsg(r9, @selector(setFrame:), CGRectMake((d8 + -44), 12, 32, 24));
    r12 = DYMsg(self->_spinner, @selector(setCenter:), 102);
    r13 = DYMsg(self->_statusLabel, @selector(setFrame:), CGRectMake(20, -6, (d8 + -40), 48));
    r14 = DYMsg(self->_scrollView, @selector(setFrame:), CGRectMake(0.0, 50, (d8 + -40), ((d9 + -50) + -12)));
    r15 = DYMsg(self->_stackView, @selector(systemLayoutSizeFittingSize:withHorizontalFittingPriority:verticalFittingPriority:), 102, v3, v4);
    r16 = DYMsg(self->_stackView, @selector(setFrame:), CGRectMake(16, 4, (d8 + -40), ((d9 + -50) + -12)));
    r17 = DYMsg(self->_scrollView, @selector(setContentSize:), 102);
    return;
}

// [0x3a7434..0x3a74cc]
- (void)showLoadingInWindow:(id)showLoadingInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(showLoadingInWindow, @selector(bounds));
    r2 = DYMsg(self, @selector(setFrame:), CGRectMake(showLoadingInWindow, d1, d2, d3));
    r3 = DYMsg(showLoadingInWindow, @selector(addSubview:), self);
    r4 = DYMsg(self, @selector(layoutCardWithHeight:), self);
    r5 = DYMsg(self->_spinner, @selector(startAnimating));
    r6 = DYCallSDK(CGAffineTransformMakeScale, r5, self);
    r7 = DYMsg(self->_cardGlass, @selector(setTransform:), &local_0x30);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x3a74cc..0x3a7524]
- (void)dismissAnimated {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;
}

// [0x3a7524..0x3a7880]
- (void)handleRowTap:(id)handleRowTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x18, local_0x20;
    DYVal cond, stack_chk_guard;
    r1 = DYMsg(handleRowTap, @selector(view));
    r2 = DYMsg(r1, @selector(tag));
    if (cond < 0) goto label_0x3a786c;
    r3 = DYMsg(self->_streams, @selector(count));
    if ((r2 - 0x7d0) >= r3) goto label_0x3a786c;
    r4 = DYMsg(self->_streams, @selector(objectAtIndexedSubscript:), (r2 - 0x7d0));
    r5 = DYMsg(r4, @selector(copyOnly));
    if (!r5) goto label_0x3a7678;
    r6 = DYMsg(r4, @selector(urlString));
    r7 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r8 = DYMsg(r7, @selector(setString:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r9 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r10 = DYMsg(r4, @selector(label));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已复制 %@");
    r12 = DYMsg(r9, @selector(setTitle:), r11);
    r13 = DYMsg(r4, @selector(urlString));
    r14 = DYMsg(r9, @selector(setSubtitle:), r13);
    r15 = DYMsg(r9, @selector(setTone:), 2);
    r16 = DYMsg(self, @selector(targetScene));
    if (!r16) goto label_0x3a779c;
    goto label_0x3a77b0;

label_0x3a7678: ;
    r17 = DYMsg(r4, @selector(urlString));
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 1);
    r19 = DYMsg(r4, @selector(label));
    r20 = DYMsg(objc_getClass("DKMediaCandidate"), @selector(candidateWithURLs:tag:), r18, ((r19 == 0) ? DYVal(@"parse" ) : DYVal(r19)));
    r21 = DYMsg(r4, @selector(kind));
    r22 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 1);
    r23 = DYMsg(objc_getClass("DKMediaSaveItem"), @selector(itemWithKind:primary:), r21, r22);
    r24 = DYMsg(r4, @selector(kind));
    if (r24 != 4) goto label_0x3a7778;
    r25 = DYMsg(r16, @selector(parsedTitle));
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x3a7778;
    r27 = DYMsg(r16, @selector(parsedTitle));
    r28 = DYMsg(r23, @selector(setSuggestedName:), r27);

label_0x3a7778: ;
    r29 = DYMsg(r16, @selector(targetScene));
    if (!r29) goto label_0x3a77dc;
    goto label_0x3a77f0;

label_0x3a779c: ;
    r30 = hook_or_fn_0x031004(r16);
    r31 = hook_or_fn_0x02e578(@"custom_parse_copy", r30);
    r32 = hook_or_fn_0x02e570(r20, r30, @"custom_parse_copy");
    goto label_0x3a7860;

label_0x3a77dc: ;
    r33 = hook_or_fn_0x031004(r30);
    r34 = DYMsg(r30, @selector(dismissAnimated));
    r35 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 1);
    r36 = DYMsg(r4, @selector(label));
    r37 = DYMsg(@"自定义解析·", @selector(stringByAppendingString:), r36);
    r38 = hook_or_fn_0x4e972c(r35, r37, r33, 1);

label_0x3a7860: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x3a787c;
    return;

label_0x3a787c: ;

label_0x3a77b0: ;
label_0x3a77f0: ;
label_0x3a786c: ;
    return;
}

// [0x3a7880..0x3a7a60]
- (void)handleRowLongPress:(id)handleRowLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v3;
    r1 = DYMsg(handleRowLongPress, @selector(state));
    if (r1 != 1) goto label_0x3a7a54;
    r2 = DYMsg(handleRowLongPress, @selector(view));
    r3 = DYMsg(r2, @selector(tag));
    if (r1 < 1) goto label_0x3a7a54;
    r4 = DYMsg(self->_streams, @selector(count));
    if ((r3 - 0x7d0) >= r4) goto label_0x3a7a54;
    r5 = DYMsg(self->_streams, @selector(objectAtIndexedSubscript:), (r3 - 0x7d0));
    r6 = DYMsg(r5, @selector(urlString));
    r7 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r8 = DYMsg(r7, @selector(setString:), r6);
    r9 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r10 = DYMsg(r9, @selector(impactOccurred));
    r11 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r12 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r13 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"link", r12);
    r14 = DYMsg(r11, @selector(setIcon:), r13);
    r15 = DYMsg(r5, @selector(label));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已复制直链（%@）");
    r17 = DYMsg(r11, @selector(setTitle:), r16);
    r18 = DYMsg(r5, @selector(urlString));
    r19 = DYMsg(r11, @selector(setSubtitle:), r18);
    r20 = DYMsg(r11, @selector(setTone:), 2);
    r21 = DYMsg(self, @selector(targetScene));
    if (!r21) goto label_0x3a7a0c;
    goto label_0x3a7a20;

label_0x3a7a0c: ;
    r22 = hook_or_fn_0x031004(r21);
    r23 = hook_or_fn_0x02e578(@"custom_parse_copy", r22);
    r24 = hook_or_fn_0x02e570(r11, r22, @"custom_parse_copy");

label_0x3a7a54: ;
    return;

label_0x3a7a20: ;
    return;
}

// [0x3a7a60..0x3a899c] // Keys: DYInsCustomParseHintShown_v1
- (void)updateWithResult:(id)result error:(id)error {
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
    DYVal r209;
    DYVal local_0x100, local_0x140, local_0x188, local_0x1a8, local_0x1c8, local_0x248, local_0xc8;
    DYVal stack_chk_guard, v0, v2, v3, v4, v8;
    r1 = DYMsg(self->_spinner, @selector(stopAnimating));
    r2 = DYMsg(error, @selector(length));
    if (!result) goto label_0x3a7bc0;
    if (r2) goto label_0x3a7bc0;
    r3 = DYMsg(self->_statusLabel, @selector(setHidden:), 1);
    r4 = DYMsg(self->_scrollView, @selector(setHidden:), 0);
    r5 = DYMsg(result, @selector(streams));
    self->_streams = ((r5 == 0) ? DYVal(NSArray0__struct ) : DYVal(r5));
    r6 = DYMsg(self->_stackView, @selector(arrangedSubviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x248, 16);
    if (!r7) goto label_0x3a7b88;

label_0x3a7b40: ;

label_0x3a7b44: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x3a7b54;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x3a7b54: ;
    r9 = DYMsg(self->_stackView, @selector(removeArrangedSubview:), v8[0]);
    r10 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r7) goto label_0x3a7b44;
    r11 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x248, 16);
    if (r11) goto label_0x3a7b40;
    if (!(self->_lightTheme & 1)) goto label_0x3a7bf8;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x140, &local_0x248);
    goto label_0x3a7c04;
    r13 = DYMsg(DYVal(NSArray0__struct), @selector(length));
    r14 = DYMsg(self[(*0)], @selector(setText:), ((r13 == 0) ? @"解析失败，请检查接口地址" : DYVal(NSArray0__struct)));
    r15 = DYMsg(self[(*0)], @selector(setHidden:), 0);
    r16 = DYMsg(self[DYVal(0)[0x4]], @selector(setHidden:), 1);
    goto label_0x3a8948;

label_0x3a7bf8: ;
    r17 = DYMsg(v0, @selector(whiteColor));

label_0x3a7c04: ;
    if (!(self->_lightTheme & 1)) goto label_0x3a7c24;
    goto label_0x3a7c30;

label_0x3a7c24: ;

label_0x3a7c30: ;
    r18 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    if (!(self->_lightTheme & 1)) goto label_0x3a7c5c;
    goto label_0x3a7c68;

label_0x3a7c5c: ;

label_0x3a7c68: ;
    r19 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    if (!(self->_lightTheme & 1)) goto label_0x3a7c94;
    goto label_0x3a7ca0;

label_0x3a7c94: ;

label_0x3a7ca0: ;
    r20 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    if (!(self->_lightTheme & 1)) goto label_0x3a7ccc;
    goto label_0x3a7cf4;

label_0x3a7ccc: ;
    if (!(self->_solidTheme & 1)) goto label_0x3a7ce8;
    goto label_0x3a7cf0;

label_0x3a7ce8: ;

label_0x3a7cf0: ;

label_0x3a7cf4: ;
    r21 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r22 = DYMsg(result, @selector(title));
    r23 = DYMsg(self, @selector(setParsedTitle:), r22);
    r24 = DYMsg(result, @selector(author));
    r25 = DYMsg(r24, @selector(length));
    if (r25) goto label_0x3a7d68;
    r26 = DYMsg(result, @selector(title));
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x3a8968;

label_0x3a7d6c: ;
    r28 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r29 = DYMsg(result, @selector(author));
    r30 = DYMsg(r29, @selector(length));
    if (!r30) goto label_0x3a7dc4;
    r31 = DYMsg(result, @selector(author));
    r32 = DYMsg(r28, @selector(appendFormat:), @"@%@");

label_0x3a7dc4: ;
    r33 = DYMsg(result, @selector(createTime));
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x3a7e24;
    r35 = DYMsg(r28, @selector(length));
    r36 = DYMsg(result, @selector(createTime));
    r37 = DYMsg(r28, @selector(appendFormat:), @"%@%@");
    r38 = DYMsg(r28, @selector(length));
    if (!r38) goto label_0x3a7e6c;
    r39 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r40 = DYMsg(r39, @selector(setText:), r28);
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r28, v3);
    r42 = DYMsg(r39, @selector(setFont:), r41);
    r43 = DYMsg(r39, @selector(setTextColor:), r19);
    r44 = DYMsg(r39, @selector(setNumberOfLines:), 1);
    r45 = DYMsg(self->_stackView, @selector(addArrangedSubview:), r39);

label_0x3a7e6c: ;
    r46 = DYMsg(result, @selector(title));
    r47 = DYMsg(r46, @selector(length));
    if (!r47) goto label_0x3a7ee8;
    r48 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r49 = DYMsg(result, @selector(title));
    r50 = DYMsg(r48, @selector(setText:), r49);
    r51 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r49, v3);
    r52 = DYMsg(r48, @selector(setFont:), r51);
    r53 = DYMsg(r48, @selector(setTextColor:), r18);
    r54 = DYMsg(r48, @selector(setNumberOfLines:), 2);
    r55 = DYMsg(self->_stackView, @selector(addArrangedSubview:), r48);

label_0x3a7ef0: ;
    r56 = DYMsg(result, @selector(stats));
    r57 = DYMsg(r56, @selector(count));
    if (!r57) goto label_0x3a82c0;
    r58 = DYMsg(objc_getClass("UIStackView"), @selector(new));
    r59 = DYMsg(r58, @selector(setAxis:), 0);
    r60 = DYMsg(r58, @selector(setSpacing:), 0);
    r61 = DYMsg(r58, @selector(setDistribution:), 1);
    r62 = DYMsg(result, @selector(stats));
    r63 = DYMsg(r62, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x1c8, 16);
    if (!r63) goto label_0x3a82a0;

label_0x3a7f84: ;

label_0x3a7f88: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3a7f98;
    r64 = DYCallSDK(objc_enumerationMutation, r62);

label_0x3a7f98: ;
    r65 = DYMsg(objc_getClass("UIView"), @selector(new));
    r66 = DYMsg(r65, @selector(setBackgroundColor:), r21);
    r67 = DYMsg(r65, @selector(layer));
    r68 = DYMsg(r67, @selector(setCornerRadius:), 11);
    r69 = DYMsg(r65, @selector(layer));
    r70 = DYMsg(r69, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r71 = DYMsg(objc_getClass("UIStackView"), @selector(new));
    r72 = DYMsg(r71, @selector(setAxis:), 1);
    r73 = DYMsg(r71, @selector(setAlignment:), 3);
    r74 = DYMsg(r71, @selector(setSpacing:), 3);
    r75 = DYMsg(r71, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r76 = DYMsg(r65, @selector(addSubview:), r71);
    r77 = DYMsg(r71, @selector(topAnchor));
    r78 = DYMsg(r65, @selector(topAnchor));
    r79 = DYMsg(r77, @selector(constraintEqualToAnchor:constant:), r78, v3);
    r80 = DYMsg(r71, @selector(bottomAnchor));
    r81 = DYMsg(r65, @selector(bottomAnchor));
    r82 = DYMsg(r80, @selector(constraintEqualToAnchor:constant:), r81, v3);
    r83 = DYMsg(r71, @selector(leadingAnchor));
    r84 = DYMsg(r65, @selector(leadingAnchor));
    r85 = DYMsg(r83, @selector(constraintEqualToAnchor:constant:), r84, v3);
    r86 = DYMsg(r71, @selector(trailingAnchor));
    r87 = DYMsg(r65, @selector(trailingAnchor));
    r88 = DYMsg(r86, @selector(constraintEqualToAnchor:constant:), r87, v3);
    r89 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1a8, 4);
    r90 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r89);
    r91 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r92 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"v");
    r93 = DYMsg(r91, @selector(setText:), r92);
    r94 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r92, 4);
    r95 = DYMsg(r91, @selector(setFont:), r94);
    r96 = DYMsg(r91, @selector(setTextColor:), v0);
    r97 = DYMsg(r91, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r98 = DYMsg(r91, @selector(setMinimumScaleFactor:), 1);
    r99 = DYMsg(r71, @selector(addArrangedSubview:), r91);
    r100 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r101 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"k");
    r102 = DYMsg(r100, @selector(setText:), r101);
    r103 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r101, 4);
    r104 = DYMsg(r100, @selector(setFont:), r103);
    r105 = DYMsg(r100, @selector(setTextColor:), r19);
    r106 = DYMsg(r71, @selector(addArrangedSubview:), r100);
    r107 = DYMsg(r58, @selector(addArrangedSubview:), r65);
    if ((0 + 1) < r63) goto label_0x3a7f88;
    r108 = DYMsg(r62, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x1c8, 16);
    if (r108) goto label_0x3a7f84;
    r109 = DYMsg(r87[r88], @selector(addArrangedSubview:), r58);

label_0x3a82c0: ;
    r110 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r87))->_streams, @selector(count));
    if (!r110) goto label_0x3a87d4;

label_0x3a8300: ;
    r111 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r87))->_streams, @selector(count));
    if (0 >= r111) goto label_0x3a8824;
    r112 = DYMsg(((DIInsCustomParseCardOverlay *)(id)DYVal(r87))->_streams, @selector(objectAtIndexedSubscript:), 0);
    r113 = DYMsg(objc_getClass("UIView"), @selector(new));
    r114 = DYMsg(r113, @selector(setBackgroundColor:), r21);
    r115 = DYMsg(r113, @selector(layer));
    r116 = DYMsg(r115, @selector(setCornerRadius:), 13);
    r117 = DYMsg(r113, @selector(layer));
    r118 = DYMsg(r117, @selector(setCornerCurve:), @selector(iconOnlyMode));
    r119 = DYMsg(r113, @selector(setTag:), (0 + 0x7d0));
    r120 = DYMsg(r113, @selector(setUserInteractionEnabled:), 1);
    r121 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r87, DYVal(kCACornerCurveContinuous));
    r122 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r87, @selector(handleRowLongPress:));
    r123 = DYMsg(r122, @selector(setMinimumPressDuration:), r87);
    r124 = DYMsg(r121, @selector(requireGestureRecognizerToFail:), r122);
    r125 = DYMsg(r113, @selector(addGestureRecognizer:), r121);
    r126 = DYMsg(r113, @selector(addGestureRecognizer:), r122);
    r127 = DYMsg(objc_getClass("UIStackView"), @selector(new));
    r128 = DYMsg(r127, @selector(setAxis:), 0);
    r129 = DYMsg(r127, @selector(setAlignment:), 3);
    r130 = DYMsg(r127, @selector(setSpacing:), 3);
    r131 = DYMsg(r127, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r132 = DYMsg(r113, @selector(addSubview:), r127);
    r133 = DYMsg(r127, @selector(topAnchor));
    r134 = DYMsg(r113, @selector(topAnchor));
    r135 = DYMsg(r133, @selector(constraintEqualToAnchor:constant:), r134, @selector(handleRowLongPress:));
    r136 = DYMsg(r127, @selector(bottomAnchor));
    r137 = DYMsg(r113, @selector(bottomAnchor));
    r138 = DYMsg(r136, @selector(constraintEqualToAnchor:constant:), r137, @selector(handleRowLongPress:));
    r139 = DYMsg(r127, @selector(leadingAnchor));
    r140 = DYMsg(r113, @selector(leadingAnchor));
    r141 = DYMsg(r139, @selector(constraintEqualToAnchor:constant:), r140, @selector(handleRowLongPress:));
    r142 = DYMsg(r127, @selector(trailingAnchor));
    r143 = DYMsg(r113, @selector(trailingAnchor));
    r144 = DYMsg(r142, @selector(constraintEqualToAnchor:constant:), r143, @selector(handleRowLongPress:));
    r145 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x188, 4);
    r146 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r145);
    r147 = DYMsg(r112, @selector(kind));
    if (r147 == 1) goto label_0x3a85a4;
    r148 = DYMsg(r112, @selector(kind));

label_0x3a85a4: ;
    r149 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r150 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r148 == 4) ? DYVal(@"music.note" ) : DYVal(@"film")), r149);
    r151 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r150);
    r152 = DYMsg(r151, @selector(setTintColor:), r18);
    r153 = DYMsg(r151, @selector(setContentHuggingPriority:forAxis:), 0, r149);
    r154 = DYMsg(r127, @selector(addArrangedSubview:), r151);
    r155 = DYMsg(objc_getClass("UIStackView"), @selector(new));
    r156 = DYMsg(r155, @selector(setAxis:), 1);
    r157 = DYMsg(r155, @selector(setSpacing:), 1);
    r158 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r159 = DYMsg(r112, @selector(label));
    r160 = DYMsg(r158, @selector(setText:), r159);
    r161 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r159, r149);
    r162 = DYMsg(r158, @selector(setFont:), r161);
    r163 = DYMsg(r158, @selector(setTextColor:), v0);
    r164 = DYMsg(r158, @selector(setLineBreakMode:), 4);
    r165 = DYMsg(r155, @selector(addArrangedSubview:), r158);
    r166 = DYMsg(r112, @selector(detail));
    r167 = DYMsg(r166, @selector(length));
    if (!r167) goto label_0x3a8720;
    r168 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r169 = DYMsg(r112, @selector(detail));
    r170 = DYMsg(r168, @selector(setText:), r169);
    r171 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r169, r149);
    r172 = DYMsg(r168, @selector(setFont:), r171);
    r173 = DYMsg(r168, @selector(setTextColor:), r19);
    r174 = DYMsg(r168, @selector(setLineBreakMode:), 4);
    r175 = DYMsg(r155, @selector(addArrangedSubview:), r168);
    r176 = DYMsg(r127, @selector(addArrangedSubview:), r155);
    r177 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r178 = DYMsg(r177, @selector(setText:), @"保存 / 长按链");
    r179 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"保存 / 长按链", r149);
    r180 = DYMsg(r177, @selector(setFont:), r179);
    r181 = DYMsg(r177, @selector(setTextColor:), r19);
    r182 = DYMsg(r177, @selector(setContentHuggingPriority:forAxis:), 0, r149);
    r183 = DYMsg(r177, @selector(setContentCompressionResistancePriority:forAxis:), 0, r149);
    r184 = DYMsg(r127, @selector(addArrangedSubview:), r177);
    r185 = DYMsg(@selector(iconOnlyMode)[r138], @selector(addArrangedSubview:), r113);
    goto label_0x3a8300;
    r186 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r187 = DYMsg(r186, @selector(setText:), @"接口未返回可下载画质直链");
    r188 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"接口未返回可下载画质直链", r149);
    r189 = DYMsg(r186, @selector(setFont:), r188);
    r190 = DYMsg(r186, @selector(setTextColor:), r19);
    r191 = DYMsg(r186, @selector(setTextAlignment:), 1);
    r192 = DYMsg(@selector(iconOnlyMode)[r138], @selector(addArrangedSubview:), r186);

label_0x3a8824: ;
    r193 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r194 = DYMsg(r193, @selector(boolForKey:), @"DYInsCustomParseHintShown_v1");
    if ((r194 & 1)) goto label_0x3a88c0;
    r195 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r196 = DYMsg(r195, @selector(setBool:forKey:), 1, @"DYInsCustomParseHintShown_v1");
    r197 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r198 = DYMsg(r197, @selector(setText:), @"单击画质保存到相册 · 长按任意项复制直链");
    r199 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"单击画质保存到相册 · 长按任意项复制直链", @"DYInsCustomParseHintShown_v1");
    r200 = DYMsg(r197, @selector(setFont:), r199);
    r201 = DYMsg(r197, @selector(setTextColor:), r20);
    r202 = DYMsg(r197, @selector(setTextAlignment:), 1);
    r203 = DYMsg(@selector(iconOnlyMode)[r138], @selector(addArrangedSubview:), r197);
    r204 = DYMsg(@selector(iconOnlyMode), @selector(bounds));
    r205 = DYCallSDK(CGRectGetWidth, r204, r197, @"DYInsCustomParseHintShown_v1");
    r206 = DYMsg(@selector(iconOnlyMode)[r138], @selector(systemLayoutSizeFittingSize:withHorizontalFittingPriority:verticalFittingPriority:), r197, @"DYInsCustomParseHintShown_v1", v4);
    r207 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0xc8, @"DYInsCustomParseHintShown_v1");
    if (stack_chk_guard != 0x5c0000) goto label_0x3a8998;
    return;

label_0x3a8968: ;
    r208 = DYMsg(r19, @selector(createTime));
    r209 = DYMsg(r208, @selector(length));
    if (r209) goto label_0x3a7d6c;
    goto label_0x3a7ef0;

label_0x3a8998: ;

label_0x3a7b88: ;
label_0x3a7bc0: ;
label_0x3a7d68: ;
label_0x3a7e24: ;
label_0x3a7ee8: ;
label_0x3a82a0: ;
label_0x3a8720: ;
label_0x3a87d4: ;
label_0x3a88c0: ;
label_0x3a8948: ;
    return;
}

// [0x3a899c..0x3a89b8]
- (id)targetScene {
    return self->_targetScene;
}

// [0x3a89b8..0x3a89c8]
- (void)setTargetScene:(id)targetScene {
    self->_targetScene = targetScene;
    return;
}

// [0x3a89c8..0x3a89d4]
- (id)cardGlass {
    return self->_cardGlass;
}

// [0x3a89d4..0x3a8a00]
- (void)setCardGlass:(id)cardGlass {
    self->_cardGlass = cardGlass;
    return;
}

// [0x3a8a00..0x3a8a0c]
- (id)contentHost {
    return self->_contentHost;
}

// [0x3a8a0c..0x3a8a38]
- (void)setContentHost:(id)contentHost {
    self->_contentHost = contentHost;
    return;
}

// [0x3a8a38..0x3a8a44]
- (id)spinner {
    return self->_spinner;
}

// [0x3a8a44..0x3a8a70]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x3a8a70..0x3a8a7c]
- (id)statusLabel {
    return self->_statusLabel;
}

// [0x3a8a7c..0x3a8aa8]
- (void)setStatusLabel:(id)statusLabel {
    self->_statusLabel = statusLabel;
    return;
}

// [0x3a8aa8..0x3a8ab4]
- (id)scrollView {
    return self->_scrollView;
}

// [0x3a8ab4..0x3a8ae0]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x3a8ae0..0x3a8aec]
- (id)stackView {
    return self->_stackView;
}

// [0x3a8aec..0x3a8b18]
- (void)setStackView:(id)stackView {
    self->_stackView = stackView;
    return;
}

// [0x3a8b18..0x3a8b24]
- (id)streams {
    return self->_streams;
}

// [0x3a8b24..0x3a8b50]
- (void)setStreams:(id)streams {
    self->_streams = streams;
    return;
}

// [0x3a8b50..0x3a8b5c]
- (id)parsedTitle {
    return self->_parsedTitle;
}

// [0x3a8b5c..0x3a8b68]
- (void)setParsedTitle:(id)parsedTitle {
    self->_parsedTitle = parsedTitle;
    return;
}

// [0x3a8b68..0x3a8b74]
- (BOOL)lightTheme {
    return self->_lightTheme;
}

// [0x3a8b74..0x3a8b80]
- (void)setLightTheme:(BOOL)lightTheme {
    self->_lightTheme = lightTheme;
    return;
}

// [0x3a8b80..0x3a8b8c]
- (BOOL)solidTheme {
    return self->_solidTheme;
}

// [0x3a8b8c..0x3a8b98]
- (void)setSolidTheme:(BOOL)solidTheme {
    self->_solidTheme = solidTheme;
    return;
}


@end
