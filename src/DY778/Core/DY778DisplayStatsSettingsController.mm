// ============================================================================
//  DY778DisplayStatsSettingsController.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778DisplayStatsSettingsController : DY778RadarTableController
//  Layout    : Binary Class @ 0x883ef0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 16 methods, 29 helper/hook funcs
//  Class Refs: AWEProfileUtilities, DAITheme, DUXAlertDialog, DY778StatsVideoListController, LynxTouchEvent, LynxView, NSArray, NSCharacterSet (+24 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x21ca1c..0x21ca60]
DYVal hook_or_fn_0x21ca1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [arg0[0x20] validateAccount:arg0[0x28]];
    if (!r1) goto label_0x21ca58;
    r2 = [(id)r1 saveConfig:NSDictionary0__struct account:arg3];
    return hook_or_fn_0x192874(@"已恢复当前账号的原始显示", arg1, NSDictionary0__struct, arg3);

label_0x21ca58: ;
    return v0;
}

// [0x21ca60..0x21ca64]
DYVal hook_or_fn_0x21ca60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refresh];
}

// [0x21ca64..0x21ce94] // Refs: AWEProfileUtilities, DUXAlertDialog, NSThread
DYVal hook_or_fn_0x21ca64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x21cc74;
    if (g_data_0x88e1e0 != -1) goto label_0x21ce7c;

label_0x21ca90: ;
    r2 = hook_or_fn_0x21cfd4("AWEProfileHeaderSocialStatisticSectionControllerV2", "p_displayCountForItem:", 64, "@");
    r3 = hook_or_fn_0x21cfd4("AWEProfileHeaderSocialStatisticSectionControllerV2", "p_applyDisplayText:itemId:cell:component:", 118, "@q@@");
    r4 = hook_or_fn_0x21cfd4("AWEProfileHeaderSocialStatisticSectionControllerV2", "configCell:index:model:", 118, "@q@");
    r5 = hook_or_fn_0x21cfd4("AWEProfileCommonComponent", "didTapPraiseButton:", 118, "@");
    r6 = hook_or_fn_0x21cfd4("AWEUIAlertView", "setMessage:", 118, "@");
    r7 = hook_or_fn_0x21cfd4("AWEFollowListContainerViewController", "__titleWithType:", 64, "Q");
    r8 = hook_or_fn_0x21cfd4("AWEFeedBottomBarVideoAnalysisEntranceViewV2", "playCountDescWithPlayCount:forModel:", 64, "@@");
    r9 = hook_or_fn_0x21cfd4("AWEProfilePullRefreshComponent", "scrollViewWillEndDraggingWithScrollView:withVelocity:targetContentOffset:", 118, "@{N");
    r10 = hook_or_fn_0x21cfd4("AWEProfilePullRefreshComponent", "refreshWithType:completion:", 118, "Q@");
    r11 = hook_or_fn_0x21cfd4("_TtC28AWECommentPanelListSwiftImpl36CommentVCHeaderCommentCountComponent", "layoutSubviews", 118, "");
    if (g_data_0x88e248) goto label_0x21cc98;
    r12 = DY_SDK_CALL(object_getClass, DY_SDK_CALL(objc_getClass, "AWEProfileUtilities"), "layoutSubviews", 118, "");
    r13 = DY_SDK_CALL(NSSelectorFromString, @"adaptedDUXShowStringWithFromNumber:", "layoutSubviews", 118, "");
    r14 = hook_or_fn_0x219408(r12, r13, 64, "q");
    if (!r14) goto label_0x21cc88;
    r15 = hook_or_fn_0x190c48(r12, r13, &hook_or_fn_0x21d8a0, 0x88e248);
    goto label_0x21cc8c;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x21e220, &hook_or_fn_0x21d8a0, 0x88e248);

label_0x21cc88: ;

label_0x21cc8c: ;
    r16 = hook_or_fn_0x19213c(@"displayStats.AWEProfileUtilities.workPlayCount");

label_0x21cc98: ;
    if (g_data_0x88e250) goto label_0x21cd08;
    r17 = DY_SDK_CALL(object_getClass, DY_SDK_CALL(objc_getClass, "DUXAlertDialog"));
    r18 = DY_SDK_CALL(NSSelectorFromString, @"dialogWithImage:heading:body:actions:");
    r19 = hook_or_fn_0x219408(r17, r18, 64, "@@@@");
    if (!r19) goto label_0x21ccf8;
    r20 = hook_or_fn_0x190c48(r17, r18, &hook_or_fn_0x21d988, 0x88e250);
    goto label_0x21ccfc;

label_0x21ccf8: ;

label_0x21ccfc: ;
    r21 = hook_or_fn_0x19213c(@"displayStats.DUXAlertDialog.praise");

label_0x21cd08: ;
    if (!4) goto label_0x21cd50;

label_0x21cd30: ;
    r22 = hook_or_fn_0x21cfd4("AWEProfileSocialStatisticView", 118, "@B");
    if ((4 - 1)) goto label_0x21cd30;

label_0x21cd50: ;
    r23 = hook_or_fn_0x21cfd4("AWEAwemeModel", "statistics", 64, "");
    if (!6) goto label_0x21cdb4;

label_0x21cd94: ;
    r24 = hook_or_fn_0x21cfd4(118, "");
    if ((6 - 1)) goto label_0x21cd94;

label_0x21cdb4: ;
    if (!4) goto label_0x21cdec;

label_0x21cdd0: ;
    r25 = hook_or_fn_0x21cfd4(64, "@");
    if ((4 - 1)) goto label_0x21cdd0;

label_0x21cdec: ;
    r26 = hook_or_fn_0x21cfd4("AWEUserWorkCellContext", "__updateAccessibilityLabelAndLeftBottomContent:", 118, "@");
    r27 = hook_or_fn_0x21cfd4("AWEMVCardDiggResource", "likeStringWithAwemeModel:", 64, "@");
    return hook_or_fn_0x21cfd4("AWEDetailAwemeCollectionViewCell", "updateDiggWithCount:", 118, "q");

label_0x21ce7c: ;
    r28 = DY_SDK_CALL(dispatch_once, 0x88e1e0, __global_block_0x21e10c);
    goto label_0x21ca90;

label_0x21cc74: ;
    return (DYVal)DYVal();
}

// [0x21ce94..0x21cfd4] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x21ce94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    r1 = (g_data_0x88e1f8)(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x21a5a8(arg0, arg1, arg2, v30);
    r3 = hook_or_fn_0x190d78(arg2, @"modelID", arg2, v30);
    r4 = hook_or_fn_0x190d78(arg0, @"components", arg2, v30);
    r5 = [NSNumber class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r5, arg2, v30);
    if (!(r6 & 1)) goto label_0x21cf38;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r7, arg2, v30);
    if (!(r8 & 1)) goto label_0x21cf38;
    r9 = [(id)r4 objectForKeyedSubscript:r3];
    goto label_0x21cf3c;

label_0x21cf38: ;
    r10 = hook_or_fn_0x2194e8(0, arg2);
    if (!r10) goto label_0x21cfa0;
    r11 = hook_or_fn_0x190d78(0, @"context");
    r12 = hook_or_fn_0x21b158(r11, @"context");
    r13 = hook_or_fn_0x21b228(r10, r12);
    goto label_0x21cfa4;

label_0x21cfa0: ;

label_0x21cfa4: ;
    return ((0 == 0) ? r1 : 0);

label_0x21cf3c: ;
    return (DYVal)DYVal();
}

// [0x21cfd4..0x21d070] // Refs: NSString, v0
DYVal hook_or_fn_0x21cfd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v1, v2, v3, v4, v5;
    if (!(*v5)) goto label_0x21cfe0;
    return arg0;

label_0x21cfe0: ;
    r1 = DY_SDK_CALL(sel_registerName, v1);
    r2 = hook_or_fn_0x219408(DY_SDK_CALL(objc_getClass, v0), r1, v2, v3);
    if (!r2) goto label_0x21d038;
    r3 = hook_or_fn_0x190c48(DY_SDK_CALL(objc_getClass, v0), r1, v4, v5);
    goto label_0x21d03c;

label_0x21d038: ;
    r4 = [NSString stringWithFormat:@"displayStats.%s.%s"];
    r5 = hook_or_fn_0x19213c(r4, 0, @"displayStats.%s.%s");
    return r4;

label_0x21d03c: ;
    return (DYVal)DYVal();
}

// [0x21d070..0x21d0cc]
DYVal hook_or_fn_0x21d070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88e208)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x21a5a8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x21b390(arg0, arg2, arg2, arg3);
    return arg0;
}

// [0x21d0cc..0x21d224] // Refs: NSThread
DYVal hook_or_fn_0x21d0cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x190d78(arg2, @"userID", arg2, v30);
    r2 = hook_or_fn_0x191d50(r1, @"userID", arg2, v30);
    r3 = hook_or_fn_0x21b228(@"praise", r2, arg2, v30);
    r4 = hook_or_fn_0x190d78(arg2, @"favoritedCount", arg2, v30);
    r5 = hook_or_fn_0x217860(r4, @"favoritedCount", arg2, v30);
    r6 = [(id)r3 stringValue];
    r7 = [NSThread isMainThread];
    if (!r7) goto label_0x21d1d0;
    if (!r3) goto label_0x21d1d0;
    r8 = [(id)r5 length];
    if (!r8) goto label_0x21d1d0;
    r9 = [(id)r5 UTF8String];
    r10 = [(id)r6 UTF8String];
    return (g_data_0x88b6a8)(0x88b6a8, @"favoritedCount", arg2, v30);
    g_data_0x88b6a8 = &local_0x8;
    r11 = (g_data_0x88e210)(arg0, arg1, arg2, v30);
    g_data_0x88b6a8 = g_data_0x88b6a8;
    goto label_0x21d1e0;

label_0x21d1d0: ;
    r12 = (g_data_0x88e210)(arg0, arg1, arg2);
    return arg0;
    r13 = DY_SDK_CALL(objc_begin_catch, arg0, arg1, arg2);
    g_data_0x88b6a8 = g_data_0x88b6a8;
    r14 = DY_SDK_CALL(objc_exception_rethrow, r13, arg1, arg2);
    r15 = DY_SDK_CALL(objc_end_catch, r14, arg1, arg2);
    r16 = __Unwind_Resume(r14, arg1, arg2);
    r17 = DY_SDK_CALL(objc_terminate, r16, arg1, arg2);

label_0x21d1e0: ;
    return (DYVal)DYVal();
}

// [0x21d224..0x21d26c]
DYVal hook_or_fn_0x21d224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x21dfc8(arg2, arg1, arg2, arg3);
    return (g_data_0x88e218)(arg0, arg1, r1, arg3);
    return r1;
}

// [0x21d26c..0x21d5c4] // Refs: NSMutableSet, NSNumber, NSString, NSThread
DYVal hook_or_fn_0x21d26c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x88e220)(arg0, arg1, arg2, v30);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x21d364;
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x21d364;
    r5 = [@[@[@"关注 ", @"follow"], @[@"粉丝 ", @"fans"], @[@"互关 ", @"mutual"]] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x21d448;

label_0x21d2e0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x21d2f0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"关注 ", @"follow"], @[@"粉丝 ", @"fans"], @[@"互关 ", @"mutual"]]);

label_0x21d2f0: ;
    r7 = [v8[0] objectAtIndexedSubscript:0];
    r8 = [(id)r1 hasPrefix:r7];
    if (!(r8 & 1)) goto label_0x21d344;
    r9 = [(id)r1 length];
    r10 = [v8[0] objectAtIndexedSubscript:0];
    r11 = [(id)r10 length];
    if (r9 hi r11) goto label_0x21d370;
    goto label_0x21d348;
    if ((0 + 1) < r5) goto label_0x21d2e4;
    r12 = [@[@[@"关注 ", @"follow"], @[@"粉丝 ", @"fans"], @[@"互关 ", @"mutual"]] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r12) goto label_0x21d2e0;
    goto label_0x21d450;
    goto label_0x21d5a4;
    r13 = [v8[0] objectAtIndexedSubscript:0];
    r14 = [v8[0] objectAtIndexedSubscript:1];
    if (!r14) goto label_0x21d450;
    r15 = hook_or_fn_0x21a5a8(@selector(iconOnlyMode), 1, &local_0x50);
    r16 = DY_SDK_CALL(objc_getAssociatedObject, @selector(iconOnlyMode), 0x88be39, 1, &local_0x50);
    if (r16) goto label_0x21d3e8;
    r17 = [NSMutableSet set];
    r18 = DY_SDK_CALL(objc_setAssociatedObject, @selector(iconOnlyMode), 0x88be39, r17, 1);
    r19 = [NSNumber numberWithUnsignedLongLong:r17];
    r20 = [(id)r17 addObject:r19];
    r21 = hook_or_fn_0x190d78(@selector(iconOnlyMode), @"viewModel", r19, 1);
    r22 = hook_or_fn_0x190d78(r21, @"pageContext", r19, 1);
    if (!r22) goto label_0x21d460;
    goto label_0x21d47c;

label_0x21d448: ;
    goto label_0x21d454;

label_0x21d450: ;
    goto label_0x21d5a0;

label_0x21d460: ;
    r23 = hook_or_fn_0x190d78(@selector(iconOnlyMode), @"pageContext");
    r24 = hook_or_fn_0x190d78(r23, @"isMine");
    r25 = hook_or_fn_0x21aaa8(r24, @"isMine");
    if (!(r25 & 1)) goto label_0x21d56c;
    r26 = hook_or_fn_0x190d78(r23, @"userID");
    r27 = hook_or_fn_0x191d50(r26, @"userID");
    r28 = hook_or_fn_0x21b228(r14, r27);
    if (!r28) goto label_0x21d578;
    r29 = [(id)r14 isEqual:@"fans"];
    r30 = DY_SDK_CALL(NSSelectorFromString, ((r29 != 0) ? @"formatedLimitNumberString:" : @"__formatedNumberString:"), r27, @"fans");
    r31 = [@selector(iconOnlyMode) class];
    r32 = hook_or_fn_0x219408(r31, r30, 64, "q");
    if (!(r32 & 1)) goto label_0x21d578;
    r33 = [(id)r28 longLongValue];
    r34 = objc_msgSend(@selector(iconOnlyMode), r30, r33);
    r35 = [NSString class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r35, r33, "q");
    if (!(r36 & 1)) goto label_0x21d584;
    r37 = [0 stringByAppendingString:r34];
    goto label_0x21d58c;
    goto label_0x21d594;
    goto label_0x21d590;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x21d5c0;
    return r1;

label_0x21d5c0: ;

label_0x21d2e4: ;
label_0x21d344: ;
label_0x21d348: ;
label_0x21d364: ;
label_0x21d370: ;
label_0x21d3e8: ;
label_0x21d454: ;
label_0x21d47c: ;
label_0x21d56c: ;
label_0x21d578: ;
label_0x21d584: ;
label_0x21d58c: ;
label_0x21d590: ;
label_0x21d594: ;
label_0x21d5a0: ;
label_0x21d5a4: ;
    return (DYVal)DYVal();
}

// [0x21d5c4..0x21d6b8] // Refs: NSThread, UIScrollView
DYVal hook_or_fn_0x21d5c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x21d670;
    r2 = [UIScrollView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x21d670;
    r4 = [(id)arg2 isDragging];
    if ((r4 & 1)) goto label_0x21d62c;
    r5 = [(id)arg2 panGestureRecognizer];
    r6 = [(id)r5 state];
    if (r6 != 3) goto label_0x21d670;

label_0x21d62c: ;
    return (g_data_0x88b6c0)(0x88b6c0);
    g_data_0x88b6c0 = &local_0x8;
    return (g_data_0x88e230)(arg0, arg1, arg2, arg3);
    g_data_0x88b6c0 = g_data_0x88e230;
    goto label_0x21d684;

label_0x21d670: ;
    return (g_data_0x88e230)(arg0, arg1, arg2, arg3);
    return arg0;
    r7 = DY_SDK_CALL(objc_begin_catch, arg0, arg1, arg2, arg3);
    g_data_0x88b6c0 = g_data_0x88e230;
    r8 = DY_SDK_CALL(objc_exception_rethrow, r7, arg1, arg2, arg3);
    r9 = DY_SDK_CALL(objc_end_catch, r8, arg1, arg2, arg3);
    r10 = __Unwind_Resume(r8, arg1, arg2, arg3);
    r11 = DY_SDK_CALL(objc_terminate, r10, arg1, arg2, arg3);

label_0x21d684: ;
    return (DYVal)DYVal();
}

// [0x21d6b8..0x21d85c] // Refs: NSThread
DYVal hook_or_fn_0x21d6b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    return (g_data_0x88b6c0)(0x88b6c0, arg1, arg2, arg3);
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x21d83c;
    if (!g_data_0x88b6c0) goto label_0x21d83c;
    if ((g_data_0x88b6c0[0x8] & 1)) goto label_0x21d83c;
    if ((*g_data_0x88b6c0) != arg0) goto label_0x21d83c;
    r2 = hook_or_fn_0x190d78(arg0, @"context", arg2, arg3);
    r3 = hook_or_fn_0x190d78(r2, @"userID", arg2, arg3);
    r4 = hook_or_fn_0x191d50(r3, @"userID", arg2, arg3);
    r5 = hook_or_fn_0x191df0(r3, @"userID", arg2, arg3);
    r6 = hook_or_fn_0x217724(r5, @"userID", arg2, arg3);
    r7 = hook_or_fn_0x190d78(r2, @"isCurrentUser", arg2, arg3);
    r8 = hook_or_fn_0x21aaa8(r7, @"isCurrentUser", arg2, arg3);
    if (!r8) goto label_0x21d7b4;
    r9 = hook_or_fn_0x190d78(r2, @"isFromHomePage", arg2, arg3);
    r10 = hook_or_fn_0x21aaa8(r9, @"isFromHomePage", arg2, arg3);
    goto label_0x21d7b8;

label_0x21d7b4: ;
    r11 = hook_or_fn_0x190cc4(@"displayStats.enabled");
    r12 = [(id)r4 UTF8String];
    r13 = [(id)r5 UTF8String];
    r14 = hook_or_fn_0x218c3c(1, r12, r13);
    r15 = [(id)r6 count];
    if (!0) goto label_0x21d82c;
    if (arg2) goto label_0x21d82c;
    if (!r11) goto label_0x21d82c;
    if (!r14) goto label_0x21d82c;
    if (!r15) goto label_0x21d82c;
    r16 = hook_or_fn_0x218b44(r5, NSDictionary0__struct, r13);
    if (!r16) goto label_0x21d82c;
    *(g_data_0x88b6c0 + 0x8) = 1;
    r17 = hook_or_fn_0x192874(@"已恢复当前账号的全部数字", NSDictionary0__struct, r13);

label_0x21d83c: ;
    return (g_data_0x88e238)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x21d7b8: ;
label_0x21d82c: ;
    return (DYVal)DYVal();
}

// [0x21d85c..0x21d8a0]
DYVal hook_or_fn_0x21d85c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88e240)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x21a5a8(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x21977c(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x21d8a0..0x21d988] // Refs: NSString, NSThread
DYVal hook_or_fn_0x21d8a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    return (g_data_0x88b6d8)(0x88b6d8, arg1, arg2, arg3);
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x21d960;
    if (!g_data_0x88b6d8) goto label_0x21d960;
    r2 = hook_or_fn_0x190d78((*g_data_0x88b6d8), @"imageName", arg2, arg3);
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x21d95c;
    r5 = [(id)r2 UTF8String];
    if (!r5) goto label_0x21d95c;
    r6 = DY_SDK_CALL(strcmp, r5, "icon_home_viewnum", arg2, arg3);
    if (!r6) goto label_0x21d930;
    r7 = DY_SDK_CALL(strcmp, r5, "profile_video_HD", arg2, arg3);
    if (r7) goto label_0x21d95c;

label_0x21d930: ;
    r8 = hook_or_fn_0x21a850(g_data_0x88b6d8[0x8], @"playCount");
    if (!r8) goto label_0x21d958;
    r9 = [(id)r8 longLongValue];

label_0x21d960: ;
    r10 = (g_data_0x88e248)(arg0, arg1, r9);
    return r10;

label_0x21d958: ;
label_0x21d95c: ;
    return (DYVal)DYVal();
}

// [0x21d988..0x21da0c]
DYVal hook_or_fn_0x21d988(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x21dfc8(arg3, arg1, arg2, arg3);
    r2 = (g_data_0x88e250)(arg0, arg1, arg2, r1);
    return r2;
}

// [0x21da0c..0x21da7c]
DYVal hook_or_fn_0x21da0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v8;
    return (g_data_0x88b6f0)(0x88b6f0, arg1, arg2, arg3);
    if (!g_data_0x88b6f0) goto label_0x21da40;
    if ((*g_data_0x88b6f0) == arg0) goto label_0x21da6c;

label_0x21da40: ;
    r1 = (g_data_0x88e258)(arg0, arg1);
    return r1;

label_0x21da6c: ;
    if (!v8[0x8]) goto label_0x21da40;
    goto label_0x21da5c;

label_0x21da5c: ;
    return (DYVal)DYVal();
}

// [0x21da7c..0x21de08] // Refs: NSString, UIView
DYVal hook_or_fn_0x21da7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v10, v8, v9, w1;
    if (!4) goto label_0x21dda8;

label_0x21dab0: ;
    if (!g_data_0x88b428) goto label_0x21dac8;
    r1 = DY_SDK_CALL(sel_registerName, g_data_0x88b410);
    if (arg1 == r1) goto label_0x21dad8;

label_0x21dac8: ;
    if (!(4 - 1)) goto label_0x21dda8;
    goto label_0x21dab0;
    r2 = hook_or_fn_0x21a5a8(arg0);
    r3 = [NSString stringWithUTF8String:g_data_0x88b438];
    r4 = [(id)r3 isEqualToString:@"mutual"];
    if (!r4) goto label_0x21db4c;
    r5 = hook_or_fn_0x190d78(arg0, @"config", @"mutual");
    r6 = hook_or_fn_0x190d78(r5, @"friendPrefixTitle", @"mutual");
    r7 = [(id)r6 isEqual:@"互关"];
    if (!r7) goto label_0x21db88;

label_0x21db4c: ;
    if (!r3) goto label_0x21db80;
    r8 = hook_or_fn_0x21ba98(arg0);
    r9 = hook_or_fn_0x21b228(r3, r8);
    goto label_0x21db90;

label_0x21db80: ;
    goto label_0x21db94;

label_0x21db88: ;

label_0x21db94: ;
    r10 = (g_data_0x88b448)(arg0, arg1, ((v10 != 0) ? v10 : v9), ((v10 == 0) ? arg3 : (0 + 1)));

label_0x21dbb4: ;
    if (!r9) goto label_0x21dbe0;
    r11 = [NSString stringWithUTF8String:g_data_0x88b440];
    r12 = hook_or_fn_0x190f6c(arg0, r11, arg2);

label_0x21dbe0: ;
    if (0) goto label_0x21ddc4;
    r13 = [@[@[@"praise", @"praiseContainerView", @"praiseLabel", @"praisePrefixBtn"], @[@"follow", @"followContainerView", @"followLabel", @"followPrefixBtn"], @[@"fans", @"fansContainerView", @"fansLabel", @"fansPrefixBtn"], @[@"mutual", @"friendContainerView", @"friendLabel", @"friendPrefixBtn"]] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r13) goto label_0x21dd9c;

label_0x21dc04: ;
    if ((*v8) == (*v8)) goto label_0x21dc1c;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"praise", @"praiseContainerView", @"praiseLabel", @"praisePrefixBtn"], @[@"follow", @"followContainerView", @"followLabel", @"followPrefixBtn"], @[@"fans", @"fansContainerView", @"fansLabel", @"fansPrefixBtn"], @[@"mutual", @"friendContainerView", @"friendLabel", @"friendPrefixBtn"]]);

label_0x21dc1c: ;
    r15 = [v8[0] objectAtIndexedSubscript:0];
    r16 = [(id)r15 isEqual:@"mutual"];
    if (!(r16 & 1)) goto label_0x21dc94;
    r17 = hook_or_fn_0x190d78(arg0, @"config", @"mutual");
    r18 = hook_or_fn_0x190d78(r17, @"friendPrefixTitle", @"mutual");
    r19 = [(id)r18 isEqual:@"互关"];
    if (r19) goto label_0x21dc98;
    goto label_0x21dd7c;
    r20 = [v8[0] objectAtIndexedSubscript:2];
    r21 = hook_or_fn_0x190d78(arg0, r20, 2);
    r22 = [v8[0] objectAtIndexedSubscript:3];
    r23 = hook_or_fn_0x190d78(arg0, r22, 3);
    r24 = [UIView class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r24, 3);
    if (!(r25 & 1)) goto label_0x21dd74;
    r26 = [v8[0] objectAtIndexedSubscript:1];
    r27 = hook_or_fn_0x190d78(arg0, r26, 1);
    r28 = [UIView class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r28, 1);
    r30 = [v8[0] objectAtIndexedSubscript:0];
    r31 = hook_or_fn_0x21b640(r27, r21, (((*v8) != (*v8)) ? r23 : 0), arg0);
    if ((0 + 1) < r13) goto label_0x21dc08;
    r32 = [@[@[@"praise", @"praiseContainerView", @"praiseLabel", @"praisePrefixBtn"], @[@"follow", @"followContainerView", @"followLabel", @"followPrefixBtn"], @[@"fans", @"fansContainerView", @"fansLabel", @"fansPrefixBtn"], @[@"mutual", @"friendContainerView", @"friendLabel", @"friendPrefixBtn"]] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r32) goto label_0x21dc04;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x21ddc0;
    return arg0;

label_0x21ddc0: ;

label_0x21ddc4: ;
    r33 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x21ddf0;
    if (!w1) goto label_0x21de04;
    r34 = DY_SDK_CALL(objc_begin_catch, r33);
    goto label_0x21dbb4;
    if (!(1 & 1)) goto label_0x21de04;

label_0x21ddf0: ;
    r35 = DY_SDK_CALL(objc_end_catch);
    goto label_0x21de04;
    if (!w1) goto label_0x21de00;
    r36 = DY_SDK_CALL(objc_terminate, r35);

label_0x21de00: ;
    r37 = __Unwind_Resume(v0);

label_0x21dad8: ;
label_0x21db90: ;
label_0x21dc08: ;
label_0x21dc94: ;
label_0x21dc98: ;
label_0x21dd74: ;
label_0x21dd7c: ;
label_0x21dd9c: ;
label_0x21dda8: ;
label_0x21de04: ;
    return (DYVal)DYVal();
}

// [0x21de08..0x21dec4]
DYVal hook_or_fn_0x21de08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x40;
    r1 = hook_or_fn_0x21a5a8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x21ab00(arg2, &local_0x0, arg2, arg3);
    r3 = __Block_object_dispose(&local_0x40, 8, arg2, arg3);
    return g_data_0x21dfb0;
    r4 = __Block_object_dispose(&local_0x40, 8, arg2, arg3);
    r5 = __Unwind_Resume(g_data_0x21dfb0, 8, arg2, arg3);
    return (DYVal)DYVal();
}

// [0x21dec4..0x21df80] // Refs: NSString
DYVal hook_or_fn_0x21dec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x21a524(arg0, arg1, 0x88b490, 4);
    if (!r1) goto label_0x21df64;
    r2 = hook_or_fn_0x21a5a8(arg0, arg1, 0x88b490, 4);
    r3 = hook_or_fn_0x219f24(arg0, arg1, 0x88b490, 4);
    r4 = [NSString stringWithUTF8String:r1[0x10]];
    r5 = hook_or_fn_0x21a850(r3, r4, r1[0x10], 4);
    r6 = (r1[0x18])(arg0, arg1, ((r5 == 0) ? arg2 : r5), 4);
    goto label_0x21df6c;
    return arg2;

label_0x21df64: ;
label_0x21df6c: ;
    return (DYVal)DYVal();
}

// [0x21df80..0x21df84]
DYVal hook_or_fn_0x21df80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x21df84..0x21df88]
DYVal hook_or_fn_0x21df84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x21df88..0x21dfc8]
DYVal hook_or_fn_0x21df88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88e268)(arg0[0x20], arg0[0x38], arg0[0x28], arg3);
    *(arg0[0x30][0x8] + 0x28) = r1;
    return arg0[0x30][0x8][0x28];
}

// [0x21dfc8..0x21e10c] // Refs: NSString
DYVal hook_or_fn_0x21dfc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v30, v8;
    return (g_data_0x88b6a8)(0x88b6a8, v30, arg2, arg3);
    if (!g_data_0x88b6a8) goto label_0x21e07c;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x21e07c;
    r3 = [(id)arg0 UTF8String];
    if (!r3) goto label_0x21e07c;
    if (!(*g_data_0x88b6a8)) goto label_0x21e07c;
    if (!(*(*g_data_0x88b6a8))) goto label_0x21e07c;

label_0x21e038: ;
    r4 = DY_SDK_CALL(strstr, v8, "共获得 ");
    if (r4) goto label_0x21e038;
    if (!v0) goto label_0x21e07c;
    r5 = DY_SDK_CALL(strlen, (*g_data_0x88b6a8), "共获得 ");
    r6 = DY_SDK_CALL(strncmp, (v0 + 10), (*g_data_0x88b6a8), r5);
    if (r6) goto label_0x21e07c;
    r7 = DY_SDK_CALL(strcmp, ((v0 + 10) + r5), " 个赞", r5);
    if (!r7) goto label_0x21e094;
    return arg0;

label_0x21e094: ;
    r8 = [[NSString alloc] initWithBytes:r3 length:((v0 + 10) - r3) encoding:4];
    r9 = [NSString stringWithUTF8String:((v0 + 10) + r5)];
    if (!r8) goto label_0x21e0f8;
    if (!r9) goto label_0x21e0f8;
    r10 = [NSString stringWithFormat:@"%@%s%@"];
    goto label_0x21e100;
    goto label_0x21e084;

label_0x21e07c: ;
label_0x21e084: ;
label_0x21e0f8: ;
label_0x21e100: ;
    return (DYVal)DYVal();
}

// [0x21e10c..0x21e21c] // GlobalBlock struct @ 0x743880 | Refs: NSArray, NSHashTable, NSMutableDictionary, NSNotificationCenter
DYVal __global_block_invoke_0x21e10c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e1e8 = r1;
    r2 = [NSMutableDictionary dictionary];
    g_data_0x88e1f0 = r2;
    r3 = [NSArray arrayWithObjects:&local_0x40 count:2];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (!r4) goto label_0x21e204;

label_0x21e198: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x21e1a8;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = NSNotificationCenter.defaultCenter;
    r7 = [NSOperationQueue mainQueue];
    r8 = [(id)r6 addObserverForName:(*v8)[0] object:0 queue:r7 usingBlock:__global_block_0x21e21c];
    if ((0 + 1) < r4) goto label_0x21e19c;
    r9 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (r9) goto label_0x21e198;
    if ((*stack_chk_guard) != (*v8)) goto label_0x21e218;
    return r3;

label_0x21e218: ;

label_0x21e19c: ;
label_0x21e1a8: ;
label_0x21e204: ;
    return (DYVal)DYVal();
}

// [0x21e21c..0x21e220] // GlobalBlock struct @ 0x7438a0
DYVal __global_block_invoke_0x21e21c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x218c84(arg0, arg1, arg2, arg3);
}

// [0x21e220..0x21e224] // GlobalBlock struct @ 0x743860
DYVal __global_block_invoke_0x21e220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x21ca64(arg0, arg1, arg2, arg3);
}

// [0x21e224..0x21e27c]
DYVal hook_or_fn_0x21e224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x21e268;
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, arg1, arg2, arg3);
    r3 = [(id)r1 doubleValue];
    goto label_0x21e26c;

label_0x21e268: ;
    return 0;

label_0x21e26c: ;
    return (DYVal)DYVal();
}

// [0x21e27c..0x21e2cc] // Refs: NSNumber
DYVal hook_or_fn_0x21e27c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    r2 = [NSNumber numberWithDouble:d0];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg1, r2, 1);
    return r2;
}

// [0x21e2cc..0x21e384]
DYVal hook_or_fn_0x21e2cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3, v30;
    double d0 = 0.0;
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x21e324;
    r2 = [(id)arg0 isHidden];
    if ((r2 & 1)) goto label_0x21e324;
    r3 = [(id)arg0 alpha];
    if (d0 <= 0.05) goto label_0x21e324;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectIsEmpty, r4, v30, arg2, arg3);
    if (!(r5 & 1)) goto label_0x21e33c;

label_0x21e324: ;
    return 0;
    r6 = [(id)arg0 bounds];
    r7 = [(id)arg0 window];
    r8 = [(id)arg0 convertRect:r7 toView:v3];
    r9 = [(id)arg0 window];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectIntersectsRect, r10, r7);
    goto label_0x21e328;

label_0x21e328: ;
label_0x21e33c: ;
    return (DYVal)DYVal();
}

// [0x21e384..0x21f5e0] // Refs: LynxTouchEvent, LynxView, NSArray, NSCharacterSet
DYVal hook_or_fn_0x21e384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184;
    DYVal local_0x110, local_0x150, local_0x190, local_0x210, local_0x290, local_0xd0;
    DYVal stack_chk_guard, v1, v2, v3, v8;
    double d0 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x21e2cc(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x21f584;
    r2 = [NSMutableArray arrayWithObject:arg0];
    r3 = [(id)r2 count];
    if ((r3 < 0) != 1) goto label_0x21f5a8;
    r4 = [(id)r2 lastObject];
    r5 = [(id)r2 removeLastObject];
    r6 = hook_or_fn_0x21e2cc(r4, arg1, arg0, arg3);
    if (!r6) goto label_0x21e474;
    r7 = [(id)r4 class];
    r8 = DY_SDK_CALL(NSStringFromClass, r7, arg1, arg0, arg3);
    r9 = [(id)r8 hasPrefix:@"DY778"];
    if ((r9 & 1)) goto label_0x21e470;
    r10 = [UITableView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r10, @"DY778", arg3);
    if (!(r11 & 1)) goto label_0x21e480;
    goto label_0x21e40c;
    r12 = [UICollectionView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r12, @"DY778", arg3);
    if ((r13 & 1)) goto label_0x21e474;
    if (!DY_SDK_CALL(NSClassFromString, @"LynxView")) goto label_0x21ed9c;
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"LynxView"), @"DY778", arg3);
    if (!(r14 & 1)) goto label_0x21ed9c;
    r15 = [(id)r4 bounds];
    if (d3 < 135) goto label_0x21e474;
    r16 = [(id)r4 bounds];
    if (d2 < 180) goto label_0x21e474;
    r17 = hook_or_fn_0x21e224(r4, 0x88bb1a, @"DY778", arg3);
    if ((r17 & 1)) goto label_0x21e474;
    r18 = hook_or_fn_0x309828(r4, @"url", @"DY778", arg3);
    r19 = hook_or_fn_0x3098c4(r18, @"url", @"DY778", arg3);
    r20 = [NSURLComponents componentsWithString:((r19 == 0) ? @"" : r19)];
    r21 = [(id)r20 queryItems];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0xd0 objects:&local_0x190 count:16];
    if (!r22) goto label_0x21e5e4;

label_0x21e55c: ;

label_0x21e560: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x21e570;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x21e570: ;
    r24 = [v8[0] name];
    r25 = [@[@"room_id", @"roomId", @"roomID", @"room_id_str"] containsObject:r24];
    if (!(r25 & 1)) goto label_0x21e5c4;
    r26 = [v8[0] value];
    r27 = [(id)arg1 isEqual:r26];
    if (r27) goto label_0x21e5c8;
    goto label_0x21f0f4;
    if ((0 + 1) < r22) goto label_0x21e560;
    r28 = [(id)r21 countByEnumeratingWithState:&local_0xd0 objects:&local_0x190 count:16];
    if (r28) goto label_0x21e55c;
    r29 = [(id)r20 path];
    r30 = [(id)r29 stringByAppendingString:@"/"];
    r31 = [(id)r30 containsString:@"/fe_lynx_ecommerce_lottery/result_panel/"];
    r32 = hook_or_fn_0x309828(r4, @"templateRender", @"/fe_lynx_ecommerce_lottery/result_panel/", &local_0x190);
    r33 = hook_or_fn_0x309828(r32, @"uiOwner", @"/fe_lynx_ecommerce_lottery/result_panel/", &local_0x190);
    r34 = hook_or_fn_0x309828(r33, @"rootUI", @"/fe_lynx_ecommerce_lottery/result_panel/", &local_0x190);
    if (r34) goto label_0x21e6d4;
    r35 = hook_or_fn_0x309828(r4, @"rendererContext", @"/fe_lynx_ecommerce_lottery/result_panel/", &local_0x190);
    r36 = hook_or_fn_0x309828(r35, @"uiContext", @"/fe_lynx_ecommerce_lottery/result_panel/", &local_0x190);
    r37 = hook_or_fn_0x309828(r36, @"rootUI", @"/fe_lynx_ecommerce_lottery/result_panel/", &local_0x190);
    if (!r37) goto label_0x21f0f8;

label_0x21e6d4: ;
    r38 = [NSMutableArray arrayWithObject:r37];
    r39 = [NSMutableString new];
    r40 = [(id)r38 count];
    if (!r40) goto label_0x21f118;
    if (0 >= 0x384) goto label_0x21f118;
    r41 = [(id)r38 lastObject];
    r42 = [(id)r38 removeLastObject];
    r43 = hook_or_fn_0x309828(r41, @"children", r37);
    r44 = [NSArray class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r43, r44, r37);
    if (!(r45 & 1)) goto label_0x21e788;
    r46 = [(id)r38 addObjectsFromArray:r43];
    r47 = hook_or_fn_0x309828(r41, @"accessibilityText", r43);
    r48 = hook_or_fn_0x309938(r47, @"accessibilityText", r43);
    r49 = [(id)r48 length];
    if (r49) goto label_0x21e7e0;
    r50 = hook_or_fn_0x309828(r41, @"lynxAccessibilityLabel", r43);

label_0x21e7e0: ;
    r51 = hook_or_fn_0x309938(r50);
    r52 = [(id)r51 length];
    if (!r52) goto label_0x21e804;
    goto label_0x21e878;

label_0x21e804: ;
    r53 = hook_or_fn_0x309828(r41, @"renderer");
    r54 = hook_or_fn_0x309828(r53, @"attrStr");
    if (r54) goto label_0x21e85c;
    r55 = hook_or_fn_0x309828(r53, @"textStorage");
    if (r54) goto label_0x21e86c;

label_0x21e878: ;
    r56 = hook_or_fn_0x309938(r55);
    r57 = [(id)r56 length];
    if (!r57) goto label_0x21e89c;
    goto label_0x21ea40;

label_0x21e89c: ;
    r58 = hook_or_fn_0x309828(r41, @"view");
    r59 = [UIView class];
    r60 = DY_SDK_CALL(objc_opt_isKindOfClass, r58, r59);
    if (!(r60 & 1)) goto label_0x21ea38;
    r61 = [UIButton class];
    r62 = DY_SDK_CALL(objc_opt_isKindOfClass, r58, r61);
    if (!(r62 & 1)) goto label_0x21e920;
    r63 = [(id)r58 currentTitle];
    if (r63) goto label_0x21e964;
    r64 = [(id)r58 currentAttributedTitle];
    r65 = [(id)r64 string];
    if (!r65) goto label_0x21e9fc;
    goto label_0x21ea18;

label_0x21e920: ;
    r66 = [UILabel class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, r58, r66);
    if (!(r67 & 1)) goto label_0x21e94c;
    r68 = [(id)r58 text];
    goto label_0x21ea28;

label_0x21e94c: ;
    r69 = [(id)r58 accessibilityLabel];
    r70 = [(id)r69 length];
    if (!r70) goto label_0x21e970;
    goto label_0x21ea24;

label_0x21e970: ;
    r71 = hook_or_fn_0x309828(r58, @"textRenderer");
    r72 = hook_or_fn_0x309828(r71, @"attrStr");
    if (r72) goto label_0x21e9c8;
    r73 = hook_or_fn_0x309828(r71, @"textStorage");

label_0x21e9c8: ;
    r74 = hook_or_fn_0x309938(v1);
    if (r72) goto label_0x21e9f0;

label_0x21e9f0: ;
    goto label_0x21ea20;

label_0x21e9fc: ;
    r75 = [(id)r58 accessibilityLabel];

label_0x21ea18: ;

label_0x21ea20: ;

label_0x21ea38: ;

label_0x21ea40: ;
    r76 = hook_or_fn_0x309938(r75);
    r77 = [(id)r76 length];
    if (!r77) goto label_0x21eb14;
    if (!r41) goto label_0x21eac4;

label_0x21ea78: ;
    if (0 hi 4) goto label_0x21eac4;
    if (0) goto label_0x21eac4;
    r78 = hook_or_fn_0x309828(r41, @"view");
    r79 = hook_or_fn_0x309828(r41, @"parent");
    if (r79) goto label_0x21ea78;
    r80 = hook_or_fn_0x3099f4(r78, r4);
    if (!(r80 & 1)) goto label_0x21eb1c;
    r81 = [(id)r80 appendString:r76];
    r82 = [(id)r76 isEqual:@"知道了"];
    if ((r82 & 1)) goto label_0x21eb0c;
    r83 = [(id)r76 isEqual:@"我知道了"];
    if (!(r83 & 1)) goto label_0x21eb28;

label_0x21eb0c: ;
    goto label_0x21eb48;

label_0x21eb14: ;
    goto label_0x21ebec;

label_0x21eb1c: ;

label_0x21eb20: ;
    goto label_0x21ebdc;

label_0x21eb28: ;
    r84 = [@[@"关闭", @"关闭弹窗", @"关闭福袋弹窗", @"×", @"✕", @"✖"] containsObject:((r76 == 0) ? @"" : r76)];
    if (!r84) goto label_0x21ebd8;
    if (r84 < 0) goto label_0x21ebd8;
    if (!r41) goto label_0x21eb20;
    if (r41 hi r37) goto label_0x21ec08;
    r85 = hook_or_fn_0x309aec(r41, ((r76 == 0) ? @"" : r76));
    if (!r85) goto label_0x21ec08;
    r86 = hook_or_fn_0x309cec(r41, ((r76 == 0) ? @"" : r76));
    r87 = [(id)r86 length];
    if (r87) goto label_0x21ec10;
    r88 = hook_or_fn_0x309828(r41, @"parent", ((r76 == 0) ? @"" : r76));
    goto label_0x21eb6c;

label_0x21ebd8: ;

label_0x21ebdc: ;
    goto label_0x21e720;

label_0x21ec08: ;
    goto label_0x21ebe0;

label_0x21ec10: ;
    r89 = hook_or_fn_0x309828(950, @"view");
    r90 = hook_or_fn_0x3099f4(r89, r4);
    if (!r90) goto label_0x21ec8c;
    r91 = [(id)r89 bounds];
    if (d3 > 160) goto label_0x21ec90;
    r92 = [(id)r89 window];
    if (!r92) goto label_0x21ec84;
    r93 = [(id)r89 bounds];
    r94 = DY_SDK_CALL(CGRectIsEmpty, r93, r4);
    if (!(r94 & 1)) goto label_0x21ec9c;
    goto label_0x21ec90;

label_0x21ec8c: ;
    goto label_0x21ebdc;
    r95 = [(id)r89 bounds];
    r96 = DY_SDK_CALL(CGRectGetMidX, r95);
    r97 = [(id)r89 bounds];
    r98 = DY_SDK_CALL(CGRectGetMidY, r97);
    r99 = [(id)r89 window];
    r100 = [(id)r89 window];
    r101 = [(id)r89 convertPoint:r100 toView:v3];
    r102 = [(id)r99 hitTest:0 withEvent:v3];
    if (r102 == r89) goto label_0x21ed34;
    r103 = [(id)r102 isDescendantOfView:r89];
    if (!(r103 & 1)) goto label_0x21ec90;
    goto label_0x21ed3c;

label_0x21ed34: ;

label_0x21ed3c: ;
    if (0 != r84) goto label_0x21ed68;
    goto label_0x21ec90;
    goto label_0x21ec90;

label_0x21ed9c: ;
    r104 = [WKWebView class];
    r105 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r104);
    if (!(r105 & 1)) goto label_0x21edc4;
    if (!(arg3 & 1)) goto label_0x21ef44;
    goto label_0x21ef98;

label_0x21edc4: ;
    r106 = hook_or_fn_0x21f5e0(r4);
    if ((r106 & 1)) goto label_0x21ede0;
    if (!((r4 != arg0) ? 0 : arg3)) goto label_0x21edf0;

label_0x21ede0: ;
    r107 = hook_or_fn_0x21f768(r4, arg2);
    if ((r107 & 1)) goto label_0x21f5a4;
    r108 = [UILabel class];
    r109 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r108);
    if (!(r109 & 1)) goto label_0x21ef28;
    if (arg2 < 2) goto label_0x21ef28;
    r110 = [(id)r4 text];
    r111 = [(id)r110 length];
    if (r111 hi 48) goto label_0x21ef24;
    r112 = [(id)r110 containsString:@"福袋"];
    if (!r112) goto label_0x21ef24;
    r113 = hook_or_fn_0x21fc4c(r110, 0, @"福袋");
    if (!r113) goto label_0x21ef24;
    r114 = [(id)r4 superview];
    if (!r114) goto label_0x21ef18;

label_0x21ee5c: ;
    r115 = [(id)arg0 superview];
    if (r114 hi r115) goto label_0x21ef18;
    r116 = hook_or_fn_0x21f5e0(r114);
    if ((r116 & 1)) goto label_0x21ef1c;
    r117 = [UIWindow class];
    r118 = DY_SDK_CALL(objc_opt_isKindOfClass, r114, r117);
    if ((r118 & 1)) goto label_0x21ef1c;
    if (r114 != arg0) goto label_0x21eec8;
    r119 = [(id)arg0 superview];
    r120 = [UIWindow class];
    r121 = DY_SDK_CALL(objc_opt_isKindOfClass, r119, r120);
    if (!(r121 & 1)) goto label_0x21ef1c;
    r122 = [(id)r114 bounds];
    if (d3 < 100) goto label_0x21eef8;
    r123 = [(id)r114 bounds];
    if (d2 < 160) goto label_0x21eef8;
    r124 = hook_or_fn_0x21f768(r114, arg2);
    if ((r124 & 1)) goto label_0x21f58c;

label_0x21eef8: ;
    r125 = [(id)r114 superview];
    if (r125) goto label_0x21ee5c;

label_0x21ef18: ;

label_0x21ef28: ;
    r126 = [(id)r4 subviews];
    r127 = [(id)r2 addObjectsFromArray:r126];
    goto label_0x21e470;

label_0x21ef44: ;
    r128 = [(id)r4 URL];
    r129 = [(id)r128 path];
    r130 = [(id)r129 lowercaseString];
    r131 = [(id)r130 containsString:@"lottery"];

label_0x21ef98: ;
    r132 = [(id)r4 superview];
    if (!r132) goto label_0x21eff4;

label_0x21efb0: ;
    if ((r131 & 1)) goto label_0x21eff4;
    r133 = [(id)arg0 superview];
    if (r132 == r133) goto label_0x21f0e8;
    r134 = hook_or_fn_0x21f5e0(r132);
    r135 = [(id)r132 superview];
    if (r135) goto label_0x21efb0;
    if (!(r134 & 1)) goto label_0x21e470;
    r136 = hook_or_fn_0x21f6a4(r4);
    if (!r136) goto label_0x21e470;
    r137 = [(id)r4 isLoading];
    if ((r137 & 1)) goto label_0x21f0e0;
    r138 = hook_or_fn_0x21e224(r4, 0x88bb1a);
    if ((r138 & 1)) goto label_0x21f0e0;
    r139 = hook_or_fn_0x21e27c(r4, 0x88bb1a);
    r140 = [NSJSONSerialization dataWithJSONObject:arg1 options:4 error:0];
    if (!r140) goto label_0x21f0dc;
    r141 = [NSNumber numberWithUnsignedInt:arg2];
    r142 = [[NSString alloc] initWithData:r140 encoding:4];
    r143 = [NSString stringWithFormat:@"(function(mask,room){if(document.hidden||!document.body)return;const u=new URL(location.href), compact=t=>(t||'').replace(/\\s+/g,'');for(const k of ['room_id','roomId','roomID','room_id_str'])if(u.searchParams.getAll(k).some(id=>id!==room))return;function visible(e){let r=e.getBoundingClientRect(),s=getComputedStyle(e);return r.width>0&&r.height>0&&r.bottom>0&&r.right>0&&r.top<innerHeight&&r.left<innerWidth&&s.visibility==='visible'&&s.opacity!=='0'&&s.pointerEvents!=='none';}let panels=[...document.querySelectorAll('[role=dialog],[aria-modal=true]')].filter(visible);if(panels.length>1)return;const panel=panels[0]||document.body,t=compact(panel.innerText);if(!t||t.length>1800||!/没抽中|没有抽中|未抽中|未能抽中|没能抽中|未中奖|没中奖|没有中奖|未能中奖|未抢到|没抢到|没有抢到|未能抢到|擦肩而过|手慢了/.test(t))return;if(/恭喜|已中奖|中奖了|中奖啦|抽中了|已抽中|领取奖励|领取奖品|确认领奖|去领奖|立即领奖|已获得|已抢到|去领取|立即领取|确认领取|收货地址|填写地址|支付|确认送出|等待开奖|待开奖|开奖中|立即参与|去参与|参与条件/.test(t))return;const type=t.includes('超级福袋')||(u.pathname+'/').includes('/fe_lynx_ecommerce_lottery/result_panel/')?4:t.includes('福袋')?2:t.includes('红包')?1:0;if(!(mask&type)||(type!==1&&t.includes('红包')))return;const labels=e=>compact(e.innerText||e.getAttribute('aria-label'));const eligible=e=>!e.disabled&&!e.closest('[aria-disabled=true],[disabled],[aria-hidden=true]')&&visible(e);const nodes=[...panel.querySelectorAll('button,[role=button],[aria-label],[class*=close],[class*=Close],div,span')];if(nodes.length>1200)return;const confirm=nodes.filter(e=>/^(我)?知道了$/.test(labels(e))&&eligible(e));const candidates=confirm.length?confirm:nodes.filter(e=>/^(关闭|关闭弹窗|关闭福袋弹窗|×|✕|✖)$/.test(labels(e))&&eligible(e));const unique=candidates.filter(e=>!candidates.some(p=>e!==p&&e.contains(p)));if(unique.length!==1)return;const el=unique[0],r=el.getBoundingClientRect();if(r.height<=160&&el.contains(document.elementFromPoint(r.left+r.width/2,r.top+r.height/2)))el.click();})(%@,%@)"];
    r144 = [(id)r4 evaluateJavaScript:r143 completionHandler:0];
    goto label_0x21e470;

label_0x21f0f4: ;
    goto label_0x21e474;
    r145 = [(id)r4 count];
    if (((r145 == 0) & 1)) goto label_0x21f390;
    r146 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r147 = [(id)r4 componentsSeparatedByCharactersInSet:r146];
    r148 = [(id)r147 componentsJoinedByString:@""];
    r149 = [(id)r148 length];
    if (!r149) goto label_0x21f194;
    r150 = [(id)r148 length];
    if (r150 ls 0x708) goto label_0x21f19c;

label_0x21f194: ;
    goto label_0x21f2ec;

label_0x21f19c: ;
    if ((r31 & 1)) goto label_0x21f1bc;
    r151 = [(id)r148 containsString:@"超级福袋"];
    if (!(r151 & 1)) goto label_0x21f1c4;

label_0x21f1bc: ;
    goto label_0x21f1e0;

label_0x21f1c4: ;
    r152 = [(id)r148 containsString:@"福袋"];

label_0x21f1e0: ;
    r153 = [(id)r148 containsString:@"红包"];
    if (!((r153 != 0) ? (((r152 != 0) ? 2 : 0) == 0) : ((r152 != 0) ? 2 : 0))) goto label_0x21f3d8;
    r154 = [@[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */] countByEnumeratingWithState:&local_0x150 objects:&local_0x290 count:16];
    if (!r154) goto label_0x21f278;

label_0x21f228: ;

label_0x21f22c: ;
    if ((*v8) == (*(((r152 != 0) ? 2 : 0) == 0))) goto label_0x21f244;
    r155 = DY_SDK_CALL(objc_enumerationMutation, @[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */]);

label_0x21f244: ;
    r156 = [(id)r148 containsString:v8[0]];
    if ((r156 & 1)) goto label_0x21f2e4;
    if ((0 + 1) < r154) goto label_0x21f22c;
    r157 = [@[@"恭喜", @"已中奖", @"中奖了", @"中奖啦", @"抽中了", @"已抽中", @"领取奖励", @"领取奖品", @"确认领奖", @"去领奖", @"立即领奖", @"已获得", /* +14 more */] countByEnumeratingWithState:&local_0x150 objects:&local_0x290 count:16];
    if (r157) goto label_0x21f228;
    r158 = [@[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */] countByEnumeratingWithState:&local_0x110 objects:&local_0x210 count:16];
    if (!r158) goto label_0x21f2e4;

label_0x21f298: ;

label_0x21f29c: ;
    if ((*v8) == (*v8)) goto label_0x21f2b4;
    r159 = DY_SDK_CALL(objc_enumerationMutation, @[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */]);

label_0x21f2b4: ;
    r160 = [(id)r148 containsString:v8[0]];
    if ((r160 & 1)) goto label_0x21f2e8;
    if ((0 + 1) < r158) goto label_0x21f29c;
    r161 = [@[@"没抽中", @"未抽中", @"没有抽中", @"未能抽中", @"没能抽中", @"未中奖", @"没中奖", @"没有中奖", @"未能中奖", @"未抢到", @"没抢到", @"没有抢到", /* +3 more */] countByEnumeratingWithState:&local_0x110 objects:&local_0x210 count:16];
    if (r161) goto label_0x21f298;

label_0x21f2e4: ;

label_0x21f2e8: ;

label_0x21f2ec: ;
    if ((0 + 1) == r158) goto label_0x21f398;
    r162 = hook_or_fn_0x3099f4(r148, r4);
    if (!r162) goto label_0x21f390;
    r163 = hook_or_fn_0x309aec(950, r4);
    if (!r163) goto label_0x21f390;
    r164 = hook_or_fn_0x309cec(950, r4);
    r165 = [(id)r164 isEqual:v2];
    if (!r165) goto label_0x21f3e0;
    r166 = hook_or_fn_0x309828(950, @"context");
    r167 = hook_or_fn_0x309828(r166, @"eventEmitter");
    if (!r167) goto label_0x21f3ec;
    goto label_0x21f420;

label_0x21f390: ;
    goto label_0x21f3a4;

label_0x21f398: ;

label_0x21f3a0: ;
    if (!0) goto label_0x21e474;
    goto label_0x21f598;

label_0x21f3d8: ;
    goto label_0x21f2f0;

label_0x21f3e0: ;
    goto label_0x21f3a0;

label_0x21f3ec: ;
    r168 = hook_or_fn_0x309828(r166, @"eventHandler");
    r169 = hook_or_fn_0x309828(r168, @"eventEmitter");
    r170 = DY_SDK_CALL(NSSelectorFromString, @"initWithName:targetTag:", @"eventEmitter");
    r171 = hook_or_fn_0x309db0(DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent"), r170, "@", "@q");
    if (!r171) goto label_0x21f554;
    r172 = hook_or_fn_0x309e84(950, @"signature", "qQ", "");
    if (!r172) goto label_0x21f554;
    r173 = hook_or_fn_0x309e84(r169, @"dispatchTouchEvent:", "Bc", "@");
    if (!r173) goto label_0x21f554;
    r174 = DY_SDK_CALL(NSSelectorFromString, @"signature", @"dispatchTouchEvent:", "Bc", "@");
    r175 = objc_msgSend(950, r174, "Bc");
    r176 = [[DY_SDK_CALL(NSClassFromString, @"LynxTouchEvent") alloc] initWithName:"Bc" targetTag:r175];
    if (!r176) goto label_0x21f570;
    r177 = hook_or_fn_0x190f6c(r176, @"eventTarget", 950, r175);
    if (!r177) goto label_0x21f570;
    r178 = [NSDate date];
    r179 = [(id)r178 timeIntervalSince1970];
    r180 = [NSNumber numberWithDouble:(d0 * d12)];
    r181 = hook_or_fn_0x190f6c(r176, @"timestamp", r180, r175);
    if (!r181) goto label_0x21f570;
    r182 = DY_SDK_CALL(NSSelectorFromString, @"dispatchTouchEvent:", @"timestamp", r180, r175);
    r183 = objc_msgSend(r169, r182, r176);
    goto label_0x21f574;

label_0x21f554: ;
    goto label_0x21f3a4;

label_0x21f570: ;
    goto label_0x21f558;

label_0x21f584: ;
    goto label_0x21f5b0;
    goto label_0x21f5a4;
    r184 = hook_or_fn_0x21e27c(r4, 0x88bb1a);
    if ((*stack_chk_guard) != v8) goto label_0x21f5dc;
    return 0;

label_0x21f5dc: ;

label_0x21e40c: ;
label_0x21e470: ;
label_0x21e474: ;
label_0x21e480: ;
label_0x21e5c4: ;
label_0x21e5c8: ;
label_0x21e5e4: ;
label_0x21e720: ;
label_0x21e788: ;
label_0x21e85c: ;
label_0x21e86c: ;
label_0x21e964: ;
label_0x21ea24: ;
label_0x21ea28: ;
label_0x21eac4: ;
label_0x21eb48: ;
label_0x21eb6c: ;
label_0x21ebe0: ;
label_0x21ebec: ;
label_0x21ec84: ;
label_0x21ec90: ;
label_0x21ec9c: ;
label_0x21ed68: ;
label_0x21edf0: ;
label_0x21eec8: ;
label_0x21ef1c: ;
label_0x21ef24: ;
label_0x21eff4: ;
label_0x21f0dc: ;
label_0x21f0e0: ;
label_0x21f0e8: ;
label_0x21f0f8: ;
label_0x21f118: ;
label_0x21f278: ;
label_0x21f2f0: ;
label_0x21f3a4: ;
label_0x21f420: ;
label_0x21f558: ;
label_0x21f574: ;
label_0x21f58c: ;
label_0x21f598: ;
label_0x21f5a4: ;
label_0x21f5a8: ;
label_0x21f5b0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778DisplayStatsSettingsController

@implementation DY778DisplayStatsSettingsController

// [0x21c304..0x21c35c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4;
    r1 = [super viewDidLoad];
    r2 = [self setTitle:@"本地主页自定义"];
    r3 = hook_or_fn_0x191df0(r2, @selector(viewDidLoad), @"本地主页自定义");
    r4 = [self setAccountID:r3];
    return;
}

// [0x21c35c..0x21c3a4]
- (void)refresh {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x191df0(self);
    r2 = [self setAccountID:r1];
    r3 = [super refresh];
    return;
}

// [0x21c3a4..0x21c410]
- (BOOL)validateAccount:(id)validateAccount {
    DYVal r1, r2, r3, r4;
    r1 = validateAccount.length;
    if (!r1) goto label_0x21c3e4;
    r2 = hook_or_fn_0x191df0(r1, validateAccount);
    r3 = [validateAccount isEqualToString:r2];
    if (!(r3 & 1)) goto label_0x21c3e4;
    goto label_0x21c400;

label_0x21c3e4: ;
    r4 = hook_or_fn_0x192f04(1, @"账号信息已变化", @"请返回后重新进入，再设置当前账号的显示数字。");
    return 0;

label_0x21c400: ;
    return (BOOL)DYVal();
}

// [0x21c410..0x21c450]
- (void)saveConfig:(id)saveConfig account:(id)account {
    DYVal r1, r2, r3;
    r1 = [self validateAccount:account];
    if (!r1) goto label_0x21c440;
    r2 = hook_or_fn_0x218b44(account, saveConfig, account, account);
    r3 = [self refresh];
    return;

label_0x21c440: ;
    return;
}

// [0x21c450..0x21c454]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 4;
}

// [0x21c454..0x21c470]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return ((numberOfRowsInSection == 1) ? 4 : ((numberOfRowsInSection == 2) ? 6 : (0 + 1)));
}

// [0x21c470..0x21c4a8]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal tmp1;
    tmp1 = ((titleForHeaderInSection == 1) ? @"个人主页" : ((titleForHeaderInSection == 2) ? @"本人作品" : 0));
    return tmp1;
}

// [0x21c4a8..0x21c4ac]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return 0;
}

// [0x21c4ac..0x21c4dc]
- (id)fieldsForSection:(NSInteger)fieldsForSection {
    DYVal tmp1;
    tmp1 = ((fieldsForSection == 1) ? @[@"praise", @"mutual", @"follow", @"fans"] : @[@"diggCount", @"commentCount", @"favoriteCount", @"shareCount", @"playCount"]);
    return tmp1;
}

// [0x21c4dc..0x21c50c]
- (id)titlesForSection:(NSInteger)titlesForSection {
    DYVal tmp1;
    tmp1 = ((titlesForSection == 1) ? @[@"获赞数", @"互关数", @"关注数", @"粉丝数"] : @[@"点赞数", @"评论数", @"收藏数", @"分享数", @"播放数"]);
    return tmp1;
}

// [0x21c50c..0x21c7c8]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal v30;
    r1 = [self accountID];
    r2 = hook_or_fn_0x217724(r1, v30, tableView, cellForRowAtIndexPath);
    r3 = [cellForRowAtIndexPath section];
    if (r3 != 3) goto label_0x21c57c;

label_0x21c568: ;
    r4 = hook_or_fn_0x316648();
    goto label_0x21c79c;
    r5 = [cellForRowAtIndexPath section];
    if (!r5) goto label_0x21c620;
    r6 = [cellForRowAtIndexPath section];
    if (r6 != 2) goto label_0x21c598;
    r7 = [cellForRowAtIndexPath row];
    if (!r7) goto label_0x21c7b0;
    r8 = [cellForRowAtIndexPath section];
    r9 = [cellForRowAtIndexPath row];
    r10 = [cellForRowAtIndexPath section];
    r11 = [cellForRowAtIndexPath section];
    r12 = [self fieldsForSection:r11];
    r13 = [(id)r12 objectAtIndexedSubscript:(r9 - (r10 != 1))];
    r14 = [(id)r2 objectForKeyedSubscript:((r8 == 1) ? @"profile" : @"video")];
    r15 = [NSDictionary class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, ((r8 == 1) ? @"profile" : @"video"));
    if (!(r16 & 1)) goto label_0x21c6d8;
    r17 = [(id)r14 objectForKeyedSubscript:r13];
    goto label_0x21c6dc;

label_0x21c620: ;
    r18 = hook_or_fn_0x316648(@"启用本地主页自定义", 0, @"number.circle", 0);
    r19 = [UISwitch new];
    r20 = [DAITheme monoAccentBg];
    r21 = [(id)r19 setOnTintColor:r20];
    r22 = hook_or_fn_0x190cc4(@"displayStats.enabled", 0, r20, 0);
    r23 = [(id)r19 setOn:r22];
    r24 = [self accountID];
    r25 = [(id)r24 length];
    r26 = [(id)r19 setEnabled:(r25 != 0)];
    r27 = [(id)r19 addTarget:self action:@selector(toggleChanged:) forControlEvents:0x1000];
    r28 = hook_or_fn_0x316cd0(r19, self, @"本地主页自定义", @"仅改变本机主页与本人作品显示数字，不修改真实数据，按账号独立保存。在“我”页长按数字也可直接编辑；下拉刷新或点底部“恢复当前账号原状”可还原。");
    r29 = [(id)r18 setAccessoryView:r28];
    r30 = [(id)r18 setSelectionStyle:0];
    goto label_0x21c798;

label_0x21c6d8: ;
    r31 = [NSString class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r31);
    if ((r32 & 1)) goto label_0x21c718;
    r33 = [NSNumber class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r33);
    if (!(r34 & 1)) goto label_0x21c710;
    r35 = [0 stringValue];
    goto label_0x21c71c;

label_0x21c710: ;
    r36 = [cellForRowAtIndexPath section];
    r37 = [(id)r28 titlesForSection:r36];
    r38 = [(id)r37 objectAtIndexedSubscript:r18];
    r39 = [cellForRowAtIndexPath section];
    if (r39 != 2) goto label_0x21c770;
    r40 = [@"通用" stringByAppendingString:r38];
    r41 = hook_or_fn_0x316ab8(r40, @"原值", 0, 1);
    return r41;

label_0x21c7b0: ;
    goto label_0x21c568;

label_0x21c57c: ;
label_0x21c598: ;
label_0x21c6dc: ;
label_0x21c718: ;
label_0x21c71c: ;
label_0x21c770: ;
label_0x21c798: ;
label_0x21c79c: ;
    return (id)DYVal();
}

// [0x21c7c8..0x21c840]
- (void)toggleChanged:(id)toggleChanged {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self accountID];
    r2 = [self validateAccount:r1];
    if (!(r2 & 1)) goto label_0x21c830;
    r3 = [toggleChanged isOn];
    r4 = [NSNumber numberWithBool:r3];
    r5 = hook_or_fn_0x191c70(@"displayStats.enabled", r4, r3);
    goto label_0x21c834;
    r6 = [(id)r4 refresh];

label_0x21c834: ;
    return;

label_0x21c830: ;
    return;
}

// [0x21c840..0x21c9f8]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (!r2) goto label_0x21c9b4;
    r3 = [self accountID];
    r4 = [self validateAccount:r3];
    if (!r4) goto label_0x21c9b0;
    r5 = [didSelectRowAtIndexPath section];
    if (r5 != 3) goto label_0x21c8e4;
    r6 = hook_or_fn_0x192fe4(self, @"恢复当前账号原状？", @"将清除当前账号的主页及全部作品数字设置，恢复真实显示。总开关保持原状态，其他账号不受影响。", @"恢复原状");
    goto label_0x21c9ac;
    r7 = [didSelectRowAtIndexPath section];
    if (r7 != 2) goto label_0x21c8f8;
    r8 = [didSelectRowAtIndexPath row];
    if (!r8) goto label_0x21c9c0;
    r9 = [didSelectRowAtIndexPath section];
    r10 = [didSelectRowAtIndexPath row];
    r11 = [didSelectRowAtIndexPath section];
    r12 = [didSelectRowAtIndexPath section];
    r13 = [self fieldsForSection:r12];
    r14 = [(id)r13 objectAtIndexedSubscript:(r10 - (r11 != 1))];
    r15 = [didSelectRowAtIndexPath section];
    r16 = [self titlesForSection:r15];
    r17 = [(id)r16 objectAtIndexedSubscript:(r10 - (r11 != 1))];
    r18 = hook_or_fn_0x217280(self, r3, ((r9 == 1) ? @"profile" : @"video"), 0);

label_0x21c9ac: ;
    return;

label_0x21c9c0: ;
    r19 = [DY778StatsVideoListController new];
    r20 = hook_or_fn_0x191df0(r19);
    r21 = [(id)r19 setAccountID:r20];
    r22 = hook_or_fn_0x1912a8(self, r19, r20);
    goto label_0x21c9ac;

label_0x21c8e4: ;
label_0x21c8f8: ;
label_0x21c9b0: ;
label_0x21c9b4: ;
    return;
}

// [0x21c9f8..0x21ca04]
- (id)accountID {
    return self->_accountID;
}

// [0x21ca04..0x21ca10]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x21ca10..0x21ca1c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
