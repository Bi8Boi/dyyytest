// ============================================================================
//  DKPromptView.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x880660 | Instance Size: 280 bytes
//  Members   : 37 ivars, 41 properties, 102 methods, 13 helper/hook funcs
//  Pref Keys : DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid, DYInsPromptMaterialMode
//  Class Refs: CAAnimationGroup, CABasicAnimation, CAGradientLayer, CAKeyframeAnimation, CAMediaTimingFunction, CAShapeLayer, DKGlassFlexView, DKPromptAction (+27 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x037130..0x0371d0] // Refs: UIView
DYVal hook_or_fn_0x037130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [UIView addKeyframeWithRelativeStartTime:&local_0x28 relativeDuration:arg3 animations:v4];
    r2 = [UIView addKeyframeWithRelativeStartTime:&local_0x0 relativeDuration:arg3 animations:v4];
    return r2;
}

// [0x0371d0..0x037200]
DYVal hook_or_fn_0x0371d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x037200..0x03721c]
DYVal hook_or_fn_0x037200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x03721c..0x0372a0]
DYVal hook_or_fn_0x03721c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = [arg0[0x20] material];
    r2 = [(id)r1 setEffect:0];
    r3 = [arg0[0x20] contentView];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = [arg0[0x20] shadowView];
    r6 = [(id)r5 setAlpha:0.0];
    if (!arg0[0x20]) goto label_0x037290;
    r7 = [arg0[0x20] dk_hiddenTransform];
    goto label_0x037294;
    r8 = [arg0[0x20] setTransform:&local_0x0];
    return r8;

label_0x037290: ;
label_0x037294: ;
    return (DYVal)DYVal();
}

// [0x0372a0..0x0372e4]
DYVal hook_or_fn_0x0372a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [arg0[0x20] generation];
    if (r1 != arg0[0x30]) goto label_0x0372dc;
    r2 = [arg0[0x20] removeFromSuperview];
    if (!arg0[0x28]) goto label_0x0372dc;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x0372dc: ;
    return v0;
}

// [0x0372e4..0x037308]
DYVal hook_or_fn_0x0372e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
}

// [0x037308..0x037400] // Refs: NSAttributedString, NSDictionary, NSMutableParagraphStyle
DYVal hook_or_fn_0x037308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x0373d4;
    r2 = [NSMutableParagraphStyle new];
    r3 = [(id)r2 setAlignment:1];
    r4 = [(id)r2 setMinimumLineHeight:1];
    r5 = [(id)r2 setMaximumLineHeight:1];
    r6 = [(id)r2 setLineBreakMode:4];
    r7 = [(id)arg0 font];
    r8 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r9 = [[NSAttributedString alloc] initWithString:arg1 attributes:r8];
    r10 = [(id)arg0 setAttributedText:r9];
    goto label_0x0373e4;
    r11 = [(id)r2 setAttributedText:0];
    r12 = [(id)r2 setText:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0373fc;
    return arg1;

label_0x0373fc: ;

label_0x0373d4: ;
label_0x0373e4: ;
    return (DYVal)DYVal();
}

// [0x037400..0x03742c]
DYVal hook_or_fn_0x037400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = [(id)arg0 glyph];
    r2 = [(id)r1 setImage:v19];
    return r1;
}

// [0x03742c..0x037524]
DYVal hook_or_fn_0x03742c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = [arg0[0x20] dk_layoutContentWithWidth:arg2 maximumHeight:arg3];
    r2 = [arg0[0x20] displayContent];
    r3 = [(id)r2 actions];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x03749c;
    r5 = [arg0[0x28] bounds];
    r6 = DY_SDK_CALL(CGRectGetMinY, r5, v30, arg2, arg3);
    r7 = [arg0[0x28] bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, arg2, arg3);
    goto label_0x0374a8;
    r9 = DY_SDK_CALL(CGRectGetMinY, r8, v30, arg2, arg3);
    r10 = DY_SDK_CALL(CGRectGetMinY, r2, v30, arg2, arg3);
    r11 = DY_SDK_CALL(CGRectGetMaxY, r10, v30, arg2, arg3);
    r12 = [arg0[0x20] setBounds:arg2];
    r13 = DY_SDK_CALL(CGRectGetMidX, r12, v30, arg2, arg3);
    r14 = [arg0[0x20] setCenter:arg2];
    r15 = [arg0[0x20] setNeedsLayout];
    r16 = [arg0[0x20] layoutIfNeeded];
    return [arg0[0x20] dk_applyColors];

label_0x03749c: ;
label_0x0374a8: ;
    return (DYVal)DYVal();
}

// [0x037524..0x0375a8]
DYVal hook_or_fn_0x037524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = [arg0[0x20] material];
    r2 = [(id)r1 setEffect:0];
    r3 = [arg0[0x20] contentView];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = [arg0[0x20] shadowView];
    r6 = [(id)r5 setAlpha:0.0];
    if (!arg0[0x20]) goto label_0x037598;
    r7 = [arg0[0x20] dk_hiddenTransform];
    goto label_0x03759c;
    r8 = [arg0[0x20] setTransform:&local_0x0];
    return r8;

label_0x037598: ;
label_0x03759c: ;
    return (DYVal)DYVal();
}

// [0x0375a8..0x037668]
DYVal hook_or_fn_0x0375a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal v0;
    if ((arg0[0x38] & 1)) goto label_0x0375ec;
    if (arg0[0x39] != 1) goto label_0x0375e0;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if ((arg0[0x38] & 1)) goto label_0x0375ec;

label_0x0375e0: ;
    if (arg0[0x3a] != 1) goto label_0x03761c;

label_0x0375ec: ;
    r1 = [arg0[0x20] dk_targetEffect];
    r2 = [arg0[0x20] material];
    r3 = [(id)r2 setEffect:r1];

label_0x03761c: ;
    r4 = [arg0[0x20] contentView];
    r5 = [(id)r4 setAlpha:1];
    r6 = [arg0[0x20] shadowView];
    r7 = [(id)r6 setAlpha:1];
    r8 = [arg0[0x28] setAlpha:0.0];
    if (arg0[0x38] != 1) goto label_0x037660;
    r9 = [arg0[0x20] setTransform:&local_0x0];

label_0x037660: ;
    return v0;
}

// [0x037668..0x0376a4]
DYVal hook_or_fn_0x037668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [arg0[0x20] removeFromSuperview];
    r2 = [arg0[0x28] generation];
    if (r2 != arg0[0x30]) goto label_0x03769c;
    return [arg0[0x28] setTransitionSnapshot:0];

label_0x03769c: ;
    return v0;
}

// [0x0376a4..0x0376d8]
DYVal hook_or_fn_0x0376a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] iconWell];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

#pragma mark - @implementation DKPromptView

@implementation DKPromptView

// [0x0319d0..0x032324]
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
    DYVal local_0x10, local_0x60, local_0x78;
    DYVal stack_chk_guard, v29, v3, v4, v5, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x0322fc;
    r2 = [NSSet set];
    r1->_disabledActions = r2;
    r3 = [NSMutableDictionary dictionary];
    r1->_armedActions = r3;
    r4 = [UIView new];
    r1->_shadowView = r4;
    r5 = [r1->_shadowView setUserInteractionEnabled:0];
    r6 = [UIColor blackColor];
    r7 = [(id)r6 CGColor];
    r8 = [r1->_shadowView layer];
    r9 = [(id)r8 setShadowColor:r7];
    r10 = [r1->_shadowView layer];
    r11 = [(id)r10 setShadowOffset:r7];
    r12 = [r1->_shadowView layer];
    r13 = [(id)r12 setShadowRadius:r7];
    r14 = [(id)r1 addSubview:r1->_shadowView];
    r15 = [[DKGlassFlexView alloc] initWithEffect:0];
    r1->_material = r15;
    r16 = [r1->_material setUserInteractionEnabled:0];
    r17 = [r1->_material setFlexSourceView:r1];
    r18 = [(id)r1 addSubview:r1->_material];
    r19 = [UIView new];
    r1->_contentView = r19;
    r20 = [r1->_contentView layer];
    r21 = [(id)r20 setCornerRadius:26];
    r22 = [r1->_contentView layer];
    r23 = [(id)r22 setCornerCurve:(*kCACornerCurveContinuous)];
    r24 = [r1->_contentView layer];
    r25 = [(id)r24 setBorderWidth:0.5];
    r26 = [r1->_contentView setClipsToBounds:1];
    r27 = [(id)r1 addSubview:r1->_contentView];
    r28 = [UIView new];
    r1->_iconWell = r28;
    r29 = [r1->_iconWell layer];
    r30 = [(id)r29 setCornerRadius:17];
    r31 = [r1->_iconWell setUserInteractionEnabled:0];
    r32 = [r1->_contentView addSubview:r1->_iconWell];
    r33 = [UIImageView new];
    r1->_glyph = r33;
    r34 = [r1->_iconWell addSubview:r1->_glyph];
    r35 = CAShapeLayer.layer;
    r1->_insPulseHalo = r35;
    r36 = [UIColor clearColor];
    r37 = [(id)r36 CGColor];
    r38 = [r1->_insPulseHalo setFillColor:r37];
    r39 = [r1->_insPulseHalo setLineWidth:r37];
    r40 = [r1->_insPulseHalo setOpacity:r37];
    r41 = [r1->_iconWell layer];
    r42 = [(id)r41 addSublayer:r1->_insPulseHalo];
    r43 = CAShapeLayer.layer;
    r1->_insRingTrack = r43;
    r44 = [UIColor clearColor];
    r45 = [(id)r44 CGColor];
    r46 = [r1->_insRingTrack setFillColor:r45];
    r47 = [r1->_insRingTrack setLineWidth:r45];
    r48 = [r1->_insRingTrack setLineCap:(*kCALineCapRound)];
    r49 = [r1->_iconWell layer];
    r50 = [(id)r49 addSublayer:r1->_insRingTrack];
    r51 = CAGradientLayer.layer;
    r1->_insRingGradient = r51;
    r52 = [r1->_insRingGradient setStartPoint:r1->_insRingTrack];
    r53 = [r1->_insRingGradient setEndPoint:r1->_insRingTrack];
    r54 = [UIColor colorWithRed:r1->_insRingTrack green:v3 blue:v4 alpha:v5];
    r55 = [(id)r54 CGColor];
    r56 = [UIColor colorWithRed:r1->_insRingTrack green:v3 blue:v4 alpha:v5];
    r57 = [(id)r56 CGColor];
    r58 = [UIColor colorWithRed:r1->_insRingTrack green:v3 blue:v4 alpha:v5];
    r59 = [(id)r58 CGColor];
    r60 = [UIColor colorWithRed:r1->_insRingTrack green:v3 blue:v4 alpha:v5];
    r61 = [(id)r60 CGColor];
    r62 = [UIColor colorWithRed:r1->_insRingTrack green:v3 blue:v4 alpha:v5];
    r63 = [(id)r62 CGColor];
    r64 = [NSArray arrayWithObjects:(v29 - 0x98) count:5];
    r65 = [r1->_insRingGradient setColors:r64];
    r66 = CAShapeLayer.layer;
    r1->_insRingProgress = r66;
    r67 = [UIColor clearColor];
    r68 = [(id)r67 CGColor];
    r69 = [r1->_insRingProgress setFillColor:r68];
    r70 = [UIColor whiteColor];
    r71 = [(id)r70 CGColor];
    r72 = [r1->_insRingProgress setStrokeColor:r71];
    r73 = [r1->_insRingProgress setLineWidth:r71];
    r74 = [r1->_insRingProgress setLineCap:(*kCALineCapRound)];
    r75 = [r1->_insRingProgress setStrokeEnd:(*kCALineCapRound)];
    r76 = [r1->_insRingGradient setMask:r1->_insRingProgress];
    r77 = [r1->_iconWell layer];
    r78 = [(id)r77 addSublayer:r1->_insRingGradient];
    r79 = CAShapeLayer.layer;
    r1->_insCheckLayer = r79;
    r80 = [UIColor clearColor];
    r81 = [(id)r80 CGColor];
    r82 = [r1->_insCheckLayer setFillColor:r81];
    r83 = [r1->_insCheckLayer setLineWidth:r81];
    r84 = [r1->_insCheckLayer setLineCap:(*kCALineCapRound)];
    r85 = [r1->_insCheckLayer setLineJoin:(*kCALineJoinRound)];
    r86 = [r1->_insCheckLayer setStrokeEnd:(*kCALineJoinRound)];
    r87 = [r1->_insCheckLayer setHidden:1];
    r88 = [r1->_iconWell layer];
    r89 = [(id)r88 addSublayer:r1->_insCheckLayer];
    r90 = hook_or_fn_0x037c40(3, @selector(initWithFrame:), r1->_insCheckLayer, 5);
    r1->_titleLabel = r90;
    r91 = hook_or_fn_0x037c40(4, @selector(initWithFrame:), r1->_insCheckLayer, 5);
    r1->_subtitleLabel = r91;
    r92 = hook_or_fn_0x037c40(1, @selector(initWithFrame:), r1->_insCheckLayer, 5);
    r1->_progressLabel = r92;
    r93 = [NSArray arrayWithObjects:&local_0x60 count:3];
    r94 = [(id)r93 countByEnumeratingWithState:&local_0x10 objects:&local_0x78 count:16];
    if (!r94) goto label_0x03203c;

label_0x032000: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x032010;
    r95 = DY_SDK_CALL(objc_enumerationMutation, r93);

label_0x032010: ;
    r96 = [r1->_contentView addSubview:v8[0]];
    if ((0 + 1) < r94) goto label_0x032004;
    r97 = [(id)r93 countByEnumeratingWithState:&local_0x10 objects:&local_0x78 count:16];
    if (r97) goto label_0x032000;
    r98 = [UIView new];
    r1->_track = r98;
    r99 = [r1->_track layer];
    r100 = [(id)r99 setCornerRadius:2];
    r101 = [r1->_track setClipsToBounds:1];
    r102 = [r1->_track setUserInteractionEnabled:0];
    r103 = [UIView new];
    r1->_fill = r103;
    r104 = [UIColor clearColor];
    r105 = [r1->_fill setBackgroundColor:r104];
    r106 = CAGradientLayer.layer;
    r1->_insFillGradient = r106;
    r107 = [r1->_insFillGradient setStartPoint:r104];
    r108 = [r1->_insFillGradient setEndPoint:r104];
    r109 = [r1->_insRingGradient colors];
    r110 = [r1->_insFillGradient setColors:r109];
    r111 = [r1->_fill layer];
    r112 = [(id)r111 addSublayer:r1->_insFillGradient];
    r113 = [r1->_track addSubview:r1->_fill];
    r114 = [r1->_contentView addSubview:r1->_track];
    r115 = [NSMutableArray array];

label_0x032140: ;
    if (0 == 2) goto label_0x032268;
    r116 = [UIButton buttonWithType:1];
    r117 = [(id)r116 setTag:0];
    r118 = [UIFont systemFontOfSize:0 weight:v3];
    r119 = [(id)r116 titleLabel];
    r120 = [(id)r119 setFont:r118];
    r121 = [(id)r116 setContentEdgeInsets:r118];
    r122 = [(id)r116 layer];
    r123 = [(id)r122 setCornerRadius:12];
    r124 = [(id)r116 setClipsToBounds:1];
    r125 = [(id)r116 titleLabel];
    r126 = [(id)r125 setNumberOfLines:2];
    r127 = [(id)r116 titleLabel];
    r128 = [(id)r127 setTextAlignment:1];
    r129 = [(id)r116 titleLabel];
    r130 = [(id)r129 setLineBreakMode:4];
    r131 = [(id)r116 addTarget:r1 action:@selector(dk_buttonPressed:) forControlEvents:1];
    r132 = [(id)r116 addTarget:r1 action:@selector(dk_buttonCancelled:) forControlEvents:384];
    r133 = [(id)r116 addTarget:r1 action:@selector(dk_buttonTapped:) forControlEvents:64];
    r134 = [r1->_contentView addSubview:r116];
    r135 = [(id)r115 addObject:r116];
    goto label_0x032140;

label_0x032268: ;
    r1->_buttons = r115;
    r136 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(dk_cardTapped:)];
    r1->_cardTap = r136;
    r137 = [r1->_cardTap setDelegate:r1];
    r138 = [r1->_contentView addGestureRecognizer:r1->_cardTap];
    r139 = [[DKPromptTouchRecognizer alloc] initWithTarget:r1 action:@selector(dk_touchChanged:)];
    r1->_touchObserver = r139;
    r140 = [r1->_touchObserver setDelegate:r1];
    r141 = [r1->_touchObserver setCancelsTouchesInView:0];
    r142 = [r1->_touchObserver setDelaysTouchesBegan:0];
    r143 = [r1->_touchObserver setDelaysTouchesEnded:0];
    r144 = [(id)r1 addGestureRecognizer:r1->_touchObserver];
    if ((*stack_chk_guard) != r1->_touchObserver) goto label_0x032320;
    return r1;

label_0x032320: ;

label_0x032004: ;
label_0x03203c: ;
label_0x0322fc: ;
    return (id)DYVal();
}

// [0x032324..0x032394]
- (void)setDisabledActions:(id)disabledActions {
    DYVal r1, r2;
    r1 = disabledActions.copy;
    if (r1) goto label_0x03235c;
    r2 = [NSSet set];

label_0x03235c: ;
    self->_disabledActions = r2;
    if (r1) goto label_0x03237c;
    [self dk_updateActions];
    return;

label_0x03237c: ;
    return;
}

// [0x032394..0x0323a4]
- (void)setCardActionDisabled:(BOOL)cardActionDisabled {
    self->_cardActionDisabled = cardActionDisabled;
    return;
}

// [0x0323a4..0x0325e0]
- (void)dk_updateActions {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0, local_0x48, local_0x78, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = [self displayContent];
    r2 = [(id)r1 actions];
    r3 = [self buttons];
    r4 = [(id)r3 enumerateObjectsUsingBlock:&local_0x48];
    r5 = [self hasCardAction];
    if (!r5) goto label_0x032444;
    r6 = [self cardActionDisabled];
    goto label_0x032448;

label_0x032444: ;

label_0x032448: ;
    r7 = [self cardTap];
    r8 = [(id)r7 setEnabled:0];
    r9 = [(id)r2 count];
    r10 = [self setIsAccessibilityElement:(r9 == 0)];
    r11 = [self cardTap];
    r12 = [(id)r11 isEnabled];
    r13 = [self setAccessibilityTraits:(*((r12 != 0) ? UIAccessibilityTraitButton : UIAccessibilityTraitStaticText))];
    r14 = [NSMutableArray array];
    r15 = [self titleLabel];
    r16 = [self subtitleLabel];
    r17 = [self progressLabel];
    r18 = [NSArray arrayWithObjects:&local_0x78 count:3];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x90 count:16];
    if (!r19) goto label_0x032598;

label_0x032538: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x032548;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [(*v8)[0] text];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x032580;
    r23 = [(*v8)[0] text];
    r24 = [(id)r14 addObject:r23];
    if ((0 + 1) < r19) goto label_0x03253c;
    r25 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x90 count:16];
    if (r25) goto label_0x032538;
    r26 = [(id)r14 componentsJoinedByString:@"，"];
    r27 = [self setAccessibilityLabel:r26];
    if ((*stack_chk_guard) != (*v8)) goto label_0x0325dc;
    return;

label_0x0325dc: ;

label_0x03253c: ;
label_0x032548: ;
label_0x032580: ;
label_0x032598: ;
    return;
}

// [0x0325e0..0x032728]
- (void)dk_buttonPressed:(id)dk_buttonPressed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [dk_buttonPressed tag];
    r2 = [self displayContent];
    r3 = [(id)r2 actions];
    r4 = [(id)r3 count];
    if (r1 >= r4) goto label_0x032710;
    r5 = [self displayContent];
    r6 = [(id)r5 actions];
    r7 = [dk_buttonPressed tag];
    r8 = [(id)r6 objectAtIndexedSubscript:r7];
    r9 = [(id)r8 identifier];
    r10 = [self sessionIdentifier];
    r11 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r12 = [self armedActions];
    r13 = [dk_buttonPressed tag];
    r14 = [NSNumber numberWithInteger:r13];
    r15 = [(id)r12 setObject:r11 forKeyedSubscript:r14];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x032724;
    return;

label_0x032724: ;

label_0x032710: ;
    return;
}

// [0x032728..0x032788]
- (void)dk_buttonCancelled:(id)dk_buttonCancelled {
    DYVal r1, r2, r3, r4;
    r1 = [self armedActions];
    r2 = [dk_buttonCancelled tag];
    r3 = [NSNumber numberWithInteger:r2];
    r4 = [(id)r1 removeObjectForKey:r3];
    return;
}

// [0x032788..0x032990]
- (void)dk_buttonTapped:(id)dk_buttonTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = [self armedActions];
    r2 = [dk_buttonTapped tag];
    r3 = [NSNumber numberWithInteger:r2];
    r4 = [(id)r1 objectForKeyedSubscript:r3];
    r5 = [self armedActions];
    r6 = [dk_buttonTapped tag];
    r7 = [NSNumber numberWithInteger:r6];
    r8 = [(id)r5 removeObjectForKey:r7];
    r9 = [self presented];
    if (!r9) goto label_0x032980;
    r10 = [dk_buttonTapped isEnabled];
    if (!r10) goto label_0x032980;
    r11 = [dk_buttonTapped tag];
    r12 = [self displayContent];
    r13 = [(id)r12 actions];
    r14 = [(id)r13 count];
    if (r11 >= r14) goto label_0x032980;
    r15 = [self displayContent];
    r16 = [(id)r15 actions];
    r17 = [dk_buttonTapped tag];
    r18 = [(id)r16 objectAtIndexedSubscript:r17];
    r19 = [(id)r18 identifier];
    if (!r4) goto label_0x032928;
    r20 = [(id)r4 objectAtIndexedSubscript:0];
    r21 = [(id)r20 isEqual:r19];
    if (!r21) goto label_0x032978;
    r22 = [(id)r4 objectAtIndexedSubscript:1];
    r23 = [self sessionIdentifier];
    r24 = [(id)r22 isEqual:((r23 == 0) ? @"" : r23)];
    if (!r24) goto label_0x03297c;

label_0x032928: ;
    r25 = [self disabledActions];
    r26 = [(id)r25 containsObject:r19];
    if ((r26 & 1)) goto label_0x03297c;
    r27 = [self onAction];
    if (!r27) goto label_0x03297c;
    r28 = [self onAction];
    (r28[0x10])(r28, r19, r19);
    return;
    return;

label_0x032978: ;
label_0x03297c: ;
label_0x032980: ;
    return;
}

// [0x032990..0x032a18]
- (void)dk_cardTapped:(id)dk_cardTapped {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [dk_cardTapped state];
    if (r1 != 3) goto label_0x032a10;
    r2 = [self presented];
    if (!r2) goto label_0x032a10;
    r3 = [self cardTap];
    r4 = [(id)r3 isEnabled];
    if (!r4) goto label_0x032a04;
    r5 = [self onAction];
    if (!r5) goto label_0x032a10;
    r6 = [self onAction];
    (r6[0x10])(r6, 0, dk_cardTapped);
    return;

label_0x032a04: ;
    return;

label_0x032a10: ;
    return;
}

// [0x032a18..0x032a9c]
- (BOOL)accessibilityActivate {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self presented];
    if (!r1) goto label_0x032a8c;
    r2 = [self cardTap];
    r3 = [(id)r2 isEnabled];
    if (!r3) goto label_0x032a84;
    r4 = [self onAction];
    if (!r4) goto label_0x032a8c;
    r5 = [self onAction];
    return (r5[0x10])(r5, 0);
    goto label_0x032a90;

label_0x032a8c: ;

label_0x032a90: ;
    return 0;

label_0x032a84: ;
    return (BOOL)DYVal();
}

// [0x032a9c..0x032b48]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self cardTap];
    if (gestureRecognizer == r1) goto label_0x032adc;
    goto label_0x032b34;

label_0x032adc: ;
    r2 = shouldReceiveTouch.view;

label_0x032af4: ;
    if (r2 == 0) goto label_0x032b30;
    r3 = [UIControl class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x032b30;
    r5 = [(id)r2 superview];
    goto label_0x032af4;
    return r5;

label_0x032b30: ;
label_0x032b34: ;
    return (BOOL)DYVal();
}

// [0x032b48..0x032bb0]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2;
    r1 = [self touchObserver];
    if (gestureRecognizer == r1) goto label_0x032b98;
    r2 = [self touchObserver];
    goto label_0x032b9c;

label_0x032b98: ;
    return 1;

label_0x032b9c: ;
    return (BOOL)DYVal();
}

// [0x032bb0..0x032c20]
- (void)dk_setInteracting:(BOOL)dk_setInteracting {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self interacting];
    if (dk_setInteracting == r1) goto label_0x032c18;
    r2 = [self setInteracting:dk_setInteracting];
    r3 = [self onInteraction];
    if (!r3) goto label_0x032c18;
    r4 = [self onInteraction];
    r5 = (r4[0x10])(r4, dk_setInteracting, dk_setInteracting);
    return;

label_0x032c18: ;
    return;
}

// [0x032c20..0x032c70]
- (void)dk_touchChanged:(id)dk_touchChanged {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    r1 = [dk_touchChanged state];
    if (r1 == 1) goto label_0x032c48;
    r2 = [dk_touchChanged state];
    if (r2 != 2) goto label_0x032c58;

label_0x032c48: ;
    r3 = [self presented];
    goto label_0x032c5c;

label_0x032c58: ;

label_0x032c5c: ;
    r4 = [self dk_setInteracting:v2];
    return;
}

// [0x032c70..0x032cf8]
- (void)dk_endInteraction {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self touchObserver];
    r2 = [(id)r1 trackedTouches];
    r3 = [(id)r2 removeAllObjects];
    r4 = [self touchObserver];
    r5 = [(id)r4 setEnabled:0];
    r6 = [self touchObserver];
    r7 = [(id)r6 setEnabled:1];
    [self dk_setInteracting:0];
    return;
}

// [0x032cf8..0x032d3c]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (r2) goto label_0x032d34;
    r3 = [self dk_endInteraction];

label_0x032d34: ;
    return;
}

// [0x032d3c..0x032d80]
- (void)didMoveToSuperview {
    DYVal r1, r2, r3;
    r1 = [super didMoveToSuperview];
    r2 = [self superview];
    if (r2) goto label_0x032d78;
    r3 = [self dk_endInteraction];

label_0x032d78: ;
    return;
}

// [0x032d80..0x032f08]
- (void)dk_configureMaterial {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v30;
    r1 = [self materialKind];
    r2 = [self materialKind];
    if (!r2) goto label_0x032dbc;
    if (r1 == 1) goto label_0x032dbc;
    r3 = hook_or_fn_0x45a5f0(r2, v30);

label_0x032dbc: ;
    r4 = [self material];
    r5 = [(id)r4 setHidden:(r1 == 1)];
    r6 = [self materialKind];
    if (r6 != 3) goto label_0x032df0;
    goto label_0x032df8;
    r7 = [self style];

label_0x032df8: ;
    r8 = [self material];
    r9 = [(id)r8 setOverrideUserInterfaceStyle:r7];
    r10 = [self material];
    r11 = [(id)r10 layer];
    r12 = [(id)r11 setCornerRadius:0.0];
    r13 = [self material];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setCornerCurve:(*kCACornerCurveContinuous)];
    r16 = [self material];
    r17 = [(id)r16 setClipsToBounds:1];
    r18 = hook_or_fn_0x038560(r16, 26, 0, 0);
    if (!r18) goto label_0x032f00;
    r19 = [UICornerRadius fixedRadius:0];
    r20 = [UICornerConfiguration configurationWithUniformRadius:r19];
    r21 = [self material];
    r22 = [(id)r21 setCornerConfiguration:r20];
    return;

label_0x032f00: ;
    return;

label_0x032df0: ;
    return;
}

// [0x032f08..0x032ffc]
- (id)dk_targetEffect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self materialKind];
    if (r1 != 1) goto label_0x032f30;
    goto label_0x032fd0;
    r2 = [0 materialKind];
    if (!r2) goto label_0x032fa0;
    r3 = hook_or_fn_0x02b0e4(r2);
    if (!r3) goto label_0x032fa0;
    r4 = hook_or_fn_0x038560(r3, 26, 0, 0);
    if (!r4) goto label_0x032fa0;
    r5 = [0 materialKind];
    r6 = [UIGlassEffect effectWithStyle:(r5 == 3)];
    if (r5 != 3) goto label_0x032fdc;
    r7 = [UIColor colorWithWhite:(r5 == 3) alpha:0];
    goto label_0x032fe0;

label_0x032fa0: ;
    r8 = [(id)r6 style];
    r9 = [UIBlurEffect effectWithStyle:((r8 == 2) ? 16 : 11)];

label_0x032fd0: ;
    return r9;

label_0x032fdc: ;
    r10 = [(id)r9 setTintColor:0];
    if (UIBlurEffect != 3) goto label_0x032ff0;
    r11 = [(id)r9 setInteractive:1];
    goto label_0x032fd0;

label_0x032f30: ;
label_0x032fe0: ;
label_0x032ff0: ;
    return (id)DYVal();
}

// [0x032ffc..0x033088]
- (id)dk_defaultIconForTone:(NSInteger)dk_defaultIconForTone {
    DYVal r1, r2, r3;
    DYVal v3;
    if (dk_defaultIconForTone hi 5) goto label_0x033024;
    goto label_0x03302c;

label_0x033024: ;

label_0x03302c: ;
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:v3];
    r2 = [UIImage systemImageNamed:@"sparkles" withConfiguration:r1];
    r3 = [(id)r2 imageWithRenderingMode:2];
    return r3;
}

// [0x033088..0x033e1c]
- (void)dk_applyColors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132;
    DYVal local_0x158, local_0x50, local_0x80, local_0xc0, local_0xd8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v8;
    r1 = [self materialKind];
    r2 = [self materialKind];
    if (r2 != 3) goto label_0x033110;
    if (r1 == 1) goto label_0x033168;
    r3 = [UIColor clearColor];
    r4 = [self contentView];
    r5 = [(id)r4 setBackgroundColor:r3];
    goto label_0x0331ec;
    r6 = [self style];
    if (r1 == 1) goto label_0x03316c;
    r7 = [self style];
    if (r7 != 2) goto label_0x033de4;
    r8 = [UIColor colorWithRed:r3 green:v3 blue:v4 alpha:v5];
    goto label_0x033df0;

label_0x033168: ;
    r9 = [self style];
    if (r9 != 2) goto label_0x0331a8;
    r10 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x0331b4;

label_0x0331a8: ;
    r11 = [(id)v0 whiteColor];
    r12 = [self contentView];
    r13 = [(id)r12 setBackgroundColor:r11];
    if (r9 != 2) goto label_0x0331f8;
    if (0) goto label_0x033200;

label_0x0331e0: ;

label_0x0331ec: ;
    goto label_0x03321c;

label_0x0331f8: ;
    if (!(0 & 1)) goto label_0x0331e0;

label_0x033200: ;

label_0x03321c: ;
    r14 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r15 = [(id)r14 CGColor];
    r16 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r17 = [(id)r16 CGColor];
    r18 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r19 = [(id)r18 CGColor];
    r20 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r21 = [(id)r20 CGColor];
    r22 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r23 = [(id)r22 CGColor];
    r24 = [NSArray arrayWithObjects:(v29 - 0xc8) count:5];
    r25 = [self displayContent];
    r26 = [(id)r25 tone];
    if ((r26 - 2) hi 3) goto label_0x0336c0;
    ((0x333cc + (0x5c2180[(r26 - 2)] << 2)))(r25, (v29 - 0xc8), 5);
    return;
    r27 = [UIColor colorWithRed:(v29 - 0xc8) green:5 blue:v4 alpha:v5];
    r28 = [(id)r27 CGColor];
    r29 = [UIColor colorWithRed:(v29 - 0xc8) green:5 blue:v4 alpha:v5];
    r30 = [(id)r29 CGColor];
    r31 = [UIColor colorWithRed:(v29 - 0xc8) green:5 blue:v4 alpha:v5];
    r32 = [(id)r31 CGColor];
    r33 = [UIColor colorWithRed:(v29 - 0xc8) green:5 blue:v4 alpha:v5];
    r34 = [(id)r33 CGColor];
    r35 = [NSArray arrayWithObjects:(v29 - 0xe8) count:4];
    goto label_0x0336c8;
    r36 = [UIColor colorWithRed:(v29 - 0xe8) green:4 blue:v4 alpha:v5];
    r37 = [(id)r36 CGColor];
    r38 = [UIColor colorWithRed:(v29 - 0xe8) green:4 blue:v4 alpha:v5];
    r39 = [(id)r38 CGColor];
    r40 = [UIColor colorWithRed:(v29 - 0xe8) green:4 blue:v4 alpha:v5];
    r41 = [(id)r40 CGColor];
    r42 = [NSArray arrayWithObjects:&local_0x158 count:3];
    goto label_0x0336d4;
    goto label_0x0336cc;
    r43 = [UIColor colorWithRed:&local_0x158 green:3 blue:v4 alpha:v5];
    r44 = [(id)r43 CGColor];
    r45 = [UIColor colorWithRed:&local_0x158 green:3 blue:v4 alpha:v5];
    r46 = [(id)r45 CGColor];
    r47 = [UIColor colorWithRed:&local_0x158 green:3 blue:v4 alpha:v5];
    r48 = [(id)r47 CGColor];
    r49 = [NSArray arrayWithObjects:(v29 - 0x100) count:3];
    goto label_0x0336cc;

label_0x0336c0: ;

label_0x0336c8: ;

label_0x0336cc: ;

label_0x0336d4: ;
    r50 = [self insRingGradient];
    r51 = [(id)r50 setColors:r49];
    r52 = [self insFillGradient];
    r53 = [(id)r52 setColors:r49];
    if (r2 != 3) goto label_0x033748;
    r54 = [UIColor colorWithWhite:r49 alpha:v3];
    goto label_0x0337d0;

label_0x033748: ;
    if (!0) goto label_0x033784;
    r55 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x0337d0;
    r56 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x0337d0: ;
    r57 = [(id)r56 CGColor];
    r58 = [self contentView];
    r59 = [(id)r58 layer];
    r60 = [(id)r59 setBorderColor:r57];
    if (!1) goto label_0x033814;

label_0x033814: ;
    if (!0) goto label_0x033820;

label_0x033820: ;
    if (r2 != 3) goto label_0x033830;

label_0x033830: ;
    r61 = hook_or_fn_0x0379dc(0xe1306c);
    r62 = [self iconWell];
    r63 = [(id)r62 setBackgroundColor:r61];
    r64 = hook_or_fn_0x0379dc(((1 != 0) ? 0xffb86c : 0xe16a0b), r61);
    r65 = [self glyph];
    r66 = [(id)r65 setTintColor:r64];
    if (!1) goto label_0x0338b8;
    r67 = [UIColor colorWithWhite:r64 alpha:v3];
    goto label_0x0338e4;

label_0x0338b8: ;
    r68 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r69 = [(id)r68 CGColor];
    r70 = [self insRingTrack];
    r71 = [(id)r70 setStrokeColor:r69];
    r72 = [UIColor colorWithRed:r69 green:v3 blue:v4 alpha:v5];
    r73 = [(id)r72 CGColor];
    r74 = [self insPulseHalo];
    r75 = [(id)r74 setStrokeColor:r73];
    r76 = hook_or_fn_0x0379dc(((1 != 0) ? 0xffb86c : 0xe16a0b), r73);
    r77 = [(id)r76 CGColor];
    r78 = [self insCheckLayer];
    r79 = [(id)r78 setStrokeColor:r77];
    r80 = [self displayContent];
    r81 = [(id)r80 tone];
    if (r81 != 2) goto label_0x0339e0;
    r82 = [self displayContent];
    r83 = [(id)r82 actions];
    r84 = [(id)r83 count];
    goto label_0x0339e4;

label_0x0339e0: ;
    r85 = [self insCheckLayer];
    r86 = [(id)r85 setHidden:v2];
    r87 = [self glyph];
    r88 = [(id)r87 setHidden:0];
    if (!1) goto label_0x033a34;
    r89 = [UIColor whiteColor];
    goto label_0x033a5c;

label_0x033a34: ;
    r90 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r91 = [self titleLabel];
    r92 = [(id)r91 setTextColor:r90];
    if (!(1 & 1)) goto label_0x033aac;
    r93 = [UIColor colorWithWhite:r90 alpha:v3];
    goto label_0x033ae4;

label_0x033aac: ;
    r94 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x033ae4: ;
    r95 = [self subtitleLabel];
    r96 = [(id)r95 setTextColor:r94];
    r97 = hook_or_fn_0x0379dc(((1 != 0) ? 0xffb86c : 0xe16a0b), r94);
    r98 = [self progressLabel];
    r99 = [(id)r98 setTextColor:r97];
    r100 = [self titleLabel];
    r101 = [self subtitleLabel];
    r102 = [self progressLabel];
    r103 = [NSArray arrayWithObjects:&local_0xc0 count:3];
    r104 = [(id)r103 countByEnumeratingWithState:&local_0x80 objects:&local_0xd8 count:16];
    if (!r104) goto label_0x033c84;

label_0x033bc0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x033bd0;
    r105 = DY_SDK_CALL(objc_enumerationMutation, r103);

label_0x033bd0: ;
    r106 = [UIColor blackColor];
    r107 = [(id)r106 CGColor];
    r108 = [v8[0] layer];
    r109 = [(id)r108 setShadowColor:r107];
    r110 = [v8[0] layer];
    r111 = [(id)r110 setShadowOpacity:r107];
    r112 = [v8[0] layer];
    r113 = [(id)r112 setShadowRadius:r107];
    r114 = [v8[0] layer];
    r115 = [(id)r114 setShadowOffset:r107];
    if ((0 + 1) < r104) goto label_0x033bc4;
    r116 = [(id)r103 countByEnumeratingWithState:&local_0x80 objects:&local_0xd8 count:16];
    if (r116) goto label_0x033bc0;
    if (!1) goto label_0x033cb0;
    r117 = [UIColor colorWithWhite:&local_0x80 alpha:&local_0xd8];
    goto label_0x033cdc;

label_0x033cb0: ;
    r118 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x033cdc: ;
    r119 = [self track];
    r120 = [(id)r119 setBackgroundColor:v0];
    r121 = [self materialKind];
    r122 = [self shadowView];
    r123 = [(id)r122 setHidden:(r121 != 0)];
    r124 = [self style];
    r125 = [self shadowView];
    r126 = [(id)r125 layer];
    r127 = [(id)r126 setShadowOpacity:(r121 != 0)];
    r128 = [self buttons];
    r129 = [(id)r128 enumerateObjectsUsingBlock:&local_0x50];
    if ((*stack_chk_guard) != &hook_or_fn_0x037a1c) goto label_0x033e18;
    return;

label_0x033de4: ;
    r130 = [(id)v0 clearColor];
    r131 = [self contentView];
    r132 = [(id)r131 setBackgroundColor:r130];
    if (1 != 2) goto label_0x0331e0;
    goto label_0x033200;

label_0x033e18: ;

label_0x033110: ;
label_0x03316c: ;
label_0x0331b4: ;
label_0x033784: ;
label_0x0338e4: ;
label_0x0339e4: ;
label_0x033a5c: ;
label_0x033bc4: ;
label_0x033c84: ;
label_0x033df0: ;
    return;
}

// [0x033e1c..0x0340b8]
- (double)dk_widthWithin:(double)in {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x100, local_0x118, local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = [self glyph];
    r2 = [(id)r1 image];
    if (!r2) goto label_0x033ea8;
    r3 = [self displayContent];
    r4 = [(id)r3 actions];
    r5 = [(id)r4 count];
    goto label_0x033eac;

label_0x033ea8: ;
    r6 = [self titleLabel];
    r7 = [self subtitleLabel];
    r8 = [self progressLabel];
    r9 = [NSArray arrayWithObjects:&local_0x100 count:3];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x40 objects:&local_0x118 count:16];
    if (!r10) goto label_0x033fbc;

label_0x033f44: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x033f54;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x033f54: ;
    r12 = [v8[0] text];
    r13 = [v8[0] font];
    r14 = hook_or_fn_0x0378e0(r12, r13);
    if ((0 + 1) < r10) goto label_0x033f48;
    r15 = [(id)r9 countByEnumeratingWithState:&local_0x40 objects:&local_0x118 count:16];
    if (r15) goto label_0x033f44;
    goto label_0x033fc4;

label_0x033fbc: ;
    r16 = [self buttons];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r17) goto label_0x034078;

label_0x033ff0: ;
    if ((*v8) == (*0x406b000000000000)) goto label_0x034000;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r19 = [(*v8)[0] isHidden];
    if ((r19 & 1)) goto label_0x034060;
    r20 = [(*v8)[0] currentTitle];
    r21 = [(*v8)[0] titleLabel];
    r22 = [(id)r21 font];
    r23 = hook_or_fn_0x0378e0(r20, r22);
    if ((0 + 1) < r17) goto label_0x033ff4;
    r24 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r24) goto label_0x033ff0;
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x0340b4;
    return 348;

label_0x0340b4: ;

label_0x033eac: ;
label_0x033f48: ;
label_0x033fc4: ;
label_0x033ff4: ;
label_0x034000: ;
label_0x034060: ;
label_0x034078: ;
    return (double)DYVal();
}

// [0x0340b8..0x035558]
- (double)dk_layoutContentWithWidth:(double)width maximumHeight:(double)maximumHeight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177;
    DYVal r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193;
    DYVal r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209;
    DYVal r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224, r225;
    DYVal r226, r227, r228;
    DYVal local_0x110, local_0x28, local_0x90, local_0xb0, local_0xd0, local_0xf0;
    double ftmp21 = 0.0;
    DYVal v2, v29, v3, v30, v4, v5, v6, v8, v9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self titleLabel];
    r2 = hook_or_fn_0x0376d8(r1, v30, width, maximumHeight);
    r3 = [self subtitleLabel];
    r4 = hook_or_fn_0x0376d8(r3, v30, width, maximumHeight);
    r5 = [self glyph];
    r6 = [(id)r5 image];
    r7 = [self progressLabel];
    r8 = [(id)r7 text];
    r9 = [(id)r8 length];
    r10 = [self displayContent];
    r11 = [(id)r10 progressMode];
    r12 = [self displayContent];
    r13 = [(id)r12 actions];
    r14 = [(id)r13 count];

label_0x034280: ;
    if (((r14 < 2) ? r14 : 2) == 0) goto label_0x034314;
    r15 = [self buttons];
    r16 = [(id)r15 objectAtIndexedSubscript:0];
    r17 = [(id)r16 currentTitle];
    r18 = [(id)r16 titleLabel];
    r19 = [(id)r18 font];
    r20 = hook_or_fn_0x0378e0(r17, r19, 0);
    if (d11 <= d12) goto label_0x034308;
    *(v8 + 0x18) = 0;
    goto label_0x034280;

label_0x034398: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 <= d9) goto label_0x0343dc;
    if (&local_0x28[0x10][0x18] <= d8) goto label_0x0343dc;
    *(&local_0x28[0x10] + 0x18) = (&local_0x28[0x10][0x18] + d10);
    goto label_0x034398;

label_0x0343c4: ;
    if (v8[0x18] <= 18) goto label_0x0343ec;
    *(v8 + 0x18) = (v8[0x18] + -18);

label_0x0343dc: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 > d9) goto label_0x0343c4;

label_0x0343ec: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 <= d9) goto label_0x034404;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x034404: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 <= d9) goto label_0x03441c;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x03441c: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 <= d9) goto label_0x034434;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x034434: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 <= d9) goto label_0x03444c;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x03444c: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 < d9) goto label_0x034468;
    *(&local_0x28[0x10] + 0x18) = 1;

label_0x034468: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 <= d9) goto label_0x034480;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x034480: ;
    return (&local_0x28[0x10])(&local_0x28);
    if (d0 <= d9) goto label_0x0344cc;
    return (&local_0x28[0x10])(&local_0x28);
    *(&local_0x28[0x10] + 0x18) = ((d9 - ((d0 - &local_0x28[0x10][0x18]) - v9[0x18])) * 0.5);
    ftmp21 = ((d9 - ((d0 - &local_0x28[0x10][0x18]) - v9[0x18])) - ((d9 - ((d0 - &local_0x28[0x10][0x18]) - v9[0x18])) * 0.5));
    *(v9 + 0x18) = ftmp21;

label_0x0344cc: ;
    if (!r14) goto label_0x03466c;
    r22 = [self titleLabel];
    r23 = [(id)r22 setTextAlignment:1];
    r24 = [self subtitleLabel];
    r25 = [(id)r24 setTextAlignment:1];
    r26 = [self progressLabel];
    r27 = [(id)r26 setTextAlignment:1];
    r28 = [self insRingTrack];
    r29 = [(id)r28 setHidden:1];
    r30 = [self insRingGradient];
    r31 = [(id)r30 setHidden:1];
    r32 = [self insCheckLayer];
    r33 = [(id)r32 setHidden:1];
    r34 = [self iconWell];
    r35 = [(id)r34 setHidden:1];
    if (!(v8[0x18] & 1)) goto label_0x034744;
    r36 = [self iconWell];
    r37 = [(id)r36 layer];
    r38 = [(id)r37 setCornerRadius:15];
    r39 = [self iconWell];
    r40 = [(id)r39 setFrame:CGRectMake(((d1 + -30) * 0.5), 0.5, 30, 30)];
    r41 = [self glyph];
    r42 = [(id)r41 image];
    r43 = [(id)r42 isSymbolImage];
    r44 = [self glyph];
    r45 = [(id)r44 setContentMode:((r43 != 0) ? 4 : (0 + 1))];
    if (!r43) goto label_0x0350a8;
    r46 = [self iconWell];
    r47 = [(id)r46 bounds];
    goto label_0x0350c4;

label_0x03466c: ;
    r48 = [self titleLabel];
    r49 = [(id)r48 setTextAlignment:0];
    r50 = [self subtitleLabel];
    r51 = [(id)r50 setTextAlignment:0];
    r52 = [self progressLabel];
    r53 = [(id)r52 setTextAlignment:2];
    if (v8[0x18] != 1) goto label_0x034750;
    r54 = [self progressLabel];
    r55 = [(id)r54 text];
    r56 = [self progressLabel];
    r57 = [(id)r56 font];
    r58 = hook_or_fn_0x0378e0(r55, r57, 2);
    goto label_0x034758;

label_0x034744: ;
    goto label_0x035124;

label_0x034750: ;

label_0x034758: ;
    r59 = [self titleLabel];
    r60 = [(id)r59 text];
    r61 = [(id)r60 length];
    if (!r61) goto label_0x034804;
    if (0x4044000000000000[0x18] <= 0.0) goto label_0x034804;
    r62 = [self titleLabel];
    r63 = [(id)r62 sizeThatFits:v2];
    r64 = [self subtitleLabel];
    r65 = [(id)r64 text];
    r66 = [(id)r65 length];
    if (!r66) goto label_0x034874;
    if (0x4052000000000000[0x18] <= 0.0) goto label_0x034874;
    r67 = [self subtitleLabel];
    r68 = [(id)r67 sizeThatFits:v2];

label_0x034874: ;
    r69 = [self iconWell];
    r70 = [(id)r69 setHidden:v2];
    r71 = [self iconWell];
    r72 = [(id)r71 layer];
    r73 = [(id)r72 setCornerRadius:17];
    r74 = [self iconWell];
    r75 = [(id)r74 setFrame:CGRectMake(14, 0.5, 34, d3)];
    r76 = [self glyph];
    r77 = [(id)r76 image];
    r78 = [(id)r77 isSymbolImage];
    r79 = [self glyph];
    r80 = [(id)r79 setContentMode:((r78 != 0) ? 4 : (0 + 1))];
    if (!r78) goto label_0x0349bc;
    r81 = [self iconWell];
    r82 = [(id)r81 bounds];
    goto label_0x0349d4;

label_0x0349bc: ;
    r83 = [self iconWell];
    r84 = [(id)r83 bounds];
    r85 = DY_SDK_CALL(CGRectInset, r84);

label_0x0349d4: ;
    r86 = [self glyph];
    r87 = [(id)r86 setFrame:CGRectMake(d0, d1, d2, d3)];
    r88 = [UIBezierPath bezierPathWithArcCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r89 = [self iconWell];
    r90 = [(id)r89 bounds];
    r91 = [self insPulseHalo];
    r92 = [(id)r91 setFrame:CGRectMake(17, 17, 15.5, -1.5708)];
    r93 = [(id)r88 CGPath];
    r94 = [self insPulseHalo];
    r95 = [(id)r94 setPath:r93];
    r96 = [self iconWell];
    r97 = [(id)r96 bounds];
    r98 = [self insRingTrack];
    r99 = [(id)r98 setFrame:CGRectMake(17, 17, 15.5, -1.5708)];
    r100 = [(id)r88 CGPath];
    r101 = [self insRingTrack];
    r102 = [(id)r101 setPath:r100];
    r103 = [self iconWell];
    r104 = [(id)r103 bounds];
    r105 = [self insRingGradient];
    r106 = [(id)r105 setFrame:CGRectMake(17, 17, 15.5, -1.5708)];
    r107 = [self iconWell];
    r108 = [(id)r107 bounds];
    r109 = [self insRingProgress];
    r110 = [(id)r109 setFrame:CGRectMake(17, 17, 15.5, -1.5708)];
    r111 = [(id)r88 CGPath];
    r112 = [self insRingProgress];
    r113 = [(id)r112 setPath:r111];
    r114 = [self insRingTrack];
    r115 = [(id)r114 setHidden:r111];
    r116 = [self insRingGradient];
    r117 = [(id)r116 setHidden:r111];
    if (g_data_0x5c0018 != 1) goto label_0x034c74;
    r118 = [self insRingGradient];
    r119 = [(id)r118 animationForKey:@"insRingSpin"];
    if (r119) goto label_0x034cb4;
    r120 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r121 = [(id)r120 setFromValue:@(0.0)];
    r122 = [(id)r120 setToValue:@(6.283185307179586)];
    r123 = [(id)r120 setDuration:@(6.283185307179586)];
    r124 = [(id)r120 setRepeatCount:@(6.283185307179586)];
    r125 = [self insRingGradient];
    r126 = [(id)r125 addAnimation:r120 forKey:@"insRingSpin"];
    goto label_0x034cb0;

label_0x034c74: ;
    r127 = [self insRingGradient];
    r128 = [(id)r127 removeAnimationForKey:@"insRingSpin"];
    r129 = [self insRingProgress];
    r130 = [(id)r129 setStrokeEnd:@"insRingSpin"];

label_0x034cb4: ;
    r131 = [UIBezierPath bezierPath];
    r132 = [(id)r131 moveToPoint:v2];
    r133 = [(id)r131 addLineToPoint:v2];
    r134 = [(id)r131 addLineToPoint:v2];
    r135 = [self iconWell];
    r136 = [(id)r135 bounds];
    r137 = [self insCheckLayer];
    r138 = [(id)r137 setFrame:CGRectMake(24.48, 12.24, d2, d3)];
    r139 = [(id)r131 CGPath];
    r140 = [self insCheckLayer];
    r141 = [(id)r140 setPath:r139];
    r142 = [self displayContent];
    r143 = [(id)r142 tone];
    if (r143 != 2) goto label_0x034da4;
    r144 = [self insCheckLayer];
    r145 = [(id)r144 setStrokeEnd:r139];

label_0x034da4: ;
    r146 = [self titleLabel];
    r147 = [(id)r146 setHidden:(d13 == 0.0)];
    r148 = [self subtitleLabel];
    r149 = [(id)r148 setHidden:(d14 == 0.0)];
    if (d13 <= 0.0) goto label_0x034e2c;
    r150 = [self titleLabel];
    r151 = [(id)r150 setFrame:CGRectMake(((d9 - d8) * 0.5), 0.5, d2, d3)];

label_0x034e2c: ;
    if (d14 <= 0.0) goto label_0x034e64;
    r152 = [self subtitleLabel];
    r153 = [(id)r152 setFrame:CGRectMake((d13 + d10), (d1 + (d13 + d10)), d2, d3)];

label_0x034e64: ;
    r154 = [self progressLabel];
    r155 = [(id)r154 setHidden:v2];
    if (v8[0x18] != 1) goto label_0x034ec8;
    r156 = [self progressLabel];
    r157 = [(id)r156 setFrame:CGRectMake(((d1 + -14) - d8), ((d9 + -16) * 0.5), 0.5, 16)];

label_0x034ec8: ;
    r158 = [self track];
    r159 = [(id)r158 setHidden:0];
    r160 = [self track];
    r161 = [(id)r160 setFrame:CGRectMake(22, (d9 + -2.5), d2, 2.5)];
    if (0xc046000000000000[0x18] != 1) goto label_0x035054;
    r162 = [self displayContent];
    r163 = [(id)r162 progress];
    if (0xc046000000000000[0x18] > 9218868437227405311) goto label_0x034f7c;
    r164 = [self displayContent];
    r165 = [(id)r164 progress];
    r166 = [self displayContent];
    r167 = [(id)r166 progressMode];
    r168 = [self insRingProgress];
    r169 = [(id)r168 setStrokeEnd:0];
    r170 = [self displayContent];
    r171 = [(id)r170 progressMode];
    r172 = [self fill];
    r173 = [(id)r172 setFrame:CGRectMake(0.0, 0.0, d2, 2.5)];
    r174 = [self insFillGradient];
    r175 = [(id)r174 setFrame:CGRectMake(0.0, 0.0, d2, 2.5)];
    goto label_0x035098;

label_0x035054: ;
    r176 = [(id)r174 fill];
    r177 = [(id)r176 setFrame:CGRectMake(0.0, 0.0, d2, 2.5)];
    r178 = [(id)r174 insFillGradient];
    r179 = [(id)r178 setFrame:CGRectMake(0.0, 0.0, d2, 2.5)];
    goto label_0x035450;

label_0x0350a8: ;
    r180 = [(id)r178 iconWell];
    r181 = [(id)r180 bounds];
    r182 = DY_SDK_CALL(CGRectInset, r181);

label_0x0350c4: ;
    r183 = [(id)r178 glyph];
    r184 = [(id)r183 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x035124: ;
    r185 = [(id)r178 titleLabel];
    r186 = [(id)r185 setHidden:(d8 == 0.0)];
    r187 = [(id)r178 titleLabel];
    r188 = [(id)r187 setFrame:CGRectMake(16, d1, d2, d3)];
    r189 = [(id)r178 subtitleLabel];
    r190 = [(id)r189 setHidden:(v8[0x18] == 0.0)];
    r191 = [(id)r178 subtitleLabel];
    r192 = [(id)r191 setFrame:CGRectMake(16, d1, d2, d3)];
    r193 = [(id)r178 progressLabel];
    r194 = [(id)r193 setHidden:(v8[0x18] == 0.0)];
    if (v8[0x18] != 1) goto label_0x035240;
    r195 = [(id)r178 progressLabel];
    r196 = [(id)r195 setFrame:CGRectMake(16, (((d11 + v8[0x18]) + v8[0x18]) + 5), d2, 15)];

label_0x035240: ;
    r197 = [(id)r178 track];
    r198 = [(id)r197 setHidden:v2];
    if (v8[0x18] != 1) goto label_0x03536c;
    r199 = [(id)r178 track];
    r200 = [(id)r199 setFrame:CGRectMake(((128 - d12) * 0.5), 0.5, d2, 3)];
    r201 = [(id)r178 displayContent];
    r202 = [(id)r201 progress];
    if (0x4060000000000000 > 9218868437227405311) goto label_0x035304;
    r203 = [(id)r178 displayContent];
    r204 = [(id)r203 progress];
    r205 = [(id)r178 displayContent];
    r206 = [(id)r205 progressMode];
    r207 = [(id)r178 fill];
    r208 = [(id)r207 setFrame:CGRectMake(0.0, 0.0, d2, 3)];

label_0x03536c: ;

label_0x03538c: ;
    if (((r14 < 2) ? r14 : 2) == 0) goto label_0x03541c;
    r209 = [(id)r178 buttons];
    r210 = [(id)r209 objectAtIndexedSubscript:0];
    r211 = [(id)r210 setFrame:CGRectMake((d0 * 44), (d12 + d13), d2, 44)];
    goto label_0x03538c;

label_0x03541c: ;
    r212 = __Block_object_dispose(&local_0x90, 8);
    r213 = __Block_object_dispose(&local_0xb0, 8);
    r214 = __Block_object_dispose(&local_0xd0, 8);
    r215 = __Block_object_dispose(&local_0xf0, 8);
    r216 = __Block_object_dispose(&local_0x110, 8);
    r217 = __Block_object_dispose((v29 - 0xf0), 8);
    r218 = __Block_object_dispose((v29 - 0xd0), 8);
    r219 = __Block_object_dispose((v29 - 0xb0), 8);
    return (0x4046000000000000[0x18] + (d12 + d0));
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035540;
    goto label_0x03554c;
    goto label_0x035550;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x03553c;
    goto label_0x035548;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;
    goto label_0x035524;

label_0x035524: ;
    r220 = __Block_object_dispose(&local_0x90, 8);
    r221 = __Block_object_dispose(&local_0xb0, 8);
    goto label_0x035538;
    r222 = __Block_object_dispose(&local_0xd0, 8);
    r223 = __Block_object_dispose(&local_0xf0, 8);

label_0x035540: ;
    r224 = __Block_object_dispose(&local_0x110, 8);
    r225 = __Block_object_dispose((v29 - 0xf0), 8);
    r226 = __Block_object_dispose((v29 - 0xd0), 8);
    r227 = __Block_object_dispose((v29 - 0xb0), 8);
    r228 = __Unwind_Resume(r221, 8);

label_0x034308: ;
label_0x034314: ;
label_0x034804: ;
label_0x034cb0: ;
label_0x034f7c: ;
label_0x035098: ;
label_0x035304: ;
label_0x035450: ;
label_0x035538: ;
label_0x03553c: ;
label_0x035548: ;
label_0x03554c: ;
label_0x035550: ;
    return (double)DYVal();
}

// [0x035558..0x035654]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2, v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self shadowView];
    r4 = [(id)r3 setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [self bounds];
    r6 = [UIBezierPath bezierPathWithRoundedRect:v2 cornerRadius:v3];
    r7 = [(id)r6 CGPath];
    r8 = [self shadowView];
    r9 = [(id)r8 layer];
    r10 = [(id)r9 setShadowPath:r7];
    r11 = [self bounds];
    r12 = [self material];
    r13 = [(id)r12 setFrame:CGRectMake(d0, d1, d2, d3)];
    r14 = [self bounds];
    r15 = [self contentView];
    r16 = [(id)r15 setFrame:CGRectMake(d0, d1, d2, d3)];
    r17 = [self bounds];
    r18 = [self transitionSnapshot];
    r19 = [(id)r18 setFrame:CGRectMake(d0, d1, d2, d3)];
    return;
}

// [0x035654..0x0356b4]
- (CGAffineTransform)dk_hiddenTransform {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, self);
    if (!r1) goto label_0x035684;
    goto label_0x0356ac;

label_0x035684: ;
    r2 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r3 = DY_SDK_CALL(CGAffineTransformScale, &local_0x0);

label_0x0356ac: ;
    return v0;
}

// [0x0356b4..0x0356f8]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2, r3;
    r1 = [super setHidden:hidden];
    if (!hidden) goto label_0x0356e8;
    r2 = [self dk_endInteraction];

label_0x0356e8: ;
    r3 = [self dk_updateIndeterminateAnimation];
    return;
}

// [0x0356f8..0x0359bc]
- (void)dk_updateIndeterminateAnimation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal v3, v30;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self presented];
    if (!r1) goto label_0x03581c;
    r2 = [self isHidden];
    if ((r2 & 1)) goto label_0x03581c;
    r3 = [self track];
    r4 = [(id)r3 isHidden];
    if ((r4 & 1)) goto label_0x035818;
    r5 = [self displayContent];
    r6 = [(id)r5 progressMode];
    if (r6 != 2) goto label_0x035814;
    r7 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r6, v30);
    if ((r7 & 1)) goto label_0x03581c;
    r8 = [self track];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, v30);
    r11 = [self fill];
    r12 = [(id)r11 bounds];
    r13 = DY_SDK_CALL(CGRectGetWidth, r12, v30);
    r14 = [self fill];
    r15 = [(id)r14 layer];
    r16 = [(id)r15 animationForKey:@"DKPromptIndeterminate"];
    if (!r16) goto label_0x035854;
    r17 = [self indeterminateTrackWidth];
    if (d0 != d8) goto label_0x035854;
    r18 = [self indeterminateFillWidth];
    if (d10 != d9) goto label_0x035860;
    return;

label_0x03581c: ;
    r19 = [self fill];
    r20 = [(id)r19 layer];
    r21 = [(id)r20 removeAnimationForKey:@"DKPromptIndeterminate"];
    return;
    r22 = [(id)r20 setIndeterminateTrackWidth:@"DKPromptIndeterminate"];
    r23 = [(id)r20 setIndeterminateFillWidth:@"DKPromptIndeterminate"];
    r24 = [(id)r20 fill];
    r25 = [(id)r24 layer];
    r26 = [(id)r25 removeAnimationForKey:@"DKPromptIndeterminate"];
    r27 = [CABasicAnimation animationWithKeyPath:@"transform.translation.x"];
    r28 = [(id)r20 fill];
    r29 = [(id)r28 layer];
    r30 = DY_SDK_CALL(CACurrentMediaTime, r29, @"transform.translation.x");
    r31 = [(id)r29 convertTime:0 fromLayer:v3];
    r32 = [(id)r27 setBeginTime:0];
    r33 = [(id)r20 fill];
    r34 = [(id)r33 bounds];
    r35 = DY_SDK_CALL(CGRectGetWidth, r34, 0);
    r36 = [NSNumber numberWithDouble:d0];
    r37 = [(id)r27 setFromValue:r36];
    r38 = [(id)r20 track];
    r39 = [(id)r38 bounds];
    r40 = DY_SDK_CALL(CGRectGetWidth, r39, r36);
    r41 = [NSNumber numberWithDouble:d0];
    r42 = [(id)r27 setToValue:r41];
    r43 = [(id)r27 setDuration:r41];
    r44 = [(id)r27 setRepeatCount:r41];
    r45 = [(id)r20 fill];
    r46 = [(id)r45 layer];
    r47 = [(id)r46 addAnimation:r27 forKey:@"DKPromptIndeterminate"];
    goto label_0x035844;

label_0x035814: ;
label_0x035818: ;
label_0x035844: ;
label_0x035854: ;
label_0x035860: ;
    return;
}

// [0x0359bc..0x0368dc] // Keys: DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid, DYInsPromptMaterialMode
- (void)applyContent:(id)applyContent inWindow:(id)inWindow animated:(BOOL)animated {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189;
    DYVal local_0x118, local_0x158, local_0x180, local_0x1e0, local_0x210, local_0x258, local_0x268, local_0x58, local_0x80, local_0xe0;
    DYVal stack_chk_guard, v2, v5, v6, v7, v8, v9;
    r1 = [NSThread isMainThread];
    if ((r1 & 1)) goto label_0x035a20;
    r2 = [NSAssertionHandler currentHandler];
    r3 = [(id)r2 handleFailureInMethod:_cmd object:self file:@"DKPromptView.m" lineNumber:733 description:@"Prompt UI requires the main thread"];
    r4 = [self generation];
    r5 = [self setGeneration:(r4 + 1)];
    r6 = [self superview];
    if (r6 == inWindow) goto label_0x035a58;
    goto label_0x035a64;

label_0x035a58: ;
    r7 = [self presented];
    if (!animated) goto label_0x035a7c;
    r8 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r6);
    goto label_0x035a80;

label_0x035a7c: ;

label_0x035a80: ;
    r9 = [self displayContent];
    if (!r9) goto label_0x035aec;
    r10 = [self sessionIdentifier];
    if (!r10) goto label_0x035af4;
    r11 = [self appliedIdentifier];
    r12 = [self sessionIdentifier];
    r13 = [(id)r11 isEqual:r12];
    goto label_0x035af8;

label_0x035aec: ;
    goto label_0x035afc;

label_0x035af4: ;
    r14 = [self displayContent];
    r15 = [(id)r14 icon];
    r16 = [applyContent icon];
    if (r15 == r16) goto label_0x035b88;
    r17 = [self displayContent];
    r18 = [(id)r17 icon];
    r19 = [applyContent icon];
    r20 = [(id)r18 isEqual:r19];
    goto label_0x035b8c;

label_0x035b88: ;
    r21 = [self sessionIdentifier];
    r22 = [self setAppliedIdentifier:r21];
    r23 = [self shadowView];
    r24 = [(id)r23 layer];
    r25 = [(id)r24 shadowPath];
    r26 = [self transitionSnapshot];
    r27 = [(id)r26 removeFromSuperview];
    r28 = [self setTransitionSnapshot:0];
    if (0 != 1) goto label_0x035ca4;
    r29 = [self contentView];
    r30 = [(id)r29 snapshotViewAfterScreenUpdates:0];
    r31 = [self setTransitionSnapshot:r30];
    r32 = [self transitionSnapshot];
    r33 = [(id)r32 setUserInteractionEnabled:0];
    r34 = [self transitionSnapshot];
    if (!r34) goto label_0x035ca4;
    r35 = [self transitionSnapshot];
    r36 = [self addSubview:r35];

label_0x035ca4: ;
    r37 = [DKPromptContent new];
    r38 = [applyContent title];
    r39 = [(id)r38 length];
    if (!r39) goto label_0x035ce4;
    r40 = [applyContent title];
    goto label_0x035cf4;

label_0x035ce4: ;
    r41 = [applyContent subtitle];
    r42 = [(id)r37 setTitle:r41];
    r43 = [(id)r37 setSubtitle:0];
    r44 = [applyContent progressText];
    r45 = [(id)r37 setProgressText:r44];
    r46 = [applyContent icon];
    r47 = [(id)r37 setIcon:r46];
    r48 = [applyContent tone];
    r49 = [(id)r37 setTone:r48];
    r50 = [applyContent progressMode];
    r51 = [(id)r37 setProgressMode:r50];
    r52 = [applyContent progress];
    r53 = [(id)r37 setProgress:r50];
    r54 = [NSMutableArray array];
    r55 = [applyContent actions];
    r56 = [(id)r55 countByEnumeratingWithState:&local_0x210 objects:&local_0x268 count:16];
    if (!r56) goto label_0x035e64;

label_0x035dc4: ;

label_0x035dc8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x035dd8;
    r57 = DY_SDK_CALL(objc_enumerationMutation, r55);

label_0x035dd8: ;
    r58 = [(id)r54 count];
    if (r58 == 2) goto label_0x035e64;
    r59 = [DKPromptAction new];
    r60 = [v8[0] identifier];
    r61 = [(id)r59 setIdentifier:r60];
    r62 = [v8[0] title];
    r63 = [(id)r59 setTitle:r62];
    r64 = [v8[0] destructive];
    r65 = [(id)r59 setDestructive:r64];
    r66 = [(id)r54 addObject:r59];
    if ((0 + 1) < r56) goto label_0x035dc8;
    r67 = [(id)r55 countByEnumeratingWithState:&local_0x210 objects:&local_0x268 count:16];
    if (r67) goto label_0x035dc4;
    r68 = [(id)r37 setActions:r54];
    r69 = [self setDisplayContent:r37];
    r70 = [applyContent cardAction];
    if (!r70) goto label_0x035ea0;
    goto label_0x035eac;

label_0x035ea0: ;
    r71 = [applyContent cardActionDismisses];

label_0x035eac: ;
    r72 = [self setHasCardAction:v2];
    r73 = [self titleLabel];
    r74 = [(id)r37 title];
    r75 = hook_or_fn_0x037308(r73, r74);
    r76 = [self subtitleLabel];
    r77 = hook_or_fn_0x037308(r76, 0);
    r78 = [self progressLabel];
    r79 = [applyContent progressText];
    r80 = hook_or_fn_0x037308(r78, r79);
    r81 = [applyContent icon];
    if (!r81) goto label_0x035f74;
    goto label_0x035f8c;
    r82 = [applyContent tone];
    r83 = [self dk_defaultIconForTone:r82];
    r84 = [(id)r37 setIcon:r83];
    if (!(0 & 1)) goto label_0x035fdc;
    r85 = [self glyph];
    r86 = [(id)r85 setImage:r83];
    goto label_0x036038;

label_0x035fdc: ;
    r87 = [self glyph];
    r88 = [v9[0xba8] transitionWithView:r87 duration:0x500002 options:&local_0x1e0 animations:0 completion:v6];

label_0x036038: ;
    r89 = [self dk_updateActions];
    r90 = [inWindow windowScene];
    r91 = [(id)r90 traitCollection];
    r92 = [(id)r91 userInterfaceStyle];
    if (r92) goto label_0x036090;
    r93 = [inWindow traitCollection];
    r94 = [(id)r93 userInterfaceStyle];

label_0x036090: ;
    r95 = [applyContent materialOverride];
    if ((r95 - 1) < 3) goto label_0x03615c;
    r96 = NSUserDefaults.standardUserDefaults;
    r97 = [(id)r96 objectForKey:@"DYInsPromptMaterialMode"];
    if (!r97) goto label_0x036104;
    r98 = [(id)r96 integerForKey:@"DYInsPromptMaterialMode"];
    goto label_0x036154;

label_0x036104: ;
    r99 = DKPrefBool(@"DYInsPromptInsSolid");
    if (!(r99 & 1)) goto label_0x03611c;
    goto label_0x036154;

label_0x03611c: ;
    r100 = DKPrefBool(@"DYInsMediaSaveGlass");
    if (!r100) goto label_0x036144;
    r101 = DKPrefBool(@"DYInsMediaSaveGlassClear");
    goto label_0x036154;

label_0x036144: ;
    r102 = hook_or_fn_0x02b0e4();

label_0x03615c: ;
    r103 = [self materialKind];
    if (((r102 != 0) ? 3 : 0) != r103) goto label_0x036180;
    r104 = [self style];
    goto label_0x036184;

label_0x036180: ;

label_0x036184: ;
    r105 = [self setMaterialKind:((r102 != 0) ? 3 : 0)];
    r106 = [self setStyle:((r94 hi 1) ? r94 : (0 + 1))];
    r107 = [self dk_configureMaterial];
    r108 = hook_or_fn_0x45a5f0(r107, ((r94 hi 1) ? r94 : (0 + 1)));
    if ((r108 & 1)) goto label_0x036210;
    if (v8 != 2) goto label_0x0361f4;
    r109 = [self material];
    r110 = hook_or_fn_0x45f55c(r109, ((r94 != 2) ? 0 : (((r102 != 0) ? 3 : 0) != 3)), (((r102 != 0) ? 3 : 0) == 3));
    goto label_0x03620c;

label_0x0361f4: ;
    r111 = [self material];
    r112 = hook_or_fn_0x45f328(r111);

label_0x036210: ;
    r113 = [self superview];
    if (r113 == inWindow) goto label_0x036238;
    r114 = [self removeFromSuperview];
    r115 = [inWindow addSubview:self];
    r116 = [inWindow bringSubviewToFront:self];
    r117 = [self setPresented:1];
    r118 = [self setUserInteractionEnabled:1];
    r119 = inWindow.bounds;
    r120 = [inWindow safeAreaInsets];
    r121 = DY_SDK_CALL(CGRectGetWidth, r120, 1);
    r122 = DY_SDK_CALL(CGRectGetHeight, r121, 1);
    r123 = [self dk_widthWithin:1];
    if ((0 & 1)) goto label_0x0362e8;
    r124 = [UIView performWithoutAnimation:&local_0x180];
    if (!1) goto label_0x036318;
    r125 = [UIView performWithoutAnimation:&local_0x158];
    goto label_0x036348;

label_0x036318: ;
    r126 = [self transitionSnapshot];
    if (!r126) goto label_0x036348;
    r127 = [self contentView];
    r128 = [(id)r127 setAlpha:0.0];

label_0x036348: ;
    r129 = [self transitionSnapshot];
    if (!(0 & 1)) goto label_0x036414;
    if (!1) goto label_0x036428;
    r130 = [UIView animateWithDuration:6 delay:&local_0x118 usingSpringWithDamping:&local_0xe0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x036464;
    r131 = [UIView performWithoutAnimation:&local_0x118];
    (&local_0xe0[0x10])(&local_0xe0, 1, &local_0x118, &local_0x118);
    return;
    goto label_0x036464;

label_0x036428: ;
    if (!(0 & 1)) goto label_0x036438;
    goto label_0x036450;
    r132 = [applyContent tone];
    r133 = [UIView animateWithDuration:((r132 == 0) ? 0x30006 : 6) delay:&local_0x118 options:&local_0xe0 animations:v5 completion:v6];

label_0x036464: ;
    if (((r25 == 0) ? 0 : 0) != 1) goto label_0x036534;
    r134 = [self shadowView];
    r135 = [(id)r134 isHidden];
    if ((r135 & 1)) goto label_0x036534;
    r136 = [CABasicAnimation animationWithKeyPath:@"shadowPath"];
    r137 = [(id)r136 setFromValue:r25];
    r138 = [(id)r136 setDuration:r25];
    r139 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r140 = [(id)r136 setTimingFunction:r139];
    r141 = [self shadowView];
    r142 = [(id)r141 layer];
    r143 = [(id)r142 addAnimation:r136 forKey:@"shadowPath"];

label_0x036534: ;
    if (!0) goto label_0x036880;
    if ((1 & 1)) goto label_0x036558;
    r144 = [self lastAnimatedTone];
    r145 = [applyContent tone];
    if (r144 == r145) goto label_0x036880;
    r146 = [applyContent tone];
    r147 = [self setLastAnimatedTone:r146];
    r148 = [applyContent tone];
    if (r148 != 2) goto label_0x03658c;
    r149 = [applyContent actions];
    r150 = [(id)r149 count];
    if (!r150) goto label_0x0365fc;
    r151 = [applyContent tone];
    if (r151 != 4) goto label_0x036880;
    r152 = [CAKeyframeAnimation animationWithKeyPath:@"transform.translation.x"];
    r153 = [(id)r152 setValues:@[0x800790, @(9007199261256542), 0x8007c0, @(-2.5), @(2.5), 0x800790]];
    r154 = [(id)r152 setDuration:@[0x800790, @(9007199261256542), 0x8007c0, @(-2.5), @(2.5), 0x800790]];
    r155 = [self layer];
    r156 = [(id)r155 addAnimation:r152 forKey:@"insFailShake"];
    goto label_0x036874;

label_0x0365fc: ;
    r157 = [self insCheckLayer];
    r158 = [(id)r157 removeAnimationForKey:@"insCheckStroke"];
    r159 = [CABasicAnimation animationWithKeyPath:@"strokeEnd"];
    r160 = [(id)r159 setFromValue:@(0.0)];
    r161 = [(id)r159 setToValue:@(1.0)];
    r162 = [(id)r159 setDuration:@(1.0)];
    r163 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseOut)];
    r164 = [(id)r159 setTimingFunction:r163];
    r165 = [self insCheckLayer];
    r166 = [(id)r165 setStrokeEnd:r163];
    r167 = [self insCheckLayer];
    r168 = [(id)r167 addAnimation:r159 forKey:@"insCheckStroke"];
    r169 = [self insPulseHalo];
    r170 = [(id)r169 removeAllAnimations];
    r171 = [CAAnimationGroup animation];
    r172 = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    r173 = [(id)r172 setFromValue:@(0.95)];
    r174 = [(id)r172 setToValue:@(1.52)];
    r175 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r176 = [(id)r175 setFromValue:@(0.75)];
    r177 = [(id)r175 setToValue:@(0.0)];
    r178 = [NSArray arrayWithObjects:&local_0x258 count:2];
    r179 = [(id)r171 setAnimations:r178];
    r180 = [(id)r171 setDuration:r178];
    r181 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseOut)];
    r182 = [(id)r171 setTimingFunction:r181];
    r183 = [self insPulseHalo];
    r184 = [(id)r183 addAnimation:r171 forKey:@"insPulse"];
    r185 = DY_SDK_CALL(CGAffineTransformMakeScale, r183, r171, @"insPulse");
    r186 = [self iconWell];
    r187 = [(id)r186 setTransform:&local_0x80];
    r188 = [UIView animateWithDuration:2 delay:&local_0x58 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x036880: ;
    r189 = [self dk_updateIndeterminateAnimation];
    if ((*stack_chk_guard) != v8) goto label_0x0368d8;
    return;

label_0x0368d8: ;

label_0x035a20: ;
label_0x035a64: ;
label_0x035af8: ;
label_0x035afc: ;
label_0x035b8c: ;
label_0x035cf4: ;
label_0x035e64: ;
label_0x035f74: ;
label_0x035f8c: ;
label_0x036154: ;
label_0x03620c: ;
label_0x036238: ;
label_0x0362e8: ;
label_0x036414: ;
label_0x036438: ;
label_0x036450: ;
label_0x036558: ;
label_0x03658c: ;
label_0x036874: ;
    return;
}

// [0x0368dc..0x036a1c]
- (void)dismissWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x38;
    r1 = [NSThread isMainThread];
    if ((r1 & 1)) goto label_0x036928;
    r2 = [NSAssertionHandler currentHandler];
    r3 = [(id)r2 handleFailureInMethod:_cmd object:self file:@"DKPromptView.m" lineNumber:929 description:@"Prompt UI requires the main thread"];
    r4 = [self generation];
    r5 = [self setGeneration:(r4 + 1)];
    r6 = [self setPresented:0];
    r7 = [self setUserInteractionEnabled:0];
    r8 = [self dk_endInteraction];
    r9 = [self fill];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 removeAnimationForKey:@"DKPromptIndeterminate"];
    r12 = [self transitionSnapshot];
    r13 = [(id)r12 removeFromSuperview];
    r14 = [self setTransitionSnapshot:0];
    r15 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r14, 0, self);
    r16 = [UIView animateWithDuration:0x10004 delay:&local_0x38 options:&local_0x0 animations:929 completion:@"Prompt UI requires the main thread"];
    return;

label_0x036928: ;
    return;
}

// [0x036a1c..0x036a7c]
- (void)nudge {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = [self presented];
    if (!r1) goto label_0x036a74;
    r2 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r1);
    if ((r2 & 1)) goto label_0x036a74;
    r3 = [UIView animateKeyframesWithDuration:6 delay:&local_0x8 options:0 animations:v5 completion:v6];

label_0x036a74: ;
    return;
}

// [0x036a7c..0x036a88]
- (id /* block */)onAction {
    return self->_onAction;
}

// [0x036a88..0x036a94]
- (void)setOnAction:(id /* block */)onAction {
    self->_onAction = onAction;
    return;
}

// [0x036a94..0x036aa0]
- (id /* block */)onInteraction {
    return self->_onInteraction;
}

// [0x036aa0..0x036aac]
- (void)setOnInteraction:(id /* block */)onInteraction {
    self->_onInteraction = onInteraction;
    return;
}

// [0x036aac..0x036ab8]
- (id)disabledActions {
    return self->_disabledActions;
}

// [0x036ab8..0x036ac4]
- (BOOL)cardActionDisabled {
    return self->_cardActionDisabled;
}

// [0x036ac4..0x036ad0]
- (id)sessionIdentifier {
    return self->_sessionIdentifier;
}

// [0x036ad0..0x036adc]
- (void)setSessionIdentifier:(id)sessionIdentifier {
    self->_sessionIdentifier = sessionIdentifier;
    return;
}

// [0x036adc..0x036ae8]
- (id)shadowView {
    return self->_shadowView;
}

// [0x036ae8..0x036b14]
- (void)setShadowView:(id)shadowView {
    self->_shadowView = shadowView;
    return;
}

// [0x036b14..0x036b20]
- (id)material {
    return self->_material;
}

// [0x036b20..0x036b4c]
- (void)setMaterial:(id)material {
    self->_material = material;
    return;
}

// [0x036b4c..0x036b58]
- (id)contentView {
    return self->_contentView;
}

// [0x036b58..0x036b84]
- (void)setContentView:(id)contentView {
    self->_contentView = contentView;
    return;
}

// [0x036b84..0x036b90]
- (id)iconWell {
    return self->_iconWell;
}

// [0x036b90..0x036bbc]
- (void)setIconWell:(id)iconWell {
    self->_iconWell = iconWell;
    return;
}

// [0x036bbc..0x036bc8]
- (id)glyph {
    return self->_glyph;
}

// [0x036bc8..0x036bf4]
- (void)setGlyph:(id)glyph {
    self->_glyph = glyph;
    return;
}

// [0x036bf4..0x036c00]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x036c00..0x036c2c]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x036c2c..0x036c38]
- (id)subtitleLabel {
    return self->_subtitleLabel;
}

// [0x036c38..0x036c64]
- (void)setSubtitleLabel:(id)subtitleLabel {
    self->_subtitleLabel = subtitleLabel;
    return;
}

// [0x036c64..0x036c70]
- (id)progressLabel {
    return self->_progressLabel;
}

// [0x036c70..0x036c9c]
- (void)setProgressLabel:(id)progressLabel {
    self->_progressLabel = progressLabel;
    return;
}

// [0x036c9c..0x036ca8]
- (id)track {
    return self->_track;
}

// [0x036ca8..0x036cd4]
- (void)setTrack:(id)track {
    self->_track = track;
    return;
}

// [0x036cd4..0x036ce0]
- (id)fill {
    return self->_fill;
}

// [0x036ce0..0x036d0c]
- (void)setFill:(id)fill {
    self->_fill = fill;
    return;
}

// [0x036d0c..0x036d18]
- (id)buttons {
    return self->_buttons;
}

// [0x036d18..0x036d44]
- (void)setButtons:(id)buttons {
    self->_buttons = buttons;
    return;
}

// [0x036d44..0x036d50]
- (id)armedActions {
    return self->_armedActions;
}

// [0x036d50..0x036d7c]
- (void)setArmedActions:(id)armedActions {
    self->_armedActions = armedActions;
    return;
}

// [0x036d7c..0x036d88]
- (id)displayContent {
    return self->_displayContent;
}

// [0x036d88..0x036db4]
- (void)setDisplayContent:(id)displayContent {
    self->_displayContent = displayContent;
    return;
}

// [0x036db4..0x036dc0]
- (id)cardTap {
    return self->_cardTap;
}

// [0x036dc0..0x036dec]
- (void)setCardTap:(id)cardTap {
    self->_cardTap = cardTap;
    return;
}

// [0x036dec..0x036df8]
- (id)touchObserver {
    return self->_touchObserver;
}

// [0x036df8..0x036e24]
- (void)setTouchObserver:(id)touchObserver {
    self->_touchObserver = touchObserver;
    return;
}

// [0x036e24..0x036e30]
- (id)transitionSnapshot {
    return self->_transitionSnapshot;
}

// [0x036e30..0x036e5c]
- (void)setTransitionSnapshot:(id)transitionSnapshot {
    self->_transitionSnapshot = transitionSnapshot;
    return;
}

// [0x036e5c..0x036e68]
- (NSInteger)materialKind {
    return self->_materialKind;
}

// [0x036e68..0x036e74]
- (void)setMaterialKind:(NSInteger)materialKind {
    self->_materialKind = materialKind;
    return;
}

// [0x036e74..0x036e80]
- (NSInteger)style {
    return self->_style;
}

// [0x036e80..0x036e8c]
- (void)setStyle:(NSInteger)style {
    self->_style = style;
    return;
}

// [0x036e8c..0x036e98]
- (BOOL)presented {
    return self->_presented;
}

// [0x036e98..0x036ea4]
- (void)setPresented:(BOOL)presented {
    self->_presented = presented;
    return;
}

// [0x036ea4..0x036eb0]
- (BOOL)hasCardAction {
    return self->_hasCardAction;
}

// [0x036eb0..0x036ebc]
- (void)setHasCardAction:(BOOL)hasCardAction {
    self->_hasCardAction = hasCardAction;
    return;
}

// [0x036ebc..0x036ec8]
- (BOOL)interacting {
    return self->_interacting;
}

// [0x036ec8..0x036ed4]
- (void)setInteracting:(BOOL)interacting {
    self->_interacting = interacting;
    return;
}

// [0x036ed4..0x036ee0]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x036ee0..0x036eec]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x036eec..0x036ef8]
- (id)appliedIdentifier {
    return self->_appliedIdentifier;
}

// [0x036ef8..0x036f04]
- (void)setAppliedIdentifier:(id)appliedIdentifier {
    self->_appliedIdentifier = appliedIdentifier;
    return;
}

// [0x036f04..0x036f10]
- (double)indeterminateTrackWidth {
    return self->_indeterminateTrackWidth;
}

// [0x036f10..0x036f1c]
- (void)setIndeterminateTrackWidth:(double)indeterminateTrackWidth {
    self->_indeterminateTrackWidth = indeterminateTrackWidth;
    return;
}

// [0x036f1c..0x036f28]
- (double)indeterminateFillWidth {
    return self->_indeterminateFillWidth;
}

// [0x036f28..0x036f34]
- (void)setIndeterminateFillWidth:(double)indeterminateFillWidth {
    self->_indeterminateFillWidth = indeterminateFillWidth;
    return;
}

// [0x036f34..0x036f40]
- (id)insRingTrack {
    return self->_insRingTrack;
}

// [0x036f40..0x036f6c]
- (void)setInsRingTrack:(id)insRingTrack {
    self->_insRingTrack = insRingTrack;
    return;
}

// [0x036f6c..0x036f78]
- (id)insRingProgress {
    return self->_insRingProgress;
}

// [0x036f78..0x036fa4]
- (void)setInsRingProgress:(id)insRingProgress {
    self->_insRingProgress = insRingProgress;
    return;
}

// [0x036fa4..0x036fb0]
- (id)insRingGradient {
    return self->_insRingGradient;
}

// [0x036fb0..0x036fdc]
- (void)setInsRingGradient:(id)insRingGradient {
    self->_insRingGradient = insRingGradient;
    return;
}

// [0x036fdc..0x036fe8]
- (id)insPulseHalo {
    return self->_insPulseHalo;
}

// [0x036fe8..0x037014]
- (void)setInsPulseHalo:(id)insPulseHalo {
    self->_insPulseHalo = insPulseHalo;
    return;
}

// [0x037014..0x037020]
- (id)insCheckLayer {
    return self->_insCheckLayer;
}

// [0x037020..0x03704c]
- (void)setInsCheckLayer:(id)insCheckLayer {
    self->_insCheckLayer = insCheckLayer;
    return;
}

// [0x03704c..0x037058]
- (id)insFillGradient {
    return self->_insFillGradient;
}

// [0x037058..0x037084]
- (void)setInsFillGradient:(id)insFillGradient {
    self->_insFillGradient = insFillGradient;
    return;
}

// [0x037084..0x037090]
- (NSInteger)lastAnimatedTone {
    return self->_lastAnimatedTone;
}

// [0x037090..0x03709c]
- (void)setLastAnimatedTone:(NSInteger)lastAnimatedTone {
    self->_lastAnimatedTone = lastAnimatedTone;
    return;
}

// [0x03709c..0x037130]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
