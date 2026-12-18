// ============================================================================
//  DKInfoCopyHandler.mm
//  Subsystem : DK / Features
//  Hierarchy : DKInfoCopyHandler : NSObject <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x889800 | Instance Size: 8 bytes
//  Members   : 0 ivars, 4 properties, 4 methods, 146 helper/hook funcs
//  Pref Keys : DYInsChatUnreadTipGlass, DYInsChatUnreadTipGlassClear, DYInsDescriptionAlpha, DYInsDescriptionScale, DYInsDoubleTapOpenComment, DYInsFollowButtonDisplayMode, DYInsFriendAvatarEntryMode, DYInsFriendButtonMode (+12 more)
//  Class Refs: AWEAwemeModel, AWEBaseElementView, AWECommentContainerViewController, AWEConcernCardModel, AWEDPlayerProgressContainerView, AWEElementStackView, AWEFeedProgressSlider, AWEListenFeedSideLabelProgressViewV2 (+40 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4ccb78..0x4ccbc4] // Refs: DISettingsRow
DYVal hook_or_fn_0x4ccb78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [DISettingsRow new];
    r2 = [(id)r1 setKey:arg0];
    r3 = [(id)r1 setIcon:arg1];
    return r1;
}

// [0x4ccbc4..0x4ccc10] // Refs: DISettingsSection
DYVal hook_or_fn_0x4ccbc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [DISettingsSection new];
    r2 = [(id)r1 setHeader:arg0];
    r3 = [(id)r1 setRows:arg1];
    return r1;
}

// [0x4ccc10..0x4ccc6c] // Refs: DISettingsPage
DYVal hook_or_fn_0x4ccc10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [DISettingsPage new];
    r2 = [(id)r1 setTitle:arg0];
    r3 = [(id)r1 setIcon:arg1];
    r4 = [(id)r1 setSections:arg2];
    return r1;
}

// [0x4ccc6c..0x4cccc8] // Refs: DISettingsSection
DYVal hook_or_fn_0x4ccc6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [DISettingsSection new];
    r2 = [(id)r1 setHeader:arg0];
    r3 = [(id)r1 setFooter:arg1];
    r4 = [(id)r1 setRows:arg2];
    return r1;
}

// [0x4ccdac..0x4ccde0]
DYVal hook_or_fn_0x4ccdac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x891100)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4ccfc8(0x8910e0, arg0, arg2, arg3);
    return hook_or_fn_0x4cd18c(arg0, arg0, arg2, arg3);
}

// [0x4ccde0..0x4ccec0] // Keys: DYInsFriendAvatarEntryMode, DYInsFriendButtonMode
DYVal hook_or_fn_0x4ccde0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x891108)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ccea8;
    r2 = hook_or_fn_0x4cd0cc(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x4cce54;
    r3 = hook_or_fn_0x4cd054(@"DYInsFriendAvatarEntryMode", arg1, arg2, arg3);
    if (!r3) goto label_0x4cce54;
    r4 = [(id)r1 isDescendantOfView:r2];
    if (!(r4 & 1)) goto label_0x4cce54;
    goto label_0x4cce98;

label_0x4cce54: ;
    r5 = hook_or_fn_0x4cd12c(arg0);
    if (!r5) goto label_0x4cce94;
    r6 = hook_or_fn_0x4cd054(@"DYInsFriendButtonMode");
    if (!r6) goto label_0x4cce94;
    r7 = [(id)r1 isDescendantOfView:r5];
    goto label_0x4cceac;

label_0x4ccea8: ;
    return 0;

label_0x4cce94: ;
label_0x4cce98: ;
label_0x4cceac: ;
    return (DYVal)DYVal();
}

// [0x4ccec0..0x4ccf3c] // Keys: DYInsFriendDailyMode | Refs: NSNumber
DYVal hook_or_fn_0x4ccec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSNumber numberWithBool:arg2];
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf55, r1, 1);
    if ((arg2 & 1)) goto label_0x4ccf2c;
    r3 = hook_or_fn_0x4cd054(@"DYInsFriendDailyMode", 0x88bf55, r1, g_data_0x891118);
    return (g_data_0x891118)(arg0, arg1, r3, g_data_0x891118);

label_0x4ccf2c: ;
    return (DYVal)DYVal();
}

// [0x4ccf3c..0x4ccf74]
DYVal hook_or_fn_0x4ccf3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891120)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ccfc8(0x8910e8, arg0, arg2, arg3);
    return hook_or_fn_0x4cd078(arg0, arg0, arg2, arg3);
}

// [0x4ccf74..0x4ccfc8] // Keys: DYInsFriendDailyMode
DYVal hook_or_fn_0x4ccf74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x891130)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ccfc8(0x8910f0, arg0, arg2, arg3);
    if (!r1) goto label_0x4ccfbc;
    r3 = hook_or_fn_0x4cd054(@"DYInsFriendDailyMode", arg0, arg2, arg3);
    goto label_0x4ccfc0;

label_0x4ccfbc: ;

label_0x4ccfc0: ;
    return v0;
}

// [0x4ccfc8..0x4cd054] // Refs: NSHashTable, NSThread
DYVal hook_or_fn_0x4ccfc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    if (!arg1) goto label_0x4cd048;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4cd01c;
    if ((*arg0)) goto label_0x4cd014;
    r2 = [NSHashTable weakObjectsHashTable];
    *arg0 = r2;
    r3 = [(*arg0) addObject:arg1];
    goto label_0x4cd048;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x4cd014: ;
label_0x4cd01c: ;
label_0x4cd048: ;
    return (DYVal)DYVal();
}

// [0x4cd054..0x4cd06c]
DYVal hook_or_fn_0x4cd054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c5e4(arg0, arg1, arg2, arg3);
    return (r1 == 2);
}

// [0x4cd06c..0x4cd078]
DYVal hook_or_fn_0x4cd06c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4ccfc8(v8, arg1, arg2, arg3);
}

// [0x4cd078..0x4cd0ac] // Keys: DYInsFriendDailyMode
DYVal hook_or_fn_0x4cd078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4cd0ac(@"DYInsFriendDailyMode", arg1, arg2, arg3);
    r2 = [(id)arg0 bounds];
    r3 = hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x4cd0ac..0x4cd0cc]
DYVal hook_or_fn_0x4cd0ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c5e4(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x4cd0cc..0x4cd12c] // Refs: UIView
DYVal hook_or_fn_0x4cd0cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(publishEntranceView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cd108;
    r2 = [(id)arg0 publishEntranceView];
    goto label_0x4cd10c;

label_0x4cd108: ;
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r3);
    return ((cond != 0) ? 0 : 0);

label_0x4cd10c: ;
    return (DYVal)DYVal();
}

// [0x4cd12c..0x4cd18c] // Refs: UIView
DYVal hook_or_fn_0x4cd12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(friendsRequestButton), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cd168;
    r2 = [(id)arg0 friendsRequestButton];
    goto label_0x4cd16c;

label_0x4cd168: ;
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r3);
    return ((cond != 0) ? 0 : 0);

label_0x4cd16c: ;
    return (DYVal)DYVal();
}

// [0x4cd18c..0x4cd218] // Keys: DYInsFriendAvatarEntryMode, DYInsFriendButtonMode
DYVal hook_or_fn_0x4cd18c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x4cd0cc(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4cd1d0;
    r2 = hook_or_fn_0x4cd0ac(@"DYInsFriendAvatarEntryMode", arg1, arg2, arg3);
    r3 = [(id)r1 bounds];
    r4 = hook_or_fn_0x02d0ac(r1, arg1, arg2, arg3);

label_0x4cd1d0: ;
    r5 = hook_or_fn_0x4cd12c(arg0);
    if (!r5) goto label_0x4cd204;
    r6 = hook_or_fn_0x4cd0ac(@"DYInsFriendButtonMode");
    r7 = [(id)r5 bounds];
    r8 = hook_or_fn_0x02d0ac(r5);
    return arg0;

label_0x4cd204: ;
    return (DYVal)DYVal();
}

// [0x4cd2a8..0x4cd2e8]
DYVal hook_or_fn_0x4cd2a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891140)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4cd328(r1, arg1, arg2, arg3);
    return r2;
}

// [0x4cd2e8..0x4cd328]
DYVal hook_or_fn_0x4cd2e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891150)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4cd328(r1, arg1, arg2, arg3);
    return r2;
}

// [0x4cd328..0x4cd3dc] // Keys: DYInsFriendRemoveRecommendCard | Refs: NSArray
DYVal hook_or_fn_0x4cd328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal w10;
    r1 = DKPrefBool(@"DYInsFriendRemoveRecommendCard", arg1, arg2, arg3);
    if (!r1) goto label_0x4cd3c4;
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4cd3c4;
    r4 = [(id)arg0 count];
    if (!r4) goto label_0x4cd3c4;
    r5 = [(id)arg0 indexesOfObjectsPassingTest:__global_block_0x4cd3dc];
    r6 = [(id)r5 count];
    if (!r6) goto label_0x4cd3bc;
    r7 = [(id)arg0 mutableCopy];
    r8 = [(id)r7 removeObjectsAtIndexes:r5];
    r9 = [(id)r5 count];

label_0x4cd3ac: ;
    if (w10) goto label_0x4cd3ac;
    goto label_0x4cd3cc;
    return arg0;

label_0x4cd3bc: ;
label_0x4cd3c4: ;
label_0x4cd3cc: ;
    return (DYVal)DYVal();
}

// [0x4cd3dc..0x4cd4b8] // GlobalBlock struct @ 0x750388 | Refs: AWEConcernCardModel
DYVal __global_block_invoke_0x4cd3dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (g_data_0x88bd18) goto label_0x4cd414;
    g_data_0x88bd18 = DY_SDK_CALL(objc_getClass, "AWEConcernCardModel");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, DY_SDK_CALL(objc_getClass, "AWEConcernCardModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cd468;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg1, @selector(type), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4cd468;
    r3 = [(id)arg1 type];
    if (r3 != 8) goto label_0x4cd468;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg1, @selector(aweme), arg2, arg3);
    if (!(r4 & 1)) goto label_0x4cd480;
    r5 = [(id)arg1 aweme];
    goto label_0x4cd484;

label_0x4cd468: ;
    return 0;

label_0x4cd480: ;

label_0x4cd484: ;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(friendRecommendCard));
    if (!(r6 & 1)) goto label_0x4cd4ac;
    r7 = [0 friendRecommendCard];
    goto label_0x4cd4b0;

label_0x4cd4ac: ;
    goto label_0x4cd46c;

label_0x4cd414: ;
label_0x4cd46c: ;
label_0x4cd4b0: ;
    return (DYVal)DYVal();
}

// [0x4cd640..0x4cd668]
DYVal hook_or_fn_0x4cd640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891178)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4cdd50(arg0, arg1, arg2, arg3);
}

// [0x4cd668..0x4cd690]
DYVal hook_or_fn_0x4cd668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891180)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4cdd50(arg0, arg1, arg2, arg3);
}

// [0x4cd690..0x4cd6b8]
DYVal hook_or_fn_0x4cd690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891188)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4cdd50(arg0, arg1, arg2, arg3);
}

// [0x4cd6b8..0x4cd6e0]
DYVal hook_or_fn_0x4cd6b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891190)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4cdd50(arg0, arg1, arg2, arg3);
}

// [0x4cd6e0..0x4cd738]
DYVal hook_or_fn_0x4cd6e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg3) goto label_0x4cd71c;
    r1 = hook_or_fn_0x4cdf6c(arg0, arg3, arg2, arg3);
    r2 = (g_data_0x8911a0)(arg0, arg1, r1, arg3);
    return arg3;

label_0x4cd71c: ;
    return (DYVal)DYVal();
}

// [0x4cd738..0x4cd794]
DYVal hook_or_fn_0x4cd738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 entryView];
    if (!r1) goto label_0x4cd77c;
    r2 = hook_or_fn_0x4cdf6c(arg0, r1, arg2, arg3);
    r3 = (g_data_0x8911b0)(arg0, arg1, r2, arg3);
    return r1;

label_0x4cd77c: ;
    return (DYVal)DYVal();
}

// [0x4cd794..0x4cd7c0]
DYVal hook_or_fn_0x4cd794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8911c0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4cd880(arg0, arg1, arg2, arg3);
}

// [0x4cd7c0..0x4cd880]
DYVal hook_or_fn_0x4cd7c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x8911c8)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x4cd880(arg0, arg1, v30, arg3);
    r3 = hook_or_fn_0x4e49b0(arg0, "_tabCollectionView", v30, arg3);
    r4 = [(id)r3 visibleCells];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x4cd864;

label_0x4cd828: ;
    if ((*v8) == (*g_data_0x8911c8)) goto label_0x4cd838;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x4e4978((*v8)[0], @"AWEIMEmoticonTabCollectionViewCell");
    if (!r7) goto label_0x4cd850;
    r8 = hook_or_fn_0x4cdd50((*v8)[0], @"AWEIMEmoticonTabCollectionViewCell");
    if ((0 + 1) < r5) goto label_0x4cd82c;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x4cd828;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4cd87c;
    return r3;

label_0x4cd87c: ;

label_0x4cd82c: ;
label_0x4cd838: ;
label_0x4cd850: ;
label_0x4cd864: ;
    return (DYVal)DYVal();
}

// [0x4cd880..0x4cdd50] // Refs: DKChatGlassStore, NSArray, NSMutableArray
DYVal hook_or_fn_0x4cd880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x168, local_0x1e8, local_0x20, local_0x60, local_0xa0, local_0xe8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v7, v8, w0;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4cdd34;
    r2 = hook_or_fn_0x4cde98(arg0, g_data_0x891160, 0, 0);
    r3 = hook_or_fn_0x4e49b0(arg0, "_horizontalStackView", 0, 0);
    r4 = hook_or_fn_0x4e49b0(arg0, "_tabCollectionView", 0, 0);
    r5 = [NSMutableArray array];
    r6 = [(id)r3 arrangedSubviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0x100) count:16];
    if (!r7) goto label_0x4cd98c;

label_0x4cd93c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4cd94c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x4cd94c: ;
    if (v8[0] == r4) goto label_0x4cd974;
    r9 = [v8[0] isHidden];
    if ((r9 & 1)) goto label_0x4cd974;
    r10 = [v8[0] bounds];
    r11 = DY_SDK_CALL(CGRectIsEmpty, r10);
    if ((r11 & 1)) goto label_0x4cd974;
    r12 = [(id)r5 addObject:v8[0]];
    if ((0 + 1) < r7) goto label_0x4cd940;
    r13 = [(id)r6 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0x100) count:16];
    if (r13) goto label_0x4cd93c;
    r14 = [NSArray arrayWithObjects:&local_0x1e8 count:1];
    r15 = [(id)r14 arrayByAddingObjectsFromArray:r5];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0x100) count:16];
    if (!r16) goto label_0x4cdacc;

label_0x4cda08: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4cda18;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x4cda18: ;
    r18 = [(id)g_data_0x891168 objectForKey:v8[0]];
    if (!r18) goto label_0x4cdab0;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, r18, 0x88bf56, v8[0]);
    r20 = [(id)r19 boolValue];
    r21 = DY_SDK_CALL(objc_getAssociatedObject, r18, 0x88bf57, v8[0]);
    r22 = [(id)r21 boolValue];
    if (!(r20 & 1)) goto label_0x4cda80;
    goto label_0x4cda88;

label_0x4cda80: ;
    r23 = hook_or_fn_0x4cdf24(v8[0]);

label_0x4cda88: ;
    if (w0 == r22) goto label_0x4cdab0;
    if (v8[0] == arg0) goto label_0x4cdaac;
    r24 = [(id)r18 verticalAlignmentCenter:r20];
    goto label_0x4cdab0;

label_0x4cdaac: ;
    r25 = [(id)v0 verticalAlignmentCenter:v2 boxView:v3];
    if ((0 + 1) < r16) goto label_0x4cda0c;
    r26 = [(id)r15 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0x100) count:16];
    if (r26) goto label_0x4cda08;
    r27 = hook_or_fn_0x4e49b0(arg0, "_separator", &local_0xa0, (v29 - 0x100));
    if (!r27) goto label_0x4cdb10;
    r28 = hook_or_fn_0x4cdf24(arg0, "_separator", &local_0xa0, (v29 - 0x100));
    r29 = hook_or_fn_0x02cdb8(r27, "_separator", &local_0xa0, (v29 - 0x100));
    if (!r2) goto label_0x4cdcb8;
    r30 = [DKChatGlassStore storeForOwner:arg0 create:1];
    r31 = [(id)r30 syncing];
    if ((r31 & 1)) goto label_0x4cdcb0;
    r32 = hook_or_fn_0x4e4c7c(r31, "_separator", arg0, 1);
    r33 = hook_or_fn_0x501eb0(r2, "_separator", arg0, 1);
    r34 = [(id)r30 beginWithClear:r32 style:r33];
    r35 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0xe8 count:16];
    if (!r35) goto label_0x4cdca8;

label_0x4cdb84: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4cdb94;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x4cdb94: ;
    r37 = hook_or_fn_0x4e49b0(arg0, "_tabCollectionView");
    r38 = [(id)r37 visibleCells];
    r39 = [(id)r38 firstObject];
    if (!r39) goto label_0x4cdbf0;
    r40 = [(id)r39 bounds];
    r41 = DY_SDK_CALL(CGRectGetHeight, r40, "_tabCollectionView");
    goto label_0x4cdc08;
    r42 = [v8[0] bounds];
    r43 = DY_SDK_CALL(CGRectGetWidth, r42, "_tabCollectionView");
    r44 = [v8[0] bounds];
    r45 = DY_SDK_CALL(CGRectGetHeight, r44, "_tabCollectionView");
    r46 = [v8[0] bounds];
    r47 = DY_SDK_CALL(CGRectGetMidX, r46, "_tabCollectionView");
    r48 = [v8[0] bounds];
    r49 = DY_SDK_CALL(CGRectGetMidY, r48, "_tabCollectionView");
    r50 = [(id)r30 clearBackingOfView:v8[0]];
    r51 = [(id)r30 placeGlassFor:v8[0] in:v8[0] frame:0 shape:1 radius:0 interactive:v7 tint:v8];
    r52 = [(id)r51 setAutoresizingMask:45];
    r53 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r52, "_tabCollectionView", 45, v8[0]);
    r54 = hook_or_fn_0x02cf4c(v8[0], (v29 - 0x100), 45, v8[0]);
    if ((0 + 1) < r35) goto label_0x4cdb88;
    r55 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0xe8 count:16];
    if (r55) goto label_0x4cdb84;
    r56 = [(id)r30 end];
    goto label_0x4cdd2c;

label_0x4cdcb8: ;
    r57 = [(id)v0 removeStoreForOwner:v2];
    r58 = [(id)r5 countByEnumeratingWithState:&local_0x60 objects:&local_0x168 count:16];
    if (!r58) goto label_0x4cdd2c;

label_0x4cdce0: ;
    if ((*v8) == (*v8)) goto label_0x4cdcf0;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r60 = hook_or_fn_0x02cf4c((*v8)[0], (v29 - 0x100));
    if ((0 + 1) < r58) goto label_0x4cdce4;
    r61 = [(id)r5 countByEnumeratingWithState:&local_0x60 objects:&local_0x168 count:16];
    if (r61) goto label_0x4cdce0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4cdd4c;
    return arg0;

label_0x4cdd4c: ;

label_0x4cd940: ;
label_0x4cd974: ;
label_0x4cd98c: ;
label_0x4cda0c: ;
label_0x4cdab0: ;
label_0x4cdacc: ;
label_0x4cdb10: ;
label_0x4cdb88: ;
label_0x4cdbf0: ;
label_0x4cdc08: ;
label_0x4cdca8: ;
label_0x4cdcb0: ;
label_0x4cdce4: ;
label_0x4cdcf0: ;
label_0x4cdd2c: ;
label_0x4cdd34: ;
    return (DYVal)DYVal();
}

// [0x4cdd50..0x4cde98] // Refs: DKChatGlassStore, UIColor
DYVal hook_or_fn_0x4cdd50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0, v2, v7, v8;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4cde8c;
    r2 = hook_or_fn_0x4cde98(arg0, g_data_0x891158, 0, 0);
    if (!r2) goto label_0x4cde44;
    r3 = [DKChatGlassStore storeForOwner:arg0 create:1];
    r4 = [(id)r3 syncing];
    if ((r4 & 1)) goto label_0x4cde84;
    r5 = hook_or_fn_0x501eb0(r2, g_data_0x891158, arg0, 1);
    r6 = [(id)arg0 contentView];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectInset, r7, g_data_0x891158, arg0, 1);
    r9 = [(id)arg0 userSelected];
    r10 = hook_or_fn_0x4e4c7c(r9, g_data_0x891158, arg0, 1);
    r11 = [(id)r3 beginWithClear:r10 style:r5];
    r12 = [(id)r3 clearBackingOfView:r6];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, g_data_0x891158, r6, r5);
    if (!r9) goto label_0x4cde4c;
    r14 = [UIColor colorWithWhite:r6 alpha:r5];
    goto label_0x4cde50;

label_0x4cde44: ;
    r15 = [(id)v0 removeStoreForOwner:v2];
    goto label_0x4cde8c;

label_0x4cde4c: ;
    r16 = [(id)r3 placeGlassFor:arg0 in:r6 frame:0 shape:1 radius:0 interactive:v7 tint:v8];
    if (!r9) goto label_0x4cde7c;
    r17 = [(id)r3 end];

label_0x4cde8c: ;
    return arg0;

label_0x4cde50: ;
label_0x4cde7c: ;
label_0x4cde84: ;
    return (DYVal)DYVal();
}

// [0x4cde98..0x4cdf24]
DYVal hook_or_fn_0x4cde98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x4e4e58(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4a18(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4cdefc;
    r3 = [(id)arg1 addObject:arg0];
    r4 = hook_or_fn_0x4e4c30(r2, arg1, arg0, arg3);
    if (!r4) goto label_0x4cdf04;
    r5 = [(id)arg0 bounds];
    r6 = DY_SDK_CALL(CGRectIsEmpty, r5, arg1, arg0, arg3);
    goto label_0x4cdf08;

label_0x4cdefc: ;
    goto label_0x4cdf0c;

label_0x4cdf04: ;
    return 0;

label_0x4cdf08: ;
label_0x4cdf0c: ;
    return (DYVal)DYVal();
}

// [0x4cdf24..0x4cdf6c]
DYVal hook_or_fn_0x4cdf24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4e4e58(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4a18(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4e4c30(r2, arg1, arg2, arg3);
    return r3;
}

// [0x4cdf6c..0x4ce020] // Refs: NSNumber
DYVal hook_or_fn_0x4cdf6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)g_data_0x891168 setObject:arg0 forKey:arg1];
    if (!(arg2 & 1)) goto label_0x4cdfa8;
    goto label_0x4cdfb4;

label_0x4cdfa8: ;
    r2 = hook_or_fn_0x4cdf24(arg1);

label_0x4cdfb4: ;
    r3 = [NSNumber numberWithBool:arg2];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf56, r3, 1);
    r5 = [NSNumber numberWithBool:r2];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf57, r5, 1);
    return r2;
}

// [0x4ce020..0x4ce124] // Refs: NSThread
DYVal hook_or_fn_0x4ce020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4ce104;
    r2 = [(id)g_data_0x891158 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (!r3) goto label_0x4ce098;

label_0x4ce06c: ;
    if ((*v8) == g_data_0x891000) goto label_0x4ce07c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4cdd50((*v8)[0]);
    if ((0 + 1) < r3) goto label_0x4ce070;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (r6) goto label_0x4ce06c;
    r7 = [(id)g_data_0x891160 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r8) goto label_0x4ce0f0;

label_0x4ce0c4: ;
    if ((*v8) == g_data_0x891000) goto label_0x4ce0d4;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x4cd880((*v8)[0]);
    if ((0 + 1) < r8) goto label_0x4ce0c8;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r11) goto label_0x4ce0c4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4ce120;
    return r7;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4ce120;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4ce124, &local_0x0, &local_0x88);

label_0x4ce120: ;

label_0x4ce070: ;
label_0x4ce07c: ;
label_0x4ce098: ;
label_0x4ce0c8: ;
label_0x4ce0d4: ;
label_0x4ce0f0: ;
label_0x4ce104: ;
    return (DYVal)DYVal();
}

// [0x4ce124..0x4ce128] // GlobalBlock struct @ 0x7503a8
DYVal __global_block_invoke_0x4ce124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4ce020(arg0, arg1, arg2, arg3);
}

// [0x4ce29c..0x4ce368] // Refs: NSMethodSignature
DYVal hook_or_fn_0x4ce29c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x4ce350;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x4ce354;
    if (!r1) goto label_0x4ce354;
    if (!(*arg2)) goto label_0x4ce350;
    r2 = DY_SDK_CALL(method_getTypeEncoding, r1, arg1, arg2, arg3);
    r3 = [NSMethodSignature signatureWithObjCTypes:r2];
    r4 = [(id)r3 numberOfArguments];
    r5 = DY_SDK_CALL(strlen, arg2, arg1, r2, arg3);
    if (r4 != (r5 + 1)) goto label_0x4ce344;
    r6 = [(id)r3 methodReturnType];
    r7 = hook_or_fn_0x4cf0dc(r6, arg1, r2, arg3);
    if (r4 != (r5 + 1)) goto label_0x4ce344;

label_0x4ce31c: ;
    if (!arg2[1]) goto label_0x4ce360;
    r8 = [(id)r3 getArgumentTypeAtIndex:(1 + 1)];
    r9 = hook_or_fn_0x4cf0dc(r8, (1 + 1));
    if (r4 == (r5 + 1)) goto label_0x4ce31c;

label_0x4ce344: ;
    goto label_0x4ce354;

label_0x4ce350: ;

label_0x4ce354: ;
    return 0;

label_0x4ce360: ;
    goto label_0x4ce348;

label_0x4ce348: ;
    return (DYVal)DYVal();
}

// [0x4ce368..0x4ce410]
DYVal hook_or_fn_0x4ce368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x30;
    r1 = hook_or_fn_0x4ce538(0, arg0, &local_0x30, &local_0x0);
    return arg3;
}

// [0x4ce410..0x4ce480]
DYVal hook_or_fn_0x4ce410(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4ce538(1, arg0, &local_0x28, &local_0x0);
    return arg2;
}

// [0x4ce480..0x4ce528]
DYVal hook_or_fn_0x4ce480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x30;
    r1 = hook_or_fn_0x4ce538(2, arg0, &local_0x30, &local_0x0);
    return arg3;
}

// [0x4ce528..0x4ce534]
DYVal hook_or_fn_0x4ce528(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x891238)(0x891000, arg1, arg2, arg3);
}

// [0x4ce534..0x4ce538]
DYVal hook_or_fn_0x4ce534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4ce920(v8, arg1, arg2, arg3);
}

// [0x4ce538..0x4ce6a0] // Keys: DYInsDoubleTapOpenComment | Refs: NSDate, NSThread
DYVal hook_or_fn_0x4ce538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    double d0 = 0.0;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ce5f8;
    r2 = [NSThread isMainThread];
    if (!(r2 & 1)) goto label_0x4ce600;
    *((0x891d38 + (arg0 << 3)) + 0x370) = ((0x891d38 + (arg0 << 3))[0x370] + 1);
    r3 = [(id)arg1 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, arg1, arg2, arg3);
    g_data_0x8911d0 = r4;
    r5 = [NSDate date];
    r6 = [(id)r5 timeIntervalSince1970];
    g_data_0x8911d8 = (d0 + 1);
    r7 = (arg3[0x10])(arg3, arg1, arg2, arg3);
    if (!r7) goto label_0x4ce5f8;
    r8 = [NSDate date];
    r9 = [(id)r8 timeIntervalSince1970];
    g_data_0x8911d8 = ((d0 + 1) + 1);
    goto label_0x4ce688;
    return (arg2[0x10])(arg2, arg1, arg2, arg3);
    goto label_0x4ce68c;

label_0x4ce600: ;
    r10 = hook_or_fn_0x4ce6a0(arg1);
    r11 = hook_or_fn_0x4ce754(r10);
    r12 = [(id)r11 copy];
    r13 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x4ce5f8: ;
label_0x4ce688: ;
label_0x4ce68c: ;
    return (DYVal)DYVal();
}

// [0x4ce6a0..0x4ce754] // Refs: AWEAwemeModel
DYVal hook_or_fn_0x4ce6a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"model", @"awemeModel", @"currentModel"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x4ce734;

label_0x4ce6e4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4ce6f4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"model", @"awemeModel", @"currentModel"]);
    r3 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r4 = hook_or_fn_0x4ce8c4(arg0, r3);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel")) goto label_0x4ce71c;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel"));
    if ((r5 & 1)) goto label_0x4ce738;
    if ((0 + 1) < r1) goto label_0x4ce6e8;
    r6 = [@[@"model", @"awemeModel", @"currentModel"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4ce6e4;

label_0x4ce734: ;
    if ((*stack_chk_guard) != v8) goto label_0x4ce750;
    return 0;

label_0x4ce750: ;

label_0x4ce6e8: ;
label_0x4ce6f4: ;
label_0x4ce71c: ;
label_0x4ce738: ;
    return (DYVal)DYVal();
}

// [0x4ce754..0x4ce79c] // Refs: NSString
DYVal hook_or_fn_0x4ce754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = hook_or_fn_0x4ce8c4(arg0, @selector(itemID), arg2, arg3);
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? r1 : 0);
}

// [0x4ce79c..0x4ce838] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x4ce79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ce818;
    r2 = hook_or_fn_0x4ce6a0(arg0[0x20], arg1, arg2, arg3);
    r3 = hook_or_fn_0x4ce838(arg0[0x28], r2, arg2, arg3);
    if (!r3) goto label_0x4ce828;
    r4 = [arg0[0x30] length];
    if (!r4) goto label_0x4ce804;
    r5 = hook_or_fn_0x4ce754(r2, r2, arg2, arg3);
    r6 = [arg0[0x30] isEqualToString:r5];
    if (!(r6 & 1)) goto label_0x4ce828;

label_0x4ce804: ;
    r7 = hook_or_fn_0x4ce538(arg0[0x20], arg0[0x38]);
    goto label_0x4ce82c;

label_0x4ce818: ;
    return (arg0[0x38][0x10])(arg0[0x38], arg0[0x38][0x10]);
    g_data_0x8911e8 = (g_data_0x8911e8 + 1);

label_0x4ce82c: ;
    return r2;

label_0x4ce828: ;
    return (DYVal)DYVal();
}

// [0x4ce838..0x4ce8c4]
DYVal hook_or_fn_0x4ce838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4ce8b0;
    if (!arg1) goto label_0x4ce8b0;
    if (arg0 == arg1) goto label_0x4ce8a0;
    r1 = hook_or_fn_0x4ce754(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4ce8a8;
    r3 = hook_or_fn_0x4ce754(arg1, arg1, arg2, arg3);
    r4 = [(id)r1 isEqualToString:r3];
    goto label_0x4ce8ac;

label_0x4ce8a0: ;
    goto label_0x4ce8b0;

label_0x4ce8a8: ;
    return 0;

label_0x4ce8ac: ;
label_0x4ce8b0: ;
    return (DYVal)DYVal();
}

// [0x4ce8c4..0x4ce920]
DYVal hook_or_fn_0x4ce8c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x4ce90c;
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ce29c(r1, arg1, "@", arg3);
    if (!r2) goto label_0x4ce90c;
    r3 = objc_msgSend(arg0, arg1, "@");
    goto label_0x4ce910;
    r4 = DY_SDK_CALL(objc_begin_catch, r3, arg1, "@", arg3);
    r5 = DY_SDK_CALL(objc_end_catch, r4, arg1, "@", arg3);

label_0x4ce90c: ;
    return 0;

label_0x4ce910: ;
    return (DYVal)DYVal();
}

// [0x4ce920..0x4cea20]
DYVal hook_or_fn_0x4ce920(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x4ce6a0(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x4ce6a0(arg1, arg1, v30, arg3);
    if (!r2) goto label_0x4ce970;
    r3 = hook_or_fn_0x4ce838(r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x4ce9f0;

label_0x4ce970: ;
    r4 = hook_or_fn_0x4cea20(arg0, @selector(pureMode));
    if (!(r4 & 1)) goto label_0x4ce988;
    goto label_0x4cea08;

label_0x4ce988: ;
    r5 = hook_or_fn_0x4ce8c4(arg0, @selector(panelDelegate));
    r6 = DY_SDK_CALL(object_getClass, r5, @selector(panelDelegate));
    r7 = hook_or_fn_0x4ce29c(r6, @selector(performCommentAction), "v");
    if (!(r7 & 1)) goto label_0x4ce9fc;
    r8 = hook_or_fn_0x4ceaa8(arg0, r1, &local_0x8);
    goto label_0x4cea04;
    g_data_0x8911e8 = (g_data_0x8911e8 + 1);
    goto label_0x4cea08;

label_0x4ce9fc: ;
    g_data_0x8911e0 = (g_data_0x8911e0 + 1);
    return 0;

label_0x4ce9f0: ;
label_0x4cea04: ;
label_0x4cea08: ;
    return (DYVal)DYVal();
}

// [0x4cea20..0x4ceaa0]
DYVal hook_or_fn_0x4cea20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x4cea44;
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, arg2, arg3);
    goto label_0x4cea48;

label_0x4cea44: ;
    r2 = hook_or_fn_0x4ce29c(0, arg1, "B");
    if ((r2 & 1)) goto label_0x4cea6c;
    r3 = hook_or_fn_0x4ce29c(0, arg1, "c");
    if (!r3) goto label_0x4cea88;
    r4 = objc_msgSend(arg0, arg1, "c");
    goto label_0x4cea8c;
    if (arg1 != 1) goto label_0x4cea9c;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, arg1, "c");
    r6 = DY_SDK_CALL(objc_end_catch, r5, arg1, "c");

label_0x4cea88: ;
    return 0;

label_0x4cea9c: ;
    r7 = __Unwind_Resume();

label_0x4cea48: ;
label_0x4cea6c: ;
label_0x4cea8c: ;
    return (DYVal)DYVal();
}

// [0x4ceaa0..0x4ceaa8]
DYVal hook_or_fn_0x4ceaa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] performCommentAction];
}

// [0x4ceaa8..0x4cf05c] // Keys: DYInsDoubleTapOpenComment | Refs: AWECommentContainerViewController, AWEPlayInteractionViewController, NSObject, NSThread
DYVal hook_or_fn_0x4ceaa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x38, local_0x8;
    DYVal v3, v30, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x4ceb0c;
    r2 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, v30);
    if (!r2) goto label_0x4ceb0c;
    if (!arg0) goto label_0x4ceb38;
    if (!arg1) goto label_0x4ceb38;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf58, arg2, v30);
    if (!r3) goto label_0x4ceb44;
    g_data_0x8911f0 = (g_data_0x8911f0 + 1);
    goto label_0x4ced08;

label_0x4ceb0c: ;
    return 0;

label_0x4ceb38: ;
    g_data_0x8911e0 = (g_data_0x8911e0 + 1);
    goto label_0x4ceb10;
    r4 = hook_or_fn_0x4cea20(arg0, @selector(isCommentVCShowing));
    if ((r4 & 1)) goto label_0x4cebb8;
    r5 = hook_or_fn_0x4cea20(arg0, @selector(isCommentListShowing));
    if ((r5 & 1)) goto label_0x4cebb8;
    r6 = hook_or_fn_0x4ce8c4(arg0, @selector(pageContext));
    r7 = hook_or_fn_0x4cea20(r6, @selector(commentPanelIsShowing));
    if ((r7 & 1)) goto label_0x4cebb4;
    r8 = hook_or_fn_0x4cea20(r6, @selector(isClickingBottomComment));
    if (!(r8 & 1)) goto label_0x4cef30;
    r9 = UIDevice.currentDevice;
    r10 = [(id)r9 userInterfaceIdiom];
    if (r10 != 1) goto label_0x4cec84;
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"));
    if (!(r11 & 1)) goto label_0x4cec88;
    r12 = hook_or_fn_0x4ce8c4(arg0, @selector(commentVC));
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, DY_SDK_CALL(NSClassFromString, @"AWECommentContainerViewController"));
    if (!(r13 & 1)) goto label_0x4cec90;
    r14 = DY_SDK_CALL(object_getClass, r12, DY_SDK_CALL(NSClassFromString, @"AWECommentContainerViewController"));
    r15 = hook_or_fn_0x4ce29c(r14, @selector(dismiss), "v");
    if (!r15) goto label_0x4cec90;
    r16 = [(id)r12 viewIfLoaded];
    r17 = [(id)r16 window];
    if (!r17) goto label_0x4cec74;
    r18 = [(id)r16 isHidden];
    if (!(r18 & 1)) goto label_0x4cefac;

label_0x4cec78: ;
    goto label_0x4cec94;

label_0x4cec88: ;
    goto label_0x4cec98;

label_0x4cec90: ;
    if (!0) goto label_0x4ceb04;
    r19 = [(id)arg0 viewIfLoaded];
    r20 = [(id)r19 window];
    if (!r20) goto label_0x4cecec;
    r21 = [(id)r20 windowLevel];
    if (d0 == (*UIWindowLevelNormal)) goto label_0x4ced10;
    g_data_0x8911f8 = (g_data_0x8911f8 + 1);

label_0x4ced08: ;
    goto label_0x4ceb10;

label_0x4ced10: ;
    r22 = [(id)r20 windowScene];
    if (!r22) goto label_0x4ced54;
    r23 = [(id)r20 windowScene];
    r24 = [(id)r23 activationState];
    if (r24) goto label_0x4cecec;
    r25 = [1 bounds];
    r26 = [1 convertRect:r20 toView:v3];
    r27 = [(id)r20 bounds];
    r28 = DY_SDK_CALL(CGRectIntersection, r27, r20);
    r29 = DY_SDK_CALL(CGRectIsEmpty, r28, r20);
    if ((r29 & 1)) goto label_0x4cecec;
    if (!1) goto label_0x4cedc0;
    r30 = [1 isHidden];
    if ((r30 & 1)) goto label_0x4cf024;
    r31 = [1 alpha];
    if (d0 ls 0.01) goto label_0x4cf024;
    r32 = [1 superview];
    if (r32) goto label_0x4ced90;
    if (!arg0) goto label_0x4ceeb0;
    r33 = [(id)arg0 isBeingDismissed];
    if ((r33 & 1)) goto label_0x4cf024;
    r34 = [(id)arg0 isMovingFromParentViewController];
    if ((r34 & 1)) goto label_0x4cf024;
    r35 = [(id)arg0 presentedViewController];
    if (r35) goto label_0x4cf01c;
    r36 = [(id)arg0 transitionCoordinator];
    if (r36) goto label_0x4cf024;
    r37 = [(id)arg0 parentViewController];
    r38 = [UINavigationController class];
    r39 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r38, r20);
    if (!(r39 & 1)) goto label_0x4cee58;
    r40 = [(id)r37 visibleViewController];
    if (r40 != arg0) goto label_0x4cf020;

label_0x4cee58: ;
    r41 = [UITabBarController class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r41);
    if (!(r42 & 1)) goto label_0x4cee90;
    r43 = [(id)r37 selectedViewController];
    if (r43 != arg0) goto label_0x4cf020;
    r44 = [(id)arg0 parentViewController];
    if (r44) goto label_0x4cedcc;
    r45 = [NSObject new];
    r46 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf58, r45, 1);
    *&local_0x38 = /* weak */ arg0;
    r47 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, r45, 1);
    g_data_0x891200 = (g_data_0x891200 + 1);
    return (0[0x10])(0, &local_0x8, r45, 1);
    goto label_0x4ced08;

label_0x4cef30: ;
    r48 = hook_or_fn_0x4ce8c4(arg0, @selector(commentVC));
    r49 = [UIViewController class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r49);
    if (!(r50 & 1)) goto label_0x4cefa0;
    r51 = [(id)r48 viewIfLoaded];
    r52 = [(id)r51 window];
    if (!r52) goto label_0x4cef88;
    r53 = [(id)r51 isHidden];
    if (!(r53 & 1)) goto label_0x4ceff0;
    goto label_0x4cecac;
    goto label_0x4cecac;
    r54 = [(id)r48 alpha];
    if (d8 ls 0.01) goto label_0x4cec78;
    goto label_0x4cec7c;
    r55 = [&local_0x38 alpha];
    if (d8 > 0.01) goto label_0x4cebbc;
    goto label_0x4cecb4;

label_0x4cf01c: ;
    goto label_0x4cecec;
    if (w1 != 1) goto label_0x4cf050;
    r56 = DY_SDK_CALL(objc_begin_catch, &local_0x38);
    g_data_0x891208 = (g_data_0x891208 + 1);
    r57 = DY_SDK_CALL(objc_end_catch, r56);
    goto label_0x4cef1c;
    r58 = __Unwind_Resume(&local_0x38);

label_0x4ceb04: ;
label_0x4ceb10: ;
label_0x4ceb44: ;
label_0x4cebb4: ;
label_0x4cebb8: ;
label_0x4cebbc: ;
label_0x4cec74: ;
label_0x4cec7c: ;
label_0x4cec84: ;
label_0x4cec94: ;
label_0x4cec98: ;
label_0x4cecac: ;
label_0x4cecb4: ;
label_0x4cecec: ;
label_0x4ced54: ;
label_0x4ced90: ;
label_0x4cedc0: ;
label_0x4cedcc: ;
label_0x4cee90: ;
label_0x4ceeb0: ;
label_0x4cef1c: ;
label_0x4cef88: ;
label_0x4cefa0: ;
label_0x4cefac: ;
label_0x4ceff0: ;
label_0x4cf020: ;
label_0x4cf024: ;
label_0x4cf050: ;
    return (DYVal)DYVal();
}

// [0x4cf05c..0x4cf0b4]
DYVal hook_or_fn_0x4cf05c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x28)) goto label_0x4cf0a8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bf58, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x4cf0a8;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x28), 0x88bf58, 0, 1);

label_0x4cf0a8: ;
    return *(arg0 + 0x28);
}

// [0x4cf0b4..0x4cf0c0]
DYVal hook_or_fn_0x4cf0b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x891228)(0x891000, arg1, arg0[0x20], g_data_0x891228);
}

// [0x4cf0c0..0x4cf0cc]
DYVal hook_or_fn_0x4cf0c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4ce920(arg0[0x20], 0, arg2, arg3);
}

// [0x4cf0cc..0x4cf0d8]
DYVal hook_or_fn_0x4cf0cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x891218)(0x891000, arg1, arg2, arg3);
}

// [0x4cf0d8..0x4cf0dc]
DYVal hook_or_fn_0x4cf0d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4ce920(v8, arg1, arg2, arg3);
}

// [0x4cf0dc..0x4cf120]
DYVal hook_or_fn_0x4cf0dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;

label_0x4cf0f0: ;
    if (!(*arg0)) goto label_0x4cf110;
    r1 = DY_SDK_CALL(memchr, "rnNoORV", (*arg0), 8);
    if (r1) goto label_0x4cf0f0;
    goto label_0x4cf114;

label_0x4cf110: ;

label_0x4cf114: ;
    return v0;
}

// [0x4cf120..0x4cf13c] // GlobalBlock struct @ 0x7503f8 | Keys: DYInsDoubleTapOpenComment
DYVal __global_block_invoke_0x4cf120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsDoubleTapOpenComment", @"双击打开评论区", @"双击作品打开评论区，替代原双击操作", arg3);
}

// [0x4cf13c..0x4cf190] // Keys: DYInsDoubleTapOpenComment | Refs: NSDate
DYVal hook_or_fn_0x4cf13c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if (!r1) goto label_0x4cf180;
    r2 = [NSDate date];
    r3 = [(id)r2 timeIntervalSince1970];
    goto label_0x4cf184;

label_0x4cf180: ;

label_0x4cf184: ;
    return 0;
}

// [0x4cf1e4..0x4cf260] // Refs: NSNumber
DYVal hook_or_fn_0x4cf1e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4cf260(arg0, arg1, arg2, arg3);
    r2 = [NSNumber numberWithBool:arg2];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf59, r2, 1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf5a, ((r1 != 0) ? kCFBooleanTrue : 0), 1);
    return (g_data_0x891248)(arg0, arg1, ((r1 != 0) ? kCFBooleanTrue : 0), g_data_0x891248);
}

// [0x4cf260..0x4cf51c] // Refs: NSMutableSet
DYVal hook_or_fn_0x4cf260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x40, local_0x68;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4fd0c8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x4cf3e8;
    r2 = hook_or_fn_0x4fb824(arg0, v30, arg2, arg3);
    if (r2 != 2) goto label_0x4cf2b8;

label_0x4cf2b0: ;
    goto label_0x4cf46c;

label_0x4cf2b8: ;
    r3 = hook_or_fn_0x4fdabc(arg0);
    if ((r3 & 1)) goto label_0x4cf3e8;
    r4 = hook_or_fn_0x4fd3c4(arg0);
    if ((r4 & 1)) goto label_0x4cf3e8;
    r5 = hook_or_fn_0x4fd4dc(arg0);
    if (r5) goto label_0x4cf3e8;
    r6 = hook_or_fn_0x4fdaf4(r1);
    if (!r6) goto label_0x4cf3e8;
    r7 = [NSMutableSet set];
    r8 = hook_or_fn_0x4fdb00(r1, &local_0x40);
    r9 = [(id)r7 count];
    if (!r9) goto label_0x4cf3d8;
    r10 = [(id)arg0 subviews];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (!r11) goto label_0x4cf3a8;

label_0x4cf374: ;
    if ((*v8) == g_data_0x4fb8f0) goto label_0x4cf384;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x4fb930((*v8)[0], r7);
    if ((r13 & 1)) goto label_0x4cf3b0;
    if ((0 + 1) < r11) goto label_0x4cf378;
    r14 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (r14) goto label_0x4cf374;

label_0x4cf3a8: ;
    goto label_0x4cf3b4;

label_0x4cf3b0: ;
    if ((0 & 1)) goto label_0x4cf2b0;
    goto label_0x4cf3f0;
    r15 = hook_or_fn_0x4509b4(arg0);
    if (!arg0) goto label_0x4cf468;
    if (!r15) goto label_0x4cf468;
    r16 = hook_or_fn_0x02c6b4(arg0);
    if (!r16) goto label_0x4cf464;
    r17 = hook_or_fn_0x3d0128(arg0, @"AWEPlayInteractionUserProfileContainerView", 0);
    if (r17) goto label_0x4cf45c;
    r18 = hook_or_fn_0x3d0128(arg0, @"AWEMusicCoverButton", 0);
    if (!r18) goto label_0x4cf494;

label_0x4cf45c: ;
    goto label_0x4cf468;

label_0x4cf464: ;
    if ((*stack_chk_guard) != v8) goto label_0x4cf518;
    return 0;

label_0x4cf494: ;
    r19 = hook_or_fn_0x3d0128(arg0, @"AWEFeedVideoButton", 0);
    if (!r19) goto label_0x4cf500;
    r20 = hook_or_fn_0x3db588(r19, 0, 0);
    if (r20 hi 3) goto label_0x4cf500;
    return ((0x4cf4dc + (0x5c240a[r20] << 2)))(r20, 0, 0);
    r21 = hook_or_fn_0x45ef98(r20, 0, 0);
    if ((r21 & 1)) goto label_0x4cf4f0;
    goto label_0x4cf500;
    r22 = hook_or_fn_0x45f038(r21, 0, 0);
    if (!(r22 & 1)) goto label_0x4cf500;

label_0x4cf4f0: ;
    goto label_0x4cf504;
    r23 = hook_or_fn_0x45f010();
    if ((r23 & 1)) goto label_0x4cf4f0;

label_0x4cf500: ;
    goto label_0x4cf468;
    r24 = hook_or_fn_0x45efc0(r19);
    if ((r24 & 1)) goto label_0x4cf4f0;
    goto label_0x4cf500;

label_0x4cf518: ;

label_0x4cf378: ;
label_0x4cf384: ;
label_0x4cf3b4: ;
label_0x4cf3d8: ;
label_0x4cf3e8: ;
label_0x4cf3f0: ;
label_0x4cf468: ;
label_0x4cf46c: ;
label_0x4cf504: ;
    return (DYVal)DYVal();
}

// [0x4cf51c..0x4cf570]
DYVal hook_or_fn_0x4cf51c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf59, arg2, arg3);
    if (!r1) goto label_0x4cf558;
    r2 = [(id)r1 boolValue];
    goto label_0x4cf55c;
    r3 = [(id)arg0 isHidden];
    return r3;

label_0x4cf558: ;
label_0x4cf55c: ;
    return (DYVal)DYVal();
}

// [0x4cf570..0x4cf5f4]
DYVal hook_or_fn_0x4cf570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8, w8;
    if (!arg0) goto label_0x4cf5e8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf5a, arg2, arg3);
    r2 = hook_or_fn_0x4cf260(arg0, 0x88bf5a, arg2, arg3);
    if (r1) goto label_0x4cf5b8;
    if (!r2) goto label_0x4cf5e8;

label_0x4cf5b8: ;
    r3 = hook_or_fn_0x4cf51c(arg0);
    if ((v8 & 1)) goto label_0x4cf5e4;
    r4 = [(id)arg0 isHidden];
    if (w8 == r4) goto label_0x4cf5e8;
    r5 = [(id)arg0 setHidden:r3];

label_0x4cf5e8: ;
    return arg0;

label_0x4cf5e4: ;
    return (DYVal)DYVal();
}

// [0x4cf678..0x4cf6d8] // Refs: NSHashTable
DYVal hook_or_fn_0x4cf678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x891260)(arg0, arg1, arg2, arg3);
    if (g_data_0x891250) goto label_0x4cf6c4;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x891250 = r1;
    r2 = [(id)g_data_0x891250 addObject:arg0];
    return hook_or_fn_0x4cf6d8(arg0, arg1, arg0, arg3);

label_0x4cf6c4: ;
    return (DYVal)DYVal();
}

// [0x4cf6d8..0x4cf76c] // Keys: DYInsFollowButtonDisplayMode
DYVal hook_or_fn_0x4cf6d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x02c5e4(@"DYInsFollowButtonDisplayMode", arg1, arg2, arg3);
    r2 = hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);
    if (r1 != 2) goto label_0x4cf724;
    r3 = [(id)arg0 isHidden];
    if ((r3 & 1)) goto label_0x4cf760;
    goto label_0x4cf748;

label_0x4cf724: ;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd20);
    if (!r4) goto label_0x4cf760;

label_0x4cf748: ;
    r5 = [(id)arg0 setHidden:(r1 == 2)];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd20, 0, 1);

label_0x4cf760: ;
    return arg0;
}

// [0x4cf76c..0x4cf7d0] // GlobalBlock struct @ 0x750478 | Keys: DYInsFollowButtonDisplayMode
DYVal __global_block_invoke_0x4cf76c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsFollowButtonDisplayMode", @"关注按钮", @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4cf7d0, @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x4cf7d0, @[@"显示", @"隐藏", @"移除"], arg3);
    return r1;
}

// [0x4cf7d0..0x4cf84c] // GlobalBlock struct @ 0x750498
DYVal __global_block_invoke_0x4cf7d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x891250 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4cf834;

label_0x4cf808: ;
    if ((*v8) == g_data_0x891000) goto label_0x4cf818;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x4cf6d8((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x4cf80c;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x4cf808;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4cf848;
    return r1;

label_0x4cf848: ;

label_0x4cf80c: ;
label_0x4cf818: ;
label_0x4cf834: ;
    return (DYVal)DYVal();
}

// [0x4cf84c..0x4cf8e8]
DYVal hook_or_fn_0x4cf84c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (g_data_0x891278 != -1) goto label_0x4cf8b4;

label_0x4cf86c: ;
    if (!g_data_0x891270) goto label_0x4cf8d4;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, g_data_0x891270);
    if (!(r1 & 1)) goto label_0x4cf8d4;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"element", g_data_0x891270);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2);
    if (!(r3 & 1)) goto label_0x4cf8d4;
    r4 = [(id)arg0 valueForKey:@"element"];
    goto label_0x4cf8d8;

label_0x4cf8b4: ;
    r5 = DY_SDK_CALL(dispatch_once, 0x891278, __global_block_0x4cf8e8);
    goto label_0x4cf86c;
    r6 = DY_SDK_CALL(objc_begin_catch, r5, __global_block_0x4cf8e8);
    r7 = DY_SDK_CALL(objc_end_catch, r6, __global_block_0x4cf8e8);

label_0x4cf8d4: ;
    return 0;

label_0x4cf8d8: ;
    return (DYVal)DYVal();
}

// [0x4cf8e8..0x4cf90c] // GlobalBlock struct @ 0x7504b8 | Refs: AWEBaseElementView
DYVal __global_block_invoke_0x4cf8e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x891270 = DY_SDK_CALL(NSClassFromString, @"AWEBaseElementView");
    return DY_SDK_CALL(NSClassFromString, @"AWEBaseElementView");
}

// [0x4cf90c..0x4d01f4] // Keys: DYInsDescriptionAlpha, DYInsDescriptionScale, DYInsNicknameAlpha, DYInsNicknameScale | Refs: NSHashTable
DYVal hook_or_fn_0x4cf90c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92;
    DYVal local_0x120, local_0x160, local_0x1a8, local_0x1b0, local_0x1b8, local_0x1c0, local_0x20, local_0x200, local_0x280, local_0x300, local_0x380, local_0x400;
    DYVal local_0x480, local_0x500, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x44d0c8(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x4cff24;
    r2 = hook_or_fn_0x4d01f4(arg0, v30, arg2, arg3);
    if (!r2) goto label_0x4cff24;
    if (g_data_0x891268) goto label_0x4cf970;
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x891268 = r3;
    r4 = [(id)g_data_0x891268 addObject:arg0];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf5b, arg0, arg3);
    r6 = hook_or_fn_0x02c624(@"DYInsNicknameAlpha", 0x88bf5b, arg0, arg3);
    if ((d0 + -1) > 0.005) goto label_0x4cfa14;
    r7 = hook_or_fn_0x02c624(@"DYInsDescriptionAlpha", 0x88bf5b, arg0, arg3);
    if (((d0 + -1) + -1) > 0.005) goto label_0x4cfa14;
    r8 = hook_or_fn_0x0283d4(@"DYInsNicknameScale", 0x88bf5b, arg0, arg3);
    if ((((d0 + -1) + -1) + -100) > 0.5) goto label_0x4cfa14;
    r9 = hook_or_fn_0x0283d4(@"DYInsDescriptionScale", 0x88bf5b, arg0, arg3);
    if (((((d0 + -1) + -1) + -100) + -100) > 0.5) goto label_0x4cfa14;
    r10 = hook_or_fn_0x4d02a8(arg0, 0x88bf5b, arg0, arg3);
    if (((((d0 + -1) + -1) + -100) + -100) <= 0.5) goto label_0x4cff3c;
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf5b, kCFBooleanTrue, 1);
    r12 = [(id)arg0 bounds];
    r13 = [(id)arg0 bounds];
    r14 = [(id)arg0 setClipsToBounds:0];
    r15 = [(id)arg0 arrangedSubviews];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0xa0 objects:&local_0x300 count:16];
    if (!r16) goto label_0x4cfb3c;

label_0x4cfa9c: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x4cfaac;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x4cfaac: ;
    r18 = hook_or_fn_0x4d0764(v8[0]);
    r19 = hook_or_fn_0x4d0880(v8[0], r18);
    r20 = hook_or_fn_0x4d08fc(v8[0], r18);
    if (!r20) goto label_0x4cfaf8;
    r21 = hook_or_fn_0x45073c(r20, 0, 0, 0);
    goto label_0x4cfafc;

label_0x4cfaf8: ;

label_0x4cfafc: ;
    r22 = hook_or_fn_0x02d0ac(v8[0]);
    if ((0 + 1) < r16) goto label_0x4cfaa0;
    r23 = [(id)r15 countByEnumeratingWithState:&local_0xa0 objects:&local_0x300 count:16];
    if (r23) goto label_0x4cfa9c;
    r24 = [(id)arg0 arrangedSubviews];
    r25 = [(id)r24 sortedArrayUsingComparator:__global_block_0x4d0ed8];
    r26 = hook_or_fn_0x4509b4(r25, __global_block_0x4d0ed8, &local_0x300);
    if (!(r26 & 1)) goto label_0x4cfb80;
    goto label_0x4cfb88;

label_0x4cfb80: ;
    r27 = hook_or_fn_0x44d0c8();
    r28 = [(id)r25 reverseObjectEnumerator];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x60 objects:&local_0x280 count:16];
    if (!r29) goto label_0x4cfcb0;

label_0x4cfbc0: ;
    if ((*v8) == (*v8)) goto label_0x4cfbd0;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x4cfbd0: ;
    r31 = [v8[0] isHidden];
    if ((r31 & 1)) goto label_0x4cfc04;
    r32 = hook_or_fn_0x4d0764(v8[0]);
    r33 = hook_or_fn_0x4d0a5c(v8[0], r32);
    if ((r33 & 1)) goto label_0x4cfc28;
    r34 = hook_or_fn_0x4d0b7c(v8[0], r32);
    if (r34) goto label_0x4cfc28;
    if ((0 + 1) < r29) goto label_0x4cfbc4;
    r35 = [(id)r28 countByEnumeratingWithState:&local_0x60 objects:&local_0x280 count:16];
    if (r35) goto label_0x4cfbc0;
    goto label_0x4cfcb0;

label_0x4cfc28: ;
    r36 = hook_or_fn_0x4d0c08(0x5c1000);
    r37 = hook_or_fn_0x4d08fc(v8[0], 0x5c1000);
    if (!r37) goto label_0x4cfc74;
    r38 = hook_or_fn_0x45073c(r37, 0, 0, &local_0x500);

label_0x4cfc74: ;
    r39 = [v8[0] bounds];
    r40 = DY_SDK_CALL(CGRectGetMaxY, r39);
    r41 = hook_or_fn_0x4d0c4c(v8[0]);
    r42 = [(id)r25 reverseObjectEnumerator];
    r43 = [(id)r42 countByEnumeratingWithState:&local_0x20 objects:&local_0x200 count:16];
    if (!r43) goto label_0x4cfea0;

label_0x4cfcf0: ;
    if ((*v8) == (*v8)) goto label_0x4cfd00;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r42);
    r45 = [(*v8)[0] isHidden];
    if (!r45) goto label_0x4cfd18;
    if (!(*v8)[0]) goto label_0x4cfdb4;
    r46 = [(*v8)[0] transform];
    goto label_0x4cfdb8;
    r47 = [(*v8)[0] bounds];
    r48 = hook_or_fn_0x4d0764((*v8)[0]);
    r49 = hook_or_fn_0x4d0a5c((*v8)[0], r48);
    if (!(&local_0x500 & 1)) goto label_0x4cfd94;

label_0x4cfd3c: ;
    r50 = hook_or_fn_0x4d0c08(r48);
    r51 = hook_or_fn_0x4d08fc((*v8)[0], r48);
    if (!r51) goto label_0x4cfdcc;
    r52 = hook_or_fn_0x45073c(r51, &local_0x400, &local_0x1c0, &local_0x160);
    goto label_0x4cfdd8;

label_0x4cfd94: ;
    r53 = hook_or_fn_0x4d0b7c((*v8)[0]);
    if ((r53 & 1)) goto label_0x4cfd3c;
    if (d8 <= 1) goto label_0x4cfd3c;
    if (!(*v8)[0]) goto label_0x4cfe6c;
    r54 = [(*v8)[0] transform];
    goto label_0x4cfe70;
    r55 = hook_or_fn_0x02cd28(&local_0x500, CGAffineTransformIdentity);
    if ((r55 & 1)) goto label_0x4cfe84;
    r56 = [(*v8)[0] setTransform:&local_0x500];
    goto label_0x4cfe84;

label_0x4cfdcc: ;

label_0x4cfdd8: ;
    if (!(*v8)[0]) goto label_0x4cfdf8;
    r57 = [(*v8)[0] transform];
    goto label_0x4cfdfc;

label_0x4cfdfc: ;
    r58 = hook_or_fn_0x02cd28(&local_0x500, &local_0x480);
    if ((r58 & 1)) goto label_0x4cfe60;
    r59 = [(*v8)[0] setTransform:&local_0x500];

label_0x4cfe60: ;
    goto label_0x4cfe84;
    r60 = hook_or_fn_0x02cd28(&local_0x500, CGAffineTransformIdentity);
    if ((r60 & 1)) goto label_0x4cfe80;
    r61 = [(*v8)[0] setTransform:&local_0x500];

label_0x4cfe80: ;
    if ((0 + 1) < r43) goto label_0x4cfcf4;
    r62 = [(id)r42 countByEnumeratingWithState:&local_0x20 objects:&local_0x200 count:16];
    if (r62) goto label_0x4cfcf0;
    r63 = hook_or_fn_0x4d02a8(arg0, &local_0x20, &local_0x200);
    if (d1 <= 0.5) goto label_0x4cfec4;
    goto label_0x4cfed0;

label_0x4cfec4: ;
    r64 = DY_SDK_CALL(CGAffineTransformMakeTranslation);

label_0x4cfed0: ;
    if (!arg0) goto label_0x4cfee4;
    r65 = [(id)arg0 transform];
    goto label_0x4cfeec;

label_0x4cfee4: ;

label_0x4cfeec: ;
    r66 = hook_or_fn_0x02cd28(&local_0x480, &local_0x500);
    if ((r66 & 1)) goto label_0x4cff1c;
    r67 = [(id)arg0 setTransform:&local_0x480];
    if ((*stack_chk_guard) != v8) goto label_0x4d01f0;
    return arg0;
    r68 = [@[@"nickname", @"caption", @"notice"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x500 count:16];
    if (!r68) goto label_0x4cfff8;

label_0x4cff74: ;

label_0x4cff78: ;
    if ((*v8) == (*v8)) goto label_0x4cff88;
    r69 = DY_SDK_CALL(objc_enumerationMutation, @[@"nickname", @"caption", @"notice"]);

label_0x4cff88: ;
    r70 = hook_or_fn_0x45073c(v8[0], &local_0x1b8, &local_0x1b0, &local_0x1a8);
    if (d0 > d9) goto label_0x4cfa14;
    if (d0 > d9) goto label_0x4cfa14;
    if ((d0 + d10) > d8) goto label_0x4cfa14;
    if (((d0 + d10) + d10) > d8) goto label_0x4cfa14;
    if ((0 + 1) < r68) goto label_0x4cff78;
    r71 = [@[@"nickname", @"caption", @"notice"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x500 count:16];
    if (r71) goto label_0x4cff74;
    r72 = [(id)arg0 arrangedSubviews];
    r73 = [(id)r72 countByEnumeratingWithState:&local_0x160 objects:&local_0x480 count:16];
    if (!r73) goto label_0x4d00f0;

label_0x4d0038: ;

label_0x4d003c: ;
    if ((*v8) == (*v8)) goto label_0x4d0050;
    r74 = DY_SDK_CALL(objc_enumerationMutation, r72);

label_0x4d0050: ;
    r75 = [v8[0] subviews];
    r76 = [(id)r75 countByEnumeratingWithState:&local_0x120 objects:&local_0x400 count:16];
    if (!r76) goto label_0x4d00c8;

label_0x4d0084: ;

label_0x4d0088: ;
    if ((*v8) == (*v8)) goto label_0x4d0098;
    r77 = DY_SDK_CALL(objc_enumerationMutation, r75);

label_0x4d0098: ;
    r78 = hook_or_fn_0x02d268(v8[0]);
    if (d0 > d8) goto label_0x4d01b0;
    if ((0 + 1) < r76) goto label_0x4d0088;
    r79 = [(id)r75 countByEnumeratingWithState:&local_0x120 objects:&local_0x400 count:16];
    if (r79) goto label_0x4d0084;
    if ((0 + 1) < r73) goto label_0x4d003c;
    r80 = [(id)r72 countByEnumeratingWithState:&local_0x160 objects:&local_0x480 count:16];
    if (r80) goto label_0x4d0038;
    if (!&local_0x480) goto label_0x4cff24;
    r81 = [(id)arg0 arrangedSubviews];
    r82 = [(id)r81 countByEnumeratingWithState:&local_0xe0 objects:&local_0x380 count:16];
    if (!r82) goto label_0x4d019c;

label_0x4d0134: ;
    if ((*v8) == (*v8)) goto label_0x4d0144;
    r83 = DY_SDK_CALL(objc_enumerationMutation, r81);

label_0x4d0144: ;
    r84 = hook_or_fn_0x02d0ac(v8[0]);
    if (!v8[0]) goto label_0x4d0168;
    r85 = [v8[0] transform];
    goto label_0x4d016c;
    r86 = hook_or_fn_0x02cd28(&local_0x500, CGAffineTransformIdentity);
    if ((r86 & 1)) goto label_0x4d0180;
    r87 = [v8[0] setTransform:&local_0x500];
    if ((0 + 1) < r82) goto label_0x4d0138;
    r88 = [(id)r81 countByEnumeratingWithState:&local_0xe0 objects:&local_0x380 count:16];
    if (r88) goto label_0x4d0134;
    if (!arg0) goto label_0x4d01c0;
    r89 = [(id)arg0 transform];
    goto label_0x4d01c4;
    goto label_0x4cfa14;
    r90 = hook_or_fn_0x02cd28(&local_0x500, CGAffineTransformIdentity, &local_0xe0, &local_0x380);
    if ((r90 & 1)) goto label_0x4d01dc;
    r91 = [(*v8) setTransform:&local_0x500];

label_0x4d01dc: ;
    r92 = DY_SDK_CALL(objc_setAssociatedObject, (*v8), 0x88bf5b, 0, 1);
    goto label_0x4cff24;

label_0x4d01f0: ;

label_0x4cf970: ;
label_0x4cfa14: ;
label_0x4cfaa0: ;
label_0x4cfb3c: ;
label_0x4cfb88: ;
label_0x4cfbc4: ;
label_0x4cfc04: ;
label_0x4cfcb0: ;
label_0x4cfcf4: ;
label_0x4cfd00: ;
label_0x4cfd18: ;
label_0x4cfdb4: ;
label_0x4cfdb8: ;
label_0x4cfdf8: ;
label_0x4cfe6c: ;
label_0x4cfe70: ;
label_0x4cfe84: ;
label_0x4cfea0: ;
label_0x4cff1c: ;
label_0x4cff24: ;
label_0x4cff3c: ;
label_0x4cfff8: ;
label_0x4d00c8: ;
label_0x4d00f0: ;
label_0x4d0138: ;
label_0x4d0168: ;
label_0x4d016c: ;
label_0x4d0180: ;
label_0x4d019c: ;
label_0x4d01b0: ;
label_0x4d01c0: ;
label_0x4d01c4: ;
    return (DYVal)DYVal();
}

// [0x4d01f4..0x4d02a8]
DYVal hook_or_fn_0x4d01f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4d027c;
    r1 = hook_or_fn_0x02c6b4(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x4d027c;
    r2 = [(id)arg0 arrangedSubviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4d0288;

label_0x4d0248: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4d0258;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4d0764((*v8)[0]);
    if (r5) goto label_0x4d0284;
    if ((0 + 1) < r3) goto label_0x4d024c;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4d0248;
    goto label_0x4d0288;

label_0x4d027c: ;
    goto label_0x4d028c;

label_0x4d0284: ;
    if ((*stack_chk_guard) != v8) goto label_0x4d02a4;
    return 1;

label_0x4d02a4: ;

label_0x4d024c: ;
label_0x4d0258: ;
label_0x4d0288: ;
label_0x4d028c: ;
    return (DYVal)DYVal();
}

// [0x4d02a8..0x4d0764] // Keys: DYInsInfoOffset, DYInsProgressStyle, DYInsProgressTimeStyle, DYInsStyleFeedDateNextToFollow | Refs: AWEDPlayerProgressContainerView, AWEFeedProgressSlider, AWEStoryProgressContainerView, NSUserDefaults
DYVal hook_or_fn_0x4d02a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v3, v30, v8;
    double d0 = 0.0, d14 = 0.0, d15 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x0283d4(@"DYInsInfoOffset", v30, arg2, arg3);
    r2 = hook_or_fn_0x009b9c(arg0, v30, arg2, arg3);
    if (!arg0) goto label_0x4d0308;
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x4d0300;
    r4 = hook_or_fn_0x44d0c8(r3, v30, arg2, arg3);
    if (!r4) goto label_0x4d0348;

label_0x4d0300: ;

label_0x4d0304: ;

label_0x4d0308: ;
    if ((*stack_chk_guard) != v8) goto label_0x4d0760;
    return v30;

label_0x4d0348: ;
    r5 = hook_or_fn_0x4509b4();
    if ((r5 & 1)) goto label_0x4d0308;
    r6 = hook_or_fn_0x02c590(@"DYInsProgressStyle");
    if (r6 > 0) goto label_0x4d03a0;
    r7 = hook_or_fn_0x02c590(@"DYInsProgressTimeStyle");
    if (r7 > 0) goto label_0x4d03a0;
    r8 = NSUserDefaults.standardUserDefaults;
    r9 = [(id)r8 boolForKey:@"DYInsStyleFeedDateNextToFollow"];
    if (!r9) goto label_0x4d0308;

label_0x4d03a0: ;
    r10 = [(id)arg0 superview];
    r11 = [(id)r10 subviews];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (!r12) goto label_0x4d0700;

label_0x4d043c: ;
    if ((*@selector(currentProgressViewFrame)) == (*v8)) goto label_0x4d045c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x4d045c: ;
    r14 = [v8[0] isHidden];
    if ((r14 & 1)) goto label_0x4d06c8;
    r15 = [v8[0] alpha];
    if (d0 ls d14) goto label_0x4d06c8;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x4d0490;
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if ((r16 & 1)) goto label_0x4d04e8;

label_0x4d0488: ;
    if (DY_SDK_CALL(NSClassFromString, @"AWEStoryProgressContainerView")) goto label_0x4d0610;
    goto label_0x4d061c;

label_0x4d0490: ;
    r17 = [(id)v0 class];
    r18 = DY_SDK_CALL(NSStringFromClass, r17);
    r19 = [(id)r18 containsString:@"ProgressContainer"];
    if (!(r19 & 1)) goto label_0x4d0608;
    r20 = [v8[0] class];
    r21 = DY_SDK_CALL(NSStringFromClass, r20, @"ProgressContainer");
    r22 = [(id)r21 containsString:@"Story"];
    if ((r22 & 1)) goto label_0x4d0488;
    r23 = [v8[0] subviews];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (!r24) goto label_0x4d05e4;

label_0x4d0510: ;
    if ((*v8) == (*v8)) goto label_0x4d0520;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x4d0520: ;
    r26 = [v8[0] isHidden];
    if ((r26 & 1)) goto label_0x4d05cc;
    r27 = [v8[0] alpha];
    if (d0 ls d14) goto label_0x4d05cc;
    r28 = [v8[0] bounds];
    r29 = DY_SDK_CALL(CGRectGetWidth, r28);
    if (d0 ls 40) goto label_0x4d05cc;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x4d0560;
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r30 & 1)) goto label_0x4d0588;
    r31 = [v8[0] class];
    r32 = DY_SDK_CALL(NSStringFromClass, r31, DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"));
    r33 = [(id)r32 containsString:@"ProgressSlider"];
    if (!r33) goto label_0x4d05cc;
    r34 = [v8[0] bounds];
    r35 = [v8[0] convertRect:r10 toView:v3];
    r36 = DY_SDK_CALL(CGRectGetMinY, r35, DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"), r10);
    r37 = hook_or_fn_0x02c590(@"DYInsProgressStyle", DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"), r10);
    if (d9 <= 160) goto label_0x4d05cc;
    r38 = [(id)r10 bounds];
    r39 = DY_SDK_CALL(CGRectGetHeight, r38, DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"), r10);
    if (d9 > (160 + d15)) goto label_0x4d05e8;
    if ((0 + 1) < r24) goto label_0x4d0514;
    r40 = [(id)r23 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (r40) goto label_0x4d0510;

label_0x4d05e4: ;
    if (d9 > 0.0) goto label_0x4d06e4;
    goto label_0x4d06c8;
    if (!(*v8)) goto label_0x4d061c;
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, (*v8));
    if ((r41 & 1)) goto label_0x4d0644;
    r42 = [(id)r23 class];
    r43 = DY_SDK_CALL(NSStringFromClass, r42, (*v8));
    r44 = [(id)r43 containsString:@"StoryProgressContainer"];
    if (!r44) goto label_0x4d06c4;

label_0x4d0644: ;
    r45 = DY_SDK_CALL(objc_opt_respondsToSelector, r23, @selector(currentProgressViewFrame));
    if (!(r45 & 1)) goto label_0x4d0684;
    r46 = [(id)r23 currentProgressViewFrame];
    r47 = DY_SDK_CALL(CGRectIsEmpty, r46, @selector(currentProgressViewFrame));
    if ((r47 & 1)) goto label_0x4d0684;
    r48 = [(id)r23 convertRect:r10 toView:v3];
    r49 = DY_SDK_CALL(CGRectGetMinY, r48, @selector(currentProgressViewFrame), r10);
    if (d9 hi 160) goto label_0x4d069c;
    r50 = [(id)r23 bounds];
    r51 = [(id)r23 convertRect:r10 toView:v3];
    r52 = DY_SDK_CALL(CGRectGetMaxY, r51, @selector(currentProgressViewFrame), r10);

label_0x4d069c: ;
    if (d9 <= 160) goto label_0x4d06c8;
    r53 = [(id)r10 bounds];
    r54 = DY_SDK_CALL(CGRectGetHeight, r53);
    if (d9 > (160 + d15)) goto label_0x4d06e4;
    goto label_0x4d06c8;

label_0x4d06c4: ;
    if ((0 + 1) < r44) goto label_0x4d0450;
    r55 = [(id)r40 countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (r55) goto label_0x4d043c;
    if (d9 ls 160) goto label_0x4d0704;
    goto label_0x4d0728;
    r56 = [(id)r10 bounds];
    r57 = DY_SDK_CALL(CGRectGetHeight, r56, &local_0x90, &local_0x150);
    if (160 <= 300) goto label_0x4d0758;
    r58 = hook_or_fn_0x02cef0(r43, &local_0x90, &local_0x150);
    r59 = DY_SDK_CALL(CGRectGetMaxY, r58, &local_0x90, &local_0x150);

label_0x4d0758: ;
    goto label_0x4d0304;

label_0x4d0760: ;

label_0x4d0450: ;
label_0x4d04e8: ;
label_0x4d0514: ;
label_0x4d0560: ;
label_0x4d0588: ;
label_0x4d05cc: ;
label_0x4d05e8: ;
label_0x4d0608: ;
label_0x4d0610: ;
label_0x4d061c: ;
label_0x4d0684: ;
label_0x4d06c8: ;
label_0x4d06e4: ;
label_0x4d0700: ;
label_0x4d0704: ;
label_0x4d0728: ;
    return (DYVal)DYVal();
}

// [0x4d0764..0x4d0880]
DYVal hook_or_fn_0x4d0764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (g_data_0x8912a8 != -1) goto label_0x4d0868;

label_0x4d0788: ;
    r1 = hook_or_fn_0x4cf84c(arg0);
    if (!g_data_0x891280) goto label_0x4d0850;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, g_data_0x891280);
    if (!(r2 & 1)) goto label_0x4d0850;
    if (!g_data_0x891288) goto label_0x4d07cc;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, g_data_0x891288);
    if (!(r3 & 1)) goto label_0x4d07cc;
    goto label_0x4d0854;

label_0x4d07cc: ;
    if (!g_data_0x891298) goto label_0x4d07e8;
    r4 = [(id)r1 conformsToProtocol:g_data_0x891298];
    if (!(r4 & 1)) goto label_0x4d07e8;
    goto label_0x4d0854;

label_0x4d07e8: ;
    if (!g_data_0x8912a0) goto label_0x4d07fc;
    r5 = [(id)r1 conformsToProtocol:g_data_0x8912a0];
    if ((r5 & 1)) goto label_0x4d0844;
    r6 = [(id)r1 class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6, g_data_0x8912a0);
    r8 = [(id)r7 containsString:@"Description"];
    if (!r8) goto label_0x4d0828;
    goto label_0x4d0844;

label_0x4d0828: ;
    if (!g_data_0x891290) goto label_0x4d084c;
    r9 = hook_or_fn_0x4d0f38(arg0, g_data_0x891290, 0);
    if (!r9) goto label_0x4d0850;

label_0x4d0844: ;
    goto label_0x4d0854;

label_0x4d0850: ;
    return 0;

label_0x4d0868: ;
    r10 = DY_SDK_CALL(dispatch_once, 0x8912a8, __global_block_0x4d0ff4);
    goto label_0x4d0788;

label_0x4d07fc: ;
label_0x4d084c: ;
label_0x4d0854: ;
    return (DYVal)DYVal();
}

// [0x4d0880..0x4d08fc] // Keys: DYInsDescriptionAlpha
DYVal hook_or_fn_0x4d0880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    return ((0x4d08b0 + (0x5c240e[arg1] << 2)))(arg0, arg1, arg2, arg3);
    goto label_0x4d08c4;

label_0x4d08c4: ;
    r1 = hook_or_fn_0x02c624();
    goto label_0x4d08ec;
    r2 = hook_or_fn_0x4cf84c(arg0);
    r3 = hook_or_fn_0x02c624(@"DYInsDescriptionAlpha");
    return arg0;

label_0x4d08ec: ;
    return (DYVal)DYVal();
}

// [0x4d08fc..0x4d0a5c] // Refs: AWERiskNoticeView
DYVal hook_or_fn_0x4d08fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    if (arg1 == 1) goto label_0x4d0a0c;
    if (arg1) goto label_0x4d0a18;
    if (!DY_SDK_CALL(NSClassFromString, @"AWERiskNoticeView")) goto label_0x4d0a24;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x4d0a04;

label_0x4d096c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4d097c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x4d097c: ;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWERiskNoticeView"));
    if ((r4 & 1)) goto label_0x4d0a38;
    r5 = [v8[0] subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r6) goto label_0x4d09e4;

label_0x4d09b0: ;
    if ((*v8) == (*v8)) goto label_0x4d09c0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWERiskNoticeView"));
    if ((r8 & 1)) goto label_0x4d0a2c;
    if ((0 + 1) < r6) goto label_0x4d09b4;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r9) goto label_0x4d09b0;
    if ((0 + 1) < r2) goto label_0x4d0970;
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x4d096c;

label_0x4d0a04: ;
    goto label_0x4d0a38;

label_0x4d0a0c: ;
    goto label_0x4d0a3c;

label_0x4d0a18: ;
    goto label_0x4d0a3c;

label_0x4d0a24: ;
    goto label_0x4d0a3c;
    if ((*stack_chk_guard) != v8) goto label_0x4d0a58;
    return @"notice";

label_0x4d0a58: ;

label_0x4d0970: ;
label_0x4d09b4: ;
label_0x4d09c0: ;
label_0x4d09e4: ;
label_0x4d0a2c: ;
label_0x4d0a38: ;
label_0x4d0a3c: ;
    return (DYVal)DYVal();
}

// [0x4d0a5c..0x4d0b7c]
DYVal hook_or_fn_0x4d0a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if ((arg1 - 1) >= 3) goto label_0x4d0a88;

label_0x4d0a80: ;
    goto label_0x4d0b44;
    if (!arg0) goto label_0x4d0ad0;
    r1 = [(id)arg0 viewWithTag:0x2289];
    if (!r1) goto label_0x4d0acc;
    r2 = hook_or_fn_0x4cf84c(arg0, 0x2289);
    if (!r2) goto label_0x4d0a80;
    goto label_0x4d0ad0;

label_0x4d0ad0: ;
    r3 = hook_or_fn_0x4cf84c(arg0);
    if (!r3) goto label_0x4d0b00;
    r4 = [(id)r3 class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4);
    goto label_0x4d0b08;

label_0x4d0b00: ;

label_0x4d0b08: ;
    r6 = [@"" containsString:@"RiskNotice"];
    if ((r6 & 1)) goto label_0x4d0b38;
    r7 = [@"" containsString:@"Disclaimer"];
    if ((r7 & 1)) goto label_0x4d0b38;
    r8 = [@"" containsString:@"Warning"];
    if (!(r8 & 1)) goto label_0x4d0b54;

label_0x4d0b38: ;
    return 1;
    r9 = hook_or_fn_0x4d08fc(arg0, 1);
    r10 = [(id)r9 isEqualToString:@"notice"];
    goto label_0x4d0b3c;

label_0x4d0a88: ;
label_0x4d0acc: ;
label_0x4d0b3c: ;
label_0x4d0b44: ;
label_0x4d0b54: ;
    return (DYVal)DYVal();
}

// [0x4d0b7c..0x4d0c08]
DYVal hook_or_fn_0x4d0b7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x7, local_0x8;
    double d0 = 0.0;
    if (!arg0) goto label_0x4d0bf4;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x4d0bf4;
    r2 = [(id)arg0 alpha];
    if (d0 > 0.05) goto label_0x4d0bf4;
    r3 = hook_or_fn_0x02d268(arg0, arg1, arg2, arg3);
    if (d0 > 0.05) goto label_0x4d0bf4;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, arg1, arg2, arg3);
    if (d0 ls 1) goto label_0x4d0bf4;
    r6 = [(id)arg0 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, arg1, arg2, arg3);
    if (d0 ls 1) goto label_0x4d0bf4;
    r8 = [(id)arg0 bounds];
    r9 = DY_SDK_CALL(CGRectGetMinY, r8, arg1, arg2, arg3);
    r10 = hook_or_fn_0x4d0cd8(arg0, arg0, &local_0x8, &local_0x7);
    goto label_0x4d0bf8;

label_0x4d0bf4: ;
    return arg0;

label_0x4d0bf8: ;
    return (DYVal)DYVal();
}

// [0x4d0c08..0x4d0c4c]
DYVal hook_or_fn_0x4d0c08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if ((arg0 - 2) >= 2) goto label_0x4d0c20;
    goto label_0x4d0c30;

label_0x4d0c20: ;
    if (!v0) goto label_0x4d0c48;

label_0x4d0c30: ;
    r1 = hook_or_fn_0x0283d4();

label_0x4d0c48: ;
    return v0;
}

// [0x4d0c4c..0x4d0cd8]
DYVal hook_or_fn_0x4d0c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x7, local_0x8;
    DYVal v30;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetMinY, r1, v30, arg2, arg3);
    r3 = hook_or_fn_0x4d0cd8(arg0, arg0, &local_0x8, &local_0x7);
    if (0 != 1) goto label_0x4d0cac;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetMaxY, arg0, arg0, &local_0x8, &local_0x7);
    return r5;
    r6 = [(id)arg0 bounds];
    return DY_SDK_CALL(CGRectGetMaxY, arg0, arg0, &local_0x8, &local_0x7);

label_0x4d0cac: ;
    return (DYVal)DYVal();
}

// [0x4d0cd8..0x4d0ed8] // Refs: NSAttributedString, UIImageView, UILabel
DYVal hook_or_fn_0x4d0cd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x4d0ebc;

label_0x4d0d28: ;
    if ((*@selector(attributedText)) == (*(*stack_chk_guard))) goto label_0x4d0d44;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x4d0d44: ;
    r4 = [v8[0] isHidden];
    if ((r4 & 1)) goto label_0x4d0ea8;
    r5 = [v8[0] alpha];
    if (d0 > d8) goto label_0x4d0ea8;
    r6 = hook_or_fn_0x02d268(v8[0]);
    if (d0 > d8) goto label_0x4d0ea8;
    r7 = [v8[0] bounds];
    r8 = DY_SDK_CALL(CGRectIsEmpty, r7);
    if ((r8 & 1)) goto label_0x4d0ea8;
    r9 = [UIImageView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x4d0db0;
    r11 = [v8[0] image];

label_0x4d0da4: ;
    goto label_0x4d0e60;

label_0x4d0db0: ;
    r12 = [UILabel class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x4d0de8;
    r14 = [v8[0] text];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x4d0e28;
    goto label_0x4d0e58;

label_0x4d0de8: ;
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], @selector(attributedText));
    if (!(r16 & 1)) goto label_0x4d0e98;
    r17 = [v8[0] attributedText];
    r18 = [NSAttributedString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x4d0e94;
    r20 = [(id)r17 length];
    goto label_0x4d0da4;

label_0x4d0e28: ;
    r21 = [v8[0] attributedText];
    r22 = [(id)r21 length];
    if (!(r22 != 0)) goto label_0x4d0e9c;
    r23 = [v8[0] bounds];
    r24 = [v8[0] convertRect:arg1 toView:v3];
    r25 = DY_SDK_CALL(CGRectGetMaxY, r24, arg1);
    *arg2 = d0;
    *arg3 = 1;
    goto label_0x4d0e9c;
    r26 = hook_or_fn_0x4d0cd8(v8[0], arg1, arg2, arg3);
    if ((0 + 1) < r2) goto label_0x4d0d38;
    r27 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r27) goto label_0x4d0d28;
    if ((*stack_chk_guard) != 1) goto label_0x4d0ed4;
    return arg1;

label_0x4d0ed4: ;

label_0x4d0d38: ;
label_0x4d0e58: ;
label_0x4d0e60: ;
label_0x4d0e94: ;
label_0x4d0e98: ;
label_0x4d0e9c: ;
label_0x4d0ea8: ;
label_0x4d0ebc: ;
    return (DYVal)DYVal();
}

// [0x4d0ed8..0x4d0f38] // GlobalBlock struct @ 0x7504f8
DYVal __global_block_invoke_0x4d0ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 center];
    r2 = [(id)arg2 center];
    if (d8 <= d1) goto label_0x4d0f10;
    goto label_0x4d0f24;
    r3 = [(id)arg1 center];
    r4 = [(id)arg2 center];
    return (d8 > d1);

label_0x4d0f10: ;
label_0x4d0f24: ;
    return (DYVal)DYVal();
}

// [0x4d0f38..0x4d0ff4]
DYVal hook_or_fn_0x4d0f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4d0fd8;
    if (arg2 hi 7) goto label_0x4d0fd8;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x4d0f74;
    goto label_0x4d0fd8;
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4d0fd4;

label_0x4d0f94: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4d0fa4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4d0f38((*v8)[0], arg1, (arg2 + 1));
    if ((r5 & 1)) goto label_0x4d0fd0;
    if ((0 + 1) < r3) goto label_0x4d0f98;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4d0f94;
    goto label_0x4d0fd4;

label_0x4d0fd0: ;
    if ((*stack_chk_guard) != v8) goto label_0x4d0ff0;
    return 1;

label_0x4d0ff0: ;

label_0x4d0f74: ;
label_0x4d0f98: ;
label_0x4d0fa4: ;
label_0x4d0fd4: ;
label_0x4d0fd8: ;
    return (DYVal)DYVal();
}

// [0x4d0ff4..0x4d1078] // GlobalBlock struct @ 0x750538 | Refs: AWEPlayInteractionDescriptionLabel, AWEPlayInteractionLeftElement, AWEPlayInteractionTimestampElement
DYVal __global_block_invoke_0x4d0ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    g_data_0x891280 = DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionLeftElement");
    g_data_0x891288 = DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionTimestampElement");
    g_data_0x891290 = DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionDescriptionLabel");
    r1 = DY_SDK_CALL(NSProtocolFromString, @"AWEPlayInteractionAuthorElementProtocol", arg1, arg2, arg3);
    g_data_0x891298 = r1;
    r2 = DY_SDK_CALL(NSProtocolFromString, @"AWEPlayInteractionDescriptionElementProtocol", arg1, arg2, arg3);
    g_data_0x8912a0 = r2;
    return g_data_0x8912a0;
}

// [0x4d1078..0x4d1350] // Refs: AWEElementStackView, NSHashTable, NSMutableArray, NSThread
DYVal hook_or_fn_0x4d1078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x10, local_0x110, local_0x190, local_0x210, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4d1314;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEElementStackView")) goto label_0x4d1290;
    r2 = [NSMutableArray array];
    r3 = UIApplication.sharedApplication;
    r4 = [(id)r3 connectedScenes];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf0) count:16];
    if (!r5) goto label_0x4d11f4;

label_0x4d1120: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4d1134;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x4d1134: ;
    r7 = [UIWindowScene class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x4d11dc;
    r9 = [v8[0] windows];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (!r10) goto label_0x4d11cc;

label_0x4d117c: ;
    if ((*v8) == (*v8)) goto label_0x4d118c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x4d118c: ;
    r12 = [v8[0] isHidden];
    if ((r12 & 1)) goto label_0x4d11b4;
    r13 = [v8[0] alpha];
    if (d0 <= d8) goto label_0x4d11b4;
    r14 = hook_or_fn_0x4d1350(v8[0], DY_SDK_CALL(NSClassFromString, @"AWEElementStackView"), r2);
    if ((0 + 1) < r10) goto label_0x4d1180;
    r15 = [(id)r9 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (r15) goto label_0x4d117c;
    if ((0 + 1) < r5) goto label_0x4d1128;
    r16 = [(id)r4 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf0) count:16];
    if (r16) goto label_0x4d1120;
    if (g_data_0x891268) goto label_0x4d1228;
    r17 = [NSHashTable weakObjectsHashTable];
    g_data_0x891268 = r17;
    r18 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (!r18) goto label_0x4d1288;

label_0x4d1244: ;
    if ((*v8) == (*g_data_0x891268)) goto label_0x4d1254;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4d1254: ;
    r20 = hook_or_fn_0x4d01f4(v8[0]);
    if (!r20) goto label_0x4d1270;
    r21 = [(id)g_data_0x891268 addObject:v8[0]];
    if ((0 + 1) < r18) goto label_0x4d1248;
    r22 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (r22) goto label_0x4d1244;

label_0x4d1290: ;
    r23 = hook_or_fn_0x4509b4();
    if ((r23 & 1)) goto label_0x4d1304;
    r24 = hook_or_fn_0x44d0c8(r23);
    if ((r24 & 1)) goto label_0x4d1304;
    r25 = [(id)g_data_0x891268 allObjects];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x10 objects:&local_0x110 count:16];
    if (!r26) goto label_0x4d1300;

label_0x4d12d0: ;
    if ((*v8) == g_data_0x891000) goto label_0x4d12e0;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);
    r28 = hook_or_fn_0x4cf90c((*v8)[0]);
    if ((0 + 1) < r26) goto label_0x4d12d4;
    r29 = [(id)r25 countByEnumeratingWithState:&local_0x10 objects:&local_0x110 count:16];
    if (r29) goto label_0x4d12d0;

label_0x4d1304: ;
    r30 = hook_or_fn_0x44d0c8();
    if (!r30) goto label_0x4d1334;
    r31 = hook_or_fn_0x487404(r30);
    goto label_0x4d1338;
    if ((*stack_chk_guard) != v8) goto label_0x4d134c;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4d140c);

label_0x4d1334: ;
    r32 = hook_or_fn_0x3db7e4();
    if ((*stack_chk_guard) != v8) goto label_0x4d134c;
    return r32;

label_0x4d134c: ;

label_0x4d1128: ;
label_0x4d1180: ;
label_0x4d11b4: ;
label_0x4d11cc: ;
label_0x4d11dc: ;
label_0x4d11f4: ;
label_0x4d1228: ;
label_0x4d1248: ;
label_0x4d1270: ;
label_0x4d1288: ;
label_0x4d12d4: ;
label_0x4d12e0: ;
label_0x4d1300: ;
label_0x4d1314: ;
label_0x4d1338: ;
    return (DYVal)DYVal();
}

// [0x4d1350..0x4d140c]
DYVal hook_or_fn_0x4d1350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x4d13f0;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x4d13f0;
    r2 = [(id)arg0 alpha];
    if (d0 ls 0.01) goto label_0x4d13f0;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r3 & 1)) goto label_0x4d13a0;
    r4 = [(id)arg2 addObject:arg0];
    goto label_0x4d13f0;
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x4d13ec;

label_0x4d13bc: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x4d13cc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4d1350((*v8)[0], arg1, arg2);
    if ((0 + 1) < r6) goto label_0x4d13c0;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x4d13bc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4d1408;
    return arg0;

label_0x4d1408: ;

label_0x4d13a0: ;
label_0x4d13c0: ;
label_0x4d13cc: ;
label_0x4d13ec: ;
label_0x4d13f0: ;
    return (DYVal)DYVal();
}

// [0x4d140c..0x4d1410] // GlobalBlock struct @ 0x750518
DYVal __global_block_invoke_0x4d140c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4d1078(arg0, arg1, arg2, arg3);
}

// [0x4d1454..0x4d1514] // GlobalBlock struct @ 0x750598 | Keys: DYInsDescriptionScale
DYVal __global_block_invoke_0x4d1454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x028500(@"DYInsDescriptionScale", arg1, arg2, arg3);
    r2 = hook_or_fn_0x028480(@"DYInsDescriptionScale", arg1, arg2, arg3);
    r3 = [(id)r2 defaultValue];
    r4 = hook_or_fn_0x4c3d6c(@"DYInsDescriptionScale", @"文案缩放", @"缩放：25% 为四分之一大小，100% 为原始大小。", r1);
    r5 = hook_or_fn_0x4c30b8(r4, @"文案缩放", @"缩放：25% 为四分之一大小，100% 为原始大小。", r1);
    return r4;
}

// [0x4d1514..0x4d1518] // GlobalBlock struct @ 0x7505d8
DYVal __global_block_invoke_0x4d1514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4d1078(arg0, arg1, arg2, arg3);
}

// [0x4d1518..0x4d1578] // GlobalBlock struct @ 0x750578 | Keys: DYInsDescriptionAlpha
DYVal __global_block_invoke_0x4d1518(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4228(@"DYInsDescriptionAlpha", @"文案透明度", @"透明度：0% 完全透明，100% 保持抖音原样。", 100);
    r2 = hook_or_fn_0x4c30b8(r1, @"文案透明度", @"透明度：0% 完全透明，100% 保持抖音原样。", 100);
    return r1;
}

// [0x4d1578..0x4d157c] // GlobalBlock struct @ 0x7505b8
DYVal __global_block_invoke_0x4d1578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4d1078(arg0, arg1, arg2, arg3);
}

// [0x4d1834..0x4d18d4]
DYVal hook_or_fn_0x4d1834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (g_data_0x8912d0 != -1) goto label_0x4d18bc;

label_0x4d1858: ;
    r1 = hook_or_fn_0x4cf84c(arg0);
    if (!g_data_0x8912c0) goto label_0x4d1888;
    r2 = [(id)r1 conformsToProtocol:g_data_0x8912c0];
    if (!(r2 & 1)) goto label_0x4d1888;
    goto label_0x4d18a8;

label_0x4d1888: ;
    if (!g_data_0x8912c8) goto label_0x4d18a4;
    r3 = [(id)r1 conformsToProtocol:g_data_0x8912c8];
    if (!(r3 & 1)) goto label_0x4d18a4;
    goto label_0x4d18a8;

label_0x4d18a4: ;
    return 0;

label_0x4d18bc: ;
    r4 = DY_SDK_CALL(dispatch_once, 0x8912d0, __global_block_0x4d1ac8);
    goto label_0x4d1858;

label_0x4d18a8: ;
    return (DYVal)DYVal();
}

// [0x4d18d4..0x4d1ac8] // Keys: DYInsLongPressCopyDescription, DYInsLongPressCopyNickname | Refs: AWEAwemeModel, NSString
DYVal hook_or_fn_0x4d18d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal w1;
    if (!arg1) goto label_0x4d194c;
    r1 = DKPrefBool(((arg1 == 1) ? @"DYInsLongPressCopyNickname" : @"DYInsLongPressCopyDescription"), arg1, arg2, arg3);
    if (!r1) goto label_0x4d194c;
    r2 = hook_or_fn_0x4cf84c(arg0, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, @selector(model), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4d1954;
    r4 = [(id)r2 model];
    goto label_0x4d1958;

label_0x4d194c: ;
    goto label_0x4d1a8c;

label_0x4d1954: ;

label_0x4d1958: ;
    if (g_data_0x88bd28) goto label_0x4d1978;
    g_data_0x88bd28 = DY_SDK_CALL(objc_getClass, "AWEAwemeModel");
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, DY_SDK_CALL(objc_getClass, "AWEAwemeModel"));
    if (!(r5 & 1)) goto label_0x4d19e0;
    if (arg1 != 1) goto label_0x4d19e8;
    r6 = [0 author];
    r7 = [(id)r6 nickname];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x4d1a7c;
    r9 = [@"@" stringByAppendingString:r7];
    goto label_0x4d1a80;

label_0x4d19e0: ;
    goto label_0x4d1a84;

label_0x4d19e8: ;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(descriptionString));
    if (!(r10 & 1)) goto label_0x4d1a14;
    r11 = [0 descriptionString];
    goto label_0x4d1a1c;

label_0x4d1a18: ;
    r12 = [0 length];
    if (r12) goto label_0x4d1a68;
    r13 = [0 valueForKey:@"desc"];
    r14 = [NSString class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, @"desc");
    if (!(r15 & 1)) goto label_0x4d1a64;
    r16 = [(id)r13 length];
    goto label_0x4d1a80;

label_0x4d1a7c: ;
    return 0;
    if (w1 != 1) goto label_0x4d1ac4;
    r17 = DY_SDK_CALL(objc_begin_catch, 0);
    r18 = DY_SDK_CALL(objc_end_catch, r17);
    goto label_0x4d1a68;
    if (w1 != 1) goto label_0x4d1ac4;
    r19 = DY_SDK_CALL(objc_begin_catch, r18);
    r20 = DY_SDK_CALL(objc_end_catch, r19);
    goto label_0x4d1a18;

label_0x4d1ac4: ;
    r21 = __Unwind_Resume();

label_0x4d1978: ;
label_0x4d1a14: ;
label_0x4d1a1c: ;
label_0x4d1a64: ;
label_0x4d1a68: ;
label_0x4d1a80: ;
label_0x4d1a84: ;
label_0x4d1a8c: ;
    return (DYVal)DYVal();
}

// [0x4d1ac8..0x4d1b14] // GlobalBlock struct @ 0x750658
DYVal __global_block_invoke_0x4d1ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(NSProtocolFromString, @"AWEPlayInteractionAuthorElementProtocol", arg1, arg2, arg3);
    g_data_0x8912c0 = r1;
    r2 = DY_SDK_CALL(NSProtocolFromString, @"AWEPlayInteractionDescriptionElementProtocol", arg1, arg2, arg3);
    g_data_0x8912c8 = r2;
    return g_data_0x8912c8;
}

// [0x4d1b60..0x4d1b8c] // GlobalBlock struct @ 0x7505f8 | Refs: DKInfoCopyHandler
DYVal __global_block_invoke_0x4d1b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [DKInfoCopyHandler new];
    g_data_0x8912b0 = r1;
    return g_data_0x8912b0;
}

// [0x4d1bd0..0x4d1bec] // GlobalBlock struct @ 0x750638 | Keys: DYInsLongPressCopyDescription
DYVal __global_block_invoke_0x4d1bd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsLongPressCopyDescription", @"长按复制文案", @"长按播放页左下角的文案，复制作品完整文案（含话题标签，不受折叠影响）并提示复制内容。长按文案不再呼出长按面板。", arg3);
}

// [0x4d1bec..0x4d1c08] // GlobalBlock struct @ 0x750618 | Keys: DYInsLongPressCopyNickname
DYVal __global_block_invoke_0x4d1bec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsLongPressCopyNickname", @"长按复制用户名", @"长按播放页左下角的昵称，复制「@昵称」并提示复制内容。长按昵称不再呼出长按面板。", arg3);
}

// [0x4d1d24..0x4d1d94]
DYVal hook_or_fn_0x4d1d24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4ce538(5, arg0, &local_0x28, &local_0x0);
    return arg2;
}

// [0x4d1d94..0x4d1da0]
DYVal hook_or_fn_0x4d1d94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x8912e8)(0x891000, arg1, arg0[0x20], g_data_0x8912e8);
}

// [0x4d1da0..0x4d1f28]
DYVal hook_or_fn_0x4d1da0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x4ce6a0(arg0[0x20], v30, arg2, arg3);
    r2 = hook_or_fn_0x4ce8c4(arg0[0x20], @selector(controlView), arg2, arg3);
    r3 = hook_or_fn_0x4ce8c4(r2, @selector(delegate), arg2, arg3);
    if (!r1) goto label_0x4d1eb8;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, g_data_0x8912d8, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4d1eb8;
    r5 = [arg0[0x20] viewIfLoaded];
    r6 = [(id)r2 isDescendantOfView:r5];
    if (!(r6 & 1)) goto label_0x4d1eb4;
    r7 = DY_SDK_CALL(object_getClass, r3, g_data_0x8912d8, r5, arg3);
    r8 = hook_or_fn_0x4ce29c(r7, @selector(playControlView:didClickCommentButton:), "v@@", arg3);
    if (!(r8 & 1)) goto label_0x4d1eb8;
    r9 = hook_or_fn_0x4ce6a0(r2, @selector(playControlView:didClickCommentButton:), "v@@", arg3);
    r10 = hook_or_fn_0x4ce838(r9, r1, "v@@", arg3);
    if (!(r10 & 1)) goto label_0x4d1edc;
    r11 = hook_or_fn_0x4ce8c4(r3, @selector(currentModel), "v@@", arg3);
    r12 = hook_or_fn_0x4ce838(r11, r1, "v@@", arg3);
    if (!(r12 & 1)) goto label_0x4d1ee0;
    r13 = hook_or_fn_0x4cea20(r3, @selector(pannelIsShowing), "v@@", arg3);
    if (!r13) goto label_0x4d1eec;
    g_data_0x8911f0 = (g_data_0x8911f0 + 1);
    goto label_0x4d1ee4;

label_0x4d1eb8: ;
    g_data_0x8911e0 = (g_data_0x8911e0 + 1);
    return 0;
    g_data_0x8911e8 = (g_data_0x8911e8 + 1);

label_0x4d1ee4: ;
    goto label_0x4d1ec0;
    r14 = hook_or_fn_0x4ceaa8(arg0[0x20], r1, &local_0x8);
    goto label_0x4d1ec0;

label_0x4d1eb4: ;
label_0x4d1ec0: ;
label_0x4d1edc: ;
label_0x4d1ee0: ;
label_0x4d1eec: ;
    return (DYVal)DYVal();
}

// [0x4d1f28..0x4d1f34]
DYVal hook_or_fn_0x4d1f28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] commentButtonClicked:0];
}

// [0x4d1f34..0x4d1f44]
DYVal hook_or_fn_0x4d1f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return objc_msgSend(arg0[0x20], @selector(dismiss), arg2, arg3);
}

// [0x4d20d8..0x4d2148]
DYVal hook_or_fn_0x4d20d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4ce538(3, arg0, &local_0x28, &local_0x0);
    return arg2;
}

// [0x4d2148..0x4d21bc]
DYVal hook_or_fn_0x4d2148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x30, local_0x8;
    r1 = hook_or_fn_0x4ce538(4, arg0, &local_0x30, &local_0x8);
    return r1;
}

// [0x4d21bc..0x4d21cc]
DYVal hook_or_fn_0x4d21bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x891318)(0x891000, arg1, g_data_0x891318, arg3);
}

// [0x4d21cc..0x4d21d4]
DYVal hook_or_fn_0x4d21cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4d21d4(arg0[0x20], arg1, arg2, arg3);
}

// [0x4d21d4..0x4d24dc] // Refs: NSMutableArray, UIViewController
DYVal hook_or_fn_0x4d21d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x18;
    DYVal v30;
    r1 = hook_or_fn_0x4d24dc(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x4d226c;
    r2 = hook_or_fn_0x4ce8c4(r1, @selector(pageContext), arg2, arg3);
    r3 = hook_or_fn_0x4cea20(arg0, @selector(disableDoubleTap), arg2, arg3);
    if ((r3 & 1)) goto label_0x4d2260;
    r4 = hook_or_fn_0x4cea20(r2, @selector(isFailedMode), arg2, arg3);
    if ((r4 & 1)) goto label_0x4d2260;
    r5 = hook_or_fn_0x4cea20(r2, @selector(isInLandscape), arg2, arg3);
    if ((r5 & 1)) goto label_0x4d2260;
    r6 = hook_or_fn_0x4cea20(r2, @selector(isEnterPureModePage), arg2, arg3);
    if (!(r6 & 1)) goto label_0x4d2288;

label_0x4d2260: ;
    goto label_0x4d2274;

label_0x4d226c: ;
    g_data_0x8911e0 = (g_data_0x8911e0 + 1);
    return 0;

label_0x4d2288: ;
    r7 = hook_or_fn_0x4ce6a0(r1);
    r8 = hook_or_fn_0x4ce6a0(arg0);
    r9 = hook_or_fn_0x4ce838(r8, r7);
    if (!(r9 & 1)) goto label_0x4d2360;
    r10 = [UIViewController class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r10);
    if (!(r11 & 1)) goto label_0x4d2324;
    r12 = hook_or_fn_0x4ce8c4(r1, @selector(videoViewController));
    if (r12 != arg0) goto label_0x4d2368;
    r13 = [(id)arg0 viewIfLoaded];
    r14 = [(id)r1 viewIfLoaded];
    r15 = [(id)r13 isDescendantOfView:r14];
    if (!(r15 & 1)) goto label_0x4d2368;
    r16 = hook_or_fn_0x4ce8c4(r1, @selector(bottomInteractView), r14);
    r17 = hook_or_fn_0x4d25e4(r16, r1, r7);
    if (!r17) goto label_0x4d2378;
    goto label_0x4d247c;
    g_data_0x8911e8 = (g_data_0x8911e8 + 1);
    goto label_0x4d2370;
    g_data_0x8911e8 = (g_data_0x8911e8 + 1);

label_0x4d2370: ;
    goto label_0x4d24d4;

label_0x4d2378: ;
    r18 = [(id)r1 viewIfLoaded];
    if (!r18) goto label_0x4d2450;
    r19 = [NSMutableArray arrayWithObject:r18];
    r20 = [(id)r19 count];
    if (0 >= r20) goto label_0x4d2464;
    if (0 hi 0x1ff) goto label_0x4d2464;
    r21 = [(id)r19 objectAtIndexedSubscript:0];
    r22 = hook_or_fn_0x4d25e4(r21, r1, r7);
    if (!r22) goto label_0x4d2400;
    if (!0) goto label_0x4d23f4;
    if (0 != r21) goto label_0x4d2458;
    r23 = [(id)r19 count];
    r24 = [(id)r21 subviews];
    r25 = [(id)r24 count];
    if ((r25 + r23) hi 0x200) goto label_0x4d2458;
    r26 = [(id)r21 subviews];
    r27 = [(id)r19 addObjectsFromArray:r26];
    goto label_0x4d23b4;

label_0x4d2450: ;
    goto label_0x4d2478;
    goto label_0x4d246c;
    if (!r21) goto label_0x4d24c8;
    r28 = hook_or_fn_0x4ceaa8(r1, r7, &local_0x18);
    goto label_0x4d24d0;

label_0x4d24c8: ;
    g_data_0x8911e0 = (g_data_0x8911e0 + 1);
    goto label_0x4d2264;

label_0x4d2264: ;
label_0x4d2274: ;
label_0x4d2324: ;
label_0x4d2360: ;
label_0x4d2368: ;
label_0x4d23b4: ;
label_0x4d23f4: ;
label_0x4d2400: ;
label_0x4d2458: ;
label_0x4d2464: ;
label_0x4d246c: ;
label_0x4d2478: ;
label_0x4d247c: ;
label_0x4d24d0: ;
label_0x4d24d4: ;
    return (DYVal)DYVal();
}

// [0x4d24dc..0x4d25e4] // Refs: UIResponder, UIViewController
DYVal hook_or_fn_0x4d24dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal cond;
    r1 = [UIResponder class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!((cond != 0) ? arg0 : 0)) goto label_0x4d2590;

label_0x4d2518: ;
    if (0 hi 31) goto label_0x4d2590;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, ((cond != 0) ? arg0 : 0), g_data_0x8912f0);
    if ((r3 & 1)) goto label_0x4d25c8;
    r4 = [UIViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, ((cond != 0) ? arg0 : 0), r4);
    if (!(r5 & 1)) goto label_0x4d2570;
    if (!((cond != 0) ? arg0 : 0)) goto label_0x4d2570;

label_0x4d2548: ;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, ((cond != 0) ? arg0 : 0), g_data_0x8912f0);
    if ((r6 & 1)) goto label_0x4d25d0;
    r7 = [((cond != 0) ? arg0 : 0) parentViewController];
    if (r7) goto label_0x4d2548;

label_0x4d2570: ;
    r8 = [((cond != 0) ? arg0 : 0) nextResponder];
    if (r8) goto label_0x4d2518;

label_0x4d2590: ;
    r9 = hook_or_fn_0x4ce8c4(arg0, @selector(delegate));
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, g_data_0x8912f0);
    goto label_0x4d25d0;
    return r8;

label_0x4d25c8: ;
label_0x4d25d0: ;
    return (DYVal)DYVal();
}

// [0x4d25e4..0x4d26cc]
DYVal hook_or_fn_0x4d25e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, g_data_0x8912f8, arg2, v30);
    if (!(r1 & 1)) goto label_0x4d2650;
    r2 = [(id)arg1 viewIfLoaded];
    r3 = [(id)arg0 isDescendantOfView:r2];
    if (!r3) goto label_0x4d2658;
    r4 = hook_or_fn_0x4d24dc(arg0, g_data_0x8912f8, r2, v30);
    if (r4 == arg1) goto label_0x4d2660;
    goto label_0x4d26ac;

label_0x4d2650: ;
    goto label_0x4d26b4;

label_0x4d2658: ;
    goto label_0x4d26b0;

label_0x4d2660: ;
    r5 = hook_or_fn_0x4ce6a0(arg0);
    r6 = hook_or_fn_0x4ce838(r5, arg2);
    if (!r6) goto label_0x4d26a4;
    r7 = hook_or_fn_0x4ce8c4(arg0, @selector(commentActionBlock));
    goto label_0x4d26a8;

label_0x4d26a4: ;
    return 0;

label_0x4d26a8: ;
label_0x4d26ac: ;
label_0x4d26b0: ;
label_0x4d26b4: ;
    return (DYVal)DYVal();
}

// [0x4d26cc..0x4d26d4]
DYVal hook_or_fn_0x4d26cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] onCommentButtonClicked];
}

// [0x4d26d4..0x4d26e0]
DYVal hook_or_fn_0x4d26d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x891308)(0x891000, arg1, arg0[0x20], g_data_0x891308);
}

// [0x4d26e0..0x4d26e8]
DYVal hook_or_fn_0x4d26e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4d21d4(arg0[0x20], arg1, arg2, arg3);
}

// [0x4d27b4..0x4d27e4]
DYVal hook_or_fn_0x4d27b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x891330)(arg0, arg1, arg2, arg3);
    r1 = [(id)g_data_0x891320 addObject:arg0];
    return hook_or_fn_0x4d28e0(arg0, arg1, arg0, arg3);
}

// [0x4d27e4..0x4d281c]
DYVal hook_or_fn_0x4d27e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891338)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4d28b8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4d2814;
    return [(id)arg0 setNeedsLayout];

label_0x4d2814: ;
    return v0;
}

// [0x4d281c..0x4d28b8]
DYVal hook_or_fn_0x4d281c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v30;
    double d8 = 0.0, d9 = 0.0;
    r1 = [(id)arg0 remainTime];
    r2 = [(id)r1 intrinsicContentSize];
    r3 = (g_data_0x891348)(arg0, arg1, v30, arg3);
    r4 = hook_or_fn_0x4d28b8(r3, arg1, v30, arg3);
    if (!r4) goto label_0x4d28b0;
    r5 = [(id)arg0 remainTime];
    r6 = [(id)r5 intrinsicContentSize];
    if (d9 == d8) goto label_0x4d28b0;
    r7 = [(id)arg0 superview];
    r8 = [(id)r7 setNeedsLayout];
    return r7;

label_0x4d28b0: ;
    return v0;
}

// [0x4d28b8..0x4d28e0] // Keys: DYInsListenFeedGlass
DYVal hook_or_fn_0x4d28b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d28d8;
    return DKPrefBool(@"DYInsListenFeedGlass", arg1, arg2, arg3);

label_0x4d28d8: ;
    return v0;
}

// [0x4d28e0..0x4d3248] // Keys: DYInsListenFeedGlassClear | Refs: AWEListenFeedSideLabelProgressViewV2, DKChatGlassStore, DKListenHitLayer, NSArray
DYVal hook_or_fn_0x4d28e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101;
    DYVal local_0x130, local_0x178, local_0x1a0, local_0x220, local_0x238, local_0x240, local_0x2c8, local_0x2d0, local_0x48, local_0x70, local_0xb8, local_0xf0;
    DYVal stack_chk_guard, v0, v7, v8;
    double d8 = 0.0;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d311c;
    r2 = hook_or_fn_0x4d28b8(r1, 26, 0, 0);
    if (!(r2 & 1)) goto label_0x4d2fdc;
    r3 = [DKChatGlassStore storeForOwner:arg0 create:1];
    r4 = [(id)r3 syncing];
    if ((r4 & 1)) goto label_0x4d2fd4;
    r5 = [DKListenHitLayer layerInHost:arg0 create:1];
    r6 = [(id)arg0 subviews];
    r7 = [(id)r6 lastObject];
    if (r7 == r5) goto label_0x4d2990;
    r8 = [(id)arg0 addSubview:r5];

label_0x4d2990: ;
    r9 = [(id)r5 removeAllRegions];
    r10 = DKPrefBool(@"DYInsListenFeedGlassClear");
    r11 = [(id)r3 beginWithClear:r10 style:0];
    r12 = [(id)arg0 topStackView];
    r13 = [(id)arg0 topRightStackView];
    r14 = [(id)arg0 bottomStackView];
    r15 = [(id)r3 pinGlassFor:r12 in:r12 shape:0 radius:1 interactive:&local_0x178 constraints:v7];
    r16 = [(id)r12 arrangedSubviews];
    r17 = [(id)r5 addRegionForGlass:r15 targets:r16];
    r18 = [(id)r13 arrangedSubviews];
    r19 = [(id)r18 lastObject];
    r20 = [(id)r13 arrangedSubviews];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x130 objects:&local_0x2d0 count:16];
    if (!r21) goto label_0x4d2b80;

label_0x4d2ae8: ;

label_0x4d2aec: ;
    if ((*v8) == g_data_0x4d362c) goto label_0x4d2afc;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x4d2afc: ;
    r23 = [(id)r3 clearBackingOfView:v8[0]];
    r24 = hook_or_fn_0x4d575c(v8[0], 1, v8[0]);
    r25 = hook_or_fn_0x4d3788(r3, v8[0], v8[0]);
    r26 = [NSArray arrayWithObjects:&local_0x2c8 count:1];
    r27 = [(id)r5 addRegionForGlass:r25 targets:r26];
    if ((0 + 1) < r21) goto label_0x4d2aec;
    r28 = [(id)r20 countByEnumeratingWithState:&local_0x130 objects:&local_0x2d0 count:16];
    if (r28) goto label_0x4d2ae8;
    if (!r19) goto label_0x4d2bd8;
    r29 = [(id)r13 layoutIfNeeded];
    r30 = hook_or_fn_0x02cef0(r13, v8[0], &local_0x130, &local_0x2d0);
    r31 = DY_SDK_CALL(CGRectGetMinX, r30, v8[0], &local_0x130, &local_0x2d0);
    r32 = [(id)r19 frame];
    r33 = DY_SDK_CALL(CGRectGetMidX, r32, v8[0], &local_0x130, &local_0x2d0);
    r34 = [(id)arg0 bounds];
    r35 = DY_SDK_CALL(CGRectGetWidth, r34, v8[0], &local_0x130, &local_0x2d0);
    r36 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r35, v8[0], &local_0x130, &local_0x2d0);
    r37 = hook_or_fn_0x02cf4c(r13, &local_0x240, &local_0x130, &local_0x2d0);

label_0x4d2bd8: ;
    r38 = [(id)arg0 rewindButton];
    r39 = [(id)arg0 forwardButton];
    r40 = [(id)r14 arrangedSubviews];
    r41 = [(id)r40 countByEnumeratingWithState:&local_0xf0 objects:&local_0x240 count:16];
    if (!r41) goto label_0x4d2ce0;

label_0x4d2c38: ;
    if ((*v8) == (*v8)) goto label_0x4d2c48;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x4d2c48: ;
    if (v8[0] == v8) goto label_0x4d2cc4;
    r43 = [(id)v0 playButton];
    if (v8[0] == r43) goto label_0x4d2cc4;
    r44 = hook_or_fn_0x4d3788(r3, v8[0]);
    r45 = [NSArray arrayWithObjects:&local_0x238 count:1];
    r46 = [(id)r5 addRegionForGlass:r44 targets:r45];
    if ((0 + 1) < r41) goto label_0x4d2c3c;
    r47 = [(id)r40 countByEnumeratingWithState:&local_0xf0 objects:&local_0x240 count:16];
    if (r47) goto label_0x4d2c38;
    r48 = [(id)r40 superview];
    if (r48 != r14) goto label_0x4d2d20;
    r49 = [(id)r39 superview];
    if (r49 == r14) goto label_0x4d3138;

label_0x4d2d24: ;
    r50 = [(id)v0 fastModeStackView];
    r51 = [(id)r50 subviews];
    r52 = [(id)r51 countByEnumeratingWithState:&local_0x70 objects:&local_0x1a0 count:16];
    if (!r52) goto label_0x4d2e44;

label_0x4d2d60: ;
    if ((*v8) == (*v8)) goto label_0x4d2d70;
    r53 = DY_SDK_CALL(objc_enumerationMutation, r51);

label_0x4d2d70: ;
    r54 = [(id)r50 arrangedSubviews];
    r55 = [(id)r54 containsObject:v8[0]];
    if (!r55) goto label_0x4d2d9c;
    goto label_0x4d2e24;

label_0x4d2d9c: ;
    r56 = [v8[0] layer];
    r57 = [(id)r56 cornerRadius];
    if (d8 ls 0.0) goto label_0x4d2e28;
    r58 = [(id)r3 clearBackingOfView:v8[0]];
    r59 = [v8[0] layer];
    r60 = [(id)r59 cornerRadius];
    r61 = [(id)r3 pinGlassFor:v8[0] in:r50 shape:0 radius:0 interactive:&local_0x48 constraints:v7];

label_0x4d2e24: ;
    if ((0 + 1) < r52) goto label_0x4d2d64;
    r62 = [(id)r51 countByEnumeratingWithState:&local_0x70 objects:&local_0x1a0 count:16];
    if (r62) goto label_0x4d2d60;
    r63 = [(id)r39 progressView];
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, r63, DY_SDK_CALL(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    if (!(r64 & 1)) goto label_0x4d2fc4;
    r65 = [(id)r39 progressView];
    r66 = [(id)r65 progressCenterYView];
    r67 = [(id)r66 superview];
    if (r67 != r65) goto label_0x4d2fbc;
    r68 = [(id)r39 topStackView];
    r69 = hook_or_fn_0x02cef0(r68, DY_SDK_CALL(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r70 = DY_SDK_CALL(CGRectGetMidY, r69, DY_SDK_CALL(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r71 = [(id)r39 bottomStackView];
    r72 = hook_or_fn_0x02cef0(r71, DY_SDK_CALL(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r73 = DY_SDK_CALL(CGRectGetMidY, r72, DY_SDK_CALL(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r74 = hook_or_fn_0x02cef0(r65, DY_SDK_CALL(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r75 = DY_SDK_CALL(CGRectGetMinY, r74, DY_SDK_CALL(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r76 = hook_or_fn_0x4d3248(r65, 1, &local_0x70, &local_0x1a0);
    r77 = [(id)r65 progressSlider];
    r78 = [(id)r3 pinGlassFor:r77 in:r65 shape:0 radius:0 interactive:&local_0x2d0 constraints:v7];
    r79 = [(id)r3 end];

label_0x4d2fd4: ;
    goto label_0x4d3118;
    r80 = [r65[0xd28] storeForOwner:r39 create:0];
    if (!r80) goto label_0x4d3114;
    r81 = [r65[0xd28] removeStoreForOwner:r39];
    r82 = [r5[0xf0] removeFromHost:r39];
    r83 = [(id)r39 topRightStackView];
    r84 = hook_or_fn_0x02cf4c(r83, &local_0x2d0, r39, 0);
    r85 = [(id)r39 topRightStackView];
    r86 = [(id)r85 arrangedSubviews];
    r87 = [(id)r86 countByEnumeratingWithState:&local_0x240 objects:&local_0x2d0 count:16];
    if (!r87) goto label_0x4d30cc;

label_0x4d3090: ;

label_0x4d3094: ;
    if ((*v8) == (*CGAffineTransformIdentity)) goto label_0x4d30a4;
    r88 = DY_SDK_CALL(objc_enumerationMutation, r86);

label_0x4d30a4: ;
    r89 = hook_or_fn_0x4d575c(v8[0], 0);
    if ((0 + 1) < r87) goto label_0x4d3094;
    r90 = [(id)r86 countByEnumeratingWithState:&local_0x240 objects:&local_0x2d0 count:16];
    if (r90) goto label_0x4d3090;
    r91 = [(id)r39 progressView];
    r92 = DY_SDK_CALL(objc_opt_isKindOfClass, r91, DY_SDK_CALL(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x240, &local_0x2d0);
    if (!(r92 & 1)) goto label_0x4d3114;
    r93 = [(id)r39 progressView];
    r94 = hook_or_fn_0x4d3248(r93, 0, &local_0x240, &local_0x2d0);

label_0x4d3114: ;

label_0x4d3118: ;
    if ((*stack_chk_guard) != v8) goto label_0x4d3244;
    return r39;

label_0x4d3138: ;
    r95 = [(id)v0 playButton];
    r96 = [(id)r95 superview];
    if (r96 != r92) goto label_0x4d2d24;
    r97 = [(*CGAffineTransformIdentity) playButton];
    r98 = [(id)r93 pinGlassFor:r97 in:r92 shape:0 radius:1 interactive:&local_0xb8 constraints:v7];
    r99 = [(*CGAffineTransformIdentity) playButton];
    r100 = [r51[0xc48] arrayWithObjects:&local_0x220 count:3];
    r101 = [(id)r5 addRegionForGlass:r98 targets:r100];
    goto label_0x4d2d20;

label_0x4d3244: ;

label_0x4d2b80: ;
label_0x4d2c3c: ;
label_0x4d2cc4: ;
label_0x4d2ce0: ;
label_0x4d2d20: ;
label_0x4d2d64: ;
label_0x4d2e28: ;
label_0x4d2e44: ;
label_0x4d2fbc: ;
label_0x4d2fc4: ;
label_0x4d2fdc: ;
label_0x4d30cc: ;
label_0x4d311c: ;
    return (DYVal)DYVal();
}

// [0x4d3248..0x4d362c] // Refs: NSNumber
DYVal hook_or_fn_0x4d3248(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x10, local_0x110, local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v2, v27, v8;
    double d0 = 0.0, d11 = 0.0;
    r1 = [(id)arg0 constraints];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (!r2) goto label_0x4d3384;

label_0x4d32a0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4d32b0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x4d32b0: ;
    r4 = [v8[0] firstItem];
    r5 = [(id)arg0 currentTime];
    if (r4 == r5) goto label_0x4d32e8;
    goto label_0x4d3310;
    r6 = [v8[0] firstAttribute];
    if (v27 != 1) goto label_0x4d3310;
    r7 = hook_or_fn_0x4d3d70(v8[0]);
    goto label_0x4d3368;

label_0x4d3310: ;
    r8 = [v8[0] firstItem];
    r9 = [(id)arg0 remainTime];
    if (r8 == r9) goto label_0x4d3344;
    goto label_0x4d3368;
    r10 = [v8[0] firstAttribute];
    if (v27 != 2) goto label_0x4d3368;
    r11 = hook_or_fn_0x4d3d70(v8[0]);
    if ((0 + 1) < r2) goto label_0x4d32a4;
    r12 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (r12) goto label_0x4d32a0;
    goto label_0x4d338c;

label_0x4d3384: ;
    r13 = [(id)arg0 remainTime];
    r14 = [(id)r13 intrinsicContentSize];
    r15 = [(id)arg0 constraints];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r16) goto label_0x4d360c;

label_0x4d33ec: ;
    if ((*v8) == (*v8)) goto label_0x4d33fc;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x4d33fc: ;
    r18 = [v8[0] firstItem];
    r19 = [v8[0] firstAttribute];
    r20 = [(id)arg0 progressCenterYView];
    if (r18 == r20) goto label_0x4d3494;
    r21 = [(id)arg0 currentTime];
    if (r18 == r21) goto label_0x4d34a4;
    r22 = [(id)arg0 remainTime];
    if (r18 == r22) goto label_0x4d34b0;

label_0x4d3474: ;
    r23 = [(id)arg0 progressSlider];
    if (r18 == r23) goto label_0x4d35a4;
    goto label_0x4d35c4;

label_0x4d3494: ;
    goto label_0x4d34c8;
    if (r19 != 3) goto label_0x4d3474;

label_0x4d34b0: ;
    r24 = [(id)r18 intrinsicContentSize];

label_0x4d34c8: ;
    r25 = [(id)v0 numberWithDouble:d0];
    r26 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bd30);
    if (!r26) goto label_0x4d3518;
    goto label_0x4d354c;

label_0x4d3518: ;
    if (!((arg1 != 0) ? r25 : 0)) goto label_0x4d3580;
    r27 = [v8[0] constant];
    r28 = [NSNumber numberWithDouble:d0];
    r29 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd30, r28, 1);

label_0x4d354c: ;
    r30 = [(id)v0 doubleValue];
    r31 = [v8[0] constant];
    if (d0 == d11) goto label_0x4d356c;
    r32 = [v8[0] setConstant:v2];

label_0x4d356c: ;
    if (!0) goto label_0x4d3584;
    r33 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd30, 0, 1);
    goto label_0x4d3584;

label_0x4d3580: ;
    if ((0 + 1) < r16) goto label_0x4d33f0;
    goto label_0x4d35fc;

label_0x4d35a4: ;
    if (0 != 1) goto label_0x4d35c4;
    goto label_0x4d34c8;

label_0x4d35c4: ;
    r34 = [(id)arg0 progressSlider];
    if (r18 != r34) goto label_0x4d3590;
    if (0 != 2) goto label_0x4d3594;
    goto label_0x4d34c8;
    r35 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r35) goto label_0x4d33ec;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4d3628;
    return arg0;

label_0x4d3628: ;

label_0x4d32a4: ;
label_0x4d32e8: ;
label_0x4d3344: ;
label_0x4d3368: ;
label_0x4d338c: ;
label_0x4d33f0: ;
label_0x4d34a4: ;
label_0x4d3584: ;
label_0x4d3590: ;
label_0x4d3594: ;
label_0x4d35fc: ;
label_0x4d360c: ;
    return (DYVal)DYVal();
}

// [0x4d362c..0x4d3788] // Refs: NSArray
DYVal hook_or_fn_0x4d362c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 leadingAnchor];
    r2 = [arg0[0x20] leadingAnchor];
    r3 = [(id)r1 constraintEqualToAnchor:r2 constant:arg3];
    r4 = [(id)arg1 trailingAnchor];
    r5 = [arg0[0x20] trailingAnchor];
    r6 = [(id)r4 constraintEqualToAnchor:r5 constant:arg3];
    r7 = [(id)arg1 centerYAnchor];
    r8 = [arg0[0x20] centerYAnchor];
    r9 = [(id)r7 constraintEqualToAnchor:r8];
    r10 = [(id)arg1 heightAnchor];
    r11 = [(id)r10 constraintEqualToConstant:r8];
    r12 = [NSArray arrayWithObjects:&local_0x18 count:4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4d3784;
    return r12;

label_0x4d3784: ;
    return (DYVal)DYVal();
}

// [0x4d3788..0x4d3818]
DYVal hook_or_fn_0x4d3788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v7;
    r1 = [(id)arg0 pinGlassFor:arg1 in:arg1 shape:0 radius:1 interactive:&local_0x0 constraints:v7];
    return r1;
}

// [0x4d3818..0x4d3974] // Refs: NSArray
DYVal hook_or_fn_0x4d3818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 leadingAnchor];
    r2 = [arg0[0x20] centerXAnchor];
    r3 = [(id)r1 constraintEqualToAnchor:r2 constant:arg3];
    r4 = [(id)arg1 trailingAnchor];
    r5 = [arg0[0x28] centerXAnchor];
    r6 = [(id)r4 constraintEqualToAnchor:r5 constant:arg3];
    r7 = [(id)arg1 centerYAnchor];
    r8 = [arg0[0x30] centerYAnchor];
    r9 = [(id)r7 constraintEqualToAnchor:r8];
    r10 = [(id)arg1 heightAnchor];
    r11 = [(id)r10 constraintEqualToConstant:r8];
    r12 = [NSArray arrayWithObjects:&local_0x18 count:4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4d3970;
    return r12;

label_0x4d3970: ;
    return (DYVal)DYVal();
}

// [0x4d3974..0x4d3ad4] // Refs: NSArray
DYVal hook_or_fn_0x4d3974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 topAnchor];
    r2 = [arg0[0x20] topAnchor];
    r3 = [(id)r1 constraintEqualToAnchor:r2];
    r4 = [(id)arg1 leadingAnchor];
    r5 = [arg0[0x20] leadingAnchor];
    r6 = [(id)r4 constraintEqualToAnchor:r5];
    r7 = [(id)arg1 trailingAnchor];
    r8 = [arg0[0x20] trailingAnchor];
    r9 = [(id)r7 constraintEqualToAnchor:r8];
    r10 = [(id)arg1 bottomAnchor];
    r11 = [arg0[0x20] bottomAnchor];
    r12 = [(id)r10 constraintEqualToAnchor:r11];
    r13 = [NSArray arrayWithObjects:&local_0x18 count:4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4d3ad0;
    return r13;

label_0x4d3ad0: ;
    return (DYVal)DYVal();
}

// [0x4d3ad4..0x4d3c28] // Refs: NSArray
DYVal hook_or_fn_0x4d3ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 leadingAnchor];
    r2 = [arg0[0x20] leadingAnchor];
    r3 = [(id)r1 constraintEqualToAnchor:r2 constant:arg3];
    r4 = [(id)arg1 trailingAnchor];
    r5 = [arg0[0x20] trailingAnchor];
    r6 = [(id)r4 constraintEqualToAnchor:r5 constant:arg3];
    r7 = [(id)arg1 centerYAnchor];
    r8 = [arg0[0x28] centerYAnchor];
    r9 = [(id)r7 constraintEqualToAnchor:r8];
    r10 = [(id)arg1 heightAnchor];
    r11 = [(id)r10 constraintEqualToConstant:r8];
    r12 = [NSArray arrayWithObjects:&local_0x18 count:4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4d3c24;
    return r12;

label_0x4d3c24: ;
    return (DYVal)DYVal();
}

// [0x4d3c28..0x4d3d70] // Refs: NSArray
DYVal hook_or_fn_0x4d3c28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 centerXAnchor];
    r2 = [arg0[0x20] centerXAnchor];
    r3 = [(id)r1 constraintEqualToAnchor:r2];
    r4 = [(id)arg1 centerYAnchor];
    r5 = [arg0[0x20] centerYAnchor];
    r6 = [(id)r4 constraintEqualToAnchor:r5];
    r7 = [(id)arg1 widthAnchor];
    r8 = [(id)r7 constraintEqualToConstant:r5];
    r9 = [(id)arg1 heightAnchor];
    r10 = [(id)r9 constraintEqualToConstant:r5];
    r11 = [NSArray arrayWithObjects:&local_0x8 count:4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4d3d6c;
    return r11;

label_0x4d3d6c: ;
    return (DYVal)DYVal();
}

// [0x4d3d70..0x4d3dc4]
DYVal hook_or_fn_0x4d3d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd30, arg2, arg3);
    if (!r1) goto label_0x4d3da8;
    r2 = [(id)r1 doubleValue];
    goto label_0x4d3db0;

label_0x4d3da8: ;
    r3 = [(id)arg0 constant];
    return arg0;

label_0x4d3db0: ;
    return (DYVal)DYVal();
}

// [0x4d40ac..0x4d40d4]
DYVal hook_or_fn_0x4d40ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891388)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d5030(arg0, arg1, arg2, arg3);
}

// [0x4d40d4..0x4d40fc]
DYVal hook_or_fn_0x4d40d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891390)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d5030(arg0, arg1, arg2, arg3);
}

// [0x4d40fc..0x4d4124]
DYVal hook_or_fn_0x4d40fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891398)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d5030(arg0, arg1, arg2, arg3);
}

// [0x4d4124..0x4d414c]
DYVal hook_or_fn_0x4d4124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8913a0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d5030(arg0, arg1, arg2, arg3);
}

// [0x4d414c..0x4d4174]
DYVal hook_or_fn_0x4d414c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8913b0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d4e94(arg0, arg1, arg2, arg3);
}

// [0x4d4174..0x4d419c]
DYVal hook_or_fn_0x4d4174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8913b8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d4e94(arg0, arg1, arg2, arg3);
}

// [0x4d419c..0x4d41c4]
DYVal hook_or_fn_0x4d419c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8913c0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d4e94(arg0, arg1, arg2, arg3);
}

// [0x4d41c4..0x4d4234]
DYVal hook_or_fn_0x4d41c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = hook_or_fn_0x4d4994(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d4210;
    r2 = [(id)arg0 contentView];
    r3 = hook_or_fn_0x02cf4c(r2, &local_0x0, arg2, arg3);

label_0x4d4210: ;
    return (g_data_0x8913d0)(arg0, arg1);
    return hook_or_fn_0x4d4c30(arg0, arg1);
}

// [0x4d4234..0x4d42a0]
DYVal hook_or_fn_0x4d4234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = hook_or_fn_0x4d4994(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d4280;
    r2 = [(id)arg0 contentView];
    r3 = hook_or_fn_0x02cf4c(r2, &local_0x0, arg2, arg3);

label_0x4d4280: ;
    return (g_data_0x8913d8)(arg0, arg1, g_data_0x8913d8);
}

// [0x4d42a0..0x4d42cc]
DYVal hook_or_fn_0x4d42a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8913e0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d4c30(arg0, arg1, arg2, arg3);
}

// [0x4d42cc..0x4d42f4]
DYVal hook_or_fn_0x4d42cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8913f0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d480c(arg0, arg1, arg2, arg3);
}

// [0x4d42f4..0x4d431c]
DYVal hook_or_fn_0x4d42f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8913f8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d480c(arg0, arg1, arg2, arg3);
}

// [0x4d431c..0x4d4344]
DYVal hook_or_fn_0x4d431c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891400)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d480c(arg0, arg1, arg2, arg3);
}

// [0x4d4344..0x4d436c]
DYVal hook_or_fn_0x4d4344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891410)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d46b4(arg0, arg1, arg2, arg3);
}

// [0x4d436c..0x4d4394]
DYVal hook_or_fn_0x4d436c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891418)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d46b4(arg0, arg1, arg2, arg3);
}

// [0x4d4394..0x4d43bc]
DYVal hook_or_fn_0x4d4394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891420)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d46b4(arg0, arg1, arg2, arg3);
}

// [0x4d43bc..0x4d4498] // Refs: NSNumber
DYVal hook_or_fn_0x4d43bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x891430)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e49b0(arg0, "_tipsContainer", arg2, arg3);
    r3 = hook_or_fn_0x4e4978(r2, @"AWEIMAnchorBubbleView", arg2, arg3);
    if (!r3) goto label_0x4d4484;
    r4 = hook_or_fn_0x4e4a18(arg0, @"AWEIMAnchorBubbleView", arg2, arg3);
    r5 = hook_or_fn_0x4d4664(r4, @"AWEIMAnchorBubbleView", arg2, arg3);
    if (!r5) goto label_0x4d4464;
    r6 = [NSNumber numberWithDouble:0.0];
    goto label_0x4d4468;

label_0x4d4464: ;

label_0x4d4468: ;
    r7 = DY_SDK_CALL(objc_setAssociatedObject, r2, 0x88bf5f, 0, 1);
    if (!r5) goto label_0x4d4480;

label_0x4d4480: ;
    return arg0;

label_0x4d4484: ;
    return (DYVal)DYVal();
}

// [0x4d4498..0x4d44c0]
DYVal hook_or_fn_0x4d4498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891440)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d4510(arg0, arg1, arg2, arg3);
}

// [0x4d44c0..0x4d44e8]
DYVal hook_or_fn_0x4d44c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891448)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d4510(arg0, arg1, arg2, arg3);
}

// [0x4d44e8..0x4d4510]
DYVal hook_or_fn_0x4d44e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891450)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d4510(arg0, arg1, arg2, arg3);
}

// [0x4d4510..0x4d4664] // Keys: DYInsChatUnreadTipGlass, DYInsChatUnreadTipGlassClear | Refs: DKChatGlassStore
DYVal hook_or_fn_0x4d4510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v7, v8;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d4658;
    r2 = hook_or_fn_0x4e4b60(arg0, 26, 0, 0);
    if (!r2) goto label_0x4d4564;
    r3 = [(id)g_data_0x891378 addObject:arg0];
    r4 = hook_or_fn_0x4d4664(r2, 26, arg0, 0);
    if (r4) goto label_0x4d456c;
    goto label_0x4d4578;

label_0x4d4564: ;
    r5 = hook_or_fn_0x4d4664();
    if (!(r5 & 1)) goto label_0x4d4578;
    r6 = [(id)arg0 bounds];
    r7 = DY_SDK_CALL(CGRectIsEmpty, r6);
    if (!r7) goto label_0x4d4584;
    r8 = [DKChatGlassStore removeStoreForOwner:arg0];
    goto label_0x4d4654;

label_0x4d4584: ;
    r9 = [DKChatGlassStore storeForOwner:arg0 create:1];
    r10 = [(id)r9 syncing];
    if ((r10 & 1)) goto label_0x4d4650;
    r11 = [(id)arg0 bounds];
    r12 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf5f, arg0, 1);
    r13 = [(id)r12 doubleValue];
    r14 = DKPrefBool(@"DYInsChatUnreadTipGlass", 0x88bf5f, arg0, 1);
    if (!r14) goto label_0x4d45e8;
    r15 = DKPrefBool(@"DYInsChatUnreadTipGlassClear", 0x88bf5f, arg0, 1);
    goto label_0x4d45ec;

label_0x4d45e8: ;
    r16 = hook_or_fn_0x4e4c24();
    r17 = hook_or_fn_0x501eb0(r2);
    r18 = [(id)r9 beginWithClear:r16 style:r17];
    r19 = [(id)arg0 shapeLayer];
    r20 = [(id)r9 clearFillOfShapeLayer:r19];
    r21 = [(id)r9 clearShadowOfView:arg0];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21, arg0, r17);
    r23 = [(id)r9 placeGlassFor:arg0 in:arg0 frame:0 shape:1 radius:0 interactive:v7 tint:v8];
    r24 = [(id)r9 end];

label_0x4d4658: ;
    return arg0;

label_0x4d456c: ;
label_0x4d4578: ;
label_0x4d45ec: ;
label_0x4d4650: ;
label_0x4d4654: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKInfoCopyHandler

@implementation DKInfoCopyHandler

// [0x4d157c..0x4d15e4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4;
    r1 = gestureRecognizer.view;
    r2 = gestureRecognizer.view;
    r3 = hook_or_fn_0x4d1834(r2, gestureRecognizer, shouldReceiveTouch);
    r4 = hook_or_fn_0x4d18d4(r1, r3, gestureRecognizer, shouldReceiveTouch);
    return (r4 != 0);
}

// [0x4d15e4..0x4d16c0]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(id)shouldBeRequiredToFailByGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [UILongPressGestureRecognizer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r1, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    if (!(r2 & 1)) goto label_0x4d168c;
    r3 = shouldBeRequiredToFailByGestureRecognizer.view;
    if (!r3) goto label_0x4d1694;
    r4 = shouldBeRequiredToFailByGestureRecognizer.view;
    r5 = gestureRecognizer.view;
    if (r4 == r5) goto label_0x4d169c;
    r6 = gestureRecognizer.view;
    r7 = shouldBeRequiredToFailByGestureRecognizer.view;
    r8 = [(id)r6 isDescendantOfView:r7];
    goto label_0x4d16a0;

label_0x4d168c: ;
    goto label_0x4d16ac;

label_0x4d1694: ;
    goto label_0x4d16a8;

label_0x4d169c: ;
    return 0;

label_0x4d16a0: ;
label_0x4d16a8: ;
label_0x4d16ac: ;
    return (BOOL)DYVal();
}

// [0x4d16c0..0x4d1834]
- (void)handleLongPress:(id)handleLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v3;
    r1 = [handleLongPress state];
    if (r1 != 1) goto label_0x4d1828;
    r2 = handleLongPress.view;
    r3 = hook_or_fn_0x4d1834(r2, handleLongPress);
    r4 = hook_or_fn_0x4d18d4(r2, r3, handleLongPress);
    if (!r4) goto label_0x4d1820;
    r5 = [UIPasteboard generalPasteboard];
    r6 = [(id)r5 setString:r4];
    r7 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r8 = [(id)r7 impactOccurred];
    r9 = [DKPromptContent new];
    r10 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r11 = [UIImage systemImageNamed:@"doc.on.doc" withConfiguration:r10];
    r12 = [(id)r9 setIcon:r11];
    r13 = [(id)r9 setTitle:((r3 == 1) ? @"已复制用户名" : @"已复制文案")];
    r14 = [(id)r9 setSubtitle:r4];
    r15 = [(id)r9 setTone:2];
    r16 = hook_or_fn_0x031004(r2, r3, 2, r10);
    r17 = hook_or_fn_0x02e578(@"info_long_press_copy", r16, 2, r10);
    r18 = hook_or_fn_0x02e570(r9, r16, @"info_long_press_copy", r10);

label_0x4d1828: ;
    return;

label_0x4d1820: ;
    return;
}

// [0x4d1b14..0x4d1b60]
+ (id)shared {
    DYVal r1;
    if (g_data_0x8912b8 != -1) goto label_0x4d1b48;

label_0x4d1b30: ;
    return g_data_0x8912b0;

label_0x4d1b48: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x8912b8, __global_block_0x4d1b60);
    goto label_0x4d1b30;
    return (id)DYVal();
}

@end
