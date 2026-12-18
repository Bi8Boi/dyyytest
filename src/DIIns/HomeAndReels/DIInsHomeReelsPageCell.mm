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
    r2 = [(id)*(arg0 + 0x28) refreshControls];
    r3 = [(id)*(arg0 + 0x28) onStateChanged];
    if (!r3) goto label_0x40df10;
    r4 = [(id)*(arg0 + 0x28) onStateChanged];
    r5 = (r4[0x10])(r4, 0, &local_0x8, arg3);
    goto label_0x40df68;
    r6 = hook_or_fn_0x444b5c(*(arg0 + 0x28), 0, &local_0x8, arg3);
    r7 = [(id)*(arg0 + 0x28) refreshControls];
    r8 = [(id)*(arg0 + 0x28) onStateChanged];
    if (!r8) goto label_0x40df68;
    r9 = [(id)*(arg0 + 0x28) onStateChanged];
    return (r9[0x10])(r9, 0, &local_0x8, arg3);

label_0x40df68: ;
    if ((arg0[0x30] - 1) hi 1) goto label_0x40e038;
    r10 = [(id)*(arg0 + 0x28) onShare];
    if (!r10) goto label_0x40e034;
    r11 = [(id)*(arg0 + 0x28) item];
    if (!r11) goto label_0x40e038;
    if (arg0[0x30] != 1) goto label_0x40dfcc;
    r12 = hook_or_fn_0x3cdab8(*(arg0 + 0x28));
    goto label_0x40dfd0;

label_0x40dfcc: ;
    r13 = hook_or_fn_0x3cdb14();
    r14 = [(id)*(arg0 + 0x28) onShare];
    r15 = [(id)*(arg0 + 0x28) item];
    r16 = [(id)*(arg0 + 0x28) repostBtn];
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
    r1 = [(id)*(arg0 + 0x20) refreshControls];
    r2 = [(id)*(arg0 + 0x20) onStateChanged];
    if (!r2) goto label_0x40e0bc;
    r3 = [(id)*(arg0 + 0x20) onStateChanged];
    return (r3[0x10])(r3, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x40e0bc: ;
    return v0;
}

// [0x40e0c4..0x40e0e8]
DYVal hook_or_fn_0x40e0c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) refreshSpeedProgressUI];
    return *(arg0 + 0x20);
}

// [0x40e0e8..0x40e12c]
DYVal hook_or_fn_0x40e0e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] speedPill];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] speedProgressWrap];
    r4 = [(id)r3 setAlpha:1];
    return r3;
}

// [0x40e12c..0x40e148]
DYVal hook_or_fn_0x40e12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] setNeedsLayout];
    return [arg0[0x20] layoutIfNeeded];
}

// [0x40e148..0x40e17c]
DYVal hook_or_fn_0x40e148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] speedProgressWrap];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] setNeedsLayout];
    return [arg0[0x20] layoutIfNeeded];
}

// [0x40e17c..0x40e1a8]
DYVal hook_or_fn_0x40e17c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] speedProgressWrap];
    r2 = [(id)r1 setHidden:1];
    return r1;
}

// [0x40e1a8..0x40e1ec]
DYVal hook_or_fn_0x40e1a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] speedPill];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] speedProgressWrap];
    r4 = [(id)r3 setAlpha:0.0];
    return r3;
}

// [0x40e1ec..0x40e274]
DYVal hook_or_fn_0x40e1ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    double d8 = 0.0;
    if (!arg1) goto label_0x40e26c;
    r1 = [arg0[0x20] speedLocked];
    if ((r1 & 1)) goto label_0x40e26c;
    r2 = [arg0[0x20] speedPill];
    r3 = [(id)r2 alpha];
    if (d8 <= 0.05) goto label_0x40e26c;
    r4 = [arg0[0x20] speedPill];
    r5 = [(id)r4 setHidden:1];
    r6 = [arg0[0x20] speedProgressWrap];
    r7 = [(id)r6 setHidden:1];
    return r6;

label_0x40e26c: ;
    return v0;
}

// [0x40e274..0x40e2b8]
DYVal hook_or_fn_0x40e274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] speedPill];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] speedProgressWrap];
    r4 = [(id)r3 setAlpha:0.0];
    return r3;
}

// [0x40e2b8..0x40e340]
DYVal hook_or_fn_0x40e2b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    double d8 = 0.0;
    if (!arg1) goto label_0x40e338;
    r1 = [arg0[0x20] speedLocked];
    if ((r1 & 1)) goto label_0x40e338;
    r2 = [arg0[0x20] speedPill];
    r3 = [(id)r2 alpha];
    if (d8 <= 0.05) goto label_0x40e338;
    r4 = [arg0[0x20] speedPill];
    r5 = [(id)r4 setHidden:1];
    r6 = [arg0[0x20] speedProgressWrap];
    r7 = [(id)r6 setHidden:1];
    return r6;

label_0x40e338: ;
    return v0;
}

// [0x40e340..0x40e35c]
DYVal hook_or_fn_0x40e340(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] setNeedsLayout];
    return [arg0[0x20] layoutIfNeeded];
}

// [0x40e35c..0x40e378]
DYVal hook_or_fn_0x40e35c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] setNeedsLayout];
    return [arg0[0x20] layoutIfNeeded];
}

// [0x40e378..0x40e3cc] // Refs: NSString
DYVal hook_or_fn_0x40e378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSString stringWithFormat:@"%ld:%02ld"];
    return r1;
}

// [0x40e3cc..0x40e520] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x40e3cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x40e518;
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x40e518;
    r2 = [(id)*(arg0 + 0x20) item];
    r3 = [(id)r2 isCollected];
    r4 = [(id)*(arg0 + 0x20) item];
    r5 = [(id)r4 setIsCollected:arg2];
    r6 = [(id)*(arg0 + 0x20) item];
    r7 = [(id)*(arg0 + 0x20) item];
    r8 = [(id)r7 isCollected];
    r9 = hook_or_fn_0x400bb0(r6, r8, arg2, arg3);
    r10 = [(id)*(arg0 + 0x20) refreshControls];
    r11 = [(id)*(arg0 + 0x20) saveBtn];
    r12 = hook_or_fn_0x400d20(r11, r8, arg2, arg3);
    r13 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r14 = [(id)r13 impactOccurred];
    r15 = [(id)*(arg0 + 0x20) onStateChanged];
    if (!r15) goto label_0x40e518;
    r16 = [(id)*(arg0 + 0x20) onStateChanged];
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
    r1 = [(id)*(arg0 + 0x20) item];
    if (!r1) goto label_0x40e7ac;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [(id)*(arg0 + 0x20) item];
    r5 = [(id)r4 isLiked];
    r6 = [(id)*(arg0 + 0x20) item];
    if (!r5) goto label_0x40e6a4;
    r7 = [(id)r6 setIsLiked:0];
    r8 = [(id)*(arg0 + 0x20) item];
    r9 = [(id)r8 setLikedPresetIdx:-1];
    r10 = [(id)*(arg0 + 0x20) item];
    r11 = [(id)r10 diggCount];
    r12 = [(id)*(arg0 + 0x20) item];
    r13 = [(id)r12 setDiggCount:(((r11 > 1) ? r11 : (0 + 1)) - 1)];
    r14 = [(id)*(arg0 + 0x20) item];
    r15 = hook_or_fn_0x4014f0(r14, 0, (((r11 > 1) ? r11 : (0 + 1)) - 1), arg3);
    r16 = [(id)*(arg0 + 0x20) refreshControls];
    r17 = [(id)*(arg0 + 0x20) onStateChanged];
    if (!r17) goto label_0x40e7ac;
    r18 = [(id)*(arg0 + 0x20) onStateChanged];
    return (r18[0x10])(r18, 0, (((r11 > 1) ? r11 : (0 + 1)) - 1), arg3);
    return *(arg0 + 0x20);

label_0x40e6a4: ;
    r19 = [(id)v0 setIsLiked:1];
    r20 = [(id)*(*(arg0 + 0x20) + 0x20) item];
    r21 = [(id)r20 diggCount];
    r22 = [(id)r20 setDiggCount:(r21 + 1)];
    r23 = [(id)*(*(arg0 + 0x20) + 0x20) item];
    r24 = hook_or_fn_0x4014f0(r23, 1, (r21 + 1));
    r25 = [(id)*(*(arg0 + 0x20) + 0x20) item];
    r26 = [(id)r25 diggCount];
    r27 = hook_or_fn_0x3f5154(r26, 1, (r21 + 1));
    r28 = [(id)*(*(arg0 + 0x20) + 0x20) likeLbl];
    r29 = [(id)r28 setText:r27];
    r30 = [(id)*(*(arg0 + 0x20) + 0x20) likeBtn];
    r31 = [(id)r30 imageView];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x404e00;
    r2 = [UIColor blackColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor blackColor];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [NSMutableArray array];
    r1->_albumBarSegs = r7;
    r8 = [UIView new];
    r1->_mediaContainer = r8;
    r9 = [UIColor blackColor];
    r10 = [r1->_mediaContainer setBackgroundColor:r9];
    r11 = [r1->_mediaContainer setClipsToBounds:1];
    r12 = [(id)r1 contentView];
    r13 = [(id)r12 addSubview:r1->_mediaContainer];
    r14 = [UIImageView new];
    r1->_coverIV = r14;
    r15 = [r1->_coverIV setContentMode:1];
    r16 = [r1->_coverIV setClipsToBounds:1];
    r17 = [r1->_mediaContainer addSubview:r1->_coverIV];
    r18 = [UIScrollView new];
    r1->_albumSV = r18;
    r19 = [r1->_albumSV setPagingEnabled:1];
    r20 = [r1->_albumSV setShowsHorizontalScrollIndicator:0];
    r21 = [r1->_albumSV setDelegate:r1];
    r22 = [r1->_albumSV setHidden:1];
    r23 = [r1->_mediaContainer addSubview:r1->_albumSV];
    r24 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleDoubleTap:)];
    r25 = [(id)r24 setNumberOfTapsRequired:2];
    r26 = [r1->_mediaContainer addGestureRecognizer:r24];
    r27 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleSingleTap)];
    r28 = [(id)r27 requireGestureRecognizerToFail:r1];
    r29 = [r1->_mediaContainer addGestureRecognizer:r27];
    r30 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleLongPress:)];
    r31 = [(id)r30 setMinimumPressDuration:r1];
    r32 = [r1->_mediaContainer addGestureRecognizer:r30];
    r33 = CAGradientLayer.layer;
    r1->_bottomGrad = r33;
    r34 = [UIColor colorWithWhite:r30 alpha:@selector(handleLongPress:)];
    r35 = [(id)r34 CGColor];
    r36 = [UIColor colorWithWhite:r30 alpha:@selector(handleLongPress:)];
    r37 = [(id)r36 CGColor];
    r38 = [UIColor colorWithWhite:r30 alpha:@selector(handleLongPress:)];
    r39 = [(id)r38 CGColor];
    r40 = [NSArray arrayWithObjects:(v29 - 0x98) count:3];
    r41 = [r1->_bottomGrad setColors:r40];
    r42 = [r1->_bottomGrad setLocations:@[@(0.0), @(0.55), @(1.0)]];
    r43 = [(id)r1 contentView];
    r44 = [(id)r43 layer];
    r45 = [(id)r44 addSublayer:r1->_bottomGrad];
    r46 = [UIBlurEffect effectWithStyle:20];
    r47 = [[UIVisualEffectView alloc] initWithEffect:r46];
    r1->_albumPagePill = r47;
    r48 = [r1->_albumPagePill layer];
    r49 = [(id)r48 setCornerRadius:12];
    r50 = [r1->_albumPagePill setClipsToBounds:1];
    r51 = [r1->_albumPagePill setHidden:1];
    r52 = [(id)r1 contentView];
    r53 = [(id)r52 addSubview:r1->_albumPagePill];
    r54 = [UILabel new];
    r1->_albumPageLbl = r54;
    r55 = [UIFont systemFontOfSize:r1->_albumPagePill weight:3];
    r56 = [r1->_albumPageLbl setFont:r55];
    r57 = [UIColor whiteColor];
    r58 = [r1->_albumPageLbl setTextColor:r57];
    r59 = [UIView new];
    r1->_speedProgressWrap = r59;
    r60 = [r1->_speedProgressWrap setAlpha:0.0];
    r61 = [r1->_speedProgressWrap setHidden:1];
    r62 = [r1->_speedProgressWrap setUserInteractionEnabled:0];
    r63 = [(id)r1 contentView];
    r64 = [(id)r63 addSubview:r1->_speedProgressWrap];
    r65 = [UILabel new];
    r1->_speedCurLbl = r65;
    r66 = [UIFont monospacedDigitSystemFontOfSize:r1->_speedProgressWrap weight:3];
    r67 = [r1->_speedCurLbl setFont:r66];
    r68 = [UIColor colorWithWhite:r66 alpha:3];
    r69 = [r1->_speedCurLbl setTextColor:r68];
    r70 = [r1->_speedCurLbl setText:@"0:00"];
    r71 = [r1->_speedProgressWrap addSubview:r1->_speedCurLbl];
    r72 = [UILabel new];
    r1->_speedDurLbl = r72;
    r73 = [UIFont monospacedDigitSystemFontOfSize:r1->_speedCurLbl weight:3];
    r74 = [r1->_speedDurLbl setFont:r73];
    r75 = [UIColor colorWithWhite:r73 alpha:3];
    r76 = [r1->_speedDurLbl setTextColor:r75];
    r77 = [r1->_speedDurLbl setTextAlignment:2];
    r78 = [r1->_speedDurLbl setText:@"0:00"];
    r79 = [r1->_speedProgressWrap addSubview:r1->_speedDurLbl];
    r80 = [UIView new];
    r1->_speedTrackBg = r80;
    r81 = [UIColor colorWithWhite:r1->_speedDurLbl alpha:3];
    r82 = [r1->_speedTrackBg setBackgroundColor:r81];
    r83 = [r1->_speedTrackBg layer];
    r84 = [(id)r83 setCornerRadius:1.5];
    r85 = [r1->_speedTrackBg setClipsToBounds:1];
    r86 = [r1->_speedProgressWrap addSubview:r1->_speedTrackBg];
    r87 = [UIView new];
    r1->_speedTrackFill = r87;
    r88 = [UIColor whiteColor];
    r89 = [r1->_speedTrackFill setBackgroundColor:r88];
    r90 = [r1->_speedTrackFill layer];
    r91 = [(id)r90 setCornerRadius:1.5];
    r92 = [r1->_speedTrackBg addSubview:r1->_speedTrackFill];
    r93 = [UIBlurEffect effectWithStyle:16];
    r94 = hook_or_fn_0x038560(r93, 26, 0, 0);
    if (!r94) goto label_0x403da4;
    r95 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x403da4;
    r96 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r95, 0, 0);
    if (!(r96 & 1)) goto label_0x403da4;
    r97 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r95, 1);
    r98 = [UIVisualEffect class];
    r99 = DY_SDK_CALL(objc_opt_isKindOfClass, r97, r98, 1, 0);
    if (!(r99 & 1)) goto label_0x403da0;

label_0x403da4: ;
    r100 = [[UIVisualEffectView alloc] initWithEffect:r97];
    r1->_speedPill = r100;
    r101 = [r1->_speedPill layer];
    r102 = [(id)r101 setCornerRadius:18];
    r103 = [r1->_speedPill layer];
    r104 = [(id)r103 setCornerCurve:(*kCACornerCurveContinuous)];
    r105 = [r1->_speedPill layer];
    r106 = [(id)r105 setBorderWidth:0.6];
    r107 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:v3];
    r108 = [(id)r107 CGColor];
    r109 = [r1->_speedPill layer];
    r110 = [(id)r109 setBorderColor:r108];
    r111 = [r1->_speedPill setClipsToBounds:1];
    r112 = [r1->_speedPill setAlpha:0.0];
    r113 = [r1->_speedPill setHidden:1];
    r114 = [r1->_speedPill setUserInteractionEnabled:1];
    r115 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleUnlockSpeedTap)];
    r116 = [r1->_speedPill addGestureRecognizer:r115];
    r117 = [UILabel new];
    r1->_speedLbl = r117;
    r118 = [r1->_speedLbl setText:@"︾  下滑松手锁定 2 倍速"];
    r119 = [r1->_speedLbl setTextAlignment:1];
    r120 = [UIFont systemFontOfSize:1 weight:@selector(handleUnlockSpeedTap)];
    r121 = [r1->_speedLbl setFont:r120];
    r122 = [UIColor whiteColor];
    r123 = [r1->_speedLbl setTextColor:r122];
    r124 = [r1->_speedPill contentView];
    r125 = [(id)r124 addSubview:r1->_speedLbl];
    r126 = [(id)r1 contentView];
    r127 = [(id)r126 addSubview:r1->_speedPill];
    r128 = [r1->_albumPageLbl setTextAlignment:1];
    r129 = [r1->_albumPagePill contentView];
    r130 = [(id)r129 addSubview:r1->_albumPageLbl];
    r131 = [UIButton buttonWithType:0];
    r1->_enhancedMoreBtn = r131;
    r132 = [r1->_enhancedMoreBtn setClipsToBounds:0];
    r133 = [r1->_enhancedMoreBtn addTarget:r1 action:@selector(handleEnhancedMoreTap) forControlEvents:64];
    r134 = [[UIImageView alloc] initWithFrame:CGRectMake(8, 8, 28, 28)];
    r1->_enhancedMoreIconIV = r134;
    r135 = [r1->_enhancedMoreIconIV setUserInteractionEnabled:0];
    r136 = [UIColor blackColor];
    r137 = [(id)r136 CGColor];
    r138 = [r1->_enhancedMoreIconIV layer];
    r139 = [(id)r138 setShadowColor:r137];
    r140 = [r1->_enhancedMoreIconIV layer];
    r141 = [(id)r140 setShadowOpacity:r137];
    r142 = [r1->_enhancedMoreIconIV layer];
    r143 = [(id)r142 setShadowRadius:r137];
    r144 = [r1->_enhancedMoreIconIV layer];
    r145 = [(id)r144 setShadowOffset:r137];
    r146 = [r1->_enhancedMoreBtn addSubview:r1->_enhancedMoreIconIV];
    r147 = [(id)r1 contentView];
    r148 = [(id)r147 addSubview:r1->_enhancedMoreBtn];
    r149 = [UIView new];
    r1->_albumBarContainer = r149;
    r150 = [r1->_albumBarContainer setUserInteractionEnabled:0];
    r151 = [r1->_albumBarContainer setHidden:1];
    r152 = [(id)r1 contentView];
    r153 = [(id)r152 addSubview:r1->_albumBarContainer];
    r154 = [[DIInsHeroGlassPauseView alloc] initWithFrame:CGRectMake(0.0, 0.0, 64, 112)];
    r1->_pauseGlassView = r154;
    *&local_0xc0 = /* weak */ r1;
    r155 = [r1->_pauseGlassView setOnToggleMute:&local_0x98];
    r156 = [r1->_pauseGlassView setOnResumePlay:&local_0x70];
    r157 = [(id)r1 contentView];
    r158 = [(id)r157 addSubview:r1->_pauseGlassView];
    r159 = [UIImageView new];
    r1->_avatarIV = r159;
    r160 = [r1->_avatarIV setContentMode:2];
    r161 = [r1->_avatarIV setClipsToBounds:1];
    r162 = [r1->_avatarIV layer];
    r163 = [(id)r162 setCornerRadius:18];
    r164 = [r1->_avatarIV layer];
    r165 = [(id)r164 setBorderWidth:1];
    r166 = [UIColor colorWithWhite:1 alpha:@selector(handleEnhancedMoreTap)];
    r167 = [(id)r166 CGColor];
    r168 = [r1->_avatarIV layer];
    r169 = [(id)r168 setBorderColor:r167];
    r170 = [r1->_avatarIV setUserInteractionEnabled:1];
    r171 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleAuthorTap)];
    r172 = [r1->_avatarIV addGestureRecognizer:r171];
    r173 = [(id)r1 contentView];
    r174 = [(id)r173 addSubview:r1->_avatarIV];
    r175 = [UILabel new];
    r1->_authorLbl = r175;
    r176 = [UIFont systemFontOfSize:r1->_avatarIV weight:@selector(handleAuthorTap)];
    r177 = [r1->_authorLbl setFont:r176];
    r178 = [UIColor whiteColor];
    r179 = [r1->_authorLbl setTextColor:r178];
    r180 = [r1->_authorLbl setUserInteractionEnabled:1];
    r181 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleAuthorTap)];
    r182 = [r1->_authorLbl addGestureRecognizer:r181];
    r183 = [(id)r1 contentView];
    r184 = [(id)r183 addSubview:r1->_authorLbl];
    r185 = [UIImageView new];
    r1->_verifiedBadgeIV = r185;
    r186 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:@selector(handleAuthorTap)];
    r187 = [UIImage systemImageNamed:@"checkmark.seal.fill" withConfiguration:r186];
    r188 = [(id)r187 imageWithRenderingMode:2];
    r189 = [r1->_verifiedBadgeIV setImage:r188];
    r190 = [UIColor colorWithRed:r188 green:r186 blue:64 alpha:v5];
    r191 = [r1->_verifiedBadgeIV setTintColor:r190];
    r192 = [r1->_verifiedBadgeIV setContentMode:1];
    r193 = [r1->_verifiedBadgeIV setHidden:1];
    r194 = [(id)r1 contentView];
    r195 = [(id)r194 addSubview:r1->_verifiedBadgeIV];
    r196 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_followGlass = r196;
    r197 = [r1->_followGlass setUserInteractionEnabled:0];
    r198 = [r1->_followGlass setHidden:1];
    r199 = [(id)r1 contentView];
    r200 = [(id)r199 addSubview:r1->_followGlass];
    r201 = [UIButton buttonWithType:0];
    r1->_followBtn = r201;
    r202 = [UIFont systemFontOfSize:0 weight:r186];
    r203 = [r1->_followBtn titleLabel];
    r204 = [(id)r203 setFont:r202];
    r205 = [r1->_followBtn layer];
    r206 = [(id)r205 setCornerRadius:8];
    r207 = [r1->_followBtn layer];
    r208 = [(id)r207 setBorderWidth:1.2];
    r209 = [UIColor colorWithWhite:r202 alpha:r186];
    r210 = [(id)r209 CGColor];
    r211 = [r1->_followBtn layer];
    r212 = [(id)r211 setBorderColor:r210];
    r213 = [UIColor whiteColor];
    r214 = [r1->_followBtn setTitleColor:r213 forState:0];
    r215 = [r1->_followBtn addTarget:r1 action:@selector(handleFollowTap) forControlEvents:64];
    r216 = [(id)r1 contentView];
    r217 = [(id)r216 addSubview:r1->_followBtn];
    r218 = [UILabel new];
    r1->_dateLbl = r218;
    r219 = [UIFont systemFontOfSize:r1->_followBtn weight:@selector(handleFollowTap)];
    r220 = [r1->_dateLbl setFont:r219];
    r221 = [UIColor colorWithWhite:r219 alpha:@selector(handleFollowTap)];
    r222 = [r1->_dateLbl setTextColor:r221];
    r223 = [r1->_dateLbl setHidden:1];
    r224 = [(id)r1 contentView];
    r225 = [(id)r224 addSubview:r1->_dateLbl];
    r226 = [UILabel new];
    r1->_noticeLbl = r226;
    r227 = [UIFont systemFontOfSize:r1->_dateLbl weight:@selector(handleFollowTap)];
    r228 = [r1->_noticeLbl setFont:r227];
    r229 = [UIColor colorWithWhite:r227 alpha:@selector(handleFollowTap)];
    r230 = [r1->_noticeLbl setTextColor:r229];
    r231 = [r1->_noticeLbl setLineBreakMode:4];
    r232 = [r1->_noticeLbl setHidden:1];
    r233 = [(id)r1 contentView];
    r234 = [(id)r233 addSubview:r1->_noticeLbl];
    r235 = [UILabel new];
    r1->_captionLbl = r235;
    r236 = [r1->_captionLbl setNumberOfLines:1];
    r237 = [r1->_captionLbl setLineBreakMode:4];
    r238 = [r1->_captionLbl setUserInteractionEnabled:1];
    r239 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleCaptionTap:)];
    r240 = [r1->_captionLbl addGestureRecognizer:r239];
    r241 = [(id)r1 contentView];
    r242 = [(id)r241 addSubview:r1->_captionLbl];
    r243 = [UILabel new];
    r1->_musicLbl = r243;
    r244 = [UIFont systemFontOfSize:r1->_captionLbl weight:@selector(handleCaptionTap:)];
    r245 = [r1->_musicLbl setFont:r244];
    r246 = [UIColor colorWithWhite:r244 alpha:@selector(handleCaptionTap:)];
    r247 = [r1->_musicLbl setTextColor:r246];
    r248 = [r1->_musicLbl setLineBreakMode:4];
    r249 = [(id)r1 contentView];
    r250 = [(id)r249 addSubview:r1->_musicLbl];
    r251 = [NSMutableDictionary dictionary];
    r252 = [@[@"comment", @"like", @"fav", @"share"] countByEnumeratingWithState:&local_0x30 objects:&local_0xd8 count:16];
    if (!r252) goto label_0x4047fc;

label_0x404790: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4047a0;
    r253 = DY_SDK_CALL(objc_enumerationMutation, @[@"comment", @"like", @"fav", @"share"]);

label_0x4047a0: ;
    r254 = [[UIVisualEffectView alloc] initWithEffect:0];
    r255 = [(id)r254 setUserInteractionEnabled:0];
    r256 = [(id)r254 setHidden:1];
    r257 = [(id)r1 contentView];
    r258 = [(id)r257 addSubview:r254];
    r259 = [(id)r251 setObject:r254 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r252) goto label_0x404794;
    r260 = [@[@"comment", @"like", @"fav", @"share"] countByEnumeratingWithState:&local_0x30 objects:&local_0xd8 count:16];
    if (r260) goto label_0x404790;
    r261 = [(id)r251 copy];
    r1->_xPillGlasses = r261;
    r262 = [(id)r1 makeRightBtn:@selector(handleLikeTap)];
    r1->_likeBtn = r262;
    r263 = [(id)r1 makeRightLbl];
    r1->_likeLbl = r263;
    r264 = [(id)r1 makeRightBtn:@selector(handleCommentTap)];
    r1->_commentBtn = r264;
    r265 = [(id)r1 makeRightLbl];
    r1->_commentLbl = r265;
    r266 = [(id)r1 makeRightBtn:@selector(handleRepostTap)];
    r1->_repostBtn = r266;
    r267 = [(id)r1 makeRightLbl];
    r1->_repostLbl = r267;
    r268 = [(id)r1 makeRightBtn:@selector(handleShareTap)];
    r1->_shareBtn = r268;
    r269 = [(id)r1 makeRightLbl];
    r1->_shareLbl = r269;
    r270 = [(id)r1 makeRightBtn:@selector(handleSaveTap)];
    r1->_saveBtn = r270;
    r271 = [(id)r1 makeRightLbl];
    r1->_saveLbl = r271;
    r272 = [r1->_saveLbl setHidden:1];
    r273 = [(id)r1 makeRightBtn:@selector(handleMoreTap)];
    r1->_moreBtn = r273;
    r274 = [UIView new];
    r1->_xProgTrack = r274;
    r275 = [UIColor colorWithWhite:@selector(handleMoreTap) alpha:&local_0xd8];
    r276 = [r1->_xProgTrack setBackgroundColor:r275];
    r277 = [r1->_xProgTrack layer];
    r278 = [(id)r277 setCornerRadius:1.25];
    r279 = [r1->_xProgTrack setClipsToBounds:1];
    r280 = [r1->_xProgTrack setUserInteractionEnabled:0];
    r281 = [r1->_xProgTrack setHidden:1];
    r282 = [(id)r1 contentView];
    r283 = [(id)r282 addSubview:r1->_xProgTrack];
    r284 = [UIView new];
    r1->_xProgFill = r284;
    r285 = [UIColor colorWithWhite:r1->_xProgTrack alpha:&local_0xd8];
    r286 = [r1->_xProgFill setBackgroundColor:r285];
    r287 = [r1->_xProgFill layer];
    r288 = [(id)r287 setCornerRadius:1.25];
    r289 = [r1->_xProgTrack addSubview:r1->_xProgFill];
    r290 = [UIFont monospacedDigitSystemFontOfSize:r1->_xProgFill weight:&local_0xd8];
    r291 = [UILabel new];
    r1->_xProgLeftTimeLbl = r291;
    r292 = [r1->_xProgLeftTimeLbl setFont:r290];
    r293 = [UIColor colorWithWhite:r290 alpha:&local_0xd8];
    r294 = [r1->_xProgLeftTimeLbl setTextColor:r293];
    r295 = [UIColor colorWithWhite:r293 alpha:&local_0xd8];
    r296 = [r1->_xProgLeftTimeLbl setShadowColor:r295];
    r297 = [r1->_xProgLeftTimeLbl setShadowOffset:r295];
    r298 = [r1->_xProgLeftTimeLbl setUserInteractionEnabled:0];
    r299 = [r1->_xProgLeftTimeLbl setHidden:1];
    r300 = [(id)r1 contentView];
    r301 = [(id)r300 addSubview:r1->_xProgLeftTimeLbl];
    r302 = [UILabel new];
    r1->_xProgRightTimeLbl = r302;
    r303 = [r1->_xProgRightTimeLbl setFont:r290];
    r304 = [UIColor colorWithWhite:r290 alpha:&local_0xd8];
    r305 = [r1->_xProgRightTimeLbl setTextColor:r304];
    r306 = [r1->_xProgRightTimeLbl setTextAlignment:2];
    r307 = [UIColor colorWithWhite:2 alpha:&local_0xd8];
    r308 = [r1->_xProgRightTimeLbl setShadowColor:r307];
    r309 = [r1->_xProgRightTimeLbl setShadowOffset:r307];
    r310 = [r1->_xProgRightTimeLbl setUserInteractionEnabled:0];
    r311 = [r1->_xProgRightTimeLbl setHidden:1];
    r312 = [(id)r1 contentView];
    r313 = [(id)r312 addSubview:r1->_xProgRightTimeLbl];
    r314 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_musicDiscGlass = r314;
    r315 = [r1->_musicDiscGlass setFrame:CGRectMake(0.0, 0.0, 38, d3)];
    r316 = [r1->_musicDiscGlass setHidden:1];
    r317 = [(id)r1 contentView];
    r318 = [(id)r317 addSubview:r1->_musicDiscGlass];
    r319 = [UIButton buttonWithType:0];
    r1->_musicDiscBtn = r319;
    r320 = [r1->_musicDiscGlass bounds];
    r321 = [r1->_musicDiscBtn setFrame:CGRectMake(0.0, 0.0, 38, d3)];
    r322 = [UIColor clearColor];
    r323 = [r1->_musicDiscBtn setBackgroundColor:r322];
    r324 = [r1->_musicDiscBtn addTarget:r1 action:@selector(handleMusicDiscTap) forControlEvents:64];
    r325 = [r1->_musicDiscGlass contentView];
    r326 = [(id)r325 addSubview:r1->_musicDiscBtn];
    r327 = [[UIImageView alloc] initWithFrame:CGRectMake(6, 6, 26, 26)];
    r1->_musicCoverIV = r327;
    r328 = [r1->_musicCoverIV layer];
    r329 = [(id)r328 setCornerRadius:13];
    r330 = [r1->_musicCoverIV setClipsToBounds:1];
    r331 = [r1->_musicCoverIV setContentMode:2];
    r332 = [UIColor colorWithWhite:2 alpha:@selector(handleMusicDiscTap)];
    r333 = [r1->_musicCoverIV setBackgroundColor:r332];
    r334 = [r1->_musicCoverIV layer];
    r335 = [(id)r334 setBorderWidth:1];
    r336 = [UIColor colorWithWhite:r332 alpha:@selector(handleMusicDiscTap)];
    r337 = [(id)r336 CGColor];
    r338 = [r1->_musicCoverIV layer];
    r339 = [(id)r338 setBorderColor:r337];
    r340 = [r1->_musicCoverIV setUserInteractionEnabled:0];
    r341 = [r1->_musicDiscBtn addSubview:r1->_musicCoverIV];
    r342 = NSNotificationCenter.defaultCenter;
    r343 = [(id)r342 addObserver:r1 selector:@selector(handleRightStackLiveChanged) name:@"DIInsRightStackLiveDidChangeNotification" object:0];
    if ((*stack_chk_guard) != &local_0x98) goto label_0x404e24;
    return r1;

label_0x404e24: ;
    if (w1 != 1) goto label_0x404e84;
    r344 = DY_SDK_CALL(objc_begin_catch, v0);
    r345 = DY_SDK_CALL(objc_end_catch, r344);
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
    r1 = [self window];
    if (!r1) goto label_0x404ebc;
    r2 = [self setNeedsLayout];
    [self layoutIfNeeded];
    return;

label_0x404ebc: ;
    return;
}

// [0x404ec4..0x404f18]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self->_speedProgTimer invalidate];
    r4 = [self->_xProgTimer invalidate];
    r5 = [super dealloc];
    return;
}

// [0x404f18..0x4050e4]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x58;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super prepareForReuse];
    r2 = [self xProgTimer];
    r3 = [(id)r2 invalidate];
    r4 = [self setXProgTimer:0];
    r5 = [self xProgFill];
    r6 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = [self mediaContainer];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 sublayers];
    r10 = [(id)r9 copy];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r11) goto label_0x405024;

label_0x404fe0: ;
    if ((*v8) == (*CGRectZero)) goto label_0x404ff0;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = [AVPlayerLayer class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r13);
    if (!(r14 & 1)) goto label_0x40500c;
    r15 = [(*v8)[0] removeFromSuperlayer];
    if ((0 + 1) < r11) goto label_0x404fe4;
    r16 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r16) goto label_0x404fe0;
    r17 = [self coverIV];
    r18 = [(id)r17 setImage:0];
    r19 = [self avatarIV];
    r20 = [(id)r19 setImage:0];
    r21 = [self musicCoverIV];
    r22 = [(id)r21 setImage:0];
    r23 = [self setLoadedMusicURL:0];
    r24 = [self setBoundMusicID:0];
    r25 = [self pauseGlassView];
    r26 = [(id)r25 setAlpha:0.0];
    r27 = [self pauseGlassView];
    r28 = [(id)r27 setHidden:1];
    r29 = [self setChromeAlpha:1];
    if ((*stack_chk_guard) != (*v8)) goto label_0x4050e0;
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
    r1 = [self avatarIV];
    r2 = [self authorLbl];
    r3 = [self verifiedBadgeIV];
    r4 = [self followGlass];
    r5 = [self followBtn];
    r6 = [self musicDiscGlass];
    r7 = [self dateLbl];
    r8 = [self noticeLbl];
    r9 = [self captionLbl];
    r10 = [self musicLbl];
    r11 = [self likeBtn];
    r12 = [self likeLbl];
    r13 = [self commentBtn];
    r14 = [self commentLbl];
    r15 = [self repostBtn];
    r16 = [self repostLbl];
    r17 = [self shareBtn];
    r18 = [self shareLbl];
    r19 = [self saveBtn];
    r20 = [self saveLbl];
    r21 = [self moreBtn];
    r22 = [self albumPagePill];
    r23 = [self albumBarContainer];
    r24 = [self xProgTrack];
    r25 = [self xProgLeftTimeLbl];
    r26 = [self xProgRightTimeLbl];
    r27 = [NSArray arrayWithObjects:&local_0x190 count:26];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf0) count:16];
    if (!r28) goto label_0x405438;

label_0x405404: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x405414;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x405414: ;
    r30 = [v8[0] setAlpha:d0];
    if ((0 + 1) < r28) goto label_0x405408;
    r31 = [(id)r27 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf0) count:16];
    if (r31) goto label_0x405404;
    r32 = [self xPillGlasses];
    r33 = [(id)r32 allValues];
    r34 = [(id)r33 countByEnumeratingWithState:&local_0x90 objects:&local_0x110 count:16];
    if (!r34) goto label_0x4054ac;

label_0x405478: ;
    if ((*v8) == (*v8)) goto label_0x405488;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);

label_0x405488: ;
    r36 = [v8[0] setAlpha:d0];
    if ((0 + 1) < r34) goto label_0x40547c;
    r37 = [(id)r33 countByEnumeratingWithState:&local_0x90 objects:&local_0x110 count:16];
    if (r37) goto label_0x405478;
    r38 = hook_or_fn_0x44d0c8(r33, &local_0x90, &local_0x110);
    r39 = [self bottomGrad];
    r40 = [(id)r39 setOpacity:&local_0x90];
    if ((*stack_chk_guard) != v8) goto label_0x4054f0;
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
    r1 = [self musicCoverIV];
    if (!r1) goto label_0x405580;
    r2 = [self musicDiscGlass];
    r3 = [(id)r2 isHidden];
    if ((r3 & 1)) goto label_0x405580;
    r4 = [self musicCoverIV];
    r5 = [(id)r4 layer];
    r6 = [(id)r5 animationForKey:@"dix_home_music_spin"];
    if (!r6) goto label_0x405588;

label_0x405580: ;
    return;

label_0x405588: ;
    r7 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r8 = [(id)r7 setFromValue:0x8024d0];
    r9 = [(id)r7 setToValue:@(6.283185307179586)];
    r10 = [(id)r7 setDuration:@(6.283185307179586)];
    r11 = [(id)r7 setRepeatCount:@(6.283185307179586)];
    r12 = [(id)r7 setRemovedOnCompletion:0];
    r13 = [self musicCoverIV];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 addAnimation:r7 forKey:@"dix_home_music_spin"];
    return;
}

// [0x405618..0x4056e4]
- (void)handleMusicDiscTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self boundMusicID];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x4056dc;
    r5 = [self boundMusicID];
    r6 = [NSString stringWithFormat:@"snssdk1128://music/detail/%@"];
    r7 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", @"snssdk1128://music/detail/%@");
    r8 = DY_SDK_CALL(NSSelectorFromString, @"openURLString:", @"snssdk1128://music/detail/%@");
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x4056d0;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r7, @"snssdk1128://music/detail/%@");
    if ((r9 & 1)) goto label_0x4056c8;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r8, @"snssdk1128://music/detail/%@");
    if (!(r10 & 1)) goto label_0x4056d0;
    r11 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r8, r6);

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
    r1 = [DIHomeUFIButton buttonWithType:0];
    r2 = [(id)r1 imageView];
    r3 = [(id)r2 setContentMode:1];
    r4 = [UIColor blackColor];
    r5 = [(id)r4 CGColor];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setShadowColor:r5];
    r8 = [(id)r1 layer];
    r9 = [(id)r8 setShadowOpacity:r5];
    r10 = [(id)r1 layer];
    r11 = [(id)r10 setShadowRadius:r5];
    r12 = [(id)r1 layer];
    r13 = [(id)r12 setShadowOffset:r5];
    r14 = [(id)r1 addTarget:self action:makeRightBtn forControlEvents:64];
    r15 = [self contentView];
    r16 = [(id)r15 addSubview:r1];
    return r1;
}

// [0x4057ec..0x405900]
- (id)makeRightLbl {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2, v3;
    r1 = [UILabel new];
    r2 = [UIFont systemFontOfSize:v2 weight:v3];
    r3 = [(id)r1 setFont:r2];
    r4 = [UIColor whiteColor];
    r5 = [(id)r1 setTextColor:r4];
    r6 = [(id)r1 setTextAlignment:1];
    r7 = [UIColor blackColor];
    r8 = [(id)r7 CGColor];
    r9 = [(id)r1 layer];
    r10 = [(id)r9 setShadowColor:r8];
    r11 = [(id)r1 layer];
    r12 = [(id)r11 setShadowOpacity:r8];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setShadowRadius:r8];
    r15 = [(id)r1 layer];
    r16 = [(id)r15 setShadowOffset:r8];
    r17 = [self contentView];
    r18 = [(id)r17 addSubview:r1];
    return r1;
}

// [0x405900..0x405a08]
- (void)updateAlbumProgressForPage:(NSInteger)updateAlbumProgressForPage total:(NSInteger)total {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2, v3;
    if (total < 2) goto label_0x405a04;
    r1 = [NSString stringWithFormat:@"%ld/%ld"];
    r2 = [self albumPageLbl];
    r3 = [(id)r2 setText:r1];

label_0x40596c: ;
    r4 = [self albumBarSegs];
    r5 = [(id)r4 count];
    if (0 >= r5) goto label_0x4059f0;
    if (updateAlbumProgressForPage != 0) goto label_0x4059a8;
    r6 = [UIColor whiteColor];
    goto label_0x4059b8;
    r7 = [(id)r6 colorWithWhite:v2 alpha:v3];
    r8 = [self albumBarSegs];
    r9 = [(id)r8 objectAtIndexedSubscript:0];
    r10 = [(id)r9 setBackgroundColor:r7];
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
    r1 = [self setItem:item];
    r2 = [self pauseGlassView];
    r3 = [(id)r2 setAlpha:0.0];
    r4 = [self pauseGlassView];
    r5 = [(id)r4 setHidden:1];
    r6 = [self setChromeAlpha:1];
    r7 = [self avatarIV];
    r8 = [item authorAvatarURLs];
    r9 = hook_or_fn_0x3f9028(r7, r8, 1);
    r10 = [item authorName];
    r11 = [self authorLbl];
    r12 = [(id)r11 setText:r10];
    r13 = [item musicText];
    r14 = [NSString stringWithFormat:@"♫  %@"];
    r15 = [self musicLbl];
    r16 = [(id)r15 setText:r14];
    r17 = [self albumSV];
    r18 = [(id)r17 subviews];
    r19 = [(id)r18 copy];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (!r20) goto label_0x405b94;

label_0x405b64: ;
    if ((*v8) == (*((r13 == 0) ? @"" : r13))) goto label_0x405b74;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x405b74: ;
    r22 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r20) goto label_0x405b68;
    r23 = [(id)r19 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (r23) goto label_0x405b64;
    r24 = [self albumBarSegs];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r25) goto label_0x405be8;

label_0x405bb8: ;
    if ((*v8) == (*v8)) goto label_0x405bc8;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x405bc8: ;
    r27 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r25) goto label_0x405bbc;
    r28 = [(id)r24 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r28) goto label_0x405bb8;
    r29 = [self albumBarSegs];
    r30 = [(id)r29 removeAllObjects];
    r31 = [item isAlbum];
    if (!r31) goto label_0x405db8;
    r32 = [item albumImageURLGroups];
    r33 = [(id)r32 count];
    if (r33 < 2) goto label_0x405db8;
    r34 = [item albumImageURLGroups];
    r35 = [(id)r34 count];
    r36 = [self coverIV];
    r37 = [(id)r36 setHidden:1];
    r38 = [self albumSV];
    r39 = [(id)r38 setHidden:0];
    r40 = [self albumSV];
    r41 = [(id)r40 setContentOffset:0];
    r42 = [self albumPagePill];
    r43 = [(id)r42 setHidden:0];
    r44 = [self albumBarContainer];
    r45 = [(id)r44 setHidden:0];
    if (!r35) goto label_0x405dac;

label_0x405cd8: ;
    r46 = [UIImageView new];
    r47 = [(id)r46 setTag:(0 + 0x258)];
    r48 = [(id)r46 setContentMode:1];
    r49 = [item albumImageURLGroups];
    r50 = [(id)r49 objectAtIndexedSubscript:0];
    r51 = hook_or_fn_0x3f9028(r46, r50, 0);
    r52 = [self albumSV];
    r53 = [(id)r52 addSubview:r46];
    r54 = [UIView new];
    r55 = [(id)r54 layer];
    r56 = [(id)r55 setCornerRadius:1.5];
    r57 = [self albumBarContainer];
    r58 = [(id)r57 addSubview:r54];
    r59 = [self albumBarSegs];
    r60 = [(id)r59 addObject:r54];
    if ((r35 - 1)) goto label_0x405cd8;
    r61 = [self updateAlbumProgressForPage:0 total:r35];
    goto label_0x405e78;

label_0x405db8: ;
    r62 = [self coverIV];
    r63 = [(id)r62 setHidden:0];
    r64 = [self albumSV];
    r65 = [(id)r64 setHidden:1];
    r66 = [self albumPagePill];
    r67 = [(id)r66 setHidden:1];
    r68 = [self albumBarContainer];
    r69 = [(id)r68 setHidden:1];
    r70 = [item mediaAspectRatio];
    r71 = [self coverIV];
    r72 = [(id)r71 setContentMode:((d0 > 0.72) ? 2 : (0 + 1))];
    r73 = [self coverIV];
    r74 = [item coverURLs];
    r75 = hook_or_fn_0x3f9028(r73, r74, ((d0 > 0.72) ? 2 : (0 + 1)));

label_0x405e78: ;
    r76 = [self refreshControls];
    r77 = [self setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x405e9c;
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
    r1 = [self item];
    if (!r1) goto label_0x40799c;
    r2 = hook_or_fn_0x44d0c8(r1, v30);
    r3 = [self followBtn];
    r4 = [self item];
    r5 = [(id)r4 isFollowed];
    r6 = [(id)r3 setTitle:((r5 != 0) ? @"已关注" : @"关注") forState:0];
    r7 = [self followBtn];
    if (!r2) goto label_0x405f70;
    r8 = [self item];
    r9 = [(id)r8 isFollowed];
    if (!r9) goto label_0x405f70;
    r10 = [UIColor colorWithWhite:((r5 != 0) ? @"已关注" : @"关注") alpha:0];
    goto label_0x405f8c;

label_0x405f70: ;
    r11 = [r10[0xbb0] whiteColor];

label_0x405f8c: ;
    r12 = [(id)r7 setTitleColor:r11 forState:0];
    if (!1) goto label_0x405f9c;

label_0x405f9c: ;
    if (!0) goto label_0x405fa4;

label_0x405fa4: ;
    if (!r2) goto label_0x405fd8;
    r13 = [UIColor clearColor];
    goto label_0x40603c;
    r14 = [self item];
    r15 = [(id)r14 isFollowed];
    if (!r15) goto label_0x406024;
    r16 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x40603c;

label_0x406024: ;
    r17 = [(id)v0 clearColor];

label_0x40603c: ;
    r18 = [self followBtn];
    r19 = [(id)r18 setBackgroundColor:r17];
    if (!1) goto label_0x40605c;

label_0x40605c: ;
    if (!0) goto label_0x406064;
    r20 = [self item];
    r21 = [(id)r20 itemID];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x4060c4;
    r23 = [self item];
    r24 = [(id)r23 itemID];
    r25 = hook_or_fn_0x444e6c(r24);
    goto label_0x4060c8;

label_0x4060c4: ;

label_0x4060c8: ;
    if (!r2) goto label_0x4061e8;
    r26 = [UIColor colorWithWhite:v2 alpha:v3];
    r27 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r28 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r29 = [self item];
    r30 = [(id)r29 isLiked];
    if (!r30) goto label_0x406268;
    r31 = hook_or_fn_0x45ed8c(r30);
    if (!(r31 & 1)) goto label_0x406268;
    r32 = [self item];
    r33 = [(id)r32 likedPresetIdx];
    if (((r33 >> 63) & 1)) goto label_0x40626c;
    r34 = [self item];
    r35 = [(id)r34 likedPresetIdx];
    r36 = hook_or_fn_0x41b500(r35);
    if (!r36) goto label_0x40626c;
    r37 = [(id)r36 imageWithRenderingMode:1];
    if (!r37) goto label_0x40626c;
    goto label_0x40629c;

label_0x4061e8: ;
    r38 = [self item];
    r39 = [(id)r38 isLiked];
    if (!r39) goto label_0x406528;
    r40 = hook_or_fn_0x45ed8c(r38);
    if (!r40) goto label_0x40655c;
    r41 = [self item];
    r42 = [(id)r41 likedPresetIdx];
    if (((r42 >> 63) & 1)) goto label_0x40655c;
    r43 = [self item];
    r44 = [(id)r43 likedPresetIdx];
    r45 = hook_or_fn_0x41b500(r44);
    goto label_0x40657c;

label_0x40626c: ;
    r46 = [self item];
    r47 = [(id)r46 isLiked];
    r48 = hook_or_fn_0x4acdec(@"like", r47);

label_0x40629c: ;
    r49 = [self likeBtn];
    r50 = [(id)r49 setImage:r48 forState:0];
    r51 = [self item];
    r52 = [(id)r51 isLiked];
    r53 = [self likeBtn];
    r54 = [(id)r53 setTintColor:((r52 != 0) ? r43 : r45)];
    r55 = [self item];
    r56 = [(id)r55 isLiked];
    r57 = [self likeLbl];
    r58 = [(id)r57 setTextColor:((r56 != 0) ? r43 : r45)];
    r59 = [self commentBtn];
    r60 = hook_or_fn_0x4acdec(@"comment", 0, ((r56 != 0) ? r43 : r45), 0);
    r61 = [(id)r59 setImage:r60 forState:0];
    r62 = [self commentBtn];
    r63 = [(id)r62 setTintColor:r45];
    r64 = [self commentLbl];
    r65 = [(id)r64 setTextColor:r45];
    r66 = [self saveBtn];
    r67 = [self item];
    r68 = [(id)r67 isCollected];
    r69 = hook_or_fn_0x4acdec(@"fav", r68, r45, 0);
    r70 = [(id)r66 setImage:r69 forState:0];
    r71 = [self item];
    r72 = [(id)r71 isCollected];
    r73 = [self saveBtn];
    r74 = [(id)r73 setTintColor:((r72 != 0) ? r28 : r45)];
    r75 = [self item];
    r76 = [(id)r75 isCollected];
    r77 = [self saveLbl];
    r78 = [(id)r77 setTextColor:((r76 != 0) ? r28 : r45)];
    r79 = [self shareBtn];
    r80 = hook_or_fn_0x4acdec(@"share", 0, ((r76 != 0) ? r28 : r45), 0);
    r81 = [(id)r79 setImage:r80 forState:0];
    r82 = [self shareBtn];
    r83 = [(id)r82 setTintColor:r45];
    r84 = [self shareLbl];
    r85 = [(id)r84 setTextColor:r45];
    r86 = NSUserDefaults.standardUserDefaults;
    r87 = [(id)r86 boolForKey:@"DYInsXStyleHideActionLike"];
    goto label_0x40678c;

label_0x406528: ;
    r88 = [self likeBtn];
    r89 = hook_or_fn_0x41b9b8(0, 0);
    goto label_0x406594;
    r90 = hook_or_fn_0x41b9b8(0, 1, r89);
    r91 = [self likeBtn];
    r92 = [(id)r91 setImage:r90 forState:0];
    r93 = [self commentBtn];
    r94 = hook_or_fn_0x41b9b8(1, 0, r90, 0);
    r95 = [(id)r93 setImage:r94 forState:0];
    r96 = [self repostBtn];
    r97 = hook_or_fn_0x41b9b8(4, 0, r94, 0);
    r98 = [(id)r96 setImage:r97 forState:0];
    r99 = [self shareBtn];
    r100 = hook_or_fn_0x41b9b8(3, 0, r97, 0);
    r101 = [(id)r99 setImage:r100 forState:0];
    r102 = [self saveBtn];
    r103 = [self item];
    r104 = [(id)r103 isCollected];
    r105 = hook_or_fn_0x41b9b8(2, r104, r100, 0);
    r106 = [(id)r102 setImage:r105 forState:0];
    r107 = [self moreBtn];
    r108 = hook_or_fn_0x41b9b8(5, 0, r105, 0);
    r109 = [(id)r107 setImage:r108 forState:0];
    r110 = [r48[0xbb0] whiteColor];
    r111 = [self likeLbl];
    r112 = [(id)r111 setTextColor:r110];
    r113 = [r48[0xbb0] whiteColor];
    r114 = [self commentLbl];
    r115 = [(id)r114 setTextColor:r113];
    r116 = [r48[0xbb0] whiteColor];
    r117 = [self saveLbl];
    r118 = [(id)r117 setTextColor:r116];
    r119 = [r48[0xbb0] whiteColor];
    r120 = [self shareLbl];
    r121 = [(id)r120 setTextColor:r119];
    r122 = hook_or_fn_0x45ef98(r119, 0, r119, 0);

label_0x40678c: ;
    r123 = [self likeLbl];
    r124 = [(id)r123 setHidden:r122];
    r125 = [self likeBtn];
    r126 = [(id)r125 setHidden:r122];
    if (!r2) goto label_0x4067f0;
    r127 = NSUserDefaults.standardUserDefaults;
    r128 = [(id)r127 boolForKey:@"DYInsXStyleHideActionComment"];
    goto label_0x4067f8;

label_0x4067f0: ;
    r129 = hook_or_fn_0x45efc0();

label_0x4067f8: ;
    r130 = [self commentLbl];
    r131 = [(id)r130 setHidden:r129];
    r132 = [self commentBtn];
    r133 = [(id)r132 setHidden:r129];
    if (!r2) goto label_0x406834;

label_0x406834: ;
    r134 = [self speedProgTimer];
    r135 = [(id)r134 invalidate];
    r136 = [self setSpeedProgTimer:0];
    r137 = [self setSpeedLocked:0];
    r138 = [self setSpeedLockArmed:0];
    r139 = [self speedPill];
    r140 = [(id)r139 setHidden:1];
    r141 = [self speedPill];
    r142 = [(id)r141 setAlpha:0.0];
    r143 = [self speedProgressWrap];
    r144 = [(id)r143 setHidden:1];
    r145 = [self speedProgressWrap];
    r146 = [(id)r145 setAlpha:0.0];
    r147 = [self setChromeHiddenForSpeed:0 animated:0];
    if (!(r2 & 1)) goto label_0x406928;
    r148 = [self repostLbl];
    r149 = [(id)r148 setHidden:1];
    r150 = [self repostBtn];
    r151 = [(id)r150 setHidden:1];
    r152 = NSUserDefaults.standardUserDefaults;
    r153 = [(id)r152 boolForKey:@"DYInsXStyleHideActionShare"];
    goto label_0x406968;

label_0x406928: ;
    r154 = hook_or_fn_0x45efe8();
    r155 = [self repostLbl];
    r156 = [(id)r155 setHidden:r154];
    r157 = [self repostBtn];
    r158 = [(id)r157 setHidden:r154];
    r159 = hook_or_fn_0x45f010(r155, r154);

label_0x406968: ;
    r160 = [self shareLbl];
    r161 = [(id)r160 setHidden:r159];
    r162 = [self shareBtn];
    r163 = [(id)r162 setHidden:r159];
    if (!r2) goto label_0x4069cc;
    r164 = NSUserDefaults.standardUserDefaults;
    r165 = [(id)r164 boolForKey:@"DYInsXStyleHideActionFavorite"];
    goto label_0x4069d4;

label_0x4069cc: ;
    r166 = hook_or_fn_0x45f038();

label_0x4069d4: ;
    r167 = [self saveBtn];
    r168 = [(id)r167 setHidden:r166];
    if (!r2) goto label_0x406a10;
    r169 = [self moreBtn];
    r170 = [(id)r169 setHidden:1];
    goto label_0x406a78;

label_0x406a10: ;
    r171 = hook_or_fn_0x45f060();
    r172 = [self moreBtn];
    r173 = [(id)r172 setHidden:r171];
    r174 = hook_or_fn_0x3bdcf8(r172, r171);
    if (!r174) goto label_0x406a78;
    r175 = [self enhancedMoreBtn];
    r176 = [(id)r175 setHidden:0];
    r177 = hook_or_fn_0x3bc848(r175, 0);
    r178 = hook_or_fn_0x3bc7a4(r177, 0);
    if (!r178) goto label_0x406a90;
    goto label_0x406aa4;

label_0x406a78: ;
    r179 = [self enhancedMoreBtn];
    r180 = [(id)r179 setHidden:1];
    goto label_0x406bec;

label_0x406a90: ;
    r181 = hook_or_fn_0x3bc870();
    r182 = [self enhancedMoreIconIV];
    r183 = [(id)r182 setImage:r181];
    r184 = [self enhancedMoreIconIV];
    r185 = [(id)r184 setFrame:CGRectMake(8, 14, 28, 0.0)];
    r186 = [self enhancedMoreIconIV];
    r187 = [(id)r186 setContentMode:((r177 != 0) ? 1 : (1 + 1))];
    r188 = [self enhancedMoreIconIV];
    r189 = [(id)r188 layer];
    r190 = [(id)r189 setCornerRadius:8];
    r191 = [self enhancedMoreIconIV];
    r192 = [(id)r191 setClipsToBounds:((r177 != 0) ? 1 : (1 + 1))];
    r193 = hook_or_fn_0x3bc6bc(r191, ((r177 != 0) ? 1 : (1 + 1)));
    r194 = DY_SDK_CALL(CGAffineTransformMakeScale, r193, ((r177 != 0) ? 1 : (1 + 1)));
    r195 = [self enhancedMoreBtn];
    r196 = [(id)r195 setTransform:&local_0x50];
    r197 = hook_or_fn_0x3bc730(r195, &local_0x50);
    r198 = [self enhancedMoreBtn];
    r199 = [(id)r198 setAlpha:(v29 - 0xa0)[0x20]];
    r200 = [self item];
    r201 = [(id)r200 diggCount];
    r202 = hook_or_fn_0x3f5154(r201, &local_0x50);
    r203 = [self likeLbl];
    r204 = [(id)r203 setText:r202];
    r205 = [self item];
    r206 = [(id)r205 commentCount];
    r207 = hook_or_fn_0x3f5154(r206, r202);
    r208 = [self commentLbl];
    r209 = [(id)r208 setText:r207];
    r210 = hook_or_fn_0x45ee1c(r205, r207);
    if (!r210) goto label_0x406ca4;
    r211 = [self item];
    r212 = [(id)r211 repostCount];
    goto label_0x406ca8;

label_0x406ca4: ;

label_0x406ca8: ;
    r213 = hook_or_fn_0x3f5154(0);
    r214 = [self repostLbl];
    r215 = [(id)r214 setText:r213];
    r216 = [self item];
    r217 = [(id)r216 shareCount];
    r218 = hook_or_fn_0x3f5154(r217, r213);
    r219 = [self shareLbl];
    r220 = [(id)r219 setText:r218];
    r221 = [self item];
    r222 = [(id)r221 rawAwemeModel];
    if (!r222) goto label_0x406d8c;
    r223 = [self item];
    r224 = [(id)r223 rawAwemeModel];
    r225 = [(id)r224 valueForKey:@"statistics"];
    goto label_0x406d90;

label_0x406d8c: ;
    if (!0) goto label_0x406e58;
    r226 = [0 valueForKey:@"collectCount"];
    r227 = DY_SDK_CALL(objc_opt_respondsToSelector, r226, @selector(longLongValue), @"collectCount");
    if (!(r227 & 1)) goto label_0x406dd8;
    r228 = [(id)r226 longLongValue];
    if (r228 <= 0) goto label_0x406ddc;
    goto label_0x406e0c;

label_0x406dd8: ;

label_0x406ddc: ;
    r229 = [0 valueForKey:@"favoriteCount"];
    r230 = DY_SDK_CALL(objc_opt_respondsToSelector, r229, @selector(longLongValue), @"favoriteCount");
    if (!(r230 & 1)) goto label_0x406e08;
    r231 = [(id)r229 longLongValue];
    if (r231 <= 0) goto label_0x406e58;
    r232 = hook_or_fn_0x3f5154(r231, @selector(longLongValue), @"favoriteCount");
    goto label_0x406e5c;
    goto label_0x406e40;
    goto label_0x406e40;
    if (@selector(longLongValue) != 1) goto label_0x4079c8;
    r233 = DY_SDK_CALL(objc_begin_catch, r232, @selector(longLongValue), @"favoriteCount");
    r234 = DY_SDK_CALL(objc_end_catch, r233, @selector(longLongValue), @"favoriteCount");

label_0x406e5c: ;
    r235 = [self saveLbl];
    r236 = [(id)r235 setText:@""];
    if (!r2) goto label_0x406e9c;
    r237 = [self saveBtn];
    r238 = [(id)r237 isHidden];
    if (!(r238 & 1)) goto label_0x406ea4;
    goto label_0x406eb0;

label_0x406e9c: ;
    goto label_0x406eb0;
    r239 = [@"" length];

label_0x406eb0: ;
    r240 = [self saveLbl];
    r241 = [(id)r240 setHidden:(r239 == 0)];
    if (!r2) goto label_0x406ed8;

label_0x406ed8: ;
    r242 = [self item];
    r243 = [(id)r242 createTime];
    r244 = [self item];
    r245 = [(id)r244 ipLocation];
    r246 = [self item];
    r247 = [(id)r246 cityCode];
    r248 = [self item];
    r249 = [(id)r248 region];
    r250 = hook_or_fn_0x45d314(r243, r245, r247, r249);
    r251 = [(id)r250 length];
    if (!r251) goto label_0x406f94;
    goto label_0x406fd0;

label_0x406f94: ;
    r252 = [self item];
    r253 = [(id)r252 formattedTime];

label_0x406fd0: ;
    r254 = [self item];
    r255 = [(id)r254 isVerified];
    r256 = [self item];
    r257 = [(id)r256 rawAuthorModel];
    if (!r257) goto label_0x407020;
    goto label_0x4070a0;

label_0x407020: ;
    r258 = [self item];
    r259 = [(id)r258 rawAwemeModel];
    if (!r259) goto label_0x407094;
    r260 = [self item];
    r261 = [(id)r260 rawAwemeModel];
    r262 = [(id)r261 valueForKey:@"author"];
    goto label_0x407098;

label_0x407094: ;
    if (!0) goto label_0x407220;
    if (!r2) goto label_0x40714c;
    r263 = [0 valueForKey:@"uniqueID"];
    r264 = [NSString class];
    r265 = DY_SDK_CALL(objc_opt_isKindOfClass, r263, r264, @"uniqueID");
    if (!(r265 & 1)) goto label_0x4070f8;
    r266 = [(id)r263 length];
    if (!r266) goto label_0x4070f8;
    r267 = [(id)r263 length];
    if (r267) goto label_0x407148;
    r268 = [0 valueForKey:@"shortID"];
    r269 = [NSString class];
    r270 = DY_SDK_CALL(objc_opt_isKindOfClass, r268, r269, @"shortID");
    if (!(r270 & 1)) goto label_0x407144;
    r271 = [(id)r268 length];
    if (!r271) goto label_0x407144;

label_0x40714c: ;
    if (!(r255 & 1)) goto label_0x407158;
    goto label_0x407220;

label_0x407158: ;
    r272 = [0 valueForKey:@"customVerify"];
    r273 = [0 valueForKey:@"enterpriseVerifyReason"];
    r274 = [0 valueForKey:@"verificationType"];
    r275 = [NSString class];
    r276 = DY_SDK_CALL(objc_opt_isKindOfClass, r272, r275, @"verificationType");
    if (!(r276 & 1)) goto label_0x4071cc;
    r277 = [(id)r272 length];
    if (r277) goto label_0x407208;

label_0x4071cc: ;
    r278 = [NSString class];
    r279 = DY_SDK_CALL(objc_opt_isKindOfClass, r273, r278);
    if (!(r279 & 1)) goto label_0x4071e8;
    r280 = [(id)r273 length];
    if (r280) goto label_0x407208;

label_0x4071e8: ;
    r281 = DY_SDK_CALL(objc_opt_respondsToSelector, r274, @selector(integerValue));
    if (!(r281 & 1)) goto label_0x407210;
    r282 = [(id)r274 integerValue];
    if (r282 < 1) goto label_0x407210;

label_0x407208: ;
    goto label_0x407214;

label_0x407210: ;

label_0x407224: ;
    r283 = hook_or_fn_0x4a1678();
    r284 = [self verifiedBadgeIV];
    r285 = [(id)r284 setImage:r283];
    if (!0) goto label_0x407260;
    r286 = hook_or_fn_0x4a15dc(r283, r283);
    goto label_0x407264;

label_0x407260: ;

label_0x407264: ;
    r287 = [self verifiedBadgeIV];
    r288 = [(id)r287 setHidden:1];
    if (!r2) goto label_0x4072ac;
    r289 = [(id)r268 length];
    if (!r289) goto label_0x4072c0;
    r290 = [((r253 == 0) ? @"" : r253) length];
    if (!r290) goto label_0x4072c0;
    goto label_0x4072d8;

label_0x4072ac: ;
    r291 = hook_or_fn_0x45d250();
    if (!r291) goto label_0x4073dc;
    r292 = [((r253 == 0) ? @"" : r253) length];
    goto label_0x4073e0;
    r293 = [(r292 != 0) length];
    if (!r293) goto label_0x4079a4;

label_0x4072d8: ;
    r294 = [(id)v0 stringWithFormat:v2];
    r295 = [(id)r294 length];
    r296 = [self dateLbl];
    r297 = [(id)r296 setHidden:(r295 == 0)];
    r298 = [UIFont systemFontOfSize:(r295 == 0) weight:v3];
    r299 = [self dateLbl];
    r300 = [(id)r299 setFont:r298];
    r301 = [UIColor colorWithWhite:r298 alpha:v3];
    r302 = [self dateLbl];
    r303 = [(id)r302 setTextColor:r301];
    r304 = [(id)r294 length];
    if (!r304) goto label_0x40754c;
    r305 = [self dateLbl];
    r306 = [(id)r305 font];
    r307 = [self dateLbl];
    r308 = [(id)r307 textColor];
    r309 = hook_or_fn_0x45e488(r294, r306, r308);
    goto label_0x407550;

label_0x4073dc: ;

label_0x4073e0: ;
    r310 = [self dateLbl];
    r311 = [(id)r310 setHidden:r294];
    r312 = [UIFont systemFontOfSize:r294 weight:v3];
    r313 = [self dateLbl];
    r314 = [(id)r313 setFont:r312];
    r315 = [r305[0xbb0] colorWithWhite:r312 alpha:v3];
    r316 = [self dateLbl];
    r317 = [(id)r316 setTextColor:r315];
    if ((r294 & 1)) goto label_0x4074cc;
    r318 = [self dateLbl];
    r319 = [(id)r318 font];
    r320 = [self dateLbl];
    r321 = [(id)r320 textColor];
    r322 = hook_or_fn_0x45e488(((r253 == 0) ? @"" : r253), r319, r321);
    goto label_0x4074d0;

label_0x4074cc: ;

label_0x4074d0: ;
    r323 = [self dateLbl];
    r324 = [(id)r323 setAttributedText:0];
    if (!0) goto label_0x407504;

label_0x407504: ;
    r325 = hook_or_fn_0x45cce4();
    if (!r325) goto label_0x40753c;
    r326 = [self item];
    r327 = [(id)r326 riskNoticeText];
    r328 = [(id)r327 length];
    goto label_0x407588;

label_0x40753c: ;
    goto label_0x4075a0;

label_0x40754c: ;

label_0x407550: ;
    r329 = [self dateLbl];
    r330 = [(id)r329 setAttributedText:0];
    if (!0) goto label_0x407594;

label_0x407588: ;
    goto label_0x40759c;

label_0x407594: ;

label_0x4075a0: ;
    r331 = [self noticeLbl];
    r332 = [(id)r331 setHidden:0];
    if ((0 & 1)) goto label_0x407604;
    r333 = hook_or_fn_0x45cd30(r331, 0);
    if (!(r333 & 1)) goto label_0x407604;
    r334 = [self item];
    r335 = [(id)r334 riskNoticeText];
    r336 = hook_or_fn_0x45cd7c(r335, 0);
    goto label_0x407630;

label_0x407604: ;
    r337 = [self item];
    r338 = [(id)r337 riskNoticeText];
    r339 = [self noticeLbl];
    r340 = [(id)r339 setText:((0 != 0) ? ((r338 == 0) ? @"" : r338) : @"")];
    if ((1 & 1)) goto label_0x40769c;
    r341 = hook_or_fn_0x45c7b8(r339, ((0 != 0) ? ((r338 == 0) ? @"" : r338) : @""));
    if (!r341) goto label_0x40769c;
    r342 = [self item];
    r343 = [(id)r342 musicText];
    r344 = [(id)r343 length];
    goto label_0x4076a0;

label_0x40769c: ;

label_0x4076a0: ;
    r345 = [self musicLbl];
    r346 = [(id)r345 setHidden:1];
    r347 = [self contentView];
    r348 = [(id)r347 bounds];
    r349 = DY_SDK_CALL(CGRectGetWidth, r348, 1);
    if (d0 > 80) goto label_0x4076fc;
    r350 = UIScreen.mainScreen;
    r351 = [(id)r350 bounds];
    goto label_0x407718;

label_0x4076fc: ;
    r352 = [self contentView];
    r353 = [(id)r352 bounds];
    r354 = DY_SDK_CALL(CGRectGetWidth, r353);
    r355 = [self item];
    r356 = [(id)r355 captionText];
    r357 = [(id)r356 length];
    r358 = [self captionLbl];
    r359 = [(id)r358 setHidden:(r357 == 0)];
    r360 = [self item];
    r361 = [(id)r360 captionExpanded];
    r362 = [self captionLbl];
    r363 = [(id)r362 setNumberOfLines:((r361 != 0) ? 0 : ((r2 == 0) ? 1 : (1 + 1)))];
    r364 = [self captionLbl];
    r365 = [(id)r364 setLineBreakMode:0];
    r366 = [self item];
    r367 = [DIInsHomePostCell attributedCaptionForItem:r366 dark:1 maxWidth:v4];
    r368 = [self captionLbl];
    r369 = [(id)r368 setAttributedText:r367];
    r370 = [self contentView];
    r371 = [self item];
    r372 = [(id)r371 itemID];
    r373 = hook_or_fn_0x44952c(r370, r372, r367, 1);
    r374 = [self xProgTimer];
    r375 = [(id)r374 invalidate];
    r376 = [self setXProgTimer:0];
    r377 = NSUserDefaults.standardUserDefaults;
    r378 = [(id)r377 integerForKey:@"DYInsProgressTimeStyle"];
    if (((r378 <= 0) ? r2 : (0 + 1)) != 1) goto label_0x40798c;
    r379 = [self item];
    r380 = [(id)r379 isAlbum];
    if (!r380) goto label_0x4078fc;
    goto label_0x40798c;

label_0x4078fc: ;
    r381 = NSUserDefaults.standardUserDefaults;
    r382 = [(id)r381 integerForKey:@"DYInsProgressHide"];
    if (r382) goto label_0x40798c;
    *&local_0x50 = /* weak */ self;
    r383 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x28 block:v4];
    r384 = [self setXProgTimer:r383];

label_0x40799c: ;
    return;
    r385 = [((r338 == 0) ? @"" : r338) length];
    if (!r385) goto label_0x4079b4;
    goto label_0x4072e8;
    goto label_0x4072e8;
    r386 = __Unwind_Resume(((r338 == 0) ? @"" : r338));
    goto label_0x4079dc;
    goto label_0x4079dc;
    goto label_0x4079dc;
    goto label_0x4079dc;

label_0x4079dc: ;
    goto label_0x4079ec;

label_0x4079ec: ;
    if (w1 != 1) goto label_0x4079c8;
    r387 = DY_SDK_CALL(objc_begin_catch, v0);
    r388 = DY_SDK_CALL(objc_end_catch, r387);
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
    if ((layoutProgressTimeLabelsForTrackFrame - 1) hi 4) goto label_0x407a44;
    r1 = DY_SDK_CALL(CGRectGetWidth, self, v30, layoutProgressTimeLabelsForTrackFrame, style);
    if (layoutProgressTimeLabelsForTrackFrame <= 40) goto label_0x407a74;

label_0x407a44: ;
    r2 = [self xProgLeftTimeLbl];
    r3 = [(id)r2 setHidden:1];
    r4 = [self xProgRightTimeLbl];
    r5 = [(id)r4 setHidden:1];
    goto label_0x407d54;

label_0x407a74: ;
    r6 = [(id)r4 xProgLeftTimeLbl];
    r7 = [(id)r6 sizeThatFits:v2];
    r8 = [(id)r4 xProgRightTimeLbl];
    r9 = [(id)r8 sizeThatFits:v2];
    if (r2 != 1) goto label_0x407c04;
    r10 = DY_SDK_CALL(CGRectGetMidY, r8);
    r11 = [(id)r4 xProgLeftTimeLbl];
    r12 = [(id)r11 setHidden:0];
    r13 = [(id)r4 xProgRightTimeLbl];
    r14 = [(id)r13 setHidden:0];
    r15 = DY_SDK_CALL(CGRectGetMinX, r13, 0);
    r16 = [(id)r4 xProgLeftTimeLbl];
    r17 = [(id)r16 setFrame:CGRectMake(d0, -6.5, d2, 13)];
    r18 = DY_SDK_CALL(CGRectGetMaxX, r16, 0);
    r19 = [(id)r4 xProgRightTimeLbl];
    r20 = [(id)r19 setFrame:CGRectMake(d0, -6.5, d2, 13)];
    r21 = [(id)r4 xProgLeftTimeLbl];
    r22 = [(id)r21 frame];
    r23 = DY_SDK_CALL(CGRectGetMaxX, r22, 0);
    r24 = [(id)r4 xProgRightTimeLbl];
    r25 = [(id)r24 frame];
    r26 = DY_SDK_CALL(CGRectGetMinX, r25, 0);
    r27 = DY_SDK_CALL(CGRectGetMinY, r24, 0);
    r28 = DY_SDK_CALL(CGRectGetHeight, r27, 0);
    r29 = [(id)r4 xProgTrack];
    goto label_0x407d50;

label_0x407c04: ;
    if (v8 != 2) goto label_0x407c60;
    r30 = [(id)r29 xProgLeftTimeLbl];
    r31 = [(id)r30 setHidden:1];
    r32 = [(id)r29 xProgRightTimeLbl];
    r33 = [(id)r32 setHidden:0];
    if (r24 != 2) goto label_0x407cac;
    r34 = DY_SDK_CALL(CGRectGetMinY, r32, 0);
    goto label_0x407cb4;

label_0x407c60: ;
    r35 = [(id)v0 xProgLeftTimeLbl];
    r36 = [(id)r35 setHidden:0];
    r37 = [(id)r29 xProgRightTimeLbl];
    r38 = [(id)r37 setHidden:0];
    if (r24 != 4) goto label_0x407ce4;
    r39 = DY_SDK_CALL(CGRectGetMinY, r37, 0);
    goto label_0x407cec;

label_0x407cac: ;
    r40 = DY_SDK_CALL(CGRectGetMaxY);

label_0x407cb4: ;
    r41 = DY_SDK_CALL(CGRectGetMaxX);
    r42 = [(id)r29 xProgRightTimeLbl];
    goto label_0x407d4c;

label_0x407ce4: ;
    r43 = DY_SDK_CALL(CGRectGetMaxY);

label_0x407cec: ;
    r44 = DY_SDK_CALL(CGRectGetMinX);
    r45 = [(id)r42 xProgLeftTimeLbl];
    r46 = [(id)r45 setFrame:CGRectMake(d0, d1, d2, 13)];
    r47 = DY_SDK_CALL(CGRectGetMaxX, r45);
    r48 = [(id)r42 xProgRightTimeLbl];

label_0x407d4c: ;

label_0x407d50: ;
    r49 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];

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
    r1 = [self xProgTrack];
    r2 = [(id)r1 isHidden];
    if (!r2) goto label_0x407da8;
    return;

label_0x407da8: ;
    r3 = [self onQueryProgress];
    if (!r3) goto label_0x407f98;
    r4 = [self onQueryProgress];
    r5 = (r4[0x10])(r4, &local_0x18, &local_0x10);
    if (!r5) goto label_0x407f98;
    if (d8 <= 0.1) goto label_0x407f98;
    r6 = [self xProgTrack];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, &local_0x18, &local_0x10);
    r9 = [self xProgTrack];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, &local_0x18, &local_0x10);
    r12 = [self xProgFill];
    r13 = [(id)r12 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r14 = NSUserDefaults.standardUserDefaults;
    r15 = [(id)r14 integerForKey:@"DYInsProgressTimeStyle"];
    if ((r15 - 1) hi 4) goto label_0x407f98;
    r16 = hook_or_fn_0x40ed94(r14, &local_0x18, @"DYInsProgressTimeStyle");
    r17 = hook_or_fn_0x40ed94(r16, &local_0x18, @"DYInsProgressTimeStyle");
    if ((r15 - 1) != 2) goto label_0x407f08;
    r18 = [NSString stringWithFormat:@"%@ / %@"];
    r19 = [self xProgRightTimeLbl];
    r20 = [(id)r19 setText:r18];
    goto label_0x407f34;

label_0x407f08: ;
    r21 = [self xProgLeftTimeLbl];
    r22 = [(id)r21 setText:r16];
    r23 = [self xProgRightTimeLbl];
    r24 = [(id)r23 setText:r17];
    r25 = [self xProgLeftTimeLbl];
    r26 = [(id)r25 isHidden];
    if (!r26) goto label_0x407f8c;
    r27 = [self xProgRightTimeLbl];
    r28 = [(id)r27 isHidden];
    if (!r28) goto label_0x407f90;
    r29 = [self xProgTrack];
    r30 = [(id)r29 frame];
    r31 = [self layoutProgressTimeLabelsForTrackFrame:r15 style:1 show:v4];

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
    r1 = [self pauseGlassView];
    r2 = [(id)r1 setMutedState:updatePausedMuteIcon];
    return;
}

// [0x407fdc..0x408124]
- (void)showPausedIndicator:(BOOL)showPausedIndicator muted:(BOOL)muted {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x30, local_0x58, local_0x8, local_0x80;
    DYVal v5, v6, v7;
    r1 = [self pauseGlassView];
    r2 = [(id)r1 setMutedState:muted];
    if (!showPausedIndicator) goto label_0x4080c0;
    r3 = [self pauseGlassView];
    r4 = [(id)r3 setHidden:0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, 0, muted);
    r6 = [self pauseGlassView];
    r7 = [(id)r6 setTransform:&local_0x80];
    r8 = [UIView animateWithDuration:6 delay:&local_0x58 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x408110;
    r9 = [UIView animateWithDuration:4 delay:&local_0x30 options:&local_0x8 animations:v5 completion:v6];

label_0x408110: ;
    return;

label_0x4080c0: ;
    return;
}

// [0x408124..0x40821c]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = [self albumSV];
    if (scrollViewDidScroll != r1) goto label_0x40820c;
    r2 = [self item];
    if (!r2) goto label_0x40820c;
    r3 = [self item];
    r4 = [(id)r3 albumImageURLGroups];
    r5 = [(id)r4 count];
    if (r5 < 2) goto label_0x408210;
    r6 = scrollViewDidScroll.bounds;
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, v30, scrollViewDidScroll);
    r8 = [self item];
    r9 = [(id)r8 albumImageURLGroups];
    r10 = [(id)r9 count];
    r11 = [scrollViewDidScroll contentOffset];
    r12 = [self updateAlbumProgressForPage:scrollViewDidScroll total:r10];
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
    r1 = [super layoutSubviews];
    r2 = [self contentView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = [self contentView];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(layoutSubviews));
    r8 = [self safeAreaInsets];
    r9 = [self safeAreaInsets];
    r10 = [self contentView];
    r11 = [(id)r10 bounds];
    r12 = [self mediaContainer];
    r13 = [(id)r12 setFrame:CGRectMake(d0, d1, d2, d3)];
    r14 = [self mediaContainer];
    r15 = [(id)r14 bounds];
    r16 = [self coverIV];
    r17 = [(id)r16 setFrame:CGRectMake(d0, d1, d2, d3)];
    r18 = [self mediaContainer];
    r19 = [(id)r18 bounds];
    r20 = [self albumSV];
    r21 = [(id)r20 setFrame:CGRectMake(d0, d1, d2, d3)];
    r22 = [self speedProgressWrap];
    r23 = [(id)r22 setFrame:CGRectMake(16, ((d9 - d15) + -76), d2, 26)];
    r24 = [self speedProgressWrap];
    r25 = [(id)r24 bounds];
    r26 = DY_SDK_CALL(CGRectGetWidth, r25, @selector(layoutSubviews));
    r27 = [self speedCurLbl];
    r28 = [(id)r27 setFrame:CGRectMake(0.0, 0.0, 44, 14)];
    r29 = [self speedDurLbl];
    r30 = [(id)r29 setFrame:CGRectMake((d11 + -44), 0.0, 44, 14)];
    r31 = [self speedTrackBg];
    r32 = [(id)r31 setFrame:CGRectMake(0.0, 18, 44, 3)];
    r33 = [self speedLocked];
    if (!(r33 & 1)) goto label_0x408440;
    goto label_0x408460;

label_0x408440: ;
    r34 = [self speedLockArmed];

label_0x408460: ;
    r35 = [self speedPill];
    r36 = [(id)r35 setFrame:CGRectMake(((d0 - d11) * 0.5), (d2 + -42), d2, 34)];
    r37 = [self speedPill];
    r38 = [(id)r37 bounds];
    r39 = [self speedLbl];
    r40 = [(id)r39 setFrame:CGRectMake(((d0 - d11) * 0.5), (d2 + -42), d2, 34)];
    r41 = [self albumSV];
    r42 = [(id)r41 isHidden];
    if (!r42) goto label_0x4084f4;
    goto label_0x408728;

label_0x4084f4: ;
    r43 = [self item];
    if (((r43 == 0) & 1)) goto label_0x408728;
    r44 = [self item];
    r45 = [(id)r44 albumImageURLGroups];
    r46 = [(id)r45 count];
    r47 = [self albumSV];
    r48 = [(id)r47 setContentSize:v2];
    if (!r46) goto label_0x4085d4;

label_0x408584: ;
    r49 = [self albumSV];
    r50 = [(id)r49 viewWithTag:(0 + 0x258)];
    r51 = [(id)r50 setFrame:CGRectMake((d2 * d0), 0.0, d2, d3)];
    if ((r46 - 1)) goto label_0x408584;

label_0x4085d4: ;
    r52 = [self albumPagePill];
    r53 = [(id)r52 setFrame:CGRectMake((d1 + -58), (d8 + 54), 42, 24)];
    r54 = [self albumPagePill];
    r55 = [(id)r54 bounds];
    r56 = [self albumPageLbl];
    r57 = [(id)r56 setFrame:CGRectMake((d1 + -58), (d8 + 54), 42, 24)];
    r58 = [self albumBarContainer];
    r59 = [(id)r58 setFrame:CGRectMake(16, ((d8 + 54) + -6), 42, 3)];
    r60 = [self albumBarContainer];
    r61 = [(id)r60 bounds];
    r62 = DY_SDK_CALL(CGRectGetWidth, r61);
    if (!r46) goto label_0x4086b0;

label_0x4086b0: ;

label_0x4086bc: ;
    r63 = [self albumBarSegs];
    r64 = [(id)r63 count];
    if (!(0 < r64)) goto label_0x408728;
    r65 = [self albumBarSegs];
    r66 = [(id)r65 objectAtIndexedSubscript:0];
    r67 = [(id)r66 setFrame:CGRectMake((d10 * d0), 0.0, d2, 3)];
    goto label_0x4086bc;
    r68 = [CATransaction begin];
    r69 = [CATransaction setDisableActions:1];
    r70 = [self bottomGrad];
    r71 = [(id)r70 setFrame:CGRectMake(0.0, (d9 + -270), d2, 270)];
    r72 = [CATransaction commit];
    r73 = [self pauseGlassView];
    r74 = [(id)r73 setCenter:1];
    r75 = hook_or_fn_0x44d008(r73, 1);
    r76 = hook_or_fn_0x44d038(r75, 1);
    r77 = hook_or_fn_0x44d068(r76, 1);
    r78 = hook_or_fn_0x44d098(r77, 1);
    r79 = [self speedHolding];
    r80 = [self cleanScreenActive];
    r81 = hook_or_fn_0x44d0c8(r80, 1);
    r82 = [self bottomGrad];
    r83 = [(id)r82 setOpacity:1];
    if (!r81) goto label_0x408d40;
    r84 = NSUserDefaults.standardUserDefaults;
    r85 = hook_or_fn_0x45bd14(r84, 1);
    r86 = [self moreBtn];
    r87 = [(id)r86 setAlpha:0.0];
    r88 = [self moreBtn];
    r89 = [(id)r88 setUserInteractionEnabled:0];
    r90 = [self enhancedMoreBtn];
    r91 = [(id)r90 setAlpha:0.0];
    r92 = [self enhancedMoreBtn];
    r93 = [(id)r92 setUserInteractionEnabled:0];
    r94 = [self musicLbl];
    r95 = [(id)r94 setAlpha:0.0];
    r96 = hook_or_fn_0x45b3a4(r94, 0);
    r97 = [self repostBtn];
    r98 = [(id)r97 setAlpha:0.0];
    r99 = [self repostBtn];
    r100 = [(id)r99 setUserInteractionEnabled:0];
    r101 = [self repostLbl];
    r102 = [(id)r101 setAlpha:0.0];
    r103 = [self commentBtn];
    r104 = [self likeBtn];
    r105 = [self saveBtn];
    r106 = [self shareBtn];
    r107 = [NSDictionary dictionaryWithObjects:(v29 - 0xc0) forKeys:(v29 - 0xe0) count:4];
    r108 = [self commentLbl];
    r109 = [self likeLbl];
    r110 = [self saveLbl];
    r111 = [self shareLbl];
    r112 = [NSDictionary dictionaryWithObjects:(v29 - 0x100) forKeys:&local_0x950 count:4];
    r113 = [(id)r84 boolForKey:@"DYInsXStyleHideActionComment"];
    r114 = [NSNumber numberWithBool:r113];
    r115 = [(id)r84 boolForKey:@"DYInsXStyleHideActionLike"];
    r116 = [NSNumber numberWithBool:r115];
    r117 = [(id)r84 boolForKey:@"DYInsXStyleHideActionFavorite"];
    r118 = [NSNumber numberWithBool:r117];
    r119 = [(id)r84 boolForKey:@"DYInsXStyleHideActionShare"];
    r120 = [NSNumber numberWithBool:r119];
    r121 = [NSDictionary dictionaryWithObjects:&local_0x930 forKeys:&local_0x910 count:4];
    r122 = [NSMutableArray array];
    r123 = hook_or_fn_0x4a17d4(r122, &local_0x930, &local_0x910);
    r124 = [(id)r123 countByEnumeratingWithState:&local_0x6e0 objects:&local_0x890 count:16];
    if (!r124) goto label_0x408ca8;

label_0x408bc8: ;

label_0x408bcc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x408bdc;
    r125 = DY_SDK_CALL(objc_enumerationMutation, r123);

label_0x408bdc: ;
    r126 = [(id)r107 objectForKeyedSubscript:v8[0]];
    r127 = [(id)r112 objectForKeyedSubscript:v8[0]];
    r128 = [self xPillGlasses];
    r129 = [(id)r128 objectForKeyedSubscript:v8[0]];
    if (!r126) goto label_0x408c80;
    r130 = [(id)r121 objectForKeyedSubscript:v8[0]];
    r131 = [(id)r130 boolValue];
    if (!r131) goto label_0x408c78;
    r132 = [(id)r126 setAlpha:0.0];
    r133 = [(id)r126 setUserInteractionEnabled:0];
    if (!r127) goto label_0x408c6c;
    r134 = [(id)r127 setAlpha:0.0];

label_0x408c6c: ;
    if (!r129) goto label_0x408c80;
    r135 = [(id)r129 setHidden:1];
    goto label_0x408c80;

label_0x408c78: ;
    r136 = [(id)r122 addObject:v8[0]];
    if ((0 + 1) < r124) goto label_0x408bcc;
    r137 = [(id)r123 countByEnumeratingWithState:&local_0x6e0 objects:&local_0x890 count:16];
    if (r137) goto label_0x408bc8;

label_0x408ca8: ;
    r138 = hook_or_fn_0x4a17e8((r85 != 0));
    if (!(r85 != 0)) goto label_0x409a34;
    r139 = [(id)r122 count];
    goto label_0x409a40;

label_0x408d40: ;
    r140 = [self avatarIV];
    r141 = DY_SDK_CALL(objc_getAssociatedObject, r140, "dix_reels_ring");
    if (!r141) goto label_0x408d80;
    r142 = [(id)r141 setHidden:1];

label_0x408d80: ;
    r143 = [self followGlass];
    r144 = [(id)r143 setHidden:1];
    r145 = [self musicDiscGlass];
    r146 = [(id)r145 setHidden:1];
    r147 = [self saveLbl];
    r148 = [(id)r147 setHidden:1];
    r149 = [self xProgTrack];
    r150 = [(id)r149 setHidden:1];
    r151 = [self xPillGlasses];
    r152 = [(id)r151 allValues];
    r153 = [(id)r152 countByEnumeratingWithState:&local_0x4c0 objects:&local_0x7d8 count:16];
    if (!r153) goto label_0x408e68;

label_0x408e2c: ;

label_0x408e30: ;
    if ((*v8) == (*v8)) goto label_0x408e40;
    r154 = DY_SDK_CALL(objc_enumerationMutation, r152);

label_0x408e40: ;
    r155 = [v8[0] setHidden:1];
    if ((0 + 1) < r153) goto label_0x408e30;
    r156 = [(id)r152 countByEnumeratingWithState:&local_0x4c0 objects:&local_0x7d8 count:16];
    if (r156) goto label_0x408e2c;
    r157 = [self commentBtn];
    r158 = [self repostBtn];
    r159 = [self likeBtn];
    r160 = [self saveBtn];
    r161 = [self shareBtn];
    r162 = [NSArray arrayWithObjects:&local_0x730 count:5];
    r163 = [(id)r162 countByEnumeratingWithState:&local_0x480 objects:&local_0x758 count:16];
    if (!r163) goto label_0x408fc4;

label_0x408f48: ;

label_0x408f4c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x408f5c;
    r164 = DY_SDK_CALL(objc_enumerationMutation, r162);

label_0x408f5c: ;
    r165 = [UIColor clearColor];
    r166 = [v8[0] setBackgroundColor:r165];
    r167 = [v8[0] layer];
    r168 = [(id)r167 setBorderWidth:0.0];
    r169 = [v8[0] setImageEdgeInsets:r165];
    if ((0 + 1) < r163) goto label_0x408f4c;
    r170 = [(id)r162 countByEnumeratingWithState:&local_0x480 objects:&local_0x758 count:16];
    if (r170) goto label_0x408f48;
    r171 = [self commentLbl];
    r172 = [(id)r171 setTextAlignment:1];
    r173 = [self repostLbl];
    r174 = [(id)r173 setTextAlignment:1];
    r175 = [self likeLbl];
    r176 = [(id)r175 setTextAlignment:1];
    r177 = [UIColor clearColor];
    r178 = [self followBtn];
    r179 = [(id)r178 setBackgroundColor:r177];
    r180 = [self followBtn];
    r181 = [(id)r180 layer];
    r182 = [(id)r181 setCornerRadius:8];
    r183 = [self followBtn];
    r184 = [(id)r183 layer];
    r185 = [(id)r184 setBorderWidth:1.2];
    r186 = [UIColor colorWithWhite:r177 alpha:&local_0x758];
    r187 = [(id)r186 CGColor];
    r188 = [self followBtn];
    r189 = [(id)r188 layer];
    r190 = [(id)r189 setBorderColor:r187];
    r191 = [self avatarIV];
    r192 = [(id)r191 layer];
    r193 = [(id)r192 setCornerRadius:18];
    r194 = hook_or_fn_0x45a55c(r191, r187, &local_0x758);
    r195 = [self moreBtn];
    r196 = [(id)r195 isHidden];
    if ((r196 & 1)) goto label_0x40921c;
    r197 = [self moreBtn];
    r198 = (CGRectZero)(&local_0x448, r197, 0, &local_0x758);

label_0x40921c: ;
    r199 = [self saveBtn];
    r200 = [(id)r199 isHidden];
    if ((r200 & 1)) goto label_0x40927c;
    r201 = [self saveBtn];
    r202 = (CGRectZero)(&local_0x448, r201, 0);

label_0x40927c: ;
    r203 = [self shareBtn];
    r204 = [(id)r203 isHidden];
    if ((r204 & 1)) goto label_0x4092e4;
    r205 = [self shareBtn];
    r206 = [self shareLbl];
    (0xc050000000000000)(&local_0x448, r205, r206);
    return;

label_0x4092e4: ;
    r207 = [self repostBtn];
    r208 = [(id)r207 isHidden];
    if ((r208 & 1)) goto label_0x409340;
    r209 = [self repostBtn];
    r210 = [self repostLbl];
    (0xc050000000000000)(&local_0x448, r209, r210);
    return;

label_0x409340: ;
    r211 = [self commentBtn];
    r212 = [(id)r211 isHidden];
    if ((r212 & 1)) goto label_0x40939c;
    r213 = [self commentBtn];
    r214 = [self commentLbl];
    (0xc050000000000000)(&local_0x448, r213, r214);
    return;

label_0x40939c: ;
    r215 = [self likeBtn];
    r216 = [(id)r215 isHidden];
    if ((r216 & 1)) goto label_0x4093f8;
    r217 = [self likeBtn];
    r218 = [self likeLbl];
    (0xc050000000000000)(&local_0x448, r217, r218);
    return;

label_0x4093f8: ;
    r219 = [self enhancedMoreBtn];
    r220 = [(id)r219 isHidden];
    if ((r220 & 1)) goto label_0x40950c;
    r221 = hook_or_fn_0x3bc6bc(r219);
    r222 = [self enhancedMoreBtn];
    r223 = [(id)r222 setTransform:&local_0x6b0];
    r224 = [self enhancedMoreBtn];
    r225 = [(id)r224 setFrame:CGRectMake(-44, (d11 + -44), 44, d3)];
    r226 = DY_SDK_CALL(CGAffineTransformMakeScale, r224, &local_0x6b0);
    r227 = [self enhancedMoreBtn];
    r228 = [(id)r227 setTransform:&local_0x6b0];
    if ((r126 & 1)) goto label_0x4094d4;
    r229 = hook_or_fn_0x3bc730(r227, &local_0x6b0);

label_0x4094d4: ;
    r230 = [self enhancedMoreBtn];
    r231 = [(id)r230 setAlpha:d0];
    r232 = [self enhancedMoreBtn];
    r233 = [(id)r232 setUserInteractionEnabled:v2];
    r234 = [self avatarIV];
    r235 = [(id)r234 setTransform:&local_0x6b0];
    r236 = [self authorLbl];
    r237 = [(id)r236 setTransform:&local_0x6b0];
    r238 = [self followBtn];
    r239 = [(id)r238 setTransform:&local_0x6b0];
    r240 = [self noticeLbl];
    r241 = [(id)r240 setTransform:&local_0x6b0];
    r242 = [self captionLbl];
    r243 = [(id)r242 setTransform:&local_0x6b0];
    r244 = [self albumBarContainer];
    r245 = [(id)r244 isHidden];
    r246 = [self dateLbl];
    r247 = [(id)r246 isHidden];
    if ((r247 & 1)) goto label_0x4096d8;
    r248 = hook_or_fn_0x45d294(r246, &local_0x6b0);
    if (!r248) goto label_0x4096d8;
    r249 = [self dateLbl];
    r250 = [(id)r249 setFrame:CGRectMake(16, 18, d2, 16)];
    goto label_0x4096dc;

label_0x4096d8: ;

label_0x4096dc: ;
    r251 = [self captionLbl];
    r252 = [(id)r251 isHidden];
    if (!r252) goto label_0x4096fc;
    goto label_0x4097c8;

label_0x4096fc: ;
    r253 = [self item];
    r254 = [(id)r253 captionText];
    r255 = [(id)r254 length];
    if (((r255 == 0) & 1)) goto label_0x4097c8;
    r256 = [self item];
    r257 = [(id)r256 captionExpanded];
    if (!r257) goto label_0x409790;
    r258 = [self captionLbl];
    r259 = [(id)r258 sizeThatFits:v2];
    r260 = [self captionLbl];
    r261 = [(id)r260 setFrame:CGRectMake(16, 20, d2, d3)];
    goto label_0x4097f4;
    r262 = [self captionLbl];
    r263 = [(id)r262 setFrame:CGRectMake(-10, 20, d2, d3)];

label_0x4097f4: ;
    r264 = [self noticeLbl];
    r265 = [(id)r264 isHidden];
    if (!r265) goto label_0x40982c;
    r266 = [self musicLbl];
    r267 = [(id)r266 isHidden];
    goto label_0x409830;

label_0x40982c: ;
    if ((r267 & 1)) goto label_0x40987c;
    r268 = [self dateLbl];
    r269 = [(id)r268 sizeThatFits:v2];

label_0x40987c: ;
    r270 = [self avatarIV];
    r271 = [(id)r270 setFrame:CGRectMake(16, (d9 + (d13 - d8)), 36, d3)];
    r272 = [self item];
    r273 = [(id)r272 isFollowed];
    r274 = [self verifiedBadgeIV];
    r275 = [(id)r274 isHidden];
    r276 = [self authorLbl];
    r277 = [(id)r276 sizeThatFits:v2];
    r278 = [self verifiedBadgeIV];
    r279 = [(id)r278 setTransform:&local_0x6b0];
    if (!1) goto label_0x4099f8;
    r280 = [self authorLbl];
    r281 = [(id)r280 setFrame:CGRectMake(60, 20, 36, 19)];
    if (!(r275 & 1)) goto label_0x409f38;
    goto label_0x409f68;

label_0x4099f8: ;
    r282 = [self authorLbl];
    r283 = [(id)r282 setFrame:CGRectMake(60, (d8 + 8), d2, 20)];
    if (!(r275 & 1)) goto label_0x40a050;
    goto label_0x40a080;

label_0x409a34: ;
    r284 = d1.count;
    if (r284 < 2) goto label_0x409a5c;
    r285 = d1.count;

label_0x409a5c: ;
    r286 = hook_or_fn_0x4a46e0();
    r287 = hook_or_fn_0x4a1940(@"iconAdjust");
    r288 = hook_or_fn_0x4a19e0(@"iconAdjust");
    r289 = hook_or_fn_0x4a1cdc(@"iconAdjust");
    r290 = d1.count;
    if (0 >= r290) goto label_0x409efc;
    r291 = [d1 objectAtIndexedSubscript:0];
    r292 = [&local_0x448 objectForKeyedSubscript:r291];
    r293 = [(id)r112 objectForKeyedSubscript:r291];
    r294 = [self xPillGlasses];
    r295 = [(id)r294 objectForKeyedSubscript:r291];
    r296 = [(id)r292 setTransform:&local_0x6b0];
    r297 = [UIColor clearColor];
    r298 = [(id)r292 setBackgroundColor:r297];
    r299 = [(id)r292 layer];
    r300 = [(id)r299 setCornerRadius:0.0];
    r301 = [(id)r292 layer];
    r302 = [(id)r301 setBorderWidth:0.0];
    r303 = [(id)r292 setFrame:CGRectMake(0.0, 1, 6, ((d9 - (d15 + d10)) + -36))];
    r304 = [(id)r292 setAlpha:0.0];
    r305 = [(id)r292 setUserInteractionEnabled:r297];
    if (!r295) goto label_0x409dd0;
    r306 = [(id)r295 setTransform:&local_0x6b0];
    if (!(0xc042000000000000 & 1)) goto label_0x409d00;
    r307 = [(id)r295 setHidden:1];
    goto label_0x409dd0;
    r308 = [(id)r295 frame];
    r309 = DY_SDK_CALL(CGRectEqualToRect, r308, 1);
    r310 = [(id)r295 setHidden:0];
    r311 = [(id)r295 setAlpha:1];
    if ((r309 & 1)) goto label_0x409d34;
    r312 = [(id)r295 setFrame:CGRectMake(1, 1, 6, ((d9 - (d15 + d10)) + -36))];

label_0x409d34: ;
    r313 = [self window];
    if ((r313 != 0) != 1) goto label_0x409d90;
    r314 = [self lastXGlassMode];
    if (r314 != r85) goto label_0x409da4;
    r315 = [(id)r295 effect];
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
    r318 = [(id)r293 text];
    r319 = [(id)r318 length];
    if (!r319) goto label_0x409ebc;
    r320 = [(id)r293 isHidden];
    if ((r320 & 1)) goto label_0x409ec0;
    r321 = [(id)r292 setImageEdgeInsets:v2];
    r322 = [(id)r293 setTransform:&local_0x6b0];
    r323 = [(id)r293 setTextAlignment:0];
    r324 = [UIFont monospacedDigitSystemFontOfSize:0 weight:v3];
    r325 = [(id)r293 setFont:r324];
    r326 = [(id)r293 setFrame:CGRectMake(((d1 + (13 + d11)) + 4.5), (((d12 + d11) - ((d1 + (13 + d11)) + 4.5)) - d2), 18, 18)];
    r327 = [(id)r293 setAlpha:((d1 + (13 + d11)) + 4.5)];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x409ee4;
    r328 = hook_or_fn_0x4a17f4(r293, r254, r324);
    goto label_0x409ed8;
    r329 = [(id)r292 setImageEdgeInsets:r324];
    goto label_0x409ed0;
    r330 = [(id)r292 setImageEdgeInsets:r324];
    r331 = [(id)r293 setAlpha:0.0];

label_0x409ed0: ;
    if ((@selector(iconOnlyMode) & 1)) goto label_0x409ee4;
    r332 = hook_or_fn_0x4a17f4(r292, r254);
    goto label_0x409bc0;

label_0x409efc: ;
    r333 = [self setLastXGlassMode:r85];
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x409f18;
    goto label_0x40a73c;

label_0x409f18: ;
    r334 = [self item];
    r335 = [(id)r334 isAlbum];
    if (!(r335 & 1)) goto label_0x40a714;
    goto label_0x40a738;

label_0x409f38: ;
    r336 = [self authorLbl];
    r337 = [(id)r336 frame];
    r338 = DY_SDK_CALL(CGRectGetMaxX, r337);

label_0x409f68: ;
    r339 = [self verifiedBadgeIV];
    r340 = [(id)r339 setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((r334 & 1)) goto label_0x409f8c;

label_0x409f8c: ;
    r341 = [self authorLbl];
    r342 = [(id)r341 frame];
    r343 = DY_SDK_CALL(CGRectGetMaxX, r342);
    r344 = [self followBtn];
    r345 = [(id)r344 setFrame:CGRectMake(((d15 + d11) + 8), (d8 + -1), d2, 21)];
    r346 = [self noticeLbl];
    r347 = [(id)r346 isHidden];
    if (!(r347 & 1)) goto label_0x40a13c;
    r348 = [self musicLbl];
    r349 = [(id)r348 setFrame:CGRectMake(23, (d8 + -1), d2, 15)];
    r350 = [self noticeLbl];
    goto label_0x40a17c;

label_0x40a050: ;
    r351 = [self authorLbl];
    r352 = [(id)r351 frame];
    r353 = DY_SDK_CALL(CGRectGetMaxX, r352);

label_0x40a080: ;
    r354 = [self verifiedBadgeIV];
    r355 = [(id)r354 setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((r334 & 1)) goto label_0x40a0a4;

label_0x40a0a4: ;
    r356 = [self authorLbl];
    r357 = [(id)r356 frame];
    r358 = DY_SDK_CALL(CGRectGetMaxX, r357);
    r359 = [self followBtn];
    r360 = [(id)r359 setFrame:CGRectMake(((d15 + d11) + 10), (d8 + 5.5), d2, 25)];
    r361 = [self noticeLbl];
    r362 = [(id)r361 setFrame:CGRectMake(((d15 + d11) + 10), (d8 + 5.5), d2, 25)];
    r363 = [self musicLbl];
    goto label_0x40a17c;

label_0x40a13c: ;
    r364 = [self noticeLbl];
    r365 = [(id)r364 setFrame:CGRectMake(d0, d1, d2, 15)];
    r366 = [self musicLbl];

label_0x40a17c: ;
    r367 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((r334 & 1)) goto label_0x40a1ec;
    r368 = [self verifiedBadgeIV];
    r369 = [(id)r368 setAlpha:1];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a1ec;
    r370 = [self verifiedBadgeIV];
    r371 = hook_or_fn_0x4a17f4(r370, @"badge");

label_0x40a1ec: ;
    if (!(r320 & 1)) goto label_0x40a210;
    if ((r324 & 1)) goto label_0x40a280;
    r372 = [self dateLbl];
    r373 = [(id)r372 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x40a27c;

label_0x40a210: ;
    r374 = [self followBtn];
    r375 = [(id)r374 frame];
    r376 = DY_SDK_CALL(CGRectGetMaxX, r375);
    r377 = [self followBtn];
    r378 = [(id)r377 frame];
    r379 = DY_SDK_CALL(CGRectGetMidY, r378);
    r380 = [self dateLbl];
    r381 = [(id)r380 setFrame:CGRectMake((d8 + 8), (d10 + -8), d2, 16)];

label_0x40a280: ;
    r382 = hook_or_fn_0x45073c(@"avatar", &local_0x288, &local_0x280, &local_0x278);
    r383 = DY_SDK_CALL(CGAffineTransformMakeScale, r382, &local_0x288, &local_0x280, &local_0x278);
    r384 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r383, &local_0x288, &local_0x280, &local_0x278);
    r385 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x280, &local_0x278);
    r386 = [self avatarIV];
    r387 = [(id)r386 setTransform:&local_0x6b0];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a30c;

label_0x40a30c: ;
    r388 = [self avatarIV];
    r389 = [(id)r388 setAlpha:d0];
    r390 = hook_or_fn_0x45073c(@"nickname", &local_0x208, &local_0x200, &local_0x1f8);
    r391 = DY_SDK_CALL(CGAffineTransformMakeScale, r390, &local_0x208, &local_0x200, &local_0x1f8);
    r392 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r391, &local_0x208, &local_0x200, &local_0x1f8);
    r393 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x200, &local_0x1f8);
    r394 = [self authorLbl];
    r395 = [(id)r394 setTransform:&local_0x6b0];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a3ac;

label_0x40a3ac: ;
    r396 = [self authorLbl];
    r397 = [(id)r396 setAlpha:d0];
    r398 = hook_or_fn_0x45073c(@"follow", &local_0x1b8, &local_0x1b0, &local_0x1a8);
    r399 = DY_SDK_CALL(CGAffineTransformMakeScale, r398, &local_0x1b8, &local_0x1b0, &local_0x1a8);
    r400 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r399, &local_0x1b8, &local_0x1b0, &local_0x1a8);
    r401 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x1b0, &local_0x1a8);
    r402 = [self followBtn];
    r403 = [(id)r402 setTransform:&local_0x6b0];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a434;

label_0x40a434: ;
    r404 = [self followBtn];
    r405 = [(id)r404 setAlpha:d0];
    r406 = hook_or_fn_0x45073c(@"notice", &local_0x168, &local_0x160, &local_0x158);
    r407 = DY_SDK_CALL(CGAffineTransformMakeScale, r406, &local_0x168, &local_0x160, &local_0x158);
    r408 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r407, &local_0x168, &local_0x160, &local_0x158);
    r409 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x160, &local_0x158);
    r410 = [self noticeLbl];
    r411 = [(id)r410 setTransform:&local_0x6b0];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a4cc;

label_0x40a4cc: ;
    r412 = [self noticeLbl];
    r413 = [(id)r412 setAlpha:d0];
    r414 = hook_or_fn_0x45073c(@"caption", &local_0x118, &local_0x110, &local_0x108);
    r415 = DY_SDK_CALL(CGAffineTransformMakeScale, r414, &local_0x118, &local_0x110, &local_0x108);
    r416 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r415, &local_0x118, &local_0x110, &local_0x108);
    r417 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x6b0, &local_0x240, &local_0x110, &local_0x108);
    r418 = [self captionLbl];
    r419 = [(id)r418 setTransform:&local_0x6b0];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a570;

label_0x40a570: ;
    r420 = [self captionLbl];
    r421 = [(id)r420 setAlpha:d0];
    r422 = [self dateLbl];
    r423 = [(id)r422 setAlpha:d0];
    r424 = [self musicLbl];
    r425 = [(id)r424 setAlpha:d0];
    r426 = [r292[0xb90] standardUserDefaults];
    r427 = [(id)r426 integerForKey:@"DYInsProgressTimeStyle"];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40a604;
    r428 = [self item];
    r429 = [(id)r428 isAlbum];
    if (!(((r427 >= 1) ? r429 : (0 + 1)) & 1)) goto label_0x40a650;

label_0x40a604: ;
    r430 = [self xProgTrack];
    r431 = [(id)r430 setHidden:1];

label_0x40a61c: ;
    r432 = [self xProgLeftTimeLbl];
    r433 = [(id)r432 setHidden:1];
    r434 = [self xProgRightTimeLbl];
    r435 = [(id)r434 setHidden:1];
    goto label_0x40bd30;

label_0x40a650: ;
    r436 = [r292[0xb90] standardUserDefaults];
    r437 = [(id)r436 integerForKey:@"DYInsProgressHide"];
    r438 = [self xProgTrack];
    r439 = [(id)r438 setHidden:(r437 != 0)];
    if (((r437 != 0) & 1)) goto label_0x40a61c;
    r440 = [self xProgTrack];
    r441 = [(id)r440 setFrame:CGRectMake(14, 16, d2, 2.5)];
    r442 = [self xProgTrack];
    r443 = [(id)r442 setAlpha:1];
    r444 = [self refreshXProgressUI];
    r445 = [self layoutProgressTimeLabelsForTrackFrame:r432 style:1 show:v4];
    goto label_0x40bd30;
    r446 = NSUserDefaults.standardUserDefaults;
    r447 = [(id)r446 integerForKey:@"DYInsProgressHide"];
    r448 = NSUserDefaults.standardUserDefaults;
    r449 = [(id)r448 integerForKey:@"DYInsProgressTimeStyle"];
    r450 = [self xProgTrack];
    r451 = [(id)r450 setHidden:@"DYInsProgressTimeStyle"];
    if (!(r447 == 0)) goto label_0x40a808;
    r452 = [self xProgTrack];
    r453 = [(id)r452 setFrame:CGRectMake(14, ((d2 + 36) + 10), 10, 2.5)];
    r454 = [self xProgTrack];
    r455 = [(id)r454 setAlpha:1];
    r456 = [self refreshXProgressUI];
    r457 = [self layoutProgressTimeLabelsForTrackFrame:r449 style:1 show:v4];
    goto label_0x40a838;

label_0x40a808: ;
    r458 = [self xProgLeftTimeLbl];
    r459 = [(id)r458 setHidden:1];
    r460 = [self xProgRightTimeLbl];
    r461 = [(id)r460 setHidden:1];
    r462 = [self avatarIV];
    r463 = [(id)r462 setTransform:&local_0x6b0];
    r464 = [self authorLbl];
    r465 = [(id)r464 setTransform:&local_0x6b0];
    r466 = [self verifiedBadgeIV];
    r467 = [(id)r466 setTransform:&local_0x6b0];
    r468 = [self followGlass];
    r469 = [(id)r468 setTransform:&local_0x6b0];
    r470 = [self followBtn];
    r471 = [(id)r470 setTransform:&local_0x6b0];
    r472 = [self dateLbl];
    r473 = [(id)r472 setTransform:&local_0x6b0];
    r474 = [self noticeLbl];
    r475 = [(id)r474 setTransform:&local_0x6b0];
    r476 = [self captionLbl];
    r477 = [(id)r476 setTransform:&local_0x6b0];
    r478 = [self captionLbl];
    r479 = [(id)r478 isHidden];
    if (!r479) goto label_0x40aa34;
    goto label_0x40aba4;

label_0x40aa34: ;
    r480 = [self item];
    r481 = [(id)r480 captionText];
    r482 = [(id)r481 length];
    if (((r482 == 0) & 1)) goto label_0x40aba4;
    r483 = [self item];
    r484 = [(id)r483 captionExpanded];
    r485 = [self captionLbl];
    r486 = [(id)r485 setNumberOfLines:((r484 != 0) ? 10 : 2)];
    r487 = [self item];
    r488 = [(id)r487 captionExpanded];
    r489 = [self captionLbl];
    r490 = [(id)r489 sizeThatFits:((r484 != 0) ? 10 : 2)];
    r491 = [self captionLbl];
    r492 = [(id)r491 setFrame:CGRectMake(14, 20, d2, d3)];
    r493 = [self captionLbl];
    r494 = [(id)r493 setAlpha:14];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40ab98;
    r495 = [self captionLbl];
    r496 = hook_or_fn_0x4a17f4(r495, @"caption", ((r484 != 0) ? 10 : 2));

label_0x40ab98: ;
    goto label_0x40abc4;
    r497 = [self captionLbl];
    r498 = [(id)r497 setFrame:CGRectMake(-10, d1, d2, d3)];

label_0x40abc4: ;
    r499 = [self avatarIV];
    r500 = [(id)r499 setFrame:CGRectMake(14, ((d8 + -44) + 2), 40, d3)];
    r501 = [self avatarIV];
    r502 = [(id)r501 layer];
    r503 = [(id)r502 setCornerRadius:20];
    r504 = hook_or_fn_0x45c054(r501);
    r505 = hook_or_fn_0x4a1940(@"musicDisc");
    if (20 <= 0.5) goto label_0x40ac48;
    goto label_0x40ac5c;

label_0x40ac48: ;
    r506 = hook_or_fn_0x4a19e0(@"musicDisc");

label_0x40ac5c: ;
    r507 = [self item];
    r508 = [(id)r507 isFollowed];
    r509 = [self verifiedBadgeIV];
    r510 = [(id)r509 isHidden];
    r511 = [self authorLbl];
    r512 = [(id)r511 sizeThatFits:v2];
    r513 = [self dateLbl];
    r514 = [(id)r513 isHidden];
    if (!r514) goto label_0x40ad4c;
    goto label_0x40adbc;

label_0x40ad4c: ;
    r515 = [self dateLbl];
    r516 = [(id)r515 text];
    r517 = [(id)r516 length];
    if (((r517 == 0) & 1)) goto label_0x40adbc;
    r518 = [self dateLbl];
    r519 = [(id)r518 sizeThatFits:v2];
    goto label_0x40adc4;

label_0x40adbc: ;

label_0x40adc4: ;
    r520 = [self authorLbl];
    r521 = [(id)r520 setFrame:CGRectMake(64, (d12 + d8), d2, 21)];
    if (!(r510 & 1)) goto label_0x40ae28;
    goto label_0x40ae48;

label_0x40ae28: ;

label_0x40ae48: ;
    r522 = [self verifiedBadgeIV];
    r523 = [(id)r522 setFrame:CGRectMake(d0, d1, d2, d3)];
    if (!0) goto label_0x40ae84;
    goto label_0x40ae90;

label_0x40ae90: ;
    r524 = [self dateLbl];
    r525 = [(id)r524 setFrame:CGRectMake(d0, d1, d2, d3)];
    r526 = [self noticeLbl];
    r527 = [(id)r526 setFrame:CGRectMake(d0, d1, d2, d3)];
    r528 = hook_or_fn_0x45be08(r526);
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x40af3c;
    goto label_0x40af80;

label_0x40af3c: ;
    r529 = [self item];
    r530 = [(id)r529 isLiving];
    if (!(r530 & 1)) goto label_0x40af60;
    goto label_0x40af7c;

label_0x40af60: ;
    r531 = [self item];
    r532 = [(id)r531 hasActiveStory];

label_0x40af80: ;
    r533 = [self avatarIV];
    r534 = DY_SDK_CALL(objc_getAssociatedObject, r533, "dix_reels_ring");
    if (!r532) goto label_0x40b1c4;
    if (r534) goto label_0x40b0d0;
    r535 = CAGradientLayer.layer;
    r536 = [(id)r535 setStartPoint:v2];
    r537 = [(id)r535 setEndPoint:v2];
    r538 = CAShapeLayer.layer;
    r539 = [(id)r538 setLineWidth:v2];
    r540 = [UIColor clearColor];
    r541 = [(id)r540 CGColor];
    r542 = [(id)r538 setFillColor:r541];
    r543 = [UIColor blackColor];
    r544 = [(id)r543 CGColor];
    r545 = [(id)r538 setStrokeColor:r544];
    r546 = [(id)r535 setMask:r538];
    r547 = [self contentView];
    r548 = [(id)r547 layer];
    r549 = [self avatarIV];
    r550 = [(id)r549 layer];
    r551 = [(id)r548 insertSublayer:r535 below:r550];
    r552 = [self avatarIV];
    r553 = DY_SDK_CALL(objc_setAssociatedObject, r552, "dix_reels_ring", r535, 1);

label_0x40b0d0: ;
    r554 = [(id)v0 setHidden:0];
    r555 = [self item];
    r556 = [(id)r555 isLiving];
    if (!r556) goto label_0x40b1d4;
    r557 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r558 = [(id)r557 CGColor];
    r559 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r560 = [(id)r559 CGColor];
    r561 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r562 = [(id)r561 CGColor];
    r563 = [NSArray arrayWithObjects:&local_0x878 count:3];
    goto label_0x40b2d8;

label_0x40b1c4: ;
    if (!v0) goto label_0x40b3a8;
    r564 = [(id)v0 setHidden:1];
    goto label_0x40b3ac;

label_0x40b1d4: ;
    r565 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r566 = [(id)r565 CGColor];
    r567 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r568 = [(id)r567 CGColor];
    r569 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r570 = [(id)r569 CGColor];
    r571 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r572 = [(id)r571 CGColor];
    r573 = [NSArray arrayWithObjects:&local_0x858 count:4];

label_0x40b2d8: ;
    r574 = [(id)v0 setColors:v0];
    if ((r556 & 1)) goto label_0x40b2ec;
    r575 = [self avatarIV];
    r576 = [(id)r575 frame];
    r577 = DY_SDK_CALL(CGRectInset, r576, v0);
    r578 = [CATransaction begin];
    r579 = [CATransaction setDisableActions:1];
    r580 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r581 = [(id)v0 bounds];
    r582 = DY_SDK_CALL(CGRectInset, r581, 1);
    r583 = [UIBezierPath bezierPathWithOvalInRect:1];
    r584 = [(id)r583 CGPath];
    r585 = [(id)v0 mask];
    r586 = [(id)r585 setPath:r584];
    r587 = [CATransaction commit];
    goto label_0x40b3ac;

label_0x40b3a8: ;

label_0x40b3ac: ;
    r588 = [self followBtn];
    r589 = [(id)r588 setFrame:CGRectMake(8, d1, d2, 28)];
    r590 = [self followBtn];
    r591 = [(id)r590 layer];
    r592 = [(id)r591 setCornerRadius:14];
    r593 = [UIColor clearColor];
    r594 = [self followBtn];
    r595 = [(id)r594 setBackgroundColor:r593];
    r596 = [self followBtn];
    r597 = [(id)r596 layer];
    r598 = [(id)r597 setBorderWidth:0.0];
    r599 = [self followGlass];
    r600 = [(id)r599 frame];
    r601 = DY_SDK_CALL(CGRectEqualToRect, r600, r593);
    r602 = [self followGlass];
    r603 = [(id)r602 setHidden:@selector(iconOnlyMode)];
    if ((r601 & 1)) goto label_0x40b4c8;
    r604 = [self followGlass];
    r605 = [(id)r604 setFrame:CGRectMake(0.0, d1, d2, 28)];

label_0x40b4c8: ;
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40b598;
    r606 = [self window];
    if (!r606) goto label_0x40b568;
    r607 = [self followGlassReady];
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x40b53c;
    r608 = [self followGlass];
    r609 = [(id)r608 effect];
    if ((r609 == 0)) goto label_0x40b540;
    goto label_0x40b568;

label_0x40b540: ;
    r610 = [self followGlass];
    r611 = hook_or_fn_0x492394(r610, 1, 1);
    r612 = [self setFollowGlassReady:1];

label_0x40b568: ;
    r613 = [self item];
    r614 = [(id)r613 isFollowed];

label_0x40b598: ;
    r615 = [self avatarIV];
    r616 = [(id)r615 setAlpha:d0];
    r617 = [self authorLbl];
    r618 = [(id)r617 setAlpha:d0];
    r619 = [self verifiedBadgeIV];
    r620 = [(id)r619 setAlpha:d0];
    r621 = [self followGlass];
    r622 = [(id)r621 setAlpha:d0];
    r623 = [self followBtn];
    r624 = [(id)r623 setAlpha:d0];
    r625 = [self dateLbl];
    r626 = [(id)r625 setAlpha:d0];
    if ((@selector(iconOnlyMode) & 1)) goto label_0x40b828;
    r627 = [self avatarIV];
    r628 = hook_or_fn_0x4a17f4(r627, @"avatar");
    r629 = [self authorLbl];
    r630 = hook_or_fn_0x4a17f4(r629, @"nickname");
    r631 = [self verifiedBadgeIV];
    r632 = hook_or_fn_0x4a17f4(r631, @"badge");
    r633 = [self dateLbl];
    r634 = hook_or_fn_0x4a17f4(r633, @"handle");
    r635 = [self followGlass];
    r636 = hook_or_fn_0x4a17f4(r635, @"follow");
    r637 = [self followBtn];
    r638 = hook_or_fn_0x4a17f4(r637, @"follow");
    r639 = [self avatarIV];
    r640 = [self avatarIV];
    r641 = [(id)r640 alpha];
    r642 = hook_or_fn_0x4a17f4(r639, @"authorRow");
    r643 = [self authorLbl];
    r644 = [self authorLbl];
    r645 = [(id)r644 alpha];
    r646 = hook_or_fn_0x4a17f4(r643, @"authorRow");
    r647 = [self verifiedBadgeIV];
    r648 = [self verifiedBadgeIV];
    r649 = [(id)r648 alpha];
    r650 = hook_or_fn_0x4a17f4(r647, @"authorRow");
    r651 = [self dateLbl];
    r652 = [self dateLbl];
    r653 = [(id)r652 alpha];
    r654 = hook_or_fn_0x4a17f4(r651, @"authorRow");
    r655 = [self followGlass];
    r656 = [self followGlass];
    r657 = [(id)r656 alpha];
    r658 = hook_or_fn_0x4a17f4(r655, @"authorRow");
    r659 = [self followBtn];
    r660 = [self followBtn];
    r661 = [(id)r660 alpha];
    r662 = hook_or_fn_0x4a17f4(r659, @"authorRow");

label_0x40b828: ;
    r663 = [self avatarIV];
    r664 = DY_SDK_CALL(objc_getAssociatedObject, r663, "dix_reels_ring");
    if (!r664) goto label_0x40b908;
    r665 = [(id)r664 isHidden];
    if ((r665 & 1)) goto label_0x40b908;
    r666 = [self avatarIV];
    r667 = [(id)r666 frame];
    r668 = DY_SDK_CALL(CGRectInset, r667, "dix_reels_ring");
    r669 = [CATransaction begin];
    r670 = [CATransaction setDisableActions:1];
    r671 = [(id)r664 setFrame:CGRectMake(d0, d1, d2, d3)];
    r672 = [self avatarIV];
    r673 = [(id)r672 alpha];
    r674 = [(id)r664 setOpacity:1];
    r675 = [(id)r664 bounds];
    r676 = DY_SDK_CALL(CGRectInset, r675, "dix_reels_ring", 1);
    r677 = [UIBezierPath bezierPathWithOvalInRect:1];
    r678 = [(id)r677 CGPath];
    r679 = [(id)r664 mask];
    r680 = [(id)r679 setPath:r678];
    r681 = [CATransaction commit];

label_0x40b908: ;
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x40b92c;
    r682 = [self musicDiscGlass];
    r683 = [(id)r682 setHidden:1];
    goto label_0x40bd14;

label_0x40b92c: ;
    r684 = [self item];
    r685 = [(id)r684 rawAwemeModel];
    if (!r685) goto label_0x40b978;
    r686 = [(id)r685 valueForKey:@"music"];
    goto label_0x40b97c;

label_0x40b978: ;

label_0x40b97c: ;
    r687 = [0 valueForKey:@"musicID"];
    if (!r687) goto label_0x40b9a8;
    goto label_0x40b9c8;

label_0x40b9a8: ;
    r688 = [0 valueForKey:@"idStr"];
    r689 = DY_SDK_CALL(objc_opt_respondsToSelector, r688, @selector(description), @"idStr");
    if (!(r689 & 1)) goto label_0x40b9f8;
    r690 = [(id)r688 description];
    goto label_0x40ba00;

label_0x40b9f8: ;

label_0x40ba00: ;
    r691 = [self setBoundMusicID:@""];
    if (!(r689 & 1)) goto label_0x40ba14;

label_0x40ba1c: ;
    r692 = hook_or_fn_0x45c1e4(r685);
    r693 = [(id)r692 length];
    if (!r693) goto label_0x40bb14;
    r694 = [self loadedMusicURL];
    r695 = [(id)r692 isEqualToString:r694];
    if ((r695 & 1)) goto label_0x40bb14;
    r696 = [self setLoadedMusicURL:r692];
    r697 = [NSURL URLWithString:r692];
    if (!r697) goto label_0x40bb10;
    *&local_0x6b0 = /* weak */ self;
    r698 = [NSURLSession sharedSession];
    r699 = [(id)r698 dataTaskWithURL:r697 completionHandler:&local_0x500];
    r700 = [(id)r699 resume];

label_0x40bb14: ;
    r701 = [self musicDiscGlass];
    r702 = [(id)r701 setHidden:0];
    r703 = [self musicDiscGlass];
    r704 = [(id)r703 setTransform:&local_0x6b0];
    r705 = [self musicDiscGlass];
    r706 = [(id)r705 frame];
    r707 = DY_SDK_CALL(CGRectEqualToRect, r706, &local_0x6b0);
    r708 = [self musicDiscGlass];
    r709 = [(id)r708 setFrame:CGRectMake(((-38 + -44) + 3), 3, 14, d3)];
    r710 = [self musicDiscGlass];
    r711 = [(id)r710 bounds];
    r712 = [self musicDiscBtn];
    r713 = [(id)r712 setFrame:CGRectMake(((-38 + -44) + 3), 3, 14, d3)];
    r714 = [self window];
    if (!r714) goto label_0x40bce4;
    if (!r707) goto label_0x40bca4;
    r715 = [self lastMusicGlassMode];
    if (r715 != ((r85 != 2) ? 1 : (1 + 1))) goto label_0x40bca4;
    r716 = [self musicDiscGlass];
    r717 = [(id)r716 effect];
    if ((r717 == 0)) goto label_0x40bca8;
    goto label_0x40bce4;

label_0x40bca8: ;
    r718 = [self musicDiscGlass];
    r719 = hook_or_fn_0x492394(r718, (r85 != 2), 1);
    r720 = [self setLastMusicGlassMode:((r85 != 2) ? 1 : (1 + 1))];

label_0x40bce4: ;
    r721 = [self musicDiscGlass];
    r722 = hook_or_fn_0x4a17f4(r721, @"musicDisc");
    r723 = [self ensureMusicDiscSpinning];
    if ((*stack_chk_guard) != v8) goto label_0x40bd4c;
    return;

label_0x40bd4c: ;
    goto label_0x40bd60;

label_0x40bd60: ;
    goto label_0x40bda4;
    goto label_0x40bd70;
    if (w1 != 1) goto label_0x40bda4;
    r724 = DY_SDK_CALL(objc_begin_catch, &local_0x6b0);
    r725 = [self setBoundMusicID:@""];
    r726 = DY_SDK_CALL(objc_end_catch, r724, @"");
    goto label_0x40ba1c;
    r727 = DY_SDK_CALL(objc_end_catch, r726, @"");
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
    r1 = [self onTogglePlay];
    if (!r1) goto label_0x40bdec;
    r2 = [self onTogglePlay];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x40bdec: ;
    return;
}

// [0x40bdf4..0x40be84]
- (void)handleAuthorTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self item];
    if (!r1) goto label_0x40be7c;
    r2 = [self item];
    r3 = [(id)r2 authorUID];
    r4 = [self item];
    r5 = [(id)r4 authorSecUID];
    r6 = hook_or_fn_0x3fac0c(r3, r5);
    return;

label_0x40be7c: ;
    return;
}

// [0x40be84..0x40bf34] // Keys: DYInsConfirmFollow
- (void)handleFollowTap {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = [self item];
    if (!r1) goto label_0x40bf18;
    *&local_0x28 = /* weak */ self;
    r2 = [self item];
    r3 = [(id)r2 isFollowed];
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r3 != 0) ? @"确认取消关注？" : @"确认关注该作者？"), &local_0x0);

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
    r1 = [self item];
    if (!r1) goto label_0x40c0f0;
    r2 = hook_or_fn_0x4727b0(r1, v30, handleDoubleTap);
    if (!r2) goto label_0x40bfa4;
    r3 = [self window];
    if (!r3) goto label_0x40bfec;
    r4 = [self window];
    r5 = [handleDoubleTap locationInView:r4];
    goto label_0x40bff0;
    r6 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r7 = [(id)r6 impactOccurred];
    r8 = [self window];
    if (!r8) goto label_0x40c014;
    r9 = [self window];
    r10 = [handleDoubleTap locationInView:r9];
    goto label_0x40c018;
    r11 = [self window];
    r12 = hook_or_fn_0x472fe8(r11, v30, r9);
    goto label_0x40c0f0;
    r13 = [(id)r11 item];
    r14 = [(id)r13 isLiked];
    if ((r14 & 1)) goto label_0x40c08c;
    r15 = [(id)r11 item];
    r16 = [(id)r15 setIsLiked:1];
    r17 = [(id)r11 item];
    r18 = [(id)r17 diggCount];
    r19 = [(id)r17 setDiggCount:(r18 + 1)];
    r20 = [(id)r11 item];
    r21 = hook_or_fn_0x4014f0(r20, 1, (r18 + 1));
    *&local_0x28 = /* weak */ r11;
    r22 = [(id)r11 likeBtn];
    r23 = [(id)r22 imageView];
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
    r1 = [self item];
    if (!r1) goto label_0x40c1a4;
    *&local_0x28 = /* weak */ self;
    r2 = [self item];
    r3 = [(id)r2 isLiked];
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r3 != 0) ? @"确认取消点赞？" : @"确认点赞？"), &local_0x0);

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
    r1 = [self onComment];
    if (!r1) goto label_0x40c24c;
    r2 = [self item];
    if (!r2) goto label_0x40c24c;
    r3 = [self onComment];
    r4 = [self item];
    r5 = [self commentBtn];
    (r3[0x10])(r3, r4, r5);
    return;
    return;

label_0x40c24c: ;
    return;
}

// [0x40c254..0x40c2e8]
- (void)handleShareTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self onShare];
    if (!r1) goto label_0x40c2e0;
    r2 = [self item];
    if (!r2) goto label_0x40c2e0;
    r3 = [self onShare];
    r4 = [self item];
    r5 = [self shareBtn];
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
    r1 = [self item];
    if (!r1) goto label_0x40c378;
    *&local_0x28 = /* weak */ self;
    r2 = [self item];
    r3 = [(id)r2 isCollected];
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmFavorite", ((r3 != 0) ? @"确认取消收藏？" : @"确认收藏？"), &local_0x0);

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
    r1 = [self onMore];
    if (!r1) goto label_0x40c408;
    r2 = [self item];
    if (!r2) goto label_0x40c408;
    r3 = [self onMore];
    r4 = [self item];
    (r3[0x10])(r3, r4);
    return;
    return;

label_0x40c408: ;
    return;
}

// [0x40c410..0x40c4a4]
- (void)handleEnhancedMoreTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self item];
    if (!r1) goto label_0x40c49c;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self enhancedMoreBtn];
    r5 = [self item];
    r6 = [(id)r5 rawAwemeModel];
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
    r1 = [self onQueryProgress];
    if (!r1) goto label_0x40c5dc;
    r2 = [self onQueryProgress];
    r3 = (r2[0x10])(r2, &local_0x8, &local_0x0);
    if (!r3) goto label_0x40c5dc;
    if (d8 <= 0.1) goto label_0x40c5dc;
    r4 = hook_or_fn_0x40e378(r1, &local_0x8, &local_0x0);
    r5 = [self speedCurLbl];
    r6 = [(id)r5 setText:r4];
    r7 = hook_or_fn_0x40e378(r4, &local_0x8, r4);
    r8 = [self speedDurLbl];
    r9 = [(id)r8 setText:r7];
    r10 = [self speedTrackBg];
    r11 = [(id)r10 bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, &local_0x8, r7);
    r13 = [self speedTrackBg];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, &local_0x8, r7);
    r16 = [self speedTrackFill];
    r17 = [(id)r16 setFrame:CGRectMake(0.0, 0.0, 1, d3)];

label_0x40c5dc: ;
    return;
}

// [0x40c5e4..0x40c644]
- (void)applyCleanScreen:(BOOL)applyCleanScreen animated:(BOOL)animated {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = [self setCleanScreenActive:applyCleanScreen];
    if (!animated) goto label_0x40c634;
    r2 = [UIView animateWithDuration:&local_0x8 animations:animated];
    goto label_0x40c638;
    (&local_0x8[0x10])(&local_0x8, _cmd, &local_0x8, animated);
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
    r1 = [self setSpeedHolding:chromeHiddenForSpeed];
    if (!animated) goto label_0x40c694;
    r2 = [UIView animateWithDuration:&local_0x8 animations:animated];
    goto label_0x40c698;
    (&local_0x8[0x10])(&local_0x8, _cmd, &local_0x8, animated);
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
    r1 = [self speedLocked];
    if (!r1) goto label_0x40c77c;
    r2 = [self setSpeedLocked:0];
    r3 = [self setSpeedLockArmed:0];
    r4 = [self setSpeedHolding:0];
    r5 = [self speedProgTimer];
    r6 = [(id)r5 invalidate];
    r7 = [self setSpeedProgTimer:0];
    r8 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r9 = [(id)r8 impactOccurred];
    r10 = [self onLongPressClear];
    if (!r10) goto label_0x40c73c;
    r11 = [self onLongPressClear];
    (r11[0x10])(r11, 0, 0);
    return;
    r12 = [self setChromeHiddenForSpeed:0 animated:1];
    r13 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];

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
    r1 = [self item];
    if (!r1) goto label_0x40cd58;
    r2 = [self item];
    r3 = [(id)r2 isAlbum];
    if ((r3 & 1)) goto label_0x40cd58;
    r4 = [self contentView];
    r5 = [handleLongPress locationInView:r4];
    r6 = [handleLongPress state];
    if (r6 != 1) goto label_0x40ca34;
    r7 = [self setSpeedPressStartY:r4];
    r8 = [self setSpeedLockArmed:0];
    r9 = [self setSpeedLocked:0];
    r10 = [self setSpeedHolding:1];
    r11 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r12 = [(id)r11 impactOccurred];
    r13 = [self onLongPressClear];
    if (!r13) goto label_0x40c86c;
    r14 = [self onLongPressClear];
    (r14[0x10])(r14, 1, 0);
    return;
    r15 = [self setChromeHiddenForSpeed:1 animated:1];
    r16 = [self speedLbl];
    r17 = [(id)r16 setText:@"︾  下滑松手锁定 2 倍速"];
    r18 = [UIColor colorWithWhite:@"︾  下滑松手锁定 2 倍速" alpha:1];
    r19 = [(id)r18 CGColor];
    r20 = [self speedPill];
    r21 = [(id)r20 layer];
    r22 = [(id)r21 setBorderColor:r19];
    r23 = [self speedPill];
    r24 = [(id)r23 setHidden:0];
    r25 = [self speedProgressWrap];
    r26 = [(id)r25 setHidden:0];
    r27 = [self refreshSpeedProgressUI];
    r28 = [self speedProgTimer];
    r29 = [(id)r28 invalidate];
    *(v29 - 0x58) = /* weak */ self;
    r30 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:(v29 - 0x80) block:v4];
    r31 = [self setSpeedProgTimer:r30];
    r32 = [self contentView];
    r33 = [self speedProgressWrap];
    r34 = [(id)r32 bringSubviewToFront:r33];
    r35 = [self contentView];
    r36 = [self speedPill];
    r37 = [(id)r35 bringSubviewToFront:r36];
    r38 = [UIView animateWithDuration:(v29 - 0xa8) animations:(v29 - 0x80)];
    goto label_0x40cd58;
    r39 = [handleLongPress state];
    if (r39 != 2) goto label_0x40caf8;
    r40 = [self speedPressStartY];
    r41 = [self speedLockArmed];
    if (r41 == ((1.60807e-314 - 0.16) > 34)) goto label_0x40cd58;
    r42 = [self setSpeedLockArmed:((1.60807e-314 - 0.16) > 34)];
    r43 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r44 = [(id)r43 impactOccurred];
    r45 = [self speedLbl];
    r46 = [(id)r45 setText:(((1.60807e-314 - 0.16) > 34) ? @"松手锁定 2 倍速" : @"︾  下滑松手锁定 2 倍速")];
    if ((1.60807e-314 - 0.16) <= 34) goto label_0x40ccd0;
    r47 = [UIColor colorWithRed:(((1.60807e-314 - 0.16) > 34) ? @"松手锁定 2 倍速" : @"︾  下滑松手锁定 2 倍速") green:(v29 - 0x80) blue:v4 alpha:v5];
    goto label_0x40cce8;
    r48 = [handleLongPress state];
    if (r48 == 3) goto label_0x40cb1c;
    r49 = [handleLongPress state];
    if (r49 == 4) goto label_0x40cb1c;
    r50 = [handleLongPress state];
    if (r50 != 5) goto label_0x40cd58;

label_0x40cb1c: ;
    r51 = [self speedProgTimer];
    r52 = [(id)r51 invalidate];
    r53 = [self setSpeedProgTimer:0];
    r54 = [self setSpeedHolding:0];
    r55 = [handleLongPress state];
    if (r55 != 3) goto label_0x40cc40;
    r56 = [self speedLockArmed];
    if (!r56) goto label_0x40cc40;
    r57 = [self setSpeedLocked:1];
    r58 = [self setSpeedLockArmed:0];
    r59 = [self speedLbl];
    r60 = [(id)r59 setText:@"2x 倍速中 · 点此恢复"];
    r61 = [UIColor colorWithWhite:@"2x 倍速中 · 点此恢复" alpha:v3];
    r62 = [(id)r61 CGColor];
    r63 = [self speedPill];
    r64 = [(id)r63 layer];
    r65 = [(id)r64 setBorderColor:r62];
    r66 = [self setChromeHiddenForSpeed:0 animated:1];
    goto label_0x40ccc8;
    r67 = [self setSpeedLocked:0];
    r68 = [self setSpeedLockArmed:0];
    r69 = [self onLongPressClear];
    if (!r69) goto label_0x40cc84;
    r70 = [self onLongPressClear];
    (r70[0x10])(r70, 0, 0, &local_0x50);
    return;
    r71 = [self setChromeHiddenForSpeed:0 animated:1];

label_0x40ccc8: ;
    r72 = [(id)v0 animateWithDuration:v2 animations:v3 completion:v4];
    goto label_0x40cd58;

label_0x40ccd0: ;
    r73 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r74 = [(id)r73 CGColor];
    r75 = [self speedPill];
    r76 = [(id)r75 layer];
    r77 = [(id)r76 setBorderColor:r74];
    r78 = [UIView animateWithDuration:&local_0xa0 animations:v3];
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
    r1 = [self item];
    if (!r1) goto label_0x40ce98;
    r2 = [self item];
    r3 = [(id)r2 itemID];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x40ce98;
    r5 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r6 = [(id)r5 impactOccurred];
    r7 = hook_or_fn_0x45ede0(r5, v30, 0);
    r8 = [self item];
    r9 = [(id)r8 itemID];
    r10 = hook_or_fn_0x444e6c(r9, v30, 0);
    *(v29 - 0x38) = /* weak */ self;
    r11 = [self repostBtn];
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
    r1 = [self item];
    if (!r1) goto label_0x40d070;
    r2 = [self item];
    r3 = [(id)r2 captionText];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x40d070;
    r5 = [self item];
    r6 = [(id)r5 captionExpanded];
    r7 = [self item];
    if (!(r6 & 1)) goto label_0x40cf58;
    r8 = [(id)r7 captionText];
    r9 = [(id)r8 length];
    goto label_0x40cf60;

label_0x40cf58: ;
    r10 = [(id)v0 collapsedVisibleLen];
    r11 = [self captionLbl];
    r12 = [self captionLbl];
    r13 = [handleCaptionTap locationInView:r12];
    r14 = [self item];
    r15 = [(id)r14 textLinks];
    r16 = hook_or_fn_0x4006b0(r11, r15, r10);
    if (!r16) goto label_0x40cfec;
    r17 = hook_or_fn_0x4008dc(r16, r15, r10);
    goto label_0x40d06c;

label_0x40cfec: ;
    r18 = [self item];
    r19 = [(id)r18 captionExpanded];
    if (!r19) goto label_0x40d00c;
    goto label_0x40d030;

label_0x40d00c: ;
    r20 = [self item];
    r21 = [(id)r20 captionTruncated];
    if (!r21) goto label_0x40d06c;

label_0x40d030: ;
    r22 = [self item];
    r23 = [(id)r22 captionExpanded];
    r24 = [self item];
    r25 = [(id)r24 setCaptionExpanded:v2];
    r26 = [self refreshControls];
    r27 = [self setNeedsLayout];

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

// [0x40dce4..0x40de68]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
