// ============================================================================
//  TKKSMessageOverlayView.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSMessageOverlayView : UIView <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x882208 | Instance Size: 360 bytes
//  Members   : 46 ivars, 51 properties, 126 methods, 16 helper/hook funcs
//  Pref Keys : DYInsMessageInteractionMode, DYInsMessagePlusMode, DYInsMessageSearchMode, DYInsMessageSideBarMode, DYInsMessageSlotMode
//  Class Refs: NSArray, NSLayoutConstraint, NSNotificationCenter, NSNumber, NSString, NSUserDefaults, TKKSAccordionSectionCell, TKKSBackgroundView (+43 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x15d4a4..0x15d5a4] // Refs: NSArray
DYVal hook_or_fn_0x15d4a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0;
    r1 = [(id)*(arg0 + 0x30) revealedConversationRow];
    r2 = [(id)r1 closeSwipeAnimated:0];
    r3 = [arg0[0x20] sectionId];
    r4 = [(id)r3 length];
    r5 = [(id)*(arg0 + 0x30) store];
    if (!r4) goto label_0x15d534;
    r6 = [arg0[0x20] sectionId];
    r7 = [(id)r5 toggleSectionById:r6];
    goto label_0x15d540;

label_0x15d534: ;
    r8 = [(id)v0 type];
    r9 = [(id)r5 toggleSection:r8];
    r10 = [(id)*(arg0 + 0x30) tableView];
    r11 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r12 = [(id)r10 reloadRowsAtIndexPaths:r11 withRowAnimation:100];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x15d5a0;
    return *(arg0 + 0x30);

label_0x15d5a0: ;

label_0x15d540: ;
    return (DYVal)DYVal();
}

// [0x15d5a4..0x15d630]
DYVal hook_or_fn_0x15d5a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)*(arg0 + 0x20) revealedConversationRow];
    r2 = [(id)r1 closeSwipeAnimated:0];
    r3 = [(id)*(arg0 + 0x20) delegate];
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, @selector(overlayDidSelectChatItem:), 0, arg3);
    if (!(r4 & 1)) goto label_0x15d624;
    r5 = [(id)*(arg0 + 0x20) delegate];
    r6 = [(id)r5 overlayDidSelectChatItem:arg1];

label_0x15d624: ;
    return arg1;
}

// [0x15d630..0x15d6a8]
DYVal hook_or_fn_0x15d630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x20) revealedConversationRow];
    if (r1 == arg1) goto label_0x15d68c;
    r2 = [(id)*(arg0 + 0x20) revealedConversationRow];
    r3 = [(id)r2 closeSwipeAnimated:1];
    r4 = [(id)*(arg0 + 0x20) setRevealedConversationRow:arg1];
    return arg1;

label_0x15d68c: ;
    return (DYVal)DYVal();
}

// [0x15d6a8..0x15d740]
DYVal hook_or_fn_0x15d6a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30, v4;
    r1 = [(id)*(arg0 + 0x20) revealedConversationRow];
    r2 = [(id)r1 closeSwipeAnimated:0];
    r3 = [(id)*(arg0 + 0x20) delegate];
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, @selector(overlayDidLongPressChatItem:anchor:point:), 0, v30);
    if (!(r4 & 1)) goto label_0x15d730;
    r5 = [(id)*(arg0 + 0x20) delegate];
    r6 = [(id)r5 overlayDidLongPressChatItem:arg1 anchor:arg2 point:v4];
    return arg1;

label_0x15d730: ;
    return (DYVal)DYVal();
}

// [0x15d740..0x15d7ac]
DYVal hook_or_fn_0x15d740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(overlaySwipeActionsForChatItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15d794;
    r3 = [(id)r1 overlaySwipeActionsForChatItem:arg1];
    goto label_0x15d798;
    return NSArray0__struct;

label_0x15d794: ;
label_0x15d798: ;
    return (DYVal)DYVal();
}

// [0x15d7ac..0x15da40]
DYVal hook_or_fn_0x15d7ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] piecesHeader];
    r2 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [arg0[0x20] waveHeader];
    r4 = [(id)r3 setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [arg0[0x20] bubbleWall];
    r6 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = [arg0[0x20] coupleCard];
    r8 = [(id)r7 setFrame:CGRectMake(d0, d1, d2, d3)];
    r9 = [arg0[0x20] countdownBarView];
    r10 = [(id)r9 setFrame:CGRectMake(d0, d1, d2, d3)];
    r11 = [arg0[0x20] bentoPolaroidHeader];
    r12 = [(id)r11 setFrame:CGRectMake(d0, d1, d2, d3)];
    r13 = [arg0[0x20] coverFlowHeader];
    r14 = [(id)r13 setFrame:CGRectMake(d0, d1, d2, d3)];
    r15 = [arg0[0x20] postcardDeskHeader];
    r16 = [(id)r15 setFrame:CGRectMake(d0, d1, d2, d3)];
    r17 = [arg0[0x20] calendarDiaryHeader];
    r18 = [(id)r17 setFrame:CGRectMake(d0, d1, d2, d3)];
    r19 = [arg0[0x20] musicPlayerCardView];
    r20 = [(id)r19 setFrame:CGRectMake(d0, d1, d2, d3)];
    r21 = [arg0[0x20] unifiedCardStackView];
    r22 = [(id)r21 setFrame:CGRectMake(d0, d1, d2, d3)];
    r23 = [arg0[0x20] letterListStyleView];
    r24 = [(id)r23 setFrame:CGRectMake(d0, d1, d2, d3)];
    r25 = [arg0[0x20] channelListStyleView];
    r26 = [(id)r25 setFrame:CGRectMake(d0, d1, d2, d3)];
    r27 = [arg0[0x20] railListStyleView];
    r28 = [(id)r27 setFrame:CGRectMake(d0, d1, d2, d3)];
    r29 = [arg0[0x20] filterBar];
    r30 = [(id)r29 setHidden:arg0[0x1e8]];
    if (arg0[0x1e8] != 1) goto label_0x15d9f8;
    goto label_0x15da10;

label_0x15d9f8: ;

label_0x15da10: ;
    r31 = [arg0[0x20] filterBar];
    r32 = [(id)r31 setFrame:CGRectMake(d0, d1, d2, d3)];
    return r31;
}

// [0x15da40..0x15da70]
DYVal hook_or_fn_0x15da40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] refreshControl];
    r2 = [(id)r1 endRefreshing];
    return r1;
}

// [0x15da70..0x15db18] // GlobalBlock struct @ 0x73ec00 | Refs: NSNumber, TKKSConfig
DYVal __global_block_invoke_0x15da70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v2;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 headerMode];
    r3 = [NSNumber numberWithInteger:r2];
    r4 = [@[0x800e50, @(9007199261271543), 0x800e80, @(9007199261271543), 0x800eb0, @(9007199261271543), 0x800ee0, @(9007199261271543)] indexOfObject:r3];
    if (r4 != 9223372036854775807) goto label_0x15dad4;
    goto label_0x15dae8;

label_0x15dad4: ;
    r5 = [@[0x800e50, @(9007199261271543), 0x800e80, @(9007199261271543), 0x800eb0, @(9007199261271543), 0x800ee0, @(9007199261271543)] count];

label_0x15dae8: ;
    r6 = [@[0x800e50, @(9007199261271543), 0x800e80, @(9007199261271543), 0x800eb0, @(9007199261271543), 0x800ee0, @(9007199261271543)] objectAtIndexedSubscript:v2];
    r7 = [(id)r6 integerValue];
    r8 = [(id)r1 setHeaderMode:r7];
    return r1;
}

// [0x15db18..0x15dbdc] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x15db18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = hook_or_fn_0x15dbdc(arg0, 0, (v29 - 0x31), arg3);
    r2 = [UIGraphicsImageRendererFormat defaultFormat];
    r3 = [(id)r2 setOpaque:0];
    r4 = [[UIGraphicsImageRenderer alloc] initWithSize:r2 format:arg3];
    r5 = [(id)r4 imageWithActions:&local_0x0];
    r6 = [(id)r5 imageWithRenderingMode:1];
    return r6;
}

// [0x15dbdc..0x15dd28]
DYVal hook_or_fn_0x15dbdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, tmp10;
    DYVal local_0x8;
    DYVal stack_chk_guard, v11, v12, w10, w14, w15, w9;
    if (!arg1) goto label_0x15dc08;
    *arg1 = 0;

label_0x15dc08: ;
    if (!arg2) goto label_0x15dc10;
    *arg2 = 0;
    r1 = [(id)arg0 CGImage];
    if (!r1) goto label_0x15dd0c;
    r2 = DY_SDK_CALL(bzero, &local_0x8, 1024);
    r3 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r2, 1024);
    r4 = DY_SDK_CALL(CGBitmapContextCreate, &local_0x8, 16, 16, 8);
    r5 = DY_SDK_CALL(CGColorSpaceRelease, r3, 16, 16, 8);
    if (!r4) goto label_0x15dd0c;
    r6 = DY_SDK_CALL(CGContextSetInterpolationQuality, r4, 2, 16, 8);
    r7 = [(id)arg0 CGImage];
    r8 = DY_SDK_CALL(CGContextDrawImage, r4, r7, 16, 8);
    r9 = DY_SDK_CALL(CGContextRelease, r4, r7, 16, 8);
    if (!256) goto label_0x15dcdc;

label_0x15dc84: ;
    if ((*v11) < 40) goto label_0x15dcd0;
    tmp10 = (((w15 hi ((w14 hi (*v11)) ? w14 : (*v11))) ? w15 : ((w14 hi (*v11)) ? w14 : (*v11))) - ((w15 < ((w14 < (*v11)) ? w14 : (*v11))) ? w15 : ((w14 < (*v11)) ? w14 : (*v11))));

label_0x15dcd0: ;
    if ((v12 - 1)) goto label_0x15dc84;

label_0x15dcdc: ;
    if (!arg2) goto label_0x15dcec;
    *arg2 = (w10 hi 15);

label_0x15dcec: ;
    if (!arg1) goto label_0x15dd0c;
    *arg1 = (w9 >= 0);
    if ((*stack_chk_guard) != (w9 >= 0)) goto label_0x15dd24;
    return arg0;

label_0x15dd24: ;

label_0x15dc10: ;
label_0x15dd0c: ;
    return (DYVal)DYVal();
}

// [0x15dd28..0x15ddd4] // Refs: UIBezierPath
DYVal hook_or_fn_0x15dd28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0;
    r1 = [arg0[0x20] size];
    if (d0 ls 0.0) goto label_0x15ddcc;
    if (d1 ls 0.0) goto label_0x15ddcc;
    if (arg0[0x38] == 1) goto label_0x15ddb0;
    r2 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r3 = [(id)r2 addClip];

label_0x15ddb0: ;
    return [arg0[0x20] drawInRect:v2];

label_0x15ddcc: ;
    return v0;
}

// [0x15ddd4..0x15e454] // Refs: UIButton, UICollectionViewCell, UIImage, UIImageView
DYVal hook_or_fn_0x15ddd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, tmp64;
    DYVal local_0x10, local_0x5f, local_0x60;
    DYVal stack_chk_guard, v3, v4, v8, v9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d13 = 0.0, d8 = 0.0;
    if (!arg1) goto label_0x15e428;
    if (arg1 == arg0[0x8]) goto label_0x15e428;
    r1 = [(id)arg1 isHidden];
    if ((r1 & 1)) goto label_0x15e428;
    r2 = [(id)arg1 alpha];
    if (d0 > 0.05) goto label_0x15e428;
    r3 = [UITableViewCell class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x15e428;
    r5 = [UICollectionViewCell class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x15e428;
    r7 = [(id)arg1 class];
    r8 = DY_SDK_CALL(NSStringFromClass, r7, r5, arg2, arg3);
    r9 = [(id)r8 length];
    if (!r9) goto label_0x15df14;
    r10 = [(id)r8 containsString:@"SideBar"];
    if ((r10 & 1)) goto label_0x15df0c;
    r11 = [(id)r8 containsString:@"Search"];
    if ((r11 & 1)) goto label_0x15df0c;
    r12 = [(id)r8 containsString:@"Plus"];
    if ((r12 & 1)) goto label_0x15df0c;
    r13 = [(id)r8 containsString:@"Avatar"];
    if ((r13 & 1)) goto label_0x15df0c;
    r14 = [(id)r8 containsString:@"Badge"];
    if ((r14 & 1)) goto label_0x15df0c;
    r15 = [(id)r8 containsString:@"RedPoint"];
    if ((r15 & 1)) goto label_0x15df0c;
    r16 = [(id)r8 containsString:@"Dot"];
    if ((r16 & 1)) goto label_0x15df0c;
    r17 = [(id)r8 containsString:@"Loading"];
    if ((r17 & 1)) goto label_0x15df0c;
    r18 = [(id)r8 containsString:@"Skeleton"];
    if ((r18 & 1)) goto label_0x15df0c;
    r19 = [(id)r8 containsString:@"Refresh"];
    if (!r19) goto label_0x15e230;

label_0x15df0c: ;
    goto label_0x15e420;

label_0x15df18: ;
    if (!(arg3 & 1)) goto label_0x15df24;

label_0x15df1c: ;
    goto label_0x15dff0;
    r20 = [(id)r8 length];
    if (!r20) goto label_0x15df78;
    r21 = [(id)r8 containsString:@"Theme"];
    if ((r21 & 1)) goto label_0x15df70;
    r22 = [(id)r8 containsString:@"Skin"];
    if ((r22 & 1)) goto label_0x15df70;
    r23 = [(id)r8 containsString:@"Dress"];
    if ((r23 & 1)) goto label_0x15df70;
    r24 = [(id)r8 containsString:@"ResourceSlot"];
    if (!(r24 & 1)) goto label_0x15e0f4;

label_0x15df70: ;
    goto label_0x15dfec;
    r25 = [(id)r8 length];
    if (!r25) goto label_0x15dfe8;
    r26 = [(id)r8 hasPrefix:@"UI"];
    if ((r26 & 1)) goto label_0x15dfe8;
    r27 = [(id)r8 hasPrefix:@"_UI"];
    if ((r27 & 1)) goto label_0x15dfe8;
    r28 = [(id)r8 hasPrefix:@"AWE"];
    if ((r28 & 1)) goto label_0x15dfe8;
    r29 = [(id)r8 hasPrefix:@"IES"];
    if ((r29 & 1)) goto label_0x15dfe8;
    r30 = [(id)r8 hasPrefix:@"BD"];
    if ((r30 & 1)) goto label_0x15dfe8;
    r31 = [(id)r8 hasPrefix:@"DUX"];
    if (!(r31 & 1)) goto label_0x15e1f8;

label_0x15dfe8: ;
    r32 = [(id)arg1 bounds];
    r33 = [(id)arg1 convertRect:(*arg0) toView:v3];
    r34 = DY_SDK_CALL(CGRectGetMidX, r33, (*arg0));
    if (d13 hi 14) goto label_0x15e3b4;
    if (d10 < (arg0[0x10] + -14)) goto label_0x15e3b4;
    r35 = DY_SDK_CALL(CGRectGetMaxY, r34, (*arg0));
    if ((arg0[0x10] + -14) < (arg0[0x10] + 68)) goto label_0x15e3b4;
    if (d8 hi (arg0[0x18] * 0.44)) goto label_0x15e3b4;
    r36 = [UIButton class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r36, (*arg0));
    if (!(r37 & 1)) goto label_0x15e0c8;
    r38 = [(id)arg1 currentImage];
    if (!r38) goto label_0x15e1b4;
    goto label_0x15e280;

label_0x15e0c8: ;
    r39 = [UIImageView class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r39);
    if (!(r40 & 1)) goto label_0x15e10c;
    r41 = [(id)arg1 image];
    goto label_0x15e28c;

label_0x15e0f4: ;
    r42 = [(id)r8 containsString:@"Decorat"];
    if ((r42 & 1)) goto label_0x15df1c;
    goto label_0x15df7c;

label_0x15e10c: ;
    r43 = [(id)arg1 layer];
    r44 = [(id)r43 contents];
    if (!r44) goto label_0x15e1a8;
    r45 = DY_SDK_CALL(CFGetTypeID, r44);
    r46 = DY_SDK_CALL(CGImageGetTypeID, r45);
    if (r45 != r46) goto label_0x15e1a8;
    r47 = DY_SDK_CALL(CGImageGetWidth, r44);
    if (r47 < 12) goto label_0x15e1a8;
    r48 = DY_SDK_CALL(CGImageGetHeight, r44);
    if (r48 < 12) goto label_0x15e1a8;
    r49 = UIScreen.mainScreen;
    r50 = [(id)r49 scale];
    r51 = [UIImage imageWithCGImage:r44 scale:0 orientation:v4];
    goto label_0x15e1ac;

label_0x15e1a8: ;

label_0x15e1ac: ;
    goto label_0x15e288;
    r52 = [(id)arg1 imageForState:0];
    if (!r52) goto label_0x15e1d4;
    goto label_0x15e27c;
    r53 = [(id)arg1 currentBackgroundImage];
    if (!r53) goto label_0x15e20c;
    goto label_0x15e274;

label_0x15e1f8: ;
    r54 = [(id)r8 hasPrefix:@"TKKS"];
    goto label_0x15dfec;
    r55 = [(id)arg1 backgroundImageForState:0];
    if (!r55) goto label_0x15e248;
    goto label_0x15e270;

label_0x15e230: ;
    r56 = [(id)r8 hasPrefix:@"TKKS"];
    if (!(r56 & 1)) goto label_0x15df18;
    goto label_0x15e424;

label_0x15e248: ;
    r57 = [(id)arg1 imageView];
    r58 = [(id)r57 image];

label_0x15e27c: ;

label_0x15e288: ;

label_0x15e28c: ;
    if (!r58) goto label_0x15e2b8;
    r59 = [(id)r58 size];
    if (d0 > 10) goto label_0x15e2b8;
    r60 = [(id)r58 size];
    if (d1 > 10) goto label_0x15e2b8;
    r61 = [(id)r58 isSymbolImage];
    if (!(r61 & 1)) goto label_0x15e43c;

label_0x15e2b8: ;
    if (!0) goto label_0x15e3b0;
    r62 = hook_or_fn_0x15dbdc(0, &local_0x5f, 0);
    if (!(v9 & 1)) goto label_0x15e394;

label_0x15e2e4: ;
    r63 = [0 renderingMode];
    tmp64 = ((r63 == 2) ? ((r42 != 0) ? (((r42 != 0) ? 60 : 0) + 0x2d) : ((r42 != 0) ? 60 : 0)) : (((r42 != 0) ? (((r42 != 0) ? 60 : 0) + 0x2d) : ((r42 != 0) ? 60 : 0)) + 0x14));
    r65 = [UIButton class];
    r66 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r65);
    if ((((r63 != 2) ? (tmp64 + 15) : tmp64) + (30 - 0xc052000000000000)) <= arg0[0x38]) goto label_0x15e3b0;
    *(arg0 + 0x38) = (((r63 != 2) ? (tmp64 + 15) : tmp64) + (30 - 0xc052000000000000));
    if (!arg0[0x28]) goto label_0x15e378;
    *arg0[0x28] = 0;

label_0x15e378: ;
    if (!arg0[0x30]) goto label_0x15e3b0;
    *arg0[0x30] = r8;
    goto label_0x15e3b0;

label_0x15e394: ;
    if (arg0[0x20] != 1) goto label_0x15e3b0;
    r67 = [0 renderingMode];
    if (r67 != 2) goto label_0x15e448;

label_0x15e3b4: ;
    if (!arg2) goto label_0x15e424;
    r68 = [(id)arg1 subviews];
    r69 = [(id)r68 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (!r69) goto label_0x15e41c;

label_0x15e3e4: ;
    if ((*v8) == (*v8)) goto label_0x15e3f4;
    r70 = DY_SDK_CALL(objc_enumerationMutation, r68);
    r71 = hook_or_fn_0x15ddd4(arg0, (*v8)[0], (arg2 - 1), r42);
    if ((0 + 1) < r69) goto label_0x15e3e8;
    r72 = [(id)r68 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (r72) goto label_0x15e3e4;

label_0x15e41c: ;

label_0x15e420: ;
    if ((*stack_chk_guard) != v8) goto label_0x15e450;
    return arg1;
    goto label_0x15e2bc;

label_0x15e448: ;
    goto label_0x15e2e4;

label_0x15e450: ;

label_0x15df14: ;
label_0x15df24: ;
label_0x15df78: ;
label_0x15df7c: ;
label_0x15dfec: ;
label_0x15dff0: ;
label_0x15e1b4: ;
label_0x15e1d4: ;
label_0x15e20c: ;
label_0x15e270: ;
label_0x15e274: ;
label_0x15e280: ;
label_0x15e2bc: ;
label_0x15e3b0: ;
label_0x15e3e8: ;
label_0x15e3f4: ;
label_0x15e424: ;
label_0x15e428: ;
label_0x15e43c: ;
    return (DYVal)DYVal();
}

// [0x15e454..0x15e66c] // GlobalBlock struct @ 0x73ebe0 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x15e454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    r1 = [UIColor blackColor];
    r2 = [(id)r1 setStroke];
    r3 = [UIBezierPath bezierPath];
    r4 = [(id)r3 setLineWidth:arg2];
    r5 = [(id)r3 setLineCapStyle:1];
    r6 = [(id)r3 setLineJoinStyle:1];
    r7 = [(id)r3 moveToPoint:1];
    r8 = [(id)r3 addQuadCurveToPoint:1 controlPoint:arg3];
    r9 = [(id)r3 addLineToPoint:1];
    r10 = [(id)r3 addLineToPoint:1];
    r11 = [(id)r3 addLineToPoint:1];
    r12 = [(id)r3 addLineToPoint:1];
    r13 = [(id)r3 addLineToPoint:1];
    r14 = [(id)r3 stroke];
    r15 = [UIBezierPath bezierPath];
    r16 = [(id)r15 setLineWidth:1];
    r17 = [(id)r15 setLineCapStyle:1];
    r18 = [(id)r15 setLineJoinStyle:1];
    r19 = [(id)r15 moveToPoint:1];
    r20 = [(id)r15 addLineToPoint:1];
    r21 = [(id)r15 addLineToPoint:1];
    r22 = [(id)r15 addLineToPoint:1];
    r23 = [(id)r15 addLineToPoint:1];
    r24 = [(id)r15 addLineToPoint:1];
    r25 = [(id)r15 addQuadCurveToPoint:1 controlPoint:arg3];
    r26 = [(id)r15 addLineToPoint:1];
    r27 = [(id)r15 stroke];
    r28 = [UIBezierPath bezierPath];
    r29 = [(id)r28 setLineWidth:1];
    r30 = [(id)r28 setLineCapStyle:1];
    r31 = [(id)r28 moveToPoint:1];
    r32 = [(id)r28 addLineToPoint:1];
    r33 = [(id)r28 moveToPoint:1];
    r34 = [(id)r28 addLineToPoint:1];
    r35 = [(id)r28 stroke];
    return r3;
}

// [0x15e66c..0x15e690]
DYVal hook_or_fn_0x15e66c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) syncAdaptiveContrastFromBackdrop];
    return *(arg0 + 0x20);
}

// [0x15e690..0x15e6b4]
DYVal hook_or_fn_0x15e690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) syncExternalThemeBackgroundIfNeeded];
    return *(arg0 + 0x20);
}

// [0x15e6b4..0x15e948] // Refs: NSArray, NSLayoutConstraint, TKKSGlassCardView, UIButton
DYVal hook_or_fn_0x15e6b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x58;
    DYVal stack_chk_guard, v30;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:arg2 tintAlpha:v30];
    r2 = [(id)r1 setCapsuleShape:1];
    r3 = [(id)r1 setInteractiveGlass:1];
    r4 = [(id)r1 setPrefersClearGlass:1];
    r5 = [arg0[0x20]->_navBarView addSubview:r1];
    r6 = [UIButton buttonWithType:1];
    r7 = [(id)r6 setTranslatesAutoresizingMaskIntoConstraints:0];
    r8 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r9 = [(id)r6 setTintColor:r8];
    r10 = [(id)r6 imageView];
    r11 = [(id)r10 setContentMode:1];
    r12 = [(id)r6 addTarget:arg0[0x20] action:arg2 forControlEvents:64];
    r13 = [(id)r1 contentView];
    r14 = [(id)r13 addSubview:r6];
    r15 = [(id)r6 topAnchor];
    r16 = [(id)r1 contentView];
    r17 = [(id)r16 topAnchor];
    r18 = [(id)r15 constraintEqualToAnchor:r17];
    r19 = [(id)r6 bottomAnchor];
    r20 = [(id)r1 contentView];
    r21 = [(id)r20 bottomAnchor];
    r22 = [(id)r19 constraintEqualToAnchor:r21];
    r23 = [(id)r6 leadingAnchor];
    r24 = [(id)r1 contentView];
    r25 = [(id)r24 leadingAnchor];
    r26 = [(id)r23 constraintEqualToAnchor:r25];
    r27 = [(id)r6 trailingAnchor];
    r28 = [(id)r1 contentView];
    r29 = [(id)r28 trailingAnchor];
    r30 = [(id)r27 constraintEqualToAnchor:r29];
    r31 = [NSArray arrayWithObjects:&local_0x58 count:4];
    r32 = [NSLayoutConstraint activateConstraints:r31];
    if (!arg1) goto label_0x15e92c;
    *arg1 = r6;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x15e944;
    return r1;

label_0x15e944: ;

label_0x15e92c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSMessageOverlayView

@implementation TKKSMessageOverlayView

// [0x157b98..0x157c4c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x157c40;
    r2 = [[TKKSMessageStore alloc] init];
    r1->_store = r2;
    r3 = [(id)r1 setupUI];
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [(id)r4 addObserver:r1 selector:@selector(applyConfigChanges) name:@"TKKSConfigDidChangeNotification" object:0];
    r6 = NSNotificationCenter.defaultCenter;
    r7 = [(id)r6 addObserver:r1 selector:@selector(handleCardActiveGroupChanged) name:@"TKKSCardActiveGroupDidChangeNotification" object:0];
    r8 = [(id)r1 applyConfigChanges];

label_0x157c40: ;
    return r1;
}

// [0x157c4c..0x157e28]
- (void)handleCardActiveGroupChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v0, v2;
    r1 = [TKKSCardDataBus shared];
    r2 = [(id)r1 activeGroupId];
    r3 = [(id)r1 syncGroupToList];
    if (!(r3 & 1)) goto label_0x157cd8;
    r4 = [(id)r2 isEqualToString:@"all"];
    if (!r4) goto label_0x157cf4;
    r5 = [self store];
    r6 = [(id)r5 setCustomGroupSidFilter:0];
    r7 = [self store];
    goto label_0x157dc0;

label_0x157cd8: ;
    r8 = [self store];
    r9 = [(id)r8 setCustomGroupSidFilter:0];
    goto label_0x157dc4;

label_0x157cf4: ;
    r10 = [(id)r2 isEqualToString:@"unread"];
    if (!r10) goto label_0x157d38;
    r11 = [self store];
    r12 = [(id)r11 setCustomGroupSidFilter:0];
    r13 = [self store];
    goto label_0x157dc0;

label_0x157d38: ;
    r14 = [(id)r2 isEqualToString:@"pinned"];
    if (!r14) goto label_0x157d7c;
    r15 = [self store];
    r16 = [(id)r15 setCustomGroupSidFilter:0];
    r17 = [self store];
    goto label_0x157dc0;

label_0x157d7c: ;
    r18 = [(id)r2 isEqualToString:@"group"];
    r19 = [self store];
    if (!r18) goto label_0x157df0;
    r20 = [(id)r19 setCustomGroupSidFilter:0];
    r21 = [self store];

label_0x157dc0: ;
    r22 = [(id)v0 setActiveFilter:v2];
    r23 = [self tableView];
    r24 = [(id)r23 reloadData];
    return;

label_0x157df0: ;
    r25 = [(id)v0 setActiveFilter:v2];
    r26 = [(id)r1 activeCustomGroupSidSet];
    r27 = [(id)r23 store];
    r28 = [(id)r27 setCustomGroupSidFilter:r26];
    goto label_0x157dc4;

label_0x157dc4: ;
    return;
}

// [0x157e28..0x157e74]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x157e74..0x159a4c]
- (void)setupUI {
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
    DYVal r209, r210, r211, r212;
    DYVal local_0x118, local_0x140, local_0x168, local_0x190, local_0x1b8, local_0x1e0, local_0x208, local_0x230, local_0x258, local_0x280, local_0x2a8, local_0x2d0;
    DYVal local_0x2f8, local_0x320, local_0x348, local_0x370, local_0x398, local_0x3c0, local_0x3e8, local_0x410, local_0x438, local_0x460, local_0x488, local_0x4b0;
    DYVal local_0x4d8, local_0x500, local_0x528, local_0x550, local_0x578, local_0x5a0, local_0x5c8, local_0x5f0, local_0x618, local_0x640, local_0x668, local_0x690;
    DYVal local_0x6b8, local_0x6e0, local_0x708, local_0x730, local_0x758, local_0x78, local_0x780, local_0x7a8, local_0x7d0, local_0x7d8, local_0x7e0, local_0x808;
    DYVal local_0xa0, local_0xc8, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v4, v5, w1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self setClipsToBounds:1];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 preferredInterfaceStyle];
    r4 = [self setOverrideUserInterfaceStyle:r3];
    r5 = [self bounds];
    r6 = [[TKKSBackgroundView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_backgroundView = r6;
    r7 = [self->_backgroundView setWallpaperScope:1];
    *(v29 - 0xb8) = /* weak */ self;
    r8 = [self->_backgroundView setOnBackdropLuminanceChanged:(v29 - 0xe0)];
    r9 = [self->_backgroundView setOnRequestExternalThemeSync:&local_0x808];
    r10 = [self addSubview:self->_backgroundView];
    r11 = [[UIView alloc] init];
    self->_navBarView = r11;
    r12 = [UIColor clearColor];
    r13 = [self->_navBarView setBackgroundColor:r12];
    r14 = [self addSubview:self->_navBarView];
    r15 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r16 = (&local_0x7e0[0x10])(&local_0x7e0, &local_0x7d8, @selector(tapMenu));
    self->_navMenuGlass = r16;
    self->_menuButton = 0;
    r17 = hook_or_fn_0x13e734(1, &local_0x7d8, @selector(tapMenu));
    r18 = [self->_menuButton setImage:r17 forState:0];
    r19 = (&local_0x7e0[0x10])(&local_0x7e0, &local_0x7d8, @selector(tapQuickSwitchMode), 0);
    self->_navStatusGlass = r19;
    self->_statusButton = 0;
    r20 = [self updateStatusButtonIcon];
    r21 = [[TKKSGlassCardView alloc] initWithCornerRadius:@selector(tapQuickSwitchMode) tintAlpha:0];
    self->_navTitleGlass = r21;
    r22 = [self->_navTitleGlass setCapsuleShape:1];
    r23 = [self->_navTitleGlass setInteractiveGlass:1];
    r24 = [self->_navTitleGlass setPrefersClearGlass:1];
    r25 = [self->_navBarView addSubview:self->_navTitleGlass];
    r26 = [[UILabel alloc] init];
    self->_navTitleLabel = r26;
    r27 = [self->_navTitleLabel setTranslatesAutoresizingMaskIntoConstraints:0];
    r28 = [TKKSConfig shared];
    r29 = [(id)r28 messageNavTitle];
    r30 = [(id)r29 length];
    r31 = [self->_navTitleLabel setText:((r30 == 0) ? @"消息" : r29)];
    r32 = [UIFont systemFontOfSize:((r30 == 0) ? @"消息" : r29) weight:0];
    r33 = [self->_navTitleLabel setFont:r32];
    r34 = [self->_navTitleLabel setTextColor:r15];
    r35 = [self->_navTitleLabel setTextAlignment:1];
    r36 = [self->_navTitleLabel setUserInteractionEnabled:1];
    r37 = [self->_navTitleGlass contentView];
    r38 = [(id)r37 addSubview:self->_navTitleLabel];
    r39 = [self->_navTitleLabel topAnchor];
    r40 = [self->_navTitleGlass contentView];
    r41 = [(id)r40 topAnchor];
    r42 = [(id)r41 constraintEqualToAnchor:self->_navTitleLabel];
    r43 = [self->_navTitleLabel bottomAnchor];
    r44 = [self->_navTitleGlass contentView];
    r45 = [(id)r44 bottomAnchor];
    r46 = [(id)r45 constraintEqualToAnchor:self->_navTitleLabel];
    r47 = [self->_navTitleLabel leadingAnchor];
    r48 = [self->_navTitleGlass contentView];
    r49 = [(id)r48 leadingAnchor];
    r50 = [(id)r47 constraintEqualToAnchor:r49 constant:0];
    r51 = [self->_navTitleLabel trailingAnchor];
    r52 = [self->_navTitleGlass contentView];
    r53 = [(id)r52 trailingAnchor];
    r54 = [(id)r51 constraintEqualToAnchor:r53 constant:0];
    r55 = [NSArray arrayWithObjects:(v29 - 0xb0) count:4];
    r56 = [NSLayoutConstraint activateConstraints:r55];
    r57 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapOpenSettings)];
    r58 = [(id)r57 setNumberOfTapsRequired:2];
    r59 = [self->_navTitleLabel addGestureRecognizer:r57];
    r60 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleTitleLongPress:)];
    r61 = [self->_navTitleLabel addGestureRecognizer:r60];
    r62 = (&local_0x7e0[0x10])(&local_0x7e0, &local_0x7d8, @selector(tapInteract), @selector(handleTitleLongPress:));
    self->_navInteractGlass = r62;
    self->_interactButton = 0;
    r63 = [self->_interactButton setAccessibilityLabel:@"互动消息"];
    r64 = [self updateInteractButtonIcon];
    r65 = [[UILabel alloc] init];
    self->_interactBadgeLabel = r65;
    r66 = [UIColor colorWithRed:@"互动消息" green:@selector(handleTitleLongPress:) blue:v4 alpha:v5];
    r67 = [self->_interactBadgeLabel setBackgroundColor:r66];
    r68 = [UIColor whiteColor];
    r69 = [self->_interactBadgeLabel setTextColor:r68];
    r70 = [UIFont monospacedDigitSystemFontOfSize:r68 weight:@selector(handleTitleLongPress:)];
    r71 = [self->_interactBadgeLabel setFont:r70];
    r72 = [self->_interactBadgeLabel setTextAlignment:1];
    r73 = [self->_interactBadgeLabel setClipsToBounds:1];
    r74 = [self->_interactBadgeLabel setUserInteractionEnabled:0];
    r75 = [self->_interactBadgeLabel setHidden:1];
    r76 = [self->_interactButton addSubview:self->_interactBadgeLabel];
    r77 = (&local_0x7e0[0x10])(&local_0x7e0, &local_0x7d8, @selector(tapSearch), @selector(handleTitleLongPress:));
    self->_navSearchGlass = r77;
    self->_searchButton = 0;
    r78 = hook_or_fn_0x13e734(2, &local_0x7d8, @selector(tapSearch), @selector(handleTitleLongPress:));
    r79 = [self->_searchButton setImage:r78 forState:0];
    r80 = (&local_0x7e0[0x10])(&local_0x7e0, &local_0x7d8, @selector(tapPlus), 0);
    self->_navPlusGlass = r80;
    self->_plusButton = 0;
    r81 = hook_or_fn_0x13e734(4, &local_0x7d8, @selector(tapPlus), 0);
    r82 = [self->_plusButton setImage:r81 forState:0];
    r83 = [self bounds];
    r84 = [[TKKSScrollableTableView alloc] initWithFrame:0 style:0];
    self->_tableView = r84;
    r85 = [UIColor clearColor];
    r86 = [self->_tableView setBackgroundColor:r85];
    r87 = [self->_tableView setSeparatorStyle:0];
    r88 = [self->_tableView setShowsVerticalScrollIndicator:0];
    r89 = [self->_tableView setDelaysContentTouches:0];
    r90 = [self->_tableView setCanCancelContentTouches:1];
    r91 = [self->_tableView setContentInsetAdjustmentBehavior:2];
    r92 = DY_SDK_CALL(NSSelectorFromString, @"topEdgeEffect", &local_0x7d8, 2, 0);
    r93 = DY_SDK_CALL(objc_opt_respondsToSelector, self->_tableView, r92, 2, 0);
    if (!(r93 & 1)) goto label_0x1586c0;
    r94 = [self->_tableView valueForKey:@"topEdgeEffect"];
    r95 = [(id)r94 setValue:kCFBooleanTrue forKey:@"hidden"];

label_0x1586c0: ;
    r96 = [self->_tableView setContentInset:v2];
    r97 = [self->_tableView setContentOffset:v2];
    r98 = [self->_tableView setDataSource:self];
    r99 = [self->_tableView setDelegate:self];
    r100 = [TKKSAccordionSectionCell class];
    r101 = [self->_tableView registerClass:r100 forCellReuseIdentifier:@"AccordionCell"];
    r102 = [self insertSubview:self->_tableView belowSubview:self->_navBarView];
    r103 = [[TKKSFeatherMistView alloc] initWithBottom:0];
    self->_topFeatherMist = r103;
    r104 = [self->_topFeatherMist setHidden:1];
    r105 = [self insertSubview:self->_topFeatherMist belowSubview:self->_navBarView];
    r106 = [[TKKSFeatherMistView alloc] initWithBottom:1];
    self->_bottomFeatherMist = r106;
    r107 = [self->_bottomFeatherMist setHidden:1];
    r108 = [self insertSubview:self->_bottomFeatherMist belowSubview:self->_navBarView];
    r109 = [[UIRefreshControl alloc] init];
    self->_refreshControl = r109;
    r110 = [UIColor colorWithRed:self->_bottomFeatherMist green:self->_navBarView blue:v4 alpha:v5];
    r111 = [self->_refreshControl setTintColor:r110];
    r112 = [self->_refreshControl addTarget:self action:@selector(handlePullRefresh) forControlEvents:0x1000];
    r113 = [self->_tableView setRefreshControl:self->_refreshControl];
    r114 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 390, 260)];
    self->_tableHeaderContainer = r114;
    r115 = [UIColor clearColor];
    r116 = [self->_tableHeaderContainer setBackgroundColor:r115];
    *&local_0x7d0 = /* weak */ self;
    r117 = [[TKKSDailySkylightCardView alloc] init];
    self->_dailyCard = r117;
    r118 = [self->_dailyCard setOnTapDailyItem:&local_0x7a8];
    r119 = [self->_dailyCard setOnRefreshRequested:&local_0x780];
    r120 = [self->_dailyCard setOnLayoutHeightChanged:&local_0x758];
    r121 = [self->_tableHeaderContainer addSubview:self->_dailyCard];
    r122 = [[TKKSPiecesHeaderView alloc] init];
    self->_piecesHeader = r122;
    r123 = [self->_piecesHeader setOnTapEditTitleSubtitle:&local_0x730];
    r124 = [self->_piecesHeader setOnTapEditQuote:&local_0x708];
    r125 = [self->_piecesHeader setOnTapPhotos:&local_0x6e0];
    r126 = [self->_tableHeaderContainer addSubview:self->_piecesHeader];
    r127 = [[TKKSWaveAvatarHeaderView alloc] init];
    self->_waveHeader = r127;
    r128 = [self->_waveHeader setOnTapAvatar:&local_0x6b8];
    r129 = [self->_tableHeaderContainer addSubview:self->_waveHeader];
    r130 = [[TKKSBubbleWallView alloc] init];
    self->_bubbleWall = r130;
    r131 = [self->_bubbleWall setOnTapBubbleItem:&local_0x690];
    r132 = [self->_bubbleWall setOnLongPressBubbleIndex:&local_0x668];
    r133 = [self->_tableHeaderContainer addSubview:self->_bubbleWall];
    r134 = [[TKKSCoupleCardView alloc] init];
    self->_coupleCard = r134;
    r135 = [self->_coupleCard setOnTapCoupleAvatar:&local_0x640];
    r136 = [self->_coupleCard setOnTapCoupleName:&local_0x618];
    r137 = [self->_coupleCard setOnTapCoupleInfo:&local_0x5f0];
    r138 = [self->_coupleCard setOnRequestEditor:&local_0x5c8];
    r139 = [self->_tableHeaderContainer addSubview:self->_coupleCard];
    r140 = [[TKKSCountdownBarView alloc] init];
    self->_countdownBarView = r140;
    r141 = [self->_countdownBarView setOnTapCountdown:&local_0x5a0];
    r142 = [self->_tableHeaderContainer addSubview:self->_countdownBarView];
    r143 = [[TKKSBentoPolaroidHeaderView alloc] init];
    self->_bentoPolaroidHeader = r143;
    r144 = [self->_bentoPolaroidHeader setOnSelectChatItem:&local_0x578];
    r145 = [self->_bentoPolaroidHeader setOnTapEditCouple:&local_0x550];
    r146 = [self->_bentoPolaroidHeader setOnTapPickPhoto:&local_0x528];
    r147 = [self->_bentoPolaroidHeader setOnTapOpenSettings:&local_0x500];
    r148 = [self->_tableHeaderContainer addSubview:self->_bentoPolaroidHeader];
    r149 = [[TKKSCoverFlowHeaderView alloc] init];
    self->_coverFlowHeader = r149;
    r150 = [self->_coverFlowHeader setOnSelectChatItem:&local_0x4d8];
    r151 = [self->_coverFlowHeader setOnTapEditCouple:&local_0x4b0];
    r152 = [self->_coverFlowHeader setOnTapOpenSettings:&local_0x488];
    r153 = [self->_tableHeaderContainer addSubview:self->_coverFlowHeader];
    r154 = [[TKKSPostcardDeskHeaderView alloc] init];
    self->_postcardDeskHeader = r154;
    r155 = [self->_postcardDeskHeader setOnSelectChatItem:&local_0x460];
    r156 = [self->_postcardDeskHeader setOnTapPickPhoto:&local_0x438];
    r157 = [self->_postcardDeskHeader setOnTapOpenSettings:&local_0x410];
    r158 = [self->_tableHeaderContainer addSubview:self->_postcardDeskHeader];
    r159 = [[TKKSCalendarDiaryHeaderView alloc] init];
    self->_calendarDiaryHeader = r159;
    r160 = [self->_calendarDiaryHeader setOnSelectChatItem:&local_0x3e8];
    r161 = [self->_calendarDiaryHeader setOnTapEditCountdown:&local_0x3c0];
    r162 = [self->_calendarDiaryHeader setOnTapPickPhoto:&local_0x398];
    r163 = [self->_calendarDiaryHeader setOnTapOpenSettings:&local_0x370];
    r164 = [self->_tableHeaderContainer addSubview:self->_calendarDiaryHeader];
    r165 = [[TKKSMusicPlayerCardView alloc] initWithFrame:CGRectMake(0.0, 0.0, 390, 260)];
    self->_musicPlayerCardView = r165;
    r166 = [self->_musicPlayerCardView setOnPreferredHeightChanged:&local_0x348];
    r167 = [self->_tableHeaderContainer addSubview:self->_musicPlayerCardView];
    r168 = [[TKKSUnifiedCardStackView alloc] initWithFrame:CGRectMake(0.0, 0.0, 390, 260)];
    self->_unifiedCardStackView = r168;
    r169 = [self->_unifiedCardStackView setOnPreferredHeightChanged:&local_0x320];
    r170 = [self->_unifiedCardStackView setOnSelectChatItem:&local_0x2f8];
    r171 = [self->_unifiedCardStackView setOnLongPressChatItem:&local_0x2d0];
    r172 = [self->_unifiedCardStackView setOnSelectSkylightAvatar:&local_0x2a8];
    r173 = [self->_unifiedCardStackView setOnSelectDailySkylightItem:&local_0x280];
    r174 = [self->_unifiedCardStackView setOnRequestRefresh:&local_0x258];
    r175 = [self->_unifiedCardStackView setOnOpenSettings:&local_0x230];
    r176 = [self->_unifiedCardStackView setOnTapPickNamedImage:&local_0x208];
    r177 = [self->_unifiedCardStackView setOnTapEditTitleSubtitle:&local_0x1e0];
    r178 = [self->_unifiedCardStackView setOnTapEditQuote:&local_0x1b8];
    r179 = [self->_unifiedCardStackView setOnTapEditCoupleName:&local_0x190];
    r180 = [self->_unifiedCardStackView setOnTapEditCoupleInfo:&local_0x168];
    r181 = [self->_unifiedCardStackView setOnTapEditCountdown:&local_0x140];
    r182 = [self->_unifiedCardStackView setOnRequestBoardCardEditor:&local_0x118];
    r183 = [self->_tableHeaderContainer addSubview:self->_unifiedCardStackView];
    r184 = [[TKKSLetterGroupCardView alloc] initWithFrame:CGRectMake(0.0, 0.0, 390, 260)];
    self->_letterListStyleView = r184;
    r185 = [self->_letterListStyleView setGlassMode:1];
    r186 = [self->_letterListStyleView setHidden:1];
    r187 = [self->_letterListStyleView setOnSelectChatItem:&local_0xf0];
    r188 = [self->_letterListStyleView setOnLongPressChatItem:&local_0xc8];
    r189 = [self->_letterListStyleView setOnPreferredHeightChanged:&local_0xa0];
    r190 = [self->_tableHeaderContainer addSubview:self->_letterListStyleView];
    r191 = [[TKKSChannelGroupCardView alloc] initWithFrame:CGRectMake(0.0, 0.0, 390, 260)];
    self->_channelListStyleView = r191;
    r192 = [self->_channelListStyleView setGlassMode:1];
    r193 = [self->_channelListStyleView setHidden:1];
    r194 = [self->_channelListStyleView setOnSelectChatItem:&local_0xf0];
    r195 = [self->_channelListStyleView setOnLongPressChatItem:&local_0xc8];
    r196 = [self->_channelListStyleView setOnPreferredHeightChanged:&local_0xa0];
    r197 = [self->_tableHeaderContainer addSubview:self->_channelListStyleView];
    r198 = [[TKKSRailGroupCardView alloc] initWithFrame:CGRectMake(0.0, 0.0, 390, 260)];
    self->_railListStyleView = r198;
    r199 = [self->_railListStyleView setGlassMode:1];
    r200 = [self->_railListStyleView setHidden:1];
    r201 = [self->_railListStyleView setOnSelectChatItem:&local_0xf0];
    r202 = [self->_railListStyleView setOnLongPressChatItem:&local_0xc8];
    r203 = [self->_railListStyleView setOnPreferredHeightChanged:&local_0xa0];
    r204 = [self->_tableHeaderContainer addSubview:self->_railListStyleView];
    r205 = [[TKKSFilterPillBar alloc] init];
    self->_filterBar = r205;
    r206 = [self->_filterBar setOnSelectTab:&local_0x78];
    r207 = [self->_tableHeaderContainer addSubview:self->_filterBar];
    r208 = [self->_tableView setTableHeaderView:self->_tableHeaderContainer];
    if ((*stack_chk_guard) != (v29 - 0xe0)) goto label_0x15965c;
    return;

label_0x15965c: ;
    goto label_0x1599a0;
    goto label_0x159670;

label_0x159670: ;
    goto label_0x1599b0;
    goto label_0x1599b8;
    goto label_0x1599c0;
    goto label_0x1599c8;
    goto label_0x1599d0;
    goto label_0x1599d8;
    goto label_0x1599e0;
    goto label_0x1599e8;
    goto label_0x1599f0;
    goto label_0x1599f8;
    goto label_0x159a00;
    goto label_0x159a08;
    goto label_0x159a10;
    goto label_0x1598e4;
    goto label_0x1598f4;
    goto label_0x1598f0;
    goto label_0x1598fc;
    goto label_0x159904;
    goto label_0x159914;
    goto label_0x159848;
    goto label_0x15991c;
    goto label_0x15992c;
    goto label_0x159850;
    goto label_0x159934;
    goto label_0x159944;
    goto label_0x159858;
    goto label_0x15994c;
    goto label_0x159954;
    goto label_0x159964;
    goto label_0x15996c;
    goto label_0x159868;
    goto label_0x159974;
    goto label_0x15997c;
    goto label_0x159874;
    goto label_0x159870;
    goto label_0x15988c;
    goto label_0x15989c;
    goto label_0x159898;
    goto label_0x1598a4;
    goto label_0x1598bc;
    goto label_0x1598b8;
    goto label_0x1598c4;
    goto label_0x1598d4;
    goto label_0x1598d4;
    if (w1 != 1) goto label_0x159a2c;
    r209 = DY_SDK_CALL(objc_begin_catch, (&local_0x7a8 + 0x20));
    r210 = DY_SDK_CALL(objc_end_catch, r209);
    goto label_0x1586c0;
    goto label_0x159a28;
    goto label_0x159a28;
    goto label_0x159a34;
    goto label_0x1599a0;

label_0x159848: ;
    goto label_0x159914;

label_0x159850: ;
    goto label_0x15992c;

label_0x159858: ;
    goto label_0x159944;
    goto label_0x159964;

label_0x159868: ;
    goto label_0x15996c;

label_0x159870: ;

label_0x159874: ;
    goto label_0x15988c;

label_0x15988c: ;
    goto label_0x15989c;

label_0x159898: ;

label_0x15989c: ;

label_0x1598a4: ;
    goto label_0x1598bc;

label_0x1598b8: ;

label_0x1598bc: ;

label_0x1598c4: ;

label_0x1598d4: ;
    goto label_0x159a2c;

label_0x1598e4: ;
    goto label_0x1598f4;

label_0x1598f0: ;

label_0x1598f4: ;

label_0x1598fc: ;

label_0x159904: ;

label_0x159914: ;

label_0x15991c: ;

label_0x15992c: ;

label_0x159934: ;

label_0x159944: ;

label_0x15994c: ;

label_0x159954: ;

label_0x159964: ;

label_0x15996c: ;

label_0x159974: ;

label_0x15997c: ;
    goto label_0x159874;
    goto label_0x159a28;
    goto label_0x159a28;
    goto label_0x159a28;

label_0x1599b0: ;

label_0x1599b8: ;

label_0x1599c0: ;

label_0x1599c8: ;

label_0x1599d0: ;

label_0x1599d8: ;

label_0x1599e0: ;

label_0x1599e8: ;

label_0x1599f0: ;

label_0x1599f8: ;

label_0x159a00: ;

label_0x159a08: ;

label_0x159a10: ;
    goto label_0x1598e4;
    goto label_0x159a28;

label_0x159a28: ;

label_0x159a2c: ;

label_0x159a34: ;
    r211 = __Unwind_Resume(v0);
    r212 = __Unwind_Resume(r211);

label_0x1599a0: ;
    return;
}

// [0x159a4c..0x159aa0]
- (id)douyinDressUpIconImage {
    DYVal r1, r2, r3;
    DYVal v2;
    r1 = [[UIGraphicsImageRenderer alloc] initWithSize:v2];
    r2 = [(id)r1 imageWithActions:__global_block_0x15e454];
    r3 = [(id)r2 imageWithRenderingMode:2];
    return r3;
}

// [0x159aa0..0x159db8]
- (void)syncExternalThemeDressIconIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x20;
    DYVal v0;
    double d0 = 0.0, d9 = 0.0;
    r1 = [self superview];
    if (!r1) goto label_0x159dac;
    r2 = [(id)r1 superview];

label_0x159b08: ;
    if (0 hi 2) goto label_0x159b84;
    if (!r2) goto label_0x159b84;
    r3 = [UIWindow class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x159b84;
    r5 = [(id)r2 class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5, r3);
    r7 = [(id)r6 containsString:@"TransitionView"];
    if ((r7 & 1)) goto label_0x159b80;
    r8 = [(id)r6 containsString:@"LayoutContainer"];
    if ((r8 & 1)) goto label_0x159b80;
    r9 = [(id)r6 containsString:@"TabBar"];
    if (r9) goto label_0x159b80;
    r10 = [(id)r2 superview];
    goto label_0x159b08;
    r11 = [self safeAreaInsets];
    if (d0 > 0.0) goto label_0x159ba4;
    r12 = [(id)r2 safeAreaInsets];
    if (d0 <= 0.0) goto label_0x159bb0;

label_0x159ba4: ;
    r13 = [(id)v0 safeAreaInsets];
    goto label_0x159bb8;

label_0x159bb0: ;
    r14 = [(id)r2 bounds];
    r15 = DY_SDK_CALL(CGRectGetWidth, r14);
    if (d9 <= 100) goto label_0x159bf0;
    r16 = UIScreen.mainScreen;
    r17 = [(id)r16 bounds];

label_0x159bf0: ;
    r18 = [self->_backgroundView externalThemeImage];
    r19 = hook_or_fn_0x15ddd4(&local_0x20, r2, 9, 0);
    if (!r16) goto label_0x159cb8;
    if (self->_externalThemeDressIcon == r16) goto label_0x159cfc;
    r20 = [self->_externalThemeDressIcon CGImage];
    if (!r20) goto label_0x159ca0;
    r21 = [(id)r16 CGImage];
    if (!r21) goto label_0x159ca0;
    r22 = [self->_externalThemeDressIcon CGImage];
    r23 = [(id)r16 CGImage];
    if (r22 == r23) goto label_0x159cfc;
    self->_externalThemeDressIcon = r16;
    goto label_0x159d00;

label_0x159cb8: ;
    if (!v0) goto label_0x159d94;
    self[1] = 0;
    r24 = [self lastLoggedExternalDressIconSig];
    r25 = [(id)r24 length];
    if (!r25) goto label_0x159d8c;
    r26 = [self setLastLoggedExternalDressIconSig:0];
    r27 = [TKKSRuntime log:@"[ExternalTheme] scope=msg dressIcon cleared"];
    goto label_0x159d8c;

label_0x159cfc: ;

label_0x159d00: ;
    r28 = [(id)r16 size];
    r29 = [(id)r16 size];
    r30 = [NSString stringWithFormat:@"%@:%.0fx%.0f"];
    r31 = [self lastLoggedExternalDressIconSig];
    r32 = [(id)r31 isEqualToString:r30];
    if ((r32 & 1)) goto label_0x159d84;
    r33 = [self setLastLoggedExternalDressIconSig:r30];
    r34 = [TKKSRuntime log:@"[ExternalTheme] scope=msg dressIcon matched=%@"];
    if (!(0 & 1)) goto label_0x159d94;

label_0x159d8c: ;
    r35 = [self updateStatusButtonIcon];
    return;

label_0x159b80: ;
label_0x159b84: ;
label_0x159bb8: ;
label_0x159ca0: ;
label_0x159d84: ;
label_0x159d94: ;
label_0x159dac: ;
    return;
}

// [0x159db8..0x159e88]
- (void)updateStatusButtonIcon {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!self->_statusButton) goto label_0x159e14;
    if (!self->_externalThemeDressIcon) goto label_0x159e1c;
    r1 = hook_or_fn_0x15db18(self->_externalThemeDressIcon);
    r2 = [self->_statusButton setImage:r1 forState:0];
    goto label_0x159e78;

label_0x159e14: ;
    return;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 messageDressIconImage];
    if (!r4) goto label_0x159e5c;
    r5 = hook_or_fn_0x15db18(r4);
    goto label_0x159e6c;

label_0x159e5c: ;
    r6 = hook_or_fn_0x13e734(0);
    r7 = [self->_statusButton->_statusButton setImage:r6 forState:0];
    return;

label_0x159e1c: ;
label_0x159e6c: ;
label_0x159e78: ;
    return;
}

// [0x159e88..0x159f18]
- (void)updateInteractButtonIcon {
    DYVal r1, r2, r3, r4, r5;
    if (!self->_interactButton) goto label_0x159eec;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 messageInteractIconImage];
    if (!r2) goto label_0x159ef4;
    r3 = hook_or_fn_0x15db18(r2);
    goto label_0x159f04;

label_0x159eec: ;
    return;

label_0x159ef4: ;
    r4 = hook_or_fn_0x13e734(3);
    r5 = [self->_interactButton setImage:r4 forState:0];
    return;

label_0x159f04: ;
    return;
}

// [0x159f18..0x159f7c]
- (void)tapMenu {
    DYVal r1, r2, r3, r4;
    r1 = [self delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(overlayDidTapMenuButton));
    if (!(r2 & 1)) goto label_0x159f74;
    r3 = [self delegate];
    r4 = [(id)r3 overlayDidTapMenuButton];
    return;

label_0x159f74: ;
    return;
}

// [0x159f7c..0x15a0d8]
- (void)tapQuickSwitchMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!self) goto label_0x159fcc;

label_0x159fa0: ;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, self, r1);
    if ((r2 & 1)) goto label_0x15a07c;
    r3 = [self nextResponder];
    if (r3) goto label_0x159fa0;

label_0x159fcc: ;
    r4 = [self window];
    r5 = [(id)r4 rootViewController];
    if (!r5) goto label_0x15a0c4;
    r6 = [self window];
    r7 = [(id)r6 rootViewController];

label_0x15a020: ;
    r8 = [(id)r7 presentedViewController];
    if (!r8) goto label_0x15a088;
    r9 = [(id)r7 presentedViewController];
    r10 = [(id)r9 isBeingDismissed];
    if ((r10 & 1)) goto label_0x15a088;
    if (0 hi 7) goto label_0x15a088;
    r11 = [(id)r7 presentedViewController];
    goto label_0x15a020;
    goto label_0x15a090;

label_0x15a088: ;
    if (!r11) goto label_0x15a0c4;

label_0x15a090: ;
    r12 = [TKKSConfigPresetStore presentQuickSwitchMenuFromViewController:r11 anchorView:self->_statusButton fallbackCycle:__global_block_0x15da70];
    return;

label_0x15a0c4: ;
    __global_block_invoke_0x15da70();
    return;

label_0x15a07c: ;
    return;
}

// [0x15a0d8..0x15a13c]
- (void)tapInteract {
    DYVal r1, r2, r3, r4;
    r1 = [self delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(overlayDidTapInteractButton));
    if (!(r2 & 1)) goto label_0x15a134;
    r3 = [self delegate];
    r4 = [(id)r3 overlayDidTapInteractButton];
    return;

label_0x15a134: ;
    return;
}

// [0x15a13c..0x15a2b8]
- (void)updateInteractUnreadCount:(NSInteger)updateInteractUnreadCount hasDot:(BOOL)hasDot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v2, v21, v8, v9, w3;
    double d0 = 0.0, d2 = 0.0;
    if (self[v8] != v21) goto label_0x15a184;
    if (self[0x87e438] != hasDot) goto label_0x15a184;
    return;

label_0x15a184: ;
    self[v8] = v21;
    self[v9] = w3;
    if (updateInteractUnreadCount < 1) goto label_0x15a1cc;
    r1 = [self->_interactBadgeLabel setHidden:0];
    if (updateInteractUnreadCount hi 0x63) goto label_0x15a218;
    r2 = [NSString stringWithFormat:@"%ld"];
    goto label_0x15a220;

label_0x15a1cc: ;
    if (!w3) goto label_0x15a29c;
    r3 = [(id)v0 setHidden:0];
    r4 = [self->_interactBadgeLabel setText:@""];
    r5 = [self->_interactBadgeLabel setFrame:CGRectMake(25, 5, 7.5, 7.5)];
    r6 = [self->_interactBadgeLabel layer];
    goto label_0x15a280;

label_0x15a218: ;

label_0x15a220: ;
    r7 = [r6->_interactBadgeLabel setText:@"99+"];
    if (updateInteractUnreadCount hi 0x63) goto label_0x15a234;

label_0x15a234: ;
    r8 = [r6->_interactBadgeLabel sizeThatFits:v2];
    r9 = [r6->_interactBadgeLabel setFrame:CGRectMake(((36 - d2) + 2), 2, d2, 14)];
    r10 = [r6->_interactBadgeLabel layer];

label_0x15a280: ;
    r11 = [(id)v0 setCornerRadius:d0];
    return;

label_0x15a29c: ;
    [(id)v0 setHidden:1];
    return;
}

// [0x15a2b8..0x15a31c]
- (void)tapSearch {
    DYVal r1, r2, r3, r4;
    r1 = [self delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(overlayDidTapSearchButton));
    if (!(r2 & 1)) goto label_0x15a314;
    r3 = [self delegate];
    r4 = [(id)r3 overlayDidTapSearchButton];
    return;

label_0x15a314: ;
    return;
}

// [0x15a31c..0x15a380]
- (void)tapPlus {
    DYVal r1, r2, r3, r4;
    r1 = [self delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPlusButton));
    if (!(r2 & 1)) goto label_0x15a378;
    r3 = [self delegate];
    r4 = [(id)r3 overlayDidTapPlusButton];
    return;

label_0x15a378: ;
    return;
}

// [0x15a380..0x15a3e4]
- (void)tapOpenSettings {
    DYVal r1, r2, r3, r4;
    r1 = [self delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(overlayDidTapOpenSettings));
    if (!(r2 & 1)) goto label_0x15a3dc;
    r3 = [self delegate];
    r4 = [(id)r3 overlayDidTapOpenSettings];
    return;

label_0x15a3dc: ;
    return;
}

// [0x15a3e4..0x15a414]
- (void)handleTitleLongPress:(id)handleTitleLongPress {
    DYVal r1;
    r1 = [handleTitleLongPress state];
    if (r1 != 1) goto label_0x15a40c;
    [self tapOpenSettings];
    return;

label_0x15a40c: ;
    return;
}

// [0x15a414..0x15a488]
- (void)handlePullRefresh {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    r1 = [self delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(overlayDidRequestRefresh));
    if (!(r2 & 1)) goto label_0x15a460;
    r3 = [self delegate];
    r4 = [(id)r3 overlayDidRequestRefresh];
    r5 = DY_SDK_CALL(dispatch_time, 0, 0x23c34600);
    r6 = DY_SDK_CALL(dispatch_after, r5, dispatch_main_q, &local_0x8);
    return;

label_0x15a460: ;
    return;
}

// [0x15a488..0x15a498]
- (BOOL)prefersDarkStatusBar {
    return self->_prefersDarkStatusBar;
}

// [0x15a498..0x15a914]
- (void)syncAdaptiveContrastFromBackdrop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x10, local_0x148, local_0x50, local_0x98, local_0xc8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v8;
    double d0 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [self window];
    if (!r2) goto label_0x15a504;
    r3 = [self window];
    r4 = [(id)r3 traitCollection];
    goto label_0x15a518;

label_0x15a504: ;
    r5 = [self traitCollection];
    r6 = [(id)r1 isDarkActiveForTraitCollection:r5];
    if (!r2) goto label_0x15a530;
    r7 = [self->_backgroundView hasActiveBackdropImage];
    if (!r7) goto label_0x15a594;
    r8 = [self->_backgroundView bodyLuminance];
    if (d0 >= 0.6) goto label_0x15a59c;
    r9 = [self->_backgroundView bodyLuminance];
    if (d0 <= 0.4) goto label_0x15a5a0;
    goto label_0x15a5a0;

label_0x15a594: ;
    goto label_0x15a5dc;

label_0x15a59c: ;

label_0x15a5a0: ;
    r10 = [self->_backgroundView topLuminance];
    if (d0 >= 0.58) goto label_0x15a5d8;
    r11 = [self->_backgroundView topLuminance];
    if (d0 <= 0.42) goto label_0x15a5dc;
    goto label_0x15a5dc;

label_0x15a5d8: ;

label_0x15a5dc: ;
    r12 = [self->_navBarView overrideUserInterfaceStyle];
    if (r12 == 1) goto label_0x15a600;
    r13 = [self->_navBarView setOverrideUserInterfaceStyle:1];

label_0x15a600: ;
    if (1 != 1) goto label_0x15a640;
    r14 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x15a64c;

label_0x15a640: ;
    r15 = [(id)v0 whiteColor];

label_0x15a64c: ;
    r16 = hook_or_fn_0x13eb58(0);
    if (1 != 1) goto label_0x15a6ac;
    r17 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x15a6ac: ;
    r18 = [self->_navTitleLabel setTextColor:r16];
    r19 = [NSArray arrayWithObjects:&local_0x148 count:5];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r20) goto label_0x15a754;

label_0x15a724: ;
    if ((*v8) == (*self->_plusButton)) goto label_0x15a734;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);
    r22 = [(*v8)[0] setTintColor:r16];
    if ((0 + 1) < r20) goto label_0x15a728;
    r23 = [(id)r19 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r23) goto label_0x15a724;
    r24 = [NSArray arrayWithObjects:&local_0x98 count:6];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x10 objects:&local_0xc8 count:16];
    if (!r25) goto label_0x15a818;

label_0x15a7d8: ;
    if ((*v8) == (*self->_navPlusGlass)) goto label_0x15a7e8;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x15a7e8: ;
    r27 = [v8[0] setGlassTintColor:r17];
    r28 = [v8[0] refreshGlassAppearance];
    if ((0 + 1) < r25) goto label_0x15a7dc;
    r29 = [(id)r24 countByEnumeratingWithState:&local_0x10 objects:&local_0xc8 count:16];
    if (r29) goto label_0x15a7d8;
    r30 = [self->_tableView overrideUserInterfaceStyle];
    if (r30 == 1) goto label_0x15a844;
    r31 = [self->_tableView setOverrideUserInterfaceStyle:1];

label_0x15a844: ;
    r32 = [self->_topFeatherMist setLightBackdrop:(1 == 1)];
    r33 = [self->_backgroundView hasActiveBackdropImage];
    r34 = [self->_topFeatherMist setHasWallpaper:r33];
    r35 = [self->_bottomFeatherMist setLightBackdrop:(1 == 1)];
    r36 = [self->_backgroundView hasActiveBackdropImage];
    r37 = [self->_bottomFeatherMist setHasWallpaper:r36];
    r38 = [TKKSTabBarHook refreshGlassDockForPageBackdrop:self->_backgroundView light:(1 == 1)];
    r39 = [self delegate];
    r40 = DY_SDK_CALL(objc_opt_respondsToSelector, r39, @selector(overlayDidUpdateStatusBarStyle), self->_backgroundView, (1 == 1));
    if (!(r40 & 1)) goto label_0x15a8fc;
    r41 = [self delegate];
    r42 = [(id)r41 overlayDidUpdateStatusBarStyle];
    if ((*stack_chk_guard) != @selector(naviBarComponent)) goto label_0x15a910;
    return;

label_0x15a910: ;

label_0x15a518: ;
label_0x15a530: ;
label_0x15a728: ;
label_0x15a734: ;
label_0x15a754: ;
label_0x15a7dc: ;
label_0x15a818: ;
label_0x15a8fc: ;
    return;
}

// [0x15a914..0x15a964]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x15a95c;
    r3 = [self syncExternalThemeBackgroundIfNeeded];

label_0x15a95c: ;
    return;
}

// [0x15a964..0x15aad8]
- (void)syncExternalThemeBackgroundIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x18;
    DYVal v30;
    r1 = [self superview];
    if (!r1) goto label_0x15aac0;
    r2 = [TKKSBackgroundView detectExternalThemeBackgroundViewInRootView:r1 excludingView:self includeMaskedViews:0 extractedImage:&local_0x18];
    if (!r2) goto label_0x15aa68;
    if (!0) goto label_0x15aa68;
    r3 = [(id)r2 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, v30, r1, self);
    r5 = [0 size];
    r6 = [0 size];
    r7 = [NSString stringWithFormat:@"%@:%.0fx%.0f"];
    r8 = [self lastLoggedExternalBgSignature];
    r9 = [(id)r8 isEqualToString:r7];
    if ((r9 & 1)) goto label_0x15aa50;
    r10 = [self setLastLoggedExternalBgSignature:r7];
    r11 = [TKKSRuntime log:@"[ExternalTheme] scope=msg matched=%@"];

label_0x15aa50: ;
    r12 = [self->_backgroundView setExternalThemeImage:0];
    goto label_0x15aab0;

label_0x15aa68: ;
    r13 = [self lastLoggedExternalBgSignature];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x15aa9c;
    r15 = [self setLastLoggedExternalBgSignature:0];
    r16 = [TKKSRuntime log:@"[ExternalTheme] scope=msg cleared"];

label_0x15aa9c: ;
    r17 = [self->_backgroundView setExternalThemeImage:0];

label_0x15aab0: ;
    r18 = [self syncExternalThemeDressIconIfNeeded];
    return;

label_0x15aac0: ;
    return;
}

// [0x15aad8..0x15ab64]
- (id)dailyCard {
    DYVal r1, r2, r3, r4;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 headerMode];
    if (r2 != 2) goto label_0x15ab44;
    r3 = [self->_unifiedCardStackView hostedDailyCardView];
    if (!r3) goto label_0x15ab48;
    r4 = [self->_unifiedCardStackView hostedDailyCardView];
    goto label_0x15ab58;

label_0x15ab48: ;

label_0x15ab58: ;
    return r4->_dailyCard;

label_0x15ab44: ;
    return (id)DYVal();
}

// [0x15ab64..0x15b2ec] // Keys: DYInsMessageInteractionMode, DYInsMessagePlusMode, DYInsMessageSearchMode, DYInsMessageSideBarMode
- (void)applyConfigChanges {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal local_0x80, local_0xc8;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    r1 = [TKKSConfig shared];
    r2 = [self syncExternalThemeBackgroundIfNeeded];
    r3 = [self updateStatusButtonIcon];
    r4 = [self updateInteractButtonIcon];
    r5 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r6 = hook_or_fn_0x13eb58(r5, 0, __global_block_0x13e4fc);
    r7 = [self->_navTitleLabel setTextColor:r6];
    r8 = [NSArray arrayWithObjects:&local_0xc8 count:5];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x15ac98;

label_0x15ac68: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x15ac78;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [(*v8)[0] setTintColor:r6];
    if ((0 + 1) < r9) goto label_0x15ac6c;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r12) goto label_0x15ac68;
    r13 = [self->_backgroundView reloadFromConfig];
    r14 = [self syncAdaptiveContrastFromBackdrop];
    r15 = [self->_dailyCard reloadFromConfig];
    r16 = [self->_piecesHeader reloadFromConfig];
    r17 = [self->_coupleCard reloadFromConfig];
    r18 = [self->_countdownBarView reloadFromConfig];
    r19 = [self->_bentoPolaroidHeader reloadFromConfig];
    r20 = [self->_coverFlowHeader reloadFromConfig];
    r21 = [self->_postcardDeskHeader reloadFromConfig];
    r22 = [self->_calendarDiaryHeader reloadFromConfig];
    r23 = [self->_musicPlayerCardView applyThemeFromConfig];
    r24 = [self->_unifiedCardStackView reloadFromConfig];
    r25 = [(id)r1 messageListStyle];
    r26 = [(*&(self->_letterListStyleView)) setHidden:(r25 != 1)];
    r27 = [(*&(self->_channelListStyleView)) setHidden:(r25 != 2)];
    r28 = [(*&(self->_railListStyleView)) setHidden:(r25 != 3)];
    if (r25 == 1) goto label_0x15adb8;
    if (r25 == 3) goto label_0x15adb0;
    if (r25 != 2) goto label_0x15adf4;
    goto label_0x15adb8;

label_0x15adb0: ;

label_0x15adb8: ;
    r29 = [(*&(self->_railListStyleView)) reloadFromConfig];
    r30 = [self store];
    r31 = [(id)r30 allItems];
    r32 = [(*&(self->_railListStyleView)) updateWithChats:r31];

label_0x15adf4: ;
    r33 = [self overlayVisibleFlag];
    r34 = [(*&(self->_railListStyleView)) setCardVisibleOnScreen:v2];
    r35 = NSUserDefaults.standardUserDefaults;
    r36 = [(id)r1 hiddenMessageElements];
    r37 = [(id)r1 messageNavTitle];
    r38 = [(id)r37 length];
    r39 = [self->_navTitleLabel setText:((r38 == 0) ? @"消息" : r37)];
    if ((r36 & 1)) goto label_0x15ae70;
    r40 = [(id)r35 integerForKey:@"DYInsMessageSideBarMode"];
    goto label_0x15ae74;

label_0x15ae70: ;

label_0x15ae74: ;
    r41 = [self->_menuButton setHidden:v2];
    if (((r36 >> 4) & 1)) goto label_0x15ae9c;
    r42 = [(id)r35 integerForKey:@"DYInsMessageSlotMode"];
    goto label_0x15aea0;

label_0x15ae9c: ;

label_0x15aea0: ;
    r43 = [self->_statusButton setHidden:v2];
    if (((r36 >> 3) & 1)) goto label_0x15aec4;
    r44 = [(id)r35 integerForKey:@"DYInsMessageInteractionMode"];
    goto label_0x15aec8;

label_0x15aec4: ;

label_0x15aec8: ;
    r45 = [self->_interactButton setHidden:v2];
    if (((r36 >> 1) & 1)) goto label_0x15aee8;
    r46 = [(id)r35 integerForKey:@"DYInsMessageSearchMode"];
    goto label_0x15aeec;

label_0x15aee8: ;

label_0x15aeec: ;
    r47 = [self->_searchButton setHidden:v2];
    if (((r36 >> 2) & 1)) goto label_0x15af0c;
    r48 = [(id)r35 integerForKey:@"DYInsMessagePlusMode"];
    goto label_0x15af10;

label_0x15af0c: ;

label_0x15af10: ;
    r49 = [self->_plusButton setHidden:v2];
    r50 = [self setNeedsLayout];
    r51 = [(id)r1 headerMode];
    r52 = [self->_dailyCard setHidden:1];
    r53 = [self->_piecesHeader setHidden:(r51 != 0)];
    r54 = [self->_waveHeader setHidden:(r51 != 1)];
    r55 = [self->_bubbleWall setHidden:1];
    r56 = [self->_coupleCard setHidden:1];
    r57 = [self->_countdownBarView setHidden:1];
    r58 = [self->_bentoPolaroidHeader setHidden:(r51 != 4)];
    r59 = [self->_coverFlowHeader setHidden:(r51 != 5)];
    r60 = [self->_postcardDeskHeader setHidden:(r51 != 6)];
    r61 = [self->_calendarDiaryHeader setHidden:(r51 != 7)];
    r62 = [self->_musicPlayerCardView setHidden:(r51 != 8)];
    r63 = [self->_unifiedCardStackView setHidden:(r51 != 2)];
    if (r51 != 1) goto label_0x15b020;
    r64 = [self store];
    r65 = [(id)r64 skylightItems];
    r66 = [self->_waveHeader updateWithAvatars:r65];
    r67 = [self->_waveHeader startAnimating];
    goto label_0x15b028;

label_0x15b020: ;
    r68 = [self->_waveHeader stopAnimating];

label_0x15b028: ;
    r69 = [self store];
    r70 = [(id)r69 dailySkylightItems];
    r71 = [(id)r70 count];
    r72 = [self store];
    if (!r71) goto label_0x15b074;
    r73 = [(id)r72 dailySkylightItems];
    goto label_0x15b080;

label_0x15b074: ;
    r74 = [(id)v0 skylightItems];
    r75 = [self->_dailyCard isHidden];
    if ((r75 & 1)) goto label_0x15b0cc;
    r76 = [self store];
    r77 = [(id)r76 dailySkylightItems];
    r78 = [self->_dailyCard updateWithItems:r77];
    r79 = [self->_bubbleWall isHidden];
    if ((r79 & 1)) goto label_0x15b108;
    r80 = [self store];
    r81 = [(id)r80 skylightItems];
    r82 = [self->_bubbleWall updateWithAvatars:r81];

label_0x15b108: ;
    r83 = [self->_bubbleWall reloadPhysicsConfig];
    r84 = [self->_bentoPolaroidHeader isHidden];
    if ((r84 & 1)) goto label_0x15b14c;
    r85 = [self store];
    r86 = [(id)r85 allItems];
    r87 = [self->_bentoPolaroidHeader updateWithChats:r86 dailyAvatars:r74];

label_0x15b14c: ;
    r88 = [self->_coverFlowHeader isHidden];
    if ((r88 & 1)) goto label_0x15b188;
    r89 = [self store];
    r90 = [(id)r89 allItems];
    r91 = [self->_coverFlowHeader updateWithChats:r90];

label_0x15b188: ;
    r92 = [self->_postcardDeskHeader isHidden];
    if ((r92 & 1)) goto label_0x15b1cc;
    r93 = [self store];
    r94 = [(id)r93 allItems];
    r95 = [self->_postcardDeskHeader updateWithChats:r94];
    r96 = [self->_calendarDiaryHeader isHidden];
    if ((r96 & 1)) goto label_0x15b208;
    r97 = [self store];
    r98 = [(id)r97 allItems];
    r99 = [self->_calendarDiaryHeader updateWithChats:r98 dailyAvatars:r74];

label_0x15b208: ;
    r100 = [self->_unifiedCardStackView isHidden];
    if ((r100 & 1)) goto label_0x15b230;
    r101 = [self store];
    r102 = [self->_unifiedCardStackView updateWithStore:r101];
    r103 = [self updateHeaderLayoutAnimated:1];
    r104 = [self delegate];
    r105 = DY_SDK_CALL(objc_opt_respondsToSelector, r104, @selector(overlayDidUpdateDailyCardVisibility), 1);
    if (!(r105 & 1)) goto label_0x15b274;
    r106 = [self delegate];
    r107 = [(id)r106 overlayDidUpdateDailyCardVisibility];

label_0x15b274: ;
    r108 = [self->_tableView reloadData];
    r109 = hook_or_fn_0x13ee10(self->_tableHeaderContainer, 0);
    r110 = [self->_filterBar refreshSelectionVisuals];
    r111 = [self->_bentoPolaroidHeader isHidden];
    if ((r111 & 1)) goto label_0x15b2b8;
    r112 = [self->_bentoPolaroidHeader applyUnreadAccentColor];
    if ((*stack_chk_guard) != 0) goto label_0x15b2e8;
    return;

label_0x15b2e8: ;

label_0x15ac6c: ;
label_0x15ac78: ;
label_0x15ac98: ;
label_0x15b080: ;
label_0x15b0cc: ;
label_0x15b1cc: ;
label_0x15b230: ;
label_0x15b2b8: ;
    return;
}

// [0x15b2ec..0x15b42c]
- (void)setOverlayVisibleOnScreen:(BOOL)overlayVisibleOnScreen {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0, v2;
    r1 = [self setOverlayVisibleFlag:overlayVisibleOnScreen];
    if (!(overlayVisibleOnScreen & 1)) goto label_0x15b328;
    r2 = [self syncExternalThemeBackgroundIfNeeded];
    r3 = [self->_backgroundView reloadFromConfig];
    r4 = [self syncAdaptiveContrastFromBackdrop];
    goto label_0x15b340;

label_0x15b328: ;
    r5 = [(id)v0 revealedConversationRow];
    r6 = [(id)r5 closeSwipeAnimated:0];

label_0x15b340: ;
    r7 = [self->_bubbleWall setMotionActive:overlayVisibleOnScreen];
    r8 = [self->_coupleCard setCardVisibleOnScreen:overlayVisibleOnScreen];
    if (!overlayVisibleOnScreen) goto label_0x15b378;
    r9 = [self->_musicPlayerCardView isHidden];
    goto label_0x15b37c;

label_0x15b378: ;

label_0x15b37c: ;
    r10 = [self->_musicPlayerCardView setCardVisibleOnScreen:v2];
    if (!overlayVisibleOnScreen) goto label_0x15b3a0;
    r11 = [self->_unifiedCardStackView isHidden];
    goto label_0x15b3a4;

label_0x15b3a0: ;

label_0x15b3a4: ;
    r12 = [self->_unifiedCardStackView setStackVisibleOnScreen:v2];
    if (!overlayVisibleOnScreen) goto label_0x15b3c8;
    r13 = [self->_railListStyleView isHidden];
    goto label_0x15b3cc;

label_0x15b3c8: ;

label_0x15b3cc: ;
    r14 = [self->_railListStyleView setCardVisibleOnScreen:v2];
    r15 = [TKKSConfig shared];
    r16 = [(id)r15 headerMode];
    if (r16 != 1) goto label_0x15b414;
    if (!overlayVisibleOnScreen) goto label_0x15b41c;
    [self->_waveHeader startAnimating];
    return;

label_0x15b414: ;
    return;

label_0x15b41c: ;
    [(id)v0 stopAnimating];
    return;
}

// [0x15b42c..0x15b7b4]
- (void)reloadHeaderDataOnly {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal v0;
    r1 = [self hasLoadedNativeChatList];
    if ((r1 & 1)) goto label_0x15b468;
    r2 = [self store];
    r3 = [(id)r2 loadCachedSnapshotIfEmpty];
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 headerMode];
    r6 = [self store];
    r7 = [(id)r6 dailySkylightItems];
    r8 = [(id)r7 count];
    r9 = [self store];
    if (!r8) goto label_0x15b4cc;
    r10 = [(id)r9 dailySkylightItems];
    goto label_0x15b4d8;

label_0x15b4cc: ;
    r11 = [(id)v0 skylightItems];
    if (r5 != 1) goto label_0x15b528;
    r12 = [self store];
    r13 = [(id)r12 skylightItems];
    r14 = [self->_waveHeader updateWithAvatars:r13];

label_0x15b528: ;
    r15 = [self->_dailyCard isHidden];
    if ((r15 & 1)) goto label_0x15b568;
    r16 = [self store];
    r17 = [(id)r16 dailySkylightItems];
    r18 = [self->_dailyCard updateWithItems:r17];

label_0x15b568: ;
    r19 = [self->_bubbleWall isHidden];
    if ((r19 & 1)) goto label_0x15b5ac;
    r20 = [self store];
    r21 = [(id)r20 skylightItems];
    r22 = [self->_bubbleWall updateWithAvatars:r21];

label_0x15b5ac: ;
    r23 = [self->_bubbleWall reloadPhysicsConfig];
    r24 = [self->_bentoPolaroidHeader isHidden];
    if ((r24 & 1)) goto label_0x15b5f8;
    r25 = [self store];
    r26 = [(id)r25 allItems];
    r27 = [self->_bentoPolaroidHeader updateWithChats:r26 dailyAvatars:r11];

label_0x15b5f8: ;
    r28 = [self->_coverFlowHeader isHidden];
    if ((r28 & 1)) goto label_0x15b638;
    r29 = [self store];
    r30 = [(id)r29 allItems];
    r31 = [self->_coverFlowHeader updateWithChats:r30];

label_0x15b638: ;
    r32 = [self->_postcardDeskHeader isHidden];
    if ((r32 & 1)) goto label_0x15b678;
    r33 = [self store];
    r34 = [(id)r33 allItems];
    r35 = [self->_postcardDeskHeader updateWithChats:r34];

label_0x15b678: ;
    r36 = [self->_calendarDiaryHeader isHidden];
    if ((r36 & 1)) goto label_0x15b6bc;
    r37 = [self store];
    r38 = [(id)r37 allItems];
    r39 = [self->_calendarDiaryHeader updateWithChats:r38 dailyAvatars:r11];

label_0x15b6bc: ;
    r40 = [self->_unifiedCardStackView isHidden];
    if ((r40 & 1)) goto label_0x15b6e8;
    r41 = [self store];
    r42 = [self->_unifiedCardStackView updateWithStore:r41];

label_0x15b6e8: ;
    r43 = [self->_letterListStyleView isHidden];
    if ((r43 & 1)) goto label_0x15b728;
    r44 = [self store];
    r45 = [(id)r44 allItems];
    r46 = [self->_letterListStyleView updateWithChats:r45];

label_0x15b728: ;
    r47 = [self->_channelListStyleView isHidden];
    if ((r47 & 1)) goto label_0x15b768;
    r48 = [self store];
    r49 = [(id)r48 allItems];
    r50 = [self->_channelListStyleView updateWithChats:r49];

label_0x15b768: ;
    r51 = [self->_railListStyleView isHidden];
    if ((r51 & 1)) goto label_0x15b7a8;
    r52 = [self store];
    r53 = [(id)r52 allItems];
    r54 = [self->_railListStyleView updateWithChats:r53];

label_0x15b7a8: ;
    return;

label_0x15b468: ;
label_0x15b4d8: ;
    return;
}

// [0x15b7b4..0x15b7b8]
- (void)relayoutHeaderAnimated:(BOOL)relayoutHeaderAnimated {
    [self updateHeaderLayoutAnimated:relayoutHeaderAnimated];
    return;
}

// [0x15b7b8..0x15b834]
- (void)reloadAllData {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self revealedConversationRow];
    r2 = [(id)r1 closeSwipeAnimated:0];
    r3 = [self reloadHeaderDataOnly];
    r4 = [self->_tableView reloadData];
    r5 = hook_or_fn_0x13ee10(self->_tableHeaderContainer, 0, 0);
    r6 = [self->_filterBar refreshSelectionVisuals];
    r7 = [self->_bentoPolaroidHeader isHidden];
    if (!(r7 & 1)) goto label_0x15b824;
    return;

label_0x15b824: ;
    [self->_bentoPolaroidHeader applyUnreadAccentColor];
    return;
}

// [0x15b834..0x15c018]
- (void)updateHeaderLayoutAnimated:(BOOL)updateHeaderLayoutAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0xf0;
    DYVal v30, v5, v6, v7;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self bounds];
    if (d2 > 0.0) goto label_0x15b880;
    r2 = UIScreen.mainScreen;
    r3 = [(id)r2 bounds];
    goto label_0x15b888;
    r4 = [self bounds];
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 headerMode];
    if (r6 hi 8) goto label_0x15bae4;
    ((0x15b910 + (0x5c224d[r6] << 2)))(r6, v30, updateHeaderLayoutAnimated);
    return;
    goto label_0x15bae4;
    goto label_0x15bae4;
    goto label_0x15bae4;
    goto label_0x15bae4;
    r7 = [self->_musicPlayerCardView preferredHeight];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r7, v30, updateHeaderLayoutAnimated);
    goto label_0x15bae4;
    r9 = [self->_unifiedCardStackView preferredHeightForWidth:updateHeaderLayoutAnimated];
    goto label_0x15bae4;
    goto label_0x15bae4;

label_0x15bae4: ;
    r10 = [(id)r5 messageListStyle];
    if ((r10 - 1) >= 3) goto label_0x15bb3c;
    goto label_0x15bb7c;

label_0x15bb3c: ;
    r11 = [(id)r5 hideBuiltinMessageGroups];
    if ((r11 & 1)) goto label_0x15bb7c;
    r12 = [(id)r5 messageGroupingEnabled];

label_0x15bb7c: ;
    if (r10 == 3) goto label_0x15bc30;
    if (r10 == 2) goto label_0x15bbf0;
    if (r10 != 1) goto label_0x15bfac;
    r13 = [self->_letterListStyleView preferredHeight];
    goto label_0x15bc74;

label_0x15bbf0: ;
    r14 = [self->_channelListStyleView preferredHeight];
    goto label_0x15bc74;

label_0x15bc30: ;
    r15 = [self->_railListStyleView preferredHeight];

label_0x15bc74: ;

label_0x15bc88: ;

label_0x15bcb8: ;
    r16 = [self tableHeaderContainer];
    r17 = [(id)r16 frame];
    r18 = [self tableHeaderContainer];
    r19 = [(id)r18 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r20 = [self tableView];
    r21 = [(id)r20 tableHeaderView];
    r22 = [self tableHeaderContainer];
    if (r21 == r22) goto label_0x15be4c;
    goto label_0x15be64;

label_0x15be4c: ;
    if (d8 <= 0.5) goto label_0x15bf4c;

label_0x15be64: ;
    r23 = [self tableHeaderContainer];
    r24 = [self tableView];
    r25 = [(id)r24 setTableHeaderView:r23];
    r26 = [self tableView];
    r27 = [(id)r26 contentSize];
    r28 = [self tableView];
    r29 = [(id)r28 bounds];
    r30 = [self tableView];
    r31 = [(id)r30 contentInset];
    r32 = [self tableView];
    r33 = [(id)r32 contentInset];
    r34 = [self tableView];
    r35 = [(id)r34 contentOffset];
    if (d9 <= ((d8 - d3) + d2)) goto label_0x15bf4c;
    r36 = [self tableView];
    r37 = [(id)r36 setContentOffset:r23];

label_0x15bf4c: ;
    if (!updateHeaderLayoutAnimated) goto label_0x15bf94;
    r38 = [self window];
    if (!r38) goto label_0x15bf94;
    r39 = [UIView animateWithDuration:6 delay:&local_0xf0 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x15bf98;
    (&local_0xf0[0x10])(&local_0xf0, 6, &local_0xf0);
    return;
    return;

label_0x15bfac: ;
    if ((r10 - 1) hi 2) goto label_0x15bfec;
    goto label_0x15bc88;

label_0x15bfec: ;
    goto label_0x15bcb8;

label_0x15b880: ;
label_0x15b888: ;
label_0x15bf94: ;
label_0x15bf98: ;
    return;
}

// [0x15c018..0x15c6ac] // Keys: DYInsMessageInteractionMode, DYInsMessagePlusMode, DYInsMessageSearchMode, DYInsMessageSideBarMode
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81;
    DYVal local_0x170, local_0x180, local_0x40, local_0x80, local_0xd8, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self->_backgroundView setFrame:CGRectMake(d0, d1, d2, d3)];
    r4 = [self safeAreaInsets];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [TKKSConfig shared];
    r7 = [(id)r6 messageNavTitle];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x15c0dc;
    r9 = [(id)r6 messageNavTitle];
    goto label_0x15c0e4;

label_0x15c0dc: ;
    r10 = [self->_navTitleLabel text];
    r11 = [(id)r10 isEqualToString:@"消息"];
    if ((r11 & 1)) goto label_0x15c114;
    r12 = [self->_navTitleLabel setText:@"消息"];

label_0x15c114: ;
    r13 = [(id)r6 hiddenMessageElements];
    if ((r13 & 1)) goto label_0x15c13c;
    r14 = [(id)r5 integerForKey:@"DYInsMessageSideBarMode"];
    goto label_0x15c140;

label_0x15c13c: ;

label_0x15c140: ;
    r15 = [self->_menuButton setHidden:v2];
    if (((r13 >> 4) & 1)) goto label_0x15c168;
    r16 = [(id)r5 integerForKey:@"DYInsMessageSlotMode"];
    goto label_0x15c16c;

label_0x15c168: ;

label_0x15c16c: ;
    r17 = [self->_statusButton setHidden:v2];
    if (((r13 >> 3) & 1)) goto label_0x15c194;
    r18 = [(id)r5 integerForKey:@"DYInsMessageInteractionMode"];
    goto label_0x15c198;

label_0x15c194: ;

label_0x15c198: ;
    r19 = [self->_interactButton setHidden:v2];
    if (((r13 >> 1) & 1)) goto label_0x15c1c0;
    r20 = [(id)r5 integerForKey:@"DYInsMessageSearchMode"];
    goto label_0x15c1c4;

label_0x15c1c0: ;

label_0x15c1c4: ;
    r21 = [self->_searchButton setHidden:v2];
    if (((r13 >> 2) & 1)) goto label_0x15c1f0;
    r22 = [(id)r5 integerForKey:@"DYInsMessagePlusMode"];
    goto label_0x15c1f4;

label_0x15c1f0: ;

label_0x15c1f4: ;
    r23 = [self->_plusButton setHidden:v2];
    r24 = [self->_navBarView setFrame:CGRectMake(0.0, d1, d2, 44)];
    r25 = [self->_menuButton isHidden];
    r26 = [self->_navMenuGlass setHidden:r25];
    r27 = [self->_statusButton isHidden];
    r28 = [self->_navStatusGlass setHidden:r27];
    r29 = [self->_interactButton isHidden];
    r30 = [self->_navInteractGlass setHidden:r29];
    r31 = [self->_searchButton isHidden];
    r32 = [self->_navSearchGlass setHidden:r31];
    r33 = [self->_plusButton isHidden];
    r34 = [self->_navPlusGlass setHidden:r33];
    r35 = [NSArray arrayWithObjects:&local_0x170 count:2];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (!r36) goto label_0x15c324;

label_0x15c2cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x15c2dc;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x15c2dc: ;
    r38 = [v8[0] isHidden];
    if ((r38 & 1)) goto label_0x15c308;
    r39 = [v8[0] setFrame:CGRectMake(d0, 4, 36, d3)];
    if ((0 + 1) < r36) goto label_0x15c2d0;
    r40 = [(id)r35 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (r40) goto label_0x15c2cc;
    goto label_0x15c328;

label_0x15c324: ;
    r41 = [NSArray arrayWithObjects:&local_0xd8 count:3];
    r42 = [(id)r41 countByEnumeratingWithState:&local_0x40 objects:&local_0xf0 count:16];
    if (!r42) goto label_0x15c3ec;

label_0x15c390: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x15c3a0;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r41);

label_0x15c3a0: ;
    r44 = [v8[0] isHidden];
    if ((r44 & 1)) goto label_0x15c3cc;
    r45 = [v8[0] setFrame:CGRectMake(-36, 4, 36, d3)];
    if ((0 + 1) < r42) goto label_0x15c394;
    r46 = [(id)r41 countByEnumeratingWithState:&local_0x40 objects:&local_0xf0 count:16];
    if (r46) goto label_0x15c390;
    goto label_0x15c3f0;

label_0x15c3ec: ;
    r47 = [self->_navTitleLabel intrinsicContentSize];
    r48 = [self->_navTitleGlass setFrame:CGRectMake(((d8 - d2) * 0.5), 4, d2, 36)];
    r49 = [self->_tableView frame];
    r50 = [self->_tableView setFrame:CGRectMake(((d8 - d2) * 0.5), 4, d2, 36)];
    r51 = [self->_tableView contentInset];
    if (48 <= 0.5) goto label_0x15c520;
    r52 = [self->_tableView contentOffset];
    r53 = [self->_tableView setContentInset:v2];
    if (d12 ls (2 - d11)) goto label_0x15c514;
    r54 = [self->_tableView contentOffset];
    goto label_0x15c518;

label_0x15c514: ;

label_0x15c518: ;
    r55 = [(id)v0 setContentOffset:v2];
    r56 = [TKKSConfig shared];
    r57 = [(id)r56 msgTopMistEnabled];
    r58 = [self->_topFeatherMist setHidden:r46];
    if ((r46 & 1)) goto label_0x15c5b4;
    r59 = [(id)r56 msgTopMistRange];
    r60 = [self->_topFeatherMist frame];
    r61 = DY_SDK_CALL(CGRectEqualToRect, r60, r46);
    if ((r61 & 1)) goto label_0x15c578;
    r62 = [self->_topFeatherMist setFrame:CGRectMake(0.0, 0.0, d2, d3)];

label_0x15c578: ;
    r63 = [(id)r56 msgTopMistIntensity];
    r64 = [self->_topFeatherMist setIntensity:v2];
    r65 = [self->_topFeatherMist refreshAppearance];
    r66 = [self->_topFeatherMist superview];
    if (r66 != self) goto label_0x15c5b4;
    r67 = [self insertSubview:self->_topFeatherMist belowSubview:self->_navBarView];

label_0x15c5b4: ;
    r68 = [(id)r56 msgBottomMistEnabled];
    r69 = [self->_bottomFeatherMist setHidden:r66];
    if ((r66 & 1)) goto label_0x15c640;
    r70 = [(id)r56 msgBottomMistRange];
    r71 = [self->_bottomFeatherMist frame];
    r72 = DY_SDK_CALL(CGRectEqualToRect, r71, r66);
    if ((r72 & 1)) goto label_0x15c604;
    r73 = [self->_bottomFeatherMist setFrame:CGRectMake(0.0, 0.0, d2, d3)];

label_0x15c604: ;
    r74 = [(id)r56 msgBottomMistIntensity];
    r75 = [self->_bottomFeatherMist setIntensity:v2];
    r76 = [self->_bottomFeatherMist refreshAppearance];
    r77 = [self->_bottomFeatherMist superview];
    if (r77 != self) goto label_0x15c640;
    r78 = [self insertSubview:self->_bottomFeatherMist belowSubview:self->_navBarView];

label_0x15c640: ;
    r79 = [self->_tableHeaderContainer bounds];
    if (d0 > 1) goto label_0x15c674;
    if (d13 < 10) goto label_0x15c684;
    r80 = [self updateHeaderLayoutAnimated:0];
    r81 = [self->_tableView reloadData];
    if ((*stack_chk_guard) != 0x4059000000000000) goto label_0x15c6a8;
    return;

label_0x15c6a8: ;

label_0x15c0e4: ;
label_0x15c2d0: ;
label_0x15c308: ;
label_0x15c328: ;
label_0x15c394: ;
label_0x15c3cc: ;
label_0x15c3f0: ;
label_0x15c520: ;
label_0x15c674: ;
label_0x15c684: ;
    return;
}

// [0x15c6ac..0x15c6d8]
- (void)scrollViewWillBeginDragging:(id)scrollViewWillBeginDragging {
    DYVal r1, r2;
    r1 = [self revealedConversationRow];
    r2 = [(id)r1 closeSwipeAnimated:1];
    return;
}

// [0x15c6d8..0x15c784]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (scrollViewDidScroll != self->_tableView) goto label_0x15c778;
    r1 = [scrollViewDidScroll contentSize];
    r2 = scrollViewDidScroll.bounds;
    if (d8 <= d3) goto label_0x15c778;
    r3 = [scrollViewDidScroll contentOffset];
    if ((d9 + d1) < (d8 + -320)) goto label_0x15c778;
    r4 = DY_SDK_CALL(CACurrentMediaTime, r3, scrollViewDidScroll);
    if (((d9 + d1) - 0) < 1.5) goto label_0x15c778;
    g_data_0x88b9e0 = (d9 + d1);
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 postNotificationName:@"TKKSCardRequestLoadAllFriendsNotification" object:self];

label_0x15c778: ;
    return;
}

// [0x15c784..0x15c810]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 hideBuiltinMessageGroups];
    if ((r2 & 1)) goto label_0x15c7cc;
    r3 = [(id)r1 messageListStyle];
    if (r3 < 1) goto label_0x15c7d4;
    r4 = [(id)r1 messageListStyle];
    if (r4 >= 4) goto label_0x15c7d4;

label_0x15c7cc: ;
    goto label_0x15c800;

label_0x15c7d4: ;
    r5 = [0 store];
    r6 = [(id)r5 visibleSections];
    r7 = [(id)r6 count];
    return r7;

label_0x15c800: ;
    return (NSInteger)DYVal();
}

// [0x15c810..0x15c888]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self store];
    r2 = [(id)r1 visibleSections];
    r3 = [heightForRowAtIndexPath row];
    r4 = [(id)r2 objectAtIndexedSubscript:r3];
    r5 = [TKKSAccordionSectionCell heightForBucket:r4];
    return tableView;
}

// [0x15c888..0x15ca7c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28, local_0x50, local_0x78, local_0xa0;
    DYVal v29;
    r1 = [tableView dequeueReusableCellWithIdentifier:@"AccordionCell" forIndexPath:cellForRowAtIndexPath];
    r2 = [self store];
    r3 = [(id)r2 visibleSections];
    r4 = [cellForRowAtIndexPath row];
    r5 = [(id)r3 objectAtIndexedSubscript:r4];
    r6 = [(id)r1 configureWithBucket:r5];
    r7 = hook_or_fn_0x13ee10(r1, 1, r5, cellForRowAtIndexPath);
    *(v29 - 0x68) = /* weak */ self;
    r8 = [(id)r1 setOnToggleExpand:&local_0xa0];
    r9 = [(id)r1 setOnSelectItem:&local_0x78];
    r10 = [(id)r1 setOnRevealRow:&local_0x50];
    r11 = [(id)r1 setOnLongPressItem:&local_0x28];
    r12 = [(id)r1 setSwipeActionsForItem:&local_0x0];
    return r1;
    goto label_0x15ca4c;
    goto label_0x15ca58;
    goto label_0x15ca64;
    goto label_0x15ca70;
    r13 = __Unwind_Resume((&local_0x78 + 0x20), (v29 - 0x68), &local_0x0, cellForRowAtIndexPath);

label_0x15ca4c: ;
label_0x15ca58: ;
label_0x15ca64: ;
label_0x15ca70: ;
    return (id)DYVal();
}

// [0x15ca7c..0x15ca98]
- (id)delegate {
    return self->_delegate;
}

// [0x15ca98..0x15caa8]
- (void)setDelegate:(id)delegate {
    self->_delegate = delegate;
    return;
}

// [0x15caa8..0x15cab4]
- (id)store {
    return self->_store;
}

// [0x15cab4..0x15cae0]
- (void)setStore:(id)store {
    self->_store = store;
    return;
}

// [0x15cae0..0x15cb0c]
- (void)setDailyCard:(id)dailyCard {
    self->_dailyCard = dailyCard;
    return;
}

// [0x15cb0c..0x15cb18]
- (BOOL)hasLoadedNativeChatList {
    return self->_hasLoadedNativeChatList;
}

// [0x15cb18..0x15cb24]
- (void)setHasLoadedNativeChatList:(BOOL)hasLoadedNativeChatList {
    self->_hasLoadedNativeChatList = hasLoadedNativeChatList;
    return;
}

// [0x15cb24..0x15cb40]
- (id)revealedConversationRow {
    return self->_revealedConversationRow;
}

// [0x15cb40..0x15cb50]
- (void)setRevealedConversationRow:(id)revealedConversationRow {
    self->_revealedConversationRow = revealedConversationRow;
    return;
}

// [0x15cb50..0x15cb5c]
- (id)backgroundView {
    return self->_backgroundView;
}

// [0x15cb5c..0x15cb88]
- (void)setBackgroundView:(id)backgroundView {
    self->_backgroundView = backgroundView;
    return;
}

// [0x15cb88..0x15cb94]
- (id)navBarView {
    return self->_navBarView;
}

// [0x15cb94..0x15cbc0]
- (void)setNavBarView:(id)navBarView {
    self->_navBarView = navBarView;
    return;
}

// [0x15cbc0..0x15cbcc]
- (id)topFeatherMist {
    return self->_topFeatherMist;
}

// [0x15cbcc..0x15cbf8]
- (void)setTopFeatherMist:(id)topFeatherMist {
    self->_topFeatherMist = topFeatherMist;
    return;
}

// [0x15cbf8..0x15cc04]
- (id)bottomFeatherMist {
    return self->_bottomFeatherMist;
}

// [0x15cc04..0x15cc30]
- (void)setBottomFeatherMist:(id)bottomFeatherMist {
    self->_bottomFeatherMist = bottomFeatherMist;
    return;
}

// [0x15cc30..0x15cc3c]
- (id)navMenuGlass {
    return self->_navMenuGlass;
}

// [0x15cc3c..0x15cc68]
- (void)setNavMenuGlass:(id)navMenuGlass {
    self->_navMenuGlass = navMenuGlass;
    return;
}

// [0x15cc68..0x15cc74]
- (id)navStatusGlass {
    return self->_navStatusGlass;
}

// [0x15cc74..0x15cca0]
- (void)setNavStatusGlass:(id)navStatusGlass {
    self->_navStatusGlass = navStatusGlass;
    return;
}

// [0x15cca0..0x15ccac]
- (id)navTitleGlass {
    return self->_navTitleGlass;
}

// [0x15ccac..0x15ccd8]
- (void)setNavTitleGlass:(id)navTitleGlass {
    self->_navTitleGlass = navTitleGlass;
    return;
}

// [0x15ccd8..0x15cce4]
- (id)navInteractGlass {
    return self->_navInteractGlass;
}

// [0x15cce4..0x15cd10]
- (void)setNavInteractGlass:(id)navInteractGlass {
    self->_navInteractGlass = navInteractGlass;
    return;
}

// [0x15cd10..0x15cd1c]
- (id)navSearchGlass {
    return self->_navSearchGlass;
}

// [0x15cd1c..0x15cd48]
- (void)setNavSearchGlass:(id)navSearchGlass {
    self->_navSearchGlass = navSearchGlass;
    return;
}

// [0x15cd48..0x15cd54]
- (id)navPlusGlass {
    return self->_navPlusGlass;
}

// [0x15cd54..0x15cd80]
- (void)setNavPlusGlass:(id)navPlusGlass {
    self->_navPlusGlass = navPlusGlass;
    return;
}

// [0x15cd80..0x15cd8c]
- (id)menuButton {
    return self->_menuButton;
}

// [0x15cd8c..0x15cdb8]
- (void)setMenuButton:(id)menuButton {
    self->_menuButton = menuButton;
    return;
}

// [0x15cdb8..0x15cdc4]
- (id)statusButton {
    return self->_statusButton;
}

// [0x15cdc4..0x15cdf0]
- (void)setStatusButton:(id)statusButton {
    self->_statusButton = statusButton;
    return;
}

// [0x15cdf0..0x15cdfc]
- (id)navTitleLabel {
    return self->_navTitleLabel;
}

// [0x15cdfc..0x15ce28]
- (void)setNavTitleLabel:(id)navTitleLabel {
    self->_navTitleLabel = navTitleLabel;
    return;
}

// [0x15ce28..0x15ce34]
- (id)interactButton {
    return self->_interactButton;
}

// [0x15ce34..0x15ce60]
- (void)setInteractButton:(id)interactButton {
    self->_interactButton = interactButton;
    return;
}

// [0x15ce60..0x15ce6c]
- (id)interactBadgeLabel {
    return self->_interactBadgeLabel;
}

// [0x15ce6c..0x15ce98]
- (void)setInteractBadgeLabel:(id)interactBadgeLabel {
    self->_interactBadgeLabel = interactBadgeLabel;
    return;
}

// [0x15ce98..0x15cea4]
- (NSInteger)interactUnreadCount {
    return self->_interactUnreadCount;
}

// [0x15cea4..0x15ceb0]
- (void)setInteractUnreadCount:(NSInteger)interactUnreadCount {
    self->_interactUnreadCount = interactUnreadCount;
    return;
}

// [0x15ceb0..0x15cebc]
- (BOOL)interactHasDot {
    return self->_interactHasDot;
}

// [0x15cebc..0x15cec8]
- (void)setInteractHasDot:(BOOL)interactHasDot {
    self->_interactHasDot = interactHasDot;
    return;
}

// [0x15cec8..0x15ced4]
- (id)searchButton {
    return self->_searchButton;
}

// [0x15ced4..0x15cf00]
- (void)setSearchButton:(id)searchButton {
    self->_searchButton = searchButton;
    return;
}

// [0x15cf00..0x15cf0c]
- (id)plusButton {
    return self->_plusButton;
}

// [0x15cf0c..0x15cf38]
- (void)setPlusButton:(id)plusButton {
    self->_plusButton = plusButton;
    return;
}

// [0x15cf38..0x15cf44]
- (id)tableView {
    return self->_tableView;
}

// [0x15cf44..0x15cf70]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x15cf70..0x15cf7c]
- (id)refreshControl {
    return self->_refreshControl;
}

// [0x15cf7c..0x15cfa8]
- (void)setRefreshControl:(id)refreshControl {
    self->_refreshControl = refreshControl;
    return;
}

// [0x15cfa8..0x15cfb4]
- (id)tableHeaderContainer {
    return self->_tableHeaderContainer;
}

// [0x15cfb4..0x15cfe0]
- (void)setTableHeaderContainer:(id)tableHeaderContainer {
    self->_tableHeaderContainer = tableHeaderContainer;
    return;
}

// [0x15cfe0..0x15cfec]
- (id)piecesHeader {
    return self->_piecesHeader;
}

// [0x15cfec..0x15d018]
- (void)setPiecesHeader:(id)piecesHeader {
    self->_piecesHeader = piecesHeader;
    return;
}

// [0x15d018..0x15d024]
- (id)waveHeader {
    return self->_waveHeader;
}

// [0x15d024..0x15d050]
- (void)setWaveHeader:(id)waveHeader {
    self->_waveHeader = waveHeader;
    return;
}

// [0x15d050..0x15d05c]
- (id)bubbleWall {
    return self->_bubbleWall;
}

// [0x15d05c..0x15d088]
- (void)setBubbleWall:(id)bubbleWall {
    self->_bubbleWall = bubbleWall;
    return;
}

// [0x15d088..0x15d094]
- (id)coupleCard {
    return self->_coupleCard;
}

// [0x15d094..0x15d0c0]
- (void)setCoupleCard:(id)coupleCard {
    self->_coupleCard = coupleCard;
    return;
}

// [0x15d0c0..0x15d0cc]
- (id)countdownBarView {
    return self->_countdownBarView;
}

// [0x15d0cc..0x15d0f8]
- (void)setCountdownBarView:(id)countdownBarView {
    self->_countdownBarView = countdownBarView;
    return;
}

// [0x15d0f8..0x15d104]
- (id)bentoPolaroidHeader {
    return self->_bentoPolaroidHeader;
}

// [0x15d104..0x15d130]
- (void)setBentoPolaroidHeader:(id)bentoPolaroidHeader {
    self->_bentoPolaroidHeader = bentoPolaroidHeader;
    return;
}

// [0x15d130..0x15d13c]
- (id)coverFlowHeader {
    return self->_coverFlowHeader;
}

// [0x15d13c..0x15d168]
- (void)setCoverFlowHeader:(id)coverFlowHeader {
    self->_coverFlowHeader = coverFlowHeader;
    return;
}

// [0x15d168..0x15d174]
- (id)postcardDeskHeader {
    return self->_postcardDeskHeader;
}

// [0x15d174..0x15d1a0]
- (void)setPostcardDeskHeader:(id)postcardDeskHeader {
    self->_postcardDeskHeader = postcardDeskHeader;
    return;
}

// [0x15d1a0..0x15d1ac]
- (id)calendarDiaryHeader {
    return self->_calendarDiaryHeader;
}

// [0x15d1ac..0x15d1d8]
- (void)setCalendarDiaryHeader:(id)calendarDiaryHeader {
    self->_calendarDiaryHeader = calendarDiaryHeader;
    return;
}

// [0x15d1d8..0x15d1e4]
- (id)musicPlayerCardView {
    return self->_musicPlayerCardView;
}

// [0x15d1e4..0x15d210]
- (void)setMusicPlayerCardView:(id)musicPlayerCardView {
    self->_musicPlayerCardView = musicPlayerCardView;
    return;
}

// [0x15d210..0x15d21c]
- (id)unifiedCardStackView {
    return self->_unifiedCardStackView;
}

// [0x15d21c..0x15d248]
- (void)setUnifiedCardStackView:(id)unifiedCardStackView {
    self->_unifiedCardStackView = unifiedCardStackView;
    return;
}

// [0x15d248..0x15d254]
- (id)letterListStyleView {
    return self->_letterListStyleView;
}

// [0x15d254..0x15d280]
- (void)setLetterListStyleView:(id)letterListStyleView {
    self->_letterListStyleView = letterListStyleView;
    return;
}

// [0x15d280..0x15d28c]
- (id)channelListStyleView {
    return self->_channelListStyleView;
}

// [0x15d28c..0x15d2b8]
- (void)setChannelListStyleView:(id)channelListStyleView {
    self->_channelListStyleView = channelListStyleView;
    return;
}

// [0x15d2b8..0x15d2c4]
- (id)railListStyleView {
    return self->_railListStyleView;
}

// [0x15d2c4..0x15d2f0]
- (void)setRailListStyleView:(id)railListStyleView {
    self->_railListStyleView = railListStyleView;
    return;
}

// [0x15d2f0..0x15d2fc]
- (BOOL)overlayVisibleFlag {
    return self->_overlayVisibleFlag;
}

// [0x15d2fc..0x15d308]
- (void)setOverlayVisibleFlag:(BOOL)overlayVisibleFlag {
    self->_overlayVisibleFlag = overlayVisibleFlag;
    return;
}

// [0x15d308..0x15d314]
- (id)filterBar {
    return self->_filterBar;
}

// [0x15d314..0x15d340]
- (void)setFilterBar:(id)filterBar {
    self->_filterBar = filterBar;
    return;
}

// [0x15d340..0x15d34c]
- (id)lastLoggedExternalBgSignature {
    return self->_lastLoggedExternalBgSignature;
}

// [0x15d34c..0x15d358]
- (void)setLastLoggedExternalBgSignature:(id)lastLoggedExternalBgSignature {
    self->_lastLoggedExternalBgSignature = lastLoggedExternalBgSignature;
    return;
}

// [0x15d358..0x15d364]
- (id)externalThemeDressIcon {
    return self->_externalThemeDressIcon;
}

// [0x15d364..0x15d390]
- (void)setExternalThemeDressIcon:(id)externalThemeDressIcon {
    self->_externalThemeDressIcon = externalThemeDressIcon;
    return;
}

// [0x15d390..0x15d39c]
- (id)lastLoggedExternalDressIconSig {
    return self->_lastLoggedExternalDressIconSig;
}

// [0x15d39c..0x15d3a8]
- (void)setLastLoggedExternalDressIconSig:(id)lastLoggedExternalDressIconSig {
    self->_lastLoggedExternalDressIconSig = lastLoggedExternalDressIconSig;
    return;
}

// [0x15d3a8..0x15d4a4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
