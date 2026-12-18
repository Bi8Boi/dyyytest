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
    return [arg0[0x20] layoutCardWithHeight:arg2];
}

// [0x3a8c00..0x3a8c40]
DYVal hook_or_fn_0x3a8c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20]->_cardGlass setTransform:&local_0x0];
    return r3;
}

// [0x3a8c40..0x3a8c44]
DYVal hook_or_fn_0x3a8c40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x3a8c44..0x3a8c78]
DYVal hook_or_fn_0x3a8c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20]->_cardGlass setTransform:&local_0x0];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3a71fc;
    r2 = [UIColor colorWithWhite:frame alpha:v3];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setAlpha:0.0];
    r5 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleBgTap:)];
    r6 = [(id)r5 setCancelsTouchesInView:0];
    r7 = [(id)r5 setDelegate:r1];
    r8 = [(id)r1 addGestureRecognizer:r5];
    r9 = hook_or_fn_0x3a8c78(r8, @selector(initWithFrame:), r5, @selector(handleBgTap:));
    r10 = hook_or_fn_0x457224(r1, @selector(initWithFrame:), r5, @selector(handleBgTap:));
    r1->_solidTheme = ((r9 - 1) < 3);
    if (r9 != 1) goto label_0x3a6d74;
    goto label_0x3a6d84;

label_0x3a6d74: ;

label_0x3a6d84: ;
    r1->_lightTheme = w8;
    if (!(r1->_solidTheme & 1)) goto label_0x3a6da8;
    goto label_0x3a6e40;
    r11 = hook_or_fn_0x038560(26, 0, 0);
    if (!r11) goto label_0x3a6e18;
    r12 = hook_or_fn_0x02b0e4(r11, 26, 0, 0);
    if (!r12) goto label_0x3a6e18;
    r13 = [UIGlassEffect effectWithStyle:(r9 == 4)];
    if (r9 != 4) goto label_0x3a6df0;
    goto label_0x3a6dfc;

label_0x3a6df0: ;

label_0x3a6dfc: ;
    r14 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r15 = [(id)r13 setTintColor:r14];
    if (r13) goto label_0x3a6e40;

label_0x3a6e18: ;
    r16 = [UIBlurEffect effectWithStyle:((r9 == 4) ? 11 : 16)];
    r17 = [[UIVisualEffectView alloc] initWithEffect:r16];
    r1->_cardGlass = r17;
    r18 = [r1->_cardGlass layer];
    r19 = [(id)r18 setCornerRadius:26];
    r20 = [r1->_cardGlass setClipsToBounds:1];
    r21 = [r1->_cardGlass layer];
    r22 = [(id)r21 setCornerCurve:(*kCACornerCurveContinuous)];
    if (r1->_solidTheme != 1) goto label_0x3a6ebc;
    if (r1->_lightTheme != 1) goto label_0x3a6ee0;
    goto label_0x3a6ef4;

label_0x3a6ebc: ;
    r23 = hook_or_fn_0x02b0e4();
    if ((r23 & 1)) goto label_0x3a6f84;
    r24 = hook_or_fn_0x45f55c(r1->_cardGlass, 1, (r9 == 4));
    goto label_0x3a6f84;

label_0x3a6ee0: ;

label_0x3a6ef4: ;
    r25 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r26 = [r1->_cardGlass setBackgroundColor:r25];
    r27 = [r1->_cardGlass layer];
    r28 = [(id)r27 setBorderWidth:0.5];
    if (r1->_lightTheme != 1) goto label_0x3a6f44;
    goto label_0x3a6f50;

label_0x3a6f44: ;

label_0x3a6f50: ;
    r29 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r30 = [(id)r29 CGColor];
    r31 = [r1->_cardGlass layer];
    r32 = [(id)r31 setBorderColor:r30];
    r33 = [(id)r1 addSubview:r1->_cardGlass];
    r34 = [r1->_cardGlass contentView];
    r1->_contentHost = r34;
    if (!(r1->_lightTheme & 1)) goto label_0x3a6fc8;
    r35 = [UIColor colorWithWhite:r1->_cardGlass alpha:v3];
    goto label_0x3a6fd4;

label_0x3a6fc8: ;
    r36 = [(id)v0 whiteColor];

label_0x3a6fd4: ;
    if (!(r1->_lightTheme & 1)) goto label_0x3a6ff0;
    goto label_0x3a6ffc;

label_0x3a6ff0: ;

label_0x3a6ffc: ;
    r37 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r38 = [UILabel new];
    r39 = [(id)r38 setText:@"作品解析"];
    r40 = [UIFont systemFontOfSize:@"作品解析" weight:v3];
    r41 = [(id)r38 setFont:r40];
    r42 = [(id)r38 setTextColor:v0];
    r43 = [(id)r38 setTag:101];
    r44 = [r1->_contentHost addSubview:r38];
    r45 = [UIButton buttonWithType:1];
    r46 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r47 = [UIImage systemImageNamed:@"xmark.circle.fill" withConfiguration:r46];
    r48 = [(id)r45 setImage:r47 forState:0];
    r49 = [(id)r45 setTintColor:r37];
    r50 = [(id)r45 setTag:102];
    r51 = [(id)r45 addTarget:r1 action:@selector(dismissAnimated) forControlEvents:64];
    r52 = [r1->_contentHost addSubview:r45];
    r53 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    r1->_spinner = r53;
    r54 = [r1->_spinner setColor:v0];
    r55 = [r1->_contentHost addSubview:r1->_spinner];
    r56 = [UILabel new];
    r1->_statusLabel = r56;
    r57 = [r1->_statusLabel setText:@"正在请求解析接口…"];
    r58 = [UIFont systemFontOfSize:@"正在请求解析接口…" weight:@selector(dismissAnimated)];
    r59 = [r1->_statusLabel setFont:r58];
    r60 = [r1->_statusLabel setTextColor:r37];
    r61 = [r1->_statusLabel setTextAlignment:1];
    r62 = [r1->_statusLabel setNumberOfLines:3];
    r63 = [r1->_contentHost addSubview:r1->_statusLabel];
    r64 = [UIScrollView new];
    r1->_scrollView = r64;
    r65 = [r1->_scrollView setShowsVerticalScrollIndicator:1];
    r66 = [r1->_scrollView setHidden:1];
    r67 = [r1->_contentHost addSubview:r1->_scrollView];
    r68 = [UIStackView new];
    r1->_stackView = r68;
    r69 = [r1->_stackView setAxis:1];
    r70 = [r1->_stackView setSpacing:1];
    r71 = [r1->_stackView setAlignment:0];
    r72 = [r1->_scrollView addSubview:r1->_stackView];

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
    r1 = [shouldReceiveTouch locationInView:self];
    r2 = [self->_cardGlass frame];
    r3 = DY_SDK_CALL(CGRectContainsPoint, r2, self, shouldReceiveTouch);
    return r3;
}

// [0x3a723c..0x3a727c]
- (void)handleBgTap:(id)handleBgTap {
    DYVal r1, r2, r3;
    r1 = [handleBgTap locationInView:self];
    r2 = [self->_cardGlass frame];
    r3 = DY_SDK_CALL(CGRectContainsPoint, r2, self);
    if (!(r3 & 1)) goto label_0x3a7268;
    return;

label_0x3a7268: ;
    [self dismissAnimated];
    return;
}

// [0x3a727c..0x3a7434]
- (void)layoutCardWithHeight:(double)height {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v3, v30, v4;
    double d10 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, height);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30, height);
    r5 = [self->_cardGlass setFrame:CGRectMake(((height - d9) * 0.5), ((d10 - d8) * 0.5), 170, d3)];
    r6 = hook_or_fn_0x02b0e4(r5, v30, height);
    if ((r6 & 1)) goto label_0x3a732c;
    r7 = hook_or_fn_0x45f670(self->_cardGlass, v30, height);

label_0x3a732c: ;
    r8 = [self->_contentHost viewWithTag:101];
    r9 = [self->_contentHost viewWithTag:102];
    r10 = [(id)r8 setFrame:CGRectMake(18, 16, (d8 + -64), 24)];
    r11 = [(id)r9 setFrame:CGRectMake((d8 + -44), 12, 32, 24)];
    r12 = [self->_spinner setCenter:102];
    r13 = [self->_statusLabel setFrame:CGRectMake(20, -6, (d8 + -40), 48)];
    r14 = [self->_scrollView setFrame:CGRectMake(0.0, 50, (d8 + -40), ((d9 + -50) + -12))];
    r15 = [self->_stackView systemLayoutSizeFittingSize:102 withHorizontalFittingPriority:v3 verticalFittingPriority:v4];
    r16 = [self->_stackView setFrame:CGRectMake(16, 4, (d8 + -40), ((d9 + -50) + -12))];
    r17 = [self->_scrollView setContentSize:102];
    return;
}

// [0x3a7434..0x3a74cc]
- (void)showLoadingInWindow:(id)showLoadingInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = showLoadingInWindow.bounds;
    r2 = [self setFrame:CGRectMake(showLoadingInWindow, d1, d2, d3)];
    r3 = [showLoadingInWindow addSubview:self];
    r4 = [self layoutCardWithHeight:self];
    r5 = [self->_spinner startAnimating];
    r6 = DY_SDK_CALL(CGAffineTransformMakeScale, r5, self);
    r7 = [self->_cardGlass setTransform:&local_0x30];
    r8 = [UIView animateWithDuration:0x20000 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x3a74cc..0x3a7524]
- (void)dismissAnimated {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;
}

// [0x3a7524..0x3a7880]
- (void)handleRowTap:(id)handleRowTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x18, local_0x20;
    DYVal cond, stack_chk_guard;
    r1 = handleRowTap.view;
    r2 = [(id)r1 tag];
    if (cond < 0) goto label_0x3a786c;
    r3 = [self->_streams count];
    if ((r2 - 0x7d0) >= r3) goto label_0x3a786c;
    r4 = [self->_streams objectAtIndexedSubscript:(r2 - 0x7d0)];
    r5 = [(id)r4 copyOnly];
    if (!r5) goto label_0x3a7678;
    r6 = [(id)r4 urlString];
    r7 = [UIPasteboard generalPasteboard];
    r8 = [(id)r7 setString:((r6 == 0) ? @"" : r6)];
    r9 = [DKPromptContent new];
    r10 = [(id)r4 label];
    r11 = [NSString stringWithFormat:@"已复制 %@"];
    r12 = [(id)r9 setTitle:r11];
    r13 = [(id)r4 urlString];
    r14 = [(id)r9 setSubtitle:r13];
    r15 = [(id)r9 setTone:2];
    r16 = [self targetScene];
    if (!r16) goto label_0x3a779c;
    goto label_0x3a77b0;

label_0x3a7678: ;
    r17 = [(id)r4 urlString];
    r18 = [NSArray arrayWithObjects:&local_0x20 count:1];
    r19 = [(id)r4 label];
    r20 = [DKMediaCandidate candidateWithURLs:r18 tag:((r19 == 0) ? @"parse" : r19)];
    r21 = [(id)r4 kind];
    r22 = [NSArray arrayWithObjects:&local_0x18 count:1];
    r23 = [DKMediaSaveItem itemWithKind:r21 primary:r22];
    r24 = [(id)r4 kind];
    if (r24 != 4) goto label_0x3a7778;
    r25 = [(id)r16 parsedTitle];
    r26 = [(id)r25 length];
    if (!r26) goto label_0x3a7778;
    r27 = [(id)r16 parsedTitle];
    r28 = [(id)r23 setSuggestedName:r27];

label_0x3a7778: ;
    r29 = [(id)r16 targetScene];
    if (!r29) goto label_0x3a77dc;
    goto label_0x3a77f0;

label_0x3a779c: ;
    r30 = hook_or_fn_0x031004(r16);
    r31 = hook_or_fn_0x02e578(@"custom_parse_copy", r30);
    r32 = hook_or_fn_0x02e570(r20, r30, @"custom_parse_copy");
    goto label_0x3a7860;

label_0x3a77dc: ;
    r33 = hook_or_fn_0x031004(r30);
    r34 = [(id)r30 dismissAnimated];
    r35 = [NSArray arrayWithObjects:&local_0x10 count:1];
    r36 = [(id)r4 label];
    r37 = [@"自定义解析·" stringByAppendingString:r36];
    r38 = hook_or_fn_0x4e972c(r35, r37, r33, 1);

label_0x3a7860: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3a787c;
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
    r1 = [handleRowLongPress state];
    if (r1 != 1) goto label_0x3a7a54;
    r2 = handleRowLongPress.view;
    r3 = [(id)r2 tag];
    if (r1 < 1) goto label_0x3a7a54;
    r4 = [self->_streams count];
    if ((r3 - 0x7d0) >= r4) goto label_0x3a7a54;
    r5 = [self->_streams objectAtIndexedSubscript:(r3 - 0x7d0)];
    r6 = [(id)r5 urlString];
    r7 = [UIPasteboard generalPasteboard];
    r8 = [(id)r7 setString:r6];
    r9 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r10 = [(id)r9 impactOccurred];
    r11 = [DKPromptContent new];
    r12 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r13 = [UIImage systemImageNamed:@"link" withConfiguration:r12];
    r14 = [(id)r11 setIcon:r13];
    r15 = [(id)r5 label];
    r16 = [NSString stringWithFormat:@"已复制直链（%@）"];
    r17 = [(id)r11 setTitle:r16];
    r18 = [(id)r5 urlString];
    r19 = [(id)r11 setSubtitle:r18];
    r20 = [(id)r11 setTone:2];
    r21 = [self targetScene];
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
    r1 = [self->_spinner stopAnimating];
    r2 = error.length;
    if (!result) goto label_0x3a7bc0;
    if (r2) goto label_0x3a7bc0;
    r3 = [self->_statusLabel setHidden:1];
    r4 = [self->_scrollView setHidden:0];
    r5 = [result streams];
    self->_streams = ((r5 == 0) ? NSArray0__struct : r5);
    r6 = [self->_stackView arrangedSubviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x140 objects:&local_0x248 count:16];
    if (!r7) goto label_0x3a7b88;

label_0x3a7b40: ;

label_0x3a7b44: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x3a7b54;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x3a7b54: ;
    r9 = [self->_stackView removeArrangedSubview:v8[0]];
    r10 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r7) goto label_0x3a7b44;
    r11 = [(id)r6 countByEnumeratingWithState:&local_0x140 objects:&local_0x248 count:16];
    if (r11) goto label_0x3a7b40;
    if (!(self->_lightTheme & 1)) goto label_0x3a7bf8;
    r12 = [UIColor colorWithWhite:&local_0x140 alpha:&local_0x248];
    goto label_0x3a7c04;
    r13 = [(*NSArray0__struct) length];
    r14 = [self[(*0)] setText:((r13 == 0) ? @"解析失败，请检查接口地址" : (*NSArray0__struct))];
    r15 = [self[(*0)] setHidden:0];
    r16 = [self[0[0x4]] setHidden:1];
    goto label_0x3a8948;

label_0x3a7bf8: ;
    r17 = [(id)v0 whiteColor];

label_0x3a7c04: ;
    if (!(self->_lightTheme & 1)) goto label_0x3a7c24;
    goto label_0x3a7c30;

label_0x3a7c24: ;

label_0x3a7c30: ;
    r18 = [(id)v0 colorWithWhite:v2 alpha:v3];
    if (!(self->_lightTheme & 1)) goto label_0x3a7c5c;
    goto label_0x3a7c68;

label_0x3a7c5c: ;

label_0x3a7c68: ;
    r19 = [(id)v0 colorWithWhite:v2 alpha:v3];
    if (!(self->_lightTheme & 1)) goto label_0x3a7c94;
    goto label_0x3a7ca0;

label_0x3a7c94: ;

label_0x3a7ca0: ;
    r20 = [(id)v0 colorWithWhite:v2 alpha:v3];
    if (!(self->_lightTheme & 1)) goto label_0x3a7ccc;
    goto label_0x3a7cf4;

label_0x3a7ccc: ;
    if (!(self->_solidTheme & 1)) goto label_0x3a7ce8;
    goto label_0x3a7cf0;

label_0x3a7ce8: ;

label_0x3a7cf0: ;

label_0x3a7cf4: ;
    r21 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r22 = [result title];
    r23 = [self setParsedTitle:r22];
    r24 = [result author];
    r25 = [(id)r24 length];
    if (r25) goto label_0x3a7d68;
    r26 = [result title];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x3a8968;

label_0x3a7d6c: ;
    r28 = [NSMutableString string];
    r29 = [result author];
    r30 = [(id)r29 length];
    if (!r30) goto label_0x3a7dc4;
    r31 = [result author];
    r32 = [(id)r28 appendFormat:@"@%@"];

label_0x3a7dc4: ;
    r33 = [result createTime];
    r34 = [(id)r33 length];
    if (!r34) goto label_0x3a7e24;
    r35 = [(id)r28 length];
    r36 = [result createTime];
    r37 = [(id)r28 appendFormat:@"%@%@"];
    r38 = [(id)r28 length];
    if (!r38) goto label_0x3a7e6c;
    r39 = [UILabel new];
    r40 = [(id)r39 setText:r28];
    r41 = [UIFont systemFontOfSize:r28 weight:v3];
    r42 = [(id)r39 setFont:r41];
    r43 = [(id)r39 setTextColor:r19];
    r44 = [(id)r39 setNumberOfLines:1];
    r45 = [self->_stackView addArrangedSubview:r39];

label_0x3a7e6c: ;
    r46 = [result title];
    r47 = [(id)r46 length];
    if (!r47) goto label_0x3a7ee8;
    r48 = [UILabel new];
    r49 = [result title];
    r50 = [(id)r48 setText:r49];
    r51 = [UIFont systemFontOfSize:r49 weight:v3];
    r52 = [(id)r48 setFont:r51];
    r53 = [(id)r48 setTextColor:r18];
    r54 = [(id)r48 setNumberOfLines:2];
    r55 = [self->_stackView addArrangedSubview:r48];

label_0x3a7ef0: ;
    r56 = [result stats];
    r57 = [(id)r56 count];
    if (!r57) goto label_0x3a82c0;
    r58 = [UIStackView new];
    r59 = [(id)r58 setAxis:0];
    r60 = [(id)r58 setSpacing:0];
    r61 = [(id)r58 setDistribution:1];
    r62 = [result stats];
    r63 = [(id)r62 countByEnumeratingWithState:&local_0x100 objects:&local_0x1c8 count:16];
    if (!r63) goto label_0x3a82a0;

label_0x3a7f84: ;

label_0x3a7f88: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3a7f98;
    r64 = DY_SDK_CALL(objc_enumerationMutation, r62);

label_0x3a7f98: ;
    r65 = [UIView new];
    r66 = [(id)r65 setBackgroundColor:r21];
    r67 = [(id)r65 layer];
    r68 = [(id)r67 setCornerRadius:11];
    r69 = [(id)r65 layer];
    r70 = [(id)r69 setCornerCurve:(*kCACornerCurveContinuous)];
    r71 = [UIStackView new];
    r72 = [(id)r71 setAxis:1];
    r73 = [(id)r71 setAlignment:3];
    r74 = [(id)r71 setSpacing:3];
    r75 = [(id)r71 setTranslatesAutoresizingMaskIntoConstraints:0];
    r76 = [(id)r65 addSubview:r71];
    r77 = [(id)r71 topAnchor];
    r78 = [(id)r65 topAnchor];
    r79 = [(id)r77 constraintEqualToAnchor:r78 constant:v3];
    r80 = [(id)r71 bottomAnchor];
    r81 = [(id)r65 bottomAnchor];
    r82 = [(id)r80 constraintEqualToAnchor:r81 constant:v3];
    r83 = [(id)r71 leadingAnchor];
    r84 = [(id)r65 leadingAnchor];
    r85 = [(id)r83 constraintEqualToAnchor:r84 constant:v3];
    r86 = [(id)r71 trailingAnchor];
    r87 = [(id)r65 trailingAnchor];
    r88 = [(id)r86 constraintEqualToAnchor:r87 constant:v3];
    r89 = [NSArray arrayWithObjects:&local_0x1a8 count:4];
    r90 = [NSLayoutConstraint activateConstraints:r89];
    r91 = [UILabel new];
    r92 = [v8[0] objectForKeyedSubscript:@"v"];
    r93 = [(id)r91 setText:r92];
    r94 = [UIFont monospacedDigitSystemFontOfSize:r92 weight:4];
    r95 = [(id)r91 setFont:r94];
    r96 = [(id)r91 setTextColor:v0];
    r97 = [(id)r91 setAdjustsFontSizeToFitWidth:1];
    r98 = [(id)r91 setMinimumScaleFactor:1];
    r99 = [(id)r71 addArrangedSubview:r91];
    r100 = [UILabel new];
    r101 = [v8[0] objectForKeyedSubscript:@"k"];
    r102 = [(id)r100 setText:r101];
    r103 = [UIFont systemFontOfSize:r101 weight:4];
    r104 = [(id)r100 setFont:r103];
    r105 = [(id)r100 setTextColor:r19];
    r106 = [(id)r71 addArrangedSubview:r100];
    r107 = [(id)r58 addArrangedSubview:r65];
    if ((0 + 1) < r63) goto label_0x3a7f88;
    r108 = [(id)r62 countByEnumeratingWithState:&local_0x100 objects:&local_0x1c8 count:16];
    if (r108) goto label_0x3a7f84;
    r109 = [r87[r88] addArrangedSubview:r58];

label_0x3a82c0: ;
    r110 = [r87->_streams count];
    if (!r110) goto label_0x3a87d4;

label_0x3a8300: ;
    r111 = [r87->_streams count];
    if (0 >= r111) goto label_0x3a8824;
    r112 = [r87->_streams objectAtIndexedSubscript:0];
    r113 = [UIView new];
    r114 = [(id)r113 setBackgroundColor:r21];
    r115 = [(id)r113 layer];
    r116 = [(id)r115 setCornerRadius:13];
    r117 = [(id)r113 layer];
    r118 = [(id)r117 setCornerCurve:@selector(iconOnlyMode)];
    r119 = [(id)r113 setTag:(0 + 0x7d0)];
    r120 = [(id)r113 setUserInteractionEnabled:1];
    r121 = [[UITapGestureRecognizer alloc] initWithTarget:r87 action:(*kCACornerCurveContinuous)];
    r122 = [[UILongPressGestureRecognizer alloc] initWithTarget:r87 action:@selector(handleRowLongPress:)];
    r123 = [(id)r122 setMinimumPressDuration:r87];
    r124 = [(id)r121 requireGestureRecognizerToFail:r122];
    r125 = [(id)r113 addGestureRecognizer:r121];
    r126 = [(id)r113 addGestureRecognizer:r122];
    r127 = [UIStackView new];
    r128 = [(id)r127 setAxis:0];
    r129 = [(id)r127 setAlignment:3];
    r130 = [(id)r127 setSpacing:3];
    r131 = [(id)r127 setTranslatesAutoresizingMaskIntoConstraints:0];
    r132 = [(id)r113 addSubview:r127];
    r133 = [(id)r127 topAnchor];
    r134 = [(id)r113 topAnchor];
    r135 = [(id)r133 constraintEqualToAnchor:r134 constant:@selector(handleRowLongPress:)];
    r136 = [(id)r127 bottomAnchor];
    r137 = [(id)r113 bottomAnchor];
    r138 = [(id)r136 constraintEqualToAnchor:r137 constant:@selector(handleRowLongPress:)];
    r139 = [(id)r127 leadingAnchor];
    r140 = [(id)r113 leadingAnchor];
    r141 = [(id)r139 constraintEqualToAnchor:r140 constant:@selector(handleRowLongPress:)];
    r142 = [(id)r127 trailingAnchor];
    r143 = [(id)r113 trailingAnchor];
    r144 = [(id)r142 constraintEqualToAnchor:r143 constant:@selector(handleRowLongPress:)];
    r145 = [NSArray arrayWithObjects:&local_0x188 count:4];
    r146 = [NSLayoutConstraint activateConstraints:r145];
    r147 = [(id)r112 kind];
    if (r147 == 1) goto label_0x3a85a4;
    r148 = [(id)r112 kind];

label_0x3a85a4: ;
    r149 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r150 = [UIImage systemImageNamed:((r148 == 4) ? @"music.note" : @"film") withConfiguration:r149];
    r151 = [[UIImageView alloc] initWithImage:r150];
    r152 = [(id)r151 setTintColor:r18];
    r153 = [(id)r151 setContentHuggingPriority:0 forAxis:r149];
    r154 = [(id)r127 addArrangedSubview:r151];
    r155 = [UIStackView new];
    r156 = [(id)r155 setAxis:1];
    r157 = [(id)r155 setSpacing:1];
    r158 = [UILabel new];
    r159 = [(id)r112 label];
    r160 = [(id)r158 setText:r159];
    r161 = [UIFont systemFontOfSize:r159 weight:r149];
    r162 = [(id)r158 setFont:r161];
    r163 = [(id)r158 setTextColor:v0];
    r164 = [(id)r158 setLineBreakMode:4];
    r165 = [(id)r155 addArrangedSubview:r158];
    r166 = [(id)r112 detail];
    r167 = [(id)r166 length];
    if (!r167) goto label_0x3a8720;
    r168 = [UILabel new];
    r169 = [(id)r112 detail];
    r170 = [(id)r168 setText:r169];
    r171 = [UIFont systemFontOfSize:r169 weight:r149];
    r172 = [(id)r168 setFont:r171];
    r173 = [(id)r168 setTextColor:r19];
    r174 = [(id)r168 setLineBreakMode:4];
    r175 = [(id)r155 addArrangedSubview:r168];
    r176 = [(id)r127 addArrangedSubview:r155];
    r177 = [UILabel new];
    r178 = [(id)r177 setText:@"保存 / 长按链"];
    r179 = [UIFont systemFontOfSize:@"保存 / 长按链" weight:r149];
    r180 = [(id)r177 setFont:r179];
    r181 = [(id)r177 setTextColor:r19];
    r182 = [(id)r177 setContentHuggingPriority:0 forAxis:r149];
    r183 = [(id)r177 setContentCompressionResistancePriority:0 forAxis:r149];
    r184 = [(id)r127 addArrangedSubview:r177];
    r185 = [@selector(iconOnlyMode)[r138] addArrangedSubview:r113];
    goto label_0x3a8300;
    r186 = [UILabel new];
    r187 = [(id)r186 setText:@"接口未返回可下载画质直链"];
    r188 = [UIFont systemFontOfSize:@"接口未返回可下载画质直链" weight:r149];
    r189 = [(id)r186 setFont:r188];
    r190 = [(id)r186 setTextColor:r19];
    r191 = [(id)r186 setTextAlignment:1];
    r192 = [@selector(iconOnlyMode)[r138] addArrangedSubview:r186];

label_0x3a8824: ;
    r193 = NSUserDefaults.standardUserDefaults;
    r194 = [(id)r193 boolForKey:@"DYInsCustomParseHintShown_v1"];
    if ((r194 & 1)) goto label_0x3a88c0;
    r195 = NSUserDefaults.standardUserDefaults;
    r196 = [(id)r195 setBool:1 forKey:@"DYInsCustomParseHintShown_v1"];
    r197 = [UILabel new];
    r198 = [(id)r197 setText:@"单击画质保存到相册 · 长按任意项复制直链"];
    r199 = [UIFont systemFontOfSize:@"单击画质保存到相册 · 长按任意项复制直链" weight:@"DYInsCustomParseHintShown_v1"];
    r200 = [(id)r197 setFont:r199];
    r201 = [(id)r197 setTextColor:r20];
    r202 = [(id)r197 setTextAlignment:1];
    r203 = [@selector(iconOnlyMode)[r138] addArrangedSubview:r197];
    r204 = [@selector(iconOnlyMode) bounds];
    r205 = DY_SDK_CALL(CGRectGetWidth, r204, r197, @"DYInsCustomParseHintShown_v1");
    r206 = [@selector(iconOnlyMode)[r138] systemLayoutSizeFittingSize:r197 withHorizontalFittingPriority:@"DYInsCustomParseHintShown_v1" verticalFittingPriority:v4];
    r207 = [UIView animateWithDuration:&local_0xc8 animations:@"DYInsCustomParseHintShown_v1"];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x3a8998;
    return;

label_0x3a8968: ;
    r208 = [(id)r19 createTime];
    r209 = [(id)r208 length];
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

// [0x3a8b98..0x3a8be4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
