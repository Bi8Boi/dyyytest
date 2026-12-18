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
    r1 = [arg0[0x20] isAlbum];
    if (!r1) goto label_0x411f84;
    r2 = [arg0[0x20] musicPlayURLs];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x412048;
    r4 = [(id)*(arg0 + 0x28) userPaused];
    r5 = [(id)*(arg0 + 0x28) setUserPaused:arg2];
    r6 = [(id)*(arg0 + 0x28) sharedPlayer];
    r7 = [(id)*(arg0 + 0x28) userPaused];
    r8 = hook_or_fn_0x4128f8(*(arg0 + 0x28), v30, arg2, arg3);
    r9 = DY_SDK_CALL(dispatch_async, r8, &local_0x0, arg2, arg3);
    r10 = [(id)*(arg0 + 0x28) userPaused];
    r11 = [(id)*(arg0 + 0x28) heroMuted];
    r12 = [(id)*(arg0 + 0x30) showPausedIndicator:r10 muted:r11];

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
    r1 = [(id)*(arg0 + 0x20) heroMuted];
    r2 = [(id)*(arg0 + 0x20) setHeroMuted:arg2];
    r3 = [(id)*(arg0 + 0x20) heroMuted];
    r4 = [(id)*(arg0 + 0x20) sharedPlayer];
    r5 = [(id)r4 setMuted:r3];
    r6 = [(id)*(arg0 + 0x20) heroMuted];
    r7 = [(id)*(arg0 + 0x28) updatePausedMuteIcon:r6];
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
    r1 = [UIView animateWithDuration:&local_0x30 animations:arg3];
    r2 = [(id)*(arg0 + 0x20) sharedPlayer];
    r3 = [(id)*(arg0 + 0x20) userPaused];
    r4 = hook_or_fn_0x4128f8(*(arg0 + 0x20), (arg0 + 0x20), &local_0x30, arg3);
    r5 = DY_SDK_CALL(dispatch_async, r4, &local_0x0, &local_0x30, arg3);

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
    r1 = [(id)*(arg0 + 0x20) sharedPlayer];
    r2 = [(id)r1 currentItem];
    if (!r2) goto label_0x41230c;
    r3 = [(id)*(arg0 + 0x20) sharedPlayer];
    if (!r3) goto label_0x4122a0;
    r4 = [(id)r3 currentTime];
    goto label_0x4122a4;
    r5 = DY_SDK_CALL(CMTimeGetSeconds, &local_0x8, arg1, arg2, v30);
    r6 = [(id)*(arg0 + 0x20) sharedPlayer];
    r7 = [(id)r6 currentItem];
    if (!r7) goto label_0x4122ec;
    r8 = [(id)r7 duration];
    goto label_0x4122f0;
    r9 = DY_SDK_CALL(CMTimeGetSeconds, &local_0x8, arg1, arg2, v30);
    if (v9 <= 9218868437227405311) goto label_0x412324;

label_0x41230c: ;

label_0x412310: ;
    return v0;

label_0x412324: ;
    if (v9 > v8) goto label_0x412310;
    if (d9 ls 0.1) goto label_0x412310;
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
    r1 = [(id)*(arg0 + 0x20) homeFeedView];
    r2 = [(id)r1 tableView];
    r3 = [(id)r2 reloadData];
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
    r1 = [(id)arg0 rawAwemeModel];
    if (!r1) goto label_0x412478;
    r2 = hook_or_fn_0x401c3c(r1, arg1, v30, arg3);
    if (!r2) goto label_0x412480;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"sharedInstance", arg1, v30, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEShareService")) goto label_0x412498;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEShareService"), r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x412498;
    r5 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEShareService"), r3, v30);
    goto label_0x41249c;

label_0x412478: ;
    goto label_0x41258c;

label_0x412480: ;
    goto label_0x412588;
    if (w1 != 1) goto label_0x4125b8;
    r6 = DY_SDK_CALL(objc_begin_catch);
    r7 = DY_SDK_CALL(objc_end_catch, r6);

label_0x412498: ;

label_0x41249c: ;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"showPanelWithAweme:configurationHandler:onViewController:shareButton:");
    if (!0) goto label_0x412504;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r8);
    if (!(r9 & 1)) goto label_0x412504;
    r10 = [(id)arg0 rawAwemeModel];
    r11 = objc_msgSend(0, r8, r10);

label_0x4124e8: ;
    goto label_0x412584;
    if (w1 != 1) goto label_0x4125b8;
    r12 = DY_SDK_CALL(objc_begin_catch);
    r13 = DY_SDK_CALL(objc_end_catch, r12);

label_0x412504: ;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"share_implClassOfAWEShareAweme");
    if (!1) goto label_0x412584;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, 1, r14);
    if (!(r15 & 1)) goto label_0x412580;
    r16 = objc_msgSend(1, r14, v2);
    if (!r16) goto label_0x412578;
    r17 = [[(id)r16 alloc] init];
    if (!r17) goto label_0x41257c;
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, r17, r8);
    if (!(r18 & 1)) goto label_0x41257c;
    r19 = [(id)arg0 rawAwemeModel];
    r20 = objc_msgSend(r17, r8, r19);
    goto label_0x4124e8;

label_0x412578: ;

label_0x412580: ;
    return 0;
    goto label_0x4125a4;

label_0x4125a4: ;
    if (w1 != 1) goto label_0x4125b8;
    r21 = DY_SDK_CALL(objc_begin_catch);
    r22 = DY_SDK_CALL(objc_end_catch, r21);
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
    r1 = [(id)arg0 itemID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4127ec;
    r3 = [(id)arg0 rawAwemeModel];
    if (!r3) goto label_0x412630;
    r4 = [(id)arg0 rawAwemeModel];
    r5 = hook_or_fn_0x3a6164(r4, arg1, v30, arg3);
    if ((r5 & 1)) goto label_0x4127ec;

label_0x412630: ;
    if (!arg1) goto label_0x412660;
    r6 = [(id)arg1 class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6);
    r8 = [(id)r7 containsString:@"Hero"];
    if (!(r8 & 1)) goto label_0x412670;
    goto label_0x412678;

label_0x412660: ;
    r9 = hook_or_fn_0x3f5004(0);
    goto label_0x41267c;
    r10 = hook_or_fn_0x3f5004(arg1);
    *&local_0x28 = /* weak */ arg0;
    r11 = [(id)arg0 itemID];
    r12 = [(id)arg0 authorName];
    r13 = [(id)arg0 authorUID];
    r14 = [(id)arg0 commentCount];
    r15 = [(id)r11 length];
    if (!r15) goto label_0x4127c8;
    r16 = hook_or_fn_0x45cbb0(r15, &local_0x28);
    if (!r16) goto label_0x4127c8;
    r17 = hook_or_fn_0x3a2d8c(r16, &local_0x28);
    if (!r17) goto label_0x4127c4;
    if (!*0x88bc28) goto label_0x412744;
    r18 = [*0x88bc28 removeFromSuperview];
    *0x88bc28 = /* weak */ 0;

label_0x412744: ;
    r19 = [(id)r17 bounds];
    r20 = [[DIInsIGCommentSheet alloc] initWithFrame:r10 dark:r12 authorName:v4];
    r21 = [(id)r20 setAwemeID:r11];
    r22 = [(id)r20 setVideoAuthorUID:((r13 == 0) ? @"" : r13)];
    r23 = [(id)r20 setTotalCount:r14];
    r24 = [(id)r20 setOnCountChanged:&local_0x0];
    *0x88bc28 = /* weak */ r20;
    r25 = [(id)r17 addSubview:r20];
    r26 = [(id)r17 bringSubviewToFront:r20];
    r27 = [(id)r20 loadCommentsReset:1];
    r28 = [(id)r20 animateIn];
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
    r1 = [(id)*(arg0 + 0x20) setCommentCount:arg1];
    return *(arg0 + 0x20);

label_0x412848: ;
    return v0;
}

// [0x412850..0x4128f8]
DYVal hook_or_fn_0x412850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)*(arg0 + 0x20) topBarView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [(id)*(arg0 + 0x20) topBarView];
    r4 = [(id)r3 setUserInteractionEnabled:arg2];
    r5 = [(id)*(arg0 + 0x20) topNavGrad];
    r6 = [(id)r5 setOpacity:arg2];
    return *(arg0 + 0x20);
}

// [0x4128f8..0x412944]
DYVal hook_or_fn_0x4128f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88fbf0 != -1) goto label_0x41292c;

label_0x412914: ;
    return g_data_0x88fbe8;

label_0x41292c: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88fbf0, __global_block_0x41297c);
    goto label_0x412914;
    return (DYVal)DYVal();
}

// [0x412944..0x41297c]
DYVal hook_or_fn_0x412944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v2;
    if (arg0[0x28] != 1) goto label_0x41295c;
    return [arg0[0x20] setRate:arg2];

label_0x41295c: ;
    if (v0[0x29] != 1) goto label_0x41296c;
    return [v0[0x20] pause];

label_0x41296c: ;
    return [v0[0x20] setRate:v2];
}

// [0x41297c..0x4129d0] // GlobalBlock struct @ 0x74ba48
DYVal __global_block_invoke_0x41297c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(dispatch_queue_attr_make_with_qos_class, 0, 25, 0, arg3);
    r2 = DY_SDK_CALL(dispatch_queue_create, "com.dyins.home.avops", r1, 0, arg3);
    g_data_0x88fbe8 = r2;
    return r1;
}

// [0x4129d0..0x4129e8]
DYVal hook_or_fn_0x4129d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (arg0[0x28] != 1) goto label_0x4129e4;
    return [arg0[0x20] pause];

label_0x4129e4: ;
    return [(id)v0 play];
}

// [0x4129e8..0x412a18]
DYVal hook_or_fn_0x4129e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] pause];
    r2 = [arg0[0x20] replaceCurrentItemWithPlayerItem:0];
    return r2;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, 0, arg3);
    return DY_SDK_CALL(objc_end_catch, r3, arg1, 0, arg3);
}

// [0x412a18..0x412bd4] // Refs: AVPlayer, AVPlayerItem, AVPlayerLayer
DYVal hook_or_fn_0x412a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    DYVal v2, v29;
    if (!*(arg0 + 0x48)) goto label_0x412b90;
    if (*(arg0 + 0x48)->_heroPlayToken != arg0[0x50]) goto label_0x412b90;
    r1 = [(id)*(arg0 + 0x48) superview];
    if (!r1) goto label_0x412b90;
    if (!arg0[0x20]) goto label_0x412b9c;
    if (!arg0[0x28]) goto label_0x412bb4;

label_0x412a80: ;
    r2 = [AVPlayerItem playerItemWithURL:arg0[0x30]];
    r3 = [(id)r2 setPreferredForwardBufferDuration:arg0[0x30]];
    r4 = [arg0[0x20] setMuted:arg0[0x70]];
    r5 = [arg0[0x20] replaceCurrentItemWithPlayerItem:r2];
    if (arg0[0x58] < 0x1f5) goto label_0x412ad0;
    r6 = DY_SDK_CALL(CMTimeMake, arg0[0x58], 1000, r2);
    r7 = [arg0[0x20] seekToTime:(v29 - 0x58)];

label_0x412ad0: ;
    r8 = [arg0[0x20] play];
    if ((1f + -1) <= 0.02f) goto label_0x412af4;
    r9 = [arg0[0x20] setRate:v2];
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return *(arg0 + 0x48);
    r11 = [AVPlayer new];
    r12 = [(id)r11 setActionAtItemEnd:2];
    r13 = [(id)r11 setAutomaticallyWaitsToMinimizeStalling:1];
    if (arg0[0x28]) goto label_0x412a80;

label_0x412bb4: ;
    r14 = [AVPlayerLayer playerLayerWithPlayer:r11];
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
    r1 = [(id)*(arg0 + 0x48) superview];
    if (!r1) goto label_0x41302c;
    r2 = [(id)*(arg0 + 0x48) collectionView];
    r3 = [NSIndexPath indexPathForItem:arg0[0x58] inSection:0];
    r4 = [(id)r2 cellForItemAtIndexPath:r3];
    r5 = [DIInsHomeReelsPageCell class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, r3, 0);
    if (!(r6 & 1)) goto label_0x413084;
    r7 = [(id)*(arg0 + 0x48) setSharedPlayer:arg0[0x20]];
    r8 = [(id)*(arg0 + 0x48) setSharedPlayerLayer:arg0[0x28]];
    r9 = [(id)*(arg0 + 0x48) itemObserver];
    r10 = [(id)r9 attachToItem:arg0[0x30] onFailed:(v29 - 0xe8)];
    if ((arg0[0x68] & 1)) goto label_0x412fcc;
    if (!arg0[0x28]) goto label_0x412fcc;
    r11 = [CATransaction begin];
    r12 = [CATransaction setDisableActions:1];
    r13 = [arg0[0x28] setOpacity:1];
    r14 = [arg0[0x28] setVideoGravity:arg0[0x40]];
    r15 = [(id)r4 mediaContainer];
    r16 = [(id)r15 bounds];
    r17 = [arg0[0x28] setFrame:CGRectMake(d0, d1, d2, d3)];
    r18 = [(id)r4 mediaContainer];
    r19 = [(id)r18 layer];
    r20 = [(id)r4 coverIV];
    r21 = [(id)r20 layer];
    r22 = [(id)r19 insertSublayer:arg0[0x28] above:r21];
    r23 = [CATransaction commit];
    *(v29 - 0xf0) = /* weak */ arg0[0x28];
    *&local_0xf8 = /* weak */ (v29 - 0xf0);
    r24 = DY_SDK_CALL(CMTimeMake, 1, 30, arg0[0x28], r21);
    r25 = [NSValue valueWithCMTime:&local_0xb0];
    r26 = [NSArray arrayWithObjects:(v29 - 0x78) count:1];
    r27 = [(*arg0) addBoundaryTimeObserverForTimes:r26 queue:dispatch_main_q usingBlock:&local_0x78];
    g_data_0x74b100 = r27;
    r28 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380, r26, dispatch_main_q);
    r29 = DY_SDK_CALL(dispatch_after, r28, dispatch_main_q, &local_0x30, dispatch_main_q);
    r30 = __Block_object_dispose(&local_0xc8, 8, &local_0x30, dispatch_main_q);
    r31 = __Block_object_dispose(&local_0x130, 8, &local_0x30, dispatch_main_q);

label_0x412fcc: ;
    r32 = [(id)*(arg0 + 0x48) userPaused];
    if (!r32) goto label_0x413014;
    r33 = hook_or_fn_0x4128f8(r32);
    r34 = DY_SDK_CALL(dispatch_async, r33, &local_0x8);

label_0x413014: ;
    goto label_0x413084;

label_0x41302c: ;

label_0x413034: ;
    if (v8 != v9) goto label_0x413088;
    r35 = hook_or_fn_0x4128f8();
    r36 = DY_SDK_CALL(dispatch_async, r35, (v29 - 0xa0));
    if ((*stack_chk_guard) != &hook_or_fn_0x4130f0) goto label_0x4130a0;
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
    r1 = [arg0[0x20] pause];
    r2 = [arg0[0x20] replaceCurrentItemWithPlayerItem:0];
    return r2;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, 0, arg3);
    return DY_SDK_CALL(objc_end_catch, r3, arg1, 0, arg3);
}

// [0x413120..0x413200] // Refs: NSString
DYVal hook_or_fn_0x413120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x4131f0;
    if (*(arg0 + 0x28)->_heroPlayToken != arg0[0x30]) goto label_0x4131f0;
    r1 = [(id)*(arg0 + 0x28) superview];
    if (!r1) goto label_0x4131f0;
    r2 = [(id)arg1 localizedDescription];
    r3 = [NSString stringWithFormat:@"idx=%lu err=%@"];
    r4 = hook_or_fn_0x3748f8(@"hero_video_err", r3, @"idx=%lu err=%@", arg3);
    r5 = [arg0[0x20] count];
    if ((arg0[0x38] + 1) >= r5) goto label_0x4131f0;
    r6 = [(id)*(arg0 + 0x28) playItemAtIndex:@"idx=%lu err=%@" urlIndex:(arg0[0x38] + 1)];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x40f95c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setAutoresizingMask:18];
    r5 = [(id)r1 bounds];
    r6 = [[UIView alloc] initWithFrame:CGRectMake(frame, d1, d2, d3)];
    r1->_backdropView = r6;
    r7 = [r1->_backdropView setAutoresizingMask:18];
    r8 = [UIColor blackColor];
    r9 = [r1->_backdropView setBackgroundColor:r8];
    r10 = [r1->_backdropView setAlpha:0.0];
    r11 = [(id)r1 addSubview:r1->_backdropView];
    r12 = [(id)r1 bounds];
    r13 = [[UIView alloc] initWithFrame:CGRectMake(0.0, d1, d2, d3)];
    r1->_stageView = r13;
    r14 = [UIColor blackColor];
    r15 = [r1->_stageView setBackgroundColor:r14];
    r16 = [r1->_stageView setClipsToBounds:1];
    r17 = [r1->_stageView layer];
    r18 = [(id)r17 setCornerCurve:(*kCACornerCurveContinuous)];
    r19 = [(id)r1 addSubview:r1->_stageView];
    r20 = [UICollectionViewFlowLayout new];
    r21 = [(id)r20 setScrollDirection:0];
    r22 = [(id)r20 setMinimumLineSpacing:0];
    r23 = [(id)r20 setMinimumInteritemSpacing:0];
    r24 = [r1->_stageView bounds];
    r25 = [[UICollectionView alloc] initWithFrame:r20 collectionViewLayout:v3];
    r1->_collectionView = r25;
    r26 = [r1->_collectionView setAutoresizingMask:18];
    r27 = [UIColor blackColor];
    r28 = [r1->_collectionView setBackgroundColor:r27];
    r29 = [r1->_collectionView setPagingEnabled:1];
    r30 = [r1->_collectionView setShowsVerticalScrollIndicator:0];
    r31 = [r1->_collectionView setDataSource:r1];
    r32 = [r1->_collectionView setDelegate:r1];
    r33 = [r1->_collectionView setContentInsetAdjustmentBehavior:2];
    r34 = [DIInsHomeReelsPageCell class];
    r35 = [r1->_collectionView registerClass:r34 forCellWithReuseIdentifier:@"reels"];
    r36 = [r1->_stageView addSubview:r1->_collectionView];
    r37 = CAGradientLayer.layer;
    r1->_topNavGrad = r37;
    r38 = [UIColor colorWithWhite:r1->_collectionView alpha:@"reels"];
    r39 = [(id)r38 CGColor];
    r40 = [UIColor colorWithWhite:r1->_collectionView alpha:@"reels"];
    r41 = [(id)r40 CGColor];
    r42 = [NSArray arrayWithObjects:&local_0x18 count:2];
    r43 = [r1->_topNavGrad setColors:r42];
    r44 = [r1->_topNavGrad setStartPoint:r42];
    r45 = [r1->_topNavGrad setEndPoint:r42];
    r46 = [r1->_stageView layer];
    r47 = [(id)r46 addSublayer:r1->_topNavGrad];
    r48 = [UIView new];
    r1->_topBarView = r48;
    r49 = [UIColor clearColor];
    r50 = [r1->_topBarView setBackgroundColor:r49];
    r51 = [r1->_topBarView setAlpha:0.0];
    r52 = [r1->_stageView addSubview:r1->_topBarView];
    r53 = [UIButton buttonWithType:0];
    r1->_backBtn = r53;
    r54 = [r1->_backBtn setAccessibilityLabel:@"返回"];
    if (g_data_0x88fbd0 != -1) goto label_0x40f984;

label_0x40f7b8: ;
    r55 = [r1->_backBtn setImage:g_data_0x88fbc8 forState:0];
    r56 = [r1->_backBtn addTarget:r1 action:@selector(handleBackTap) forControlEvents:64];
    r57 = [r1->_topBarView addSubview:r1->_backBtn];
    r58 = hook_or_fn_0x4588b8(r57, r1->_backBtn, @selector(handleBackTap));
    r59 = [(id)r1 makeTopTitleBtn:r58 alpha:@selector(handleReelsTabTap) action:64];
    r1->_reelsTabBtn = r59;
    r60 = [r1->_topBarView addSubview:r1->_reelsTabBtn];
    r61 = hook_or_fn_0x458964(r60, r1->_reelsTabBtn, @selector(handleReelsTabTap));
    r62 = [(id)r1 makeTopTitleBtn:r61 alpha:@selector(handleFriendsTabTap) action:64];
    r1->_friendsTabBtn = r62;
    r63 = [r1->_topBarView addSubview:r1->_friendsTabBtn];
    r64 = [UIButton buttonWithType:0];
    r1->_cameraBtn = r64;
    r65 = [r1->_cameraBtn setAccessibilityLabel:@"打开相机"];
    if (g_data_0x88fbe0 != -1) goto label_0x40f99c;

label_0x40f8a8: ;
    r66 = [r1->_cameraBtn setImage:g_data_0x88fbd8 forState:0];
    r67 = [r1->_cameraBtn addTarget:r1 action:@selector(handleCameraTap) forControlEvents:64];
    r68 = [r1->_topBarView addSubview:r1->_cameraBtn];
    r69 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleDismissPan:)];
    r1->_dismissPan = r69;
    r70 = [r1->_dismissPan setDelegate:r1];
    r71 = [r1->_stageView addGestureRecognizer:r1->_dismissPan];
    r72 = NSNotificationCenter.defaultCenter;
    r73 = [(id)r72 addObserver:r1 selector:@selector(handleLoop:) name:(*AVPlayerItemDidPlayToEndTimeNotification) object:0];
    r74 = NSNotificationCenter.defaultCenter;
    r75 = [(id)r74 addObserver:r1 selector:@selector(handleCleanScreenChanged:) name:@"DIInsCleanScreenDidChangeNotification" object:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x40f9b4;
    return r1;

label_0x40f984: ;
    r76 = DY_SDK_CALL(dispatch_once, 0x88fbd0, __global_block_0x414420);
    goto label_0x40f7b8;

label_0x40f99c: ;
    r77 = DY_SDK_CALL(dispatch_once, 0x88fbe0, __global_block_0x41429c);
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
    r1 = [UIView animateWithDuration:&local_0x48 animations:v3];
    r2 = [self collectionView];
    r3 = [(id)r2 visibleCells];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (!r4) goto label_0x40fa9c;

label_0x40fa50: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x40fa60;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [DIInsHomeReelsPageCell class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6);
    if (!(r7 & 1)) goto label_0x40fa84;
    r8 = [(*v8)[0] applyCleanScreen:g_data_0x88bec7 animated:1];
    if ((0 + 1) < r4) goto label_0x40fa54;
    r9 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (r9) goto label_0x40fa50;
    if ((*stack_chk_guard) != (*v8)) goto label_0x40fac0;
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
    r1 = [UIButton buttonWithType:0];
    r2 = [(id)r1 setTitle:makeTopTitleBtn forState:0];
    r3 = [UIColor colorWithWhite:makeTopTitleBtn alpha:0];
    r4 = [(id)r1 setTitleColor:r3 forState:0];
    r5 = [UIFont systemFontOfSize:r3 weight:0];
    r6 = [(id)r1 titleLabel];
    r7 = [(id)r6 setFont:r5];
    r8 = [UIColor blackColor];
    r9 = [(id)r8 CGColor];
    r10 = [(id)r1 titleLabel];
    r11 = [(id)r10 layer];
    r12 = [(id)r11 setShadowColor:r9];
    r13 = [(id)r1 titleLabel];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setShadowOpacity:r9];
    r16 = [(id)r1 titleLabel];
    r17 = [(id)r16 layer];
    r18 = [(id)r17 setShadowRadius:r9];
    r19 = [(id)r1 titleLabel];
    r20 = [(id)r19 layer];
    r21 = [(id)r20 setShadowOffset:r9];
    r22 = [(id)r1 addTarget:self action:alpha forControlEvents:64];
    return r1;
}

// [0x40fc5c..0x40fcb0]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self itemObserver];
    r2 = [(id)r1 detach];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 removeObserver:self];
    r5 = [super dealloc];
    return;
}

// [0x40fcb0..0x40ff68]
- (void)appendHeroItems:(id)appendHeroItems excludeHome:(BOOL)excludeHome {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = appendHeroItems.count;
    if (!r1) goto label_0x40ff50;
    r2 = [self superview];
    if (!r2) goto label_0x40ff50;
    if (!excludeHome) goto label_0x40fd18;
    r3 = [DIInsHomeFeedStore shared];
    r4 = [(id)r3 snapshotKnownItemIDs];
    goto label_0x40fd1c;

label_0x40fd18: ;
    r5 = [NSMutableArray array];
    r6 = [self heroPosts];
    r7 = [(id)r6 count];
    r8 = [appendHeroItems countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r8) goto label_0x40fedc;

label_0x40fd60: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x40fd70;
    r9 = DY_SDK_CALL(objc_enumerationMutation, appendHeroItems);

label_0x40fd70: ;
    if (!v8[0]) goto label_0x40fda4;
    r10 = [v8[0] itemID];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x40fda0;
    r12 = [v8[0] isAlbum];
    if (!r12) goto label_0x40fdb0;
    if ((0 + 1) < r8) goto label_0x40fd64;
    goto label_0x40fecc;

label_0x40fdb0: ;
    r13 = [v8[0] videoPlayURLs];
    r14 = [(id)r13 count];
    if (!r14) goto label_0x40fda4;
    r15 = [self heroSeenIDs];
    r16 = [v8[0] itemID];
    r17 = [(id)r15 containsObject:r16];
    if ((r17 & 1)) goto label_0x40fda4;
    if (!0) goto label_0x40fe28;
    r18 = [v8[0] itemID];
    r19 = [0 containsObject:r18];
    if ((r19 & 1)) goto label_0x40fda4;

label_0x40fe28: ;
    r20 = [self heroSeenIDs];
    r21 = [v8[0] itemID];
    r22 = [(id)r20 addObject:r21];
    r23 = [self heroPosts];
    r24 = [(id)r23 addObject:v8[0]];
    r25 = [(id)r5 count];
    r26 = [NSIndexPath indexPathForItem:(r25 + r7) inSection:0];
    r27 = [(id)r5 addObject:r26];
    r28 = [self heroPosts];
    r29 = [(id)r28 count];
    if (r29 hi 0xc7) goto label_0x40fedc;
    goto label_0x40fda4;

label_0x40fecc: ;
    r30 = [appendHeroItems countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r30) goto label_0x40fd60;
    r31 = [(id)r5 count];
    if (!r31) goto label_0x40ff48;
    r32 = [self superview];
    if (!r32) goto label_0x40ff48;
    r33 = [UIView performWithoutAnimation:&local_0x10];
    if ((*stack_chk_guard) != &hook_or_fn_0x4141e4) goto label_0x40ff64;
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
    r1 = [self heroLoadingMore];
    if ((r1 & 1)) goto label_0x410148;
    r2 = [self heroDataController];
    if (r2) goto label_0x40ffd0;
    if (DY_SDK_CALL(NSClassFromString, @"AWEFeedDoubleColumnListDataController")) goto label_0x40ffc0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEHotListDataController")) goto label_0x40ffd0;

label_0x40ffc0: ;
    r3 = [[(id)v0 alloc] init];
    r4 = [self setHeroDataController:r3];

label_0x40ffd0: ;
    r5 = [self heroDataController];
    *(v29 - 0x70) = /* weak */ self;
    if (!r5) goto label_0x410124;
    tmp6 = ((loadIndependentHeroStreamMore != 0) ? @"loadMoreWithCompletion:" : @"initFetchWithCompletion:");
    r7 = DY_SDK_CALL(NSSelectorFromString, tmp6, (v29 - 0x70));
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r7);
    if ((r8 & 1)) goto label_0x410050;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:", r7);
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r9);
    if (!(r10 & 1)) goto label_0x410130;
    r11 = [self setHeroLoadingMore:1];
    r12 = objc_msgSend(r5, r9, &local_0x38);
    r13 = DY_SDK_CALL(dispatch_time, 0, 0xd09dc300, &local_0x38);
    r14 = DY_SDK_CALL(dispatch_after, r13, dispatch_main_q, &local_0x0);
    r15 = __Block_object_dispose(&local_0x78, 8, &local_0x0);
    goto label_0x410138;

label_0x410124: ;
    (&local_0x98[0x10])(&local_0x98);
    return;
    goto label_0x410138;

label_0x410130: ;
    (&local_0x98[0x10])(&local_0x98);
    return;

label_0x410148: ;
    return;
    if (w1 != 1) goto label_0x410188;
    r16 = DY_SDK_CALL(objc_begin_catch, v0);
    *(v8 + 0x18) = 1;
    r17 = [(id)r13 setHeroLoadingMore:0];
    (&local_0x98[0x10])(&local_0x98, 0);
    return;
    r18 = DY_SDK_CALL(objc_end_catch, r16, 0);
    goto label_0x41010c;
    r19 = DY_SDK_CALL(objc_end_catch, r18, 0);
    r20 = __Block_object_dispose(&local_0x78, 8, 0);
    goto label_0x4101c8;
    goto label_0x4101c4;
    if (8 != 1) goto label_0x4101d0;
    r21 = DY_SDK_CALL(objc_begin_catch, r20, 8, 0);
    r22 = [(id)r13 setHeroDataController:0];
    r23 = DY_SDK_CALL(objc_end_catch, r21, 8, 0);
    goto label_0x40ffd0;
    r24 = DY_SDK_CALL(objc_end_catch, r23, 8, 0);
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
    r1 = [self safeAreaInsets];
    r2 = [CATransaction begin];
    r3 = [CATransaction setDisableActions:1];
    r4 = [self topNavGrad];
    r5 = [(id)r4 setFrame:CGRectMake(0.0, 0.0, d2, 216)];
    r6 = hook_or_fn_0x44d0c8(r4, v30, 1);
    r7 = [self topNavGrad];
    r8 = [(id)r7 setOpacity:1];
    r9 = [CATransaction commit];
    r10 = [self topBarView];
    r11 = [(id)r10 setFrame:CGRectMake(0.0, 0.0, d2, 216)];
    r12 = [self backBtn];
    r13 = [(id)r12 setFrame:CGRectMake(18, 0.0, d2, 216)];
    r14 = [self cameraBtn];
    r15 = [(id)r14 setFrame:CGRectMake(-55, 0.0, d2, 216)];
    if (!r6) goto label_0x410324;
    r16 = NSUserDefaults.standardUserDefaults;
    r17 = [(id)r16 boolForKey:@"DYInsXStyleHideTopRight"];

label_0x410324: ;
    r18 = [self cameraBtn];
    r19 = [(id)r18 setHidden:r17];
    r20 = [self reelsTabBtn];
    r21 = [(id)r20 sizeThatFits:r17];
    r22 = [self friendsTabBtn];
    r23 = [(id)r22 sizeThatFits:r17];
    r24 = [self reelsTabBtn];
    r25 = [(id)r24 setFrame:CGRectMake(10.5, 0.5, d2, 29)];
    r26 = [self friendsTabBtn];
    r27 = [(id)r26 setFrame:CGRectMake(((d0 + 4) + ((d8 - (((d0 + 4) + 16) + (d0 + 4))) * 0.5)), 0.5, d2, 29)];
    return;
}

// [0x410408..0x4104cc]
- (void)refreshStyleForVisibleCells {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8;
    r1 = [self bounds];
    r2 = [self layoutTopBarForSize:v2];
    r3 = [self collectionView];
    r4 = [(id)r3 visibleCells];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x4104b4;

label_0x410464: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x410474;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [DIInsHomeReelsPageCell class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r7);
    if (!(r8 & 1)) goto label_0x4104a0;
    r9 = [(*v8)[0] refreshControls];
    r10 = [(*v8)[0] setNeedsLayout];
    r11 = [(*v8)[0] layoutIfNeeded];
    if ((0 + 1) < r5) goto label_0x410468;
    r12 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x410464;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4104c8;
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self layoutTopBarForSize:v2];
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
    r1 = presentInWindow.bounds;
    r2 = [self setFrame:CGRectMake(presentInWindow, clickedItem, fromRect, handoffPlayer)];
    r3 = [self setClickedItem:clickedItem];
    r4 = [NSMutableArray arrayWithObject:clickedItem];
    r5 = [self setHeroPosts:r4];
    r6 = [clickedItem itemID];
    r7 = [NSMutableSet setWithObject:((r6 == 0) ? @"" : r6)];
    r8 = [self setHeroSeenIDs:r7];
    r9 = [DIHomePlayerItemObserver new];
    r10 = [self setItemObserver:r9];
    r11 = [self setInitialSourceRect:r9];
    r12 = [self setCurrentIndex:0];
    r13 = [self setSharedPlayer:fromRect];
    r14 = [self setSharedPlayerLayer:handoffPlayer];
    r15 = [self setPlayingItemID:layer];
    r16 = presentInWindow.bounds;
    r17 = [self stageView];
    r18 = [(id)r17 setFrame:CGRectMake(presentInWindow, clickedItem, fromRect, handoffPlayer)];
    r19 = [self layoutTopBarForSize:layer];
    r20 = [self collectionView];
    r21 = [(id)r20 reloadData];
    r22 = [self collectionView];
    r23 = [(id)r22 layoutIfNeeded];
    r24 = [self loadIndependentHeroStreamMore:0];
    r25 = [self collectionView];
    r26 = [NSIndexPath indexPathForItem:0 inSection:0];
    r27 = [(id)r25 cellForItemAtIndexPath:r26];
    r28 = [DIInsHomeReelsPageCell class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, r26, 0);
    if (!(r29 & 1)) goto label_0x4108a4;
    r30 = [clickedItem isAlbum];
    if ((r30 & 1)) goto label_0x4108a0;
    r31 = [self playingItemID];
    r32 = [clickedItem itemID];
    r33 = [(id)r31 isEqualToString:r32];
    if (!r33) goto label_0x410898;
    r34 = [self sharedPlayer];
    if (!r34) goto label_0x410898;
    r35 = [self sharedPlayerLayer];
    if (!r35) goto label_0x4108a0;
    r36 = [self sharedPlayer];
    r37 = [(id)r36 setMuted:0];
    r38 = [clickedItem mediaAspectRatio];
    tmp39 = ((presentInWindow > 0.72) ? AVLayerVideoGravityResizeAspectFill : AVLayerVideoGravityResizeAspect);
    r40 = [self sharedPlayerLayer];
    r41 = [(id)r40 setVideoGravity:(*tmp39)];
    r42 = [self sharedPlayerLayer];
    r43 = [(id)r42 removeFromSuperlayer];
    r44 = [(id)r27 mediaContainer];
    r45 = [(id)r44 bounds];
    r46 = [self sharedPlayerLayer];
    r47 = [(id)r46 setFrame:CGRectMake(presentInWindow, 0.72, fromRect, handoffPlayer)];
    r48 = [(id)r27 mediaContainer];
    r49 = [(id)r48 layer];
    r50 = [self sharedPlayerLayer];
    r51 = [(id)r27 coverIV];
    r52 = [(id)r51 layer];
    r53 = [(id)r49 insertSublayer:r50 above:r52];
    r54 = [self sharedPlayer];
    r55 = [(id)r54 play];
    goto label_0x41089c;

label_0x4108a4: ;
    r56 = DY_SDK_CALL(CGRectIsEmpty);
    if (r56) goto label_0x4108c4;
    if (d9 > 40) goto label_0x4108e0;

label_0x4108c4: ;
    r57 = DY_SDK_CALL(CGRectInset);

label_0x4108e0: ;
    r58 = [self backdropView];
    r59 = [(id)r58 setAlpha:0.0];
    r60 = [self topBarView];
    r61 = [(id)r60 setAlpha:0.0];
    r62 = [self stageView];
    r63 = [(id)r62 setAlpha:1];
    r64 = [self stageView];
    r65 = [(id)r64 layer];
    r66 = [(id)r65 setCornerRadius:16];
    r67 = DY_SDK_CALL(CGAffineTransformMakeScale, r64);
    r68 = [self stageView];
    r69 = [(id)r68 setTransform:&local_0xa0];
    r70 = DY_SDK_CALL(CGRectGetMidX, r68, &local_0xa0);
    r71 = DY_SDK_CALL(CGRectGetMidY, r70, &local_0xa0);
    r72 = [self stageView];
    r73 = [(id)r72 setCenter:&local_0xa0];
    r74 = [presentInWindow addSubview:self];
    r75 = [presentInWindow bringSubviewToFront:self];
    r76 = [clickedItem itemID];
    r77 = [NSString stringWithFormat:@"enter item=%@"];
    r78 = hook_or_fn_0x3748f8(@"hero_player", r77, @"enter item=%@");
    r79 = [[UISpringTimingParameters alloc] initWithDampingRatio:@"enter item=%@" initialVelocity:v3];
    r80 = [[UIViewPropertyAnimator alloc] initWithDuration:r79 timingParameters:v3];
    r81 = [(id)r80 addAnimations:&local_0x58];
    r82 = [(id)r80 addCompletion:&local_0x28];
    r83 = [(id)r80 startAnimation];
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
    r1 = [self itemObserver];
    r2 = [(id)r1 detach];
    r3 = [self homeFeedView];
    r4 = [self clickedItem];
    r5 = [(id)r4 itemID];
    r6 = [(id)r3 prepareVisibleCellForItemID:r5 scrollIfNeeded:0];
    r7 = [self bounds];
    if (!r6) goto label_0x410c40;
    r8 = [self window];
    if (!r8) goto label_0x410c40;
    r9 = [(id)r6 mediaHost];
    r10 = [(id)r6 mediaHost];
    r11 = [(id)r10 bounds];
    r12 = [(id)r9 convertRect:self toView:0];
    goto label_0x410c4c;

label_0x410c40: ;
    r13 = [self initialSourceRect];
    r14 = DY_SDK_CALL(CGRectIsEmpty, r13);
    if (r14) goto label_0x410c68;
    if (d12 > 40) goto label_0x410c88;

label_0x410c68: ;
    r15 = DY_SDK_CALL(CGRectInset);

label_0x410c88: ;
    r16 = [self sharedPlayer];
    r17 = [(id)r16 setMuted:1];
    r18 = [self currentIndex];
    if (!r6) goto label_0x410cfc;
    if (r18) goto label_0x410cfc;
    r19 = [self playingItemID];
    r20 = [(id)r6 item];
    r21 = [(id)r20 itemID];
    r22 = [(id)r19 isEqualToString:r21];

label_0x410cfc: ;
    r23 = [[UISpringTimingParameters alloc] initWithDampingRatio:v2 initialVelocity:v3];
    r24 = [[UIViewPropertyAnimator alloc] initWithDuration:r23 timingParameters:v3];
    r25 = [(id)r24 addAnimations:&local_0x38];
    r26 = [(id)r24 addCompletion:&local_0x0];
    r27 = [(id)r24 startAnimation];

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
    r1 = [(id)v0 velocityInView:v8];
    return ((d0 <= (d1 * 1.15)) ? 0 : (d0 > 0.0));
}

// [0x410e74..0x4110b0]
- (void)handleDismissPan:(id)handleDismissPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x30, local_0x8;
    DYVal v3;
    double d11 = 0.0;
    r1 = [handleDismissPan translationInView:self];
    r2 = [handleDismissPan velocityInView:self];
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, self);
    r5 = [handleDismissPan state];
    if (r5 != 2) goto label_0x410fe0;
    r6 = DY_SDK_CALL(CGAffineTransformMakeScale, r5, self);
    r7 = [self stageView];
    r8 = [(id)r7 setTransform:&local_0x30];
    r9 = [self bounds];
    r10 = DY_SDK_CALL(CGRectGetMidX, r9, &local_0x30);
    r11 = [self bounds];
    r12 = DY_SDK_CALL(CGRectGetMidY, r11, &local_0x30);
    r13 = [self stageView];
    r14 = [(id)r13 setCenter:&local_0x30];
    r15 = [self stageView];
    r16 = [(id)r15 layer];
    r17 = [(id)r16 setCornerRadius:26];
    r18 = [self backdropView];
    r19 = [(id)r18 setAlpha:-0.85];
    r20 = [self topBarView];
    r21 = [(id)r20 setAlpha:-2.2];
    goto label_0x41108c;
    r22 = [handleDismissPan state];
    if (r22 == 3) goto label_0x410ff8;
    r23 = [handleDismissPan state];
    if (r23 != 4) goto label_0x411090;
    r24 = [handleDismissPan state];
    if (r24 != 3) goto label_0x41102c;
    if (d11 <= 0.22) goto label_0x41102c;
    r25 = [(id)r20 performSmoothDismiss];
    goto label_0x411090;
    r26 = [[UISpringTimingParameters alloc] initWithDampingRatio:&local_0x30 initialVelocity:v3];
    r27 = [[UIViewPropertyAnimator alloc] initWithDuration:r26 timingParameters:v3];
    r28 = [(id)r27 addAnimations:&local_0x8];
    r29 = [(id)r27 startAnimation];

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
    [self performSmoothDismiss];
    return;
}

// [0x4110b4..0x4110d8]
- (void)handleCameraTap {
    DYVal r1, r2;
    r1 = [self performSmoothDismiss];
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500);
    DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, __global_block_0x4134ec);
    return;
}

// [0x4110d8..0x411158]
- (void)handleReelsTabTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self reelsTabBtn];
    r2 = [UIColor whiteColor];
    r3 = [(id)r1 setTitleColor:r2 forState:0];
    r4 = [self friendsTabBtn];
    r5 = [UIColor colorWithWhite:r2 alpha:0];
    r6 = [(id)r4 setTitleColor:r5 forState:0];
    return;
}

// [0x411158..0x41117c]
- (void)handleFriendsTabTap {
    DYVal r1, r2;
    r1 = [self performSmoothDismiss];
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xbebc200);
    DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, __global_block_0x4134e8);
    return;
}

// [0x41117c..0x4112cc] // Keys: DYInsAutoPlayNext
- (void)handleLoop:(id)handleLoop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30;
    r1 = [self sharedPlayer];
    r2 = [handleLoop object];
    if (!r1) goto label_0x4112bc;
    r3 = [self userPaused];
    if ((r3 & 1)) goto label_0x4112bc;
    r4 = [self superview];
    if (!r4) goto label_0x4112bc;
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 boolForKey:@"DYInsAutoPlayNext"];
    if (!(r6 & 1)) goto label_0x411278;
    r7 = [self currentIndex];
    r8 = [self heroPosts];
    r9 = [(id)r8 count];
    if ((r7 + 1) >= r9) goto label_0x41127c;
    r10 = [self currentIndex];
    r11 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30, @"DYInsAutoPlayNext");
    goto label_0x4112bc;

label_0x41127c: ;
    r12 = hook_or_fn_0x4128f8();
    r13 = DY_SDK_CALL(dispatch_async, r12, &local_0x0);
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
    r1 = [self heroPosts];
    r2 = [(id)r1 count];
    if (playItemAtIndex >= r2) goto label_0x411650;
    r3 = [self heroPosts];
    r4 = [(id)r3 objectAtIndexedSubscript:playItemAtIndex];
    r5 = [(id)r4 isAlbum];
    if (!(r5 & 1)) goto label_0x41134c;
    r6 = [(id)r4 musicPlayURLs];
    goto label_0x41135c;

label_0x41134c: ;
    r7 = [(id)r4 videoPlayURLs];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x4114ac;
    r9 = [(id)r7 count];
    if (urlIndex >= r9) goto label_0x4114ac;
    r10 = [(id)r7 objectAtIndexedSubscript:urlIndex];
    r11 = [NSURL URLWithString:r10];
    if (!r11) goto label_0x411644;
    self->_heroPlayToken = (self->_heroPlayToken + 1);
    r12 = [self setUserPaused:0];
    r13 = [(id)r4 itemID];
    r14 = [self setPlayingItemID:r13];
    r15 = [self setPlayingURLIdx:urlIndex];
    r16 = [self itemObserver];
    r17 = [(id)r16 detach];
    r18 = [self sharedPlayer];
    r19 = [self sharedPlayerLayer];
    r20 = [(id)r19 removeFromSuperlayer];
    r21 = [self collectionView];
    r22 = [NSIndexPath indexPathForItem:playItemAtIndex inSection:0];
    r23 = [(id)r21 cellForItemAtIndexPath:r22];
    r24 = [DIInsHomeReelsPageCell class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24, r22, 0);
    if (!(r25 & 1)) goto label_0x411488;
    r26 = [self heroMuted];
    r27 = [(id)r23 showPausedIndicator:0 muted:r26];

label_0x411488: ;
    *(v29 - 0x88) = /* weak */ self;
    r28 = [self heroMuted];
    if (!r5) goto label_0x41154c;
    r29 = [(id)r4 musicBeginTimeMs];
    goto label_0x411550;

label_0x4114ac: ;
    r30 = [(id)r28 itemObserver];
    r31 = [(id)r30 detach];
    r32 = [(id)r28 sharedPlayer];
    r33 = [(id)r28 sharedPlayerLayer];
    r34 = [(id)r33 removeFromSuperlayer];
    r35 = [(id)r28 setPlayingItemID:0];
    if (!r32) goto label_0x411644;
    r36 = hook_or_fn_0x4128f8(r35, 0);
    r37 = DY_SDK_CALL(dispatch_async, r36, (v29 - 0x80), 0);
    goto label_0x411640;

label_0x41154c: ;

label_0x411550: ;
    r38 = [(id)r4 mediaAspectRatio];
    tmp39 = ((d0 > 0.72) ? AVLayerVideoGravityResizeAspectFill : AVLayerVideoGravityResizeAspect);
    r40 = hook_or_fn_0x4128f8((*tmp39));
    r41 = DY_SDK_CALL(dispatch_async, r40, &local_0x30);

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
    r1 = [self heroPosts];
    r2 = [(id)r1 count];
    return r2;
}

// [0x411698..0x4116b0]
- (CGSize)collectionView:(id)collectionView layout:(id)layout sizeForItemAtIndexPath:(id)sizeForItemAtIndexPath {
    DYVal r1;
    r1 = collectionView.bounds;
    return CGSizeMake(collectionView, layout);
}

// [0x4116b0..0x41199c]
- (id)collectionView:(id)collectionView cellForItemAtIndexPath:(id)cellForItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x28, local_0x50, local_0x78, local_0xa0;
    DYVal v0, v29;
    r1 = [collectionView dequeueReusableCellWithReuseIdentifier:@"reels" forIndexPath:cellForItemAtIndexPath];
    r2 = [cellForItemAtIndexPath item];
    r3 = [self heroPosts];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x411910;
    r5 = [self heroPosts];
    r6 = [cellForItemAtIndexPath item];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [(id)r1 configureWithItem:r7];
    *(v29 - 0x70) = /* weak */ self;
    *(v29 - 0x78) = /* weak */ r1;
    r9 = [(id)r1 setOnTogglePlay:(v29 - 0xb0)];
    r10 = [(id)r1 setOnToggleHeroMute:&local_0xa0];
    r11 = [(id)r1 setOnLongPressClear:&local_0x78];
    r12 = [(id)r1 applyCleanScreen:g_data_0x88bec7 animated:0];
    r13 = [(id)r1 setOnQueryProgress:&local_0x50];
    r14 = [(id)r1 setOnComment:&local_0x28];
    r15 = [(id)r1 setOnShare:__global_block_0x4123dc];
    r16 = [(id)r1 setOnMore:__global_block_0x4123d4];
    r17 = [(id)r1 setOnStateChanged:&local_0x0];
    r18 = [cellForItemAtIndexPath item];
    r19 = [self heroPosts];
    r20 = [(id)r19 count];
    if (r18 < (r20 - 3)) goto label_0x4118d8;
    r21 = [self loadIndependentHeroStreamMore:1];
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
    r1 = [scrollViewDidEndDecelerating contentOffset];
    r2 = scrollViewDidEndDecelerating.bounds;
    r3 = DY_SDK_CALL(CGRectGetHeight, scrollViewDidEndDecelerating, v30, scrollViewDidEndDecelerating);
    r4 = [self currentIndex];
    if (scrollViewDidEndDecelerating == r4) goto label_0x411a1c;
    r5 = [self setCurrentIndex:scrollViewDidEndDecelerating];
    r6 = [self playItemAtIndex:scrollViewDidEndDecelerating urlIndex:0];
    r7 = [self heroPosts];
    r8 = [(id)r7 count];
    if (scrollViewDidEndDecelerating >= (r8 - 3)) goto label_0x411a24;

label_0x411a1c: ;
    return;
    [self loadIndependentHeroStreamMore:1];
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
    [(id)v0 scrollViewDidEndDecelerating:v2];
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

// [0x411eb4..0x411f2c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
