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
    r1 = [(id)*(v0 + 0x28) superlayer];
    if (!r1) goto label_0x413270;
    r2 = [CATransaction begin];
    r3 = [CATransaction setDisableActions:1];
    r4 = [(id)*(v0 + 0x28) setOpacity:1];
    r5 = [CATransaction commit];

label_0x413270: ;
    return *(v0 + 0x28);
}

// [0x41327c..0x4132d8]
DYVal hook_or_fn_0x41327c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x28][0x8][0x28]) goto label_0x4132c4;
    r1 = [(id)*(arg0 + 0x30) removeTimeObserver:arg0[0x28][0x8][0x28]];

label_0x4132b4: ;
    *(arg0[0x28][0x8] + 0x28) = 0;
    return arg0[0x28][0x8][0x28];

label_0x4132c4: ;
    return v0;
    r2 = DY_SDK_CALL(objc_begin_catch);
    r3 = DY_SDK_CALL(objc_end_catch, r2);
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
    r1 = [(id)*(arg0 + 0x38) removeTimeObserver:arg0[0x28][0x8][0x28]];

label_0x413338: ;
    *(arg0[0x28][0x8] + 0x28) = 0;

label_0x413340: ;
    return *(arg0 + 0x30);
    if (w1 != 1) goto label_0x413360;
    r2 = DY_SDK_CALL(objc_begin_catch, *(arg0 + 0x30));
    r3 = DY_SDK_CALL(objc_end_catch, r2);
    goto label_0x413338;

label_0x413360: ;
    r4 = __Unwind_Resume();

label_0x413314: ;
    return (DYVal)DYVal();
}

// [0x413364..0x413368]
DYVal hook_or_fn_0x413364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] pause];
}

// [0x413368..0x41338c]
DYVal hook_or_fn_0x413368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), 8, arg3);
}

// [0x4133d0..0x41349c] // Refs: NSIndexPath
DYVal hook_or_fn_0x4133d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = [arg0[0x20] superview];
    if (!r1) goto label_0x413480;
    r2 = [arg0[0x20] userPaused];
    if ((r2 & 1)) goto label_0x413480;
    r3 = [(id)r1 setCurrentIndex:arg2];
    r4 = [arg0[0x20] collectionView];
    r5 = [NSIndexPath indexPathForItem:arg0[0x28] inSection:0];
    r6 = [(id)r4 scrollToItemAtIndexPath:r5 atScrollPosition:1 animated:1];
    r7 = [(id)r4 playItemAtIndex:r5 urlIndex:0];
    r8 = [(id)r7 heroPosts];
    r9 = [(id)r8 count];
    if (r5 >= (r9 - 3)) goto label_0x413488;

label_0x413480: ;
    return v0;
    return [arg0[0x20] loadIndependentHeroStreamMore:1];

label_0x413488: ;
    return (DYVal)DYVal();
}

// [0x41349c..0x4134e8]
DYVal hook_or_fn_0x41349c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = [arg0[0x20] currentItem];
    if (r1 != arg0[0x28]) goto label_0x4134e0;
    r2 = [arg0[0x20] seekToTime:&local_0x0];
    r3 = [arg0[0x20] play];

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
    r1 = [arg0[0x20] stageView];
    r2 = [(id)r1 setTransform:&local_0x0];
    r3 = [arg0[0x20] bounds];
    r4 = DY_SDK_CALL(CGRectGetMidX, r3, v30, &local_0x0, arg3);
    r5 = [arg0[0x20] bounds];
    r6 = DY_SDK_CALL(CGRectGetMidY, r5, v30, &local_0x0, arg3);
    r7 = [arg0[0x20] stageView];
    r8 = [(id)r7 setCenter:&local_0x0];
    r9 = [arg0[0x20] stageView];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setCornerRadius:0.0];
    r12 = [arg0[0x20] backdropView];
    r13 = [(id)r12 setAlpha:1];
    r14 = [arg0[0x20] topBarView];
    r15 = [(id)r14 setAlpha:1];
    return r14;
}

// [0x4135b4..0x4136a8]
DYVal hook_or_fn_0x4135b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0;
    DYVal v30;
    r1 = [arg0[0x20] topBarView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] backdropView];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = [arg0[0x20] stageView];
    r6 = [(id)r5 layer];
    r7 = [(id)r6 setCornerRadius:14];
    r8 = DY_SDK_CALL(CGAffineTransformMakeScale, r5, v30, arg2, arg3);
    r9 = [arg0[0x20] stageView];
    r10 = [(id)r9 setTransform:&local_0x0];
    r11 = DY_SDK_CALL(CGRectGetMidX, r9, v30, &local_0x0, arg3);
    r12 = DY_SDK_CALL(CGRectGetMidY, r11, v30, &local_0x0, arg3);
    r13 = [arg0[0x20] stageView];
    r14 = [(id)r13 setCenter:&local_0x0];
    r15 = [arg0[0x20] stageView];
    r16 = [(id)r15 setAlpha:0.92];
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
    r1 = [arg0[0x28] sharedPlayer];
    if (!r1) goto label_0x413728;
    r2 = [arg0[0x28] sharedPlayerLayer];
    if (!r2) goto label_0x413728;
    r3 = [arg0[0x20] item];
    r4 = [(id)r3 userMuteOverride];
    if (r4 != 1) goto label_0x413848;
    goto label_0x413878;

label_0x413728: ;
    r5 = [arg0[0x28] sharedPlayer];
    r6 = [arg0[0x28] sharedPlayerLayer];
    r7 = [(id)r6 removeFromSuperlayer];
    if (!r5) goto label_0x41378c;
    r8 = hook_or_fn_0x4128f8(r7);
    r9 = DY_SDK_CALL(dispatch_async, r8, &local_0x8);

label_0x41378c: ;
    r10 = [arg0[0x28] homeFeedView];
    r11 = [(id)r10 setPlayer:r5];
    r12 = [arg0[0x28] homeFeedView];
    r13 = [(id)r12 setPlayerLayer:r6];
    r14 = [arg0[0x28] homeFeedView];
    r15 = [(id)r14 setPlayingItemID:0];
    r16 = [arg0[0x28] setSharedPlayer:0];
    r17 = [arg0[0x28] setSharedPlayerLayer:0];
    r18 = [arg0[0x28] removeFromSuperview];
    r19 = hook_or_fn_0x468d68(r18, 0);
    r20 = [arg0[0x28] onDismissCompleted];
    if (!r20) goto label_0x413834;
    r21 = [arg0[0x28] onDismissCompleted];
    return (r21[0x10])(r21, 0);

label_0x413834: ;
    return v30;

label_0x413848: ;
    r22 = [r21[0x20] item];
    r23 = [(id)r22 userMuteOverride];
    if (r23 == -1) goto label_0x413870;
    r24 = hook_or_fn_0x45e618(r23);
    goto label_0x413874;

label_0x413870: ;
    r25 = [r21[0x28] sharedPlayer];
    r26 = hook_or_fn_0x413a14(r25, 1);
    r27 = [r21[0x28] sharedPlayerLayer];
    r28 = [(id)r27 setVideoGravity:(*AVLayerVideoGravityResizeAspectFill)];
    r29 = [r21[0x28] sharedPlayerLayer];
    r30 = [(id)r29 removeFromSuperlayer];
    r31 = [r21[0x20] mediaHost];
    r32 = [(id)r31 bounds];
    r33 = [r21[0x28] sharedPlayerLayer];
    r34 = [(id)r33 setFrame:CGRectMake(d0, d1, d2, d3)];
    r35 = [r21[0x20] mediaHost];
    r36 = [(id)r35 layer];
    r37 = [r21[0x28] sharedPlayerLayer];
    r38 = [r21[0x20] coverIV];
    r39 = [(id)r38 layer];
    r40 = [(id)r36 insertSublayer:r37 above:r39];
    r41 = [r21[0x28] sharedPlayer];
    r42 = [r21[0x28] homeFeedView];
    r43 = [(id)r42 setPlayer:r41];
    r44 = [r21[0x28] sharedPlayerLayer];
    r45 = [r21[0x28] homeFeedView];
    r46 = [(id)r45 setPlayerLayer:r44];
    r47 = [r21[0x28] playingItemID];
    r48 = [r21[0x28] homeFeedView];
    r49 = [(id)r48 setPlayingItemID:r47];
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
    r2 = DY_SDK_CALL(dispatch_async, r1, &local_0x0, arg2, arg3);
    return arg0;

label_0x413a70: ;
    return (DYVal)DYVal();
}

// [0x413a7c..0x413aac]
DYVal hook_or_fn_0x413a7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] pause];
    r2 = [arg0[0x20] replaceCurrentItemWithPlayerItem:0];
    return r2;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, 0, arg3);
    return DY_SDK_CALL(objc_end_catch, r3, arg1, 0, arg3);
}

// [0x413aac..0x413ad4]
DYVal hook_or_fn_0x413aac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] setMuted:arg0[0x28]];
    return r1;
    r2 = DY_SDK_CALL(objc_begin_catch, r1, arg1, arg0[0x28], arg3);
    return DY_SDK_CALL(objc_end_catch, r2, arg1, arg0[0x28], arg3);
}

// [0x413ad4..0x413b80]
DYVal hook_or_fn_0x413ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    r1 = [arg0[0x20] backdropView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] stageView];
    r4 = [(id)r3 setTransform:&local_0x0];
    r5 = DY_SDK_CALL(CGRectGetMidX, r3, arg1, &local_0x0, arg3);
    r6 = DY_SDK_CALL(CGRectGetMidY, r5, arg1, &local_0x0, arg3);
    r7 = [arg0[0x20] stageView];
    r8 = [(id)r7 setCenter:&local_0x0];
    r9 = [arg0[0x20] stageView];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setCornerRadius:0.0];
    return r9;
}

// [0x413b80..0x413c60] // Refs: UIView
DYVal hook_or_fn_0x413b80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v0;
    r1 = [UIView animateWithDuration:&local_0x0 animations:arg3];
    r2 = [arg0[0x20] playingItemID];
    r3 = [arg0[0x28] itemID];
    r4 = [(id)r2 isEqualToString:r3];
    if (!r4) goto label_0x413c44;
    r5 = [arg0[0x20] sharedPlayer];
    r6 = [(id)r5 currentItem];
    if (!r6) goto label_0x413c4c;
    goto label_0x413c58;

label_0x413c4c: ;
    r7 = [arg0[0x20] playItemAtIndex:0 urlIndex:0];

label_0x413c58: ;
    return v0;

label_0x413c44: ;
    return (DYVal)DYVal();
}

// [0x413c60..0x413ce8]
DYVal hook_or_fn_0x413c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [arg0[0x20] topBarView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] topBarView];
    r4 = [(id)r3 setUserInteractionEnabled:arg2];
    r5 = [arg0[0x20] topNavGrad];
    r6 = [(id)r5 setOpacity:arg2];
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r1 = [(id)*(v0 + 0x30) setHeroLoadingMore:0];
    r2 = [(id)*(v0 + 0x30) heroPosts];
    r3 = [(id)r2 count];
    if (r3 >= 3) goto label_0x413e48;
    r4 = [(id)*(v0 + 0x30) superview];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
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
    r1 = [(id)*(arg0 + 0x40) setHeroLoadingMore:0];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r2, 0, arg3);
    if (!(r3 & 1)) goto label_0x413ee8;
    r4 = [arg0[0x20] count];
    if (!r4) goto label_0x413ee8;
    goto label_0x413f00;

label_0x413ee8: ;
    r5 = hook_or_fn_0x3eb5f4(arg0[0x28], @"dataSource");
    r6 = [NSMutableArray array];
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7);
    if (!(r8 & 1)) goto label_0x414038;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r9) goto label_0x414030;

label_0x413f50: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x413f60;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x413f60: ;
    if (!v8[0]) goto label_0x413f94;
    r11 = [v8[0] class];
    r12 = DY_SDK_CALL(NSStringFromClass, r11);
    r13 = [(id)r12 containsString:@"Aweme"];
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
    r16 = hook_or_fn_0x3f1b28(((r15 == 0) ? v8[0] : r15));
    if (!r16) goto label_0x414010;
    r17 = [(id)r6 addObject:r16];
    if ((0 + 1) < r9) goto label_0x413f54;
    r18 = [(id)r5 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r18) goto label_0x413f50;

label_0x414038: ;
    r19 = [@selector(iconOnlyMode) heroPosts];
    r20 = [(id)r19 count];
    r21 = [@selector(iconOnlyMode) appendHeroItems:r6 excludeHome:1];
    r22 = [@selector(iconOnlyMode) heroPosts];
    r23 = [(id)r22 count];
    if (r23 != r20) goto label_0x4140ac;
    r24 = [@selector(iconOnlyMode) heroPosts];
    r25 = [(id)r24 count];
    if (r25 hi 2) goto label_0x4140b0;
    r26 = [@selector(iconOnlyMode) appendHeroItems:r6 excludeHome:0];
    goto label_0x4140b0;

label_0x4140b0: ;
    r27 = [@selector(iconOnlyMode) heroPosts];
    r28 = [(id)r27 count];
    if (r28 != r20) goto label_0x4140f4;
    r29 = [@selector(iconOnlyMode) superview];
    if (!r29) goto label_0x4140f8;
    return (r18[0x30][0x10])(r18[0x30]);
    goto label_0x4140f8;
    if ((*stack_chk_guard) != r18[0x30][0x10]) goto label_0x414114;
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
    r1 = [(id)*(arg0 + 0x20) superview];
    if (!r1) goto label_0x4141d4;
    r2 = [(id)*(arg0 + 0x20) appendHeroItems:arg1 excludeHome:1];
    r3 = [(id)*(arg0 + 0x20) heroPosts];
    r4 = [(id)r3 count];
    if (r4 hi 1) goto label_0x414180;
    r5 = [(id)*(arg0 + 0x20) appendHeroItems:arg1 excludeHome:0];

label_0x414180: ;
    r6 = [(id)*(arg0 + 0x20) heroPosts];
    r7 = [(id)r6 count];
    if (r7 hi 1) goto label_0x4141d4;
    r8 = [DIInsHomeFeedStore shared];
    r9 = [(id)r8 posts];
    r10 = [(id)*(arg0 + 0x20) appendHeroItems:r9 excludeHome:0];
    return arg1;

label_0x4141d4: ;
    return (DYVal)DYVal();
}

// [0x4141e4..0x414214]
DYVal hook_or_fn_0x4141e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] collectionView];
    r2 = [(id)r1 insertItemsAtIndexPaths:arg0[0x28]];
    return r1;
}

// [0x414214..0x41429c]
DYVal hook_or_fn_0x414214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [arg0[0x20] topBarView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] topBarView];
    r4 = [(id)r3 setUserInteractionEnabled:arg2];
    r5 = [arg0[0x20] topNavGrad];
    r6 = [(id)r5 setOpacity:arg2];
    return r5;
}

// [0x41429c..0x414318] // GlobalBlock struct @ 0x74ba08 | Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal __global_block_invoke_0x41429c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [UIGraphicsImageRendererFormat preferredFormat];
    r2 = [(id)r1 setOpaque:0];
    r3 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r4 = [(id)r3 imageWithActions:__global_block_0x414318];
    r5 = [(id)r4 imageWithRenderingMode:1];
    g_data_0x88fbd8 = r5;
    return r1;
}

// [0x414318..0x414420] // GlobalBlock struct @ 0x74ba28 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x414318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [UIColor whiteColor];
    r2 = [(id)r1 setStroke];
    r3 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r4 = [(id)r3 setLineWidth:arg2];
    r5 = [(id)r3 stroke];
    r6 = [UIBezierPath bezierPath];
    r7 = [(id)r6 moveToPoint:arg2];
    r8 = [(id)r6 addLineToPoint:arg2];
    r9 = [(id)r6 addLineToPoint:arg2];
    r10 = [(id)r6 addLineToPoint:arg2];
    r11 = [(id)r6 setLineWidth:arg2];
    r12 = [(id)r6 setLineJoinStyle:1];
    r13 = [(id)r6 stroke];
    r14 = [UIBezierPath bezierPathWithOvalInRect:1];
    r15 = [(id)r14 setLineWidth:1];
    r16 = [(id)r14 stroke];
    return r3;
}

// [0x414420..0x41449c] // GlobalBlock struct @ 0x74b9c8 | Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal __global_block_invoke_0x414420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [UIGraphicsImageRendererFormat preferredFormat];
    r2 = [(id)r1 setOpaque:0];
    r3 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r4 = [(id)r3 imageWithActions:__global_block_0x41449c];
    r5 = [(id)r4 imageWithRenderingMode:1];
    g_data_0x88fbc8 = r5;
    return r1;
}

// [0x41449c..0x414520] // GlobalBlock struct @ 0x74b9e8 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x41449c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [UIColor whiteColor];
    r2 = [(id)r1 setStroke];
    r3 = [UIBezierPath bezierPath];
    r4 = [(id)r3 moveToPoint:arg2];
    r5 = [(id)r3 addLineToPoint:arg2];
    r6 = [(id)r3 addLineToPoint:arg2];
    r7 = [(id)r3 setLineWidth:arg2];
    r8 = [(id)r3 setLineCapStyle:1];
    r9 = [(id)r3 setLineJoinStyle:1];
    r10 = [(id)r3 stroke];
    return r3;
}

// [0x4179c0..0x4179c8]
DYVal hook_or_fn_0x4179c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] applyHeaderShiftLayout];
}

// [0x4179c8..0x4179ec]
DYVal hook_or_fn_0x4179c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x4179ec..0x417a24]
DYVal hook_or_fn_0x4179ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) toggleMuteForItem:arg1 cell:arg2];
    return *(arg0 + 0x20);
}

// [0x417a24..0x417a60]
DYVal hook_or_fn_0x417a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleLongPressHold:arg2 forItem:arg1];
    return *(arg0 + 0x20);
}

// [0x417a60..0x417a98]
DYVal hook_or_fn_0x417a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) openVideoPlayerWithZoomForItem:arg1 sourceCell:arg2];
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
    r2 = [(id)*(arg0 + 0x20) presentPostMoreFallback:arg1];

label_0x417af8: ;
    return arg1;
}

// [0x417b04..0x417b30]
DYVal hook_or_fn_0x417b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) presentPostMoreFallback:arg1];
    return *(arg0 + 0x20);
}

// [0x417b30..0x417b64]
DYVal hook_or_fn_0x417b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) footerDots];
    r2 = [(id)r1 stopAnimating];
    return *(arg0 + 0x20);
}

// [0x417b64..0x417bac]
DYVal hook_or_fn_0x417b64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d0 = 0.0;
    r1 = [arg0[0x20] setMuted:arg0[0x28]];
    r2 = [arg0[0x20] rate];
    if (d0 != 0.0) goto label_0x417b98;
    r3 = [arg0[0x20] play];

label_0x417b98: ;
    return v0;
    r4 = DY_SDK_CALL(objc_begin_catch);
    return DY_SDK_CALL(objc_end_catch, r4);
}

// [0x417bac..0x417d44] // Refs: AVPlayer, AVPlayerItem, AVPlayerLayer
DYVal hook_or_fn_0x417bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal v29;
    if (!*(arg0 + 0x40)) goto label_0x417d38;
    r1 = [(id)*(arg0 + 0x40) playRequestToken];
    if (r1 != arg0[0x48]) goto label_0x417d38;
    if (!(g_data_0x88beef & 1)) goto label_0x417d38;
    if (arg0[0x20]) goto label_0x417c04;
    r2 = [AVPlayer new];
    r3 = [(id)r2 setActionAtItemEnd:2];
    r4 = [(id)r2 setAutomaticallyWaitsToMinimizeStalling:0];
    if (arg0[0x28]) goto label_0x417c38;
    r5 = [AVPlayerLayer playerLayerWithPlayer:r2];
    r6 = [(id)r5 setVideoGravity:(*AVLayerVideoGravityResizeAspectFill)];

label_0x417c38: ;
    r7 = [AVPlayerItem playerItemWithURL:arg0[0x30]];
    r8 = [(id)r7 setPreferredForwardBufferDuration:arg0[0x30]];
    r9 = [(id)r2 setMuted:arg0[0x61]];
    r10 = [(id)r2 replaceCurrentItemWithPlayerItem:r7];
    if (arg0[0x50] < 0x1f5) goto label_0x417c9c;
    r11 = DY_SDK_CALL(CMTimeMake, arg0[0x50], 1000, r7);
    r12 = [(id)r2 seekToTime:(v29 - 0x58)];
    r13 = [(id)*(arg0 + 0x40) holdingPause];
    if ((r13 & 1)) goto label_0x417cac;
    r14 = [(id)r2 play];
    r15 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, (v29 - 0x58));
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
    r1 = [(id)*(arg0 + 0x40) playRequestToken];
    if (r1 != arg0[0x48]) goto label_0x417dcc;
    if (!(g_data_0x88beef & 1)) goto label_0x417dcc;
    r2 = [(id)*(arg0 + 0x40) isHidden];
    if ((r2 & 1)) goto label_0x417dcc;
    r3 = [(id)*(arg0 + 0x40) activeHeroOverlay];
    if (r3) goto label_0x417dc8;
    r4 = [(id)*(arg0 + 0x40) tableView];
    r5 = [(id)r4 isDragging];
    if (!(r5 & 1)) goto label_0x417e48;
    r6 = [(id)*(arg0 + 0x40) playRequestToken];
    if (r6 != arg0[0x48]) goto label_0x417e30;
    r7 = [(id)*(arg0 + 0x40) setPlayingItemID:0];
    r8 = hook_or_fn_0x4128f8(r7, v30, 0, arg3);
    r9 = DY_SDK_CALL(dispatch_async, r8, &local_0xd8, 0, arg3);
    if ((*stack_chk_guard) != &hook_or_fn_0x4181c8) goto label_0x41819c;
    return *(arg0 + 0x40);

label_0x417e48: ;
    r10 = [(id)*(arg0 + 0x40) tableView];
    r11 = [(id)r10 isDecelerating];
    if ((r11 & 1)) goto label_0x417dcc;
    r12 = [(id)*(arg0 + 0x40) prepareVisibleCellForItemID:arg0[0x20][0x28] scrollIfNeeded:0];
    if (!r12) goto label_0x417ebc;
    r13 = [(id)*(arg0 + 0x40) setPlayer:arg0[0x20][0x20]];
    r14 = [(id)*(arg0 + 0x40) setPlayerLayer:arg0[0x20][0x30]];
    r15 = [(id)r12 item];
    r16 = [(id)r15 userMuteOverride];
    if (r16 != 1) goto label_0x417f18;
    goto label_0x417f4c;
    r17 = [(id)*(arg0 + 0x40) setPlayingItemID:0];
    r18 = hook_or_fn_0x4128f8(r17, 0, 0);
    r19 = DY_SDK_CALL(dispatch_async, r18, &local_0xb0, 0, 0);
    goto label_0x417e2c;

label_0x417f18: ;
    r20 = [0 item];
    r21 = [(id)r20 userMuteOverride];
    if (r21 == -1) goto label_0x417f44;
    r22 = hook_or_fn_0x45e618(r21);
    goto label_0x417f48;

label_0x417f44: ;
    if (arg0[0x20][0x20][0x58] == 1) goto label_0x417f68;
    r23 = hook_or_fn_0x413a14(arg0[0x20][0x20][0x20], 1);

label_0x417f68: ;
    r24 = [(id)*(arg0 + 0x40) itemObserver];
    r25 = [(id)r24 attachToItem:arg0[0x20][0x20][0x38] onFailed:&local_0x70];
    if ((arg0[0x20][0x20][0x59] & 1)) goto label_0x418144;
    if (!arg0[0x20][0x20][0x30]) goto label_0x418144;
    r26 = [0 mediaHost];
    r27 = [(id)r26 layer];
    r28 = [(id)r27 sublayers];
    r29 = [(id)r28 copy];
    r30 = [(id)r29 countByEnumeratingWithState:&local_0x30 objects:(v29 - 0xf0) count:16];
    if (!r30) goto label_0x41809c;

label_0x418044: ;
    if ((*v8) == (*arg0[0x20][0x20][0x30])) goto label_0x418054;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x418054: ;
    r32 = [AVPlayerLayer class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r32);
    if (!(r33 & 1)) goto label_0x418084;
    if (v8[0] == arg0[0x20][0x20][0x30]) goto label_0x418084;
    r34 = [v8[0] removeFromSuperlayer];
    if ((0 + 1) < r30) goto label_0x418048;
    r35 = [(id)r29 countByEnumeratingWithState:&local_0x30 objects:(v29 - 0xf0) count:16];
    if (r35) goto label_0x418044;
    r36 = [CATransaction begin];
    r37 = [CATransaction setDisableActions:1];
    r38 = [0 mediaHost];
    r39 = [(id)r38 bounds];
    r40 = [arg0[0x20][0x20][0x30] setFrame:CGRectMake(d0, d1, d2, d3)];
    r41 = [0 mediaHost];
    r42 = [(id)r41 layer];
    r43 = [0 coverIV];
    r44 = [(id)r43 layer];
    r45 = [(id)r42 insertSublayer:arg0[0x20][0x20][0x30] above:r44];
    r46 = [CATransaction commit];
    r47 = [(id)*(arg0 + 0x40) holdingPause];
    if (!r47) goto label_0x418188;
    r48 = hook_or_fn_0x4128f8(r47, r32, arg0[0x20][0x20][0x30], r44);
    r49 = DY_SDK_CALL(dispatch_async, r48, &local_0x8, arg0[0x20][0x20][0x30], r44);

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
    r1 = [arg0[0x20] pause];
    return [arg0[0x20] replaceCurrentItemWithPlayerItem:0];
}

// [0x4181ec..0x418210]
DYVal hook_or_fn_0x4181ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] pause];
    return [arg0[0x20] replaceCurrentItemWithPlayerItem:0];
}

// [0x418210..0x4183a0] // Refs: NSString
DYVal hook_or_fn_0x418210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x418390;
    r1 = [(id)*(arg0 + 0x28) playRequestToken];
    if (r1 != arg0[0x30]) goto label_0x418390;
    if (!(g_data_0x88beef & 1)) goto label_0x418390;
    r2 = [(id)*(arg0 + 0x28) isHidden];
    if ((r2 & 1)) goto label_0x418390;
    r3 = [(id)*(arg0 + 0x28) activeHeroOverlay];
    if (r3) goto label_0x418390;
    r4 = [(id)arg1 localizedDescription];
    r5 = [NSString stringWithFormat:@"item=%@ idx=%lu err=%@"];
    r6 = hook_or_fn_0x3748f8(@"home_video_err", r5, @"item=%@ idx=%lu err=%@", arg3);
    r7 = [(id)*(arg0 + 0x28) prepareVisibleCellForItemID:arg0[0x20] scrollIfNeeded:0];
    if (!r7) goto label_0x41833c;
    r8 = [(id)r7 item];
    r9 = [(id)r8 isAlbum];
    r10 = [(id)r7 item];
    if (!(r9 & 1)) goto label_0x418344;
    r11 = [(id)r10 musicPlayURLs];
    goto label_0x418350;

label_0x41833c: ;
    goto label_0x418380;

label_0x418344: ;
    r12 = [(id)v0 videoPlayURLs];
    r13 = [(id)r12 count];
    if ((arg0[0x38] + 1) >= r13) goto label_0x418380;
    r14 = [(id)*(arg0 + 0x28) playVideoInCell:r7 urlIndex:(arg0[0x38] + 1)];
    goto label_0x418388;
    r15 = [(id)*(arg0 + 0x28) setPlayingItemID:0];
    return arg1;

label_0x418350: ;
label_0x418380: ;
label_0x418388: ;
label_0x418390: ;
    return (DYVal)DYVal();
}

// [0x4183a0..0x4183a4]
DYVal hook_or_fn_0x4183a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] pause];
}

// [0x4183a4..0x418438]
DYVal hook_or_fn_0x4183a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    r1 = [(id)*(arg0 + 0x20) setActiveHeroOverlay:0];
    r2 = [(id)*(arg0 + 0x20) player];
    r3 = [(id)*(arg0 + 0x20) muted];
    r4 = hook_or_fn_0x413a14(r2, r3, 0, arg3);
    r5 = hook_or_fn_0x468d68(*(arg0 + 0x20), r3, 0, arg3);
    r6 = hook_or_fn_0x3bb500(r5, r3, 0, arg3);
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 0, arg3);
    return (&local_0x8 + 0x20);
}

// [0x418438..0x418478]
DYVal hook_or_fn_0x418438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v30;
    if (g_data_0x88beef != 1) goto label_0x418474;
    r1 = hook_or_fn_0x418478(arg0, v30, arg2, arg3);
    r2 = [(id)*(arg0 + 0x20) updateCenterVideoPlayback];
    return *(arg0 + 0x20);

label_0x418474: ;
    return v0;
}

// [0x418478..0x418530]
DYVal hook_or_fn_0x418478(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88bc88 allObjects];
    r2 = [(id)r1 copy];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x418514;

label_0x4184c0: ;
    if ((*v8) == g_data_0x88b000) goto label_0x4184d4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, (*v8)[0], @selector(pause));
    if (!(r5 & 1)) goto label_0x4184e8;
    r6 = [(*v8)[0] pause];
    if ((0 + 1) < r3) goto label_0x4184c8;
    goto label_0x418508;
    if (@selector(pause) != 1) goto label_0x41852c;
    r7 = DY_SDK_CALL(objc_begin_catch, r6, @selector(pause));
    r8 = DY_SDK_CALL(objc_end_catch, r7, @selector(pause));
    goto label_0x4184e8;
    r9 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x4184c0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x418528;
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
    return [arg0[0x20] pause];

label_0x418540: ;
    if (g_data_0x88beef != 1) goto label_0x418558;
    return [v0[0x20] play];

label_0x418558: ;
    return v0;
}

// [0x41855c..0x4185a8]
DYVal hook_or_fn_0x41855c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] pauseAndDetachPlayer];
    r2 = [arg0[0x28] authorUID];
    r3 = [arg0[0x28] authorSecUID];
    r4 = hook_or_fn_0x3fac0c(r2, r3, arg2, arg3);
    return r2;
}

// [0x4185a8..0x4185f4] // Refs: UIPasteboard
DYVal hook_or_fn_0x4185a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] captionText];
    r2 = [UIPasteboard generalPasteboard];
    r3 = [(id)r2 setString:r1];
    return r1;
}

// [0x4185f4..0x418618]
DYVal hook_or_fn_0x4185f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) pauseAndDetachPlayer];
    return hook_or_fn_0x418768(*(arg0 + 0x20), arg1, arg2, arg3);
}

// [0x418618..0x418748] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x418618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    r1 = [(id)*(arg0 + 0x20) pauseAndDetachPlayer];
    r2 = [(id)*(arg0 + 0x20) skeletonView];
    r3 = [(id)r2 setHidden:0];
    r4 = [(id)*(arg0 + 0x20) skeletonView];
    r5 = [(id)r4 setAlpha:1];
    r6 = [(id)*(arg0 + 0x20) skeletonView];
    r7 = [(id)r6 startPulse];
    r8 = [(id)*(arg0 + 0x20) tableView];
    r9 = [(id)*(arg0 + 0x20) tableView];
    r10 = [(id)r9 contentInset];
    r11 = [(id)r8 setContentOffset:0 animated:arg3];
    r12 = [DIInsHomeFeedStore shared];
    r13 = [(id)r12 switchToSource:arg0[0x28] completion:&local_0x8];
    return (&local_0x8 + 0x20);
    r14 = __Unwind_Resume((&local_0x8 + 0x20), (arg0 + 0x20), arg0[0x28], &local_0x8);
    return (DYVal)DYVal();
}

// [0x418748..0x418768]
DYVal hook_or_fn_0x418748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) reloadAllData];
    return *(arg0 + 0x20);
}

// [0x418768..0x41886c] // Refs: AWERouter
DYVal hook_or_fn_0x418768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"canOpenURLString:", arg1, arg2, arg3);
    r2 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", arg1, arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x418834;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x418834;
    r4 = [@[@"aweme://im/digg?enter_method=click", @"aweme://notice/list/aggregate", @"aweme://im/fans?enter_from=message&enter_method=click"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x418834;

label_0x4187c4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4187d4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"aweme://im/digg?enter_method=click", @"aweme://notice/list/aggregate", @"aweme://im/fans?enter_from=message&enter_method=click"]);
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r1);
    if (!(r6 & 1)) goto label_0x4187f0;
    r7 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r1, (*v8)[0]);
    if (!r7) goto label_0x418820;
    r8 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r2, (*v8)[0]);
    goto label_0x418854;
    if (r2 != 1) goto label_0x418868;
    r9 = DY_SDK_CALL(objc_begin_catch, r8, r2, (*v8)[0]);
    r10 = DY_SDK_CALL(objc_end_catch, r9, r2, (*v8)[0]);
    goto label_0x4187f0;
    if (r2 != 1) goto label_0x418868;
    r11 = DY_SDK_CALL(objc_begin_catch, r10, r2, (*v8)[0]);
    r12 = DY_SDK_CALL(objc_end_catch, r11, r2, (*v8)[0]);
    if ((0 + 1) < r4) goto label_0x4187c8;
    r13 = [@[@"aweme://im/digg?enter_method=click", @"aweme://notice/list/aggregate", @"aweme://im/fans?enter_from=message&enter_method=click"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x4187c4;

label_0x418834: ;
    r14 = [@[@"aweme://im/digg?enter_method=click", @"aweme://notice/list/aggregate", @"aweme://im/fans?enter_from=message&enter_method=click"] firstObject];
    r15 = hook_or_fn_0x3fadc0(r14);
    if ((*stack_chk_guard) != v8) goto label_0x418864;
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
    r1 = [(id)*(arg0 + 0x20) refreshCtrl];
    r2 = [(id)r1 endRefreshing];
    r3 = [(id)*(arg0 + 0x20) reloadAllData];
    return *(arg0 + 0x20);
}

// [0x4188b4..0x4188bc]
DYVal hook_or_fn_0x4188b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] updateCenterVideoPlayback];
}

// [0x4188bc..0x4188ec]
DYVal hook_or_fn_0x4188bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] pause];
    r2 = [arg0[0x20] replaceCurrentItemWithPlayerItem:0];
    return r2;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, 0, arg3);
    return DY_SDK_CALL(objc_end_catch, r3, arg1, 0, arg3);
}

// [0x4188ec..0x418938]
DYVal hook_or_fn_0x4188ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = [arg0[0x20] currentItem];
    if (r1 != arg0[0x28]) goto label_0x418930;
    r2 = [arg0[0x20] seekToTime:&local_0x0];
    r3 = [arg0[0x20] play];

label_0x418930: ;
    return v0;
}

// [0x418938..0x418964]
DYVal hook_or_fn_0x418938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] skeletonView];
    r2 = [(id)r1 setAlpha:0.0];
    return r1;
}

// [0x418964..0x418990]
DYVal hook_or_fn_0x418964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] skeletonView];
    r2 = [(id)r1 setHidden:1];
    return r1;
}

// [0x418990..0x4189c4]
DYVal hook_or_fn_0x418990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] tableView];
    r2 = [(id)r1 insertRowsAtIndexPaths:arg0[0x28] withRowAnimation:5];
    return r1;
}

// [0x4189c4..0x4189cc]
DYVal hook_or_fn_0x4189c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] updateCenterVideoPlayback];
}

// [0x4189cc..0x418a44] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x4189cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x418a3c;
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 posts];
    r3 = [(id)r2 count];
    if (r3 hi 3) goto label_0x418a3c;
    r4 = [(id)*(arg0 + 0x20) triggerLoadMoreIfNeeded];
    return *(arg0 + 0x20);

label_0x418a3c: ;
    return v0;
}

// [0x418a44..0x418a4c]
DYVal hook_or_fn_0x418a44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] applyThemeColors];
}

// [0x418a4c..0x418ab0] // Refs: UIView
DYVal hook_or_fn_0x418a4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v6;
    if (!*(arg0 + 0x20)) goto label_0x418aa4;
    r1 = hook_or_fn_0x45c7f0(*(arg0 + 0x20), arg1, arg2, arg3);
    if (r1) goto label_0x418aa4;
    r2 = [UIView transitionWithView:*(arg0 + 0x20) duration:0x500002 options:&local_0x8 animations:0 completion:v6];
    r3 = hook_or_fn_0x4684d8(r2, arg1, *(arg0 + 0x20), 0x500002);
    r4 = hook_or_fn_0x399c80(r3, arg1, *(arg0 + 0x20), 0x500002);
    return *(arg0 + 0x20);

label_0x418aa4: ;
    return (DYVal)DYVal();
}

// [0x418ab0..0x418ab8]
DYVal hook_or_fn_0x418ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] applyThemeColors];
}

// [0x418ab8..0x418adc]
DYVal hook_or_fn_0x418ab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) pauseAndDetachPlayer];
    return hook_or_fn_0x418768(*(arg0 + 0x20), arg1, arg2, arg3);
}

// [0x418adc..0x418b00]
DYVal hook_or_fn_0x418adc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) scrollToTopAndRefresh];
    return *(arg0 + 0x20);
}

// [0x418b00..0x418b58]
DYVal hook_or_fn_0x418b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x418b50;
    if (!(g_data_0x88beef & 1)) goto label_0x418b50;
    r1 = [(id)*(arg0 + 0x20) handleStorePostsUpdatedReplaced:arg1 appendedCount:arg2];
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
    r1 = [(id)*(arg0 + 0x20) storyTray];
    r2 = [DIInsHomeFeedStore shared];
    r3 = [(id)r2 storyAuthors];
    r4 = [(id)r1 reloadWithAuthors:r3];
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
    r3 = hook_or_fn_0x3748f8(@"reels_audio", @"blocked AWEDPlayerViewController_Merge play while Ins Home visible", arg2, arg3);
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
    r3 = hook_or_fn_0x3748f8(@"reels_audio", @"blocked AWEPlayVideoViewController play while Ins Home visible", arg2, arg3);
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
    r2 = [DIInsHomeFeedStore shared];
    r3 = [(id)r2 ingestSkylightSnapshot:arg2 fromViewComponent:arg0];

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
    r3 = [DIInsHomeFeedStore shared];
    r4 = [(id)r3 setSkylightListView:arg0];
    r5 = [DIInsHomeFeedStore shared];
    r6 = [(id)r5 harvestSkylightFromRootView:arg0];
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
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x418f84;
    r3 = [(id)arg0 isHidden];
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
    r2 = [(id)g_data_0x88fa80 isHidden];
    if ((r2 & 1)) goto label_0x419174;
    r3 = [(id)arg0 viewControllers];
    r4 = [(id)r3 count];
    if (r4 != 1) goto label_0x419174;
    r5 = [(id)g_data_0x88fa80 pauseAndDetachPlayer];
    r6 = [(id)arg0 viewControllers];
    r7 = [(id)r6 firstObject];
    r8 = [(id)r7 view];
    if (!r8) goto label_0x4191d8;
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectIsEmpty, r9, arg1, arg2, arg3);
    if (!r10) goto label_0x419094;
    r11 = [(id)arg0 view];
    r12 = [(id)r11 bounds];
    r13 = DY_SDK_CALL(CGRectIsEmpty, r12, arg1, arg2, arg3);
    if ((r13 & 1)) goto label_0x419094;
    r14 = [(id)arg0 view];
    r15 = [(id)r14 bounds];
    r16 = [(id)r8 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x419094: ;
    *0x88fa88 = /* weak */ arg0;
    *0x88fa90 = /* weak */ r8;
    r17 = [(id)g_data_0x88fa80 setAutoresizingMask:18];
    r18 = [(id)r8 bounds];
    r19 = [(id)g_data_0x88fa80 setFrame:CGRectMake(d0, d1, d2, d3)];
    r20 = [(id)r8 addSubview:g_data_0x88fa80];
    r21 = [(id)g_data_0x88fa80 layer];
    r22 = [(id)r21 setZPosition:g_data_0x88fa80];
    r23 = [(id)g_data_0x88fa80 setHidden:0];
    r24 = [(id)r7 class];
    r25 = DY_SDK_CALL(NSStringFromClass, r24, r8, 0);
    r26 = [(id)arg2 class];
    r27 = DY_SDK_CALL(NSStringFromClass, r26, r8, 0);
    r28 = [NSString stringWithFormat:@"reparented Home into %@ -> %@"];
    r29 = hook_or_fn_0x3748f8(@"nav_push", r28, @"reparented Home into %@ -> %@");
    goto label_0x4191e0;

label_0x419174: ;
    if (r25[0xeef] != 1) goto label_0x4191ec;
    r30 = hook_or_fn_0x45c7b8();
    if (!r30) goto label_0x4191ec;
    if (!r28[0xa80]) goto label_0x4191ec;
    r31 = [r28[0xa80] isHidden];
    if ((r31 & 1)) goto label_0x4191ec;
    if (*0x88fa88) goto label_0x4191e8;
    r32 = [(id)arg0 viewControllers];
    r33 = [(id)r32 count];
    if (!r33) goto label_0x4191ec;
    r34 = [r28[0xa80] pauseAndDetachPlayer];
    r35 = [r28[0xa80] setHidden:1];
    goto label_0x4191ec;

label_0x4191d8: ;
    r36 = [r28[0xa80] setHidden:1];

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
    r3 = [(id)arg0 transitionCoordinator];
    if (!r3) goto label_0x419298;
    r4 = [(id)r3 animateAlongsideTransition:0 completion:&local_0x30];
    goto label_0x4192e0;

label_0x419298: ;
    r5 = [(&local_0x30 + 0x20) viewControllers];
    r6 = [(id)r5 count];
    if (r6 hi 1) goto label_0x4192e4;
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);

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
    r3 = [(id)arg0 transitionCoordinator];
    if (!r3) goto label_0x4193b4;
    r4 = [(id)r3 animateAlongsideTransition:0 completion:&local_0x30];
    goto label_0x419404;

label_0x4193b4: ;
    r5 = [(&local_0x30 + 0x20) viewControllers];
    r6 = [(id)r5 count];
    if (r6 hi 1) goto label_0x419408;
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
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
    r3 = [(id)arg0 transitionCoordinator];
    if (!r3) goto label_0x4194d4;
    r4 = [(id)r3 animateAlongsideTransition:0 completion:&local_0x30];
    goto label_0x4194fc;

label_0x4194d4: ;
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);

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
    r1 = [(id)arg1 isCancelled];
    if (r1) goto label_0x419590;
    if (!(g_data_0x88beef & 1)) goto label_0x419590;
    if (!g_data_0x88fa80) goto label_0x419590;
    if (!*(arg0 + 0x20)) goto label_0x419590;
    r2 = [(id)*(arg0 + 0x20) viewControllers];
    r3 = [(id)r2 count];
    if (r3 hi 1) goto label_0x419590;
    r4 = hook_or_fn_0x4195f0(r2, arg1, arg2, arg3);

label_0x419590: ;
    return *(arg0 + 0x20);
}

// [0x41959c..0x4195f0]
DYVal hook_or_fn_0x41959c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88beef == 1) goto label_0x4195e4;
    r1 = [(id)*(arg0 + 0x20) viewControllers];
    r2 = [(id)r1 count];
    if (r2 hi 1) goto label_0x4195e4;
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
    r2 = [(id)g_data_0x88fa80 layer];
    r3 = [(id)r2 setZPosition:arg2];
    if (!r1) goto label_0x4196c0;
    r4 = [(id)g_data_0x88fa80 superview];
    if (r4 == r1) goto label_0x419714;
    if (!0) goto label_0x419688;
    r5 = [0 superview];
    if (r5 == r1) goto label_0x419734;

label_0x419688: ;
    r6 = [(id)r1 addSubview:g_data_0x88fa80];
    goto label_0x419740;

label_0x419694: ;
    *0x88fa88 = /* weak */ 0;
    return DY_SDK_CALL(objc_storeWeak, 0x88fa90, 0);

label_0x4196c0: ;
    if (!*0x88fa90) goto label_0x41974c;
    r7 = [*0x88fa90 superview];
    if (r7 != *0x88fa80) goto label_0x41974c;
    r8 = [(id)g_data_0x88fa80 removeFromSuperview];
    goto label_0x41974c;

label_0x419714: ;
    if (!0x88fa88) goto label_0x419740;
    r9 = [0x88fa88 superview];
    if (r9 != r1) goto label_0x419740;

label_0x419734: ;
    r10 = [(id)r1 insertSubview:g_data_0x88fa80 belowSubview:0x88fa88];
    r11 = [(id)r1 bounds];
    r12 = [(id)g_data_0x88fa80 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x41974c: ;
    *0x88fa88 = /* weak */ 0;
    *0x88fa90 = /* weak */ 0;
    if (g_data_0x88beef != 1) goto label_0x419790;
    r13 = hook_or_fn_0x45c7b8(0, 0);
    if (!r13) goto label_0x419790;
    r14 = [(id)g_data_0x88fa80 setHidden:0];
    r15 = hook_or_fn_0x468d68(r14, 0, 0);
    r16 = hook_or_fn_0x418478(r15, 0, 0);
    r17 = [(id)g_data_0x88fa80 updateCenterVideoPlayback];
    goto label_0x419798;

label_0x419790: ;
    r18 = [(id)g_data_0x88fa80 setHidden:1];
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
    r1 = hook_or_fn_0x401cb0(DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBar"), v30, arg2, arg3);
    if (!r1) goto label_0x419918;
    if (!DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBar")) goto label_0x4198a8;
    r2 = [NSMutableArray arrayWithObject:r1];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x4198a4;
    r4 = [(id)r2 firstObject];
    r5 = [(id)r2 removeObjectAtIndex:0];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBar"), 0, arg3);
    if (!(r6 & 1)) goto label_0x419844;
    r7 = [(id)r4 superview];
    if (r7) goto label_0x419928;
    r8 = [(id)r4 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x419898;

label_0x419868: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x419878;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [(id)r2 addObject:(*v8)[0]];
    if ((0 + 1) < r9) goto label_0x41986c;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x419868;
    goto label_0x419800;

label_0x4198a8: ;
    r13 = [(id)r1 rootViewController];
    r14 = [UITabBarController class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x419920;
    r16 = [(id)r1 rootViewController];
    r17 = [(id)r16 isViewLoaded];
    if (!r17) goto label_0x419918;
    r18 = [(id)r1 rootViewController];
    r19 = [(id)r18 view];
    goto label_0x419940;

label_0x419918: ;
    goto label_0x419944;

label_0x419920: ;
    goto label_0x419940;
    *0 = r4;
    r20 = [(id)r4 superview];
    if ((*stack_chk_guard) != v8) goto label_0x41995c;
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
    r1 = [(id)arg1 isCancelled];
    if (r1) goto label_0x4199c4;
    if (!(g_data_0x88beef & 1)) goto label_0x4199c4;
    if (!g_data_0x88fa80) goto label_0x4199c4;
    if (!*(arg0 + 0x20)) goto label_0x4199c4;
    r2 = [(id)*(arg0 + 0x20) viewControllers];
    r3 = [(id)r2 count];
    if (r3 hi 1) goto label_0x4199c4;
    r4 = hook_or_fn_0x4195f0(r2, arg1, arg2, arg3);

label_0x4199c4: ;
    return *(arg0 + 0x20);
}

// [0x4199d0..0x419a24]
DYVal hook_or_fn_0x4199d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88beef == 1) goto label_0x419a18;
    r1 = [(id)*(arg0 + 0x20) viewControllers];
    r2 = [(id)r1 count];
    if (r2 hi 1) goto label_0x419a18;
    r3 = hook_or_fn_0x4195f0(r1, arg1, arg2, arg3);

label_0x419a18: ;
    return *(arg0 + 0x20);
}

// [0x419a24..0x419a94]
DYVal hook_or_fn_0x419a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 isCancelled];
    if (r1) goto label_0x419a88;
    if (!(g_data_0x88beef & 1)) goto label_0x419a88;
    if (!g_data_0x88fa80) goto label_0x419a88;
    if (!*(arg0 + 0x20)) goto label_0x419a88;
    r2 = [(id)*(arg0 + 0x20) viewControllers];
    r3 = [(id)r2 count];
    if (r3 hi 1) goto label_0x419a88;
    r4 = hook_or_fn_0x4195f0(r2, arg1, arg2, arg3);

label_0x419a88: ;
    return *(arg0 + 0x20);
}

// [0x419a94..0x419ae8]
DYVal hook_or_fn_0x419a94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88beef == 1) goto label_0x419adc;
    r1 = [(id)*(arg0 + 0x20) viewControllers];
    r2 = [(id)r1 count];
    if (r2 hi 1) goto label_0x419adc;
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
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x419bc0;
    r2 = [(id)arg0 alpha];
    if (d0 ls 0.05) goto label_0x419bc0;
    r3 = hook_or_fn_0x45c7b8(r2, v30, arg2, arg3);
    if (!r3) goto label_0x419bc0;
    r4 = [(id)arg0 superview];

label_0x419b48: ;
    if (0 hi 9) goto label_0x419bbc;
    if (!r4) goto label_0x419bbc;
    r5 = [(id)r4 class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5);
    r7 = [(id)r6 containsString:@"AWEIMSkylightListView"];
    if ((r7 & 1)) goto label_0x419b94;
    r8 = [(id)r4 superview];
    goto label_0x419b48;
    r9 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, @"AWEIMSkylightListView");
    return arg0;

label_0x419b94: ;
label_0x419bbc: ;
label_0x419bc0: ;
    return (DYVal)DYVal();
}

// [0x419bcc..0x419c00] // Refs: DIInsHomeFeedStore
DYVal hook_or_fn_0x419bcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 harvestSkylightFromRootView:arg0[0x20]];
    return r1;
}

// [0x419c00..0x419c54] // Refs: NSHashTable
DYVal hook_or_fn_0x419c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x419c48;
    if (g_data_0x88bc88) goto label_0x419c44;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88bc88 = r1;
    r2 = [(id)g_data_0x88bc88 addObject:arg0];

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
    r2 = [(id)g_data_0x88fa80 isHidden];
    if (!(r2 & 1)) goto label_0x419ca4;

label_0x419c90: ;
    return 0;
    if (!arg0) goto label_0x419d3c;
    r3 = [(id)arg0 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3);
    r5 = [(id)r4 containsString:@"AwemeDetail"];
    if ((r5 & 1)) goto label_0x419d44;
    r6 = [(id)r4 containsString:@"IMDetail"];
    if ((r6 & 1)) goto label_0x419d44;
    r7 = [(id)r4 containsString:@"Story25"];
    if ((r7 & 1)) goto label_0x419d44;
    r8 = [(id)r4 containsString:@"AWEFeedTableViewController"];
    if (r8) goto label_0x419d4c;
    r9 = [(id)r4 containsString:@"AWEFeedRootViewController"];
    if ((r9 & 1)) goto label_0x419d5c;
    r10 = [(id)arg0 parentViewController];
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
    r1 = [DIInsHomeFeedStore shared];
    r2 = [NSMutableArray array];

label_0x419da8: ;
    r3 = [(id)r1 posts];
    r4 = [(id)r3 count];
    if (0 >= ((r4 < 3) ? r4 : 3)) goto label_0x419f84;
    r5 = [(id)r1 posts];
    r6 = [(id)r5 objectAtIndexedSubscript:0];
    r7 = [(id)r6 itemID];
    r8 = [(id)r6 authorName];
    r9 = [(id)r6 isAlbum];
    r10 = [NSNumber numberWithBool:r9];
    r11 = [(id)r6 coverURLs];
    r12 = [(id)r11 count];
    r13 = [NSNumber numberWithUnsignedInteger:r12];
    r14 = [(id)r6 videoPlayURLs];
    r15 = [(id)r14 count];
    r16 = [NSNumber numberWithUnsignedInteger:r15];
    r17 = [(id)r6 hasActiveStory];
    r18 = [NSNumber numberWithBool:r17];
    r19 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0xc0) count:6];
    r20 = [(id)r19 addObject:r19];
    goto label_0x419da8;

label_0x419f84: ;
    r21 = [NSNumber numberWithBool:g_data_0x88beef];
    if (!g_data_0x88fa80) goto label_0x419fdc;
    r22 = [(id)g_data_0x88fa80 isHidden];
    goto label_0x419fe0;

label_0x419fdc: ;

label_0x419fe0: ;
    r23 = [NSNumber numberWithBool:v2];
    r24 = [(id)r14 activeSource];
    if ((r24 - 1) hi 2) goto label_0x41a020;
    goto label_0x41a028;

label_0x41a020: ;

label_0x41a028: ;
    r25 = [(id)r14 activeDataController];
    if (!r25) goto label_0x41a07c;
    r26 = [(id)r14 activeDataController];
    r27 = [(id)r26 class];
    r28 = DY_SDK_CALL(NSStringFromClass, r27);
    goto label_0x41a084;

label_0x41a07c: ;

label_0x41a084: ;
    r29 = [(id)r14 posts];
    r30 = [(id)r29 count];
    r31 = [NSNumber numberWithUnsignedInteger:r30];
    r32 = [(id)r14 skylightFriends];
    r33 = [(id)r32 count];
    r34 = [NSNumber numberWithUnsignedInteger:r33];
    r35 = [(id)r14 followingFriends];
    r36 = [(id)r35 count];
    r37 = [NSNumber numberWithUnsignedInteger:r36];
    if (!g_data_0x88fa80) goto label_0x41a168;
    r38 = [(id)g_data_0x88fa80 muted];
    goto label_0x41a16c;

label_0x41a168: ;

label_0x41a16c: ;
    r39 = [NSNumber numberWithBool:v2];
    r40 = [(id)g_data_0x88fa80 activeHeroOverlay];
    r41 = [NSNumber numberWithBool:(r40 != 0)];
    r42 = [NSDictionary dictionaryWithObjects:&local_0x90 forKeys:&local_0x40 count:10];
    if (!r25) goto label_0x41a21c;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x41a244;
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
    r1 = [(id)g_data_0x88bc88 allObjects];
    r2 = [(id)r1 copy];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x41a31c;

label_0x41a290: ;
    if ((*v8) == g_data_0x88b000) goto label_0x41a2a4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] isViewLoaded];
    if (!r5) goto label_0x41a308;
    r6 = [(*v8)[0] view];
    r7 = [(id)r6 window];
    if (((r7 == 0) & 1)) goto label_0x41a308;
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, (*v8)[0], @selector(play));
    if (!(r8 & 1)) goto label_0x41a308;
    r9 = [(*v8)[0] play];
    goto label_0x41a31c;
    if (@selector(play) != 1) goto label_0x41a334;
    r10 = DY_SDK_CALL(objc_begin_catch, r9, @selector(play));
    r11 = DY_SDK_CALL(objc_end_catch, r10, @selector(play));
    if ((0 + 1) < r3) goto label_0x41a298;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x41a290;
    if ((*stack_chk_guard) != (*v8)) goto label_0x41a330;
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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x41a360;
    return __global_block_invoke_0x41a374(r2, arg1, arg2, arg3);

label_0x41a358: ;
    return v0;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x41a374);

label_0x41a360: ;
    return (DYVal)DYVal();
}

// [0x41a374..0x41a3c0] // GlobalBlock struct @ 0x74b578 | Refs: DIInsHomeFeedStore
DYVal __global_block_invoke_0x41a374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 startIndependentFetchIfNeeded];
    r3 = [DIInsHomeFeedStore shared];
    r4 = [(id)r3 syncFriendsFromSkylightAndFollowing];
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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x41a434;
    return (&local_0x8[0x10])(&local_0x8, arg1, arg2, arg3);
    goto label_0x41a438;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r2 = [(id)r1 bounds];
    r3 = [[DIInsHomeFeedContainerView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    g_data_0x88fa80 = r3;
    r4 = [(id)g_data_0x88fa80 setAutoresizingMask:18];

label_0x41a4bc: ;
    r5 = [(id)v0 layer];
    r6 = [(id)r5 setZPosition:v2];
    *0x88fa88 = /* weak */ 0;
    *0x88fa90 = /* weak */ 0;
    r7 = [(id)g_data_0x88fa80 superview];
    if (r7 == r1) goto label_0x41a5fc;
    if (!0) goto label_0x41a528;
    r8 = [0 superview];
    if (r8 == r1) goto label_0x41a61c;

label_0x41a528: ;
    r9 = [(id)r1 addSubview:g_data_0x88fa80];
    goto label_0x41a628;

label_0x41a534: ;
    if (!g_data_0x88fa80) goto label_0x41a5f4;
    r10 = [(id)g_data_0x88fa80 pauseAndDetachPlayer];
    r11 = [(id)r10 layer];
    r12 = [(id)r11 setZPosition:v2];
    if (!*0x88fa80) goto label_0x41a71c;
    r13 = [*0x88fa80 superview];
    if (r13 != *0x88fa80) goto label_0x41a71c;
    r14 = hook_or_fn_0x4197a8(&local_0x8);
    if (!r14) goto label_0x41a6f0;
    if (!0) goto label_0x41a5e8;
    r15 = [0 superview];
    if (r15 == r14) goto label_0x41a6fc;

label_0x41a5e8: ;
    r16 = [(id)r14 addSubview:g_data_0x88fa80];
    goto label_0x41a708;

label_0x41a5f4: ;
    return v0;

label_0x41a5fc: ;
    if (!0) goto label_0x41a628;
    r17 = [0 superview];
    if (r17 != r14) goto label_0x41a628;

label_0x41a61c: ;
    r18 = [(id)r14 insertSubview:g_data_0x88fa80 belowSubview:0];
    r19 = [(id)r14 bounds];
    r20 = [(id)g_data_0x88fa80 setFrame:CGRectMake(d0, d1, d2, d3)];
    r21 = [(id)g_data_0x88fa80 setHidden:0];
    r22 = hook_or_fn_0x418478(r21, 0, 0);
    r23 = [DIInsHomeFeedStore shared];
    r24 = [(id)r23 startIndependentFetchIfNeeded];
    r25 = [DIInsHomeFeedStore shared];
    r26 = [(id)r25 syncFriendsFromSkylightAndFollowing];
    r27 = [(id)g_data_0x88fa80 storyTray];
    r28 = [DIInsHomeFeedStore shared];
    r29 = [(id)r28 storyAuthors];
    r30 = [(id)r27 reloadWithAuthors:r29];
    r31 = [(id)g_data_0x88fa80 reloadAllData];
    r32 = DY_SDK_CALL(dispatch_time, 0, 0x23c34600, r29, 0);
    r33 = DY_SDK_CALL(dispatch_after, r32, dispatch_main_q, __global_block_0x41a74c, 0);
    return 0;

label_0x41a6f0: ;
    r34 = [r29[0xa80] removeFromSuperview];
    goto label_0x41a714;

label_0x41a6fc: ;
    r35 = [(id)r14 insertSubview:r29[0xa80] belowSubview:0];
    r36 = [(id)r14 bounds];
    r37 = [r29[0xa80] setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x41a71c: ;
    *(r28 + 8) = /* weak */ 0;
    *(r28 + 16) = /* weak */ 0;
    return [(*r28) setHidden:1];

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
    r2 = [DIInsHomeFeedStore shared];
    r3 = [(id)r2 syncFriendsFromSkylightAndFollowing];
    r4 = [(id)g_data_0x88fa80 storyTray];
    r5 = [DIInsHomeFeedStore shared];
    r6 = [(id)r5 storyAuthors];
    r7 = [(id)r4 reloadWithAuthors:r6];
    return r4;

label_0x41a7e0: ;
    return v0;
}

// [0x41a7e4..0x41a81c]
DYVal hook_or_fn_0x41a7e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!g_data_0x88fa80) goto label_0x41a804;
    r1 = [(id)g_data_0x88fa80 isHidden];
    if (!(r1 & 1)) goto label_0x41a80c;

label_0x41a804: ;
    return v0;

label_0x41a80c: ;
    return [(id)g_data_0x88fa80 scrollToTopAndRefresh];
}

// [0x41a81c..0x41a834]
DYVal hook_or_fn_0x41a81c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x41a834, arg2, arg3);
}

// [0x41a834..0x41a8bc] // GlobalBlock struct @ 0x74b5b8
DYVal __global_block_invoke_0x41a834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = hook_or_fn_0x45c7b8(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x41a8a4;
    if (!g_data_0x88fa80) goto label_0x41a8b4;
    r2 = [(id)g_data_0x88fa80 applyThemeColors];
    if (g_data_0x88beef != 1) goto label_0x41a868;
    r3 = [(id)g_data_0x88fa80 reloadAllData];

label_0x41a868: ;
    r4 = [(id)g_data_0x88fa80 activeHeroOverlay];
    if (!r4) goto label_0x41a8b4;
    r5 = [(id)g_data_0x88fa80 activeHeroOverlay];
    r6 = [(id)r5 refreshStyleForVisibleCells];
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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x41ab70;
    r2 = [(id)g_data_0x8910e0 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x41a944;

label_0x41a914: ;
    if ((*v8) == g_data_0x891000) goto label_0x41a924;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4cd18c((*v8)[0]);
    if ((0 + 1) < r3) goto label_0x41a918;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r6) goto label_0x41a914;
    r7 = [(id)g_data_0x8910e8 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r8) goto label_0x41a9dc;

label_0x41a97c: ;
    if ((*v8) == g_data_0x891000) goto label_0x41a98c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bf55);
    if (!r10) goto label_0x41a9b0;
    r11 = [(id)r10 boolValue];
    goto label_0x41a9b4;
    r12 = [(*v8)[0] isHidden];
    r13 = [(*v8)[0] setHidden:r12];
    r14 = hook_or_fn_0x4cd078((*v8)[0], 0x88bf55, r12);
    if ((0 + 1) < r8) goto label_0x41a980;
    r15 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r15) goto label_0x41a97c;
    r16 = hook_or_fn_0x44be00(r7, 0x88bf55, &local_0x10, &local_0x90);
    r17 = [(id)g_data_0x8904b0 allObjects];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r18) goto label_0x41ab4c;

label_0x41aa1c: ;
    if (@selector(handleSegmentViewLayout:) == g_data_0x890000) goto label_0x41aa48;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x41aa48: ;
    if (r16 != 2) goto label_0x41aa6c;
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], @selector(hideSendMessageView));
    if (!(r20 & 1)) goto label_0x41ab34;
    r21 = [v8[0] hideSendMessageView];
    goto label_0x41ab34;

label_0x41aa6c: ;
    r22 = hook_or_fn_0x44bee4();
    if (!r22) goto label_0x41aaa0;
    r23 = [(id)r22 isHidden];
    if ((r23 & 1)) goto label_0x41aaa0;
    r24 = [(id)r22 superview];
    if (r24) goto label_0x41ab28;

label_0x41aaa0: ;
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], @selector(userAvatarContext));
    if (!(r25 & 1)) goto label_0x41ab0c;
    r26 = [v8[0] userAvatarContext];
    r27 = [(id)r26 model];
    if (!r27) goto label_0x41ab14;
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], @selector(shouldShowSendMessageView:));
    if (!(r28 & 1)) goto label_0x41ab14;
    r29 = [v8[0] shouldShowSendMessageView:r27];
    if (!r29) goto label_0x41ab18;
    r30 = [v8[0] showSendMessageViewWithAnimation:0];
    goto label_0x41ab18;

label_0x41ab0c: ;
    goto label_0x41ab24;

label_0x41ab14: ;

label_0x41ab18: ;

label_0x41ab28: ;
    r31 = hook_or_fn_0x44be9c(v8[0]);
    if ((0 + 1) < r18) goto label_0x41aa3c;
    r32 = [(id)r17 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r32) goto label_0x41aa1c;
    if ((*stack_chk_guard) != v8) goto label_0x41ab90;
    return hook_or_fn_0x4fba0c(v30, &local_0x90, (v29 - 0xe0));
    if ((*stack_chk_guard) != v8) goto label_0x41ab90;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x41ab94, &local_0x90, (v29 - 0xe0));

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
    r1 = [UIColor whiteColor];

label_0x41abe4: ;
    r2 = hook_or_fn_0x41aee8(r1);
    r3 = [NSString stringWithFormat:@"tab|%@|%d|%@|%.1f"];
    r4 = hook_or_fn_0x41afb8(r2, @"tab|%@|%d|%@|%.1f");
    r5 = [(id)r4 objectForKey:r3];
    if (!r5) goto label_0x41ac68;
    goto label_0x41ae10;

label_0x41ac68: ;
    r6 = [(id)arg0 isEqualToString:@"homepage_home"];
    if (!r6) goto label_0x41ad18;
    if (!arg1) goto label_0x41ad40;
    r7 = [UIGraphicsImageRendererFormat preferredFormat];
    r8 = [(id)r7 setOpaque:0];
    r9 = [[UIGraphicsImageRenderer alloc] initWithSize:r7 format:v3];

label_0x41acc0: ;
    r10 = [(id)r9 imageWithActions:&local_0x20];
    r11 = [(id)r10 imageWithRenderingMode:1];
    goto label_0x41ad7c;

label_0x41ad18: ;
    r12 = [(id)arg0 isEqualToString:@"homepage_familiar"];
    if (!r12) goto label_0x41ad8c;
    tmp13 = ((arg1 != 0) ? /* Embedded Asset: Resources/asset_png_14_0x60c9c8.png */ &kAsset_0x60c9c8 : /* Embedded Asset: Resources/asset_png_13_0x60c6eb.png */ &kAsset_0x60c6eb);
    goto label_0x41adbc;

label_0x41ad40: ;

label_0x41ad4c: ;
    r14 = hook_or_fn_0x41b148();
    r15 = hook_or_fn_0x41b1a4(r14, r1, 0);
    if ((arg1 & 1)) goto label_0x41adf0;
    goto label_0x41adf0;

label_0x41ad8c: ;
    r16 = [(id)arg0 isEqualToString:@"homepage_notification"];
    if (!r16) goto label_0x41ae30;
    tmp17 = ((arg1 != 0) ? /* Embedded Asset: Resources/asset_png_16_0x60cea2.png */ &kAsset_0x60cea2 : /* Embedded Asset: Resources/asset_png_15_0x60cbb8.png */ &kAsset_0x60cbb8);

label_0x41adbc: ;

label_0x41adc0: ;
    r18 = hook_or_fn_0x41b148();

label_0x41add4: ;
    r19 = hook_or_fn_0x41b1a4(r1, 0);
    if (!r19) goto label_0x41ae10;
    r20 = hook_or_fn_0x41afb8(r18, r1, 0);
    r21 = [(id)r20 setObject:r19 forKey:r3];
    return r19;

label_0x41ae30: ;
    r22 = [(id)arg0 isEqualToString:@"homepage_mall"];
    if (!r22) goto label_0x41ae50;

label_0x41ae40: ;
    goto label_0x41adc0;

label_0x41ae50: ;
    r23 = [(id)arg0 isEqualToString:@"homepage_profile"];
    if (!r23) goto label_0x41aeac;
    if (!r20) goto label_0x41aed8;
    r24 = [UIGraphicsImageRendererFormat preferredFormat];
    r25 = [(id)r24 setOpaque:0];
    r26 = [[UIGraphicsImageRenderer alloc] initWithSize:r24 format:v3];
    goto label_0x41acc0;

label_0x41aeac: ;
    r27 = [(id)arg0 isEqualToString:@"homepage_publish"];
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
    r1 = [(id)arg0 getRed:(v29 - 0x18) green:(v29 - 0x20) blue:(v29 - 0x28) alpha:&local_0x30];
    if (!r1) goto label_0x41af30;
    goto label_0x41af58;

label_0x41af30: ;
    r2 = [(id)arg0 getWhite:&local_0x28 alpha:&local_0x30];
    r3 = [NSString stringWithFormat:@"%02x%02x%02x%02x"];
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88fc10, __global_block_0x41b480);
    goto label_0x41afd4;
    return (DYVal)DYVal();
}

// [0x41b004..0x41b148] // Refs: UIBezierPath
DYVal hook_or_fn_0x41b004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30, v4, v5, v6;
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGContextScaleCTM, r1, arg1, v30, arg3);
    r3 = [UIBezierPath bezierPath];
    r4 = [(id)r3 moveToPoint:v30];
    r5 = [(id)r3 addLineToPoint:v30];
    r6 = [(id)r3 addQuadCurveToPoint:v30 controlPoint:arg3];
    r7 = [(id)r3 addLineToPoint:v30];
    r8 = [(id)r3 addQuadCurveToPoint:v30 controlPoint:arg3];
    r9 = [(id)r3 addLineToPoint:v30];
    r10 = [(id)r3 addLineToPoint:v30];
    r11 = [(id)r3 addArcWithCenter:0 radius:arg3 startAngle:v4 endAngle:v5 clockwise:v6];
    r12 = [(id)r3 addLineToPoint:0];
    r13 = [(id)r3 addLineToPoint:0];
    r14 = [(id)r3 addQuadCurveToPoint:0 controlPoint:arg3];
    r15 = [(id)r3 addLineToPoint:0];
    r16 = [(id)r3 addQuadCurveToPoint:0 controlPoint:arg3];
    r17 = [(id)r3 closePath];
    r18 = [arg0[0x20] setFill];
    r19 = [(id)r3 fill];
    return r3;
}

// [0x41b148..0x41b1a4] // Refs: NSData, UIImage
DYVal hook_or_fn_0x41b148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSData dataWithBytesNoCopy:arg0 length:arg1 freeWhenDone:0];
    r2 = [UIImage imageWithData:r1 scale:arg1];
    return r2;
}

// [0x41b1a4..0x41b298] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41b1a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v30;
    double d10 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x41b274;
    if (d10 ls 0.0) goto label_0x41b274;
    if (d9 ls 0.0) goto label_0x41b274;
    r1 = [UIGraphicsImageRendererFormat preferredFormat];
    r2 = [(id)r1 setOpaque:0];
    r3 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:v30];
    r4 = [(id)r3 imageWithActions:&local_0x0];
    r5 = [(id)r4 imageWithRenderingMode:1];
    return r5;

label_0x41b274: ;
    return (DYVal)DYVal();
}

// [0x41b298..0x41b390] // Refs: UIBezierPath
DYVal hook_or_fn_0x41b298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v4, v5, v6;
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGContextScaleCTM, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setFill];
    r4 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r5 = [(id)r4 addClip];
    r6 = [(id)r4 fill];
    r7 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r8 = [UIBezierPath bezierPathWithArcCenter:1 radius:arg3 startAngle:v4 endAngle:v5 clockwise:v6];
    r9 = [(id)r8 closePath];
    r10 = DY_SDK_CALL(CGContextSetBlendMode, r1, 16, 1, arg3);
    r11 = [(id)r7 fill];
    r12 = [(id)r8 fill];
    return r4;
}

// [0x41b390..0x41b480] // Refs: UIColor
DYVal hook_or_fn_0x41b390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = DY_SDK_CALL(CGRectInset, arg1, arg1, v30, arg3);
    if (arg0[0x48] != 1) goto label_0x41b408;
    r2 = [(id)arg1 CGContext];
    r3 = [UIColor colorWithWhite:v30 alpha:arg3];
    r4 = [(id)r3 CGColor];
    r5 = DY_SDK_CALL(CGContextSetShadowWithColor, r2, r4, v30, arg3);

label_0x41b408: ;
    r6 = [arg0[0x20] imageWithRenderingMode:2];
    if (arg0[0x28]) goto label_0x41b440;
    r7 = [UIColor whiteColor];
    r8 = [(id)r6 imageWithTintColor:r7 renderingMode:1];
    if (arg0[0x28]) goto label_0x41b460;
    r9 = [(id)r8 drawInRect:r7];
    return arg1;

label_0x41b440: ;
label_0x41b460: ;
    return (DYVal)DYVal();
}

// [0x41b480..0x41b4ac] // GlobalBlock struct @ 0x74c008 | Refs: NSCache
DYVal __global_block_invoke_0x41b480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSCache new];
    g_data_0x88fc08 = r1;
    return g_data_0x88fc08;
}

// [0x41b4ac..0x41b500]
DYVal hook_or_fn_0x41b4ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DY_SDK_CALL(arc4random_uniform, 9, arg1, arg2, arg3);
    if (cond != 0) goto label_0x41b4f0;
    r2 = DY_SDK_CALL(arc4random_uniform, 8, arg1, arg2, arg3);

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
    r2 = [NSString stringWithFormat:@"feed_like_grad|%ld|%.1fx%.1f"];
    r3 = hook_or_fn_0x41afb8(r2, v30, @"feed_like_grad|%ld|%.1fx%.1f", arg3);
    r4 = [(id)r3 objectForKey:r2];
    if (!r4) goto label_0x41b590;
    goto label_0x41b77c;

label_0x41b590: ;
    r5 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_35_0x610710.png */ &kAsset_0x610710, 1005);
    if (!r5) goto label_0x41b774;
    r6 = DY_SDK_CALL(CGRectInset, r5, 1005);
    r7 = [UIGraphicsImageRendererFormat preferredFormat];
    r8 = [(id)r7 setOpaque:0];
    r9 = [[UIGraphicsImageRenderer alloc] initWithSize:r7 format:v3];
    r10 = [(id)r9 imageWithActions:&local_0x78];
    r11 = [[UIGraphicsImageRenderer alloc] initWithSize:r7 format:v3];
    r12 = [(id)r11 imageWithActions:&local_0x30];
    r13 = [(id)r12 imageWithRenderingMode:1];
    if (!r13) goto label_0x41b760;
    r14 = hook_or_fn_0x41afb8(r12, 1005, 1);
    r15 = [(id)r14 setObject:r13 forKey:r2];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x414970;
    r2 = hook_or_fn_0x45e618(r1, @selector(initWithFrame:), frame);
    r1->_muted = @selector(handleSegmentViewLayout:);
    r3 = [(id)r1 setClipsToBounds:1];
    r4 = [(id)r1 bounds];
    r5 = [[UITableView alloc] initWithFrame:0 style:v3];
    r1->_tableView = r5;
    r6 = [r1->_tableView setSeparatorStyle:0];
    r7 = [r1->_tableView setShowsVerticalScrollIndicator:0];
    r8 = [r1->_tableView setDelaysContentTouches:0];
    r9 = [r1->_tableView setDataSource:r1];
    r10 = [r1->_tableView setDelegate:r1];
    r11 = [r1->_tableView setEstimatedRowHeight:r1];
    r12 = [r1->_tableView setEstimatedSectionHeaderHeight:r1];
    r13 = [r1->_tableView setEstimatedSectionFooterHeight:r1];
    r14 = [r1->_tableView setContentInsetAdjustmentBehavior:2];
    r15 = [DIInsHomePostCell class];
    r16 = [r1->_tableView registerClass:r15 forCellReuseIdentifier:@"post"];
    r17 = [(id)r1 addSubview:r1->_tableView];
    r18 = [UIRefreshControl new];
    r1->_refreshCtrl = r18;
    r19 = [r1->_refreshCtrl addTarget:r1 action:@selector(handlePullRefresh) forControlEvents:0x1000];
    r20 = [r1->_tableView setRefreshControl:r1->_refreshCtrl];
    r21 = DY_SDK_CALL(CGRectGetWidth, [DIInsHomeStoryTrayView alloc], @selector(initWithFrame:), r1->_refreshCtrl, @selector(handlePullRefresh));
    r22 = [[DIInsHomeStoryTrayView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 125)];
    r1->_storyTray = r22;
    r23 = [r1->_tableView setTableHeaderView:r1->_storyTray];
    r24 = DY_SDK_CALL(CGRectGetWidth, [DIInsBouncingDotsFooterView alloc], @selector(initWithFrame:), r1->_storyTray, @selector(handlePullRefresh));
    r25 = [[DIInsBouncingDotsFooterView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 56)];
    r1->_footerDots = r25;
    r26 = [r1->_tableView setTableFooterView:r1->_footerDots];
    r27 = [[DIInsHomeSkeletonView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 56)];
    r1->_skeletonView = r27;
    r28 = [DIInsHomeFeedStore shared];
    r29 = [(id)r28 posts];
    r30 = [(id)r29 count];
    r31 = [r1->_skeletonView setHidden:(r30 != 0)];
    r32 = [r1->_tableView addSubview:r1->_skeletonView];
    r33 = [[DIInsIGVariableBlurView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 56)];
    r1->_navBlurView = r33;
    r34 = [(id)r1 addSubview:r1->_navBlurView];
    r35 = [[DIInsHomeHeaderView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 56)];
    r1->_headerView = r35;
    *(v29 - 0x88) = /* weak */ r1;
    r36 = [r1->_headerView setOnPlusTap:__global_block_0x418be4];
    r37 = [r1->_headerView setOnHeartTap:&local_0x80];
    r38 = [r1->_headerView setOnLogoTap:&local_0x58];
    r39 = [(id)r1 addSubview:r1->_headerView];
    r40 = [AVPlayer new];
    r1->_player = r40;
    r41 = hook_or_fn_0x45e618(r1->_player, (v29 - 0x88), r1->_headerView, @selector(handlePullRefresh));
    r42 = [r1->_player setMuted:r1->_headerView];
    r43 = [r1->_player setActionAtItemEnd:2];
    r44 = [r1->_player setAutomaticallyWaitsToMinimizeStalling:1];
    r45 = [AVPlayerLayer playerLayerWithPlayer:r1->_player];
    r1->_playerLayer = r45;
    r46 = [r1->_playerLayer setVideoGravity:(*AVLayerVideoGravityResizeAspectFill)];
    r47 = [DIHomePlayerItemObserver new];
    r1->_itemObserver = r47;
    r48 = NSNotificationCenter.defaultCenter;
    r49 = [(id)r48 addObserver:r1 selector:@selector(handleVideoLoop:) name:(*AVPlayerItemDidPlayToEndTimeNotification) object:0];
    r50 = NSNotificationCenter.defaultCenter;
    r51 = [(id)r50 addObserver:r1 selector:@selector(handleAppResignActive) name:(*UIApplicationWillResignActiveNotification) object:0];
    r52 = NSNotificationCenter.defaultCenter;
    r53 = [(id)r52 addObserver:r1 selector:@selector(handleRepostChanged:) name:@"DIInsRepostStateChangedNotification" object:0];
    r54 = [DIInsHomeFeedStore shared];
    r55 = [(id)r54 setOnPostsUpdated:&local_0x30];
    r56 = [DIInsHomeFeedStore shared];
    r57 = [(id)r56 setOnStoriesUpdated:&local_0x8];
    r58 = [(id)r1 applyThemeColors];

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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self pauseAndDetachPlayer];
    r4 = [super dealloc];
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
    r2 = [self overrideUserInterfaceStyle];
    if (r2 == ((r1 != 1) ? ((r1 == 2) ? r1 : 0) : (0 + 1))) goto label_0x414a48;
    r3 = [self setOverrideUserInterfaceStyle:((r1 != 1) ? ((r1 == 2) ? r1 : 0) : (0 + 1))];
    r4 = hook_or_fn_0x3f5004(self, v30, ((r1 != 1) ? ((r1 == 2) ? r1 : 0) : (0 + 1)));
    r5 = hook_or_fn_0x3f5c30(r4, v30, ((r1 != 1) ? ((r1 == 2) ? r1 : 0) : (0 + 1)));
    r6 = [self setBackgroundColor:r5];
    r7 = [self tableView];
    r8 = [(id)r7 setBackgroundColor:r5];
    r9 = hook_or_fn_0x3f50a0(r4, v30, r5);
    r10 = [self refreshCtrl];
    r11 = [(id)r10 setTintColor:r9];
    r12 = [self footerDots];
    r13 = [(id)r12 refreshTheme];
    r14 = [self skeletonView];
    r15 = [(id)r14 refreshTheme];
    r16 = [self navBlurView];
    r17 = [(id)r16 refreshTheme];
    r18 = [self headerView];
    r19 = [(id)r18 refreshAppearanceAndLogo];
    r20 = [self storyTray];
    r21 = [DIInsHomeFeedStore shared];
    r22 = [(id)r21 storyAuthors];
    r23 = [(id)r20 reloadWithAuthors:r22];
    r24 = [self tableView];
    r25 = [(id)r24 visibleCells];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r26) goto label_0x414c08;

label_0x414b88: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x414b98;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);
    r28 = [DIInsHomePostCell class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r28);
    if (!(r29 & 1)) goto label_0x414bf4;
    r30 = [(*v8)[0] item];
    if (!r30) goto label_0x414bf0;
    r31 = [(*v8)[0] item];
    r32 = [self muted];
    r33 = [(*v8)[0] configureWithItem:r31 muted:r32];
    if ((0 + 1) < r26) goto label_0x414b8c;
    r34 = [(id)r25 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r34) goto label_0x414b88;
    if ((*stack_chk_guard) != (*v8)) goto label_0x414c20;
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
    r1 = [super didMoveToWindow];
    r2 = hook_or_fn_0x038560(r1, 17, 0, 0);
    if (!r2) goto label_0x414d38;
    r3 = [self window];
    r4 = [(id)r3 windowScene];
    if (!r4) goto label_0x414d34;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, "DIHomeSceneThemeObs", 0, 0);
    if (!(r5 == 0)) goto label_0x414d34;
    *&local_0x28 = /* weak */ self;
    r6 = [UITraitUserInterfaceStyle class];
    r7 = [NSArray arrayWithObjects:(v29 - 0x30) count:1];
    r8 = [(id)r4 registerForTraitChanges:r7 withHandler:&local_0x0];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, r4, "DIHomeSceneThemeObs", r8, 1);

label_0x414d38: ;
    if ((*stack_chk_guard) != v8) goto label_0x414d4c;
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
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    if (!traitCollectionDidChange) goto label_0x414dd4;
    r2 = [self traitCollection];
    r3 = [(id)r2 hasDifferentColorAppearanceComparedToTraitCollection:traitCollectionDidChange];
    if (!r3) goto label_0x414e08;
    r4 = [UIView transitionWithView:self duration:0x500002 options:&local_0x8 animations:0 completion:v6];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    if (d8 > 80) goto label_0x4150dc;
    r6 = [self safeAreaInsets];
    r7 = [self window];
    r8 = [(id)r7 safeAreaInsets];
    r9 = [self bounds];
    r10 = [self tableView];
    r11 = [(id)r10 setFrame:CGRectMake(109, (120 + 50), 20, d3)];
    r12 = [self tableView];
    r13 = [(id)r12 contentInset];
    if ((120 + 50) != 0.0) goto label_0x414f00;
    if (d3 != 0.0) goto label_0x414f00;
    if (d11 != 96) goto label_0x414f04;
    goto label_0x414fcc;

label_0x414f04: ;
    r14 = [self tableView];
    r15 = [(id)r14 contentOffset];
    r16 = [self tableView];
    r17 = [(id)r16 contentInset];
    r18 = [self tableView];
    r19 = [(id)r18 setContentInset:v2];
    r20 = [self tableView];
    r21 = [(id)r20 setScrollIndicatorInsets:v2];
    if (d12 hi (4 - d0)) goto label_0x414fcc;
    r22 = [self tableView];
    r23 = [(id)r22 setContentOffset:v2];

label_0x414fcc: ;
    r24 = [self storyTray];
    r25 = [(id)r24 frame];
    r26 = DY_SDK_CALL(CGRectGetWidth, r25);
    if (d11 <= 0.5) goto label_0x415050;
    r27 = [self storyTray];
    r28 = [(id)r27 setFrame:CGRectMake(0.0, 0.0, d2, 125)];
    r29 = [self storyTray];
    r30 = [self tableView];
    r31 = [(id)r30 setTableHeaderView:r29];

label_0x415050: ;
    r32 = [self skeletonView];
    r33 = [(id)r32 setFrame:CGRectMake(0.0, 125, d2, d3)];
    r34 = [self headerShiftY];
    r35 = [self navBlurView];
    r36 = [(id)r35 setFrame:CGRectMake(0.0, 125, 50, d3)];
    r37 = [self headerShiftY];
    r38 = [self headerView];
    r39 = [(id)r38 setFrame:CGRectMake(0.0, 125, 50, d3)];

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
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 posts];
    r3 = [(id)r2 count];
    r4 = [self skeletonView];
    if (!r3) goto label_0x415290;
    r5 = [(id)r4 isHidden];
    if ((r5 & 1)) goto label_0x4151b4;
    r6 = [UIView animateWithDuration:(v29 - 0x80) animations:&local_0x88 completion:v4];

label_0x4151b4: ;
    r7 = [self tableView];
    r8 = [(id)r7 numberOfRowsInSection:0];
    if (!appendedCount) goto label_0x4152f8;
    if (handleStorePostsUpdatedReplaced) goto label_0x4152f8;
    if (r8 != 1) goto label_0x4152f8;
    r9 = [DIInsHomeFeedStore shared];
    r10 = [(id)r9 posts];
    r11 = [NSMutableArray arrayWithCapacity:appendedCount];

label_0x415228: ;
    if (r8 >= r3) goto label_0x415318;
    r12 = [(id)r10 objectAtIndexedSubscript:r8];
    r13 = [(id)r12 setNeedsEntranceAnim:1];
    r14 = [(id)r10 objectAtIndexedSubscript:r8];
    r15 = [(id)r14 setEntranceStaggerIdx:0];
    r16 = [NSIndexPath indexPathForRow:r8 inSection:0];
    r17 = [(id)r11 addObject:r16];
    goto label_0x415228;
    r18 = [(id)r16 setHidden:0];
    r19 = [self skeletonView];
    r20 = [(id)r19 setAlpha:1];
    r21 = [self skeletonView];
    r22 = [(id)r21 startPulse];
    r23 = [self tableView];
    r24 = [(id)r23 reloadData];
    return;

label_0x4152f8: ;
    r25 = [(id)r23 tableView];
    r26 = [(id)r25 isDragging];
    if (!r26) goto label_0x415360;
    goto label_0x415380;

label_0x415318: ;
    r27 = [UIView performWithoutAnimation:&local_0x58];
    goto label_0x4153d0;

label_0x415360: ;
    r28 = [(id)r23 tableView];
    r29 = [(id)r28 isDecelerating];
    if (!r29) goto label_0x41538c;
    r30 = [(id)r23 setPendingReloadAfterScroll:1];
    goto label_0x4153d0;

label_0x41538c: ;
    if (!r10) goto label_0x415394;
    r31 = [(id)r23 pauseAndDetachPlayer];

label_0x415394: ;
    r32 = [(id)r23 tableView];
    r33 = [(id)r32 reloadData];
    r34 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30);

label_0x4153d0: ;
    if (r21 hi 3) goto label_0x415428;
    r35 = [DIInsHomeFeedStore shared];
    r36 = [(id)r35 isLoadingMore];
    if ((r36 & 1)) goto label_0x415428;
    *&local_0x28 = /* weak */ r23;
    r37 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380);
    r38 = DY_SDK_CALL(dispatch_after, r37, dispatch_main_q, &local_0x0);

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
    r1 = [self tableView];
    r2 = [(id)r1 visibleCells];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4154b8;

label_0x415478: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x415488;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [DIInsHomePostCell class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x4154a4;
    r7 = [(*v8)[0] syncRepostStateAndBubble];
    if ((0 + 1) < r3) goto label_0x41547c;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x415478;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4154cc;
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
    r1 = [self player];
    r2 = [handleVideoLoop object];
    if (!r1) goto label_0x415580;
    if (!(g_data_0x88beef & 1)) goto label_0x415580;
    r3 = [self activeHeroOverlay];
    if (r3) goto label_0x41557c;
    r4 = [self holdingPause];
    if ((r4 & 1)) goto label_0x415580;
    r5 = hook_or_fn_0x4128f8(r4, handleVideoLoop);
    r6 = DY_SDK_CALL(dispatch_async, r5, &local_0x0, handleVideoLoop);

label_0x41557c: ;
    return;

label_0x415580: ;
    return;
}

// [0x415590..0x415594]
- (void)handleAppResignActive {
    [self pauseAndDetachPlayer];
    return;
}

// [0x415594..0x415660]
- (void)pauseAndDetachPlayer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = [self playRequestToken];
    r2 = [self setPlayRequestToken:(r1 + 1)];
    r3 = [self itemObserver];
    r4 = [(id)r3 detach];
    r5 = [self player];
    r6 = [self playerLayer];
    r7 = [self setPlayingItemID:0];
    r8 = [self setPlayingURLIdx:0];
    r9 = [(id)r6 removeFromSuperlayer];
    if (!r5) goto label_0x415650;
    r10 = hook_or_fn_0x4128f8(r9, 0);
    r11 = DY_SDK_CALL(dispatch_async, r10, &local_0x8, 0);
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
    r1 = [self applyThemeColors];
    r2 = [DIInsHomeFeedStore shared];
    r3 = [(id)r2 posts];
    r4 = [self tableView];
    r5 = [(id)r4 reloadData];
    r6 = [(id)r3 count];
    r7 = [self skeletonView];
    if (!r6) goto label_0x4156e0;
    r8 = [(id)r7 setHidden:1];
    goto label_0x415718;
    r9 = [(id)r8 setHidden:0];
    r10 = [self skeletonView];
    r11 = [(id)r10 setAlpha:1];
    r12 = [self skeletonView];
    r13 = [(id)r12 startPulse];
    r14 = [DIInsHomeFeedStore shared];
    r15 = [(id)r14 isLoadingMore];
    r16 = [self footerDots];
    if (!r15) goto label_0x415758;
    r17 = [(id)r16 startAnimating];
    goto label_0x41575c;

label_0x415758: ;
    r18 = [(id)v0 stopAnimating];
    r19 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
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
    r1 = [self pauseAndDetachPlayer];
    *(v29 - 0x18) = /* weak */ self;
    r2 = [DIInsHomeFeedStore shared];
    r3 = [(id)r2 triggerRefreshWithCompletion:&local_0x0];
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
    r1 = [self setHeaderShiftY:v2];
    r2 = [self setDownwardPullAccum:v2];
    r3 = [self setNeedsLayout];
    r4 = [self tableView];
    r5 = [self tableView];
    r6 = [(id)r5 contentInset];
    r7 = [(id)r4 setContentOffset:1 animated:v3];
    [self handlePullRefresh];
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
    r2 = [DIInsHomeFeedStore shared];
    r3 = [(id)r2 activeSource];
    if ((r3 - 1) hi 2) goto label_0x4158d4;
    goto label_0x4158dc;

label_0x4158d4: ;

label_0x4158dc: ;
    r4 = [(id)v0 stringWithFormat:@"切换首页视频源（%@）"];
    r5 = [NSMutableArray array];
    *(v29 - 0x68) = /* weak */ self;
    r6 = [@[@(9007199261271543), 0x802530, @(9007199261271543), 0x802560] count];
    if (0 >= r6) goto label_0x415a20;
    r7 = [@[@(9007199261271543), 0x802530, @(9007199261271543), 0x802560] objectAtIndexedSubscript:0];
    r8 = [(id)r7 integerValue];
    if (r8 == r3) goto label_0x415980;
    r9 = [@[@"推荐（抖音独立推荐流）", @"精选（抖音双列精选流）", @"关注（仅看已关注作者）", @"同城（附近与同城动态）"] objectAtIndexedSubscript:0];
    goto label_0x4159c0;

label_0x415980: ;
    r10 = [@[@"推荐（抖音独立推荐流）", @"精选（抖音双列精选流）", @"关注（仅看已关注作者）", @"同城（附近与同城动态）"] objectAtIndexedSubscript:0];
    r11 = [NSString stringWithFormat:@"✓  %@"];

label_0x4159c0: ;
    r12 = [DAIInsDialogAction actionWithTitle:r11 style:(r8 != r3) handler:&local_0x48];
    r13 = [(id)r5 addObject:r12];
    goto label_0x415934;

label_0x415a20: ;
    r14 = [DAIInsDialogAction actionWithTitle:@"查看互动消息" style:1 handler:&local_0x20];
    r15 = [(id)r5 addObject:r14];
    r16 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r17 = [(id)r5 addObject:r16];
    r18 = [DAITheme presentInsActionsDialogFromViewController:r16 symbolName:@"play.rectangle.on.rectangle" title:0 message:0 actions:r5];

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
    r2 = [NSMutableArray array];
    r3 = [DAIInsDialogAction actionWithTitle:@"访问作者主页" style:0 handler:&local_0x30];
    r4 = [(id)r2 addObject:r3];
    r5 = [presentPostMoreFallback captionText];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x415c08;
    r7 = [DAIInsDialogAction actionWithTitle:@"复制作品文案" style:1 handler:&local_0x8];
    r8 = [(id)r2 addObject:r7];

label_0x415c08: ;
    r9 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r10 = [(id)r2 addObject:r9];
    r11 = [presentPostMoreFallback authorName];
    r12 = [DAITheme presentInsActionsDialogFromViewController:r1 symbolName:@"ellipsis.circle" title:((r11 == 0) ? @"更多操作" : r11) message:0 actions:r2];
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
    r1 = [toggleMuteForItem userMuteOverride];
    if (r1 != 1) goto label_0x415cc4;
    goto label_0x415cf8;
    r2 = [toggleMuteForItem userMuteOverride];
    if (r2 == -1) goto label_0x415cec;
    r3 = hook_or_fn_0x45e618(r2, v30, -1, cell);
    goto label_0x415cf8;

label_0x415cec: ;

label_0x415cf8: ;
    r4 = [toggleMuteForItem setUserMuteOverride:v2];
    r5 = [toggleMuteForItem setUnmutedByUser:v2];
    r6 = [cell updateMuteIcon:v2];
    r7 = [self playingItemID];
    r8 = [toggleMuteForItem itemID];
    r9 = [(id)r7 isEqualToString:r8];
    if (!r9) goto label_0x415da4;
    r10 = [self player];
    if (!r10) goto label_0x415dac;
    r11 = [self player];
    r12 = hook_or_fn_0x413a14(r11, 0, r8);
    r13 = [toggleMuteForItem isAlbum];
    if (w8 != 1) goto label_0x415db8;
    r14 = [self pauseAndDetachPlayer];
    goto label_0x415db8;

label_0x415dac: ;
    if (!(1 & 1)) goto label_0x415db8;
    r15 = [self playVideoInCell:cell urlIndex:0];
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
    r1 = [self setHoldingPause:handleLongPressHold];
    r2 = [self player];
    if (!r2) goto label_0x415ea8;
    if (!forItem) goto label_0x415e64;
    r3 = [self playingItemID];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x415e60;
    r5 = [self playingItemID];
    r6 = [forItem itemID];
    r7 = [(id)r5 isEqualToString:r6];
    if (r7) goto label_0x415e64;
    goto label_0x415ea8;

label_0x415e64: ;
    r8 = hook_or_fn_0x4128f8();
    r9 = DY_SDK_CALL(dispatch_async, r8, &local_0x0);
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
    r1 = prepareVisibleCellForItemID.length;
    if (!r1) goto label_0x416004;
    r2 = [self tableView];
    r3 = [(id)r2 visibleCells];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x415f8c;

label_0x415f1c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x415f2c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x415f2c: ;
    r6 = [DIInsHomePostCell class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x415f78;
    r8 = [v8[0] item];
    r9 = [(id)r8 itemID];
    r10 = [(id)r9 isEqualToString:prepareVisibleCellForItemID];
    if ((r10 & 1)) goto label_0x41600c;
    if ((0 + 1) < r4) goto label_0x415f20;
    r11 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r11) goto label_0x415f1c;
    if (!scrollIfNeeded) goto label_0x416004;
    r12 = [DIInsHomeFeedStore shared];
    r13 = [(id)r12 posts];
    r14 = [(id)r13 count];
    if (0 >= r14) goto label_0x41602c;
    r15 = [(id)r13 objectAtIndexedSubscript:0];
    r16 = [(id)r15 itemID];
    r17 = [(id)r16 isEqualToString:prepareVisibleCellForItemID];
    if (r17) goto label_0x416034;
    goto label_0x415fc0;

label_0x416004: ;
    goto label_0x416014;
    if ((*stack_chk_guard) != v8) goto label_0x4160d0;
    return 0;

label_0x41602c: ;
    goto label_0x416010;
    r18 = [NSIndexPath indexPathForRow:(0 + 1) inSection:0];
    r19 = [self tableView];
    r20 = [(id)r19 scrollToRowAtIndexPath:r18 atScrollPosition:2 animated:0];
    r21 = [self tableView];
    r22 = [(id)r21 layoutIfNeeded];
    r23 = [self tableView];
    r24 = [(id)r23 cellForRowAtIndexPath:r18];
    r25 = [DIInsHomePostCell class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, r18, 2);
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
    r1 = [self activeHeroOverlay];
    if (r1) goto label_0x416310;
    r2 = [self window];
    if (r2) goto label_0x41613c;
    r3 = hook_or_fn_0x401cb0(r2, v30, zoomForItem, sourceCell);
    if (!r3) goto label_0x416310;

label_0x41613c: ;
    if (!sourceCell) goto label_0x416184;
    r4 = [sourceCell mediaHost];
    r5 = [sourceCell mediaHost];
    r6 = [(id)r5 bounds];
    r7 = [(id)r4 convertRect:v0 toView:v3];
    goto label_0x416188;

label_0x416188: ;
    r8 = [(id)v0 bounds];
    r9 = [[DIInsHomeHeroOverlayView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r10 = [(id)r9 setHomeFeedView:self];
    *&local_0x88 = /* weak */ self;
    r11 = [(id)r9 setOnDismissCompleted:&local_0x60];
    r12 = [self setActiveHeroOverlay:r9];
    r13 = [self player];
    r14 = [self playerLayer];
    r15 = [self playingItemID];
    r16 = [(id)r15 presentInWindow:v0 clickedItem:v3 fromRect:r13 handoffPlayer:r14 layer:r15 playingItemID:v7];
    r17 = [(id)v0 subviews];
    r18 = [(id)r17 copy];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x20 objects:&local_0x90 count:16];
    if (!r19) goto label_0x4162f8;

label_0x416288: ;
    if ((*v8) == (*&local_0x60)) goto label_0x416298;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x416298: ;
    r21 = [v8[0] class];
    r22 = DY_SDK_CALL(NSStringFromClass, r21);
    r23 = [(id)r22 isEqualToString:@"DIInsLiveRightStackHUD"];
    if ((r23 & 1)) goto label_0x4162d4;
    r24 = [(id)r22 isEqualToString:@"DIInsLiveInfoHUD"];
    if ((r24 & 1)) goto label_0x4162d4;
    r25 = [(id)r22 isEqualToString:@"DIInsEnhancedMoreFloatButton"];
    if (!r25) goto label_0x4162dc;
    r26 = [(id)v0 bringSubviewToFront:v8[0]];
    if ((0 + 1) < r19) goto label_0x41628c;
    r27 = [(id)r18 countByEnumeratingWithState:&local_0x20 objects:&local_0x90 count:16];
    if (r27) goto label_0x416288;
    r28 = hook_or_fn_0x3bb500(r18, &local_0x20, &local_0x90);
    if ((*stack_chk_guard) != &local_0x60) goto label_0x416334;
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
    r1 = [playVideoInCell item];
    if (!r1) goto label_0x416608;
    r2 = [playVideoInCell item];
    r3 = [(id)r2 isAlbum];
    if (!(r3 & 1)) goto label_0x4163cc;
    r4 = [(id)r2 musicPlayURLs];
    goto label_0x4163dc;

label_0x4163cc: ;
    r5 = [(id)r2 videoPlayURLs];
    r6 = [(id)r2 userMuteOverride];
    if (r6 != 1) goto label_0x416440;
    r7 = [(id)r5 count];
    if (urlIndex >= r7) goto label_0x416600;
    if (urlIndex) goto label_0x416460;
    if ((r3 & 1)) goto label_0x416460;
    r8 = [(id)r2 itemID];
    r9 = hook_or_fn_0x3ee93c(r8);
    if (!r9) goto label_0x416460;
    goto label_0x41649c;

label_0x416440: ;
    r10 = [(id)r2 userMuteOverride];
    if (r10 == -1) goto label_0x416530;
    r11 = hook_or_fn_0x45e618(r10);
    if (!r3) goto label_0x4163f0;
    goto label_0x416538;

label_0x416460: ;
    r12 = [(id)r5 objectAtIndexedSubscript:urlIndex];
    r13 = [NSURL URLWithString:r12];
    if (!r13) goto label_0x416600;

label_0x41649c: ;
    r14 = [(id)r2 itemID];
    r15 = [self playRequestToken];
    r16 = [self setPlayRequestToken:(r15 + 1)];
    r17 = [self itemObserver];
    r18 = [(id)r17 detach];
    r19 = [self player];
    r20 = [self playerLayer];
    r21 = [(id)r20 removeFromSuperlayer];
    r22 = [self setPlayingItemID:r14];
    r23 = [self setPlayingURLIdx:urlIndex];
    if (!r3) goto label_0x416540;
    r24 = [(id)r2 musicBeginTimeMs];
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
    r26 = DY_SDK_CALL(dispatch_async, r25, &local_0x20);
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
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x41667c;
    r2 = [self window];
    if (!r2) goto label_0x41667c;
    r3 = [self activeHeroOverlay];
    if (!r3) goto label_0x416670;
    goto label_0x41667c;
    r4 = [self holdingPause];
    if (!(r4 & 1)) goto label_0x4166b4;
    r5 = [self holdingPause];
    if (!(r5 & 1)) goto label_0x416694;
    if ((*stack_chk_guard) != g_data_0x88beef) goto label_0x416be4;
    return;
    if ((*stack_chk_guard) != g_data_0x88beef) goto label_0x416be4;
    [self pauseAndDetachPlayer];
    return;

label_0x4166b4: ;
    r6 = [self tableView];
    r7 = [(id)r6 isDragging];
    if (!r7) goto label_0x4166f0;
    if ((*stack_chk_guard) != v8) goto label_0x416be4;
    return;

label_0x4166f0: ;
    r8 = [self tableView];
    r9 = [(id)r8 isDecelerating];
    if ((r9 & 1)) goto label_0x416684;
    r10 = [self safeAreaInsets];
    r11 = [self bounds];
    r12 = DY_SDK_CALL(CGRectGetHeight, r11);
    r13 = [self bounds];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13);
    r15 = [self tableView];
    r16 = [(id)r15 visibleCells];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r17) goto label_0x416a64;

label_0x4167bc: ;
    if ((*v8) == (*0x405e000000000000)) goto label_0x4167cc;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x4167cc: ;
    r19 = [DIInsHomePostCell class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r19);
    if (!(r20 & 1)) goto label_0x4169a8;
    r21 = [v8[0] item];
    if (!r21) goto label_0x4169a0;
    r22 = [(id)r21 userMuteOverride];
    if (r22 != 1) goto label_0x416818;
    goto label_0x416838;

label_0x416818: ;
    r23 = [(id)r21 userMuteOverride];
    if (r23 == -1) goto label_0x416834;
    r24 = hook_or_fn_0x45e618(r23);
    goto label_0x416838;

label_0x416834: ;

label_0x416838: ;
    r25 = [(id)r21 isAlbum];
    if ((r25 & 1)) goto label_0x41686c;
    r26 = [(id)r21 videoPlayURLs];
    r27 = [(id)r26 count];
    if (!r27) goto label_0x416868;
    goto label_0x4168a4;

label_0x416868: ;

label_0x41686c: ;
    r28 = [(id)r21 isAlbum];
    if (!(v8 & 1)) goto label_0x416910;
    r29 = [(id)r21 musicPlayURLs];
    r30 = [(id)r29 count];
    if ((r25 & 1)) goto label_0x41689c;

label_0x41689c: ;
    if (!r30) goto label_0x416908;

label_0x4168a4: ;
    r31 = [v8[0] mediaHost];
    r32 = [v8[0] mediaHost];
    r33 = [(id)r32 bounds];
    r34 = [(id)r31 convertRect:self toView:v3];
    r35 = DY_SDK_CALL(CGRectIntersection, r31, self);
    r36 = DY_SDK_CALL(CGRectIsNull, r35, self);
    if (!(r36 & 1)) goto label_0x416920;

label_0x416908: ;
    goto label_0x4169a0;

label_0x416910: ;
    if (!(r32 & 1)) goto label_0x416998;
    goto label_0x4169a0;

label_0x416920: ;
    r37 = DY_SDK_CALL(CGRectIsEmpty);
    if ((r37 & 1)) goto label_0x41699c;
    r38 = DY_SDK_CALL(CGRectGetWidth, r37);
    r39 = DY_SDK_CALL(CGRectGetHeight, r38);
    r40 = DY_SDK_CALL(CGRectGetHeight, r39);
    r41 = DY_SDK_CALL(CGRectGetHeight, r40);
    if (d8 <= ((d1 * d0) * d1)) goto label_0x41699c;

label_0x41699c: ;
    if ((0 + 1) < r17) goto label_0x4167c0;
    r42 = [(id)r16 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r42) goto label_0x4167bc;
    if (!v8[0]) goto label_0x416a68;
    r43 = [self playingItemID];
    r44 = [v8[0] item];
    r45 = [(id)r44 itemID];
    r46 = [(id)r43 isEqualToString:r45];
    if (!r46) goto label_0x416a70;
    r47 = [self player];
    if (!r47) goto label_0x416a7c;
    r48 = [self player];
    r49 = [v8[0] item];
    r50 = [(id)r49 userMuteOverride];
    if (r50 != 1) goto label_0x416a8c;
    goto label_0x416ac0;
    r51 = [self pauseAndDetachPlayer];
    goto label_0x416684;
    r52 = [self playVideoInCell:v8[0] urlIndex:0];
    goto label_0x416bdc;

label_0x416a8c: ;
    r53 = [v8[0] item];
    r54 = [(id)r53 userMuteOverride];
    if (r54 == -1) goto label_0x416ab8;
    r55 = hook_or_fn_0x45e618(r54);
    goto label_0x416abc;

label_0x416ab8: ;
    r56 = [v8[0] item];
    r57 = [(id)r56 isAlbum];
    if ((r57 & 1)) goto label_0x416b88;
    r58 = [self playerLayer];
    if (!r58) goto label_0x416b88;
    r59 = [self playerLayer];
    r60 = [(id)r59 superlayer];
    r61 = [v8[0] mediaHost];
    r62 = [(id)r61 layer];
    if (r60 != r62) goto label_0x416b8c;
    r63 = [v8[0] mediaHost];
    r64 = [(id)r63 bounds];
    r65 = [self playerLayer];
    r66 = [(id)r65 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x416b8c: ;
    r67 = hook_or_fn_0x4128f8();
    r68 = DY_SDK_CALL(dispatch_async, r67, &local_0x50);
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
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 isLoadingMore];
    if ((r2 & 1)) goto label_0x416c7c;
    r3 = [self footerDots];
    r4 = [(id)r3 startAnimating];
    *&local_0x28 = /* weak */ self;
    r5 = [DIInsHomeFeedStore shared];
    r6 = [(id)r5 triggerLoadMoreWithCompletion:&local_0x0];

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
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 posts];
    r3 = [(id)r2 count];
    return r3;
}

// [0x416ce0..0x416d7c]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 posts];
    r3 = [heightForRowAtIndexPath row];
    r4 = [(id)r2 count];
    if (r3 >= r4) goto label_0x416d64;
    r5 = [heightForRowAtIndexPath row];
    r6 = [(id)r2 objectAtIndexedSubscript:r5];
    r7 = tableView.bounds;
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, r5, heightForRowAtIndexPath);
    r9 = [DIInsHomePostCell heightForItem:r6 width:heightForRowAtIndexPath];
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
    r1 = [tableView dequeueReusableCellWithIdentifier:@"post" forIndexPath:cellForRowAtIndexPath];
    r2 = [DIInsHomeFeedStore shared];
    r3 = [(id)r2 posts];
    r4 = [cellForRowAtIndexPath row];
    r5 = [(id)r3 count];
    if (r4 >= r5) goto label_0x416f9c;
    r6 = [cellForRowAtIndexPath row];
    r7 = [(id)r3 objectAtIndexedSubscript:r6];
    r8 = [self muted];
    r9 = [(id)r1 configureWithItem:r7 muted:r8];
    *(v29 - 0x70) = /* weak */ self;
    r10 = [(id)r1 setOnMuteToggle:(v29 - 0x98)];
    r11 = [(id)r1 setOnLongPressHold:&local_0xa0];
    r12 = [(id)r1 setOnOpenVideo:&local_0x78];
    r13 = [(id)r1 setOnCommentTap:&local_0x50];
    r14 = [(id)r1 setOnShareTap:&local_0x28];
    r15 = [(id)r1 setOnMoreMenu:&local_0x0];
    r16 = [DIInsHomeFeedStore shared];
    r17 = [cellForRowAtIndexPath row];
    r18 = [(id)r16 preloadAroundIndex:r17];
    r19 = [cellForRowAtIndexPath row];
    r20 = [(id)r3 count];
    if (r19 < (r20 - 3)) goto label_0x416f74;
    r21 = [self triggerLoadMoreIfNeeded];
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
    r1 = [DIInsHomeFeedStore shared];
    r2 = [(id)r1 posts];
    r3 = [forRowAtIndexPath row];
    r4 = [(id)r2 count];
    if (r3 >= r4) goto label_0x41714c;
    r5 = [forRowAtIndexPath row];
    r6 = [(id)r2 objectAtIndexedSubscript:r5];
    r7 = [(id)r6 needsEntranceAnim];
    if (!r7) goto label_0x417148;
    r8 = [(id)r6 setNeedsEntranceAnim:0];
    r9 = [(id)r6 entranceStaggerIdx];
    r10 = [willDisplayCell setAlpha:0.0];
    r11 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r10, 0, willDisplayCell);
    r12 = [willDisplayCell setTransform:&local_0x30];
    r13 = [[UICubicTimingParameters alloc] initWithControlPoint1:&local_0x30 controlPoint2:willDisplayCell];
    r14 = [[UIViewPropertyAnimator alloc] initWithDuration:r13 timingParameters:willDisplayCell];
    r15 = [(id)r14 addAnimations:&local_0x8];
    r16 = [(id)r14 startAnimationAfterDelay:&local_0x8];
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
    r1 = [scrollViewDidScroll contentOffset];
    r2 = [scrollViewDidScroll contentInset];
    r3 = [self headerView];
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, v30, scrollViewDidScroll);
    if (scrollViewDidScroll <= 0.0) goto label_0x4171cc;
    r6 = [self headerView];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, scrollViewDidScroll);
    goto label_0x4171d4;

label_0x4171cc: ;
    r9 = [self lastOffsetY];
    r10 = [self setLastOffsetY:v2];
    if (d8 ls d12) goto label_0x4172e0;
    if (d8 ls (112 - d9)) goto label_0x4172f0;
    if ((d8 - d11) > 0.0) goto label_0x417300;
    if ((d8 - d11) <= 0.0) goto label_0x41732c;
    r11 = [self headerShiftY];
    if (60 <= 0.5) goto label_0x41732c;
    r12 = [self downwardPullAccum];
    r13 = [self setDownwardPullAccum:v2];
    r14 = [scrollViewDidScroll panGestureRecognizer];
    r15 = [(id)r14 velocityInView:scrollViewDidScroll];
    r16 = [self downwardPullAccum];
    if ((60 - (d8 - d11)) >= 96) goto label_0x417294;
    if ((d8 - d11) <= 750) goto label_0x41732c;
    r17 = [self setHeaderShiftY:scrollViewDidScroll];
    r18 = [self setDownwardPullAccum:scrollViewDidScroll];
    r19 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x41732c;
    r20 = [self setDownwardPullAccum:6];
    goto label_0x41731c;
    r21 = [self setDownwardPullAccum:6];
    goto label_0x41731c;
    r22 = [self setDownwardPullAccum:6];
    r23 = [self headerShiftY];

label_0x41731c: ;
    r24 = [self setHeaderShiftY:v2];
    r25 = [self applyHeaderShiftLayout];
    r26 = scrollViewDidScroll.bounds;
    r27 = DY_SDK_CALL(CGRectGetHeight, r26);
    r28 = [scrollViewDidScroll contentSize];
    r29 = [scrollViewDidScroll contentSize];
    if (720 <= 400) goto label_0x417378;
    r30 = [self triggerLoadMoreIfNeeded];

label_0x417378: ;
    r31 = [self playingItemID];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x417494;
    r33 = [self player];
    if (!r33) goto label_0x417498;
    r34 = [self playingItemID];
    r35 = [self prepareVisibleCellForItemID:r34 scrollIfNeeded:0];
    if (!r35) goto label_0x41748c;
    r36 = [(id)r35 mediaHost];
    r37 = [(id)r35 mediaHost];
    r38 = [(id)r37 bounds];
    r39 = [(id)r36 convertRect:self toView:0];
    r40 = [self safeAreaInsets];
    r41 = [self bounds];
    r42 = DY_SDK_CALL(CGRectGetWidth, r41, self, 0);
    r43 = [self bounds];
    r44 = DY_SDK_CALL(CGRectGetHeight, r43, self, 0);
    r45 = DY_SDK_CALL(CGRectIntersection, r44, self, 0);
    r46 = DY_SDK_CALL(CGRectIsNull, r45, self, 0);
    if ((r46 & 1)) goto label_0x41748c;
    r47 = DY_SDK_CALL(CGRectGetHeight, r46, self, 0);
    r48 = DY_SDK_CALL(CGRectGetHeight, r47, self, 0);
    if (d12 <= ((d0 + -145) * 0.15)) goto label_0x417494;

label_0x41748c: ;
    r49 = [self pauseAndDetachPlayer];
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
    r1 = [self headerView];
    r2 = [(id)r1 frame];
    r3 = [self navBlurView];
    r4 = [(id)r3 frame];
    r5 = [self headerShiftY];
    r6 = [self headerShiftY];
    r7 = [self headerView];
    r8 = [(id)r7 setFrame:CGRectMake(-50, d1, 50, d3)];
    r9 = [self navBlurView];
    r10 = [(id)r9 setFrame:CGRectMake(-50, d1, 50, d3)];
    return;
}

// [0x417568..0x4175a4]
- (void)scrollViewWillBeginDragging:(id)scrollViewWillBeginDragging {
    DYVal r1, r2;
    r1 = [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(updateCenterVideoPlayback) object:0];
    r2 = [self playRequestToken];
    [self setPlayRequestToken:(r2 + 1)];
    return;
}

// [0x4175a4..0x417610]
- (void)finishScrollSettled {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self pendingReloadAfterScroll];
    if (!r1) goto label_0x4175dc;
    r2 = [self setPendingReloadAfterScroll:0];
    r3 = [self tableView];
    r4 = [(id)r3 reloadData];

label_0x4175dc: ;
    r5 = [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(updateCenterVideoPlayback) object:0];
    [self performSelector:@selector(updateCenterVideoPlayback) withObject:0 afterDelay:0];
    return;
}

// [0x417610..0x417614]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    [self finishScrollSettled];
    return;
}

// [0x417614..0x417620]
- (void)scrollViewDidEndDragging:(id)scrollViewDidEndDragging willDecelerate:(BOOL)willDecelerate {
    DYVal v0;
    if (!(willDecelerate & 1)) goto label_0x41761c;
    return;

label_0x41761c: ;
    [(id)v0 finishScrollSettled];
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

// [0x41796c..0x4179c0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
