// ============================================================================
//  DIInsEnhancedMoreFloatButton.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsEnhancedMoreFloatButton : UIButton
//  Layout    : Binary Class @ 0x887780 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 7 methods, 48 helper/hook funcs
//  Pref Keys : DYInsAutoPlayNext, DYInsEnhancedMoreBtnAlpha, DYInsEnhancedMoreBtnScale, DYInsEnhancedMoreEnabled, DYInsEnhancedMoreStyle, DYInsEnhancedMore_FloatPosX, DYInsEnhancedMore_FloatPosY, DYInsEnhancedMore_PetSlug (+2 more)
//  Class Refs: AWEPlayInteractionViewController, CAMetalLayer, DAIVideoExtractor, DIInsEnhancedMoreMenuOverlay, DKPromptContent, NSCharacterSet, NSData, NSFileManager (+21 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3bc304..0x3bc348] // Keys: DYInsAutoPlayNext | Refs: NSUserDefaults
DYVal hook_or_fn_0x3bc304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3bc340;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsAutoPlayNext");

label_0x3bc340: ;
    return v0;
}

// [0x3bc348..0x3bc3b4]
DYVal hook_or_fn_0x3bc348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x3bc39c;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3bc39c;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3bc39c;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x3bc3a0;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x3bc39c: ;
    return 0;

label_0x3bc3a0: ;
    return (DYVal)DYVal();
}

// [0x3bc3b4..0x3bc418] // Refs: NSUserDefaults
DYVal hook_or_fn_0x3bc3b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (!r2) goto label_0x3bc400;
    r3 = DYMsg(r1, @selector(boolForKey:), arg0);
    goto label_0x3bc404;

label_0x3bc400: ;
    return 1;

label_0x3bc404: ;
    return (DYVal)DYVal();
}

// [0x3bc418..0x3bc4b8] // Refs: NSObject, UIView
DYVal hook_or_fn_0x3bc418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(class));
    if (!r1) goto label_0x3bc4a4;

label_0x3bc448: ;
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    if (r1 == r2) goto label_0x3bc498;
    r3 = DYMsg(objc_getClass("NSObject"), @selector(class));
    if (r1 == r3) goto label_0x3bc498;
    r4 = DYCallSDK(NSStringFromClass, r1);
    r5 = DYMsg(arg1, @selector(containsObject:), r4);
    if ((r5 & 1)) goto label_0x3bc4a0;
    r6 = DYCallSDK(class_getSuperclass, r1, r4);
    if (!r6) goto label_0x3bc4a4;
    goto label_0x3bc448;

label_0x3bc498: ;
    goto label_0x3bc4a4;

label_0x3bc4a0: ;
    return 1;

label_0x3bc4a4: ;
    return (DYVal)DYVal();
}

// [0x3bc4b8..0x3bc4f4] // GlobalBlock struct @ 0x74a578 | Refs: NSSet
DYVal __global_block_invoke_0x3bc4b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"AWEBaseElementView", @"AWEElementStackView"]);
    g_data_0x88f640 = r1;
    return g_data_0x88f640;
}

// [0x3bc4f4..0x3bc5c4] // GlobalBlock struct @ 0x74a558 | Refs: NSSet
DYVal __global_block_invoke_0x3bc4f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"AWEHPTopBarCTAContainer", @"AWEHPDiscoverFeedEntranceView", @"AWELeftSideBarEntranceView", @"AWEHPSegmentControlScrollView", @"AWEFeedTopBarContainer", @"DIInsTopBarOverlay"]);
    g_data_0x88f608 = r1;
    r2 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"AWENormalModeTabBar", @"AWEBaseTabBar", @"AWEFakeTabBar", @"UITabBar", @"_UIBottomTabBarGroupView", @"DIInsLiquidGlassTabBarView", @"DKGlassTabBarView"]);
    g_data_0x88f610 = r2;
    r3 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"AWEPlayInteractionProgressContainerView", @"AWEStoryProgressSlideView", @"AWEStoryProgressContainerView", @"AWEDemaciaChapterProgressSlider", @"DKProgressTimeLabel"]);
    g_data_0x88f618 = r3;
    r4 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"AWEVideoPlayDanmakuContainerView", @"AWEDanmakuContainerView", @"DDanmakuPlayerView", @"AWEDanmakuItemCommonView"]);
    g_data_0x88f620 = r4;
    r5 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"AWEPlayInteractionDescriptionLabel", @"AWEUserNameLabel", @"ACCEditTagStickerView", @"AWEFeedTemplateAnchorView", @"AWESearchFeedTagView", @"AWEPlayInteractionSearchAnchorView", @"AFDRecommendToFriendTagView", @"AWELandscapeFeedEntryView", @"AWEFeedAnchorContainerView", @"AFDAIbumFolioView", @"AWEMixVideoPanelMoreView", @"AWEHotSearchInnerBottomView", /* +4 more */]);
    g_data_0x88f628 = r5;
    r6 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"DIInsRepostRowView", @"DIInsMoreRowView", @"DIInsEnhancedMoreRowView", @"DIInsEnhancedMoreFloatButton", @"DUXBadge", @"DUXPopover"]);
    g_data_0x88f630 = r6;
    return g_data_0x88f630;
}

// [0x3bc5c4..0x3bc6bc]
DYVal hook_or_fn_0x3bc5c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x3bc6b0;
    r1 = hook_or_fn_0x3bc7a4(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x3bc848(r1, v30, arg2, arg3);
    if (!r2) goto label_0x3bc630;
    if (!r1) goto label_0x3bc630;
    r3 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(arg0, @selector(setContentMode:), 1);
    r5 = DYMsg(arg0, @selector(setImage:), r1);
    goto label_0x3bc684;

label_0x3bc630: ;
    r6 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (!r1) goto label_0x3bc660;
    r7 = DYMsg(arg0, @selector(setContentMode:), 2);
    r8 = DYMsg(arg0, @selector(setImage:), r1);
    r9 = DYCallSDK(CGRectGetWidth, r8, r1);
    goto label_0x3bc68c;
    r10 = DYMsg(r9, @selector(setContentMode:), 1);
    r11 = DYCallSDK(CGRectGetWidth, r10, 1);
    r12 = hook_or_fn_0x3bc870(r11, 1);
    r13 = DYMsg(arg0, @selector(setImage:), r12);

label_0x3bc684: ;

label_0x3bc68c: ;
    r14 = DYMsg(arg0, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), d0);
    r16 = DYMsg(arg0, @selector(setClipsToBounds:), 0);

label_0x3bc6b0: ;
    return arg0;

label_0x3bc660: ;
    return (DYVal)DYVal();
}

// [0x3bc6bc..0x3bc730] // Keys: DYInsEnhancedMoreBtnScale | Refs: NSUserDefaults
DYVal hook_or_fn_0x3bc6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsEnhancedMoreBtnScale");
    if (!r2) goto label_0x3bc71c;
    r3 = DYMsg(r2, @selector(doubleValue));
    goto label_0x3bc720;

label_0x3bc71c: ;
    return r2;

label_0x3bc720: ;
    return (DYVal)DYVal();
}

// [0x3bc730..0x3bc7a4] // Keys: DYInsEnhancedMoreBtnAlpha | Refs: NSUserDefaults
DYVal hook_or_fn_0x3bc730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsEnhancedMoreBtnAlpha");
    if (!r2) goto label_0x3bc790;
    r3 = DYMsg(r2, @selector(doubleValue));
    goto label_0x3bc794;

label_0x3bc790: ;
    return r2;

label_0x3bc794: ;
    return (DYVal)DYVal();
}

// [0x3bc7a4..0x3bc848] // Refs: NSData
DYVal hook_or_fn_0x3bc7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x3bc9ec(arg0, arg1, arg2, arg3);
    if (r1) goto label_0x3bc834;
    if ((g_data_0x88beca & 1)) goto label_0x3bc830;
    g_data_0x88beca = 1;
    r2 = hook_or_fn_0x3bd174(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r2);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x3bc82c;
    r5 = hook_or_fn_0x3bd1cc(r3, arg1, r2, arg3);
    g_data_0x88f340 = r5;

label_0x3bc830: ;
    return g_data_0x88f340;

label_0x3bc82c: ;
label_0x3bc834: ;
    return (DYVal)DYVal();
}

// [0x3bc848..0x3bc870]
DYVal hook_or_fn_0x3bc848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3bc9ec(arg0, arg1, arg2, arg3);
    return (r1 != 0);
}

// [0x3bc870..0x3bc8f8] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x3bc870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r4 = DYMsg(r3, @selector(imageWithActions:), &local_0x8);
    return r4;
}

// [0x3bc8f8..0x3bc9ec] // Refs: UIBezierPath, UIColor
DYVal hook_or_fn_0x3bc8f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2, v30;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = DYMsg(r1, @selector(setStroke));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r4 = DYMsg(r3, @selector(setFill));
    r5 = DYCallSDK(CGRectInset, r3, arg1, v30, arg3);
    r6 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), v30);
    r7 = DYMsg(r6, @selector(setLineWidth:), v30);
    r8 = DYMsg(r6, @selector(stroke));

label_0x3bc9a0: ;
    if (-1 == 2) goto label_0x3bc9dc;
    r9 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), v2);
    r10 = DYMsg(r9, @selector(fill));
    goto label_0x3bc9a0;
    return arg1;

label_0x3bc9dc: ;
    return (DYVal)DYVal();
}

// [0x3bc9ec..0x3bcad4] // Refs: NSData
DYVal hook_or_fn_0x3bc9ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x3bcad4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3bcac0;
    if ((g_data_0x88bec9 & 1)) goto label_0x3bcab4;
    g_data_0x88bec9 = 1;
    r3 = hook_or_fn_0x3bcb2c(r1, arg1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (r5) goto label_0x3bca8c;
    r6 = hook_or_fn_0x3bcc10(r5, arg1, r3, arg3);
    r7 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r6);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x3bcab0;
    r9 = hook_or_fn_0x3bcc68(r7, arg1, r6, arg3);
    g_data_0x88f348 = r9;

label_0x3bcab4: ;
    goto label_0x3bcac4;

label_0x3bcac0: ;
    return 0;

label_0x3bca8c: ;
label_0x3bcab0: ;
label_0x3bcac4: ;
    return (DYVal)DYVal();
}

// [0x3bcad4..0x3bcb2c] // Keys: DYInsEnhancedMore_PetSlug | Refs: NSUserDefaults
DYVal hook_or_fn_0x3bcad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsEnhancedMore_PetSlug");
    r3 = DYMsg(r2, @selector(length));
    return ((r3 == 0) ? DYVal(0 ) : DYVal(r2));
}

// [0x3bcb2c..0x3bcc10] // Refs: NSCharacterSet
DYVal hook_or_fn_0x3bcb2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3bcb98;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"/\\:?%*|\"<>");
    r3 = DYMsg(arg0, @selector(componentsSeparatedByCharactersInSet:), r2);
    r4 = DYMsg(r3, @selector(componentsJoinedByString:), @"_");
    goto label_0x3bcba0;

label_0x3bcb98: ;
    r5 = DYMsg(@"", @selector(length));
    if (!r5) goto label_0x3bcbec;
    r6 = hook_or_fn_0x3bd0ec(r5);
    r7 = DYMsg(@"", @selector(stringByAppendingString:), @".webp");
    r8 = DYMsg(r6, @selector(stringByAppendingPathComponent:), r7);
    goto label_0x3bcbfc;

label_0x3bcbec: ;
    r9 = hook_or_fn_0x3bcc10();
    return r9;

label_0x3bcba0: ;
label_0x3bcbfc: ;
    return (DYVal)DYVal();
}

// [0x3bcc10..0x3bcc68]
DYVal hook_or_fn_0x3bcc10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYinsEnhancedMorePet.webp");
    return r3;
}

// [0x3bcc68..0x3bcfd4] // Refs: NSMutableArray, UIGraphicsImageRendererFormat, UIImage, UIScreen
DYVal hook_or_fn_0x3bcc68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x0;
    DYVal v3, v4;
    double d8 = 0.0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3bcd54;
    r2 = DYCallSDK(CGImageSourceCreateWithData, arg0, 0, arg2, arg3);
    if (!r2) goto label_0x3bcd38;
    r3 = DYCallSDK(CGImageSourceCreateImageAtIndex, r2, 0, 0, arg3);
    r4 = DYCallSDK(CFRelease, r2, 0, 0, arg3);
    if (!r3) goto label_0x3bcd38;
    r5 = DYCallSDK(CGImageGetWidth, r3, 0, 0, arg3);
    r6 = DYCallSDK(CGImageGetHeight, r3, 0, 0, arg3);
    if (r5 < 0x100) goto label_0x3bcd00;
    if (r6 <= 0xff) goto label_0x3bcd00;
    if (d8 <= 16) goto label_0x3bcd78;

label_0x3bcd00: ;
    r7 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r8 = DYMsg(r7, @selector(scale));
    r9 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r3, 0, v4);
    r10 = DYCallSDK(CGImageRelease, r3, r3, 0);
    goto label_0x3bcd58;
    r11 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg0);
    goto label_0x3bcd58;

label_0x3bcd54: ;
    return 0;

label_0x3bcd78: ;
    r12 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r13 = DYMsg(r12, @selector(setOpaque:), 0);
    r14 = DYMsg(r12, @selector(setScale:), 0);
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 6);

label_0x3bce10: ;
    if (0 == 6) goto label_0x3bce44;
    r16 = (DYVal(&local_0x0[0x10]))(&local_0x0, 0, 0);
    if (!r16) goto label_0x3bce38;
    r17 = DYMsg(r15, @selector(addObject:), r16);
    goto label_0x3bce10;

label_0x3bce44: ;
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 4);

label_0x3bce5c: ;
    if (0 == 4) goto label_0x3bce94;
    r19 = (DYVal(&local_0x0[0x10]))(&local_0x0, 3, 0);
    if (!r19) goto label_0x3bce88;
    r20 = DYMsg(r18, @selector(addObject:), r19);
    goto label_0x3bce5c;

label_0x3bce94: ;
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 5);

label_0x3bceac: ;
    if (0 == 5) goto label_0x3bcee8;
    r22 = (DYVal(&local_0x0[0x10]))(&local_0x0, 4, 0);
    if (!r22) goto label_0x3bcedc;
    r23 = DYMsg(r21, @selector(addObject:), r22);
    goto label_0x3bceac;
    r24 = DYCallSDK(CGImageRelease, r3, 4, r22);
    r25 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r26 = DYMsg(r15, @selector(count));
    if (!r26) goto label_0x3bcf18;
    r27 = DYMsg(r25, @selector(addObjectsFromArray:), r15);
    r28 = DYMsg(r25, @selector(addObjectsFromArray:), r15);
    r29 = DYMsg(r18, @selector(count));
    if (!r29) goto label_0x3bcf28;
    r30 = DYMsg(r25, @selector(addObjectsFromArray:), r18);
    r31 = DYMsg(r15, @selector(count));
    if (!r31) goto label_0x3bcf38;
    r32 = DYMsg(r25, @selector(addObjectsFromArray:), r15);
    r33 = DYMsg(r21, @selector(count));
    if (!r33) goto label_0x3bcf48;
    r34 = DYMsg(r25, @selector(addObjectsFromArray:), r21);
    r35 = DYMsg(r25, @selector(count));
    if (!r35) goto label_0x3bcf70;
    r36 = DYMsg(r25, @selector(count));
    if (r36 != 1) goto label_0x3bcf88;
    r37 = DYMsg(r25, @selector(firstObject));
    goto label_0x3bcfb4;
    r38 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg0);
    goto label_0x3bcfb4;

label_0x3bcf88: ;
    r39 = DYMsg(r25, @selector(count));
    r40 = DYMsg(objc_getClass("UIImage"), @selector(animatedImageWithImages:duration:), r25, v3);
    goto label_0x3bcd58;

label_0x3bcd38: ;
label_0x3bcd58: ;
label_0x3bce38: ;
label_0x3bce88: ;
label_0x3bcedc: ;
label_0x3bcee8: ;
label_0x3bcf18: ;
label_0x3bcf28: ;
label_0x3bcf38: ;
label_0x3bcf48: ;
label_0x3bcf70: ;
label_0x3bcfb4: ;
    return (DYVal)DYVal();
}

// [0x3bcfd4..0x3bd0ac] // Refs: UIGraphicsImageRenderer
DYVal hook_or_fn_0x3bcfd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    if (((arg1 >> 63) & 1)) goto label_0x3bd09c;
    if (((arg2 >> 63) & 1)) goto label_0x3bd0a0;
    if (arg1 >= arg0[0x28]) goto label_0x3bd0a0;
    if (arg2 >= arg0[0x30]) goto label_0x3bd09c;
    r1 = DYCallSDK(CGImageCreateWithImageInRect, arg0[0x48], arg1, arg2, arg3);
    if (!r1) goto label_0x3bd09c;
    r2 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), arg0[0x20], arg3);
    r3 = DYMsg(r2, @selector(imageWithActions:), &local_0x8);
    r4 = DYCallSDK(CGImageRelease, r1, arg1, &local_0x8, arg3);
    goto label_0x3bd0a0;

label_0x3bd09c: ;

label_0x3bd0a0: ;
    return 0;
}

// [0x3bd0ac..0x3bd0ec] // Refs: UIImage
DYVal hook_or_fn_0x3bd0ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:), arg0[0x20]);
    r2 = DYMsg(r1, @selector(drawInRect:), arg0[0x20]);
    return r1;
}

// [0x3bd0ec..0x3bd174] // Refs: NSFileManager
DYVal hook_or_fn_0x3bd0ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYinsPets");
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(fileExistsAtPath:), r3);
    if ((r5 & 1)) goto label_0x3bd160;
    r6 = DYMsg(r4, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r3, 1, 0, 0);
    return r3;

label_0x3bd160: ;
    return (DYVal)DYVal();
}

// [0x3bd174..0x3bd1cc]
DYVal hook_or_fn_0x3bd174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYinsEnhancedMoreIcon.dat");
    return r3;
}

// [0x3bd1cc..0x3bd434] // Refs: NSMutableArray, UIImage, UIScreen
DYVal hook_or_fn_0x3bd1cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0, v3, v4;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3bd258;
    r2 = DYCallSDK(CGImageSourceCreateWithData, arg0, 0, arg2, arg3);
    if (!r2) goto label_0x3bd260;
    r3 = DYCallSDK(CGImageSourceGetCount, r2, 0, arg2, arg3);
    if (r3 > 1) goto label_0x3bd268;
    r4 = DYCallSDK(CGImageSourceCreateImageAtIndex, r2, 0, 0, arg3);
    r5 = DYCallSDK(CFRelease, r2, 0, 0, arg3);
    if (!r4) goto label_0x3bd3e0;
    r6 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r7 = DYMsg(r6, @selector(scale));
    r8 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r4, 0, v4);
    r9 = DYCallSDK(CGImageRelease, r4, 0, r4, 0);
    goto label_0x3bd418;

label_0x3bd258: ;
    goto label_0x3bd418;
    goto label_0x3bd3e4;

label_0x3bd268: ;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), v0);

label_0x3bd2cc: ;
    if (((v0 < 60) ? DYVal(v0 ) : DYVal(60)) == 0) goto label_0x3bd39c;
    r11 = DYCallSDK(CGImageSourceCreateImageAtIndex, 0, 0, 0);
    if (!r11) goto label_0x3bd394;
    r12 = DYCallSDK(CGImageSourceCopyPropertiesAtIndex, 0, 0, 0);
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyGIFDictionary));
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyGIFUnclampedDelayTime));
    if (r14) goto label_0x3bd330;
    r15 = DYMsg(r13, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyGIFDelayTime));
    if (!r15) goto label_0x3bd338;
    r16 = DYMsg(r15, @selector(doubleValue));

label_0x3bd338: ;
    r17 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r18 = DYMsg(r17, @selector(scale));
    r19 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r11, 0, v4);
    r20 = DYMsg(r10, @selector(addObject:), r19);
    r21 = DYCallSDK(CGImageRelease, r11, r19, 0);

label_0x3bd394: ;
    goto label_0x3bd2cc;
    r22 = DYCallSDK(CFRelease, 0);
    r23 = DYMsg(r10, @selector(count));
    if (!r23) goto label_0x3bd3fc;
    r24 = DYMsg(objc_getClass("UIImage"), @selector(animatedImageWithImages:duration:), r10, v3);
    goto label_0x3bd414;

label_0x3bd3e0: ;

label_0x3bd3e4: ;
    r25 = DYMsg(v0, @selector(imageWithData:), arg0);
    goto label_0x3bd418;

label_0x3bd3fc: ;
    r26 = DYMsg(v0, @selector(imageWithData:), arg0);
    return r26;

label_0x3bd260: ;
label_0x3bd330: ;
label_0x3bd39c: ;
label_0x3bd414: ;
label_0x3bd418: ;
    return (DYVal)DYVal();
}

// [0x3bd434..0x3bd474] // GlobalBlock struct @ 0x74a538 | Refs: UIImpactFeedbackGenerator
DYVal __global_block_invoke_0x3bd434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = hook_or_fn_0x3bd474(r1, (*DYVal(0x88f360)), 0, arg3);
    return (*DYVal(0x88f360));
}

// [0x3bd474..0x3bd480]
DYVal hook_or_fn_0x3bd474(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3bd480(arg0, arg1, 0, 0);
}

// [0x3bd480..0x3bd57c] // Refs: DAIVideoExtractor, DIInsEnhancedMoreMenuOverlay
DYVal hook_or_fn_0x3bd480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v3, v5, v6;
    r1 = DYMsg(arg0, @selector(window));
    if (r1) goto label_0x3bd4cc;
    r2 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r2) goto label_0x3bd568;

label_0x3bd4cc: ;
    if (!(*DYVal(0x88f398))) goto label_0x3bd4fc;
    r3 = DYMsg((*DYVal(0x88f398)), @selector(dismissAnimated));
    (*DYVal(0x88f398)) = /* weak */ 0;

label_0x3bd4fc: ;
    if (!arg0) goto label_0x3bd514;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYMsg(arg0, @selector(convertRect:toView:), v0, v3);
    goto label_0x3bd518;

label_0x3bd518: ;
    r6 = DYMsg(v0, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("DIInsEnhancedMoreMenuOverlay"), @selector(alloc)), @selector(initWithFrame:anchorRect:interactionVC:explicitAweme:liveMode:), arg1, arg2, arg3, v5, v6);
    (*DYVal(0x88f398)) = /* weak */ r7;
    r8 = DYMsg(r7, @selector(presentInWindow:), v0);
    return arg0;

label_0x3bd514: ;
label_0x3bd568: ;
    return (DYVal)DYVal();
}

// [0x3bd57c..0x3bd74c]
DYVal hook_or_fn_0x3bd57c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x3bd5b8;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3bd5b8;
    r3 = hook_or_fn_0x3bd74c(arg0, v30, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3bd5cc;

label_0x3bd5b8: ;
    return 0;
    if (!(*DYVal(0x88f380))) goto label_0x3bd648;
    r4 = DYMsg((*DYVal(0x88f380)), @selector(isViewLoaded));
    if (!r4) goto label_0x3bd640;
    r5 = DYMsg((*DYVal(0x88f380)), @selector(view));
    r6 = DYMsg(r5, @selector(window));
    if (r6 != arg0) goto label_0x3bd634;
    r7 = DYMsg((*DYVal(0x88f380)), @selector(view));
    r8 = DYMsg(r7, @selector(isHidden));
    if (!(r8 & 1)) goto label_0x3bd684;

label_0x3bd648: ;
    r9 = DYMsg(arg0, @selector(rootViewController));
    r10 = hook_or_fn_0x3be7c0(r9, arg0);
    if (!(r10 & 1)) goto label_0x3bd670;

label_0x3bd668: ;
    goto label_0x3bd5bc;

label_0x3bd670: ;
    r11 = hook_or_fn_0x3bea34(arg0, arg0, 0);
    goto label_0x3bd5bc;
    r12 = DYMsg((*DYVal(0x88f380)), @selector(view));
    r13 = DYMsg(r12, @selector(alpha));
    if (d8 <= d9) goto label_0x3bd648;
    r14 = DYMsg((*DYVal(0x88f380)), @selector(view));
    r15 = DYMsg((*DYVal(0x88f380)), @selector(view));
    r16 = DYMsg(r15, @selector(bounds));
    r17 = DYMsg(r14, @selector(convertRect:toView:), arg0, v3);
    r18 = DYCallSDK(CGRectGetWidth, (*DYVal(0x88f380)), arg0, arg0);
    if (d0 <= 120) goto label_0x3bd648;
    r19 = DYCallSDK(CGRectGetHeight, r18, arg0, arg0);
    if (d0 <= 200) goto label_0x3bd648;
    r20 = DYMsg(arg0, @selector(bounds));
    r21 = DYCallSDK(CGRectIntersectsRect, r20, arg0, arg0);
    if (!(r21 & 1)) goto label_0x3bd648;
    goto label_0x3bd668;

label_0x3bd5bc: ;
label_0x3bd5cc: ;
label_0x3bd634: ;
label_0x3bd640: ;
label_0x3bd684: ;
    return (DYVal)DYVal();
}

// [0x3bd74c..0x3bd834]
DYVal hook_or_fn_0x3bd74c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x3bd7b4;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x3bd7b4;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3bd7b4;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, v30, arg2, arg3);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"DIInsHomeFeedContainerView");
    if (!(r5 & 1)) goto label_0x3bd7d0;
    goto label_0x3bd7b8;

label_0x3bd7b4: ;
    if (stack_chk_guard != v8) goto label_0x3bd830;
    return 0;
    r6 = DYMsg(arg0, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x3bd828;

label_0x3bd7f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3bd800;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x3bd74c((*DYVal(v8))[0]);
    if ((r9 & 1)) goto label_0x3bd824;
    if ((0 + 1) < r7) goto label_0x3bd7f4;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x3bd7f0;
    goto label_0x3bd828;

label_0x3bd824: ;
    goto label_0x3bd7b8;

label_0x3bd830: ;

label_0x3bd7b8: ;
label_0x3bd7d0: ;
label_0x3bd7f4: ;
label_0x3bd800: ;
label_0x3bd828: ;
    return (DYVal)DYVal();
}

// [0x3bd834..0x3bda64] // Refs: UINavigationController, UITabBarController
DYVal hook_or_fn_0x3bd834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    double d8 = 0.0;
    if (!arg0) goto label_0x3bda10;
    r1 = DYMsg(arg0, @selector(presentedViewController));
    if (!r1) goto label_0x3bd88c;
    r2 = DYMsg(arg0, @selector(presentedViewController));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if (!(r3 & 1)) goto label_0x3bd8d8;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg2, arg2, v30);
    if (!(r4 & 1)) goto label_0x3bd8b8;
    r5 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r5) goto label_0x3bda10;
    r6 = DYMsg(arg0, @selector(view));
    r7 = hook_or_fn_0x3be1b0(r6, arg1, arg2, v30);
    goto label_0x3bd914;
    r8 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8, arg2, v30);
    if (!(r9 & 1)) goto label_0x3bd8ec;
    r10 = DYMsg(arg0, @selector(selectedViewController));
    goto label_0x3bd908;

label_0x3bd8d8: ;
    r11 = DYMsg(arg0, @selector(presentedViewController));
    goto label_0x3bd908;
    r12 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12);
    if (!(r13 & 1)) goto label_0x3bd91c;
    r14 = DYMsg(arg0, @selector(topViewController));

label_0x3bd908: ;
    r15 = hook_or_fn_0x3bd834(arg1, arg2);
    goto label_0x3bda14;
    r16 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r16) goto label_0x3bd954;
    r17 = DYMsg(arg0, @selector(view));
    r18 = DYMsg(r17, @selector(window));
    if (r18 == arg1) goto label_0x3bd9f4;
    r19 = DYMsg(arg0, @selector(childViewControllers));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r20) goto label_0x3bda0c;

label_0x3bd974: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3bd984;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = DYMsg((*DYVal(v8))[0], @selector(isViewLoaded));
    if (!r22) goto label_0x3bd9d0;
    r23 = DYMsg((*DYVal(v8))[0], @selector(view));
    r24 = DYMsg(r23, @selector(window));
    if (r24 != arg1) goto label_0x3bd9d0;
    r25 = hook_or_fn_0x3bd834((*DYVal(v8))[0], arg1, r15);
    if ((r25 & 1)) goto label_0x3bd9e8;
    if ((0 + 1) < r20) goto label_0x3bd978;
    r26 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r26) goto label_0x3bd974;
    goto label_0x3bda0c;
    goto label_0x3bda14;

label_0x3bd9f4: ;
    r27 = DYMsg(arg0, @selector(view));
    r28 = DYMsg(r27, @selector(isHidden));
    if (!r28) goto label_0x3bda30;

label_0x3bda10: ;
    if (stack_chk_guard != v8) goto label_0x3bda60;
    return 0;

label_0x3bda30: ;
    r29 = DYMsg(arg0, @selector(view));
    r30 = DYMsg(r29, @selector(alpha));
    if (d8 > 0.05) goto label_0x3bd954;
    goto label_0x3bda10;

label_0x3bda60: ;

label_0x3bd88c: ;
label_0x3bd8b8: ;
label_0x3bd8ec: ;
label_0x3bd914: ;
label_0x3bd91c: ;
label_0x3bd954: ;
label_0x3bd978: ;
label_0x3bd984: ;
label_0x3bd9d0: ;
label_0x3bd9e8: ;
label_0x3bda0c: ;
label_0x3bda14: ;
    return (DYVal)DYVal();
}

// [0x3bda64..0x3bdc94] // Refs: UINavigationController, UITabBarController
DYVal hook_or_fn_0x3bda64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    double d8 = 0.0;
    if (!arg0) goto label_0x3bdc40;
    r1 = DYMsg(arg0, @selector(presentedViewController));
    if (!r1) goto label_0x3bdabc;
    r2 = DYMsg(arg0, @selector(presentedViewController));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if (!(r3 & 1)) goto label_0x3bdb08;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg2, arg2, v30);
    if (!(r4 & 1)) goto label_0x3bdae8;
    r5 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r5) goto label_0x3bdc40;
    r6 = DYMsg(arg0, @selector(view));
    r7 = hook_or_fn_0x3be1b0(r6, arg1, arg2, v30);
    goto label_0x3bdb44;
    r8 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8, arg2, v30);
    if (!(r9 & 1)) goto label_0x3bdb1c;
    r10 = DYMsg(arg0, @selector(selectedViewController));
    goto label_0x3bdb38;

label_0x3bdb08: ;
    r11 = DYMsg(arg0, @selector(presentedViewController));
    goto label_0x3bdb38;
    r12 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12);
    if (!(r13 & 1)) goto label_0x3bdb4c;
    r14 = DYMsg(arg0, @selector(topViewController));

label_0x3bdb38: ;
    r15 = hook_or_fn_0x3bda64(arg1, arg2);
    goto label_0x3bdc44;
    r16 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r16) goto label_0x3bdb84;
    r17 = DYMsg(arg0, @selector(view));
    r18 = DYMsg(r17, @selector(window));
    if (r18 == arg1) goto label_0x3bdc24;
    r19 = DYMsg(arg0, @selector(childViewControllers));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r20) goto label_0x3bdc3c;

label_0x3bdba4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3bdbb4;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = DYMsg((*DYVal(v8))[0], @selector(isViewLoaded));
    if (!r22) goto label_0x3bdc00;
    r23 = DYMsg((*DYVal(v8))[0], @selector(view));
    r24 = DYMsg(r23, @selector(window));
    if (r24 != arg1) goto label_0x3bdc00;
    r25 = hook_or_fn_0x3bda64((*DYVal(v8))[0], arg1, r15);
    if ((r25 & 1)) goto label_0x3bdc18;
    if ((0 + 1) < r20) goto label_0x3bdba8;
    r26 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r26) goto label_0x3bdba4;
    goto label_0x3bdc3c;
    goto label_0x3bdc44;

label_0x3bdc24: ;
    r27 = DYMsg(arg0, @selector(view));
    r28 = DYMsg(r27, @selector(isHidden));
    if (!r28) goto label_0x3bdc60;

label_0x3bdc40: ;
    if (stack_chk_guard != v8) goto label_0x3bdc90;
    return 0;

label_0x3bdc60: ;
    r29 = DYMsg(arg0, @selector(view));
    r30 = DYMsg(r29, @selector(alpha));
    if (d8 > 0.05) goto label_0x3bdb84;
    goto label_0x3bdc40;

label_0x3bdc90: ;

label_0x3bdabc: ;
label_0x3bdae8: ;
label_0x3bdb1c: ;
label_0x3bdb44: ;
label_0x3bdb4c: ;
label_0x3bdb84: ;
label_0x3bdba8: ;
label_0x3bdbb4: ;
label_0x3bdc00: ;
label_0x3bdc18: ;
label_0x3bdc3c: ;
label_0x3bdc44: ;
    return (DYVal)DYVal();
}

// [0x3bdc94..0x3bdcf8] // Refs: DAIVideoExtractor
DYVal hook_or_fn_0x3bdc94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (arg0[0x20] != g_data_0x88f650) goto label_0x3bdcb8;
    return arg0;

label_0x3bdcb8: ;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r1) goto label_0x3bdce4;
    r2 = hook_or_fn_0x3bd57c(r1);
    if ((r2 & 1)) goto label_0x3bdcec;

label_0x3bdce4: ;
    r3 = hook_or_fn_0x3bb44c(0);

label_0x3bdcec: ;
    return r1;
}

// [0x3bdcf8..0x3bdd3c] // Keys: DYInsEnhancedMoreEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x3bdcf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3bdd34;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsEnhancedMoreEnabled");

label_0x3bdd34: ;
    return v0;
}

// [0x3bdd3c..0x3bdd78] // Keys: DYInsEnhancedMoreStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x3bdd3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsEnhancedMoreStyle");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x3bdd78..0x3bde68] // Refs: UIBlurEffect, UIGlassEffect, UITraitCollection
DYVal hook_or_fn_0x3bdd78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    if (arg0 != 2) goto label_0x3bdd98;
    goto label_0x3bde5c;

label_0x3bdd98: ;
    r1 = hook_or_fn_0x038560(26, 0, 0);
    if (!r1) goto label_0x3bde10;
    r2 = hook_or_fn_0x02b0e4(r1, 26, 0, 0);
    if (!r2) goto label_0x3bde10;
    r3 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), (v0 == 1));
    r4 = DYMsg(objc_getClass("UITraitCollection"), @selector(currentTraitCollection));
    r5 = DYMsg(r4, @selector(userInterfaceStyle));
    if (v0 != 1) goto label_0x3bde3c;
    r6 = hook_or_fn_0x02c874(((r5 == 0) ? DYVal(2 ) : DYVal(r5)), 26, (v0 == 1), 0);
    goto label_0x3bde40;

label_0x3bde10: ;
    r7 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((v0 == 1) ? DYVal(16 ) : DYVal(10)));
    goto label_0x3bde5c;

label_0x3bde3c: ;
    r8 = DYMsg(r7, @selector(setTintColor:), 0);
    if (v0 != 1) goto label_0x3bde54;
    r9 = DYMsg(r7, @selector(setInteractive:), 1);

label_0x3bde5c: ;
    return r7;

label_0x3bde40: ;
label_0x3bde54: ;
    return (DYVal)DYVal();
}

// [0x3bde68..0x3bdf54] // Refs: AWEPlayInteractionViewController, DAIVideoExtractor, UIImpactFeedbackGenerator
DYVal hook_or_fn_0x3bde68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r3) goto label_0x3bdeb4;
    goto label_0x3bdec8;
    r4 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r4) goto label_0x3bdeec;
    r5 = hook_or_fn_0x3bd57c(r4, arg1, 0, arg3);
    if (!(r5 & 1)) goto label_0x3bdef8;
    goto label_0x3bdf2c;

label_0x3bdeec: ;
    goto label_0x3bdf2c;

label_0x3bdef8: ;
    r6 = DYMsg(r4, @selector(rootViewController));
    r7 = hook_or_fn_0x3bdf54(r6, r4, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"));
    r8 = hook_or_fn_0x3bd480(*(arg0 + 0x20), r7, 0, 0);
    return r4;

label_0x3bdeb4: ;
label_0x3bdec8: ;
label_0x3bdf2c: ;
    return (DYVal)DYVal();
}

// [0x3bdf54..0x3be1b0] // Refs: UINavigationController, UITabBarController
DYVal hook_or_fn_0x3bdf54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    double d8 = 0.0;
    if (!arg0) goto label_0x3be058;
    if (!arg2) goto label_0x3be058;
    r1 = DYMsg(arg0, @selector(presentedViewController));
    if (!r1) goto label_0x3bdfb4;
    r2 = DYMsg(arg0, @selector(presentedViewController));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if (!(r3 & 1)) goto label_0x3be010;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg2, arg2, v30);
    if (!(r4 & 1)) goto label_0x3bdff0;
    r5 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r5) goto label_0x3bdff0;
    r6 = DYMsg(arg0, @selector(view));
    r7 = hook_or_fn_0x3be1b0(r6, arg1, arg2, v30);
    if (!r7) goto label_0x3bdff0;
    goto label_0x3be058;
    r8 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8, arg2, v30);
    if (!(r9 & 1)) goto label_0x3be024;
    r10 = DYMsg(arg0, @selector(selectedViewController));
    goto label_0x3be040;

label_0x3be010: ;
    r11 = DYMsg(arg0, @selector(presentedViewController));
    goto label_0x3be040;
    r12 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12);
    if (!(r13 & 1)) goto label_0x3be074;
    r14 = DYMsg(arg0, @selector(topViewController));

label_0x3be040: ;
    r15 = hook_or_fn_0x3bdf54(arg1, arg2);
    if (stack_chk_guard != v8) goto label_0x3be1ac;
    return r15;
    r16 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r16) goto label_0x3be0ac;
    r17 = DYMsg(arg0, @selector(view));
    r18 = DYMsg(r17, @selector(window));
    if (r18 == arg1) goto label_0x3be148;
    r19 = DYMsg(arg0, @selector(childViewControllers));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r20) goto label_0x3be168;

label_0x3be0cc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3be0dc;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = DYMsg((*DYVal(v8))[0], @selector(isViewLoaded));
    if (!r22) goto label_0x3be130;
    r23 = DYMsg((*DYVal(v8))[0], @selector(view));
    r24 = DYMsg(r23, @selector(window));
    if (r24 != arg1) goto label_0x3be130;
    r25 = hook_or_fn_0x3bdf54((*DYVal(v8))[0], arg1, arg2);
    if (r25) goto label_0x3be054;
    if ((0 + 1) < r20) goto label_0x3be0d0;
    r26 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r26) goto label_0x3be0cc;
    goto label_0x3be168;

label_0x3be148: ;
    r27 = DYMsg(arg0, @selector(view));
    r28 = DYMsg(r27, @selector(isHidden));
    if (!(r28 & 1)) goto label_0x3be174;

label_0x3be16c: ;
    goto label_0x3be058;

label_0x3be174: ;
    r29 = DYMsg(arg0, @selector(view));
    r30 = DYMsg(r29, @selector(alpha));
    if (d8 > 0.05) goto label_0x3be0ac;
    goto label_0x3be16c;

label_0x3be1ac: ;

label_0x3bdfb4: ;
label_0x3bdff0: ;
label_0x3be024: ;
label_0x3be054: ;
label_0x3be058: ;
label_0x3be074: ;
label_0x3be0ac: ;
label_0x3be0d0: ;
label_0x3be0dc: ;
label_0x3be130: ;
label_0x3be168: ;
    return (DYVal)DYVal();
}

// [0x3be1b0..0x3be2a4]
DYVal hook_or_fn_0x3be1b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v3;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x3be28c;
    r1 = DYMsg(arg0, @selector(window));
    if (r1 != arg1) goto label_0x3be28c;
    if (!arg0) goto label_0x3be238;

label_0x3be200: ;
    if (arg0 == arg1) goto label_0x3be238;
    r2 = DYMsg(arg0, @selector(isHidden));
    if ((r2 & 1)) goto label_0x3be288;
    r3 = DYMsg(arg0, @selector(alpha));
    if (d0 <= d8) goto label_0x3be288;
    r4 = DYMsg(arg0, @selector(superview));
    if (r4) goto label_0x3be200;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);
    r7 = DYCallSDK(CGRectGetWidth, r6, arg1);
    if (d0 > 60) goto label_0x3be28c;
    r8 = DYCallSDK(CGRectGetHeight, r7, arg1);
    if (d0 > 120) goto label_0x3be28c;
    r9 = DYCallSDK(CGRectGetMidX, r8, arg1);
    r10 = DYCallSDK(CGRectGetMidY, r9, arg1);
    r11 = DYMsg(arg1, @selector(bounds));
    r12 = DYCallSDK(CGRectContainsPoint, r11, arg1);
    goto label_0x3be290;

label_0x3be28c: ;
    return 0;

label_0x3be238: ;
label_0x3be288: ;
label_0x3be290: ;
    return (DYVal)DYVal();
}

// [0x3be708..0x3be7c0] // Keys: DYInsEnhancedMore_FloatPosX, DYInsEnhancedMore_FloatPosY | Refs: NSUserDefaults
DYVal hook_or_fn_0x3be708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsEnhancedMore_FloatPosX", arg3);
    r3 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsEnhancedMore_FloatPosY", arg3);
    r4 = DYMsg(g_data_0x88f3a0, @selector(allObjects));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x3be7a0;

label_0x3be774: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3be784;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(refreshOffsetLayout));
    if ((0 + 1) < r5) goto label_0x3be778;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x3be774;
    r9 = hook_or_fn_0x3bb500(r4, &local_0x0, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3be7bc;
    return r1;

label_0x3be7bc: ;

label_0x3be778: ;
label_0x3be784: ;
label_0x3be7a0: ;
    return (DYVal)DYVal();
}

// [0x3be7c0..0x3bea34] // Refs: UINavigationController, UITabBarController
DYVal hook_or_fn_0x3be7c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v30, v8;
    double d8 = 0.0;
    if (!arg0) goto label_0x3be860;
    r1 = DYMsg(arg0, @selector(presentedViewController));
    if (!r1) goto label_0x3be840;
    r2 = DYMsg(arg0, @selector(presentedViewController));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x3be840;
    r4 = DYMsg(arg0, @selector(presentedViewController));
    r5 = hook_or_fn_0x3be7c0(r4, arg1, v30, arg3);
    if (!(r5 & 1)) goto label_0x3be840;
    goto label_0x3be97c;
    r6 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6, v30, arg3);
    if (!(r7 & 1)) goto label_0x3be868;
    r8 = DYMsg(arg0, @selector(selectedViewController));
    goto label_0x3be884;

label_0x3be860: ;
    goto label_0x3be97c;
    r9 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9);
    if (!(r10 & 1)) goto label_0x3be894;
    r11 = DYMsg(arg0, @selector(topViewController));
    r12 = hook_or_fn_0x3be7c0(r11, arg1);
    goto label_0x3be978;
    r13 = DYMsg(arg0, @selector(class));
    r14 = DYCallSDK(NSStringFromClass, r13, arg1);
    r15 = DYMsg(r14, @selector(containsString:), @"IESLiveAudienceViewController");
    if ((r15 & 1)) goto label_0x3be8c8;
    r16 = DYMsg(r14, @selector(containsString:), @"AWELiveAudienceViewController");
    if (!r16) goto label_0x3be91c;
    r17 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r17) goto label_0x3be91c;
    r18 = DYMsg(arg0, @selector(view));
    r19 = DYMsg(r18, @selector(window));
    if (r19 != arg1) goto label_0x3be914;
    r20 = DYMsg(arg0, @selector(view));
    r21 = DYMsg(r20, @selector(isHidden));
    if (!(r21 & 1)) goto label_0x3be9a8;
    r22 = DYMsg(arg0, @selector(childViewControllers));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r23) goto label_0x3be974;

label_0x3be93c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3be94c;
    r24 = DYCallSDK(objc_enumerationMutation, r22);
    r25 = hook_or_fn_0x3be7c0((*DYVal(v8))[0], arg1);
    if ((r25 & 1)) goto label_0x3be970;
    if ((0 + 1) < r23) goto label_0x3be940;
    r26 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r26) goto label_0x3be93c;
    goto label_0x3be974;

label_0x3be970: ;
    if (stack_chk_guard != v8) goto label_0x3bea30;
    return 1;

label_0x3be9a8: ;
    r27 = DYMsg(arg0, @selector(view));
    r28 = DYMsg(r27, @selector(alpha));
    if (d8 <= 0.05) goto label_0x3be91c;
    r29 = DYMsg(arg0, @selector(view));
    r30 = DYMsg(arg0, @selector(view));
    r31 = DYMsg(r30, @selector(bounds));
    r32 = DYMsg(r29, @selector(convertRect:toView:), arg1, v3);
    r33 = DYCallSDK(CGRectGetWidth, r29, arg1);
    if (0.05 <= 120) goto label_0x3be91c;
    r34 = DYCallSDK(CGRectGetHeight, r33, arg1);
    if (0.05 <= 200) goto label_0x3be91c;
    goto label_0x3be978;

label_0x3bea30: ;

label_0x3be840: ;
label_0x3be868: ;
label_0x3be884: ;
label_0x3be894: ;
label_0x3be8c8: ;
label_0x3be914: ;
label_0x3be91c: ;
label_0x3be940: ;
label_0x3be94c: ;
label_0x3be974: ;
label_0x3be978: ;
label_0x3be97c: ;
    return (DYVal)DYVal();
}

// [0x3bea34..0x3beb88]
DYVal hook_or_fn_0x3bea34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x3beb5c;
    if (arg2 > 14) goto label_0x3beb5c;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x3beaf0;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3beaf0;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, arg2, v30);
    r5 = DYMsg(r4, @selector(containsString:), @"HTSLive4LayerContainerView");
    if ((r5 & 1)) goto label_0x3beab4;
    r6 = DYMsg(r4, @selector(containsString:), @"IESLiveAudience");
    if (!r6) goto label_0x3beaf8;
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v30);
    r9 = DYCallSDK(CGRectGetWidth, r8, arg1, arg1, v30);
    if (d0 <= 120) goto label_0x3beaf8;
    r10 = DYCallSDK(CGRectGetHeight, r9, arg1, arg1, v30);
    if (d0 <= 200) goto label_0x3beaf8;
    r11 = DYMsg(arg1, @selector(bounds));
    r12 = DYCallSDK(CGRectIntersectsRect, r11, arg1, arg1, v30);
    if (!(r12 & 1)) goto label_0x3beaf8;
    goto label_0x3beb58;

label_0x3beaf0: ;
    goto label_0x3beb5c;
    r13 = DYMsg(arg0, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x3beb54;

label_0x3beb18: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3beb28;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = hook_or_fn_0x3bea34((*DYVal(v8))[0], arg1, (arg2 + 1));
    if ((r16 & 1)) goto label_0x3beb50;
    if ((0 + 1) < r14) goto label_0x3beb1c;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x3beb18;
    goto label_0x3beb54;

label_0x3beb50: ;
    if (stack_chk_guard != v8) goto label_0x3beb84;
    return 1;

label_0x3beb84: ;

label_0x3beab4: ;
label_0x3beaf8: ;
label_0x3beb1c: ;
label_0x3beb28: ;
label_0x3beb54: ;
label_0x3beb58: ;
label_0x3beb5c: ;
    return (DYVal)DYVal();
}

// [0x3beb88..0x3bec78]
DYVal hook_or_fn_0x3beb88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(g_data_0x88f378, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x3bec58;

label_0x3bebcc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3bebdc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88becb);
    r5 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88becc);
    if (!r4) goto label_0x3bec18;
    r6 = DYMsg(r4, @selector(boolValue));
    r7 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), r6);

label_0x3bec18: ;
    if (!r5) goto label_0x3bec2c;
    r8 = DYMsg(r5, @selector(floatValue));
    r9 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), d0);

label_0x3bec2c: ;
    r10 = DYCallSDK(objc_setAssociatedObject, (*DYVal(v8))[0], 0x88becb, 0, 1);
    r11 = DYCallSDK(objc_setAssociatedObject, (*DYVal(v8))[0], 0x88becc, 0, 1);
    if ((0 + 1) < r2) goto label_0x3bebd0;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x3bebcc;
    r13 = DYMsg(g_data_0x88f378, @selector(removeAllObjects));
    if (stack_chk_guard != v8) goto label_0x3bec74;
    return r13;

label_0x3bec74: ;

label_0x3bebd0: ;
label_0x3bebdc: ;
label_0x3bec58: ;
    return (DYVal)DYVal();
}

// [0x3bec78..0x3bf8bc] // Keys: DYInsLiveCleanLotteryRow, DYInsLiveCleanTopProfile | Refs: DAIVideoExtractor, NSHashTable, NSMutableArray, NSNumber
DYVal hook_or_fn_0x3bec78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157;
    DYVal local_0x160, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d14 = 0.0, d2 = 0.0, d8 = 0.0;
    if (g_data_0x88bec8 != 1) goto label_0x3bf8a4;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r1) goto label_0x3bf8a0;
    r2 = DYMsg((*DYVal(0x88f380)), @selector(view));
    r3 = DYMsg(r2, @selector(window));
    if (r3 == r1) goto label_0x3becec;
    goto label_0x3bed04;
    r4 = DYMsg((*DYVal(0x88f380)), @selector(view));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r4);
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x3bf898;
    r7 = DYMsg(r5, @selector(lastObject));
    r8 = DYMsg(r5, @selector(removeLastObject));
    r9 = hook_or_fn_0x3bf904(r7, arg1, r4, arg3);
    if ((r9 & 1)) goto label_0x3befb0;
    if (!r7) goto label_0x3bef48;
    r10 = hook_or_fn_0x3bf904(r7, arg1, r4, arg3);
    if ((r10 & 1)) goto label_0x3bef48;
    r11 = DYMsg(r7, @selector(class));
    r12 = DYCallSDK(NSStringFromClass, r11, arg1, r4, arg3);
    r13 = DYMsg(r12, @selector(containsString:), @"Live");
    if ((r13 & 1)) goto label_0x3bee50;
    r14 = DYMsg(r12, @selector(containsString:), @"Rank");
    if ((r14 & 1)) goto label_0x3bee50;
    r15 = DYMsg(r12, @selector(containsString:), @"Lottery");
    if ((r15 & 1)) goto label_0x3bee50;
    r16 = DYMsg(r12, @selector(containsString:), @"Gift");
    if ((r16 & 1)) goto label_0x3bee50;
    r17 = DYMsg(r12, @selector(containsString:), @"Danmaku");
    if ((r17 & 1)) goto label_0x3bee50;
    r18 = DYMsg(r12, @selector(containsString:), @"Comment");
    if ((r18 & 1)) goto label_0x3bee50;
    r19 = DYMsg(r12, @selector(containsString:), @"Toolbar");
    if ((r19 & 1)) goto label_0x3bee50;
    r20 = DYMsg(r12, @selector(containsString:), @"PublicScreen");
    if (!r20) goto label_0x3bef44;
    r21 = DYMsg(r12, @selector(containsString:), @"4LayerContainer");
    if ((r21 & 1)) goto label_0x3bef44;
    r22 = DYMsg(r12, @selector(containsString:), @"RootView");
    if ((r22 & 1)) goto label_0x3bef44;
    r23 = DYMsg(r12, @selector(containsString:), @"PopupContainer");
    if ((r23 & 1)) goto label_0x3bef44;
    r24 = DYMsg(r12, @selector(containsString:), @"ContentView");
    if ((r24 & 1)) goto label_0x3bef44;
    r25 = DYMsg(r12, @selector(containsString:), @"StageView");
    if ((r25 & 1)) goto label_0x3bef44;
    r26 = DYMsg(r12, @selector(isEqualToString:), @"HTSLiveView");
    if ((r26 & 1)) goto label_0x3bef44;
    r27 = DYMsg(r7, @selector(bounds));
    r28 = DYMsg(r7, @selector(convertRect:toView:), r1, arg3);
    r29 = DYMsg(r1, @selector(bounds));
    r30 = DYCallSDK(CGRectGetHeight, r29, arg1, r1, arg3);
    r31 = DYMsg(r1, @selector(bounds));
    r32 = DYCallSDK(CGRectGetWidth, r31, arg1, r1, arg3);
    r33 = DYCallSDK(CGRectGetWidth, r32, arg1, r1, arg3);
    if (165 <= 1) goto label_0x3bef44;
    r34 = DYCallSDK(CGRectGetHeight, r33, arg1, r1, arg3);
    if (165 <= 1) goto label_0x3bef44;
    r35 = DYCallSDK(CGRectGetWidth, r34, arg1, r1, arg3);
    if (165 <= (d10 * 1)) goto label_0x3befb8;
    r36 = DYCallSDK(CGRectGetHeight, r35, arg1, r1, arg3);
    if (165 <= (d2 * (d10 * 1))) goto label_0x3befb8;
    r37 = DYMsg(r7, @selector(subviews));
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (!r38) goto label_0x3befac;

label_0x3bef78: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x3bef88;
    r39 = DYCallSDK(objc_enumerationMutation, r37);

label_0x3bef88: ;
    r40 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r38) goto label_0x3bef7c;
    r41 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (r41) goto label_0x3bef78;
    goto label_0x3bed8c;

label_0x3befb8: ;
    r42 = DYMsg(r37, @selector(containsString:), @"RoomProfile");
    if ((r42 & 1)) goto label_0x3bf058;
    r43 = DYMsg(r37, @selector(containsString:), @"ThreeUserSeqlist");
    if ((r43 & 1)) goto label_0x3bf058;
    r44 = DYMsg(r37, @selector(containsString:), @"AudienceListEnter");
    if ((r44 & 1)) goto label_0x3bf058;
    r45 = DYMsg(r37, @selector(containsString:), @"AudienceAvatar");
    if ((r45 & 1)) goto label_0x3bf058;
    r46 = DYMsg(r37, @selector(containsString:), @"AnchorInfo");
    if ((r46 & 1)) goto label_0x3bf058;
    r47 = DYMsg(r37, @selector(containsString:), @"RoomHeader");
    if ((r47 & 1)) goto label_0x3bf058;
    r48 = DYMsg(r37, @selector(containsString:), @"CloseButton");
    if ((r48 & 1)) goto label_0x3bf058;
    r49 = DYMsg(r37, @selector(containsString:), @"FollowBtn");
    if (!(r49 & 1)) goto label_0x3bf138;

label_0x3bf058: ;
    r50 = hook_or_fn_0x3bfa2c(@"DYInsLiveCleanTopProfile");
    if (!r50) goto label_0x3bef50;
    if (g_data_0x88f378) goto label_0x3bf0ac;
    r51 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f378 = r51;
    r52 = DYMsg(g_data_0x88f378, @selector(containsObject:), r7);
    if ((r52 & 1)) goto label_0x3bf120;
    r53 = DYMsg(r7, @selector(isHidden));
    r54 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r53);
    r55 = DYCallSDK(objc_setAssociatedObject, r7, 0x88becb, r54, 1);
    r56 = DYMsg(r7, @selector(alpha));
    r57 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r58 = DYCallSDK(objc_setAssociatedObject, r7, 0x88becc, r57, 1);
    r59 = DYMsg(g_data_0x88f378, @selector(addObject:), r7);

label_0x3bf120: ;
    r60 = DYMsg(r7, @selector(setHidden:), 1);
    r61 = DYMsg(r7, @selector(setAlpha:), 0.0);
    goto label_0x3befac;

label_0x3bf138: ;
    r62 = DYMsg(r7, @selector(isEqualToString:), @"IESLiveButton");
    if ((r62 & 1)) goto label_0x3bf154;
    r63 = DYMsg(r7, @selector(containsString:), @"IESLiveGradientView");
    if (!r63) goto label_0x3bf17c;
    r64 = DYCallSDK(CGRectGetMinY, r63, @"IESLiveGradientView");
    if (d0 <= d1) goto label_0x3bf17c;
    r65 = DYCallSDK(CGRectGetHeight, r64, @"IESLiveGradientView");
    if (d0 > d1) goto label_0x3bf058;

label_0x3bf17c: ;
    r66 = DYMsg(r7, @selector(containsString:), @"RankListEntrance");
    if ((r66 & 1)) goto label_0x3bf208;
    r67 = DYMsg(r7, @selector(containsString:), @"DynamicRankList");
    if ((r67 & 1)) goto label_0x3bf208;
    r68 = DYMsg(r7, @selector(containsString:), @"FeedDrawerEntrance");
    if ((r68 & 1)) goto label_0x3bf208;
    r69 = DYMsg(r7, @selector(containsString:), @"HourRank");
    if ((r69 & 1)) goto label_0x3bf208;
    r70 = DYMsg(r7, @selector(containsString:), @"HotRank");
    if ((r70 & 1)) goto label_0x3bf208;
    r71 = DYMsg(r7, @selector(containsString:), @"RankEntrance");
    if ((r71 & 1)) goto label_0x3bf208;
    r72 = DYMsg(r7, @selector(containsString:), @"LiveRank");
    if (!(r72 & 1)) goto label_0x3bf214;

label_0x3bf208: ;
    goto label_0x3bf060;

label_0x3bf214: ;
    r73 = DYMsg(r7, @selector(containsString:), @"ShortTouch");
    if ((r73 & 1)) goto label_0x3bf2f8;
    r74 = DYMsg(r7, @selector(containsString:), @"TaskNewBanner");
    if ((r74 & 1)) goto label_0x3bf2f8;
    r75 = DYMsg(r7, @selector(containsString:), @"ActivityBannner");
    if ((r75 & 1)) goto label_0x3bf2f8;
    r76 = DYMsg(r7, @selector(containsString:), @"ActivityBanner");
    if ((r76 & 1)) goto label_0x3bf2f8;
    r77 = DYMsg(r7, @selector(containsString:), @"ChatChannelLinkmicFloating");
    if ((r77 & 1)) goto label_0x3bf2f8;
    r78 = DYMsg(r7, @selector(containsString:), @"Lottery");
    if ((r78 & 1)) goto label_0x3bf2f8;
    r79 = DYMsg(r7, @selector(containsString:), @"RedPacket");
    if ((r79 & 1)) goto label_0x3bf2f8;
    r80 = DYMsg(r7, @selector(containsString:), @"Pendant");
    if ((r80 & 1)) goto label_0x3bf2f8;
    r81 = DYMsg(r7, @selector(containsString:), @"GoodsCard");
    if ((r81 & 1)) goto label_0x3bf2f8;
    r82 = DYMsg(r7, @selector(containsString:), @"ShoppingCart");
    if ((r82 & 1)) goto label_0x3bf2f8;
    r83 = DYMsg(r7, @selector(containsString:), @"ECommerce");
    if ((r83 & 1)) goto label_0x3bf2f8;
    r84 = DYMsg(r7, @selector(containsString:), @"RedEnvelope");
    if (!(r84 & 1)) goto label_0x3bf304;

label_0x3bf2f8: ;
    goto label_0x3bf060;

label_0x3bf304: ;
    r85 = DYMsg(r7, @selector(containsString:), @"InteractDynamicContainerWrapper");
    if (!r85) goto label_0x3bf32c;
    r86 = DYCallSDK(CGRectGetHeight, r85, @"InteractDynamicContainerWrapper");
    if (d0 > d1) goto label_0x3bf2f8;

label_0x3bf32c: ;
    r87 = DYMsg(r7, @selector(containsString:), @"RebornPortraitGift");
    if ((r87 & 1)) goto label_0x3bf7e4;
    r88 = DYMsg(r7, @selector(containsString:), @"GiftTray");
    if ((r88 & 1)) goto label_0x3bf7e4;
    r89 = DYMsg(r7, @selector(containsString:), @"PortraitGift");
    if ((r89 & 1)) goto label_0x3bf7e4;
    r90 = DYMsg(r7, @selector(containsString:), @"GiftCombo");
    if ((r90 & 1)) goto label_0x3bf7e4;
    r91 = DYMsg(r7, @selector(containsString:), @"SmallGift");
    if ((r91 & 1)) goto label_0x3bf7e4;
    r92 = DYMsg(r7, @selector(containsString:), @"TrayView");
    if ((r92 & 1)) goto label_0x3bf7e4;
    r93 = DYMsg(r7, @selector(containsString:), @"TrayContainer");
    if ((r93 & 1)) goto label_0x3bf7e4;
    r94 = DYMsg(r7, @selector(containsString:), @"ComboTray");
    if ((r94 & 1)) goto label_0x3bf7e4;
    r95 = DYMsg(r7, @selector(containsString:), @"GroupGift");
    if ((r95 & 1)) goto label_0x3bf7e4;
    r96 = DYMsg(r7, @selector(containsString:), @"TogetherSend");
    if ((r96 & 1)) goto label_0x3bf7e4;
    r97 = DYMsg(r7, @selector(containsString:), @"TogetherGift");
    if ((r97 & 1)) goto label_0x3bf7e4;
    r98 = DYMsg(r7, @selector(containsString:), @"SendTogether");
    if ((r98 & 1)) goto label_0x3bf7e4;
    r99 = DYMsg(r7, @selector(containsString:), @"GiftAssembly");
    if ((r99 & 1)) goto label_0x3bf7e4;
    r100 = DYMsg(r7, @selector(containsString:), @"GiftBanner");
    if ((r100 & 1)) goto label_0x3bf7e4;
    r101 = DYMsg(r7, @selector(containsString:), @"GiftMessageView");
    if ((r101 & 1)) goto label_0x3bf7e4;
    r102 = DYMsg(r7, @selector(containsString:), @"GiftSlide");
    if ((r102 & 1)) goto label_0x3bf7e4;
    r103 = DYMsg(r7, @selector(containsString:), @"GiftView");
    if ((r103 & 1)) goto label_0x3bf7e4;
    r104 = DYMsg(r7, @selector(containsString:), @"GiftEffect");
    if ((r104 & 1)) goto label_0x3bf7e4;
    r105 = DYMsg(r7, @selector(containsString:), @"ComboView");
    if ((r105 & 1)) goto label_0x3bf7e4;
    r106 = DYMsg(r7, @selector(isHidden));
    if ((r106 & 1)) goto label_0x3bf760;
    r107 = DYMsg(r7, @selector(alpha));
    if (d0 > d11) goto label_0x3bf760;
    r108 = DYCallSDK(CGRectGetMinX, r107, @"ComboView");
    if (d0 > 48) goto label_0x3bf760;
    r109 = DYCallSDK(CGRectGetWidth, r108, @"ComboView");
    if (d0 > 48) goto label_0x3bf760;
    r110 = DYCallSDK(CGRectGetWidth, r109, @"ComboView");
    if (d0 > d14) goto label_0x3bf760;
    r111 = DYCallSDK(CGRectGetHeight, r110, @"ComboView");
    if (d0 > 28) goto label_0x3bf760;
    r112 = DYCallSDK(CGRectGetHeight, r111, @"ComboView");
    if (d0 > 96) goto label_0x3bf760;
    r113 = DYCallSDK(CGRectGetMinY, r112, @"ComboView");
    if (d0 > (d2 * 0.25)) goto label_0x3bf760;
    r114 = DYCallSDK(CGRectGetMaxY, r113, @"ComboView");
    if (d0 > ((d2 * 0.25) * d8)) goto label_0x3bf760;
    r115 = DYMsg(r7, @selector(class));
    r116 = DYCallSDK(NSStringFromClass, r115, @"ComboView");
    r117 = DYMsg(r116, @selector(hasPrefix:), @"IESLive");
    if ((r117 & 1)) goto label_0x3bf59c;
    r118 = DYMsg(r116, @selector(hasPrefix:), @"HTSLive");
    if ((r118 & 1)) goto label_0x3bf59c;
    r119 = DYMsg(r116, @selector(hasPrefix:), @"AWELive");
    if (!r119) goto label_0x3bf75c;
    r120 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r121 = DYCallSDK(objc_opt_isKindOfClass, r7, r120, @"AWELive");
    if ((r121 & 1)) goto label_0x3bf75c;
    r122 = DYMsg(r116, @selector(containsString:), @"PublicScreen");
    if ((r122 & 1)) goto label_0x3bf75c;
    r123 = DYMsg(r116, @selector(containsString:), @"MessageList");
    if ((r123 & 1)) goto label_0x3bf75c;
    r124 = DYMsg(r116, @selector(containsString:), @"Toolbar");
    if ((r124 & 1)) goto label_0x3bf75c;
    r125 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r7);
    r126 = DYMsg(r125, @selector(count));
    if (!r126) goto label_0x3bf758;
    if (@selector(iconOnlyMode) > 27) goto label_0x3bf758;
    r127 = DYMsg(@"DYInsLiveCleanLotteryRow", @selector(firstObject));
    r128 = DYMsg(@"DYInsLiveCleanLotteryRow", @selector(removeObjectAtIndex:), 0);
    r129 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r130 = DYCallSDK(objc_opt_isKindOfClass, r127, r129, 0);
    if ((r130 & 1)) goto label_0x3bf754;
    r131 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r132 = DYCallSDK(objc_opt_isKindOfClass, r127, r131, 0);
    if (!(r132 & 1)) goto label_0x3bf6d0;
    r133 = DYMsg(r127, @selector(text));
    r134 = DYMsg(((r133 == 0) ? DYVal(@"" ) : DYVal(r133)), @selector(hasPrefix:), @"送");
    if ((r134 & 1)) goto label_0x3bf7d0;
    r135 = DYMsg(((r133 == 0) ? DYVal(@"" ) : DYVal(r133)), @selector(containsString:), @"一起送");
    if ((r135 & 1)) goto label_0x3bf7d0;
    r136 = DYMsg(((r133 == 0) ? DYVal(@"" ) : DYVal(r133)), @selector(containsString:), @"送出");
    if ((r136 & 1)) goto label_0x3bf7d0;
    r137 = DYMsg(((r133 == 0) ? DYVal(@"" ) : DYVal(r133)), @selector(containsString:), @"送给");
    if ((r137 & 1)) goto label_0x3bf7d0;
    r138 = DYMsg(((r133 == 0) ? DYVal(@"" ) : DYVal(r133)), @selector(containsString:), @"触发初阶");
    if ((r138 & 1)) goto label_0x3bf7d0;
    r139 = DYMsg(r127, @selector(subviews));
    r140 = DYMsg(r139, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x160, 16);
    if (!r140) goto label_0x3bf73c;

label_0x3bf700: ;

label_0x3bf704: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x3bf714;
    r141 = DYCallSDK(objc_enumerationMutation, r139);

label_0x3bf714: ;
    r142 = DYMsg(v0, @selector(addObject:), v8[0]);
    if ((0 + 1) < r140) goto label_0x3bf704;
    r143 = DYMsg(r139, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x160, 16);
    if (r143) goto label_0x3bf700;

label_0x3bf73c: ;
    goto label_0x3bf5e4;
    r144 = DYMsg(r7, @selector(containsString:), @"PublicScreen");
    if ((r144 & 1)) goto label_0x3bf7c4;
    r145 = DYMsg(r7, @selector(containsString:), @"DynamicUserEnter");
    if ((r145 & 1)) goto label_0x3bf7c4;
    r146 = DYMsg(r7, @selector(containsString:), @"UserEnterView");
    if ((r146 & 1)) goto label_0x3bf7c4;
    r147 = DYMsg(r7, @selector(containsString:), @"HTSLiveDigg");
    if ((r147 & 1)) goto label_0x3bf7c4;
    r148 = DYMsg(r7, @selector(containsString:), @"MessageList");
    if ((r148 & 1)) goto label_0x3bf7c4;
    r149 = DYMsg(r7, @selector(containsString:), @"Danmaku");
    if (!(r149 & 1)) goto label_0x3bf7f0;

label_0x3bf7c4: ;
    goto label_0x3bf060;

label_0x3bf7e4: ;
    goto label_0x3bf060;

label_0x3bf7f0: ;
    r150 = DYMsg(r7, @selector(containsString:), @"CommentEntry");
    if ((r150 & 1)) goto label_0x3bf88c;
    r151 = DYMsg(r7, @selector(containsString:), @"IESLiveToolbar");
    if ((r151 & 1)) goto label_0x3bf88c;
    r152 = DYMsg(r7, @selector(containsString:), @"HTSLiveToolbar");
    if ((r152 & 1)) goto label_0x3bf88c;
    r153 = DYMsg(r7, @selector(containsString:), @"BottomToolbar");
    if ((r153 & 1)) goto label_0x3bf88c;
    r154 = DYMsg(r7, @selector(containsString:), @"FastGift");
    if ((r154 & 1)) goto label_0x3bf88c;
    r155 = DYMsg(r7, @selector(containsString:), @"IESLiveGradientView");
    if (!r155) goto label_0x3bef44;
    r156 = DYCallSDK(CGRectGetMaxY, r155, @"IESLiveGradientView");
    if (d0 <= (d2 + -30)) goto label_0x3bef44;
    r157 = DYCallSDK(CGRectGetHeight, r156, @"IESLiveGradientView");
    if (d0 <= 160) goto label_0x3bef44;

label_0x3bf88c: ;
    goto label_0x3bf060;
    if (stack_chk_guard != v8) goto label_0x3bf8b8;
    return r1;

label_0x3bf8b8: ;

label_0x3becec: ;
label_0x3bed04: ;
label_0x3bed8c: ;
label_0x3bee50: ;
label_0x3bef44: ;
label_0x3bef48: ;
label_0x3bef50: ;
label_0x3bef7c: ;
label_0x3befac: ;
label_0x3befb0: ;
label_0x3bf060: ;
label_0x3bf0ac: ;
label_0x3bf154: ;
label_0x3bf59c: ;
label_0x3bf5e4: ;
label_0x3bf6d0: ;
label_0x3bf754: ;
label_0x3bf758: ;
label_0x3bf75c: ;
label_0x3bf760: ;
label_0x3bf7d0: ;
label_0x3bf898: ;
label_0x3bf8a0: ;
label_0x3bf8a4: ;
    return (DYVal)DYVal();
}

// [0x3bf8bc..0x3bf8f0]
DYVal hook_or_fn_0x3bf8bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!g_data_0x88f390) goto label_0x3bf8e8;
    r1 = DYMsg(g_data_0x88f390, @selector(invalidate));
    g_data_0x88f390 = 0;
    return g_data_0x88f390;

label_0x3bf8e8: ;
    return v0;
}

// [0x3bf8f0..0x3bf904] // GlobalBlock struct @ 0x74a4d8
DYVal __global_block_invoke_0x3bf8f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!(g_data_0x88bec8 & 1)) goto label_0x3bf900;
    return hook_or_fn_0x3bec78(arg0, arg1, arg2, arg3);

label_0x3bf900: ;
    return hook_or_fn_0x3bf8bc();
}

// [0x3bf904..0x3bfa2c] // Refs: CAMetalLayer
DYVal hook_or_fn_0x3bf904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!arg0) goto label_0x3bf9ec;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(hasPrefix:), @"DIIns");
    if ((r3 & 1)) goto label_0x3bf9e0;
    r4 = DYMsg(r2, @selector(hasPrefix:), @"DKPrompt");
    if ((r4 & 1)) goto label_0x3bf9e0;
    r5 = DYMsg(r2, @selector(hasPrefix:), @"DKGlass");
    if ((r5 & 1)) goto label_0x3bf9e0;
    r6 = DYMsg(r2, @selector(containsString:), @"Player");
    if ((r6 & 1)) goto label_0x3bf9e0;
    r7 = DYMsg(r2, @selector(containsString:), @"TTVideo");
    if ((r7 & 1)) goto label_0x3bf9e0;
    r8 = DYMsg(r2, @selector(containsString:), @"TVL");
    if ((r8 & 1)) goto label_0x3bf9e0;
    r9 = DYMsg(r2, @selector(containsString:), @"VideoRender");
    if ((r9 & 1)) goto label_0x3bf9e0;
    r10 = DYMsg(r2, @selector(containsString:), @"MetalView");
    if ((r10 & 1)) goto label_0x3bf9e0;
    r11 = DYMsg(r2, @selector(containsString:), @"GLView");
    if ((r11 & 1)) goto label_0x3bf9e0;
    r12 = DYMsg(r2, @selector(containsString:), @"BackgroundView");
    if ((r12 & 1)) goto label_0x3bf9e0;
    r13 = DYMsg(r2, @selector(containsString:), @"MediaView");
    if (!(r13 & 1)) goto label_0x3bfa00;

label_0x3bf9e0: ;
    goto label_0x3bf9f0;

label_0x3bf9ec: ;
    return arg0;

label_0x3bfa00: ;
    r14 = DYMsg(arg0, @selector(layer));
    r15 = DYMsg(objc_getClass("CAMetalLayer"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    goto label_0x3bf9e4;

label_0x3bf9e4: ;
label_0x3bf9f0: ;
    return (DYVal)DYVal();
}

// [0x3bfa2c..0x3bfa90] // Refs: NSUserDefaults
DYVal hook_or_fn_0x3bfa2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (!r2) goto label_0x3bfa78;
    r3 = DYMsg(r1, @selector(boolForKey:), arg0);
    goto label_0x3bfa7c;

label_0x3bfa78: ;
    return 1;

label_0x3bfa7c: ;
    return (DYVal)DYVal();
}

// [0x3bfa90..0x3bfb24] // Refs: DAIVideoExtractor, DKPromptContent
DYVal hook_or_fn_0x3bfa90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(r1, @selector(windowScene));
    r3 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r4 = DYMsg(r3, @selector(setTitle:), arg0[0x20]);
    r5 = DYMsg(r3, @selector(setSubtitle:), ((arg0[0x28] == 0) ? DYVal(@"" ) : DYVal(arg0[0x28])));
    r6 = DYMsg(r3, @selector(setTone:), arg0[0x30]);
    r7 = DYMsg(r3, @selector(setProgressMode:), 0);
    r8 = hook_or_fn_0x02e570(r3, r2, @"DYins.EnhancedMore", arg3);
    return r1;
}

// [0x3bfb24..0x3bfe50]
DYVal hook_or_fn_0x3bfb24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v30, v8, w1;
    if (!arg0) goto label_0x3bfe30;
    if (arg1 > 4) goto label_0x3bfe30;
    r1 = DYCallSDK(NSSelectorFromString, @"setVideoControllerPlaybackRate:", arg1, v30, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x3bfb90;
    g_data_0x88becd = 1;
    r3 = DYMsg(arg0, r1, v30);
    g_data_0x88becd = 0;
    goto label_0x3bfb94;
    if (r1 != 1) goto label_0x3bfe4c;
    r4 = DYCallSDK(objc_begin_catch, r3, r1, v30, arg3);
    g_data_0x88becd = 0;
    r5 = DYCallSDK(objc_end_catch, r4, r1, v30, arg3);

label_0x3bfb90: ;

label_0x3bfb94: ;
    r6 = DYCallSDK(NSSelectorFromString, @"setPlaybackSpeed:");
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6);
    if (!(r7 & 1)) goto label_0x3bfc2c;
    r8 = DYMsg(arg0, @selector(methodSignatureForSelector:), r6);
    if (!r8) goto label_0x3bfbf8;
    r9 = DYMsg(r8, @selector(numberOfArguments));
    if (r9 != 3) goto label_0x3bfbf8;
    r10 = DYMsg(r8, @selector(getArgumentTypeAtIndex:), 2);
    g_data_0x88becd = 1;
    if (!r10) goto label_0x3bfc04;
    if ((*DYVal(r10)) != 0x66) goto label_0x3bfc04;
    r11 = DYMsg(arg0, r6, 2);
    goto label_0x3bfc0c;
    if (!(0 & 1)) goto label_0x3bfc30;
    goto label_0x3bfcc0;
    r12 = DYMsg(arg0, r6, 2);

label_0x3bfc0c: ;
    g_data_0x88becd = 0;
    goto label_0x3bfcc0;
    goto label_0x3bfc1c;

label_0x3bfc1c: ;
    if (w1 != 1) goto label_0x3bfe4c;
    r13 = DYCallSDK(objc_begin_catch);
    g_data_0x88becd = 0;
    r14 = DYCallSDK(objc_end_catch, r13);

label_0x3bfc2c: ;
    if ((0 & 1)) goto label_0x3bfcc0;

label_0x3bfc30: ;
    r15 = DYCallSDK(NSSelectorFromString, @"setPlaybackRate:");
    r16 = DYCallSDK(objc_opt_respondsToSelector, arg0, r15);
    if (!(r16 & 1)) goto label_0x3bfc9c;
    r17 = DYMsg(arg0, @selector(methodSignatureForSelector:), r15);
    if (!r17) goto label_0x3bfc98;
    r18 = DYMsg(r17, @selector(numberOfArguments));
    if (r18 != 3) goto label_0x3bfc98;
    r19 = DYMsg(r17, @selector(getArgumentTypeAtIndex:), 2);
    g_data_0x88becd = 1;
    if (!r19) goto label_0x3bfc0c;
    if ((*DYVal(r19)) == 0x66) goto label_0x3bfd50;
    if ((*DYVal(r19)) != 0x64) goto label_0x3bfc0c;
    r20 = DYMsg(arg0, r15, 2);
    goto label_0x3bfc0c;

label_0x3bfc9c: ;
    r21 = DYCallSDK(NSSelectorFromString, @"setPlayRate:");
    r22 = DYCallSDK(objc_opt_respondsToSelector, arg0, r21);
    if (!(r22 & 1)) goto label_0x3bfd74;
    g_data_0x88becd = 1;
    r23 = DYMsg(arg0, r21, v2);
    g_data_0x88becd = 0;

label_0x3bfcc0: ;

label_0x3bfcc4: ;
    r24 = DYCallSDK(NSProtocolFromString, @"AWEFastSpeedControllerProtocol");
    r25 = DYCallSDK(NSSelectorFromString, @"controllerByProtocol:");
    if ((1 & 1)) goto label_0x3bfda8;
    if (!r24) goto label_0x3bfda8;
    r26 = DYCallSDK(objc_opt_respondsToSelector, arg0, r25);
    if (!(r26 & 1)) goto label_0x3bfda4;
    r27 = DYMsg(arg0, r25, r24);
    r28 = hook_or_fn_0x3bc348(r27, @"playVideoViewController", r24);
    if (!r28) goto label_0x3bfd44;
    if (r28 == arg0) goto label_0x3bfd44;
    r29 = hook_or_fn_0x3bfb24(r28, (arg1 + 1), r24);
    goto label_0x3bfda8;
    r30 = DYMsg(arg0, r29, r24);
    goto label_0x3bfc0c;
    goto label_0x3bfd80;
    if (r29 != 1) goto label_0x3bfe4c;
    r31 = DYCallSDK(objc_begin_catch, r30, r29, r24);
    *(r27 + 0xecd) = 0;
    r32 = DYCallSDK(objc_end_catch, r31, r29, r24);

label_0x3bfd74: ;
    goto label_0x3bfcc4;
    goto label_0x3bfd94;

label_0x3bfd80: ;
    if (w1 != 1) goto label_0x3bfe4c;
    r33 = DYCallSDK(objc_begin_catch);
    *(r27 + 0xecd) = 0;
    r34 = DYCallSDK(objc_end_catch, r33);
    goto label_0x3bfc9c;

label_0x3bfd94: ;
    if (w1 != 1) goto label_0x3bfe4c;
    r35 = DYCallSDK(objc_begin_catch);
    r36 = DYCallSDK(objc_end_catch, r35);

label_0x3bfda4: ;
    r37 = DYMsg(@[@"playVideoViewController", @"playerViewController", @"playerController", @"videoEngine", @"dPlayer", @"videoDelegate", @"player", @"videoController", @"interactionDelegate"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r37) goto label_0x3bfe2c;

label_0x3bfdcc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3bfddc;
    r38 = DYCallSDK(objc_enumerationMutation, @[@"playVideoViewController", @"playerViewController", @"playerController", @"videoEngine", @"dPlayer", @"videoDelegate", @"player", @"videoController", @"interactionDelegate"]);

label_0x3bfddc: ;
    r39 = hook_or_fn_0x3bc348(arg0, v8[0]);
    if (r39 == 0) goto label_0x3bfe14;
    r40 = hook_or_fn_0x3bfb24(r39, (arg1 + 1));
    if ((0 + 1) < r37) goto label_0x3bfdd0;
    r41 = DYMsg(@[@"playVideoViewController", @"playerViewController", @"playerController", @"videoEngine", @"dPlayer", @"videoDelegate", @"player", @"videoController", @"interactionDelegate"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r41) goto label_0x3bfdcc;
    if (stack_chk_guard != v8) goto label_0x3bfe48;
    return arg0;

label_0x3bfe48: ;

label_0x3bfe4c: ;
    r42 = __Unwind_Resume();

label_0x3bfbf8: ;
label_0x3bfc04: ;
label_0x3bfc98: ;
label_0x3bfd44: ;
label_0x3bfd50: ;
label_0x3bfda8: ;
label_0x3bfdd0: ;
label_0x3bfe14: ;
label_0x3bfe2c: ;
label_0x3bfe30: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsEnhancedMoreFloatButton

@implementation DIInsEnhancedMoreFloatButton

// [0x3be2a4..0x3be568]
- (void)refreshVisualStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x0;
    DYVal v2, v3, v30;
    double d8 = 0.0;
    r1 = hook_or_fn_0x3bc848(self, v30);
    r2 = DYMsg(self, @selector(center));
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, v30);
    if (42 <= 0.5) goto label_0x3be31c;
    r5 = DYMsg(self, @selector(setBounds:), v2);
    if (d8 <= 1) goto label_0x3be31c;
    r6 = DYMsg(self, @selector(setCenter:), v2);

label_0x3be31c: ;
    r7 = DYMsg(self, @selector(blurBg));
    if (!r1) goto label_0x3be458;
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    r9 = DYMsg(self, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), 0.0);
    r11 = DYMsg(self, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderWidth:), 0.0);
    r13 = DYMsg(self, @selector(setClipsToBounds:), 0);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(self, @selector(iconIV));
    r17 = DYMsg(r16, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowColor:), r15);
    r19 = DYMsg(self, @selector(iconIV));
    r20 = DYMsg(r19, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowOpacity:), r15);
    r22 = DYMsg(self, @selector(iconIV));
    r23 = DYMsg(r22, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowRadius:), r15);
    r25 = DYMsg(self, @selector(iconIV));
    r26 = DYMsg(r25, @selector(layer));
    r27 = DYMsg(r26, @selector(setShadowOffset:), r15);
    goto label_0x3be504;
    r28 = DYMsg(r27, @selector(setHidden:), 0);
    r29 = DYMsg(self, @selector(layer));
    r30 = DYMsg(r29, @selector(setCornerRadius:), 21);
    r31 = DYMsg(self, @selector(layer));
    r32 = DYMsg(r31, @selector(setBorderWidth:), 0.7);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(self, @selector(layer));
    r36 = DYMsg(r35, @selector(setBorderColor:), r34);
    r37 = DYMsg(self, @selector(setClipsToBounds:), 1);
    r38 = DYMsg(self, @selector(iconIV));
    r39 = DYMsg(r38, @selector(layer));
    r40 = DYMsg(r39, @selector(setShadowOpacity:), 1);
    r41 = DYMsg(self, @selector(iconIV));
    r42 = hook_or_fn_0x3bc5c4(r41, 1);
    r43 = hook_or_fn_0x3bc6bc(r41, 1);
    r44 = DYCallSDK(CGAffineTransformMakeScale, r43, 1);
    r45 = DYMsg(self, @selector(setTransform:), &local_0x0);
    r46 = hook_or_fn_0x3bc730(r45, &local_0x0);
    r47 = DYMsg(self, @selector(setAlpha:), 7);
    return;

label_0x3be458: ;
label_0x3be504: ;
    return;
}

// [0x3be568..0x3be670]
- (void)handleFloatPan:(id)handleFloatPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r15, r16, r17;
    DYVal r18, r19, r20;
    double ftmp14 = 0.0;
    DYVal v3, v30;
    double d2 = 0.0;
    r1 = DYMsg(self, @selector(superview));
    if (!r1) goto label_0x3be660;
    r2 = DYMsg(handleFloatPan, @selector(translationInView:), r1);
    r3 = DYMsg(self, @selector(center));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, v30, r1);
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, v30, r1);
    r8 = DYMsg(r1, @selector(safeAreaInsets));
    r9 = DYMsg(r1, @selector(safeAreaInsets));
    r10 = DYMsg(r1, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, v30, r1);
    r12 = DYMsg(r1, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12, v30, r1);
    ftmp14 = ((((6 - (handleFloatPan * 0.5)) + -6) - (handleFloatPan * 0.5)) - (d2 + 54));
    r15 = DYMsg(self, @selector(setCenter:), r1);
    r16 = DYMsg(handleFloatPan, @selector(setTranslation:inView:), r1, v3);
    r17 = hook_or_fn_0x4774c4(r16, v30, r1);
    r18 = DYMsg(handleFloatPan, @selector(state));
    if (r18 == 3) goto label_0x3be658;
    r19 = DYMsg(handleFloatPan, @selector(state));
    if (r19 != 4) goto label_0x3be660;
    r20 = hook_or_fn_0x3be708(r19, v30, r1);
    return;

label_0x3be658: ;
label_0x3be660: ;
    return;
}

// [0x3be670..0x3be67c]
- (id)blurBg {
    return self->_blurBg;
}

// [0x3be67c..0x3be6a8]
- (void)setBlurBg:(id)blurBg {
    self->_blurBg = blurBg;
    return;
}

// [0x3be6a8..0x3be6b4]
- (id)iconIV {
    return self->_iconIV;
}

// [0x3be6b4..0x3be6e0]
- (void)setIconIV:(id)iconIV {
    self->_iconIV = iconIV;
    return;
}


@end
