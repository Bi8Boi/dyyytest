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
    r1 = DYMsg(objc_getClass("DISettingsRow"), @selector(new));
    r2 = DYMsg(r1, @selector(setKey:), arg0);
    r3 = DYMsg(r1, @selector(setIcon:), arg1);
    return r1;
}

// [0x4ccbc4..0x4ccc10] // Refs: DISettingsSection
DYVal hook_or_fn_0x4ccbc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DISettingsSection"), @selector(new));
    r2 = DYMsg(r1, @selector(setHeader:), arg0);
    r3 = DYMsg(r1, @selector(setRows:), arg1);
    return r1;
}

// [0x4ccc10..0x4ccc6c] // Refs: DISettingsPage
DYVal hook_or_fn_0x4ccc10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DISettingsPage"), @selector(new));
    r2 = DYMsg(r1, @selector(setTitle:), arg0);
    r3 = DYMsg(r1, @selector(setIcon:), arg1);
    r4 = DYMsg(r1, @selector(setSections:), arg2);
    return r1;
}

// [0x4ccc6c..0x4cccc8] // Refs: DISettingsSection
DYVal hook_or_fn_0x4ccc6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DISettingsSection"), @selector(new));
    r2 = DYMsg(r1, @selector(setHeader:), arg0);
    r3 = DYMsg(r1, @selector(setFooter:), arg1);
    r4 = DYMsg(r1, @selector(setRows:), arg2);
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
    r4 = DYMsg(r1, @selector(isDescendantOfView:), r2);
    if (!(r4 & 1)) goto label_0x4cce54;
    goto label_0x4cce98;

label_0x4cce54: ;
    r5 = hook_or_fn_0x4cd12c(arg0);
    if (!r5) goto label_0x4cce94;
    r6 = hook_or_fn_0x4cd054(@"DYInsFriendButtonMode");
    if (!r6) goto label_0x4cce94;
    r7 = DYMsg(r1, @selector(isDescendantOfView:), r5);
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf55, r1, 1);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x4cd01c;
    if ((*DYVal(arg0))) goto label_0x4cd014;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *arg0 = r2;
    r3 = DYMsg((*DYVal(arg0)), @selector(addObject:), arg1);
    goto label_0x4cd048;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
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
    r2 = DYMsg(arg0, @selector(bounds));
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
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(publishEntranceView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cd108;
    r2 = DYMsg(arg0, @selector(publishEntranceView));
    goto label_0x4cd10c;

label_0x4cd108: ;
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, 0, r3);
    return ((cond != 0) ? DYVal(0 ) : DYVal(0));

label_0x4cd10c: ;
    return (DYVal)DYVal();
}

// [0x4cd12c..0x4cd18c] // Refs: UIView
DYVal hook_or_fn_0x4cd12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(friendsRequestButton), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cd168;
    r2 = DYMsg(arg0, @selector(friendsRequestButton));
    goto label_0x4cd16c;

label_0x4cd168: ;
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, 0, r3);
    return ((cond != 0) ? DYVal(0 ) : DYVal(0));

label_0x4cd16c: ;
    return (DYVal)DYVal();
}

// [0x4cd18c..0x4cd218] // Keys: DYInsFriendAvatarEntryMode, DYInsFriendButtonMode
DYVal hook_or_fn_0x4cd18c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x4cd0cc(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4cd1d0;
    r2 = hook_or_fn_0x4cd0ac(@"DYInsFriendAvatarEntryMode", arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(bounds));
    r4 = hook_or_fn_0x02d0ac(r1, arg1, arg2, arg3);

label_0x4cd1d0: ;
    r5 = hook_or_fn_0x4cd12c(arg0);
    if (!r5) goto label_0x4cd204;
    r6 = hook_or_fn_0x4cd0ac(@"DYInsFriendButtonMode");
    r7 = DYMsg(r5, @selector(bounds));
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
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4cd3c4;
    r4 = DYMsg(arg0, @selector(count));
    if (!r4) goto label_0x4cd3c4;
    r5 = DYMsg(arg0, @selector(indexesOfObjectsPassingTest:), __global_block_0x4cd3dc);
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x4cd3bc;
    r7 = DYMsg(arg0, @selector(mutableCopy));
    r8 = DYMsg(r7, @selector(removeObjectsAtIndexes:), r5);
    r9 = DYMsg(r5, @selector(count));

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
    g_data_0x88bd18 = DYCallSDK(objc_getClass, "AWEConcernCardModel");
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg1, DYCallSDK(objc_getClass, "AWEConcernCardModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4cd468;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg1, @selector(type), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4cd468;
    r3 = DYMsg(arg1, @selector(type));
    if (r3 != 8) goto label_0x4cd468;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg1, @selector(aweme), arg2, arg3);
    if (!(r4 & 1)) goto label_0x4cd480;
    r5 = DYMsg(arg1, @selector(aweme));
    goto label_0x4cd484;

label_0x4cd468: ;
    return 0;

label_0x4cd480: ;

label_0x4cd484: ;
    r6 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(friendRecommendCard));
    if (!(r6 & 1)) goto label_0x4cd4ac;
    r7 = DYMsg(0, @selector(friendRecommendCard));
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
    r1 = DYMsg(arg0, @selector(entryView));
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
    r4 = DYMsg(r3, @selector(visibleCells));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x4cd864;

label_0x4cd828: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x8911c8))) goto label_0x4cd838;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x4e4978((*DYVal(v8))[0], @"AWEIMEmoticonTabCollectionViewCell");
    if (!r7) goto label_0x4cd850;
    r8 = hook_or_fn_0x4cdd50((*DYVal(v8))[0], @"AWEIMEmoticonTabCollectionViewCell");
    if ((0 + 1) < r5) goto label_0x4cd82c;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x4cd828;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4cd87c;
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
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(r3, @selector(arrangedSubviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (!r7) goto label_0x4cd98c;

label_0x4cd93c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4cd94c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x4cd94c: ;
    if (v8[0] == r4) goto label_0x4cd974;
    r9 = DYMsg(v8[0], @selector(isHidden));
    if ((r9 & 1)) goto label_0x4cd974;
    r10 = DYMsg(v8[0], @selector(bounds));
    r11 = DYCallSDK(CGRectIsEmpty, r10);
    if ((r11 & 1)) goto label_0x4cd974;
    r12 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r7) goto label_0x4cd940;
    r13 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (r13) goto label_0x4cd93c;
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1e8, 1);
    r15 = DYMsg(r14, @selector(arrayByAddingObjectsFromArray:), r5);
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (!r16) goto label_0x4cdacc;

label_0x4cda08: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4cda18;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x4cda18: ;
    r18 = DYMsg(g_data_0x891168, @selector(objectForKey:), v8[0]);
    if (!r18) goto label_0x4cdab0;
    r19 = DYCallSDK(objc_getAssociatedObject, r18, 0x88bf56, v8[0]);
    r20 = DYMsg(r19, @selector(boolValue));
    r21 = DYCallSDK(objc_getAssociatedObject, r18, 0x88bf57, v8[0]);
    r22 = DYMsg(r21, @selector(boolValue));
    if (!(r20 & 1)) goto label_0x4cda80;
    goto label_0x4cda88;

label_0x4cda80: ;
    r23 = hook_or_fn_0x4cdf24(v8[0]);

label_0x4cda88: ;
    if (w0 == r22) goto label_0x4cdab0;
    if (v8[0] == arg0) goto label_0x4cdaac;
    r24 = DYMsg(r18, @selector(verticalAlignmentCenter:), r20);
    goto label_0x4cdab0;

label_0x4cdaac: ;
    r25 = DYMsg(v0, @selector(verticalAlignmentCenter:boxView:), v2, v3);
    if ((0 + 1) < r16) goto label_0x4cda0c;
    r26 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0x100), 16);
    if (r26) goto label_0x4cda08;
    r27 = hook_or_fn_0x4e49b0(arg0, "_separator", &local_0xa0, (v29 - 0x100));
    if (!r27) goto label_0x4cdb10;
    r28 = hook_or_fn_0x4cdf24(arg0, "_separator", &local_0xa0, (v29 - 0x100));
    r29 = hook_or_fn_0x02cdb8(r27, "_separator", &local_0xa0, (v29 - 0x100));
    if (!r2) goto label_0x4cdcb8;
    r30 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r31 = DYMsg(r30, @selector(syncing));
    if ((r31 & 1)) goto label_0x4cdcb0;
    r32 = hook_or_fn_0x4e4c7c(r31, "_separator", arg0, 1);
    r33 = hook_or_fn_0x501eb0(r2, "_separator", arg0, 1);
    r34 = DYMsg(r30, @selector(beginWithClear:style:), r32, r33);
    r35 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe8, 16);
    if (!r35) goto label_0x4cdca8;

label_0x4cdb84: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4cdb94;
    r36 = DYCallSDK(objc_enumerationMutation, r5);

label_0x4cdb94: ;
    r37 = hook_or_fn_0x4e49b0(arg0, "_tabCollectionView");
    r38 = DYMsg(r37, @selector(visibleCells));
    r39 = DYMsg(r38, @selector(firstObject));
    if (!r39) goto label_0x4cdbf0;
    r40 = DYMsg(r39, @selector(bounds));
    r41 = DYCallSDK(CGRectGetHeight, r40, "_tabCollectionView");
    goto label_0x4cdc08;
    r42 = DYMsg(v8[0], @selector(bounds));
    r43 = DYCallSDK(CGRectGetWidth, r42, "_tabCollectionView");
    r44 = DYMsg(v8[0], @selector(bounds));
    r45 = DYCallSDK(CGRectGetHeight, r44, "_tabCollectionView");
    r46 = DYMsg(v8[0], @selector(bounds));
    r47 = DYCallSDK(CGRectGetMidX, r46, "_tabCollectionView");
    r48 = DYMsg(v8[0], @selector(bounds));
    r49 = DYCallSDK(CGRectGetMidY, r48, "_tabCollectionView");
    r50 = DYMsg(r30, @selector(clearBackingOfView:), v8[0]);
    r51 = DYMsg(r30, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), v8[0], v8[0], 0, 1, 0, v7, v8);
    r52 = DYMsg(r51, @selector(setAutoresizingMask:), 45);
    r53 = DYCallSDK(CGAffineTransformMakeTranslation, r52, "_tabCollectionView", 45, v8[0]);
    r54 = hook_or_fn_0x02cf4c(v8[0], (v29 - 0x100), 45, v8[0]);
    if ((0 + 1) < r35) goto label_0x4cdb88;
    r55 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe8, 16);
    if (r55) goto label_0x4cdb84;
    r56 = DYMsg(r30, @selector(end));
    goto label_0x4cdd2c;

label_0x4cdcb8: ;
    r57 = DYMsg(v0, @selector(removeStoreForOwner:), v2);
    r58 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x168, 16);
    if (!r58) goto label_0x4cdd2c;

label_0x4cdce0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4cdcf0;
    r59 = DYCallSDK(objc_enumerationMutation, r5);
    r60 = hook_or_fn_0x02cf4c((*DYVal(v8))[0], (v29 - 0x100));
    if ((0 + 1) < r58) goto label_0x4cdce4;
    r61 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x168, 16);
    if (r61) goto label_0x4cdce0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4cdd4c;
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
    r3 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r4 = DYMsg(r3, @selector(syncing));
    if ((r4 & 1)) goto label_0x4cde84;
    r5 = hook_or_fn_0x501eb0(r2, g_data_0x891158, arg0, 1);
    r6 = DYMsg(arg0, @selector(contentView));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectInset, r7, g_data_0x891158, arg0, 1);
    r9 = DYMsg(arg0, @selector(userSelected));
    r10 = hook_or_fn_0x4e4c7c(r9, g_data_0x891158, arg0, 1);
    r11 = DYMsg(r3, @selector(beginWithClear:style:), r10, r5);
    r12 = DYMsg(r3, @selector(clearBackingOfView:), r6);
    r13 = DYCallSDK(CGRectGetHeight, r12, g_data_0x891158, r6, r5);
    if (!r9) goto label_0x4cde4c;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r6, r5);
    goto label_0x4cde50;

label_0x4cde44: ;
    r15 = DYMsg(v0, @selector(removeStoreForOwner:), v2);
    goto label_0x4cde8c;

label_0x4cde4c: ;
    r16 = DYMsg(r3, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), arg0, r6, 0, 1, 0, v7, v8);
    if (!r9) goto label_0x4cde7c;
    r17 = DYMsg(r3, @selector(end));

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
    r3 = DYMsg(arg1, @selector(addObject:), arg0);
    r4 = hook_or_fn_0x4e4c30(r2, arg1, arg0, arg3);
    if (!r4) goto label_0x4cdf04;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectIsEmpty, r5, arg1, arg0, arg3);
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
    r1 = DYMsg(g_data_0x891168, @selector(setObject:forKey:), arg0, arg1);
    if (!(arg2 & 1)) goto label_0x4cdfa8;
    goto label_0x4cdfb4;

label_0x4cdfa8: ;
    r2 = hook_or_fn_0x4cdf24(arg1);

label_0x4cdfb4: ;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf56, r3, 1);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r2);
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf57, r5, 1);
    return r2;
}

// [0x4ce020..0x4ce124] // Refs: NSThread
DYVal hook_or_fn_0x4ce020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x4ce104;
    r2 = DYMsg(g_data_0x891158, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (!r3) goto label_0x4ce098;

label_0x4ce06c: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ce07c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4cdd50((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x4ce070;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (r6) goto label_0x4ce06c;
    r7 = DYMsg(g_data_0x891160, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r8) goto label_0x4ce0f0;

label_0x4ce0c4: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4ce0d4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x4cd880((*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x4ce0c8;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r11) goto label_0x4ce0c4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4ce120;
    return r7;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4ce120;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4ce124, &local_0x0, &local_0x88);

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
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x4ce354;
    if (!r1) goto label_0x4ce354;
    if (!(*DYVal(arg2))) goto label_0x4ce350;
    r2 = DYCallSDK(method_getTypeEncoding, r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r2);
    r4 = DYMsg(r3, @selector(numberOfArguments));
    r5 = DYCallSDK(strlen, arg2, arg1, r2, arg3);
    if (r4 != (r5 + 1)) goto label_0x4ce344;
    r6 = DYMsg(r3, @selector(methodReturnType));
    r7 = hook_or_fn_0x4cf0dc(r6, arg1, r2, arg3);
    if (r4 != (r5 + 1)) goto label_0x4ce344;

label_0x4ce31c: ;
    if (!arg2[1]) goto label_0x4ce360;
    r8 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), (1 + 1));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r2 & 1)) goto label_0x4ce600;
    *((0x891d38 + (arg0 << 3)) + 0x370) = ((0x891d38 + (arg0 << 3))[0x370] + 1);
    r3 = DYMsg(arg1, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, arg2, arg3);
    g_data_0x8911d0 = r4;
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = DYMsg(r5, @selector(timeIntervalSince1970));
    g_data_0x8911d8 = (d0 + 1);
    r7 = (arg3[0x10])(arg3, arg1, arg2, arg3);
    if (!r7) goto label_0x4ce5f8;
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = DYMsg(r8, @selector(timeIntervalSince1970));
    g_data_0x8911d8 = ((d0 + 1) + 1);
    goto label_0x4ce688;
    return (arg2[0x10])(arg2, arg1, arg2, arg3);
    goto label_0x4ce68c;

label_0x4ce600: ;
    r10 = hook_or_fn_0x4ce6a0(arg1);
    r11 = hook_or_fn_0x4ce754(r10);
    r12 = DYMsg(r11, @selector(copy));
    r13 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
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
    r1 = DYMsg(@[@"model", @"awemeModel", @"currentModel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4ce734;

label_0x4ce6e4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4ce6f4;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"model", @"awemeModel", @"currentModel"]);
    r3 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x4ce8c4(arg0, r3);
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeModel")) goto label_0x4ce71c;
    r5 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"AWEAwemeModel"));
    if ((r5 & 1)) goto label_0x4ce738;
    if ((0 + 1) < r1) goto label_0x4ce6e8;
    r6 = DYMsg(@[@"model", @"awemeModel", @"currentModel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4ce6e4;

label_0x4ce734: ;
    if (stack_chk_guard != v8) goto label_0x4ce750;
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
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? DYVal(r1 ) : DYVal(0));
}

// [0x4ce79c..0x4ce838] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x4ce79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ce818;
    r2 = hook_or_fn_0x4ce6a0(arg0[0x20], arg1, arg2, arg3);
    r3 = hook_or_fn_0x4ce838(arg0[0x28], r2, arg2, arg3);
    if (!r3) goto label_0x4ce828;
    r4 = DYMsg(arg0[0x30], @selector(length));
    if (!r4) goto label_0x4ce804;
    r5 = hook_or_fn_0x4ce754(r2, r2, arg2, arg3);
    r6 = DYMsg(arg0[0x30], @selector(isEqualToString:), r5);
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
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4ce8a8;
    r3 = hook_or_fn_0x4ce754(arg1, arg1, arg2, arg3);
    r4 = DYMsg(r1, @selector(isEqualToString:), r3);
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
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ce29c(r1, arg1, "@", arg3);
    if (!r2) goto label_0x4ce90c;
    r3 = DYMsg(arg0, arg1, "@");
    goto label_0x4ce910;
    r4 = DYCallSDK(objc_begin_catch, r3, arg1, "@", arg3);
    r5 = DYCallSDK(objc_end_catch, r4, arg1, "@", arg3);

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
    r6 = DYCallSDK(object_getClass, r5, @selector(panelDelegate));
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
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    goto label_0x4cea48;

label_0x4cea44: ;
    r2 = hook_or_fn_0x4ce29c(0, arg1, "B");
    if ((r2 & 1)) goto label_0x4cea6c;
    r3 = hook_or_fn_0x4ce29c(0, arg1, "c");
    if (!r3) goto label_0x4cea88;
    r4 = DYMsg(arg0, arg1, "c");
    goto label_0x4cea8c;
    if (arg1 != 1) goto label_0x4cea9c;
    r5 = DYCallSDK(objc_begin_catch, r4, arg1, "c");
    r6 = DYCallSDK(objc_end_catch, r5, arg1, "c");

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
    return DYMsg(arg0[0x20], @selector(performCommentAction));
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x4ceb0c;
    r2 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, v30);
    if (!r2) goto label_0x4ceb0c;
    if (!arg0) goto label_0x4ceb38;
    if (!arg1) goto label_0x4ceb38;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf58, arg2, v30);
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
    r9 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r10 = DYMsg(r9, @selector(userInterfaceIdiom));
    if (r10 != 1) goto label_0x4cec84;
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"));
    if (!(r11 & 1)) goto label_0x4cec88;
    r12 = hook_or_fn_0x4ce8c4(arg0, @selector(commentVC));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r12, DYCallSDK(NSClassFromString, @"AWECommentContainerViewController"));
    if (!(r13 & 1)) goto label_0x4cec90;
    r14 = DYCallSDK(object_getClass, r12, DYCallSDK(NSClassFromString, @"AWECommentContainerViewController"));
    r15 = hook_or_fn_0x4ce29c(r14, @selector(dismiss), "v");
    if (!r15) goto label_0x4cec90;
    r16 = DYMsg(r12, @selector(viewIfLoaded));
    r17 = DYMsg(r16, @selector(window));
    if (!r17) goto label_0x4cec74;
    r18 = DYMsg(r16, @selector(isHidden));
    if (!(r18 & 1)) goto label_0x4cefac;

label_0x4cec78: ;
    goto label_0x4cec94;

label_0x4cec88: ;
    goto label_0x4cec98;

label_0x4cec90: ;
    if (!0) goto label_0x4ceb04;
    r19 = DYMsg(arg0, @selector(viewIfLoaded));
    r20 = DYMsg(r19, @selector(window));
    if (!r20) goto label_0x4cecec;
    r21 = DYMsg(r20, @selector(windowLevel));
    if (d0 == DYVal(UIWindowLevelNormal)) goto label_0x4ced10;
    g_data_0x8911f8 = (g_data_0x8911f8 + 1);

label_0x4ced08: ;
    goto label_0x4ceb10;

label_0x4ced10: ;
    r22 = DYMsg(r20, @selector(windowScene));
    if (!r22) goto label_0x4ced54;
    r23 = DYMsg(r20, @selector(windowScene));
    r24 = DYMsg(r23, @selector(activationState));
    if (r24) goto label_0x4cecec;
    r25 = DYMsg(1, @selector(bounds));
    r26 = DYMsg(1, @selector(convertRect:toView:), r20, v3);
    r27 = DYMsg(r20, @selector(bounds));
    r28 = DYCallSDK(CGRectIntersection, r27, r20);
    r29 = DYCallSDK(CGRectIsEmpty, r28, r20);
    if ((r29 & 1)) goto label_0x4cecec;
    if (!1) goto label_0x4cedc0;
    r30 = DYMsg(1, @selector(isHidden));
    if ((r30 & 1)) goto label_0x4cf024;
    r31 = DYMsg(1, @selector(alpha));
    if (d0 <= 0.01) goto label_0x4cf024;
    r32 = DYMsg(1, @selector(superview));
    if (r32) goto label_0x4ced90;
    if (!arg0) goto label_0x4ceeb0;
    r33 = DYMsg(arg0, @selector(isBeingDismissed));
    if ((r33 & 1)) goto label_0x4cf024;
    r34 = DYMsg(arg0, @selector(isMovingFromParentViewController));
    if ((r34 & 1)) goto label_0x4cf024;
    r35 = DYMsg(arg0, @selector(presentedViewController));
    if (r35) goto label_0x4cf01c;
    r36 = DYMsg(arg0, @selector(transitionCoordinator));
    if (r36) goto label_0x4cf024;
    r37 = DYMsg(arg0, @selector(parentViewController));
    r38 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r37, r38, r20);
    if (!(r39 & 1)) goto label_0x4cee58;
    r40 = DYMsg(r37, @selector(visibleViewController));
    if (r40 != arg0) goto label_0x4cf020;

label_0x4cee58: ;
    r41 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r37, r41);
    if (!(r42 & 1)) goto label_0x4cee90;
    r43 = DYMsg(r37, @selector(selectedViewController));
    if (r43 != arg0) goto label_0x4cf020;
    r44 = DYMsg(arg0, @selector(parentViewController));
    if (r44) goto label_0x4cedcc;
    r45 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r46 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf58, r45, 1);
    *&local_0x38 = /* weak */ arg0;
    r47 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r45, 1);
    g_data_0x891200 = (g_data_0x891200 + 1);
    return (DYVal(0)[0x10])(0, &local_0x8, r45, 1);
    goto label_0x4ced08;

label_0x4cef30: ;
    r48 = hook_or_fn_0x4ce8c4(arg0, @selector(commentVC));
    r49 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r48, r49);
    if (!(r50 & 1)) goto label_0x4cefa0;
    r51 = DYMsg(r48, @selector(viewIfLoaded));
    r52 = DYMsg(r51, @selector(window));
    if (!r52) goto label_0x4cef88;
    r53 = DYMsg(r51, @selector(isHidden));
    if (!(r53 & 1)) goto label_0x4ceff0;
    goto label_0x4cecac;
    goto label_0x4cecac;
    r54 = DYMsg(r48, @selector(alpha));
    if (d8 <= 0.01) goto label_0x4cec78;
    goto label_0x4cec7c;
    r55 = DYMsg(&local_0x38, @selector(alpha));
    if (d8 > 0.01) goto label_0x4cebbc;
    goto label_0x4cecb4;

label_0x4cf01c: ;
    goto label_0x4cecec;
    if (w1 != 1) goto label_0x4cf050;
    r56 = DYCallSDK(objc_begin_catch, &local_0x38);
    g_data_0x891208 = (g_data_0x891208 + 1);
    r57 = DYCallSDK(objc_end_catch, r56);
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
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bf58, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x4cf0a8;
    r2 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x28), 0x88bf58, 0, 1);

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
    if (!(*DYVal(arg0))) goto label_0x4cf110;
    r1 = DYCallSDK(memchr, "rnNoORV", (*DYVal(arg0)), 8);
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
    r2 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r3 = DYMsg(r2, @selector(timeIntervalSince1970));
    goto label_0x4cf184;

label_0x4cf180: ;

label_0x4cf184: ;
    return 0;
}

// [0x4cf1e4..0x4cf260] // Refs: NSNumber
DYVal hook_or_fn_0x4cf1e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4cf260(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf59, r2, 1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf5a, ((r1 != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);
    return (g_data_0x891248)(arg0, arg1, ((r1 != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), g_data_0x891248);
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
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r8 = hook_or_fn_0x4fdb00(r1, &local_0x40);
    r9 = DYMsg(r7, @selector(count));
    if (!r9) goto label_0x4cf3d8;
    r10 = DYMsg(arg0, @selector(subviews));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
    if (!r11) goto label_0x4cf3a8;

label_0x4cf374: ;
    if ((*DYVal(v8)) == g_data_0x4fb8f0) goto label_0x4cf384;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x4fb930((*DYVal(v8))[0], r7);
    if ((r13 & 1)) goto label_0x4cf3b0;
    if ((0 + 1) < r11) goto label_0x4cf378;
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x68, 16);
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
    if (stack_chk_guard != v8) goto label_0x4cf518;
    return 0;

label_0x4cf494: ;
    r19 = hook_or_fn_0x3d0128(arg0, @"AWEFeedVideoButton", 0);
    if (!r19) goto label_0x4cf500;
    r20 = hook_or_fn_0x3db588(r19, 0, 0);
    if (r20 > 3) goto label_0x4cf500;
    return ((0x4cf4dc + (DYVal(0x5c240a)[r20] << 2)))(r20, 0, 0);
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf59, arg2, arg3);
    if (!r1) goto label_0x4cf558;
    r2 = DYMsg(r1, @selector(boolValue));
    goto label_0x4cf55c;
    r3 = DYMsg(arg0, @selector(isHidden));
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5a, arg2, arg3);
    r2 = hook_or_fn_0x4cf260(arg0, 0x88bf5a, arg2, arg3);
    if (r1) goto label_0x4cf5b8;
    if (!r2) goto label_0x4cf5e8;

label_0x4cf5b8: ;
    r3 = hook_or_fn_0x4cf51c(arg0);
    if ((v8 & 1)) goto label_0x4cf5e4;
    r4 = DYMsg(arg0, @selector(isHidden));
    if (w8 == r4) goto label_0x4cf5e8;
    r5 = DYMsg(arg0, @selector(setHidden:), r3);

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
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891250 = r1;
    r2 = DYMsg(g_data_0x891250, @selector(addObject:), arg0);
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
    r3 = DYMsg(arg0, @selector(isHidden));
    if ((r3 & 1)) goto label_0x4cf760;
    goto label_0x4cf748;

label_0x4cf724: ;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd20);
    if (!r4) goto label_0x4cf760;

label_0x4cf748: ;
    r5 = DYMsg(arg0, @selector(setHidden:), (r1 == 2));
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd20, 0, 1);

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
    r1 = DYMsg(g_data_0x891250, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x4cf834;

label_0x4cf808: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4cf818;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x4cf6d8((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x4cf80c;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x4cf808;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4cf848;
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
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, g_data_0x891270);
    if (!(r1 & 1)) goto label_0x4cf8d4;
    r2 = DYCallSDK(NSSelectorFromString, @"element", g_data_0x891270);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2);
    if (!(r3 & 1)) goto label_0x4cf8d4;
    r4 = DYMsg(arg0, @selector(valueForKey:), @"element");
    goto label_0x4cf8d8;

label_0x4cf8b4: ;
    r5 = DYCallSDK(dispatch_once, 0x891278, __global_block_0x4cf8e8);
    goto label_0x4cf86c;
    r6 = DYCallSDK(objc_begin_catch, r5, __global_block_0x4cf8e8);
    r7 = DYCallSDK(objc_end_catch, r6, __global_block_0x4cf8e8);

label_0x4cf8d4: ;
    return 0;

label_0x4cf8d8: ;
    return (DYVal)DYVal();
}

// [0x4cf8e8..0x4cf90c] // GlobalBlock struct @ 0x7504b8 | Refs: AWEBaseElementView
DYVal __global_block_invoke_0x4cf8e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x891270 = DYCallSDK(NSClassFromString, @"AWEBaseElementView");
    return DYCallSDK(NSClassFromString, @"AWEBaseElementView");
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
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891268 = r3;
    r4 = DYMsg(g_data_0x891268, @selector(addObject:), arg0);
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5b, arg0, arg3);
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
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf5b, kCFBooleanTrue, 1);
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYMsg(arg0, @selector(bounds));
    r14 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r15 = DYMsg(arg0, @selector(arrangedSubviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x300, 16);
    if (!r16) goto label_0x4cfb3c;

label_0x4cfa9c: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x4cfaac;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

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
    r23 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x300, 16);
    if (r23) goto label_0x4cfa9c;
    r24 = DYMsg(arg0, @selector(arrangedSubviews));
    r25 = DYMsg(r24, @selector(sortedArrayUsingComparator:), __global_block_0x4d0ed8);
    r26 = hook_or_fn_0x4509b4(r25, __global_block_0x4d0ed8, &local_0x300);
    if (!(r26 & 1)) goto label_0x4cfb80;
    goto label_0x4cfb88;

label_0x4cfb80: ;
    r27 = hook_or_fn_0x44d0c8();
    r28 = DYMsg(r25, @selector(reverseObjectEnumerator));
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x280, 16);
    if (!r29) goto label_0x4cfcb0;

label_0x4cfbc0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4cfbd0;
    r30 = DYCallSDK(objc_enumerationMutation, r28);

label_0x4cfbd0: ;
    r31 = DYMsg(v8[0], @selector(isHidden));
    if ((r31 & 1)) goto label_0x4cfc04;
    r32 = hook_or_fn_0x4d0764(v8[0]);
    r33 = hook_or_fn_0x4d0a5c(v8[0], r32);
    if ((r33 & 1)) goto label_0x4cfc28;
    r34 = hook_or_fn_0x4d0b7c(v8[0], r32);
    if (r34) goto label_0x4cfc28;
    if ((0 + 1) < r29) goto label_0x4cfbc4;
    r35 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x280, 16);
    if (r35) goto label_0x4cfbc0;
    goto label_0x4cfcb0;

label_0x4cfc28: ;
    r36 = hook_or_fn_0x4d0c08(0x5c1000);
    r37 = hook_or_fn_0x4d08fc(v8[0], 0x5c1000);
    if (!r37) goto label_0x4cfc74;
    r38 = hook_or_fn_0x45073c(r37, 0, 0, &local_0x500);

label_0x4cfc74: ;
    r39 = DYMsg(v8[0], @selector(bounds));
    r40 = DYCallSDK(CGRectGetMaxY, r39);
    r41 = hook_or_fn_0x4d0c4c(v8[0]);
    r42 = DYMsg(r25, @selector(reverseObjectEnumerator));
    r43 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x200, 16);
    if (!r43) goto label_0x4cfea0;

label_0x4cfcf0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4cfd00;
    r44 = DYCallSDK(objc_enumerationMutation, r42);
    r45 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if (!r45) goto label_0x4cfd18;
    if (!(*DYVal(v8))[0]) goto label_0x4cfdb4;
    r46 = DYMsg((*DYVal(v8))[0], @selector(transform));
    goto label_0x4cfdb8;
    r47 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r48 = hook_or_fn_0x4d0764((*DYVal(v8))[0]);
    r49 = hook_or_fn_0x4d0a5c((*DYVal(v8))[0], r48);
    if (!(&local_0x500 & 1)) goto label_0x4cfd94;

label_0x4cfd3c: ;
    r50 = hook_or_fn_0x4d0c08(r48);
    r51 = hook_or_fn_0x4d08fc((*DYVal(v8))[0], r48);
    if (!r51) goto label_0x4cfdcc;
    r52 = hook_or_fn_0x45073c(r51, &local_0x400, &local_0x1c0, &local_0x160);
    goto label_0x4cfdd8;

label_0x4cfd94: ;
    r53 = hook_or_fn_0x4d0b7c((*DYVal(v8))[0]);
    if ((r53 & 1)) goto label_0x4cfd3c;
    if (d8 <= 1) goto label_0x4cfd3c;
    if (!(*DYVal(v8))[0]) goto label_0x4cfe6c;
    r54 = DYMsg((*DYVal(v8))[0], @selector(transform));
    goto label_0x4cfe70;
    r55 = hook_or_fn_0x02cd28(&local_0x500, CGAffineTransformIdentity);
    if ((r55 & 1)) goto label_0x4cfe84;
    r56 = DYMsg((*DYVal(v8))[0], @selector(setTransform:), &local_0x500);
    goto label_0x4cfe84;

label_0x4cfdcc: ;

label_0x4cfdd8: ;
    if (!(*DYVal(v8))[0]) goto label_0x4cfdf8;
    r57 = DYMsg((*DYVal(v8))[0], @selector(transform));
    goto label_0x4cfdfc;

label_0x4cfdfc: ;
    r58 = hook_or_fn_0x02cd28(&local_0x500, &local_0x480);
    if ((r58 & 1)) goto label_0x4cfe60;
    r59 = DYMsg((*DYVal(v8))[0], @selector(setTransform:), &local_0x500);

label_0x4cfe60: ;
    goto label_0x4cfe84;
    r60 = hook_or_fn_0x02cd28(&local_0x500, CGAffineTransformIdentity);
    if ((r60 & 1)) goto label_0x4cfe80;
    r61 = DYMsg((*DYVal(v8))[0], @selector(setTransform:), &local_0x500);

label_0x4cfe80: ;
    if ((0 + 1) < r43) goto label_0x4cfcf4;
    r62 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x200, 16);
    if (r62) goto label_0x4cfcf0;
    r63 = hook_or_fn_0x4d02a8(arg0, &local_0x20, &local_0x200);
    if (d1 <= 0.5) goto label_0x4cfec4;
    goto label_0x4cfed0;

label_0x4cfec4: ;
    r64 = DYCallSDK(CGAffineTransformMakeTranslation);

label_0x4cfed0: ;
    if (!arg0) goto label_0x4cfee4;
    r65 = DYMsg(arg0, @selector(transform));
    goto label_0x4cfeec;

label_0x4cfee4: ;

label_0x4cfeec: ;
    r66 = hook_or_fn_0x02cd28(&local_0x480, &local_0x500);
    if ((r66 & 1)) goto label_0x4cff1c;
    r67 = DYMsg(arg0, @selector(setTransform:), &local_0x480);
    if (stack_chk_guard != v8) goto label_0x4d01f0;
    return arg0;
    r68 = DYMsg(@[@"nickname", @"caption", @"notice"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x500, 16);
    if (!r68) goto label_0x4cfff8;

label_0x4cff74: ;

label_0x4cff78: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4cff88;
    r69 = DYCallSDK(objc_enumerationMutation, @[@"nickname", @"caption", @"notice"]);

label_0x4cff88: ;
    r70 = hook_or_fn_0x45073c(v8[0], &local_0x1b8, &local_0x1b0, &local_0x1a8);
    if (d0 > d9) goto label_0x4cfa14;
    if (d0 > d9) goto label_0x4cfa14;
    if ((d0 + d10) > d8) goto label_0x4cfa14;
    if (((d0 + d10) + d10) > d8) goto label_0x4cfa14;
    if ((0 + 1) < r68) goto label_0x4cff78;
    r71 = DYMsg(@[@"nickname", @"caption", @"notice"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x500, 16);
    if (r71) goto label_0x4cff74;
    r72 = DYMsg(arg0, @selector(arrangedSubviews));
    r73 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x480, 16);
    if (!r73) goto label_0x4d00f0;

label_0x4d0038: ;

label_0x4d003c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d0050;
    r74 = DYCallSDK(objc_enumerationMutation, r72);

label_0x4d0050: ;
    r75 = DYMsg(v8[0], @selector(subviews));
    r76 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x400, 16);
    if (!r76) goto label_0x4d00c8;

label_0x4d0084: ;

label_0x4d0088: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d0098;
    r77 = DYCallSDK(objc_enumerationMutation, r75);

label_0x4d0098: ;
    r78 = hook_or_fn_0x02d268(v8[0]);
    if (d0 > d8) goto label_0x4d01b0;
    if ((0 + 1) < r76) goto label_0x4d0088;
    r79 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x400, 16);
    if (r79) goto label_0x4d0084;
    if ((0 + 1) < r73) goto label_0x4d003c;
    r80 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x480, 16);
    if (r80) goto label_0x4d0038;
    if (!&local_0x480) goto label_0x4cff24;
    r81 = DYMsg(arg0, @selector(arrangedSubviews));
    r82 = DYMsg(r81, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x380, 16);
    if (!r82) goto label_0x4d019c;

label_0x4d0134: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d0144;
    r83 = DYCallSDK(objc_enumerationMutation, r81);

label_0x4d0144: ;
    r84 = hook_or_fn_0x02d0ac(v8[0]);
    if (!v8[0]) goto label_0x4d0168;
    r85 = DYMsg(v8[0], @selector(transform));
    goto label_0x4d016c;
    r86 = hook_or_fn_0x02cd28(&local_0x500, CGAffineTransformIdentity);
    if ((r86 & 1)) goto label_0x4d0180;
    r87 = DYMsg(v8[0], @selector(setTransform:), &local_0x500);
    if ((0 + 1) < r82) goto label_0x4d0138;
    r88 = DYMsg(r81, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x380, 16);
    if (r88) goto label_0x4d0134;
    if (!arg0) goto label_0x4d01c0;
    r89 = DYMsg(arg0, @selector(transform));
    goto label_0x4d01c4;
    goto label_0x4cfa14;
    r90 = hook_or_fn_0x02cd28(&local_0x500, CGAffineTransformIdentity, &local_0xe0, &local_0x380);
    if ((r90 & 1)) goto label_0x4d01dc;
    r91 = DYMsg((*DYVal(v8)), @selector(setTransform:), &local_0x500);

label_0x4d01dc: ;
    r92 = DYCallSDK(objc_setAssociatedObject, (*DYVal(v8)), 0x88bf5b, 0, 1);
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
    r2 = DYMsg(arg0, @selector(arrangedSubviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4d0288;

label_0x4d0248: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4d0258;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4d0764((*DYVal(v8))[0]);
    if (r5) goto label_0x4d0284;
    if ((0 + 1) < r3) goto label_0x4d024c;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4d0248;
    goto label_0x4d0288;

label_0x4d027c: ;
    goto label_0x4d028c;

label_0x4d0284: ;
    if (stack_chk_guard != v8) goto label_0x4d02a4;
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
    r3 = DYMsg(arg0, @selector(superview));
    if (!r3) goto label_0x4d0300;
    r4 = hook_or_fn_0x44d0c8(r3, v30, arg2, arg3);
    if (!r4) goto label_0x4d0348;

label_0x4d0300: ;

label_0x4d0304: ;

label_0x4d0308: ;
    if (stack_chk_guard != v8) goto label_0x4d0760;
    return v30;

label_0x4d0348: ;
    r5 = hook_or_fn_0x4509b4();
    if ((r5 & 1)) goto label_0x4d0308;
    r6 = hook_or_fn_0x02c590(@"DYInsProgressStyle");
    if (r6 > 0) goto label_0x4d03a0;
    r7 = hook_or_fn_0x02c590(@"DYInsProgressTimeStyle");
    if (r7 > 0) goto label_0x4d03a0;
    r8 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r9 = DYMsg(r8, @selector(boolForKey:), @"DYInsStyleFeedDateNextToFollow");
    if (!r9) goto label_0x4d0308;

label_0x4d03a0: ;
    r10 = DYMsg(arg0, @selector(superview));
    r11 = DYMsg(r10, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (!r12) goto label_0x4d0700;

label_0x4d043c: ;
    if ((*@selector(currentProgressViewFrame)) == (*DYVal(v8))) goto label_0x4d045c;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x4d045c: ;
    r14 = DYMsg(v8[0], @selector(isHidden));
    if ((r14 & 1)) goto label_0x4d06c8;
    r15 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d14) goto label_0x4d06c8;
    if (!DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x4d0490;
    r16 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if ((r16 & 1)) goto label_0x4d04e8;

label_0x4d0488: ;
    if (DYCallSDK(NSClassFromString, @"AWEStoryProgressContainerView")) goto label_0x4d0610;
    goto label_0x4d061c;

label_0x4d0490: ;
    r17 = DYMsg(v0, @selector(class));
    r18 = DYCallSDK(NSStringFromClass, r17);
    r19 = DYMsg(r18, @selector(containsString:), @"ProgressContainer");
    if (!(r19 & 1)) goto label_0x4d0608;
    r20 = DYMsg(v8[0], @selector(class));
    r21 = DYCallSDK(NSStringFromClass, r20, @"ProgressContainer");
    r22 = DYMsg(r21, @selector(containsString:), @"Story");
    if ((r22 & 1)) goto label_0x4d0488;
    r23 = DYMsg(v8[0], @selector(subviews));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r24) goto label_0x4d05e4;

label_0x4d0510: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d0520;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x4d0520: ;
    r26 = DYMsg(v8[0], @selector(isHidden));
    if ((r26 & 1)) goto label_0x4d05cc;
    r27 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d14) goto label_0x4d05cc;
    r28 = DYMsg(v8[0], @selector(bounds));
    r29 = DYCallSDK(CGRectGetWidth, r28);
    if (d0 <= 40) goto label_0x4d05cc;
    if (!DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x4d0560;
    r30 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r30 & 1)) goto label_0x4d0588;
    r31 = DYMsg(v8[0], @selector(class));
    r32 = DYCallSDK(NSStringFromClass, r31, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    r33 = DYMsg(r32, @selector(containsString:), @"ProgressSlider");
    if (!r33) goto label_0x4d05cc;
    r34 = DYMsg(v8[0], @selector(bounds));
    r35 = DYMsg(v8[0], @selector(convertRect:toView:), r10, v3);
    r36 = DYCallSDK(CGRectGetMinY, r35, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"), r10);
    r37 = hook_or_fn_0x02c590(@"DYInsProgressStyle", DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"), r10);
    if (d9 <= 160) goto label_0x4d05cc;
    r38 = DYMsg(r10, @selector(bounds));
    r39 = DYCallSDK(CGRectGetHeight, r38, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"), r10);
    if (d9 > (160 + d15)) goto label_0x4d05e8;
    if ((0 + 1) < r24) goto label_0x4d0514;
    r40 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r40) goto label_0x4d0510;

label_0x4d05e4: ;
    if (d9 > 0.0) goto label_0x4d06e4;
    goto label_0x4d06c8;
    if (!(*DYVal(v8))) goto label_0x4d061c;
    r41 = DYCallSDK(objc_opt_isKindOfClass, r23, (*DYVal(v8)));
    if ((r41 & 1)) goto label_0x4d0644;
    r42 = DYMsg(r23, @selector(class));
    r43 = DYCallSDK(NSStringFromClass, r42, (*DYVal(v8)));
    r44 = DYMsg(r43, @selector(containsString:), @"StoryProgressContainer");
    if (!r44) goto label_0x4d06c4;

label_0x4d0644: ;
    r45 = DYCallSDK(objc_opt_respondsToSelector, r23, @selector(currentProgressViewFrame));
    if (!(r45 & 1)) goto label_0x4d0684;
    r46 = DYMsg(r23, @selector(currentProgressViewFrame));
    r47 = DYCallSDK(CGRectIsEmpty, r46, @selector(currentProgressViewFrame));
    if ((r47 & 1)) goto label_0x4d0684;
    r48 = DYMsg(r23, @selector(convertRect:toView:), r10, v3);
    r49 = DYCallSDK(CGRectGetMinY, r48, @selector(currentProgressViewFrame), r10);
    if (d9 > 160) goto label_0x4d069c;
    r50 = DYMsg(r23, @selector(bounds));
    r51 = DYMsg(r23, @selector(convertRect:toView:), r10, v3);
    r52 = DYCallSDK(CGRectGetMaxY, r51, @selector(currentProgressViewFrame), r10);

label_0x4d069c: ;
    if (d9 <= 160) goto label_0x4d06c8;
    r53 = DYMsg(r10, @selector(bounds));
    r54 = DYCallSDK(CGRectGetHeight, r53);
    if (d9 > (160 + d15)) goto label_0x4d06e4;
    goto label_0x4d06c8;

label_0x4d06c4: ;
    if ((0 + 1) < r44) goto label_0x4d0450;
    r55 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (r55) goto label_0x4d043c;
    if (d9 <= 160) goto label_0x4d0704;
    goto label_0x4d0728;
    r56 = DYMsg(r10, @selector(bounds));
    r57 = DYCallSDK(CGRectGetHeight, r56, &local_0x90, &local_0x150);
    if (160 <= 300) goto label_0x4d0758;
    r58 = hook_or_fn_0x02cef0(r43, &local_0x90, &local_0x150);
    r59 = DYCallSDK(CGRectGetMaxY, r58, &local_0x90, &local_0x150);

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
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, g_data_0x891280);
    if (!(r2 & 1)) goto label_0x4d0850;
    if (!g_data_0x891288) goto label_0x4d07cc;
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, g_data_0x891288);
    if (!(r3 & 1)) goto label_0x4d07cc;
    goto label_0x4d0854;

label_0x4d07cc: ;
    if (!g_data_0x891298) goto label_0x4d07e8;
    r4 = DYMsg(r1, @selector(conformsToProtocol:), g_data_0x891298);
    if (!(r4 & 1)) goto label_0x4d07e8;
    goto label_0x4d0854;

label_0x4d07e8: ;
    if (!g_data_0x8912a0) goto label_0x4d07fc;
    r5 = DYMsg(r1, @selector(conformsToProtocol:), g_data_0x8912a0);
    if ((r5 & 1)) goto label_0x4d0844;
    r6 = DYMsg(r1, @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6, g_data_0x8912a0);
    r8 = DYMsg(r7, @selector(containsString:), @"Description");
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
    r10 = DYCallSDK(dispatch_once, 0x8912a8, __global_block_0x4d0ff4);
    goto label_0x4d0788;

label_0x4d07fc: ;
label_0x4d084c: ;
label_0x4d0854: ;
    return (DYVal)DYVal();
}

// [0x4d0880..0x4d08fc] // Keys: DYInsDescriptionAlpha
DYVal hook_or_fn_0x4d0880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    return ((0x4d08b0 + (DYVal(0x5c240e)[arg1] << 2)))(arg0, arg1, arg2, arg3);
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
    if (!DYCallSDK(NSClassFromString, @"AWERiskNoticeView")) goto label_0x4d0a24;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r2) goto label_0x4d0a04;

label_0x4d096c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4d097c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4d097c: ;
    r4 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWERiskNoticeView"));
    if ((r4 & 1)) goto label_0x4d0a38;
    r5 = DYMsg(v8[0], @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r6) goto label_0x4d09e4;

label_0x4d09b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d09c0;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWERiskNoticeView"));
    if ((r8 & 1)) goto label_0x4d0a2c;
    if ((0 + 1) < r6) goto label_0x4d09b4;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r9) goto label_0x4d09b0;
    if ((0 + 1) < r2) goto label_0x4d0970;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r10) goto label_0x4d096c;

label_0x4d0a04: ;
    goto label_0x4d0a38;

label_0x4d0a0c: ;
    goto label_0x4d0a3c;

label_0x4d0a18: ;
    goto label_0x4d0a3c;

label_0x4d0a24: ;
    goto label_0x4d0a3c;
    if (stack_chk_guard != v8) goto label_0x4d0a58;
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
    r1 = DYMsg(arg0, @selector(viewWithTag:), 0x2289);
    if (!r1) goto label_0x4d0acc;
    r2 = hook_or_fn_0x4cf84c(arg0, 0x2289);
    if (!r2) goto label_0x4d0a80;
    goto label_0x4d0ad0;

label_0x4d0ad0: ;
    r3 = hook_or_fn_0x4cf84c(arg0);
    if (!r3) goto label_0x4d0b00;
    r4 = DYMsg(r3, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    goto label_0x4d0b08;

label_0x4d0b00: ;

label_0x4d0b08: ;
    r6 = DYMsg(@"", @selector(containsString:), @"RiskNotice");
    if ((r6 & 1)) goto label_0x4d0b38;
    r7 = DYMsg(@"", @selector(containsString:), @"Disclaimer");
    if ((r7 & 1)) goto label_0x4d0b38;
    r8 = DYMsg(@"", @selector(containsString:), @"Warning");
    if (!(r8 & 1)) goto label_0x4d0b54;

label_0x4d0b38: ;
    return 1;
    r9 = hook_or_fn_0x4d08fc(arg0, 1);
    r10 = DYMsg(r9, @selector(isEqualToString:), @"notice");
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x4d0bf4;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x4d0bf4;
    r3 = hook_or_fn_0x02d268(arg0, arg1, arg2, arg3);
    if (d0 > 0.05) goto label_0x4d0bf4;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, arg1, arg2, arg3);
    if (d0 <= 1) goto label_0x4d0bf4;
    r6 = DYMsg(arg0, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, arg1, arg2, arg3);
    if (d0 <= 1) goto label_0x4d0bf4;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYCallSDK(CGRectGetMinY, r8, arg1, arg2, arg3);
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
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectGetMinY, r1, v30, arg2, arg3);
    r3 = hook_or_fn_0x4d0cd8(arg0, arg0, &local_0x8, &local_0x7);
    if (0 != 1) goto label_0x4d0cac;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetMaxY, arg0, arg0, &local_0x8, &local_0x7);
    return r5;
    r6 = DYMsg(arg0, @selector(bounds));
    return DYCallSDK(CGRectGetMaxY, arg0, arg0, &local_0x8, &local_0x7);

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
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x4d0ebc;

label_0x4d0d28: ;
    if ((*@selector(attributedText)) == (*stack_chk_guard)) goto label_0x4d0d44;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4d0d44: ;
    r4 = DYMsg(v8[0], @selector(isHidden));
    if ((r4 & 1)) goto label_0x4d0ea8;
    r5 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x4d0ea8;
    r6 = hook_or_fn_0x02d268(v8[0]);
    if (d0 > d8) goto label_0x4d0ea8;
    r7 = DYMsg(v8[0], @selector(bounds));
    r8 = DYCallSDK(CGRectIsEmpty, r7);
    if ((r8 & 1)) goto label_0x4d0ea8;
    r9 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x4d0db0;
    r11 = DYMsg(v8[0], @selector(image));

label_0x4d0da4: ;
    goto label_0x4d0e60;

label_0x4d0db0: ;
    r12 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x4d0de8;
    r14 = DYMsg(v8[0], @selector(text));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x4d0e28;
    goto label_0x4d0e58;

label_0x4d0de8: ;
    r16 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(attributedText));
    if (!(r16 & 1)) goto label_0x4d0e98;
    r17 = DYMsg(v8[0], @selector(attributedText));
    r18 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x4d0e94;
    r20 = DYMsg(r17, @selector(length));
    goto label_0x4d0da4;

label_0x4d0e28: ;
    r21 = DYMsg(v8[0], @selector(attributedText));
    r22 = DYMsg(r21, @selector(length));
    if (!(r22 != 0)) goto label_0x4d0e9c;
    r23 = DYMsg(v8[0], @selector(bounds));
    r24 = DYMsg(v8[0], @selector(convertRect:toView:), arg1, v3);
    r25 = DYCallSDK(CGRectGetMaxY, r24, arg1);
    *arg2 = d0;
    *arg3 = 1;
    goto label_0x4d0e9c;
    r26 = hook_or_fn_0x4d0cd8(v8[0], arg1, arg2, arg3);
    if ((0 + 1) < r2) goto label_0x4d0d38;
    r27 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r27) goto label_0x4d0d28;
    if (stack_chk_guard != 1) goto label_0x4d0ed4;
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
    r1 = DYMsg(arg1, @selector(center));
    r2 = DYMsg(arg2, @selector(center));
    if (d8 <= d1) goto label_0x4d0f10;
    goto label_0x4d0f24;
    r3 = DYMsg(arg1, @selector(center));
    r4 = DYMsg(arg2, @selector(center));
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
    if (arg2 > 7) goto label_0x4d0fd8;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x4d0f74;
    goto label_0x4d0fd8;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4d0fd4;

label_0x4d0f94: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4d0fa4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4d0f38((*DYVal(v8))[0], arg1, (arg2 + 1));
    if ((r5 & 1)) goto label_0x4d0fd0;
    if ((0 + 1) < r3) goto label_0x4d0f98;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4d0f94;
    goto label_0x4d0fd4;

label_0x4d0fd0: ;
    if (stack_chk_guard != v8) goto label_0x4d0ff0;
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
    g_data_0x891280 = DYCallSDK(NSClassFromString, @"AWEPlayInteractionLeftElement");
    g_data_0x891288 = DYCallSDK(NSClassFromString, @"AWEPlayInteractionTimestampElement");
    g_data_0x891290 = DYCallSDK(NSClassFromString, @"AWEPlayInteractionDescriptionLabel");
    r1 = DYCallSDK(NSProtocolFromString, @"AWEPlayInteractionAuthorElementProtocol", arg1, arg2, arg3);
    g_data_0x891298 = r1;
    r2 = DYCallSDK(NSProtocolFromString, @"AWEPlayInteractionDescriptionElementProtocol", arg1, arg2, arg3);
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x4d1314;
    if (!DYCallSDK(NSClassFromString, @"AWEElementStackView")) goto label_0x4d1290;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r4 = DYMsg(r3, @selector(connectedScenes));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf0), 16);
    if (!r5) goto label_0x4d11f4;

label_0x4d1120: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4d1134;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x4d1134: ;
    r7 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x4d11dc;
    r9 = DYMsg(v8[0], @selector(windows));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (!r10) goto label_0x4d11cc;

label_0x4d117c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d118c;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x4d118c: ;
    r12 = DYMsg(v8[0], @selector(isHidden));
    if ((r12 & 1)) goto label_0x4d11b4;
    r13 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x4d11b4;
    r14 = hook_or_fn_0x4d1350(v8[0], DYCallSDK(NSClassFromString, @"AWEElementStackView"), r2);
    if ((0 + 1) < r10) goto label_0x4d1180;
    r15 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (r15) goto label_0x4d117c;
    if ((0 + 1) < r5) goto label_0x4d1128;
    r16 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf0), 16);
    if (r16) goto label_0x4d1120;
    if (g_data_0x891268) goto label_0x4d1228;
    r17 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x891268 = r17;
    r18 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x190, 16);
    if (!r18) goto label_0x4d1288;

label_0x4d1244: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x891268))) goto label_0x4d1254;
    r19 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4d1254: ;
    r20 = hook_or_fn_0x4d01f4(v8[0]);
    if (!r20) goto label_0x4d1270;
    r21 = DYMsg(g_data_0x891268, @selector(addObject:), v8[0]);
    if ((0 + 1) < r18) goto label_0x4d1248;
    r22 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x190, 16);
    if (r22) goto label_0x4d1244;

label_0x4d1290: ;
    r23 = hook_or_fn_0x4509b4();
    if ((r23 & 1)) goto label_0x4d1304;
    r24 = hook_or_fn_0x44d0c8(r23);
    if ((r24 & 1)) goto label_0x4d1304;
    r25 = DYMsg(g_data_0x891268, @selector(allObjects));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x110, 16);
    if (!r26) goto label_0x4d1300;

label_0x4d12d0: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d12e0;
    r27 = DYCallSDK(objc_enumerationMutation, r25);
    r28 = hook_or_fn_0x4cf90c((*DYVal(v8))[0]);
    if ((0 + 1) < r26) goto label_0x4d12d4;
    r29 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x110, 16);
    if (r29) goto label_0x4d12d0;

label_0x4d1304: ;
    r30 = hook_or_fn_0x44d0c8();
    if (!r30) goto label_0x4d1334;
    r31 = hook_or_fn_0x487404(r30);
    goto label_0x4d1338;
    if (stack_chk_guard != v8) goto label_0x4d134c;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4d140c);

label_0x4d1334: ;
    r32 = hook_or_fn_0x3db7e4();
    if (stack_chk_guard != v8) goto label_0x4d134c;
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x4d13f0;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x4d13f0;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r3 & 1)) goto label_0x4d13a0;
    r4 = DYMsg(arg2, @selector(addObject:), arg0);
    goto label_0x4d13f0;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x4d13ec;

label_0x4d13bc: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x4d13cc;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4d1350((*DYVal(v8))[0], arg1, arg2);
    if ((0 + 1) < r6) goto label_0x4d13c0;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x4d13bc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4d1408;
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
    r3 = DYMsg(r2, @selector(defaultValue));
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
    r2 = DYMsg(r1, @selector(conformsToProtocol:), g_data_0x8912c0);
    if (!(r2 & 1)) goto label_0x4d1888;
    goto label_0x4d18a8;

label_0x4d1888: ;
    if (!g_data_0x8912c8) goto label_0x4d18a4;
    r3 = DYMsg(r1, @selector(conformsToProtocol:), g_data_0x8912c8);
    if (!(r3 & 1)) goto label_0x4d18a4;
    goto label_0x4d18a8;

label_0x4d18a4: ;
    return 0;

label_0x4d18bc: ;
    r4 = DYCallSDK(dispatch_once, 0x8912d0, __global_block_0x4d1ac8);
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
    r1 = DKPrefBool(((arg1 == 1) ? DYVal(@"DYInsLongPressCopyNickname" ) : DYVal(@"DYInsLongPressCopyDescription")), arg1, arg2, arg3);
    if (!r1) goto label_0x4d194c;
    r2 = hook_or_fn_0x4cf84c(arg0, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, r2, @selector(model), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4d1954;
    r4 = DYMsg(r2, @selector(model));
    goto label_0x4d1958;

label_0x4d194c: ;
    goto label_0x4d1a8c;

label_0x4d1954: ;

label_0x4d1958: ;
    if (g_data_0x88bd28) goto label_0x4d1978;
    g_data_0x88bd28 = DYCallSDK(objc_getClass, "AWEAwemeModel");
    r5 = DYCallSDK(objc_opt_isKindOfClass, 0, DYCallSDK(objc_getClass, "AWEAwemeModel"));
    if (!(r5 & 1)) goto label_0x4d19e0;
    if (arg1 != 1) goto label_0x4d19e8;
    r6 = DYMsg(0, @selector(author));
    r7 = DYMsg(r6, @selector(nickname));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x4d1a7c;
    r9 = DYMsg(@"@", @selector(stringByAppendingString:), r7);
    goto label_0x4d1a80;

label_0x4d19e0: ;
    goto label_0x4d1a84;

label_0x4d19e8: ;
    r10 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(descriptionString));
    if (!(r10 & 1)) goto label_0x4d1a14;
    r11 = DYMsg(0, @selector(descriptionString));
    goto label_0x4d1a1c;

label_0x4d1a18: ;
    r12 = DYMsg(0, @selector(length));
    if (r12) goto label_0x4d1a68;
    r13 = DYMsg(0, @selector(valueForKey:), @"desc");
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, @"desc");
    if (!(r15 & 1)) goto label_0x4d1a64;
    r16 = DYMsg(r13, @selector(length));
    goto label_0x4d1a80;

label_0x4d1a7c: ;
    return 0;
    if (w1 != 1) goto label_0x4d1ac4;
    r17 = DYCallSDK(objc_begin_catch, 0);
    r18 = DYCallSDK(objc_end_catch, r17);
    goto label_0x4d1a68;
    if (w1 != 1) goto label_0x4d1ac4;
    r19 = DYCallSDK(objc_begin_catch, r18);
    r20 = DYCallSDK(objc_end_catch, r19);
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
    r1 = DYCallSDK(NSProtocolFromString, @"AWEPlayInteractionAuthorElementProtocol", arg1, arg2, arg3);
    g_data_0x8912c0 = r1;
    r2 = DYCallSDK(NSProtocolFromString, @"AWEPlayInteractionDescriptionElementProtocol", arg1, arg2, arg3);
    g_data_0x8912c8 = r2;
    return g_data_0x8912c8;
}

// [0x4d1b60..0x4d1b8c] // GlobalBlock struct @ 0x7505f8 | Refs: DKInfoCopyHandler
DYVal __global_block_invoke_0x4d1b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DKInfoCopyHandler"), @selector(new));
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
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, g_data_0x8912d8, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4d1eb8;
    r5 = DYMsg(arg0[0x20], @selector(viewIfLoaded));
    r6 = DYMsg(r2, @selector(isDescendantOfView:), r5);
    if (!(r6 & 1)) goto label_0x4d1eb4;
    r7 = DYCallSDK(object_getClass, r3, g_data_0x8912d8, r5, arg3);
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
    return DYMsg(arg0[0x20], @selector(commentButtonClicked:), 0);
}

// [0x4d1f34..0x4d1f44]
DYVal hook_or_fn_0x4d1f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(dismiss), arg2, arg3);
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
    r10 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, r10);
    if (!(r11 & 1)) goto label_0x4d2324;
    r12 = hook_or_fn_0x4ce8c4(r1, @selector(videoViewController));
    if (r12 != arg0) goto label_0x4d2368;
    r13 = DYMsg(arg0, @selector(viewIfLoaded));
    r14 = DYMsg(r1, @selector(viewIfLoaded));
    r15 = DYMsg(r13, @selector(isDescendantOfView:), r14);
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
    r18 = DYMsg(r1, @selector(viewIfLoaded));
    if (!r18) goto label_0x4d2450;
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r18);
    r20 = DYMsg(r19, @selector(count));
    if (0 >= r20) goto label_0x4d2464;
    if (0 > 0x1ff) goto label_0x4d2464;
    r21 = DYMsg(r19, @selector(objectAtIndexedSubscript:), 0);
    r22 = hook_or_fn_0x4d25e4(r21, r1, r7);
    if (!r22) goto label_0x4d2400;
    if (!0) goto label_0x4d23f4;
    if (0 != r21) goto label_0x4d2458;
    r23 = DYMsg(r19, @selector(count));
    r24 = DYMsg(r21, @selector(subviews));
    r25 = DYMsg(r24, @selector(count));
    if ((r25 + r23) > 0x200) goto label_0x4d2458;
    r26 = DYMsg(r21, @selector(subviews));
    r27 = DYMsg(r19, @selector(addObjectsFromArray:), r26);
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
    r1 = DYMsg(objc_getClass("UIResponder"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!((cond != 0) ? DYVal(arg0 ) : DYVal(0))) goto label_0x4d2590;

label_0x4d2518: ;
    if (0 > 31) goto label_0x4d2590;
    r3 = DYCallSDK(objc_opt_isKindOfClass, ((cond != 0) ? DYVal(arg0 ) : DYVal(0)), g_data_0x8912f0);
    if ((r3 & 1)) goto label_0x4d25c8;
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, ((cond != 0) ? DYVal(arg0 ) : DYVal(0)), r4);
    if (!(r5 & 1)) goto label_0x4d2570;
    if (!((cond != 0) ? DYVal(arg0 ) : DYVal(0))) goto label_0x4d2570;

label_0x4d2548: ;
    r6 = DYCallSDK(objc_opt_isKindOfClass, ((cond != 0) ? DYVal(arg0 ) : DYVal(0)), g_data_0x8912f0);
    if ((r6 & 1)) goto label_0x4d25d0;
    r7 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(0)), @selector(parentViewController));
    if (r7) goto label_0x4d2548;

label_0x4d2570: ;
    r8 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(0)), @selector(nextResponder));
    if (r8) goto label_0x4d2518;

label_0x4d2590: ;
    r9 = hook_or_fn_0x4ce8c4(arg0, @selector(delegate));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r9, g_data_0x8912f0);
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
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, g_data_0x8912f8, arg2, v30);
    if (!(r1 & 1)) goto label_0x4d2650;
    r2 = DYMsg(arg1, @selector(viewIfLoaded));
    r3 = DYMsg(arg0, @selector(isDescendantOfView:), r2);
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
    return DYMsg(arg0[0x20], @selector(onCommentButtonClicked));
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
    r1 = DYMsg(g_data_0x891320, @selector(addObject:), arg0);
    return hook_or_fn_0x4d28e0(arg0, arg1, arg0, arg3);
}

// [0x4d27e4..0x4d281c]
DYVal hook_or_fn_0x4d27e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891338)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4d28b8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4d2814;
    return DYMsg(arg0, @selector(setNeedsLayout));

label_0x4d2814: ;
    return v0;
}

// [0x4d281c..0x4d28b8]
DYVal hook_or_fn_0x4d281c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v30;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(remainTime));
    r2 = DYMsg(r1, @selector(intrinsicContentSize));
    r3 = (g_data_0x891348)(arg0, arg1, v30, arg3);
    r4 = hook_or_fn_0x4d28b8(r3, arg1, v30, arg3);
    if (!r4) goto label_0x4d28b0;
    r5 = DYMsg(arg0, @selector(remainTime));
    r6 = DYMsg(r5, @selector(intrinsicContentSize));
    if (d9 == d8) goto label_0x4d28b0;
    r7 = DYMsg(arg0, @selector(superview));
    r8 = DYMsg(r7, @selector(setNeedsLayout));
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
    r3 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r4 = DYMsg(r3, @selector(syncing));
    if ((r4 & 1)) goto label_0x4d2fd4;
    r5 = DYMsg(objc_getClass("DKListenHitLayer"), @selector(layerInHost:create:), arg0, 1);
    r6 = DYMsg(arg0, @selector(subviews));
    r7 = DYMsg(r6, @selector(lastObject));
    if (r7 == r5) goto label_0x4d2990;
    r8 = DYMsg(arg0, @selector(addSubview:), r5);

label_0x4d2990: ;
    r9 = DYMsg(r5, @selector(removeAllRegions));
    r10 = DKPrefBool(@"DYInsListenFeedGlassClear");
    r11 = DYMsg(r3, @selector(beginWithClear:style:), r10, 0);
    r12 = DYMsg(arg0, @selector(topStackView));
    r13 = DYMsg(arg0, @selector(topRightStackView));
    r14 = DYMsg(arg0, @selector(bottomStackView));
    r15 = DYMsg(r3, @selector(pinGlassFor:in:shape:radius:interactive:constraints:), r12, r12, 0, 1, &local_0x178, v7);
    r16 = DYMsg(r12, @selector(arrangedSubviews));
    r17 = DYMsg(r5, @selector(addRegionForGlass:targets:), r15, r16);
    r18 = DYMsg(r13, @selector(arrangedSubviews));
    r19 = DYMsg(r18, @selector(lastObject));
    r20 = DYMsg(r13, @selector(arrangedSubviews));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x2d0, 16);
    if (!r21) goto label_0x4d2b80;

label_0x4d2ae8: ;

label_0x4d2aec: ;
    if ((*DYVal(v8)) == g_data_0x4d362c) goto label_0x4d2afc;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x4d2afc: ;
    r23 = DYMsg(r3, @selector(clearBackingOfView:), v8[0]);
    r24 = hook_or_fn_0x4d575c(v8[0], 1, v8[0]);
    r25 = hook_or_fn_0x4d3788(r3, v8[0], v8[0]);
    r26 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2c8, 1);
    r27 = DYMsg(r5, @selector(addRegionForGlass:targets:), r25, r26);
    if ((0 + 1) < r21) goto label_0x4d2aec;
    r28 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x2d0, 16);
    if (r28) goto label_0x4d2ae8;
    if (!r19) goto label_0x4d2bd8;
    r29 = DYMsg(r13, @selector(layoutIfNeeded));
    r30 = hook_or_fn_0x02cef0(r13, v8[0], &local_0x130, &local_0x2d0);
    r31 = DYCallSDK(CGRectGetMinX, r30, v8[0], &local_0x130, &local_0x2d0);
    r32 = DYMsg(r19, @selector(frame));
    r33 = DYCallSDK(CGRectGetMidX, r32, v8[0], &local_0x130, &local_0x2d0);
    r34 = DYMsg(arg0, @selector(bounds));
    r35 = DYCallSDK(CGRectGetWidth, r34, v8[0], &local_0x130, &local_0x2d0);
    r36 = DYCallSDK(CGAffineTransformMakeTranslation, r35, v8[0], &local_0x130, &local_0x2d0);
    r37 = hook_or_fn_0x02cf4c(r13, &local_0x240, &local_0x130, &local_0x2d0);

label_0x4d2bd8: ;
    r38 = DYMsg(arg0, @selector(rewindButton));
    r39 = DYMsg(arg0, @selector(forwardButton));
    r40 = DYMsg(r14, @selector(arrangedSubviews));
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x240, 16);
    if (!r41) goto label_0x4d2ce0;

label_0x4d2c38: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d2c48;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x4d2c48: ;
    if (v8[0] == v8) goto label_0x4d2cc4;
    r43 = DYMsg(v0, @selector(playButton));
    if (v8[0] == r43) goto label_0x4d2cc4;
    r44 = hook_or_fn_0x4d3788(r3, v8[0]);
    r45 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x238, 1);
    r46 = DYMsg(r5, @selector(addRegionForGlass:targets:), r44, r45);
    if ((0 + 1) < r41) goto label_0x4d2c3c;
    r47 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x240, 16);
    if (r47) goto label_0x4d2c38;
    r48 = DYMsg(r40, @selector(superview));
    if (r48 != r14) goto label_0x4d2d20;
    r49 = DYMsg(r39, @selector(superview));
    if (r49 == r14) goto label_0x4d3138;

label_0x4d2d24: ;
    r50 = DYMsg(v0, @selector(fastModeStackView));
    r51 = DYMsg(r50, @selector(subviews));
    r52 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1a0, 16);
    if (!r52) goto label_0x4d2e44;

label_0x4d2d60: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d2d70;
    r53 = DYCallSDK(objc_enumerationMutation, r51);

label_0x4d2d70: ;
    r54 = DYMsg(r50, @selector(arrangedSubviews));
    r55 = DYMsg(r54, @selector(containsObject:), v8[0]);
    if (!r55) goto label_0x4d2d9c;
    goto label_0x4d2e24;

label_0x4d2d9c: ;
    r56 = DYMsg(v8[0], @selector(layer));
    r57 = DYMsg(r56, @selector(cornerRadius));
    if (d8 <= 0.0) goto label_0x4d2e28;
    r58 = DYMsg(r3, @selector(clearBackingOfView:), v8[0]);
    r59 = DYMsg(v8[0], @selector(layer));
    r60 = DYMsg(r59, @selector(cornerRadius));
    r61 = DYMsg(r3, @selector(pinGlassFor:in:shape:radius:interactive:constraints:), v8[0], r50, 0, 0, &local_0x48, v7);

label_0x4d2e24: ;
    if ((0 + 1) < r52) goto label_0x4d2d64;
    r62 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1a0, 16);
    if (r62) goto label_0x4d2d60;
    r63 = DYMsg(r39, @selector(progressView));
    r64 = DYCallSDK(objc_opt_isKindOfClass, r63, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    if (!(r64 & 1)) goto label_0x4d2fc4;
    r65 = DYMsg(r39, @selector(progressView));
    r66 = DYMsg(r65, @selector(progressCenterYView));
    r67 = DYMsg(r66, @selector(superview));
    if (r67 != r65) goto label_0x4d2fbc;
    r68 = DYMsg(r39, @selector(topStackView));
    r69 = hook_or_fn_0x02cef0(r68, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r70 = DYCallSDK(CGRectGetMidY, r69, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r71 = DYMsg(r39, @selector(bottomStackView));
    r72 = hook_or_fn_0x02cef0(r71, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r73 = DYCallSDK(CGRectGetMidY, r72, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r74 = hook_or_fn_0x02cef0(r65, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r75 = DYCallSDK(CGRectGetMinY, r74, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x70, &local_0x1a0);
    r76 = hook_or_fn_0x4d3248(r65, 1, &local_0x70, &local_0x1a0);
    r77 = DYMsg(r65, @selector(progressSlider));
    r78 = DYMsg(r3, @selector(pinGlassFor:in:shape:radius:interactive:constraints:), r77, r65, 0, 0, &local_0x2d0, v7);
    r79 = DYMsg(r3, @selector(end));

label_0x4d2fd4: ;
    goto label_0x4d3118;
    r80 = DYMsg(r65[0xd28], @selector(storeForOwner:create:), r39, 0);
    if (!r80) goto label_0x4d3114;
    r81 = DYMsg(r65[0xd28], @selector(removeStoreForOwner:), r39);
    r82 = DYMsg(r5[0xf0], @selector(removeFromHost:), r39);
    r83 = DYMsg(r39, @selector(topRightStackView));
    r84 = hook_or_fn_0x02cf4c(r83, &local_0x2d0, r39, 0);
    r85 = DYMsg(r39, @selector(topRightStackView));
    r86 = DYMsg(r85, @selector(arrangedSubviews));
    r87 = DYMsg(r86, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x2d0, 16);
    if (!r87) goto label_0x4d30cc;

label_0x4d3090: ;

label_0x4d3094: ;
    if ((*DYVal(v8)) == DYVal(CGAffineTransformIdentity)) goto label_0x4d30a4;
    r88 = DYCallSDK(objc_enumerationMutation, r86);

label_0x4d30a4: ;
    r89 = hook_or_fn_0x4d575c(v8[0], 0);
    if ((0 + 1) < r87) goto label_0x4d3094;
    r90 = DYMsg(r86, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x2d0, 16);
    if (r90) goto label_0x4d3090;
    r91 = DYMsg(r39, @selector(progressView));
    r92 = DYCallSDK(objc_opt_isKindOfClass, r91, DYCallSDK(objc_getClass, "AWEListenFeedSideLabelProgressViewV2"), &local_0x240, &local_0x2d0);
    if (!(r92 & 1)) goto label_0x4d3114;
    r93 = DYMsg(r39, @selector(progressView));
    r94 = hook_or_fn_0x4d3248(r93, 0, &local_0x240, &local_0x2d0);

label_0x4d3114: ;

label_0x4d3118: ;
    if (stack_chk_guard != v8) goto label_0x4d3244;
    return r39;

label_0x4d3138: ;
    r95 = DYMsg(v0, @selector(playButton));
    r96 = DYMsg(r95, @selector(superview));
    if (r96 != r92) goto label_0x4d2d24;
    r97 = DYMsg(DYVal(CGAffineTransformIdentity), @selector(playButton));
    r98 = DYMsg(r93, @selector(pinGlassFor:in:shape:radius:interactive:constraints:), r97, r92, 0, 1, &local_0xb8, v7);
    r99 = DYMsg(DYVal(CGAffineTransformIdentity), @selector(playButton));
    r100 = DYMsg(r51[0xc48], @selector(arrayWithObjects:count:), &local_0x220, 3);
    r101 = DYMsg(r5, @selector(addRegionForGlass:targets:), r98, r100);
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
    r1 = DYMsg(arg0, @selector(constraints));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r2) goto label_0x4d3384;

label_0x4d32a0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4d32b0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4d32b0: ;
    r4 = DYMsg(v8[0], @selector(firstItem));
    r5 = DYMsg(arg0, @selector(currentTime));
    if (r4 == r5) goto label_0x4d32e8;
    goto label_0x4d3310;
    r6 = DYMsg(v8[0], @selector(firstAttribute));
    if (v27 != 1) goto label_0x4d3310;
    r7 = hook_or_fn_0x4d3d70(v8[0]);
    goto label_0x4d3368;

label_0x4d3310: ;
    r8 = DYMsg(v8[0], @selector(firstItem));
    r9 = DYMsg(arg0, @selector(remainTime));
    if (r8 == r9) goto label_0x4d3344;
    goto label_0x4d3368;
    r10 = DYMsg(v8[0], @selector(firstAttribute));
    if (v27 != 2) goto label_0x4d3368;
    r11 = hook_or_fn_0x4d3d70(v8[0]);
    if ((0 + 1) < r2) goto label_0x4d32a4;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r12) goto label_0x4d32a0;
    goto label_0x4d338c;

label_0x4d3384: ;
    r13 = DYMsg(arg0, @selector(remainTime));
    r14 = DYMsg(r13, @selector(intrinsicContentSize));
    r15 = DYMsg(arg0, @selector(constraints));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r16) goto label_0x4d360c;

label_0x4d33ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d33fc;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x4d33fc: ;
    r18 = DYMsg(v8[0], @selector(firstItem));
    r19 = DYMsg(v8[0], @selector(firstAttribute));
    r20 = DYMsg(arg0, @selector(progressCenterYView));
    if (r18 == r20) goto label_0x4d3494;
    r21 = DYMsg(arg0, @selector(currentTime));
    if (r18 == r21) goto label_0x4d34a4;
    r22 = DYMsg(arg0, @selector(remainTime));
    if (r18 == r22) goto label_0x4d34b0;

label_0x4d3474: ;
    r23 = DYMsg(arg0, @selector(progressSlider));
    if (r18 == r23) goto label_0x4d35a4;
    goto label_0x4d35c4;

label_0x4d3494: ;
    goto label_0x4d34c8;
    if (r19 != 3) goto label_0x4d3474;

label_0x4d34b0: ;
    r24 = DYMsg(r18, @selector(intrinsicContentSize));

label_0x4d34c8: ;
    r25 = DYMsg(v0, @selector(numberWithDouble:), d0);
    r26 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bd30);
    if (!r26) goto label_0x4d3518;
    goto label_0x4d354c;

label_0x4d3518: ;
    if (!((arg1 != 0) ? DYVal(r25 ) : DYVal(0))) goto label_0x4d3580;
    r27 = DYMsg(v8[0], @selector(constant));
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r29 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd30, r28, 1);

label_0x4d354c: ;
    r30 = DYMsg(v0, @selector(doubleValue));
    r31 = DYMsg(v8[0], @selector(constant));
    if (d0 == d11) goto label_0x4d356c;
    r32 = DYMsg(v8[0], @selector(setConstant:), v2);

label_0x4d356c: ;
    if (!0) goto label_0x4d3584;
    r33 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd30, 0, 1);
    goto label_0x4d3584;

label_0x4d3580: ;
    if ((0 + 1) < r16) goto label_0x4d33f0;
    goto label_0x4d35fc;

label_0x4d35a4: ;
    if (0 != 1) goto label_0x4d35c4;
    goto label_0x4d34c8;

label_0x4d35c4: ;
    r34 = DYMsg(arg0, @selector(progressSlider));
    if (r18 != r34) goto label_0x4d3590;
    if (0 != 2) goto label_0x4d3594;
    goto label_0x4d34c8;
    r35 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r35) goto label_0x4d33ec;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4d3628;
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
    r1 = DYMsg(arg1, @selector(leadingAnchor));
    r2 = DYMsg(arg0[0x20], @selector(leadingAnchor));
    r3 = DYMsg(r1, @selector(constraintEqualToAnchor:constant:), r2, arg3);
    r4 = DYMsg(arg1, @selector(trailingAnchor));
    r5 = DYMsg(arg0[0x20], @selector(trailingAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:constant:), r5, arg3);
    r7 = DYMsg(arg1, @selector(centerYAnchor));
    r8 = DYMsg(arg0[0x20], @selector(centerYAnchor));
    r9 = DYMsg(r7, @selector(constraintEqualToAnchor:), r8);
    r10 = DYMsg(arg1, @selector(heightAnchor));
    r11 = DYMsg(r10, @selector(constraintEqualToConstant:), r8);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4d3784;
    return r12;

label_0x4d3784: ;
    return (DYVal)DYVal();
}

// [0x4d3788..0x4d3818]
DYVal hook_or_fn_0x4d3788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v7;
    r1 = DYMsg(arg0, @selector(pinGlassFor:in:shape:radius:interactive:constraints:), arg1, arg1, 0, 1, &local_0x0, v7);
    return r1;
}

// [0x4d3818..0x4d3974] // Refs: NSArray
DYVal hook_or_fn_0x4d3818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(leadingAnchor));
    r2 = DYMsg(arg0[0x20], @selector(centerXAnchor));
    r3 = DYMsg(r1, @selector(constraintEqualToAnchor:constant:), r2, arg3);
    r4 = DYMsg(arg1, @selector(trailingAnchor));
    r5 = DYMsg(arg0[0x28], @selector(centerXAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:constant:), r5, arg3);
    r7 = DYMsg(arg1, @selector(centerYAnchor));
    r8 = DYMsg(arg0[0x30], @selector(centerYAnchor));
    r9 = DYMsg(r7, @selector(constraintEqualToAnchor:), r8);
    r10 = DYMsg(arg1, @selector(heightAnchor));
    r11 = DYMsg(r10, @selector(constraintEqualToConstant:), r8);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4d3970;
    return r12;

label_0x4d3970: ;
    return (DYVal)DYVal();
}

// [0x4d3974..0x4d3ad4] // Refs: NSArray
DYVal hook_or_fn_0x4d3974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(topAnchor));
    r2 = DYMsg(arg0[0x20], @selector(topAnchor));
    r3 = DYMsg(r1, @selector(constraintEqualToAnchor:), r2);
    r4 = DYMsg(arg1, @selector(leadingAnchor));
    r5 = DYMsg(arg0[0x20], @selector(leadingAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:), r5);
    r7 = DYMsg(arg1, @selector(trailingAnchor));
    r8 = DYMsg(arg0[0x20], @selector(trailingAnchor));
    r9 = DYMsg(r7, @selector(constraintEqualToAnchor:), r8);
    r10 = DYMsg(arg1, @selector(bottomAnchor));
    r11 = DYMsg(arg0[0x20], @selector(bottomAnchor));
    r12 = DYMsg(r10, @selector(constraintEqualToAnchor:), r11);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4d3ad0;
    return r13;

label_0x4d3ad0: ;
    return (DYVal)DYVal();
}

// [0x4d3ad4..0x4d3c28] // Refs: NSArray
DYVal hook_or_fn_0x4d3ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(leadingAnchor));
    r2 = DYMsg(arg0[0x20], @selector(leadingAnchor));
    r3 = DYMsg(r1, @selector(constraintEqualToAnchor:constant:), r2, arg3);
    r4 = DYMsg(arg1, @selector(trailingAnchor));
    r5 = DYMsg(arg0[0x20], @selector(trailingAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:constant:), r5, arg3);
    r7 = DYMsg(arg1, @selector(centerYAnchor));
    r8 = DYMsg(arg0[0x28], @selector(centerYAnchor));
    r9 = DYMsg(r7, @selector(constraintEqualToAnchor:), r8);
    r10 = DYMsg(arg1, @selector(heightAnchor));
    r11 = DYMsg(r10, @selector(constraintEqualToConstant:), r8);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4d3c24;
    return r12;

label_0x4d3c24: ;
    return (DYVal)DYVal();
}

// [0x4d3c28..0x4d3d70] // Refs: NSArray
DYVal hook_or_fn_0x4d3c28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(centerXAnchor));
    r2 = DYMsg(arg0[0x20], @selector(centerXAnchor));
    r3 = DYMsg(r1, @selector(constraintEqualToAnchor:), r2);
    r4 = DYMsg(arg1, @selector(centerYAnchor));
    r5 = DYMsg(arg0[0x20], @selector(centerYAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:), r5);
    r7 = DYMsg(arg1, @selector(widthAnchor));
    r8 = DYMsg(r7, @selector(constraintEqualToConstant:), r5);
    r9 = DYMsg(arg1, @selector(heightAnchor));
    r10 = DYMsg(r9, @selector(constraintEqualToConstant:), r5);
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4d3d6c;
    return r11;

label_0x4d3d6c: ;
    return (DYVal)DYVal();
}

// [0x4d3d70..0x4d3dc4]
DYVal hook_or_fn_0x4d3d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd30, arg2, arg3);
    if (!r1) goto label_0x4d3da8;
    r2 = DYMsg(r1, @selector(doubleValue));
    goto label_0x4d3db0;

label_0x4d3da8: ;
    r3 = DYMsg(arg0, @selector(constant));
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
    r2 = DYMsg(arg0, @selector(contentView));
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
    r2 = DYMsg(arg0, @selector(contentView));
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
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 0.0);
    goto label_0x4d4468;

label_0x4d4464: ;

label_0x4d4468: ;
    r7 = DYCallSDK(objc_setAssociatedObject, r2, 0x88bf5f, 0, 1);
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
    r3 = DYMsg(g_data_0x891378, @selector(addObject:), arg0);
    r4 = hook_or_fn_0x4d4664(r2, 26, arg0, 0);
    if (r4) goto label_0x4d456c;
    goto label_0x4d4578;

label_0x4d4564: ;
    r5 = hook_or_fn_0x4d4664();
    if (!(r5 & 1)) goto label_0x4d4578;
    r6 = DYMsg(arg0, @selector(bounds));
    r7 = DYCallSDK(CGRectIsEmpty, r6);
    if (!r7) goto label_0x4d4584;
    r8 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(removeStoreForOwner:), arg0);
    goto label_0x4d4654;

label_0x4d4584: ;
    r9 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r10 = DYMsg(r9, @selector(syncing));
    if ((r10 & 1)) goto label_0x4d4650;
    r11 = DYMsg(arg0, @selector(bounds));
    r12 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5f, arg0, 1);
    r13 = DYMsg(r12, @selector(doubleValue));
    r14 = DKPrefBool(@"DYInsChatUnreadTipGlass", 0x88bf5f, arg0, 1);
    if (!r14) goto label_0x4d45e8;
    r15 = DKPrefBool(@"DYInsChatUnreadTipGlassClear", 0x88bf5f, arg0, 1);
    goto label_0x4d45ec;

label_0x4d45e8: ;
    r16 = hook_or_fn_0x4e4c24();
    r17 = hook_or_fn_0x501eb0(r2);
    r18 = DYMsg(r9, @selector(beginWithClear:style:), r16, r17);
    r19 = DYMsg(arg0, @selector(shapeLayer));
    r20 = DYMsg(r9, @selector(clearFillOfShapeLayer:), r19);
    r21 = DYMsg(r9, @selector(clearShadowOfView:), arg0);
    r22 = DYCallSDK(CGRectGetHeight, r21, arg0, r17);
    r23 = DYMsg(r9, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), arg0, arg0, 0, 1, 0, v7, v8);
    r24 = DYMsg(r9, @selector(end));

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
    r1 = DYMsg(gestureRecognizer, @selector(view));
    r2 = DYMsg(gestureRecognizer, @selector(view));
    r3 = hook_or_fn_0x4d1834(r2, gestureRecognizer, shouldReceiveTouch);
    r4 = hook_or_fn_0x4d18d4(r1, r3, gestureRecognizer, shouldReceiveTouch);
    return (r4 != 0);
}

// [0x4d15e4..0x4d16c0]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(id)shouldBeRequiredToFailByGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r1, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    if (!(r2 & 1)) goto label_0x4d168c;
    r3 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    if (!r3) goto label_0x4d1694;
    r4 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    r5 = DYMsg(gestureRecognizer, @selector(view));
    if (r4 == r5) goto label_0x4d169c;
    r6 = DYMsg(gestureRecognizer, @selector(view));
    r7 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    r8 = DYMsg(r6, @selector(isDescendantOfView:), r7);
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
    r1 = DYMsg(handleLongPress, @selector(state));
    if (r1 != 1) goto label_0x4d1828;
    r2 = DYMsg(handleLongPress, @selector(view));
    r3 = hook_or_fn_0x4d1834(r2, handleLongPress);
    r4 = hook_or_fn_0x4d18d4(r2, r3, handleLongPress);
    if (!r4) goto label_0x4d1820;
    r5 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r6 = DYMsg(r5, @selector(setString:), r4);
    r7 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r8 = DYMsg(r7, @selector(impactOccurred));
    r9 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r10 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r11 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"doc.on.doc", r10);
    r12 = DYMsg(r9, @selector(setIcon:), r11);
    r13 = DYMsg(r9, @selector(setTitle:), ((r3 == 1) ? DYVal(@"已复制用户名" ) : DYVal(@"已复制文案")));
    r14 = DYMsg(r9, @selector(setSubtitle:), r4);
    r15 = DYMsg(r9, @selector(setTone:), 2);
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
    r1 = DYCallSDK(dispatch_once, 0x8912b8, __global_block_0x4d1b60);
    goto label_0x4d1b30;
    return (id)DYVal();
}

@end
