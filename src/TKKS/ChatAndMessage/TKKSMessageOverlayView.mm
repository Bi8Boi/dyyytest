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
    r1 = DYMsg(*(arg0 + 0x30), @selector(revealedConversationRow));
    r2 = DYMsg(r1, @selector(closeSwipeAnimated:), 0);
    r3 = DYMsg(arg0[0x20], @selector(sectionId));
    r4 = DYMsg(r3, @selector(length));
    r5 = DYMsg(*(arg0 + 0x30), @selector(store));
    if (!r4) goto label_0x15d534;
    r6 = DYMsg(arg0[0x20], @selector(sectionId));
    r7 = DYMsg(r5, @selector(toggleSectionById:), r6);
    goto label_0x15d540;

label_0x15d534: ;
    r8 = DYMsg(v0, @selector(type));
    r9 = DYMsg(r5, @selector(toggleSection:), r8);
    r10 = DYMsg(*(arg0 + 0x30), @selector(tableView));
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r12 = DYMsg(r10, @selector(reloadRowsAtIndexPaths:withRowAnimation:), r11, 100);
    if (stack_chk_guard != stack_chk_guard) goto label_0x15d5a0;
    return *(arg0 + 0x30);

label_0x15d5a0: ;

label_0x15d540: ;
    return (DYVal)DYVal();
}

// [0x15d5a4..0x15d630]
DYVal hook_or_fn_0x15d5a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(*(arg0 + 0x20), @selector(revealedConversationRow));
    r2 = DYMsg(r1, @selector(closeSwipeAnimated:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(overlayDidSelectChatItem:), 0, arg3);
    if (!(r4 & 1)) goto label_0x15d624;
    r5 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r6 = DYMsg(r5, @selector(overlayDidSelectChatItem:), arg1);

label_0x15d624: ;
    return arg1;
}

// [0x15d630..0x15d6a8]
DYVal hook_or_fn_0x15d630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(revealedConversationRow));
    if (r1 == arg1) goto label_0x15d68c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(revealedConversationRow));
    r3 = DYMsg(r2, @selector(closeSwipeAnimated:), 1);
    r4 = DYMsg(*(arg0 + 0x20), @selector(setRevealedConversationRow:), arg1);
    return arg1;

label_0x15d68c: ;
    return (DYVal)DYVal();
}

// [0x15d6a8..0x15d740]
DYVal hook_or_fn_0x15d6a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30, v4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(revealedConversationRow));
    r2 = DYMsg(r1, @selector(closeSwipeAnimated:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(overlayDidLongPressChatItem:anchor:point:), 0, v30);
    if (!(r4 & 1)) goto label_0x15d730;
    r5 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r6 = DYMsg(r5, @selector(overlayDidLongPressChatItem:anchor:point:), arg1, arg2, v4);
    return arg1;

label_0x15d730: ;
    return (DYVal)DYVal();
}

// [0x15d740..0x15d7ac]
DYVal hook_or_fn_0x15d740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlaySwipeActionsForChatItem:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x15d794;
    r3 = DYMsg(r1, @selector(overlaySwipeActionsForChatItem:), arg1);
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
    r1 = DYMsg(arg0[0x20], @selector(piecesHeader));
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(arg0[0x20], @selector(waveHeader));
    r4 = DYMsg(r3, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(arg0[0x20], @selector(bubbleWall));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYMsg(arg0[0x20], @selector(coupleCard));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r9 = DYMsg(arg0[0x20], @selector(countdownBarView));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r11 = DYMsg(arg0[0x20], @selector(bentoPolaroidHeader));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r13 = DYMsg(arg0[0x20], @selector(coverFlowHeader));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r15 = DYMsg(arg0[0x20], @selector(postcardDeskHeader));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r17 = DYMsg(arg0[0x20], @selector(calendarDiaryHeader));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r19 = DYMsg(arg0[0x20], @selector(musicPlayerCardView));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r21 = DYMsg(arg0[0x20], @selector(unifiedCardStackView));
    r22 = DYMsg(r21, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r23 = DYMsg(arg0[0x20], @selector(letterListStyleView));
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r25 = DYMsg(arg0[0x20], @selector(channelListStyleView));
    r26 = DYMsg(r25, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r27 = DYMsg(arg0[0x20], @selector(railListStyleView));
    r28 = DYMsg(r27, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r29 = DYMsg(arg0[0x20], @selector(filterBar));
    r30 = DYMsg(r29, @selector(setHidden:), arg0[0x1e8]);
    if (arg0[0x1e8] != 1) goto label_0x15d9f8;
    goto label_0x15da10;

label_0x15d9f8: ;

label_0x15da10: ;
    r31 = DYMsg(arg0[0x20], @selector(filterBar));
    r32 = DYMsg(r31, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return r31;
}

// [0x15da40..0x15da70]
DYVal hook_or_fn_0x15da40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(refreshControl));
    r2 = DYMsg(r1, @selector(endRefreshing));
    return r1;
}

// [0x15da70..0x15db18] // GlobalBlock struct @ 0x73ec00 | Refs: NSNumber, TKKSConfig
DYVal __global_block_invoke_0x15da70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(headerMode));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r2);
    r4 = DYMsg(@[@(0x800e50), @(9007199261271543), @(0x800e80), @(9007199261271543), @(0x800eb0), @(9007199261271543), @(0x800ee0), @(9007199261271543)], @selector(indexOfObject:), r3);
    if (r4 != 9223372036854775807) goto label_0x15dad4;
    goto label_0x15dae8;

label_0x15dad4: ;
    r5 = DYMsg(@[@(0x800e50), @(9007199261271543), @(0x800e80), @(9007199261271543), @(0x800eb0), @(9007199261271543), @(0x800ee0), @(9007199261271543)], @selector(count));

label_0x15dae8: ;
    r6 = DYMsg(@[@(0x800e50), @(9007199261271543), @(0x800e80), @(9007199261271543), @(0x800eb0), @(9007199261271543), @(0x800ee0), @(9007199261271543)], @selector(objectAtIndexedSubscript:), v2);
    r7 = DYMsg(r6, @selector(integerValue));
    r8 = DYMsg(r1, @selector(setHeaderMode:), r7);
    return r1;
}

// [0x15db18..0x15dbdc] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x15db18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = hook_or_fn_0x15dbdc(arg0, 0, (v29 - 0x31), arg3);
    r2 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r3 = DYMsg(r2, @selector(setOpaque:), 0);
    r4 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r2, arg3);
    r5 = DYMsg(r4, @selector(imageWithActions:), &local_0x0);
    r6 = DYMsg(r5, @selector(imageWithRenderingMode:), 1);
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
    r1 = DYMsg(arg0, @selector(CGImage));
    if (!r1) goto label_0x15dd0c;
    r2 = DYCallSDK(bzero, &local_0x8, 1024);
    r3 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r2, 1024);
    r4 = DYCallSDK(CGBitmapContextCreate, &local_0x8, 16, 16, 8);
    r5 = DYCallSDK(CGColorSpaceRelease, r3, 16, 16, 8);
    if (!r4) goto label_0x15dd0c;
    r6 = DYCallSDK(CGContextSetInterpolationQuality, r4, 2, 16, 8);
    r7 = DYMsg(arg0, @selector(CGImage));
    r8 = DYCallSDK(CGContextDrawImage, r4, r7, 16, 8);
    r9 = DYCallSDK(CGContextRelease, r4, r7, 16, 8);
    if (!256) goto label_0x15dcdc;

label_0x15dc84: ;
    if ((*DYVal(v11)) < 40) goto label_0x15dcd0;
    tmp10 = (((w15 hi ((w14 hi (*DYVal(v11))) ? w14 : (*DYVal(v11)))) ? w15 : ((w14 hi (*DYVal(v11))) ? w14 : (*DYVal(v11)))) - ((w15 < ((w14 < (*DYVal(v11))) ? w14 : (*DYVal(v11)))) ? w15 : ((w14 < (*DYVal(v11))) ? w14 : (*DYVal(v11)))));

label_0x15dcd0: ;
    if ((v12 - 1)) goto label_0x15dc84;

label_0x15dcdc: ;
    if (!arg2) goto label_0x15dcec;
    *arg2 = (w10 > 15);

label_0x15dcec: ;
    if (!arg1) goto label_0x15dd0c;
    *arg1 = (w9 >= 0);
    if (stack_chk_guard != (w9 >= 0)) goto label_0x15dd24;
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
    r1 = DYMsg(arg0[0x20], @selector(size));
    if (d0 <= 0.0) goto label_0x15ddcc;
    if (d1 <= 0.0) goto label_0x15ddcc;
    if (arg0[0x38] == 1) goto label_0x15ddb0;
    r2 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r3 = DYMsg(r2, @selector(addClip));

label_0x15ddb0: ;
    return DYMsg(arg0[0x20], @selector(drawInRect:), v2);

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
    r1 = DYMsg(arg1, @selector(isHidden));
    if ((r1 & 1)) goto label_0x15e428;
    r2 = DYMsg(arg1, @selector(alpha));
    if (d0 > 0.05) goto label_0x15e428;
    r3 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x15e428;
    r5 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg1, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x15e428;
    r7 = DYMsg(arg1, @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7, r5, arg2, arg3);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x15df14;
    r10 = DYMsg(r8, @selector(containsString:), @"SideBar");
    if ((r10 & 1)) goto label_0x15df0c;
    r11 = DYMsg(r8, @selector(containsString:), @"Search");
    if ((r11 & 1)) goto label_0x15df0c;
    r12 = DYMsg(r8, @selector(containsString:), @"Plus");
    if ((r12 & 1)) goto label_0x15df0c;
    r13 = DYMsg(r8, @selector(containsString:), @"Avatar");
    if ((r13 & 1)) goto label_0x15df0c;
    r14 = DYMsg(r8, @selector(containsString:), @"Badge");
    if ((r14 & 1)) goto label_0x15df0c;
    r15 = DYMsg(r8, @selector(containsString:), @"RedPoint");
    if ((r15 & 1)) goto label_0x15df0c;
    r16 = DYMsg(r8, @selector(containsString:), @"Dot");
    if ((r16 & 1)) goto label_0x15df0c;
    r17 = DYMsg(r8, @selector(containsString:), @"Loading");
    if ((r17 & 1)) goto label_0x15df0c;
    r18 = DYMsg(r8, @selector(containsString:), @"Skeleton");
    if ((r18 & 1)) goto label_0x15df0c;
    r19 = DYMsg(r8, @selector(containsString:), @"Refresh");
    if (!r19) goto label_0x15e230;

label_0x15df0c: ;
    goto label_0x15e420;

label_0x15df18: ;
    if (!(arg3 & 1)) goto label_0x15df24;

label_0x15df1c: ;
    goto label_0x15dff0;
    r20 = DYMsg(r8, @selector(length));
    if (!r20) goto label_0x15df78;
    r21 = DYMsg(r8, @selector(containsString:), @"Theme");
    if ((r21 & 1)) goto label_0x15df70;
    r22 = DYMsg(r8, @selector(containsString:), @"Skin");
    if ((r22 & 1)) goto label_0x15df70;
    r23 = DYMsg(r8, @selector(containsString:), @"Dress");
    if ((r23 & 1)) goto label_0x15df70;
    r24 = DYMsg(r8, @selector(containsString:), @"ResourceSlot");
    if (!(r24 & 1)) goto label_0x15e0f4;

label_0x15df70: ;
    goto label_0x15dfec;
    r25 = DYMsg(r8, @selector(length));
    if (!r25) goto label_0x15dfe8;
    r26 = DYMsg(r8, @selector(hasPrefix:), @"UI");
    if ((r26 & 1)) goto label_0x15dfe8;
    r27 = DYMsg(r8, @selector(hasPrefix:), @"_UI");
    if ((r27 & 1)) goto label_0x15dfe8;
    r28 = DYMsg(r8, @selector(hasPrefix:), @"AWE");
    if ((r28 & 1)) goto label_0x15dfe8;
    r29 = DYMsg(r8, @selector(hasPrefix:), @"IES");
    if ((r29 & 1)) goto label_0x15dfe8;
    r30 = DYMsg(r8, @selector(hasPrefix:), @"BD");
    if ((r30 & 1)) goto label_0x15dfe8;
    r31 = DYMsg(r8, @selector(hasPrefix:), @"DUX");
    if (!(r31 & 1)) goto label_0x15e1f8;

label_0x15dfe8: ;
    r32 = DYMsg(arg1, @selector(bounds));
    r33 = DYMsg(arg1, @selector(convertRect:toView:), (*DYVal(arg0)), v3);
    r34 = DYCallSDK(CGRectGetMidX, r33, (*DYVal(arg0)));
    if (d13 > 14) goto label_0x15e3b4;
    if (d10 < (arg0[0x10] + -14)) goto label_0x15e3b4;
    r35 = DYCallSDK(CGRectGetMaxY, r34, (*DYVal(arg0)));
    if ((arg0[0x10] + -14) < (arg0[0x10] + 68)) goto label_0x15e3b4;
    if (d8 hi (arg0[0x18] * 0.44)) goto label_0x15e3b4;
    r36 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, arg1, r36, (*DYVal(arg0)));
    if (!(r37 & 1)) goto label_0x15e0c8;
    r38 = DYMsg(arg1, @selector(currentImage));
    if (!r38) goto label_0x15e1b4;
    goto label_0x15e280;

label_0x15e0c8: ;
    r39 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, arg1, r39);
    if (!(r40 & 1)) goto label_0x15e10c;
    r41 = DYMsg(arg1, @selector(image));
    goto label_0x15e28c;

label_0x15e0f4: ;
    r42 = DYMsg(r8, @selector(containsString:), @"Decorat");
    if ((r42 & 1)) goto label_0x15df1c;
    goto label_0x15df7c;

label_0x15e10c: ;
    r43 = DYMsg(arg1, @selector(layer));
    r44 = DYMsg(r43, @selector(contents));
    if (!r44) goto label_0x15e1a8;
    r45 = DYCallSDK(CFGetTypeID, r44);
    r46 = DYCallSDK(CGImageGetTypeID, r45);
    if (r45 != r46) goto label_0x15e1a8;
    r47 = DYCallSDK(CGImageGetWidth, r44);
    if (r47 < 12) goto label_0x15e1a8;
    r48 = DYCallSDK(CGImageGetHeight, r44);
    if (r48 < 12) goto label_0x15e1a8;
    r49 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r50 = DYMsg(r49, @selector(scale));
    r51 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r44, 0, v4);
    goto label_0x15e1ac;

label_0x15e1a8: ;

label_0x15e1ac: ;
    goto label_0x15e288;
    r52 = DYMsg(arg1, @selector(imageForState:), 0);
    if (!r52) goto label_0x15e1d4;
    goto label_0x15e27c;
    r53 = DYMsg(arg1, @selector(currentBackgroundImage));
    if (!r53) goto label_0x15e20c;
    goto label_0x15e274;

label_0x15e1f8: ;
    r54 = DYMsg(r8, @selector(hasPrefix:), @"TKKS");
    goto label_0x15dfec;
    r55 = DYMsg(arg1, @selector(backgroundImageForState:), 0);
    if (!r55) goto label_0x15e248;
    goto label_0x15e270;

label_0x15e230: ;
    r56 = DYMsg(r8, @selector(hasPrefix:), @"TKKS");
    if (!(r56 & 1)) goto label_0x15df18;
    goto label_0x15e424;

label_0x15e248: ;
    r57 = DYMsg(arg1, @selector(imageView));
    r58 = DYMsg(r57, @selector(image));

label_0x15e27c: ;

label_0x15e288: ;

label_0x15e28c: ;
    if (!r58) goto label_0x15e2b8;
    r59 = DYMsg(r58, @selector(size));
    if (d0 > 10) goto label_0x15e2b8;
    r60 = DYMsg(r58, @selector(size));
    if (d1 > 10) goto label_0x15e2b8;
    r61 = DYMsg(r58, @selector(isSymbolImage));
    if (!(r61 & 1)) goto label_0x15e43c;

label_0x15e2b8: ;
    if (!0) goto label_0x15e3b0;
    r62 = hook_or_fn_0x15dbdc(0, &local_0x5f, 0);
    if (!(v9 & 1)) goto label_0x15e394;

label_0x15e2e4: ;
    r63 = DYMsg(0, @selector(renderingMode));
    tmp64 = ((r63 == 2) ? ((r42 != 0) ? (((r42 != 0) ? DYVal(60 ) : DYVal(0)) + 0x2d) : ((r42 != 0) ? DYVal(60 ) : DYVal(0))) : (((r42 != 0) ? (((r42 != 0) ? DYVal(60 ) : DYVal(0)) + 0x2d) : ((r42 != 0) ? DYVal(60 ) : DYVal(0))) + 0x14));
    r65 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r66 = DYCallSDK(objc_opt_isKindOfClass, arg1, r65);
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
    r67 = DYMsg(0, @selector(renderingMode));
    if (r67 != 2) goto label_0x15e448;

label_0x15e3b4: ;
    if (!arg2) goto label_0x15e424;
    r68 = DYMsg(arg1, @selector(subviews));
    r69 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r69) goto label_0x15e41c;

label_0x15e3e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x15e3f4;
    r70 = DYCallSDK(objc_enumerationMutation, r68);
    r71 = hook_or_fn_0x15ddd4(arg0, (*DYVal(v8))[0], (arg2 - 1), r42);
    if ((0 + 1) < r69) goto label_0x15e3e8;
    r72 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r72) goto label_0x15e3e4;

label_0x15e41c: ;

label_0x15e420: ;
    if (stack_chk_guard != v8) goto label_0x15e450;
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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r2 = DYMsg(r1, @selector(setStroke));
    r3 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r4 = DYMsg(r3, @selector(setLineWidth:), arg2);
    r5 = DYMsg(r3, @selector(setLineCapStyle:), 1);
    r6 = DYMsg(r3, @selector(setLineJoinStyle:), 1);
    r7 = DYMsg(r3, @selector(moveToPoint:), 1);
    r8 = DYMsg(r3, @selector(addQuadCurveToPoint:controlPoint:), 1, arg3);
    r9 = DYMsg(r3, @selector(addLineToPoint:), 1);
    r10 = DYMsg(r3, @selector(addLineToPoint:), 1);
    r11 = DYMsg(r3, @selector(addLineToPoint:), 1);
    r12 = DYMsg(r3, @selector(addLineToPoint:), 1);
    r13 = DYMsg(r3, @selector(addLineToPoint:), 1);
    r14 = DYMsg(r3, @selector(stroke));
    r15 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r16 = DYMsg(r15, @selector(setLineWidth:), 1);
    r17 = DYMsg(r15, @selector(setLineCapStyle:), 1);
    r18 = DYMsg(r15, @selector(setLineJoinStyle:), 1);
    r19 = DYMsg(r15, @selector(moveToPoint:), 1);
    r20 = DYMsg(r15, @selector(addLineToPoint:), 1);
    r21 = DYMsg(r15, @selector(addLineToPoint:), 1);
    r22 = DYMsg(r15, @selector(addLineToPoint:), 1);
    r23 = DYMsg(r15, @selector(addLineToPoint:), 1);
    r24 = DYMsg(r15, @selector(addLineToPoint:), 1);
    r25 = DYMsg(r15, @selector(addQuadCurveToPoint:controlPoint:), 1, arg3);
    r26 = DYMsg(r15, @selector(addLineToPoint:), 1);
    r27 = DYMsg(r15, @selector(stroke));
    r28 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r29 = DYMsg(r28, @selector(setLineWidth:), 1);
    r30 = DYMsg(r28, @selector(setLineCapStyle:), 1);
    r31 = DYMsg(r28, @selector(moveToPoint:), 1);
    r32 = DYMsg(r28, @selector(addLineToPoint:), 1);
    r33 = DYMsg(r28, @selector(moveToPoint:), 1);
    r34 = DYMsg(r28, @selector(addLineToPoint:), 1);
    r35 = DYMsg(r28, @selector(stroke));
    return r3;
}

// [0x15e66c..0x15e690]
DYVal hook_or_fn_0x15e66c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(syncAdaptiveContrastFromBackdrop));
    return *(arg0 + 0x20);
}

// [0x15e690..0x15e6b4]
DYVal hook_or_fn_0x15e690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(syncExternalThemeBackgroundIfNeeded));
    return *(arg0 + 0x20);
}

// [0x15e6b4..0x15e948] // Refs: NSArray, NSLayoutConstraint, TKKSGlassCardView, UIButton
DYVal hook_or_fn_0x15e6b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x58;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), arg2, v30);
    r2 = DYMsg(r1, @selector(setCapsuleShape:), 1);
    r3 = DYMsg(r1, @selector(setInteractiveGlass:), 1);
    r4 = DYMsg(r1, @selector(setPrefersClearGlass:), 1);
    r5 = DYMsg(arg0[0x20]->_navBarView, @selector(addSubview:), r1);
    r6 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r7 = DYMsg(r6, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r9 = DYMsg(r6, @selector(setTintColor:), r8);
    r10 = DYMsg(r6, @selector(imageView));
    r11 = DYMsg(r10, @selector(setContentMode:), 1);
    r12 = DYMsg(r6, @selector(addTarget:action:forControlEvents:), arg0[0x20], arg2, 64);
    r13 = DYMsg(r1, @selector(contentView));
    r14 = DYMsg(r13, @selector(addSubview:), r6);
    r15 = DYMsg(r6, @selector(topAnchor));
    r16 = DYMsg(r1, @selector(contentView));
    r17 = DYMsg(r16, @selector(topAnchor));
    r18 = DYMsg(r15, @selector(constraintEqualToAnchor:), r17);
    r19 = DYMsg(r6, @selector(bottomAnchor));
    r20 = DYMsg(r1, @selector(contentView));
    r21 = DYMsg(r20, @selector(bottomAnchor));
    r22 = DYMsg(r19, @selector(constraintEqualToAnchor:), r21);
    r23 = DYMsg(r6, @selector(leadingAnchor));
    r24 = DYMsg(r1, @selector(contentView));
    r25 = DYMsg(r24, @selector(leadingAnchor));
    r26 = DYMsg(r23, @selector(constraintEqualToAnchor:), r25);
    r27 = DYMsg(r6, @selector(trailingAnchor));
    r28 = DYMsg(r1, @selector(contentView));
    r29 = DYMsg(r28, @selector(trailingAnchor));
    r30 = DYMsg(r27, @selector(constraintEqualToAnchor:), r29);
    r31 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 4);
    r32 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r31);
    if (!arg1) goto label_0x15e92c;
    *arg1 = r6;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x15e944;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMessageOverlayView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x157c40;
    r2 = DYMsg(DYMsg(objc_getClass("TKKSMessageStore"), @selector(alloc)), @selector(init));
    ((TKKSMessageOverlayView *)(id)DYVal(r1))->_store = r2;
    r3 = DYMsg(r1, @selector(setupUI));
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(r4, @selector(addObserver:selector:name:object:), r1, @selector(applyConfigChanges), @"TKKSConfigDidChangeNotification", 0);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(r6, @selector(addObserver:selector:name:object:), r1, @selector(handleCardActiveGroupChanged), @"TKKSCardActiveGroupDidChangeNotification", 0);
    r8 = DYMsg(r1, @selector(applyConfigChanges));

label_0x157c40: ;
    return r1;
}

// [0x157c4c..0x157e28]
- (void)handleCardActiveGroupChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v0, v2;
    r1 = DYMsg(objc_getClass("TKKSCardDataBus"), @selector(shared));
    r2 = DYMsg(r1, @selector(activeGroupId));
    r3 = DYMsg(r1, @selector(syncGroupToList));
    if (!(r3 & 1)) goto label_0x157cd8;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"all");
    if (!r4) goto label_0x157cf4;
    r5 = DYMsg(self, @selector(store));
    r6 = DYMsg(r5, @selector(setCustomGroupSidFilter:), 0);
    r7 = DYMsg(self, @selector(store));
    goto label_0x157dc0;

label_0x157cd8: ;
    r8 = DYMsg(self, @selector(store));
    r9 = DYMsg(r8, @selector(setCustomGroupSidFilter:), 0);
    goto label_0x157dc4;

label_0x157cf4: ;
    r10 = DYMsg(r2, @selector(isEqualToString:), @"unread");
    if (!r10) goto label_0x157d38;
    r11 = DYMsg(self, @selector(store));
    r12 = DYMsg(r11, @selector(setCustomGroupSidFilter:), 0);
    r13 = DYMsg(self, @selector(store));
    goto label_0x157dc0;

label_0x157d38: ;
    r14 = DYMsg(r2, @selector(isEqualToString:), @"pinned");
    if (!r14) goto label_0x157d7c;
    r15 = DYMsg(self, @selector(store));
    r16 = DYMsg(r15, @selector(setCustomGroupSidFilter:), 0);
    r17 = DYMsg(self, @selector(store));
    goto label_0x157dc0;

label_0x157d7c: ;
    r18 = DYMsg(r2, @selector(isEqualToString:), @"group");
    r19 = DYMsg(self, @selector(store));
    if (!r18) goto label_0x157df0;
    r20 = DYMsg(r19, @selector(setCustomGroupSidFilter:), 0);
    r21 = DYMsg(self, @selector(store));

label_0x157dc0: ;
    r22 = DYMsg(v0, @selector(setActiveFilter:), v2);
    r23 = DYMsg(self, @selector(tableView));
    r24 = DYMsg(r23, @selector(reloadData));
    return;

label_0x157df0: ;
    r25 = DYMsg(v0, @selector(setActiveFilter:), v2);
    r26 = DYMsg(r1, @selector(activeCustomGroupSidSet));
    r27 = DYMsg(r23, @selector(store));
    r28 = DYMsg(r27, @selector(setCustomGroupSidFilter:), r26);
    goto label_0x157dc4;

label_0x157dc4: ;
    return;
}

// [0x157e28..0x157e74]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMessageOverlayView")), @selector(dealloc));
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
    r1 = DYMsg(self, @selector(setClipsToBounds:), 1);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(preferredInterfaceStyle));
    r4 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), r3);
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYMsg(DYMsg(objc_getClass("TKKSBackgroundView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_backgroundView = r6;
    r7 = DYMsg(self->_backgroundView, @selector(setWallpaperScope:), 1);
    *(v29 - 0xb8) = /* weak */ self;
    r8 = DYMsg(self->_backgroundView, @selector(setOnBackdropLuminanceChanged:), (v29 - 0xe0));
    r9 = DYMsg(self->_backgroundView, @selector(setOnRequestExternalThemeSync:), &local_0x808);
    r10 = DYMsg(self, @selector(addSubview:), self->_backgroundView);
    r11 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_navBarView = r11;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(self->_navBarView, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(self, @selector(addSubview:), self->_navBarView);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r16 = (DYVal(&local_0x7e0[0x10]))(&local_0x7e0, &local_0x7d8, @selector(tapMenu));
    self->_navMenuGlass = r16;
    self->_menuButton = 0;
    r17 = hook_or_fn_0x13e734(1, &local_0x7d8, @selector(tapMenu));
    r18 = DYMsg(self->_menuButton, @selector(setImage:forState:), r17, 0);
    r19 = (DYVal(&local_0x7e0[0x10]))(&local_0x7e0, &local_0x7d8, @selector(tapQuickSwitchMode), 0);
    self->_navStatusGlass = r19;
    self->_statusButton = 0;
    r20 = DYMsg(self, @selector(updateStatusButtonIcon));
    r21 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), @selector(tapQuickSwitchMode), 0);
    self->_navTitleGlass = r21;
    r22 = DYMsg(self->_navTitleGlass, @selector(setCapsuleShape:), 1);
    r23 = DYMsg(self->_navTitleGlass, @selector(setInteractiveGlass:), 1);
    r24 = DYMsg(self->_navTitleGlass, @selector(setPrefersClearGlass:), 1);
    r25 = DYMsg(self->_navBarView, @selector(addSubview:), self->_navTitleGlass);
    r26 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_navTitleLabel = r26;
    r27 = DYMsg(self->_navTitleLabel, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r28 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r29 = DYMsg(r28, @selector(messageNavTitle));
    r30 = DYMsg(r29, @selector(length));
    r31 = DYMsg(self->_navTitleLabel, @selector(setText:), ((r30 == 0) ? DYVal(@"消息" ) : DYVal(r29)));
    r32 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r30 == 0) ? DYVal(@"消息" ) : DYVal(r29)), 0);
    r33 = DYMsg(self->_navTitleLabel, @selector(setFont:), r32);
    r34 = DYMsg(self->_navTitleLabel, @selector(setTextColor:), r15);
    r35 = DYMsg(self->_navTitleLabel, @selector(setTextAlignment:), 1);
    r36 = DYMsg(self->_navTitleLabel, @selector(setUserInteractionEnabled:), 1);
    r37 = DYMsg(self->_navTitleGlass, @selector(contentView));
    r38 = DYMsg(r37, @selector(addSubview:), self->_navTitleLabel);
    r39 = DYMsg(self->_navTitleLabel, @selector(topAnchor));
    r40 = DYMsg(self->_navTitleGlass, @selector(contentView));
    r41 = DYMsg(r40, @selector(topAnchor));
    r42 = DYMsg(r41, @selector(constraintEqualToAnchor:), self->_navTitleLabel);
    r43 = DYMsg(self->_navTitleLabel, @selector(bottomAnchor));
    r44 = DYMsg(self->_navTitleGlass, @selector(contentView));
    r45 = DYMsg(r44, @selector(bottomAnchor));
    r46 = DYMsg(r45, @selector(constraintEqualToAnchor:), self->_navTitleLabel);
    r47 = DYMsg(self->_navTitleLabel, @selector(leadingAnchor));
    r48 = DYMsg(self->_navTitleGlass, @selector(contentView));
    r49 = DYMsg(r48, @selector(leadingAnchor));
    r50 = DYMsg(r47, @selector(constraintEqualToAnchor:constant:), r49, 0);
    r51 = DYMsg(self->_navTitleLabel, @selector(trailingAnchor));
    r52 = DYMsg(self->_navTitleGlass, @selector(contentView));
    r53 = DYMsg(r52, @selector(trailingAnchor));
    r54 = DYMsg(r51, @selector(constraintEqualToAnchor:constant:), r53, 0);
    r55 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 4);
    r56 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r55);
    r57 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(tapOpenSettings));
    r58 = DYMsg(r57, @selector(setNumberOfTapsRequired:), 2);
    r59 = DYMsg(self->_navTitleLabel, @selector(addGestureRecognizer:), r57);
    r60 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleTitleLongPress:));
    r61 = DYMsg(self->_navTitleLabel, @selector(addGestureRecognizer:), r60);
    r62 = (DYVal(&local_0x7e0[0x10]))(&local_0x7e0, &local_0x7d8, @selector(tapInteract), @selector(handleTitleLongPress:));
    self->_navInteractGlass = r62;
    self->_interactButton = 0;
    r63 = DYMsg(self->_interactButton, @selector(setAccessibilityLabel:), @"互动消息");
    r64 = DYMsg(self, @selector(updateInteractButtonIcon));
    r65 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_interactBadgeLabel = r65;
    r66 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"互动消息", @selector(handleTitleLongPress:), v4, v5);
    r67 = DYMsg(self->_interactBadgeLabel, @selector(setBackgroundColor:), r66);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r69 = DYMsg(self->_interactBadgeLabel, @selector(setTextColor:), r68);
    r70 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r68, @selector(handleTitleLongPress:));
    r71 = DYMsg(self->_interactBadgeLabel, @selector(setFont:), r70);
    r72 = DYMsg(self->_interactBadgeLabel, @selector(setTextAlignment:), 1);
    r73 = DYMsg(self->_interactBadgeLabel, @selector(setClipsToBounds:), 1);
    r74 = DYMsg(self->_interactBadgeLabel, @selector(setUserInteractionEnabled:), 0);
    r75 = DYMsg(self->_interactBadgeLabel, @selector(setHidden:), 1);
    r76 = DYMsg(self->_interactButton, @selector(addSubview:), self->_interactBadgeLabel);
    r77 = (DYVal(&local_0x7e0[0x10]))(&local_0x7e0, &local_0x7d8, @selector(tapSearch), @selector(handleTitleLongPress:));
    self->_navSearchGlass = r77;
    self->_searchButton = 0;
    r78 = hook_or_fn_0x13e734(2, &local_0x7d8, @selector(tapSearch), @selector(handleTitleLongPress:));
    r79 = DYMsg(self->_searchButton, @selector(setImage:forState:), r78, 0);
    r80 = (DYVal(&local_0x7e0[0x10]))(&local_0x7e0, &local_0x7d8, @selector(tapPlus), 0);
    self->_navPlusGlass = r80;
    self->_plusButton = 0;
    r81 = hook_or_fn_0x13e734(4, &local_0x7d8, @selector(tapPlus), 0);
    r82 = DYMsg(self->_plusButton, @selector(setImage:forState:), r81, 0);
    r83 = DYMsg(self, @selector(bounds));
    r84 = DYMsg(DYMsg(objc_getClass("TKKSScrollableTableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, 0);
    self->_tableView = r84;
    r85 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r86 = DYMsg(self->_tableView, @selector(setBackgroundColor:), r85);
    r87 = DYMsg(self->_tableView, @selector(setSeparatorStyle:), 0);
    r88 = DYMsg(self->_tableView, @selector(setShowsVerticalScrollIndicator:), 0);
    r89 = DYMsg(self->_tableView, @selector(setDelaysContentTouches:), 0);
    r90 = DYMsg(self->_tableView, @selector(setCanCancelContentTouches:), 1);
    r91 = DYMsg(self->_tableView, @selector(setContentInsetAdjustmentBehavior:), 2);
    r92 = DYCallSDK(NSSelectorFromString, @"topEdgeEffect", &local_0x7d8, 2, 0);
    r93 = DYCallSDK(objc_opt_respondsToSelector, self->_tableView, r92, 2, 0);
    if (!(r93 & 1)) goto label_0x1586c0;
    r94 = DYMsg(self->_tableView, @selector(valueForKey:), @"topEdgeEffect");
    r95 = DYMsg(r94, @selector(setValue:forKey:), kCFBooleanTrue, @"hidden");

label_0x1586c0: ;
    r96 = DYMsg(self->_tableView, @selector(setContentInset:), v2);
    r97 = DYMsg(self->_tableView, @selector(setContentOffset:), v2);
    r98 = DYMsg(self->_tableView, @selector(setDataSource:), self);
    r99 = DYMsg(self->_tableView, @selector(setDelegate:), self);
    r100 = DYMsg(objc_getClass("TKKSAccordionSectionCell"), @selector(class));
    r101 = DYMsg(self->_tableView, @selector(registerClass:forCellReuseIdentifier:), r100, @"AccordionCell");
    r102 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_tableView, self->_navBarView);
    r103 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 0);
    self->_topFeatherMist = r103;
    r104 = DYMsg(self->_topFeatherMist, @selector(setHidden:), 1);
    r105 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_topFeatherMist, self->_navBarView);
    r106 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 1);
    self->_bottomFeatherMist = r106;
    r107 = DYMsg(self->_bottomFeatherMist, @selector(setHidden:), 1);
    r108 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_bottomFeatherMist, self->_navBarView);
    r109 = DYMsg(DYMsg(objc_getClass("UIRefreshControl"), @selector(alloc)), @selector(init));
    self->_refreshControl = r109;
    r110 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_bottomFeatherMist, self->_navBarView, v4, v5);
    r111 = DYMsg(self->_refreshControl, @selector(setTintColor:), r110);
    r112 = DYMsg(self->_refreshControl, @selector(addTarget:action:forControlEvents:), self, @selector(handlePullRefresh), 0x1000);
    r113 = DYMsg(self->_tableView, @selector(setRefreshControl:), self->_refreshControl);
    r114 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 390, 260));
    self->_tableHeaderContainer = r114;
    r115 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r116 = DYMsg(self->_tableHeaderContainer, @selector(setBackgroundColor:), r115);
    *&local_0x7d0 = /* weak */ self;
    r117 = DYMsg(DYMsg(objc_getClass("TKKSDailySkylightCardView"), @selector(alloc)), @selector(init));
    self->_dailyCard = r117;
    r118 = DYMsg(self->_dailyCard, @selector(setOnTapDailyItem:), &local_0x7a8);
    r119 = DYMsg(self->_dailyCard, @selector(setOnRefreshRequested:), &local_0x780);
    r120 = DYMsg(self->_dailyCard, @selector(setOnLayoutHeightChanged:), &local_0x758);
    r121 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_dailyCard);
    r122 = DYMsg(DYMsg(objc_getClass("TKKSPiecesHeaderView"), @selector(alloc)), @selector(init));
    self->_piecesHeader = r122;
    r123 = DYMsg(self->_piecesHeader, @selector(setOnTapEditTitleSubtitle:), &local_0x730);
    r124 = DYMsg(self->_piecesHeader, @selector(setOnTapEditQuote:), &local_0x708);
    r125 = DYMsg(self->_piecesHeader, @selector(setOnTapPhotos:), &local_0x6e0);
    r126 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_piecesHeader);
    r127 = DYMsg(DYMsg(objc_getClass("TKKSWaveAvatarHeaderView"), @selector(alloc)), @selector(init));
    self->_waveHeader = r127;
    r128 = DYMsg(self->_waveHeader, @selector(setOnTapAvatar:), &local_0x6b8);
    r129 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_waveHeader);
    r130 = DYMsg(DYMsg(objc_getClass("TKKSBubbleWallView"), @selector(alloc)), @selector(init));
    self->_bubbleWall = r130;
    r131 = DYMsg(self->_bubbleWall, @selector(setOnTapBubbleItem:), &local_0x690);
    r132 = DYMsg(self->_bubbleWall, @selector(setOnLongPressBubbleIndex:), &local_0x668);
    r133 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_bubbleWall);
    r134 = DYMsg(DYMsg(objc_getClass("TKKSCoupleCardView"), @selector(alloc)), @selector(init));
    self->_coupleCard = r134;
    r135 = DYMsg(self->_coupleCard, @selector(setOnTapCoupleAvatar:), &local_0x640);
    r136 = DYMsg(self->_coupleCard, @selector(setOnTapCoupleName:), &local_0x618);
    r137 = DYMsg(self->_coupleCard, @selector(setOnTapCoupleInfo:), &local_0x5f0);
    r138 = DYMsg(self->_coupleCard, @selector(setOnRequestEditor:), &local_0x5c8);
    r139 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_coupleCard);
    r140 = DYMsg(DYMsg(objc_getClass("TKKSCountdownBarView"), @selector(alloc)), @selector(init));
    self->_countdownBarView = r140;
    r141 = DYMsg(self->_countdownBarView, @selector(setOnTapCountdown:), &local_0x5a0);
    r142 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_countdownBarView);
    r143 = DYMsg(DYMsg(objc_getClass("TKKSBentoPolaroidHeaderView"), @selector(alloc)), @selector(init));
    self->_bentoPolaroidHeader = r143;
    r144 = DYMsg(self->_bentoPolaroidHeader, @selector(setOnSelectChatItem:), &local_0x578);
    r145 = DYMsg(self->_bentoPolaroidHeader, @selector(setOnTapEditCouple:), &local_0x550);
    r146 = DYMsg(self->_bentoPolaroidHeader, @selector(setOnTapPickPhoto:), &local_0x528);
    r147 = DYMsg(self->_bentoPolaroidHeader, @selector(setOnTapOpenSettings:), &local_0x500);
    r148 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_bentoPolaroidHeader);
    r149 = DYMsg(DYMsg(objc_getClass("TKKSCoverFlowHeaderView"), @selector(alloc)), @selector(init));
    self->_coverFlowHeader = r149;
    r150 = DYMsg(self->_coverFlowHeader, @selector(setOnSelectChatItem:), &local_0x4d8);
    r151 = DYMsg(self->_coverFlowHeader, @selector(setOnTapEditCouple:), &local_0x4b0);
    r152 = DYMsg(self->_coverFlowHeader, @selector(setOnTapOpenSettings:), &local_0x488);
    r153 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_coverFlowHeader);
    r154 = DYMsg(DYMsg(objc_getClass("TKKSPostcardDeskHeaderView"), @selector(alloc)), @selector(init));
    self->_postcardDeskHeader = r154;
    r155 = DYMsg(self->_postcardDeskHeader, @selector(setOnSelectChatItem:), &local_0x460);
    r156 = DYMsg(self->_postcardDeskHeader, @selector(setOnTapPickPhoto:), &local_0x438);
    r157 = DYMsg(self->_postcardDeskHeader, @selector(setOnTapOpenSettings:), &local_0x410);
    r158 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_postcardDeskHeader);
    r159 = DYMsg(DYMsg(objc_getClass("TKKSCalendarDiaryHeaderView"), @selector(alloc)), @selector(init));
    self->_calendarDiaryHeader = r159;
    r160 = DYMsg(self->_calendarDiaryHeader, @selector(setOnSelectChatItem:), &local_0x3e8);
    r161 = DYMsg(self->_calendarDiaryHeader, @selector(setOnTapEditCountdown:), &local_0x3c0);
    r162 = DYMsg(self->_calendarDiaryHeader, @selector(setOnTapPickPhoto:), &local_0x398);
    r163 = DYMsg(self->_calendarDiaryHeader, @selector(setOnTapOpenSettings:), &local_0x370);
    r164 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_calendarDiaryHeader);
    r165 = DYMsg(DYMsg(objc_getClass("TKKSMusicPlayerCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 390, 260));
    self->_musicPlayerCardView = r165;
    r166 = DYMsg(self->_musicPlayerCardView, @selector(setOnPreferredHeightChanged:), &local_0x348);
    r167 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_musicPlayerCardView);
    r168 = DYMsg(DYMsg(objc_getClass("TKKSUnifiedCardStackView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 390, 260));
    self->_unifiedCardStackView = r168;
    r169 = DYMsg(self->_unifiedCardStackView, @selector(setOnPreferredHeightChanged:), &local_0x320);
    r170 = DYMsg(self->_unifiedCardStackView, @selector(setOnSelectChatItem:), &local_0x2f8);
    r171 = DYMsg(self->_unifiedCardStackView, @selector(setOnLongPressChatItem:), &local_0x2d0);
    r172 = DYMsg(self->_unifiedCardStackView, @selector(setOnSelectSkylightAvatar:), &local_0x2a8);
    r173 = DYMsg(self->_unifiedCardStackView, @selector(setOnSelectDailySkylightItem:), &local_0x280);
    r174 = DYMsg(self->_unifiedCardStackView, @selector(setOnRequestRefresh:), &local_0x258);
    r175 = DYMsg(self->_unifiedCardStackView, @selector(setOnOpenSettings:), &local_0x230);
    r176 = DYMsg(self->_unifiedCardStackView, @selector(setOnTapPickNamedImage:), &local_0x208);
    r177 = DYMsg(self->_unifiedCardStackView, @selector(setOnTapEditTitleSubtitle:), &local_0x1e0);
    r178 = DYMsg(self->_unifiedCardStackView, @selector(setOnTapEditQuote:), &local_0x1b8);
    r179 = DYMsg(self->_unifiedCardStackView, @selector(setOnTapEditCoupleName:), &local_0x190);
    r180 = DYMsg(self->_unifiedCardStackView, @selector(setOnTapEditCoupleInfo:), &local_0x168);
    r181 = DYMsg(self->_unifiedCardStackView, @selector(setOnTapEditCountdown:), &local_0x140);
    r182 = DYMsg(self->_unifiedCardStackView, @selector(setOnRequestBoardCardEditor:), &local_0x118);
    r183 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_unifiedCardStackView);
    r184 = DYMsg(DYMsg(objc_getClass("TKKSLetterGroupCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 390, 260));
    self->_letterListStyleView = r184;
    r185 = DYMsg(self->_letterListStyleView, @selector(setGlassMode:), 1);
    r186 = DYMsg(self->_letterListStyleView, @selector(setHidden:), 1);
    r187 = DYMsg(self->_letterListStyleView, @selector(setOnSelectChatItem:), &local_0xf0);
    r188 = DYMsg(self->_letterListStyleView, @selector(setOnLongPressChatItem:), &local_0xc8);
    r189 = DYMsg(self->_letterListStyleView, @selector(setOnPreferredHeightChanged:), &local_0xa0);
    r190 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_letterListStyleView);
    r191 = DYMsg(DYMsg(objc_getClass("TKKSChannelGroupCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 390, 260));
    self->_channelListStyleView = r191;
    r192 = DYMsg(self->_channelListStyleView, @selector(setGlassMode:), 1);
    r193 = DYMsg(self->_channelListStyleView, @selector(setHidden:), 1);
    r194 = DYMsg(self->_channelListStyleView, @selector(setOnSelectChatItem:), &local_0xf0);
    r195 = DYMsg(self->_channelListStyleView, @selector(setOnLongPressChatItem:), &local_0xc8);
    r196 = DYMsg(self->_channelListStyleView, @selector(setOnPreferredHeightChanged:), &local_0xa0);
    r197 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_channelListStyleView);
    r198 = DYMsg(DYMsg(objc_getClass("TKKSRailGroupCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 390, 260));
    self->_railListStyleView = r198;
    r199 = DYMsg(self->_railListStyleView, @selector(setGlassMode:), 1);
    r200 = DYMsg(self->_railListStyleView, @selector(setHidden:), 1);
    r201 = DYMsg(self->_railListStyleView, @selector(setOnSelectChatItem:), &local_0xf0);
    r202 = DYMsg(self->_railListStyleView, @selector(setOnLongPressChatItem:), &local_0xc8);
    r203 = DYMsg(self->_railListStyleView, @selector(setOnPreferredHeightChanged:), &local_0xa0);
    r204 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_railListStyleView);
    r205 = DYMsg(DYMsg(objc_getClass("TKKSFilterPillBar"), @selector(alloc)), @selector(init));
    self->_filterBar = r205;
    r206 = DYMsg(self->_filterBar, @selector(setOnSelectTab:), &local_0x78);
    r207 = DYMsg(self->_tableHeaderContainer, @selector(addSubview:), self->_filterBar);
    r208 = DYMsg(self->_tableView, @selector(setTableHeaderView:), self->_tableHeaderContainer);
    if (stack_chk_guard != (v29 - 0xe0)) goto label_0x15965c;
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
    r209 = DYCallSDK(objc_begin_catch, (&local_0x7a8 + 0x20));
    r210 = DYCallSDK(objc_end_catch, r209);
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
    r1 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), v2);
    r2 = DYMsg(r1, @selector(imageWithActions:), __global_block_0x15e454);
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 2);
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
    r1 = DYMsg(self, @selector(superview));
    if (!r1) goto label_0x159dac;
    r2 = DYMsg(r1, @selector(superview));

label_0x159b08: ;
    if (0 > 2) goto label_0x159b84;
    if (!r2) goto label_0x159b84;
    r3 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x159b84;
    r5 = DYMsg(r2, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5, r3);
    r7 = DYMsg(r6, @selector(containsString:), @"TransitionView");
    if ((r7 & 1)) goto label_0x159b80;
    r8 = DYMsg(r6, @selector(containsString:), @"LayoutContainer");
    if ((r8 & 1)) goto label_0x159b80;
    r9 = DYMsg(r6, @selector(containsString:), @"TabBar");
    if (r9) goto label_0x159b80;
    r10 = DYMsg(r2, @selector(superview));
    goto label_0x159b08;
    r11 = DYMsg(self, @selector(safeAreaInsets));
    if (d0 > 0.0) goto label_0x159ba4;
    r12 = DYMsg(r2, @selector(safeAreaInsets));
    if (d0 <= 0.0) goto label_0x159bb0;

label_0x159ba4: ;
    r13 = DYMsg(v0, @selector(safeAreaInsets));
    goto label_0x159bb8;

label_0x159bb0: ;
    r14 = DYMsg(r2, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14);
    if (d9 <= 100) goto label_0x159bf0;
    r16 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r17 = DYMsg(r16, @selector(bounds));

label_0x159bf0: ;
    r18 = DYMsg(self->_backgroundView, @selector(externalThemeImage));
    r19 = hook_or_fn_0x15ddd4(&local_0x20, r2, 9, 0);
    if (!r16) goto label_0x159cb8;
    if (self->_externalThemeDressIcon == r16) goto label_0x159cfc;
    r20 = DYMsg(self->_externalThemeDressIcon, @selector(CGImage));
    if (!r20) goto label_0x159ca0;
    r21 = DYMsg(r16, @selector(CGImage));
    if (!r21) goto label_0x159ca0;
    r22 = DYMsg(self->_externalThemeDressIcon, @selector(CGImage));
    r23 = DYMsg(r16, @selector(CGImage));
    if (r22 == r23) goto label_0x159cfc;
    self->_externalThemeDressIcon = r16;
    goto label_0x159d00;

label_0x159cb8: ;
    if (!v0) goto label_0x159d94;
    self[1] = 0;
    r24 = DYMsg(self, @selector(lastLoggedExternalDressIconSig));
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x159d8c;
    r26 = DYMsg(self, @selector(setLastLoggedExternalDressIconSig:), 0);
    r27 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ExternalTheme] scope=msg dressIcon cleared");
    goto label_0x159d8c;

label_0x159cfc: ;

label_0x159d00: ;
    r28 = DYMsg(r16, @selector(size));
    r29 = DYMsg(r16, @selector(size));
    r30 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%.0fx%.0.0f");
    r31 = DYMsg(self, @selector(lastLoggedExternalDressIconSig));
    r32 = DYMsg(r31, @selector(isEqualToString:), r30);
    if ((r32 & 1)) goto label_0x159d84;
    r33 = DYMsg(self, @selector(setLastLoggedExternalDressIconSig:), r30);
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ExternalTheme] scope=msg dressIcon matched=%@");
    if (!(0 & 1)) goto label_0x159d94;

label_0x159d8c: ;
    r35 = DYMsg(self, @selector(updateStatusButtonIcon));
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
    r2 = DYMsg(self->_statusButton, @selector(setImage:forState:), r1, 0);
    goto label_0x159e78;

label_0x159e14: ;
    return;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(messageDressIconImage));
    if (!r4) goto label_0x159e5c;
    r5 = hook_or_fn_0x15db18(r4);
    goto label_0x159e6c;

label_0x159e5c: ;
    r6 = hook_or_fn_0x13e734(0);
    r7 = DYMsg(self->_statusButton->_statusButton, @selector(setImage:forState:), r6, 0);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageInteractIconImage));
    if (!r2) goto label_0x159ef4;
    r3 = hook_or_fn_0x15db18(r2);
    goto label_0x159f04;

label_0x159eec: ;
    return;

label_0x159ef4: ;
    r4 = hook_or_fn_0x13e734(3);
    r5 = DYMsg(self->_interactButton, @selector(setImage:forState:), r4, 0);
    return;

label_0x159f04: ;
    return;
}

// [0x159f18..0x159f7c]
- (void)tapMenu {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapMenuButton));
    if (!(r2 & 1)) goto label_0x159f74;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapMenuButton));
    return;

label_0x159f74: ;
    return;
}

// [0x159f7c..0x15a0d8]
- (void)tapQuickSwitchMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!self) goto label_0x159fcc;

label_0x159fa0: ;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, self, r1);
    if ((r2 & 1)) goto label_0x15a07c;
    r3 = DYMsg(self, @selector(nextResponder));
    if (r3) goto label_0x159fa0;

label_0x159fcc: ;
    r4 = DYMsg(self, @selector(window));
    r5 = DYMsg(r4, @selector(rootViewController));
    if (!r5) goto label_0x15a0c4;
    r6 = DYMsg(self, @selector(window));
    r7 = DYMsg(r6, @selector(rootViewController));

label_0x15a020: ;
    r8 = DYMsg(r7, @selector(presentedViewController));
    if (!r8) goto label_0x15a088;
    r9 = DYMsg(r7, @selector(presentedViewController));
    r10 = DYMsg(r9, @selector(isBeingDismissed));
    if ((r10 & 1)) goto label_0x15a088;
    if (0 > 7) goto label_0x15a088;
    r11 = DYMsg(r7, @selector(presentedViewController));
    goto label_0x15a020;
    goto label_0x15a090;

label_0x15a088: ;
    if (!r11) goto label_0x15a0c4;

label_0x15a090: ;
    r12 = DYMsg(objc_getClass("TKKSConfigPresetStore"), @selector(presentQuickSwitchMenuFromViewController:anchorView:fallbackCycle:), r11, self->_statusButton, __global_block_0x15da70);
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
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapInteractButton));
    if (!(r2 & 1)) goto label_0x15a134;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapInteractButton));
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
    r1 = DYMsg(self->_interactBadgeLabel, @selector(setHidden:), 0);
    if (updateInteractUnreadCount > 0x63) goto label_0x15a218;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x15a220;

label_0x15a1cc: ;
    if (!w3) goto label_0x15a29c;
    r3 = DYMsg(v0, @selector(setHidden:), 0);
    r4 = DYMsg(self->_interactBadgeLabel, @selector(setText:), @"");
    r5 = DYMsg(self->_interactBadgeLabel, @selector(setFrame:), CGRectMake(25, 5, 7.5, 7.5));
    r6 = DYMsg(self->_interactBadgeLabel, @selector(layer));
    goto label_0x15a280;

label_0x15a218: ;

label_0x15a220: ;
    r7 = DYMsg(((TKKSMessageOverlayView *)(id)DYVal(r6))->_interactBadgeLabel, @selector(setText:), @"99+");
    if (updateInteractUnreadCount > 0x63) goto label_0x15a234;

label_0x15a234: ;
    r8 = DYMsg(((TKKSMessageOverlayView *)(id)DYVal(r6))->_interactBadgeLabel, @selector(sizeThatFits:), v2);
    r9 = DYMsg(((TKKSMessageOverlayView *)(id)DYVal(r6))->_interactBadgeLabel, @selector(setFrame:), CGRectMake(((36 - d2) + 2), 2, d2, 14));
    r10 = DYMsg(((TKKSMessageOverlayView *)(id)DYVal(r6))->_interactBadgeLabel, @selector(layer));

label_0x15a280: ;
    r11 = DYMsg(v0, @selector(setCornerRadius:), d0);
    return;

label_0x15a29c: ;
    DYMsg(v0, @selector(setHidden:), 1);
    return;
}

// [0x15a2b8..0x15a31c]
- (void)tapSearch {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapSearchButton));
    if (!(r2 & 1)) goto label_0x15a314;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapSearchButton));
    return;

label_0x15a314: ;
    return;
}

// [0x15a31c..0x15a380]
- (void)tapPlus {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapPlusButton));
    if (!(r2 & 1)) goto label_0x15a378;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapPlusButton));
    return;

label_0x15a378: ;
    return;
}

// [0x15a380..0x15a3e4]
- (void)tapOpenSettings {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidTapOpenSettings));
    if (!(r2 & 1)) goto label_0x15a3dc;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidTapOpenSettings));
    return;

label_0x15a3dc: ;
    return;
}

// [0x15a3e4..0x15a414]
- (void)handleTitleLongPress:(id)handleTitleLongPress {
    DYVal r1;
    r1 = DYMsg(handleTitleLongPress, @selector(state));
    if (r1 != 1) goto label_0x15a40c;
    DYMsg(self, @selector(tapOpenSettings));
    return;

label_0x15a40c: ;
    return;
}

// [0x15a414..0x15a488]
- (void)handlePullRefresh {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(overlayDidRequestRefresh));
    if (!(r2 & 1)) goto label_0x15a460;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(r3, @selector(overlayDidRequestRefresh));
    r5 = DYCallSDK(dispatch_time, 0, 0x23c34600);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x8);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x15a504;
    r3 = DYMsg(self, @selector(window));
    r4 = DYMsg(r3, @selector(traitCollection));
    goto label_0x15a518;

label_0x15a504: ;
    r5 = DYMsg(self, @selector(traitCollection));
    r6 = DYMsg(r1, @selector(isDarkActiveForTraitCollection:), r5);
    if (!r2) goto label_0x15a530;
    r7 = DYMsg(self->_backgroundView, @selector(hasActiveBackdropImage));
    if (!r7) goto label_0x15a594;
    r8 = DYMsg(self->_backgroundView, @selector(bodyLuminance));
    if (d0 >= 0.6) goto label_0x15a59c;
    r9 = DYMsg(self->_backgroundView, @selector(bodyLuminance));
    if (d0 <= 0.4) goto label_0x15a5a0;
    goto label_0x15a5a0;

label_0x15a594: ;
    goto label_0x15a5dc;

label_0x15a59c: ;

label_0x15a5a0: ;
    r10 = DYMsg(self->_backgroundView, @selector(topLuminance));
    if (d0 >= 0.58) goto label_0x15a5d8;
    r11 = DYMsg(self->_backgroundView, @selector(topLuminance));
    if (d0 <= 0.42) goto label_0x15a5dc;
    goto label_0x15a5dc;

label_0x15a5d8: ;

label_0x15a5dc: ;
    r12 = DYMsg(self->_navBarView, @selector(overrideUserInterfaceStyle));
    if (r12 == 1) goto label_0x15a600;
    r13 = DYMsg(self->_navBarView, @selector(setOverrideUserInterfaceStyle:), 1);

label_0x15a600: ;
    if (1 != 1) goto label_0x15a640;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x15a64c;

label_0x15a640: ;
    r15 = DYMsg(v0, @selector(whiteColor));

label_0x15a64c: ;
    r16 = hook_or_fn_0x13eb58(0);
    if (1 != 1) goto label_0x15a6ac;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x15a6ac: ;
    r18 = DYMsg(self->_navTitleLabel, @selector(setTextColor:), r16);
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x148, 5);
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r20) goto label_0x15a754;

label_0x15a724: ;
    if ((*DYVal(v8)) == (*self->_plusButton)) goto label_0x15a734;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = DYMsg((*DYVal(v8))[0], @selector(setTintColor:), r16);
    if ((0 + 1) < r20) goto label_0x15a728;
    r23 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r23) goto label_0x15a724;
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x98, 6);
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc8, 16);
    if (!r25) goto label_0x15a818;

label_0x15a7d8: ;
    if ((*DYVal(v8)) == (*self->_navPlusGlass)) goto label_0x15a7e8;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x15a7e8: ;
    r27 = DYMsg(v8[0], @selector(setGlassTintColor:), r17);
    r28 = DYMsg(v8[0], @selector(refreshGlassAppearance));
    if ((0 + 1) < r25) goto label_0x15a7dc;
    r29 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc8, 16);
    if (r29) goto label_0x15a7d8;
    r30 = DYMsg(self->_tableView, @selector(overrideUserInterfaceStyle));
    if (r30 == 1) goto label_0x15a844;
    r31 = DYMsg(self->_tableView, @selector(setOverrideUserInterfaceStyle:), 1);

label_0x15a844: ;
    r32 = DYMsg(self->_topFeatherMist, @selector(setLightBackdrop:), (1 == 1));
    r33 = DYMsg(self->_backgroundView, @selector(hasActiveBackdropImage));
    r34 = DYMsg(self->_topFeatherMist, @selector(setHasWallpaper:), r33);
    r35 = DYMsg(self->_bottomFeatherMist, @selector(setLightBackdrop:), (1 == 1));
    r36 = DYMsg(self->_backgroundView, @selector(hasActiveBackdropImage));
    r37 = DYMsg(self->_bottomFeatherMist, @selector(setHasWallpaper:), r36);
    r38 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(refreshGlassDockForPageBackdrop:light:), self->_backgroundView, (1 == 1));
    r39 = DYMsg(self, @selector(delegate));
    r40 = DYCallSDK(objc_opt_respondsToSelector, r39, @selector(overlayDidUpdateStatusBarStyle), self->_backgroundView, (1 == 1));
    if (!(r40 & 1)) goto label_0x15a8fc;
    r41 = DYMsg(self, @selector(delegate));
    r42 = DYMsg(r41, @selector(overlayDidUpdateStatusBarStyle));
    if (stack_chk_guard != @selector(naviBarComponent)) goto label_0x15a910;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMessageOverlayView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x15a95c;
    r3 = DYMsg(self, @selector(syncExternalThemeBackgroundIfNeeded));

label_0x15a95c: ;
    return;
}

// [0x15a964..0x15aad8]
- (void)syncExternalThemeBackgroundIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x18;
    DYVal v30;
    r1 = DYMsg(self, @selector(superview));
    if (!r1) goto label_0x15aac0;
    r2 = DYMsg(objc_getClass("TKKSBackgroundView"), @selector(detectExternalThemeBackgroundViewInRootView:excludingView:includeMaskedViews:extractedImage:), r1, self, 0, &local_0x18);
    if (!r2) goto label_0x15aa68;
    if (!0) goto label_0x15aa68;
    r3 = DYMsg(r2, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, v30, r1, self);
    r5 = DYMsg(0, @selector(size));
    r6 = DYMsg(0, @selector(size));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%.0fx%.0.0f");
    r8 = DYMsg(self, @selector(lastLoggedExternalBgSignature));
    r9 = DYMsg(r8, @selector(isEqualToString:), r7);
    if ((r9 & 1)) goto label_0x15aa50;
    r10 = DYMsg(self, @selector(setLastLoggedExternalBgSignature:), r7);
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ExternalTheme] scope=msg matched=%@");

label_0x15aa50: ;
    r12 = DYMsg(self->_backgroundView, @selector(setExternalThemeImage:), 0);
    goto label_0x15aab0;

label_0x15aa68: ;
    r13 = DYMsg(self, @selector(lastLoggedExternalBgSignature));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x15aa9c;
    r15 = DYMsg(self, @selector(setLastLoggedExternalBgSignature:), 0);
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ExternalTheme] scope=msg cleared");

label_0x15aa9c: ;
    r17 = DYMsg(self->_backgroundView, @selector(setExternalThemeImage:), 0);

label_0x15aab0: ;
    r18 = DYMsg(self, @selector(syncExternalThemeDressIconIfNeeded));
    return;

label_0x15aac0: ;
    return;
}

// [0x15aad8..0x15ab64]
- (id)dailyCard {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(headerMode));
    if (r2 != 2) goto label_0x15ab44;
    r3 = DYMsg(self->_unifiedCardStackView, @selector(hostedDailyCardView));
    if (!r3) goto label_0x15ab48;
    r4 = DYMsg(self->_unifiedCardStackView, @selector(hostedDailyCardView));
    goto label_0x15ab58;

label_0x15ab48: ;

label_0x15ab58: ;
    return ((TKKSMessageOverlayView *)(id)DYVal(r4))->_dailyCard;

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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(syncExternalThemeBackgroundIfNeeded));
    r3 = DYMsg(self, @selector(updateStatusButtonIcon));
    r4 = DYMsg(self, @selector(updateInteractButtonIcon));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r6 = hook_or_fn_0x13eb58(r5, 0, __global_block_0x13e4fc);
    r7 = DYMsg(self->_navTitleLabel, @selector(setTextColor:), r6);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc8, 5);
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r9) goto label_0x15ac98;

label_0x15ac68: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x15ac78;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = DYMsg((*DYVal(v8))[0], @selector(setTintColor:), r6);
    if ((0 + 1) < r9) goto label_0x15ac6c;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r12) goto label_0x15ac68;
    r13 = DYMsg(self->_backgroundView, @selector(reloadFromConfig));
    r14 = DYMsg(self, @selector(syncAdaptiveContrastFromBackdrop));
    r15 = DYMsg(self->_dailyCard, @selector(reloadFromConfig));
    r16 = DYMsg(self->_piecesHeader, @selector(reloadFromConfig));
    r17 = DYMsg(self->_coupleCard, @selector(reloadFromConfig));
    r18 = DYMsg(self->_countdownBarView, @selector(reloadFromConfig));
    r19 = DYMsg(self->_bentoPolaroidHeader, @selector(reloadFromConfig));
    r20 = DYMsg(self->_coverFlowHeader, @selector(reloadFromConfig));
    r21 = DYMsg(self->_postcardDeskHeader, @selector(reloadFromConfig));
    r22 = DYMsg(self->_calendarDiaryHeader, @selector(reloadFromConfig));
    r23 = DYMsg(self->_musicPlayerCardView, @selector(applyThemeFromConfig));
    r24 = DYMsg(self->_unifiedCardStackView, @selector(reloadFromConfig));
    r25 = DYMsg(r1, @selector(messageListStyle));
    r26 = DYMsg((*&(self->_letterListStyleView)), @selector(setHidden:), (r25 != 1));
    r27 = DYMsg((*&(self->_channelListStyleView)), @selector(setHidden:), (r25 != 2));
    r28 = DYMsg((*&(self->_railListStyleView)), @selector(setHidden:), (r25 != 3));
    if (r25 == 1) goto label_0x15adb8;
    if (r25 == 3) goto label_0x15adb0;
    if (r25 != 2) goto label_0x15adf4;
    goto label_0x15adb8;

label_0x15adb0: ;

label_0x15adb8: ;
    r29 = DYMsg((*&(self->_railListStyleView)), @selector(reloadFromConfig));
    r30 = DYMsg(self, @selector(store));
    r31 = DYMsg(r30, @selector(allItems));
    r32 = DYMsg((*&(self->_railListStyleView)), @selector(updateWithChats:), r31);

label_0x15adf4: ;
    r33 = DYMsg(self, @selector(overlayVisibleFlag));
    r34 = DYMsg((*&(self->_railListStyleView)), @selector(setCardVisibleOnScreen:), v2);
    r35 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r36 = DYMsg(r1, @selector(hiddenMessageElements));
    r37 = DYMsg(r1, @selector(messageNavTitle));
    r38 = DYMsg(r37, @selector(length));
    r39 = DYMsg(self->_navTitleLabel, @selector(setText:), ((r38 == 0) ? DYVal(@"消息" ) : DYVal(r37)));
    if ((r36 & 1)) goto label_0x15ae70;
    r40 = DYMsg(r35, @selector(integerForKey:), @"DYInsMessageSideBarMode");
    goto label_0x15ae74;

label_0x15ae70: ;

label_0x15ae74: ;
    r41 = DYMsg(self->_menuButton, @selector(setHidden:), v2);
    if (((r36 >> 4) & 1)) goto label_0x15ae9c;
    r42 = DYMsg(r35, @selector(integerForKey:), @"DYInsMessageSlotMode");
    goto label_0x15aea0;

label_0x15ae9c: ;

label_0x15aea0: ;
    r43 = DYMsg(self->_statusButton, @selector(setHidden:), v2);
    if (((r36 >> 3) & 1)) goto label_0x15aec4;
    r44 = DYMsg(r35, @selector(integerForKey:), @"DYInsMessageInteractionMode");
    goto label_0x15aec8;

label_0x15aec4: ;

label_0x15aec8: ;
    r45 = DYMsg(self->_interactButton, @selector(setHidden:), v2);
    if (((r36 >> 1) & 1)) goto label_0x15aee8;
    r46 = DYMsg(r35, @selector(integerForKey:), @"DYInsMessageSearchMode");
    goto label_0x15aeec;

label_0x15aee8: ;

label_0x15aeec: ;
    r47 = DYMsg(self->_searchButton, @selector(setHidden:), v2);
    if (((r36 >> 2) & 1)) goto label_0x15af0c;
    r48 = DYMsg(r35, @selector(integerForKey:), @"DYInsMessagePlusMode");
    goto label_0x15af10;

label_0x15af0c: ;

label_0x15af10: ;
    r49 = DYMsg(self->_plusButton, @selector(setHidden:), v2);
    r50 = DYMsg(self, @selector(setNeedsLayout));
    r51 = DYMsg(r1, @selector(headerMode));
    r52 = DYMsg(self->_dailyCard, @selector(setHidden:), 1);
    r53 = DYMsg(self->_piecesHeader, @selector(setHidden:), (r51 != 0));
    r54 = DYMsg(self->_waveHeader, @selector(setHidden:), (r51 != 1));
    r55 = DYMsg(self->_bubbleWall, @selector(setHidden:), 1);
    r56 = DYMsg(self->_coupleCard, @selector(setHidden:), 1);
    r57 = DYMsg(self->_countdownBarView, @selector(setHidden:), 1);
    r58 = DYMsg(self->_bentoPolaroidHeader, @selector(setHidden:), (r51 != 4));
    r59 = DYMsg(self->_coverFlowHeader, @selector(setHidden:), (r51 != 5));
    r60 = DYMsg(self->_postcardDeskHeader, @selector(setHidden:), (r51 != 6));
    r61 = DYMsg(self->_calendarDiaryHeader, @selector(setHidden:), (r51 != 7));
    r62 = DYMsg(self->_musicPlayerCardView, @selector(setHidden:), (r51 != 8));
    r63 = DYMsg(self->_unifiedCardStackView, @selector(setHidden:), (r51 != 2));
    if (r51 != 1) goto label_0x15b020;
    r64 = DYMsg(self, @selector(store));
    r65 = DYMsg(r64, @selector(skylightItems));
    r66 = DYMsg(self->_waveHeader, @selector(updateWithAvatars:), r65);
    r67 = DYMsg(self->_waveHeader, @selector(startAnimating));
    goto label_0x15b028;

label_0x15b020: ;
    r68 = DYMsg(self->_waveHeader, @selector(stopAnimating));

label_0x15b028: ;
    r69 = DYMsg(self, @selector(store));
    r70 = DYMsg(r69, @selector(dailySkylightItems));
    r71 = DYMsg(r70, @selector(count));
    r72 = DYMsg(self, @selector(store));
    if (!r71) goto label_0x15b074;
    r73 = DYMsg(r72, @selector(dailySkylightItems));
    goto label_0x15b080;

label_0x15b074: ;
    r74 = DYMsg(v0, @selector(skylightItems));
    r75 = DYMsg(self->_dailyCard, @selector(isHidden));
    if ((r75 & 1)) goto label_0x15b0cc;
    r76 = DYMsg(self, @selector(store));
    r77 = DYMsg(r76, @selector(dailySkylightItems));
    r78 = DYMsg(self->_dailyCard, @selector(updateWithItems:), r77);
    r79 = DYMsg(self->_bubbleWall, @selector(isHidden));
    if ((r79 & 1)) goto label_0x15b108;
    r80 = DYMsg(self, @selector(store));
    r81 = DYMsg(r80, @selector(skylightItems));
    r82 = DYMsg(self->_bubbleWall, @selector(updateWithAvatars:), r81);

label_0x15b108: ;
    r83 = DYMsg(self->_bubbleWall, @selector(reloadPhysicsConfig));
    r84 = DYMsg(self->_bentoPolaroidHeader, @selector(isHidden));
    if ((r84 & 1)) goto label_0x15b14c;
    r85 = DYMsg(self, @selector(store));
    r86 = DYMsg(r85, @selector(allItems));
    r87 = DYMsg(self->_bentoPolaroidHeader, @selector(updateWithChats:dailyAvatars:), r86, r74);

label_0x15b14c: ;
    r88 = DYMsg(self->_coverFlowHeader, @selector(isHidden));
    if ((r88 & 1)) goto label_0x15b188;
    r89 = DYMsg(self, @selector(store));
    r90 = DYMsg(r89, @selector(allItems));
    r91 = DYMsg(self->_coverFlowHeader, @selector(updateWithChats:), r90);

label_0x15b188: ;
    r92 = DYMsg(self->_postcardDeskHeader, @selector(isHidden));
    if ((r92 & 1)) goto label_0x15b1cc;
    r93 = DYMsg(self, @selector(store));
    r94 = DYMsg(r93, @selector(allItems));
    r95 = DYMsg(self->_postcardDeskHeader, @selector(updateWithChats:), r94);
    r96 = DYMsg(self->_calendarDiaryHeader, @selector(isHidden));
    if ((r96 & 1)) goto label_0x15b208;
    r97 = DYMsg(self, @selector(store));
    r98 = DYMsg(r97, @selector(allItems));
    r99 = DYMsg(self->_calendarDiaryHeader, @selector(updateWithChats:dailyAvatars:), r98, r74);

label_0x15b208: ;
    r100 = DYMsg(self->_unifiedCardStackView, @selector(isHidden));
    if ((r100 & 1)) goto label_0x15b230;
    r101 = DYMsg(self, @selector(store));
    r102 = DYMsg(self->_unifiedCardStackView, @selector(updateWithStore:), r101);
    r103 = DYMsg(self, @selector(updateHeaderLayoutAnimated:), 1);
    r104 = DYMsg(self, @selector(delegate));
    r105 = DYCallSDK(objc_opt_respondsToSelector, r104, @selector(overlayDidUpdateDailyCardVisibility), 1);
    if (!(r105 & 1)) goto label_0x15b274;
    r106 = DYMsg(self, @selector(delegate));
    r107 = DYMsg(r106, @selector(overlayDidUpdateDailyCardVisibility));

label_0x15b274: ;
    r108 = DYMsg(self->_tableView, @selector(reloadData));
    r109 = hook_or_fn_0x13ee10(self->_tableHeaderContainer, 0);
    r110 = DYMsg(self->_filterBar, @selector(refreshSelectionVisuals));
    r111 = DYMsg(self->_bentoPolaroidHeader, @selector(isHidden));
    if ((r111 & 1)) goto label_0x15b2b8;
    r112 = DYMsg(self->_bentoPolaroidHeader, @selector(applyUnreadAccentColor));
    if (stack_chk_guard != 0) goto label_0x15b2e8;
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
    r1 = DYMsg(self, @selector(setOverlayVisibleFlag:), overlayVisibleOnScreen);
    if (!(overlayVisibleOnScreen & 1)) goto label_0x15b328;
    r2 = DYMsg(self, @selector(syncExternalThemeBackgroundIfNeeded));
    r3 = DYMsg(self->_backgroundView, @selector(reloadFromConfig));
    r4 = DYMsg(self, @selector(syncAdaptiveContrastFromBackdrop));
    goto label_0x15b340;

label_0x15b328: ;
    r5 = DYMsg(v0, @selector(revealedConversationRow));
    r6 = DYMsg(r5, @selector(closeSwipeAnimated:), 0);

label_0x15b340: ;
    r7 = DYMsg(self->_bubbleWall, @selector(setMotionActive:), overlayVisibleOnScreen);
    r8 = DYMsg(self->_coupleCard, @selector(setCardVisibleOnScreen:), overlayVisibleOnScreen);
    if (!overlayVisibleOnScreen) goto label_0x15b378;
    r9 = DYMsg(self->_musicPlayerCardView, @selector(isHidden));
    goto label_0x15b37c;

label_0x15b378: ;

label_0x15b37c: ;
    r10 = DYMsg(self->_musicPlayerCardView, @selector(setCardVisibleOnScreen:), v2);
    if (!overlayVisibleOnScreen) goto label_0x15b3a0;
    r11 = DYMsg(self->_unifiedCardStackView, @selector(isHidden));
    goto label_0x15b3a4;

label_0x15b3a0: ;

label_0x15b3a4: ;
    r12 = DYMsg(self->_unifiedCardStackView, @selector(setStackVisibleOnScreen:), v2);
    if (!overlayVisibleOnScreen) goto label_0x15b3c8;
    r13 = DYMsg(self->_railListStyleView, @selector(isHidden));
    goto label_0x15b3cc;

label_0x15b3c8: ;

label_0x15b3cc: ;
    r14 = DYMsg(self->_railListStyleView, @selector(setCardVisibleOnScreen:), v2);
    r15 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r16 = DYMsg(r15, @selector(headerMode));
    if (r16 != 1) goto label_0x15b414;
    if (!overlayVisibleOnScreen) goto label_0x15b41c;
    DYMsg(self->_waveHeader, @selector(startAnimating));
    return;

label_0x15b414: ;
    return;

label_0x15b41c: ;
    DYMsg(v0, @selector(stopAnimating));
    return;
}

// [0x15b42c..0x15b7b4]
- (void)reloadHeaderDataOnly {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal v0;
    r1 = DYMsg(self, @selector(hasLoadedNativeChatList));
    if ((r1 & 1)) goto label_0x15b468;
    r2 = DYMsg(self, @selector(store));
    r3 = DYMsg(r2, @selector(loadCachedSnapshotIfEmpty));
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(headerMode));
    r6 = DYMsg(self, @selector(store));
    r7 = DYMsg(r6, @selector(dailySkylightItems));
    r8 = DYMsg(r7, @selector(count));
    r9 = DYMsg(self, @selector(store));
    if (!r8) goto label_0x15b4cc;
    r10 = DYMsg(r9, @selector(dailySkylightItems));
    goto label_0x15b4d8;

label_0x15b4cc: ;
    r11 = DYMsg(v0, @selector(skylightItems));
    if (r5 != 1) goto label_0x15b528;
    r12 = DYMsg(self, @selector(store));
    r13 = DYMsg(r12, @selector(skylightItems));
    r14 = DYMsg(self->_waveHeader, @selector(updateWithAvatars:), r13);

label_0x15b528: ;
    r15 = DYMsg(self->_dailyCard, @selector(isHidden));
    if ((r15 & 1)) goto label_0x15b568;
    r16 = DYMsg(self, @selector(store));
    r17 = DYMsg(r16, @selector(dailySkylightItems));
    r18 = DYMsg(self->_dailyCard, @selector(updateWithItems:), r17);

label_0x15b568: ;
    r19 = DYMsg(self->_bubbleWall, @selector(isHidden));
    if ((r19 & 1)) goto label_0x15b5ac;
    r20 = DYMsg(self, @selector(store));
    r21 = DYMsg(r20, @selector(skylightItems));
    r22 = DYMsg(self->_bubbleWall, @selector(updateWithAvatars:), r21);

label_0x15b5ac: ;
    r23 = DYMsg(self->_bubbleWall, @selector(reloadPhysicsConfig));
    r24 = DYMsg(self->_bentoPolaroidHeader, @selector(isHidden));
    if ((r24 & 1)) goto label_0x15b5f8;
    r25 = DYMsg(self, @selector(store));
    r26 = DYMsg(r25, @selector(allItems));
    r27 = DYMsg(self->_bentoPolaroidHeader, @selector(updateWithChats:dailyAvatars:), r26, r11);

label_0x15b5f8: ;
    r28 = DYMsg(self->_coverFlowHeader, @selector(isHidden));
    if ((r28 & 1)) goto label_0x15b638;
    r29 = DYMsg(self, @selector(store));
    r30 = DYMsg(r29, @selector(allItems));
    r31 = DYMsg(self->_coverFlowHeader, @selector(updateWithChats:), r30);

label_0x15b638: ;
    r32 = DYMsg(self->_postcardDeskHeader, @selector(isHidden));
    if ((r32 & 1)) goto label_0x15b678;
    r33 = DYMsg(self, @selector(store));
    r34 = DYMsg(r33, @selector(allItems));
    r35 = DYMsg(self->_postcardDeskHeader, @selector(updateWithChats:), r34);

label_0x15b678: ;
    r36 = DYMsg(self->_calendarDiaryHeader, @selector(isHidden));
    if ((r36 & 1)) goto label_0x15b6bc;
    r37 = DYMsg(self, @selector(store));
    r38 = DYMsg(r37, @selector(allItems));
    r39 = DYMsg(self->_calendarDiaryHeader, @selector(updateWithChats:dailyAvatars:), r38, r11);

label_0x15b6bc: ;
    r40 = DYMsg(self->_unifiedCardStackView, @selector(isHidden));
    if ((r40 & 1)) goto label_0x15b6e8;
    r41 = DYMsg(self, @selector(store));
    r42 = DYMsg(self->_unifiedCardStackView, @selector(updateWithStore:), r41);

label_0x15b6e8: ;
    r43 = DYMsg(self->_letterListStyleView, @selector(isHidden));
    if ((r43 & 1)) goto label_0x15b728;
    r44 = DYMsg(self, @selector(store));
    r45 = DYMsg(r44, @selector(allItems));
    r46 = DYMsg(self->_letterListStyleView, @selector(updateWithChats:), r45);

label_0x15b728: ;
    r47 = DYMsg(self->_channelListStyleView, @selector(isHidden));
    if ((r47 & 1)) goto label_0x15b768;
    r48 = DYMsg(self, @selector(store));
    r49 = DYMsg(r48, @selector(allItems));
    r50 = DYMsg(self->_channelListStyleView, @selector(updateWithChats:), r49);

label_0x15b768: ;
    r51 = DYMsg(self->_railListStyleView, @selector(isHidden));
    if ((r51 & 1)) goto label_0x15b7a8;
    r52 = DYMsg(self, @selector(store));
    r53 = DYMsg(r52, @selector(allItems));
    r54 = DYMsg(self->_railListStyleView, @selector(updateWithChats:), r53);

label_0x15b7a8: ;
    return;

label_0x15b468: ;
label_0x15b4d8: ;
    return;
}

// [0x15b7b4..0x15b7b8]
- (void)relayoutHeaderAnimated:(BOOL)relayoutHeaderAnimated {
    DYMsg(self, @selector(updateHeaderLayoutAnimated:), relayoutHeaderAnimated);
    return;
}

// [0x15b7b8..0x15b834]
- (void)reloadAllData {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(revealedConversationRow));
    r2 = DYMsg(r1, @selector(closeSwipeAnimated:), 0);
    r3 = DYMsg(self, @selector(reloadHeaderDataOnly));
    r4 = DYMsg(self->_tableView, @selector(reloadData));
    r5 = hook_or_fn_0x13ee10(self->_tableHeaderContainer, 0, 0);
    r6 = DYMsg(self->_filterBar, @selector(refreshSelectionVisuals));
    r7 = DYMsg(self->_bentoPolaroidHeader, @selector(isHidden));
    if (!(r7 & 1)) goto label_0x15b824;
    return;

label_0x15b824: ;
    DYMsg(self->_bentoPolaroidHeader, @selector(applyUnreadAccentColor));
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
    r1 = DYMsg(self, @selector(bounds));
    if (d2 > 0.0) goto label_0x15b880;
    r2 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r3 = DYMsg(r2, @selector(bounds));
    goto label_0x15b888;
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(headerMode));
    if (r6 > 8) goto label_0x15bae4;
    ((0x15b910 + (DYVal(0x5c224d)[r6] << 2)))(r6, v30, updateHeaderLayoutAnimated);
    return;
    goto label_0x15bae4;
    goto label_0x15bae4;
    goto label_0x15bae4;
    goto label_0x15bae4;
    r7 = DYMsg(self->_musicPlayerCardView, @selector(preferredHeight));
    r8 = DYCallSDK(CGRectGetMaxY, r7, v30, updateHeaderLayoutAnimated);
    goto label_0x15bae4;
    r9 = DYMsg(self->_unifiedCardStackView, @selector(preferredHeightForWidth:), updateHeaderLayoutAnimated);
    goto label_0x15bae4;
    goto label_0x15bae4;

label_0x15bae4: ;
    r10 = DYMsg(r5, @selector(messageListStyle));
    if ((r10 - 1) >= 3) goto label_0x15bb3c;
    goto label_0x15bb7c;

label_0x15bb3c: ;
    r11 = DYMsg(r5, @selector(hideBuiltinMessageGroups));
    if ((r11 & 1)) goto label_0x15bb7c;
    r12 = DYMsg(r5, @selector(messageGroupingEnabled));

label_0x15bb7c: ;
    if (r10 == 3) goto label_0x15bc30;
    if (r10 == 2) goto label_0x15bbf0;
    if (r10 != 1) goto label_0x15bfac;
    r13 = DYMsg(self->_letterListStyleView, @selector(preferredHeight));
    goto label_0x15bc74;

label_0x15bbf0: ;
    r14 = DYMsg(self->_channelListStyleView, @selector(preferredHeight));
    goto label_0x15bc74;

label_0x15bc30: ;
    r15 = DYMsg(self->_railListStyleView, @selector(preferredHeight));

label_0x15bc74: ;

label_0x15bc88: ;

label_0x15bcb8: ;
    r16 = DYMsg(self, @selector(tableHeaderContainer));
    r17 = DYMsg(r16, @selector(frame));
    r18 = DYMsg(self, @selector(tableHeaderContainer));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r20 = DYMsg(self, @selector(tableView));
    r21 = DYMsg(r20, @selector(tableHeaderView));
    r22 = DYMsg(self, @selector(tableHeaderContainer));
    if (r21 == r22) goto label_0x15be4c;
    goto label_0x15be64;

label_0x15be4c: ;
    if (d8 <= 0.5) goto label_0x15bf4c;

label_0x15be64: ;
    r23 = DYMsg(self, @selector(tableHeaderContainer));
    r24 = DYMsg(self, @selector(tableView));
    r25 = DYMsg(r24, @selector(setTableHeaderView:), r23);
    r26 = DYMsg(self, @selector(tableView));
    r27 = DYMsg(r26, @selector(contentSize));
    r28 = DYMsg(self, @selector(tableView));
    r29 = DYMsg(r28, @selector(bounds));
    r30 = DYMsg(self, @selector(tableView));
    r31 = DYMsg(r30, @selector(contentInset));
    r32 = DYMsg(self, @selector(tableView));
    r33 = DYMsg(r32, @selector(contentInset));
    r34 = DYMsg(self, @selector(tableView));
    r35 = DYMsg(r34, @selector(contentOffset));
    if (d9 <= ((d8 - d3) + d2)) goto label_0x15bf4c;
    r36 = DYMsg(self, @selector(tableView));
    r37 = DYMsg(r36, @selector(setContentOffset:), r23);

label_0x15bf4c: ;
    if (!updateHeaderLayoutAnimated) goto label_0x15bf94;
    r38 = DYMsg(self, @selector(window));
    if (!r38) goto label_0x15bf94;
    r39 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0xf0, 0, v5, v6, v7, 0x5c0000);
    goto label_0x15bf98;
    (DYVal(&local_0xf0[0x10]))(&local_0xf0, 6, &local_0xf0);
    return;
    return;

label_0x15bfac: ;
    if ((r10 - 1) > 2) goto label_0x15bfec;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMessageOverlayView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self->_backgroundView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(self, @selector(safeAreaInsets));
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(messageNavTitle));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x15c0dc;
    r9 = DYMsg(r6, @selector(messageNavTitle));
    goto label_0x15c0e4;

label_0x15c0dc: ;
    r10 = DYMsg(self->_navTitleLabel, @selector(text));
    r11 = DYMsg(r10, @selector(isEqualToString:), @"消息");
    if ((r11 & 1)) goto label_0x15c114;
    r12 = DYMsg(self->_navTitleLabel, @selector(setText:), @"消息");

label_0x15c114: ;
    r13 = DYMsg(r6, @selector(hiddenMessageElements));
    if ((r13 & 1)) goto label_0x15c13c;
    r14 = DYMsg(r5, @selector(integerForKey:), @"DYInsMessageSideBarMode");
    goto label_0x15c140;

label_0x15c13c: ;

label_0x15c140: ;
    r15 = DYMsg(self->_menuButton, @selector(setHidden:), v2);
    if (((r13 >> 4) & 1)) goto label_0x15c168;
    r16 = DYMsg(r5, @selector(integerForKey:), @"DYInsMessageSlotMode");
    goto label_0x15c16c;

label_0x15c168: ;

label_0x15c16c: ;
    r17 = DYMsg(self->_statusButton, @selector(setHidden:), v2);
    if (((r13 >> 3) & 1)) goto label_0x15c194;
    r18 = DYMsg(r5, @selector(integerForKey:), @"DYInsMessageInteractionMode");
    goto label_0x15c198;

label_0x15c194: ;

label_0x15c198: ;
    r19 = DYMsg(self->_interactButton, @selector(setHidden:), v2);
    if (((r13 >> 1) & 1)) goto label_0x15c1c0;
    r20 = DYMsg(r5, @selector(integerForKey:), @"DYInsMessageSearchMode");
    goto label_0x15c1c4;

label_0x15c1c0: ;

label_0x15c1c4: ;
    r21 = DYMsg(self->_searchButton, @selector(setHidden:), v2);
    if (((r13 >> 2) & 1)) goto label_0x15c1f0;
    r22 = DYMsg(r5, @selector(integerForKey:), @"DYInsMessagePlusMode");
    goto label_0x15c1f4;

label_0x15c1f0: ;

label_0x15c1f4: ;
    r23 = DYMsg(self->_plusButton, @selector(setHidden:), v2);
    r24 = DYMsg(self->_navBarView, @selector(setFrame:), CGRectMake(0.0, d1, d2, 44));
    r25 = DYMsg(self->_menuButton, @selector(isHidden));
    r26 = DYMsg(self->_navMenuGlass, @selector(setHidden:), r25);
    r27 = DYMsg(self->_statusButton, @selector(isHidden));
    r28 = DYMsg(self->_navStatusGlass, @selector(setHidden:), r27);
    r29 = DYMsg(self->_interactButton, @selector(isHidden));
    r30 = DYMsg(self->_navInteractGlass, @selector(setHidden:), r29);
    r31 = DYMsg(self->_searchButton, @selector(isHidden));
    r32 = DYMsg(self->_navSearchGlass, @selector(setHidden:), r31);
    r33 = DYMsg(self->_plusButton, @selector(isHidden));
    r34 = DYMsg(self->_navPlusGlass, @selector(setHidden:), r33);
    r35 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x170, 2);
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r36) goto label_0x15c324;

label_0x15c2cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x15c2dc;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x15c2dc: ;
    r38 = DYMsg(v8[0], @selector(isHidden));
    if ((r38 & 1)) goto label_0x15c308;
    r39 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(d0, 4, 36, d3));
    if ((0 + 1) < r36) goto label_0x15c2d0;
    r40 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r40) goto label_0x15c2cc;
    goto label_0x15c328;

label_0x15c324: ;
    r41 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd8, 3);
    r42 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xf0, 16);
    if (!r42) goto label_0x15c3ec;

label_0x15c390: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x15c3a0;
    r43 = DYCallSDK(objc_enumerationMutation, r41);

label_0x15c3a0: ;
    r44 = DYMsg(v8[0], @selector(isHidden));
    if ((r44 & 1)) goto label_0x15c3cc;
    r45 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(-36, 4, 36, d3));
    if ((0 + 1) < r42) goto label_0x15c394;
    r46 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xf0, 16);
    if (r46) goto label_0x15c390;
    goto label_0x15c3f0;

label_0x15c3ec: ;
    r47 = DYMsg(self->_navTitleLabel, @selector(intrinsicContentSize));
    r48 = DYMsg(self->_navTitleGlass, @selector(setFrame:), CGRectMake(((d8 - d2) * 0.5), 4, d2, 36));
    r49 = DYMsg(self->_tableView, @selector(frame));
    r50 = DYMsg(self->_tableView, @selector(setFrame:), CGRectMake(((d8 - d2) * 0.5), 4, d2, 36));
    r51 = DYMsg(self->_tableView, @selector(contentInset));
    if (48 <= 0.5) goto label_0x15c520;
    r52 = DYMsg(self->_tableView, @selector(contentOffset));
    r53 = DYMsg(self->_tableView, @selector(setContentInset:), v2);
    if (d12 ls (2 - d11)) goto label_0x15c514;
    r54 = DYMsg(self->_tableView, @selector(contentOffset));
    goto label_0x15c518;

label_0x15c514: ;

label_0x15c518: ;
    r55 = DYMsg(v0, @selector(setContentOffset:), v2);
    r56 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r57 = DYMsg(r56, @selector(msgTopMistEnabled));
    r58 = DYMsg(self->_topFeatherMist, @selector(setHidden:), r46);
    if ((r46 & 1)) goto label_0x15c5b4;
    r59 = DYMsg(r56, @selector(msgTopMistRange));
    r60 = DYMsg(self->_topFeatherMist, @selector(frame));
    r61 = DYCallSDK(CGRectEqualToRect, r60, r46);
    if ((r61 & 1)) goto label_0x15c578;
    r62 = DYMsg(self->_topFeatherMist, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));

label_0x15c578: ;
    r63 = DYMsg(r56, @selector(msgTopMistIntensity));
    r64 = DYMsg(self->_topFeatherMist, @selector(setIntensity:), v2);
    r65 = DYMsg(self->_topFeatherMist, @selector(refreshAppearance));
    r66 = DYMsg(self->_topFeatherMist, @selector(superview));
    if (r66 != self) goto label_0x15c5b4;
    r67 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_topFeatherMist, self->_navBarView);

label_0x15c5b4: ;
    r68 = DYMsg(r56, @selector(msgBottomMistEnabled));
    r69 = DYMsg(self->_bottomFeatherMist, @selector(setHidden:), r66);
    if ((r66 & 1)) goto label_0x15c640;
    r70 = DYMsg(r56, @selector(msgBottomMistRange));
    r71 = DYMsg(self->_bottomFeatherMist, @selector(frame));
    r72 = DYCallSDK(CGRectEqualToRect, r71, r66);
    if ((r72 & 1)) goto label_0x15c604;
    r73 = DYMsg(self->_bottomFeatherMist, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));

label_0x15c604: ;
    r74 = DYMsg(r56, @selector(msgBottomMistIntensity));
    r75 = DYMsg(self->_bottomFeatherMist, @selector(setIntensity:), v2);
    r76 = DYMsg(self->_bottomFeatherMist, @selector(refreshAppearance));
    r77 = DYMsg(self->_bottomFeatherMist, @selector(superview));
    if (r77 != self) goto label_0x15c640;
    r78 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_bottomFeatherMist, self->_navBarView);

label_0x15c640: ;
    r79 = DYMsg(self->_tableHeaderContainer, @selector(bounds));
    if (d0 > 1) goto label_0x15c674;
    if (d13 < 10) goto label_0x15c684;
    r80 = DYMsg(self, @selector(updateHeaderLayoutAnimated:), 0);
    r81 = DYMsg(self->_tableView, @selector(reloadData));
    if (stack_chk_guard != 0x4059000000000000) goto label_0x15c6a8;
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
    r1 = DYMsg(self, @selector(revealedConversationRow));
    r2 = DYMsg(r1, @selector(closeSwipeAnimated:), 1);
    return;
}

// [0x15c6d8..0x15c784]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (scrollViewDidScroll != self->_tableView) goto label_0x15c778;
    r1 = DYMsg(scrollViewDidScroll, @selector(contentSize));
    r2 = DYMsg(scrollViewDidScroll, @selector(bounds));
    if (d8 <= d3) goto label_0x15c778;
    r3 = DYMsg(scrollViewDidScroll, @selector(contentOffset));
    if ((d9 + d1) < (d8 + -320)) goto label_0x15c778;
    r4 = DYCallSDK(CACurrentMediaTime, r3, scrollViewDidScroll);
    if (((d9 + d1) - 0) < 1.5) goto label_0x15c778;
    g_data_0x88b9e0 = (d9 + d1);
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(postNotificationName:object:), @"TKKSCardRequestLoadAllFriendsNotification", self);

label_0x15c778: ;
    return;
}

// [0x15c784..0x15c810]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hideBuiltinMessageGroups));
    if ((r2 & 1)) goto label_0x15c7cc;
    r3 = DYMsg(r1, @selector(messageListStyle));
    if (r3 < 1) goto label_0x15c7d4;
    r4 = DYMsg(r1, @selector(messageListStyle));
    if (r4 >= 4) goto label_0x15c7d4;

label_0x15c7cc: ;
    goto label_0x15c800;

label_0x15c7d4: ;
    r5 = DYMsg(0, @selector(store));
    r6 = DYMsg(r5, @selector(visibleSections));
    r7 = DYMsg(r6, @selector(count));
    return r7;

label_0x15c800: ;
    return (NSInteger)DYVal();
}

// [0x15c810..0x15c888]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(store));
    r2 = DYMsg(r1, @selector(visibleSections));
    r3 = DYMsg(heightForRowAtIndexPath, @selector(row));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(objc_getClass("TKKSAccordionSectionCell"), @selector(heightForBucket:), r4);
    return tableView;
}

// [0x15c888..0x15ca7c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28, local_0x50, local_0x78, local_0xa0;
    DYVal v29;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"AccordionCell", cellForRowAtIndexPath);
    r2 = DYMsg(self, @selector(store));
    r3 = DYMsg(r2, @selector(visibleSections));
    r4 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r4);
    r6 = DYMsg(r1, @selector(configureWithBucket:), r5);
    r7 = hook_or_fn_0x13ee10(r1, 1, r5, cellForRowAtIndexPath);
    *(v29 - 0x68) = /* weak */ self;
    r8 = DYMsg(r1, @selector(setOnToggleExpand:), &local_0xa0);
    r9 = DYMsg(r1, @selector(setOnSelectItem:), &local_0x78);
    r10 = DYMsg(r1, @selector(setOnRevealRow:), &local_0x50);
    r11 = DYMsg(r1, @selector(setOnLongPressItem:), &local_0x28);
    r12 = DYMsg(r1, @selector(setSwipeActionsForItem:), &local_0x0);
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


@end
