// ============================================================================
//  DIInsHomeReelsPageCell.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeReelsPageCell : UICollectionViewCell <UIScrollViewDelegate>
//  Layout    : Binary Class @ 0x888108 | Instance Size: 512 bytes
//  Members   : 67 ivars, 71 properties, 170 methods, 16 helper/hook funcs
//  Pref Keys : DYInsConfirmFavorite, DYInsConfirmFollow, DYInsConfirmLike, DYInsProgressHide, DYInsProgressTimeStyle, DYInsXStyleHideActionComment, DYInsXStyleHideActionFavorite, DYInsXStyleHideActionLike (+1 more)
//  Class Refs: AVPlayerLayer, AWERouter, CABasicAnimation, CAGradientLayer, CAShapeLayer, CATransaction, DIHomeUFIButton, DIInsHeroGlassPauseView (+30 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x40de68..0x40e04c]
DYVal hook_or_fn_0x40de68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x40e038;
    if (!(arg0[0x38] & 1)) goto label_0x40df18;
    r1 = hook_or_fn_0x44914c(arg0[0x20], 0, &local_0x8, arg3);
    r2 = DYMsg(*(arg0 + 0x28), @selector(refreshControls));
    r3 = DYMsg(*(arg0 + 0x28), @selector(onStateChanged));
    if (!r3) goto label_0x40df10;
    r4 = DYMsg(*(arg0 + 0x28), @selector(onStateChanged));
    r5 = (r4[0x10])(r4, 0, &local_0x8, arg3);
    goto label_0x40df68;
    r6 = hook_or_fn_0x444b5c(*(arg0 + 0x28), 0, &local_0x8, arg3);
    r7 = DYMsg(*(arg0 + 0x28), @selector(refreshControls));
    r8 = DYMsg(*(arg0 + 0x28), @selector(onStateChanged));
    if (!r8) goto label_0x40df68;
    r9 = DYMsg(*(arg0 + 0x28), @selector(onStateChanged));
    return (r9[0x10])(r9, 0, &local_0x8, arg3);

label_0x40df68: ;
    if ((arg0[0x30] - 1) > 1) goto label_0x40e038;
    r10 = DYMsg(*(arg0 + 0x28), @selector(onShare));
    if (!r10) goto label_0x40e034;
    r11 = DYMsg(*(arg0 + 0x28), @selector(item));
    if (!r11) goto label_0x40e038;
    if (arg0[0x30] != 1) goto label_0x40dfcc;
    r12 = hook_or_fn_0x3cdab8(*(arg0 + 0x28));
    goto label_0x40dfd0;

label_0x40dfcc: ;
    r13 = hook_or_fn_0x3cdb14();
    r14 = DYMsg(*(arg0 + 0x28), @selector(onShare));
    r15 = DYMsg(*(arg0 + 0x28), @selector(item));
    r16 = DYMsg(*(arg0 + 0x28), @selector(repostBtn));
    r17 = (r14[0x10])(r14, r15, r16);

label_0x40e038: ;
    return v0;
    goto label_0x40e044;
    r18 = __Unwind_Resume(v0);

label_0x40df10: ;
label_0x40df18: ;
label_0x40dfd0: ;
label_0x40e034: ;
label_0x40e044: ;
    return (DYVal)DYVal();
}

// [0x40e04c..0x40e0c4]
DYVal hook_or_fn_0x40e04c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x40e0bc;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshControls));
    r2 = DYMsg(*(arg0 + 0x20), @selector(onStateChanged));
    if (!r2) goto label_0x40e0bc;
    r3 = DYMsg(*(arg0 + 0x20), @selector(onStateChanged));
    return (r3[0x10])(r3, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x40e0bc: ;
    return v0;
}

// [0x40e0c4..0x40e0e8]
DYVal hook_or_fn_0x40e0c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshSpeedProgressUI));
    return *(arg0 + 0x20);
}

// [0x40e0e8..0x40e12c]
DYVal hook_or_fn_0x40e0e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(speedPill));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(speedProgressWrap));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    return r3;
}

// [0x40e12c..0x40e148]
DYVal hook_or_fn_0x40e12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x40e148..0x40e17c]
DYVal hook_or_fn_0x40e148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(speedProgressWrap));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x40e17c..0x40e1a8]
DYVal hook_or_fn_0x40e17c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(speedProgressWrap));
    r2 = DYMsg(r1, @selector(setHidden:), 1);
    return r1;
}

// [0x40e1a8..0x40e1ec]
DYVal hook_or_fn_0x40e1a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(speedPill));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(speedProgressWrap));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    return r3;
}

// [0x40e1ec..0x40e274]
DYVal hook_or_fn_0x40e1ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    double d8 = 0.0;
    if (!arg1) goto label_0x40e26c;
    r1 = DYMsg(arg0[0x20], @selector(speedLocked));
    if ((r1 & 1)) goto label_0x40e26c;
    r2 = DYMsg(arg0[0x20], @selector(speedPill));
    r3 = DYMsg(r2, @selector(alpha));
    if (d8 <= 0.05) goto label_0x40e26c;
    r4 = DYMsg(arg0[0x20], @selector(speedPill));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    r6 = DYMsg(arg0[0x20], @selector(speedProgressWrap));
    r7 = DYMsg(r6, @selector(setHidden:), 1);
    return r6;

label_0x40e26c: ;
    return v0;
}

// [0x40e274..0x40e2b8]
DYVal hook_or_fn_0x40e274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(speedPill));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(speedProgressWrap));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    return r3;
}

// [0x40e2b8..0x40e340]
DYVal hook_or_fn_0x40e2b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    double d8 = 0.0;
    if (!arg1) goto label_0x40e338;
    r1 = DYMsg(arg0[0x20], @selector(speedLocked));
    if ((r1 & 1)) goto label_0x40e338;
    r2 = DYMsg(arg0[0x20], @selector(speedPill));
    r3 = DYMsg(r2, @selector(alpha));
    if (d8 <= 0.05) goto label_0x40e338;
    r4 = DYMsg(arg0[0x20], @selector(speedPill));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    r6 = DYMsg(arg0[0x20], @selector(speedProgressWrap));
    r7 = DYMsg(r6, @selector(setHidden:), 1);
    return r6;

label_0x40e338: ;
    return v0;
}

// [0x40e340..0x40e35c]
DYVal hook_or_fn_0x40e340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x40e35c..0x40e378]
DYVal hook_or_fn_0x40e35c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x40e378..0x40e3cc] // Refs: NSString
DYVal hook_or_fn_0x40e378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%02ld");
    return r1;
}

// [0x40e3cc..0x40e520] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x40e3cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x40e518;
    r1 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r1) goto label_0x40e518;
    r2 = DYMsg(*(arg0 + 0x20), @selector(item));
    r3 = DYMsg(r2, @selector(isCollected));
    r4 = DYMsg(*(arg0 + 0x20), @selector(item));
    r5 = DYMsg(r4, @selector(setIsCollected:), arg2);
    r6 = DYMsg(*(arg0 + 0x20), @selector(item));
    r7 = DYMsg(*(arg0 + 0x20), @selector(item));
    r8 = DYMsg(r7, @selector(isCollected));
    r9 = hook_or_fn_0x400bb0(r6, r8, arg2, arg3);
    r10 = DYMsg(*(arg0 + 0x20), @selector(refreshControls));
    r11 = DYMsg(*(arg0 + 0x20), @selector(saveBtn));
    r12 = hook_or_fn_0x400d20(r11, r8, arg2, arg3);
    r13 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r14 = DYMsg(r13, @selector(impactOccurred));
    r15 = DYMsg(*(arg0 + 0x20), @selector(onStateChanged));
    if (!r15) goto label_0x40e518;
    r16 = DYMsg(*(arg0 + 0x20), @selector(onStateChanged));
    return (r16[0x10])(r16, r8, 0, arg3);
    return *(arg0 + 0x20);

label_0x40e518: ;
    return v0;
}

// [0x40e520..0x40e7bc] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x40e520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x8;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x40e7ac;
    r1 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r1) goto label_0x40e7ac;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(*(arg0 + 0x20), @selector(item));
    r5 = DYMsg(r4, @selector(isLiked));
    r6 = DYMsg(*(arg0 + 0x20), @selector(item));
    if (!r5) goto label_0x40e6a4;
    r7 = DYMsg(r6, @selector(setIsLiked:), 0);
    r8 = DYMsg(*(arg0 + 0x20), @selector(item));
    r9 = DYMsg(r8, @selector(setLikedPresetIdx:), -1);
    r10 = DYMsg(*(arg0 + 0x20), @selector(item));
    r11 = DYMsg(r10, @selector(diggCount));
    r12 = DYMsg(*(arg0 + 0x20), @selector(item));
    r13 = DYMsg(r12, @selector(setDiggCount:), (((r11 > 1) ? r11 : (0 + 1)) - 1));
    r14 = DYMsg(*(arg0 + 0x20), @selector(item));
    r15 = hook_or_fn_0x4014f0(r14, 0, (((r11 > 1) ? r11 : (0 + 1)) - 1), arg3);
    r16 = DYMsg(*(arg0 + 0x20), @selector(refreshControls));
    r17 = DYMsg(*(arg0 + 0x20), @selector(onStateChanged));
    if (!r17) goto label_0x40e7ac;
    r18 = DYMsg(*(arg0 + 0x20), @selector(onStateChanged));
    return (r18[0x10])(r18, 0, (((r11 > 1) ? r11 : (0 + 1)) - 1), arg3);
    return *(arg0 + 0x20);

label_0x40e6a4: ;
    r19 = DYMsg(v0, @selector(setIsLiked:), 1);
    r20 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(item));
    r21 = DYMsg(r20, @selector(diggCount));
    r22 = DYMsg(r20, @selector(setDiggCount:), (r21 + 1));
    r23 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(item));
    r24 = hook_or_fn_0x4014f0(r23, 1, (r21 + 1));
    r25 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(item));
    r26 = DYMsg(r25, @selector(diggCount));
    r27 = hook_or_fn_0x3f5154(r26, 1, (r21 + 1));
    r28 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(likeLbl));
    r29 = DYMsg(r28, @selector(setText:), r27);
    r30 = DYMsg(*(*(arg0 + 0x20) + 0x20), @selector(likeBtn));
    r31 = DYMsg(r30, @selector(imageView));
    r32 = hook_or_fn_0x42240c(r31, &local_0x8, r27);

label_0x40e7ac: ;
    return v0;
    r33 = __Unwind_Resume(v0);
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsHomeReelsPageCell

@implementation DIInsHomeReelsPageCell

// [0x403724..0x404e88]
- (id)initWithFrame:(CGRect)frame {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346;
    DYVal local_0x30, local_0x70, local_0x98, local_0xc0, local_0xd8;
    DYVal stack_chk_guard, v0, v29, v3, v5, v8, w1;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeReelsPageCell")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x404e00;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumBarSegs = r7;
    r8 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer = r8;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r10 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer, @selector(setClipsToBounds:), 1);
    r12 = DYMsg(r1, @selector(contentView));
    r13 = DYMsg(r12, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer);
    r14 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_coverIV = r14;
    r15 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_coverIV, @selector(setContentMode:), 1);
    r16 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_coverIV, @selector(setClipsToBounds:), 1);
    r17 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_coverIV);
    r18 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumSV = r18;
    r19 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumSV, @selector(setPagingEnabled:), 1);
    r20 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumSV, @selector(setShowsHorizontalScrollIndicator:), 0);
    r21 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumSV, @selector(setDelegate:), r1);
    r22 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumSV, @selector(setHidden:), 1);
    r23 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumSV);
    r24 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleDoubleTap:));
    r25 = DYMsg(r24, @selector(setNumberOfTapsRequired:), 2);
    r26 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer, @selector(addGestureRecognizer:), r24);
    r27 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleSingleTap));
    r28 = DYMsg(r27, @selector(requireGestureRecognizerToFail:), r1);
    r29 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer, @selector(addGestureRecognizer:), r27);
    r30 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleLongPress:));
    r31 = DYMsg(r30, @selector(setMinimumPressDuration:), r1);
    r32 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_mediaContainer, @selector(addGestureRecognizer:), r30);
    r33 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_bottomGrad = r33;
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r30, @selector(handleLongPress:));
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r30, @selector(handleLongPress:));
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r30, @selector(handleLongPress:));
    r39 = DYMsg(r38, @selector(CGColor));
    r40 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 3);
    r41 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_bottomGrad, @selector(setColors:), r40);
    r42 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_bottomGrad, @selector(setLocations:), @[@(0.0), @(0.55), @(1.0)]);
    r43 = DYMsg(r1, @selector(contentView));
    r44 = DYMsg(r43, @selector(layer));
    r45 = DYMsg(r44, @selector(addSublayer:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_bottomGrad);
    r46 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 20);
    r47 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r46);
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPagePill = r47;
    r48 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPagePill, @selector(layer));
    r49 = DYMsg(r48, @selector(setCornerRadius:), 12);
    r50 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPagePill, @selector(setClipsToBounds:), 1);
    r51 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPagePill, @selector(setHidden:), 1);
    r52 = DYMsg(r1, @selector(contentView));
    r53 = DYMsg(r52, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPagePill);
    r54 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPageLbl = r54;
    r55 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPagePill, 3);
    r56 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPageLbl, @selector(setFont:), r55);
    r57 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r58 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPageLbl, @selector(setTextColor:), r57);
    r59 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap = r59;
    r60 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap, @selector(setAlpha:), 0.0);
    r61 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap, @selector(setHidden:), 1);
    r62 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap, @selector(setUserInteractionEnabled:), 0);
    r63 = DYMsg(r1, @selector(contentView));
    r64 = DYMsg(r63, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap);
    r65 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedCurLbl = r65;
    r66 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap, 3);
    r67 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedCurLbl, @selector(setFont:), r66);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r66, 3);
    r69 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedCurLbl, @selector(setTextColor:), r68);
    r70 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedCurLbl, @selector(setText:), @"0:00");
    r71 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedCurLbl);
    r72 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedDurLbl = r72;
    r73 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedCurLbl, 3);
    r74 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedDurLbl, @selector(setFont:), r73);
    r75 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r73, 3);
    r76 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedDurLbl, @selector(setTextColor:), r75);
    r77 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedDurLbl, @selector(setTextAlignment:), 2);
    r78 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedDurLbl, @selector(setText:), @"0:00");
    r79 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedDurLbl);
    r80 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackBg = r80;
    r81 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedDurLbl, 3);
    r82 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackBg, @selector(setBackgroundColor:), r81);
    r83 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackBg, @selector(layer));
    r84 = DYMsg(r83, @selector(setCornerRadius:), 1.5);
    r85 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackBg, @selector(setClipsToBounds:), 1);
    r86 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedProgressWrap, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackBg);
    r87 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackFill = r87;
    r88 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r89 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackFill, @selector(setBackgroundColor:), r88);
    r90 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackFill, @selector(layer));
    r91 = DYMsg(r90, @selector(setCornerRadius:), 1.5);
    r92 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackBg, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedTrackFill);
    r93 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 16);
    r94 = hook_or_fn_0x038560(r93, 26, 0, 0);
    if (!r94) goto label_0x403da4;
    r95 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x403da4;
    r96 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r95, 0, 0);
    if (!(r96 & 1)) goto label_0x403da4;
    r97 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r95, 1);
    r98 = DYMsg(objc_getClass("UIVisualEffect"), @selector(class));
    r99 = DYCallSDK(objc_opt_isKindOfClass, r97, r98, 1, 0);
    if (!(r99 & 1)) goto label_0x403da0;

label_0x403da4: ;
    r100 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r97);
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill = r100;
    r101 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(layer));
    r102 = DYMsg(r101, @selector(setCornerRadius:), 18);
    r103 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(layer));
    r104 = DYMsg(r103, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r105 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(layer));
    r106 = DYMsg(r105, @selector(setBorderWidth:), 0.6);
    r107 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), v3);
    r108 = DYMsg(r107, @selector(CGColor));
    r109 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(layer));
    r110 = DYMsg(r109, @selector(setBorderColor:), r108);
    r111 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(setClipsToBounds:), 1);
    r112 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(setAlpha:), 0.0);
    r113 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(setHidden:), 1);
    r114 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(setUserInteractionEnabled:), 1);
    r115 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleUnlockSpeedTap));
    r116 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(addGestureRecognizer:), r115);
    r117 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedLbl = r117;
    r118 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedLbl, @selector(setText:), @"︾  下滑松手锁定 2 倍速");
    r119 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedLbl, @selector(setTextAlignment:), 1);
    r120 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleUnlockSpeedTap));
    r121 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedLbl, @selector(setFont:), r120);
    r122 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r123 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedLbl, @selector(setTextColor:), r122);
    r124 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill, @selector(contentView));
    r125 = DYMsg(r124, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedLbl);
    r126 = DYMsg(r1, @selector(contentView));
    r127 = DYMsg(r126, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_speedPill);
    r128 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPageLbl, @selector(setTextAlignment:), 1);
    r129 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPagePill, @selector(contentView));
    r130 = DYMsg(r129, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumPageLbl);
    r131 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreBtn = r131;
    r132 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreBtn, @selector(setClipsToBounds:), 0);
    r133 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleEnhancedMoreTap), 64);
    r134 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(8, 8, 28, 28));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreIconIV = r134;
    r135 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreIconIV, @selector(setUserInteractionEnabled:), 0);
    r136 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r137 = DYMsg(r136, @selector(CGColor));
    r138 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreIconIV, @selector(layer));
    r139 = DYMsg(r138, @selector(setShadowColor:), r137);
    r140 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreIconIV, @selector(layer));
    r141 = DYMsg(r140, @selector(setShadowOpacity:), r137);
    r142 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreIconIV, @selector(layer));
    r143 = DYMsg(r142, @selector(setShadowRadius:), r137);
    r144 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreIconIV, @selector(layer));
    r145 = DYMsg(r144, @selector(setShadowOffset:), r137);
    r146 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreBtn, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreIconIV);
    r147 = DYMsg(r1, @selector(contentView));
    r148 = DYMsg(r147, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_enhancedMoreBtn);
    r149 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumBarContainer = r149;
    r150 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumBarContainer, @selector(setUserInteractionEnabled:), 0);
    r151 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumBarContainer, @selector(setHidden:), 1);
    r152 = DYMsg(r1, @selector(contentView));
    r153 = DYMsg(r152, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_albumBarContainer);
    r154 = DYMsg(DYMsg(objc_getClass("DIInsHeroGlassPauseView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 64, 112));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_pauseGlassView = r154;
    *&local_0xc0 = /* weak */ r1;
    r155 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_pauseGlassView, @selector(setOnToggleMute:), &local_0x98);
    r156 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_pauseGlassView, @selector(setOnResumePlay:), &local_0x70);
    r157 = DYMsg(r1, @selector(contentView));
    r158 = DYMsg(r157, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_pauseGlassView);
    r159 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV = r159;
    r160 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV, @selector(setContentMode:), 2);
    r161 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV, @selector(setClipsToBounds:), 1);
    r162 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV, @selector(layer));
    r163 = DYMsg(r162, @selector(setCornerRadius:), 18);
    r164 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV, @selector(layer));
    r165 = DYMsg(r164, @selector(setBorderWidth:), 1);
    r166 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleEnhancedMoreTap));
    r167 = DYMsg(r166, @selector(CGColor));
    r168 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV, @selector(layer));
    r169 = DYMsg(r168, @selector(setBorderColor:), r167);
    r170 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV, @selector(setUserInteractionEnabled:), 1);
    r171 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleAuthorTap));
    r172 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV, @selector(addGestureRecognizer:), r171);
    r173 = DYMsg(r1, @selector(contentView));
    r174 = DYMsg(r173, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV);
    r175 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_authorLbl = r175;
    r176 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_avatarIV, @selector(handleAuthorTap));
    r177 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_authorLbl, @selector(setFont:), r176);
    r178 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r179 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_authorLbl, @selector(setTextColor:), r178);
    r180 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_authorLbl, @selector(setUserInteractionEnabled:), 1);
    r181 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleAuthorTap));
    r182 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_authorLbl, @selector(addGestureRecognizer:), r181);
    r183 = DYMsg(r1, @selector(contentView));
    r184 = DYMsg(r183, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_authorLbl);
    r185 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_verifiedBadgeIV = r185;
    r186 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, @selector(handleAuthorTap));
    r187 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"checkmark.seal.fill", r186);
    r188 = DYMsg(r187, @selector(imageWithRenderingMode:), 2);
    r189 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(setImage:), r188);
    r190 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r188, r186, 64, v5);
    r191 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(setTintColor:), r190);
    r192 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(setContentMode:), 1);
    r193 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(setHidden:), 1);
    r194 = DYMsg(r1, @selector(contentView));
    r195 = DYMsg(r194, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_verifiedBadgeIV);
    r196 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followGlass = r196;
    r197 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followGlass, @selector(setUserInteractionEnabled:), 0);
    r198 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followGlass, @selector(setHidden:), 1);
    r199 = DYMsg(r1, @selector(contentView));
    r200 = DYMsg(r199, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followGlass);
    r201 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn = r201;
    r202 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, r186);
    r203 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn, @selector(titleLabel));
    r204 = DYMsg(r203, @selector(setFont:), r202);
    r205 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn, @selector(layer));
    r206 = DYMsg(r205, @selector(setCornerRadius:), 8);
    r207 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn, @selector(layer));
    r208 = DYMsg(r207, @selector(setBorderWidth:), 1.2);
    r209 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r202, r186);
    r210 = DYMsg(r209, @selector(CGColor));
    r211 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn, @selector(layer));
    r212 = DYMsg(r211, @selector(setBorderColor:), r210);
    r213 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r214 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn, @selector(setTitleColor:forState:), r213, 0);
    r215 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleFollowTap), 64);
    r216 = DYMsg(r1, @selector(contentView));
    r217 = DYMsg(r216, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn);
    r218 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_dateLbl = r218;
    r219 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_followBtn, @selector(handleFollowTap));
    r220 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_dateLbl, @selector(setFont:), r219);
    r221 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r219, @selector(handleFollowTap));
    r222 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_dateLbl, @selector(setTextColor:), r221);
    r223 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_dateLbl, @selector(setHidden:), 1);
    r224 = DYMsg(r1, @selector(contentView));
    r225 = DYMsg(r224, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_dateLbl);
    r226 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_noticeLbl = r226;
    r227 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_dateLbl, @selector(handleFollowTap));
    r228 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_noticeLbl, @selector(setFont:), r227);
    r229 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r227, @selector(handleFollowTap));
    r230 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_noticeLbl, @selector(setTextColor:), r229);
    r231 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_noticeLbl, @selector(setLineBreakMode:), 4);
    r232 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_noticeLbl, @selector(setHidden:), 1);
    r233 = DYMsg(r1, @selector(contentView));
    r234 = DYMsg(r233, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_noticeLbl);
    r235 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_captionLbl = r235;
    r236 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_captionLbl, @selector(setNumberOfLines:), 1);
    r237 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_captionLbl, @selector(setLineBreakMode:), 4);
    r238 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_captionLbl, @selector(setUserInteractionEnabled:), 1);
    r239 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleCaptionTap:));
    r240 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_captionLbl, @selector(addGestureRecognizer:), r239);
    r241 = DYMsg(r1, @selector(contentView));
    r242 = DYMsg(r241, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_captionLbl);
    r243 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicLbl = r243;
    r244 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_captionLbl, @selector(handleCaptionTap:));
    r245 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicLbl, @selector(setFont:), r244);
    r246 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r244, @selector(handleCaptionTap:));
    r247 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicLbl, @selector(setTextColor:), r246);
    r248 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicLbl, @selector(setLineBreakMode:), 4);
    r249 = DYMsg(r1, @selector(contentView));
    r250 = DYMsg(r249, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicLbl);
    r251 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r252 = DYMsg(@[@"comment", @"like", @"fav", @"share"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xd8, 16);
    if (!r252) goto label_0x4047fc;

label_0x404790: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4047a0;
    r253 = DYCallSDK(objc_enumerationMutation, @[@"comment", @"like", @"fav", @"share"]);

label_0x4047a0: ;
    r254 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r255 = DYMsg(r254, @selector(setUserInteractionEnabled:), 0);
    r256 = DYMsg(r254, @selector(setHidden:), 1);
    r257 = DYMsg(r1, @selector(contentView));
    r258 = DYMsg(r257, @selector(addSubview:), r254);
    r259 = DYMsg(r251, @selector(setObject:forKeyedSubscript:), r254, v8[0]);
    if ((0 + 1) < r252) goto label_0x404794;
    r260 = DYMsg(@[@"comment", @"like", @"fav", @"share"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xd8, 16);
    if (r260) goto label_0x404790;
    r261 = DYMsg(r251, @selector(copy));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xPillGlasses = r261;
    r262 = DYMsg(r1, @selector(makeRightBtn:), @selector(handleLikeTap));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_likeBtn = r262;
    r263 = DYMsg(r1, @selector(makeRightLbl));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_likeLbl = r263;
    r264 = DYMsg(r1, @selector(makeRightBtn:), @selector(handleCommentTap));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_commentBtn = r264;
    r265 = DYMsg(r1, @selector(makeRightLbl));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_commentLbl = r265;
    r266 = DYMsg(r1, @selector(makeRightBtn:), @selector(handleRepostTap));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_repostBtn = r266;
    r267 = DYMsg(r1, @selector(makeRightLbl));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_repostLbl = r267;
    r268 = DYMsg(r1, @selector(makeRightBtn:), @selector(handleShareTap));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_shareBtn = r268;
    r269 = DYMsg(r1, @selector(makeRightLbl));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_shareLbl = r269;
    r270 = DYMsg(r1, @selector(makeRightBtn:), @selector(handleSaveTap));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_saveBtn = r270;
    r271 = DYMsg(r1, @selector(makeRightLbl));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_saveLbl = r271;
    r272 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_saveLbl, @selector(setHidden:), 1);
    r273 = DYMsg(r1, @selector(makeRightBtn:), @selector(handleMoreTap));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_moreBtn = r273;
    r274 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack = r274;
    r275 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @selector(handleMoreTap), &local_0xd8);
    r276 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack, @selector(setBackgroundColor:), r275);
    r277 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack, @selector(layer));
    r278 = DYMsg(r277, @selector(setCornerRadius:), 1.25);
    r279 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack, @selector(setClipsToBounds:), 1);
    r280 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack, @selector(setUserInteractionEnabled:), 0);
    r281 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack, @selector(setHidden:), 1);
    r282 = DYMsg(r1, @selector(contentView));
    r283 = DYMsg(r282, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack);
    r284 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgFill = r284;
    r285 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack, &local_0xd8);
    r286 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgFill, @selector(setBackgroundColor:), r285);
    r287 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgFill, @selector(layer));
    r288 = DYMsg(r287, @selector(setCornerRadius:), 1.25);
    r289 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgTrack, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgFill);
    r290 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgFill, &local_0xd8);
    r291 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgLeftTimeLbl = r291;
    r292 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgLeftTimeLbl, @selector(setFont:), r290);
    r293 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r290, &local_0xd8);
    r294 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgLeftTimeLbl, @selector(setTextColor:), r293);
    r295 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r293, &local_0xd8);
    r296 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgLeftTimeLbl, @selector(setShadowColor:), r295);
    r297 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgLeftTimeLbl, @selector(setShadowOffset:), r295);
    r298 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgLeftTimeLbl, @selector(setUserInteractionEnabled:), 0);
    r299 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgLeftTimeLbl, @selector(setHidden:), 1);
    r300 = DYMsg(r1, @selector(contentView));
    r301 = DYMsg(r300, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgLeftTimeLbl);
    r302 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl = r302;
    r303 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl, @selector(setFont:), r290);
    r304 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r290, &local_0xd8);
    r305 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl, @selector(setTextColor:), r304);
    r306 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl, @selector(setTextAlignment:), 2);
    r307 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, &local_0xd8);
    r308 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl, @selector(setShadowColor:), r307);
    r309 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl, @selector(setShadowOffset:), r307);
    r310 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl, @selector(setUserInteractionEnabled:), 0);
    r311 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl, @selector(setHidden:), 1);
    r312 = DYMsg(r1, @selector(contentView));
    r313 = DYMsg(r312, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_xProgRightTimeLbl);
    r314 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscGlass = r314;
    r315 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscGlass, @selector(setFrame:), CGRectMake(0.0, 0.0, 38, d3));
    r316 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscGlass, @selector(setHidden:), 1);
    r317 = DYMsg(r1, @selector(contentView));
    r318 = DYMsg(r317, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscGlass);
    r319 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscBtn = r319;
    r320 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscGlass, @selector(bounds));
    r321 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscBtn, @selector(setFrame:), CGRectMake(0.0, 0.0, 38, d3));
    r322 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r323 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscBtn, @selector(setBackgroundColor:), r322);
    r324 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleMusicDiscTap), 64);
    r325 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscGlass, @selector(contentView));
    r326 = DYMsg(r325, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscBtn);
    r327 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 6, 26, 26));
    ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV = r327;
    r328 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV, @selector(layer));
    r329 = DYMsg(r328, @selector(setCornerRadius:), 13);
    r330 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV, @selector(setClipsToBounds:), 1);
    r331 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV, @selector(setContentMode:), 2);
    r332 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, @selector(handleMusicDiscTap));
    r333 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV, @selector(setBackgroundColor:), r332);
    r334 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV, @selector(layer));
    r335 = DYMsg(r334, @selector(setBorderWidth:), 1);
    r336 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r332, @selector(handleMusicDiscTap));
    r337 = DYMsg(r336, @selector(CGColor));
    r338 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV, @selector(layer));
    r339 = DYMsg(r338, @selector(setBorderColor:), r337);
    r340 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV, @selector(setUserInteractionEnabled:), 0);
    r341 = DYMsg(((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicDiscBtn, @selector(addSubview:), ((DIInsHomeReelsPageCell *)(id)DYVal(r1))->_musicCoverIV);
    r342 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r343 = DYMsg(r342, @selector(addObserver:selector:name:object:), r1, @selector(handleRightStackLiveChanged), @"DIInsRightStackLiveDidChangeNotification", 0);
    if (stack_chk_guard != &local_0x98) goto label_0x404e24;
    return r1;

label_0x404e24: ;
    if (w1 != 1) goto label_0x404e84;
    r344 = DYCallSDK(objc_begin_catch, v0);
    r345 = DYCallSDK(objc_end_catch, r344);
    goto label_0x403da4;
    goto label_0x404e64;
    goto label_0x404e64;
    goto label_0x404e70;
    goto label_0x404e64;
    goto label_0x404e64;
    goto label_0x404e64;
    goto label_0x404e64;
    goto label_0x404e64;
    goto label_0x404e64;

label_0x404e64: ;

label_0x404e70: ;
    goto label_0x404e84;
    r346 = __Unwind_Resume(&local_0xc0);

label_0x403da0: ;
label_0x404794: ;
label_0x4047fc: ;
label_0x404e00: ;
label_0x404e84: ;
    return (id)DYVal();
}

// [0x404e88..0x404ec4]
- (void)handleRightStackLiveChanged {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x404ebc;
    r2 = DYMsg(self, @selector(setNeedsLayout));
    DYMsg(self, @selector(layoutIfNeeded));
    return;

label_0x404ebc: ;
    return;
}

// [0x404ec4..0x404f18]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self->_speedProgTimer, @selector(invalidate));
    r4 = DYMsg(self->_xProgTimer, @selector(invalidate));
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeReelsPageCell")), @selector(dealloc));
    return;
}

// [0x404f18..0x4050e4]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x58;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeReelsPageCell")), @selector(prepareForReuse));
    r2 = DYMsg(self, @selector(xProgTimer));
    r3 = DYMsg(r2, @selector(invalidate));
    r4 = DYMsg(self, @selector(setXProgTimer:), 0);
    r5 = DYMsg(self, @selector(xProgFill));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYMsg(self, @selector(mediaContainer));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(sublayers));
    r10 = DYMsg(r9, @selector(copy));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r11) goto label_0x405024;

label_0x404fe0: ;
    if ((*DYVal(v8)) == DYVal(CGRectZero)) goto label_0x404ff0;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg(objc_getClass("AVPlayerLayer"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r13);
    if (!(r14 & 1)) goto label_0x40500c;
    r15 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperlayer));
    if ((0 + 1) < r11) goto label_0x404fe4;
    r16 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r16) goto label_0x404fe0;
    r17 = DYMsg(self, @selector(coverIV));
    r18 = DYMsg(r17, @selector(setImage:), 0);
    r19 = DYMsg(self, @selector(avatarIV));
    r20 = DYMsg(r19, @selector(setImage:), 0);
    r21 = DYMsg(self, @selector(musicCoverIV));
    r22 = DYMsg(r21, @selector(setImage:), 0);
    r23 = DYMsg(self, @selector(setLoadedMusicURL:), 0);
    r24 = DYMsg(self, @selector(setBoundMusicID:), 0);
    r25 = DYMsg(self, @selector(pauseGlassView));
    r26 = DYMsg(r25, @selector(setAlpha:), 0.0);
    r27 = DYMsg(self, @selector(pauseGlassView));
    r28 = DYMsg(r27, @selector(setHidden:), 1);
    r29 = DYMsg(self, @selector(setChromeAlpha:), 1);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4050e0;
    return;

label_0x4050e0: ;

label_0x404fe4: ;
label_0x404ff0: ;
label_0x40500c: ;
label_0x405024: ;
    return;
}

// [0x4050e4..0x4054f4]
- (void)setChromeAlpha:(double)chromeAlpha {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x110, local_0x190, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(avatarIV));
    r2 = DYMsg(self, @selector(authorLbl));
    r3 = DYMsg(self, @selector(verifiedBadgeIV));
    r4 = DYMsg(self, @selector(followGlass));
    r5 = DYMsg(self, @selector(followBtn));
    r6 = DYMsg(self, @selector(musicDiscGlass));
    r7 = DYMsg(self, @selector(dateLbl));
    r8 = DYMsg(self, @selector(noticeLbl));
    r9 = DYMsg(self, @selector(captionLbl));
    r10 = DYMsg(self, @selector(musicLbl));
    r11 = DYMsg(self, @selector(likeBtn));
    r12 = DYMsg(self, @selector(likeLbl));
    r13 = DYMsg(self, @selector(commentBtn));
    r14 = DYMsg(self, @selector(commentLbl));
    r15 = DYMsg(self, @selector(repostBtn));
    r16 = DYMsg(self, @selector(repostLbl));
    r17 = DYMsg(self, @selector(shareBtn));
    r18 = DYMsg(self, @selector(shareLbl));
    r19 = DYMsg(self, @selector(saveBtn));
    r20 = DYMsg(self, @selector(saveLbl));
    r21 = DYMsg(self, @selector(moreBtn));
    r22 = DYMsg(self, @selector(albumPagePill));
    r23 = DYMsg(self, @selector(albumBarContainer));
    r24 = DYMsg(self, @selector(xProgTrack));
    r25 = DYMsg(self, @selector(xProgLeftTimeLbl));
    r26 = DYMsg(self, @selector(xProgRightTimeLbl));
    r27 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x190, 26);
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf0), 16);
    if (!r28) goto label_0x405438;

label_0x405404: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x405414;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x405414: ;
    r30 = DYMsg(v8[0], @selector(setAlpha:), d0);
    if ((0 + 1) < r28) goto label_0x405408;
    r31 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf0), 16);
    if (r31) goto label_0x405404;
    r32 = DYMsg(self, @selector(xPillGlasses));
    r33 = DYMsg(r32, @selector(allValues));
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x110, 16);
    if (!r34) goto label_0x4054ac;

label_0x405478: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x405488;
    r35 = DYCallSDK(objc_enumerationMutation, r33);

label_0x405488: ;
    r36 = DYMsg(v8[0], @selector(setAlpha:), d0);
    if ((0 + 1) < r34) goto label_0x40547c;
    r37 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x110, 16);
    if (r37) goto label_0x405478;
    r38 = hook_or_fn_0x44d0c8(r33, &local_0x90, &local_0x110);
    r39 = DYMsg(self, @selector(bottomGrad));
    r40 = DYMsg(r39, @selector(setOpacity:), &local_0x90);
    if (stack_chk_guard != v8) goto label_0x4054f0;
    return;

label_0x4054f0: ;

label_0x405408: ;
label_0x405438: ;
label_0x40547c: ;
label_0x4054ac: ;
    return;
}

// [0x4054f4..0x405618]
- (void)ensureMusicDiscSpinning {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(musicCoverIV));
    if (!r1) goto label_0x405580;
    r2 = DYMsg(self, @selector(musicDiscGlass));
    r3 = DYMsg(r2, @selector(isHidden));
    if ((r3 & 1)) goto label_0x405580;
    r4 = DYMsg(self, @selector(musicCoverIV));
    r5 = DYMsg(r4, @selector(layer));
    r6 = DYMsg(r5, @selector(animationForKey:), @"dix_home_music_spin");
    if (!r6) goto label_0x405588;

label_0x405580: ;
    return;

label_0x405588: ;
    r7 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r8 = DYMsg(r7, @selector(setFromValue:), 0x8024d0);
    r9 = DYMsg(r7, @selector(setToValue:), @(6.283185307179586));
    r10 = DYMsg(r7, @selector(setDuration:), @(6.283185307179586));
    r11 = DYMsg(r7, @selector(setRepeatCount:), @(6.283185307179586));
    r12 = DYMsg(r7, @selector(setRemovedOnCompletion:), 0);
    r13 = DYMsg(self, @selector(musicCoverIV));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(addAnimation:forKey:), r7, @"dix_home_music_spin");
    return;
}

// [0x405618..0x4056e4]
- (void)handleMusicDiscTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(boundMusicID));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x4056dc;
    r5 = DYMsg(self, @selector(boundMusicID));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://music/detail/%@");
    r7 = DYCallSDK(NSSelectorFromString, @"transferToURLString:", @"snssdk1128://music/detail/%@");
    r8 = DYCallSDK(NSSelectorFromString, @"openURLString:", @"snssdk1128://music/detail/%@");
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x4056d0;
    r9 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r7, @"snssdk1128://music/detail/%@");
    if ((r9 & 1)) goto label_0x4056c8;
    r10 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r8, @"snssdk1128://music/detail/%@");
    if (!(r10 & 1)) goto label_0x4056d0;
    r11 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r8, r6);

label_0x4056d0: ;
    return;

label_0x4056dc: ;
    return;

label_0x4056c8: ;
    return;
}

// [0x4056e4..0x4057ec]
- (id)makeRightBtn:(SEL)makeRightBtn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(objc_getClass("DIHomeUFIButton"), @selector(buttonWithType:), 0);
    r2 = DYMsg(r1, @selector(imageView));
    r3 = DYMsg(r2, @selector(setContentMode:), 1);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setShadowColor:), r5);
    r8 = DYMsg(r1, @selector(layer));
    r9 = DYMsg(r8, @selector(setShadowOpacity:), r5);
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(setShadowRadius:), r5);
    r12 = DYMsg(r1, @selector(layer));
    r13 = DYMsg(r12, @selector(setShadowOffset:), r5);
    r14 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, makeRightBtn, 64);
    r15 = DYMsg(self, @selector(contentView));
    r16 = DYMsg(r15, @selector(addSubview:), r1);
    return r1;
}

// [0x4057ec..0x405900]
- (id)makeRightLbl {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2, v3;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r2 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r3 = DYMsg(r1, @selector(setFont:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r5 = DYMsg(r1, @selector(setTextColor:), r4);
    r6 = DYMsg(r1, @selector(setTextAlignment:), 1);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(r1, @selector(layer));
    r10 = DYMsg(r9, @selector(setShadowColor:), r8);
    r11 = DYMsg(r1, @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowOpacity:), r8);
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setShadowRadius:), r8);
    r15 = DYMsg(r1, @selector(layer));
    r16 = DYMsg(r15, @selector(setShadowOffset:), r8);
    r17 = DYMsg(self, @selector(contentView));
    r18 = DYMsg(r17, @selector(addSubview:), r1);
    return r1;
}

// [0x405900..0x405a08]
- (void)updateAlbumProgressForPage:(NSInteger)updateAlbumProgressForPage total:(NSInteger)total {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2, v3;
    if (total < 2) goto label_0x405a04;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld/%ld");
    r2 = DYMsg(self, @selector(albumPageLbl));
    r3 = DYMsg(r2, @selector(setText:), r1);

label_0x40596c: ;
    r4 = DYMsg(self, @selector(albumBarSegs));
    r5 = DYMsg(r4, @selector(count));
    if (0 >= r5) goto label_0x4059f0;
    if (updateAlbumProgressForPage != 0) goto label_0x4059a8;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x4059b8;
    r7 = DYMsg(r6, @selector(colorWithWhite:alpha:), v2, v3);
    r8 = DYMsg(self, @selector(albumBarSegs));
    r9 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(setBackgroundColor:), r7);
    goto label_0x40596c;

label_0x4059f0: ;

label_0x405a04: ;
    return;

label_0x4059a8: ;
label_0x4059b8: ;
    return;
}

// [0x405a08..0x405ea0]
- (void)configureWithItem:(id)item {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(setItem:), item);
    r2 = DYMsg(self, @selector(pauseGlassView));
    r3 = DYMsg(r2, @selector(setAlpha:), 0.0);
    r4 = DYMsg(self, @selector(pauseGlassView));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    r6 = DYMsg(self, @selector(setChromeAlpha:), 1);
    r7 = DYMsg(self, @selector(avatarIV));
    r8 = DYMsg(item, @selector(authorAvatarURLs));
    r9 = hook_or_fn_0x3f9028(r7, r8, 1);
    r10 = DYMsg(item, @selector(authorName));
    r11 = DYMsg(self, @selector(authorLbl));
    r12 = DYMsg(r11, @selector(setText:), r10);
    r13 = DYMsg(item, @selector(musicText));
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"♫  %@");
    r15 = DYMsg(self, @selector(musicLbl));
    r16 = DYMsg(r15, @selector(setText:), r14);
    r17 = DYMsg(self, @selector(albumSV));
    r18 = DYMsg(r17, @selector(subviews));
    r19 = DYMsg(r18, @selector(copy));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (!r20) goto label_0x405b94;

label_0x405b64: ;
    if ((*DYVal(v8)) == (*((r13 == 0) ? DYVal(@"" ) : DYVal(r13)))) goto label_0x405b74;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x405b74: ;
    r22 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r20) goto label_0x405b68;
    r23 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (r23) goto label_0x405b64;
    r24 = DYMsg(self, @selector(albumBarSegs));
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r25) goto label_0x405be8;

label_0x405bb8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x405bc8;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x405bc8: ;
    r27 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r25) goto label_0x405bbc;
    r28 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r28) goto label_0x405bb8;
    r29 = DYMsg(self, @selector(albumBarSegs));
    r30 = DYMsg(r29, @selector(removeAllObjects));
    r31 = DYMsg(item, @selector(isAlbum));
    if (!r31) goto label_0x405db8;
    r32 = DYMsg(item, @selector(albumImageURLGroups));
    r33 = DYMsg(r32, @selector(count));
    if (r33 < 2) goto label_0x405db8;
    r34 = DYMsg(item, @selector(albumImageURLGroups));
    r35 = DYMsg(r34, @selector(count));
    r36 = DYMsg(self, @selector(coverIV));
    r37 = DYMsg(r36, @selector(setHidden:), 1);
    r38 = DYMsg(self, @selector(albumSV));
    r39 = DYMsg(r38, @selector(setHidden:), 0);
    r40 = DYMsg(self, @selector(albumSV));
    r41 = DYMsg(r40, @selector(setContentOffset:), 0);
    r42 = DYMsg(self, @selector(albumPagePill));
    r43 = DYMsg(r42, @selector(setHidden:), 0);
    r44 = DYMsg(self, @selector(albumBarContainer));
    r45 = DYMsg(r44, @selector(setHidden:), 0);
    if (!r35) goto label_0x405dac;

label_0x405cd8: ;
    r46 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    r47 = DYMsg(r46, @selector(setTag:), (0 + 0x258));
    r48 = DYMsg(r46, @selector(setContentMode:), 1);
    r49 = DYMsg(item, @selector(albumImageURLGroups));
    r50 = DYMsg(r49, @selector(objectAtIndexedSubscript:), 0);
    r51 = hook_or_fn_0x3f9028(r46, r50, 0);
    r52 = DYMsg(self, @selector(albumSV));
    r53 = DYMsg(r52, @selector(addSubview:), r46);
    r54 = DYMsg(objc_getClass("UIView"), @selector(new));
    r55 = DYMsg(r54, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 1.5);
    r57 = DYMsg(self, @selector(albumBarContainer));
    r58 = DYMsg(r57, @selector(addSubview:), r54);
    r59 = DYMsg(self, @selector(albumBarSegs));
    r60 = DYMsg(r59, @selector(addObject:), r54);
    if ((r35 - 1)) goto label_0x405cd8;
    r61 = DYMsg(self, @selector(updateAlbumProgressForPage:total:), 0, r35);
    goto label_0x405e78;

label_0x405db8: ;
    r62 = DYMsg(self, @selector(coverIV));
    r63 = DYMsg(r62, @selector(setHidden:), 0);
    r64 = DYMsg(self, @selector(albumSV));
    r65 = DYMsg(r64, @selector(setHidden:), 1);
    r66 = DYMsg(self, @selector(albumPagePill));
    r67 = DYMsg(r66, @selector(setHidden:), 1);
    r68 = DYMsg(self, @selector(albumBarContainer));
    r69 = DYMsg(r68, @selector(setHidden:), 1);
    r70 = DYMsg(item, @selector(mediaAspectRatio));
    r71 = DYMsg(self, @selector(coverIV));
    r72 = DYMsg(r71, @selector(setContentMode:), ((d0 > 0.72) ? 2 : (0 + 1)));
    r73 = DYMsg(self, @selector(coverIV));
    r74 = DYMsg(item, @selector(coverURLs));
    r75 = hook_or_fn_0x3f9028(r73, r74, ((d0 > 0.72) ? 2 : (0 + 1)));

label_0x405e78: ;
    r76 = DYMsg(self, @selector(refreshControls));
    r77 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x405e9c;
    return;

label_0x405e9c: ;

label_0x405b68: ;
label_0x405b94: ;
label_0x405bbc: ;
label_0x405be8: ;
label_0x405dac: ;
    return;
}

// [0x405ea0..0x407a08] // Keys: DYInsProgressHide, DYInsProgressTimeStyle, DYInsXStyleHideActionComment, DYInsXStyleHideActionFavorite
- (void)refreshControls {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388;
    DYVal local_0x28, local_0x50;
    DYVal v0, v2, v29, v3, v30, v4, v5, w1;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40799c;
    r2 = hook_or_fn_0x44d0c8(r1, v30);
    r3 = DYMsg(self, @selector(followBtn));
    r4 = DYMsg(self, @selector(item));
    r5 = DYMsg(r4, @selector(isFollowed));
    r6 = DYMsg(r3, @selector(setTitle:forState:), ((r5 != 0) ? DYVal(@"已关注" ) : DYVal(@"关注")), 0);
    r7 = DYMsg(self, @selector(followBtn));
    if (!r2) goto label_0x405f70;
    r8 = DYMsg(self, @selector(item));
    r9 = DYMsg(r8, @selector(isFollowed));
    if (!r9) goto label_0x405f70;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((r5 != 0) ? DYVal(@"已关注" ) : DYVal(@"关注")), 0);
    goto label_0x405f8c;

label_0x405f70: ;
    r11 = DYMsg(r10[0xbb0], @selector(whiteColor));

label_0x405f8c: ;
    r12 = DYMsg(r7, @selector(setTitleColor:forState:), r11, 0);
    if (!1) goto label_0x405f9c;

label_0x405f9c: ;
    if (!0) goto label_0x405fa4;

label_0x405fa4: ;
    if (!r2) goto label_0x405fd8;
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x40603c;
    r14 = DYMsg(self, @selector(item));
    r15 = DYMsg(r14, @selector(isFollowed));
    if (!r15) goto label_0x406024;
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x40603c;

label_0x406024: ;
    r17 = DYMsg(v0, @selector(clearColor));

label_0x40603c: ;
    r18 = DYMsg(self, @selector(followBtn));
    r19 = DYMsg(r18, @selector(setBackgroundColor:), r17);
    if (!1) goto label_0x40605c;

label_0x40605c: ;
    if (!0) goto label_0x406064;
    r20 = DYMsg(self, @selector(item));
    r21 = DYMsg(r20, @selector(itemID));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x4060c4;
    r23 = DYMsg(self, @selector(item));
    r24 = DYMsg(r23, @selector(itemID));
    r25 = hook_or_fn_0x444e6c(r24);
    goto label_0x4060c8;

label_0x4060c4: ;

label_0x4060c8: ;
    if (!r2) goto label_0x4061e8;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r29 = DYMsg(self, @selector(item));
    r30 = DYMsg(r29, @selector(isLiked));
    if (!r30) goto label_0x406268;
    r31 = hook_or_fn_0x45ed8c(r30);
    if (!(r31 & 1)) goto label_0x406268;
    r32 = DYMsg(self, @selector(item));
    r33 = DYMsg(r32, @selector(likedPresetIdx));
    if (((r33 >> 63) & 1)) goto label_0x40626c;
    r34 = DYMsg(self, @selector(item));
    r35 = DYMsg(r34, @selector(likedPresetIdx));
    r36 = hook_or_fn_0x41b500(r35);
    if (!r36) goto label_0x40626c;
    r37 = DYMsg(r36, @selector(imageWithRenderingMode:), 1);
    if (!r37) goto label_0x40626c;
    goto label_0x40629c;

label_0x4061e8: ;
    r38 = DYMsg(self, @selector(item));
    r39 = DYMsg(r38, @selector(isLiked));
    if (!r39) goto label_0x406528;
    r40 = hook_or_fn_0x45ed8c(r38);
    if (!r40) goto label_0x40655c;
    r41 = DYMsg(self, @selector(item));
    r42 = DYMsg(r41, @selector(likedPresetIdx));
    if (((r42 >> 63) & 1)) goto label_0x40655c;
    r43 = DYMsg(self, @selector(item));
    r44 = DYMsg(r43, @selector(likedPresetIdx));
    r45 = hook_or_fn_0x41b500(r44);
    goto label_0x40657c;

label_0x40626c: ;
    r46 = DYMsg(self, @selector(item));
    r47 = DYMsg(r46, @selector(isLiked));
    r48 = hook_or_fn_0x4acdec(@"like", r47);

label_0x40629c: ;
    r49 = DYMsg(self, @selector(likeBtn));
    r50 = DYMsg(r49, @selector(setImage:forState:), r48, 0);
    r51 = DYMsg(self, @selector(item));
    r52 = DYMsg(r51, @selector(isLiked));
    r53 = DYMsg(self, @selector(likeBtn));
    r54 = DYMsg(r53, @selector(setTintColor:), ((r52 != 0) ? DYVal(r43 ) : DYVal(r45)));
    r55 = DYMsg(self, @selector(item));
    r56 = DYMsg(r55, @selector(isLiked));
    r57 = DYMsg(self, @selector(likeLbl));
    r58 = DYMsg(r57, @selector(setTextColor:), ((r56 != 0) ? DYVal(r43 ) : DYVal(r45)));
    r59 = DYMsg(self, @selector(commentBtn));
    r60 = hook_or_fn_0x4acdec(@"comment", 0, ((r56 != 0) ? DYVal(r43 ) : DYVal(r45)), 0);
    r61 = DYMsg(r59, @selector(setImage:forState:), r60, 0);
    r62 = DYMsg(self, @selector(commentBtn));
    r63 = DYMsg(r62, @selector(setTintColor:), r45);
    r64 = DYMsg(self, @selector(commentLbl));
    r65 = DYMsg(r64, @selector(setTextColor:), r45);
    r66 = DYMsg(self, @selector(saveBtn));
    r67 = DYMsg(self, @selector(item));
    r68 = DYMsg(r67, @selector(isCollected));
    r69 = hook_or_fn_0x4acdec(@"fav", r68, r45, 0);
    r70 = DYMsg(r66, @selector(setImage:forState:), r69, 0);
    r71 = DYMsg(self, @selector(item));
    r72 = DYMsg(r71, @selector(isCollected));
    r73 = DYMsg(self, @selector(saveBtn));
    r74 = DYMsg(r73, @selector(setTintColor:), ((r72 != 0) ? DYVal(r28 ) : DYVal(r45)));
    r75 = DYMsg(self, @selector(item));
    r76 = DYMsg(r75, @selector(isCollected));
    r77 = DYMsg(self, @selector(saveLbl));
    r78 = DYMsg(r77, @selector(setTextColor:), ((r76 != 0) ? DYVal(r28 ) : DYVal(r45)));
    r79 = DYMsg(self, @selector(shareBtn));
    r80 = hook_or_fn_0x4acdec(@"share", 0, ((r76 != 0) ? DYVal(r28 ) : DYVal(r45)), 0);
    r81 = DYMsg(r79, @selector(setImage:forState:), r80, 0);
    r82 = DYMsg(self, @selector(shareBtn));
    r83 = DYMsg(r82, @selector(setTintColor:), r45);
    r84 = DYMsg(self, @selector(shareLbl));
    r85 = DYMsg(r84, @selector(setTextColor:), r45);
    r86 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r87 = DYMsg(r86, @selector(boolForKey:), @"DYInsXStyleHideActionLike");
    goto label_0x40678c;

label_0x406528: ;
    r88 = DYMsg(self, @selector(likeBtn));
    r89 = hook_or_fn_0x41b9b8(0, 0);
    goto label_0x406594;
    r90 = hook_or_fn_0x41b9b8(0, 1, r89);
    r91 = DYMsg(self, @selector(likeBtn));
    r92 = DYMsg(r91, @selector(setImage:forState:), r90, 0);
    r93 = DYMsg(self, @selector(commentBtn));
    r94 = hook_or_fn_0x41b9b8(1, 0, r90, 0);
    r95 = DYMsg(r93, @selector(setImage:forState:), r94, 0);
    r96 = DYMsg(self, @selector(repostBtn));
    r97 = hook_or_fn_0x41b9b8(4, 0, r94, 0);
    r98 = DYMsg(r96, @selector(setImage:forState:), r97, 0);
    r99 = DYMsg(self, @selector(shareBtn));
    r100 = hook_or_fn_0x41b9b8(3, 0, r97, 0);
    r101 = DYMsg(r99, @selector(setImage:forState:), r100, 0);
    r102 = DYMsg(self, @selector(saveBtn));
    r103 = DYMsg(self, @selector(item));
    r104 = DYMsg(r103, @selector(isCollected));
    r105 = hook_or_fn_0x41b9b8(2, r104, r100, 0);
    r106 = DYMsg(r102, @selector(setImage:forState:), r105, 0);
    r107 = DYMsg(self, @selector(moreBtn));
    r108 = hook_or_fn_0x41b9b8(5, 0, r105, 0);
    r109 = DYMsg(r107, @selector(setImage:forState:), r108, 0);
    r110 = DYMsg(r48[0xbb0], @selector(whiteColor));
    r111 = DYMsg(self, @selector(likeLbl));
    r112 = DYMsg(r111, @selector(setTextColor:), r110);
    r113 = DYMsg(r48[0xbb0], @selector(whiteColor));
    r114 = DYMsg(self, @selector(commentLbl));
    r115 = DYMsg(r114, @selector(setTextColor:), r113);
    r116 = DYMsg(r48[0xbb0], @selector(whiteColor));
    r117 = DYMsg(self, @selector(saveLbl));
    r118 = DYMsg(r117, @selector(setTextColor:), r116);
    r119 = DYMsg(r48[0xbb0], @selector(whiteColor));
    r120 = DYMsg(self, @selector(shareLbl));
    r121 = DYMsg(r120, @selector(setTextColor:), r119);
    r122 = hook_or_fn_0x45ef98(r119, 0, r119, 0);

label_0x40678c: ;
    r123 = DYMsg(self, @selector(likeLbl));
    r124 = DYMsg(r123, @selector(setHidden:), r122);
    r125 = DYMsg(self, @selector(likeBtn));
    r126 = DYMsg(r125, @selector(setHidden:), r122);
    if (!r2) goto label_0x4067f0;
    r127 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r128 = DYMsg(r127, @selector(boolForKey:), @"DYInsXStyleHideActionComment");
    goto label_0x4067f8;

label_0x4067f0: ;
    r129 = hook_or_fn_0x45efc0();

label_0x4067f8: ;
    r130 = DYMsg(self, @selector(commentLbl));
    r131 = DYMsg(r130, @selector(setHidden:), r129);
    r132 = DYMsg(self, @selector(commentBtn));
    r133 = DYMsg(r132, @selector(setHidden:), r129);
    if (!r2) goto label_0x406834;

label_0x406834: ;
    r134 = DYMsg(self, @selector(speedProgTimer));
    r135 = DYMsg(r134, @selector(invalidate));
    r136 = DYMsg(self, @selector(setSpeedProgTimer:), 0);
    r137 = DYMsg(self, @selector(setSpeedLocked:), 0);
    r138 = DYMsg(self, @selector(setSpeedLockArmed:), 0);
    r139 = DYMsg(self, @selector(speedPill));
    r140 = DYMsg(r139, @selector(setHidden:), 1);
    r141 = DYMsg(self, @selector(speedPill));
    r142 = DYMsg(r141, @selector(setAlpha:), 0.0);
    r143 = DYMsg(self, @selector(speedProgressWrap));
    r144 = DYMsg(r143, @selector(setHidden:), 1);
    r145 = DYMsg(self, @selector(speedProgressWrap));
    r146 = DYMsg(r145, @selector(setAlpha:), 0.0);
    r147 = DYMsg(self, @selector(setChromeHiddenForSpeed:animated:), 0, 0);
    if (!(r2 & 1)) goto label_0x406928;
    r148 = DYMsg(self, @selector(repostLbl));
    r149 = DYMsg(r148, @selector(setHidden:), 1);
    r150 = DYMsg(self, @selector(repostBtn));
    r151 = DYMsg(r150, @selector(setHidden:), 1);
    r152 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r153 = DYMsg(r152, @selector(boolForKey:), @"DYInsXStyleHideActionShare");
    goto label_0x406968;

label_0x406928: ;
    r154 = hook_or_fn_0x45efe8();
    r155 = DYMsg(self, @selector(repostLbl));
    r156 = DYMsg(r155, @selector(setHidden:), r154);
    r157 = DYMsg(self, @selector(repostBtn));
    r158 = DYMsg(r157, @selector(setHidden:), r154);
    r159 = hook_or_fn_0x45f010(r155, r154);

label_0x406968: ;
    r160 = DYMsg(self, @selector(shareLbl));
    r161 = DYMsg(r160, @selector(setHidden:), r159);
    r162 = DYMsg(self, @selector(shareBtn));
    r163 = DYMsg(r162, @selector(setHidden:), r159);
    if (!r2) goto label_0x4069cc;
    r164 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r165 = DYMsg(r164, @selector(boolForKey:), @"DYInsXStyleHideActionFavorite");
    goto label_0x4069d4;

label_0x4069cc: ;
    r166 = hook_or_fn_0x45f038();

label_0x4069d4: ;
    r167 = DYMsg(self, @selector(saveBtn));
    r168 = DYMsg(r167, @selector(setHidden:), r166);
    if (!r2) goto label_0x406a10;
    r169 = DYMsg(self, @selector(moreBtn));
    r170 = DYMsg(r169, @selector(setHidden:), 1);
    goto label_0x406a78;

label_0x406a10: ;
    r171 = hook_or_fn_0x45f060();
    r172 = DYMsg(self, @selector(moreBtn));
    r173 = DYMsg(r172, @selector(setHidden:), r171);
    r174 = hook_or_fn_0x3bdcf8(r172, r171);
    if (!r174) goto label_0x406a78;
    r175 = DYMsg(self, @selector(enhancedMoreBtn));
    r176 = DYMsg(r175, @selector(setHidden:), 0);
    r177 = hook_or_fn_0x3bc848(r175, 0);
    r178 = hook_or_fn_0x3bc7a4(r177, 0);
    if (!r178) goto label_0x406a90;
    goto label_0x406aa4;

label_0x406a78: ;
    r179 = DYMsg(self, @selector(enhancedMoreBtn));
    r180 = DYMsg(r179, @selector(setHidden:), 1);
    goto label_0x406bec;

label_0x406a90: ;
    r181 = hook_or_fn_0x3bc870();
    r182 = DYMsg(self, @selector(enhancedMoreIconIV));
    r183 = DYMsg(r182, @selector(setImage:), r181);
    r184 = DYMsg(self, @selector(enhancedMoreIconIV));
    r185 = DYMsg(r184, @selector(setFrame:), CGRectMake(8, 14, 28, 0.0));
    r186 = DYMsg(self, @selector(enhancedMoreIconIV));
    r187 = DYMsg(r186, @selector(setContentMode:), ((r177 != 0) ? 1 : (1 + 1)));
    r188 = DYMsg(self, @selector(enhancedMoreIconIV));
    r189 = DYMsg(r188, @selector(layer));
    r190 = DYMsg(r189, @selector(setCornerRadius:), 8);
    r191 = DYMsg(self, @selector(enhancedMoreIconIV));
    r192 = DYMsg(r191, @selector(setClipsToBounds:), ((r177 != 0) ? 1 : (1 + 1)));
    r193 = hook_or_fn_0x3bc6bc(r191, ((r177 != 0) ? 1 : (1 + 1)));
    r194 = DYCallSDK(CGAffineTransformMakeScale, r193, ((r177 != 0) ? 1 : (1 + 1)));
    r195 = DYMsg(self, @selector(enhancedMoreBtn));
    r196 = DYMsg(r195, @selector(setTransform:), &local_0x50);
    r197 = hook_or_fn_0x3bc730(r195, &local_0x50);
    r198 = DYMsg(self, @selector(enhancedMoreBtn));
    r199 = DYMsg(r198, @selector(setAlpha:), (v29 - 0xa0)[0x20]);
    r200 = DYMsg(self, @selector(item));
    r201 = DYMsg(r200, @selector(diggCount));
    r202 = hook_or_fn_0x3f5154(r201, &local_0x50);
    r203 = DYMsg(self, @selector(likeLbl));
    r204 = DYMsg(r203, @selector(setText:), r202);
    r205 = DYMsg(self, @selector(item));
    r206 = DYMsg(r205, @selector(commentCount));
    r207 = hook_or_fn_0x3f5154(r206, r202);
    r208 = DYMsg(self, @selector(commentLbl));
    r209 = DYMsg(r208, @selector(setText:), r207);
    r210 = hook_or_fn_0x45ee1c(r205, r207);
    if (!r210) goto label_0x406ca4;
    r211 = DYMsg(self, @selector(item));
    r212 = DYMsg(r211, @selector(repostCount));
    goto label_0x406ca8;

label_0x406ca4: ;

label_0x406ca8: ;
    r213 = hook_or_fn_0x3f5154(0);
    r214 = DYMsg(self, @selector(repostLbl));
    r215 = DYMsg(r214, @selector(setText:), r213);
    r216 = DYMsg(self, @selector(item));
    r217 = DYMsg(r216, @selector(shareCount));
    r218 = hook_or_fn_0x3f5154(r217, r213);
    r219 = DYMsg(self, @selector(shareLbl));
    r220 = DYMsg(r219, @selector(setText:), r218);
    r221 = DYMsg(self, @selector(item));
    r222 = DYMsg(r221, @selector(rawAwemeModel));
    if (!r222) goto label_0x406d8c;
    r223 = DYMsg(self, @selector(item));
    r224 = DYMsg(r223, @selector(rawAwemeModel));
    r225 = DYMsg(r224, @selector(valueForKey:), @"statistics");
    goto label_0x406d90;

label_0x406d8c: ;
    if (!0) goto label_0x406e58;
    r226 = DYMsg(0, @selector(valueForKey:), @"collectCount");
    r227 = DYCallSDK(objc_opt_respondsToSelector, r226, @selector(longLongValue), @"collectCount");
    if (!(r227 & 1)) goto label_0x406dd8;
    r228 = DYMsg(r226, @selector(longLongValue));
    if (r228 <= 0) goto label_0x406ddc;
    goto label_0x406e0c;

label_0x406dd8: ;

label_0x406ddc: ;
    r229 = DYMsg(0, @selector(valueForKey:), @"favoriteCount");
    r230 = DYCallSDK(objc_opt_respondsToSelector, r229, @selector(longLongValue), @"favoriteCount");
    if (!(r230 & 1)) goto label_0x406e08;
    r231 = DYMsg(r229, @selector(longLongValue));
    if (r231 <= 0) goto label_0x406e58;
    r232 = hook_or_fn_0x3f5154(r231, @selector(longLongValue), @"favoriteCount");
    goto label_0x406e5c;
    goto label_0x406e40;
    goto label_0x406e40;
    if (@selector(longLongValue) != 1) goto label_0x4079c8;
    r233 = DYCallSDK(objc_begin_catch, r232, @selector(longLongValue), @"favoriteCount");
    r234 = DYCallSDK(objc_end_catch, r233, @selector(longLongValue), @"favoriteCount");

label_0x406e5c: ;
    r235 = DYMsg(self, @selector(saveLbl));
    r236 = DYMsg(r235, @selector(setText:), @"");
    if (!r2) goto label_0x406e9c;
    r237 = DYMsg(self, @selector(saveBtn));
    r238 = DYMsg(r237, @selector(isHidden));
    if (!(r238 & 1)) goto label_0x406ea4;
    goto label_0x406eb0;

label_0x406e9c: ;
    goto label_0x406eb0;
    r239 = DYMsg(@"", @selector(length));

label_0x406eb0: ;
    r240 = DYMsg(self, @selector(saveLbl));
    r241 = DYMsg(r240, @selector(setHidden:), (r239 == 0));
    if (!r2) goto label_0x406ed8;

label_0x406ed8: ;
    r242 = DYMsg(self, @selector(item));
    r243 = DYMsg(r242, @selector(createTime));
    r244 = DYMsg(self, @selector(item));
    r245 = DYMsg(r244, @selector(ipLocation));
    r246 = DYMsg(self, @selector(item));
    r247 = DYMsg(r246, @selector(cityCode));
    r248 = DYMsg(self, @selector(item));
    r249 = DYMsg(r248, @selector(region));
    r250 = hook_or_fn_0x45d314(r243, r245, r247, r249);
    r251 = DYMsg(r250, @selector(length));
    if (!r251) goto label_0x406f94;
    goto label_0x406fd0;

label_0x406f94: ;
    r252 = DYMsg(self, @selector(item));
    r253 = DYMsg(r252, @selector(formattedTime));

label_0x406fd0: ;
    r254 = DYMsg(self, @selector(item));
    r255 = DYMsg(r254, @selector(isVerified));
    r256 = DYMsg(self, @selector(item));
    r257 = DYMsg(r256, @selector(rawAuthorModel));
    if (!r257) goto label_0x407020;
    goto label_0x4070a0;

label_0x407020: ;
    r258 = DYMsg(self, @selector(item));
    r259 = DYMsg(r258, @selector(rawAwemeModel));
    if (!r259) goto label_0x407094;
    r260 = DYMsg(self, @selector(item));
    r261 = DYMsg(r260, @selector(rawAwemeModel));
    r262 = DYMsg(r261, @selector(valueForKey:), @"author");
    goto label_0x407098;

label_0x407094: ;
    if (!0) goto label_0x407220;
    if (!r2) goto label_0x40714c;
    r263 = DYMsg(0, @selector(valueForKey:), @"uniqueID");
    r264 = DYMsg(objc_getClass("NSString"), @selector(class));
    r265 = DYCallSDK(objc_opt_isKindOfClass, r263, r264, @"uniqueID");
    if (!(r265 & 1)) goto label_0x4070f8;
    r266 = DYMsg(r263, @selector(length));
    if (!r266) goto label_0x4070f8;
    r267 = DYMsg(r263, @selector(length));
    if (r267) goto label_0x407148;
    r268 = DYMsg(0, @selector(valueForKey:), @"shortID");
    r269 = DYMsg(objc_getClass("NSString"), @selector(class));
    r270 = DYCallSDK(objc_opt_isKindOfClass, r268, r269, @"shortID");
    if (!(r270 & 1)) goto label_0x407144;
    r271 = DYMsg(r268, @selector(length));
    if (!r271) goto label_0x407144;

label_0x40714c: ;
    if (!(r255 & 1)) goto label_0x407158;
    goto label_0x407220;

label_0x407158: ;
    r272 = DYMsg(0, @selector(valueForKey:), @"customVerify");
    r273 = DYMsg(0, @selector(valueForKey:), @"enterpriseVerifyReason");
    r274 = DYMsg(0, @selector(valueForKey:), @"verificationType");
    r275 = DYMsg(objc_getClass("NSString"), @selector(class));
    r276 = DYCallSDK(objc_opt_isKindOfClass, r272, r275, @"verificationType");
    if (!(r276 & 1)) goto label_0x4071cc;
    r277 = DYMsg(r272, @selector(length));
    if (r277) goto label_0x407208;

label_0x4071cc: ;
    r278 = DYMsg(objc_getClass("NSString"), @selector(class));
    r279 = DYCallSDK(objc_opt_isKindOfClass, r273, r278);
    if (!(r279 & 1)) goto label_0x4071e8;
    r280 = DYMsg(r273, @selector(length));
    if (r280) goto label_0x407208;

label_0x4071e8: ;
    r281 = DYCallSDK(objc_opt_respondsToSelector, r274, @selector(integerValue));
    if (!(r281 & 1)) goto label_0x407210;
    r282 = DYMsg(r274, @selector(integerValue));
    if (r282 < 1) goto label_0x407210;

label_0x407208: ;
    goto label_0x407214;

label_0x407210: ;

label_0x407224: ;
    r283 = hook_or_fn_0x4a1678();
    r284 = DYMsg(self, @selector(verifiedBadgeIV));
    r285 = DYMsg(r284, @selector(setImage:), r283);
    if (!0) goto label_0x407260;
    r286 = hook_or_fn_0x4a15dc(r283, r283);
    goto label_0x407264;

label_0x407260: ;

label_0x407264: ;
    r287 = DYMsg(self, @selector(verifiedBadgeIV));
    r288 = DYMsg(r287, @selector(setHidden:), 1);
    if (!r2) goto label_0x4072ac;
    r289 = DYMsg(r268, @selector(length));
    if (!r289) goto label_0x4072c0;
    r290 = DYMsg(((r253 == 0) ? DYVal(@"" ) : DYVal(r253)), @selector(length));
    if (!r290) goto label_0x4072c0;
    goto label_0x4072d8;

label_0x4072ac: ;
    r291 = hook_or_fn_0x45d250();
    if (!r291) goto label_0x4073dc;
    r292 = DYMsg(((r253 == 0) ? DYVal(@"" ) : DYVal(r253)), @selector(length));
    goto label_0x4073e0;
    r293 = DYMsg((r292 != 0), @selector(length));
    if (!r293) goto label_0x4079a4;

label_0x4072d8: ;
    r294 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r295 = DYMsg(r294, @selector(length));
    r296 = DYMsg(self, @selector(dateLbl));
    r297 = DYMsg(r296, @selector(setHidden:), (r295 == 0));
    r298 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), (r295 == 0), v3);
    r299 = DYMsg(self, @selector(dateLbl));
    r300 = DYMsg(r299, @selector(setFont:), r298);
    r301 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r298, v3);
    r302 = DYMsg(self, @selector(dateLbl));
    r303 = DYMsg(r302, @selector(setTextColor:), r301);
    r304 = DYMsg(r294, @selector(length));
    if (!r304) goto label_0x40754c;
    r305 = DYMsg(self, @selector(dateLbl));
    r306 = DYMsg(r305, @selector(font));
    r307 = DYMsg(self, @selector(dateLbl));
    r308 = DYMsg(r307, @selector(textColor));
    r309 = hook_or_fn_0x45e488(r294, r306, r308);
    goto label_0x407550;

label_0x4073dc: ;

label_0x4073e0: ;
    r310 = DYMsg(self, @selector(dateLbl));
    r311 = DYMsg(r310, @selector(setHidden:), r294);
    r312 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r294, v3);
    r313 = DYMsg(self, @selector(dateLbl));
    r314 = DYMsg(r313, @selector(setFont:), r312);
    r315 = DYMsg(r305[0xbb0], @selector(colorWithWhite:alpha:), r312, v3);
    r316 = DYMsg(self, @selector(dateLbl));
    r317 = DYMsg(r316, @selector(setTextColor:), r315);
    if ((r294 & 1)) goto label_0x4074cc;
    r318 = DYMsg(self, @selector(dateLbl));
    r319 = DYMsg(r318, @selector(font));
    r320 = DYMsg(self, @selector(dateLbl));
    r321 = DYMsg(r320, @selector(textColor));
    r322 = hook_or_fn_0x45e488(((r253 == 0) ? DYVal(@"" ) : DYVal(r253)), r319, r321);
    goto label_0x4074d0;

label_0x4074cc: ;

label_0x4074d0: ;
    r323 = DYMsg(self, @selector(dateLbl));
    r324 = DYMsg(r323, @selector(setAttributedText:), 0);
    if (!0) goto label_0x407504;

label_0x407504: ;
    r325 = hook_or_fn_0x45cce4();
    if (!r325) goto label_0x40753c;
    r326 = DYMsg(self, @selector(item));
    r327 = DYMsg(r326, @selector(riskNoticeText));
    r328 = DYMsg(r327, @selector(length));
    goto label_0x407588;

label_0x40753c: ;
    goto label_0x4075a0;

label_0x40754c: ;

label_0x407550: ;
    r329 = DYMsg(self, @selector(dateLbl));
    r330 = DYMsg(r329, @selector(setAttributedText:), 0);
    if (!0) goto label_0x407594;

label_0x407588: ;
    goto label_0x40759c;

label_0x407594: ;

label_0x4075a0: ;
    r331 = DYMsg(self, @selector(noticeLbl));
    r332 = DYMsg(r331, @selector(setHidden:), 0);
    if ((0 & 1)) goto label_0x407604;
    r333 = hook_or_fn_0x45cd30(r331, 0);
    if (!(r333 & 1)) goto label_0x407604;
    r334 = DYMsg(self, @selector(item));
    r335 = DYMsg(r334, @selector(riskNoticeText));
    r336 = hook_or_fn_0x45cd7c(r335, 0);
    goto label_0x407630;

label_0x407604: ;
    r337 = DYMsg(self, @selector(item));
    r338 = DYMsg(r337, @selector(riskNoticeText));
    r339 = DYMsg(self, @selector(noticeLbl));
    r340 = DYMsg(r339, @selector(setText:), ((0 != 0) ? ((r338 == 0) ? DYVal(@"" ) : DYVal(r338)) : @""));
    if ((1 & 1)) goto label_0x40769c;
    r341 = hook_or_fn_0x45c7b8(r339, ((0 != 0) ? ((r338 == 0) ? DYVal(@"" ) : DYVal(r338)) : @""));
    if (!r341) goto label_0x40769c;
    r342 = DYMsg(self, @selector(item));
    r343 = DYMsg(r342, @selector(musicText));
    r344 = DYMsg(r343, @selector(length));
    goto label_0x4076a0;

label_0x40769c: ;

label_0x4076a0: ;
    r345 = DYMsg(self, @selector(musicLbl));
    r346 = DYMsg(r345, @selector(setHidden:), 1);
    r347 = DYMsg(self, @selector(contentView));
    r348 = DYMsg(r347, @selector(bounds));
    r349 = DYCallSDK(CGRectGetWidth, r348, 1);
    if (d0 > 80) goto label_0x4076fc;
    r350 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r351 = DYMsg(r350, @selector(bounds));
    goto label_0x407718;

label_0x4076fc: ;
    r352 = DYMsg(self, @selector(contentView));
    r353 = DYMsg(r352, @selector(bounds));
    r354 = DYCallSDK(CGRectGetWidth, r353);
    r355 = DYMsg(self, @selector(item));
    r356 = DYMsg(r355, @selector(captionText));
    r357 = DYMsg(r356, @selector(length));
    r358 = DYMsg(self, @selector(captionLbl));
    r359 = DYMsg(r358, @selector(setHidden:), (r357 == 0));
    r360 = DYMsg(self, @selector(item));
    r361 = DYMsg(r360, @selector(captionExpanded));
    r362 = DYMsg(self, @selector(captionLbl));
    r363 = DYMsg(r362, @selector(setNumberOfLines:), ((r361 != 0) ? 0 : ((r2 == 0) ? 1 : (1 + 1))));
    r364 = DYMsg(self, @selector(captionLbl));
    r365 = DYMsg(r364, @selector(setLineBreakMode:), 0);
    r366 = DYMsg(self, @selector(item));
    r367 = DYMsg(objc_getClass("DIInsHomePostCell"), @selector(attributedCaptionForItem:dark:maxWidth:), r366, 1, v4);
    r368 = DYMsg(self, @selector(captionLbl));
    r369 = DYMsg(r368, @selector(setAttributedText:), r367);
    r370 = DYMsg(self, @selector(contentView));
    r371 = DYMsg(self, @selector(item));
    r372 = DYMsg(r371, @selector(itemID));
    r373 = hook_or_fn_0x44952c(r370, r372, r367, 1);
    r374 = DYMsg(self, @selector(xProgTimer));
    r375 = DYMsg(r374, @selector(invalidate));
    r376 = DYMsg(self, @selector(setXProgTimer:), 0);
    r377 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r378 = DYMsg(r377, @selector(integerForKey:), @"DYInsProgressTimeStyle");
    if (((r378 <= 0) ? r2 : (0 + 1)) != 1) goto label_0x40798c;
    r379 = DYMsg(self, @selector(item));
    r380 = DYMsg(r379, @selector(isAlbum));
    if (!r380) goto label_0x4078fc;
    goto label_0x40798c;

label_0x4078fc: ;
    r381 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r382 = DYMsg(r381, @selector(integerForKey:), @"DYInsProgressHide");
    if (r382) goto label_0x40798c;
    *&local_0x50 = /* weak */ self;
    r383 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x28, v4);
    r384 = DYMsg(self, @selector(setXProgTimer:), r383);

label_0x40799c: ;
    return;
    r385 = DYMsg(((r338 == 0) ? DYVal(@"" ) : DYVal(r338)), @selector(length));
    if (!r385) goto label_0x4079b4;
    goto label_0x4072e8;
    goto label_0x4072e8;
    r386 = __Unwind_Resume(((r338 == 0) ? DYVal(@"" ) : DYVal(r338)));
    goto label_0x4079dc;
    goto label_0x4079dc;
    goto label_0x4079dc;
    goto label_0x4079dc;

label_0x4079dc: ;
    goto label_0x4079ec;

label_0x4079ec: ;
    if (w1 != 1) goto label_0x4079c8;
    r387 = DYCallSDK(objc_begin_catch, v0);
    r388 = DYCallSDK(objc_end_catch, r387);
    goto label_0x407224;

label_0x405fd8: ;
label_0x406064: ;
label_0x406268: ;
label_0x40655c: ;
label_0x40657c: ;
label_0x406594: ;
label_0x406aa4: ;
label_0x406bec: ;
label_0x406d90: ;
label_0x406e08: ;
label_0x406e0c: ;
label_0x406e40: ;
label_0x406e58: ;
label_0x406ea4: ;
label_0x407098: ;
label_0x4070a0: ;
label_0x4070f8: ;
label_0x407144: ;
label_0x407148: ;
label_0x407214: ;
label_0x407220: ;
label_0x4072c0: ;
label_0x4072e8: ;
label_0x40759c: ;
label_0x407630: ;
label_0x407718: ;
label_0x40798c: ;
label_0x4079a4: ;
label_0x4079b4: ;
label_0x4079c8: ;
    return;
}

// [0x407a08..0x407d60]
- (void)layoutProgressTimeLabelsForTrackFrame:(CGRect)layoutProgressTimeLabelsForTrackFrame style:(NSInteger)style show:(BOOL)show {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal v0, v2, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!style) goto label_0x407a44;
    if ((layoutProgressTimeLabelsForTrackFrame - 1) > 4) goto label_0x407a44;
    r1 = DYCallSDK(CGRectGetWidth, self, v30, layoutProgressTimeLabelsForTrackFrame, style);
    if (layoutProgressTimeLabelsForTrackFrame <= 40) goto label_0x407a74;

label_0x407a44: ;
    r2 = DYMsg(self, @selector(xProgLeftTimeLbl));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    r4 = DYMsg(self, @selector(xProgRightTimeLbl));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    goto label_0x407d54;

label_0x407a74: ;
    r6 = DYMsg(r4, @selector(xProgLeftTimeLbl));
    r7 = DYMsg(r6, @selector(sizeThatFits:), v2);
    r8 = DYMsg(r4, @selector(xProgRightTimeLbl));
    r9 = DYMsg(r8, @selector(sizeThatFits:), v2);
    if (r2 != 1) goto label_0x407c04;
    r10 = DYCallSDK(CGRectGetMidY, r8);
    r11 = DYMsg(r4, @selector(xProgLeftTimeLbl));
    r12 = DYMsg(r11, @selector(setHidden:), 0);
    r13 = DYMsg(r4, @selector(xProgRightTimeLbl));
    r14 = DYMsg(r13, @selector(setHidden:), 0);
    r15 = DYCallSDK(CGRectGetMinX, r13, 0);
    r16 = DYMsg(r4, @selector(xProgLeftTimeLbl));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(d0, -6.5, d2, 13));
    r18 = DYCallSDK(CGRectGetMaxX, r16, 0);
    r19 = DYMsg(r4, @selector(xProgRightTimeLbl));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake(d0, -6.5, d2, 13));
    r21 = DYMsg(r4, @selector(xProgLeftTimeLbl));
    r22 = DYMsg(r21, @selector(frame));
    r23 = DYCallSDK(CGRectGetMaxX, r22, 0);
    r24 = DYMsg(r4, @selector(xProgRightTimeLbl));
    r25 = DYMsg(r24, @selector(frame));
    r26 = DYCallSDK(CGRectGetMinX, r25, 0);
    r27 = DYCallSDK(CGRectGetMinY, r24, 0);
    r28 = DYCallSDK(CGRectGetHeight, r27, 0);
    r29 = DYMsg(r4, @selector(xProgTrack));
    goto label_0x407d50;

label_0x407c04: ;
    if (v8 != 2) goto label_0x407c60;
    r30 = DYMsg(r29, @selector(xProgLeftTimeLbl));
    r31 = DYMsg(r30, @selector(setHidden:), 1);
    r32 = DYMsg(r29, @selector(xProgRightTimeLbl));
    r33 = DYMsg(r32, @selector(setHidden:), 0);
    if (r24 != 2) goto label_0x407cac;
    r34 = DYCallSDK(CGRectGetMinY, r32, 0);
    goto label_0x407cb4;

label_0x407c60: ;
    r35 = DYMsg(v0, @selector(xProgLeftTimeLbl));
    r36 = DYMsg(r35, @selector(setHidden:), 0);
    r37 = DYMsg(r29, @selector(xProgRightTimeLbl));
    r38 = DYMsg(r37, @selector(setHidden:), 0);
    if (r24 != 4) goto label_0x407ce4;
    r39 = DYCallSDK(CGRectGetMinY, r37, 0);
    goto label_0x407cec;

label_0x407cac: ;
    r40 = DYCallSDK(CGRectGetMaxY);

label_0x407cb4: ;
    r41 = DYCallSDK(CGRectGetMaxX);
    r42 = DYMsg(r29, @selector(xProgRightTimeLbl));
    goto label_0x407d4c;

label_0x407ce4: ;
    r43 = DYCallSDK(CGRectGetMaxY);

label_0x407cec: ;
    r44 = DYCallSDK(CGRectGetMinX);
    r45 = DYMsg(r42, @selector(xProgLeftTimeLbl));
    r46 = DYMsg(r45, @selector(setFrame:), CGRectMake(d0, d1, d2, 13));
    r47 = DYCallSDK(CGRectGetMaxX, r45);
    r48 = DYMsg(r42, @selector(xProgRightTimeLbl));

label_0x407d4c: ;

label_0x407d50: ;
    r49 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x407d54: ;
    return;
}

// [0x407d60..0x407fac] // Keys: DYInsProgressTimeStyle
- (void)refreshXProgressUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x18;
    DYVal v4;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(xProgTrack));
    r2 = DYMsg(r1, @selector(isHidden));
    if (!r2) goto label_0x407da8;
    return;

label_0x407da8: ;
    r3 = DYMsg(self, @selector(onQueryProgress));
    if (!r3) goto label_0x407f98;
    r4 = DYMsg(self, @selector(onQueryProgress));
    r5 = (r4[0x10])(r4, &local_0x18, &local_0x10);
    if (!r5) goto label_0x407f98;
    if (d8 <= 0.1) goto label_0x407f98;
    r6 = DYMsg(self, @selector(xProgTrack));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7, &local_0x18, &local_0x10);
    r9 = DYMsg(self, @selector(xProgTrack));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10, &local_0x18, &local_0x10);
    r12 = DYMsg(self, @selector(xProgFill));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r14 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r15 = DYMsg(r14, @selector(integerForKey:), @"DYInsProgressTimeStyle");
    if ((r15 - 1) > 4) goto label_0x407f98;
    r16 = hook_or_fn_0x40ed94(r14, &local_0x18, @"DYInsProgressTimeStyle");
    r17 = hook_or_fn_0x40ed94(r16, &local_0x18, @"DYInsProgressTimeStyle");
    if ((r15 - 1) != 2) goto label_0x407f08;
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ / %@");
    r19 = DYMsg(self, @selector(xProgRightTimeLbl));
    r20 = DYMsg(r19, @selector(setText:), r18);
    goto label_0x407f34;

label_0x407f08: ;
    r21 = DYMsg(self, @selector(xProgLeftTimeLbl));
    r22 = DYMsg(r21, @selector(setText:), r16);
    r23 = DYMsg(self, @selector(xProgRightTimeLbl));
    r24 = DYMsg(r23, @selector(setText:), r17);
    r25 = DYMsg(self, @selector(xProgLeftTimeLbl));
    r26 = DYMsg(r25, @selector(isHidden));
    if (!r26) goto label_0x407f8c;
    r27 = DYMsg(self, @selector(xProgRightTimeLbl));
    r28 = DYMsg(r27, @selector(isHidden));
    if (!r28) goto label_0x407f90;
    r29 = DYMsg(self, @selector(xProgTrack));
    r30 = DYMsg(r29, @selector(frame));
    r31 = DYMsg(self, @selector(layoutProgressTimeLabelsForTrackFrame:style:show:), r15, 1, v4);

label_0x407f98: ;
    return;

label_0x407f34: ;
label_0x407f8c: ;
label_0x407f90: ;
    return;
}

// [0x407fac..0x407fdc]
- (void)updatePausedMuteIcon:(BOOL)updatePausedMuteIcon {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(pauseGlassView));
    r2 = DYMsg(r1, @selector(setMutedState:), updatePausedMuteIcon);
    return;
}

// [0x407fdc..0x408124]
- (void)showPausedIndicator:(BOOL)showPausedIndicator muted:(BOOL)muted {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x30, local_0x58, local_0x8, local_0x80;
    DYVal v5, v6, v7;
    r1 = DYMsg(self, @selector(pauseGlassView));
    r2 = DYMsg(r1, @selector(setMutedState:), muted);
    if (!showPausedIndicator) goto label_0x4080c0;
    r3 = DYMsg(self, @selector(pauseGlassView));
    r4 = DYMsg(r3, @selector(setHidden:), 0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, 0, muted);
    r6 = DYMsg(self, @selector(pauseGlassView));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x80);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x58, 0, v5, v6, v7, 0x5c0000);
    goto label_0x408110;
    r9 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 4, &local_0x30, &local_0x8, v5, v6);

label_0x408110: ;
    return;

label_0x4080c0: ;
    return;
}

// [0x408124..0x40821c]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = DYMsg(self, @selector(albumSV));
    if (scrollViewDidScroll != r1) goto label_0x40820c;
    r2 = DYMsg(self, @selector(item));
    if (!r2) goto label_0x40820c;
    r3 = DYMsg(self, @selector(item));
    r4 = DYMsg(r3, @selector(albumImageURLGroups));
    r5 = DYMsg(r4, @selector(count));
    if (r5 < 2) goto label_0x408210;
    r6 = DYMsg(scrollViewDidScroll, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, v30, scrollViewDidScroll);
    r8 = DYMsg(self, @selector(item));
    r9 = DYMsg(r8, @selector(albumImageURLGroups));
    r10 = DYMsg(r9, @selector(count));
    r11 = DYMsg(scrollViewDidScroll, @selector(contentOffset));
    r12 = DYMsg(self, @selector(updateAlbumProgressForPage:total:), scrollViewDidScroll, r10);
    goto label_0x408210;

label_0x408210: ;
    return;

label_0x40820c: ;
    return;
}

// [0x40821c..0x40bda8] // Keys: DYInsProgressHide, DYInsProgressTimeStyle, DYInsXStyleHideActionComment, DYInsXStyleHideActionFavorite
- (void)layoutSubviews {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450, r451, r452, r453, r454, r455, r456, r457, r458, r459, r460, r461, r462, r463, r464;
    DYVal r465, r466, r467, r468, r469, r470, r471, r472, r473, r474, r475, r476, r477, r478, r479, r480;
    DYVal r481, r482, r483, r484, r485, r486, r487, r488, r489, r490, r491, r492, r493, r494, r495, r496;
    DYVal r497, r498, r499, r500, r501, r502, r503, r504, r505, r506, r507, r508, r509, r510, r511, r512;
    DYVal r513, r514, r515, r516, r517, r518, r519, r520, r521, r522, r523, r524, r525, r526, r527, r528;
    DYVal r529, r530, r531, r532, r533, r534, r535, r536, r537, r538, r539, r540, r541, r542, r543, r544;
    DYVal r545, r546, r547, r548, r549, r550, r551, r552, r553, r554, r555, r556, r557, r558, r559, r560;
    DYVal r561, r562, r563, r564, r565, r566, r567, r568, r569, r570, r571, r572, r573, r574, r575, r576;
    DYVal r577, r578, r579, r580, r581, r582, r583, r584, r585, r586, r587, r588, r589, r590, r591, r592;
    DYVal r593, r594, r595, r596, r597, r598, r599, r600, r601, r602, r603, r604, r605, r606, r607, r608;
    DYVal r609, r610, r611, r612, r613, r614, r615, r616, r617, r618, r619, r620, r621, r622, r623, r624;
    DYVal r625, r626, r627, r628, r629, r630, r631, r632, r633, r634, r635, r636, r637, r638, r639, r640;
    DYVal r641, r642, r643, r644, r645, r646, r647, r648, r649, r650, r651, r652, r653, r654, r655, r656;
    DYVal r657, r658, r659, r660, r661, r662, r663, r664, r665, r666, r667, r668, r669, r670, r671, r672;
    DYVal r673, r674, r675, r676, r677, r678, r679, r680, r681, r682, r683, r684, r685, r686, r687, r688;
    DYVal r689, r690, r691, r692, r693, r694, r695, r696, r697, r698, r699, r700, r701, r702, r703, r704;
    DYVal r705, r706, r707, r708, r709, r710, r711, r712, r713, r714, r715, r716, r717, r718, r719, r720;
    DYVal r721, r722, r723, r724, r725, r726, r727, r728;
    DYVal local_0x108, local_0x110, local_0x118, local_0x158, local_0x160, local_0x168, local_0x1a8, local_0x1b0, local_0x1b8, local_0x1f8, local_0x200, local_0x208;
    DYVal local_0x240, local_0x278, local_0x280, local_0x288, local_0x448, local_0x480, local_0x4c0, local_0x500, local_0x6b0, local_0x6e0, local_0x730, local_0x758;
    DYVal local_0x7d8, local_0x858, local_0x878, local_0x890, local_0x910, local_0x930, local_0x950;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v8, w1;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeReelsPageCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = DYMsg(self, @selector(contentView));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(layoutSubviews));
    r8 = DYMsg(self, @selector(safeAreaInsets));
    r9 = DYMsg(self, @selector(safeAreaInsets));
    r10 = DYMsg(self, @selector(contentView));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYMsg(self, @selector(mediaContainer));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r14 = DYMsg(self, @selector(mediaContainer));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYMsg(self, @selector(coverIV));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r18 = DYMsg(self, @selector(mediaContainer));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYMsg(self, @selector(albumSV));
    r21 = DYMsg(r20, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r22 = DYMsg(self, @selector(speedProgressWrap));
    r23 = DYMsg(r22, @selector(setFrame:), CGRectMake(16, ((d9 - d15) + -76), d2, 26));
    r24 = DYMsg(self, @selector(speedProgressWrap));
    r25 = DYMsg(r24, @selector(bounds));
    r26 = DYCallSDK(CGRectGetWidth, r25, @selector(layoutSubviews));
    r27 = DYMsg(self, @selector(speedCurLbl));
    r28 = DYMsg(r27, @selector(setFrame:), CGRectMake(0.0, 0.0, 44, 14));
    r29 = DYMsg(self, @selector(speedDurLbl));
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake((d11 + -44), 0.0, 44, 14));
    r31 = DYMsg(self, @selector(speedTrackBg));
    r32 = DYMsg(r31, @selector(setFrame:), CGRectMake(0.0, 18, 44, 3));
    r33 = DYMsg(self, @selector(speedLocked));
    if (!(r33 & 1)) goto label_0x408440;
    goto label_0x408460;

label_0x408440: ;
    r34 = DYMsg(self, @selector(speedLockArmed));

label_0x408460: ;
    r35 = DYMsg(self, @selector(speedPill));
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(((d0 - d11) * 0.5), (d2 + -42), d2, 34));
    r37 = DYMsg(self, @selector(speedPill));
    r38 = DYMsg(r37, @selector(bounds));
    r39 = DYMsg(self, @selector(speedLbl));
    r40 = DYMsg(r39, @selector(setFrame:), CGRectMake(((d0 - d11) * 0.5), (d2 + -42), d2, 34));
    r41 = DYMsg(self, @selector(albumSV));
    r42 = DYMsg(r41, @selector(isHidden));
    if (!r42) goto label_0x4084f4;
    goto label_0x408728;

label_0x4084f4: ;
    r43 = DYMsg(self, @selector(item));
    if (((r43 == 0) & 1)) goto label_0x408728;
    r44 = DYMsg(self, @selector(item));
    r45 = DYMsg(r44, @selector(albumImageURLGroups));
    r46 = DYMsg(r45, @selector(count));
    r47 = DYMsg(self, @selector(albumSV));
    r48 = DYMsg(r47, @selector(setContentSize:), v2);
    if (!r46) goto label_0x4085d4;

label_0x408584: ;
    r49 = DYMsg(self, @selector(albumSV));
    r50 = DYMsg(r49, @selector(viewWithTag:), (0 + 0x258));
    r51 = DYMsg(r50, @selector(setFrame:), CGRectMake((d2 * d0), 0.0, d2, d3));
    if ((r46 - 1)) goto label_0x408584;

label_0x4085d4: ;
    r52 = DYMsg(self, @selector(albumPagePill));
    r53 = DYMsg(r52, @selector(setFrame:), CGRectMake((d1 + -58), (d8 + 54), 42, 24));
    r54 = DYMsg(self, @selector(albumPagePill));
    r55 = DYMsg(r54, @selector(bounds));
    r56 = DYMsg(self, @selector(albumPageLbl));
    r57 = DYMsg(r56, @selector(setFrame:), CGRectMake((d1 + -58), (d8 + 54), 42, 24));
    r58 = DYMsg(self, @selector(albumBarContainer));
    r59 = DYMsg(r58, @selector(setFrame:), CGRectMake(16, ((d8 + 54) + -6), 42, 3));
    r60 = DYMsg(self, @selector(albumBarContainer));
    r61 = DYMsg(r60, @selector(bounds));
    r62 = DYCallSDK(CGRectGetWidth, r61);
    if (!r46) goto label_0x4086b0;

label_0x4086b0: ;

label_0x4086bc: ;
    r63 = DYMsg(self, @selector(albumBarSegs));
    r64 = DYMsg(r63, @selector(count));
    if (!(0 < r64)) goto label_0x408728;
    r65 = DYMsg(self, @selector(albumBarSegs));
    r66 = DYMsg(r65, @selector(objectAtIndexedSubscript:), 0);
    r67 = DYMsg(r66, @selector(setFrame:), CGRectMake((d10 * d0), 0.0, d2, 3));
    goto label_0x4086bc;
    r68 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r69 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r70 = DYMsg(self, @selector(bottomGrad));
    r71 = DYMsg(r70, @selector(setFrame:), CGRectMake(0.0, (d9 + -270), d2, 270));
    r72 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r73 = DYMsg(self, @selector(pauseGlassView));
    r74 = DYMsg(r73, @selector(setCenter:), 1);
    r75 = hook_or_fn_0x44d008(r73, 1);
    r76 = hook_or_fn_0x44d038(r75, 1);
    r77 = hook_or_fn_0x44d068(r76, 1);
    r78 = hook_or_fn_0x44d098(r77, 1);
    r79 = DYMsg(self, @selector(speedHolding));
    r80 = DYMsg(self, @selector(cleanScreenActive));
    r81 = hook_or_fn_0x44d0c8(r80, 1);
    r82 = DYMsg(self, @selector(bottomGrad));
    r83 = DYMsg(r82, @selector(setOpacity:), 1);
    if (!r81) goto label_0x408d40;
    r84 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r85 = hook_or_fn_0x45bd14(r84, 1);
    r86 = DYMsg(self, @selector(moreBtn));
    r87 = DYMsg(r86, @selector(setAlpha:), 0.0);
    r88 = DYMsg(self, @selector(moreBtn));
    r89 = DYMsg(r88, @selector(setUserInteractionEnabled:), 0);
    r90 = DYMsg(self, @selector(enhancedMoreBtn));
    r91 = DYMsg(r90, @selector(setAlpha:), 0.0);
    r92 = DYMsg(self, @selector(enhancedMoreBtn));
    r93 = DYMsg(r92, @selector(setUserInteractionEnabled:), 0);
    r94 = DYMsg(self, @selector(musicLbl));
    r95 = DYMsg(r94, @selector(setAlpha:), 0.0);
    r96 = hook_or_fn_0x45b3a4(r94, 0);
    r97 = DYMsg(self, @selector(repostBtn));
    r98 = DYMsg(r97, @selector(setAlpha:), 0.0);
    r99 = DYMsg(self, @selector(repostBtn));
    r100 = DYMsg(r99, @selector(setUserInteractionEnabled:), 0);
    r101 = DYMsg(self, @selector(repostLbl));
    r102 = DYMsg(r101, @selector(setAlpha:), 0.0);
    r103 = DYMsg(self, @selector(commentBtn));
    r104 = DYMsg(self, @selector(likeBtn));
    r105 = DYMsg(self, @selector(saveBtn));
    r106 = DYMsg(self, @selector(shareBtn));
    r107 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xc0), (v29 - 0xe0), 4);
    r108 = DYMsg(self, @selector(commentLbl));
    r109 = DYMsg(self, @selector(likeLbl));
    r110 = DYMsg(self, @selector(saveLbl));
    r111 = DYMsg(self, @selector(shareLbl));
    r112 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x100), &local_0x950, 4);
    r113 = DYMsg(r84, @selector(boolForKey:), @"DYInsXStyleHideActionComment");
    r114 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r113);
    r115 = DYMsg(r84, @selector(boolForKey:), @"DYInsXStyleHideActionLike");
    r116 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r115);
    r117 = DYMsg(r84, @selector(boolForKey:), @"DYInsXStyleHideActionFavorite");
    r118 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r117);
    r119 = DYMsg(r84, @selector(boolForKey:), @"DYInsXStyleHideActionShare");
    r120 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r119);
    r121 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x930, &local_0x910, 4);
    r122 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r123 = hook_or_fn_0x4a17d4(r122, &local_0x930, &local_0x910);
    r124 = DYMsg(r123, @selector(countByEnumeratingWithState:objects:count:), &local_0x6e0, &local_0x890, 16);
    if (!r124) goto label_0x408ca8;

label_0x408bc8: ;

label_0x408bcc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x408bdc;
    r125 = DYCallSDK(objc_enumerationMutation, r123);

label_0x408bdc: ;
    r126 = DYMsg(r107, @selector(objectForKeyedSubscript:), v8[0]);
    r127 = DYMsg(r112, @selector(objectForKeyedSubscript:), v8[0]);
    r128 = DYMsg(self, @selector(xPillGlasses));
    r129 = DYMsg(r128, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r126) goto label_0x408c80;
    r130 = DYMsg(r121, @selector(objectForKeyedSubscript:), v8[0]);
    r131 = DYMsg(r130, @selector(boolValue));
    if (!r131) goto label_0x408c78;
    r132 = DYMsg(r126, @selector(setAlpha:), 0.0);
    r133 = DYMsg(r126, @selector(setUserInteractionEnabled:), 0);
    if (!r127) goto label_0x408c6c;
    r134 = DYMsg(r127, @selector(setAlpha:), 0.0);

label_0x408c6c: ;
    if (!r129) goto label_0x408c80;
    r135 = DYMsg(r129, @selector(setHidden:), 1);
    goto label_0x408c80;

label_0x408c78: ;
    r136 = DYMsg(r122, @selector(addObject:), v8[0]);
    if ((0 + 1) < r124) goto label_0x408bcc;
    r137 = DYMsg(r123, @selector(countByEnumeratingWithState:objects:count:), &local_0x6e0, &local_0x890, 16);
    if (r137) goto label_0x408bc8;

label_0x408ca8: ;
    r138 = hook_or_fn_0x4a17e8((r85 != 0));
    if (!(r85 != 0)) goto label_0x409a34;
    r139 = DYMsg(r122, @selector(count));
    goto label_0x409a40;

label_0x408d40: ;
    r140 = DYMsg(self, @selector(avatarIV));
    r141 = DYCallSDK(objc_getAssociatedObject, r140, "dix_reels_ring");
    if (!r141) goto label_0x408d80;
    r142 = DYMsg(r141, @selector(setHidden:), 1);

label_0x408d80: ;
    r143 = DYMsg(self, @selector(followGlass));
    r144 = DYMsg(r143, @selector(setHidden:), 1);
    r145 = DYMsg(self, @selector(musicDiscGlass));
    r146 = DYMsg(r145, @selector(setHidden:), 1);
    r147 = DYMsg(self, @selector(saveLbl));
    r148 = DYMsg(r147, @selector(setHidden:), 1);
    r149 = DYMsg(self, @selector(xProgTrack));
    r150 = DYMsg(r149, @selector(setHidden:), 1);
    r151 = DYMsg(self, @selector(xPillGlasses));
    r152 = DYMsg(r151, @selector(allValues));
    r153 = DYMsg(r152, @selector(countByEnumeratingWithState:objects:count:), &local_0x4c0, &local_0x7d8, 16);
    if (!r153) goto label_0x408e68;

label_0x408e2c: ;

label_0x408e30: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x408e40;
    r154 = DYCallSDK(objc_enumerationMutation, r152);

label_0x408e40: ;
    r155 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r153) goto label_0x408e30;
    r156 = DYMsg(r152, @selector(countByEnumeratingWithState:objects:count:), &local_0x4c0, &local_0x7d8, 16);
    if (r156) goto label_0x408e2c;
    r157 = DYMsg(self, @selector(commentBtn));
    r158 = DYMsg(self, @selector(repostBtn));
    r159 = DYMsg(self, @selector(likeBtn));
    r160 = DYMsg(self, @selector(saveBtn));
    r161 = DYMsg(self, @selector(shareBtn));
    r162 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x730, 5);
    r163 = DYMsg(r162, @selector(countByEnumeratingWithState:objects:count:), &local_0x480, &local_0x758, 16);
    if (!r163) goto label_0x408fc4;

label_0x408f48: ;

label_0x408f4c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x408f5c;
    r164 = DYCallSDK(objc_enumerationMutation, r162);

label_0x408f5c: ;
    r165 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r166 = DYMsg(v8[0], @selector(setBackgroundColor:), r165);
    r167 = DYMsg(v8[0], @selector(layer));
    r168 = DYMsg(r167, @selector(setBorderWidth:), 0.0);
    r169 = DYMsg(v8[0], @selector(setImageEdgeInsets:), r165);
    if ((0 + 1) < r163) goto label_0x408f4c;
    r170 = DYMsg(r162, @selector(countByEnumeratingWithState:objects:count:), &local_0x480, &local_0x758, 16);
    if (r170) goto label_0x408f48;
    r171 = DYMsg(self, @selector(commentLbl));
    r172 = DYMsg(r171, @selector(setTextAlignment:), 1);
    r173 = DYMsg(self, @selector(repostLbl));
    r174 = DYMsg(r173, @selector(setTextAlignment:), 1);
    r175 = DYMsg(self, @selector(likeLbl));
    r176 = DYMsg(r175, @selector(setTextAlignment:), 1);
    r177 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r178 = DYMsg(self, @selector(followBtn));
    r179 = DYMsg(r178, @selector(setBackgroundColor:), r177);
    r180 = DYMsg(self, @selector(followBtn));
    r181 = DYMsg(r180, @selector(layer));
    r182 = DYMsg(r181, @selector(setCornerRadius:), 8);
    r183 = DYMsg(self, @selector(followBtn));
    r184 = DYMsg(r183, @selector(layer));
    r185 = DYMsg(r184, @selector(setBorderWidth:), 1.2);
    r186 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r177, &local_0x758);
    r187 = DYMsg(r186, @selector(CGColor));
    r188 = DYMsg(self, @selector(followBtn));
    r189 = DYMsg(r188, @selector(layer));
    r190 = DYMsg(r189, @selector(setBorderColor:), r187);
    r191 = DYMsg(self, @selector(avatarIV));
    r192 = DYMsg(r191, @selector(layer));
    r193 = DYMsg(r192, @selector(setCornerRadius:), 18);
    r194 = hook_or_fn_0x45a55c(r191, r187, &local_0x758);
    r195 = DYMsg(self, @selector(moreBtn));
    r196 = DYMsg(r195, @selector(isHidden));
    if ((r196 & 1)) goto label_0x40921c;
    r197 = DYMsg(self, @selector(moreBtn));
    r198 = (CGRectZero)(&local_0x448, r197, 0, &local_0x758);

label_0x40921c: ;
    r199 = DYMsg(self, @selector(saveBtn));
    r200 = DYMsg(r199, @selector(isHidden));
    if ((r200 & 1)) goto label_0x40927c;
    r201 = DYMsg(self, @selector(saveBtn));
    r202 = (CGRectZero)(&local_0x448, r201, 0);

label_0x40927c: ;
    r203 = DYMsg(self, @selector(shareBtn));
    r204 = DYMsg(r203, @selector(isHidden));
    if ((r204 & 1)) goto label_0x4092e4;
    r205 = DYMsg(self, @selector(shareBtn));
    r206 = DYMsg(self, @selector(shareLbl));
    (0xc050000000000000)(&local_0x448, r205, r206);
    return;

label_0x4092e4: ;
    r207 = DYMsg(self, @selector(repostBtn));
    r208 = DYMsg(r207, @selector(isHidden));
    if ((r208 & 1)) goto label_0x409340;
    r209 = DYMsg(self, @selector(repostBtn));
    r210 = DYMsg(self, @selector(repostLbl));
    (0xc050000000000000)(&local_0x448, r209, r210);
    return;

label_0x409340: ;
    r211 = DYMsg(self, @selector(commentBtn));
    r212 = DYMsg(r211, @selector(isHidden));
    if ((r212 & 1)) goto label_0x40939c;
    r213 = DYMsg(self, @selector(commentBtn));
    r214 = DYMsg(self, @selector(commentLbl));
    (0xc050000000000000)(&local_0x448, r213, r214);
    return;

label_0x40939c: ;
    r215 = DYMsg(self, @selector(likeBtn));
    r216 = DYMsg(r215, @selector(isHidden));
    if ((r216 & 1)) goto label_0x4093f8;
    r217 = DYMsg(self, @selector(likeBtn));
    r218 = DYMsg(self, @selector(likeLbl));
    (0xc050000000000000)(&local_0x448, r217, r218);
    return;

label_0x4093f8: ;
    r219 = DYMsg(self, @selector(enhancedMoreBtn));
    r220 = DYMsg(r219, @selector(isHidden));
    if ((r220 & 1)) goto label_0x40950c;
    r221 = hook_or_fn_0x3bc6bc(r219);
    r222 = DYMsg(self, @selector(enhancedMoreBtn));
    r223 = DYMsg(r222, @selector(setTransform:), &local_0x6b0);
    r224 = DYMsg(self, @selector(enhancedMoreBtn));
    r225 = DYMsg(r224, @selector(setFrame:), CGRectMake(-44, (d11 + -44), 44, d3));
    r226 = DYCallSDK(CGAffineTransformMakeScale, r224, &local_0x6b0);
    r227 = DYMsg(self, @selector(enhancedMoreBtn));
    r228 = DYMsg(r227, @selector(setTransform:), &local_0x6b0);
    if ((r126 & 1)) goto label_0x4094d4;
    r229 = hook_or_fn_0x3bc730(r227, &local_0x6b0);

label_0x4094d4: ;
    r230 = DYMsg(self, @selector(enhancedMoreBtn));
    r231 = DYMsg(r230, @selector(setAlpha:), d0);
    r232 = DYMsg(self, @selector(enhancedMoreBtn));
    r233 = DYMsg(r232, @selector(setUserInteractionEnabled:), v2);
    r234 = DYMsg(self, @selector(avatarIV));
    r235 = DYMsg(r234, @selector(setTransform:), &local_0x6b0);
    r236 = DYMsg(self, @selector(authorLbl));
    r237 = DYMsg(r236, @selector(setTransform:), &local_0x6b0);
    r238 = DYMsg(self, @selector(followBtn));
    r239 = DYMsg(r238, @selector(setTransform:), &local_0x6b0);
    r240 = DYMsg(self, @selector(noticeLbl));
    r241 = DYMsg(r240, @selector(setTransform:), &local_0x6b0);
    r242 = DYMsg(self, @selector(captionLbl));
    r243 = DYMsg(r242, @selector(setTransform:), &local_0x6b0);
    r244 = DYMsg(self, @selector(albumBarContainer));
    r245 = DYMsg(r244, @selector(isHidden));
    r246 = DYMsg(self, @selector(dateLbl));
    r247 = DYMsg(r246, @selector(isHidden));
    if ((r247 & 1)) goto label_0x4096d8;
    r248 = hook_or_fn_0x45d294(r246, &local_0x6b0);
    if (!r248) goto label_0x4096d8;
    r249 = DYMsg(self, @selector(dateLbl));
    r250 = DYMsg(r249, @selector(setFrame:), CGRectMake(16, 18, d2, 16));
    goto label_0x4096dc;

label_0x4096d8: ;

label_0x4096dc: ;
    r251 = DYMsg(self, @selector(captionLbl));
    r252 = DYMsg(r251, @selector(isHidden));
    if (!r252) goto label_0x4096fc;
    goto label_0x4097c8;

label_0x4096fc: ;
    r253 = DYMsg(self, @selector(item));
    r254 = DYMsg(r253, @selector(captionText));
    r255 = DYMsg(r254, @selector(length));
    if (((r255 == 0) & 1)) goto label_0x4097c8;
    r256 = DYMsg(self, @selector(item));
    r257 = DYMsg(r256, @selector(captionExpanded));
    if (!r257) goto label_0x409790;
    r258 = DYMsg(self, @selector(captionLbl));
    r259 = DYMsg(r258, @selector(sizeThatFits:), v2);
    r260 = DYMsg(self, @selector(captionLbl));
    r261 = DYMsg(r260, @selector(setFrame:), CGRectMake(16, 20, d2, d3));
    goto label_0x4097f4;
    r262 = DYMsg(self, @selector(captionLbl));
    r263 = DYMsg(r262, @selector(setFrame:), CGRectMake(-10, 20, d2, d3));

label_0x4097f4: ;
    r264 = DYMsg(self, @selector(noticeLbl));
    r265 = DYMsg(r264, @selector(isHidden));
    if (!r265) goto label_0x40982c;
    r266 = DYMsg(self, @selector(musicLbl));
    r267 = DYMsg(r266, @selector(isHidden));
    goto label_0x409830;

label_0x40982c: ;
    if ((r267 & 1)) goto label_0x40987c;
    r268 = DYMsg(self, @selector(dateLbl));
    r269 = DYMsg(r268, @selector(sizeThatFits:), v2);

label_0x40987c: ;
    r270 = DYMsg(self, @selector(avatarIV));
    r271 = DYMsg(r270, @selector(setFrame:), CGRectMake(16, (d9 + (d13 - d8)), 36, d3));
    r272 = DYMsg(self, @selector(item));
    r273 = DYMsg(r272, @selector(isFollowed));
    r274 = DYMsg(self, @selector(verifiedBadgeIV));
    r275 = DYMsg(r274, @selector(isHidden));
    r276 = DYMsg(self, @selector(authorLbl));
    r277 = DYMsg(r276, @selector(sizeThatFits:), v2);
    r278 = DYMsg(self, @selector(verifiedBadgeIV));
    r279 = DYMsg(r278, @selector(setTransform:), &local_0x6b0);
    if (!1) goto label_0x4099f8;
    r280 = DYMsg(self, @selector(authorLbl));
    r281 = DYMsg(r280, @selector(setFrame:), CGRectMake(60, 20, 36, 19));
    if (!(r275 & 1)) goto label_0x409f38;
    goto label_0x409f68;

label_0x4099f8: ;
    r282 = DYMsg(self, @selector(authorLbl));
    r283 = DYMsg(r282, @selector(setFrame:), CGRectMake(60, (d8 + 8), d2, 20));
    if (!(r275 & 1)) goto label_0x40a050;
    goto label_0x40a080;

label_0x409a34: ;
    r284 = DYMsg(d1, @selector(count));
    if (r284 < 2) goto label_0x409a5c;
    r285 = DYMsg(d1, @selector(count));

label_0x409a5c: ;
    r286 = hook_or_fn_0x4a46e0();
    r287 = hook_or_fn_0x4a1940(@"iconAdjust");
    r288 = hook_or_fn_0x4a19e0(@"iconAdjust");
    r289 = hook_or_fn_0x4a1cdc(@"iconAdjust");
    r290 = DYMsg(d1, @selector(count));
    if (0 >= r290) goto label_0x409efc;
    r291 = DYMsg(d1, @selector(objectAtIndexedSubscript:), 0);
    r292 = DYMsg(&local_0x448, @selector(objectForKeyedSubscript:), r291);
    r293 = DYMsg(r112, @selector(objectForKeyedSubscript:), r291);
    r294 = DYMsg(self, @selector(xPillGlasses));
    r295 = DYMsg(r294, @selector(objectForKeyedSubscript:), r291);
    r296 = DYMsg(r292, @selector(setTransform:), &local_0x6b0);
    r297 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r298 = DYMsg(r292, @selector(setBackgroundColor:), r297);
    r299 = DYMsg(r292, @selector(layer));
    r300 = DYMsg(r299, @selector(setCornerRadius:), 0.0);
    r301 = DYMsg(r292, @selector(layer));
    r302 = DYMsg(r301, @selector(setBorderWidth:), 0.0);
    r303 = DYMsg(r292, @selector(setFrame:), CGRectMake(0.0, 1, 6, ((d9 - (d15 + d10)) + -36)));
    r304 = DYMsg(r292, @selector(setAlpha:), 0.0);
    r305 = DYMsg(r292, @selector(setUserInteractionEnabled:), r297);
    if (!r295) goto label_0x409dd0;
    r306 = DYMsg(r295, @selector(setTransform:), &local_0x6b0);
    if (!(0xc042000000000000 & 1)) goto label_0x409d00;
    r307 = DYMsg(r295, @selector(setHidden:), 1);
    goto label_0x409dd0;
    r308 = DYMsg(r295, @selector(frame));
    r309 = DYCallSDK(CGRectEqualToRect, r308, 1);
    r310 = DYMsg(r295, @selector(setHidden:), 0);
    r311 = DYMsg(r295, @selector(setAlpha:), 1);
    if ((r309 & 1)) goto label_0x409d34;
    r312 = DYMsg(r295, @selector(setFrame:), CGRectMake(1, 1, 6, ((d9 - (d15 + d10)) + -36)));

label_0x409d34: ;
    r313 = DYMsg(self, @selector(window));
    if ((r313 != 0) != 1) goto label_0x409d90;
    r314 = DYMsg(self, @selector(lastXGlassMode));
    if (r314 != r85) goto label_0x409da4;
    r315 = DYMsg(r295, @selector(effect));
    if ((r315 == 0)) goto label_0x409da8;
    goto label_0x409dc0;

label_0x409d90: ;
    if (((r313 != 0) & 1)) goto label_0x409da8;
    goto label_0x409dc0;

label_0x409da8: ;
    r316 = hook_or_fn_0x492394(r295, (r85 == 1), 1);
    r317 = hook_or_fn_0x4a17f4(r295, @"actionsGlass", 1);

label_0x409dd0: ;
    if (!r293) goto label_0x409eb0;
    r318 = DYMsg(r293, @selector(text));
    r319 = DYMsg(r318, @selector(length));
    if (!r319) goto label_0x409ebc;
    r320 = DYMsg(r293, @selector(isHidden));
    if ((r320 & 1)) goto label_0x409ec0;
    r321 = DYMsg(r292, @selector(setImageEdgeInsets:), v2);
    r322 = DYMsg(r293, @selector(setTransform:), &local_0x6b0);
    r323 = DYMsg(r293, @selector(setTextAlignment:), 0);
    r324 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 0, v3);
    r325 = DYMsg(r293, @selector(setFont:), r324);
    r326 = DYMsg(r293, @selector(setFrame:), CGRectMake(((d1 + (13 + d11)) + 4.5), (((d12 + d11) - ((d1 + (13 + d11)) + 4.5)) - d2), 18, 18));
    r327 = DYMsg(r293, @selector(setAlpha:), ((d1 + (13 + d11)) + 4.5));
    if ((@selector(iconOnlyMode) & 1)) goto label_0x409ee4;
    r328 = hook_or_fn_0x4a17f4(r293, r254, r324);
    goto label_0x409ed8;
    r329 = DYMsg(r292, @selector(setImageEdgeInsets:), r324);
    goto label_0x409ed0;
    r330 = DYMsg(r292, @selector(setImageEdgeInsets:), r324);
    r331 = DYMsg(r293, @selector(setAlpha:), 0.0);

label_0x409ed0: ;
    if ((@selector(iconOnlyMode) & 1)) goto label_0x409ee4;
    r332 = hook_or_fn_0x4a17f4(r292, r254);
    goto label_0x409bc0;

label_0x409efc: ;
    r333 = DYMsg(self, @selector(setLastXGlassMode:), r85);
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x409f18;
    goto label_0x40a73c;

label_0x409f18: ;
    r334 = DYMsg(self, @selector(item));
    r335 = DYMsg(r334, @selector(isAlbum));
    if (!(r335 & 1)) goto label_0x40a714;
    goto label_0x40a738;

label_0x409f38: ;
    r336 = DYMsg(self, @selector(authorLbl));
    r337 = DYMsg(r336, @selector(frame));
    r338 = DYCallSDK(CGRectGetMaxX, r337);

label_0x409f68: ;
    r339 = DYMsg(self, @selector(verifiedBadgeIV));
    r340 = DYMsg(r339, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((r334 & 1)) goto label_0x409f8c;

label_0x409f8c: ;
    r341 = DYMsg(self, @selector(authorLbl));
    r342 = DYMsg(r341, @selector(frame));
    r343 = DYCallSDK(CGRectGetMaxX, r342);
    r344 = DYMsg(self, @selector(followBtn));
    r345 = DYMsg(r344, @selector(setFrame:), CGRectMake(((d15 + d11) + 8), (d8 + -1), d2, 21));
    r346 = DYMsg(self, @selector(noticeLbl));
    r347 = DYMsg(r346, @selector(isHidden));
    if (!(r347 & 1)) goto label_0x40a13c;
    r348 = DYMsg(self, @selector(musicLbl));
    r349 = DYMsg(r348, @selector(setFrame:), CGRectMake(23, (d8 + -1), d2, 15));
    r350 = DYMsg(self, @selector(noticeLbl));
    goto label_0x40a17c;

label_0x40a050: ;
    r351 = DYMsg(self, @selector(authorLbl));
    r352 = DYMsg(r351, @selector(frame));
    r353 = DYCallSDK(CGRectGetMaxX, r352);

label_0x40a080: ;
    r354 = DYMsg(self, @selector(verifiedBadgeIV));
    r355 = DYMsg(r354, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((r334 & 1)) goto label_0x40a0a4;

label_0x40a0a4: ;
    r356 = DYMsg(self, @selector(authorLbl));
    r357 = DYMsg(r356, @selector(frame));
    r358 = DYCallSDK(CGRectGetMaxX, r357);
    r359 = DYMsg(self, @selector(followBtn));
    r360 = DYMsg(r359, @selector(setFrame:), CGRectMake(((d15 + d11) + 10), (d8 + 5.5), d2, 25));
    r361 = DYMsg(self, @selector(noticeLbl));
    r362 = DYMsg(r361, @selector(setFrame:), CGRectMake(((d15 + d11) + 10), (d8 + 5.5), d2, 25));
    r363 = DYMsg(self, @selector(musicLbl));
    goto label_0x40a17c;

label_0x40a13c: ;
    r364 = DYMsg(self, @selector(noticeLbl));
    r365 = DYMsg(r364, @selector(setFrame:), CGRectMake(d0, d1, d2, 15));
    r366 = DYMsg(self, @selector(musicLbl));

label_0x40a17c: ;
    r367 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((r334 & 1)) goto label_0x40a1ec;
    r368 = DYMsg(self, @selector(verifiedBadgeIV));
    r369 = DYMsg(r368, @selector(setAlpha:), 1);
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a1ec;
    r370 = DYMsg(self, @selector(verifiedBadgeIV));
    r371 = hook_or_fn_0x4a17f4(r370, @"badge");

label_0x40a1ec: ;
    if (!(r320 & 1)) goto label_0x40a210;
    if ((r324 & 1)) goto label_0x40a280;
    r372 = DYMsg(self, @selector(dateLbl));
    r373 = DYMsg(r372, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x40a27c;

label_0x40a210: ;
    r374 = DYMsg(self, @selector(followBtn));
    r375 = DYMsg(r374, @selector(frame));
    r376 = DYCallSDK(CGRectGetMaxX, r375);
    r377 = DYMsg(self, @selector(followBtn));
    r378 = DYMsg(r377, @selector(frame));
    r379 = DYCallSDK(CGRectGetMidY, r378);
    r380 = DYMsg(self, @selector(dateLbl));
    r381 = DYMsg(r380, @selector(setFrame:), CGRectMake((d8 + 8), (d10 + -8), d2, 16));

label_0x40a280: ;
    r382 = hook_or_fn_0x45073c(@"avatar", &local_0x288, &local_0x280, &local_0x278);
    r383 = DYCallSDK(CGAffineTransformMakeScale, r382, &local_0x288, &local_0x280, &local_0x278);
    r384 = DYCallSDK(CGAffineTransformMakeTranslation, r383, &local_0x288, &local_0x280, &local_0x278);
    r385 = DYCallSDK(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x280, &local_0x278);
    r386 = DYMsg(self, @selector(avatarIV));
    r387 = DYMsg(r386, @selector(setTransform:), &local_0x6b0);
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a30c;

label_0x40a30c: ;
    r388 = DYMsg(self, @selector(avatarIV));
    r389 = DYMsg(r388, @selector(setAlpha:), d0);
    r390 = hook_or_fn_0x45073c(@"nickname", &local_0x208, &local_0x200, &local_0x1f8);
    r391 = DYCallSDK(CGAffineTransformMakeScale, r390, &local_0x208, &local_0x200, &local_0x1f8);
    r392 = DYCallSDK(CGAffineTransformMakeTranslation, r391, &local_0x208, &local_0x200, &local_0x1f8);
    r393 = DYCallSDK(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x200, &local_0x1f8);
    r394 = DYMsg(self, @selector(authorLbl));
    r395 = DYMsg(r394, @selector(setTransform:), &local_0x6b0);
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a3ac;

label_0x40a3ac: ;
    r396 = DYMsg(self, @selector(authorLbl));
    r397 = DYMsg(r396, @selector(setAlpha:), d0);
    r398 = hook_or_fn_0x45073c(@"follow", &local_0x1b8, &local_0x1b0, &local_0x1a8);
    r399 = DYCallSDK(CGAffineTransformMakeScale, r398, &local_0x1b8, &local_0x1b0, &local_0x1a8);
    r400 = DYCallSDK(CGAffineTransformMakeTranslation, r399, &local_0x1b8, &local_0x1b0, &local_0x1a8);
    r401 = DYCallSDK(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x1b0, &local_0x1a8);
    r402 = DYMsg(self, @selector(followBtn));
    r403 = DYMsg(r402, @selector(setTransform:), &local_0x6b0);
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a434;

label_0x40a434: ;
    r404 = DYMsg(self, @selector(followBtn));
    r405 = DYMsg(r404, @selector(setAlpha:), d0);
    r406 = hook_or_fn_0x45073c(@"notice", &local_0x168, &local_0x160, &local_0x158);
    r407 = DYCallSDK(CGAffineTransformMakeScale, r406, &local_0x168, &local_0x160, &local_0x158);
    r408 = DYCallSDK(CGAffineTransformMakeTranslation, r407, &local_0x168, &local_0x160, &local_0x158);
    r409 = DYCallSDK(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x160, &local_0x158);
    r410 = DYMsg(self, @selector(noticeLbl));
    r411 = DYMsg(r410, @selector(setTransform:), &local_0x6b0);
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a4cc;

label_0x40a4cc: ;
    r412 = DYMsg(self, @selector(noticeLbl));
    r413 = DYMsg(r412, @selector(setAlpha:), d0);
    r414 = hook_or_fn_0x45073c(@"caption", &local_0x118, &local_0x110, &local_0x108);
    r415 = DYCallSDK(CGAffineTransformMakeScale, r414, &local_0x118, &local_0x110, &local_0x108);
    r416 = DYCallSDK(CGAffineTransformMakeTranslation, r415, &local_0x118, &local_0x110, &local_0x108);
    r417 = DYCallSDK(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x110, &local_0x108);
    r418 = DYMsg(self, @selector(captionLbl));
    r419 = DYMsg(r418, @selector(setTransform:), &local_0x6b0);
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a570;

label_0x40a570: ;
    r420 = DYMsg(self, @selector(captionLbl));
    r421 = DYMsg(r420, @selector(setAlpha:), d0);
    r422 = DYMsg(self, @selector(dateLbl));
    r423 = DYMsg(r422, @selector(setAlpha:), d0);
    r424 = DYMsg(self, @selector(musicLbl));
    r425 = DYMsg(r424, @selector(setAlpha:), d0);
    r426 = DYMsg(r292[0xb90], @selector(standardUserDefaults));
    r427 = DYMsg(r426, @selector(integerForKey:), @"DYInsProgressTimeStyle");
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a604;
    r428 = DYMsg(self, @selector(item));
    r429 = DYMsg(r428, @selector(isAlbum));
    if (!(((r427 >= 1) ? r429 : (0 + 1)) & 1)) goto label_0x40a650;

label_0x40a604: ;
    r430 = DYMsg(self, @selector(xProgTrack));
    r431 = DYMsg(r430, @selector(setHidden:), 1);

label_0x40a61c: ;
    r432 = DYMsg(self, @selector(xProgLeftTimeLbl));
    r433 = DYMsg(r432, @selector(setHidden:), 1);
    r434 = DYMsg(self, @selector(xProgRightTimeLbl));
    r435 = DYMsg(r434, @selector(setHidden:), 1);
    goto label_0x40bd30;

label_0x40a650: ;
    r436 = DYMsg(r292[0xb90], @selector(standardUserDefaults));
    r437 = DYMsg(r436, @selector(integerForKey:), @"DYInsProgressHide");
    r438 = DYMsg(self, @selector(xProgTrack));
    r439 = DYMsg(r438, @selector(setHidden:), (r437 != 0));
    if (((r437 != 0) & 1)) goto label_0x40a61c;
    r440 = DYMsg(self, @selector(xProgTrack));
    r441 = DYMsg(r440, @selector(setFrame:), CGRectMake(14, 16, d2, 2.5));
    r442 = DYMsg(self, @selector(xProgTrack));
    r443 = DYMsg(r442, @selector(setAlpha:), 1);
    r444 = DYMsg(self, @selector(refreshXProgressUI));
    r445 = DYMsg(self, @selector(layoutProgressTimeLabelsForTrackFrame:style:show:), r432, 1, v4);
    goto label_0x40bd30;
    r446 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r447 = DYMsg(r446, @selector(integerForKey:), @"DYInsProgressHide");
    r448 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r449 = DYMsg(r448, @selector(integerForKey:), @"DYInsProgressTimeStyle");
    r450 = DYMsg(self, @selector(xProgTrack));
    r451 = DYMsg(r450, @selector(setHidden:), @"DYInsProgressTimeStyle");
    if (!(r447 == 0)) goto label_0x40a808;
    r452 = DYMsg(self, @selector(xProgTrack));
    r453 = DYMsg(r452, @selector(setFrame:), CGRectMake(14, ((d2 + 36) + 10), 10, 2.5));
    r454 = DYMsg(self, @selector(xProgTrack));
    r455 = DYMsg(r454, @selector(setAlpha:), 1);
    r456 = DYMsg(self, @selector(refreshXProgressUI));
    r457 = DYMsg(self, @selector(layoutProgressTimeLabelsForTrackFrame:style:show:), r449, 1, v4);
    goto label_0x40a838;

label_0x40a808: ;
    r458 = DYMsg(self, @selector(xProgLeftTimeLbl));
    r459 = DYMsg(r458, @selector(setHidden:), 1);
    r460 = DYMsg(self, @selector(xProgRightTimeLbl));
    r461 = DYMsg(r460, @selector(setHidden:), 1);
    r462 = DYMsg(self, @selector(avatarIV));
    r463 = DYMsg(r462, @selector(setTransform:), &local_0x6b0);
    r464 = DYMsg(self, @selector(authorLbl));
    r465 = DYMsg(r464, @selector(setTransform:), &local_0x6b0);
    r466 = DYMsg(self, @selector(verifiedBadgeIV));
    r467 = DYMsg(r466, @selector(setTransform:), &local_0x6b0);
    r468 = DYMsg(self, @selector(followGlass));
    r469 = DYMsg(r468, @selector(setTransform:), &local_0x6b0);
    r470 = DYMsg(self, @selector(followBtn));
    r471 = DYMsg(r470, @selector(setTransform:), &local_0x6b0);
    r472 = DYMsg(self, @selector(dateLbl));
    r473 = DYMsg(r472, @selector(setTransform:), &local_0x6b0);
    r474 = DYMsg(self, @selector(noticeLbl));
    r475 = DYMsg(r474, @selector(setTransform:), &local_0x6b0);
    r476 = DYMsg(self, @selector(captionLbl));
    r477 = DYMsg(r476, @selector(setTransform:), &local_0x6b0);
    r478 = DYMsg(self, @selector(captionLbl));
    r479 = DYMsg(r478, @selector(isHidden));
    if (!r479) goto label_0x40aa34;
    goto label_0x40aba4;

label_0x40aa34: ;
    r480 = DYMsg(self, @selector(item));
    r481 = DYMsg(r480, @selector(captionText));
    r482 = DYMsg(r481, @selector(length));
    if (((r482 == 0) & 1)) goto label_0x40aba4;
    r483 = DYMsg(self, @selector(item));
    r484 = DYMsg(r483, @selector(captionExpanded));
    r485 = DYMsg(self, @selector(captionLbl));
    r486 = DYMsg(r485, @selector(setNumberOfLines:), ((r484 != 0) ? DYVal(10 ) : DYVal(2)));
    r487 = DYMsg(self, @selector(item));
    r488 = DYMsg(r487, @selector(captionExpanded));
    r489 = DYMsg(self, @selector(captionLbl));
    r490 = DYMsg(r489, @selector(sizeThatFits:), ((r484 != 0) ? DYVal(10 ) : DYVal(2)));
    r491 = DYMsg(self, @selector(captionLbl));
    r492 = DYMsg(r491, @selector(setFrame:), CGRectMake(14, 20, d2, d3));
    r493 = DYMsg(self, @selector(captionLbl));
    r494 = DYMsg(r493, @selector(setAlpha:), 14);
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40ab98;
    r495 = DYMsg(self, @selector(captionLbl));
    r496 = hook_or_fn_0x4a17f4(r495, @"caption", ((r484 != 0) ? DYVal(10 ) : DYVal(2)));

label_0x40ab98: ;
    goto label_0x40abc4;
    r497 = DYMsg(self, @selector(captionLbl));
    r498 = DYMsg(r497, @selector(setFrame:), CGRectMake(-10, d1, d2, d3));

label_0x40abc4: ;
    r499 = DYMsg(self, @selector(avatarIV));
    r500 = DYMsg(r499, @selector(setFrame:), CGRectMake(14, ((d8 + -44) + 2), 40, d3));
    r501 = DYMsg(self, @selector(avatarIV));
    r502 = DYMsg(r501, @selector(layer));
    r503 = DYMsg(r502, @selector(setCornerRadius:), 20);
    r504 = hook_or_fn_0x45c054(r501);
    r505 = hook_or_fn_0x4a1940(@"musicDisc");
    if (20 <= 0.5) goto label_0x40ac48;
    goto label_0x40ac5c;

label_0x40ac48: ;
    r506 = hook_or_fn_0x4a19e0(@"musicDisc");

label_0x40ac5c: ;
    r507 = DYMsg(self, @selector(item));
    r508 = DYMsg(r507, @selector(isFollowed));
    r509 = DYMsg(self, @selector(verifiedBadgeIV));
    r510 = DYMsg(r509, @selector(isHidden));
    r511 = DYMsg(self, @selector(authorLbl));
    r512 = DYMsg(r511, @selector(sizeThatFits:), v2);
    r513 = DYMsg(self, @selector(dateLbl));
    r514 = DYMsg(r513, @selector(isHidden));
    if (!r514) goto label_0x40ad4c;
    goto label_0x40adbc;

label_0x40ad4c: ;
    r515 = DYMsg(self, @selector(dateLbl));
    r516 = DYMsg(r515, @selector(text));
    r517 = DYMsg(r516, @selector(length));
    if (((r517 == 0) & 1)) goto label_0x40adbc;
    r518 = DYMsg(self, @selector(dateLbl));
    r519 = DYMsg(r518, @selector(sizeThatFits:), v2);
    goto label_0x40adc4;

label_0x40adbc: ;

label_0x40adc4: ;
    r520 = DYMsg(self, @selector(authorLbl));
    r521 = DYMsg(r520, @selector(setFrame:), CGRectMake(64, (d12 + d8), d2, 21));
    if (!(r510 & 1)) goto label_0x40ae28;
    goto label_0x40ae48;

label_0x40ae28: ;

label_0x40ae48: ;
    r522 = DYMsg(self, @selector(verifiedBadgeIV));
    r523 = DYMsg(r522, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (!0) goto label_0x40ae84;
    goto label_0x40ae90;

label_0x40ae90: ;
    r524 = DYMsg(self, @selector(dateLbl));
    r525 = DYMsg(r524, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r526 = DYMsg(self, @selector(noticeLbl));
    r527 = DYMsg(r526, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r528 = hook_or_fn_0x45be08(r526);
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x40af3c;
    goto label_0x40af80;

label_0x40af3c: ;
    r529 = DYMsg(self, @selector(item));
    r530 = DYMsg(r529, @selector(isLiving));
    if (!(r530 & 1)) goto label_0x40af60;
    goto label_0x40af7c;

label_0x40af60: ;
    r531 = DYMsg(self, @selector(item));
    r532 = DYMsg(r531, @selector(hasActiveStory));

label_0x40af80: ;
    r533 = DYMsg(self, @selector(avatarIV));
    r534 = DYCallSDK(objc_getAssociatedObject, r533, "dix_reels_ring");
    if (!r532) goto label_0x40b1c4;
    if (r534) goto label_0x40b0d0;
    r535 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r536 = DYMsg(r535, @selector(setStartPoint:), v2);
    r537 = DYMsg(r535, @selector(setEndPoint:), v2);
    r538 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r539 = DYMsg(r538, @selector(setLineWidth:), v2);
    r540 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r541 = DYMsg(r540, @selector(CGColor));
    r542 = DYMsg(r538, @selector(setFillColor:), r541);
    r543 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r544 = DYMsg(r543, @selector(CGColor));
    r545 = DYMsg(r538, @selector(setStrokeColor:), r544);
    r546 = DYMsg(r535, @selector(setMask:), r538);
    r547 = DYMsg(self, @selector(contentView));
    r548 = DYMsg(r547, @selector(layer));
    r549 = DYMsg(self, @selector(avatarIV));
    r550 = DYMsg(r549, @selector(layer));
    r551 = DYMsg(r548, @selector(insertSublayer:below:), r535, r550);
    r552 = DYMsg(self, @selector(avatarIV));
    r553 = DYCallSDK(objc_setAssociatedObject, r552, "dix_reels_ring", r535, 1);

label_0x40b0d0: ;
    r554 = DYMsg(v0, @selector(setHidden:), 0);
    r555 = DYMsg(self, @selector(item));
    r556 = DYMsg(r555, @selector(isLiving));
    if (!r556) goto label_0x40b1d4;
    r557 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r558 = DYMsg(r557, @selector(CGColor));
    r559 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r560 = DYMsg(r559, @selector(CGColor));
    r561 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r562 = DYMsg(r561, @selector(CGColor));
    r563 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x878, 3);
    goto label_0x40b2d8;

label_0x40b1c4: ;
    if (!v0) goto label_0x40b3a8;
    r564 = DYMsg(v0, @selector(setHidden:), 1);
    goto label_0x40b3ac;

label_0x40b1d4: ;
    r565 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r566 = DYMsg(r565, @selector(CGColor));
    r567 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r568 = DYMsg(r567, @selector(CGColor));
    r569 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r570 = DYMsg(r569, @selector(CGColor));
    r571 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r572 = DYMsg(r571, @selector(CGColor));
    r573 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x858, 4);

label_0x40b2d8: ;
    r574 = DYMsg(v0, @selector(setColors:), v0);
    if ((r556 & 1)) goto label_0x40b2ec;
    r575 = DYMsg(self, @selector(avatarIV));
    r576 = DYMsg(r575, @selector(frame));
    r577 = DYCallSDK(CGRectInset, r576, v0);
    r578 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r579 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r580 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r581 = DYMsg(v0, @selector(bounds));
    r582 = DYCallSDK(CGRectInset, r581, 1);
    r583 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r584 = DYMsg(r583, @selector(CGPath));
    r585 = DYMsg(v0, @selector(mask));
    r586 = DYMsg(r585, @selector(setPath:), r584);
    r587 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    goto label_0x40b3ac;

label_0x40b3a8: ;

label_0x40b3ac: ;
    r588 = DYMsg(self, @selector(followBtn));
    r589 = DYMsg(r588, @selector(setFrame:), CGRectMake(8, d1, d2, 28));
    r590 = DYMsg(self, @selector(followBtn));
    r591 = DYMsg(r590, @selector(layer));
    r592 = DYMsg(r591, @selector(setCornerRadius:), 14);
    r593 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r594 = DYMsg(self, @selector(followBtn));
    r595 = DYMsg(r594, @selector(setBackgroundColor:), r593);
    r596 = DYMsg(self, @selector(followBtn));
    r597 = DYMsg(r596, @selector(layer));
    r598 = DYMsg(r597, @selector(setBorderWidth:), 0.0);
    r599 = DYMsg(self, @selector(followGlass));
    r600 = DYMsg(r599, @selector(frame));
    r601 = DYCallSDK(CGRectEqualToRect, r600, r593);
    r602 = DYMsg(self, @selector(followGlass));
    r603 = DYMsg(r602, @selector(setHidden:), @selector(iconOnlyMode));
    if ((r601 & 1)) goto label_0x40b4c8;
    r604 = DYMsg(self, @selector(followGlass));
    r605 = DYMsg(r604, @selector(setFrame:), CGRectMake(0.0, d1, d2, 28));

label_0x40b4c8: ;
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40b598;
    r606 = DYMsg(self, @selector(window));
    if (!r606) goto label_0x40b568;
    r607 = DYMsg(self, @selector(followGlassReady));
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x40b53c;
    r608 = DYMsg(self, @selector(followGlass));
    r609 = DYMsg(r608, @selector(effect));
    if ((r609 == 0)) goto label_0x40b540;
    goto label_0x40b568;

label_0x40b540: ;
    r610 = DYMsg(self, @selector(followGlass));
    r611 = hook_or_fn_0x492394(r610, 1, 1);
    r612 = DYMsg(self, @selector(setFollowGlassReady:), 1);

label_0x40b568: ;
    r613 = DYMsg(self, @selector(item));
    r614 = DYMsg(r613, @selector(isFollowed));

label_0x40b598: ;
    r615 = DYMsg(self, @selector(avatarIV));
    r616 = DYMsg(r615, @selector(setAlpha:), d0);
    r617 = DYMsg(self, @selector(authorLbl));
    r618 = DYMsg(r617, @selector(setAlpha:), d0);
    r619 = DYMsg(self, @selector(verifiedBadgeIV));
    r620 = DYMsg(r619, @selector(setAlpha:), d0);
    r621 = DYMsg(self, @selector(followGlass));
    r622 = DYMsg(r621, @selector(setAlpha:), d0);
    r623 = DYMsg(self, @selector(followBtn));
    r624 = DYMsg(r623, @selector(setAlpha:), d0);
    r625 = DYMsg(self, @selector(dateLbl));
    r626 = DYMsg(r625, @selector(setAlpha:), d0);
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40b828;
    r627 = DYMsg(self, @selector(avatarIV));
    r628 = hook_or_fn_0x4a17f4(r627, @"avatar");
    r629 = DYMsg(self, @selector(authorLbl));
    r630 = hook_or_fn_0x4a17f4(r629, @"nickname");
    r631 = DYMsg(self, @selector(verifiedBadgeIV));
    r632 = hook_or_fn_0x4a17f4(r631, @"badge");
    r633 = DYMsg(self, @selector(dateLbl));
    r634 = hook_or_fn_0x4a17f4(r633, @"handle");
    r635 = DYMsg(self, @selector(followGlass));
    r636 = hook_or_fn_0x4a17f4(r635, @"follow");
    r637 = DYMsg(self, @selector(followBtn));
    r638 = hook_or_fn_0x4a17f4(r637, @"follow");
    r639 = DYMsg(self, @selector(avatarIV));
    r640 = DYMsg(self, @selector(avatarIV));
    r641 = DYMsg(r640, @selector(alpha));
    r642 = hook_or_fn_0x4a17f4(r639, @"authorRow");
    r643 = DYMsg(self, @selector(authorLbl));
    r644 = DYMsg(self, @selector(authorLbl));
    r645 = DYMsg(r644, @selector(alpha));
    r646 = hook_or_fn_0x4a17f4(r643, @"authorRow");
    r647 = DYMsg(self, @selector(verifiedBadgeIV));
    r648 = DYMsg(self, @selector(verifiedBadgeIV));
    r649 = DYMsg(r648, @selector(alpha));
    r650 = hook_or_fn_0x4a17f4(r647, @"authorRow");
    r651 = DYMsg(self, @selector(dateLbl));
    r652 = DYMsg(self, @selector(dateLbl));
    r653 = DYMsg(r652, @selector(alpha));
    r654 = hook_or_fn_0x4a17f4(r651, @"authorRow");
    r655 = DYMsg(self, @selector(followGlass));
    r656 = DYMsg(self, @selector(followGlass));
    r657 = DYMsg(r656, @selector(alpha));
    r658 = hook_or_fn_0x4a17f4(r655, @"authorRow");
    r659 = DYMsg(self, @selector(followBtn));
    r660 = DYMsg(self, @selector(followBtn));
    r661 = DYMsg(r660, @selector(alpha));
    r662 = hook_or_fn_0x4a17f4(r659, @"authorRow");

label_0x40b828: ;
    r663 = DYMsg(self, @selector(avatarIV));
    r664 = DYCallSDK(objc_getAssociatedObject, r663, "dix_reels_ring");
    if (!r664) goto label_0x40b908;
    r665 = DYMsg(r664, @selector(isHidden));
    if ((r665 & 1)) goto label_0x40b908;
    r666 = DYMsg(self, @selector(avatarIV));
    r667 = DYMsg(r666, @selector(frame));
    r668 = DYCallSDK(CGRectInset, r667, "dix_reels_ring");
    r669 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r670 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r671 = DYMsg(r664, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r672 = DYMsg(self, @selector(avatarIV));
    r673 = DYMsg(r672, @selector(alpha));
    r674 = DYMsg(r664, @selector(setOpacity:), 1);
    r675 = DYMsg(r664, @selector(bounds));
    r676 = DYCallSDK(CGRectInset, r675, "dix_reels_ring", 1);
    r677 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r678 = DYMsg(r677, @selector(CGPath));
    r679 = DYMsg(r664, @selector(mask));
    r680 = DYMsg(r679, @selector(setPath:), r678);
    r681 = DYMsg(objc_getClass("CATransaction"), @selector(commit));

label_0x40b908: ;
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x40b92c;
    r682 = DYMsg(self, @selector(musicDiscGlass));
    r683 = DYMsg(r682, @selector(setHidden:), 1);
    goto label_0x40bd14;

label_0x40b92c: ;
    r684 = DYMsg(self, @selector(item));
    r685 = DYMsg(r684, @selector(rawAwemeModel));
    if (!r685) goto label_0x40b978;
    r686 = DYMsg(r685, @selector(valueForKey:), @"music");
    goto label_0x40b97c;

label_0x40b978: ;

label_0x40b97c: ;
    r687 = DYMsg(0, @selector(valueForKey:), @"musicID");
    if (!r687) goto label_0x40b9a8;
    goto label_0x40b9c8;

label_0x40b9a8: ;
    r688 = DYMsg(0, @selector(valueForKey:), @"idStr");
    r689 = DYCallSDK(objc_opt_respondsToSelector, r688, @selector(description), @"idStr");
    if (!(r689 & 1)) goto label_0x40b9f8;
    r690 = DYMsg(r688, @selector(description));
    goto label_0x40ba00;

label_0x40b9f8: ;

label_0x40ba00: ;
    r691 = DYMsg(self, @selector(setBoundMusicID:), @"");
    if (!(r689 & 1)) goto label_0x40ba14;

label_0x40ba1c: ;
    r692 = hook_or_fn_0x45c1e4(r685);
    r693 = DYMsg(r692, @selector(length));
    if (!r693) goto label_0x40bb14;
    r694 = DYMsg(self, @selector(loadedMusicURL));
    r695 = DYMsg(r692, @selector(isEqualToString:), r694);
    if ((r695 & 1)) goto label_0x40bb14;
    r696 = DYMsg(self, @selector(setLoadedMusicURL:), r692);
    r697 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r692);
    if (!r697) goto label_0x40bb10;
    *&local_0x6b0 = /* weak */ self;
    r698 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r699 = DYMsg(r698, @selector(dataTaskWithURL:completionHandler:), r697, &local_0x500);
    r700 = DYMsg(r699, @selector(resume));

label_0x40bb14: ;
    r701 = DYMsg(self, @selector(musicDiscGlass));
    r702 = DYMsg(r701, @selector(setHidden:), 0);
    r703 = DYMsg(self, @selector(musicDiscGlass));
    r704 = DYMsg(r703, @selector(setTransform:), &local_0x6b0);
    r705 = DYMsg(self, @selector(musicDiscGlass));
    r706 = DYMsg(r705, @selector(frame));
    r707 = DYCallSDK(CGRectEqualToRect, r706, &local_0x6b0);
    r708 = DYMsg(self, @selector(musicDiscGlass));
    r709 = DYMsg(r708, @selector(setFrame:), CGRectMake(((-38 + -44) + 3), 3, 14, d3));
    r710 = DYMsg(self, @selector(musicDiscGlass));
    r711 = DYMsg(r710, @selector(bounds));
    r712 = DYMsg(self, @selector(musicDiscBtn));
    r713 = DYMsg(r712, @selector(setFrame:), CGRectMake(((-38 + -44) + 3), 3, 14, d3));
    r714 = DYMsg(self, @selector(window));
    if (!r714) goto label_0x40bce4;
    if (!r707) goto label_0x40bca4;
    r715 = DYMsg(self, @selector(lastMusicGlassMode));
    if (r715 != ((r85 != 2) ? 1 : (1 + 1))) goto label_0x40bca4;
    r716 = DYMsg(self, @selector(musicDiscGlass));
    r717 = DYMsg(r716, @selector(effect));
    if ((r717 == 0)) goto label_0x40bca8;
    goto label_0x40bce4;

label_0x40bca8: ;
    r718 = DYMsg(self, @selector(musicDiscGlass));
    r719 = hook_or_fn_0x492394(r718, (r85 != 2), 1);
    r720 = DYMsg(self, @selector(setLastMusicGlassMode:), ((r85 != 2) ? 1 : (1 + 1)));

label_0x40bce4: ;
    r721 = DYMsg(self, @selector(musicDiscGlass));
    r722 = hook_or_fn_0x4a17f4(r721, @"musicDisc");
    r723 = DYMsg(self, @selector(ensureMusicDiscSpinning));
    if (stack_chk_guard != v8) goto label_0x40bd4c;
    return;

label_0x40bd4c: ;
    goto label_0x40bd60;

label_0x40bd60: ;
    goto label_0x40bda4;
    goto label_0x40bd70;
    if (w1 != 1) goto label_0x40bda4;
    r724 = DYCallSDK(objc_begin_catch, &local_0x6b0);
    r725 = DYMsg(self, @selector(setBoundMusicID:), @"");
    r726 = DYCallSDK(objc_end_catch, r724, @"");
    goto label_0x40ba1c;
    r727 = DYCallSDK(objc_end_catch, r726, @"");
    goto label_0x40bda4;
    r728 = __Unwind_Resume(r727, @"");

label_0x408728: ;
label_0x408c80: ;
label_0x408e68: ;
label_0x408fc4: ;
label_0x40950c: ;
label_0x409790: ;
label_0x4097c8: ;
label_0x409830: ;
label_0x409a40: ;
label_0x409bc0: ;
label_0x409d00: ;
label_0x409da4: ;
label_0x409dc0: ;
label_0x409eb0: ;
label_0x409ebc: ;
label_0x409ec0: ;
label_0x409ed8: ;
label_0x409ee4: ;
label_0x40a27c: ;
label_0x40a714: ;
label_0x40a738: ;
label_0x40a73c: ;
label_0x40a838: ;
label_0x40aba4: ;
label_0x40ae84: ;
label_0x40af7c: ;
label_0x40b2ec: ;
label_0x40b53c: ;
label_0x40b9c8: ;
label_0x40ba14: ;
label_0x40bb10: ;
label_0x40bca4: ;
label_0x40bd14: ;
label_0x40bd30: ;
label_0x40bd70: ;
label_0x40bda4: ;
    return;
}

// [0x40bda8..0x40bdf4]
- (void)handleSingleTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTogglePlay));
    if (!r1) goto label_0x40bdec;
    r2 = DYMsg(self, @selector(onTogglePlay));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x40bdec: ;
    return;
}

// [0x40bdf4..0x40be84]
- (void)handleAuthorTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40be7c;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(authorUID));
    r4 = DYMsg(self, @selector(item));
    r5 = DYMsg(r4, @selector(authorSecUID));
    r6 = hook_or_fn_0x3fac0c(r3, r5);
    return;

label_0x40be7c: ;
    return;
}

// [0x40be84..0x40bf34] // Keys: DYInsConfirmFollow
- (void)handleFollowTap {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40bf18;
    *&local_0x28 = /* weak */ self;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(isFollowed));
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r3 != 0) ? DYVal(@"确认取消关注？" ) : DYVal(@"确认关注该作者？")), &local_0x0);

label_0x40bf18: ;
    return;
    goto label_0x40bf2c;
    r5 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x40bf2c: ;
    return;
}

// [0x40bf34..0x40c110]
- (void)handleDoubleTap:(id)handleDoubleTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40c0f0;
    r2 = hook_or_fn_0x4727b0(r1, v30, handleDoubleTap);
    if (!r2) goto label_0x40bfa4;
    r3 = DYMsg(self, @selector(window));
    if (!r3) goto label_0x40bfec;
    r4 = DYMsg(self, @selector(window));
    r5 = DYMsg(handleDoubleTap, @selector(locationInView:), r4);
    goto label_0x40bff0;
    r6 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r7 = DYMsg(r6, @selector(impactOccurred));
    r8 = DYMsg(self, @selector(window));
    if (!r8) goto label_0x40c014;
    r9 = DYMsg(self, @selector(window));
    r10 = DYMsg(handleDoubleTap, @selector(locationInView:), r9);
    goto label_0x40c018;
    r11 = DYMsg(self, @selector(window));
    r12 = hook_or_fn_0x472fe8(r11, v30, r9);
    goto label_0x40c0f0;
    r13 = DYMsg(r11, @selector(item));
    r14 = DYMsg(r13, @selector(isLiked));
    if ((r14 & 1)) goto label_0x40c08c;
    r15 = DYMsg(r11, @selector(item));
    r16 = DYMsg(r15, @selector(setIsLiked:), 1);
    r17 = DYMsg(r11, @selector(item));
    r18 = DYMsg(r17, @selector(diggCount));
    r19 = DYMsg(r17, @selector(setDiggCount:), (r18 + 1));
    r20 = DYMsg(r11, @selector(item));
    r21 = hook_or_fn_0x4014f0(r20, 1, (r18 + 1));
    *&local_0x28 = /* weak */ r11;
    r22 = DYMsg(r11, @selector(likeBtn));
    r23 = DYMsg(r22, @selector(imageView));
    r24 = hook_or_fn_0x421dc0(r23, &local_0x0, (r18 + 1));
    return;
    goto label_0x40c108;
    r25 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x0, (r18 + 1));

label_0x40bfa4: ;
label_0x40bfec: ;
label_0x40bff0: ;
label_0x40c014: ;
label_0x40c018: ;
label_0x40c08c: ;
label_0x40c0f0: ;
label_0x40c108: ;
    return;
}

// [0x40c110..0x40c1c0] // Keys: DYInsConfirmLike
- (void)handleLikeTap {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40c1a4;
    *&local_0x28 = /* weak */ self;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(isLiked));
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r3 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x0);

label_0x40c1a4: ;
    return;
    goto label_0x40c1b8;
    r5 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x40c1b8: ;
    return;
}

// [0x40c1c0..0x40c254]
- (void)handleCommentTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(onComment));
    if (!r1) goto label_0x40c24c;
    r2 = DYMsg(self, @selector(item));
    if (!r2) goto label_0x40c24c;
    r3 = DYMsg(self, @selector(onComment));
    r4 = DYMsg(self, @selector(item));
    r5 = DYMsg(self, @selector(commentBtn));
    (r3[0x10])(r3, r4, r5);
    return;
    return;

label_0x40c24c: ;
    return;
}

// [0x40c254..0x40c2e8]
- (void)handleShareTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(onShare));
    if (!r1) goto label_0x40c2e0;
    r2 = DYMsg(self, @selector(item));
    if (!r2) goto label_0x40c2e0;
    r3 = DYMsg(self, @selector(onShare));
    r4 = DYMsg(self, @selector(item));
    r5 = DYMsg(self, @selector(shareBtn));
    (r3[0x10])(r3, r4, r5);
    return;
    return;

label_0x40c2e0: ;
    return;
}

// [0x40c2e8..0x40c394] // Keys: DYInsConfirmFavorite
- (void)handleSaveTap {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40c378;
    *&local_0x28 = /* weak */ self;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(isCollected));
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmFavorite", ((r3 != 0) ? DYVal(@"确认取消收藏？" ) : DYVal(@"确认收藏？")), &local_0x0);

label_0x40c378: ;
    return;
    goto label_0x40c38c;
    r5 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x40c38c: ;
    return;
}

// [0x40c394..0x40c410]
- (void)handleMoreTap {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(onMore));
    if (!r1) goto label_0x40c408;
    r2 = DYMsg(self, @selector(item));
    if (!r2) goto label_0x40c408;
    r3 = DYMsg(self, @selector(onMore));
    r4 = DYMsg(self, @selector(item));
    (r3[0x10])(r3, r4);
    return;
    return;

label_0x40c408: ;
    return;
}

// [0x40c410..0x40c4a4]
- (void)handleEnhancedMoreTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40c49c;
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(enhancedMoreBtn));
    r5 = DYMsg(self, @selector(item));
    r6 = DYMsg(r5, @selector(rawAwemeModel));
    r7 = hook_or_fn_0x3bd480(r4, 0, r6, 0);
    return;

label_0x40c49c: ;
    return;
}

// [0x40c4a4..0x40c5e4]
- (void)refreshSpeedProgressUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x8;
    double d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(onQueryProgress));
    if (!r1) goto label_0x40c5dc;
    r2 = DYMsg(self, @selector(onQueryProgress));
    r3 = (r2[0x10])(r2, &local_0x8, &local_0x0);
    if (!r3) goto label_0x40c5dc;
    if (d8 <= 0.1) goto label_0x40c5dc;
    r4 = hook_or_fn_0x40e378(r1, &local_0x8, &local_0x0);
    r5 = DYMsg(self, @selector(speedCurLbl));
    r6 = DYMsg(r5, @selector(setText:), r4);
    r7 = hook_or_fn_0x40e378(r4, &local_0x8, r4);
    r8 = DYMsg(self, @selector(speedDurLbl));
    r9 = DYMsg(r8, @selector(setText:), r7);
    r10 = DYMsg(self, @selector(speedTrackBg));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11, &local_0x8, r7);
    r13 = DYMsg(self, @selector(speedTrackBg));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectGetHeight, r14, &local_0x8, r7);
    r16 = DYMsg(self, @selector(speedTrackFill));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(0.0, 0.0, 1, d3));

label_0x40c5dc: ;
    return;
}

// [0x40c5e4..0x40c644]
- (void)applyCleanScreen:(BOOL)applyCleanScreen animated:(BOOL)animated {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(setCleanScreenActive:), applyCleanScreen);
    if (!animated) goto label_0x40c634;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, animated);
    goto label_0x40c638;
    (DYVal(&local_0x8[0x10]))(&local_0x8, _cmd, &local_0x8, animated);
    return;
    return;

label_0x40c634: ;
label_0x40c638: ;
    return;
}

// [0x40c644..0x40c6a4]
- (void)setChromeHiddenForSpeed:(BOOL)chromeHiddenForSpeed animated:(BOOL)animated {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(setSpeedHolding:), chromeHiddenForSpeed);
    if (!animated) goto label_0x40c694;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, animated);
    goto label_0x40c698;
    (DYVal(&local_0x8[0x10]))(&local_0x8, _cmd, &local_0x8, animated);
    return;
    return;

label_0x40c694: ;
label_0x40c698: ;
    return;
}

// [0x40c6a4..0x40c784]
- (void)handleUnlockSpeedTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(speedLocked));
    if (!r1) goto label_0x40c77c;
    r2 = DYMsg(self, @selector(setSpeedLocked:), 0);
    r3 = DYMsg(self, @selector(setSpeedLockArmed:), 0);
    r4 = DYMsg(self, @selector(setSpeedHolding:), 0);
    r5 = DYMsg(self, @selector(speedProgTimer));
    r6 = DYMsg(r5, @selector(invalidate));
    r7 = DYMsg(self, @selector(setSpeedProgTimer:), 0);
    r8 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r9 = DYMsg(r8, @selector(impactOccurred));
    r10 = DYMsg(self, @selector(onLongPressClear));
    if (!r10) goto label_0x40c73c;
    r11 = DYMsg(self, @selector(onLongPressClear));
    (r11[0x10])(r11, 0, 0);
    return;
    r12 = DYMsg(self, @selector(setChromeHiddenForSpeed:animated:), 0, 1);
    r13 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);

label_0x40c77c: ;
    return;

label_0x40c73c: ;
    return;
}

// [0x40c784..0x40cd88]
- (void)handleLongPress:(id)handleLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79;
    DYVal local_0x50, local_0xa0;
    DYVal v0, v2, v29, v3, v4, v5;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40cd58;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(isAlbum));
    if ((r3 & 1)) goto label_0x40cd58;
    r4 = DYMsg(self, @selector(contentView));
    r5 = DYMsg(handleLongPress, @selector(locationInView:), r4);
    r6 = DYMsg(handleLongPress, @selector(state));
    if (r6 != 1) goto label_0x40ca34;
    r7 = DYMsg(self, @selector(setSpeedPressStartY:), r4);
    r8 = DYMsg(self, @selector(setSpeedLockArmed:), 0);
    r9 = DYMsg(self, @selector(setSpeedLocked:), 0);
    r10 = DYMsg(self, @selector(setSpeedHolding:), 1);
    r11 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r12 = DYMsg(r11, @selector(impactOccurred));
    r13 = DYMsg(self, @selector(onLongPressClear));
    if (!r13) goto label_0x40c86c;
    r14 = DYMsg(self, @selector(onLongPressClear));
    (r14[0x10])(r14, 1, 0);
    return;
    r15 = DYMsg(self, @selector(setChromeHiddenForSpeed:animated:), 1, 1);
    r16 = DYMsg(self, @selector(speedLbl));
    r17 = DYMsg(r16, @selector(setText:), @"︾  下滑松手锁定 2 倍速");
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"︾  下滑松手锁定 2 倍速", 1);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(self, @selector(speedPill));
    r21 = DYMsg(r20, @selector(layer));
    r22 = DYMsg(r21, @selector(setBorderColor:), r19);
    r23 = DYMsg(self, @selector(speedPill));
    r24 = DYMsg(r23, @selector(setHidden:), 0);
    r25 = DYMsg(self, @selector(speedProgressWrap));
    r26 = DYMsg(r25, @selector(setHidden:), 0);
    r27 = DYMsg(self, @selector(refreshSpeedProgressUI));
    r28 = DYMsg(self, @selector(speedProgTimer));
    r29 = DYMsg(r28, @selector(invalidate));
    *(v29 - 0x58) = /* weak */ self;
    r30 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, (v29 - 0x80), v4);
    r31 = DYMsg(self, @selector(setSpeedProgTimer:), r30);
    r32 = DYMsg(self, @selector(contentView));
    r33 = DYMsg(self, @selector(speedProgressWrap));
    r34 = DYMsg(r32, @selector(bringSubviewToFront:), r33);
    r35 = DYMsg(self, @selector(contentView));
    r36 = DYMsg(self, @selector(speedPill));
    r37 = DYMsg(r35, @selector(bringSubviewToFront:), r36);
    r38 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), (v29 - 0xa8), (v29 - 0x80));
    goto label_0x40cd58;
    r39 = DYMsg(handleLongPress, @selector(state));
    if (r39 != 2) goto label_0x40caf8;
    r40 = DYMsg(self, @selector(speedPressStartY));
    r41 = DYMsg(self, @selector(speedLockArmed));
    if (r41 == ((1.60807e-314 - 0.16) > 34)) goto label_0x40cd58;
    r42 = DYMsg(self, @selector(setSpeedLockArmed:), ((1.60807e-314 - 0.16) > 34));
    r43 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r44 = DYMsg(r43, @selector(impactOccurred));
    r45 = DYMsg(self, @selector(speedLbl));
    r46 = DYMsg(r45, @selector(setText:), (((1.60807e-314 - 0.16) > 34) ? @"松手锁定 2 倍速" : @"︾  下滑松手锁定 2 倍速"));
    if ((1.60807e-314 - 0.16) <= 34) goto label_0x40ccd0;
    r47 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (((1.60807e-314 - 0.16) > 34) ? @"松手锁定 2 倍速" : @"︾  下滑松手锁定 2 倍速"), (v29 - 0x80), v4, v5);
    goto label_0x40cce8;
    r48 = DYMsg(handleLongPress, @selector(state));
    if (r48 == 3) goto label_0x40cb1c;
    r49 = DYMsg(handleLongPress, @selector(state));
    if (r49 == 4) goto label_0x40cb1c;
    r50 = DYMsg(handleLongPress, @selector(state));
    if (r50 != 5) goto label_0x40cd58;

label_0x40cb1c: ;
    r51 = DYMsg(self, @selector(speedProgTimer));
    r52 = DYMsg(r51, @selector(invalidate));
    r53 = DYMsg(self, @selector(setSpeedProgTimer:), 0);
    r54 = DYMsg(self, @selector(setSpeedHolding:), 0);
    r55 = DYMsg(handleLongPress, @selector(state));
    if (r55 != 3) goto label_0x40cc40;
    r56 = DYMsg(self, @selector(speedLockArmed));
    if (!r56) goto label_0x40cc40;
    r57 = DYMsg(self, @selector(setSpeedLocked:), 1);
    r58 = DYMsg(self, @selector(setSpeedLockArmed:), 0);
    r59 = DYMsg(self, @selector(speedLbl));
    r60 = DYMsg(r59, @selector(setText:), @"2x 倍速中 · 点此恢复");
    r61 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"2x 倍速中 · 点此恢复", v3);
    r62 = DYMsg(r61, @selector(CGColor));
    r63 = DYMsg(self, @selector(speedPill));
    r64 = DYMsg(r63, @selector(layer));
    r65 = DYMsg(r64, @selector(setBorderColor:), r62);
    r66 = DYMsg(self, @selector(setChromeHiddenForSpeed:animated:), 0, 1);
    goto label_0x40ccc8;
    r67 = DYMsg(self, @selector(setSpeedLocked:), 0);
    r68 = DYMsg(self, @selector(setSpeedLockArmed:), 0);
    r69 = DYMsg(self, @selector(onLongPressClear));
    if (!r69) goto label_0x40cc84;
    r70 = DYMsg(self, @selector(onLongPressClear));
    (r70[0x10])(r70, 0, 0, &local_0x50);
    return;
    r71 = DYMsg(self, @selector(setChromeHiddenForSpeed:animated:), 0, 1);

label_0x40ccc8: ;
    r72 = DYMsg(v0, @selector(animateWithDuration:animations:completion:), v2, v3, v4);
    goto label_0x40cd58;

label_0x40ccd0: ;
    r73 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r74 = DYMsg(r73, @selector(CGColor));
    r75 = DYMsg(self, @selector(speedPill));
    r76 = DYMsg(r75, @selector(layer));
    r77 = DYMsg(r76, @selector(setBorderColor:), r74);
    r78 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0xa0, v3);
    return;
    goto label_0x40cd7c;
    r79 = __Unwind_Resume(handleLongPress, &local_0xa0);

label_0x40c86c: ;
label_0x40ca34: ;
label_0x40caf8: ;
label_0x40cc40: ;
label_0x40cc84: ;
label_0x40cce8: ;
label_0x40cd58: ;
label_0x40cd7c: ;
    return;
}

// [0x40cd88..0x40ceb4]
- (void)handleRepostTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v29, v30;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40ce98;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(itemID));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x40ce98;
    r5 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r6 = DYMsg(r5, @selector(impactOccurred));
    r7 = hook_or_fn_0x45ede0(r5, v30, 0);
    r8 = DYMsg(self, @selector(item));
    r9 = DYMsg(r8, @selector(itemID));
    r10 = hook_or_fn_0x444e6c(r9, v30, 0);
    *(v29 - 0x38) = /* weak */ self;
    r11 = DYMsg(self, @selector(repostBtn));
    r12 = hook_or_fn_0x400fec(r11, r10, &local_0x8);

label_0x40ce98: ;
    return;
    goto label_0x40ceac;
    r13 = __Unwind_Resume((&local_0x8 + 0x28));

label_0x40ceac: ;
    return;
}

// [0x40ceb4..0x40d07c]
- (void)handleCaptionTap:(id)handleCaptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(item));
    if (!r1) goto label_0x40d070;
    r2 = DYMsg(self, @selector(item));
    r3 = DYMsg(r2, @selector(captionText));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x40d070;
    r5 = DYMsg(self, @selector(item));
    r6 = DYMsg(r5, @selector(captionExpanded));
    r7 = DYMsg(self, @selector(item));
    if (!(r6 & 1)) goto label_0x40cf58;
    r8 = DYMsg(r7, @selector(captionText));
    r9 = DYMsg(r8, @selector(length));
    goto label_0x40cf60;

label_0x40cf58: ;
    r10 = DYMsg(v0, @selector(collapsedVisibleLen));
    r11 = DYMsg(self, @selector(captionLbl));
    r12 = DYMsg(self, @selector(captionLbl));
    r13 = DYMsg(handleCaptionTap, @selector(locationInView:), r12);
    r14 = DYMsg(self, @selector(item));
    r15 = DYMsg(r14, @selector(textLinks));
    r16 = hook_or_fn_0x4006b0(r11, r15, r10);
    if (!r16) goto label_0x40cfec;
    r17 = hook_or_fn_0x4008dc(r16, r15, r10);
    goto label_0x40d06c;

label_0x40cfec: ;
    r18 = DYMsg(self, @selector(item));
    r19 = DYMsg(r18, @selector(captionExpanded));
    if (!r19) goto label_0x40d00c;
    goto label_0x40d030;

label_0x40d00c: ;
    r20 = DYMsg(self, @selector(item));
    r21 = DYMsg(r20, @selector(captionTruncated));
    if (!r21) goto label_0x40d06c;

label_0x40d030: ;
    r22 = DYMsg(self, @selector(item));
    r23 = DYMsg(r22, @selector(captionExpanded));
    r24 = DYMsg(self, @selector(item));
    r25 = DYMsg(r24, @selector(setCaptionExpanded:), v2);
    r26 = DYMsg(self, @selector(refreshControls));
    r27 = DYMsg(self, @selector(setNeedsLayout));

label_0x40d070: ;
    return;

label_0x40cf60: ;
label_0x40d06c: ;
    return;
}

// [0x40d07c..0x40d088]
- (id)item {
    return self->_item;
}

// [0x40d088..0x40d0b4]
- (void)setItem:(id)item {
    self->_item = item;
    return;
}

// [0x40d0b4..0x40d0c0]
- (id)mediaContainer {
    return self->_mediaContainer;
}

// [0x40d0c0..0x40d0ec]
- (void)setMediaContainer:(id)mediaContainer {
    self->_mediaContainer = mediaContainer;
    return;
}

// [0x40d0ec..0x40d0f8]
- (id)coverIV {
    return self->_coverIV;
}

// [0x40d0f8..0x40d124]
- (void)setCoverIV:(id)coverIV {
    self->_coverIV = coverIV;
    return;
}

// [0x40d124..0x40d130]
- (id)albumSV {
    return self->_albumSV;
}

// [0x40d130..0x40d15c]
- (void)setAlbumSV:(id)albumSV {
    self->_albumSV = albumSV;
    return;
}

// [0x40d15c..0x40d168]
- (id)albumPagePill {
    return self->_albumPagePill;
}

// [0x40d168..0x40d194]
- (void)setAlbumPagePill:(id)albumPagePill {
    self->_albumPagePill = albumPagePill;
    return;
}

// [0x40d194..0x40d1a0]
- (id)albumPageLbl {
    return self->_albumPageLbl;
}

// [0x40d1a0..0x40d1cc]
- (void)setAlbumPageLbl:(id)albumPageLbl {
    self->_albumPageLbl = albumPageLbl;
    return;
}

// [0x40d1cc..0x40d1d8]
- (id)albumBarContainer {
    return self->_albumBarContainer;
}

// [0x40d1d8..0x40d204]
- (void)setAlbumBarContainer:(id)albumBarContainer {
    self->_albumBarContainer = albumBarContainer;
    return;
}

// [0x40d204..0x40d210]
- (id)albumBarSegs {
    return self->_albumBarSegs;
}

// [0x40d210..0x40d23c]
- (void)setAlbumBarSegs:(id)albumBarSegs {
    self->_albumBarSegs = albumBarSegs;
    return;
}

// [0x40d23c..0x40d248]
- (id)bottomGrad {
    return self->_bottomGrad;
}

// [0x40d248..0x40d274]
- (void)setBottomGrad:(id)bottomGrad {
    self->_bottomGrad = bottomGrad;
    return;
}

// [0x40d274..0x40d280]
- (id)avatarIV {
    return self->_avatarIV;
}

// [0x40d280..0x40d2ac]
- (void)setAvatarIV:(id)avatarIV {
    self->_avatarIV = avatarIV;
    return;
}

// [0x40d2ac..0x40d2b8]
- (id)authorLbl {
    return self->_authorLbl;
}

// [0x40d2b8..0x40d2e4]
- (void)setAuthorLbl:(id)authorLbl {
    self->_authorLbl = authorLbl;
    return;
}

// [0x40d2e4..0x40d2f0]
- (id)followBtn {
    return self->_followBtn;
}

// [0x40d2f0..0x40d31c]
- (void)setFollowBtn:(id)followBtn {
    self->_followBtn = followBtn;
    return;
}

// [0x40d31c..0x40d328]
- (id)dateLbl {
    return self->_dateLbl;
}

// [0x40d328..0x40d354]
- (void)setDateLbl:(id)dateLbl {
    self->_dateLbl = dateLbl;
    return;
}

// [0x40d354..0x40d360]
- (id)noticeLbl {
    return self->_noticeLbl;
}

// [0x40d360..0x40d38c]
- (void)setNoticeLbl:(id)noticeLbl {
    self->_noticeLbl = noticeLbl;
    return;
}

// [0x40d38c..0x40d398]
- (id)captionLbl {
    return self->_captionLbl;
}

// [0x40d398..0x40d3c4]
- (void)setCaptionLbl:(id)captionLbl {
    self->_captionLbl = captionLbl;
    return;
}

// [0x40d3c4..0x40d3d0]
- (id)musicLbl {
    return self->_musicLbl;
}

// [0x40d3d0..0x40d3fc]
- (void)setMusicLbl:(id)musicLbl {
    self->_musicLbl = musicLbl;
    return;
}

// [0x40d3fc..0x40d408]
- (id)likeBtn {
    return self->_likeBtn;
}

// [0x40d408..0x40d434]
- (void)setLikeBtn:(id)likeBtn {
    self->_likeBtn = likeBtn;
    return;
}

// [0x40d434..0x40d440]
- (id)likeLbl {
    return self->_likeLbl;
}

// [0x40d440..0x40d46c]
- (void)setLikeLbl:(id)likeLbl {
    self->_likeLbl = likeLbl;
    return;
}

// [0x40d46c..0x40d478]
- (id)commentBtn {
    return self->_commentBtn;
}

// [0x40d478..0x40d4a4]
- (void)setCommentBtn:(id)commentBtn {
    self->_commentBtn = commentBtn;
    return;
}

// [0x40d4a4..0x40d4b0]
- (id)commentLbl {
    return self->_commentLbl;
}

// [0x40d4b0..0x40d4dc]
- (void)setCommentLbl:(id)commentLbl {
    self->_commentLbl = commentLbl;
    return;
}

// [0x40d4dc..0x40d4e8]
- (id)repostBtn {
    return self->_repostBtn;
}

// [0x40d4e8..0x40d514]
- (void)setRepostBtn:(id)repostBtn {
    self->_repostBtn = repostBtn;
    return;
}

// [0x40d514..0x40d520]
- (id)repostLbl {
    return self->_repostLbl;
}

// [0x40d520..0x40d54c]
- (void)setRepostLbl:(id)repostLbl {
    self->_repostLbl = repostLbl;
    return;
}

// [0x40d54c..0x40d558]
- (id)shareBtn {
    return self->_shareBtn;
}

// [0x40d558..0x40d584]
- (void)setShareBtn:(id)shareBtn {
    self->_shareBtn = shareBtn;
    return;
}

// [0x40d584..0x40d590]
- (id)shareLbl {
    return self->_shareLbl;
}

// [0x40d590..0x40d5bc]
- (void)setShareLbl:(id)shareLbl {
    self->_shareLbl = shareLbl;
    return;
}

// [0x40d5bc..0x40d5c8]
- (id)saveBtn {
    return self->_saveBtn;
}

// [0x40d5c8..0x40d5f4]
- (void)setSaveBtn:(id)saveBtn {
    self->_saveBtn = saveBtn;
    return;
}

// [0x40d5f4..0x40d600]
- (id)saveLbl {
    return self->_saveLbl;
}

// [0x40d600..0x40d62c]
- (void)setSaveLbl:(id)saveLbl {
    self->_saveLbl = saveLbl;
    return;
}

// [0x40d62c..0x40d638]
- (id)verifiedBadgeIV {
    return self->_verifiedBadgeIV;
}

// [0x40d638..0x40d664]
- (void)setVerifiedBadgeIV:(id)verifiedBadgeIV {
    self->_verifiedBadgeIV = verifiedBadgeIV;
    return;
}

// [0x40d664..0x40d670]
- (id)followGlass {
    return self->_followGlass;
}

// [0x40d670..0x40d69c]
- (void)setFollowGlass:(id)followGlass {
    self->_followGlass = followGlass;
    return;
}

// [0x40d69c..0x40d6a8]
- (id)xPillGlasses {
    return self->_xPillGlasses;
}

// [0x40d6a8..0x40d6d4]
- (void)setXPillGlasses:(id)xPillGlasses {
    self->_xPillGlasses = xPillGlasses;
    return;
}

// [0x40d6d4..0x40d6e0]
- (NSInteger)lastXGlassMode {
    return self->_lastXGlassMode;
}

// [0x40d6e0..0x40d6ec]
- (void)setLastXGlassMode:(NSInteger)lastXGlassMode {
    self->_lastXGlassMode = lastXGlassMode;
    return;
}

// [0x40d6ec..0x40d6f8]
- (BOOL)followGlassReady {
    return self->_followGlassReady;
}

// [0x40d6f8..0x40d704]
- (void)setFollowGlassReady:(BOOL)followGlassReady {
    self->_followGlassReady = followGlassReady;
    return;
}

// [0x40d704..0x40d710]
- (id)musicDiscGlass {
    return self->_musicDiscGlass;
}

// [0x40d710..0x40d73c]
- (void)setMusicDiscGlass:(id)musicDiscGlass {
    self->_musicDiscGlass = musicDiscGlass;
    return;
}

// [0x40d73c..0x40d748]
- (id)musicDiscBtn {
    return self->_musicDiscBtn;
}

// [0x40d748..0x40d774]
- (void)setMusicDiscBtn:(id)musicDiscBtn {
    self->_musicDiscBtn = musicDiscBtn;
    return;
}

// [0x40d774..0x40d780]
- (id)musicCoverIV {
    return self->_musicCoverIV;
}

// [0x40d780..0x40d7ac]
- (void)setMusicCoverIV:(id)musicCoverIV {
    self->_musicCoverIV = musicCoverIV;
    return;
}

// [0x40d7ac..0x40d7b8]
- (NSInteger)lastMusicGlassMode {
    return self->_lastMusicGlassMode;
}

// [0x40d7b8..0x40d7c4]
- (void)setLastMusicGlassMode:(NSInteger)lastMusicGlassMode {
    self->_lastMusicGlassMode = lastMusicGlassMode;
    return;
}

// [0x40d7c4..0x40d7d0]
- (id)loadedMusicURL {
    return self->_loadedMusicURL;
}

// [0x40d7d0..0x40d7dc]
- (void)setLoadedMusicURL:(id)loadedMusicURL {
    self->_loadedMusicURL = loadedMusicURL;
    return;
}

// [0x40d7dc..0x40d7e8]
- (id)boundMusicID {
    return self->_boundMusicID;
}

// [0x40d7e8..0x40d7f4]
- (void)setBoundMusicID:(id)boundMusicID {
    self->_boundMusicID = boundMusicID;
    return;
}

// [0x40d7f4..0x40d800]
- (id)xProgTrack {
    return self->_xProgTrack;
}

// [0x40d800..0x40d82c]
- (void)setXProgTrack:(id)xProgTrack {
    self->_xProgTrack = xProgTrack;
    return;
}

// [0x40d82c..0x40d838]
- (id)xProgFill {
    return self->_xProgFill;
}

// [0x40d838..0x40d864]
- (void)setXProgFill:(id)xProgFill {
    self->_xProgFill = xProgFill;
    return;
}

// [0x40d864..0x40d870]
- (id)xProgLeftTimeLbl {
    return self->_xProgLeftTimeLbl;
}

// [0x40d870..0x40d89c]
- (void)setXProgLeftTimeLbl:(id)xProgLeftTimeLbl {
    self->_xProgLeftTimeLbl = xProgLeftTimeLbl;
    return;
}

// [0x40d89c..0x40d8a8]
- (id)xProgRightTimeLbl {
    return self->_xProgRightTimeLbl;
}

// [0x40d8a8..0x40d8d4]
- (void)setXProgRightTimeLbl:(id)xProgRightTimeLbl {
    self->_xProgRightTimeLbl = xProgRightTimeLbl;
    return;
}

// [0x40d8d4..0x40d8e0]
- (id)xProgTimer {
    return self->_xProgTimer;
}

// [0x40d8e0..0x40d90c]
- (void)setXProgTimer:(id)xProgTimer {
    self->_xProgTimer = xProgTimer;
    return;
}

// [0x40d90c..0x40d918]
- (id)moreBtn {
    return self->_moreBtn;
}

// [0x40d918..0x40d944]
- (void)setMoreBtn:(id)moreBtn {
    self->_moreBtn = moreBtn;
    return;
}

// [0x40d944..0x40d950]
- (id)enhancedMoreBtn {
    return self->_enhancedMoreBtn;
}

// [0x40d950..0x40d97c]
- (void)setEnhancedMoreBtn:(id)enhancedMoreBtn {
    self->_enhancedMoreBtn = enhancedMoreBtn;
    return;
}

// [0x40d97c..0x40d988]
- (id)enhancedMoreIconIV {
    return self->_enhancedMoreIconIV;
}

// [0x40d988..0x40d9b4]
- (void)setEnhancedMoreIconIV:(id)enhancedMoreIconIV {
    self->_enhancedMoreIconIV = enhancedMoreIconIV;
    return;
}

// [0x40d9b4..0x40d9c0]
- (id)pauseGlassView {
    return self->_pauseGlassView;
}

// [0x40d9c0..0x40d9ec]
- (void)setPauseGlassView:(id)pauseGlassView {
    self->_pauseGlassView = pauseGlassView;
    return;
}

// [0x40d9ec..0x40d9f8]
- (id)speedProgressWrap {
    return self->_speedProgressWrap;
}

// [0x40d9f8..0x40da24]
- (void)setSpeedProgressWrap:(id)speedProgressWrap {
    self->_speedProgressWrap = speedProgressWrap;
    return;
}

// [0x40da24..0x40da30]
- (id)speedCurLbl {
    return self->_speedCurLbl;
}

// [0x40da30..0x40da5c]
- (void)setSpeedCurLbl:(id)speedCurLbl {
    self->_speedCurLbl = speedCurLbl;
    return;
}

// [0x40da5c..0x40da68]
- (id)speedDurLbl {
    return self->_speedDurLbl;
}

// [0x40da68..0x40da94]
- (void)setSpeedDurLbl:(id)speedDurLbl {
    self->_speedDurLbl = speedDurLbl;
    return;
}

// [0x40da94..0x40daa0]
- (id)speedTrackBg {
    return self->_speedTrackBg;
}

// [0x40daa0..0x40dacc]
- (void)setSpeedTrackBg:(id)speedTrackBg {
    self->_speedTrackBg = speedTrackBg;
    return;
}

// [0x40dacc..0x40dad8]
- (id)speedTrackFill {
    return self->_speedTrackFill;
}

// [0x40dad8..0x40db04]
- (void)setSpeedTrackFill:(id)speedTrackFill {
    self->_speedTrackFill = speedTrackFill;
    return;
}

// [0x40db04..0x40db10]
- (id)speedPill {
    return self->_speedPill;
}

// [0x40db10..0x40db3c]
- (void)setSpeedPill:(id)speedPill {
    self->_speedPill = speedPill;
    return;
}

// [0x40db3c..0x40db48]
- (id)speedLbl {
    return self->_speedLbl;
}

// [0x40db48..0x40db74]
- (void)setSpeedLbl:(id)speedLbl {
    self->_speedLbl = speedLbl;
    return;
}

// [0x40db74..0x40db80]
- (id)speedProgTimer {
    return self->_speedProgTimer;
}

// [0x40db80..0x40dbac]
- (void)setSpeedProgTimer:(id)speedProgTimer {
    self->_speedProgTimer = speedProgTimer;
    return;
}

// [0x40dbac..0x40dbb8]
- (double)speedPressStartY {
    return self->_speedPressStartY;
}

// [0x40dbb8..0x40dbc4]
- (void)setSpeedPressStartY:(double)speedPressStartY {
    self->_speedPressStartY = speedPressStartY;
    return;
}

// [0x40dbc4..0x40dbd0]
- (BOOL)speedLockArmed {
    return self->_speedLockArmed;
}

// [0x40dbd0..0x40dbdc]
- (void)setSpeedLockArmed:(BOOL)speedLockArmed {
    self->_speedLockArmed = speedLockArmed;
    return;
}

// [0x40dbdc..0x40dbe8]
- (BOOL)speedLocked {
    return self->_speedLocked;
}

// [0x40dbe8..0x40dbf4]
- (void)setSpeedLocked:(BOOL)speedLocked {
    self->_speedLocked = speedLocked;
    return;
}

// [0x40dbf4..0x40dc00]
- (BOOL)speedHolding {
    return self->_speedHolding;
}

// [0x40dc00..0x40dc0c]
- (void)setSpeedHolding:(BOOL)speedHolding {
    self->_speedHolding = speedHolding;
    return;
}

// [0x40dc0c..0x40dc18]
- (BOOL)cleanScreenActive {
    return self->_cleanScreenActive;
}

// [0x40dc18..0x40dc24]
- (void)setCleanScreenActive:(BOOL)cleanScreenActive {
    self->_cleanScreenActive = cleanScreenActive;
    return;
}

// [0x40dc24..0x40dc30]
- (id /* block */)onTogglePlay {
    return self->_onTogglePlay;
}

// [0x40dc30..0x40dc3c]
- (void)setOnTogglePlay:(id /* block */)onTogglePlay {
    self->_onTogglePlay = onTogglePlay;
    return;
}

// [0x40dc3c..0x40dc48]
- (id /* block */)onToggleHeroMute {
    return self->_onToggleHeroMute;
}

// [0x40dc48..0x40dc54]
- (void)setOnToggleHeroMute:(id /* block */)onToggleHeroMute {
    self->_onToggleHeroMute = onToggleHeroMute;
    return;
}

// [0x40dc54..0x40dc60]
- (id /* block */)onLongPressClear {
    return self->_onLongPressClear;
}

// [0x40dc60..0x40dc6c]
- (void)setOnLongPressClear:(id /* block */)onLongPressClear {
    self->_onLongPressClear = onLongPressClear;
    return;
}

// [0x40dc6c..0x40dc78]
- (id /* block */)onQueryProgress {
    return self->_onQueryProgress;
}

// [0x40dc78..0x40dc84]
- (void)setOnQueryProgress:(id /* block */)onQueryProgress {
    self->_onQueryProgress = onQueryProgress;
    return;
}

// [0x40dc84..0x40dc90]
- (id /* block */)onComment {
    return self->_onComment;
}

// [0x40dc90..0x40dc9c]
- (void)setOnComment:(id /* block */)onComment {
    self->_onComment = onComment;
    return;
}

// [0x40dc9c..0x40dca8]
- (id /* block */)onShare {
    return self->_onShare;
}

// [0x40dca8..0x40dcb4]
- (void)setOnShare:(id /* block */)onShare {
    self->_onShare = onShare;
    return;
}

// [0x40dcb4..0x40dcc0]
- (id /* block */)onMore {
    return self->_onMore;
}

// [0x40dcc0..0x40dccc]
- (void)setOnMore:(id /* block */)onMore {
    self->_onMore = onMore;
    return;
}

// [0x40dccc..0x40dcd8]
- (id /* block */)onStateChanged {
    return self->_onStateChanged;
}

// [0x40dcd8..0x40dce4]
- (void)setOnStateChanged:(id /* block */)onStateChanged {
    self->_onStateChanged = onStateChanged;
    return;
}


@end
