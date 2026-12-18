// ============================================================================
//  DKHeaderCountPin.mm
//  Subsystem : DK / Features
//  Hierarchy : DKHeaderCountPin : NSObject
//  Layout    : Binary Class @ 0x884120 | Instance Size: 56 bytes
//  Members   : 3 ivars, 3 properties, 9 methods, 37 helper/hook funcs
//  Pref Keys : DYInsCommentRemoveAllTabs, DYInsCommentRemoveAllTopTags
//  Class Refs: AWECommentGuideLunaAnchorView, AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController, AWECommentPanelHeaderSwiftImpl.CommentHeaderTemplateAnchorView, AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderNewCell, AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController, AWECommentSearchAnchorView, AWECommentSwiftBizUI.CommentInteractionBaseLabel, AWEPOIEntryAnchorView (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x22c654..0x22c70c] // Keys: DYInsCommentRemoveAllTabs, DYInsCommentRemoveAllTopTags
DYVal hook_or_fn_0x22c654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DKPrefBool(@"DYInsCommentRemoveAllTopTags", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x22c67c;
    r2 = DKPrefBool(@"DYInsCommentRemoveAllTabs", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x22c684;

label_0x22c67c: ;
    goto label_0x22c6f4;
    r3 = hook_or_fn_0x22c734();
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x22c6f0;

label_0x22c6a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x22c6b4;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r7 = hook_or_fn_0x02c5e4(r6, 0);
    if (r7) goto label_0x22c6ec;
    if ((0 + 1) < r4) goto label_0x22c6a8;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x22c6a4;
    goto label_0x22c6f0;

label_0x22c6ec: ;
    if (stack_chk_guard != v8) goto label_0x22c708;
    return 1;

label_0x22c708: ;

label_0x22c684: ;
label_0x22c6a8: ;
label_0x22c6b4: ;
label_0x22c6f0: ;
label_0x22c6f4: ;
    return (DYVal)DYVal();
}

// [0x22c70c..0x22c734]
DYVal hook_or_fn_0x22c70c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bb28 != -1) goto label_0x22c720;
    return arg0;

label_0x22c720: ;
    return DYCallSDK(dispatch_once, 0x88bb28, __global_block_0x22cbec);
}

// [0x22c734..0x22c780]
DYVal hook_or_fn_0x22c734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e2f8 != -1) goto label_0x22c768;

label_0x22c750: ;
    return g_data_0x88e2f0;

label_0x22c768: ;
    r1 = DYCallSDK(dispatch_once, 0x88e2f8, __global_block_0x22c800);
    goto label_0x22c750;
    return (DYVal)DYVal();
}

// [0x22c780..0x22c7e0]
DYVal hook_or_fn_0x22c780(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = hook_or_fn_0x4c37e0(v8, arg1, @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = hook_or_fn_0x4c30b8(r1, arg1, @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = DKSettingsAttachOnChangeBlock(r2, __global_block_0x22c7e0, @[@"显示", @"隐藏", @"移除"], arg3);
    return r1;
}

// [0x22c7e0..0x22c800] // GlobalBlock struct @ 0x743c60
DYVal __global_block_invoke_0x22c7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x22c654(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x22c7f8;
    return hook_or_fn_0x22c70c(r1, arg1, arg2, arg3);

label_0x22c7f8: ;
    return v0;
}

// [0x22c800..0x22cbec] // GlobalBlock struct @ 0x743c80 | Refs: NSArray
DYVal __global_block_invoke_0x22c800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x60, local_0x78, local_0x90, local_0xa8, local_0xc0, local_0xd8, local_0xf0;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(@"评论区顶部的「大家都在搜」入口。", @selector(stringByAppendingString:), @"隐藏保留原位置与点击；移除收拢占位并禁用入口。当前顶部业务标签被移除时，评论数量与放大、关闭按钮同行。更改后重新打开评论区生效。");
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 3);
    r3 = DYMsg(@"评论区顶部的汽水音乐入口。", @selector(stringByAppendingString:), @"隐藏保留原位置与点击；移除收拢占位并禁用入口。当前顶部业务标签被移除时，评论数量与放大、关闭按钮同行。更改后重新打开评论区生效。");
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 3);
    r5 = DYMsg(@"评论区顶部的地点信息。", @selector(stringByAppendingString:), @"隐藏保留原位置与点击；移除收拢占位并禁用入口。当前顶部业务标签被移除时，评论数量与放大、关闭按钮同行。更改后重新打开评论区生效。");
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 3);
    r7 = DYMsg(@"评论区顶部的游戏标签。", @selector(stringByAppendingString:), @"隐藏保留原位置与点击；移除收拢占位并禁用入口。当前顶部业务标签被移除时，评论数量与放大、关闭按钮同行。更改后重新打开评论区生效。");
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xf0, 3);
    r9 = DYMsg(@"评论区顶部的「观看完整合集」入口。", @selector(stringByAppendingString:), @"隐藏保留原位置与点击；移除收拢占位并禁用入口。当前顶部业务标签被移除时，评论数量与放大、关闭按钮同行。更改后重新打开评论区生效。");
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd8, 3);
    r11 = DYMsg(@"评论区顶部的电视剧标签。", @selector(stringByAppendingString:), @"隐藏保留原位置与点击；移除收拢占位并禁用入口。当前顶部业务标签被移除时，评论数量与放大、关闭按钮同行。更改后重新打开评论区生效。");
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc0, 3);
    r13 = DYMsg(@"评论区顶部的 AI 解析分页。", @selector(stringByAppendingString:), @"隐藏保留分页位置与点击；移除后不再出现该分页。更改后重新打开评论区生效。");
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 3);
    r15 = DYMsg(@"评论区顶部的「玩家讨论」分页。", @selector(stringByAppendingString:), @"隐藏保留分页位置与点击；移除后不再出现该分页。更改后重新打开评论区生效。");
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 3);
    r17 = DYMsg(@"评论区顶部的「门店评价」分页。", @selector(stringByAppendingString:), @"隐藏保留分页位置与点击；移除后不再出现该分页。更改后重新打开评论区生效。");
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 3);
    r19 = DYMsg(@"评论区顶部的「剧集评价」分页。", @selector(stringByAppendingString:), @"隐藏保留分页位置与点击；移除后不再出现该分页。更改后重新打开评论区生效。");
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 3);
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 10);
    g_data_0x88e2f0 = r21;
    if (stack_chk_guard != g_data_0x88e2f0) goto label_0x22cbe8;
    return r1;

label_0x22cbe8: ;
    return (DYVal)DYVal();
}

// [0x22cbec..0x22d000] // GlobalBlock struct @ 0x743ca0 | Refs: AWECommentGuideLunaAnchorView, AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController, AWECommentPanelHeaderSwiftImpl.CommentHeaderTemplateAnchorView, AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderNewCell
DYVal __global_block_invoke_0x22cbec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController")) goto label_0x22cf30;
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderNewCell")) goto label_0x22cf30;
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController")) goto label_0x22cf30;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController"), arg1, arg2, arg3);
    g_data_0x88e300 = r2;
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController"), @selector(setDidTopBarUpdate:), &hook_or_fn_0x22d000, 0x88e308);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController"), @selector(setDidUpdateHeight:), &hook_or_fn_0x22d0b4, 0x88e310);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController"), @selector(currentHeight), &hook_or_fn_0x22d168, 0x88e318);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController"), @selector(sizeForItemAtIndex:model:collectionViewSize:), &hook_or_fn_0x22d1b8, 0x88e320);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController"), @selector(configCell:index:model:), &hook_or_fn_0x22d258, 0x88e328);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderNewCell"), DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderSectionController"), @selector(configCell:index:model:), &hook_or_fn_0x22d258);
    g_data_0x88e330 = r3;
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderNewCell"), @selector(layoutSubviews), &hook_or_fn_0x22d39c, 0x88e338);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"), DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentPanelHeaderNewCell"), @selector(layoutSubviews), &hook_or_fn_0x22d39c);
    g_data_0x88e340 = r4;
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"), @selector(segmentedControlForSectionController:), &hook_or_fn_0x22d400, 0x88e348);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"), @selector(autoFullScreen_topContainerTotalHeight), &hook_or_fn_0x22d604, 0x88e350);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController"), @selector(pinchFullScreen_topContainerTotalHeight), &hook_or_fn_0x22d664, 0x88e358);
    r5 = DYMsg(r1, @selector(addObject:), @"顶部");
    r6 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWERLComponentContainer"), @selector(didRender), @"顶部", &hook_or_fn_0x22d664);
    if (!r6) goto label_0x22cdc8;
    r7 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWERLComponentContainer"), @selector(mountedView), @"顶部", &hook_or_fn_0x22d664);
    if (!r7) goto label_0x22cdc8;
    r8 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWERLComponentContainer"), @selector(mountedView), @"顶部", &hook_or_fn_0x22d664);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWERLComponentContainer"), @selector(didRender), &hook_or_fn_0x22d6c4, 0x88e360);
    r9 = DYMsg(r1, @selector(addObject:), @"业务容器挂载");

label_0x22cdc8: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentSearchAnchorView")) goto label_0x22ce04;
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentSearchAnchorView"));
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentSearchAnchorView"), @selector(setHidden:), &hook_or_fn_0x22d714, 0x88e370);
    r11 = DYMsg(r1, @selector(addObject:), @"搜索守门");

label_0x22ce04: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentGuideLunaAnchorView")) goto label_0x22ce3c;
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentGuideLunaAnchorView"));
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentGuideLunaAnchorView"), @selector(setHidden:), &hook_or_fn_0x22d744, 0x88e380);
    r13 = DYMsg(r1, @selector(addObject:), @"汽水守门");

label_0x22ce3c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEPOIEntryAnchorView")) goto label_0x22ce74;
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWEPOIEntryAnchorView"));
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWEPOIEntryAnchorView"), @selector(setHidden:), &hook_or_fn_0x22d774, 0x88e390);
    r15 = DYMsg(r1, @selector(addObject:), @"POI守门");

label_0x22ce74: ;
    if (!DYCallSDK(NSClassFromString, @"AWEShowPlayletCommentHeaderView")) goto label_0x22ceac;
    r16 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWEShowPlayletCommentHeaderView"));
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWEShowPlayletCommentHeaderView"), @selector(setHidden:), &hook_or_fn_0x22d7a4, 0x88e3a0);
    r17 = DYMsg(r1, @selector(addObject:), @"合集守门");

label_0x22ceac: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentHeaderTemplateAnchorView")) goto label_0x22cee4;
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentHeaderTemplateAnchorView"));
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentPanelHeaderSwiftImpl.CommentHeaderTemplateAnchorView"), @selector(setHidden:), &hook_or_fn_0x22d7d4, 0x88e3b0);
    r19 = DYMsg(r1, @selector(addObject:), @"模板守门");

label_0x22cee4: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentSwiftBizUI.CommentInteractionBaseLabel")) goto label_0x22cf38;
    r20 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentSwiftBizUI.CommentInteractionBaseLabel"));
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(NSClassFromString, @"AWECommentSwiftBizUI.CommentInteractionBaseLabel"), @selector(setFrame:), &hook_or_fn_0x22d804, 0x88e3c0);
    r21 = DYMsg(r1, @selector(addObject:), @"计数守门");
    goto label_0x22cf38;

label_0x22cf30: ;

label_0x22cf38: ;
    r22 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWETabContainerSectionViewModel"));
    g_data_0x88e3d0 = r22;
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(objc_getClass, "AWETabContainerSectionViewModel"), @selector(itemModelsArray), &hook_or_fn_0x22d8ec, 0x88e3d8);
    r23 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESSegmentedControl"), DYCallSDK(objc_getClass, "AWETabContainerSectionViewModel"), @selector(itemModelsArray), &hook_or_fn_0x22d8ec);
    g_data_0x88e3e0 = r23;
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(objc_getClass, "IESSegmentedControl"), @selector(layoutSubviews), &hook_or_fn_0x22da64, 0x88e3e8);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(objc_getClass, "IESSegmentedControl"), @selector(updateSelectedItemWithIndex:animated:), &hook_or_fn_0x22da90, 0x88e3f0);
    DYins_GatedHookMethod("DKCommentHeaderClean", DYCallSDK(objc_getClass, "IESSegmentedControl"), @selector(collectionView:cellForItemAtIndexPath:), &hook_or_fn_0x22dabc, 0x88e3f8);
    r24 = DYMsg(r1, @selector(addObject:), @"分页");
    r25 = DYMsg(r1, @selector(componentsJoinedByString:), @" ");
    g_data_0x88e2c0 = r25;
    return r1;
}

// [0x22d000..0x22d0b4]
DYVal hook_or_fn_0x22d000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x22f2ac(arg0, arg1, arg2, v30);
    r2 = DYMsg(r1, @selector(setNativeTop:), arg2);
    if (!arg2) goto label_0x22d088;
    *&local_0x38 = /* weak */ r1;
    return (g_data_0x88e308)(arg0, arg1, &local_0x8, v30);
    goto label_0x22d098;

label_0x22d088: ;
    return (g_data_0x88e308)(arg0, arg1, 0);
    return arg2;
    r3 = __Unwind_Resume(arg2, arg1, 0);

label_0x22d098: ;
    return (DYVal)DYVal();
}

// [0x22d0b4..0x22d168]
DYVal hook_or_fn_0x22d0b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x22f2ac(arg0, arg1, arg2, v30);
    r2 = DYMsg(r1, @selector(setNativeHeight:), arg2);
    if (!arg2) goto label_0x22d13c;
    *&local_0x38 = /* weak */ r1;
    return (g_data_0x88e310)(arg0, arg1, &local_0x8, v30);
    goto label_0x22d14c;

label_0x22d13c: ;
    return (g_data_0x88e310)(arg0, arg1, 0);
    return arg2;
    r3 = __Unwind_Resume(arg2, arg1, 0);

label_0x22d14c: ;
    return (DYVal)DYVal();
}

// [0x22d168..0x22d1b8]
DYVal hook_or_fn_0x22d168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88e318)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x22f2ac(arg0, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(setHeight:), arg2);
    r4 = hook_or_fn_0x22f0b8(r2, arg1, arg2, arg3);
    return r2;
}

// [0x22d1b8..0x22d258]
DYVal hook_or_fn_0x22d1b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88e320)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x22f2ac(arg0, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(model));
    if (r3 == arg3) goto label_0x22d230;
    goto label_0x22d248;
    r4 = DYMsg(r2, @selector(collapsed));
    if (!r4) goto label_0x22d248;
    r5 = DYMsg(r2, @selector(retainedHeight));
    return r2;

label_0x22d230: ;
label_0x22d248: ;
    return (DYVal)DYVal();
}

// [0x22d258..0x22d39c]
DYVal hook_or_fn_0x22d258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v4;
    r1 = hook_or_fn_0x22f2ac(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(model));
    if (r2 == v4) goto label_0x22d2b0;
    goto label_0x22d2d0;

label_0x22d2b0: ;
    r3 = DYMsg(r1, @selector(cell));
    if (r3 == arg2) goto label_0x22d34c;
    r4 = hook_or_fn_0x22ea6c(r1, 0);
    r5 = DYMsg(r1, @selector(leaf));
    r6 = hook_or_fn_0x22ebc0(r5, 0);
    r7 = DYMsg(r1, @selector(setLeaf:), 0);
    r8 = DYMsg(r1, @selector(countLabel));
    r9 = hook_or_fn_0x22ed84(r8, 0, 0);
    r10 = DYMsg(r1, @selector(setCountLabel:), 0);
    r11 = DYMsg(r1, @selector(setRetainedHeight:), 0);
    r12 = DYMsg(r1, @selector(collapsed));
    if (!r12) goto label_0x22d344;
    r13 = hook_or_fn_0x22ee74(r1, 0, 0);
    r14 = DYMsg(r1, @selector(setCollapsed:), 0);
    r15 = DYMsg(r1, @selector(setCell:), arg2);
    r16 = DYMsg(r1, @selector(setModel:), v4);
    r17 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88be3e, r1, 1);
    return (g_data_0x88e328)(arg0, arg1, arg2, arg3);
    r18 = DYMsg(arg0, @selector(currentHeight));
    r19 = hook_or_fn_0x22e170(r1, arg1, arg2, arg3);
    return arg2;

label_0x22d2d0: ;
label_0x22d344: ;
label_0x22d34c: ;
    return (DYVal)DYVal();
}

// [0x22d39c..0x22d400]
DYVal hook_or_fn_0x22d39c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88e338)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be3e, arg2, arg3);
    r3 = DYMsg(r2, @selector(cell));
    if (r3 != arg0) goto label_0x22d3f4;
    r4 = hook_or_fn_0x22e170(r2, 0x88be3e, arg2, arg3);

label_0x22d3f4: ;
    return r2;
}

// [0x22d400..0x22d604] // Refs: DKCommentHeaderState, NSArray, NSIndexSet, NSMutableIndexSet
DYVal hook_or_fn_0x22d400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x88e348)(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x22de70(r1, @"IESSegmentedControl", arg2, v30);
    if (!r2) goto label_0x22d5dc;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be3e, arg2, v30);
    if (r3) goto label_0x22d484;
    r4 = DYMsg(objc_getClass("DKCommentHeaderState"), @selector(new));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be3e, r4, 1);
    r6 = DYMsg(r4, @selector(setTabSection:), arg2);
    r7 = hook_or_fn_0x22dcec(arg2, @"viewModel", arg2, 1);
    r8 = hook_or_fn_0x22dcec(r7, @"itemModelsArray", arg2, 1);
    r9 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r8, r10, arg2, 1);
    if (!(r11 & 1)) goto label_0x22d57c;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r12) goto label_0x22d578;

label_0x22d508: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x22d518;
    r13 = DYCallSDK(objc_enumerationMutation, r8);
    r14 = hook_or_fn_0x22dd74((*DYVal(v8))[0]);
    if (r14 != 1) goto label_0x22d530;
    goto label_0x22d544;

label_0x22d530: ;
    r15 = hook_or_fn_0x22de0c();
    if (r15 != 1) goto label_0x22d544;
    r16 = DYMsg(r9, @selector(addIndex:), 0);

label_0x22d544: ;
    if ((0 + 1) < r12) goto label_0x22d50c;
    r17 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x22d508;
    if (!(1 & 1)) goto label_0x22d57c;
    r18 = DYMsg(r9, @selector(copy));
    goto label_0x22d598;

label_0x22d57c: ;
    r19 = DYMsg(objc_getClass("NSIndexSet"), @selector(indexSet));
    r20 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be42, r19, 1);
    if (!(0 & 1)) goto label_0x22d5bc;
    r21 = hook_or_fn_0x22db5c(r1, 0x88be42, r19, 1);
    goto label_0x22d5d0;

label_0x22d5bc: ;
    r22 = hook_or_fn_0x22db5c(r1);
    r23 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be42, 0, 1);
    if (stack_chk_guard != v8) goto label_0x22d600;
    return r1;

label_0x22d600: ;

label_0x22d484: ;
label_0x22d50c: ;
label_0x22d518: ;
label_0x22d578: ;
label_0x22d598: ;
label_0x22d5d0: ;
label_0x22d5dc: ;
    return (DYVal)DYVal();
}

// [0x22d604..0x22d664]
DYVal hook_or_fn_0x22d604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88e350)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be3e, arg2, arg3);
    r3 = DYMsg(r2, @selector(collapsed));
    if (!r3) goto label_0x22d654;
    r4 = DYMsg(r2, @selector(retainedHeight));
    r5 = DYMsg(arg0, @selector(heightForSegmentedControl));
    return r2;

label_0x22d654: ;
    return (DYVal)DYVal();
}

// [0x22d664..0x22d6c4]
DYVal hook_or_fn_0x22d664(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88e358)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be3e, arg2, arg3);
    r3 = DYMsg(r2, @selector(collapsed));
    if (!r3) goto label_0x22d6b4;
    r4 = DYMsg(r2, @selector(retainedHeight));
    r5 = DYMsg(arg0, @selector(heightForSegmentedControl));
    return r2;

label_0x22d6b4: ;
    return (DYVal)DYVal();
}

// [0x22d6c4..0x22d714] // Keys: DYInsCommentRemoveAllTopTags
DYVal hook_or_fn_0x22d6c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88e368)(arg0, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsCommentRemoveAllTopTags", arg1, arg2, arg3);
    if (!r2) goto label_0x22d70c;
    r3 = DYMsg(arg0, @selector(mountedView));
    r4 = hook_or_fn_0x22dfe8(r3, arg1, arg2, arg3);
    return r3;

label_0x22d70c: ;
    return v0;
}

// [0x22d714..0x22d744]
DYVal hook_or_fn_0x22d714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x22df4c(arg0, arg2, arg2, arg3);
    return (g_data_0x88e378)(arg0, arg1, r1, g_data_0x88e378);
}

// [0x22d744..0x22d774]
DYVal hook_or_fn_0x22d744(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x22df4c(arg0, arg2, arg2, arg3);
    return (g_data_0x88e388)(arg0, arg1, r1, g_data_0x88e388);
}

// [0x22d774..0x22d7a4]
DYVal hook_or_fn_0x22d774(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x22df4c(arg0, arg2, arg2, arg3);
    return (g_data_0x88e398)(arg0, arg1, r1, g_data_0x88e398);
}

// [0x22d7a4..0x22d7d4]
DYVal hook_or_fn_0x22d7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x22df4c(arg0, arg2, arg2, arg3);
    return (g_data_0x88e3a8)(arg0, arg1, r1, g_data_0x88e3a8);
}

// [0x22d7d4..0x22d804]
DYVal hook_or_fn_0x22d7d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x22df4c(arg0, arg2, arg2, arg3);
    return (g_data_0x88e3b8)(arg0, arg1, r1, g_data_0x88e3b8);
}

// [0x22d804..0x22d8ec]
DYVal hook_or_fn_0x22d804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    if (!g_data_0x88e2d0) goto label_0x22d8b8;
    if ((g_data_0x88be40 & 1)) goto label_0x22d8b8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be41, v30, arg3);
    if (!r1) goto label_0x22d8b4;
    r2 = DYMsg(r1, @selector(setHostFrame:), v30);
    r3 = hook_or_fn_0x22dea8(arg0, r1, v30, arg3);
    r4 = DYCallSDK(CGRectEqualToRect, r3, r1, v30, arg3);
    if ((r4 & 1)) goto label_0x22d8b4;
    g_data_0x88e2e0 = (g_data_0x88e2e0 + 1);
    return (g_data_0x88e3c8)(arg0, arg1, g_data_0x88e3c8, arg3);

label_0x22d8b4: ;
label_0x22d8b8: ;
    return (DYVal)DYVal();
}

// [0x22d8ec..0x22da64] // Refs: NSArray, NSMutableArray
DYVal hook_or_fn_0x22d8ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = (g_data_0x88e3d8)(arg0, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x22da2c;
    r4 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r4) goto label_0x22da28;

label_0x22d940: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x22d950;
    r5 = DYCallSDK(objc_enumerationMutation, r1);
    r6 = hook_or_fn_0x22dd74((*DYVal(v8))[0]);
    if (r6 != 1) goto label_0x22d968;
    goto label_0x22d974;

label_0x22d968: ;
    r7 = hook_or_fn_0x22de0c();
    if ((0 + 1) < r4) goto label_0x22d944;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r8) goto label_0x22d940;
    if (!((r7 == 2) & 1)) goto label_0x22da2c;
    r9 = DYMsg(r1, @selector(count));
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r9);
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r11) goto label_0x22da08;

label_0x22d9c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x22d9d4;
    r12 = DYCallSDK(objc_enumerationMutation, r1);
    r13 = hook_or_fn_0x22dd74((*DYVal(v8))[0]);
    if (r13 == 1) goto label_0x22d9f0;
    r14 = hook_or_fn_0x22de0c(r13);
    if (r14 == 2) goto label_0x22d9f4;
    r15 = DYMsg(r10, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r11) goto label_0x22d9c8;
    r16 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r16) goto label_0x22d9c4;
    g_data_0x88e2e8 = (g_data_0x88e2e8 + 1);
    r17 = DYMsg(r10, @selector(copy));
    goto label_0x22da34;
    if (stack_chk_guard != 0x88e000) goto label_0x22da60;
    return r1;

label_0x22da60: ;

label_0x22d944: ;
label_0x22d950: ;
label_0x22d974: ;
label_0x22d9c8: ;
label_0x22d9d4: ;
label_0x22d9f0: ;
label_0x22d9f4: ;
label_0x22da08: ;
label_0x22da28: ;
label_0x22da2c: ;
label_0x22da34: ;
    return (DYVal)DYVal();
}

// [0x22da64..0x22da90]
DYVal hook_or_fn_0x22da64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88e3e8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x22db5c(arg0, arg1, arg2, arg3);
}

// [0x22da90..0x22dabc]
DYVal hook_or_fn_0x22da90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88e3f0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x22db5c(arg0, arg1, arg2, arg3);
}

// [0x22dabc..0x22db5c]
DYVal hook_or_fn_0x22dabc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x88e3f8)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be42, arg2, arg3);
    if (!r2) goto label_0x22db48;
    r3 = DYMsg(r1, @selector(contentView));
    r4 = DYMsg(arg3, @selector(item));
    r5 = DYMsg(r2, @selector(containsIndex:), r4);
    r6 = hook_or_fn_0x02d0ac(r3, 0x88be42, r4, arg3);
    return r1;

label_0x22db48: ;
    return (DYVal)DYVal();
}

// [0x22db5c..0x22dcec] // Refs: UIView
DYVal hook_or_fn_0x22db5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be42, arg2, arg3);
    if (!r1) goto label_0x22dcd0;
    r2 = DYMsg(arg0, @selector(collectionView));
    r3 = DYMsg(r2, @selector(visibleCells));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x22dc64;

label_0x22dbcc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x22dbdc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(arg0, @selector(collectionView));
    r7 = DYMsg(r6, @selector(indexPathForCell:), (*DYVal(v8))[0]);
    r8 = DYMsg((*DYVal(v8))[0], @selector(contentView));
    if (!r7) goto label_0x22dc38;
    r9 = DYMsg(r7, @selector(item));
    r10 = DYMsg(r1, @selector(containsIndex:), r9);
    goto label_0x22dc3c;

label_0x22dc38: ;

label_0x22dc3c: ;
    r11 = hook_or_fn_0x02d0ac(r8);
    if ((0 + 1) < r4) goto label_0x22dbd0;
    r12 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x22dbcc;
    r13 = hook_or_fn_0x22dcec(arg0, @"segmentedIndicator", &local_0x0, &local_0x40);
    r14 = DYMsg(objc_getClass("UIView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, &local_0x0, &local_0x40);
    if (!(r15 & 1)) goto label_0x22dccc;
    r16 = DYMsg(arg0, @selector(selectedIndex));
    if (((r16 >> 63) & 1)) goto label_0x22dcbc;
    r17 = DYMsg(arg0, @selector(selectedIndex));
    r18 = DYMsg(r1, @selector(containsIndex:), r17);
    goto label_0x22dcc0;

label_0x22dcbc: ;

label_0x22dcc0: ;
    r19 = hook_or_fn_0x02d0ac(r13);
    if (stack_chk_guard != v8) goto label_0x22dce8;
    return arg0;

label_0x22dce8: ;

label_0x22dbd0: ;
label_0x22dbdc: ;
label_0x22dc64: ;
label_0x22dccc: ;
label_0x22dcd0: ;
    return (DYVal)DYVal();
}

// [0x22dcec..0x22dd74]
DYVal hook_or_fn_0x22dcec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!arg0) goto label_0x22dd54;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x22dd54;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    r4 = DYMsg(r3, @selector(numberOfArguments));
    if (r4 != 2) goto label_0x22dd5c;
    r5 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r5)) != 64) goto label_0x22dd5c;
    r6 = DYMsg(arg0, r1, r1);
    goto label_0x22dd60;

label_0x22dd54: ;
    goto label_0x22dd64;

label_0x22dd5c: ;
    return 0;

label_0x22dd60: ;
label_0x22dd64: ;
    return (DYVal)DYVal();
}

// [0x22dd74..0x22de0c]
DYVal hook_or_fn_0x22dd74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2;
    r1 = hook_or_fn_0x22de70(arg0, @"AWECommentPanelContainerSwiftImpl.CommentTabModel", arg2, arg3);
    if (!r1) goto label_0x22ddec;
    r2 = DYCallSDK(NSSelectorFromString, @"tab", @"AWECommentPanelContainerSwiftImpl.CommentTabModel", arg2, arg3);
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r2);
    r4 = DYMsg(r3, @selector(numberOfArguments));
    if (r4 != 2) goto label_0x22dde0;
    r5 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r5)) != 0x51) goto label_0x22dde0;
    if (!r5[0x1]) goto label_0x22de00;

label_0x22dde0: ;
    goto label_0x22ddf0;

label_0x22ddec: ;
    return 9223372036854775807;
    r6 = DYMsg(arg0, 9223372036854775807, v2);
    goto label_0x22dde4;

label_0x22dde4: ;
label_0x22ddf0: ;
label_0x22de00: ;
    return (DYVal)DYVal();
}

// [0x22de0c..0x22de70] // Keys: DYInsCommentRemoveAllTabs
DYVal hook_or_fn_0x22de0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (arg0 != 9223372036854775807) goto label_0x22de28;

label_0x22de20: ;
    goto label_0x22de38;

label_0x22de28: ;
    r1 = DKPrefBool(@"DYInsCommentRemoveAllTabs");
    if (!(r1 & 1)) goto label_0x22de40;

label_0x22de38: ;
    return v0;

label_0x22de40: ;
    if ((v0 - 8) > 8) goto label_0x22de20;
    if (!(449 & 1)) goto label_0x22de20;
    return hook_or_fn_0x02c5e4(DYVal(0x751ed0)[(v0 - 8)]);
}

// [0x22de70..0x22dea8] // Refs: arg1
DYVal hook_or_fn_0x22de70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!DYCallSDK(NSClassFromString, arg1)) goto label_0x22de94;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    goto label_0x22de98;

label_0x22de94: ;
    return arg0;

label_0x22de98: ;
    return (DYVal)DYVal();
}

// [0x22dea8..0x22df4c]
DYVal hook_or_fn_0x22dea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(row));
    if (!r1) goto label_0x22df34;
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x22df34;
    r3 = DYMsg(arg1, @selector(rowHeight));
    r4 = DYMsg(arg0, @selector(superview));
    r5 = DYMsg(r1, @selector(convertPoint:toView:), r4, arg3);
    return arg0;

label_0x22df34: ;
    return (DYVal)DYVal();
}

// [0x22df4c..0x22dfe8] // Refs: NSNumber
DYVal hook_or_fn_0x22df4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if ((g_data_0x88be40 & 1)) goto label_0x22dfd8;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be3d, r1, 1);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be3f, r1, 1);
    if (!r3) goto label_0x22dfd0;
    if ((arg1 & 1)) goto label_0x22dfc8;
    g_data_0x88e2d8 = (g_data_0x88e2d8 + 1);

label_0x22dfc8: ;
    goto label_0x22dfd8;

label_0x22dfd0: ;
    r4 = hook_or_fn_0x22dfe8(arg0);
    return 1;

label_0x22dfd8: ;
    return (DYVal)DYVal();
}

// [0x22dfe8..0x22e12c] // Keys: DYInsCommentRemoveAllTopTags | Refs: DKCommentHeaderState
DYVal hook_or_fn_0x22dfe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x22e11c;

label_0x22e024: ;
    if (0 > 5) goto label_0x22e11c;
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88be3e);
    r3 = DYMsg(objc_getClass("DKCommentHeaderState"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x22e078;
    r5 = DYMsg(r1, @selector(superview));
    if (!r5) goto label_0x22e11c;
    goto label_0x22e024;

label_0x22e078: ;
    r6 = DYMsg(r5, @selector(cell));
    if (r6 == r5) goto label_0x22e098;
    goto label_0x22e114;
    r7 = DKPrefBool(@"DYInsCommentRemoveAllTopTags");
    if (!r7) goto label_0x22e0a8;
    goto label_0x22e0c8;

label_0x22e0a8: ;
    r8 = DYMsg(r5, @selector(leaf));
    if (r8 == arg0) goto label_0x22e118;
    r9 = DYMsg(r5, @selector(syncScheduled));
    if ((r9 & 1)) goto label_0x22e110;
    r10 = DYMsg(r5, @selector(setSyncScheduled:), 1);
    *&local_0x28 = /* weak */ r5;
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x22e110: ;

label_0x22e114: ;
    return arg0;

label_0x22e098: ;
label_0x22e0c8: ;
label_0x22e118: ;
label_0x22e11c: ;
    return (DYVal)DYVal();
}

// [0x22e12c..0x22e170]
DYVal hook_or_fn_0x22e12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setSyncScheduled:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(cell));
    if (!r2) goto label_0x22e164;
    r3 = hook_or_fn_0x22e170(*(arg0 + 0x20), arg1, 0, arg3);

label_0x22e164: ;
    return *(arg0 + 0x20);
}

// [0x22e170..0x22ea6c] // Keys: DYInsCommentRemoveAllTopTags | Refs: NSArray, NSHashTable, NSString, UIViewController
DYVal hook_or_fn_0x22e170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d10 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DKPrefBool(@"DYInsCommentRemoveAllTopTags", v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x22e1a0;
    r2 = hook_or_fn_0x22ea6c(arg0, 0, arg2, arg3);
    r3 = DYMsg(arg0, @selector(cell));
    r4 = DYMsg(r3, @selector(contentView));

label_0x22e1d4: ;
    if (!r4) goto label_0x22e514;
    if (0 > 5) goto label_0x22e514;
    r5 = hook_or_fn_0x22eb6c(r4);
    if ((r5 & 1)) goto label_0x22e514;
    r6 = DYMsg(arg0, @selector(section));
    if (g_data_0x88e408 != -1) goto label_0x22e4e4;

label_0x22e220: ;
    r7 = DYMsg(g_data_0x88e400, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0x100), 16);
    if (!r7) goto label_0x22e298;

label_0x22e244: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x22e254;
    r8 = DYCallSDK(objc_enumerationMutation, g_data_0x88e400);
    r9 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r10 = hook_or_fn_0x22de70(r4, r9, 0);
    if ((r10 & 1)) goto label_0x22e318;
    if ((0 + 1) < r7) goto label_0x22e248;
    r11 = DYMsg(g_data_0x88e400, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0x100), 16);
    if (r11) goto label_0x22e244;
    r12 = hook_or_fn_0x22de70(r4, @"AWECommentPanelHeaderSwiftImpl.CommentHeaderTemplateAnchorView", &local_0x60, (v29 - 0x100));
    if (!r12) goto label_0x22e408;
    r13 = hook_or_fn_0x22dcec(g_data_0x88e000, @"viewController", &local_0x60, (v29 - 0x100));
    r14 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, &local_0x60, (v29 - 0x100));
    if (!(r15 & 1)) goto label_0x22e414;
    if (!r13) goto label_0x22e310;

label_0x22e2e0: ;
    r16 = hook_or_fn_0x22de70(r13, @"AWECommentContainerViewController");
    if (r16) goto label_0x22e41c;
    r17 = DYMsg(r13, @selector(parentViewController));
    if (r17) goto label_0x22e2e0;

label_0x22e310: ;
    goto label_0x22e4dc;
    r18 = DYMsg(0, @selector(objectAtIndexedSubscript:), 1);
    if (r18) goto label_0x22e520;
    r19 = DYMsg(r4, @selector(subviews));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r20) goto label_0x22e3d8;

label_0x22e36c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x22e37c;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x22e37c: ;
    r22 = hook_or_fn_0x22de70(v8[0], @"AWECommentSwiftBizUI.CommentInteractionBaseLabel");
    if (!r22) goto label_0x22e398;
    r23 = DYMsg(v8[0], @selector(isHidden));
    if (!(r23 & 1)) goto label_0x22e3a8;

label_0x22e398: ;
    if (0) goto label_0x22e3d0;
    goto label_0x22e3b4;

label_0x22e3a8: ;
    if (0) goto label_0x22e3d0;
    if ((0 + 1) < r20) goto label_0x22e370;
    r24 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r24) goto label_0x22e36c;
    goto label_0x22e3dc;

label_0x22e3d0: ;
    goto label_0x22e3f0;

label_0x22e3d8: ;
    if ((1 & 1)) goto label_0x22e1d4;
    goto label_0x22e514;

label_0x22e408: ;
    goto label_0x22e334;

label_0x22e414: ;
    goto label_0x22e330;

label_0x22e41c: ;
    r25 = hook_or_fn_0x22dcec(r24, @"model");
    r26 = hook_or_fn_0x22dcec(r25, @"commonAnchor");
    r27 = hook_or_fn_0x22dcec(r26, @"basicInfoModel");
    r28 = hook_or_fn_0x22dcec(r27, @"name");
    if (g_data_0x88e418 != -1) goto label_0x22e4fc;

label_0x22e494: ;
    r29 = DYMsg(objc_getClass("NSString"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r28, r29);
    if (!(r30 & 1)) goto label_0x22e4c8;
    r31 = DYMsg(g_data_0x88e410, @selector(objectForKeyedSubscript:), r28);
    goto label_0x22e4cc;

label_0x22e4c8: ;
    goto label_0x22e330;

label_0x22e4e4: ;
    r32 = DYCallSDK(dispatch_once, 0x88e408, __global_block_0x22f188);
    goto label_0x22e220;

label_0x22e4fc: ;
    r33 = DYCallSDK(dispatch_once, 0x88e418, __global_block_0x22f0f0);
    goto label_0x22e494;

label_0x22e514: ;
    goto label_0x22e530;
    if (!r1) goto label_0x22e5f4;
    r34 = DYMsg(arg0, @selector(cell));
    r35 = DYMsg(r34, @selector(contentView));
    r36 = DYMsg(r35, @selector(subviews));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (!r37) goto label_0x22e5ec;

label_0x22e5a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x22e5b4;
    r38 = DYCallSDK(objc_enumerationMutation, r36);

label_0x22e5b4: ;
    r39 = hook_or_fn_0x22de70(v8[0], @"AWECommentSwiftBizUI.CommentInteractionBaseLabel");
    if (!r39) goto label_0x22e5d4;
    r40 = hook_or_fn_0x22eb6c(v8[0], @"AWECommentSwiftBizUI.CommentInteractionBaseLabel");
    if (!r40) goto label_0x22e5fc;
    if ((0 + 1) < r37) goto label_0x22e5a8;
    r41 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (r41) goto label_0x22e5a4;

label_0x22e5ec: ;
    goto label_0x22e600;

label_0x22e5f4: ;
    if (!0) goto label_0x22e618;
    goto label_0x22e624;

label_0x22e624: ;
    r42 = DYMsg(arg0, @selector(leaf));
    if (r42 == 0) goto label_0x22e65c;
    r43 = DYMsg(arg0, @selector(leaf));
    r44 = hook_or_fn_0x22ebc0(r43, 0);

label_0x22e65c: ;
    r45 = DYMsg(arg0, @selector(countLabel));
    if (r45 == 0) goto label_0x22e698;
    r46 = DYMsg(arg0, @selector(countLabel));
    r47 = hook_or_fn_0x22ed84(r46, 0);
    r48 = DYMsg(arg0, @selector(setLeaf:), 0);
    r49 = DYMsg(arg0, @selector(setCountLabel:), 0);
    r50 = DYMsg(arg0, @selector(setKey:), 0);
    if (!(r1 & 1)) goto label_0x22e6c0;
    goto label_0x22e6dc;

label_0x22e6c0: ;
    if (!0) goto label_0x22e6d4;
    r51 = hook_or_fn_0x02c5e4(0);
    goto label_0x22e6dc;

label_0x22e6d4: ;
    r52 = DYMsg(arg0, @selector(setMode:), 0);
    r53 = hook_or_fn_0x22ebc0(0, 0, 0);
    r54 = DYMsg(arg0, @selector(section));
    r55 = hook_or_fn_0x22dcec(r54, @"modelsArray", 0);
    r56 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, r55, r56, 0);
    if (!(r57 & 1)) goto label_0x22e760;
    r58 = DYMsg(r55, @selector(count));
    if (r58 != 1) goto label_0x22e760;
    r59 = DYMsg(r55, @selector(firstObject));
    r60 = DYMsg(arg0, @selector(model));
    goto label_0x22e764;

label_0x22e760: ;

label_0x22e764: ;
    if (!0) goto label_0x22e870;
    r61 = DYMsg(arg0, @selector(section));
    r62 = hook_or_fn_0x22dcec(r61, @"viewController");
    r63 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r64 = DYCallSDK(objc_opt_isKindOfClass, r62, r63);
    if (!(r64 & 1)) goto label_0x22e890;
    r65 = DYMsg(r62, @selector(isViewLoaded));
    if (!r65) goto label_0x22e890;
    r66 = DYMsg(r62, @selector(view));
    r67 = DYMsg(r66, @selector(subviews));
    r68 = DYMsg(r67, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (!r68) goto label_0x22e880;

label_0x22e7f8: ;

label_0x22e7fc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x22e80c;
    r69 = DYCallSDK(objc_enumerationMutation, r67);

label_0x22e80c: ;
    r70 = hook_or_fn_0x22de70(v8[0], @"AWECommentPanelContainerSwiftImpl.CommentVCHeaderCloseBar");
    if (!r70) goto label_0x22e854;
    r71 = DYMsg(v8[0], @selector(bounds));
    if (d3 <= 0.0) goto label_0x22e854;
    r72 = DYMsg(arg0, @selector(countLabel));
    r73 = DYMsg(r72, @selector(bounds));
    if (d9 >= d10) goto label_0x22e878;
    if ((0 + 1) < r68) goto label_0x22e7fc;
    r74 = DYMsg(r67, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (r74) goto label_0x22e7f8;
    goto label_0x22e87c;

label_0x22e870: ;
    goto label_0x22e898;

label_0x22e878: ;

label_0x22e87c: ;

label_0x22e898: ;
    r75 = DYMsg(arg0, @selector(collapsed));
    if (!((((0 != 2) ? 0 : ((0 == 0) ? r1 : (0 + 1))) != 1) ? 0 : (d8 == 0.0))) goto label_0x22e8e4;
    if (!r75) goto label_0x22e8e4;
    r76 = DYMsg(arg0, @selector(retainedHeight));

label_0x22e8e4: ;
    r77 = DYMsg(arg0, @selector(setCollapsed:), ((((0 != 2) ? 0 : ((0 == 0) ? r1 : (0 + 1))) != 1) ? 0 : (d8 == 0.0)));
    r78 = DYMsg(arg0, @selector(setRetainedHeight:), ((((0 != 2) ? 0 : ((0 == 0) ? r1 : (0 + 1))) != 1) ? 0 : (d8 == 0.0)));
    r79 = DYMsg(arg0, @selector(cell));
    r80 = DYMsg(r79, @selector(contentView));
    r81 = hook_or_fn_0x22ed84(0, r80, ((((0 != 2) ? 0 : ((0 == 0) ? r1 : (0 + 1))) != 1) ? 0 : (d8 == 0.0)));
    if (!r1) goto label_0x22ea28;
    r82 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r83 = DYMsg(arg0, @selector(cell));
    r84 = DYMsg(r83, @selector(contentView));
    if (r84 == 0) goto label_0x22ea08;
    if (!0) goto label_0x22ea04;
    r85 = DYMsg(r84, @selector(subviews));
    r86 = DYMsg(r85, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (!r86) goto label_0x22e9f4;

label_0x22e9b4: ;

label_0x22e9b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x22e9c8;
    r87 = DYCallSDK(objc_enumerationMutation, r85);

label_0x22e9c8: ;
    if (v8[0] == 0) goto label_0x22e9dc;
    r88 = DYMsg(r82, @selector(addObject:), v8[0]);
    if ((0 + 1) < r86) goto label_0x22e9b8;
    r89 = DYMsg(r85, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (r89) goto label_0x22e9b4;
    goto label_0x22ea08;
    r90 = DYMsg(r82, @selector(addObject:), r84);
    r91 = hook_or_fn_0x22ea6c(arg0, r82, r84, (v29 - 0x100));

label_0x22ea28: ;
    (*DYVal(0x88e2c8)) = /* weak */ arg0;
    if (!(d0 != d8)) goto label_0x22ea40;
    r92 = hook_or_fn_0x22ee74(arg0, arg0);
    if (stack_chk_guard != v8) goto label_0x22ea68;
    return arg0;

label_0x22ea68: ;

label_0x22e1a0: ;
label_0x22e248: ;
label_0x22e254: ;
label_0x22e298: ;
label_0x22e318: ;
label_0x22e330: ;
label_0x22e334: ;
label_0x22e370: ;
label_0x22e3b4: ;
label_0x22e3dc: ;
label_0x22e3f0: ;
label_0x22e4cc: ;
label_0x22e4dc: ;
label_0x22e520: ;
label_0x22e530: ;
label_0x22e5a8: ;
label_0x22e5d4: ;
label_0x22e5fc: ;
label_0x22e600: ;
label_0x22e618: ;
label_0x22e698: ;
label_0x22e6dc: ;
label_0x22e854: ;
label_0x22e880: ;
label_0x22e890: ;
label_0x22e9dc: ;
label_0x22e9f4: ;
label_0x22ea04: ;
label_0x22ea08: ;
label_0x22ea40: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKHeaderCountPin

@implementation DKHeaderCountPin

// [0x22c468..0x22c4a8]
- (id)init {
    DYVal r1;
    DYVal v0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKHeaderCountPin")), @selector(init));
    if (!r1) goto label_0x22c4a0;
    g_data_0x88e2d0 = (g_data_0x88e2d0 + 1);

label_0x22c4a0: ;
    return v0;
}

// [0x22c4a8..0x22c4e4]
- (void)dealloc {
    DYVal r1;
    g_data_0x88e2d0 = (g_data_0x88e2d0 - 1);
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKHeaderCountPin")), @selector(dealloc));
    return;
}

// [0x22c4e4..0x22c4e8]
- (CGRect)hostFrame {
    return self->_hostFrame;
}

// [0x22c4e8..0x22c4ec]
- (void)setHostFrame:(CGRect)hostFrame {
    self->_hostFrame = hostFrame;
    return;
}

// [0x22c4ec..0x22c500]
- (id)row {
    return self->_row;
}

// [0x22c500..0x22c504]
- (void)setRow:(id)row {
    self->_row = row;
    return;
}

// [0x22c504..0x22c50c]
- (double)rowHeight {
    return self->_rowHeight;
}

// [0x22c50c..0x22c514]
- (void)setRowHeight:(double)rowHeight {
    self->_rowHeight = rowHeight;
    return;
}


@end
