// ============================================================================
//  DIInsHomeFeedContainerView.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeFeedContainerView : UIView <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x8881f8 | Instance Size: 160 bytes
//  Members   : 21 ivars, 25 properties, 76 methods, 121 helper/hook funcs
//  Class Refs: AVPlayer, AVPlayerItem, AVPlayerLayer, AWENormalModeTabBar, AWERouter, CATransaction, DAIInsDialogAction, DAITheme (+36 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x413200..0x41327c] // Refs: CATransaction
DYVal hook_or_fn_0x413200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v8;
    if (!(arg0[0x20][0x8][0x18] & 1)) goto label_0x413214;
    return arg0;

label_0x413214: ;
    *(v8 + 0x18) = 1;
    if (!*(v0 + 0x28)) goto label_0x413270;
    r1 = DYMsg(*(v0 + 0x28), @selector(superlayer));
    if (!r1) goto label_0x413270;
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r3 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r4 = DYMsg(*(v0 + 0x28), @selector(setOpacity:), 1);
    r5 = DYMsg(objc_getClass("CATransaction"), @selector(commit));

label_0x413270: ;
    return *(v0 + 0x28);
}

// [0x41327c..0x4132d8]
DYVal hook_or_fn_0x41327c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x28][0x8][0x28]) goto label_0x4132c4;
    r1 = DYMsg(*(arg0 + 0x30), @selector(removeTimeObserver:), arg0[0x28][0x8][0x28]);

label_0x4132b4: ;
    *(arg0[0x28][0x8] + 0x28) = 0;
    return arg0[0x28][0x8][0x28];

label_0x4132c4: ;
    return v0;
    r2 = DYCallSDK(objc_begin_catch);
    r3 = DYCallSDK(objc_end_catch, r2);
    goto label_0x4132b4;
    return (DYVal)DYVal();
}

// [0x4132d8..0x413364]
DYVal hook_or_fn_0x4132d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal w1;
    if (!*(arg0 + 0x30)) goto label_0x413314;
    if (*(arg0 + 0x30)->_heroPlayToken != arg0[0x40]) goto label_0x413314;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    goto label_0x413340;
    if (!arg0[0x28][0x8][0x28]) goto label_0x413340;
    r1 = DYMsg(*(arg0 + 0x38), @selector(removeTimeObserver:), arg0[0x28][0x8][0x28]);

label_0x413338: ;
    *(arg0[0x28][0x8] + 0x28) = 0;

label_0x413340: ;
    return *(arg0 + 0x30);
    if (w1 != 1) goto label_0x413360;
    r2 = DYCallSDK(objc_begin_catch, *(arg0 + 0x30));
    r3 = DYCallSDK(objc_end_catch, r2);
    goto label_0x413338;

label_0x413360: ;
    r4 = __Unwind_Resume();

label_0x413314: ;
    return (DYVal)DYVal();
}

// [0x413364..0x413368]
DYVal hook_or_fn_0x413364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(pause));
}

// [0x413368..0x41338c]
DYVal hook_or_fn_0x413368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
}

// [0x41338c..0x4133b0]
DYVal hook_or_fn_0x41338c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x4133b0..0x4133d0]
DYVal hook_or_fn_0x4133b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), 8, arg3);
}

// [0x4133d0..0x41349c] // Refs: NSIndexPath
DYVal hook_or_fn_0x4133d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(superview));
    if (!r1) goto label_0x413480;
    r2 = DYMsg(arg0[0x20], @selector(userPaused));
    if ((r2 & 1)) goto label_0x413480;
    r3 = DYMsg(r1, @selector(setCurrentIndex:), arg2);
    r4 = DYMsg(arg0[0x20], @selector(collectionView));
    r5 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), arg0[0x28], 0);
    r6 = DYMsg(r4, @selector(scrollToItemAtIndexPath:atScrollPosition:animated:), r5, 1, 1);
    r7 = DYMsg(r4, @selector(playItemAtIndex:urlIndex:), r5, 0);
    r8 = DYMsg(r7, @selector(heroPosts));
    r9 = DYMsg(r8, @selector(count));
    if (r5 >= (r9 - 3)) goto label_0x413488;

label_0x413480: ;
    return v0;
    return DYMsg(arg0[0x20], @selector(loadIndependentHeroStreamMore:), 1);

label_0x413488: ;
    return (DYVal)DYVal();
}

// [0x41349c..0x4134e8]
DYVal hook_or_fn_0x41349c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(currentItem));
    if (r1 != arg0[0x28]) goto label_0x4134e0;
    r2 = DYMsg(arg0[0x20], @selector(seekToTime:), &local_0x0);
    r3 = DYMsg(arg0[0x20], @selector(play));

label_0x4134e0: ;
    return v0;
}

// [0x4134e8..0x4134ec] // GlobalBlock struct @ 0x74b1b8
DYVal __global_block_invoke_0x4134e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x46a3c0(arg0, arg1, arg2, arg3);
}

// [0x4134ec..0x4134f0] // GlobalBlock struct @ 0x74b198
DYVal __global_block_invoke_0x4134ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x46a294(arg0, arg1, arg2, arg3);
}

// [0x4134f0..0x4135b4]
DYVal hook_or_fn_0x4134f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(arg0[0x20], @selector(stageView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    r3 = DYMsg(arg0[0x20], @selector(bounds));
    r4 = DYCallSDK(CGRectGetMidX, r3, v30, &local_0x0, arg3);
    r5 = DYMsg(arg0[0x20], @selector(bounds));
    r6 = DYCallSDK(CGRectGetMidY, r5, v30, &local_0x0, arg3);
    r7 = DYMsg(arg0[0x20], @selector(stageView));
    r8 = DYMsg(r7, @selector(setCenter:), &local_0x0);
    r9 = DYMsg(arg0[0x20], @selector(stageView));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 0.0);
    r12 = DYMsg(arg0[0x20], @selector(backdropView));
    r13 = DYMsg(r12, @selector(setAlpha:), 1);
    r14 = DYMsg(arg0[0x20], @selector(topBarView));
    r15 = DYMsg(r14, @selector(setAlpha:), 1);
    return r14;
}

// [0x4135b4..0x4136a8]
DYVal hook_or_fn_0x4135b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(arg0[0x20], @selector(topBarView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(backdropView));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYMsg(arg0[0x20], @selector(stageView));
    r6 = DYMsg(r5, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerRadius:), 14);
    r8 = DYCallSDK(CGAffineTransformMakeScale, r5, v30, arg2, arg3);
    r9 = DYMsg(arg0[0x20], @selector(stageView));
    r10 = DYMsg(r9, @selector(setTransform:), &local_0x0);
    r11 = DYCallSDK(CGRectGetMidX, r9, v30, &local_0x0, arg3);
    r12 = DYCallSDK(CGRectGetMidY, r11, v30, &local_0x0, arg3);
    r13 = DYMsg(arg0[0x20], @selector(stageView));
    r14 = DYMsg(r13, @selector(setCenter:), &local_0x0);
    r15 = DYMsg(arg0[0x20], @selector(stageView));
    r16 = DYMsg(r15, @selector(setAlpha:), 0.92);
    return r15;
}

// [0x4136a8..0x413a14]
DYVal hook_or_fn_0x4136a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x8;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (arg0[0x30] != 1) goto label_0x413728;
    if (!arg0[0x20]) goto label_0x413728;
    r1 = DYMsg(arg0[0x28], @selector(sharedPlayer));
    if (!r1) goto label_0x413728;
    r2 = DYMsg(arg0[0x28], @selector(sharedPlayerLayer));
    if (!r2) goto label_0x413728;
    r3 = DYMsg(arg0[0x20], @selector(item));
    r4 = DYMsg(r3, @selector(userMuteOverride));
    if (r4 != 1) goto label_0x413848;
    goto label_0x413878;

label_0x413728: ;
    r5 = DYMsg(arg0[0x28], @selector(sharedPlayer));
    r6 = DYMsg(arg0[0x28], @selector(sharedPlayerLayer));
    r7 = DYMsg(r6, @selector(removeFromSuperlayer));
    if (!r5) goto label_0x41378c;
    r8 = hook_or_fn_0x4128f8(r7);
    r9 = DYCallSDK(dispatch_async, r8, &local_0x8);

label_0x41378c: ;
    r10 = DYMsg(arg0[0x28], @selector(homeFeedView));
    r11 = DYMsg(r10, @selector(setPlayer:), r5);
    r12 = DYMsg(arg0[0x28], @selector(homeFeedView));
    r13 = DYMsg(r12, @selector(setPlayerLayer:), r6);
    r14 = DYMsg(arg0[0x28], @selector(homeFeedView));
    r15 = DYMsg(r14, @selector(setPlayingItemID:), 0);
    r16 = DYMsg(arg0[0x28], @selector(setSharedPlayer:), 0);
    r17 = DYMsg(arg0[0x28], @selector(setSharedPlayerLayer:), 0);
    r18 = DYMsg(arg0[0x28], @selector(removeFromSuperview));
    r19 = hook_or_fn_0x468d68(r18, 0);
    r20 = DYMsg(arg0[0x28], @selector(onDismissCompleted));
    if (!r20) goto label_0x413834;
    r21 = DYMsg(arg0[0x28], @selector(onDismissCompleted));
    return (r21[0x10])(r21, 0);

label_0x413834: ;
    return v30;

label_0x413848: ;
    r22 = DYMsg(r21[0x20], @selector(item));
    r23 = DYMsg(r22, @selector(userMuteOverride));
    if (r23 == -1) goto label_0x413870;
    r24 = hook_or_fn_0x45e618(r23);
    goto label_0x413874;

label_0x413870: ;
    r25 = DYMsg(r21[0x28], @selector(sharedPlayer));
    r26 = hook_or_fn_0x413a14(r25, 1);
    r27 = DYMsg(r21[0x28], @selector(sharedPlayerLayer));
    r28 = DYMsg(r27, @selector(setVideoGravity:), DYVal(AVLayerVideoGravityResizeAspectFill));
    r29 = DYMsg(r21[0x28], @selector(sharedPlayerLayer));
    r30 = DYMsg(r29, @selector(removeFromSuperlayer));
    r31 = DYMsg(r21[0x20], @selector(mediaHost));
    r32 = DYMsg(r31, @selector(bounds));
    r33 = DYMsg(r21[0x28], @selector(sharedPlayerLayer));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r35 = DYMsg(r21[0x20], @selector(mediaHost));
    r36 = DYMsg(r35, @selector(layer));
    r37 = DYMsg(r21[0x28], @selector(sharedPlayerLayer));
    r38 = DYMsg(r21[0x20], @selector(coverIV));
    r39 = DYMsg(r38, @selector(layer));
    r40 = DYMsg(r36, @selector(insertSublayer:above:), r37, r39);
    r41 = DYMsg(r21[0x28], @selector(sharedPlayer));
    r42 = DYMsg(r21[0x28], @selector(homeFeedView));
    r43 = DYMsg(r42, @selector(setPlayer:), r41);
    r44 = DYMsg(r21[0x28], @selector(sharedPlayerLayer));
    r45 = DYMsg(r21[0x28], @selector(homeFeedView));
    r46 = DYMsg(r45, @selector(setPlayerLayer:), r44);
    r47 = DYMsg(r21[0x28], @selector(playingItemID));
    r48 = DYMsg(r21[0x28], @selector(homeFeedView));
    r49 = DYMsg(r48, @selector(setPlayingItemID:), r47);
    goto label_0x4137f0;

label_0x4137f0: ;
label_0x413874: ;
label_0x413878: ;
    return (DYVal)DYVal();
}

// [0x413a14..0x413a7c]
DYVal hook_or_fn_0x413a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    if (!arg0) goto label_0x413a70;
    r1 = hook_or_fn_0x4128f8(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, r1, &local_0x0, arg2, arg3);
    return arg0;

label_0x413a70: ;
    return (DYVal)DYVal();
}

// [0x413a7c..0x413aac]
DYVal hook_or_fn_0x413a7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(pause));
    r2 = DYMsg(arg0[0x20], @selector(replaceCurrentItemWithPlayerItem:), 0);
    return r2;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, 0, arg3);
    return DYCallSDK(objc_end_catch, r3, arg1, 0, arg3);
}

// [0x413aac..0x413ad4]
DYVal hook_or_fn_0x413aac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(setMuted:), arg0[0x28]);
    return r1;
    r2 = DYCallSDK(objc_begin_catch, r1, arg1, arg0[0x28], arg3);
    return DYCallSDK(objc_end_catch, r2, arg1, arg0[0x28], arg3);
}

// [0x413ad4..0x413b80]
DYVal hook_or_fn_0x413ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(backdropView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(stageView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    r5 = DYCallSDK(CGRectGetMidX, r3, arg1, &local_0x0, arg3);
    r6 = DYCallSDK(CGRectGetMidY, r5, arg1, &local_0x0, arg3);
    r7 = DYMsg(arg0[0x20], @selector(stageView));
    r8 = DYMsg(r7, @selector(setCenter:), &local_0x0);
    r9 = DYMsg(arg0[0x20], @selector(stageView));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 0.0);
    return r9;
}

// [0x413b80..0x413c60] // Refs: UIView
DYVal hook_or_fn_0x413b80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x0, arg3);
    r2 = DYMsg(arg0[0x20], @selector(playingItemID));
    r3 = DYMsg(arg0[0x28], @selector(itemID));
    r4 = DYMsg(r2, @selector(isEqualToString:), r3);
    if (!r4) goto label_0x413c44;
    r5 = DYMsg(arg0[0x20], @selector(sharedPlayer));
    r6 = DYMsg(r5, @selector(currentItem));
    if (!r6) goto label_0x413c4c;
    goto label_0x413c58;

label_0x413c4c: ;
    r7 = DYMsg(arg0[0x20], @selector(playItemAtIndex:urlIndex:), 0, 0);

label_0x413c58: ;
    return v0;

label_0x413c44: ;
    return (DYVal)DYVal();
}

// [0x413c60..0x413ce8]
DYVal hook_or_fn_0x413c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(topBarView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(topBarView));
    r4 = DYMsg(r3, @selector(setUserInteractionEnabled:), arg2);
    r5 = DYMsg(arg0[0x20], @selector(topNavGrad));
    r6 = DYMsg(r5, @selector(setOpacity:), arg2);
    return r5;
}

// [0x413ce8..0x413d48]
DYVal hook_or_fn_0x413ce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x3ef230(&local_0x8, (arg0 + 0x20), arg2, arg3);
    return (&local_0x8 + 0x20);
    r2 = __Unwind_Resume((&local_0x8 + 0x20), (arg0 + 0x20), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x413d48..0x413dc8]
DYVal hook_or_fn_0x413d48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x40);
}

// [0x413dc8..0x413e58]
DYVal hook_or_fn_0x413dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x413ddc;
    return arg0;

label_0x413ddc: ;
    *(v8 + 0x18) = 1;
    if (!*(v0 + 0x30)) goto label_0x413e4c;
    r1 = DYMsg(*(v0 + 0x30), @selector(setHeroLoadingMore:), 0);
    r2 = DYMsg(*(v0 + 0x30), @selector(heroPosts));
    r3 = DYMsg(r2, @selector(count));
    if (r3 >= 3) goto label_0x413e48;
    r4 = DYMsg(*(v0 + 0x30), @selector(superview));
    if (!r4) goto label_0x413e4c;
    return (v0[0x20][0x10])(v0[0x20], 0);
    goto label_0x413e4c;

label_0x413e4c: ;
    return *(v0 + 0x30);

label_0x413e48: ;
    return (DYVal)DYVal();
}

// [0x413e58..0x413e7c]
DYVal hook_or_fn_0x413e58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
}

// [0x413e7c..0x414118] // Refs: NSArray, NSMutableArray
DYVal hook_or_fn_0x413e7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    if ((arg0[0x38][0x8][0x18] & 1)) goto label_0x414104;
    *(arg0[0x38][0x8] + 0x18) = 1;
    if (!*(arg0 + 0x40)) goto label_0x414100;
    r1 = DYMsg(*(arg0 + 0x40), @selector(setHeroLoadingMore:), 0);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r2, 0, arg3);
    if (!(r3 & 1)) goto label_0x413ee8;
    r4 = DYMsg(arg0[0x20], @selector(count));
    if (!r4) goto label_0x413ee8;
    goto label_0x413f00;

label_0x413ee8: ;
    r5 = hook_or_fn_0x3eb5f4(arg0[0x28], @"dataSource");
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7);
    if (!(r8 & 1)) goto label_0x414038;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r9) goto label_0x414030;

label_0x413f50: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x413f60;
    r10 = DYCallSDK(objc_enumerationMutation, r5);

label_0x413f60: ;
    if (!v8[0]) goto label_0x413f94;
    r11 = DYMsg(v8[0], @selector(class));
    r12 = DYCallSDK(NSStringFromClass, r11);
    r13 = DYMsg(r12, @selector(containsString:), @"Aweme");
    if (!(r13 & 1)) goto label_0x413f9c;
    goto label_0x413ff0;

label_0x413f94: ;
    goto label_0x413fa0;

label_0x413f9c: ;

label_0x413fa0: ;
    r14 = hook_or_fn_0x3eb5f4(@"awemeModel");
    if (!r14) goto label_0x413fc4;
    goto label_0x413fe8;

label_0x413fc4: ;
    r15 = hook_or_fn_0x3eb5f4(v8[0], @"model");
    if (!v8[0]) goto label_0x413ff4;

label_0x413ff4: ;
    r16 = hook_or_fn_0x3f1b28(((r15 == 0) ? DYVal(v8[0] ) : DYVal(r15)));
    if (!r16) goto label_0x414010;
    r17 = DYMsg(r6, @selector(addObject:), r16);
    if ((0 + 1) < r9) goto label_0x413f54;
    r18 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r18) goto label_0x413f50;

label_0x414038: ;
    r19 = DYMsg(@selector(iconOnlyMode), @selector(heroPosts));
    r20 = DYMsg(r19, @selector(count));
    r21 = DYMsg(@selector(iconOnlyMode), @selector(appendHeroItems:excludeHome:), r6, 1);
    r22 = DYMsg(@selector(iconOnlyMode), @selector(heroPosts));
    r23 = DYMsg(r22, @selector(count));
    if (r23 != r20) goto label_0x4140ac;
    r24 = DYMsg(@selector(iconOnlyMode), @selector(heroPosts));
    r25 = DYMsg(r24, @selector(count));
    if (r25 > 2) goto label_0x4140b0;
    r26 = DYMsg(@selector(iconOnlyMode), @selector(appendHeroItems:excludeHome:), r6, 0);
    goto label_0x4140b0;

label_0x4140b0: ;
    r27 = DYMsg(@selector(iconOnlyMode), @selector(heroPosts));
    r28 = DYMsg(r27, @selector(count));
    if (r28 != r20) goto label_0x4140f4;
    r29 = DYMsg(@selector(iconOnlyMode), @selector(superview));
    if (!r29) goto label_0x4140f8;
    return (r18[0x30][0x10])(r18[0x30]);
    goto label_0x4140f8;
    if (stack_chk_guard != r18[0x30][0x10]) goto label_0x414114;
    return @selector(iconOnlyMode);

label_0x414114: ;

label_0x413f00: ;
label_0x413f54: ;
label_0x413fe8: ;
label_0x413ff0: ;
label_0x414010: ;
label_0x414030: ;
label_0x4140ac: ;
label_0x4140f4: ;
label_0x4140f8: ;
label_0x414100: ;
label_0x414104: ;
    return (DYVal)DYVal();
}

// [0x414118..0x4141e4] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x414118(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x20)) goto label_0x4141d4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(superview));
    if (!r1) goto label_0x4141d4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(appendHeroItems:excludeHome:), arg1, 1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(heroPosts));
    r4 = DYMsg(r3, @selector(count));
    if (r4 > 1) goto label_0x414180;
    r5 = DYMsg(*(arg0 + 0x20), @selector(appendHeroItems:excludeHome:), arg1, 0);

label_0x414180: ;
    r6 = DYMsg(*(arg0 + 0x20), @selector(heroPosts));
    r7 = DYMsg(r6, @selector(count));
    if (r7 > 1) goto label_0x4141d4;
    r8 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r9 = DYMsg(r8, @selector(posts));
    r10 = DYMsg(*(arg0 + 0x20), @selector(appendHeroItems:excludeHome:), r9, 0);
    return arg1;

label_0x4141d4: ;
    return (DYVal)DYVal();
}

// [0x4141e4..0x414214]
DYVal hook_or_fn_0x4141e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(collectionView));
    r2 = DYMsg(r1, @selector(insertItemsAtIndexPaths:), arg0[0x28]);
    return r1;
}

// [0x414214..0x41429c]
DYVal hook_or_fn_0x414214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(topBarView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(topBarView));
    r4 = DYMsg(r3, @selector(setUserInteractionEnabled:), arg2);
    r5 = DYMsg(arg0[0x20], @selector(topNavGrad));
    r6 = DYMsg(r5, @selector(setOpacity:), arg2);
    return r5;
}

// [0x41429c..0x414318] // GlobalBlock struct @ 0x74ba08 | Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal __global_block_invoke_0x41429c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r4 = DYMsg(r3, @selector(imageWithActions:), __global_block_0x414318);
    r5 = DYMsg(r4, @selector(imageWithRenderingMode:), 1);
    g_data_0x88fbd8 = r5;
    return r1;
}

// [0x414318..0x414420] // GlobalBlock struct @ 0x74ba28 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x414318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = DYMsg(r1, @selector(setStroke));
    r3 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r4 = DYMsg(r3, @selector(setLineWidth:), arg2);
    r5 = DYMsg(r3, @selector(stroke));
    r6 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r7 = DYMsg(r6, @selector(moveToPoint:), arg2);
    r8 = DYMsg(r6, @selector(addLineToPoint:), arg2);
    r9 = DYMsg(r6, @selector(addLineToPoint:), arg2);
    r10 = DYMsg(r6, @selector(addLineToPoint:), arg2);
    r11 = DYMsg(r6, @selector(setLineWidth:), arg2);
    r12 = DYMsg(r6, @selector(setLineJoinStyle:), 1);
    r13 = DYMsg(r6, @selector(stroke));
    r14 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r15 = DYMsg(r14, @selector(setLineWidth:), 1);
    r16 = DYMsg(r14, @selector(stroke));
    return r3;
}

// [0x414420..0x41449c] // GlobalBlock struct @ 0x74b9c8 | Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal __global_block_invoke_0x414420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r4 = DYMsg(r3, @selector(imageWithActions:), __global_block_0x41449c);
    r5 = DYMsg(r4, @selector(imageWithRenderingMode:), 1);
    g_data_0x88fbc8 = r5;
    return r1;
}

// [0x41449c..0x414520] // GlobalBlock struct @ 0x74b9e8 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x41449c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = DYMsg(r1, @selector(setStroke));
    r3 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r4 = DYMsg(r3, @selector(moveToPoint:), arg2);
    r5 = DYMsg(r3, @selector(addLineToPoint:), arg2);
    r6 = DYMsg(r3, @selector(addLineToPoint:), arg2);
    r7 = DYMsg(r3, @selector(setLineWidth:), arg2);
    r8 = DYMsg(r3, @selector(setLineCapStyle:), 1);
    r9 = DYMsg(r3, @selector(setLineJoinStyle:), 1);
    r10 = DYMsg(r3, @selector(stroke));
    return r3;
}

// [0x4179c0..0x4179c8]
DYVal hook_or_fn_0x4179c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(applyHeaderShiftLayout));
}

// [0x4179c8..0x4179ec]
DYVal hook_or_fn_0x4179c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x4179ec..0x417a24]
DYVal hook_or_fn_0x4179ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(toggleMuteForItem:cell:), arg1, arg2);
    return *(arg0 + 0x20);
}

// [0x417a24..0x417a60]
DYVal hook_or_fn_0x417a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleLongPressHold:forItem:), arg2, arg1);
    return *(arg0 + 0x20);
}

// [0x417a60..0x417a98]
DYVal hook_or_fn_0x417a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(openVideoPlayerWithZoomForItem:sourceCell:), arg1, arg2);
    return *(arg0 + 0x20);
}

// [0x417a98..0x417ac4]
DYVal hook_or_fn_0x417a98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4125bc(arg1, *(arg0 + 0x20), arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x417ac4..0x417b04]
DYVal hook_or_fn_0x417ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4123e8(arg1, arg2, arg2, arg3);
    if ((r1 & 1)) goto label_0x417af8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(presentPostMoreFallback:), arg1);

label_0x417af8: ;
    return arg1;
}

// [0x417b04..0x417b30]
DYVal hook_or_fn_0x417b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(presentPostMoreFallback:), arg1);
    return *(arg0 + 0x20);
}

// [0x417b30..0x417b64]
DYVal hook_or_fn_0x417b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(footerDots));
    r2 = DYMsg(r1, @selector(stopAnimating));
    return *(arg0 + 0x20);
}

// [0x417b64..0x417bac]
DYVal hook_or_fn_0x417b64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(setMuted:), arg0[0x28]);
    r2 = DYMsg(arg0[0x20], @selector(rate));
    if (d0 != 0.0) goto label_0x417b98;
    r3 = DYMsg(arg0[0x20], @selector(play));

label_0x417b98: ;
    return v0;
    r4 = DYCallSDK(objc_begin_catch);
    return DYCallSDK(objc_end_catch, r4);
}

// [0x417bac..0x417d44] // Refs: AVPlayer, AVPlayerItem, AVPlayerLayer
DYVal hook_or_fn_0x417bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal v29;
    if (!*(arg0 + 0x40)) goto label_0x417d38;
    r1 = DYMsg(*(arg0 + 0x40), @selector(playRequestToken));
    if (r1 != arg0[0x48]) goto label_0x417d38;
    if (!(g_data_0x88beef & 1)) goto label_0x417d38;
    if (arg0[0x20]) goto label_0x417c04;
    r2 = DYMsg(objc_getClass("AVPlayer"), @selector(new));
    r3 = DYMsg(r2, @selector(setActionAtItemEnd:), 2);
    r4 = DYMsg(r2, @selector(setAutomaticallyWaitsToMinimizeStalling:), 0);
    if (arg0[0x28]) goto label_0x417c38;
    r5 = DYMsg(objc_getClass("AVPlayerLayer"), @selector(playerLayerWithPlayer:), r2);
    r6 = DYMsg(r5, @selector(setVideoGravity:), DYVal(AVLayerVideoGravityResizeAspectFill));

label_0x417c38: ;
    r7 = DYMsg(objc_getClass("AVPlayerItem"), @selector(playerItemWithURL:), arg0[0x30]);
    r8 = DYMsg(r7, @selector(setPreferredForwardBufferDuration:), arg0[0x30]);
    r9 = DYMsg(r2, @selector(setMuted:), arg0[0x61]);
    r10 = DYMsg(r2, @selector(replaceCurrentItemWithPlayerItem:), r7);
    if (arg0[0x50] < 0x1f5) goto label_0x417c9c;
    r11 = DYCallSDK(CMTimeMake, arg0[0x50], 1000, r7);
    r12 = DYMsg(r2, @selector(seekToTime:), (v29 - 0x58));
    r13 = DYMsg(*(arg0 + 0x40), @selector(holdingPause));
    if ((r13 & 1)) goto label_0x417cac;
    r14 = DYMsg(r2, @selector(play));
    r15 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, (v29 - 0x58));
    return *(arg0 + 0x40);

label_0x417c04: ;
label_0x417c9c: ;
label_0x417cac: ;
label_0x417d38: ;
    return (DYVal)DYVal();
}

// [0x417d44..0x4181c8] // Refs: AVPlayerLayer, CATransaction
DYVal hook_or_fn_0x417d44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x30, local_0x70, local_0x8, local_0xb0, local_0xd8;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!*(arg0 + 0x40)) goto label_0x417e30;
    r1 = DYMsg(*(arg0 + 0x40), @selector(playRequestToken));
    if (r1 != arg0[0x48]) goto label_0x417dcc;
    if (!(g_data_0x88beef & 1)) goto label_0x417dcc;
    r2 = DYMsg(*(arg0 + 0x40), @selector(isHidden));
    if ((r2 & 1)) goto label_0x417dcc;
    r3 = DYMsg(*(arg0 + 0x40), @selector(activeHeroOverlay));
    if (r3) goto label_0x417dc8;
    r4 = DYMsg(*(arg0 + 0x40), @selector(tableView));
    r5 = DYMsg(r4, @selector(isDragging));
    if (!(r5 & 1)) goto label_0x417e48;
    r6 = DYMsg(*(arg0 + 0x40), @selector(playRequestToken));
    if (r6 != arg0[0x48]) goto label_0x417e30;
    r7 = DYMsg(*(arg0 + 0x40), @selector(setPlayingItemID:), 0);
    r8 = hook_or_fn_0x4128f8(r7, v30, 0, arg3);
    r9 = DYCallSDK(dispatch_async, r8, &local_0xd8, 0, arg3);
    if (stack_chk_guard != &hook_or_fn_0x4181c8) goto label_0x41819c;
    return *(arg0 + 0x40);

label_0x417e48: ;
    r10 = DYMsg(*(arg0 + 0x40), @selector(tableView));
    r11 = DYMsg(r10, @selector(isDecelerating));
    if ((r11 & 1)) goto label_0x417dcc;
    r12 = DYMsg(*(arg0 + 0x40), @selector(prepareVisibleCellForItemID:scrollIfNeeded:), arg0[0x20][0x28], 0);
    if (!r12) goto label_0x417ebc;
    r13 = DYMsg(*(arg0 + 0x40), @selector(setPlayer:), arg0[0x20][0x20]);
    r14 = DYMsg(*(arg0 + 0x40), @selector(setPlayerLayer:), arg0[0x20][0x30]);
    r15 = DYMsg(r12, @selector(item));
    r16 = DYMsg(r15, @selector(userMuteOverride));
    if (r16 != 1) goto label_0x417f18;
    goto label_0x417f4c;
    r17 = DYMsg(*(arg0 + 0x40), @selector(setPlayingItemID:), 0);
    r18 = hook_or_fn_0x4128f8(r17, 0, 0);
    r19 = DYCallSDK(dispatch_async, r18, &local_0xb0, 0, 0);
    goto label_0x417e2c;

label_0x417f18: ;
    r20 = DYMsg(0, @selector(item));
    r21 = DYMsg(r20, @selector(userMuteOverride));
    if (r21 == -1) goto label_0x417f44;
    r22 = hook_or_fn_0x45e618(r21);
    goto label_0x417f48;

label_0x417f44: ;
    if (arg0[0x20][0x20][0x58] == 1) goto label_0x417f68;
    r23 = hook_or_fn_0x413a14(arg0[0x20][0x20][0x20], 1);

label_0x417f68: ;
    r24 = DYMsg(*(arg0 + 0x40), @selector(itemObserver));
    r25 = DYMsg(r24, @selector(attachToItem:onFailed:), arg0[0x20][0x20][0x38], &local_0x70);
    if ((arg0[0x20][0x20][0x59] & 1)) goto label_0x418144;
    if (!arg0[0x20][0x20][0x30]) goto label_0x418144;
    r26 = DYMsg(0, @selector(mediaHost));
    r27 = DYMsg(r26, @selector(layer));
    r28 = DYMsg(r27, @selector(sublayers));
    r29 = DYMsg(r28, @selector(copy));
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, (v29 - 0xf0), 16);
    if (!r30) goto label_0x41809c;

label_0x418044: ;
    if ((*DYVal(v8)) == (*arg0[0x20][0x20][0x30])) goto label_0x418054;
    r31 = DYCallSDK(objc_enumerationMutation, r29);

label_0x418054: ;
    r32 = DYMsg(objc_getClass("AVPlayerLayer"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r32);
    if (!(r33 & 1)) goto label_0x418084;
    if (v8[0] == arg0[0x20][0x20][0x30]) goto label_0x418084;
    r34 = DYMsg(v8[0], @selector(removeFromSuperlayer));
    if ((0 + 1) < r30) goto label_0x418048;
    r35 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, (v29 - 0xf0), 16);
    if (r35) goto label_0x418044;
    r36 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r37 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r38 = DYMsg(0, @selector(mediaHost));
    r39 = DYMsg(r38, @selector(bounds));
    r40 = DYMsg(arg0[0x20][0x20][0x30], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r41 = DYMsg(0, @selector(mediaHost));
    r42 = DYMsg(r41, @selector(layer));
    r43 = DYMsg(0, @selector(coverIV));
    r44 = DYMsg(r43, @selector(layer));
    r45 = DYMsg(r42, @selector(insertSublayer:above:), arg0[0x20][0x20][0x30], r44);
    r46 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r47 = DYMsg(*(arg0 + 0x40), @selector(holdingPause));
    if (!r47) goto label_0x418188;
    r48 = hook_or_fn_0x4128f8(r47, r32, arg0[0x20][0x20][0x30], r44);
    r49 = DYCallSDK(dispatch_async, r48, &local_0x8, arg0[0x20][0x20][0x30], r44);

label_0x418188: ;
    goto label_0x417e2c;

label_0x41819c: ;
    goto label_0x4181b0;
    goto label_0x4181b0;
    goto label_0x4181b0;
    goto label_0x4181b0;

label_0x4181b0: ;
    goto label_0x4181c4;
    r50 = __Unwind_Resume((&local_0x70 + 0x28));

label_0x417dc8: ;
label_0x417dcc: ;
label_0x417e2c: ;
label_0x417e30: ;
label_0x417ebc: ;
label_0x417f48: ;
label_0x417f4c: ;
label_0x418048: ;
label_0x418084: ;
label_0x41809c: ;
label_0x418144: ;
label_0x4181c4: ;
    return (DYVal)DYVal();
}

// [0x4181c8..0x4181ec]
DYVal hook_or_fn_0x4181c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(pause));
    return DYMsg(arg0[0x20], @selector(replaceCurrentItemWithPlayerItem:), 0);
}

// [0x4181ec..0x418210]
DYVal hook_or_fn_0x4181ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(pause));
    return DYMsg(arg0[0x20], @selector(replaceCurrentItemWithPlayerItem:), 0);
}

// [0x418210..0x4183a0] // Refs: NSString
DYVal hook_or_fn_0x418210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x418390;
    r1 = DYMsg(*(arg0 + 0x28), @selector(playRequestToken));
    if (r1 != arg0[0x30]) goto label_0x418390;
    if (!(g_data_0x88beef & 1)) goto label_0x418390;
    r2 = DYMsg(*(arg0 + 0x28), @selector(isHidden));
    if ((r2 & 1)) goto label_0x418390;
    r3 = DYMsg(*(arg0 + 0x28), @selector(activeHeroOverlay));
    if (r3) goto label_0x418390;
    r4 = DYMsg(arg1, @selector(localizedDescription));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"item=%@ idx=%lu err=%@");
    r6 = hook_or_fn_0x3748f8(@"home_video_err", r5, @"item=%@ idx=%lu err=%@", arg3);
    r7 = DYMsg(*(arg0 + 0x28), @selector(prepareVisibleCellForItemID:scrollIfNeeded:), arg0[0x20], 0);
    if (!r7) goto label_0x41833c;
    r8 = DYMsg(r7, @selector(item));
    r9 = DYMsg(r8, @selector(isAlbum));
    r10 = DYMsg(r7, @selector(item));
    if (!(r9 & 1)) goto label_0x418344;
    r11 = DYMsg(r10, @selector(musicPlayURLs));
    goto label_0x418350;

label_0x41833c: ;
    goto label_0x418380;

label_0x418344: ;
    r12 = DYMsg(v0, @selector(videoPlayURLs));
    r13 = DYMsg(r12, @selector(count));
    if ((arg0[0x38] + 1) >= r13) goto label_0x418380;
    r14 = DYMsg(*(arg0 + 0x28), @selector(playVideoInCell:urlIndex:), r7, (arg0[0x38] + 1));
    goto label_0x418388;
    r15 = DYMsg(*(arg0 + 0x28), @selector(setPlayingItemID:), 0);
    return arg1;

label_0x418350: ;
label_0x418380: ;
label_0x418388: ;
label_0x418390: ;
    return (DYVal)DYVal();
}

// [0x4183a0..0x4183a4]
DYVal hook_or_fn_0x4183a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(pause));
}

// [0x4183a4..0x418438]
DYVal hook_or_fn_0x4183a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setActiveHeroOverlay:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(player));
    r3 = DYMsg(*(arg0 + 0x20), @selector(muted));
    r4 = hook_or_fn_0x413a14(r2, r3, 0, arg3);
    r5 = hook_or_fn_0x468d68(*(arg0 + 0x20), r3, 0, arg3);
    r6 = hook_or_fn_0x3bb500(r5, r3, 0, arg3);
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, 0, arg3);
    return (&local_0x8 + 0x20);
}

// [0x418438..0x418478]
DYVal hook_or_fn_0x418438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v30;
    if (g_data_0x88beef != 1) goto label_0x418474;
    r1 = hook_or_fn_0x418478(arg0, v30, arg2, arg3);
    r2 = DYMsg(*(arg0 + 0x20), @selector(updateCenterVideoPlayback));
    return *(arg0 + 0x20);

label_0x418474: ;
    return v0;
}

// [0x418478..0x418530]
DYVal hook_or_fn_0x418478(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88bc88, @selector(allObjects));
    r2 = DYMsg(r1, @selector(copy));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x418514;

label_0x4184c0: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x4184d4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(v8))[0], @selector(pause));
    if (!(r5 & 1)) goto label_0x4184e8;
    r6 = DYMsg((*DYVal(v8))[0], @selector(pause));
    if ((0 + 1) < r3) goto label_0x4184c8;
    goto label_0x418508;
    if (@selector(pause) != 1) goto label_0x41852c;
    r7 = DYCallSDK(objc_begin_catch, r6, @selector(pause));
    r8 = DYCallSDK(objc_end_catch, r7, @selector(pause));
    goto label_0x4184e8;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x4184c0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x418528;
    return r2;

label_0x418528: ;

label_0x41852c: ;
    r10 = __Unwind_Resume();

label_0x4184c8: ;
label_0x4184d4: ;
label_0x4184e8: ;
label_0x418508: ;
label_0x418514: ;
    return (DYVal)DYVal();
}

// [0x418530..0x41855c]
DYVal hook_or_fn_0x418530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (arg0[0x28] != 1) goto label_0x418540;
    return DYMsg(arg0[0x20], @selector(pause));

label_0x418540: ;
    if (g_data_0x88beef != 1) goto label_0x418558;
    return DYMsg(v0[0x20], @selector(play));

label_0x418558: ;
    return v0;
}

// [0x41855c..0x4185a8]
DYVal hook_or_fn_0x41855c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(pauseAndDetachPlayer));
    r2 = DYMsg(arg0[0x28], @selector(authorUID));
    r3 = DYMsg(arg0[0x28], @selector(authorSecUID));
    r4 = hook_or_fn_0x3fac0c(r2, r3, arg2, arg3);
    return r2;
}

// [0x4185a8..0x4185f4] // Refs: UIPasteboard
DYVal hook_or_fn_0x4185a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(captionText));
    r2 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r3 = DYMsg(r2, @selector(setString:), r1);
    return r1;
}

// [0x4185f4..0x418618]
DYVal hook_or_fn_0x4185f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(pauseAndDetachPlayer));
    return hook_or_fn_0x418768(*(arg0 + 0x20), arg1, arg2, arg3);
}

// [0x418618..0x418748] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x418618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(pauseAndDetachPlayer));
    r2 = DYMsg(*(arg0 + 0x20), @selector(skeletonView));
    r3 = DYMsg(r2, @selector(setHidden:), 0);
    r4 = DYMsg(*(arg0 + 0x20), @selector(skeletonView));
    r5 = DYMsg(r4, @selector(setAlpha:), 1);
    r6 = DYMsg(*(arg0 + 0x20), @selector(skeletonView));
    r7 = DYMsg(r6, @selector(startPulse));
    r8 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r9 = DYMsg(*(arg0 + 0x20), @selector(tableView));
    r10 = DYMsg(r9, @selector(contentInset));
    r11 = DYMsg(r8, @selector(setContentOffset:animated:), 0, arg3);
    r12 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r13 = DYMsg(r12, @selector(switchToSource:completion:), arg0[0x28], &local_0x8);
    return (&local_0x8 + 0x20);
    r14 = __Unwind_Resume((&local_0x8 + 0x20), (arg0 + 0x20), arg0[0x28], &local_0x8);
    return (DYVal)DYVal();
}

// [0x418748..0x418768]
DYVal hook_or_fn_0x418748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(reloadAllData));
    return *(arg0 + 0x20);
}

// [0x418768..0x41886c] // Refs: AWERouter
DYVal hook_or_fn_0x418768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYCallSDK(NSSelectorFromString, @"canOpenURLString:", arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x418834;
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x418834;
    r4 = DYMsg(@[@"aweme://im/digg?enter_method=click", @"aweme://notice/list/aggregate", @"aweme://im/fans?enter_from=message&enter_method=click"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x418834;

label_0x4187c4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4187d4;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"aweme://im/digg?enter_method=click", @"aweme://notice/list/aggregate", @"aweme://im/fans?enter_from=message&enter_method=click"]);
    r6 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r1);
    if (!(r6 & 1)) goto label_0x4187f0;
    r7 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r1, (*DYVal(v8))[0]);
    if (!r7) goto label_0x418820;
    r8 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r2, (*DYVal(v8))[0]);
    goto label_0x418854;
    if (r2 != 1) goto label_0x418868;
    r9 = DYCallSDK(objc_begin_catch, r8, r2, (*DYVal(v8))[0]);
    r10 = DYCallSDK(objc_end_catch, r9, r2, (*DYVal(v8))[0]);
    goto label_0x4187f0;
    if (r2 != 1) goto label_0x418868;
    r11 = DYCallSDK(objc_begin_catch, r10, r2, (*DYVal(v8))[0]);
    r12 = DYCallSDK(objc_end_catch, r11, r2, (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x4187c8;
    r13 = DYMsg(@[@"aweme://im/digg?enter_method=click", @"aweme://notice/list/aggregate", @"aweme://im/fans?enter_from=message&enter_method=click"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x4187c4;

label_0x418834: ;
    r14 = DYMsg(@[@"aweme://im/digg?enter_method=click", @"aweme://notice/list/aggregate", @"aweme://im/fans?enter_from=message&enter_method=click"], @selector(firstObject));
    r15 = hook_or_fn_0x3fadc0(r14);
    if (stack_chk_guard != v8) goto label_0x418864;
    return r14;

label_0x418864: ;

label_0x418868: ;
    r16 = __Unwind_Resume();

label_0x4187c8: ;
label_0x4187d4: ;
label_0x4187f0: ;
label_0x418820: ;
label_0x418854: ;
    return (DYVal)DYVal();
}

// [0x41886c..0x4188b4]
DYVal hook_or_fn_0x41886c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshCtrl));
    r2 = DYMsg(r1, @selector(endRefreshing));
    r3 = DYMsg(*(arg0 + 0x20), @selector(reloadAllData));
    return *(arg0 + 0x20);
}

// [0x4188b4..0x4188bc]
DYVal hook_or_fn_0x4188b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(updateCenterVideoPlayback));
}

// [0x4188bc..0x4188ec]
DYVal hook_or_fn_0x4188bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(pause));
    r2 = DYMsg(arg0[0x20], @selector(replaceCurrentItemWithPlayerItem:), 0);
    return r2;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, 0, arg3);
    return DYCallSDK(objc_end_catch, r3, arg1, 0, arg3);
}

// [0x4188ec..0x418938]
DYVal hook_or_fn_0x4188ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(currentItem));
    if (r1 != arg0[0x28]) goto label_0x418930;
    r2 = DYMsg(arg0[0x20], @selector(seekToTime:), &local_0x0);
    r3 = DYMsg(arg0[0x20], @selector(play));

label_0x418930: ;
    return v0;
}

// [0x418938..0x418964]
DYVal hook_or_fn_0x418938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(skeletonView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    return r1;
}

// [0x418964..0x418990]
DYVal hook_or_fn_0x418964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(skeletonView));
    r2 = DYMsg(r1, @selector(setHidden:), 1);
    return r1;
}

// [0x418990..0x4189c4]
DYVal hook_or_fn_0x418990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(tableView));
    r2 = DYMsg(r1, @selector(insertRowsAtIndexPaths:withRowAnimation:), arg0[0x28], 5);
    return r1;
}

// [0x4189c4..0x4189cc]
DYVal hook_or_fn_0x4189c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(updateCenterVideoPlayback));
}

// [0x4189cc..0x418a44] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x4189cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x418a3c;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(posts));
    r3 = DYMsg(r2, @selector(count));
    if (r3 > 3) goto label_0x418a3c;
    r4 = DYMsg(*(arg0 + 0x20), @selector(triggerLoadMoreIfNeeded));
    return *(arg0 + 0x20);

label_0x418a3c: ;
    return v0;
}

// [0x418a44..0x418a4c]
DYVal hook_or_fn_0x418a44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(applyThemeColors));
}

// [0x418a4c..0x418ab0] // Refs: UIView
DYVal hook_or_fn_0x418a4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v6;
    if (!*(arg0 + 0x20)) goto label_0x418aa4;
    r1 = hook_or_fn_0x45c7f0(*(arg0 + 0x20), arg1, arg2, arg3);
    if (r1) goto label_0x418aa4;
    r2 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), *(arg0 + 0x20), 0x500002, &local_0x8, 0, v6);
    r3 = hook_or_fn_0x4684d8(r2, arg1, *(arg0 + 0x20), 0x500002);
    r4 = hook_or_fn_0x399c80(r3, arg1, *(arg0 + 0x20), 0x500002);
    return *(arg0 + 0x20);

label_0x418aa4: ;
    return (DYVal)DYVal();
}

// [0x418ab0..0x418ab8]
DYVal hook_or_fn_0x418ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(applyThemeColors));
}

// [0x418ab8..0x418adc]
DYVal hook_or_fn_0x418ab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(pauseAndDetachPlayer));
    return hook_or_fn_0x418768(*(arg0 + 0x20), arg1, arg2, arg3);
}

// [0x418adc..0x418b00]
DYVal hook_or_fn_0x418adc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(scrollToTopAndRefresh));
    return *(arg0 + 0x20);
}

// [0x418b00..0x418b58]
DYVal hook_or_fn_0x418b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x418b50;
    if (!(g_data_0x88beef & 1)) goto label_0x418b50;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleStorePostsUpdatedReplaced:appendedCount:), arg1, arg2);
    return *(arg0 + 0x20);

label_0x418b50: ;
    return v0;
}

// [0x418b58..0x418be4] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x418b58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x418bdc;
    if (!(g_data_0x88beef & 1)) goto label_0x418bdc;
    r1 = DYMsg(*(arg0 + 0x20), @selector(storyTray));
    r2 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(storyAuthors));
    r4 = DYMsg(r1, @selector(reloadWithAuthors:), r3);
    return *(arg0 + 0x20);

label_0x418bdc: ;
    return v0;
}

// [0x418be4..0x418be8] // GlobalBlock struct @ 0x74b3d8
DYVal __global_block_invoke_0x418be4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x46a294(arg0, arg1, arg2, arg3);
}

// [0x418d88..0x418ddc]
DYVal hook_or_fn_0x418d88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x419c00(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x419c54(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x418dc8;
    r3 = hook_or_fn_0x3748f8(@"reels_audio", @"blocked objc_getClass("AWEDPlayerViewController_Merge") play while Ins Home visible", arg2, arg3);
    return 0;

label_0x418dc8: ;
    return (g_data_0x88faa0)(arg0, arg1, g_data_0x88faa0);
}

// [0x418ddc..0x418e30]
DYVal hook_or_fn_0x418ddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x419c00(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x419c54(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x418e1c;
    r3 = hook_or_fn_0x3748f8(@"reels_audio", @"blocked objc_getClass("AWEPlayVideoViewController") play while Ins Home visible", arg2, arg3);
    return 0;

label_0x418e1c: ;
    return (g_data_0x88fab0)(arg0, arg1, g_data_0x88fab0);
}

// [0x418e30..0x418e98] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x418e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    return (g_data_0x88fac0)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x45c7b8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x418e8c;
    r2 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(ingestSkylightSnapshot:fromViewComponent:), arg2, arg0);

label_0x418e8c: ;
    return arg2;
}

// [0x418e98..0x418f0c] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x418e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x88fad0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45c7b8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x418f04;
    r3 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r4 = DYMsg(r3, @selector(setSkylightListView:), arg0);
    r5 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r6 = DYMsg(r5, @selector(harvestSkylightFromRootView:), arg0);
    return r5;

label_0x418f04: ;
    return v0;
}

// [0x418f0c..0x418f44]
DYVal hook_or_fn_0x418f0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88fae0)(arg0, arg1, arg2, arg3);
    if (!(arg2 & 1)) goto label_0x418f34;
    return r1;

label_0x418f34: ;
    return hook_or_fn_0x419ae8(arg0);
}

// [0x418f44..0x418fa0]
DYVal hook_or_fn_0x418f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88fae8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x418f84;
    r3 = DYMsg(arg0, @selector(isHidden));
    if (!(r3 & 1)) goto label_0x418f8c;

label_0x418f84: ;
    return v0;

label_0x418f8c: ;
    return hook_or_fn_0x419ae8(arg0);
}

// [0x418fa0..0x419208] // Refs: NSString
DYVal hook_or_fn_0x418fa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (g_data_0x88beef != 1) goto label_0x419174;
    r1 = hook_or_fn_0x45c7b8(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x419174;
    if (!g_data_0x88fa80) goto label_0x419174;
    r2 = DYMsg(g_data_0x88fa80, @selector(isHidden));
    if ((r2 & 1)) goto label_0x419174;
    r3 = DYMsg(arg0, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 != 1) goto label_0x419174;
    r5 = DYMsg(g_data_0x88fa80, @selector(pauseAndDetachPlayer));
    r6 = DYMsg(arg0, @selector(viewControllers));
    r7 = DYMsg(r6, @selector(firstObject));
    r8 = DYMsg(r7, @selector(view));
    if (!r8) goto label_0x4191d8;
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectIsEmpty, r9, arg1, arg2, arg3);
    if (!r10) goto label_0x419094;
    r11 = DYMsg(arg0, @selector(view));
    r12 = DYMsg(r11, @selector(bounds));
    r13 = DYCallSDK(CGRectIsEmpty, r12, arg1, arg2, arg3);
    if ((r13 & 1)) goto label_0x419094;
    r14 = DYMsg(arg0, @selector(view));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYMsg(r8, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x419094: ;
    (*DYVal(0x88fa88)) = /* weak */ arg0;
    (*DYVal(0x88fa90)) = /* weak */ r8;
    r17 = DYMsg(g_data_0x88fa80, @selector(setAutoresizingMask:), 18);
    r18 = DYMsg(r8, @selector(bounds));
    r19 = DYMsg(g_data_0x88fa80, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r20 = DYMsg(r8, @selector(addSubview:), g_data_0x88fa80);
    r21 = DYMsg(g_data_0x88fa80, @selector(layer));
    r22 = DYMsg(r21, @selector(setZPosition:), g_data_0x88fa80);
    r23 = DYMsg(g_data_0x88fa80, @selector(setHidden:), 0);
    r24 = DYMsg(r7, @selector(class));
    r25 = DYCallSDK(NSStringFromClass, r24, r8, 0);
    r26 = DYMsg(arg2, @selector(class));
    r27 = DYCallSDK(NSStringFromClass, r26, r8, 0);
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"reparented Home into %@ -> %@");
    r29 = hook_or_fn_0x3748f8(@"nav_push", r28, @"reparented Home into %@ -> %@");
    goto label_0x4191e0;

label_0x419174: ;
    if (r25[0xeef] != 1) goto label_0x4191ec;
    r30 = hook_or_fn_0x45c7b8();
    if (!r30) goto label_0x4191ec;
    if (!r28[0xa80]) goto label_0x4191ec;
    r31 = DYMsg(r28[0xa80], @selector(isHidden));
    if ((r31 & 1)) goto label_0x4191ec;
    if ((*DYVal(0x88fa88))) goto label_0x4191e8;
    r32 = DYMsg(arg0, @selector(viewControllers));
    r33 = DYMsg(r32, @selector(count));
    if (!r33) goto label_0x4191ec;
    r34 = DYMsg(r28[0xa80], @selector(pauseAndDetachPlayer));
    r35 = DYMsg(r28[0xa80], @selector(setHidden:), 1);
    goto label_0x4191ec;

label_0x4191d8: ;
    r36 = DYMsg(r28[0xa80], @selector(setHidden:), 1);

label_0x4191e8: ;

label_0x4191ec: ;
    return (g_data_0x88faf8)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x4191e0: ;
    return (DYVal)DYVal();
}

// [0x419208..0x419310]
DYVal hook_or_fn_0x419208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30, local_0x8;
    DYVal v29;
    r1 = (g_data_0x88fb00)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beef != 1) goto label_0x4192ec;
    r2 = hook_or_fn_0x45c7b8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4192ec;
    *(v29 - 0x28) = /* weak */ arg0;
    r3 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r3) goto label_0x419298;
    r4 = DYMsg(r3, @selector(animateAlongsideTransition:completion:), 0, &local_0x30);
    goto label_0x4192e0;

label_0x419298: ;
    r5 = DYMsg((&local_0x30 + 0x20), @selector(viewControllers));
    r6 = DYMsg(r5, @selector(count));
    if (r6 > 1) goto label_0x4192e4;
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);

label_0x4192ec: ;
    return r1;
    goto label_0x419308;
    r8 = __Unwind_Resume((&local_0x8 + 0x20));

label_0x4192e0: ;
label_0x4192e4: ;
label_0x419308: ;
    return (DYVal)DYVal();
}

// [0x419310..0x419444]
DYVal hook_or_fn_0x419310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30, local_0x8;
    DYVal v29;
    r1 = (g_data_0x88fb08)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beef != 1) goto label_0x419410;
    r2 = hook_or_fn_0x45c7b8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x419410;
    *(v29 - 0x38) = /* weak */ arg0;
    r3 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r3) goto label_0x4193b4;
    r4 = DYMsg(r3, @selector(animateAlongsideTransition:completion:), 0, &local_0x30);
    goto label_0x419404;

label_0x4193b4: ;
    r5 = DYMsg((&local_0x30 + 0x20), @selector(viewControllers));
    r6 = DYMsg(r5, @selector(count));
    if (r6 > 1) goto label_0x419408;
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return r1;
    goto label_0x41943c;
    r8 = __Unwind_Resume((&local_0x8 + 0x20), &local_0x8);

label_0x419404: ;
label_0x419408: ;
label_0x419410: ;
label_0x41943c: ;
    return (DYVal)DYVal();
}

// [0x419444..0x41952c]
DYVal hook_or_fn_0x419444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x8;
    DYVal v29;
    r1 = (g_data_0x88fb10)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beef != 1) goto label_0x419508;
    r2 = hook_or_fn_0x45c7b8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x419508;
    *(v29 - 0x28) = /* weak */ arg0;
    r3 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r3) goto label_0x4194d4;
    r4 = DYMsg(r3, @selector(animateAlongsideTransition:completion:), 0, &local_0x30);
    goto label_0x4194fc;

label_0x4194d4: ;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);

label_0x419508: ;
    return r1;
    goto label_0x419524;
    r6 = __Unwind_Resume((&local_0x8 + 0x20));

label_0x4194fc: ;
label_0x419524: ;
    return (DYVal)DYVal();
}

// [0x41952c..0x41959c]
DYVal hook_or_fn_0x41952c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(isCancelled));
    if (r1) goto label_0x419590;
    if (!(g_data_0x88beef & 1)) goto label_0x419590;
    if (!g_data_0x88fa80) goto label_0x419590;
    if (!*(arg0 + 0x20)) goto label_0x419590;
    r2 = DYMsg(*(arg0 + 0x20), @selector(viewControllers));
    r3 = DYMsg(r2, @selector(count));
    if (r3 > 1) goto label_0x419590;
    r4 = hook_or_fn_0x4195f0(r2, arg1, arg2, arg3);

label_0x419590: ;
    return *(arg0 + 0x20);
}

// [0x41959c..0x4195f0]
DYVal hook_or_fn_0x41959c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88beef == 1) goto label_0x4195e4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(viewControllers));
    r2 = DYMsg(r1, @selector(count));
    if (r2 > 1) goto label_0x4195e4;
    r3 = hook_or_fn_0x4195f0(r1, arg1, arg2, arg3);

label_0x4195e4: ;
    return *(arg0 + 0x20);
}

// [0x4195f0..0x4197a8]
DYVal hook_or_fn_0x4195f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!g_data_0x88fa80) goto label_0x419694;
    r1 = hook_or_fn_0x4197a8(&local_0x8, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88fa80, @selector(layer));
    r3 = DYMsg(r2, @selector(setZPosition:), arg2);
    if (!r1) goto label_0x4196c0;
    r4 = DYMsg(g_data_0x88fa80, @selector(superview));
    if (r4 == r1) goto label_0x419714;
    if (!0) goto label_0x419688;
    r5 = DYMsg(0, @selector(superview));
    if (r5 == r1) goto label_0x419734;

label_0x419688: ;
    r6 = DYMsg(r1, @selector(addSubview:), g_data_0x88fa80);
    goto label_0x419740;

label_0x419694: ;
    (*DYVal(0x88fa88)) = /* weak */ 0;
    return DYCallSDK(objc_storeWeak, 0x88fa90, 0);

label_0x4196c0: ;
    if (!(*DYVal(0x88fa90))) goto label_0x41974c;
    r7 = DYMsg((*DYVal(0x88fa90)), @selector(superview));
    if (r7 != (*DYVal(0x88fa80))) goto label_0x41974c;
    r8 = DYMsg(g_data_0x88fa80, @selector(removeFromSuperview));
    goto label_0x41974c;

label_0x419714: ;
    if (!0x88fa88) goto label_0x419740;
    r9 = DYMsg(0x88fa88, @selector(superview));
    if (r9 != r1) goto label_0x419740;

label_0x419734: ;
    r10 = DYMsg(r1, @selector(insertSubview:belowSubview:), g_data_0x88fa80, 0x88fa88);
    r11 = DYMsg(r1, @selector(bounds));
    r12 = DYMsg(g_data_0x88fa80, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x41974c: ;
    (*DYVal(0x88fa88)) = /* weak */ 0;
    (*DYVal(0x88fa90)) = /* weak */ 0;
    if (g_data_0x88beef != 1) goto label_0x419790;
    r13 = hook_or_fn_0x45c7b8(0, 0);
    if (!r13) goto label_0x419790;
    r14 = DYMsg(g_data_0x88fa80, @selector(setHidden:), 0);
    r15 = hook_or_fn_0x468d68(r14, 0, 0);
    r16 = hook_or_fn_0x418478(r15, 0, 0);
    r17 = DYMsg(g_data_0x88fa80, @selector(updateCenterVideoPlayback));
    goto label_0x419798;

label_0x419790: ;
    r18 = DYMsg(g_data_0x88fa80, @selector(setHidden:), 1);
    return 0x88fa88;

label_0x419740: ;
label_0x419798: ;
    return (DYVal)DYVal();
}

// [0x4197a8..0x419960] // Refs: AWENormalModeTabBar, NSMutableArray, UITabBarController
DYVal hook_or_fn_0x4197a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x401cb0(DYCallSDK(NSClassFromString, @"AWENormalModeTabBar"), v30, arg2, arg3);
    if (!r1) goto label_0x419918;
    if (!DYCallSDK(NSClassFromString, @"AWENormalModeTabBar")) goto label_0x4198a8;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r1);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x4198a4;
    r4 = DYMsg(r2, @selector(firstObject));
    r5 = DYMsg(r2, @selector(removeObjectAtIndex:), 0);
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(NSClassFromString, @"AWENormalModeTabBar"), 0, arg3);
    if (!(r6 & 1)) goto label_0x419844;
    r7 = DYMsg(r4, @selector(superview));
    if (r7) goto label_0x419928;
    r8 = DYMsg(r4, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r9) goto label_0x419898;

label_0x419868: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x419878;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = DYMsg(r2, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r9) goto label_0x41986c;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x419868;
    goto label_0x419800;

label_0x4198a8: ;
    r13 = DYMsg(r1, @selector(rootViewController));
    r14 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x419920;
    r16 = DYMsg(r1, @selector(rootViewController));
    r17 = DYMsg(r16, @selector(isViewLoaded));
    if (!r17) goto label_0x419918;
    r18 = DYMsg(r1, @selector(rootViewController));
    r19 = DYMsg(r18, @selector(view));
    goto label_0x419940;

label_0x419918: ;
    goto label_0x419944;

label_0x419920: ;
    goto label_0x419940;
    *0 = r4;
    r20 = DYMsg(r4, @selector(superview));
    if (stack_chk_guard != v8) goto label_0x41995c;
    return r20;

label_0x41995c: ;

label_0x419800: ;
label_0x419844: ;
label_0x41986c: ;
label_0x419878: ;
label_0x419898: ;
label_0x4198a4: ;
label_0x419928: ;
label_0x419940: ;
label_0x419944: ;
    return (DYVal)DYVal();
}

// [0x419960..0x4199d0]
DYVal hook_or_fn_0x419960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(isCancelled));
    if (r1) goto label_0x4199c4;
    if (!(g_data_0x88beef & 1)) goto label_0x4199c4;
    if (!g_data_0x88fa80) goto label_0x4199c4;
    if (!*(arg0 + 0x20)) goto label_0x4199c4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(viewControllers));
    r3 = DYMsg(r2, @selector(count));
    if (r3 > 1) goto label_0x4199c4;
    r4 = hook_or_fn_0x4195f0(r2, arg1, arg2, arg3);

label_0x4199c4: ;
    return *(arg0 + 0x20);
}

// [0x4199d0..0x419a24]
DYVal hook_or_fn_0x4199d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88beef == 1) goto label_0x419a18;
    r1 = DYMsg(*(arg0 + 0x20), @selector(viewControllers));
    r2 = DYMsg(r1, @selector(count));
    if (r2 > 1) goto label_0x419a18;
    r3 = hook_or_fn_0x4195f0(r1, arg1, arg2, arg3);

label_0x419a18: ;
    return *(arg0 + 0x20);
}

// [0x419a24..0x419a94]
DYVal hook_or_fn_0x419a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(isCancelled));
    if (r1) goto label_0x419a88;
    if (!(g_data_0x88beef & 1)) goto label_0x419a88;
    if (!g_data_0x88fa80) goto label_0x419a88;
    if (!*(arg0 + 0x20)) goto label_0x419a88;
    r2 = DYMsg(*(arg0 + 0x20), @selector(viewControllers));
    r3 = DYMsg(r2, @selector(count));
    if (r3 > 1) goto label_0x419a88;
    r4 = hook_or_fn_0x4195f0(r2, arg1, arg2, arg3);

label_0x419a88: ;
    return *(arg0 + 0x20);
}

// [0x419a94..0x419ae8]
DYVal hook_or_fn_0x419a94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88beef == 1) goto label_0x419adc;
    r1 = DYMsg(*(arg0 + 0x20), @selector(viewControllers));
    r2 = DYMsg(r1, @selector(count));
    if (r2 > 1) goto label_0x419adc;
    r3 = hook_or_fn_0x4195f0(r1, arg1, arg2, arg3);

label_0x419adc: ;
    return *(arg0 + 0x20);
}

// [0x419ae8..0x419bcc]
DYVal hook_or_fn_0x419ae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v30;
    double d0 = 0.0;
    if (!arg0) goto label_0x419bc0;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x419bc0;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x419bc0;
    r3 = hook_or_fn_0x45c7b8(r2, v30, arg2, arg3);
    if (!r3) goto label_0x419bc0;
    r4 = DYMsg(arg0, @selector(superview));

label_0x419b48: ;
    if (0 > 9) goto label_0x419bbc;
    if (!r4) goto label_0x419bbc;
    r5 = DYMsg(r4, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5);
    r7 = DYMsg(r6, @selector(containsString:), @"AWEIMSkylightListView");
    if ((r7 & 1)) goto label_0x419b94;
    r8 = DYMsg(r4, @selector(superview));
    goto label_0x419b48;
    r9 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, @"AWEIMSkylightListView");
    return arg0;

label_0x419b94: ;
label_0x419bbc: ;
label_0x419bc0: ;
    return (DYVal)DYVal();
}

// [0x419bcc..0x419c00] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x419bcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(harvestSkylightFromRootView:), arg0[0x20]);
    return r1;
}

// [0x419c00..0x419c54] // Refs: NSHashTable
DYVal hook_or_fn_0x419c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x419c48;
    if (g_data_0x88bc88) goto label_0x419c44;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88bc88 = r1;
    r2 = DYMsg(g_data_0x88bc88, @selector(addObject:), arg0);

label_0x419c48: ;
    return arg0;

label_0x419c44: ;
    return (DYVal)DYVal();
}

// [0x419c54..0x419d64]
DYVal hook_or_fn_0x419c54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    if (g_data_0x88beef != 1) goto label_0x419c90;
    r1 = hook_or_fn_0x45c7b8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x419c90;
    if (!g_data_0x88fa80) goto label_0x419c90;
    r2 = DYMsg(g_data_0x88fa80, @selector(isHidden));
    if (!(r2 & 1)) goto label_0x419ca4;

label_0x419c90: ;
    return 0;
    if (!arg0) goto label_0x419d3c;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3);
    r5 = DYMsg(r4, @selector(containsString:), @"AwemeDetail");
    if ((r5 & 1)) goto label_0x419d44;
    r6 = DYMsg(r4, @selector(containsString:), @"IMDetail");
    if ((r6 & 1)) goto label_0x419d44;
    r7 = DYMsg(r4, @selector(containsString:), @"Story25");
    if ((r7 & 1)) goto label_0x419d44;
    r8 = DYMsg(r4, @selector(containsString:), @"AWEFeedTableViewController");
    if (r8) goto label_0x419d4c;
    r9 = DYMsg(r4, @selector(containsString:), @"AWEFeedRootViewController");
    if ((r9 & 1)) goto label_0x419d5c;
    r10 = DYMsg(arg0, @selector(parentViewController));
    if (r10) goto label_0x419cd8;

label_0x419d3c: ;
    goto label_0x419d54;

label_0x419d44: ;
    goto label_0x419d50;

label_0x419d4c: ;
    goto label_0x419c94;

label_0x419d5c: ;
    goto label_0x419d54;

label_0x419c94: ;
label_0x419ca4: ;
label_0x419cd8: ;
label_0x419d50: ;
label_0x419d54: ;
    return (DYVal)DYVal();
}

// [0x419d64..0x41a248] // GlobalBlock struct @ 0x74b5d8 | Refs: DIInsHomeFeedStore, NSDictionary, NSMutableArray, NSNumber
DYVal __global_block_invoke_0x419d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x40, local_0x90;
    DYVal stack_chk_guard, v2, v29;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x419da8: ;
    r3 = DYMsg(r1, @selector(posts));
    r4 = DYMsg(r3, @selector(count));
    if (0 >= ((r4 < 3) ? DYVal(r4 ) : DYVal(3))) goto label_0x419f84;
    r5 = DYMsg(r1, @selector(posts));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(itemID));
    r8 = DYMsg(r6, @selector(authorName));
    r9 = DYMsg(r6, @selector(isAlbum));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r9);
    r11 = DYMsg(r6, @selector(coverURLs));
    r12 = DYMsg(r11, @selector(count));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r12);
    r14 = DYMsg(r6, @selector(videoPlayURLs));
    r15 = DYMsg(r14, @selector(count));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r15);
    r17 = DYMsg(r6, @selector(hasActiveStory));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r17);
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xc0), 6);
    r20 = DYMsg(r19, @selector(addObject:), r19);
    goto label_0x419da8;

label_0x419f84: ;
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), g_data_0x88beef);
    if (!g_data_0x88fa80) goto label_0x419fdc;
    r22 = DYMsg(g_data_0x88fa80, @selector(isHidden));
    goto label_0x419fe0;

label_0x419fdc: ;

label_0x419fe0: ;
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    r24 = DYMsg(r14, @selector(activeSource));
    if ((r24 - 1) > 2) goto label_0x41a020;
    goto label_0x41a028;

label_0x41a020: ;

label_0x41a028: ;
    r25 = DYMsg(r14, @selector(activeDataController));
    if (!r25) goto label_0x41a07c;
    r26 = DYMsg(r14, @selector(activeDataController));
    r27 = DYMsg(r26, @selector(class));
    r28 = DYCallSDK(NSStringFromClass, r27);
    goto label_0x41a084;

label_0x41a07c: ;

label_0x41a084: ;
    r29 = DYMsg(r14, @selector(posts));
    r30 = DYMsg(r29, @selector(count));
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r30);
    r32 = DYMsg(r14, @selector(skylightFriends));
    r33 = DYMsg(r32, @selector(count));
    r34 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r33);
    r35 = DYMsg(r14, @selector(followingFriends));
    r36 = DYMsg(r35, @selector(count));
    r37 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r36);
    if (!g_data_0x88fa80) goto label_0x41a168;
    r38 = DYMsg(g_data_0x88fa80, @selector(muted));
    goto label_0x41a16c;

label_0x41a168: ;

label_0x41a16c: ;
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    r40 = DYMsg(g_data_0x88fa80, @selector(activeHeroOverlay));
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (r40 != 0));
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x90, &local_0x40, 10);
    if (!r25) goto label_0x41a21c;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x41a244;
    return r42;

label_0x41a244: ;

label_0x41a21c: ;
    return (DYVal)DYVal();
}

// [0x41a248..0x41a338]
DYVal hook_or_fn_0x41a248(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88bc88, @selector(allObjects));
    r2 = DYMsg(r1, @selector(copy));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x41a31c;

label_0x41a290: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x41a2a4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(isViewLoaded));
    if (!r5) goto label_0x41a308;
    r6 = DYMsg((*DYVal(v8))[0], @selector(view));
    r7 = DYMsg(r6, @selector(window));
    if (((r7 == 0) & 1)) goto label_0x41a308;
    r8 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(v8))[0], @selector(play));
    if (!(r8 & 1)) goto label_0x41a308;
    r9 = DYMsg((*DYVal(v8))[0], @selector(play));
    goto label_0x41a31c;
    if (@selector(play) != 1) goto label_0x41a334;
    r10 = DYCallSDK(objc_begin_catch, r9, @selector(play));
    r11 = DYCallSDK(objc_end_catch, r10, @selector(play));
    if ((0 + 1) < r3) goto label_0x41a298;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x41a290;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x41a330;
    return r2;

label_0x41a330: ;

label_0x41a334: ;
    r13 = __Unwind_Resume();

label_0x41a298: ;
label_0x41a2a4: ;
label_0x41a308: ;
label_0x41a31c: ;
    return (DYVal)DYVal();
}

// [0x41a338..0x41a374] // Refs: NSThread
DYVal hook_or_fn_0x41a338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x45c7b8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x41a358;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x41a360;
    return __global_block_invoke_0x41a374(r2, arg1, arg2, arg3);

label_0x41a358: ;
    return v0;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x41a374);

label_0x41a360: ;
    return (DYVal)DYVal();
}

// [0x41a374..0x41a3c0] // GlobalBlock struct @ 0x74b578 | Refs: DIInsHomeFeedStore
DYVal __global_block_invoke_0x41a374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(startIndependentFetchIfNeeded));
    r3 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r4 = DYMsg(r3, @selector(syncFriendsFromSkylightAndFollowing));
    return r3;
}

// [0x41a3c0..0x41a3d8]
DYVal hook_or_fn_0x41a3c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    if (g_data_0x88beef != 1) goto label_0x41a3d4;
    return hook_or_fn_0x45c7b8(v30, arg1, arg2, arg3);
    return 0;

label_0x41a3d4: ;
    return (DYVal)DYVal();
}

// [0x41a3d8..0x41a444] // Refs: NSThread
DYVal hook_or_fn_0x41a3d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal w8;
    r1 = hook_or_fn_0x45c7b8(arg0, arg1, arg2, arg3);
    g_data_0x88beef = w8;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x41a434;
    return (DYVal(&local_0x8[0x10]))(&local_0x8, arg1, arg2, arg3);
    goto label_0x41a438;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return &local_0x8;

label_0x41a434: ;
label_0x41a438: ;
    return (DYVal)DYVal();
}

// [0x41a444..0x41a74c] // Refs: DIInsHomeFeedContainerView, DIInsHomeFeedStore
DYVal hook_or_fn_0x41a444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0, local_0x8;
    DYVal v0, v2, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!(arg0[0x20] & 1)) goto label_0x41a534;
    r1 = hook_or_fn_0x4197a8(&local_0x0, v30, arg2, arg3);
    if (!r1) goto label_0x41a6e0;
    if (g_data_0x88fa80) goto label_0x41a4bc;
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(DYMsg(objc_getClass("DIInsHomeFeedContainerView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    g_data_0x88fa80 = r3;
    r4 = DYMsg(g_data_0x88fa80, @selector(setAutoresizingMask:), 18);

label_0x41a4bc: ;
    r5 = DYMsg(v0, @selector(layer));
    r6 = DYMsg(r5, @selector(setZPosition:), v2);
    (*DYVal(0x88fa88)) = /* weak */ 0;
    (*DYVal(0x88fa90)) = /* weak */ 0;
    r7 = DYMsg(g_data_0x88fa80, @selector(superview));
    if (r7 == r1) goto label_0x41a5fc;
    if (!0) goto label_0x41a528;
    r8 = DYMsg(0, @selector(superview));
    if (r8 == r1) goto label_0x41a61c;

label_0x41a528: ;
    r9 = DYMsg(r1, @selector(addSubview:), g_data_0x88fa80);
    goto label_0x41a628;

label_0x41a534: ;
    if (!g_data_0x88fa80) goto label_0x41a5f4;
    r10 = DYMsg(g_data_0x88fa80, @selector(pauseAndDetachPlayer));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setZPosition:), v2);
    if (!(*DYVal(0x88fa80))) goto label_0x41a71c;
    r13 = DYMsg((*DYVal(0x88fa80)), @selector(superview));
    if (r13 != (*DYVal(0x88fa80))) goto label_0x41a71c;
    r14 = hook_or_fn_0x4197a8(&local_0x8);
    if (!r14) goto label_0x41a6f0;
    if (!0) goto label_0x41a5e8;
    r15 = DYMsg(0, @selector(superview));
    if (r15 == r14) goto label_0x41a6fc;

label_0x41a5e8: ;
    r16 = DYMsg(r14, @selector(addSubview:), g_data_0x88fa80);
    goto label_0x41a708;

label_0x41a5f4: ;
    return v0;

label_0x41a5fc: ;
    if (!0) goto label_0x41a628;
    r17 = DYMsg(0, @selector(superview));
    if (r17 != r14) goto label_0x41a628;

label_0x41a61c: ;
    r18 = DYMsg(r14, @selector(insertSubview:belowSubview:), g_data_0x88fa80, 0);
    r19 = DYMsg(r14, @selector(bounds));
    r20 = DYMsg(g_data_0x88fa80, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r21 = DYMsg(g_data_0x88fa80, @selector(setHidden:), 0);
    r22 = hook_or_fn_0x418478(r21, 0, 0);
    r23 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r24 = DYMsg(r23, @selector(startIndependentFetchIfNeeded));
    r25 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r26 = DYMsg(r25, @selector(syncFriendsFromSkylightAndFollowing));
    r27 = DYMsg(g_data_0x88fa80, @selector(storyTray));
    r28 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r29 = DYMsg(r28, @selector(storyAuthors));
    r30 = DYMsg(r27, @selector(reloadWithAuthors:), r29);
    r31 = DYMsg(g_data_0x88fa80, @selector(reloadAllData));
    r32 = DYCallSDK(dispatch_time, 0, 0x23c34600, r29, 0);
    r33 = DYCallSDK(dispatch_after, r32, dispatch_main_q, __global_block_0x41a74c, 0);
    return 0;

label_0x41a6f0: ;
    r34 = DYMsg(r29[0xa80], @selector(removeFromSuperview));
    goto label_0x41a714;

label_0x41a6fc: ;
    r35 = DYMsg(r14, @selector(insertSubview:belowSubview:), r29[0xa80], 0);
    r36 = DYMsg(r14, @selector(bounds));
    r37 = DYMsg(r29[0xa80], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x41a71c: ;
    *(r28 + 8) = /* weak */ 0;
    *(r28 + 16) = /* weak */ 0;
    return DYMsg((*DYVal(r28)), @selector(setHidden:), 1);

label_0x41a628: ;
label_0x41a6e0: ;
label_0x41a708: ;
label_0x41a714: ;
    return (DYVal)DYVal();
}

// [0x41a74c..0x41a7e4] // GlobalBlock struct @ 0x74b598 | Refs: DIInsHomeFeedStore
DYVal __global_block_invoke_0x41a74c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v30;
    if (g_data_0x88beef != 1) goto label_0x41a7e0;
    r1 = hook_or_fn_0x418478(v30, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(syncFriendsFromSkylightAndFollowing));
    r4 = DYMsg(g_data_0x88fa80, @selector(storyTray));
    r5 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r6 = DYMsg(r5, @selector(storyAuthors));
    r7 = DYMsg(r4, @selector(reloadWithAuthors:), r6);
    return r4;

label_0x41a7e0: ;
    return v0;
}

// [0x41a7e4..0x41a81c]
DYVal hook_or_fn_0x41a7e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!g_data_0x88fa80) goto label_0x41a804;
    r1 = DYMsg(g_data_0x88fa80, @selector(isHidden));
    if (!(r1 & 1)) goto label_0x41a80c;

label_0x41a804: ;
    return v0;

label_0x41a80c: ;
    return DYMsg(g_data_0x88fa80, @selector(scrollToTopAndRefresh));
}

// [0x41a81c..0x41a834]
DYVal hook_or_fn_0x41a81c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x41a834, arg2, arg3);
}

// [0x41a834..0x41a8bc] // GlobalBlock struct @ 0x74b5b8
DYVal __global_block_invoke_0x41a834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = hook_or_fn_0x45c7b8(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x41a8a4;
    if (!g_data_0x88fa80) goto label_0x41a8b4;
    r2 = DYMsg(g_data_0x88fa80, @selector(applyThemeColors));
    if (g_data_0x88beef != 1) goto label_0x41a868;
    r3 = DYMsg(g_data_0x88fa80, @selector(reloadAllData));

label_0x41a868: ;
    r4 = DYMsg(g_data_0x88fa80, @selector(activeHeroOverlay));
    if (!r4) goto label_0x41a8b4;
    r5 = DYMsg(g_data_0x88fa80, @selector(activeHeroOverlay));
    r6 = DYMsg(r5, @selector(refreshStyleForVisibleCells));
    return r5;

label_0x41a8a4: ;
    return hook_or_fn_0x41a3d8(0);

label_0x41a8b4: ;
    return v0;
}

// [0x41a8bc..0x41ab94] // Refs: NSThread
DYVal hook_or_fn_0x41a8bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x41ab70;
    r2 = DYMsg(g_data_0x8910e0, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r3) goto label_0x41a944;

label_0x41a914: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x41a924;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4cd18c((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x41a918;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r6) goto label_0x41a914;
    r7 = DYMsg(g_data_0x8910e8, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r8) goto label_0x41a9dc;

label_0x41a97c: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x41a98c;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bf55);
    if (!r10) goto label_0x41a9b0;
    r11 = DYMsg(r10, @selector(boolValue));
    goto label_0x41a9b4;
    r12 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    r13 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), r12);
    r14 = hook_or_fn_0x4cd078((*DYVal(v8))[0], 0x88bf55, r12);
    if ((0 + 1) < r8) goto label_0x41a980;
    r15 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r15) goto label_0x41a97c;
    r16 = hook_or_fn_0x44be00(r7, 0x88bf55, &local_0x10, &local_0x90);
    r17 = DYMsg(g_data_0x8904b0, @selector(allObjects));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r18) goto label_0x41ab4c;

label_0x41aa1c: ;
    if (@selector(handleSegmentViewLayout:) == g_data_0x890000) goto label_0x41aa48;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x41aa48: ;
    if (r16 != 2) goto label_0x41aa6c;
    r20 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(hideSendMessageView));
    if (!(r20 & 1)) goto label_0x41ab34;
    r21 = DYMsg(v8[0], @selector(hideSendMessageView));
    goto label_0x41ab34;

label_0x41aa6c: ;
    r22 = hook_or_fn_0x44bee4();
    if (!r22) goto label_0x41aaa0;
    r23 = DYMsg(r22, @selector(isHidden));
    if ((r23 & 1)) goto label_0x41aaa0;
    r24 = DYMsg(r22, @selector(superview));
    if (r24) goto label_0x41ab28;

label_0x41aaa0: ;
    r25 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(userAvatarContext));
    if (!(r25 & 1)) goto label_0x41ab0c;
    r26 = DYMsg(v8[0], @selector(userAvatarContext));
    r27 = DYMsg(r26, @selector(model));
    if (!r27) goto label_0x41ab14;
    r28 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(shouldShowSendMessageView:));
    if (!(r28 & 1)) goto label_0x41ab14;
    r29 = DYMsg(v8[0], @selector(shouldShowSendMessageView:), r27);
    if (!r29) goto label_0x41ab18;
    r30 = DYMsg(v8[0], @selector(showSendMessageViewWithAnimation:), 0);
    goto label_0x41ab18;

label_0x41ab0c: ;
    goto label_0x41ab24;

label_0x41ab14: ;

label_0x41ab18: ;

label_0x41ab28: ;
    r31 = hook_or_fn_0x44be9c(v8[0]);
    if ((0 + 1) < r18) goto label_0x41aa3c;
    r32 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r32) goto label_0x41aa1c;
    if (stack_chk_guard != v8) goto label_0x41ab90;
    return hook_or_fn_0x4fba0c(v30, &local_0x90, (v29 - 0xe0));
    if (stack_chk_guard != v8) goto label_0x41ab90;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x41ab94, &local_0x90, (v29 - 0xe0));

label_0x41ab90: ;

label_0x41a918: ;
label_0x41a924: ;
label_0x41a944: ;
label_0x41a980: ;
label_0x41a98c: ;
label_0x41a9b0: ;
label_0x41a9b4: ;
label_0x41a9dc: ;
label_0x41aa3c: ;
label_0x41ab24: ;
label_0x41ab34: ;
label_0x41ab4c: ;
label_0x41ab70: ;
    return (DYVal)DYVal();
}

// [0x41ab94..0x41ab98] // GlobalBlock struct @ 0x74ba98
DYVal __global_block_invoke_0x41ab94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x41a8bc(arg0, arg1, arg2, arg3);
}

// [0x41ab98..0x41aee8] // Refs: NSString, UIColor, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41ab98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r14, r15, r16, r18;
    DYVal r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, tmp13, tmp17;
    DYVal local_0x20;
    DYVal v3;
    if (!arg2) goto label_0x41abd0;
    goto label_0x41abe4;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x41abe4: ;
    r2 = hook_or_fn_0x41aee8(r1);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"tab|%@|%d|%@|%.1.0f");
    r4 = hook_or_fn_0x41afb8(r2, @"tab|%@|%d|%@|%.1.0f");
    r5 = DYMsg(r4, @selector(objectForKey:), r3);
    if (!r5) goto label_0x41ac68;
    goto label_0x41ae10;

label_0x41ac68: ;
    r6 = DYMsg(arg0, @selector(isEqualToString:), @"homepage_home");
    if (!r6) goto label_0x41ad18;
    if (!arg1) goto label_0x41ad40;
    r7 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r8 = DYMsg(r7, @selector(setOpaque:), 0);
    r9 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r7, v3);

label_0x41acc0: ;
    r10 = DYMsg(r9, @selector(imageWithActions:), &local_0x20);
    r11 = DYMsg(r10, @selector(imageWithRenderingMode:), 1);
    goto label_0x41ad7c;

label_0x41ad18: ;
    r12 = DYMsg(arg0, @selector(isEqualToString:), @"homepage_familiar");
    if (!r12) goto label_0x41ad8c;
    tmp13 = ((arg1 != 0) ? DYVal(/* Embedded Asset) : DYVal(Resources/asset_png_14_0x60c9c8.png */ &kAsset_0x60c9c8 : /* Embedded Asset: Resources/asset_png_13_0x60c6eb.png */ &kAsset_0x60c6eb));
    goto label_0x41adbc;

label_0x41ad40: ;

label_0x41ad4c: ;
    r14 = hook_or_fn_0x41b148();
    r15 = hook_or_fn_0x41b1a4(r14, r1, 0);
    if ((arg1 & 1)) goto label_0x41adf0;
    goto label_0x41adf0;

label_0x41ad8c: ;
    r16 = DYMsg(arg0, @selector(isEqualToString:), @"homepage_notification");
    if (!r16) goto label_0x41ae30;
    tmp17 = ((arg1 != 0) ? DYVal(/* Embedded Asset) : DYVal(Resources/asset_png_16_0x60cea2.png */ &kAsset_0x60cea2 : /* Embedded Asset: Resources/asset_png_15_0x60cbb8.png */ &kAsset_0x60cbb8));

label_0x41adbc: ;

label_0x41adc0: ;
    r18 = hook_or_fn_0x41b148();

label_0x41add4: ;
    r19 = hook_or_fn_0x41b1a4(r1, 0);
    if (!r19) goto label_0x41ae10;
    r20 = hook_or_fn_0x41afb8(r18, r1, 0);
    r21 = DYMsg(r20, @selector(setObject:forKey:), r19, r3);
    return r19;

label_0x41ae30: ;
    r22 = DYMsg(arg0, @selector(isEqualToString:), @"homepage_mall");
    if (!r22) goto label_0x41ae50;

label_0x41ae40: ;
    goto label_0x41adc0;

label_0x41ae50: ;
    r23 = DYMsg(arg0, @selector(isEqualToString:), @"homepage_profile");
    if (!r23) goto label_0x41aeac;
    if (!r20) goto label_0x41aed8;
    r24 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r25 = DYMsg(r24, @selector(setOpaque:), 0);
    r26 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r24, v3);
    goto label_0x41acc0;

label_0x41aeac: ;
    r27 = DYMsg(arg0, @selector(isEqualToString:), @"homepage_publish");
    if (!r27) goto label_0x41ae40;
    r28 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_19_0x60d836.png */ &kAsset_0x60d836, 184, @"homepage_publish");
    goto label_0x41add4;

label_0x41aed8: ;
    goto label_0x41ad4c;

label_0x41abd0: ;
label_0x41ad7c: ;
label_0x41adf0: ;
label_0x41ae10: ;
    return (DYVal)DYVal();
}

// [0x41aee8..0x41afb8] // Refs: NSString
DYVal hook_or_fn_0x41aee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x28, local_0x30;
    DYVal v29;
    r1 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), (v29 - 0x18), (v29 - 0x20), (v29 - 0x28), &local_0x30);
    if (!r1) goto label_0x41af30;
    goto label_0x41af58;

label_0x41af30: ;
    r2 = DYMsg(arg0, @selector(getWhite:alpha:), &local_0x28, &local_0x30);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02x%02x%02x%02x");
    return r3;

label_0x41af58: ;
    return (DYVal)DYVal();
}

// [0x41afb8..0x41b004]
DYVal hook_or_fn_0x41afb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88fc10 != -1) goto label_0x41afec;

label_0x41afd4: ;
    return g_data_0x88fc08;

label_0x41afec: ;
    r1 = DYCallSDK(dispatch_once, 0x88fc10, __global_block_0x41b480);
    goto label_0x41afd4;
    return (DYVal)DYVal();
}

// [0x41b004..0x41b148] // Refs: UIBezierPath
DYVal hook_or_fn_0x41b004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30, v4, v5, v6;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGContextScaleCTM, r1, arg1, v30, arg3);
    r3 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r4 = DYMsg(r3, @selector(moveToPoint:), v30);
    r5 = DYMsg(r3, @selector(addLineToPoint:), v30);
    r6 = DYMsg(r3, @selector(addQuadCurveToPoint:controlPoint:), v30, arg3);
    r7 = DYMsg(r3, @selector(addLineToPoint:), v30);
    r8 = DYMsg(r3, @selector(addQuadCurveToPoint:controlPoint:), v30, arg3);
    r9 = DYMsg(r3, @selector(addLineToPoint:), v30);
    r10 = DYMsg(r3, @selector(addLineToPoint:), v30);
    r11 = DYMsg(r3, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 0, arg3, v4, v5, v6);
    r12 = DYMsg(r3, @selector(addLineToPoint:), 0);
    r13 = DYMsg(r3, @selector(addLineToPoint:), 0);
    r14 = DYMsg(r3, @selector(addQuadCurveToPoint:controlPoint:), 0, arg3);
    r15 = DYMsg(r3, @selector(addLineToPoint:), 0);
    r16 = DYMsg(r3, @selector(addQuadCurveToPoint:controlPoint:), 0, arg3);
    r17 = DYMsg(r3, @selector(closePath));
    r18 = DYMsg(arg0[0x20], @selector(setFill));
    r19 = DYMsg(r3, @selector(fill));
    return r3;
}

// [0x41b148..0x41b1a4] // Refs: NSData, UIImage
DYVal hook_or_fn_0x41b148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytesNoCopy:length:freeWhenDone:), arg0, arg1, 0);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:scale:), r1, arg1);
    return r2;
}

// [0x41b1a4..0x41b298] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41b1a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v30;
    double d10 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x41b274;
    if (d10 <= 0.0) goto label_0x41b274;
    if (d9 <= 0.0) goto label_0x41b274;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, v30);
    r4 = DYMsg(r3, @selector(imageWithActions:), &local_0x0);
    r5 = DYMsg(r4, @selector(imageWithRenderingMode:), 1);
    return r5;

label_0x41b274: ;
    return (DYVal)DYVal();
}

// [0x41b298..0x41b390] // Refs: UIBezierPath
DYVal hook_or_fn_0x41b298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v4, v5, v6;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGContextScaleCTM, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setFill));
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r5 = DYMsg(r4, @selector(addClip));
    r6 = DYMsg(r4, @selector(fill));
    r7 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r8 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:), 1, arg3, v4, v5, v6);
    r9 = DYMsg(r8, @selector(closePath));
    r10 = DYCallSDK(CGContextSetBlendMode, r1, 16, 1, arg3);
    r11 = DYMsg(r7, @selector(fill));
    r12 = DYMsg(r8, @selector(fill));
    return r4;
}

// [0x41b390..0x41b480] // Refs: UIColor
DYVal hook_or_fn_0x41b390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = DYCallSDK(CGRectInset, arg1, arg1, v30, arg3);
    if (arg0[0x48] != 1) goto label_0x41b408;
    r2 = DYMsg(arg1, @selector(CGContext));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v30, arg3);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYCallSDK(CGContextSetShadowWithColor, r2, r4, v30, arg3);

label_0x41b408: ;
    r6 = DYMsg(arg0[0x20], @selector(imageWithRenderingMode:), 2);
    if (arg0[0x28]) goto label_0x41b440;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r8 = DYMsg(r6, @selector(imageWithTintColor:renderingMode:), r7, 1);
    if (arg0[0x28]) goto label_0x41b460;
    r9 = DYMsg(r8, @selector(drawInRect:), r7);
    return arg1;

label_0x41b440: ;
label_0x41b460: ;
    return (DYVal)DYVal();
}

// [0x41b480..0x41b4ac] // GlobalBlock struct @ 0x74c008 | Refs: NSCache
DYVal __global_block_invoke_0x41b480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCache"), @selector(new));
    g_data_0x88fc08 = r1;
    return g_data_0x88fc08;
}

// [0x41b4ac..0x41b500]
DYVal hook_or_fn_0x41b4ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYCallSDK(arc4random_uniform, 9, arg1, arg2, arg3);
    if (cond != 0) goto label_0x41b4f0;
    r2 = DYCallSDK(arc4random_uniform, 8, arg1, arg2, arg3);

label_0x41b4f0: ;
    g_data_0x88acc8 = ((g_data_0x88acc8 + 1) - (9 + (9 << 3)));
    return ((g_data_0x88acc8 + 1) - (9 + (9 << 3)));
}

// [0x41b500..0x41b79c] // Refs: NSString, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41b500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, tmp1;
    DYVal local_0x30, local_0x78;
    DYVal v3, v30;
    tmp1 = (((arg0 - (9 + (9 << 3))) < 0) ? ((arg0 - (9 + (9 << 3))) + 9) : (arg0 - (9 + (9 << 3))));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"feed_like_grad|%ld|%.1fx%.1.0f");
    r3 = hook_or_fn_0x41afb8(r2, v30, @"feed_like_grad|%ld|%.1fx%.1.0f", arg3);
    r4 = DYMsg(r3, @selector(objectForKey:), r2);
    if (!r4) goto label_0x41b590;
    goto label_0x41b77c;

label_0x41b590: ;
    r5 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_35_0x610710.png */ &kAsset_0x610710, 1005);
    if (!r5) goto label_0x41b774;
    r6 = DYCallSDK(CGRectInset, r5, 1005);
    r7 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r8 = DYMsg(r7, @selector(setOpaque:), 0);
    r9 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r7, v3);
    r10 = DYMsg(r9, @selector(imageWithActions:), &local_0x78);
    r11 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r7, v3);
    r12 = DYMsg(r11, @selector(imageWithActions:), &local_0x30);
    r13 = DYMsg(r12, @selector(imageWithRenderingMode:), 1);
    if (!r13) goto label_0x41b760;
    r14 = hook_or_fn_0x41afb8(r12, 1005, 1);
    r15 = DYMsg(r14, @selector(setObject:forKey:), r13, r2);
    goto label_0x41b778;

label_0x41b774: ;
    return 0;

label_0x41b760: ;
label_0x41b778: ;
label_0x41b77c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsHomeFeedContainerView

@implementation DIInsHomeFeedContainerView

// [0x414520..0x4149cc]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x30, local_0x58, local_0x8, local_0x80;
    DYVal v0, v29, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeFeedContainerView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x414970;
    r2 = hook_or_fn_0x45e618(r1, @selector(initWithFrame:), frame);
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_muted = @selector(handleSegmentViewLayout:);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r4 = DYMsg(r1, @selector(bounds));
    r5 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, v3);
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView = r5;
    r6 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setSeparatorStyle:), 0);
    r7 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setShowsVerticalScrollIndicator:), 0);
    r8 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setDelaysContentTouches:), 0);
    r9 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setDataSource:), r1);
    r10 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setDelegate:), r1);
    r11 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setEstimatedRowHeight:), r1);
    r12 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setEstimatedSectionHeaderHeight:), r1);
    r13 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setEstimatedSectionFooterHeight:), r1);
    r14 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setContentInsetAdjustmentBehavior:), 2);
    r15 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(class));
    r16 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(registerClass:forCellReuseIdentifier:), r15, @"post");
    r17 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView);
    r18 = DYMsg(objc_getClass("UIRefreshControl"), @selector(new));
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_refreshCtrl = r18;
    r19 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_refreshCtrl, @selector(addTarget:action:forControlEvents:), r1, @selector(handlePullRefresh), 0x1000);
    r20 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setRefreshControl:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_refreshCtrl);
    r21 = DYCallSDK(CGRectGetWidth, DYMsg(objc_getClass("DIInsHomeStoryTrayView"), @selector(alloc)), @selector(initWithFrame:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_refreshCtrl, @selector(handlePullRefresh));
    r22 = DYMsg(DYMsg(objc_getClass("DIInsHomeStoryTrayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 125));
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_storyTray = r22;
    r23 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setTableHeaderView:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_storyTray);
    r24 = DYCallSDK(CGRectGetWidth, DYMsg(objc_getClass("DIInsBouncingDotsFooterView"), @selector(alloc)), @selector(initWithFrame:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_storyTray, @selector(handlePullRefresh));
    r25 = DYMsg(DYMsg(objc_getClass("DIInsBouncingDotsFooterView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 56));
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_footerDots = r25;
    r26 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(setTableFooterView:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_footerDots);
    r27 = DYMsg(DYMsg(objc_getClass("DIInsHomeSkeletonView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 56));
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_skeletonView = r27;
    r28 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r29 = DYMsg(r28, @selector(posts));
    r30 = DYMsg(r29, @selector(count));
    r31 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_skeletonView, @selector(setHidden:), (r30 != 0));
    r32 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_tableView, @selector(addSubview:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_skeletonView);
    r33 = DYMsg(DYMsg(objc_getClass("DIInsIGVariableBlurView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 56));
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_navBlurView = r33;
    r34 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_navBlurView);
    r35 = DYMsg(DYMsg(objc_getClass("DIInsHomeHeaderView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 56));
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_headerView = r35;
    *(v29 - 0x88) = /* weak */ r1;
    r36 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_headerView, @selector(setOnPlusTap:), __global_block_0x418be4);
    r37 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_headerView, @selector(setOnHeartTap:), &local_0x80);
    r38 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_headerView, @selector(setOnLogoTap:), &local_0x58);
    r39 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_headerView);
    r40 = DYMsg(objc_getClass("AVPlayer"), @selector(new));
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_player = r40;
    r41 = hook_or_fn_0x45e618(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_player, (v29 - 0x88), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_headerView, @selector(handlePullRefresh));
    r42 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_player, @selector(setMuted:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_headerView);
    r43 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_player, @selector(setActionAtItemEnd:), 2);
    r44 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_player, @selector(setAutomaticallyWaitsToMinimizeStalling:), 1);
    r45 = DYMsg(objc_getClass("AVPlayerLayer"), @selector(playerLayerWithPlayer:), ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_player);
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_playerLayer = r45;
    r46 = DYMsg(((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_playerLayer, @selector(setVideoGravity:), DYVal(AVLayerVideoGravityResizeAspectFill));
    r47 = DYMsg(objc_getClass("DIHomePlayerItemObserver"), @selector(new));
    ((DIInsHomeFeedContainerView *)(id)DYVal(r1))->_itemObserver = r47;
    r48 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r49 = DYMsg(r48, @selector(addObserver:selector:name:object:), r1, @selector(handleVideoLoop:), DYVal(AVPlayerItemDidPlayToEndTimeNotification), 0);
    r50 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r51 = DYMsg(r50, @selector(addObserver:selector:name:object:), r1, @selector(handleAppResignActive), DYVal(UIApplicationWillResignActiveNotification), 0);
    r52 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r53 = DYMsg(r52, @selector(addObserver:selector:name:object:), r1, @selector(handleRepostChanged:), @"DIInsRepostStateChangedNotification", 0);
    r54 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r55 = DYMsg(r54, @selector(setOnPostsUpdated:), &local_0x30);
    r56 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r57 = DYMsg(r56, @selector(setOnStoriesUpdated:), &local_0x8);
    r58 = DYMsg(r1, @selector(applyThemeColors));

label_0x414970: ;
    return r1;
    goto label_0x4149a4;
    goto label_0x4149b8;
    goto label_0x4149c0;
    goto label_0x4149c4;
    goto label_0x4149b0;
    goto label_0x4149bc;

label_0x4149b8: ;
    r59 = __Unwind_Resume(v0);

label_0x4149a4: ;
label_0x4149b0: ;
label_0x4149bc: ;
label_0x4149c0: ;
label_0x4149c4: ;
    return (id)DYVal();
}

// [0x4149cc..0x414a0c]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self, @selector(pauseAndDetachPlayer));
    r4 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeFeedContainerView")), @selector(dealloc));
    return;
}

// [0x414a0c..0x414c24]
- (void)applyThemeColors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x45c7f0(self, v30);
    r2 = DYMsg(self, @selector(overrideUserInterfaceStyle));
    if (r2 == ((r1 != 1) ? ((r1 == 2) ? DYVal(r1 ) : DYVal(0)) : (0 + 1))) goto label_0x414a48;
    r3 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), ((r1 != 1) ? ((r1 == 2) ? DYVal(r1 ) : DYVal(0)) : (0 + 1)));
    r4 = hook_or_fn_0x3f5004(self, v30, ((r1 != 1) ? ((r1 == 2) ? DYVal(r1 ) : DYVal(0)) : (0 + 1)));
    r5 = hook_or_fn_0x3f5c30(r4, v30, ((r1 != 1) ? ((r1 == 2) ? DYVal(r1 ) : DYVal(0)) : (0 + 1)));
    r6 = DYMsg(self, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self, @selector(tableView));
    r8 = DYMsg(r7, @selector(setBackgroundColor:), r5);
    r9 = hook_or_fn_0x3f50a0(r4, v30, r5);
    r10 = DYMsg(self, @selector(refreshCtrl));
    r11 = DYMsg(r10, @selector(setTintColor:), r9);
    r12 = DYMsg(self, @selector(footerDots));
    r13 = DYMsg(r12, @selector(refreshTheme));
    r14 = DYMsg(self, @selector(skeletonView));
    r15 = DYMsg(r14, @selector(refreshTheme));
    r16 = DYMsg(self, @selector(navBlurView));
    r17 = DYMsg(r16, @selector(refreshTheme));
    r18 = DYMsg(self, @selector(headerView));
    r19 = DYMsg(r18, @selector(refreshAppearanceAndLogo));
    r20 = DYMsg(self, @selector(storyTray));
    r21 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r22 = DYMsg(r21, @selector(storyAuthors));
    r23 = DYMsg(r20, @selector(reloadWithAuthors:), r22);
    r24 = DYMsg(self, @selector(tableView));
    r25 = DYMsg(r24, @selector(visibleCells));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r26) goto label_0x414c08;

label_0x414b88: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x414b98;
    r27 = DYCallSDK(objc_enumerationMutation, r25);
    r28 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r28);
    if (!(r29 & 1)) goto label_0x414bf4;
    r30 = DYMsg((*DYVal(v8))[0], @selector(item));
    if (!r30) goto label_0x414bf0;
    r31 = DYMsg((*DYVal(v8))[0], @selector(item));
    r32 = DYMsg(self, @selector(muted));
    r33 = DYMsg((*DYVal(v8))[0], @selector(configureWithItem:muted:), r31, r32);
    if ((0 + 1) < r26) goto label_0x414b8c;
    r34 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r34) goto label_0x414b88;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x414c20;
    return;

label_0x414c20: ;

label_0x414a48: ;
label_0x414b8c: ;
label_0x414b98: ;
label_0x414bf0: ;
label_0x414bf4: ;
label_0x414c08: ;
    return;
}

// [0x414c24..0x414d7c]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeFeedContainerView")), @selector(didMoveToWindow));
    r2 = hook_or_fn_0x038560(r1, 17, 0, 0);
    if (!r2) goto label_0x414d38;
    r3 = DYMsg(self, @selector(window));
    r4 = DYMsg(r3, @selector(windowScene));
    if (!r4) goto label_0x414d34;
    r5 = DYCallSDK(objc_getAssociatedObject, r4, "DIHomeSceneThemeObs", 0, 0);
    if (!(r5 == 0)) goto label_0x414d34;
    *&local_0x28 = /* weak */ self;
    r6 = DYMsg(objc_getClass("UITraitUserInterfaceStyle"), @selector(class));
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x30), 1);
    r8 = DYMsg(r4, @selector(registerForTraitChanges:withHandler:), r7, &local_0x0);
    r9 = DYCallSDK(objc_setAssociatedObject, r4, "DIHomeSceneThemeObs", r8, 1);

label_0x414d38: ;
    if (stack_chk_guard != v8) goto label_0x414d4c;
    return;

label_0x414d4c: ;
    goto label_0x414d6c;
    goto label_0x414d6c;
    goto label_0x414d78;
    r10 = __Unwind_Resume(&local_0x28);

label_0x414d34: ;
label_0x414d6c: ;
label_0x414d78: ;
    return;
}

// [0x414d7c..0x414e14]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeFeedContainerView")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    if (!traitCollectionDidChange) goto label_0x414dd4;
    r2 = DYMsg(self, @selector(traitCollection));
    r3 = DYMsg(r2, @selector(hasDifferentColorAppearanceComparedToTraitCollection:), traitCollectionDidChange);
    if (!r3) goto label_0x414e08;
    r4 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), self, 0x500002, &local_0x8, 0, v6);
    r5 = hook_or_fn_0x4684d8(r4, @selector(traitCollectionDidChange:), self, 0x500002);
    r6 = hook_or_fn_0x399c80(r5, @selector(traitCollectionDidChange:), self, 0x500002);
    return;

label_0x414dd4: ;
label_0x414e08: ;
    return;
}

// [0x414e14..0x4150e4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v2;
    double d0 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeFeedContainerView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    if (d8 > 80) goto label_0x4150dc;
    r6 = DYMsg(self, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(window));
    r8 = DYMsg(r7, @selector(safeAreaInsets));
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYMsg(self, @selector(tableView));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(109, (120 + 50), 20, d3));
    r12 = DYMsg(self, @selector(tableView));
    r13 = DYMsg(r12, @selector(contentInset));
    if ((120 + 50) != 0.0) goto label_0x414f00;
    if (d3 != 0.0) goto label_0x414f00;
    if (d11 != 96) goto label_0x414f04;
    goto label_0x414fcc;

label_0x414f04: ;
    r14 = DYMsg(self, @selector(tableView));
    r15 = DYMsg(r14, @selector(contentOffset));
    r16 = DYMsg(self, @selector(tableView));
    r17 = DYMsg(r16, @selector(contentInset));
    r18 = DYMsg(self, @selector(tableView));
    r19 = DYMsg(r18, @selector(setContentInset:), v2);
    r20 = DYMsg(self, @selector(tableView));
    r21 = DYMsg(r20, @selector(setScrollIndicatorInsets:), v2);
    if (d12 hi (4 - d0)) goto label_0x414fcc;
    r22 = DYMsg(self, @selector(tableView));
    r23 = DYMsg(r22, @selector(setContentOffset:), v2);

label_0x414fcc: ;
    r24 = DYMsg(self, @selector(storyTray));
    r25 = DYMsg(r24, @selector(frame));
    r26 = DYCallSDK(CGRectGetWidth, r25);
    if (d11 <= 0.5) goto label_0x415050;
    r27 = DYMsg(self, @selector(storyTray));
    r28 = DYMsg(r27, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 125));
    r29 = DYMsg(self, @selector(storyTray));
    r30 = DYMsg(self, @selector(tableView));
    r31 = DYMsg(r30, @selector(setTableHeaderView:), r29);

label_0x415050: ;
    r32 = DYMsg(self, @selector(skeletonView));
    r33 = DYMsg(r32, @selector(setFrame:), CGRectMake(0.0, 125, d2, d3));
    r34 = DYMsg(self, @selector(headerShiftY));
    r35 = DYMsg(self, @selector(navBlurView));
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(0.0, 125, 50, d3));
    r37 = DYMsg(self, @selector(headerShiftY));
    r38 = DYMsg(self, @selector(headerView));
    r39 = DYMsg(r38, @selector(setFrame:), CGRectMake(0.0, 125, 50, d3));

label_0x4150dc: ;
    return;

label_0x414f00: ;
    return;
}

// [0x4150e4..0x415430]
- (void)handleStorePostsUpdatedReplaced:(BOOL)handleStorePostsUpdatedReplaced appendedCount:(NSUInteger)appendedCount {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x0, local_0x28, local_0x30, local_0x58, local_0x88;
    DYVal v29, v4;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(posts));
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(self, @selector(skeletonView));
    if (!r3) goto label_0x415290;
    r5 = DYMsg(r4, @selector(isHidden));
    if ((r5 & 1)) goto label_0x4151b4;
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), (v29 - 0x80), &local_0x88, v4);

label_0x4151b4: ;
    r7 = DYMsg(self, @selector(tableView));
    r8 = DYMsg(r7, @selector(numberOfRowsInSection:), 0);
    if (!appendedCount) goto label_0x4152f8;
    if (handleStorePostsUpdatedReplaced) goto label_0x4152f8;
    if (r8 != 1) goto label_0x4152f8;
    r9 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r10 = DYMsg(r9, @selector(posts));
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), appendedCount);

label_0x415228: ;
    if (r8 >= r3) goto label_0x415318;
    r12 = DYMsg(r10, @selector(objectAtIndexedSubscript:), r8);
    r13 = DYMsg(r12, @selector(setNeedsEntranceAnim:), 1);
    r14 = DYMsg(r10, @selector(objectAtIndexedSubscript:), r8);
    r15 = DYMsg(r14, @selector(setEntranceStaggerIdx:), 0);
    r16 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), r8, 0);
    r17 = DYMsg(r11, @selector(addObject:), r16);
    goto label_0x415228;
    r18 = DYMsg(r16, @selector(setHidden:), 0);
    r19 = DYMsg(self, @selector(skeletonView));
    r20 = DYMsg(r19, @selector(setAlpha:), 1);
    r21 = DYMsg(self, @selector(skeletonView));
    r22 = DYMsg(r21, @selector(startPulse));
    r23 = DYMsg(self, @selector(tableView));
    r24 = DYMsg(r23, @selector(reloadData));
    return;

label_0x4152f8: ;
    r25 = DYMsg(r23, @selector(tableView));
    r26 = DYMsg(r25, @selector(isDragging));
    if (!r26) goto label_0x415360;
    goto label_0x415380;

label_0x415318: ;
    r27 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x58);
    goto label_0x4153d0;

label_0x415360: ;
    r28 = DYMsg(r23, @selector(tableView));
    r29 = DYMsg(r28, @selector(isDecelerating));
    if (!r29) goto label_0x41538c;
    r30 = DYMsg(r23, @selector(setPendingReloadAfterScroll:), 1);
    goto label_0x4153d0;

label_0x41538c: ;
    if (!r10) goto label_0x415394;
    r31 = DYMsg(r23, @selector(pauseAndDetachPlayer));

label_0x415394: ;
    r32 = DYMsg(r23, @selector(tableView));
    r33 = DYMsg(r32, @selector(reloadData));
    r34 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30);

label_0x4153d0: ;
    if (r21 > 3) goto label_0x415428;
    r35 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r36 = DYMsg(r35, @selector(isLoadingMore));
    if ((r36 & 1)) goto label_0x415428;
    *&local_0x28 = /* weak */ r23;
    r37 = DYCallSDK(dispatch_time, 0, 0x14dc9380);
    r38 = DYCallSDK(dispatch_after, r37, dispatch_main_q, &local_0x0);

label_0x415428: ;
    return;

label_0x415290: ;
label_0x415380: ;
    return;
}

// [0x415430..0x4154d0]
- (void)handleRepostChanged:(id)handleRepostChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(tableView));
    r2 = DYMsg(r1, @selector(visibleCells));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4154b8;

label_0x415478: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x415488;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x4154a4;
    r7 = DYMsg((*DYVal(v8))[0], @selector(syncRepostStateAndBubble));
    if ((0 + 1) < r3) goto label_0x41547c;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x415478;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4154cc;
    return;

label_0x4154cc: ;

label_0x41547c: ;
label_0x415488: ;
label_0x4154a4: ;
label_0x4154b8: ;
    return;
}

// [0x4154d0..0x415590]
- (void)handleVideoLoop:(id)handleVideoLoop {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(self, @selector(player));
    r2 = DYMsg(handleVideoLoop, @selector(object));
    if (!r1) goto label_0x415580;
    if (!(g_data_0x88beef & 1)) goto label_0x415580;
    r3 = DYMsg(self, @selector(activeHeroOverlay));
    if (r3) goto label_0x41557c;
    r4 = DYMsg(self, @selector(holdingPause));
    if ((r4 & 1)) goto label_0x415580;
    r5 = hook_or_fn_0x4128f8(r4, handleVideoLoop);
    r6 = DYCallSDK(dispatch_async, r5, &local_0x0, handleVideoLoop);

label_0x41557c: ;
    return;

label_0x415580: ;
    return;
}

// [0x415590..0x415594]
- (void)handleAppResignActive {
    DYMsg(self, @selector(pauseAndDetachPlayer));
    return;
}

// [0x415594..0x415660]
- (void)pauseAndDetachPlayer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(playRequestToken));
    r2 = DYMsg(self, @selector(setPlayRequestToken:), (r1 + 1));
    r3 = DYMsg(self, @selector(itemObserver));
    r4 = DYMsg(r3, @selector(detach));
    r5 = DYMsg(self, @selector(player));
    r6 = DYMsg(self, @selector(playerLayer));
    r7 = DYMsg(self, @selector(setPlayingItemID:), 0);
    r8 = DYMsg(self, @selector(setPlayingURLIdx:), 0);
    r9 = DYMsg(r6, @selector(removeFromSuperlayer));
    if (!r5) goto label_0x415650;
    r10 = hook_or_fn_0x4128f8(r9, 0);
    r11 = DYCallSDK(dispatch_async, r10, &local_0x8, 0);
    return;

label_0x415650: ;
    return;
}

// [0x415660..0x415788]
- (void)reloadAllData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x8;
    DYVal v0;
    r1 = DYMsg(self, @selector(applyThemeColors));
    r2 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(posts));
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(reloadData));
    r6 = DYMsg(r3, @selector(count));
    r7 = DYMsg(self, @selector(skeletonView));
    if (!r6) goto label_0x4156e0;
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    goto label_0x415718;
    r9 = DYMsg(r8, @selector(setHidden:), 0);
    r10 = DYMsg(self, @selector(skeletonView));
    r11 = DYMsg(r10, @selector(setAlpha:), 1);
    r12 = DYMsg(self, @selector(skeletonView));
    r13 = DYMsg(r12, @selector(startPulse));
    r14 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r15 = DYMsg(r14, @selector(isLoadingMore));
    r16 = DYMsg(self, @selector(footerDots));
    if (!r15) goto label_0x415758;
    r17 = DYMsg(r16, @selector(startAnimating));
    goto label_0x41575c;

label_0x415758: ;
    r18 = DYMsg(v0, @selector(stopAnimating));
    r19 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;

label_0x4156e0: ;
label_0x415718: ;
label_0x41575c: ;
    return;
}

// [0x415788..0x4157f8]
- (void)handlePullRefresh {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(pauseAndDetachPlayer));
    *(v29 - 0x18) = /* weak */ self;
    r2 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(triggerRefreshWithCompletion:), &local_0x0);
    return;
    goto label_0x4157f0;
    r4 = __Unwind_Resume((&local_0x0 + 0x20), (v29 - 0x18), &local_0x0);

label_0x4157f0: ;
    return;
}

// [0x4157f8..0x415870]
- (void)scrollToTopAndRefresh {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2, v3;
    r1 = DYMsg(self, @selector(setHeaderShiftY:), v2);
    r2 = DYMsg(self, @selector(setDownwardPullAccum:), v2);
    r3 = DYMsg(self, @selector(setNeedsLayout));
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(self, @selector(tableView));
    r6 = DYMsg(r5, @selector(contentInset));
    r7 = DYMsg(r4, @selector(setContentOffset:animated:), 1, v3);
    DYMsg(self, @selector(handlePullRefresh));
    return;
}

// [0x415870..0x415b10]
- (void)presentSourceSwitcherMenu {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x20, local_0x48;
    DYVal v0, v29, v30;
    r1 = hook_or_fn_0x401c3c(self, v30);
    if (!r1) goto label_0x415ad0;
    r2 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(activeSource));
    if ((r3 - 1) > 2) goto label_0x4158d4;
    goto label_0x4158dc;

label_0x4158d4: ;

label_0x4158dc: ;
    r4 = DYMsg(v0, @selector(stringWithFormat:), @"切换首页视频源（%@）");
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(v29 - 0x68) = /* weak */ self;
    r6 = DYMsg(@[@(9007199261271543), @(0x802530), @(9007199261271543), @(0x802560)], @selector(count));
    if (0 >= r6) goto label_0x415a20;
    r7 = DYMsg(@[@(9007199261271543), @(0x802530), @(9007199261271543), @(0x802560)], @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(r7, @selector(integerValue));
    if (r8 == r3) goto label_0x415980;
    r9 = DYMsg(@[@"推荐（抖音独立推荐流）", @"精选（抖音双列精选流）", @"关注（仅看已关注作者）", @"同城（附近与同城动态）"], @selector(objectAtIndexedSubscript:), 0);
    goto label_0x4159c0;

label_0x415980: ;
    r10 = DYMsg(@[@"推荐（抖音独立推荐流）", @"精选（抖音双列精选流）", @"关注（仅看已关注作者）", @"同城（附近与同城动态）"], @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"✓  %@");

label_0x4159c0: ;
    r12 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r11, (r8 != r3), &local_0x48);
    r13 = DYMsg(r5, @selector(addObject:), r12);
    goto label_0x415934;

label_0x415a20: ;
    r14 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"查看互动消息", 1, &local_0x20);
    r15 = DYMsg(r5, @selector(addObject:), r14);
    r16 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r17 = DYMsg(r5, @selector(addObject:), r16);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r16, @"play.rectangle.on.rectangle", 0, 0, r5);

label_0x415ad0: ;
    return;
    goto label_0x415ae0;

label_0x415ae0: ;
    goto label_0x415afc;
    goto label_0x415b04;
    goto label_0x415b04;

label_0x415afc: ;
    goto label_0x415b08;

label_0x415b04: ;
    r19 = __Unwind_Resume(v0);

label_0x415934: ;
label_0x415b08: ;
    return;
}

// [0x415b10..0x415c84]
- (void)presentPostMoreFallback:(id)presentPostMoreFallback {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x401c3c(presentPostMoreFallback, v30, presentPostMoreFallback);
    if (!presentPostMoreFallback) goto label_0x415c74;
    if (!r1) goto label_0x415c74;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"访问作者主页", 0, &local_0x30);
    r4 = DYMsg(r2, @selector(addObject:), r3);
    r5 = DYMsg(presentPostMoreFallback, @selector(captionText));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x415c08;
    r7 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"复制作品文案", 1, &local_0x8);
    r8 = DYMsg(r2, @selector(addObject:), r7);

label_0x415c08: ;
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r10 = DYMsg(r2, @selector(addObject:), r9);
    r11 = DYMsg(presentPostMoreFallback, @selector(authorName));
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r1, @"ellipsis.circle", ((r11 == 0) ? DYVal(@"更多操作" ) : DYVal(r11)), 0, r2);
    return;

label_0x415c74: ;
    return;
}

// [0x415c84..0x415dc8]
- (void)toggleMuteForItem:(id)toggleMuteForItem cell:(id)cell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v2, v30, w8;
    if (!toggleMuteForItem) goto label_0x415db8;
    if (!cell) goto label_0x415db8;
    r1 = DYMsg(toggleMuteForItem, @selector(userMuteOverride));
    if (r1 != 1) goto label_0x415cc4;
    goto label_0x415cf8;
    r2 = DYMsg(toggleMuteForItem, @selector(userMuteOverride));
    if (r2 == -1) goto label_0x415cec;
    r3 = hook_or_fn_0x45e618(r2, v30, -1, cell);
    goto label_0x415cf8;

label_0x415cec: ;

label_0x415cf8: ;
    r4 = DYMsg(toggleMuteForItem, @selector(setUserMuteOverride:), v2);
    r5 = DYMsg(toggleMuteForItem, @selector(setUnmutedByUser:), v2);
    r6 = DYMsg(cell, @selector(updateMuteIcon:), v2);
    r7 = DYMsg(self, @selector(playingItemID));
    r8 = DYMsg(toggleMuteForItem, @selector(itemID));
    r9 = DYMsg(r7, @selector(isEqualToString:), r8);
    if (!r9) goto label_0x415da4;
    r10 = DYMsg(self, @selector(player));
    if (!r10) goto label_0x415dac;
    r11 = DYMsg(self, @selector(player));
    r12 = hook_or_fn_0x413a14(r11, 0, r8);
    r13 = DYMsg(toggleMuteForItem, @selector(isAlbum));
    if (w8 != 1) goto label_0x415db8;
    r14 = DYMsg(self, @selector(pauseAndDetachPlayer));
    goto label_0x415db8;

label_0x415dac: ;
    if (!(1 & 1)) goto label_0x415db8;
    r15 = DYMsg(self, @selector(playVideoInCell:urlIndex:), cell, 0);
    return;

label_0x415cc4: ;
label_0x415da4: ;
label_0x415db8: ;
    return;
}

// [0x415dc8..0x415eb8]
- (void)handleLongPressHold:(BOOL)handleLongPressHold forItem:(id)forItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    r1 = DYMsg(self, @selector(setHoldingPause:), handleLongPressHold);
    r2 = DYMsg(self, @selector(player));
    if (!r2) goto label_0x415ea8;
    if (!forItem) goto label_0x415e64;
    r3 = DYMsg(self, @selector(playingItemID));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x415e60;
    r5 = DYMsg(self, @selector(playingItemID));
    r6 = DYMsg(forItem, @selector(itemID));
    r7 = DYMsg(r5, @selector(isEqualToString:), r6);
    if (r7) goto label_0x415e64;
    goto label_0x415ea8;

label_0x415e64: ;
    r8 = hook_or_fn_0x4128f8();
    r9 = DYCallSDK(dispatch_async, r8, &local_0x0);
    return;

label_0x415e60: ;
label_0x415ea8: ;
    return;
}

// [0x415eb8..0x4160d4]
- (id)prepareVisibleCellForItemID:(id)prepareVisibleCellForItemID scrollIfNeeded:(BOOL)scrollIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(prepareVisibleCellForItemID, @selector(length));
    if (!r1) goto label_0x416004;
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(r2, @selector(visibleCells));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x415f8c;

label_0x415f1c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x415f2c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x415f2c: ;
    r6 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x415f78;
    r8 = DYMsg(v8[0], @selector(item));
    r9 = DYMsg(r8, @selector(itemID));
    r10 = DYMsg(r9, @selector(isEqualToString:), prepareVisibleCellForItemID);
    if ((r10 & 1)) goto label_0x41600c;
    if ((0 + 1) < r4) goto label_0x415f20;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r11) goto label_0x415f1c;
    if (!scrollIfNeeded) goto label_0x416004;
    r12 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r13 = DYMsg(r12, @selector(posts));
    r14 = DYMsg(r13, @selector(count));
    if (0 >= r14) goto label_0x41602c;
    r15 = DYMsg(r13, @selector(objectAtIndexedSubscript:), 0);
    r16 = DYMsg(r15, @selector(itemID));
    r17 = DYMsg(r16, @selector(isEqualToString:), prepareVisibleCellForItemID);
    if (r17) goto label_0x416034;
    goto label_0x415fc0;

label_0x416004: ;
    goto label_0x416014;
    if (stack_chk_guard != v8) goto label_0x4160d0;
    return 0;

label_0x41602c: ;
    goto label_0x416010;
    r18 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), (0 + 1), 0);
    r19 = DYMsg(self, @selector(tableView));
    r20 = DYMsg(r19, @selector(scrollToRowAtIndexPath:atScrollPosition:animated:), r18, 2, 0);
    r21 = DYMsg(self, @selector(tableView));
    r22 = DYMsg(r21, @selector(layoutIfNeeded));
    r23 = DYMsg(self, @selector(tableView));
    r24 = DYMsg(r23, @selector(cellForRowAtIndexPath:), r18);
    r25 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, r18, 2);
    goto label_0x416010;

label_0x4160d0: ;

label_0x415f20: ;
label_0x415f78: ;
label_0x415f8c: ;
label_0x415fc0: ;
label_0x41600c: ;
label_0x416010: ;
label_0x416014: ;
label_0x416034: ;
    return (id)DYVal();
}

// [0x4160d4..0x416364]
- (void)openVideoPlayerWithZoomForItem:(id)zoomForItem sourceCell:(id)sourceCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60, local_0x88, local_0x90;
    DYVal stack_chk_guard, v0, v3, v30, v7, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!zoomForItem) goto label_0x416310;
    r1 = DYMsg(self, @selector(activeHeroOverlay));
    if (r1) goto label_0x416310;
    r2 = DYMsg(self, @selector(window));
    if (r2) goto label_0x41613c;
    r3 = hook_or_fn_0x401cb0(r2, v30, zoomForItem, sourceCell);
    if (!r3) goto label_0x416310;

label_0x41613c: ;
    if (!sourceCell) goto label_0x416184;
    r4 = DYMsg(sourceCell, @selector(mediaHost));
    r5 = DYMsg(sourceCell, @selector(mediaHost));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(r4, @selector(convertRect:toView:), v0, v3);
    goto label_0x416188;

label_0x416188: ;
    r8 = DYMsg(v0, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("DIInsHomeHeroOverlayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r10 = DYMsg(r9, @selector(setHomeFeedView:), self);
    *&local_0x88 = /* weak */ self;
    r11 = DYMsg(r9, @selector(setOnDismissCompleted:), &local_0x60);
    r12 = DYMsg(self, @selector(setActiveHeroOverlay:), r9);
    r13 = DYMsg(self, @selector(player));
    r14 = DYMsg(self, @selector(playerLayer));
    r15 = DYMsg(self, @selector(playingItemID));
    r16 = DYMsg(r15, @selector(presentInWindow:clickedItem:fromRect:handoffPlayer:layer:playingItemID:), v0, v3, r13, r14, r15, v7);
    r17 = DYMsg(v0, @selector(subviews));
    r18 = DYMsg(r17, @selector(copy));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x90, 16);
    if (!r19) goto label_0x4162f8;

label_0x416288: ;
    if ((*DYVal(v8)) == (*&local_0x60)) goto label_0x416298;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x416298: ;
    r21 = DYMsg(v8[0], @selector(class));
    r22 = DYCallSDK(NSStringFromClass, r21);
    r23 = DYMsg(r22, @selector(isEqualToString:), @"DIInsLiveRightStackHUD");
    if ((r23 & 1)) goto label_0x4162d4;
    r24 = DYMsg(r22, @selector(isEqualToString:), @"DIInsLiveInfoHUD");
    if ((r24 & 1)) goto label_0x4162d4;
    r25 = DYMsg(r22, @selector(isEqualToString:), @"DIInsEnhancedMoreFloatButton");
    if (!r25) goto label_0x4162dc;
    r26 = DYMsg(v0, @selector(bringSubviewToFront:), v8[0]);
    if ((0 + 1) < r19) goto label_0x41628c;
    r27 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x90, 16);
    if (r27) goto label_0x416288;
    r28 = hook_or_fn_0x3bb500(r18, &local_0x20, &local_0x90);
    if (stack_chk_guard != &local_0x60) goto label_0x416334;
    return;

label_0x416334: ;
    goto label_0x41634c;
    goto label_0x41634c;
    goto label_0x41634c;
    goto label_0x41634c;
    goto label_0x41634c;

label_0x41634c: ;
    goto label_0x416360;
    r29 = __Unwind_Resume(&local_0x88);

label_0x416184: ;
label_0x41628c: ;
label_0x4162d4: ;
label_0x4162dc: ;
label_0x4162f8: ;
label_0x416310: ;
label_0x416360: ;
    return;
}

// [0x416364..0x416614]
- (void)playVideoInCell:(id)playVideoInCell urlIndex:(NSUInteger)urlIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x20;
    DYVal v29;
    if (!playVideoInCell) goto label_0x416608;
    r1 = DYMsg(playVideoInCell, @selector(item));
    if (!r1) goto label_0x416608;
    r2 = DYMsg(playVideoInCell, @selector(item));
    r3 = DYMsg(r2, @selector(isAlbum));
    if (!(r3 & 1)) goto label_0x4163cc;
    r4 = DYMsg(r2, @selector(musicPlayURLs));
    goto label_0x4163dc;

label_0x4163cc: ;
    r5 = DYMsg(r2, @selector(videoPlayURLs));
    r6 = DYMsg(r2, @selector(userMuteOverride));
    if (r6 != 1) goto label_0x416440;
    r7 = DYMsg(r5, @selector(count));
    if (urlIndex >= r7) goto label_0x416600;
    if (urlIndex) goto label_0x416460;
    if ((r3 & 1)) goto label_0x416460;
    r8 = DYMsg(r2, @selector(itemID));
    r9 = hook_or_fn_0x3ee93c(r8);
    if (!r9) goto label_0x416460;
    goto label_0x41649c;

label_0x416440: ;
    r10 = DYMsg(r2, @selector(userMuteOverride));
    if (r10 == -1) goto label_0x416530;
    r11 = hook_or_fn_0x45e618(r10);
    if (!r3) goto label_0x4163f0;
    goto label_0x416538;

label_0x416460: ;
    r12 = DYMsg(r5, @selector(objectAtIndexedSubscript:), urlIndex);
    r13 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r12);
    if (!r13) goto label_0x416600;

label_0x41649c: ;
    r14 = DYMsg(r2, @selector(itemID));
    r15 = DYMsg(self, @selector(playRequestToken));
    r16 = DYMsg(self, @selector(setPlayRequestToken:), (r15 + 1));
    r17 = DYMsg(self, @selector(itemObserver));
    r18 = DYMsg(r17, @selector(detach));
    r19 = DYMsg(self, @selector(player));
    r20 = DYMsg(self, @selector(playerLayer));
    r21 = DYMsg(r20, @selector(removeFromSuperlayer));
    r22 = DYMsg(self, @selector(setPlayingItemID:), r14);
    r23 = DYMsg(self, @selector(setPlayingURLIdx:), urlIndex);
    if (!r3) goto label_0x416540;
    r24 = DYMsg(r2, @selector(musicBeginTimeMs));
    goto label_0x416544;

label_0x416530: ;
    if (!r3) goto label_0x4163f0;

label_0x416538: ;
    if (!(1 & 1)) goto label_0x4163f0;
    goto label_0x416600;

label_0x416540: ;

label_0x416544: ;
    *(v29 - 0x58) = /* weak */ self;
    r25 = hook_or_fn_0x4128f8(self, self);
    r26 = DYCallSDK(dispatch_async, r25, &local_0x20);
    return;

label_0x4163dc: ;
label_0x4163f0: ;
label_0x416600: ;
label_0x416608: ;
    return;
}

// [0x416614..0x416be8]
- (void)updateCenterVideoPlayback {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal local_0x50, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (g_data_0x88beef != 1) goto label_0x41667c;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x41667c;
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x41667c;
    r3 = DYMsg(self, @selector(activeHeroOverlay));
    if (!r3) goto label_0x416670;
    goto label_0x41667c;
    r4 = DYMsg(self, @selector(holdingPause));
    if (!(r4 & 1)) goto label_0x4166b4;
    r5 = DYMsg(self, @selector(holdingPause));
    if (!(r5 & 1)) goto label_0x416694;
    if (stack_chk_guard != g_data_0x88beef) goto label_0x416be4;
    return;
    if (stack_chk_guard != g_data_0x88beef) goto label_0x416be4;
    DYMsg(self, @selector(pauseAndDetachPlayer));
    return;

label_0x4166b4: ;
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(isDragging));
    if (!r7) goto label_0x4166f0;
    if (stack_chk_guard != v8) goto label_0x416be4;
    return;

label_0x4166f0: ;
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r8, @selector(isDecelerating));
    if ((r9 & 1)) goto label_0x416684;
    r10 = DYMsg(self, @selector(safeAreaInsets));
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYCallSDK(CGRectGetHeight, r11);
    r13 = DYMsg(self, @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13);
    r15 = DYMsg(self, @selector(tableView));
    r16 = DYMsg(r15, @selector(visibleCells));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (!r17) goto label_0x416a64;

label_0x4167bc: ;
    if ((*DYVal(v8)) == ((*DYVal(0x405e000000000000)))) goto label_0x4167cc;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x4167cc: ;
    r19 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r19);
    if (!(r20 & 1)) goto label_0x4169a8;
    r21 = DYMsg(v8[0], @selector(item));
    if (!r21) goto label_0x4169a0;
    r22 = DYMsg(r21, @selector(userMuteOverride));
    if (r22 != 1) goto label_0x416818;
    goto label_0x416838;

label_0x416818: ;
    r23 = DYMsg(r21, @selector(userMuteOverride));
    if (r23 == -1) goto label_0x416834;
    r24 = hook_or_fn_0x45e618(r23);
    goto label_0x416838;

label_0x416834: ;

label_0x416838: ;
    r25 = DYMsg(r21, @selector(isAlbum));
    if ((r25 & 1)) goto label_0x41686c;
    r26 = DYMsg(r21, @selector(videoPlayURLs));
    r27 = DYMsg(r26, @selector(count));
    if (!r27) goto label_0x416868;
    goto label_0x4168a4;

label_0x416868: ;

label_0x41686c: ;
    r28 = DYMsg(r21, @selector(isAlbum));
    if (!(v8 & 1)) goto label_0x416910;
    r29 = DYMsg(r21, @selector(musicPlayURLs));
    r30 = DYMsg(r29, @selector(count));
    if ((r25 & 1)) goto label_0x41689c;

label_0x41689c: ;
    if (!r30) goto label_0x416908;

label_0x4168a4: ;
    r31 = DYMsg(v8[0], @selector(mediaHost));
    r32 = DYMsg(v8[0], @selector(mediaHost));
    r33 = DYMsg(r32, @selector(bounds));
    r34 = DYMsg(r31, @selector(convertRect:toView:), self, v3);
    r35 = DYCallSDK(CGRectIntersection, r31, self);
    r36 = DYCallSDK(CGRectIsNull, r35, self);
    if (!(r36 & 1)) goto label_0x416920;

label_0x416908: ;
    goto label_0x4169a0;

label_0x416910: ;
    if (!(r32 & 1)) goto label_0x416998;
    goto label_0x4169a0;

label_0x416920: ;
    r37 = DYCallSDK(CGRectIsEmpty);
    if ((r37 & 1)) goto label_0x41699c;
    r38 = DYCallSDK(CGRectGetWidth, r37);
    r39 = DYCallSDK(CGRectGetHeight, r38);
    r40 = DYCallSDK(CGRectGetHeight, r39);
    r41 = DYCallSDK(CGRectGetHeight, r40);
    if (d8 <= ((d1 * d0) * d1)) goto label_0x41699c;

label_0x41699c: ;
    if ((0 + 1) < r17) goto label_0x4167c0;
    r42 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (r42) goto label_0x4167bc;
    if (!v8[0]) goto label_0x416a68;
    r43 = DYMsg(self, @selector(playingItemID));
    r44 = DYMsg(v8[0], @selector(item));
    r45 = DYMsg(r44, @selector(itemID));
    r46 = DYMsg(r43, @selector(isEqualToString:), r45);
    if (!r46) goto label_0x416a70;
    r47 = DYMsg(self, @selector(player));
    if (!r47) goto label_0x416a7c;
    r48 = DYMsg(self, @selector(player));
    r49 = DYMsg(v8[0], @selector(item));
    r50 = DYMsg(r49, @selector(userMuteOverride));
    if (r50 != 1) goto label_0x416a8c;
    goto label_0x416ac0;
    r51 = DYMsg(self, @selector(pauseAndDetachPlayer));
    goto label_0x416684;
    r52 = DYMsg(self, @selector(playVideoInCell:urlIndex:), v8[0], 0);
    goto label_0x416bdc;

label_0x416a8c: ;
    r53 = DYMsg(v8[0], @selector(item));
    r54 = DYMsg(r53, @selector(userMuteOverride));
    if (r54 == -1) goto label_0x416ab8;
    r55 = hook_or_fn_0x45e618(r54);
    goto label_0x416abc;

label_0x416ab8: ;
    r56 = DYMsg(v8[0], @selector(item));
    r57 = DYMsg(r56, @selector(isAlbum));
    if ((r57 & 1)) goto label_0x416b88;
    r58 = DYMsg(self, @selector(playerLayer));
    if (!r58) goto label_0x416b88;
    r59 = DYMsg(self, @selector(playerLayer));
    r60 = DYMsg(r59, @selector(superlayer));
    r61 = DYMsg(v8[0], @selector(mediaHost));
    r62 = DYMsg(r61, @selector(layer));
    if (r60 != r62) goto label_0x416b8c;
    r63 = DYMsg(v8[0], @selector(mediaHost));
    r64 = DYMsg(r63, @selector(bounds));
    r65 = DYMsg(self, @selector(playerLayer));
    r66 = DYMsg(r65, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x416b8c: ;
    r67 = hook_or_fn_0x4128f8();
    r68 = DYCallSDK(dispatch_async, r67, &local_0x50);
    goto label_0x416684;

label_0x416be4: ;

label_0x416670: ;
label_0x41667c: ;
label_0x416684: ;
label_0x416694: ;
label_0x4167c0: ;
label_0x416998: ;
label_0x4169a0: ;
label_0x4169a8: ;
label_0x416a64: ;
label_0x416a68: ;
label_0x416a70: ;
label_0x416a7c: ;
label_0x416abc: ;
label_0x416ac0: ;
label_0x416b88: ;
label_0x416bdc: ;
    return;
}

// [0x416be8..0x416c98]
- (void)triggerLoadMoreIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(isLoadingMore));
    if ((r2 & 1)) goto label_0x416c7c;
    r3 = DYMsg(self, @selector(footerDots));
    r4 = DYMsg(r3, @selector(startAnimating));
    *&local_0x28 = /* weak */ self;
    r5 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r6 = DYMsg(r5, @selector(triggerLoadMoreWithCompletion:), &local_0x0);

label_0x416c7c: ;
    return;
    goto label_0x416c90;
    r7 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x416c90: ;
    return;
}

// [0x416c98..0x416ce0]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(posts));
    r3 = DYMsg(r2, @selector(count));
    return r3;
}

// [0x416ce0..0x416d7c]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(posts));
    r3 = DYMsg(heightForRowAtIndexPath, @selector(row));
    r4 = DYMsg(r2, @selector(count));
    if (r3 >= r4) goto label_0x416d64;
    r5 = DYMsg(heightForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(tableView, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7, r5, heightForRowAtIndexPath);
    r9 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(heightForItem:width:), r6, heightForRowAtIndexPath);
    return tableView;

label_0x416d64: ;
    return (double)DYVal();
}

// [0x416d7c..0x417008]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x28, local_0x50, local_0x78, local_0xa0;
    DYVal v29;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"post", cellForRowAtIndexPath);
    r2 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r3 = DYMsg(r2, @selector(posts));
    r4 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r5 = DYMsg(r3, @selector(count));
    if (r4 >= r5) goto label_0x416f9c;
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(self, @selector(muted));
    r9 = DYMsg(r1, @selector(configureWithItem:muted:), r7, r8);
    *(v29 - 0x70) = /* weak */ self;
    r10 = DYMsg(r1, @selector(setOnMuteToggle:), (v29 - 0x98));
    r11 = DYMsg(r1, @selector(setOnLongPressHold:), &local_0xa0);
    r12 = DYMsg(r1, @selector(setOnOpenVideo:), &local_0x78);
    r13 = DYMsg(r1, @selector(setOnCommentTap:), &local_0x50);
    r14 = DYMsg(r1, @selector(setOnShareTap:), &local_0x28);
    r15 = DYMsg(r1, @selector(setOnMoreMenu:), &local_0x0);
    r16 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r17 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r18 = DYMsg(r16, @selector(preloadAroundIndex:), r17);
    r19 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r20 = DYMsg(r3, @selector(count));
    if (r19 < (r20 - 3)) goto label_0x416f74;
    r21 = DYMsg(self, @selector(triggerLoadMoreIfNeeded));
    return r1;
    goto label_0x416fe0;
    goto label_0x416fe4;
    goto label_0x416fe8;
    goto label_0x416fec;
    goto label_0x416ff0;
    goto label_0x416ff8;

label_0x416ff0: ;

label_0x416ff8: ;
    r22 = __Unwind_Resume(r1);

label_0x416f74: ;
label_0x416f9c: ;
label_0x416fe0: ;
label_0x416fe4: ;
label_0x416fe8: ;
label_0x416fec: ;
    return (id)DYVal();
}

// [0x417008..0x417160]
- (void)tableView:(id)tableView willDisplayCell:(id)willDisplayCell forRowAtIndexPath:(id)forRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x30, local_0x8;
    r1 = DYMsg(objc_getClass("DIInsHomeFeedStore"), @selector(shared));
    r2 = DYMsg(r1, @selector(posts));
    r3 = DYMsg(forRowAtIndexPath, @selector(row));
    r4 = DYMsg(r2, @selector(count));
    if (r3 >= r4) goto label_0x41714c;
    r5 = DYMsg(forRowAtIndexPath, @selector(row));
    r6 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r6, @selector(needsEntranceAnim));
    if (!r7) goto label_0x417148;
    r8 = DYMsg(r6, @selector(setNeedsEntranceAnim:), 0);
    r9 = DYMsg(r6, @selector(entranceStaggerIdx));
    r10 = DYMsg(willDisplayCell, @selector(setAlpha:), 0.0);
    r11 = DYCallSDK(CGAffineTransformMakeTranslation, r10, 0, willDisplayCell);
    r12 = DYMsg(willDisplayCell, @selector(setTransform:), &local_0x30);
    r13 = DYMsg(DYMsg(objc_getClass("UICubicTimingParameters"), @selector(alloc)), @selector(initWithControlPoint1:controlPoint2:), &local_0x30, willDisplayCell);
    r14 = DYMsg(DYMsg(objc_getClass("UIViewPropertyAnimator"), @selector(alloc)), @selector(initWithDuration:timingParameters:), r13, willDisplayCell);
    r15 = DYMsg(r14, @selector(addAnimations:), &local_0x8);
    r16 = DYMsg(r14, @selector(startAnimationAfterDelay:), &local_0x8);
    return;

label_0x417148: ;
label_0x41714c: ;
    return;
}

// [0x417160..0x4174a4]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x8;
    DYVal v2, v30, v5, v6, v7;
    double d0 = 0.0, d11 = 0.0, d12 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(scrollViewDidScroll, @selector(contentOffset));
    r2 = DYMsg(scrollViewDidScroll, @selector(contentInset));
    r3 = DYMsg(self, @selector(headerView));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, v30, scrollViewDidScroll);
    if (scrollViewDidScroll <= 0.0) goto label_0x4171cc;
    r6 = DYMsg(self, @selector(headerView));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, scrollViewDidScroll);
    goto label_0x4171d4;

label_0x4171cc: ;
    r9 = DYMsg(self, @selector(lastOffsetY));
    r10 = DYMsg(self, @selector(setLastOffsetY:), v2);
    if (d8 <= d12) goto label_0x4172e0;
    if (d8 ls (112 - d9)) goto label_0x4172f0;
    if ((d8 - d11) > 0.0) goto label_0x417300;
    if ((d8 - d11) <= 0.0) goto label_0x41732c;
    r11 = DYMsg(self, @selector(headerShiftY));
    if (60 <= 0.5) goto label_0x41732c;
    r12 = DYMsg(self, @selector(downwardPullAccum));
    r13 = DYMsg(self, @selector(setDownwardPullAccum:), v2);
    r14 = DYMsg(scrollViewDidScroll, @selector(panGestureRecognizer));
    r15 = DYMsg(r14, @selector(velocityInView:), scrollViewDidScroll);
    r16 = DYMsg(self, @selector(downwardPullAccum));
    if ((60 - (d8 - d11)) >= 96) goto label_0x417294;
    if ((d8 - d11) <= 750) goto label_0x41732c;
    r17 = DYMsg(self, @selector(setHeaderShiftY:), scrollViewDidScroll);
    r18 = DYMsg(self, @selector(setDownwardPullAccum:), scrollViewDidScroll);
    r19 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    goto label_0x41732c;
    r20 = DYMsg(self, @selector(setDownwardPullAccum:), 6);
    goto label_0x41731c;
    r21 = DYMsg(self, @selector(setDownwardPullAccum:), 6);
    goto label_0x41731c;
    r22 = DYMsg(self, @selector(setDownwardPullAccum:), 6);
    r23 = DYMsg(self, @selector(headerShiftY));

label_0x41731c: ;
    r24 = DYMsg(self, @selector(setHeaderShiftY:), v2);
    r25 = DYMsg(self, @selector(applyHeaderShiftLayout));
    r26 = DYMsg(scrollViewDidScroll, @selector(bounds));
    r27 = DYCallSDK(CGRectGetHeight, r26);
    r28 = DYMsg(scrollViewDidScroll, @selector(contentSize));
    r29 = DYMsg(scrollViewDidScroll, @selector(contentSize));
    if (720 <= 400) goto label_0x417378;
    r30 = DYMsg(self, @selector(triggerLoadMoreIfNeeded));

label_0x417378: ;
    r31 = DYMsg(self, @selector(playingItemID));
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x417494;
    r33 = DYMsg(self, @selector(player));
    if (!r33) goto label_0x417498;
    r34 = DYMsg(self, @selector(playingItemID));
    r35 = DYMsg(self, @selector(prepareVisibleCellForItemID:scrollIfNeeded:), r34, 0);
    if (!r35) goto label_0x41748c;
    r36 = DYMsg(r35, @selector(mediaHost));
    r37 = DYMsg(r35, @selector(mediaHost));
    r38 = DYMsg(r37, @selector(bounds));
    r39 = DYMsg(r36, @selector(convertRect:toView:), self, 0);
    r40 = DYMsg(self, @selector(safeAreaInsets));
    r41 = DYMsg(self, @selector(bounds));
    r42 = DYCallSDK(CGRectGetWidth, r41, self, 0);
    r43 = DYMsg(self, @selector(bounds));
    r44 = DYCallSDK(CGRectGetHeight, r43, self, 0);
    r45 = DYCallSDK(CGRectIntersection, r44, self, 0);
    r46 = DYCallSDK(CGRectIsNull, r45, self, 0);
    if ((r46 & 1)) goto label_0x41748c;
    r47 = DYCallSDK(CGRectGetHeight, r46, self, 0);
    r48 = DYCallSDK(CGRectGetHeight, r47, self, 0);
    if (d12 <= ((d0 + -145) * 0.15)) goto label_0x417494;

label_0x41748c: ;
    r49 = DYMsg(self, @selector(pauseAndDetachPlayer));
    return;

label_0x4171d4: ;
label_0x417294: ;
label_0x4172e0: ;
label_0x4172f0: ;
label_0x417300: ;
label_0x41732c: ;
label_0x417494: ;
label_0x417498: ;
    return;
}

// [0x4174a4..0x417568]
- (void)applyHeaderShiftLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(headerView));
    r2 = DYMsg(r1, @selector(frame));
    r3 = DYMsg(self, @selector(navBlurView));
    r4 = DYMsg(r3, @selector(frame));
    r5 = DYMsg(self, @selector(headerShiftY));
    r6 = DYMsg(self, @selector(headerShiftY));
    r7 = DYMsg(self, @selector(headerView));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(-50, d1, 50, d3));
    r9 = DYMsg(self, @selector(navBlurView));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(-50, d1, 50, d3));
    return;
}

// [0x417568..0x4175a4]
- (void)scrollViewWillBeginDragging:(id)scrollViewWillBeginDragging {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSObject"), @selector(cancelPreviousPerformRequestsWithTarget:selector:object:), self, @selector(updateCenterVideoPlayback), 0);
    r2 = DYMsg(self, @selector(playRequestToken));
    DYMsg(self, @selector(setPlayRequestToken:), (r2 + 1));
    return;
}

// [0x4175a4..0x417610]
- (void)finishScrollSettled {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(pendingReloadAfterScroll));
    if (!r1) goto label_0x4175dc;
    r2 = DYMsg(self, @selector(setPendingReloadAfterScroll:), 0);
    r3 = DYMsg(self, @selector(tableView));
    r4 = DYMsg(r3, @selector(reloadData));

label_0x4175dc: ;
    r5 = DYMsg(objc_getClass("NSObject"), @selector(cancelPreviousPerformRequestsWithTarget:selector:object:), self, @selector(updateCenterVideoPlayback), 0);
    DYMsg(self, @selector(performSelector:withObject:afterDelay:), @selector(updateCenterVideoPlayback), 0, 0);
    return;
}

// [0x417610..0x417614]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    DYMsg(self, @selector(finishScrollSettled));
    return;
}

// [0x417614..0x417620]
- (void)scrollViewDidEndDragging:(id)scrollViewDidEndDragging willDecelerate:(BOOL)willDecelerate {
    DYVal v0;
    if (!(willDecelerate & 1)) goto label_0x41761c;
    return;

label_0x41761c: ;
    DYMsg(v0, @selector(finishScrollSettled));
    return;
}

// [0x417620..0x41762c]
- (id)tableView {
    return self->_tableView;
}

// [0x41762c..0x417658]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x417658..0x417664]
- (id)refreshCtrl {
    return self->_refreshCtrl;
}

// [0x417664..0x417690]
- (void)setRefreshCtrl:(id)refreshCtrl {
    self->_refreshCtrl = refreshCtrl;
    return;
}

// [0x417690..0x41769c]
- (id)footerDots {
    return self->_footerDots;
}

// [0x41769c..0x4176c8]
- (void)setFooterDots:(id)footerDots {
    self->_footerDots = footerDots;
    return;
}

// [0x4176c8..0x4176d4]
- (id)skeletonView {
    return self->_skeletonView;
}

// [0x4176d4..0x417700]
- (void)setSkeletonView:(id)skeletonView {
    self->_skeletonView = skeletonView;
    return;
}

// [0x417700..0x41770c]
- (id)navBlurView {
    return self->_navBlurView;
}

// [0x41770c..0x417738]
- (void)setNavBlurView:(id)navBlurView {
    self->_navBlurView = navBlurView;
    return;
}

// [0x417738..0x417744]
- (id)headerView {
    return self->_headerView;
}

// [0x417744..0x417770]
- (void)setHeaderView:(id)headerView {
    self->_headerView = headerView;
    return;
}

// [0x417770..0x41777c]
- (id)storyTray {
    return self->_storyTray;
}

// [0x41777c..0x4177a8]
- (void)setStoryTray:(id)storyTray {
    self->_storyTray = storyTray;
    return;
}

// [0x4177a8..0x4177b4]
- (id)player {
    return self->_player;
}

// [0x4177b4..0x4177e0]
- (void)setPlayer:(id)player {
    self->_player = player;
    return;
}

// [0x4177e0..0x4177ec]
- (id)playerLayer {
    return self->_playerLayer;
}

// [0x4177ec..0x417818]
- (void)setPlayerLayer:(id)playerLayer {
    self->_playerLayer = playerLayer;
    return;
}

// [0x417818..0x417824]
- (id)itemObserver {
    return self->_itemObserver;
}

// [0x417824..0x417850]
- (void)setItemObserver:(id)itemObserver {
    self->_itemObserver = itemObserver;
    return;
}

// [0x417850..0x41785c]
- (id)playingItemID {
    return self->_playingItemID;
}

// [0x41785c..0x417868]
- (void)setPlayingItemID:(id)playingItemID {
    self->_playingItemID = playingItemID;
    return;
}

// [0x417868..0x417874]
- (NSUInteger)playingURLIdx {
    return self->_playingURLIdx;
}

// [0x417874..0x417880]
- (void)setPlayingURLIdx:(NSUInteger)playingURLIdx {
    self->_playingURLIdx = playingURLIdx;
    return;
}

// [0x417880..0x41788c]
- (NSUInteger)playRequestToken {
    return self->_playRequestToken;
}

// [0x41788c..0x417898]
- (void)setPlayRequestToken:(NSUInteger)playRequestToken {
    self->_playRequestToken = playRequestToken;
    return;
}

// [0x417898..0x4178a4]
- (BOOL)muted {
    return self->_muted;
}

// [0x4178a4..0x4178b0]
- (void)setMuted:(BOOL)muted {
    self->_muted = muted;
    return;
}

// [0x4178b0..0x4178bc]
- (double)lastOffsetY {
    return self->_lastOffsetY;
}

// [0x4178bc..0x4178c8]
- (void)setLastOffsetY:(double)lastOffsetY {
    self->_lastOffsetY = lastOffsetY;
    return;
}

// [0x4178c8..0x4178d4]
- (double)headerShiftY {
    return self->_headerShiftY;
}

// [0x4178d4..0x4178e0]
- (void)setHeaderShiftY:(double)headerShiftY {
    self->_headerShiftY = headerShiftY;
    return;
}

// [0x4178e0..0x4178ec]
- (double)downwardPullAccum {
    return self->_downwardPullAccum;
}

// [0x4178ec..0x4178f8]
- (void)setDownwardPullAccum:(double)downwardPullAccum {
    self->_downwardPullAccum = downwardPullAccum;
    return;
}

// [0x4178f8..0x417904]
- (double)lastAutoPlayScanTS {
    return self->_lastAutoPlayScanTS;
}

// [0x417904..0x417910]
- (void)setLastAutoPlayScanTS:(double)lastAutoPlayScanTS {
    self->_lastAutoPlayScanTS = lastAutoPlayScanTS;
    return;
}

// [0x417910..0x41791c]
- (BOOL)holdingPause {
    return self->_holdingPause;
}

// [0x41791c..0x417928]
- (void)setHoldingPause:(BOOL)holdingPause {
    self->_holdingPause = holdingPause;
    return;
}

// [0x417928..0x417934]
- (BOOL)pendingReloadAfterScroll {
    return self->_pendingReloadAfterScroll;
}

// [0x417934..0x417940]
- (void)setPendingReloadAfterScroll:(BOOL)pendingReloadAfterScroll {
    self->_pendingReloadAfterScroll = pendingReloadAfterScroll;
    return;
}

// [0x417940..0x41795c]
- (id)activeHeroOverlay {
    return self->_activeHeroOverlay;
}

// [0x41795c..0x41796c]
- (void)setActiveHeroOverlay:(id)activeHeroOverlay {
    self->_activeHeroOverlay = activeHeroOverlay;
    return;
}


@end
