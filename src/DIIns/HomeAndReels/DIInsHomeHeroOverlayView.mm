// ============================================================================
//  DIInsHomeHeroOverlayView.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeHeroOverlayView : UIView <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x8881a8 | Instance Size: 232 bytes
//  Members   : 28 ivars, 29 properties, 75 methods, 21 helper/hook funcs
//  Pref Keys : DYInsAutoPlayNext, DYInsXStyleHideTopRight
//  Class Refs: AVPlayer, AVPlayerItem, AVPlayerLayer, AWEFeedDoubleColumnListDataController, AWEHotListDataController, AWEShareService, CAGradientLayer, CATransaction (+22 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x411f2c..0x412050]
DYVal hook_or_fn_0x411f2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal v0, v30;
    if (!*(arg0 + 0x28)) goto label_0x412048;
    if (!*(arg0 + 0x30)) goto label_0x412048;
    r1 = DYMsg(arg0[0x20], @selector(isAlbum));
    if (!r1) goto label_0x411f84;
    r2 = DYMsg(arg0[0x20], @selector(musicPlayURLs));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x412048;
    r4 = DYMsg(*(arg0 + 0x28), @selector(userPaused));
    r5 = DYMsg(*(arg0 + 0x28), @selector(setUserPaused:), arg2);
    r6 = DYMsg(*(arg0 + 0x28), @selector(sharedPlayer));
    r7 = DYMsg(*(arg0 + 0x28), @selector(userPaused));
    r8 = hook_or_fn_0x4128f8(*(arg0 + 0x28), v30, arg2, arg3);
    r9 = DYCallSDK(dispatch_async, r8, &local_0x0, arg2, arg3);
    r10 = DYMsg(*(arg0 + 0x28), @selector(userPaused));
    r11 = DYMsg(*(arg0 + 0x28), @selector(heroMuted));
    r12 = DYMsg(*(arg0 + 0x30), @selector(showPausedIndicator:muted:), r10, r11);

label_0x412048: ;
    return v0;

label_0x411f84: ;
    return (DYVal)DYVal();
}

// [0x412050..0x412108]
DYVal hook_or_fn_0x412050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x412100;
    if (!*(arg0 + 0x28)) goto label_0x412100;
    r1 = DYMsg(*(arg0 + 0x20), @selector(heroMuted));
    r2 = DYMsg(*(arg0 + 0x20), @selector(setHeroMuted:), arg2);
    r3 = DYMsg(*(arg0 + 0x20), @selector(heroMuted));
    r4 = DYMsg(*(arg0 + 0x20), @selector(sharedPlayer));
    r5 = DYMsg(r4, @selector(setMuted:), r3);
    r6 = DYMsg(*(arg0 + 0x20), @selector(heroMuted));
    r7 = DYMsg(*(arg0 + 0x28), @selector(updatePausedMuteIcon:), r6);
    return *(arg0 + 0x28);

label_0x412100: ;
    return v0;
}

// [0x412108..0x412214] // Refs: UIView
DYVal hook_or_fn_0x412108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x30;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x4121fc;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x30, arg3);
    r2 = DYMsg(*(arg0 + 0x20), @selector(sharedPlayer));
    r3 = DYMsg(*(arg0 + 0x20), @selector(userPaused));
    r4 = hook_or_fn_0x4128f8(*(arg0 + 0x20), (arg0 + 0x20), &local_0x30, arg3);
    r5 = DYCallSDK(dispatch_async, r4, &local_0x0, &local_0x30, arg3);

label_0x4121fc: ;
    return v0;
    goto label_0x41220c;
    goto label_0x41220c;
    r6 = __Unwind_Resume(v0);

label_0x41220c: ;
    return (DYVal)DYVal();
}

// [0x412214..0x41235c]
DYVal hook_or_fn_0x412214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v0, v30, v8, v9;
    double d8 = 0.0, d9 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x412310;
    r1 = DYMsg(*(arg0 + 0x20), @selector(sharedPlayer));
    r2 = DYMsg(r1, @selector(currentItem));
    if (!r2) goto label_0x41230c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(sharedPlayer));
    if (!r3) goto label_0x4122a0;
    r4 = DYMsg(r3, @selector(currentTime));
    goto label_0x4122a4;
    r5 = DYCallSDK(CMTimeGetSeconds, &local_0x8, arg1, arg2, v30);
    r6 = DYMsg(*(arg0 + 0x20), @selector(sharedPlayer));
    r7 = DYMsg(r6, @selector(currentItem));
    if (!r7) goto label_0x4122ec;
    r8 = DYMsg(r7, @selector(duration));
    goto label_0x4122f0;
    r9 = DYCallSDK(CMTimeGetSeconds, &local_0x8, arg1, arg2, v30);
    if (v9 <= 9218868437227405311) goto label_0x412324;

label_0x41230c: ;

label_0x412310: ;
    return v0;

label_0x412324: ;
    if (v9 > v8) goto label_0x412310;
    if (d9 <= 0.1) goto label_0x412310;
    if (!arg1) goto label_0x41234c;
    *arg1 = d8;

label_0x41234c: ;
    if (!arg2) goto label_0x412354;
    *arg2 = d9;

label_0x412354: ;
    goto label_0x412310;

label_0x4122a0: ;
label_0x4122a4: ;
label_0x4122ec: ;
label_0x4122f0: ;
    return (DYVal)DYVal();
}

// [0x41235c..0x412388]
DYVal hook_or_fn_0x41235c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4125bc(arg1, *(arg0 + 0x20), arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x412388..0x4123d4]
DYVal hook_or_fn_0x412388(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(homeFeedView));
    r2 = DYMsg(r1, @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    return *(arg0 + 0x20);
}

// [0x4123d4..0x4123dc] // GlobalBlock struct @ 0x74b3b8
DYVal __global_block_invoke_0x4123d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x401a5c(arg1, arg1, arg2, arg3);
}

// [0x4123dc..0x4123e8] // GlobalBlock struct @ 0x74b378
DYVal __global_block_invoke_0x4123dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4123e8(arg1, arg2, arg2, arg3);
}

// [0x4123e8..0x4125bc] // Refs: AWEShareService
DYVal hook_or_fn_0x4123e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v2, v30, w1;
    if (!arg0) goto label_0x412478;
    r1 = DYMsg(arg0, @selector(rawAwemeModel));
    if (!r1) goto label_0x412478;
    r2 = hook_or_fn_0x401c3c(r1, arg1, v30, arg3);
    if (!r2) goto label_0x412480;
    r3 = DYCallSDK(NSSelectorFromString, @"sharedInstance", arg1, v30, arg3);
    if (!DYCallSDK(NSClassFromString, @"AWEShareService")) goto label_0x412498;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEShareService"), r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x412498;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWEShareService"), r3, v30);
    goto label_0x41249c;

label_0x412478: ;
    goto label_0x41258c;

label_0x412480: ;
    goto label_0x412588;
    if (w1 != 1) goto label_0x4125b8;
    r6 = DYCallSDK(objc_begin_catch);
    r7 = DYCallSDK(objc_end_catch, r6);

label_0x412498: ;

label_0x41249c: ;
    r8 = DYCallSDK(NSSelectorFromString, @"showPanelWithAweme:configurationHandler:onViewController:shareButton:");
    if (!0) goto label_0x412504;
    r9 = DYCallSDK(objc_opt_respondsToSelector, 0, r8);
    if (!(r9 & 1)) goto label_0x412504;
    r10 = DYMsg(arg0, @selector(rawAwemeModel));
    r11 = DYMsg(0, r8, r10);

label_0x4124e8: ;
    goto label_0x412584;
    if (w1 != 1) goto label_0x4125b8;
    r12 = DYCallSDK(objc_begin_catch);
    r13 = DYCallSDK(objc_end_catch, r12);

label_0x412504: ;
    r14 = DYCallSDK(NSSelectorFromString, @"share_implClassOfAWEShareAweme");
    if (!1) goto label_0x412584;
    r15 = DYCallSDK(objc_opt_respondsToSelector, 1, r14);
    if (!(r15 & 1)) goto label_0x412580;
    r16 = DYMsg(1, r14, v2);
    if (!r16) goto label_0x412578;
    r17 = DYMsg(DYMsg(r16, @selector(alloc)), @selector(init));
    if (!r17) goto label_0x41257c;
    r18 = DYCallSDK(objc_opt_respondsToSelector, r17, r8);
    if (!(r18 & 1)) goto label_0x41257c;
    r19 = DYMsg(arg0, @selector(rawAwemeModel));
    r20 = DYMsg(r17, r8, r19);
    goto label_0x4124e8;

label_0x412578: ;

label_0x412580: ;
    return 0;
    goto label_0x4125a4;

label_0x4125a4: ;
    if (w1 != 1) goto label_0x4125b8;
    r21 = DYCallSDK(objc_begin_catch);
    r22 = DYCallSDK(objc_end_catch, r21);
    goto label_0x412580;

label_0x4125b8: ;
    r23 = __Unwind_Resume();

label_0x41257c: ;
label_0x412584: ;
label_0x412588: ;
label_0x41258c: ;
    return (DYVal)DYVal();
}

// [0x4125bc..0x412810] // Refs: DIInsIGCommentSheet
DYVal hook_or_fn_0x4125bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x28;
    DYVal v30, v4;
    if (!arg0) goto label_0x4127ec;
    r1 = DYMsg(arg0, @selector(itemID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4127ec;
    r3 = DYMsg(arg0, @selector(rawAwemeModel));
    if (!r3) goto label_0x412630;
    r4 = DYMsg(arg0, @selector(rawAwemeModel));
    r5 = hook_or_fn_0x3a6164(r4, arg1, v30, arg3);
    if ((r5 & 1)) goto label_0x4127ec;

label_0x412630: ;
    if (!arg1) goto label_0x412660;
    r6 = DYMsg(arg1, @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6);
    r8 = DYMsg(r7, @selector(containsString:), @"Hero");
    if (!(r8 & 1)) goto label_0x412670;
    goto label_0x412678;

label_0x412660: ;
    r9 = hook_or_fn_0x3f5004(0);
    goto label_0x41267c;
    r10 = hook_or_fn_0x3f5004(arg1);
    *&local_0x28 = /* weak */ arg0;
    r11 = DYMsg(arg0, @selector(itemID));
    r12 = DYMsg(arg0, @selector(authorName));
    r13 = DYMsg(arg0, @selector(authorUID));
    r14 = DYMsg(arg0, @selector(commentCount));
    r15 = DYMsg(r11, @selector(length));
    if (!r15) goto label_0x4127c8;
    r16 = hook_or_fn_0x45cbb0(r15, &local_0x28);
    if (!r16) goto label_0x4127c8;
    r17 = hook_or_fn_0x3a2d8c(r16, &local_0x28);
    if (!r17) goto label_0x4127c4;
    if (!(*DYVal(0x88bc28))) goto label_0x412744;
    r18 = DYMsg((*DYVal(0x88bc28)), @selector(removeFromSuperview));
    (*DYVal(0x88bc28)) = /* weak */ 0;

label_0x412744: ;
    r19 = DYMsg(r17, @selector(bounds));
    r20 = DYMsg(DYMsg(objc_getClass("DIInsIGCommentSheet"), @selector(alloc)), @selector(initWithFrame:dark:authorName:), r10, r12, v4);
    r21 = DYMsg(r20, @selector(setAwemeID:), r11);
    r22 = DYMsg(r20, @selector(setVideoAuthorUID:), ((r13 == 0) ? DYVal(@"" ) : DYVal(r13)));
    r23 = DYMsg(r20, @selector(setTotalCount:), r14);
    r24 = DYMsg(r20, @selector(setOnCountChanged:), &local_0x0);
    (*DYVal(0x88bc28)) = /* weak */ r20;
    r25 = DYMsg(r17, @selector(addSubview:), r20);
    r26 = DYMsg(r17, @selector(bringSubviewToFront:), r20);
    r27 = DYMsg(r20, @selector(loadCommentsReset:), 1);
    r28 = DYMsg(r20, @selector(animateIn));
    return arg0;
    goto label_0x412808;
    r29 = __Unwind_Resume(arg0, r20, 1, r12);

label_0x412670: ;
label_0x412678: ;
label_0x41267c: ;
label_0x4127c4: ;
label_0x4127c8: ;
label_0x4127ec: ;
label_0x412808: ;
    return (DYVal)DYVal();
}

// [0x412810..0x412850]
DYVal hook_or_fn_0x412810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x412848;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setCommentCount:), arg1);
    return *(arg0 + 0x20);

label_0x412848: ;
    return v0;
}

// [0x412850..0x4128f8]
DYVal hook_or_fn_0x412850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(*(arg0 + 0x20), @selector(topBarView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(topBarView));
    r4 = DYMsg(r3, @selector(setUserInteractionEnabled:), arg2);
    r5 = DYMsg(*(arg0 + 0x20), @selector(topNavGrad));
    r6 = DYMsg(r5, @selector(setOpacity:), arg2);
    return *(arg0 + 0x20);
}

// [0x4128f8..0x412944]
DYVal hook_or_fn_0x4128f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88fbf0 != -1) goto label_0x41292c;

label_0x412914: ;
    return g_data_0x88fbe8;

label_0x41292c: ;
    r1 = DYCallSDK(dispatch_once, 0x88fbf0, __global_block_0x41297c);
    goto label_0x412914;
    return (DYVal)DYVal();
}

// [0x412944..0x41297c]
DYVal hook_or_fn_0x412944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v2;
    if (arg0[0x28] != 1) goto label_0x41295c;
    return DYMsg(arg0[0x20], @selector(setRate:), arg2);

label_0x41295c: ;
    if (v0[0x29] != 1) goto label_0x41296c;
    return DYMsg(v0[0x20], @selector(pause));

label_0x41296c: ;
    return DYMsg(v0[0x20], @selector(setRate:), v2);
}

// [0x41297c..0x4129d0] // GlobalBlock struct @ 0x74ba48
DYVal __global_block_invoke_0x41297c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(dispatch_queue_attr_make_with_qos_class, 0, 25, 0, arg3);
    r2 = DYCallSDK(dispatch_queue_create, "com.dyins.home.avops", r1, 0, arg3);
    g_data_0x88fbe8 = r2;
    return r1;
}

// [0x4129d0..0x4129e8]
DYVal hook_or_fn_0x4129d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (arg0[0x28] != 1) goto label_0x4129e4;
    return DYMsg(arg0[0x20], @selector(pause));

label_0x4129e4: ;
    return DYMsg(v0, @selector(play));
}

// [0x4129e8..0x412a18]
DYVal hook_or_fn_0x4129e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(pause));
    r2 = DYMsg(arg0[0x20], @selector(replaceCurrentItemWithPlayerItem:), 0);
    return r2;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, 0, arg3);
    return DYCallSDK(objc_end_catch, r3, arg1, 0, arg3);
}

// [0x412a18..0x412bd4] // Refs: AVPlayer, AVPlayerItem, AVPlayerLayer
DYVal hook_or_fn_0x412a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    DYVal v2, v29;
    if (!*(arg0 + 0x48)) goto label_0x412b90;
    if (*(arg0 + 0x48)->_heroPlayToken != arg0[0x50]) goto label_0x412b90;
    r1 = DYMsg(*(arg0 + 0x48), @selector(superview));
    if (!r1) goto label_0x412b90;
    if (!arg0[0x20]) goto label_0x412b9c;
    if (!arg0[0x28]) goto label_0x412bb4;

label_0x412a80: ;
    r2 = DYMsg(objc_getClass("AVPlayerItem"), @selector(playerItemWithURL:), arg0[0x30]);
    r3 = DYMsg(r2, @selector(setPreferredForwardBufferDuration:), arg0[0x30]);
    r4 = DYMsg(arg0[0x20], @selector(setMuted:), arg0[0x70]);
    r5 = DYMsg(arg0[0x20], @selector(replaceCurrentItemWithPlayerItem:), r2);
    if (arg0[0x58] < 0x1f5) goto label_0x412ad0;
    r6 = DYCallSDK(CMTimeMake, arg0[0x58], 1000, r2);
    r7 = DYMsg(arg0[0x20], @selector(seekToTime:), (v29 - 0x58));

label_0x412ad0: ;
    r8 = DYMsg(arg0[0x20], @selector(play));
    if ((1.0f + -1) <= 0.02.0f) goto label_0x412af4;
    r9 = DYMsg(arg0[0x20], @selector(setRate:), v2);
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return *(arg0 + 0x48);
    r11 = DYMsg(objc_getClass("AVPlayer"), @selector(new));
    r12 = DYMsg(r11, @selector(setActionAtItemEnd:), 2);
    r13 = DYMsg(r11, @selector(setAutomaticallyWaitsToMinimizeStalling:), 1);
    if (arg0[0x28]) goto label_0x412a80;

label_0x412bb4: ;
    r14 = DYMsg(objc_getClass("AVPlayerLayer"), @selector(playerLayerWithPlayer:), r11);
    goto label_0x412a80;

label_0x412af4: ;
label_0x412b90: ;
label_0x412b9c: ;
    return (DYVal)DYVal();
}

// [0x412bd4..0x4130f0] // Refs: CATransaction, DIInsHomeReelsPageCell, NSArray, NSIndexPath
DYVal hook_or_fn_0x412bd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x130, local_0x30, local_0x78, local_0x8, local_0xb0, local_0xc8, local_0xf8;
    DYVal stack_chk_guard, v29, v8, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!*(arg0 + 0x48)) goto label_0x413088;
    if (*(arg0 + 0x48)->_heroPlayToken != arg0[0x50]) goto label_0x413034;
    r1 = DYMsg(*(arg0 + 0x48), @selector(superview));
    if (!r1) goto label_0x41302c;
    r2 = DYMsg(*(arg0 + 0x48), @selector(collectionView));
    r3 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), arg0[0x58], 0);
    r4 = DYMsg(r2, @selector(cellForItemAtIndexPath:), r3);
    r5 = DYMsg(objc_getClass("DIInsHomeReelsPageCell"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r3, 0);
    if (!(r6 & 1)) goto label_0x413084;
    r7 = DYMsg(*(arg0 + 0x48), @selector(setSharedPlayer:), arg0[0x20]);
    r8 = DYMsg(*(arg0 + 0x48), @selector(setSharedPlayerLayer:), arg0[0x28]);
    r9 = DYMsg(*(arg0 + 0x48), @selector(itemObserver));
    r10 = DYMsg(r9, @selector(attachToItem:onFailed:), arg0[0x30], (v29 - 0xe8));
    if ((arg0[0x68] & 1)) goto label_0x412fcc;
    if (!arg0[0x28]) goto label_0x412fcc;
    r11 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r12 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r13 = DYMsg(arg0[0x28], @selector(setOpacity:), 1);
    r14 = DYMsg(arg0[0x28], @selector(setVideoGravity:), arg0[0x40]);
    r15 = DYMsg(r4, @selector(mediaContainer));
    r16 = DYMsg(r15, @selector(bounds));
    r17 = DYMsg(arg0[0x28], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r18 = DYMsg(r4, @selector(mediaContainer));
    r19 = DYMsg(r18, @selector(layer));
    r20 = DYMsg(r4, @selector(coverIV));
    r21 = DYMsg(r20, @selector(layer));
    r22 = DYMsg(r19, @selector(insertSublayer:above:), arg0[0x28], r21);
    r23 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    *(v29 - 0xf0) = /* weak */ arg0[0x28];
    *&local_0xf8 = /* weak */ (v29 - 0xf0);
    r24 = DYCallSDK(CMTimeMake, 1, 30, arg0[0x28], r21);
    r25 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCMTime:), &local_0xb0);
    r26 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 1);
    r27 = DYMsg((*DYVal(arg0)), @selector(addBoundaryTimeObserverForTimes:queue:usingBlock:), r26, dispatch_main_q, &local_0x78);
    g_data_0x74b100 = r27;
    r28 = DYCallSDK(dispatch_time, 0, 0x14dc9380, r26, dispatch_main_q);
    r29 = DYCallSDK(dispatch_after, r28, dispatch_main_q, &local_0x30, dispatch_main_q);
    r30 = __Block_object_dispose(&local_0xc8, 8, &local_0x30, dispatch_main_q);
    r31 = __Block_object_dispose(&local_0x130, 8, &local_0x30, dispatch_main_q);

label_0x412fcc: ;
    r32 = DYMsg(*(arg0 + 0x48), @selector(userPaused));
    if (!r32) goto label_0x413014;
    r33 = hook_or_fn_0x4128f8(r32);
    r34 = DYCallSDK(dispatch_async, r33, &local_0x8);

label_0x413014: ;
    goto label_0x413084;

label_0x41302c: ;

label_0x413034: ;
    if (v8 != v9) goto label_0x413088;
    r35 = hook_or_fn_0x4128f8();
    r36 = DYCallSDK(dispatch_async, r35, (v29 - 0xa0));
    if (stack_chk_guard != &hook_or_fn_0x4130f0) goto label_0x4130a0;
    return *(arg0 + 0x48);

label_0x4130a0: ;
    goto label_0x4130b4;

label_0x4130b4: ;
    r37 = __Block_object_dispose(&local_0xc8, 8);
    r38 = __Block_object_dispose(&local_0x130, 8);
    goto label_0x4130dc;
    goto label_0x4130d8;

label_0x4130d8: ;

label_0x4130dc: ;
    goto label_0x4130ec;
    r39 = __Unwind_Resume(((v29 - 0xe8) + 0x28));

label_0x413084: ;
label_0x413088: ;
label_0x4130ec: ;
    return (DYVal)DYVal();
}

// [0x4130f0..0x413120]
DYVal hook_or_fn_0x4130f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(pause));
    r2 = DYMsg(arg0[0x20], @selector(replaceCurrentItemWithPlayerItem:), 0);
    return r2;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, 0, arg3);
    return DYCallSDK(objc_end_catch, r3, arg1, 0, arg3);
}

// [0x413120..0x413200] // Refs: NSString
DYVal hook_or_fn_0x413120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x4131f0;
    if (*(arg0 + 0x28)->_heroPlayToken != arg0[0x30]) goto label_0x4131f0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(superview));
    if (!r1) goto label_0x4131f0;
    r2 = DYMsg(arg1, @selector(localizedDescription));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"idx=%lu err=%@");
    r4 = hook_or_fn_0x3748f8(@"hero_video_err", r3, @"idx=%lu err=%@", arg3);
    r5 = DYMsg(arg0[0x20], @selector(count));
    if ((arg0[0x38] + 1) >= r5) goto label_0x4131f0;
    r6 = DYMsg(*(arg0 + 0x28), @selector(playItemAtIndex:urlIndex:), @"idx=%lu err=%@", (arg0[0x38] + 1));
    return arg1;

label_0x4131f0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsHomeHeroOverlayView

@implementation DIInsHomeHeroOverlayView

// [0x40f4fc..0x40f9b8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x18;
    DYVal stack_chk_guard, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeHeroOverlayView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x40f95c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setAutoresizingMask:), 18);
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backdropView = r6;
    r7 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backdropView, @selector(setAutoresizingMask:), 18);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r9 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backdropView, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backdropView, @selector(setAlpha:), 0.0);
    r11 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backdropView);
    r12 = DYMsg(r1, @selector(bounds));
    r13 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView = r13;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r15 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView, @selector(setBackgroundColor:), r14);
    r16 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView, @selector(setClipsToBounds:), 1);
    r17 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r19 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView);
    r20 = DYMsg(objc_getClass("UICollectionViewFlowLayout"), @selector(new));
    r21 = DYMsg(r20, @selector(setScrollDirection:), 0);
    r22 = DYMsg(r20, @selector(setMinimumLineSpacing:), 0);
    r23 = DYMsg(r20, @selector(setMinimumInteritemSpacing:), 0);
    r24 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView, @selector(bounds));
    r25 = DYMsg(DYMsg(objc_getClass("UICollectionView"), @selector(alloc)), @selector(initWithFrame:collectionViewLayout:), r20, v3);
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView = r25;
    r26 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @selector(setAutoresizingMask:), 18);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r28 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @selector(setBackgroundColor:), r27);
    r29 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @selector(setPagingEnabled:), 1);
    r30 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @selector(setShowsVerticalScrollIndicator:), 0);
    r31 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @selector(setDataSource:), r1);
    r32 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @selector(setDelegate:), r1);
    r33 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @selector(setContentInsetAdjustmentBehavior:), 2);
    r34 = DYMsg(objc_getClass("DIInsHomeReelsPageCell"), @selector(class));
    r35 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @selector(registerClass:forCellWithReuseIdentifier:), r34, @"reels");
    r36 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView, @selector(addSubview:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView);
    r37 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topNavGrad = r37;
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @"reels");
    r39 = DYMsg(r38, @selector(CGColor));
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_collectionView, @"reels");
    r41 = DYMsg(r40, @selector(CGColor));
    r42 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 2);
    r43 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topNavGrad, @selector(setColors:), r42);
    r44 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topNavGrad, @selector(setStartPoint:), r42);
    r45 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topNavGrad, @selector(setEndPoint:), r42);
    r46 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView, @selector(layer));
    r47 = DYMsg(r46, @selector(addSublayer:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topNavGrad);
    r48 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topBarView = r48;
    r49 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r50 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topBarView, @selector(setBackgroundColor:), r49);
    r51 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topBarView, @selector(setAlpha:), 0.0);
    r52 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView, @selector(addSubview:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topBarView);
    r53 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backBtn = r53;
    r54 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backBtn, @selector(setAccessibilityLabel:), @"返回");
    if (g_data_0x88fbd0 != -1) goto label_0x40f984;

label_0x40f7b8: ;
    r55 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backBtn, @selector(setImage:forState:), g_data_0x88fbc8, 0);
    r56 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleBackTap), 64);
    r57 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topBarView, @selector(addSubview:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backBtn);
    r58 = hook_or_fn_0x4588b8(r57, ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_backBtn, @selector(handleBackTap));
    r59 = DYMsg(r1, @selector(makeTopTitleBtn:alpha:action:), r58, @selector(handleReelsTabTap), 64);
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_reelsTabBtn = r59;
    r60 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topBarView, @selector(addSubview:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_reelsTabBtn);
    r61 = hook_or_fn_0x458964(r60, ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_reelsTabBtn, @selector(handleReelsTabTap));
    r62 = DYMsg(r1, @selector(makeTopTitleBtn:alpha:action:), r61, @selector(handleFriendsTabTap), 64);
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_friendsTabBtn = r62;
    r63 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topBarView, @selector(addSubview:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_friendsTabBtn);
    r64 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_cameraBtn = r64;
    r65 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_cameraBtn, @selector(setAccessibilityLabel:), @"打开相机");
    if (g_data_0x88fbe0 != -1) goto label_0x40f99c;

label_0x40f8a8: ;
    r66 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_cameraBtn, @selector(setImage:forState:), g_data_0x88fbd8, 0);
    r67 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_cameraBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleCameraTap), 64);
    r68 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_topBarView, @selector(addSubview:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_cameraBtn);
    r69 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleDismissPan:));
    ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_dismissPan = r69;
    r70 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_dismissPan, @selector(setDelegate:), r1);
    r71 = DYMsg(((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_stageView, @selector(addGestureRecognizer:), ((DIInsHomeHeroOverlayView *)(id)DYVal(r1))->_dismissPan);
    r72 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r73 = DYMsg(r72, @selector(addObserver:selector:name:object:), r1, @selector(handleLoop:), DYVal(AVPlayerItemDidPlayToEndTimeNotification), 0);
    r74 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r75 = DYMsg(r74, @selector(addObserver:selector:name:object:), r1, @selector(handleCleanScreenChanged:), @"DIInsCleanScreenDidChangeNotification", 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x40f9b4;
    return r1;

label_0x40f984: ;
    r76 = DYCallSDK(dispatch_once, 0x88fbd0, __global_block_0x414420);
    goto label_0x40f7b8;

label_0x40f99c: ;
    r77 = DYCallSDK(dispatch_once, 0x88fbe0, __global_block_0x41429c);
    goto label_0x40f8a8;

label_0x40f9b4: ;

label_0x40f95c: ;
    return (id)DYVal();
}

// [0x40f9b8..0x40fac4]
- (void)handleCleanScreenChanged:(id)handleCleanScreenChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48, local_0x78;
    DYVal stack_chk_guard, v3, v8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x48, v3);
    r2 = DYMsg(self, @selector(collectionView));
    r3 = DYMsg(r2, @selector(visibleCells));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r4) goto label_0x40fa9c;

label_0x40fa50: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x40fa60;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(objc_getClass("DIInsHomeReelsPageCell"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6);
    if (!(r7 & 1)) goto label_0x40fa84;
    r8 = DYMsg((*DYVal(v8))[0], @selector(applyCleanScreen:animated:), g_data_0x88bec7, 1);
    if ((0 + 1) < r4) goto label_0x40fa54;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r9) goto label_0x40fa50;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x40fac0;
    return;

label_0x40fac0: ;

label_0x40fa54: ;
label_0x40fa60: ;
label_0x40fa84: ;
label_0x40fa9c: ;
    return;
}

// [0x40fac4..0x40fc5c]
- (id)makeTopTitleBtn:(id)makeTopTitleBtn alpha:(double)alpha action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(r1, @selector(setTitle:forState:), makeTopTitleBtn, 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), makeTopTitleBtn, 0);
    r4 = DYMsg(r1, @selector(setTitleColor:forState:), r3, 0);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r3, 0);
    r6 = DYMsg(r1, @selector(titleLabel));
    r7 = DYMsg(r6, @selector(setFont:), r5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(r1, @selector(titleLabel));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowColor:), r9);
    r13 = DYMsg(r1, @selector(titleLabel));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowOpacity:), r9);
    r16 = DYMsg(r1, @selector(titleLabel));
    r17 = DYMsg(r16, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowRadius:), r9);
    r19 = DYMsg(r1, @selector(titleLabel));
    r20 = DYMsg(r19, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowOffset:), r9);
    r22 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, alpha, 64);
    return r1;
}

// [0x40fc5c..0x40fcb0]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(itemObserver));
    r2 = DYMsg(r1, @selector(detach));
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(removeObserver:), self);
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeHeroOverlayView")), @selector(dealloc));
    return;
}

// [0x40fcb0..0x40ff68]
- (void)appendHeroItems:(id)appendHeroItems excludeHome:(BOOL)excludeHome {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(appendHeroItems, @selector(count));
    if (!r1) goto label_0x40ff50;
    r2 = DYMsg(self, @selector(superview));
    if (!r2) goto label_0x40ff50;
    if (!excludeHome) goto label_0x40fd18;
    r3 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r4 = DYMsg(r3, @selector(snapshotKnownItemIDs));
    goto label_0x40fd1c;

label_0x40fd18: ;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(self, @selector(heroPosts));
    r7 = DYMsg(r6, @selector(count));
    r8 = DYMsg(appendHeroItems, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r8) goto label_0x40fedc;

label_0x40fd60: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x40fd70;
    r9 = DYCallSDK(objc_enumerationMutation, appendHeroItems);

label_0x40fd70: ;
    if (!v8[0]) goto label_0x40fda4;
    r10 = DYMsg(v8[0], @selector(itemID));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x40fda0;
    r12 = DYMsg(v8[0], @selector(isAlbum));
    if (!r12) goto label_0x40fdb0;
    if ((0 + 1) < r8) goto label_0x40fd64;
    goto label_0x40fecc;

label_0x40fdb0: ;
    r13 = DYMsg(v8[0], @selector(videoPlayURLs));
    r14 = DYMsg(r13, @selector(count));
    if (!r14) goto label_0x40fda4;
    r15 = DYMsg(self, @selector(heroSeenIDs));
    r16 = DYMsg(v8[0], @selector(itemID));
    r17 = DYMsg(r15, @selector(containsObject:), r16);
    if ((r17 & 1)) goto label_0x40fda4;
    if (!0) goto label_0x40fe28;
    r18 = DYMsg(v8[0], @selector(itemID));
    r19 = DYMsg(0, @selector(containsObject:), r18);
    if ((r19 & 1)) goto label_0x40fda4;

label_0x40fe28: ;
    r20 = DYMsg(self, @selector(heroSeenIDs));
    r21 = DYMsg(v8[0], @selector(itemID));
    r22 = DYMsg(r20, @selector(addObject:), r21);
    r23 = DYMsg(self, @selector(heroPosts));
    r24 = DYMsg(r23, @selector(addObject:), v8[0]);
    r25 = DYMsg(r5, @selector(count));
    r26 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), (r25 + r7), 0);
    r27 = DYMsg(r5, @selector(addObject:), r26);
    r28 = DYMsg(self, @selector(heroPosts));
    r29 = DYMsg(r28, @selector(count));
    if (r29 > 0xc7) goto label_0x40fedc;
    goto label_0x40fda4;

label_0x40fecc: ;
    r30 = DYMsg(appendHeroItems, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r30) goto label_0x40fd60;
    r31 = DYMsg(r5, @selector(count));
    if (!r31) goto label_0x40ff48;
    r32 = DYMsg(self, @selector(superview));
    if (!r32) goto label_0x40ff48;
    r33 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x10);
    if (stack_chk_guard != &hook_or_fn_0x4141e4) goto label_0x40ff64;
    return;

label_0x40ff64: ;

label_0x40fd1c: ;
label_0x40fd64: ;
label_0x40fda0: ;
label_0x40fda4: ;
label_0x40fedc: ;
label_0x40ff48: ;
label_0x40ff50: ;
    return;
}

// [0x40ff68..0x4101d4]
- (void)loadIndependentHeroStreamMore:(BOOL)loadIndependentHeroStreamMore {
    DYVal r1, r2, r3, r4, r5, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, tmp6;
    DYVal local_0x0, local_0x38, local_0x78, local_0x98;
    DYVal v0, v29, v8, w1;
    r1 = DYMsg(self, @selector(heroLoadingMore));
    if ((r1 & 1)) goto label_0x410148;
    r2 = DYMsg(self, @selector(heroDataController));
    if (r2) goto label_0x40ffd0;
    if (DYCallSDK(NSClassFromString, @"AWEFeedDoubleColumnListDataController")) goto label_0x40ffc0;
    if (!DYCallSDK(NSClassFromString, @"AWEHotListDataController")) goto label_0x40ffd0;

label_0x40ffc0: ;
    r3 = DYMsg(DYMsg(v0, @selector(alloc)), @selector(init));
    r4 = DYMsg(self, @selector(setHeroDataController:), r3);

label_0x40ffd0: ;
    r5 = DYMsg(self, @selector(heroDataController));
    *(v29 - 0x70) = /* weak */ self;
    if (!r5) goto label_0x410124;
    tmp6 = ((loadIndependentHeroStreamMore != 0) ? DYVal(@"loadMoreWithCompletion) : DYVal(" : @"initFetchWithCompletion:"));
    r7 = DYCallSDK(NSSelectorFromString, tmp6, (v29 - 0x70));
    r8 = DYCallSDK(objc_opt_respondsToSelector, r5, r7);
    if ((r8 & 1)) goto label_0x410050;
    r9 = DYCallSDK(NSSelectorFromString, @"refreshWithCompletion:", r7);
    r10 = DYCallSDK(objc_opt_respondsToSelector, r5, r9);
    if (!(r10 & 1)) goto label_0x410130;
    r11 = DYMsg(self, @selector(setHeroLoadingMore:), 1);
    r12 = DYMsg(r5, r9, &local_0x38);
    r13 = DYCallSDK(dispatch_time, 0, 0xd09dc300, &local_0x38);
    r14 = DYCallSDK(dispatch_after, r13, dispatch_main_q, &local_0x0);
    r15 = __Block_object_dispose(&local_0x78, 8, &local_0x0);
    goto label_0x410138;

label_0x410124: ;
    (DYVal(&local_0x98[0x10]))(&local_0x98);
    return;
    goto label_0x410138;

label_0x410130: ;
    (DYVal(&local_0x98[0x10]))(&local_0x98);
    return;

label_0x410148: ;
    return;
    if (w1 != 1) goto label_0x410188;
    r16 = DYCallSDK(objc_begin_catch, v0);
    *(v8 + 0x18) = 1;
    r17 = DYMsg(r13, @selector(setHeroLoadingMore:), 0);
    (DYVal(&local_0x98[0x10]))(&local_0x98, 0);
    return;
    r18 = DYCallSDK(objc_end_catch, r16, 0);
    goto label_0x41010c;
    r19 = DYCallSDK(objc_end_catch, r18, 0);
    r20 = __Block_object_dispose(&local_0x78, 8, 0);
    goto label_0x4101c8;
    goto label_0x4101c4;
    if (8 != 1) goto label_0x4101d0;
    r21 = DYCallSDK(objc_begin_catch, r20, 8, 0);
    r22 = DYMsg(r13, @selector(setHeroDataController:), 0);
    r23 = DYCallSDK(objc_end_catch, r21, 8, 0);
    goto label_0x40ffd0;
    r24 = DYCallSDK(objc_end_catch, r23, 8, 0);
    goto label_0x4101d0;

label_0x4101c4: ;
    r25 = __Unwind_Resume(v0);

label_0x410050: ;
label_0x41010c: ;
label_0x410138: ;
label_0x410188: ;
label_0x4101c8: ;
label_0x4101d0: ;
    return;
}

// [0x4101d4..0x410408] // Keys: DYInsXStyleHideTopRight
- (void)layoutTopBarForSize:(CGSize)layoutTopBarForSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(safeAreaInsets));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r3 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r4 = DYMsg(self, @selector(topNavGrad));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 216));
    r6 = hook_or_fn_0x44d0c8(r4, v30, 1);
    r7 = DYMsg(self, @selector(topNavGrad));
    r8 = DYMsg(r7, @selector(setOpacity:), 1);
    r9 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r10 = DYMsg(self, @selector(topBarView));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 216));
    r12 = DYMsg(self, @selector(backBtn));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(18, 0.0, d2, 216));
    r14 = DYMsg(self, @selector(cameraBtn));
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(-55, 0.0, d2, 216));
    if (!r6) goto label_0x410324;
    r16 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r17 = DYMsg(r16, @selector(boolForKey:), @"DYInsXStyleHideTopRight");

label_0x410324: ;
    r18 = DYMsg(self, @selector(cameraBtn));
    r19 = DYMsg(r18, @selector(setHidden:), r17);
    r20 = DYMsg(self, @selector(reelsTabBtn));
    r21 = DYMsg(r20, @selector(sizeThatFits:), r17);
    r22 = DYMsg(self, @selector(friendsTabBtn));
    r23 = DYMsg(r22, @selector(sizeThatFits:), r17);
    r24 = DYMsg(self, @selector(reelsTabBtn));
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(10.5, 0.5, d2, 29));
    r26 = DYMsg(self, @selector(friendsTabBtn));
    r27 = DYMsg(r26, @selector(setFrame:), CGRectMake(((d0 + 4) + ((d8 - (((d0 + 4) + 16) + (d0 + 4))) * 0.5)), 0.5, d2, 29));
    return;
}

// [0x410408..0x4104cc]
- (void)refreshStyleForVisibleCells {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYMsg(self, @selector(layoutTopBarForSize:), v2);
    r3 = DYMsg(self, @selector(collectionView));
    r4 = DYMsg(r3, @selector(visibleCells));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x4104b4;

label_0x410464: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x410474;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(objc_getClass("DIInsHomeReelsPageCell"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r7);
    if (!(r8 & 1)) goto label_0x4104a0;
    r9 = DYMsg((*DYVal(v8))[0], @selector(refreshControls));
    r10 = DYMsg((*DYVal(v8))[0], @selector(setNeedsLayout));
    r11 = DYMsg((*DYVal(v8))[0], @selector(layoutIfNeeded));
    if ((0 + 1) < r5) goto label_0x410468;
    r12 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x410464;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4104c8;
    return;

label_0x4104c8: ;

label_0x410468: ;
label_0x410474: ;
label_0x4104a0: ;
label_0x4104b4: ;
    return;
}

// [0x4104cc..0x410504]
- (void)layoutSubviews {
    DYVal r1, r2, r3;
    DYVal v2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeHeroOverlayView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(layoutTopBarForSize:), v2);
    return;
}

// [0x410504..0x410b28]
- (void)presentInWindow:(id)presentInWindow clickedItem:(id)clickedItem fromRect:(CGRect)fromRect handoffPlayer:(id)handoffPlayer layer:(id)layer playingItemID:(id)playingItemID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, tmp39;
    DYVal local_0x28, local_0x58, local_0xa0;
    DYVal v3;
    double d9 = 0.0;
    if (!presentInWindow) goto label_0x410b18;
    if (!clickedItem) goto label_0x410b18;
    r1 = DYMsg(presentInWindow, @selector(bounds));
    r2 = DYMsg(self, @selector(setFrame:), CGRectMake(presentInWindow, clickedItem, fromRect, handoffPlayer));
    r3 = DYMsg(self, @selector(setClickedItem:), clickedItem);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), clickedItem);
    r5 = DYMsg(self, @selector(setHeroPosts:), r4);
    r6 = DYMsg(clickedItem, @selector(itemID));
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithObject:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r8 = DYMsg(self, @selector(setHeroSeenIDs:), r7);
    r9 = DYMsg(objc_getClass("DIHomePlayerItemObserver"), @selector(new));
    r10 = DYMsg(self, @selector(setItemObserver:), r9);
    r11 = DYMsg(self, @selector(setInitialSourceRect:), r9);
    r12 = DYMsg(self, @selector(setCurrentIndex:), 0);
    r13 = DYMsg(self, @selector(setSharedPlayer:), fromRect);
    r14 = DYMsg(self, @selector(setSharedPlayerLayer:), handoffPlayer);
    r15 = DYMsg(self, @selector(setPlayingItemID:), layer);
    r16 = DYMsg(presentInWindow, @selector(bounds));
    r17 = DYMsg(self, @selector(stageView));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(presentInWindow, clickedItem, fromRect, handoffPlayer));
    r19 = DYMsg(self, @selector(layoutTopBarForSize:), layer);
    r20 = DYMsg(self, @selector(collectionView));
    r21 = DYMsg(r20, @selector(reloadData));
    r22 = DYMsg(self, @selector(collectionView));
    r23 = DYMsg(r22, @selector(layoutIfNeeded));
    r24 = DYMsg(self, @selector(loadIndependentHeroStreamMore:), 0);
    r25 = DYMsg(self, @selector(collectionView));
    r26 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), 0, 0);
    r27 = DYMsg(r25, @selector(cellForItemAtIndexPath:), r26);
    r28 = DYMsg(objc_getClass("DIInsHomeReelsPageCell"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, r26, 0);
    if (!(r29 & 1)) goto label_0x4108a4;
    r30 = DYMsg(clickedItem, @selector(isAlbum));
    if ((r30 & 1)) goto label_0x4108a0;
    r31 = DYMsg(self, @selector(playingItemID));
    r32 = DYMsg(clickedItem, @selector(itemID));
    r33 = DYMsg(r31, @selector(isEqualToString:), r32);
    if (!r33) goto label_0x410898;
    r34 = DYMsg(self, @selector(sharedPlayer));
    if (!r34) goto label_0x410898;
    r35 = DYMsg(self, @selector(sharedPlayerLayer));
    if (!r35) goto label_0x4108a0;
    r36 = DYMsg(self, @selector(sharedPlayer));
    r37 = DYMsg(r36, @selector(setMuted:), 0);
    r38 = DYMsg(clickedItem, @selector(mediaAspectRatio));
    tmp39 = ((presentInWindow > 0.72) ? DYVal(AVLayerVideoGravityResizeAspectFill ) : DYVal(AVLayerVideoGravityResizeAspect));
    r40 = DYMsg(self, @selector(sharedPlayerLayer));
    r41 = DYMsg(r40, @selector(setVideoGravity:), (*DYVal(tmp39)));
    r42 = DYMsg(self, @selector(sharedPlayerLayer));
    r43 = DYMsg(r42, @selector(removeFromSuperlayer));
    r44 = DYMsg(r27, @selector(mediaContainer));
    r45 = DYMsg(r44, @selector(bounds));
    r46 = DYMsg(self, @selector(sharedPlayerLayer));
    r47 = DYMsg(r46, @selector(setFrame:), CGRectMake(presentInWindow, 0.72, fromRect, handoffPlayer));
    r48 = DYMsg(r27, @selector(mediaContainer));
    r49 = DYMsg(r48, @selector(layer));
    r50 = DYMsg(self, @selector(sharedPlayerLayer));
    r51 = DYMsg(r27, @selector(coverIV));
    r52 = DYMsg(r51, @selector(layer));
    r53 = DYMsg(r49, @selector(insertSublayer:above:), r50, r52);
    r54 = DYMsg(self, @selector(sharedPlayer));
    r55 = DYMsg(r54, @selector(play));
    goto label_0x41089c;

label_0x4108a4: ;
    r56 = DYCallSDK(CGRectIsEmpty);
    if (r56) goto label_0x4108c4;
    if (d9 > 40) goto label_0x4108e0;

label_0x4108c4: ;
    r57 = DYCallSDK(CGRectInset);

label_0x4108e0: ;
    r58 = DYMsg(self, @selector(backdropView));
    r59 = DYMsg(r58, @selector(setAlpha:), 0.0);
    r60 = DYMsg(self, @selector(topBarView));
    r61 = DYMsg(r60, @selector(setAlpha:), 0.0);
    r62 = DYMsg(self, @selector(stageView));
    r63 = DYMsg(r62, @selector(setAlpha:), 1);
    r64 = DYMsg(self, @selector(stageView));
    r65 = DYMsg(r64, @selector(layer));
    r66 = DYMsg(r65, @selector(setCornerRadius:), 16);
    r67 = DYCallSDK(CGAffineTransformMakeScale, r64);
    r68 = DYMsg(self, @selector(stageView));
    r69 = DYMsg(r68, @selector(setTransform:), &local_0xa0);
    r70 = DYCallSDK(CGRectGetMidX, r68, &local_0xa0);
    r71 = DYCallSDK(CGRectGetMidY, r70, &local_0xa0);
    r72 = DYMsg(self, @selector(stageView));
    r73 = DYMsg(r72, @selector(setCenter:), &local_0xa0);
    r74 = DYMsg(presentInWindow, @selector(addSubview:), self);
    r75 = DYMsg(presentInWindow, @selector(bringSubviewToFront:), self);
    r76 = DYMsg(clickedItem, @selector(itemID));
    r77 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"enter item=%@");
    r78 = hook_or_fn_0x3748f8(@"hero_player", r77, @"enter item=%@");
    r79 = DYMsg(DYMsg(objc_getClass("UISpringTimingParameters"), @selector(alloc)), @selector(initWithDampingRatio:initialVelocity:), @"enter item=%@", v3);
    r80 = DYMsg(DYMsg(objc_getClass("UIViewPropertyAnimator"), @selector(alloc)), @selector(initWithDuration:timingParameters:), r79, v3);
    r81 = DYMsg(r80, @selector(addAnimations:), &local_0x58);
    r82 = DYMsg(r80, @selector(addCompletion:), &local_0x28);
    r83 = DYMsg(r80, @selector(startAnimation));
    return;

label_0x410898: ;
label_0x41089c: ;
label_0x4108a0: ;
label_0x410b18: ;
    return;
}

// [0x410b28..0x410e24]
- (void)performSmoothDismiss {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0, local_0x38;
    DYVal v2, v3;
    double d12 = 0.0;
    if ((self->_isDismissing & 1)) goto label_0x410e20;
    self->_isDismissing = 1;
    self->_heroPlayToken = (self->_heroPlayToken + 1);
    r1 = DYMsg(self, @selector(itemObserver));
    r2 = DYMsg(r1, @selector(detach));
    r3 = DYMsg(self, @selector(homeFeedView));
    r4 = DYMsg(self, @selector(clickedItem));
    r5 = DYMsg(r4, @selector(itemID));
    r6 = DYMsg(r3, @selector(prepareVisibleCellForItemID:scrollIfNeeded:), r5, 0);
    r7 = DYMsg(self, @selector(bounds));
    if (!r6) goto label_0x410c40;
    r8 = DYMsg(self, @selector(window));
    if (!r8) goto label_0x410c40;
    r9 = DYMsg(r6, @selector(mediaHost));
    r10 = DYMsg(r6, @selector(mediaHost));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYMsg(r9, @selector(convertRect:toView:), self, 0);
    goto label_0x410c4c;

label_0x410c40: ;
    r13 = DYMsg(self, @selector(initialSourceRect));
    r14 = DYCallSDK(CGRectIsEmpty, r13);
    if (r14) goto label_0x410c68;
    if (d12 > 40) goto label_0x410c88;

label_0x410c68: ;
    r15 = DYCallSDK(CGRectInset);

label_0x410c88: ;
    r16 = DYMsg(self, @selector(sharedPlayer));
    r17 = DYMsg(r16, @selector(setMuted:), 1);
    r18 = DYMsg(self, @selector(currentIndex));
    if (!r6) goto label_0x410cfc;
    if (r18) goto label_0x410cfc;
    r19 = DYMsg(self, @selector(playingItemID));
    r20 = DYMsg(r6, @selector(item));
    r21 = DYMsg(r20, @selector(itemID));
    r22 = DYMsg(r19, @selector(isEqualToString:), r21);

label_0x410cfc: ;
    r23 = DYMsg(DYMsg(objc_getClass("UISpringTimingParameters"), @selector(alloc)), @selector(initWithDampingRatio:initialVelocity:), v2, v3);
    r24 = DYMsg(DYMsg(objc_getClass("UIViewPropertyAnimator"), @selector(alloc)), @selector(initWithDuration:timingParameters:), r23, v3);
    r25 = DYMsg(r24, @selector(addAnimations:), &local_0x38);
    r26 = DYMsg(r24, @selector(addCompletion:), &local_0x0);
    r27 = DYMsg(r24, @selector(startAnimation));

label_0x410e20: ;
    return;

label_0x410c4c: ;
    return;
}

// [0x410e24..0x410e74]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1;
    DYVal v0, v8;
    double d0 = 0.0, d1 = 0.0;
    if (gestureRecognizerShouldBegin == self->_dismissPan) goto label_0x410e40;
    return 1;

label_0x410e40: ;
    r1 = DYMsg(v0, @selector(velocityInView:), v8);
    return ((d0 <= (d1 * 1.15)) ? 0 : (d0 > 0.0));
}

// [0x410e74..0x4110b0]
- (void)handleDismissPan:(id)handleDismissPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x30, local_0x8;
    DYVal v3;
    double d11 = 0.0;
    r1 = DYMsg(handleDismissPan, @selector(translationInView:), self);
    r2 = DYMsg(handleDismissPan, @selector(velocityInView:), self);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, self);
    r5 = DYMsg(handleDismissPan, @selector(state));
    if (r5 != 2) goto label_0x410fe0;
    r6 = DYCallSDK(CGAffineTransformMakeScale, r5, self);
    r7 = DYMsg(self, @selector(stageView));
    r8 = DYMsg(r7, @selector(setTransform:), &local_0x30);
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYCallSDK(CGRectGetMidX, r9, &local_0x30);
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYCallSDK(CGRectGetMidY, r11, &local_0x30);
    r13 = DYMsg(self, @selector(stageView));
    r14 = DYMsg(r13, @selector(setCenter:), &local_0x30);
    r15 = DYMsg(self, @selector(stageView));
    r16 = DYMsg(r15, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerRadius:), 26);
    r18 = DYMsg(self, @selector(backdropView));
    r19 = DYMsg(r18, @selector(setAlpha:), -0.85);
    r20 = DYMsg(self, @selector(topBarView));
    r21 = DYMsg(r20, @selector(setAlpha:), -2.2);
    goto label_0x41108c;
    r22 = DYMsg(handleDismissPan, @selector(state));
    if (r22 == 3) goto label_0x410ff8;
    r23 = DYMsg(handleDismissPan, @selector(state));
    if (r23 != 4) goto label_0x411090;
    r24 = DYMsg(handleDismissPan, @selector(state));
    if (r24 != 3) goto label_0x41102c;
    if (d11 <= 0.22) goto label_0x41102c;
    r25 = DYMsg(r20, @selector(performSmoothDismiss));
    goto label_0x411090;
    r26 = DYMsg(DYMsg(objc_getClass("UISpringTimingParameters"), @selector(alloc)), @selector(initWithDampingRatio:initialVelocity:), &local_0x30, v3);
    r27 = DYMsg(DYMsg(objc_getClass("UIViewPropertyAnimator"), @selector(alloc)), @selector(initWithDuration:timingParameters:), r26, v3);
    r28 = DYMsg(r27, @selector(addAnimations:), &local_0x8);
    r29 = DYMsg(r27, @selector(startAnimation));

label_0x41108c: ;
    return;

label_0x410fe0: ;
label_0x410ff8: ;
label_0x41102c: ;
label_0x411090: ;
    return;
}

// [0x4110b0..0x4110b4]
- (void)handleBackTap {
    DYMsg(self, @selector(performSmoothDismiss));
    return;
}

// [0x4110b4..0x4110d8]
- (void)handleCameraTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(performSmoothDismiss));
    r2 = DYCallSDK(dispatch_time, 0, 0xaba9500);
    DYCallSDK(dispatch_after, r2, dispatch_main_q, __global_block_0x4134ec);
    return;
}

// [0x4110d8..0x411158]
- (void)handleReelsTabTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(reelsTabBtn));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r3 = DYMsg(r1, @selector(setTitleColor:forState:), r2, 0);
    r4 = DYMsg(self, @selector(friendsTabBtn));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r2, 0);
    r6 = DYMsg(r4, @selector(setTitleColor:forState:), r5, 0);
    return;
}

// [0x411158..0x41117c]
- (void)handleFriendsTabTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(performSmoothDismiss));
    r2 = DYCallSDK(dispatch_time, 0, 0xbebc200);
    DYCallSDK(dispatch_after, r2, dispatch_main_q, __global_block_0x4134e8);
    return;
}

// [0x41117c..0x4112cc] // Keys: DYInsAutoPlayNext
- (void)handleLoop:(id)handleLoop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30;
    r1 = DYMsg(self, @selector(sharedPlayer));
    r2 = DYMsg(handleLoop, @selector(object));
    if (!r1) goto label_0x4112bc;
    r3 = DYMsg(self, @selector(userPaused));
    if ((r3 & 1)) goto label_0x4112bc;
    r4 = DYMsg(self, @selector(superview));
    if (!r4) goto label_0x4112bc;
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(boolForKey:), @"DYInsAutoPlayNext");
    if (!(r6 & 1)) goto label_0x411278;
    r7 = DYMsg(self, @selector(currentIndex));
    r8 = DYMsg(self, @selector(heroPosts));
    r9 = DYMsg(r8, @selector(count));
    if ((r7 + 1) >= r9) goto label_0x41127c;
    r10 = DYMsg(self, @selector(currentIndex));
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30, @"DYInsAutoPlayNext");
    goto label_0x4112bc;

label_0x41127c: ;
    r12 = hook_or_fn_0x4128f8();
    r13 = DYCallSDK(dispatch_async, r12, &local_0x0);
    return;

label_0x411278: ;
label_0x4112bc: ;
    return;
}

// [0x4112cc..0x41166c]
- (void)playItemAtIndex:(NSInteger)playItemAtIndex urlIndex:(NSUInteger)urlIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r40, r41, r42, tmp39;
    DYVal local_0x30;
    DYVal v0, v29;
    double d0 = 0.0;
    if (((playItemAtIndex >> 63) & 1)) goto label_0x411650;
    r1 = DYMsg(self, @selector(heroPosts));
    r2 = DYMsg(r1, @selector(count));
    if (playItemAtIndex >= r2) goto label_0x411650;
    r3 = DYMsg(self, @selector(heroPosts));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), playItemAtIndex);
    r5 = DYMsg(r4, @selector(isAlbum));
    if (!(r5 & 1)) goto label_0x41134c;
    r6 = DYMsg(r4, @selector(musicPlayURLs));
    goto label_0x41135c;

label_0x41134c: ;
    r7 = DYMsg(r4, @selector(videoPlayURLs));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x4114ac;
    r9 = DYMsg(r7, @selector(count));
    if (urlIndex >= r9) goto label_0x4114ac;
    r10 = DYMsg(r7, @selector(objectAtIndexedSubscript:), urlIndex);
    r11 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r10);
    if (!r11) goto label_0x411644;
    self->_heroPlayToken = (self->_heroPlayToken + 1);
    r12 = DYMsg(self, @selector(setUserPaused:), 0);
    r13 = DYMsg(r4, @selector(itemID));
    r14 = DYMsg(self, @selector(setPlayingItemID:), r13);
    r15 = DYMsg(self, @selector(setPlayingURLIdx:), urlIndex);
    r16 = DYMsg(self, @selector(itemObserver));
    r17 = DYMsg(r16, @selector(detach));
    r18 = DYMsg(self, @selector(sharedPlayer));
    r19 = DYMsg(self, @selector(sharedPlayerLayer));
    r20 = DYMsg(r19, @selector(removeFromSuperlayer));
    r21 = DYMsg(self, @selector(collectionView));
    r22 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), playItemAtIndex, 0);
    r23 = DYMsg(r21, @selector(cellForItemAtIndexPath:), r22);
    r24 = DYMsg(objc_getClass("DIInsHomeReelsPageCell"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24, r22, 0);
    if (!(r25 & 1)) goto label_0x411488;
    r26 = DYMsg(self, @selector(heroMuted));
    r27 = DYMsg(r23, @selector(showPausedIndicator:muted:), 0, r26);

label_0x411488: ;
    *(v29 - 0x88) = /* weak */ self;
    r28 = DYMsg(self, @selector(heroMuted));
    if (!r5) goto label_0x41154c;
    r29 = DYMsg(r4, @selector(musicBeginTimeMs));
    goto label_0x411550;

label_0x4114ac: ;
    r30 = DYMsg(r28, @selector(itemObserver));
    r31 = DYMsg(r30, @selector(detach));
    r32 = DYMsg(r28, @selector(sharedPlayer));
    r33 = DYMsg(r28, @selector(sharedPlayerLayer));
    r34 = DYMsg(r33, @selector(removeFromSuperlayer));
    r35 = DYMsg(r28, @selector(setPlayingItemID:), 0);
    if (!r32) goto label_0x411644;
    r36 = hook_or_fn_0x4128f8(r35, 0);
    r37 = DYCallSDK(dispatch_async, r36, (v29 - 0x80), 0);
    goto label_0x411640;

label_0x41154c: ;

label_0x411550: ;
    r38 = DYMsg(r4, @selector(mediaAspectRatio));
    tmp39 = ((d0 > 0.72) ? DYVal(AVLayerVideoGravityResizeAspectFill ) : DYVal(AVLayerVideoGravityResizeAspect));
    r40 = hook_or_fn_0x4128f8((*DYVal(tmp39)));
    r41 = DYCallSDK(dispatch_async, r40, &local_0x30);

label_0x411640: ;

label_0x411650: ;
    return;
    goto label_0x411660;
    goto label_0x411660;

label_0x411660: ;
    r42 = __Unwind_Resume(v0);

label_0x41135c: ;
label_0x411644: ;
    return;
}

// [0x41166c..0x411698]
- (NSInteger)collectionView:(id)collectionView numberOfItemsInSection:(NSInteger)numberOfItemsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(heroPosts));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x411698..0x4116b0]
- (CGSize)collectionView:(id)collectionView layout:(id)layout sizeForItemAtIndexPath:(id)sizeForItemAtIndexPath {
    DYVal r1;
    r1 = DYMsg(collectionView, @selector(bounds));
    return CGSizeMake(collectionView, layout);
}

// [0x4116b0..0x41199c]
- (id)collectionView:(id)collectionView cellForItemAtIndexPath:(id)cellForItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x28, local_0x50, local_0x78, local_0xa0;
    DYVal v0, v29;
    r1 = DYMsg(collectionView, @selector(dequeueReusableCellWithReuseIdentifier:forIndexPath:), @"reels", cellForItemAtIndexPath);
    r2 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r3 = DYMsg(self, @selector(heroPosts));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x411910;
    r5 = DYMsg(self, @selector(heroPosts));
    r6 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r1, @selector(configureWithItem:), r7);
    *(v29 - 0x70) = /* weak */ self;
    *(v29 - 0x78) = /* weak */ r1;
    r9 = DYMsg(r1, @selector(setOnTogglePlay:), (v29 - 0xb0));
    r10 = DYMsg(r1, @selector(setOnToggleHeroMute:), &local_0xa0);
    r11 = DYMsg(r1, @selector(setOnLongPressClear:), &local_0x78);
    r12 = DYMsg(r1, @selector(applyCleanScreen:animated:), g_data_0x88bec7, 0);
    r13 = DYMsg(r1, @selector(setOnQueryProgress:), &local_0x50);
    r14 = DYMsg(r1, @selector(setOnComment:), &local_0x28);
    r15 = DYMsg(r1, @selector(setOnShare:), __global_block_0x4123dc);
    r16 = DYMsg(r1, @selector(setOnMore:), __global_block_0x4123d4);
    r17 = DYMsg(r1, @selector(setOnStateChanged:), &local_0x0);
    r18 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r19 = DYMsg(self, @selector(heroPosts));
    r20 = DYMsg(r19, @selector(count));
    if (r18 < (r20 - 3)) goto label_0x4118d8;
    r21 = DYMsg(self, @selector(loadIndependentHeroStreamMore:), 1);
    return r1;
    goto label_0x411964;
    goto label_0x411958;
    goto label_0x411970;
    goto label_0x411940;

label_0x411940: ;
    goto label_0x411974;
    goto label_0x411978;
    goto label_0x411984;

label_0x411958: ;
    goto label_0x411968;

label_0x411970: ;

label_0x411978: ;

label_0x411984: ;
    r22 = __Unwind_Resume(v0);

label_0x4118d8: ;
label_0x411910: ;
label_0x411964: ;
label_0x411968: ;
label_0x411974: ;
    return (id)DYVal();
}

// [0x41199c..0x411a3c]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    r1 = DYMsg(scrollViewDidEndDecelerating, @selector(contentOffset));
    r2 = DYMsg(scrollViewDidEndDecelerating, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, scrollViewDidEndDecelerating, v30, scrollViewDidEndDecelerating);
    r4 = DYMsg(self, @selector(currentIndex));
    if (scrollViewDidEndDecelerating == r4) goto label_0x411a1c;
    r5 = DYMsg(self, @selector(setCurrentIndex:), scrollViewDidEndDecelerating);
    r6 = DYMsg(self, @selector(playItemAtIndex:urlIndex:), scrollViewDidEndDecelerating, 0);
    r7 = DYMsg(self, @selector(heroPosts));
    r8 = DYMsg(r7, @selector(count));
    if (scrollViewDidEndDecelerating >= (r8 - 3)) goto label_0x411a24;

label_0x411a1c: ;
    return;
    DYMsg(self, @selector(loadIndependentHeroStreamMore:), 1);
    return;

label_0x411a24: ;
    return;
}

// [0x411a3c..0x411a48]
- (void)scrollViewDidEndDragging:(id)scrollViewDidEndDragging willDecelerate:(BOOL)willDecelerate {
    DYVal v0, v2;
    if (!(willDecelerate & 1)) goto label_0x411a44;
    return;

label_0x411a44: ;
    DYMsg(v0, @selector(scrollViewDidEndDecelerating:), v2);
    return;
}

// [0x411a48..0x411a64]
- (id)homeFeedView {
    return self->_homeFeedView;
}

// [0x411a64..0x411a74]
- (void)setHomeFeedView:(id)homeFeedView {
    self->_homeFeedView = homeFeedView;
    return;
}

// [0x411a74..0x411a80]
- (id)clickedItem {
    return self->_clickedItem;
}

// [0x411a80..0x411aac]
- (void)setClickedItem:(id)clickedItem {
    self->_clickedItem = clickedItem;
    return;
}

// [0x411aac..0x411ab8]
- (id)heroPosts {
    return self->_heroPosts;
}

// [0x411ab8..0x411ae4]
- (void)setHeroPosts:(id)heroPosts {
    self->_heroPosts = heroPosts;
    return;
}

// [0x411ae4..0x411af0]
- (id)heroSeenIDs {
    return self->_heroSeenIDs;
}

// [0x411af0..0x411b1c]
- (void)setHeroSeenIDs:(id)heroSeenIDs {
    self->_heroSeenIDs = heroSeenIDs;
    return;
}

// [0x411b1c..0x411b28]
- (id)heroDataController {
    return self->_heroDataController;
}

// [0x411b28..0x411b54]
- (void)setHeroDataController:(id)heroDataController {
    self->_heroDataController = heroDataController;
    return;
}

// [0x411b54..0x411b60]
- (BOOL)heroLoadingMore {
    return self->_heroLoadingMore;
}

// [0x411b60..0x411b6c]
- (void)setHeroLoadingMore:(BOOL)heroLoadingMore {
    self->_heroLoadingMore = heroLoadingMore;
    return;
}

// [0x411b6c..0x411b78]
- (NSInteger)currentIndex {
    return self->_currentIndex;
}

// [0x411b78..0x411b84]
- (void)setCurrentIndex:(NSInteger)currentIndex {
    self->_currentIndex = currentIndex;
    return;
}

// [0x411b84..0x411b90]
- (CGRect)initialSourceRect {
    return self->_initialSourceRect;
}

// [0x411b90..0x411b9c]
- (void)setInitialSourceRect:(CGRect)initialSourceRect {
    self->_initialSourceRect = initialSourceRect;
    return;
}

// [0x411b9c..0x411ba8]
- (id)backdropView {
    return self->_backdropView;
}

// [0x411ba8..0x411bd4]
- (void)setBackdropView:(id)backdropView {
    self->_backdropView = backdropView;
    return;
}

// [0x411bd4..0x411be0]
- (id)stageView {
    return self->_stageView;
}

// [0x411be0..0x411c0c]
- (void)setStageView:(id)stageView {
    self->_stageView = stageView;
    return;
}

// [0x411c0c..0x411c18]
- (id)collectionView {
    return self->_collectionView;
}

// [0x411c18..0x411c44]
- (void)setCollectionView:(id)collectionView {
    self->_collectionView = collectionView;
    return;
}

// [0x411c44..0x411c50]
- (id)topNavGrad {
    return self->_topNavGrad;
}

// [0x411c50..0x411c7c]
- (void)setTopNavGrad:(id)topNavGrad {
    self->_topNavGrad = topNavGrad;
    return;
}

// [0x411c7c..0x411c88]
- (id)topBarView {
    return self->_topBarView;
}

// [0x411c88..0x411cb4]
- (void)setTopBarView:(id)topBarView {
    self->_topBarView = topBarView;
    return;
}

// [0x411cb4..0x411cc0]
- (id)backBtn {
    return self->_backBtn;
}

// [0x411cc0..0x411cec]
- (void)setBackBtn:(id)backBtn {
    self->_backBtn = backBtn;
    return;
}

// [0x411cec..0x411cf8]
- (id)reelsTabBtn {
    return self->_reelsTabBtn;
}

// [0x411cf8..0x411d24]
- (void)setReelsTabBtn:(id)reelsTabBtn {
    self->_reelsTabBtn = reelsTabBtn;
    return;
}

// [0x411d24..0x411d30]
- (id)friendsTabBtn {
    return self->_friendsTabBtn;
}

// [0x411d30..0x411d5c]
- (void)setFriendsTabBtn:(id)friendsTabBtn {
    self->_friendsTabBtn = friendsTabBtn;
    return;
}

// [0x411d5c..0x411d68]
- (id)cameraBtn {
    return self->_cameraBtn;
}

// [0x411d68..0x411d94]
- (void)setCameraBtn:(id)cameraBtn {
    self->_cameraBtn = cameraBtn;
    return;
}

// [0x411d94..0x411da0]
- (id)sharedPlayer {
    return self->_sharedPlayer;
}

// [0x411da0..0x411dcc]
- (void)setSharedPlayer:(id)sharedPlayer {
    self->_sharedPlayer = sharedPlayer;
    return;
}

// [0x411dcc..0x411dd8]
- (id)sharedPlayerLayer {
    return self->_sharedPlayerLayer;
}

// [0x411dd8..0x411e04]
- (void)setSharedPlayerLayer:(id)sharedPlayerLayer {
    self->_sharedPlayerLayer = sharedPlayerLayer;
    return;
}

// [0x411e04..0x411e10]
- (id)itemObserver {
    return self->_itemObserver;
}

// [0x411e10..0x411e3c]
- (void)setItemObserver:(id)itemObserver {
    self->_itemObserver = itemObserver;
    return;
}

// [0x411e3c..0x411e48]
- (id)playingItemID {
    return self->_playingItemID;
}

// [0x411e48..0x411e54]
- (void)setPlayingItemID:(id)playingItemID {
    self->_playingItemID = playingItemID;
    return;
}

// [0x411e54..0x411e60]
- (NSUInteger)playingURLIdx {
    return self->_playingURLIdx;
}

// [0x411e60..0x411e6c]
- (void)setPlayingURLIdx:(NSUInteger)playingURLIdx {
    self->_playingURLIdx = playingURLIdx;
    return;
}

// [0x411e6c..0x411e78]
- (BOOL)userPaused {
    return self->_userPaused;
}

// [0x411e78..0x411e84]
- (void)setUserPaused:(BOOL)userPaused {
    self->_userPaused = userPaused;
    return;
}

// [0x411e84..0x411e90]
- (BOOL)heroMuted {
    return self->_heroMuted;
}

// [0x411e90..0x411e9c]
- (void)setHeroMuted:(BOOL)heroMuted {
    self->_heroMuted = heroMuted;
    return;
}

// [0x411e9c..0x411ea8]
- (id /* block */)onDismissCompleted {
    return self->_onDismissCompleted;
}

// [0x411ea8..0x411eb4]
- (void)setOnDismissCompleted:(id /* block */)onDismissCompleted {
    self->_onDismissCompleted = onDismissCompleted;
    return;
}


@end
