// ============================================================================
//  DKPlaybackStackKind.mm
//  Subsystem : DK / Features
//  Hierarchy : DKPlaybackStackKind : NSObject
//  Layout    : Binary Class @ 0x88a048 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 216 helper/hook funcs
//  Pref Keys : DYInsChatInputGlass, DYInsChatInputGlassClear, DYInsDYskinChatEnabled, DYInsFriendStoryTagMode, DYInsHideProfileUGCGuide, DYInsPlaybackAllAnchorsMode, DYInsPlaybackAllBottomBarsMode, DYInsPlaybackAnchorCatalog (+28 more)
//  Class Refs: AFDFriendRecommendTagView, AWEBaseElementView, AWEElementStackView, AWEFeedTemplateAnchorViewV2, AWEProfileHeaderHomeShortcutSectionViewModel, AWEProfileHeaderProvidedServiceSectionViewModel, AWEProfileHeaderSocialStatisticSectionViewModelV2, AWEProfileNavigationBaseComponent (+30 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4f810c..0x4f813c] // Keys: DYInsPlaybackAllAnchorsMode, DYInsPlaybackAllBottomBarsMode
DYVal hook_or_fn_0x4f810c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((arg0 == 0) ? DYVal(@"DYInsPlaybackAllAnchorsMode" ) : DYVal(@"DYInsPlaybackAllBottomBarsMode"));
}

// [0x4f813c..0x4f816c] // Keys: DYInsPlaybackAnchorsPage, DYInsPlaybackBottomBarsPage
DYVal hook_or_fn_0x4f813c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((arg0 == 0) ? DYVal(@"DYInsPlaybackAnchorsPage" ) : DYVal(@"DYInsPlaybackBottomBarsPage"));
}

// [0x4f816c..0x4f819c] // Keys: DYInsPlaybackAnchorMode., DYInsPlaybackBottomBarMode.
DYVal hook_or_fn_0x4f816c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((arg0 == 0) ? DYVal(@"DYInsPlaybackAnchorMode." ) : DYVal(@"DYInsPlaybackBottomBarMode."));
}

// [0x4f819c..0x4f81cc] // Keys: DYInsPlaybackAnchorName., DYInsPlaybackBottomBarName.
DYVal hook_or_fn_0x4f819c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((arg0 == 0) ? DYVal(@"DYInsPlaybackAnchorName." ) : DYVal(@"DYInsPlaybackBottomBarName."));
}

// [0x4f81cc..0x4f81fc] // Keys: DYInsPlaybackAnchorCatalog, DYInsPlaybackBottomBarCatalog
DYVal hook_or_fn_0x4f81cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((arg0 == 0) ? DYVal(@"DYInsPlaybackAnchorCatalog" ) : DYVal(@"DYInsPlaybackBottomBarCatalog"));
}

// [0x4f81fc..0x4f82d0]
DYVal hook_or_fn_0x4f81fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x4f826c;
    r2 = hook_or_fn_0x4f82d0(arg0, arg1, arg2, arg3);
    r3 = DYMsg((0x891d38 + (arg0 << 3))[0x2c0], @selector(objectForKeyedSubscript:), arg1);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"legacy");
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x4f8274;
    goto label_0x4f82bc;

label_0x4f826c: ;
    goto label_0x4f82c0;

label_0x4f8274: ;
    r6 = hook_or_fn_0x4f816c(0);
    r7 = hook_or_fn_0x4f8644(arg1);
    r8 = DYMsg(r6, @selector(stringByAppendingString:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    return r8;

label_0x4f82bc: ;
label_0x4f82c0: ;
    return (DYVal)DYVal();
}

// [0x4f82d0..0x4f8644] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x4f82d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x20, local_0x60, local_0x70, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    if ((0x891d38 + (arg0 << 3))[0x2d0]) goto label_0x4f8630;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *((0x891d38 + (arg0 << 3)) + 0x2d0) = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *((0x891d38 + (arg0 << 3)) + 0x2c0) = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *((0x891d38 + (arg0 << 3)) + 0x2e0) = r3;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *((0x891d38 + (arg0 << 3)) + 0x2f0) = r4;
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = hook_or_fn_0x4f81cc(arg0, v30, arg2, arg3);
    r7 = DYMsg(r5, @selector(objectForKey:), r6);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, r6, arg3);
    if (!(r9 & 1)) goto label_0x4f862c;
    r10 = hook_or_fn_0x4f86e0(arg0, r8, r6, arg3);
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (!r11) goto label_0x4f8624;

label_0x4f83f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4f8408;
    r12 = DYCallSDK(objc_enumerationMutation, r7);

label_0x4f8408: ;
    r13 = DYMsg((0x891d38 + (arg0 << 3))[0x2d0], @selector(count));
    if (r13 > 0x1ff) goto label_0x4f8624;
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r14);
    if (!(r15 & 1)) goto label_0x4f860c;
    r16 = hook_or_fn_0x4f87ac(v8[0], @"id");
    r17 = hook_or_fn_0x4f87ac(v8[0], @"raw");
    if (!r17) goto label_0x4f8470;
    goto label_0x4f848c;

label_0x4f8470: ;
    r18 = hook_or_fn_0x4f87ac(v8[0], @"title");
    r19 = hook_or_fn_0x4f87ac(v8[0], @"legacy");
    r20 = DYMsg(r16, @selector(length));
    if (!r20) goto label_0x4f85fc;
    r21 = hook_or_fn_0x4f8644(r16, @"legacy");
    r22 = DYMsg(r21, @selector(length));
    if (r22 > 0x80) goto label_0x4f85fc;
    r23 = DYMsg(r18, @selector(length));
    if (r23) goto label_0x4f84ec;
    r24 = DYMsg(r19, @selector(length));
    if (!r24) goto label_0x4f85fc;

label_0x4f84ec: ;
    r25 = DYMsg((0x891d38 + (arg0 << 3))[0x2c0], @selector(objectForKeyedSubscript:), r16);
    if (r25) goto label_0x4f85fc;
    r26 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"group");
    r27 = DYMsg(r26, @selector(unsignedIntegerValue));
    r28 = hook_or_fn_0x4f8828(arg0, r27, @"group");
    r29 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r28);
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x70, &local_0x60, 2);
    r31 = DYMsg(r30, @selector(mutableCopy));
    r32 = DYMsg(r18, @selector(length));
    if (!r32) goto label_0x4f85a0;
    r33 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r18, @"raw");

label_0x4f85a0: ;
    r34 = DYMsg(r10, @selector(containsObject:), r19);
    if (!r34) goto label_0x4f85e4;
    r35 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r19, @"legacy");
    r36 = DYMsg((0x891d38 + (arg0 << 3))[0x2e0], @selector(objectForKeyedSubscript:), r19);
    if (r36) goto label_0x4f85e4;
    r37 = DYMsg((0x891d38 + (arg0 << 3))[0x2e0], @selector(setObject:forKeyedSubscript:), r31, r19);

label_0x4f85e4: ;
    r38 = DYMsg((0x891d38 + (arg0 << 3))[0x2d0], @selector(addObject:), r31);
    r39 = DYMsg((0x891d38 + (arg0 << 3))[0x2c0], @selector(setObject:forKeyedSubscript:), r31, r16);
    if ((0 + 1) < r11) goto label_0x4f83fc;
    r40 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (r40) goto label_0x4f83f8;
    if (stack_chk_guard != v8) goto label_0x4f8640;
    return r7;

label_0x4f8640: ;

label_0x4f83fc: ;
label_0x4f848c: ;
label_0x4f85fc: ;
label_0x4f860c: ;
label_0x4f8624: ;
label_0x4f862c: ;
label_0x4f8630: ;
    return (DYVal)DYVal();
}

// [0x4f8644..0x4f86a8]
DYVal hook_or_fn_0x4f8644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x891b80 != -1) goto label_0x4f8690;

label_0x4f8668: ;
    r1 = DYMsg(arg0, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), g_data_0x891b78);
    return r1;

label_0x4f8690: ;
    r2 = DYCallSDK(dispatch_once, 0x891b80, __global_block_0x4f86a8);
    goto label_0x4f8668;
    return (DYVal)DYVal();
}

// [0x4f86a8..0x4f86e0] // GlobalBlock struct @ 0x751a20 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x4f86a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.!~*'()");
    g_data_0x891b78 = r1;
    return g_data_0x891b78;
}

// [0x4f86e0..0x4f87ac] // Keys: DYInsPlaybackAppDownloadMode | Refs: NSArray
DYVal hook_or_fn_0x4f86e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    if (!arg0) goto label_0x4f873c;
    goto label_0x4f8788;

label_0x4f873c: ;

label_0x4f8788: ;
    r1 = DYMsg(v0, @selector(arrayWithObjects:count:), v2, v3);
    if (stack_chk_guard != v8) goto label_0x4f87a8;
    return r1;

label_0x4f87a8: ;
    return (DYVal)DYVal();
}

// [0x4f87ac..0x4f8828] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x4f87ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4f87e8;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x4f87ec;

label_0x4f87e8: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, 0, r4);
    if (!(r5 & 1)) goto label_0x4f8808;
    r6 = DYMsg(0, @selector(length));
    goto label_0x4f880c;

label_0x4f8808: ;
    return 0;

label_0x4f87ec: ;
label_0x4f880c: ;
    return (DYVal)DYVal();
}

// [0x4f8828..0x4f8860]
DYVal hook_or_fn_0x4f8828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4f8860(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(count));
    return ((arg1 < r2) ? DYVal(arg1 ) : DYVal(0));
}

// [0x4f8860..0x4f88c0]
DYVal hook_or_fn_0x4f8860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x891b70 != -1) goto label_0x4f88a8;

label_0x4f8880: ;
    return (*((arg0 == 0) ? DYVal(0x891b60 ) : DYVal(0x891b68)));

label_0x4f88a8: ;
    r1 = DYCallSDK(dispatch_once, 0x891b70, __global_block_0x4f88c0);
    goto label_0x4f8880;
    return (DYVal)DYVal();
}

// [0x4f88c0..0x4f8900] // GlobalBlock struct @ 0x751a00
DYVal __global_block_invoke_0x4f88c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x891b60 = @[@{@"group": @(9007199261271545), @"icon": @"ic_tag_outlined_20", @"title": @"抖音标签"}, @{@"group": @(0x8026e0), @"icon": @"ic_ad_outlined_20", @"title": @"广告卡片"}];
    g_data_0x891b68 = @[@{@"group": @(9007199261256542), @"icon": @"ic_collection_outlined_20", @"title": @""}];
    return g_data_0x891b68;
}

// [0x4f8900..0x4f8970]
DYVal hook_or_fn_0x4f8900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x891b58 != -1) goto label_0x4f8944;
    if (!arg0) goto label_0x4f895c;

label_0x4f8924: ;
    r1 = DYMsg(g_data_0x891b50, @selector(objectForKeyedSubscript:), arg0);
    goto label_0x4f8960;

label_0x4f8944: ;
    r2 = DYCallSDK(dispatch_once, 0x891b58, __global_block_0x4f8970);
    if (arg0) goto label_0x4f8924;

label_0x4f895c: ;
    return 0;

label_0x4f8960: ;
    return (DYVal)DYVal();
}

// [0x4f8970..0x4f8aa8] // GlobalBlock struct @ 0x7519e0 | Keys: DYInsPlaybackAppDownloadMode | Refs: NSDictionary
DYVal __global_block_invoke_0x4f8970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x60, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x8, 11);
    g_data_0x891b50 = r1;
    if (stack_chk_guard != g_data_0x891b50) goto label_0x4f8aa4;
    return g_data_0x891b50;

label_0x4f8aa4: ;
    return (DYVal)DYVal();
}

// [0x4f8aa8..0x4f8b24] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x4f8aa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4f8ae8;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"group");
    goto label_0x4f8aec;

label_0x4f8ae8: ;

label_0x4f8aec: ;
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, 0, r4);
    if (!(r5 & 1)) goto label_0x4f8b0c;
    r6 = DYMsg(0, @selector(unsignedIntegerValue));
    goto label_0x4f8b10;

label_0x4f8b0c: ;
    return 0;

label_0x4f8b10: ;
    return (DYVal)DYVal();
}

// [0x4f8b24..0x4f8b9c]
DYVal hook_or_fn_0x4f8b24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x4f8b88;
    r2 = hook_or_fn_0x4f819c(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4f8644(arg1, arg1, arg2, arg3);
    r4 = DYMsg(r2, @selector(stringByAppendingString:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    goto label_0x4f8b8c;

label_0x4f8b88: ;
    return 0;

label_0x4f8b8c: ;
    return (DYVal)DYVal();
}

// [0x4f8b9c..0x4f8c50] // Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x4f8b9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x4f8b24(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4f8c30;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(objectForKey:), r1);
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r1, arg3);
    if (!(r6 & 1)) goto label_0x4f8c38;
    r7 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r8 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r7);
    r9 = DYMsg(r8, @selector(length));
    goto label_0x4f8c3c;

label_0x4f8c30: ;
    goto label_0x4f8c40;

label_0x4f8c38: ;
    return 0;

label_0x4f8c3c: ;
label_0x4f8c40: ;
    return (DYVal)DYVal();
}

// [0x4f8c50..0x4f8d2c]
DYVal hook_or_fn_0x4f8c50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x4f87ac(arg1, @"id", arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4f8cac;
    r3 = hook_or_fn_0x4f8b9c(arg0, r1, arg2, arg3);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x4f8cb4;
    goto label_0x4f8d14;

label_0x4f8cac: ;
    goto label_0x4f8d18;

label_0x4f8cb4: ;
    r5 = hook_or_fn_0x4f87ac(arg1, @"legacy");
    r6 = hook_or_fn_0x4f8900(r5, @"legacy");
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x4f8cf4;
    goto label_0x4f8d10;

label_0x4f8cf4: ;
    r8 = hook_or_fn_0x4f87ac(arg1, @"raw");
    return r8;

label_0x4f8d10: ;
label_0x4f8d14: ;
label_0x4f8d18: ;
    return (DYVal)DYVal();
}

// [0x4f8d2c..0x4f8e7c] // Refs: AWEElementStackView, DKPlaybackStackKind
DYVal hook_or_fn_0x4f8d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v2;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEElementStackView"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4f8dbc;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd60, arg2, arg3);
    r3 = DYMsg(r2, @selector(controller));
    if (!r2) goto label_0x4f8df0;
    if (!r3) goto label_0x4f8df0;
    r4 = DYMsg(r2, @selector(bottom));
    if (!r4) goto label_0x4f8dc4;
    r5 = DYMsg(r3, @selector(bottomContainerView));
    if (r5 != arg0) goto label_0x4f8df0;
    goto label_0x4f8de8;

label_0x4f8dbc: ;
    goto label_0x4f8e6c;

label_0x4f8dc4: ;
    r6 = DYMsg(r3, @selector(viewIfLoaded));
    r7 = DYMsg(arg0, @selector(isDescendantOfView:), r6);
    if (!(r7 & 1)) goto label_0x4f8df0;

label_0x4f8de8: ;
    goto label_0x4f8e64;

label_0x4f8df0: ;
    r8 = hook_or_fn_0x02c6b4(arg0);
    r9 = DYMsg(objc_getClass("DKPlaybackStackKind"), @selector(new));
    r10 = DYMsg(r9, @selector(setController:), r8);
    if (!r8) goto label_0x4f8e38;
    r11 = DYMsg(r8, @selector(bottomContainerView));
    goto label_0x4f8e3c;

label_0x4f8e38: ;

label_0x4f8e3c: ;
    r12 = DYMsg(r9, @selector(setBottom:), v2);
    if (!r8) goto label_0x4f8e4c;

label_0x4f8e4c: ;
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd60, r9, 1);
    r14 = DYMsg(r9, @selector(bottom));
    return r14;

label_0x4f8e64: ;
label_0x4f8e6c: ;
    return (DYVal)DYVal();
}

// [0x4f8e7c..0x4f8f98] // Refs: NSNumber
DYVal hook_or_fn_0x4f8e7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x4fd0c8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f8edc;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd61, arg2, arg3);
    if (!r2) goto label_0x4f8ee4;
    r3 = DYMsg(r2, @selector(unsignedIntegerValue));
    goto label_0x4f8f4c;

label_0x4f8edc: ;
    goto label_0x4f8f58;

label_0x4f8ee4: ;
    r4 = hook_or_fn_0x4fdabc(arg0);
    if ((r4 & 1)) goto label_0x4f8f1c;
    r5 = hook_or_fn_0x4fd0c8(arg0);
    r6 = hook_or_fn_0x4f9624(r5);
    if (!r6) goto label_0x4f8f68;

label_0x4f8f1c: ;

label_0x4f8f20: ;
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (0 + 1));
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd61, r7, 1);

label_0x4f8f4c: ;
    *0 = 0;
    return 1;

label_0x4f8f68: ;
    r9 = DYMsg(arg0, @selector(superview));
    r10 = hook_or_fn_0x4f8d2c(r9);
    if (!r10) goto label_0x4f8f90;
    goto label_0x4f8f20;

label_0x4f8f90: ;
    goto label_0x4f8f54;

label_0x4f8f54: ;
label_0x4f8f58: ;
    return (DYVal)DYVal();
}

// [0x4f8f98..0x4f95d0] // Refs: AWETemplateNewBottomElement, DKPlaybackRowType, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x4f8f98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal v30;
    r1 = hook_or_fn_0x4fd0c8(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x4f95d0(r1, @"data", v30, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd62, v30, arg3);
    if (!r3) goto label_0x4f904c;
    r4 = DYMsg(r3, @selector(kind));
    if (r4 != arg1) goto label_0x4f904c;
    r5 = DYMsg(r3, @selector(element));
    if (r5 == r1) goto label_0x4f902c;
    goto label_0x4f904c;

label_0x4f902c: ;
    r6 = DYMsg(r3, @selector(data));
    if (r6 == r2) goto label_0x4f9480;

label_0x4f904c: ;
    if (arg1 == 1) goto label_0x4f90bc;
    if (arg1) goto label_0x4f90ec;
    r7 = hook_or_fn_0x4f9624(r1);
    if (!r7) goto label_0x4f90fc;
    r8 = DYMsg(r1, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8);
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"name");
    r11 = hook_or_fn_0x4f9704(r10, 0, r9, 0);
    goto label_0x4f9108;
    r12 = hook_or_fn_0x4f99c8(r1, @"identifier", r9, 0);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x4f91ec;
    goto label_0x4f9214;

label_0x4f90ec: ;
    goto label_0x4f9330;

label_0x4f90fc: ;
    r14 = DYMsg(0, @selector(length));
    if (r14) goto label_0x4f9330;
    r15 = hook_or_fn_0x4f9904(arg0, 4);
    r16 = hook_or_fn_0x4f95d0(r15, @"templateAnchorInfo");
    r17 = hook_or_fn_0x4f99c8(r16, @"name");
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x4f9208;
    r19 = hook_or_fn_0x4f9a30(r16, r17);
    r20 = DYMsg(r17, @selector(isEqualToString:), @"openplatform_anchor");
    if (!r20) goto label_0x4f948c;
    r21 = hook_or_fn_0x4f99c8(r16, @"extra", @"openplatform_anchor");
    r22 = DYMsg(r21, @selector(dataUsingEncoding:), 4);
    if (!r22) goto label_0x4f949c;
    r23 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r22, 0, 0);
    goto label_0x4f94a0;

label_0x4f91ec: ;
    if (!r1) goto label_0x4f9210;
    r24 = DYMsg(r1, @selector(class));
    r25 = DYCallSDK(NSStringFromClass, r24);
    goto label_0x4f9214;

label_0x4f9208: ;
    goto label_0x4f95b0;

label_0x4f9210: ;
    r26 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWETemplateNewBottomElement"));
    if (!(r26 & 1)) goto label_0x4f9320;
    r27 = hook_or_fn_0x4f95d0(r1, @"providerManager");
    r28 = hook_or_fn_0x4f95d0(r27, @"currentProvider");
    r29 = hook_or_fn_0x4f95d0(r28, @"barModel");
    r30 = hook_or_fn_0x4f99c8(r29, @"name");
    r31 = DYMsg(r30, @selector(length));
    if (r31) goto label_0x4f92cc;
    r32 = hook_or_fn_0x4f9bd8(r29, @[@"title", @"text"]);

label_0x4f92cc: ;
    r33 = hook_or_fn_0x4f9bd8(r29, @[@"mainContent", @"text"]);
    r34 = hook_or_fn_0x4f9704(r32, r33, 0, 1);
    goto label_0x4f9324;

label_0x4f9320: ;
    r35 = DYMsg(0, @selector(length));
    if (!r35) goto label_0x4f935c;
    r36 = hook_or_fn_0x4f8644(0);
    r37 = DYMsg(r36, @selector(length));
    if (r37 <= 0x80) goto label_0x4f9364;

label_0x4f935c: ;
    goto label_0x4f945c;

label_0x4f9364: ;
    r38 = hook_or_fn_0x4fd4dc(arg0);
    r39 = DYMsg(objc_getClass("DKPlaybackRowType"), @selector(new));
    r40 = DYMsg(r39, @selector(setElement:), r1);
    r41 = DYMsg(r39, @selector(setData:), r2);
    r42 = DYMsg(r39, @selector(setKind:), r17);
    r43 = DYMsg(r39, @selector(setIdentifier:), 0);
    r44 = DYMsg(r39, @selector(setLegacy:), r38);
    r45 = DYMsg(r38, @selector(length));
    if (r45) goto label_0x4f940c;
    r46 = hook_or_fn_0x4f816c(r17, r38);
    r47 = hook_or_fn_0x4f8644(0, r38);
    r48 = DYMsg(r46, @selector(stringByAppendingString:), r47);
    r49 = DYMsg(r39, @selector(setKey:), r48);
    if (r45) goto label_0x4f9424;
    r50 = DYMsg(r39, @selector(setRawTitle:), 0);
    r51 = hook_or_fn_0x4f8828(r17, 0, 0);
    r52 = DYMsg(r39, @selector(setGroup:), r51);
    r53 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd62, r39, 1);

label_0x4f9458: ;
    return r39;
    goto label_0x4f9464;

label_0x4f948c: ;
    goto label_0x4f95b0;

label_0x4f949c: ;
    r54 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, 0, r54);
    if (!(r55 & 1)) goto label_0x4f94d4;
    r56 = DYMsg(0, @selector(objectForKeyedSubscript:), @"base");
    goto label_0x4f94d8;

label_0x4f94d4: ;

label_0x4f94d8: ;
    r57 = hook_or_fn_0x4f99c8(0, @"client_key");
    r58 = DYMsg(r57, @selector(length));
    if (!r58) goto label_0x4f9560;
    r59 = DYMsg(r48, @selector(stringByAppendingFormat:), @":%@");
    r60 = hook_or_fn_0x4f99c8(0, @"app_name", @":%@");
    r61 = DYMsg(r60, @selector(length));
    if (!r61) goto label_0x4f9578;
    r62 = hook_or_fn_0x4f9704(r60, 0, r59, 0);
    goto label_0x4f9588;

label_0x4f9560: ;
    r63 = hook_or_fn_0x4f9aac(r48, @"开放平台锚点缺少 client_key");
    goto label_0x4f959c;
    r64 = hook_or_fn_0x4f9a30(r3, r48, @"开放平台锚点缺少 client_key");
    if (!((r58 != 0) & 1)) goto label_0x4f95c8;
    goto label_0x4f9330;

label_0x4f95c8: ;
    goto label_0x4f9458;

label_0x4f90bc: ;
label_0x4f9108: ;
label_0x4f9214: ;
label_0x4f9324: ;
label_0x4f9330: ;
label_0x4f940c: ;
label_0x4f9424: ;
label_0x4f945c: ;
label_0x4f9464: ;
label_0x4f9480: ;
label_0x4f94a0: ;
label_0x4f9578: ;
label_0x4f9588: ;
label_0x4f959c: ;
label_0x4f95b0: ;
    return (DYVal)DYVal();
}

// [0x4f95d0..0x4f9624]
DYVal hook_or_fn_0x4f95d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x4f960c;
    r1 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x4f9610;
    r2 = DYCallSDK(objc_begin_catch, r1, arg1, arg1, arg3);
    r3 = DYCallSDK(objc_end_catch, r2, arg1, arg1, arg3);

label_0x4f960c: ;
    return 0;

label_0x4f9610: ;
    return (DYVal)DYVal();
}

// [0x4f9624..0x4f9704] // Refs: r3
DYVal hook_or_fn_0x4f9624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (g_data_0x891b90 != -1) goto label_0x4f96e8;
    r1 = DYMsg(g_data_0x891b88, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4f96c0;

label_0x4f9670: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4f9680;
    r2 = DYCallSDK(objc_enumerationMutation, g_data_0x891b88);
    r3 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"class");
    if (!DYCallSDK(NSClassFromString, r3)) goto label_0x4f96ac;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, r3), @"class");
    if ((r4 & 1)) goto label_0x4f96c8;
    if ((0 + 1) < r1) goto label_0x4f9674;
    r5 = DYMsg(g_data_0x891b88, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x4f9670;

label_0x4f96c0: ;
    goto label_0x4f96cc;
    if (stack_chk_guard != v8) goto label_0x4f9700;
    return 0;

label_0x4f96e8: ;
    r6 = DYCallSDK(dispatch_once, 0x891b90, __global_block_0x4f9d08);
    goto label_0x4f964c;

label_0x4f9700: ;

label_0x4f964c: ;
label_0x4f9674: ;
label_0x4f9680: ;
label_0x4f96ac: ;
label_0x4f96c8: ;
label_0x4f96cc: ;
    return (DYVal)DYVal();
}

// [0x4f9704..0x4f9904]
DYVal hook_or_fn_0x4f9704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    if (g_data_0x891ba0 != -1) goto label_0x4f98e8;

label_0x4f9740: ;
    r1 = hook_or_fn_0x4f82d0(arg3);
    r2 = DYMsg((0x891d38 + (arg3 << 3))[0x2d0], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r2) goto label_0x4f97f4;

label_0x4f977c: ;
    if ((*DYVal(v8)) == (*(0x891d38 + (arg3 << 3)))) goto label_0x4f978c;
    r3 = DYCallSDK(objc_enumerationMutation, (0x891d38 + (arg3 << 3))[0x2d0]);

label_0x4f978c: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r5 = DYMsg(r4, @selector(isEqual:), arg2);
    if ((r5 & 1)) goto label_0x4f97dc;
    r6 = hook_or_fn_0x4f87ac(v8[0], @"raw", arg2);
    r7 = DYMsg(r6, @selector(isEqual:), arg0);
    if ((0 + 1) < r2) goto label_0x4f9780;
    r8 = DYMsg((0x891d38 + (arg3 << 3))[0x2d0], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r8) goto label_0x4f977c;
    goto label_0x4f97f8;

label_0x4f97f4: ;
    r9 = DYMsg(arg0, @selector(length));
    if (!r9) goto label_0x4f9864;
    if ((0 & 1)) goto label_0x4f9824;
    r10 = DYMsg(g_data_0x891b98, @selector(containsObject:), arg0);
    if (!r10) goto label_0x4f9870;
    r11 = DYMsg(arg1, @selector(length));
    if (!r11) goto label_0x4f9870;
    r12 = DYMsg(arg1, @selector(isEqualToString:), arg0);
    if ((r12 & 1)) goto label_0x4f9870;
    r13 = DYMsg(arg0, @selector(stringByAppendingFormat:), @"｜%@");
    goto label_0x4f986c;
    r14 = DYMsg(arg1, @selector(length));
    if (r14 < 25) goto label_0x4f98b4;
    r15 = DYMsg(arg1, @selector(substringToIndex:), 24);
    r16 = DYMsg(r15, @selector(stringByAppendingString:), @"…");
    r17 = DYMsg(r16, @selector(length));
    if (stack_chk_guard != 0x891000) goto label_0x4f9900;
    return ((r17 == 0) ? DYVal(0 ) : DYVal(r16));

label_0x4f98e8: ;
    r18 = DYCallSDK(dispatch_once, 0x891ba0, __global_block_0x4f9ccc);
    goto label_0x4f9740;

label_0x4f9900: ;

label_0x4f9780: ;
label_0x4f97dc: ;
label_0x4f97f8: ;
label_0x4f9824: ;
label_0x4f9864: ;
label_0x4f986c: ;
label_0x4f9870: ;
label_0x4f98b4: ;
    return (DYVal)DYVal();
}

// [0x4f9904..0x4f99c8] // Refs: AWEFeedTemplateAnchorViewV2
DYVal hook_or_fn_0x4f9904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEFeedTemplateAnchorViewV2"), v30, arg3);
    if (!(r1 & 1)) goto label_0x4f9940;
    goto label_0x4f99ac;

label_0x4f9940: ;
    if (!arg1) goto label_0x4f99a0;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4f999c;

label_0x4f9964: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4f9974;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4f9904((*DYVal(v8))[0], (arg1 - 1));
    if (r5) goto label_0x4f99a8;
    if ((0 + 1) < r3) goto label_0x4f9968;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4f9964;

label_0x4f99a0: ;
    goto label_0x4f99ac;
    if (stack_chk_guard != v8) goto label_0x4f99c4;
    return v0;

label_0x4f99c4: ;

label_0x4f9968: ;
label_0x4f9974: ;
label_0x4f999c: ;
label_0x4f99a8: ;
label_0x4f99ac: ;
    return (DYVal)DYVal();
}

// [0x4f99c8..0x4f9a30] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x4f99c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x4f95d0(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4f9a1c;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r1, @selector(stringByTrimmingCharactersInSet:), r4);
    goto label_0x4f9a20;

label_0x4f9a1c: ;
    return 0;

label_0x4f9a20: ;
    return (DYVal)DYVal();
}

// [0x4f9a30..0x4f9aac]
DYVal hook_or_fn_0x4f9a30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4f9bd8(arg0, @[@"titleModel", @"content"], arg2, arg3);
    r2 = hook_or_fn_0x4f9bd8(arg0, @[@"descModel", @"content"], arg2, arg3);
    r3 = hook_or_fn_0x4f9704(r1, r2, arg1, 0);
    return r3;
}

// [0x4f9aac..0x4f9bd8] // Refs: NSDictionary
DYVal hook_or_fn_0x4f9aac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40, local_0x50, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4f82d0(arg0, arg1, arg2, v30);
    r2 = DYMsg((0x891d38 + (arg0 << 3))[0x2f0], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x60, 16);
    if (!r2) goto label_0x4f9b48;

label_0x4f9afc: ;
    if ((*DYVal(v8)) == g_data_0x891d38) goto label_0x4f9b0c;
    r3 = DYCallSDK(objc_enumerationMutation, (0x891d38 + (arg0 << 3))[0x2f0]);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r5 = DYMsg(r4, @selector(isEqual:), arg1);
    if ((r5 & 1)) goto label_0x4f9bb8;
    if ((0 + 1) < r2) goto label_0x4f9b00;
    r6 = DYMsg((0x891d38 + (arg0 << 3))[0x2f0], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x60, 16);
    if (r6) goto label_0x4f9afc;

label_0x4f9b48: ;
    r7 = DYMsg((0x891d38 + (arg0 << 3))[0x2f0], @selector(count));
    if (r7 < 32) goto label_0x4f9b6c;
    r8 = DYMsg((0x891d38 + (arg0 << 3))[0x2f0], @selector(removeObjectAtIndex:), 0);

label_0x4f9b6c: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x40, 2);
    r10 = DYMsg((0x891d38 + (arg0 << 3))[0x2f0], @selector(addObject:), r9);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4f9bd4;
    return arg1;

label_0x4f9bd4: ;

label_0x4f9b00: ;
label_0x4f9b0c: ;
label_0x4f9bb8: ;
    return (DYVal)DYVal();
}

// [0x4f9bd8..0x4f9ccc] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x4f9bd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4f9c60;

label_0x4f9c10: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4f9c24;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x4f9c24: ;
    r3 = hook_or_fn_0x4f95d0(arg0, v8[0]);
    if (!r3) goto label_0x4f9c98;
    if ((0 + 1) < r1) goto label_0x4f9c18;
    r4 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x4f9c10;
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r3, r5, &local_0x0, &local_0x48);
    if (!(r6 & 1)) goto label_0x4f9ca4;
    r7 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r8 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r7);
    goto label_0x4f9ca8;

label_0x4f9c98: ;
    goto label_0x4f9ca8;

label_0x4f9ca4: ;
    if (stack_chk_guard != v8) goto label_0x4f9cc8;
    return 0;

label_0x4f9cc8: ;

label_0x4f9c18: ;
label_0x4f9c60: ;
label_0x4f9ca8: ;
    return (DYVal)DYVal();
}

// [0x4f9ccc..0x4f9d08] // GlobalBlock struct @ 0x751a60 | Refs: NSSet
DYVal __global_block_invoke_0x4f9ccc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"视频", @"图文", @"直播", @"文章", @"长文章", @"音频", @"合集", @"热点", @"相关搜索", @"相关视频"]);
    g_data_0x891b98 = r1;
    return g_data_0x891b98;
}

// [0x4f9d08..0x4f9d20] // GlobalBlock struct @ 0x751a40
DYVal __global_block_invoke_0x4f9d08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x891b88 = @[@{@"class": @"AWEPlayInteractionLearnMoreLynxTopElement", @"name": @"推广卡片"}];
    return g_data_0x891b88;
}

// [0x4f9d20..0x4fa1b8] // Refs: NSDictionary, NSNumber, NSUserDefaults
DYVal hook_or_fn_0x4f9d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x10, local_0x18, local_0x28;
    DYVal stack_chk_guard, v21, v3;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x4f9e88;
    r2 = hook_or_fn_0x4f8e7c(arg0, &local_0x10, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4f9e88;
    r3 = hook_or_fn_0x4f810c(v21, &local_0x10, arg2, arg3);
    r4 = hook_or_fn_0x02c5e4(r3, &local_0x10, arg2, arg3);
    if (r4) goto label_0x4f9e8c;
    r5 = hook_or_fn_0x4f8f98(arg0, v21, arg2, arg3);
    if (!r5) goto label_0x4f9e88;
    r6 = DYMsg(r5, @selector(recorded));
    if ((r6 & 1)) goto label_0x4f9e88;
    r7 = hook_or_fn_0x4f82d0(v21, v21, arg2, arg3);
    r8 = DYMsg(r5, @selector(identifier));
    r9 = DYMsg((0x891d38 + (v21 << 3))[0x2c0], @selector(objectForKeyedSubscript:), r8);
    if (r9) goto label_0x4f9e80;
    r10 = DYMsg(r5, @selector(legacy));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x4f9ea0;
    r12 = DYMsg(r5, @selector(legacy));
    r13 = DYMsg((0x891d38 + (v21 << 3))[0x2e0], @selector(objectForKeyedSubscript:), r12);
    if (!r13) goto label_0x4f9ea4;
    r14 = DYMsg(r5, @selector(legacy));
    r15 = DYMsg((0x891d38 + (v21 << 3))[0x2e0], @selector(objectForKeyedSubscript:), r14);
    r16 = DYMsg(r5, @selector(identifier));
    r17 = DYMsg((0x891d38 + (v21 << 3))[0x2c0], @selector(setObject:forKeyedSubscript:), r15, r16);
    r18 = DYMsg(r5, @selector(setRecorded:), 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4fa1b4;
    return arg0;

label_0x4f9ea4: ;
    r19 = DYMsg(r5, @selector(rawTitle));
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x4f9ec4;
    goto label_0x4f9ef4;

label_0x4f9ec4: ;
    r21 = DYMsg(r5, @selector(legacy));
    r22 = hook_or_fn_0x4f8900(r21);
    if (!r22) goto label_0x4fa18c;

label_0x4f9ef4: ;
    r23 = hook_or_fn_0x02c6b4(arg0);
    r24 = DYMsg(r23, @selector(isDisplaying));
    if (!r24) goto label_0x4fa184;
    r25 = DYMsg(r23, @selector(isPreload));
    if ((r25 & 1)) goto label_0x4fa184;
    r26 = hook_or_fn_0x4cf51c(arg0);
    if ((r26 & 1)) goto label_0x4fa184;
    r27 = DYMsg(r23, @selector(viewIfLoaded));
    r28 = DYMsg(r27, @selector(isHidden));
    if ((r28 & 1)) goto label_0x4fa180;
    r29 = DYMsg(r27, @selector(alpha));
    if (d0 > 0.01) goto label_0x4fa180;
    r30 = DYMsg(r27, @selector(bounds));
    r31 = DYMsg(arg0, @selector(window));
    r32 = DYMsg(r27, @selector(convertRect:toView:), r31, v3);
    r33 = DYMsg(arg0, @selector(window));
    r34 = DYMsg(r33, @selector(bounds));
    r35 = DYCallSDK(CGRectIntersectsRect, r34, r31);
    if (!r35) goto label_0x4fa180;
    r36 = DYMsg((0x891d38 + (v21 << 3))[0x2d0], @selector(count));
    if (r36 > 0x1ff) goto label_0x4fa180;
    r37 = DYMsg(r5, @selector(identifier));
    r38 = DYMsg(r5, @selector(group));
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r38);
    r40 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x28, &local_0x18, 2);
    r41 = DYMsg(r40, @selector(mutableCopy));
    r42 = DYMsg(r5, @selector(rawTitle));
    r43 = DYMsg(r42, @selector(length));
    if (!r43) goto label_0x4fa068;
    r44 = DYMsg(r5, @selector(rawTitle));
    r45 = DYMsg(r41, @selector(setObject:forKeyedSubscript:), r44, @"raw");

label_0x4fa068: ;
    r46 = DYMsg(r5, @selector(legacy));
    r47 = DYMsg(r46, @selector(length));
    if (!r47) goto label_0x4fa100;
    r48 = DYMsg(r5, @selector(legacy));
    r49 = DYMsg(r41, @selector(setObject:forKeyedSubscript:), r48, @"legacy");
    r50 = DYMsg(r5, @selector(legacy));
    r51 = DYMsg((0x891d38 + (v21 << 3))[0x2e0], @selector(objectForKeyedSubscript:), r50);
    if (r51) goto label_0x4fa100;
    r52 = DYMsg(r5, @selector(legacy));
    r53 = DYMsg((0x891d38 + (v21 << 3))[0x2e0], @selector(setObject:forKeyedSubscript:), r41, r52);

label_0x4fa100: ;
    r54 = DYMsg((0x891d38 + (v21 << 3))[0x2d0], @selector(addObject:), r41);
    r55 = DYMsg(r5, @selector(identifier));
    r56 = DYMsg((0x891d38 + (v21 << 3))[0x2c0], @selector(setObject:forKeyedSubscript:), r41, r55);
    r57 = DYMsg(r5, @selector(setRecorded:), 1);
    r58 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r59 = DYMsg((0x891d38 + (v21 << 3))[0x2d0], @selector(copy));
    r60 = hook_or_fn_0x4f81cc(r15, 1, r55);
    r61 = DYMsg(r58, @selector(setObject:forKey:), r59, r60);
    goto label_0x4f9e88;

label_0x4fa18c: ;
    r62 = DYMsg(r5, @selector(identifier));
    r63 = hook_or_fn_0x4f9aac(r60, r62, @"没有可用名称");
    goto label_0x4f9e7c;

label_0x4fa1b4: ;

label_0x4f9e7c: ;
label_0x4f9e80: ;
label_0x4f9e88: ;
label_0x4f9e8c: ;
label_0x4f9ea0: ;
label_0x4fa180: ;
label_0x4fa184: ;
    return (DYVal)DYVal();
}

// [0x4fa20c..0x4fa36c] // Refs: UIStackView
DYVal hook_or_fn_0x4fa20c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = (g_data_0x891bb0)(arg0, arg1, arg2, v30);
    if (!arg2) goto label_0x4fa358;
    r2 = DYMsg(@[@"leftContainerView", @"bottomContainerView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r2) goto label_0x4fa31c;

label_0x4fa25c: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x891bb0))) goto label_0x4fa274;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"leftContainerView", @"bottomContainerView"]);

label_0x4fa274: ;
    r4 = hook_or_fn_0x4f95d0(arg0, v8[0]);
    r5 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x4fa2f8;
    r7 = DYMsg(r4, @selector(arrangedSubviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r8) goto label_0x4fa2f4;

label_0x4fa2c0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4fa2d0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x4fa2d0: ;
    r10 = hook_or_fn_0x4f9d20(v8[0]);
    if ((0 + 1) < r8) goto label_0x4fa2c4;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r11) goto label_0x4fa2c0;
    if ((0 + 1) < r2) goto label_0x4fa260;
    r12 = DYMsg(@[@"leftContainerView", @"bottomContainerView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r12) goto label_0x4fa25c;
    r13 = DYMsg(arg0, @selector(bottomContainerView));
    r14 = hook_or_fn_0x4fe410(r13, &local_0x40, (v29 - 0xe0));
    if (stack_chk_guard != v8) goto label_0x4fa368;
    return r13;
    if (stack_chk_guard != v8) goto label_0x4fa368;
    return r13;

label_0x4fa368: ;

label_0x4fa260: ;
label_0x4fa2c4: ;
label_0x4fa2f4: ;
label_0x4fa2f8: ;
label_0x4fa31c: ;
label_0x4fa358: ;
    return (DYVal)DYVal();
}

// [0x4fa3d8..0x4fa42c]
DYVal hook_or_fn_0x4fa3d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DKSettingsRegisterItemBlock(arg1, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x4fa42c..0x4fa658] // Keys: DYInsPlaybackBottomBarTransparent | Refs: DKSettingsValue, NSMutableArray
DYVal hook_or_fn_0x4fa42c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x20, local_0x68, local_0x90;
    DYVal stack_chk_guard, v19, v30, v8;
    r1 = hook_or_fn_0x4fa658(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x4c2740(v19, r1, 0, &local_0x68);
    r3 = hook_or_fn_0x4f810c(arg0[0x28], r1, 0, &local_0x68);
    r4 = DYMsg(objc_getClass("DKSettingsValue"), @selector(integerWithKey:minimum:maximum:), r3, 0, 2);
    r5 = hook_or_fn_0x4f816c(arg0[0x28], r1, r3, 0);
    r6 = DYMsg(objc_getClass("DKSettingsValue"), @selector(integerMapWithPrefix:minimum:maximum:), r5, 0, 2);
    r7 = hook_or_fn_0x4f819c(arg0[0x28], r1, r5, 0);
    r8 = DYMsg(objc_getClass("DKSettingsValue"), @selector(stringMapWithPrefix:maxWidth:), r7, 24);
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObjects:), r4);
    if (arg0[0x28] != 1) goto label_0x4fa594;
    r10 = DYMsg(objc_getClass("DKSettingsValue"), @selector(boolWithKey:), @"DYInsPlaybackBottomBarTransparent");
    r11 = DYMsg(r9, @selector(addObject:), r10);
    r12 = hook_or_fn_0x4f86e0(arg0[0x28], r1, r10, 24);
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x90, 16);
    if (!r13) goto label_0x4fa610;

label_0x4fa5bc: ;

label_0x4fa5c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4fa5d0;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x4fa5d0: ;
    r15 = DYMsg(objc_getClass("DKSettingsValue"), @selector(integerWithKey:minimum:maximum:), v8[0], 0, 2);
    r16 = DYMsg(r9, @selector(addObject:), r15);
    if ((0 + 1) < r13) goto label_0x4fa5c0;
    r17 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x90, 16);
    if (r17) goto label_0x4fa5bc;
    r18 = hook_or_fn_0x4c30d4(r2, &local_0x20, &local_0x90);
    r19 = DKSettingsAttachOnChangeBlock(r18, __global_block_0x4fabb4, &local_0x20, &local_0x90);
    if (stack_chk_guard != v8) goto label_0x4fa654;
    return r2;

label_0x4fa654: ;

label_0x4fa594: ;
label_0x4fa610: ;
    return (DYVal)DYVal();
}

// [0x4fa658..0x4fa688]
DYVal hook_or_fn_0x4fa658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((arg0 == 0) ? DYVal(@"昵称上方标签" ) : DYVal(@"底部相关栏目"));
}

// [0x4fa688..0x4fabb4] // Keys: DYInsPlaybackAnchorRenamePage, DYInsPlaybackBottomBarRenamePage, DYInsPlaybackBottomBarTransparent | Refs: NSArray, NSMutableArray
DYVal hook_or_fn_0x4fa688(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal tmp40;
    DYVal local_0x108, local_0x110, local_0x58, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8, v9;
    r1 = hook_or_fn_0x4f810c(arg0[0x20], v30, arg2, arg3);
    r2 = hook_or_fn_0x4c37e0(r1, ((arg0[0x20] == 0) ? DYVal(@"全部昵称上方标签" ) : DYVal(@"全部底栏相关")), @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, ((arg0[0x20] == 0) ? DYVal(@"全部昵称上方标签" ) : DYVal(@"全部底栏相关")), @[@"显示", @"隐藏", @"移除"], arg3);
    r4 = hook_or_fn_0x4fabb8(r3, @"ic_eyeslash_outlined_20", @[@"显示", @"隐藏", @"移除"], arg3);
    r5 = DKSettingsAttachOnChangeBlock(r2, __global_block_0x4fb04c, @[@"显示", @"隐藏", @"移除"], arg3);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x70), 1);
    if (arg0[0x20] != 1) goto label_0x4fa7e8;
    r8 = DKMakeSwitchSettingItem(@"DYInsPlaybackBottomBarTransparent", @"底部相关背景透明", @"去掉相关搜索、合集、热点等全部底部相关栏目的背景和内部底色，只保留文字与图标；点击区域不变。", 1);
    r9 = hook_or_fn_0x4fabb8(r8, @"ic_rectangleonrectangleup_outlined_20", @"去掉相关搜索、合集、热点等全部底部相关栏目的背景和内部底色，只保留文字与图标；点击区域不变。", 1);
    r10 = DKSettingsAttachOnChangeBlock(r8, __global_block_0x4fb048, @"去掉相关搜索、合集、热点等全部底部相关栏目的背景和内部底色，只保留文字与图标；点击区域不变。", 1);
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 1);
    goto label_0x4fa7ec;
    r12 = DYMsg(r7, @selector(arrayByAddingObjectsFromArray:), NSArray0__struct);
    r13 = hook_or_fn_0x4bf510(@"统一设置", 0, r12, 1);
    r14 = DYMsg(r6, @selector(addObject:), r13);
    r15 = hook_or_fn_0x4f8860(arg0[0x20], 0, r13, 1);
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (!r16) goto label_0x4fab3c;

label_0x4fa868: ;

label_0x4fa86c: ;
    if ((*DYVal(v8)) == v9) goto label_0x4fa87c;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x4fa87c: ;
    r18 = hook_or_fn_0x4f8aa8(v8[0]);
    r19 = hook_or_fn_0x4fabf0(arg0[0x20], r18);
    r20 = DYMsg(r19, @selector(count));
    if (!r20) goto label_0x4faa38;
    r21 = DYMsg(r19, @selector(count));
    r22 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r21);
    r23 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x110, 16);
    if (!r23) goto label_0x4fa9e0;

label_0x4fa8e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4fa8f8;
    r24 = DYCallSDK(objc_enumerationMutation, r19);

label_0x4fa8f8: ;
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r26 = hook_or_fn_0x4f81fc(arg0[0x20], r25, @"id");
    r27 = hook_or_fn_0x4f8c50(arg0[0x20], v8[0], @"id");
    r28 = hook_or_fn_0x4c37e0(r26, ((r27 == 0) ? DYVal(r25 ) : DYVal(r27)), @[@"显示", @"隐藏", @"移除"]);
    r29 = hook_or_fn_0x4c30b8(r28, ((r27 == 0) ? DYVal(r25 ) : DYVal(r27)), @[@"显示", @"隐藏", @"移除"]);
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"icon");
    r31 = hook_or_fn_0x4fabb8(r28, r30, @"icon");
    r32 = DKSettingsAttachOnChangeBlock(r28, __global_block_0x4fb044, @"icon");
    r33 = DYMsg(r22, @selector(addObject:), r28);
    if ((0 + 1) < r23) goto label_0x4fa8ec;
    r34 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x110, 16);
    if (r34) goto label_0x4fa8e8;

label_0x4fa9e0: ;
    r35 = DYMsg(r22, @selector(count));
    r36 = hook_or_fn_0x4fac98(v8[0]);
    r37 = hook_or_fn_0x4bf510(r36, 0, r22);
    r38 = DYMsg(r25, @selector(addObject:), r37);
    if ((r22 + 1) < r16) goto label_0x4fa86c;
    r39 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (r39) goto label_0x4fa868;
    if (!(r35 + @selector(iconOnlyMode))) goto label_0x4fab40;
    tmp40 = ((arg0[0x20] == 0) ? DYVal(@"DYInsPlaybackAnchorRenamePage" ) : DYVal(@"DYInsPlaybackBottomBarRenamePage"));
    r41 = hook_or_fn_0x4c2740(tmp40, @"重命名已收录类型", 0, &local_0x58);
    r42 = hook_or_fn_0x4c30b8(r41, @"重命名已收录类型", 0, &local_0x58);
    r43 = hook_or_fn_0x4fabb8(r42, @"ic_pensketch_outlined_20", 0, &local_0x58);
    r44 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x108, 1);
    r45 = hook_or_fn_0x4bf510(@"名称", 0, r44, 1);
    r46 = DYMsg(r25, @selector(addObject:), r45);
    goto label_0x4fab60;

label_0x4fab40: ;
    r47 = DYMsg(@"尚未收录类型，先浏览带有此类入口的作品，再回到这里配置。\n", @selector(stringByAppendingString:), @"浏览作品时自动收录遇到的类型；未遇到的类型不会出现在列表中。顶部选择隐藏或移除时，下面所有分区一起生效并暂停收录，恢复显示后按各项原选择处理。");

label_0x4fab60: ;
    r48 = hook_or_fn_0x4fa658(arg0[0x20]);
    r49 = hook_or_fn_0x4c5054(arg2, r48, r47, r25);
    if (stack_chk_guard != v8) goto label_0x4fabb0;
    return arg2;

label_0x4fabb0: ;

label_0x4fa7e8: ;
label_0x4fa7ec: ;
label_0x4fa8ec: ;
label_0x4faa38: ;
label_0x4fab3c: ;
    return (DYVal)DYVal();
}

// [0x4fabb4..0x4fabb8] // GlobalBlock struct @ 0x751aa0
DYVal __global_block_invoke_0x4fabb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fba0c(arg0, arg1, arg2, arg3);
}

// [0x4fabb8..0x4fabf0]
DYVal hook_or_fn_0x4fabb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x4fabe0;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x4fabe0;
    r2 = DYMsg(arg0, @selector(setSvgIconImageName:), arg1);
    return arg0;

label_0x4fabe0: ;
    return (DYVal)DYVal();
}

// [0x4fabf0..0x4fac98] // Refs: NSMutableArray
DYVal hook_or_fn_0x4fabf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x4f82d0(arg0, arg1, v30, arg3);
    r3 = DYMsg((0x891d38 + (arg0 << 3))[0x2d0], @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x4fac7c;

label_0x4fac44: ;
    if ((*DYVal(v8)) == (*(0x891d38 + (arg0 << 3)))) goto label_0x4fac54;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x4f8aa8((*DYVal(v8))[0]);
    if (r6 != arg1) goto label_0x4fac68;
    r7 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x4fac48;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x4fac44;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4fac94;
    return r1;

label_0x4fac94: ;

label_0x4fac48: ;
label_0x4fac54: ;
label_0x4fac68: ;
label_0x4fac7c: ;
    return (DYVal)DYVal();
}

// [0x4fac98..0x4fad34] // Refs: NSString
DYVal hook_or_fn_0x4fac98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"title");
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"title", arg3);
    if (!(r3 & 1)) goto label_0x4facfc;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"title");
    goto label_0x4fad04;

label_0x4facfc: ;
    r5 = DYMsg(@"", @selector(length));
    return ((r5 == 0) ? DYVal(@"已收录类型" ) : DYVal(@""));

label_0x4fad04: ;
    return (DYVal)DYVal();
}

// [0x4fad34..0x4fb044] // Refs: DAITheme, NSMutableArray
DYVal hook_or_fn_0x4fad34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8, v9;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x4f8860(arg0[0x20], v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r3) goto label_0x4fafc0;

label_0x4fada0: ;

label_0x4fada4: ;
    if ((*DYVal(v8)) == v9) goto label_0x4fadb4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4fadb4: ;
    r5 = hook_or_fn_0x4f8aa8(v8[0]);
    r6 = hook_or_fn_0x4fabf0(arg0[0x20], r5);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x4faf9c;
    r8 = DYMsg(r6, @selector(count));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r8);
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (!r10) goto label_0x4faf50;

label_0x4fae20: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4fae30;
    r11 = DYCallSDK(objc_enumerationMutation, r6);

label_0x4fae30: ;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"raw");
    r14 = hook_or_fn_0x4f8b24(arg0[0x20], r12, @"raw");
    r15 = DYMsg(r13, @selector(length));
    if (!r15) goto label_0x4fae90;
    goto label_0x4faeac;
    r16 = hook_or_fn_0x4f8c50(arg0[0x20], v8[0], @"raw");
    r17 = hook_or_fn_0x4f8c50(arg0[0x20], v8[0], @"raw");
    r18 = hook_or_fn_0x4c2910(r14, ((r17 == 0) ? ((r16 == 0) ? DYVal(r12 ) : DYVal(r16)) : r17), ((r16 == 0) ? DYVal(r12 ) : DYVal(r16)), @"留空后恢复抖音默认名称。");
    r19 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"icon");
    r20 = hook_or_fn_0x4fabb8(r18, r19, @"icon", @"留空后恢复抖音默认名称。");
    r21 = DYMsg(r9, @selector(addObject:), r18);
    if ((0 + 1) < r10) goto label_0x4fae24;
    r22 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (r22) goto label_0x4fae20;
    r23 = hook_or_fn_0x4fac98(v8[0], r19, &local_0x60, &local_0xe0);
    r24 = hook_or_fn_0x4bf510(r23, 0, r9, &local_0xe0);
    r25 = DYMsg(r18, @selector(addObject:), r24);
    if ((0 + 1) < r3) goto label_0x4fada4;
    r26 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r26) goto label_0x4fada0;
    r27 = DYMsg(r18, @selector(count));
    if (!r27) goto label_0x4fafec;
    r28 = hook_or_fn_0x4c5054(arg2, @"重命名已收录类型", @"这里只改显示名称，不影响显示 / 隐藏 / 移除的档位；名称会跟随备份恢复。", r18);
    goto label_0x4fb020;

label_0x4fafec: ;
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg2, @"tray", @"尚未收录类型", @"先浏览带有这类入口的作品，再回来命名。", @"好", 0, @selector(iconOnlyMode), v9);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4fb040;
    return arg2;

label_0x4fb040: ;

label_0x4fae24: ;
label_0x4fae90: ;
label_0x4faeac: ;
label_0x4faf50: ;
label_0x4faf9c: ;
label_0x4fafc0: ;
label_0x4fb020: ;
    return (DYVal)DYVal();
}

// [0x4fb044..0x4fb048] // GlobalBlock struct @ 0x751b10
DYVal __global_block_invoke_0x4fb044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fba0c(arg0, arg1, arg2, arg3);
}

// [0x4fb048..0x4fb04c] // GlobalBlock struct @ 0x751b30
DYVal __global_block_invoke_0x4fb048(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fba0c(arg0, arg1, arg2, arg3);
}

// [0x4fb04c..0x4fb050] // GlobalBlock struct @ 0x751af0
DYVal __global_block_invoke_0x4fb04c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fba0c(arg0, arg1, arg2, arg3);
}

// [0x4fb1a0..0x4fb1d4]
DYVal hook_or_fn_0x4fb1a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4fb784(arg0, arg2, arg2, arg3);
    r2 = (g_data_0x891bd0)(arg0, arg1, r1, arg3);
    return hook_or_fn_0x4fb710(arg0, arg1, r1, arg3);
}

// [0x4fb1d4..0x4fb208]
DYVal hook_or_fn_0x4fb1d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4fb784(arg0, arg2, arg2, arg3);
    r2 = (g_data_0x891be0)(arg0, arg1, r1, arg3);
    return hook_or_fn_0x4fb710(arg0, arg1, r1, arg3);
}

// [0x4fb208..0x4fb23c]
DYVal hook_or_fn_0x4fb208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4fb784(arg0, arg2, arg2, arg3);
    r2 = (g_data_0x891bf0)(arg0, arg1, r1, arg3);
    return hook_or_fn_0x4fb710(arg0, arg1, r1, arg3);
}

// [0x4fb23c..0x4fb2cc]
DYVal hook_or_fn_0x4fb23c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = (g_data_0x891bf8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4fb5a8(arg0, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf8a, arg2, arg3);
    if (!r3) goto label_0x4fb298;
    goto label_0x4fb2a4;
    r4 = hook_or_fn_0x02d268(arg0, 0x88bf8a, arg2, arg3);
    if (r2) goto label_0x4fb2b0;
    if (!(d0 > 1)) goto label_0x4fb2c0;
    r5 = hook_or_fn_0x4fb670(arg0, r2, arg2, arg3);
    r6 = hook_or_fn_0x4fb710(arg0, r2, arg2, arg3);

label_0x4fb2c0: ;
    return r2;

label_0x4fb298: ;
label_0x4fb2a4: ;
label_0x4fb2b0: ;
    return (DYVal)DYVal();
}

// [0x4fb2cc..0x4fb300]
DYVal hook_or_fn_0x4fb2cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891c08)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4fdc94(arg0, __global_block_0x4fb4e8, arg2, arg3);
}

// [0x4fb300..0x4fb380] // Keys: DYInsPlaybackFullscreenMode | Refs: NSNumber
DYVal hook_or_fn_0x4fb300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf88, r1, 1);
    if ((arg2 & 1)) goto label_0x4fb370;
    r3 = hook_or_fn_0x02c5e4(@"DYInsPlaybackFullscreenMode", 0x88bf88, r1, g_data_0x891c18);
    return (g_data_0x891c18)(arg0, arg1, (r3 != 0), g_data_0x891c18);

label_0x4fb370: ;
    return (DYVal)DYVal();
}

// [0x4fb380..0x4fb400] // Refs: NSHashTable
DYVal hook_or_fn_0x4fb380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x891c20)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x4fb3f8;
    if (g_data_0x891bc0) goto label_0x4fb3e4;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891bc0 = r3;
    r4 = DYMsg(g_data_0x891bc0, @selector(addObject:), arg0);
    return hook_or_fn_0x4fb438(arg0, arg1, arg0, arg3);

label_0x4fb3f8: ;
    return v0;

label_0x4fb3e4: ;
    return (DYVal)DYVal();
}

// [0x4fb400..0x4fb438] // Keys: DYInsPlaybackFullscreenMode
DYVal hook_or_fn_0x4fb400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c5e4(@"DYInsPlaybackFullscreenMode", arg1, arg2, arg3);
    if (!r1) goto label_0x4fb424;
    return 0;

label_0x4fb424: ;
    return (g_data_0x891c30)(arg0, arg1, g_data_0x891c30);
}

// [0x4fb438..0x4fb494] // Keys: DYInsPlaybackFullscreenMode
DYVal hook_or_fn_0x4fb438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x02c5e4(@"DYInsPlaybackFullscreenMode", arg1, arg2, arg3);
    r2 = hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4fb494(arg0, arg1, arg2, arg3);
    r4 = DYMsg(arg0, @selector(isHidden));
    if (r4 == ((r1 != 2) ? r3 : (0 + 1))) goto label_0x4fb488;
    r5 = DYMsg(arg0, @selector(setHidden:), r3);

label_0x4fb488: ;
    return arg0;
}

// [0x4fb494..0x4fb4e8]
DYVal hook_or_fn_0x4fb494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf88, arg2, arg3);
    if (!r1) goto label_0x4fb4d0;
    r2 = DYMsg(r1, @selector(boolValue));
    goto label_0x4fb4d4;
    r3 = DYMsg(arg0, @selector(isHidden));
    return r3;

label_0x4fb4d0: ;
label_0x4fb4d4: ;
    return (DYVal)DYVal();
}

// [0x4fb4e8..0x4fb4ec] // GlobalBlock struct @ 0x751c30
DYVal __global_block_invoke_0x4fb4e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fb4ec(arg1, arg2, arg2, arg3);
}

// [0x4fb4ec..0x4fb5a8] // Refs: NSNumber
DYVal hook_or_fn_0x4fb4ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = hook_or_fn_0x02c5e4(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd63, arg2, arg3);
    if (r1 != 2) goto label_0x4fb580;
    if (r3) goto label_0x4fb570;
    r4 = DYMsg(arg0, @selector(isHidden));
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r4);
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd63, r5, 1);
    r7 = DYMsg(arg0, @selector(isHidden));
    if ((r7 & 1)) goto label_0x4fb598;
    r8 = DYMsg(arg0, @selector(setHidden:), 1);
    goto label_0x4fb598;

label_0x4fb580: ;
    if (!r3) goto label_0x4fb598;
    r9 = DYMsg(r3, @selector(boolValue));
    r10 = DYMsg(arg0, @selector(setHidden:), r9);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd63, 0, 1);
    return arg0;

label_0x4fb570: ;
label_0x4fb598: ;
    return (DYVal)DYVal();
}

// [0x4fb5a8..0x4fb670]
DYVal hook_or_fn_0x4fb5a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x30;
    r1 = hook_or_fn_0x4fd1f8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4fd0c8(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4fdb00(r2, &local_0x0, arg2, arg3);
    r4 = __Block_object_dispose(&local_0x30, 8, arg2, arg3);
    return g_data_0x4fb76c;
    r5 = __Block_object_dispose(&local_0x30, 8, arg2, arg3);
    r6 = __Unwind_Resume(g_data_0x4fb76c, 8, arg2, arg3);
    return (DYVal)DYVal();
}

// [0x4fb670..0x4fb710]
DYVal hook_or_fn_0x4fb670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg1) goto label_0x4fb6ac;
    r1 = hook_or_fn_0x02c5e4(arg1, arg1, arg2, arg3);
    goto label_0x4fb6b4;

label_0x4fb6ac: ;
    r2 = hook_or_fn_0x02d0ac(arg0);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf8a);
    r4 = hook_or_fn_0x4fb494(arg0, 0x88bf8a);
    if (0 == (r3 == 0)) goto label_0x4fb6fc;
    r5 = DYMsg(arg0, @selector(isHidden));
    if ((r3 == 0) == r5) goto label_0x4fb700;
    r6 = DYMsg(arg0, @selector(setHidden:), r4);
    return arg0;

label_0x4fb6b4: ;
label_0x4fb6fc: ;
label_0x4fb700: ;
    return (DYVal)DYVal();
}

// [0x4fb710..0x4fb73c]
DYVal hook_or_fn_0x4fb710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4fd1f8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4cf570(r1, arg1, arg2, arg3);
    return r1;
}

// [0x4fb73c..0x4fb740]
DYVal hook_or_fn_0x4fb73c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x4fb740..0x4fb744]
DYVal hook_or_fn_0x4fb740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x4fb744..0x4fb784]
DYVal hook_or_fn_0x4fb744(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (arg1 != arg0[0x20]) goto label_0x4fb778;
    *(arg0[0x28][0x8] + 0x28) = arg2;

label_0x4fb778: ;
    return arg2;
}

// [0x4fb784..0x4fb824] // Refs: NSNumber
DYVal hook_or_fn_0x4fb784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x4fb5a8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4fb7c8;
    r2 = hook_or_fn_0x02c5e4(r1, arg1, arg2, arg3);
    goto label_0x4fb7cc;

label_0x4fb7c8: ;

label_0x4fb7cc: ;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf88, r3, 1);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf8a, ((0 != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);
    return r1;
}

// [0x4fb824..0x4fb8f0]
DYVal hook_or_fn_0x4fb824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v21;
    r1 = hook_or_fn_0x4f8e7c(arg0, &local_0x8, arg2, arg3);
    if (!r1) goto label_0x4fb8a0;
    r2 = hook_or_fn_0x4f810c(v21, &local_0x8, arg2, arg3);
    r3 = hook_or_fn_0x02c5e4(r2, &local_0x8, arg2, arg3);
    if (r3) goto label_0x4fb8d8;
    r4 = hook_or_fn_0x4f8f98(arg0, v21, arg2, arg3);
    if (!r4) goto label_0x4fb8d0;
    r5 = DYMsg(r4, @selector(key));
    r6 = hook_or_fn_0x02c5e4(r5, v21, arg2, arg3);
    goto label_0x4fb8d4;
    r7 = hook_or_fn_0x4fd4dc(arg0, v21, arg2, arg3);
    if (!r7) goto label_0x4fb8c8;
    r8 = hook_or_fn_0x02c5e4(r7, v21, arg2, arg3);
    goto label_0x4fb8dc;

label_0x4fb8c8: ;
    goto label_0x4fb8dc;

label_0x4fb8d0: ;

label_0x4fb8d8: ;
    return 0;

label_0x4fb8a0: ;
label_0x4fb8d4: ;
label_0x4fb8dc: ;
    return (DYVal)DYVal();
}

// [0x4fb8f0..0x4fb930]
DYVal hook_or_fn_0x4fb8f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x02c5e4(arg2, arg1, arg2, arg3);
    if (r1 != 2) goto label_0x4fb924;
    r2 = hook_or_fn_0x4fb494(arg1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4fb924;
    r3 = DYMsg(arg0[0x20], @selector(addObject:), arg1);

label_0x4fb924: ;
    return arg1;
}

// [0x4fb930..0x4fb9fc] // Refs: UIStackView
DYVal hook_or_fn_0x4fb930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x4fb95c;
    r2 = DYMsg(arg1, @selector(containsObject:), arg0);
    if (!(r2 & 1)) goto label_0x4fb97c;

label_0x4fb95c: ;
    if (stack_chk_guard != v8) goto label_0x4fb9f8;
    return 0;

label_0x4fb97c: ;
    r3 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x4fb9e4;
    r5 = DYMsg(arg0, @selector(arrangedSubviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x4fb9f0;

label_0x4fb9b0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4fb9c0;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4fb930((*DYVal(v8))[0], arg1);
    if ((r8 & 1)) goto label_0x4fb9ec;
    if ((0 + 1) < r6) goto label_0x4fb9b4;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x4fb9b0;
    goto label_0x4fb9f0;

label_0x4fb9e4: ;
    goto label_0x4fb960;

label_0x4fb9ec: ;
    goto label_0x4fb960;

label_0x4fb9f8: ;

label_0x4fb960: ;
label_0x4fb9b4: ;
label_0x4fb9c0: ;
label_0x4fb9f0: ;
    return (DYVal)DYVal();
}

// [0x4fb9fc..0x4fba00] // GlobalBlock struct @ 0x751b90
DYVal __global_block_invoke_0x4fb9fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fb4ec(arg1, arg2, arg2, arg3);
}

// [0x4fba00..0x4fba0c] // GlobalBlock struct @ 0x751b70
DYVal __global_block_invoke_0x4fba00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fb670(arg1, arg2, arg2, arg3);
}

// [0x4fba0c..0x4fbb28] // Refs: NSThread
DYVal hook_or_fn_0x4fba0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x4fbaf8;
    r2 = DYMsg(g_data_0x891bc0, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (!r3) goto label_0x4fba88;

label_0x4fba5c: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4fba6c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4fb438((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x4fba60;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (r6) goto label_0x4fba5c;
    r7 = DYMsg(g_data_0x891bb8, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r8) goto label_0x4fbae4;

label_0x4fbab4: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4fbac4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(setNeedsLayout));
    r11 = DYMsg((*DYVal(v8))[0], @selector(layoutIfNeeded));
    if ((0 + 1) < r8) goto label_0x4fbab8;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r12) goto label_0x4fbab4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4fbb24;
    return r7;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4fbb24;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4fbb28, &local_0x0, &local_0x88);

label_0x4fbb24: ;

label_0x4fba60: ;
label_0x4fba6c: ;
label_0x4fba88: ;
label_0x4fbab8: ;
label_0x4fbac4: ;
label_0x4fbae4: ;
label_0x4fbaf8: ;
    return (DYVal)DYVal();
}

// [0x4fbb28..0x4fbb2c] // GlobalBlock struct @ 0x751bb0
DYVal __global_block_invoke_0x4fbb28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fba0c(arg0, arg1, arg2, arg3);
}

// [0x4fbb2c..0x4fbbc8]
DYVal hook_or_fn_0x4fbb2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(hasPrefix:), @"DYKillerPlayback");
    if (!(r1 & 1)) goto label_0x4fbb74;
    r2 = DYMsg(@"DYKillerPlayback", @selector(length));
    r3 = DYMsg(arg0, @selector(substringFromIndex:), r2);
    goto label_0x4fbb7c;

label_0x4fbb7c: ;
    r4 = DYMsg(arg0, @selector(hasSuffix:), @"Mode");
    if (!(r4 & 1)) goto label_0x4fbbac;
    r5 = DYMsg(arg0, @selector(length));
    r6 = DYMsg(arg0, @selector(substringToIndex:), (r5 - 4));
    goto label_0x4fbbb4;
    return arg0;

label_0x4fbb74: ;
label_0x4fbbac: ;
label_0x4fbbb4: ;
    return (DYVal)DYVal();
}

// [0x4fbbc8..0x4fbc88]
DYVal hook_or_fn_0x4fbbc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = DYMsg(arg1, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, v30);
    r3 = hook_or_fn_0x4fbb2c(arg2, arg1, arg2, v30);
    r4 = hook_or_fn_0x02c5e4(arg2, arg1, arg2, v30);
    r5 = DYMsg(arg1, @selector(isHidden));
    r6 = hook_or_fn_0x02d268(arg1, arg1, arg2, v30);
    r7 = DYMsg(arg0[0x20], @selector(appendFormat:), @"      子视图 %@ → %@(%@) hidden=%d 淡出=%.2.0f\n");
    return r2;
}

// [0x4fbc88..0x4fbd48]
DYVal hook_or_fn_0x4fbc88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = DYMsg(arg1, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, v30);
    r3 = hook_or_fn_0x4fbb2c(arg2, arg1, arg2, v30);
    r4 = hook_or_fn_0x02c5e4(arg2, arg1, arg2, v30);
    r5 = DYMsg(arg1, @selector(isHidden));
    r6 = hook_or_fn_0x02d268(arg1, arg1, arg2, v30);
    r7 = DYMsg(arg0[0x20], @selector(appendFormat:), @"      标签 %@ → %@(%@) hidden=%d 淡出=%.2.0f\n");
    return r2;
}

// [0x4fc05c..0x4fc0b4] // Refs: UIView
DYVal hook_or_fn_0x4fc05c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = (g_data_0x891c48)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    return r2;
}

// [0x4fc0b4..0x4fc0f0]
DYVal hook_or_fn_0x4fc0b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891c50)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4e08(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x501f38(r2, arg1, arg2, arg3);
    return r2;
}

// [0x4fc0f0..0x4fc14c]
DYVal hook_or_fn_0x4fc0f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = (g_data_0x891c58)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r2) goto label_0x4fc144;
    r3 = hook_or_fn_0x4e4e08(arg0, arg1, arg2, arg3);
    r4 = hook_or_fn_0x501f38(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x00c7a8(r3, arg1, arg2, arg3);
    r6 = hook_or_fn_0x4d51ec(r5, arg1, arg2, arg3);
    r7 = hook_or_fn_0x4ce020(r6, arg1, arg2, arg3);
    return hook_or_fn_0x015f5c(r7, arg1, arg2, arg3);

label_0x4fc144: ;
    return v0;
}

// [0x4fc14c..0x4fc204]
DYVal hook_or_fn_0x4fc14c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    r1 = (g_data_0x891c60)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r2) goto label_0x4fc18c;
    goto label_0x4fc1b4;

label_0x4fc18c: ;
    r3 = DYMsg(arg0, @selector(parentViewController));
    r4 = DYMsg(r3, @selector(transitionCoordinator));
    if (!r4) goto label_0x4fc1f0;
    *&local_0x28 = /* weak */ arg0;
    r5 = DYMsg(r4, @selector(notifyWhenInteractionChangesUsingBlock:), &local_0x0);

label_0x4fc1f0: ;
    return v0;
    r6 = __Unwind_Resume(v0);

label_0x4fc1b4: ;
    return (DYVal)DYVal();
}

// [0x4fc204..0x4fc254]
DYVal hook_or_fn_0x4fc204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x891c68)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r2) goto label_0x4fc24c;
    r3 = hook_or_fn_0x4e4e08(arg0, arg1, arg2, arg3);
    r4 = hook_or_fn_0x502afc(r3, arg1, arg2, arg3);
    return r3;

label_0x4fc24c: ;
    return v0;
}

// [0x4fc254..0x4fc2a4]
DYVal hook_or_fn_0x4fc254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30;
    r1 = hook_or_fn_0x4e4e58(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x501c4c(r1, arg0, v30, arg3);
    r3 = (g_data_0x891c78)(arg0, arg1, v30, arg3);
    return r1;
}

// [0x4fc2a4..0x4fc2cc]
DYVal hook_or_fn_0x4fc2a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891c88)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x501f38(arg0, arg1, arg2, arg3);
}

// [0x4fc2cc..0x4fc370]
DYVal hook_or_fn_0x4fc2cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    r1 = (g_data_0x891c90)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x4e4a18(arg0, arg1, v30, arg3);
    r3 = hook_or_fn_0x4e4be0(r2, arg1, v30, arg3);
    if (!(r3 & 1)) goto label_0x4fc360;
    r4 = DYMsg(r2, @selector(view));
    r5 = DYMsg(r4, @selector(superview));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, arg1, v30, arg3);
    r8 = DYCallSDK(CGRectGetMaxY, r7, arg1, v30, arg3);
    return r2;

label_0x4fc360: ;
    return (DYVal)DYVal();
}

// [0x4fc370..0x4fc3b4]
DYVal hook_or_fn_0x4fc370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891ca0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4ca4(arg0, @"IESIMInputLayoutComponent", arg2, arg3);
    r3 = hook_or_fn_0x501f38(r2, @"IESIMInputLayoutComponent", arg2, arg3);
    return r2;
}

// [0x4fc3b4..0x4fc3f0]
DYVal hook_or_fn_0x4fc3b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891cb0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4e58(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x501f38(r2, arg1, arg2, arg3);
    return r2;
}

// [0x4fc3f0..0x4fc42c]
DYVal hook_or_fn_0x4fc3f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891cc0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4e58(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x501f38(r2, arg1, arg2, arg3);
    return r2;
}

// [0x4fc42c..0x4fc468]
DYVal hook_or_fn_0x4fc42c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891cc8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4e58(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x501f38(r2, arg1, arg2, arg3);
    return r2;
}

// [0x4fc468..0x4fc4a4]
DYVal hook_or_fn_0x4fc468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891cd8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4e58(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x501f38(r2, arg1, arg2, arg3);
    return r2;
}

// [0x4fc4a4..0x4fc4e8]
DYVal hook_or_fn_0x4fc4a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891ce8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4ca4(arg0, @"IESIMInputLayoutComponent", arg2, arg3);
    r3 = hook_or_fn_0x501f38(r2, @"IESIMInputLayoutComponent", arg2, arg3);
    return r2;
}

// [0x4fc4e8..0x4fc524]
DYVal hook_or_fn_0x4fc4e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891cf8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4e58(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x501f38(r2, arg1, arg2, arg3);
    return r2;
}

// [0x4fc524..0x4fc54c]
DYVal hook_or_fn_0x4fc524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891d08)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4fc660(arg0, arg1, arg2, arg3);
}

// [0x4fc54c..0x4fc574]
DYVal hook_or_fn_0x4fc54c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891d10)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4fc660(arg0, arg1, arg2, arg3);
}

// [0x4fc574..0x4fc59c]
DYVal hook_or_fn_0x4fc574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891d18)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4fc660(arg0, arg1, arg2, arg3);
}

// [0x4fc59c..0x4fc5c4]
DYVal hook_or_fn_0x4fc59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891d20)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4fc660(arg0, arg1, arg2, arg3);
}

// [0x4fc5c4..0x4fc5ec]
DYVal hook_or_fn_0x4fc5c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891d28)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4fc660(arg0, arg1, arg2, arg3);
}

// [0x4fc5ec..0x4fc660] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4fc5ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x891d38)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4fc658;
    r3 = hook_or_fn_0x4e4e58(arg0, 26, 0, 0);
    r4 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), r3, 0);
    r5 = DYMsg(r4, @selector(followBoundsOfMaskedView:), arg0);
    return r3;

label_0x4fc658: ;
    return v0;
}

// [0x4fc660..0x4fc6fc] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4fc660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4fc6f0;
    r2 = hook_or_fn_0x4e4e58(arg0, 26, 0, 0);
    r3 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), r2, 0);
    if (!r3) goto label_0x4fc6e8;
    r4 = DYMsg(r3, @selector(syncing));
    if ((r4 & 1)) goto label_0x4fc6e8;
    r5 = hook_or_fn_0x4e4a18(r2, 26, r2, 0);
    r6 = hook_or_fn_0x4e4c30(r5, 26, r2, 0);
    if (!r6) goto label_0x4fc6e8;
    r7 = hook_or_fn_0x4fc6fc(r3, arg0, r2, 0);

label_0x4fc6f0: ;
    return arg0;

label_0x4fc6e8: ;
    return (DYVal)DYVal();
}

// [0x4fc6fc..0x4fc7a8]
DYVal hook_or_fn_0x4fc6fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"_backgroundColorView", @"_backgroundContainer", @"_blurView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4fc78c;

label_0x4fc738: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4fc748;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"_backgroundColorView", @"_backgroundContainer", @"_blurView"]);
    r3 = DYMsg((*DYVal(v8))[0], @selector(UTF8String));
    r4 = hook_or_fn_0x4e49b0(arg1, r3);
    r5 = DYMsg(arg0, @selector(clearBackingOfView:), r4);
    if ((0 + 1) < r1) goto label_0x4fc73c;
    r6 = DYMsg(@[@"_backgroundColorView", @"_backgroundContainer", @"_blurView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4fc738;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4fc7a4;
    return arg0;

label_0x4fc7a4: ;

label_0x4fc73c: ;
label_0x4fc748: ;
label_0x4fc78c: ;
    return (DYVal)DYVal();
}

// [0x4fc7a8..0x4fc808]
DYVal hook_or_fn_0x4fc7a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v0;
    r1 = DYMsg(arg1, @selector(isCancelled));
    if (!r1) goto label_0x4fc800;
    if (!*(arg0 + 0x20)) goto label_0x4fc7fc;
    r2 = DYMsg(*(arg0 + 0x20), @selector(isViewLoaded));
    if (!r2) goto label_0x4fc7fc;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);

label_0x4fc800: ;
    return v0;

label_0x4fc7fc: ;
    return (DYVal)DYVal();
}

// [0x4fc808..0x4fc838]
DYVal hook_or_fn_0x4fc808(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4e4e08(arg0[0x20], arg1, arg2, arg3);
    r2 = hook_or_fn_0x501f38(r1, arg1, arg2, arg3);
    return hook_or_fn_0x00c7a8(r1, arg1, arg2, arg3);
}

// [0x4fc838..0x4fc864]
DYVal hook_or_fn_0x4fc838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4e4e08(arg0[0x20], arg1, arg2, arg3);
    r2 = hook_or_fn_0x501f38(r1, arg1, arg2, arg3);
    return r1;
}

// [0x4fc864..0x4fc8cc] // GlobalBlock struct @ 0x751c50 | Keys: DYInsChatInputGlass, DYInsChatInputGlassClear
DYVal __global_block_invoke_0x4fc864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c4244(@"DYInsChatInputGlass", @"DYInsChatInputGlassClear", @"聊天页液态玻璃", __global_block_0x4fc8cc);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsChatInputGlassClear", @"聊天页液态玻璃", __global_block_0x4fc8cc);
    r3 = hook_or_fn_0x4c31b0(r2, @"DYInsChatInputGlassClear", @"聊天页液态玻璃", __global_block_0x4fc8cc);
    return r1;
}

// [0x4fc8cc..0x4fc97c] // GlobalBlock struct @ 0x751c70 | Keys: DYInsChatInputGlass, DYInsDYskinChatEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x4fc8cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsChatInputGlass");
    if (!r2) goto label_0x4fc968;
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinChatEnabled");
    if (!r3) goto label_0x4fc968;
    r4 = hook_or_fn_0x4c3bac(@"聊天页液态玻璃", @"DySkin 聊天页液态装扮", &local_0x28, &local_0x0);
    goto label_0x4fc970;

label_0x4fc968: ;
    r5 = hook_or_fn_0x4e4ed8();
    r6 = hook_or_fn_0x4b5278(r5);
    return r1;

label_0x4fc970: ;
    return (DYVal)DYVal();
}

// [0x4fc97c..0x4fc9c8] // Keys: DYInsDYskinChatEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x4fc97c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsDYskinChatEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setChatGlassEnabled:), 0);
    r5 = hook_or_fn_0x4e4ed8(r3, arg1, 0, @"DYInsDYskinChatEnabled");
    return hook_or_fn_0x4b5278(r5, arg1, 0, @"DYInsDYskinChatEnabled");
}

// [0x4fc9c8..0x4fca38] // Keys: DYInsChatInputGlass, DYInsChatInputGlassClear
DYVal hook_or_fn_0x4fc9c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsChatInputGlass");
    r2 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsChatInputGlassClear");
    r3 = DYMsg(@"DYInsChatInputGlass", @selector(stringByAppendingString:), @".DISeg");
    r4 = DYMsg(arg0[0x20], @selector(setInteger:forKey:), 0, r3);
    r5 = DYMsg(arg0[0x20], @selector(synchronize));
    r6 = hook_or_fn_0x4e4ed8(r5, arg1, 0, r3);
    return hook_or_fn_0x4b5278(r6, arg1, 0, r3);
}

// [0x4fca38..0x4fcaf0] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4fca38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x4fcac4;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(r3, @selector(superview));
    if (!r4) goto label_0x4fcac8;
    r5 = DYCallSDK(objc_getAssociatedObject, r4, 0x88bf8b, arg2, arg3);
    r6 = DYMsg(r5, @selector(boolValue));
    if (!r6) goto label_0x4fcac8;
    r7 = DYCallSDK(objc_setAssociatedObject, r4, 0x88bf8b, 0, 1);
    r8 = DYMsg(r4, @selector(setBackgroundColor:), 0);
    goto label_0x4fcac8;

label_0x4fcac4: ;
    r9 = hook_or_fn_0x038560(26, 0, 0);
    if (!r9) goto label_0x4fcadc;
    r10 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(removeStoreForOwner:), arg0);
    return arg0;

label_0x4fcac8: ;
label_0x4fcadc: ;
    return (DYVal)DYVal();
}

// [0x4fcaf0..0x4fcc08] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x4fcaf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(view));
    r2 = DYMsg(r1, @selector(superview));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x4fcbec;

label_0x4fcb50: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4fcb60;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x4fcb60: ;
    r6 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x4fcbd8;
    r8 = DYMsg(v8[0], @selector(effect));
    if (!r8) goto label_0x4fcbb8;
    r9 = DYMsg(r8, @selector(class));
    r10 = DYCallSDK(NSStringFromClass, r9, r6);
    r11 = DYMsg(r10, @selector(isEqualToString:), @"AWEUIDynamicBlurEffect");
    if ((r11 & 1)) goto label_0x4fcbc4;
    r12 = DYMsg(arg0, @selector(tracksBackingOfView:), v8[0]);
    if (!r12) goto label_0x4fcbd4;
    r13 = DYMsg(arg0, @selector(clearBackingOfView:), v8[0]);
    if ((0 + 1) < r4) goto label_0x4fcb54;
    r14 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r14) goto label_0x4fcb50;
    if (stack_chk_guard != v8) goto label_0x4fcc04;
    return arg0;

label_0x4fcc04: ;

label_0x4fcb54: ;
label_0x4fcbb8: ;
label_0x4fcbc4: ;
label_0x4fcbd4: ;
label_0x4fcbd8: ;
label_0x4fcbec: ;
    return (DYVal)DYVal();
}

// [0x4fcc08..0x4fccc8]
DYVal hook_or_fn_0x4fcc08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    if (!arg0) goto label_0x4fccb4;
    if (!arg1) goto label_0x4fccb4;
    r1 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if (!r1) goto label_0x4fcc8c;
    if (!arg0) goto label_0x4fcc84;
    r2 = DYMsg(arg0, @selector(isHidden));
    if ((r2 & 1)) goto label_0x4fcc94;
    r3 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.01) goto label_0x4fcc94;
    if (arg0 == arg1) goto label_0x4fcc9c;
    r4 = DYMsg(arg0, @selector(superview));
    if (r4) goto label_0x4fcc4c;

label_0x4fcc84: ;
    goto label_0x4fcca4;

label_0x4fcc8c: ;
    goto label_0x4fccb4;

label_0x4fcc94: ;
    goto label_0x4fcca0;

label_0x4fcc9c: ;

label_0x4fcca0: ;

label_0x4fcca4: ;
    return (0 != 0);

label_0x4fcc4c: ;
label_0x4fccb4: ;
    return (DYVal)DYVal();
}

// [0x4fccc8..0x4fcf74]
DYVal hook_or_fn_0x4fccc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v7, v8;
    r1 = hook_or_fn_0x4e49b0(arg1, "_panelsContainer", v30, arg3);
    r2 = DYMsg(@[@[@"IESIMInputEmoticonComponent", @"_emoticonView"], @[@"IESIMInputPlusComponent", @"_chatPanelView"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r2) goto label_0x4fcef0;

label_0x4fcd28: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4fcd38;
    r3 = DYCallSDK(objc_enumerationMutation, @[@[@"IESIMInputEmoticonComponent", @"_emoticonView"], @[@"IESIMInputPlusComponent", @"_chatPanelView"]]);

label_0x4fcd38: ;
    r4 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r5 = hook_or_fn_0x4e4ca4(arg1, r4, 0);
    r6 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r7 = DYMsg(r6, @selector(UTF8String));
    r8 = hook_or_fn_0x4e49b0(r5, r7, 1);
    r9 = hook_or_fn_0x4fcc08(r8, r1, 1);
    if (!r9) goto label_0x4fcdd8;
    r10 = DYMsg(r8, @selector(superview));
    if (r10 == r1) goto label_0x4fcdc8;
    goto label_0x4fcdd8;
    r11 = DYMsg(r8, @selector(bounds));
    r12 = DYCallSDK(CGRectIsEmpty, r11, r1, 1);
    if (!(r12 & 1)) goto label_0x4fcdfc;
    if ((0 + 1) < r2) goto label_0x4fcd2c;
    r13 = DYMsg(@[@[@"IESIMInputEmoticonComponent", @"_emoticonView"], @[@"IESIMInputPlusComponent", @"_chatPanelView"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r13) goto label_0x4fcd28;
    goto label_0x4fcf4c;

label_0x4fcdfc: ;
    r14 = DYMsg(arg0, @selector(clearBackingOfView:), r1);
    r15 = DYMsg(0, @selector(bounds));
    r16 = DYCallSDK(CGRectGetWidth, r15, r1);
    r17 = hook_or_fn_0x4fcf74(arg0, 0, 0);
    r18 = DYMsg(0, @selector(frame));
    r19 = DYMsg(arg0, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), 0, r1, 1, 0, 0, v7, v8);
    r20 = hook_or_fn_0x4e4978(0, @"AWEIMEmoticonPanelContainerView", 0, r1);
    if (!(r20 & 1)) goto label_0x4fcef8;
    r21 = DYMsg(0, @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r22) goto label_0x4fcee4;

label_0x4fcea8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4fceb8;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x4fceb8: ;
    r24 = hook_or_fn_0x4e4978(v8[0], @"AWEIMEmoticonPanelBoxView");
    if ((r24 & 1)) goto label_0x4fcf04;
    if ((0 + 1) < r22) goto label_0x4fceac;
    r25 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r25) goto label_0x4fcea8;
    goto label_0x4fcf20;

label_0x4fcef0: ;
    goto label_0x4fcf4c;
    goto label_0x4fcf24;

label_0x4fcf04: ;
    r26 = hook_or_fn_0x4e49b0(v8[0], "_panelCollectionView");

label_0x4fcf20: ;
    if (!r19) goto label_0x4fcf3c;
    if (!r26) goto label_0x4fcf3c;
    r27 = DYMsg(arg0, @selector(maskView:toGlass:), r26, r19);
    if (stack_chk_guard != v8) goto label_0x4fcf70;
    return 1;

label_0x4fcf70: ;

label_0x4fcd2c: ;
label_0x4fcdc8: ;
label_0x4fcdd8: ;
label_0x4fceac: ;
label_0x4fcee4: ;
label_0x4fcef8: ;
label_0x4fcf24: ;
label_0x4fcf3c: ;
label_0x4fcf4c: ;
    return (DYVal)DYVal();
}

// [0x4fcf74..0x4fd0c4] // Refs: DKGlassFlexView, UIControl, UIImageView, UILabel
DYVal hook_or_fn_0x4fcf74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg1) goto label_0x4fd0a8;
    if (arg2 > 8) goto label_0x4fd0a8;
    r1 = DYMsg(objc_getClass("DKGlassFlexView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if ((r2 & 1)) goto label_0x4fd0a8;
    r3 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, r3, arg2, v30);
    if ((r4 & 1)) goto label_0x4fd0a8;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg1, r5, arg2, v30);
    if ((r6 & 1)) goto label_0x4fd0a8;
    r7 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg1, r7, arg2, v30);
    if ((r8 & 1)) goto label_0x4fd0a8;
    r9 = DYMsg(arg1, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, r7, arg2, v30);
    if (d0 < (d8 * 0.99)) goto label_0x4fd020;
    r11 = DYMsg(arg0, @selector(clearBackingOfView:), arg1);

label_0x4fd020: ;
    r12 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg1, r12);
    if ((r13 & 1)) goto label_0x4fd0a8;
    r14 = hook_or_fn_0x4e4978(arg1, @"AWEIMChatPanelCollectionViewCell");
    if (!r14) goto label_0x4fd050;
    r15 = hook_or_fn_0x4fc6fc(arg0, arg1);
    r16 = DYMsg(arg1, @selector(subviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r17) goto label_0x4fd0a4;

label_0x4fd06c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4fd07c;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x4fd07c: ;
    r19 = hook_or_fn_0x4fcf74(arg0, v8[0], (arg2 + 1));
    if ((0 + 1) < r17) goto label_0x4fd070;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r20) goto label_0x4fd06c;
    if (stack_chk_guard != v8) goto label_0x4fd0c0;
    return arg0;

label_0x4fd0c0: ;

label_0x4fd050: ;
label_0x4fd070: ;
label_0x4fd0a4: ;
label_0x4fd0a8: ;
    return (DYVal)DYVal();
}

// [0x4fd0c4..0x4fd0c8] // GlobalBlock struct @ 0x751cb0
DYVal __global_block_invoke_0x4fd0c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e4ed8(arg0, arg1, arg2, arg3);
}

// [0x4fd0c8..0x4fd120]
DYVal hook_or_fn_0x4fd0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4fd120(arg0, @"AWEBaseElementView", arg2, arg3);
    if (!r1) goto label_0x4fd10c;
    r2 = hook_or_fn_0x4fd158(arg0, @"element", arg2, arg3);
    goto label_0x4fd110;

label_0x4fd10c: ;
    return 0;

label_0x4fd110: ;
    return (DYVal)DYVal();
}

// [0x4fd120..0x4fd158] // Refs: arg1
DYVal hook_or_fn_0x4fd120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!DYCallSDK(NSClassFromString, arg1)) goto label_0x4fd144;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    goto label_0x4fd148;

label_0x4fd144: ;
    return arg0;

label_0x4fd148: ;
    return (DYVal)DYVal();
}

// [0x4fd158..0x4fd1f8] // Refs: NSDictionary
DYVal hook_or_fn_0x4fd158(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    if (!arg0) goto label_0x4fd1dc;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x4fd1dc;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4fd1a4;
    r4 = DYMsg(arg0, @selector(objectForKey:), arg1);
    goto label_0x4fd1c4;
    r5 = DYCallSDK(NSSelectorFromString, arg1, r2, arg1, arg3);
    if (!r5) goto label_0x4fd1dc;
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5, arg1, arg3);
    if (!(r6 & 1)) goto label_0x4fd1dc;
    r7 = DYMsg(arg0, @selector(valueForKey:), arg1);

label_0x4fd1c4: ;
    goto label_0x4fd1e0;
    if (w1 != 1) goto label_0x4fd1f4;
    r8 = DYCallSDK(objc_begin_catch);
    r9 = DYCallSDK(objc_end_catch, r8);

label_0x4fd1dc: ;
    return 0;

label_0x4fd1f4: ;
    r10 = __Unwind_Resume();

label_0x4fd1a4: ;
label_0x4fd1e0: ;
    return (DYVal)DYVal();
}

// [0x4fd1f8..0x4fd288] // Refs: AWEBaseElementView
DYVal hook_or_fn_0x4fd1f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(superview));

label_0x4fd230: ;
    if (!r1) goto label_0x4fd274;
    if (!DYCallSDK(NSClassFromString, @"AWEBaseElementView")) goto label_0x4fd274;
    if (0 > 7) goto label_0x4fd274;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEBaseElementView"));
    if ((r2 & 1)) goto label_0x4fd26c;
    r3 = DYMsg(r1, @selector(superview));
    goto label_0x4fd230;
    return r3;

label_0x4fd26c: ;
label_0x4fd274: ;
    return (DYVal)DYVal();
}

// [0x4fd288..0x4fd350]
DYVal hook_or_fn_0x4fd288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    if (!arg0) goto label_0x4fd334;
    if (!arg1) goto label_0x4fd334;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x4fd2c4;
    goto label_0x4fd334;

label_0x4fd2c4: ;
    if (!arg2) goto label_0x4fd328;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4fd324;

label_0x4fd2e8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4fd2f8;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4fd288((*DYVal(v8))[0], arg1, (arg2 - 1));
    if (r5) goto label_0x4fd330;
    if ((0 + 1) < r3) goto label_0x4fd2ec;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4fd2e8;

label_0x4fd328: ;
    goto label_0x4fd334;
    if (stack_chk_guard != v8) goto label_0x4fd34c;
    return v0;

label_0x4fd34c: ;

label_0x4fd2ec: ;
label_0x4fd2f8: ;
label_0x4fd324: ;
label_0x4fd330: ;
label_0x4fd334: ;
    return (DYVal)DYVal();
}

// [0x4fd350..0x4fd3c4] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x4fd350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x4fd158(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4fd3b0;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r1, @selector(stringByTrimmingCharactersInSet:), r4);
    goto label_0x4fd3b4;

label_0x4fd3b0: ;
    return 0;

label_0x4fd3b4: ;
    return (DYVal)DYVal();
}

// [0x4fd3c4..0x4fd49c] // Refs: UIStackView
DYVal hook_or_fn_0x4fd3c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x4fd0c8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4fd454;
    r2 = hook_or_fn_0x02c6b4(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4fd49c(r2, @"bottomContainerView", arg2, arg3);
    r4 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x4fd45c;
    r6 = DYMsg(arg0, @selector(superview));
    if (r6 == r3) goto label_0x4fd464;
    goto label_0x4fd480;

label_0x4fd454: ;
    goto label_0x4fd48c;

label_0x4fd45c: ;
    goto label_0x4fd484;

label_0x4fd464: ;
    r7 = DYMsg(r3, @selector(arrangedSubviews));
    r8 = DYMsg(r7, @selector(containsObject:), arg0);
    return r8;

label_0x4fd480: ;
label_0x4fd484: ;
label_0x4fd48c: ;
    return (DYVal)DYVal();
}

// [0x4fd49c..0x4fd4dc] // Refs: UIView
DYVal hook_or_fn_0x4fd49c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = hook_or_fn_0x4fd158(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? DYVal(r1 ) : DYVal(0));
}

// [0x4fd4dc..0x4fd95c] // Refs: AWEFeedTemplateAnchorViewV2, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x4fd4dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v30;
    r1 = hook_or_fn_0x4fd0c8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x4fd8b8;
    r2 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionDanmakuElement", arg2, arg3);
    if (!(r2 & 1)) goto label_0x4fd528;
    goto label_0x4fd8bc;

label_0x4fd528: ;
    r3 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionRiskNoticeElement");
    if (!(r3 & 1)) goto label_0x4fd544;
    goto label_0x4fd8bc;

label_0x4fd544: ;
    r4 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionECommerceEntryElement");
    if (!(r4 & 1)) goto label_0x4fd560;
    goto label_0x4fd8bc;

label_0x4fd560: ;
    r5 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionMusicInfoAiRefactorElement");
    if ((r5 & 1)) goto label_0x4fd580;
    r6 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionMusicInfoElement");
    if (!(r6 & 1)) goto label_0x4fd58c;

label_0x4fd580: ;
    goto label_0x4fd8bc;

label_0x4fd58c: ;
    r7 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionNewDiversionBarBottomElement");
    if (!(r7 & 1)) goto label_0x4fd5a8;
    goto label_0x4fd8bc;

label_0x4fd5a8: ;
    r8 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionRelatedVideoNewBottomElement");
    if (!(r8 & 1)) goto label_0x4fd5c4;
    goto label_0x4fd8bc;

label_0x4fd5c4: ;
    r9 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionAnchorElement");
    if (!r9) goto label_0x4fd698;
    if (g_data_0x891d48 != -1) goto label_0x4fd92c;
    r10 = hook_or_fn_0x4fd288(arg0, DYCallSDK(NSClassFromString, @"AWEFeedTemplateAnchorViewV2"), 4);
    r11 = hook_or_fn_0x4fd158(r10, @"templateAnchorInfo", 4);
    r12 = hook_or_fn_0x4fd350(r11, @"name", 4);
    r13 = DYMsg(r12, @selector(isEqualToString:), @"openplatform_anchor");
    if (!r13) goto label_0x4fd824;
    r14 = hook_or_fn_0x4fd350(r11, @"extra", @"openplatform_anchor");
    r15 = DYMsg(r14, @selector(dataUsingEncoding:), 4);
    if (!r15) goto label_0x4fd760;
    r16 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r15, 0, 0);
    goto label_0x4fd764;

label_0x4fd698: ;
    r17 = hook_or_fn_0x4fd120(r1, @"AWETemplateNewBottomElement");
    if (!r17) goto label_0x4fd6fc;
    if (g_data_0x891d58 != -1) goto label_0x4fd944;

label_0x4fd6bc: ;
    r18 = hook_or_fn_0x4fd350(r1, @"identifier");
    if (!r18) goto label_0x4fd860;
    r19 = DYMsg(g_data_0x891d50, @selector(objectForKeyedSubscript:), r18);
    goto label_0x4fd864;

label_0x4fd6fc: ;
    r20 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionNewMixVideoInfoElement");
    if (!(r20 & 1)) goto label_0x4fd718;
    goto label_0x4fd8bc;

label_0x4fd718: ;
    r21 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionTagsElementV2");
    if (!r21) goto label_0x4fd870;
    r22 = hook_or_fn_0x4fd350(r1, @"businessID");
    r23 = DYMsg(r22, @selector(isEqualToString:), @"daily_recommend");
    if (!(r23 & 1)) goto label_0x4fd8d0;
    goto label_0x4fd920;

label_0x4fd760: ;

label_0x4fd764: ;
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, 0, r24);
    if (!(r25 & 1)) goto label_0x4fd798;
    r26 = DYMsg(0, @selector(objectForKeyedSubscript:), @"base");
    goto label_0x4fd79c;

label_0x4fd798: ;

label_0x4fd79c: ;
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, 0, r27);
    if (!(r28 & 1)) goto label_0x4fd814;
    r29 = DYMsg(0, @selector(objectForKeyedSubscript:), @"client_key");
    r30 = DYMsg(r29, @selector(isEqual:), @"aw7c4z4ej0o3efzd");
    if (!r30) goto label_0x4fd814;
    goto label_0x4fd84c;

label_0x4fd824: ;
    if (!r12) goto label_0x4fd848;
    r31 = DYMsg(g_data_0x891d40, @selector(objectForKeyedSubscript:), r12);
    goto label_0x4fd84c;

label_0x4fd848: ;
    goto label_0x4fd924;

label_0x4fd860: ;
    goto label_0x4fd924;

label_0x4fd870: ;
    r32 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionBottomButtonElement");
    if (!r32) goto label_0x4fd8b8;
    r33 = hook_or_fn_0x4fd350(r1, @"identifier");
    r34 = DYMsg(r33, @selector(isEqualToString:), @"unread_video_im");
    if (!(r34 & 1)) goto label_0x4fd8ec;
    goto label_0x4fd920;

label_0x4fd8b8: ;
    return 0;

label_0x4fd8d0: ;
    r35 = DYMsg(r33, @selector(isEqualToString:), @"familiar_feed_mate_relation_tag");
    if (!(r35 & 1)) goto label_0x4fd904;
    goto label_0x4fd920;

label_0x4fd8ec: ;
    r36 = DYMsg(r33, @selector(isEqualToString:), @"like_im");
    goto label_0x4fd918;

label_0x4fd904: ;
    r37 = DYMsg(r33, @selector(isEqualToString:), @"familiar_feed_relation_tag");

label_0x4fd918: ;

label_0x4fd920: ;

label_0x4fd924: ;
    goto label_0x4fd8bc;

label_0x4fd92c: ;
    r38 = DYCallSDK(dispatch_once, 0x891d48, __global_block_0x4fd9f4);
    goto label_0x4fd5e8;

label_0x4fd944: ;
    r39 = DYCallSDK(dispatch_once, 0x891d58, __global_block_0x4fd95c);
    goto label_0x4fd6bc;

label_0x4fd5e8: ;
label_0x4fd814: ;
label_0x4fd84c: ;
label_0x4fd864: ;
label_0x4fd8bc: ;
    return (DYVal)DYVal();
}

// [0x4fd95c..0x4fd9f4] // GlobalBlock struct @ 0x751d40 | Keys: DYInsPlaybackHotspotMode | Refs: NSDictionary
DYVal __global_block_invoke_0x4fd95c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    g_data_0x891d50 = r1;
    if (stack_chk_guard != g_data_0x891d50) goto label_0x4fd9f0;
    return g_data_0x891d50;

label_0x4fd9f0: ;
    return (DYVal)DYVal();
}

// [0x4fd9f4..0x4fdabc] // GlobalBlock struct @ 0x751d20 | Refs: NSDictionary
DYVal __global_block_invoke_0x4fd9f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x38, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x8, 6);
    g_data_0x891d40 = r1;
    if (stack_chk_guard != g_data_0x891d40) goto label_0x4fdab8;
    return g_data_0x891d40;

label_0x4fdab8: ;
    return (DYVal)DYVal();
}

// [0x4fdabc..0x4fdaf4]
DYVal hook_or_fn_0x4fdabc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4fd0c8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4fd120(r1, @"AWEPlayInteractionAnchorElement", arg2, arg3);
    return r2;
}

// [0x4fdaf4..0x4fdb00]
DYVal hook_or_fn_0x4fdaf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fd120(arg0, @"AWEPlayInteractionTagsElement", arg2, arg3);
}

// [0x4fdb00..0x4fdc94] // Keys: DYInsPlaybackFriendRecommendMode, DYInsPlaybackFriendShareMode, DYInsPlaybackOtherUserRecommendMode | Refs: AFDFriendRecommendTagView
DYVal hook_or_fn_0x4fdb00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8, w0;
    if (!arg1) goto label_0x4fdc78;
    r1 = hook_or_fn_0x4fdaf4(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x4fdc78;
    r2 = hook_or_fn_0x4fd49c(arg0, @"recommendEntranceLabel", v30, arg3);
    if (!r2) goto label_0x4fdb60;
    r3 = (arg1[0x10])(arg1, r2, @"DYInsPlaybackOtherUserRecommendMode", arg3);

label_0x4fdb60: ;
    r4 = hook_or_fn_0x4fd49c(arg0, @"dynamicLabel");
    if (!r4) goto label_0x4fdc38;
    if (!DYCallSDK(NSClassFromString, @"AFDFriendRecommendTagView")) goto label_0x4fdc38;
    r5 = DYMsg(r4, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r6) goto label_0x4fdc30;

label_0x4fdbc0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4fdbd0;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x4fdbd0: ;
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AFDFriendRecommendTagView"));
    r9 = DYMsg(v8[0], @selector(isHidden));
    if (!(r8 & 1)) goto label_0x4fdbf4;
    goto label_0x4fdbf8;

label_0x4fdbf4: ;
    if (!w0) goto label_0x4fdc30;
    if ((0 + 1) < r6) goto label_0x4fdbc4;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r10) goto label_0x4fdbc0;
    if (!(0 & 1)) goto label_0x4fdc38;
    r11 = (arg1[0x10])(arg1, (0 + 1), @"DYInsPlaybackFriendRecommendMode", &local_0x50);
    goto label_0x4fdc38;

label_0x4fdc38: ;
    r12 = hook_or_fn_0x4fd49c(arg0, @"imUnreadSharedVideoTagView");
    if (!r12) goto label_0x4fdc6c;
    r13 = (arg1[0x10])(arg1, r12, @"DYInsPlaybackFriendShareMode");
    if (stack_chk_guard != arg1[0x10]) goto label_0x4fdc90;
    return arg0;

label_0x4fdc90: ;

label_0x4fdbc4: ;
label_0x4fdbf8: ;
label_0x4fdc30: ;
label_0x4fdc6c: ;
label_0x4fdc78: ;
    return (DYVal)DYVal();
}

// [0x4fdc94..0x4fde50] // Keys: DYInsFriendStoryTagMode, DYInsPlaybackSlidesTagMode | Refs: NSArray
DYVal hook_or_fn_0x4fdc94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4fde38;
    if (!arg1) goto label_0x4fde38;
    r1 = hook_or_fn_0x4fd158(arg0, @"activedComponents", v30, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x4fde34;
    r4 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x4fde30;

label_0x4fdd0c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4fdd1c;
    r5 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4fdd1c: ;
    r6 = hook_or_fn_0x4fd120(v8[0], @"AWEChapterTagComponent");
    if (!(r6 & 1)) goto label_0x4fdd44;
    goto label_0x4fdd94;
    r7 = hook_or_fn_0x4fd120(v8[0], @"AWECoCreatorTagComponent");
    if (!(r7 & 1)) goto label_0x4fdd60;
    goto label_0x4fdd94;

label_0x4fdd60: ;
    r8 = hook_or_fn_0x4fd120(v8[0], @"AWESlidesTagComponent");
    if ((r8 & 1)) goto label_0x4fdd88;
    r9 = hook_or_fn_0x4fd120(v8[0], @"AWERichAwemeTagComponent");
    if (!(r9 & 1)) goto label_0x4fddd8;

label_0x4fdd88: ;
    if ((0 & 1)) goto label_0x4fddcc;
    r10 = hook_or_fn_0x4fd49c(v8[0], @"tagView");
    if (!r10) goto label_0x4fddc8;
    return (arg1[0x10])(arg1, r10, @"DYInsPlaybackSlidesTagMode");
    if ((0 + 1) < r4) goto label_0x4fdd10;
    goto label_0x4fde24;

label_0x4fddd8: ;
    r11 = hook_or_fn_0x4fd120(r10, @"AWEArticleMarkComponent");
    if (!(r11 & 1)) goto label_0x4fddfc;
    goto label_0x4fdd94;

label_0x4fddfc: ;
    r12 = hook_or_fn_0x4fd120(r10, @"AWENewStoryTagComponent");
    goto label_0x4fdd94;
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r13) goto label_0x4fdd0c;
    if (stack_chk_guard != @"DYInsFriendStoryTagMode") goto label_0x4fde4c;
    return arg1;

label_0x4fde4c: ;

label_0x4fdd10: ;
label_0x4fdd44: ;
label_0x4fdd94: ;
label_0x4fddc8: ;
label_0x4fddcc: ;
label_0x4fde24: ;
label_0x4fde30: ;
label_0x4fde34: ;
label_0x4fde38: ;
    return (DYVal)DYVal();
}

// [0x4fde50..0x4fdeb4]
DYVal hook_or_fn_0x4fde50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4fdea4;
    r1 = DYCallSDK(NSSelectorFromString, @"tagsManager", arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4fdea4;
    r3 = hook_or_fn_0x4fd158(arg0, @"tagsManager", arg2, arg3);
    r4 = hook_or_fn_0x4fdc94(r3, arg1, arg2, arg3);
    return arg0;

label_0x4fdea4: ;
    return (DYVal)DYVal();
}

// [0x4fe3a4..0x4fe40c]
DYVal hook_or_fn_0x4fe3a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v19, v20;
    r1 = hook_or_fn_0x4c37e0(v19, v20, @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4fe40c, @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x4fe40c, @[@"显示", @"隐藏", @"移除"], arg3);
    return r1;
}

// [0x4fe40c..0x4fe410] // GlobalBlock struct @ 0x751d60
DYVal __global_block_invoke_0x4fe40c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4fba0c(arg0, arg1, arg2, arg3);
}

// [0x4fe410..0x4fe4e0] // Keys: DYInsPlaybackBottomBarTransparent
DYVal hook_or_fn_0x4fe410(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = DKPrefBool(@"DYInsPlaybackBottomBarTransparent", v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x4fe440;
    if (!g_data_0x88bd64) goto label_0x4fe4c8;

label_0x4fe440: ;
    r2 = hook_or_fn_0x4f8d2c(arg0);
    if (!r2) goto label_0x4fe4c8;
    g_data_0x88bd64 = 1;
    if (!r1) goto label_0x4fe460;
    r3 = hook_or_fn_0x01d768(arg0);
    r4 = DYMsg(arg0, @selector(arrangedSubviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x4fe4c4;

label_0x4fe47c: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x4fe48c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x4fd0c8((*DYVal(v8))[0]);
    if (!r7) goto label_0x4fe4b0;
    r8 = hook_or_fn_0x4fe4e0((*DYVal(v8))[0], r1);
    if ((0 + 1) < r5) goto label_0x4fe480;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x4fe47c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4fe4dc;
    return arg0;

label_0x4fe4dc: ;

label_0x4fe460: ;
label_0x4fe480: ;
label_0x4fe48c: ;
label_0x4fe4b0: ;
label_0x4fe4c4: ;
label_0x4fe4c8: ;
    return (DYVal)DYVal();
}

// [0x4fe4e0..0x4fe6bc]
DYVal hook_or_fn_0x4fe4e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r2) goto label_0x4fe6a0;

label_0x4fe528: ;
    if (@selector(arrayWithObject:) == (*stack_chk_guard)) goto label_0x4fe540;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    if (!arg1) goto label_0x4fe5ac;
    r4 = hook_or_fn_0x02d414(@selector(arrayWithObject:)[0]);
    if ((r4 & 1)) goto label_0x4fe5ac;
    r5 = DYMsg(@selector(arrayWithObject:)[0], @selector(backgroundColor));
    r6 = hook_or_fn_0x4fe6bc(r5);
    if (!r6) goto label_0x4fe684;
    r7 = DYMsg(@selector(arrayWithObject:)[0], @selector(subviews));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x4fe598;
    goto label_0x4fe5a8;

label_0x4fe598: ;
    r9 = DYCallSDK(objc_opt_respondsToSelector, @selector(arrayWithObject:)[0], @selector(attributedText));
    if (!(r9 & 1)) goto label_0x4fe5d0;

label_0x4fe5ac: ;
    r10 = hook_or_fn_0x02d2f8(@selector(arrayWithObject:)[0], arg1);

label_0x4fe5b8: ;
    r11 = hook_or_fn_0x4fe4e0(@selector(arrayWithObject:)[0], arg1);
    if ((0 + 1) < r2) goto label_0x4fe534;
    goto label_0x4fe694;

label_0x4fe5d0: ;
    r12 = DYMsg(@selector(arrayWithObject:)[0], @selector(superview));
    r13 = DYMsg(r12, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r14) goto label_0x4fe67c;

label_0x4fe610: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4fe620;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x4fe620: ;
    if (v8[0] == @selector(arrayWithObject:)[0]) goto label_0x4fe664;
    r16 = DYMsg(v8[0], @selector(isHidden));
    if ((r16 & 1)) goto label_0x4fe664;
    r17 = DYMsg(v8[0], @selector(bounds));
    r18 = DYCallSDK(CGRectIsEmpty, r17);
    if ((r18 & 1)) goto label_0x4fe664;
    r19 = DYMsg(@selector(arrayWithObject:)[0], @selector(frame));
    r20 = DYMsg(v8[0], @selector(center));
    r21 = DYCallSDK(CGRectContainsPoint, r20);
    if ((r21 & 1)) goto label_0x4fe68c;
    if ((0 + 1) < r14) goto label_0x4fe614;
    r22 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r22) goto label_0x4fe610;
    goto label_0x4fe5b8;

label_0x4fe68c: ;
    goto label_0x4fe590;
    r23 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r23) goto label_0x4fe528;
    if (stack_chk_guard != v8) goto label_0x4fe6b8;
    return (0 + 1);

label_0x4fe6b8: ;

label_0x4fe534: ;
label_0x4fe540: ;
label_0x4fe590: ;
label_0x4fe5a8: ;
label_0x4fe614: ;
label_0x4fe664: ;
label_0x4fe67c: ;
label_0x4fe684: ;
label_0x4fe694: ;
label_0x4fe6a0: ;
    return (DYVal)DYVal();
}

// [0x4fe6bc..0x4fe6e4]
DYVal hook_or_fn_0x4fe6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x4fe6e0;
    r1 = DYMsg(arg0, @selector(CGColor));
    r2 = DYCallSDK(CGColorGetAlpha, r1, arg1, arg2, arg3);

label_0x4fe6e0: ;
    return v0;
}

// [0x4fe6e4..0x4fe818] // Refs: NSString
DYVal hook_or_fn_0x4fe6e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r2) goto label_0x4fe7f8;

label_0x4fe734: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4fe744;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4fe744: ;
    r4 = DYMsg(v8[0], @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(v8[0], @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6);
    r8 = DYMsg(v8[0], @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@(%.0fx%.0.0f)");
    r11 = hook_or_fn_0x02d414(v8[0], @"%@(%.0fx%.0.0f)");
    if ((r11 & 1)) goto label_0x4fe7d0;
    r12 = DYMsg(v8[0], @selector(backgroundColor));
    r13 = hook_or_fn_0x4fe6bc(r12, @"%@(%.0fx%.0.0f)");
    if (!r13) goto label_0x4fe7d4;
    r14 = DYMsg(arg2, @selector(addObject:), r10);

label_0x4fe7d4: ;
    r15 = hook_or_fn_0x4fe6e4(v8[0], arg1, arg2);
    if ((0 + 1) < r2) goto label_0x4fe738;
    r16 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r16) goto label_0x4fe734;
    if (stack_chk_guard != v8) goto label_0x4fe814;
    return arg1;

label_0x4fe814: ;

label_0x4fe738: ;
label_0x4fe7d0: ;
label_0x4fe7f8: ;
    return (DYVal)DYVal();
}

// [0x4fe940..0x4fecd4] // Keys: DYInsProfileEditMode, DYInsProfileGuideBannerMode, DYInsProfileRemoveServiceArea, DYInsProfileStatsMode | Refs: AWEProfileHeaderHomeShortcutSectionViewModel, AWEProfileHeaderProvidedServiceSectionViewModel, AWEProfileHeaderSocialStatisticSectionViewModelV2, AWEUserProfileUGCHeaderContributionGuideBannerSectionViewModel
DYVal hook_or_fn_0x4fe940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, tmp16;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v10, v30, v8, w0;
    r1 = (g_data_0x891d80)(arg0, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x4fe9dc;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(context), v30, arg3);
    if (!(r4 & 1)) goto label_0x4fe9dc;
    r5 = DYMsg(arg0, @selector(context));
    r6 = hook_or_fn_0x4ff00c(r5, @selector(context), v30, arg3);
    if (!(r6 & 1)) goto label_0x4fe9e8;
    r7 = hook_or_fn_0x4feff4(@"DYInsProfileEditMode", @selector(context), v30, arg3);
    if (!r7) goto label_0x4fe9f4;
    r8 = hook_or_fn_0x4feff4(@"DYInsProfileStatsMode", @selector(context), v30, arg3);
    goto label_0x4fe9f8;
    goto label_0x4fecb8;
    goto label_0x4fecb4;

label_0x4fe9f4: ;

label_0x4fe9f8: ;
    r9 = hook_or_fn_0x4feff4(@"DYInsProfileGuideBannerMode");
    r10 = DKPrefBool(@"DYInsProfileRemoveServiceArea");
    if ((v8 & 1)) goto label_0x4fea44;
    if ((r10 & 1)) goto label_0x4fea44;
    r11 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r11) goto label_0x4fea38;
    g_data_0x891d70 = 0;
    goto label_0x4fecb0;

label_0x4fea44: ;
    if (g_data_0x891de0) goto label_0x4fea6c;
    g_data_0x891de0 = DYCallSDK(objc_getClass, "AWEProfileHeaderHomeShortcutSectionViewModel");
    if (g_data_0x891de8) goto label_0x4fea94;
    g_data_0x891de8 = DYCallSDK(objc_getClass, "AWEProfileHeaderSocialStatisticSectionViewModelV2");
    if (g_data_0x891df0) goto label_0x4feabc;
    g_data_0x891df0 = DYCallSDK(objc_getClass, "AWEUserProfileUGCHeaderContributionGuideBannerSectionViewModel");

label_0x4feabc: ;
    if (g_data_0x891df8) goto label_0x4feaec;
    g_data_0x891df8 = DYCallSDK(objc_getClass, "AWEProfileHeaderProvidedServiceSectionViewModel");
    r12 = DYMsg(r1, @selector(count));
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r12);
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r15 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r15) goto label_0x4fec24;
    tmp16 = (DYCallSDK(objc_getClass, "AWEUserProfileUGCHeaderContributionGuideBannerSectionViewModel") != 0);

label_0x4feb7c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4feb8c;
    r17 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4feb8c: ;
    if (!((v10 == 0) ? DYVal(0 ) : DYVal(r7))) goto label_0x4feba8;
    r18 = DYCallSDK(objc_opt_isKindOfClass, v8[0]);
    if ((r18 & 1)) goto label_0x4febe0;

label_0x4feba8: ;
    if (!((v8 == 0) ? DYVal(0 ) : DYVal(0))) goto label_0x4febbc;
    r19 = DYCallSDK(objc_opt_isKindOfClass, v8[0]);
    if ((r19 & 1)) goto label_0x4febe0;

label_0x4febbc: ;
    if (!objc_getClass("NSMutableArray")) goto label_0x4febcc;
    r20 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "AWEUserProfileUGCHeaderContributionGuideBannerSectionViewModel"));
    if ((r20 & 1)) goto label_0x4febe0;

label_0x4febcc: ;
    if (!((DYCallSDK(objc_getClass, "AWEProfileHeaderProvidedServiceSectionViewModel") == 0) ? 0 : w0)) goto label_0x4fec00;
    r21 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "AWEProfileHeaderProvidedServiceSectionViewModel"));
    if (!(r21 & 1)) goto label_0x4fec00;
    r22 = DYMsg(v8[0], @selector(class));
    r23 = DYCallSDK(NSStringFromClass, r22, DYCallSDK(objc_getClass, "AWEProfileHeaderProvidedServiceSectionViewModel"));
    r24 = DYMsg(r14, @selector(addObject:), r23);
    goto label_0x4fec08;

label_0x4fec00: ;
    r25 = DYMsg(r13, @selector(addObject:), r23);
    if ((0 + 1) < r15) goto label_0x4feb80;
    r26 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r26) goto label_0x4feb7c;
    r27 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r27) goto label_0x4fec90;
    r28 = DYMsg(r1, @selector(count));
    r29 = DYMsg(r14, @selector(componentsJoinedByString:), @", ");
    r30 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 个分区，去掉 [%@]");
    g_data_0x891d70 = r30;
    r31 = DYMsg(r14, @selector(count));
    if (stack_chk_guard != g_data_0x891d70) goto label_0x4fecd0;
    return ((r31 == 0) ? DYVal(r1 ) : DYVal(r13));

label_0x4fecd0: ;

label_0x4fe9dc: ;
label_0x4fe9e8: ;
label_0x4fea38: ;
label_0x4fea6c: ;
label_0x4fea94: ;
label_0x4feaec: ;
label_0x4feb80: ;
label_0x4febe0: ;
label_0x4fec08: ;
label_0x4fec24: ;
label_0x4fec90: ;
label_0x4fecb0: ;
label_0x4fecb4: ;
label_0x4fecb8: ;
    return (DYVal)DYVal();
}

// [0x4fecd4..0x4fed58] // Refs: NSHashTable, NSThread
DYVal hook_or_fn_0x4fecd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x891d90)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x4fed50;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isCurrentUser), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4fed50;
    r4 = DYMsg(arg0, @selector(isCurrentUser));
    if (!r4) goto label_0x4fed50;
    if (g_data_0x891d60) goto label_0x4fed40;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891d60 = r5;

label_0x4fed40: ;
    return DYMsg(v0, @selector(addObject:), arg0);

label_0x4fed50: ;
    return v0;
}

// [0x4fed58..0x4fedac] // Keys: DYInsProfileStatsMode
DYVal hook_or_fn_0x4fed58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891da0)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isCurrentUser), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4fed90;
    r3 = DYMsg(arg0, @selector(isCurrentUser));
    goto label_0x4fed94;

label_0x4fed90: ;

label_0x4fed94: ;
    return hook_or_fn_0x4ff04c(arg0, @"DYInsProfileStatsMode");
}

// [0x4fedac..0x4fee00]
DYVal hook_or_fn_0x4fedac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891da8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4fede8;
    r2 = hook_or_fn_0x4fefa8(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4fede8;
    goto label_0x4fedec;

label_0x4fede8: ;
    return r1;

label_0x4fedec: ;
    return (DYVal)DYVal();
}

// [0x4fee00..0x4fee80] // Keys: DYInsProfileEditMode
DYVal hook_or_fn_0x4fee00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x891db8)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(profileContext), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4fee54;
    r3 = DYMsg(arg0, @selector(profileContext));
    r4 = hook_or_fn_0x4ff00c(r3, @selector(profileContext), arg2, arg3);
    goto label_0x4fee58;

label_0x4fee54: ;

label_0x4fee58: ;
    r5 = hook_or_fn_0x4ff04c(arg0, @"DYInsProfileEditMode");
    if (!(r2 & 1)) goto label_0x4fee78;
    return r3;

label_0x4fee78: ;
    return v0;
}

// [0x4fee80..0x4feed4]
DYVal hook_or_fn_0x4fee80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891dc0)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4feebc;
    r2 = hook_or_fn_0x4fefa8(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4feebc;
    goto label_0x4feec0;

label_0x4feebc: ;
    return r1;

label_0x4feec0: ;
    return (DYVal)DYVal();
}

// [0x4feed4..0x4fef54] // Keys: DYInsProfileGuideBannerMode
DYVal hook_or_fn_0x4feed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x891dd0)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(context), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4fef28;
    r3 = DYMsg(arg0, @selector(context));
    r4 = hook_or_fn_0x4ff00c(r3, @selector(context), arg2, arg3);
    goto label_0x4fef2c;

label_0x4fef28: ;

label_0x4fef2c: ;
    r5 = hook_or_fn_0x4ff04c(arg0, @"DYInsProfileGuideBannerMode");
    if (!(r2 & 1)) goto label_0x4fef4c;
    return r3;

label_0x4fef4c: ;
    return v0;
}

// [0x4fef54..0x4fefa8]
DYVal hook_or_fn_0x4fef54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891dd8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4fef90;
    r2 = hook_or_fn_0x4fefa8(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4fef90;
    goto label_0x4fef94;

label_0x4fef90: ;
    return r1;

label_0x4fef94: ;
    return (DYVal)DYVal();
}

// [0x4fefa8..0x4feff4]
DYVal hook_or_fn_0x4fefa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf8c, arg2, arg3);
    if (!r1) goto label_0x4fefe0;
    r2 = hook_or_fn_0x4feff4(r1, 0x88bf8c, arg2, arg3);
    goto label_0x4fefe4;

label_0x4fefe0: ;
    return 0;

label_0x4fefe4: ;
    return (DYVal)DYVal();
}

// [0x4feff4..0x4ff00c]
DYVal hook_or_fn_0x4feff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c5e4(arg0, arg1, arg2, arg3);
    return (r1 == 2);
}

// [0x4ff00c..0x4ff04c]
DYVal hook_or_fn_0x4ff00c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isCurrentUser), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ff038;
    r2 = DYMsg(arg0, @selector(isCurrentUser));
    goto label_0x4ff03c;

label_0x4ff038: ;
    return 0;

label_0x4ff03c: ;
    return (DYVal)DYVal();
}

// [0x4ff04c..0x4ff0bc] // Refs: NSHashTable
DYVal hook_or_fn_0x4ff04c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf8c, ((arg2 != 0) ? DYVal(arg1 ) : DYVal(0)), 1);
    if (g_data_0x891d68) goto label_0x4ff0a4;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891d68 = r2;
    r3 = DYMsg(g_data_0x891d68, @selector(addObject:), arg0);
    r4 = hook_or_fn_0x4ff0bc(arg0, 0x88bf8c, arg0, 1);
    return arg0;

label_0x4ff0a4: ;
    return (DYVal)DYVal();
}

// [0x4ff0bc..0x4ff140]
DYVal hook_or_fn_0x4ff0bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf8c, arg2, arg3);
    if (!r1) goto label_0x4ff108;
    r2 = hook_or_fn_0x02c5e4(r1, 0x88bf8c, arg2, arg3);
    goto label_0x4ff10c;

label_0x4ff108: ;

label_0x4ff10c: ;
    r3 = DYMsg(arg0, @selector(contentView));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = hook_or_fn_0x02d0ac(r3);
    return arg0;
}

// [0x4ff140..0x4ff230]
DYVal hook_or_fn_0x4ff140(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x891d68, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r2) goto label_0x4ff1ac;

label_0x4ff180: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ff190;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x4ff0bc((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x4ff184;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r5) goto label_0x4ff180;
    r6 = DYMsg(g_data_0x891d60, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r7) goto label_0x4ff218;

label_0x4ff1dc: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ff1f0;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(v8))[0], @selector(reloadSections));
    if (!(r9 & 1)) goto label_0x4ff204;
    r10 = DYMsg((*DYVal(v8))[0], @selector(reloadSections));
    if ((0 + 1) < r7) goto label_0x4ff1e4;
    r11 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r11) goto label_0x4ff1dc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4ff22c;
    return r6;

label_0x4ff22c: ;

label_0x4ff184: ;
label_0x4ff190: ;
label_0x4ff1ac: ;
label_0x4ff1e4: ;
label_0x4ff1f0: ;
label_0x4ff204: ;
label_0x4ff218: ;
    return (DYVal)DYVal();
}

// [0x4ff364..0x4ff3a8] // Keys: DYInsProfileAvatarPlusMode
DYVal hook_or_fn_0x4ff364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x891e30)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ff3a0;
    r2 = hook_or_fn_0x02c5e4(@"DYInsProfileAvatarPlusMode", arg1, arg2, arg3);
    if (r2 != 2) goto label_0x4ff39c;
    r3 = hook_or_fn_0x4ffcb4(arg0, arg1, arg2, arg3);
    goto label_0x4ff3a0;

label_0x4ff39c: ;

label_0x4ff3a0: ;
    return v0;
}

// [0x4ff3a8..0x4ff3e8] // Keys: DYInsProfileAvatarPlusMode
DYVal hook_or_fn_0x4ff3a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x891e38)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ff3e0;
    r2 = hook_or_fn_0x02c5e4(@"DYInsProfileAvatarPlusMode", arg1, arg2, arg3);
    if (!r2) goto label_0x4ff3dc;
    r3 = hook_or_fn_0x4ffcb4(arg0, arg1, arg2, arg3);
    goto label_0x4ff3e0;

label_0x4ff3dc: ;

label_0x4ff3e0: ;
    return v0;
}

// [0x4ff3e8..0x4ff420]
DYVal hook_or_fn_0x4ff3e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891e40)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ff97c(0x891e08, arg0, arg2, arg3);
    return hook_or_fn_0x4ffbf0(arg0, arg0, arg2, arg3);
}

// [0x4ff420..0x4ff494]
DYVal hook_or_fn_0x4ff420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x891e50)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(profileContext), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4ff48c;
    r3 = DYMsg(arg0, @selector(profileContext));
    r4 = hook_or_fn_0x4ff93c(r3, @selector(profileContext), arg2, arg3);
    if (!r4) goto label_0x4ff48c;
    return hook_or_fn_0x4ff97c(0x891e00, arg0, arg2, arg3);

label_0x4ff48c: ;
    return v0;
}

// [0x4ff494..0x4ff4c8]
DYVal hook_or_fn_0x4ff494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x891e60)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4ff97c(0x891e10, arg0, arg2, arg3);
    return hook_or_fn_0x4ffb44(arg0, arg0, arg2, arg3);
}

// [0x4ff4c8..0x4ff5b0] // Keys: DYInsProfileSwitchAccountMode
DYVal hook_or_fn_0x4ff4c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x891e68)(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x4ff58c;
    r2 = hook_or_fn_0x02c5e4(@"DYInsProfileSwitchAccountMode", arg1, arg2, v30);
    if (r2 != 2) goto label_0x4ff570;
    r3 = hook_or_fn_0x4ffa18(arg0, arg1, arg2, v30);
    if (!r3) goto label_0x4ff570;
    r4 = hook_or_fn_0x4ffa6c(arg0, arg1, arg2, v30);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x4ff56c;

label_0x4ff538: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x891e68))) goto label_0x4ff548;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(r1, @selector(isDescendantOfView:), (*DYVal(v8))[0]);
    if ((r7 & 1)) goto label_0x4ff580;
    if ((0 + 1) < r5) goto label_0x4ff53c;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x4ff538;
    goto label_0x4ff590;

label_0x4ff58c: ;
    if (stack_chk_guard != v8) goto label_0x4ff5ac;
    return 0;

label_0x4ff5ac: ;

label_0x4ff53c: ;
label_0x4ff548: ;
label_0x4ff56c: ;
label_0x4ff570: ;
label_0x4ff580: ;
label_0x4ff590: ;
    return (DYVal)DYVal();
}

// [0x4ff5b0..0x4ff650] // Keys: DYInsProfileCapsuleMode
DYVal hook_or_fn_0x4ff5b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x4ff850(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ff5f8;
    r2 = hook_or_fn_0x4ff97c(0x891e18, arg0, arg2, arg3);
    r3 = hook_or_fn_0x02c5e4(@"DYInsProfileCapsuleMode", arg0, arg2, arg3);
    if (r3 != 2) goto label_0x4ff5fc;
    goto label_0x4ff640;

label_0x4ff5f8: ;

label_0x4ff5fc: ;
    r4 = (g_data_0x891e78)(arg0, 0, arg2);
    if (0 == 1) goto label_0x4ff630;
    r5 = DYMsg(g_data_0x891e20, @selector(count));
    if (!r5) goto label_0x4ff640;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4ffa08, arg2);
    return r4;

label_0x4ff630: ;
label_0x4ff640: ;
    return (DYVal)DYVal();
}

// [0x4ff650..0x4ff68c]
DYVal hook_or_fn_0x4ff650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891e88)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x891e18, @selector(count));
    if (!r2) goto label_0x4ff684;
    return hook_or_fn_0x4ff68c(r2, arg1, arg2, arg3);

label_0x4ff684: ;
    return v0;
}

// [0x4ff68c..0x4ff850] // Keys: DYInsProfileCapsuleMode | Refs: NSHashTable
DYVal hook_or_fn_0x4ff68c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x148, local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r2 = hook_or_fn_0x02c5e4(@"DYInsProfileCapsuleMode", arg1, arg2, arg3);
    if (r2 != 1) goto label_0x4ff754;
    r3 = DYMsg(g_data_0x891e18, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (!r4) goto label_0x4ff750;

label_0x4ff6f8: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ff708;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x4ff708: ;
    r6 = hook_or_fn_0x4ff850(v8[0]);
    if (!r6) goto label_0x4ff734;
    r7 = hook_or_fn_0x4ff8a4(v8[0]);
    if (!r7) goto label_0x4ff734;
    r8 = DYMsg(r1, @selector(addObject:), r7);
    if ((0 + 1) < r4) goto label_0x4ff6fc;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (r9) goto label_0x4ff6f8;
    r10 = DYMsg(g_data_0x891e20, @selector(allObjects));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (!r11) goto label_0x4ff7c8;

label_0x4ff780: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4ff790;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg(r1, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r13 & 1)) goto label_0x4ff7b0;
    r14 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r15 = hook_or_fn_0x02d0ac((*DYVal(v8))[0], (*DYVal(v8))[0]);
    if ((0 + 1) < r11) goto label_0x4ff784;
    r16 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (r16) goto label_0x4ff780;
    r17 = DYMsg(r1, @selector(allObjects));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (!r18) goto label_0x4ff828;

label_0x4ff7ec: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x4ff7fc;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r21 = hook_or_fn_0x02d0ac((*DYVal(v8))[0]);
    if ((0 + 1) < r18) goto label_0x4ff7f0;
    r22 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (r22) goto label_0x4ff7ec;
    g_data_0x891e20 = r1;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4ff84c;
    return g_data_0x891e20;

label_0x4ff84c: ;

label_0x4ff6fc: ;
label_0x4ff734: ;
label_0x4ff750: ;
label_0x4ff754: ;
label_0x4ff784: ;
label_0x4ff790: ;
label_0x4ff7b0: ;
label_0x4ff7c8: ;
label_0x4ff7f0: ;
label_0x4ff7fc: ;
label_0x4ff828: ;
    return (DYVal)DYVal();
}

// [0x4ff850..0x4ff8a4]
DYVal hook_or_fn_0x4ff850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(context), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ff890;
    r2 = DYMsg(arg0, @selector(context));
    r3 = hook_or_fn_0x4ff93c(r2, @selector(context), arg2, arg3);
    goto label_0x4ff894;

label_0x4ff890: ;
    return 0;

label_0x4ff894: ;
    return (DYVal)DYVal();
}

// [0x4ff8a4..0x4ff93c] // Refs: UIView
DYVal hook_or_fn_0x4ff8a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal cond;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(containerNode), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ff8e0;
    r2 = DYMsg(arg0, @selector(containerNode));
    goto label_0x4ff8e4;

label_0x4ff8e0: ;

label_0x4ff8e4: ;
    r3 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(renderedView));
    if (!(r3 & 1)) goto label_0x4ff90c;
    r4 = DYMsg(0, @selector(renderedView));
    goto label_0x4ff910;

label_0x4ff90c: ;
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    return ((cond != 0) ? DYVal(0 ) : DYVal(0));

label_0x4ff910: ;
    return (DYVal)DYVal();
}

// [0x4ff93c..0x4ff97c]
DYVal hook_or_fn_0x4ff93c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isCurrentUser), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ff968;
    r2 = DYMsg(arg0, @selector(isCurrentUser));
    goto label_0x4ff96c;

label_0x4ff968: ;
    return 0;

label_0x4ff96c: ;
    return (DYVal)DYVal();
}

// [0x4ff97c..0x4ffa08] // Refs: NSHashTable, NSThread
DYVal hook_or_fn_0x4ff97c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    if (!arg1) goto label_0x4ff9fc;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x4ff9d0;
    if ((*DYVal(arg0))) goto label_0x4ff9c8;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *arg0 = r2;
    r3 = DYMsg((*DYVal(arg0)), @selector(addObject:), arg1);
    goto label_0x4ff9fc;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x4ff9c8: ;
label_0x4ff9d0: ;
label_0x4ff9fc: ;
    return (DYVal)DYVal();
}

// [0x4ffa08..0x4ffa0c] // GlobalBlock struct @ 0x751dd0
DYVal __global_block_invoke_0x4ffa08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4ff68c(arg0, arg1, arg2, arg3);
}

// [0x4ffa0c..0x4ffa18]
DYVal hook_or_fn_0x4ffa0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4ff97c(v8, arg1, arg2, arg3);
}

// [0x4ffa18..0x4ffa6c]
DYVal hook_or_fn_0x4ffa18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(context), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ffa58;
    r2 = DYMsg(arg0, @selector(context));
    r3 = hook_or_fn_0x4ff93c(r2, @selector(context), arg2, arg3);
    goto label_0x4ffa5c;

label_0x4ffa58: ;
    return 0;

label_0x4ffa5c: ;
    return (DYVal)DYVal();
}

// [0x4ffa6c..0x4ffb44] // Refs: NSMutableArray, UIView
DYVal hook_or_fn_0x4ffa6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 3);
    r2 = DYMsg(@[@"switchAccountButton", @"noticeUnreadDotView", @"multiAccountNoticeUnreadDotView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x4ffb28;

label_0x4ffac0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4ffad0;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"switchAccountButton", @"noticeUnreadDotView", @"multiAccountNoticeUnreadDotView"]);
    r4 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, r4);
    if (!(r5 & 1)) goto label_0x4ffaf8;
    r6 = DYMsg(arg0, @selector(valueForKey:), (*DYVal(v8))[0]);
    goto label_0x4ffafc;

label_0x4ffaf8: ;

label_0x4ffafc: ;
    r7 = DYMsg(objc_getClass("UIView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, 0, r7);
    if (!(r8 & 1)) goto label_0x4ffb10;
    r9 = DYMsg(r1, @selector(addObject:), 0);
    if ((0 + 1) < r2) goto label_0x4ffac4;
    r10 = DYMsg(@[@"switchAccountButton", @"noticeUnreadDotView", @"multiAccountNoticeUnreadDotView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x4ffac0;
    if (stack_chk_guard != v8) goto label_0x4ffb40;
    return r1;

label_0x4ffb40: ;

label_0x4ffac4: ;
label_0x4ffad0: ;
label_0x4ffb10: ;
label_0x4ffb28: ;
    return (DYVal)DYVal();
}

// [0x4ffb44..0x4ffbf0] // Keys: DYInsProfileSwitchAccountMode
DYVal hook_or_fn_0x4ffb44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x02c5e4(@"DYInsProfileSwitchAccountMode", v30, arg2, arg3);
    if (!r1) goto label_0x4ffb7c;
    r2 = hook_or_fn_0x4ffa18(arg0, v30, arg2, arg3);
    goto label_0x4ffb80;

label_0x4ffb7c: ;
    r3 = hook_or_fn_0x4ffa6c(arg0);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x4ffbd4;

label_0x4ffb9c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4ffbac;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r7 = hook_or_fn_0x02d0ac((*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x4ffba0;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x4ffb9c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4ffbec;
    return arg0;

label_0x4ffbec: ;

label_0x4ffb80: ;
label_0x4ffba0: ;
label_0x4ffbac: ;
label_0x4ffbd4: ;
    return (DYVal)DYVal();
}

// [0x4ffbf0..0x4ffc54] // Keys: DYInsProfileAvatarPlusMode
DYVal hook_or_fn_0x4ffbf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x4ffc54(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ffc44;
    r2 = hook_or_fn_0x02c5e4(@"DYInsProfileAvatarPlusMode", arg1, arg2, arg3);
    if (!r2) goto label_0x4ffc38;
    r3 = hook_or_fn_0x4ffcb4(arg0, arg1, arg2, arg3);
    goto label_0x4ffc3c;

label_0x4ffc38: ;
    r4 = DYMsg(r1, @selector(bounds));
    r5 = hook_or_fn_0x02d0ac(r1);
    return arg0;

label_0x4ffc3c: ;
label_0x4ffc44: ;
    return (DYVal)DYVal();
}

// [0x4ffc54..0x4ffcb4] // Refs: UIView
DYVal hook_or_fn_0x4ffc54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(story25PublishButton), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ffc90;
    r2 = DYMsg(arg0, @selector(story25PublishButton));
    goto label_0x4ffc94;

label_0x4ffc90: ;
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, 0, r3);
    return ((cond != 0) ? DYVal(0 ) : DYVal(0));

label_0x4ffc94: ;
    return (DYVal)DYVal();
}

// [0x4ffcb4..0x4ffd08]
DYVal hook_or_fn_0x4ffcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(profileContext), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ffcf4;
    r2 = DYMsg(arg0, @selector(profileContext));
    r3 = hook_or_fn_0x4ff93c(r2, @selector(profileContext), arg2, arg3);
    goto label_0x4ffcf8;

label_0x4ffcf4: ;
    return 0;

label_0x4ffcf8: ;
    return (DYVal)DYVal();
}

// [0x4ffd08..0x4ffee4]
DYVal hook_or_fn_0x4ffd08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x108, local_0x188, local_0x208, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x891e00, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xc8), 16);
    if (!r2) goto label_0x4ffda0;

label_0x4ffd58: ;

label_0x4ffd60: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ffd70;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4ffd70: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(reloadAvatarExtension));
    if (!(r4 & 1)) goto label_0x4ffd88;
    r5 = DYMsg(v8[0], @selector(reloadAvatarExtension));
    if ((0 + 1) < r2) goto label_0x4ffd60;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xc8), 16);
    if (r6) goto label_0x4ffd58;
    r7 = DYMsg(g_data_0x891e08, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x208, 16);
    if (!r8) goto label_0x4ffdf8;

label_0x4ffdc8: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ffdd8;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x4ffbf0((*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x4ffdcc;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x208, 16);
    if (r11) goto label_0x4ffdc8;
    r12 = DYMsg(g_data_0x891e10, @selector(allObjects));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x188, 16);
    if (!r13) goto label_0x4ffe54;

label_0x4ffe24: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ffe34;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = hook_or_fn_0x4ffb44((*DYVal(v8))[0]);
    if ((0 + 1) < r13) goto label_0x4ffe28;
    r16 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x188, 16);
    if (r16) goto label_0x4ffe24;
    r17 = DYMsg(g_data_0x891e18, @selector(allObjects));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x108, 16);
    if (!r18) goto label_0x4ffec4;

label_0x4ffe84: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ffe98;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(v8))[0], @selector(setNeedsUpdate));
    if (!(r20 & 1)) goto label_0x4ffeac;
    r21 = DYMsg((*DYVal(v8))[0], @selector(setNeedsUpdate));
    if ((0 + 1) < r18) goto label_0x4ffe8c;
    r22 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x108, 16);
    if (r22) goto label_0x4ffe84;
    r23 = hook_or_fn_0x4ff68c(r17, @selector(setNeedsUpdate), &local_0x0, &local_0x108);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4ffee0;
    return r23;

label_0x4ffee0: ;

label_0x4ffd88: ;
label_0x4ffda0: ;
label_0x4ffdcc: ;
label_0x4ffdd8: ;
label_0x4ffdf8: ;
label_0x4ffe28: ;
label_0x4ffe34: ;
label_0x4ffe54: ;
label_0x4ffe8c: ;
label_0x4ffe98: ;
label_0x4ffeac: ;
label_0x4ffec4: ;
    return (DYVal)DYVal();
}

// [0x4ffee4..0x4fff38]
DYVal hook_or_fn_0x4ffee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x4fff2c;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYMsg(arg0, @selector(convertRect:toView:), 0, arg3);
    r3 = DYCallSDK(NSStringFromCGRect, arg0, arg1, 0, arg3);
    return r3;

label_0x4fff2c: ;
    return @"-";
}

// [0x5005bc..0x5006e4] // Keys: DYInsProfileAddFriendMode, DYInsProfileAvatarPlusMode, DYInsProfileCapsuleMode, DYInsProfileSearchMode
DYVal hook_or_fn_0x5005bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v19, v21;
    r1 = hook_or_fn_0x4c37e0(v19, v21, @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = DYMsg(v19, @selector(isEqualToString:), @"DYInsProfileAddFriendMode");
    if ((r2 & 1)) goto label_0x500638;
    r3 = DYMsg(v19, @selector(isEqualToString:), @"DYInsProfileVisitorMode");
    if ((r3 & 1)) goto label_0x500638;
    r4 = DYMsg(v19, @selector(isEqualToString:), @"DYInsProfileSearchMode");
    if ((r4 & 1)) goto label_0x500638;
    r5 = DYMsg(v19, @selector(isEqualToString:), @"DYInsProfileSideBarMode");
    if (!(r5 & 1)) goto label_0x500690;

label_0x500638: ;
    r6 = hook_or_fn_0x500740(&hook_or_fn_0x50166c);
    r7 = DKSettingsAttachOnChangeBlock(r1, r6);
    r8 = hook_or_fn_0x4c30b8(r1, r6);
    return r1;

label_0x500690: ;
    r9 = DYMsg(v19, @selector(isEqualToString:), @"DYInsProfileAvatarPlusMode");
    if ((r9 & 1)) goto label_0x5006b0;
    r10 = DYMsg(v19, @selector(isEqualToString:), @"DYInsProfileSwitchAccountMode");
    if (!(r10 & 1)) goto label_0x5006bc;

label_0x5006b0: ;
    goto label_0x500640;

label_0x5006bc: ;
    r11 = DYMsg(v19, @selector(isEqualToString:), @"DYInsProfileCapsuleMode");
    goto label_0x500640;

label_0x500640: ;
    return (DYVal)DYVal();
}

// [0x5006e4..0x500740]
DYVal hook_or_fn_0x5006e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = DKMakeSwitchSettingItem(v8, arg1, arg0[0x30], arg3);
    r2 = hook_or_fn_0x500740(&hook_or_fn_0x500dcc, arg1, arg0[0x30], arg3);
    r3 = DKSettingsAttachOnChangeBlock(r1, r2, arg0[0x30], arg3);
    return r1;
}

// [0x500740..0x500774]
DYVal hook_or_fn_0x500740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x8;
    return &local_0x8;
}

// [0x500774..0x5007dc] // Refs: NSThread
DYVal hook_or_fn_0x500774(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x5007ac;
    return (arg0[0x20])(arg0[0x20], arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return r2;

label_0x5007ac: ;
    return (DYVal)DYVal();
}

// [0x5007dc..0x5007e4]
DYVal hook_or_fn_0x5007dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20])(arg0[0x20], arg1, arg2, arg3);
}

// [0x5007e4..0x50084c] // GlobalBlock struct @ 0x751e20 | Keys: DYInsProfileRemoveServiceArea
DYVal __global_block_invoke_0x5007e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsProfileRemoveServiceArea", @"移除主页功能区", @"移除个人主页的功能区（观看历史、稍后再看、全部功能等入口所在的一整行），下方内容随之上移，不占位。开启后隐藏个人主页右上角侧栏入口。", arg3);
    r2 = hook_or_fn_0x500740(&hook_or_fn_0x50084c, @"移除主页功能区", @"移除个人主页的功能区（观看历史、稍后再看、全部功能等入口所在的一整行），下方内容随之上移，不占位。开启后隐藏个人主页右上角侧栏入口。", arg3);
    r3 = DKSettingsAttachOnChangeBlock(r1, r2, @"移除个人主页的功能区（观看历史、稍后再看、全部功能等入口所在的一整行），下方内容随之上移，不占位。开启后隐藏个人主页右上角侧栏入口。", arg3);
    return r1;
}

// [0x50084c..0x500850]
DYVal hook_or_fn_0x50084c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4ff140(arg0, arg1, arg2, arg3);
}

// [0x500850..0x500864]
DYVal hook_or_fn_0x500850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4ffd08(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4ff140(r1, arg1, arg2, arg3);
}

// [0x5008ec..0x500be0] // Refs: NSArray, NSMutableArray, NSString, NSThread
DYVal hook_or_fn_0x5008ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x891ea8)(arg0, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x500a6c;
    r4 = DYMsg(r1, @selector(count));
    if (!r4) goto label_0x500a6c;
    r5 = hook_or_fn_0x500c78(arg0, r2, v30, arg3);
    if (!(r5 & 1)) goto label_0x500a6c;
    r6 = DYMsg(r1, @selector(count));
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r6);
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r8) goto label_0x500a44;

label_0x500990: ;
    if (@selector(photoDeck) == @selector(iconOnlyMode)) goto label_0x5009a8;
    r9 = DYCallSDK(objc_enumerationMutation, r1);

label_0x5009a8: ;
    r10 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(profileTabType));
    if (!(r10 & 1)) goto label_0x5009f0;
    r11 = DYMsg(v8[0], @selector(profileTabType));
    if (!r11) goto label_0x500a18;
    if (r11 == 2) goto label_0x5009f8;
    if (r11 == 16) goto label_0x500a0c;
    if (r11 == 46) goto label_0x500a04;
    if (r11 != 38) goto label_0x5009f0;
    goto label_0x500a20;
    goto label_0x500a2c;

label_0x5009f8: ;
    goto label_0x500a20;

label_0x500a04: ;
    goto label_0x500a20;

label_0x500a0c: ;
    goto label_0x500a20;

label_0x500a18: ;

label_0x500a20: ;
    r12 = DKPrefBool();
    if ((r12 & 1)) goto label_0x500a30;
    r13 = DYMsg(r7, @selector(addObject:), v8[0]);
    if ((0 + 1) < r8) goto label_0x50099c;
    r14 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r14) goto label_0x500990;
    r15 = DYMsg(r7, @selector(count));
    r16 = DYMsg(r1, @selector(count));
    if (r15 != r16) goto label_0x500a8c;
    goto label_0x500bcc;
    if (stack_chk_guard != v8) goto label_0x500bdc;
    return r1;

label_0x500a8c: ;
    r17 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r17) goto label_0x500b18;
    r18 = hook_or_fn_0x500cbc(r1);
    r19 = hook_or_fn_0x500cbc(r7);
    r20 = DYMsg(r7, @selector(count));
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[%@] → [%@]%@");
    g_data_0x891e98 = r21;
    r22 = DYMsg(r7, @selector(count));
    if (!r22) goto label_0x500bc4;
    r23 = DYMsg(r7, @selector(copy));
    r24 = DYCallSDK(object_getClass, arg0, @"[%@] → [%@]%@");
    r25 = DYCallSDK(class_getInstanceVariable, r24, "_tabArray", @"[%@] → [%@]%@");
    r26 = DYCallSDK(class_getInstanceVariable, r24, "_numOfTab", @"[%@] → [%@]%@");
    if (!r25) goto label_0x500bb8;
    if (!r26) goto label_0x500bb8;
    r27 = DYCallSDK(ivar_getTypeEncoding, r25, "_numOfTab", @"[%@] → [%@]%@");
    r28 = DYCallSDK(ivar_getTypeEncoding, r26, "_numOfTab", @"[%@] → [%@]%@");
    if (!r27) goto label_0x500bb8;
    if ((*DYVal(r27)) != 64) goto label_0x500bb8;
    if (!r28) goto label_0x500bb8;
    if ((*DYVal(r28)) != 0x71) goto label_0x500bb8;
    if (r28[0x1]) goto label_0x500bb8;
    r29 = DYCallSDK(object_setIvarWithStrongDefault, arg0, r25, r23);
    r30 = DYMsg(r23, @selector(count));
    r31 = DYCallSDK(ivar_getOffset, r26, r25, r23);
    arg0[r31] = r30;
    goto label_0x500bcc;
    goto label_0x500a74;

label_0x500bdc: ;

label_0x50099c: ;
label_0x5009f0: ;
label_0x500a2c: ;
label_0x500a30: ;
label_0x500a44: ;
label_0x500a6c: ;
label_0x500a74: ;
label_0x500b18: ;
label_0x500bb8: ;
label_0x500bc4: ;
label_0x500bcc: ;
    return (DYVal)DYVal();
}

// [0x500be0..0x500c78] // Refs: NSHashTable
DYVal hook_or_fn_0x500be0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x891eb8)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(tabHelper), arg2, arg3);
    if (!(r2 & 1)) goto label_0x500c28;
    r3 = DYMsg(arg0, @selector(tabHelper));
    goto label_0x500c2c;

label_0x500c28: ;

label_0x500c2c: ;
    r4 = hook_or_fn_0x500c78(0);
    if (!r4) goto label_0x500c6c;
    if (g_data_0x891e90) goto label_0x500c68;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891e90 = r5;
    r6 = DYMsg(g_data_0x891e90, @selector(addObject:), arg0);

label_0x500c6c: ;
    return 0;

label_0x500c68: ;
    return (DYVal)DYVal();
}

// [0x500c78..0x500cbc]
DYVal hook_or_fn_0x500c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(p_isCurrentUser), arg2, arg3);
    if (!(r1 & 1)) goto label_0x500ca8;
    r2 = DYMsg(arg0, @selector(p_isCurrentUser));
    goto label_0x500cac;

label_0x500ca8: ;
    return 0;

label_0x500cac: ;
    return (DYVal)DYVal();
}

// [0x500cbc..0x500dcc] // Refs: NSMutableArray, NSString
DYVal hook_or_fn_0x500cbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(count));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r1);
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x500d90;

label_0x500d10: ;
    if (@selector(photoDeck) == @selector(iconOnlyMode)) goto label_0x500d28;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x500d28: ;
    r5 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(profileTabType));
    if (!(r5 & 1)) goto label_0x500d70;
    r6 = DYMsg(v8[0], @selector(profileTabType));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r8 = DYMsg(r2, @selector(addObject:), r7);
    if (!(r5 & 1)) goto label_0x500d7c;
    if ((0 + 1) < r3) goto label_0x500d1c;
    r9 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r9) goto label_0x500d10;
    r10 = DYMsg(r2, @selector(componentsJoinedByString:), @",");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x500dc8;
    return r10;

label_0x500dc8: ;

label_0x500d1c: ;
label_0x500d70: ;
label_0x500d7c: ;
label_0x500d90: ;
    return (DYVal)DYVal();
}

// [0x500dcc..0x500f0c]
DYVal hook_or_fn_0x500dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x891e90, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x500ef4;

label_0x500e10: ;
    if (@selector(naviBarComponent) == g_data_0x891000) goto label_0x500e44;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x500e44: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(tabHelper));
    if (!(r4 & 1)) goto label_0x500e6c;
    r5 = DYMsg(v8[0], @selector(tabHelper));
    goto label_0x500e70;

label_0x500e6c: ;

label_0x500e70: ;
    r6 = hook_or_fn_0x500c78(0);
    if (!r6) goto label_0x500edc;
    r7 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(user));
    if (!(r7 & 1)) goto label_0x500edc;
    r8 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(updateUser:shouldRefreshTab:));
    if (!(r8 & 1)) goto label_0x500edc;
    r9 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(p_updateTabView));
    if (!(r9 & 1)) goto label_0x500edc;
    r10 = DYMsg(0, @selector(user));
    if (!r10) goto label_0x500ed0;
    r11 = DYMsg(0, @selector(updateUser:shouldRefreshTab:), r10, 1);
    r12 = DYMsg(v8[0], @selector(p_updateTabView));
    if ((0 + 1) < r2) goto label_0x500e38;
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x500e10;
    if (stack_chk_guard != v8) goto label_0x500f08;
    return r1;

label_0x500f08: ;

label_0x500e38: ;
label_0x500ed0: ;
label_0x500edc: ;
label_0x500ef4: ;
    return (DYVal)DYVal();
}

// [0x50104c..0x501078]
DYVal hook_or_fn_0x50104c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891ed8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x501614(arg0, 1, r1, arg3);
}

// [0x501078..0x5010c4]
DYVal hook_or_fn_0x501078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891ee0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x501434(arg0, 1, r1, arg3);
    return r1;
}

// [0x5010c4..0x5010f0]
DYVal hook_or_fn_0x5010c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891ef0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x501614(arg0, 2, r1, arg3);
}

// [0x5010f0..0x50113c]
DYVal hook_or_fn_0x5010f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891ef8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x501434(arg0, 2, r1, arg3);
    return r1;
}

// [0x50113c..0x501168]
DYVal hook_or_fn_0x50113c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891f08)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x501614(arg0, 3, r1, arg3);
}

// [0x501168..0x5011b4]
DYVal hook_or_fn_0x501168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891f10)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x501434(arg0, 3, r1, arg3);
    return r1;
}

// [0x5011b4..0x5011e0]
DYVal hook_or_fn_0x5011b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891f20)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x501614(arg0, 4, r1, arg3);
}

// [0x5011e0..0x50122c]
DYVal hook_or_fn_0x5011e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891f28)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x501434(arg0, 4, r1, arg3);
    return r1;
}

// [0x50122c..0x5012cc]
DYVal hook_or_fn_0x50122c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = (g_data_0x891f38)(arg0, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x5012b4;

label_0x501270: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x891f38))) goto label_0x501280;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x5013a4((*DYVal(v8))[0]);
    if (r5) goto label_0x501298;
    r6 = hook_or_fn_0x02d268((*DYVal(v8))[0]);
    if (d0 <= d8) goto label_0x5012a0;

label_0x501298: ;
    r7 = hook_or_fn_0x5013f4((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x501274;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x501270;
    if (stack_chk_guard != v8) goto label_0x5012c8;
    return r2;

label_0x5012c8: ;

label_0x501274: ;
label_0x501280: ;
label_0x5012a0: ;
label_0x5012b4: ;
    return (DYVal)DYVal();
}

// [0x5012cc..0x5013a4]
DYVal hook_or_fn_0x5012cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x891f40)(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x501370;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x50137c;

label_0x501324: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x891f40))) goto label_0x501334;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x5013a4((*DYVal(v8))[0]);
    if (!r5) goto label_0x501354;
    r6 = hook_or_fn_0x5013d8(r5);
    if (r6 != 2) goto label_0x501354;
    r7 = DYMsg(r1, @selector(isDescendantOfView:), (*DYVal(v8))[0]);
    if ((r7 & 1)) goto label_0x501378;
    if ((0 + 1) < r3) goto label_0x501328;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x501324;
    goto label_0x50137c;

label_0x501370: ;
    goto label_0x501384;

label_0x501378: ;
    if (stack_chk_guard != v8) goto label_0x5013a0;
    return 0;

label_0x5013a0: ;

label_0x501328: ;
label_0x501334: ;
label_0x501354: ;
label_0x50137c: ;
label_0x501384: ;
    return (DYVal)DYVal();
}

// [0x5013a4..0x5013d8]
DYVal hook_or_fn_0x5013a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf8d, arg2, arg3);
    r2 = DYMsg(r1, @selector(integerValue));
    return r2;
}

// [0x5013d8..0x5013f4]
DYVal hook_or_fn_0x5013d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((arg0 - 1) >= 4) goto label_0x5013f0;
    return hook_or_fn_0x02c5e4(DYVal(0x751f88)[(arg0 - 1)], arg1, arg2, arg3);
    return 0;

label_0x5013f0: ;
    return (DYVal)DYVal();
}

// [0x5013f4..0x501434]
DYVal hook_or_fn_0x5013f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x5013a4(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x5013d8(r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x501434..0x50159c] // Refs: AWEProfileNavigationBaseComponent, NSHashTable, NSNumber, NSThread
DYVal hook_or_fn_0x501434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x50158c;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x50158c;
    r4 = hook_or_fn_0x50159c(arg0, r1, arg2, arg3);
    if (!r4) goto label_0x5014a8;
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg1);
    goto label_0x5014ac;

label_0x5014a8: ;

label_0x5014ac: ;
    r6 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88bf8d, 0, 1);
    if (!r4) goto label_0x5014c0;

label_0x5014c0: ;
    if (g_data_0x891ec8) goto label_0x5014f0;
    r7 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891ec8 = r7;
    r8 = DYMsg(g_data_0x891ec8, @selector(addObject:), arg2);
    r9 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(delegate), arg2);
    if (!(r9 & 1)) goto label_0x501520;
    r10 = DYMsg(arg0, @selector(delegate));
    if (r4) goto label_0x501528;
    goto label_0x501588;

label_0x501520: ;
    if (!r4) goto label_0x501588;

label_0x501528: ;
    if (g_data_0x891f50) goto label_0x501548;
    g_data_0x891f50 = DYCallSDK(objc_getClass, "AWEProfileNavigationBaseComponent");
    r11 = DYCallSDK(objc_opt_isKindOfClass, 0, DYCallSDK(objc_getClass, "AWEProfileNavigationBaseComponent"));
    if (!(r11 & 1)) goto label_0x501588;
    if (g_data_0x891ec0) goto label_0x501584;
    r12 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891ec0 = r12;
    r13 = DYMsg(g_data_0x891ec0, @selector(addObject:), 0);
    return arg2;

label_0x5014f0: ;
label_0x501548: ;
label_0x501584: ;
label_0x501588: ;
label_0x50158c: ;
    return (DYVal)DYVal();
}

// [0x50159c..0x501614]
DYVal hook_or_fn_0x50159c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(profileContext), arg2, arg3);
    if (!(r1 & 1)) goto label_0x5015d8;
    r2 = DYMsg(arg0, @selector(profileContext));
    goto label_0x5015dc;

label_0x5015d8: ;

label_0x5015dc: ;
    r3 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(isCurrentUser));
    if (!(r3 & 1)) goto label_0x5015fc;
    r4 = DYMsg(0, @selector(isCurrentUser));
    goto label_0x501600;

label_0x5015fc: ;
    return 0;

label_0x501600: ;
    return (DYVal)DYVal();
}

// [0x501614..0x50166c]
DYVal hook_or_fn_0x501614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg2) goto label_0x501650;
    r1 = hook_or_fn_0x5013d8(arg1, arg1, arg2, arg3);
    if (r1 != 2) goto label_0x501658;
    r2 = hook_or_fn_0x50159c(arg0, arg1, arg2, arg3);
    goto label_0x50165c;

label_0x501650: ;
    goto label_0x50165c;

label_0x501658: ;
    return 1;

label_0x50165c: ;
    return (DYVal)DYVal();
}

// [0x50166c..0x501760]
DYVal hook_or_fn_0x50166c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x891ec0, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r2) goto label_0x5016f0;

label_0x5016b4: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x5016c8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(v8))[0], @selector(reloadData));
    if (!(r4 & 1)) goto label_0x5016dc;
    r5 = DYMsg((*DYVal(v8))[0], @selector(reloadData));
    if ((0 + 1) < r2) goto label_0x5016bc;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r6) goto label_0x5016b4;
    r7 = DYMsg(g_data_0x891ec8, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r8) goto label_0x501748;

label_0x50171c: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x50172c;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x5013f4((*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x501720;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r11) goto label_0x50171c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x50175c;
    return r7;

label_0x50175c: ;

label_0x5016bc: ;
label_0x5016c8: ;
label_0x5016dc: ;
label_0x5016f0: ;
label_0x501720: ;
label_0x50172c: ;
label_0x501748: ;
    return (DYVal)DYVal();
}

// [0x501824..0x50185c] // Keys: DYInsHideProfileUGCGuide
DYVal hook_or_fn_0x501824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsHideProfileUGCGuide", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x501848;
    return r1;

label_0x501848: ;
    return (g_data_0x891f68)(arg0, arg1, g_data_0x891f68);
}

// [0x50185c..0x50189c] // Keys: DYInsHideProfileUGCGuide
DYVal hook_or_fn_0x50185c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x891f70)(arg0, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsHideProfileUGCGuide", arg1, arg2, arg3);
    r3 = DYMsg(arg0, @selector(bodyView));
    r4 = DYMsg(r3, @selector(setHidden:), r2);
    return r3;
}

// [0x50189c..0x5018b8] // GlobalBlock struct @ 0x751e80 | Keys: DYInsHideProfileUGCGuide
DYVal __global_block_invoke_0x50189c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsHideProfileUGCGuide", @"移除个人主页发作品区域", @"隐藏「作品」下方的去发布等引导元素", arg3);
}

// [0x5018b8..0x50193c]
DYVal hook_or_fn_0x5018b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4e49b0(arg0, "_inputBarElementContainer", arg2, arg3);
    r2 = hook_or_fn_0x50193c(arg0, "_leftButtons", r1, arg3);
    *arg1 = r2;
    r3 = hook_or_fn_0x50193c(arg0, "_rightButtons", r1, arg3);
    *arg2 = r3;
    return arg0;
}

// [0x50193c..0x501a20] // Refs: NSMutableArray, UIView
DYVal hook_or_fn_0x50193c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x4e49b0(arg0, arg1, arg2, v30);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x5019fc;

label_0x5019a0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x5019b0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x5019e8;
    r7 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r7 & 1)) goto label_0x5019e8;
    r8 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 > d8) goto label_0x5019e8;
    r9 = DYMsg((*DYVal(v8))[0], @selector(isDescendantOfView:), arg2);
    if (!r9) goto label_0x5019e8;
    r10 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x5019a4;
    r11 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x5019a0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x501a1c;
    return r1;

label_0x501a1c: ;

label_0x5019a4: ;
label_0x5019b0: ;
label_0x5019e8: ;
label_0x5019fc: ;
    return (DYVal)DYVal();
}

// [0x501a20..0x501c4c]
DYVal hook_or_fn_0x501a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x8;
    DYVal v23, v26, v29, v3, v30;
    double d12 = 0.0;
    r1 = hook_or_fn_0x4e49b0(arg0, "_inputBarElementContainer", v30, arg3);
    r2 = hook_or_fn_0x4e49b0(arg0, "_textViewBackgroundView", v30, arg3);
    if (!r1) goto label_0x501c28;
    if (!r2) goto label_0x501c28;
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectIsEmpty, r3, "_textViewBackgroundView", v30, arg3);
    if (!(r4 & 1)) goto label_0x501a88;
    goto label_0x501c28;

label_0x501a88: ;
    r5 = hook_or_fn_0x5018b8(arg0, (v29 - 0xa0), (v29 - 0xa8));
    r6 = DYMsg(r2, @selector(bounds));
    r7 = DYMsg(r2, @selector(convertRect:toView:), r1, v3);
    r8 = DYMsg(v23, @selector(count));
    r9 = DYMsg(v26, @selector(count));
    r10 = DYCallSDK(bzero, &local_0x8, 240, r1);
    r11 = DYCallSDK(CGRectIsEmpty, r10, 240, r1);
    if (r9 > 4) goto label_0x501c08;
    if ((r11 & 1)) goto label_0x501c08;
    r12 = DYCallSDK(CGRectGetHeight, r11, 240, r1);
    if (d12 <= 0.0) goto label_0x501c08;
    r13 = DYCallSDK(CGRectGetMaxY, r12, 240, r1);

label_0x501b18: ;
    if (r8 == 0) goto label_0x501b44;
    r14 = DYCallSDK(CGRectGetMinX);
    goto label_0x501b18;

label_0x501b44: ;
    if (!r9) goto label_0x501b84;
    r15 = DYCallSDK(CGRectGetMaxX);
    if ((r9 - 1)) goto label_0x501b58;

label_0x501b84: ;
    if (!r8) goto label_0x501bc4;
    r16 = DYCallSDK(CGRectGetMaxX);
    if (!r9) goto label_0x501bd4;

label_0x501bac: ;
    r17 = DYCallSDK(CGRectGetMinX);
    goto label_0x501be0;
    r18 = DYCallSDK(CGRectGetMinX, r17);
    if (r9) goto label_0x501bac;
    r19 = DYCallSDK(CGRectGetMaxX, r18);
    r20 = DYCallSDK(CGRectGetMinY, r19);
    r21 = DYCallSDK(CGRectGetHeight, r20);
    *&local_0x8 = d12;
    r22 = DYCallSDK(memcpy, arg1, &local_0x8, 240);
    r23 = DYCallSDK(CGRectIsEmpty, r22, &local_0x8, 240);
    return r9;

label_0x501b58: ;
label_0x501bc4: ;
label_0x501bd4: ;
label_0x501be0: ;
label_0x501c08: ;
label_0x501c28: ;
    return (DYVal)DYVal();
}

// [0x501c4c..0x501dd4]
DYVal hook_or_fn_0x501c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10;
    if (!arg0) goto label_0x501d9c;
    if (!arg1) goto label_0x501d9c;
    r1 = hook_or_fn_0x501dd4(arg0, arg1, arg2, arg3);
    if (arg1 != r1) goto label_0x501d98;
    r2 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4e4be0(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x501d9c;
    r4 = hook_or_fn_0x4e49b0(arg0, "_inputBarElementContainer", arg2, arg3);
    r5 = hook_or_fn_0x4e49b0(arg1, "internalTextView", arg2, arg3);
    if (!r5) goto label_0x501d94;
    r6 = DYMsg(arg1, @selector(isDescendantOfView:), r4);
    if (!r6) goto label_0x501d94;
    r7 = hook_or_fn_0x501a20(arg0, &local_0x10, r4, arg3);
    if (!r7) goto label_0x501d94;
    r8 = DYMsg(r4, @selector(convertRect:toView:), arg1, arg3);
    r9 = DYMsg(r5, @selector(textContainer));
    r10 = DYMsg(r9, @selector(lineFragmentPadding));
    r11 = DYCallSDK(CGRectGetMinX, r9, &local_0x10, arg1, arg3);
    r12 = DYMsg(r5, @selector(textContainerInset));
    r13 = DYMsg(arg1, @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13, &local_0x10, arg1, arg3);
    r15 = DYCallSDK(CGRectGetMaxX, r14, &local_0x10, arg1, arg3);
    r16 = DYMsg(r5, @selector(textContainerInset));
    return arg0;

label_0x501d94: ;
label_0x501d98: ;
label_0x501d9c: ;
    return (DYVal)DYVal();
}

// [0x501dd4..0x501e1c]
DYVal hook_or_fn_0x501dd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4e4ca4(arg0, @"IESIMInputTextComponent", arg2, arg3);
    r2 = hook_or_fn_0x4e49b0(r1, "_textView", arg2, arg3);
    return r2;
}

// [0x501e1c..0x501eb0]
DYVal hook_or_fn_0x501e1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x501e98;

label_0x501e40: ;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    r3 = DYMsg(r2, @selector(windowScene));
    if (r3) goto label_0x501e9c;
    r4 = DYMsg(arg0, @selector(parentViewController));
    if (r4) goto label_0x501e40;

label_0x501e98: ;
    return 0;

label_0x501e9c: ;
    return (DYVal)DYVal();
}

// [0x501eb0..0x501f38]
DYVal hook_or_fn_0x501eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x501e1c(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(traitCollection));
    r3 = DYMsg(r2, @selector(userInterfaceStyle));
    if (r3) goto label_0x501f20;
    r4 = DYMsg(arg0, @selector(view));
    r5 = DYMsg(r4, @selector(traitCollection));
    r6 = DYMsg(r5, @selector(userInterfaceStyle));

label_0x501f20: ;
    return ((r6 > 1) ? r6 : (0 + 1));
}

// [0x501f38..0x502af4] // Refs: DKChatGlassStore, NSArray, NSThread, UIColor
DYVal hook_or_fn_0x501f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135;
    DYVal local_0x108, local_0x110, local_0x118, local_0x198, local_0x218, local_0x58, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v23, v3, v30, v4, v5, v7, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x501fa0;
    if (!arg0) goto label_0x501fd4;
    if ((g_data_0x88bf8e & 1)) goto label_0x501fd4;
    r2 = hook_or_fn_0x4e4a18(arg0, v30, arg2, arg3);
    r3 = hook_or_fn_0x4e4be0(r2, v30, arg2, arg3);
    r4 = hook_or_fn_0x4e4c30(r2, v30, arg2, arg3);
    if ((r3 & 1)) goto label_0x501ff0;
    if ((r4 & 1)) goto label_0x501ff0;
    r5 = hook_or_fn_0x502afc(arg0, v30, arg2, arg3);
    goto label_0x501fd0;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x58, arg2, arg3);
    if (stack_chk_guard != &hook_or_fn_0x502af4) goto label_0x502af0;
    return arg0;

label_0x501ff0: ;
    g_data_0x88bf8e = 1;
    r7 = hook_or_fn_0x4e4d50(arg0);
    if (!r3) goto label_0x5020d8;
    r8 = hook_or_fn_0x501a20(arg0, &local_0x218);
    if (!r8) goto label_0x5021f4;
    r9 = hook_or_fn_0x4e49b0(arg0, "_inputBarElementContainer");
    r10 = hook_or_fn_0x5018b8(arg0, &local_0x198, &local_0x118);

label_0x502050: ;
    if (arg0 == 0) goto label_0x5020e0;
    r11 = DYMsg(0x88b000, @selector(objectAtIndexedSubscript:), 0);
    r12 = DYMsg(r11, @selector(superview));
    if (r12 == r9) goto label_0x5020b0;
    r13 = DYMsg(r11, @selector(superview));
    r14 = DYMsg(r9, @selector(convertRect:toView:), r13, v3);
    goto label_0x5020b8;

label_0x5020b0: ;
    r15 = hook_or_fn_0x502b64(r11);
    goto label_0x502050;

label_0x5020d8: ;
    r16 = hook_or_fn_0x4e4c7c();
    goto label_0x502264;

label_0x5020e0: ;

label_0x5020f0: ;
    if (arg0 == 0) goto label_0x502178;
    r17 = DYMsg(v23, @selector(objectAtIndexedSubscript:), 0);
    r18 = DYMsg(r17, @selector(superview));
    if (r18 == r9) goto label_0x502150;
    r19 = DYMsg(r17, @selector(superview));
    r20 = DYMsg(r9, @selector(convertRect:toView:), r19, v3);
    goto label_0x502158;

label_0x502150: ;
    r21 = hook_or_fn_0x502b64(r17);
    goto label_0x5020f0;

label_0x502178: ;
    r22 = hook_or_fn_0x4e4ca4(arg0, @"IESIMInputAudioComponent");
    r23 = hook_or_fn_0x4e49b0(r22, "_audioInputView");
    if (!r23) goto label_0x5021dc;
    r24 = DYMsg(r23, @selector(isHidden));
    if ((r24 & 1)) goto label_0x5021dc;
    r25 = DYMsg(r23, @selector(isDescendantOfView:), r9);
    if (!r25) goto label_0x5021dc;
    r26 = hook_or_fn_0x502b64(r23, "_audioInputView", r9);
    r27 = hook_or_fn_0x501dd4(arg0, "_audioInputView", r9);
    r28 = DYCallSDK(objc_opt_respondsToSelector, r27, @selector(setContentInsetPurely:), r9);
    if (!(r28 & 1)) goto label_0x502258;
    r29 = DYMsg(r27, @selector(contentInset));
    r30 = hook_or_fn_0x501c4c(arg0, r27, r9);
    if (d9 == d1) goto label_0x502258;
    r31 = DYMsg(r27, @selector(setContentInsetPurely:), r9);
    r32 = DYMsg(r27, @selector(setNeedsLayout));
    r33 = hook_or_fn_0x4e4c24(arg0, r27, r9);

label_0x502264: ;
    r34 = hook_or_fn_0x501eb0(arg0);
    r35 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r35) goto label_0x502ae4;
    r36 = hook_or_fn_0x4e4a18(arg0, 26, 0, 0);
    r37 = hook_or_fn_0x4e49b0(arg0, "_textViewBackgroundView", 0, 0);
    r38 = hook_or_fn_0x4e4be0(r36, "_textViewBackgroundView", 0, 0);
    r39 = hook_or_fn_0x4e4c30(r36, "_textViewBackgroundView", 0, 0);
    if (!r36) goto label_0x5022dc;
    if (!(v8 & 1)) goto label_0x5022dc;
    if (!r38) goto label_0x5022e8;
    if (!r37) goto label_0x5022dc;
    r40 = DYMsg(r37, @selector(bounds));
    r41 = DYCallSDK(CGRectIsEmpty, r40, "_textViewBackgroundView", 0, 0);
    if (!r41) goto label_0x5022e8;

label_0x5022dc: ;
    r42 = hook_or_fn_0x4fca38(arg0);
    goto label_0x502adc;

label_0x5022e8: ;
    r43 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r44 = DYMsg(r43, @selector(syncing));
    if ((r44 & 1)) goto label_0x502ad8;
    r45 = hook_or_fn_0x501e1c(r36, arg0, 1);
    if (!r45) goto label_0x50238c;
    r46 = DYMsg(g_data_0x891c38, @selector(containsObject:), r45);
    if ((r46 & 1)) goto label_0x50238c;
    r47 = DYMsg(g_data_0x891c38, @selector(addObject:), r45);
    r48 = DYMsg(objc_getClass("UITraitUserInterfaceStyle"), @selector(class));
    r49 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x218, 1);
    r50 = DYMsg(r45, @selector(registerForTraitChanges:withHandler:), r49, __global_block_0x4fd0c4);
    if (!r38) goto label_0x502498;
    r51 = DYMsg(r43, @selector(beginWithClear:style:), v0, r34);
    r52 = DYMsg(r36, @selector(view));
    r53 = DYMsg(r43, @selector(clearBackingOfView:), r52);
    r54 = DYMsg(@[@"_inputBarContainer", @"_inputBarElementContainer", @"_textViewBackgroundView", @"_textViewAboveBackgroundView", @"_textViewBackgroundViewBlurView", @"_bottomBackgroundView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x118, 16);
    if (!r54) goto label_0x502528;

label_0x502414: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x502424;
    r55 = DYCallSDK(objc_enumerationMutation, @[@"_inputBarContainer", @"_inputBarElementContainer", @"_textViewBackgroundView", @"_textViewAboveBackgroundView", @"_textViewBackgroundViewBlurView", @"_bottomBackgroundView"]);

label_0x502424: ;
    r56 = DYMsg(v8[0], @selector(UTF8String));
    r57 = hook_or_fn_0x4e49b0(arg0, r56);
    r58 = DYMsg(r43, @selector(clearBackingOfView:), r57);
    r59 = DYMsg(v8[0], @selector(isEqualToString:), @"_bottomBackgroundView");
    if (!r59) goto label_0x502474;
    if (!r58) goto label_0x502474;
    if ((0 + 1) < r54) goto label_0x502418;
    r60 = DYMsg(@[@"_inputBarContainer", @"_inputBarElementContainer", @"_textViewBackgroundView", @"_textViewAboveBackgroundView", @"_textViewBackgroundViewBlurView", @"_bottomBackgroundView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x118, 16);
    if (r60) goto label_0x502414;
    goto label_0x50252c;

label_0x502498: ;
    r61 = hook_or_fn_0x4e4c7c();
    r62 = DYMsg(r43, @selector(beginWithClear:style:), r61, v8[0]);
    r63 = hook_or_fn_0x4fccc8(r43, arg0, r61, v8[0]);
    if (!r63) goto label_0x502518;
    r64 = DYMsg(r60, @selector(view));
    r65 = DYMsg(r43, @selector(clearBackingOfView:), r64);
    r66 = hook_or_fn_0x4e49b0(arg0, "_bottomBackgroundView", r64, v8[0]);
    r67 = DYMsg(r43, @selector(clearBackingOfView:), r66);
    r68 = hook_or_fn_0x4fcaf0(r43, r60, r66, v8[0]);
    r69 = DYMsg(r43, @selector(end));
    goto label_0x502ad8;

label_0x502528: ;

label_0x50252c: ;
    r70 = DYMsg(r36, @selector(view));
    r71 = DYMsg(r70, @selector(superview));
    if (!r71) goto label_0x5027b4;
    r72 = DYMsg(r71, @selector(backgroundColor));
    r73 = DYCallSDK(objc_getAssociatedObject, r71, 0x88bf8b);
    r74 = DYMsg(r73, @selector(boolValue));
    if (!r72) goto label_0x5025b4;
    r75 = DYMsg(r72, @selector(CGColor));
    r76 = DYCallSDK(CGColorGetAlpha, r75, 0x88bf8b);
    if (!((d0 > 0.01) & 1)) goto label_0x5027b0;

label_0x5025b4: ;
    r77 = DYMsg(arg0, @selector(context));
    r78 = DYMsg(r77, @selector(hostViewController));
    r79 = DYCallSDK(objc_opt_respondsToSelector, r78, @selector(messageListVC));
    if (!(r79 & 1)) goto label_0x50271c;
    r80 = DYMsg(r78, @selector(messageListVC));
    r81 = DYMsg(r80, @selector(viewIfLoaded));
    r82 = DYMsg(r81, @selector(backgroundColor));
    if (!r82) goto label_0x502654;
    r83 = DYMsg(r81, @selector(backgroundColor));
    r84 = DYMsg(r83, @selector(CGColor));
    r85 = DYCallSDK(CGColorGetAlpha, r84, @selector(messageListVC));
    if (d8 >= 0.5) goto label_0x5026d0;

label_0x502654: ;
    r86 = DYCallSDK(objc_opt_respondsToSelector, r80, @selector(tableView));
    if (!(r86 & 1)) goto label_0x5026c8;
    r87 = DYMsg(r80, @selector(tableView));
    r88 = DYMsg(r87, @selector(backgroundColor));
    if (!r88) goto label_0x502700;
    r89 = DYMsg(r87, @selector(backgroundColor));
    r90 = DYMsg(r89, @selector(CGColor));
    r91 = DYCallSDK(CGColorGetAlpha, r90, @selector(tableView));
    if (d8 >= 0.5) goto label_0x5026e8;
    goto label_0x5026fc;

label_0x5026c8: ;
    goto label_0x502708;

label_0x5026d0: ;
    r92 = DYMsg(r81, @selector(backgroundColor));
    goto label_0x502704;

label_0x5026e8: ;
    r93 = DYMsg(r87, @selector(backgroundColor));

label_0x5026fc: ;

label_0x502704: ;
    if (r93) goto label_0x50272c;
    if (!((0 == 0) ? DYVal(r53 ) : DYVal(0))) goto label_0x502740;
    r94 = DYMsg(((0 == 0) ? DYVal(r53 ) : DYVal(0)), @selector(CGColor));
    r95 = DYCallSDK(CGColorGetAlpha, r94);
    if (d0 <= 0.5) goto label_0x502798;

label_0x502740: ;
    if (r34 != 2) goto label_0x502768;
    goto label_0x502778;

label_0x502768: ;
    r96 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r97 = DYCallSDK(objc_setAssociatedObject, r71, 0x88bf8b, kCFBooleanTrue, 1);
    r98 = DYMsg(r71, @selector(setBackgroundColor:), r96);
    r99 = hook_or_fn_0x4fcaf0(r43, r36, r96, 1);
    r100 = hook_or_fn_0x4e49b0(arg0, "_inputBarElementContainer", r96, 1);
    r101 = hook_or_fn_0x501a20(arg0, &local_0x218, r96, 1);
    if (!r101) goto label_0x502aa8;
    r102 = hook_or_fn_0x4e4ca4(arg0, @"IESIMInputAudioComponent", r96, 1);
    r103 = hook_or_fn_0x4e49b0(r102, "_audioInputView", r96, 1);
    r104 = hook_or_fn_0x4e4ca4(arg0, @"IESIMInputTextComponent", r96, 1);
    r105 = hook_or_fn_0x4e49b0(r104, "_textView", r96, 1);
    r106 = hook_or_fn_0x4fcc08(r103, r100, r96, 1);
    if (!r106) goto label_0x5028c4;
    r107 = DYMsg(r43, @selector(clearBackingOfView:), r103);
    r108 = hook_or_fn_0x4e49b0(r102, "_audioInputViewBlurView", r103, 1);
    r109 = DYMsg(r43, @selector(clearBackingOfView:), r108);
    r110 = DYMsg(r103, @selector(bounds));
    r111 = DYCallSDK(CGRectGetHeight, r110, "_audioInputViewBlurView", r108, 1);
    r112 = DYMsg(r103, @selector(bounds));
    goto label_0x502944;
    r113 = hook_or_fn_0x4fcc08(r105, r100, r103, r103);
    if (!r113) goto label_0x502958;
    r114 = DYMsg(r43, @selector(clearBackingOfView:), r105);
    r115 = hook_or_fn_0x4e49b0(r105, "internalTextView", r105, r103);
    r116 = DYMsg(r43, @selector(clearBackingOfView:), r115);
    r117 = DYCallSDK(CGRectGetHeight, r115, "internalTextView", r115, r103);
    r118 = DYMsg(r100, @selector(convertRect:toView:), r105, r103);

label_0x502944: ;
    r119 = DYMsg(v0, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), v2, v3, v4, 1, 0, v7, v8);

label_0x502958: ;
    r120 = hook_or_fn_0x5018b8(arg0, &local_0x110, &local_0x108);
    r121 = DYMsg(r105, @selector(arrayByAddingObjectsFromArray:), r100);
    r122 = DYMsg(r121, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x198, 16);
    if (!r122) goto label_0x502a84;

label_0x5029cc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x5029dc;
    r123 = DYCallSDK(objc_enumerationMutation, r121);

label_0x5029dc: ;
    r124 = DYMsg(r43, @selector(clearBackingOfView:), v8[0]);
    if (!r124) goto label_0x502a18;
    r125 = DYMsg(r124, @selector(CGColor));
    r126 = DYCallSDK(CGColorGetAlpha, r125, v8[0]);
    if (d0 <= d10) goto label_0x502a18;
    goto label_0x502a1c;

label_0x502a18: ;
    r127 = DYMsg(v8[0], @selector(bounds));
    r128 = DYCallSDK(CGRectGetWidth, r127);
    r129 = DYMsg(v8[0], @selector(bounds));
    r130 = DYCallSDK(CGRectGetHeight, r129);
    r131 = DYMsg(v8[0], @selector(bounds));
    r132 = DYMsg(r43, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), v8[0], v8[0], 0, 1, 0, v7, v8);
    if ((0 + 1) < r122) goto label_0x5029d0;
    r133 = DYMsg(r121, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x198, 16);
    if (r133) goto label_0x5029cc;
    r134 = hook_or_fn_0x4fccc8(r43, arg0, &local_0xc0, &local_0x198);
    r135 = DYMsg(r43, @selector(end));
    g_data_0x88bf8e = 0;
    goto label_0x501fd0;

label_0x502af0: ;

label_0x501fa0: ;
label_0x501fd0: ;
label_0x501fd4: ;
label_0x5020b8: ;
label_0x502158: ;
label_0x5021dc: ;
label_0x5021f4: ;
label_0x502258: ;
label_0x50238c: ;
label_0x502418: ;
label_0x502474: ;
label_0x502518: ;
label_0x502700: ;
label_0x502708: ;
label_0x50271c: ;
label_0x50272c: ;
label_0x502778: ;
label_0x502798: ;
label_0x5027b0: ;
label_0x5027b4: ;
label_0x5028c4: ;
label_0x5029d0: ;
label_0x502a1c: ;
label_0x502a84: ;
label_0x502aa8: ;
label_0x502ad8: ;
label_0x502adc: ;
label_0x502ae4: ;
    return (DYVal)DYVal();
}

// [0x502af4..0x502afc]
DYVal hook_or_fn_0x502af4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x501f38(arg0[0x20], arg1, arg2, arg3);
}

// [0x502afc..0x502b64] // Refs: NSThread
DYVal hook_or_fn_0x502afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x502b34;
    if (!arg0) goto label_0x502b58;
    if ((g_data_0x88bf8e & 1)) goto label_0x502b58;
    r2 = hook_or_fn_0x4fca38(arg0, arg1, arg2, arg3);
    goto label_0x502b58;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;

label_0x502b34: ;
label_0x502b58: ;
    return (DYVal)DYVal();
}

// [0x502b64..0x502ba4]
DYVal hook_or_fn_0x502b64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x502b98;
    r1 = DYMsg(arg0, @selector(frame));
    r2 = DYCallSDK(CGRectEqualToRect, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x502b98;
    r3 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x502b98: ;
    return arg0;
}

// [0x502ba4..0x502bac]
DYVal hook_or_fn_0x502ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x502afc(arg0[0x20], arg1, arg2, arg3);
}

#pragma mark - @implementation DKPlaybackStackKind

@implementation DKPlaybackStackKind

// [0x4f80e8..0x4f80fc]
- (id)controller {
    return self->_controller;
}

// [0x4f80fc..0x4f8100]
- (void)setController:(id)controller {
    self->_controller = controller;
    return;
}

// [0x4f8100..0x4f8104]
- (BOOL)bottom {
    return self->_bottom;
}

// [0x4f8104..0x4f8108]
- (void)setBottom:(BOOL)bottom {
    self->_bottom = bottom;
    return;
}


@end
