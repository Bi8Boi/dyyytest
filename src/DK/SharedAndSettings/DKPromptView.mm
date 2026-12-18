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
    r1 = DYMsg(objc_getClass("UIView"), @selector(addKeyframeWithRelativeStartTime:relativeDuration:animations:), &local_0x28, arg3, v4);
    r2 = DYMsg(objc_getClass("UIView"), @selector(addKeyframeWithRelativeStartTime:relativeDuration:animations:), &local_0x0, arg3, v4);
    return r2;
}

// [0x0371d0..0x037200]
DYVal hook_or_fn_0x0371d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x037200..0x03721c]
DYVal hook_or_fn_0x037200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x03721c..0x0372a0]
DYVal hook_or_fn_0x03721c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(material));
    r2 = DYMsg(r1, @selector(setEffect:), 0);
    r3 = DYMsg(arg0[0x20], @selector(contentView));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYMsg(arg0[0x20], @selector(shadowView));
    r6 = DYMsg(r5, @selector(setAlpha:), 0.0);
    if (!arg0[0x20]) goto label_0x037290;
    r7 = DYMsg(arg0[0x20], @selector(dk_hiddenTransform));
    goto label_0x037294;
    r8 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r8;

label_0x037290: ;
label_0x037294: ;
    return (DYVal)DYVal();
}

// [0x0372a0..0x0372e4]
DYVal hook_or_fn_0x0372a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(generation));
    if (r1 != arg0[0x30]) goto label_0x0372dc;
    r2 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x0373d4;
    r2 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r3 = DYMsg(r2, @selector(setAlignment:), 1);
    r4 = DYMsg(r2, @selector(setMinimumLineHeight:), 1);
    r5 = DYMsg(r2, @selector(setMaximumLineHeight:), 1);
    r6 = DYMsg(r2, @selector(setLineBreakMode:), 4);
    r7 = DYMsg(arg0, @selector(font));
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r9 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), arg1, r8);
    r10 = DYMsg(arg0, @selector(setAttributedText:), r9);
    goto label_0x0373e4;
    r11 = DYMsg(r2, @selector(setAttributedText:), 0);
    r12 = DYMsg(r2, @selector(setText:), 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x0373fc;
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
    r1 = DYMsg(arg0, @selector(glyph));
    r2 = DYMsg(r1, @selector(setImage:), v19);
    return r1;
}

// [0x03742c..0x037524]
DYVal hook_or_fn_0x03742c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    r1 = DYMsg(arg0[0x20], @selector(dk_layoutContentWithWidth:maximumHeight:), arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(displayContent));
    r3 = DYMsg(r2, @selector(actions));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x03749c;
    r5 = DYMsg(arg0[0x28], @selector(bounds));
    r6 = DYCallSDK(CGRectGetMinY, r5, v30, arg2, arg3);
    r7 = DYMsg(arg0[0x28], @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, arg2, arg3);
    goto label_0x0374a8;
    r9 = DYCallSDK(CGRectGetMinY, r8, v30, arg2, arg3);
    r10 = DYCallSDK(CGRectGetMinY, r2, v30, arg2, arg3);
    r11 = DYCallSDK(CGRectGetMaxY, r10, v30, arg2, arg3);
    r12 = DYMsg(arg0[0x20], @selector(setBounds:), arg2);
    r13 = DYCallSDK(CGRectGetMidX, r12, v30, arg2, arg3);
    r14 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r15 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    r16 = DYMsg(arg0[0x20], @selector(layoutIfNeeded));
    return DYMsg(arg0[0x20], @selector(dk_applyColors));

label_0x03749c: ;
label_0x0374a8: ;
    return (DYVal)DYVal();
}

// [0x037524..0x0375a8]
DYVal hook_or_fn_0x037524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(material));
    r2 = DYMsg(r1, @selector(setEffect:), 0);
    r3 = DYMsg(arg0[0x20], @selector(contentView));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYMsg(arg0[0x20], @selector(shadowView));
    r6 = DYMsg(r5, @selector(setAlpha:), 0.0);
    if (!arg0[0x20]) goto label_0x037598;
    r7 = DYMsg(arg0[0x20], @selector(dk_hiddenTransform));
    goto label_0x03759c;
    r8 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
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
    r1 = DYMsg(arg0[0x20], @selector(dk_targetEffect));
    r2 = DYMsg(arg0[0x20], @selector(material));
    r3 = DYMsg(r2, @selector(setEffect:), r1);

label_0x03761c: ;
    r4 = DYMsg(arg0[0x20], @selector(contentView));
    r5 = DYMsg(r4, @selector(setAlpha:), 1);
    r6 = DYMsg(arg0[0x20], @selector(shadowView));
    r7 = DYMsg(r6, @selector(setAlpha:), 1);
    r8 = DYMsg(arg0[0x28], @selector(setAlpha:), 0.0);
    if (arg0[0x38] != 1) goto label_0x037660;
    r9 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);

label_0x037660: ;
    return v0;
}

// [0x037668..0x0376a4]
DYVal hook_or_fn_0x037668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    r2 = DYMsg(arg0[0x28], @selector(generation));
    if (r2 != arg0[0x30]) goto label_0x03769c;
    return DYMsg(arg0[0x28], @selector(setTransitionSnapshot:), 0);

label_0x03769c: ;
    return v0;
}

// [0x0376a4..0x0376d8]
DYVal hook_or_fn_0x0376a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(iconWell));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x0322fc;
    r2 = DYMsg(objc_getClass("NSSet"), @selector(set));
    ((DKPromptView *)(id)DYVal(r1))->_disabledActions = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    ((DKPromptView *)(id)DYVal(r1))->_armedActions = r3;
    r4 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DKPromptView *)(id)DYVal(r1))->_shadowView = r4;
    r5 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_shadowView, @selector(setUserInteractionEnabled:), 0);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_shadowView, @selector(layer));
    r9 = DYMsg(r8, @selector(setShadowColor:), r7);
    r10 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_shadowView, @selector(layer));
    r11 = DYMsg(r10, @selector(setShadowOffset:), r7);
    r12 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_shadowView, @selector(layer));
    r13 = DYMsg(r12, @selector(setShadowRadius:), r7);
    r14 = DYMsg(r1, @selector(addSubview:), ((DKPromptView *)(id)DYVal(r1))->_shadowView);
    r15 = DYMsg(DYMsg(objc_getClass("DKGlassFlexView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DKPromptView *)(id)DYVal(r1))->_material = r15;
    r16 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_material, @selector(setUserInteractionEnabled:), 0);
    r17 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_material, @selector(setFlexSourceView:), r1);
    r18 = DYMsg(r1, @selector(addSubview:), ((DKPromptView *)(id)DYVal(r1))->_material);
    r19 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DKPromptView *)(id)DYVal(r1))->_contentView = r19;
    r20 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerRadius:), 26);
    r22 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r24 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderWidth:), 0.5);
    r26 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(setClipsToBounds:), 1);
    r27 = DYMsg(r1, @selector(addSubview:), ((DKPromptView *)(id)DYVal(r1))->_contentView);
    r28 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DKPromptView *)(id)DYVal(r1))->_iconWell = r28;
    r29 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_iconWell, @selector(layer));
    r30 = DYMsg(r29, @selector(setCornerRadius:), 17);
    r31 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_iconWell, @selector(setUserInteractionEnabled:), 0);
    r32 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(addSubview:), ((DKPromptView *)(id)DYVal(r1))->_iconWell);
    r33 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DKPromptView *)(id)DYVal(r1))->_glyph = r33;
    r34 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_iconWell, @selector(addSubview:), ((DKPromptView *)(id)DYVal(r1))->_glyph);
    r35 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DKPromptView *)(id)DYVal(r1))->_insPulseHalo = r35;
    r36 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insPulseHalo, @selector(setFillColor:), r37);
    r39 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insPulseHalo, @selector(setLineWidth:), r37);
    r40 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insPulseHalo, @selector(setOpacity:), r37);
    r41 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_iconWell, @selector(layer));
    r42 = DYMsg(r41, @selector(addSublayer:), ((DKPromptView *)(id)DYVal(r1))->_insPulseHalo);
    r43 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DKPromptView *)(id)DYVal(r1))->_insRingTrack = r43;
    r44 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingTrack, @selector(setFillColor:), r45);
    r47 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingTrack, @selector(setLineWidth:), r45);
    r48 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingTrack, @selector(setLineCap:), DYVal(kCALineCapRound));
    r49 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_iconWell, @selector(layer));
    r50 = DYMsg(r49, @selector(addSublayer:), ((DKPromptView *)(id)DYVal(r1))->_insRingTrack);
    r51 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DKPromptView *)(id)DYVal(r1))->_insRingGradient = r51;
    r52 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingGradient, @selector(setStartPoint:), ((DKPromptView *)(id)DYVal(r1))->_insRingTrack);
    r53 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingGradient, @selector(setEndPoint:), ((DKPromptView *)(id)DYVal(r1))->_insRingTrack);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DKPromptView *)(id)DYVal(r1))->_insRingTrack, v3, v4, v5);
    r55 = DYMsg(r54, @selector(CGColor));
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DKPromptView *)(id)DYVal(r1))->_insRingTrack, v3, v4, v5);
    r57 = DYMsg(r56, @selector(CGColor));
    r58 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DKPromptView *)(id)DYVal(r1))->_insRingTrack, v3, v4, v5);
    r59 = DYMsg(r58, @selector(CGColor));
    r60 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DKPromptView *)(id)DYVal(r1))->_insRingTrack, v3, v4, v5);
    r61 = DYMsg(r60, @selector(CGColor));
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DKPromptView *)(id)DYVal(r1))->_insRingTrack, v3, v4, v5);
    r63 = DYMsg(r62, @selector(CGColor));
    r64 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 5);
    r65 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingGradient, @selector(setColors:), r64);
    r66 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DKPromptView *)(id)DYVal(r1))->_insRingProgress = r66;
    r67 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r68 = DYMsg(r67, @selector(CGColor));
    r69 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingProgress, @selector(setFillColor:), r68);
    r70 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r71 = DYMsg(r70, @selector(CGColor));
    r72 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingProgress, @selector(setStrokeColor:), r71);
    r73 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingProgress, @selector(setLineWidth:), r71);
    r74 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingProgress, @selector(setLineCap:), DYVal(kCALineCapRound));
    r75 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingProgress, @selector(setStrokeEnd:), DYVal(kCALineCapRound));
    r76 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingGradient, @selector(setMask:), ((DKPromptView *)(id)DYVal(r1))->_insRingProgress);
    r77 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_iconWell, @selector(layer));
    r78 = DYMsg(r77, @selector(addSublayer:), ((DKPromptView *)(id)DYVal(r1))->_insRingGradient);
    r79 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DKPromptView *)(id)DYVal(r1))->_insCheckLayer = r79;
    r80 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r81 = DYMsg(r80, @selector(CGColor));
    r82 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, @selector(setFillColor:), r81);
    r83 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, @selector(setLineWidth:), r81);
    r84 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, @selector(setLineCap:), DYVal(kCALineCapRound));
    r85 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, @selector(setLineJoin:), DYVal(kCALineJoinRound));
    r86 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, @selector(setStrokeEnd:), DYVal(kCALineJoinRound));
    r87 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, @selector(setHidden:), 1);
    r88 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_iconWell, @selector(layer));
    r89 = DYMsg(r88, @selector(addSublayer:), ((DKPromptView *)(id)DYVal(r1))->_insCheckLayer);
    r90 = hook_or_fn_0x037c40(3, @selector(initWithFrame:), ((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, 5);
    ((DKPromptView *)(id)DYVal(r1))->_titleLabel = r90;
    r91 = hook_or_fn_0x037c40(4, @selector(initWithFrame:), ((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, 5);
    ((DKPromptView *)(id)DYVal(r1))->_subtitleLabel = r91;
    r92 = hook_or_fn_0x037c40(1, @selector(initWithFrame:), ((DKPromptView *)(id)DYVal(r1))->_insCheckLayer, 5);
    ((DKPromptView *)(id)DYVal(r1))->_progressLabel = r92;
    r93 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 3);
    r94 = DYMsg(r93, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x78, 16);
    if (!r94) goto label_0x03203c;

label_0x032000: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x032010;
    r95 = DYCallSDK(objc_enumerationMutation, r93);

label_0x032010: ;
    r96 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(addSubview:), v8[0]);
    if ((0 + 1) < r94) goto label_0x032004;
    r97 = DYMsg(r93, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x78, 16);
    if (r97) goto label_0x032000;
    r98 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DKPromptView *)(id)DYVal(r1))->_track = r98;
    r99 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_track, @selector(layer));
    r100 = DYMsg(r99, @selector(setCornerRadius:), 2);
    r101 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_track, @selector(setClipsToBounds:), 1);
    r102 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_track, @selector(setUserInteractionEnabled:), 0);
    r103 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DKPromptView *)(id)DYVal(r1))->_fill = r103;
    r104 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r105 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_fill, @selector(setBackgroundColor:), r104);
    r106 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DKPromptView *)(id)DYVal(r1))->_insFillGradient = r106;
    r107 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insFillGradient, @selector(setStartPoint:), r104);
    r108 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insFillGradient, @selector(setEndPoint:), r104);
    r109 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insRingGradient, @selector(colors));
    r110 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_insFillGradient, @selector(setColors:), r109);
    r111 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_fill, @selector(layer));
    r112 = DYMsg(r111, @selector(addSublayer:), ((DKPromptView *)(id)DYVal(r1))->_insFillGradient);
    r113 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_track, @selector(addSubview:), ((DKPromptView *)(id)DYVal(r1))->_fill);
    r114 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(addSubview:), ((DKPromptView *)(id)DYVal(r1))->_track);
    r115 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x032140: ;
    if (0 == 2) goto label_0x032268;
    r116 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r117 = DYMsg(r116, @selector(setTag:), 0);
    r118 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, v3);
    r119 = DYMsg(r116, @selector(titleLabel));
    r120 = DYMsg(r119, @selector(setFont:), r118);
    r121 = DYMsg(r116, @selector(setContentEdgeInsets:), r118);
    r122 = DYMsg(r116, @selector(layer));
    r123 = DYMsg(r122, @selector(setCornerRadius:), 12);
    r124 = DYMsg(r116, @selector(setClipsToBounds:), 1);
    r125 = DYMsg(r116, @selector(titleLabel));
    r126 = DYMsg(r125, @selector(setNumberOfLines:), 2);
    r127 = DYMsg(r116, @selector(titleLabel));
    r128 = DYMsg(r127, @selector(setTextAlignment:), 1);
    r129 = DYMsg(r116, @selector(titleLabel));
    r130 = DYMsg(r129, @selector(setLineBreakMode:), 4);
    r131 = DYMsg(r116, @selector(addTarget:action:forControlEvents:), r1, @selector(dk_buttonPressed:), 1);
    r132 = DYMsg(r116, @selector(addTarget:action:forControlEvents:), r1, @selector(dk_buttonCancelled:), 384);
    r133 = DYMsg(r116, @selector(addTarget:action:forControlEvents:), r1, @selector(dk_buttonTapped:), 64);
    r134 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(addSubview:), r116);
    r135 = DYMsg(r115, @selector(addObject:), r116);
    goto label_0x032140;

label_0x032268: ;
    ((DKPromptView *)(id)DYVal(r1))->_buttons = r115;
    r136 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(dk_cardTapped:));
    ((DKPromptView *)(id)DYVal(r1))->_cardTap = r136;
    r137 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_cardTap, @selector(setDelegate:), r1);
    r138 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_contentView, @selector(addGestureRecognizer:), ((DKPromptView *)(id)DYVal(r1))->_cardTap);
    r139 = DYMsg(DYMsg(objc_getClass("DKPromptTouchRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(dk_touchChanged:));
    ((DKPromptView *)(id)DYVal(r1))->_touchObserver = r139;
    r140 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_touchObserver, @selector(setDelegate:), r1);
    r141 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_touchObserver, @selector(setCancelsTouchesInView:), 0);
    r142 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_touchObserver, @selector(setDelaysTouchesBegan:), 0);
    r143 = DYMsg(((DKPromptView *)(id)DYVal(r1))->_touchObserver, @selector(setDelaysTouchesEnded:), 0);
    r144 = DYMsg(r1, @selector(addGestureRecognizer:), ((DKPromptView *)(id)DYVal(r1))->_touchObserver);
    if (stack_chk_guard != ((DKPromptView *)(id)DYVal(r1))->_touchObserver) goto label_0x032320;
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
    r1 = DYMsg(disabledActions, @selector(copy));
    if (r1) goto label_0x03235c;
    r2 = DYMsg(objc_getClass("NSSet"), @selector(set));

label_0x03235c: ;
    self->_disabledActions = r2;
    if (r1) goto label_0x03237c;
    DYMsg(self, @selector(dk_updateActions));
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
    r1 = DYMsg(self, @selector(displayContent));
    r2 = DYMsg(r1, @selector(actions));
    r3 = DYMsg(self, @selector(buttons));
    r4 = DYMsg(r3, @selector(enumerateObjectsUsingBlock:), &local_0x48);
    r5 = DYMsg(self, @selector(hasCardAction));
    if (!r5) goto label_0x032444;
    r6 = DYMsg(self, @selector(cardActionDisabled));
    goto label_0x032448;

label_0x032444: ;

label_0x032448: ;
    r7 = DYMsg(self, @selector(cardTap));
    r8 = DYMsg(r7, @selector(setEnabled:), 0);
    r9 = DYMsg(r2, @selector(count));
    r10 = DYMsg(self, @selector(setIsAccessibilityElement:), (r9 == 0));
    r11 = DYMsg(self, @selector(cardTap));
    r12 = DYMsg(r11, @selector(isEnabled));
    r13 = DYMsg(self, @selector(setAccessibilityTraits:), (*((r12 != 0) ? DYVal(UIAccessibilityTraitButton ) : DYVal(UIAccessibilityTraitStaticText))));
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r15 = DYMsg(self, @selector(titleLabel));
    r16 = DYMsg(self, @selector(subtitleLabel));
    r17 = DYMsg(self, @selector(progressLabel));
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 3);
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x90, 16);
    if (!r19) goto label_0x032598;

label_0x032538: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x032548;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = DYMsg((*DYVal(v8))[0], @selector(text));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x032580;
    r23 = DYMsg((*DYVal(v8))[0], @selector(text));
    r24 = DYMsg(r14, @selector(addObject:), r23);
    if ((0 + 1) < r19) goto label_0x03253c;
    r25 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x90, 16);
    if (r25) goto label_0x032538;
    r26 = DYMsg(r14, @selector(componentsJoinedByString:), @"，");
    r27 = DYMsg(self, @selector(setAccessibilityLabel:), r26);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0325dc;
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
    r1 = DYMsg(dk_buttonPressed, @selector(tag));
    r2 = DYMsg(self, @selector(displayContent));
    r3 = DYMsg(r2, @selector(actions));
    r4 = DYMsg(r3, @selector(count));
    if (r1 >= r4) goto label_0x032710;
    r5 = DYMsg(self, @selector(displayContent));
    r6 = DYMsg(r5, @selector(actions));
    r7 = DYMsg(dk_buttonPressed, @selector(tag));
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r7);
    r9 = DYMsg(r8, @selector(identifier));
    r10 = DYMsg(self, @selector(sessionIdentifier));
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r12 = DYMsg(self, @selector(armedActions));
    r13 = DYMsg(dk_buttonPressed, @selector(tag));
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r13);
    r15 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r11, r14);
    if (stack_chk_guard != stack_chk_guard) goto label_0x032724;
    return;

label_0x032724: ;

label_0x032710: ;
    return;
}

// [0x032728..0x032788]
- (void)dk_buttonCancelled:(id)dk_buttonCancelled {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(armedActions));
    r2 = DYMsg(dk_buttonCancelled, @selector(tag));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r2);
    r4 = DYMsg(r1, @selector(removeObjectForKey:), r3);
    return;
}

// [0x032788..0x032990]
- (void)dk_buttonTapped:(id)dk_buttonTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = DYMsg(self, @selector(armedActions));
    r2 = DYMsg(dk_buttonTapped, @selector(tag));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r2);
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), r3);
    r5 = DYMsg(self, @selector(armedActions));
    r6 = DYMsg(dk_buttonTapped, @selector(tag));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r6);
    r8 = DYMsg(r5, @selector(removeObjectForKey:), r7);
    r9 = DYMsg(self, @selector(presented));
    if (!r9) goto label_0x032980;
    r10 = DYMsg(dk_buttonTapped, @selector(isEnabled));
    if (!r10) goto label_0x032980;
    r11 = DYMsg(dk_buttonTapped, @selector(tag));
    r12 = DYMsg(self, @selector(displayContent));
    r13 = DYMsg(r12, @selector(actions));
    r14 = DYMsg(r13, @selector(count));
    if (r11 >= r14) goto label_0x032980;
    r15 = DYMsg(self, @selector(displayContent));
    r16 = DYMsg(r15, @selector(actions));
    r17 = DYMsg(dk_buttonTapped, @selector(tag));
    r18 = DYMsg(r16, @selector(objectAtIndexedSubscript:), r17);
    r19 = DYMsg(r18, @selector(identifier));
    if (!r4) goto label_0x032928;
    r20 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r21 = DYMsg(r20, @selector(isEqual:), r19);
    if (!r21) goto label_0x032978;
    r22 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 1);
    r23 = DYMsg(self, @selector(sessionIdentifier));
    r24 = DYMsg(r22, @selector(isEqual:), ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));
    if (!r24) goto label_0x03297c;

label_0x032928: ;
    r25 = DYMsg(self, @selector(disabledActions));
    r26 = DYMsg(r25, @selector(containsObject:), r19);
    if ((r26 & 1)) goto label_0x03297c;
    r27 = DYMsg(self, @selector(onAction));
    if (!r27) goto label_0x03297c;
    r28 = DYMsg(self, @selector(onAction));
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
    r1 = DYMsg(dk_cardTapped, @selector(state));
    if (r1 != 3) goto label_0x032a10;
    r2 = DYMsg(self, @selector(presented));
    if (!r2) goto label_0x032a10;
    r3 = DYMsg(self, @selector(cardTap));
    r4 = DYMsg(r3, @selector(isEnabled));
    if (!r4) goto label_0x032a04;
    r5 = DYMsg(self, @selector(onAction));
    if (!r5) goto label_0x032a10;
    r6 = DYMsg(self, @selector(onAction));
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
    r1 = DYMsg(self, @selector(presented));
    if (!r1) goto label_0x032a8c;
    r2 = DYMsg(self, @selector(cardTap));
    r3 = DYMsg(r2, @selector(isEnabled));
    if (!r3) goto label_0x032a84;
    r4 = DYMsg(self, @selector(onAction));
    if (!r4) goto label_0x032a8c;
    r5 = DYMsg(self, @selector(onAction));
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
    r1 = DYMsg(self, @selector(cardTap));
    if (gestureRecognizer == r1) goto label_0x032adc;
    goto label_0x032b34;

label_0x032adc: ;
    r2 = DYMsg(shouldReceiveTouch, @selector(view));

label_0x032af4: ;
    if (r2 == 0) goto label_0x032b30;
    r3 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x032b30;
    r5 = DYMsg(r2, @selector(superview));
    goto label_0x032af4;
    return r5;

label_0x032b30: ;
label_0x032b34: ;
    return (BOOL)DYVal();
}

// [0x032b48..0x032bb0]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(touchObserver));
    if (gestureRecognizer == r1) goto label_0x032b98;
    r2 = DYMsg(self, @selector(touchObserver));
    goto label_0x032b9c;

label_0x032b98: ;
    return 1;

label_0x032b9c: ;
    return (BOOL)DYVal();
}

// [0x032bb0..0x032c20]
- (void)dk_setInteracting:(BOOL)dk_setInteracting {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(interacting));
    if (dk_setInteracting == r1) goto label_0x032c18;
    r2 = DYMsg(self, @selector(setInteracting:), dk_setInteracting);
    r3 = DYMsg(self, @selector(onInteraction));
    if (!r3) goto label_0x032c18;
    r4 = DYMsg(self, @selector(onInteraction));
    r5 = (r4[0x10])(r4, dk_setInteracting, dk_setInteracting);
    return;

label_0x032c18: ;
    return;
}

// [0x032c20..0x032c70]
- (void)dk_touchChanged:(id)dk_touchChanged {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    r1 = DYMsg(dk_touchChanged, @selector(state));
    if (r1 == 1) goto label_0x032c48;
    r2 = DYMsg(dk_touchChanged, @selector(state));
    if (r2 != 2) goto label_0x032c58;

label_0x032c48: ;
    r3 = DYMsg(self, @selector(presented));
    goto label_0x032c5c;

label_0x032c58: ;

label_0x032c5c: ;
    r4 = DYMsg(self, @selector(dk_setInteracting:), v2);
    return;
}

// [0x032c70..0x032cf8]
- (void)dk_endInteraction {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(touchObserver));
    r2 = DYMsg(r1, @selector(trackedTouches));
    r3 = DYMsg(r2, @selector(removeAllObjects));
    r4 = DYMsg(self, @selector(touchObserver));
    r5 = DYMsg(r4, @selector(setEnabled:), 0);
    r6 = DYMsg(self, @selector(touchObserver));
    r7 = DYMsg(r6, @selector(setEnabled:), 1);
    DYMsg(self, @selector(dk_setInteracting:), 0);
    return;
}

// [0x032cf8..0x032d3c]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (r2) goto label_0x032d34;
    r3 = DYMsg(self, @selector(dk_endInteraction));

label_0x032d34: ;
    return;
}

// [0x032d3c..0x032d80]
- (void)didMoveToSuperview {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptView")), @selector(didMoveToSuperview));
    r2 = DYMsg(self, @selector(superview));
    if (r2) goto label_0x032d78;
    r3 = DYMsg(self, @selector(dk_endInteraction));

label_0x032d78: ;
    return;
}

// [0x032d80..0x032f08]
- (void)dk_configureMaterial {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v30;
    r1 = DYMsg(self, @selector(materialKind));
    r2 = DYMsg(self, @selector(materialKind));
    if (!r2) goto label_0x032dbc;
    if (r1 == 1) goto label_0x032dbc;
    r3 = hook_or_fn_0x45a5f0(r2, v30);

label_0x032dbc: ;
    r4 = DYMsg(self, @selector(material));
    r5 = DYMsg(r4, @selector(setHidden:), (r1 == 1));
    r6 = DYMsg(self, @selector(materialKind));
    if (r6 != 3) goto label_0x032df0;
    goto label_0x032df8;
    r7 = DYMsg(self, @selector(style));

label_0x032df8: ;
    r8 = DYMsg(self, @selector(material));
    r9 = DYMsg(r8, @selector(setOverrideUserInterfaceStyle:), r7);
    r10 = DYMsg(self, @selector(material));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), 0.0);
    r13 = DYMsg(self, @selector(material));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r16 = DYMsg(self, @selector(material));
    r17 = DYMsg(r16, @selector(setClipsToBounds:), 1);
    r18 = hook_or_fn_0x038560(r16, 26, 0, 0);
    if (!r18) goto label_0x032f00;
    r19 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), 0);
    r20 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformRadius:), r19);
    r21 = DYMsg(self, @selector(material));
    r22 = DYMsg(r21, @selector(setCornerConfiguration:), r20);
    return;

label_0x032f00: ;
    return;

label_0x032df0: ;
    return;
}

// [0x032f08..0x032ffc]
- (id)dk_targetEffect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(materialKind));
    if (r1 != 1) goto label_0x032f30;
    goto label_0x032fd0;
    r2 = DYMsg(0, @selector(materialKind));
    if (!r2) goto label_0x032fa0;
    r3 = hook_or_fn_0x02b0e4(r2);
    if (!r3) goto label_0x032fa0;
    r4 = hook_or_fn_0x038560(r3, 26, 0, 0);
    if (!r4) goto label_0x032fa0;
    r5 = DYMsg(0, @selector(materialKind));
    r6 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), (r5 == 3));
    if (r5 != 3) goto label_0x032fdc;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), (r5 == 3), 0);
    goto label_0x032fe0;

label_0x032fa0: ;
    r8 = DYMsg(r6, @selector(style));
    r9 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r8 == 2) ? DYVal(16 ) : DYVal(11)));

label_0x032fd0: ;
    return r9;

label_0x032fdc: ;
    r10 = DYMsg(r9, @selector(setTintColor:), 0);
    if (objc_getClass("UIBlurEffect") != 3) goto label_0x032ff0;
    r11 = DYMsg(r9, @selector(setInteractive:), 1);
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
    if (dk_defaultIconForTone > 5) goto label_0x033024;
    goto label_0x03302c;

label_0x033024: ;

label_0x03302c: ;
    r1 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, v3);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"sparkles", r1);
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 2);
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
    r1 = DYMsg(self, @selector(materialKind));
    r2 = DYMsg(self, @selector(materialKind));
    if (r2 != 3) goto label_0x033110;
    if (r1 == 1) goto label_0x033168;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(self, @selector(contentView));
    r5 = DYMsg(r4, @selector(setBackgroundColor:), r3);
    goto label_0x0331ec;
    r6 = DYMsg(self, @selector(style));
    if (r1 == 1) goto label_0x03316c;
    r7 = DYMsg(self, @selector(style));
    if (r7 != 2) goto label_0x033de4;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r3, v3, v4, v5);
    goto label_0x033df0;

label_0x033168: ;
    r9 = DYMsg(self, @selector(style));
    if (r9 != 2) goto label_0x0331a8;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x0331b4;

label_0x0331a8: ;
    r11 = DYMsg(v0, @selector(whiteColor));
    r12 = DYMsg(self, @selector(contentView));
    r13 = DYMsg(r12, @selector(setBackgroundColor:), r11);
    if (r9 != 2) goto label_0x0331f8;
    if (0) goto label_0x033200;

label_0x0331e0: ;

label_0x0331ec: ;
    goto label_0x03321c;

label_0x0331f8: ;
    if (!(0 & 1)) goto label_0x0331e0;

label_0x033200: ;

label_0x03321c: ;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r17 = DYMsg(r16, @selector(CGColor));
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 5);
    r25 = DYMsg(self, @selector(displayContent));
    r26 = DYMsg(r25, @selector(tone));
    if ((r26 - 2) > 3) goto label_0x0336c0;
    ((0x333cc + (DYVal(0x5c2180)[(r26 - 2)] << 2)))(r25, (v29 - 0xc8), 5);
    return;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xc8), 5, v4, v5);
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xc8), 5, v4, v5);
    r30 = DYMsg(r29, @selector(CGColor));
    r31 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xc8), 5, v4, v5);
    r32 = DYMsg(r31, @selector(CGColor));
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xc8), 5, v4, v5);
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe8), 4);
    goto label_0x0336c8;
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xe8), 4, v4, v5);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xe8), 4, v4, v5);
    r39 = DYMsg(r38, @selector(CGColor));
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (v29 - 0xe8), 4, v4, v5);
    r41 = DYMsg(r40, @selector(CGColor));
    r42 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x158, 3);
    goto label_0x0336d4;
    goto label_0x0336cc;
    r43 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x158, 3, v4, v5);
    r44 = DYMsg(r43, @selector(CGColor));
    r45 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x158, 3, v4, v5);
    r46 = DYMsg(r45, @selector(CGColor));
    r47 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x158, 3, v4, v5);
    r48 = DYMsg(r47, @selector(CGColor));
    r49 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 3);
    goto label_0x0336cc;

label_0x0336c0: ;

label_0x0336c8: ;

label_0x0336cc: ;

label_0x0336d4: ;
    r50 = DYMsg(self, @selector(insRingGradient));
    r51 = DYMsg(r50, @selector(setColors:), r49);
    r52 = DYMsg(self, @selector(insFillGradient));
    r53 = DYMsg(r52, @selector(setColors:), r49);
    if (r2 != 3) goto label_0x033748;
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r49, v3);
    goto label_0x0337d0;

label_0x033748: ;
    if (!0) goto label_0x033784;
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x0337d0;
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x0337d0: ;
    r57 = DYMsg(r56, @selector(CGColor));
    r58 = DYMsg(self, @selector(contentView));
    r59 = DYMsg(r58, @selector(layer));
    r60 = DYMsg(r59, @selector(setBorderColor:), r57);
    if (!1) goto label_0x033814;

label_0x033814: ;
    if (!0) goto label_0x033820;

label_0x033820: ;
    if (r2 != 3) goto label_0x033830;

label_0x033830: ;
    r61 = hook_or_fn_0x0379dc(0xe1306c);
    r62 = DYMsg(self, @selector(iconWell));
    r63 = DYMsg(r62, @selector(setBackgroundColor:), r61);
    r64 = hook_or_fn_0x0379dc(((1 != 0) ? DYVal(0xffb86c ) : DYVal(0xe16a0b)), r61);
    r65 = DYMsg(self, @selector(glyph));
    r66 = DYMsg(r65, @selector(setTintColor:), r64);
    if (!1) goto label_0x0338b8;
    r67 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r64, v3);
    goto label_0x0338e4;

label_0x0338b8: ;
    r68 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r69 = DYMsg(r68, @selector(CGColor));
    r70 = DYMsg(self, @selector(insRingTrack));
    r71 = DYMsg(r70, @selector(setStrokeColor:), r69);
    r72 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r69, v3, v4, v5);
    r73 = DYMsg(r72, @selector(CGColor));
    r74 = DYMsg(self, @selector(insPulseHalo));
    r75 = DYMsg(r74, @selector(setStrokeColor:), r73);
    r76 = hook_or_fn_0x0379dc(((1 != 0) ? DYVal(0xffb86c ) : DYVal(0xe16a0b)), r73);
    r77 = DYMsg(r76, @selector(CGColor));
    r78 = DYMsg(self, @selector(insCheckLayer));
    r79 = DYMsg(r78, @selector(setStrokeColor:), r77);
    r80 = DYMsg(self, @selector(displayContent));
    r81 = DYMsg(r80, @selector(tone));
    if (r81 != 2) goto label_0x0339e0;
    r82 = DYMsg(self, @selector(displayContent));
    r83 = DYMsg(r82, @selector(actions));
    r84 = DYMsg(r83, @selector(count));
    goto label_0x0339e4;

label_0x0339e0: ;
    r85 = DYMsg(self, @selector(insCheckLayer));
    r86 = DYMsg(r85, @selector(setHidden:), v2);
    r87 = DYMsg(self, @selector(glyph));
    r88 = DYMsg(r87, @selector(setHidden:), 0);
    if (!1) goto label_0x033a34;
    r89 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x033a5c;

label_0x033a34: ;
    r90 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r91 = DYMsg(self, @selector(titleLabel));
    r92 = DYMsg(r91, @selector(setTextColor:), r90);
    if (!(1 & 1)) goto label_0x033aac;
    r93 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r90, v3);
    goto label_0x033ae4;

label_0x033aac: ;
    r94 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x033ae4: ;
    r95 = DYMsg(self, @selector(subtitleLabel));
    r96 = DYMsg(r95, @selector(setTextColor:), r94);
    r97 = hook_or_fn_0x0379dc(((1 != 0) ? DYVal(0xffb86c ) : DYVal(0xe16a0b)), r94);
    r98 = DYMsg(self, @selector(progressLabel));
    r99 = DYMsg(r98, @selector(setTextColor:), r97);
    r100 = DYMsg(self, @selector(titleLabel));
    r101 = DYMsg(self, @selector(subtitleLabel));
    r102 = DYMsg(self, @selector(progressLabel));
    r103 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc0, 3);
    r104 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xd8, 16);
    if (!r104) goto label_0x033c84;

label_0x033bc0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x033bd0;
    r105 = DYCallSDK(objc_enumerationMutation, r103);

label_0x033bd0: ;
    r106 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r107 = DYMsg(r106, @selector(CGColor));
    r108 = DYMsg(v8[0], @selector(layer));
    r109 = DYMsg(r108, @selector(setShadowColor:), r107);
    r110 = DYMsg(v8[0], @selector(layer));
    r111 = DYMsg(r110, @selector(setShadowOpacity:), r107);
    r112 = DYMsg(v8[0], @selector(layer));
    r113 = DYMsg(r112, @selector(setShadowRadius:), r107);
    r114 = DYMsg(v8[0], @selector(layer));
    r115 = DYMsg(r114, @selector(setShadowOffset:), r107);
    if ((0 + 1) < r104) goto label_0x033bc4;
    r116 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xd8, 16);
    if (r116) goto label_0x033bc0;
    if (!1) goto label_0x033cb0;
    r117 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x80, &local_0xd8);
    goto label_0x033cdc;

label_0x033cb0: ;
    r118 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x033cdc: ;
    r119 = DYMsg(self, @selector(track));
    r120 = DYMsg(r119, @selector(setBackgroundColor:), v0);
    r121 = DYMsg(self, @selector(materialKind));
    r122 = DYMsg(self, @selector(shadowView));
    r123 = DYMsg(r122, @selector(setHidden:), (r121 != 0));
    r124 = DYMsg(self, @selector(style));
    r125 = DYMsg(self, @selector(shadowView));
    r126 = DYMsg(r125, @selector(layer));
    r127 = DYMsg(r126, @selector(setShadowOpacity:), (r121 != 0));
    r128 = DYMsg(self, @selector(buttons));
    r129 = DYMsg(r128, @selector(enumerateObjectsUsingBlock:), &local_0x50);
    if (stack_chk_guard != &hook_or_fn_0x037a1c) goto label_0x033e18;
    return;

label_0x033de4: ;
    r130 = DYMsg(v0, @selector(clearColor));
    r131 = DYMsg(self, @selector(contentView));
    r132 = DYMsg(r131, @selector(setBackgroundColor:), r130);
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
    r1 = DYMsg(self, @selector(glyph));
    r2 = DYMsg(r1, @selector(image));
    if (!r2) goto label_0x033ea8;
    r3 = DYMsg(self, @selector(displayContent));
    r4 = DYMsg(r3, @selector(actions));
    r5 = DYMsg(r4, @selector(count));
    goto label_0x033eac;

label_0x033ea8: ;
    r6 = DYMsg(self, @selector(titleLabel));
    r7 = DYMsg(self, @selector(subtitleLabel));
    r8 = DYMsg(self, @selector(progressLabel));
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x100, 3);
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x118, 16);
    if (!r10) goto label_0x033fbc;

label_0x033f44: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x033f54;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x033f54: ;
    r12 = DYMsg(v8[0], @selector(text));
    r13 = DYMsg(v8[0], @selector(font));
    r14 = hook_or_fn_0x0378e0(r12, r13);
    if ((0 + 1) < r10) goto label_0x033f48;
    r15 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x118, 16);
    if (r15) goto label_0x033f44;
    goto label_0x033fc4;

label_0x033fbc: ;
    r16 = DYMsg(self, @selector(buttons));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r17) goto label_0x034078;

label_0x033ff0: ;
    if ((*DYVal(v8)) == ((*DYVal(0x406b000000000000)))) goto label_0x034000;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r19 & 1)) goto label_0x034060;
    r20 = DYMsg((*DYVal(v8))[0], @selector(currentTitle));
    r21 = DYMsg((*DYVal(v8))[0], @selector(titleLabel));
    r22 = DYMsg(r21, @selector(font));
    r23 = hook_or_fn_0x0378e0(r20, r22);
    if ((0 + 1) < r17) goto label_0x033ff4;
    r24 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r24) goto label_0x033ff0;
    if (stack_chk_guard != 0x5c0000) goto label_0x0340b4;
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
    r1 = DYMsg(self, @selector(titleLabel));
    r2 = hook_or_fn_0x0376d8(r1, v30, width, maximumHeight);
    r3 = DYMsg(self, @selector(subtitleLabel));
    r4 = hook_or_fn_0x0376d8(r3, v30, width, maximumHeight);
    r5 = DYMsg(self, @selector(glyph));
    r6 = DYMsg(r5, @selector(image));
    r7 = DYMsg(self, @selector(progressLabel));
    r8 = DYMsg(r7, @selector(text));
    r9 = DYMsg(r8, @selector(length));
    r10 = DYMsg(self, @selector(displayContent));
    r11 = DYMsg(r10, @selector(progressMode));
    r12 = DYMsg(self, @selector(displayContent));
    r13 = DYMsg(r12, @selector(actions));
    r14 = DYMsg(r13, @selector(count));

label_0x034280: ;
    if (((r14 < 2) ? DYVal(r14 ) : DYVal(2)) == 0) goto label_0x034314;
    r15 = DYMsg(self, @selector(buttons));
    r16 = DYMsg(r15, @selector(objectAtIndexedSubscript:), 0);
    r17 = DYMsg(r16, @selector(currentTitle));
    r18 = DYMsg(r16, @selector(titleLabel));
    r19 = DYMsg(r18, @selector(font));
    r20 = hook_or_fn_0x0378e0(r17, r19, 0);
    if (d11 <= d12) goto label_0x034308;
    *(v8 + 0x18) = 0;
    goto label_0x034280;

label_0x034398: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 <= d9) goto label_0x0343dc;
    if (&local_0x28[0x10][0x18] <= d8) goto label_0x0343dc;
    *(&local_0x28[0x10] + 0x18) = (&local_0x28[0x10][0x18] + d10);
    goto label_0x034398;

label_0x0343c4: ;
    if (v8[0x18] <= 18) goto label_0x0343ec;
    *(v8 + 0x18) = (v8[0x18] + -18);

label_0x0343dc: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 > d9) goto label_0x0343c4;

label_0x0343ec: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 <= d9) goto label_0x034404;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x034404: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 <= d9) goto label_0x03441c;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x03441c: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 <= d9) goto label_0x034434;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x034434: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 <= d9) goto label_0x03444c;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x03444c: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 < d9) goto label_0x034468;
    *(&local_0x28[0x10] + 0x18) = 1;

label_0x034468: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 <= d9) goto label_0x034480;
    *(&local_0x28[0x10] + 0x18) = 0;

label_0x034480: ;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (d0 <= d9) goto label_0x0344cc;
    return (DYVal(&local_0x28[0x10]))(&local_0x28);
    *(&local_0x28[0x10] + 0x18) = ((d9 - ((d0 - &local_0x28[0x10][0x18]) - v9[0x18])) * 0.5);
    ftmp21 = ((d9 - ((d0 - &local_0x28[0x10][0x18]) - v9[0x18])) - ((d9 - ((d0 - &local_0x28[0x10][0x18]) - v9[0x18])) * 0.5));
    *(v9 + 0x18) = ftmp21;

label_0x0344cc: ;
    if (!r14) goto label_0x03466c;
    r22 = DYMsg(self, @selector(titleLabel));
    r23 = DYMsg(r22, @selector(setTextAlignment:), 1);
    r24 = DYMsg(self, @selector(subtitleLabel));
    r25 = DYMsg(r24, @selector(setTextAlignment:), 1);
    r26 = DYMsg(self, @selector(progressLabel));
    r27 = DYMsg(r26, @selector(setTextAlignment:), 1);
    r28 = DYMsg(self, @selector(insRingTrack));
    r29 = DYMsg(r28, @selector(setHidden:), 1);
    r30 = DYMsg(self, @selector(insRingGradient));
    r31 = DYMsg(r30, @selector(setHidden:), 1);
    r32 = DYMsg(self, @selector(insCheckLayer));
    r33 = DYMsg(r32, @selector(setHidden:), 1);
    r34 = DYMsg(self, @selector(iconWell));
    r35 = DYMsg(r34, @selector(setHidden:), 1);
    if (!(v8[0x18] & 1)) goto label_0x034744;
    r36 = DYMsg(self, @selector(iconWell));
    r37 = DYMsg(r36, @selector(layer));
    r38 = DYMsg(r37, @selector(setCornerRadius:), 15);
    r39 = DYMsg(self, @selector(iconWell));
    r40 = DYMsg(r39, @selector(setFrame:), CGRectMake(((d1 + -30) * 0.5), 0.5, 30, 30));
    r41 = DYMsg(self, @selector(glyph));
    r42 = DYMsg(r41, @selector(image));
    r43 = DYMsg(r42, @selector(isSymbolImage));
    r44 = DYMsg(self, @selector(glyph));
    r45 = DYMsg(r44, @selector(setContentMode:), ((r43 != 0) ? 4 : (0 + 1)));
    if (!r43) goto label_0x0350a8;
    r46 = DYMsg(self, @selector(iconWell));
    r47 = DYMsg(r46, @selector(bounds));
    goto label_0x0350c4;

label_0x03466c: ;
    r48 = DYMsg(self, @selector(titleLabel));
    r49 = DYMsg(r48, @selector(setTextAlignment:), 0);
    r50 = DYMsg(self, @selector(subtitleLabel));
    r51 = DYMsg(r50, @selector(setTextAlignment:), 0);
    r52 = DYMsg(self, @selector(progressLabel));
    r53 = DYMsg(r52, @selector(setTextAlignment:), 2);
    if (v8[0x18] != 1) goto label_0x034750;
    r54 = DYMsg(self, @selector(progressLabel));
    r55 = DYMsg(r54, @selector(text));
    r56 = DYMsg(self, @selector(progressLabel));
    r57 = DYMsg(r56, @selector(font));
    r58 = hook_or_fn_0x0378e0(r55, r57, 2);
    goto label_0x034758;

label_0x034744: ;
    goto label_0x035124;

label_0x034750: ;

label_0x034758: ;
    r59 = DYMsg(self, @selector(titleLabel));
    r60 = DYMsg(r59, @selector(text));
    r61 = DYMsg(r60, @selector(length));
    if (!r61) goto label_0x034804;
    if (DYVal(0x4044000000000000)[0x18] <= 0.0) goto label_0x034804;
    r62 = DYMsg(self, @selector(titleLabel));
    r63 = DYMsg(r62, @selector(sizeThatFits:), v2);
    r64 = DYMsg(self, @selector(subtitleLabel));
    r65 = DYMsg(r64, @selector(text));
    r66 = DYMsg(r65, @selector(length));
    if (!r66) goto label_0x034874;
    if (DYVal(0x4052000000000000)[0x18] <= 0.0) goto label_0x034874;
    r67 = DYMsg(self, @selector(subtitleLabel));
    r68 = DYMsg(r67, @selector(sizeThatFits:), v2);

label_0x034874: ;
    r69 = DYMsg(self, @selector(iconWell));
    r70 = DYMsg(r69, @selector(setHidden:), v2);
    r71 = DYMsg(self, @selector(iconWell));
    r72 = DYMsg(r71, @selector(layer));
    r73 = DYMsg(r72, @selector(setCornerRadius:), 17);
    r74 = DYMsg(self, @selector(iconWell));
    r75 = DYMsg(r74, @selector(setFrame:), CGRectMake(14, 0.5, 34, d3));
    r76 = DYMsg(self, @selector(glyph));
    r77 = DYMsg(r76, @selector(image));
    r78 = DYMsg(r77, @selector(isSymbolImage));
    r79 = DYMsg(self, @selector(glyph));
    r80 = DYMsg(r79, @selector(setContentMode:), ((r78 != 0) ? 4 : (0 + 1)));
    if (!r78) goto label_0x0349bc;
    r81 = DYMsg(self, @selector(iconWell));
    r82 = DYMsg(r81, @selector(bounds));
    goto label_0x0349d4;

label_0x0349bc: ;
    r83 = DYMsg(self, @selector(iconWell));
    r84 = DYMsg(r83, @selector(bounds));
    r85 = DYCallSDK(CGRectInset, r84);

label_0x0349d4: ;
    r86 = DYMsg(self, @selector(glyph));
    r87 = DYMsg(r86, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r88 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r89 = DYMsg(self, @selector(iconWell));
    r90 = DYMsg(r89, @selector(bounds));
    r91 = DYMsg(self, @selector(insPulseHalo));
    r92 = DYMsg(r91, @selector(setFrame:), CGRectMake(17, 17, 15.5, -1.5708));
    r93 = DYMsg(r88, @selector(CGPath));
    r94 = DYMsg(self, @selector(insPulseHalo));
    r95 = DYMsg(r94, @selector(setPath:), r93);
    r96 = DYMsg(self, @selector(iconWell));
    r97 = DYMsg(r96, @selector(bounds));
    r98 = DYMsg(self, @selector(insRingTrack));
    r99 = DYMsg(r98, @selector(setFrame:), CGRectMake(17, 17, 15.5, -1.5708));
    r100 = DYMsg(r88, @selector(CGPath));
    r101 = DYMsg(self, @selector(insRingTrack));
    r102 = DYMsg(r101, @selector(setPath:), r100);
    r103 = DYMsg(self, @selector(iconWell));
    r104 = DYMsg(r103, @selector(bounds));
    r105 = DYMsg(self, @selector(insRingGradient));
    r106 = DYMsg(r105, @selector(setFrame:), CGRectMake(17, 17, 15.5, -1.5708));
    r107 = DYMsg(self, @selector(iconWell));
    r108 = DYMsg(r107, @selector(bounds));
    r109 = DYMsg(self, @selector(insRingProgress));
    r110 = DYMsg(r109, @selector(setFrame:), CGRectMake(17, 17, 15.5, -1.5708));
    r111 = DYMsg(r88, @selector(CGPath));
    r112 = DYMsg(self, @selector(insRingProgress));
    r113 = DYMsg(r112, @selector(setPath:), r111);
    r114 = DYMsg(self, @selector(insRingTrack));
    r115 = DYMsg(r114, @selector(setHidden:), r111);
    r116 = DYMsg(self, @selector(insRingGradient));
    r117 = DYMsg(r116, @selector(setHidden:), r111);
    if (g_data_0x5c0018 != 1) goto label_0x034c74;
    r118 = DYMsg(self, @selector(insRingGradient));
    r119 = DYMsg(r118, @selector(animationForKey:), @"insRingSpin");
    if (r119) goto label_0x034cb4;
    r120 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r121 = DYMsg(r120, @selector(setFromValue:), @(0.0));
    r122 = DYMsg(r120, @selector(setToValue:), @(6.283185307179586));
    r123 = DYMsg(r120, @selector(setDuration:), @(6.283185307179586));
    r124 = DYMsg(r120, @selector(setRepeatCount:), @(6.283185307179586));
    r125 = DYMsg(self, @selector(insRingGradient));
    r126 = DYMsg(r125, @selector(addAnimation:forKey:), r120, @"insRingSpin");
    goto label_0x034cb0;

label_0x034c74: ;
    r127 = DYMsg(self, @selector(insRingGradient));
    r128 = DYMsg(r127, @selector(removeAnimationForKey:), @"insRingSpin");
    r129 = DYMsg(self, @selector(insRingProgress));
    r130 = DYMsg(r129, @selector(setStrokeEnd:), @"insRingSpin");

label_0x034cb4: ;
    r131 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r132 = DYMsg(r131, @selector(moveToPoint:), v2);
    r133 = DYMsg(r131, @selector(addLineToPoint:), v2);
    r134 = DYMsg(r131, @selector(addLineToPoint:), v2);
    r135 = DYMsg(self, @selector(iconWell));
    r136 = DYMsg(r135, @selector(bounds));
    r137 = DYMsg(self, @selector(insCheckLayer));
    r138 = DYMsg(r137, @selector(setFrame:), CGRectMake(24.48, 12.24, d2, d3));
    r139 = DYMsg(r131, @selector(CGPath));
    r140 = DYMsg(self, @selector(insCheckLayer));
    r141 = DYMsg(r140, @selector(setPath:), r139);
    r142 = DYMsg(self, @selector(displayContent));
    r143 = DYMsg(r142, @selector(tone));
    if (r143 != 2) goto label_0x034da4;
    r144 = DYMsg(self, @selector(insCheckLayer));
    r145 = DYMsg(r144, @selector(setStrokeEnd:), r139);

label_0x034da4: ;
    r146 = DYMsg(self, @selector(titleLabel));
    r147 = DYMsg(r146, @selector(setHidden:), (d13 == 0.0));
    r148 = DYMsg(self, @selector(subtitleLabel));
    r149 = DYMsg(r148, @selector(setHidden:), (d14 == 0.0));
    if (d13 <= 0.0) goto label_0x034e2c;
    r150 = DYMsg(self, @selector(titleLabel));
    r151 = DYMsg(r150, @selector(setFrame:), CGRectMake(((d9 - d8) * 0.5), 0.5, d2, d3));

label_0x034e2c: ;
    if (d14 <= 0.0) goto label_0x034e64;
    r152 = DYMsg(self, @selector(subtitleLabel));
    r153 = DYMsg(r152, @selector(setFrame:), CGRectMake((d13 + d10), (d1 + (d13 + d10)), d2, d3));

label_0x034e64: ;
    r154 = DYMsg(self, @selector(progressLabel));
    r155 = DYMsg(r154, @selector(setHidden:), v2);
    if (v8[0x18] != 1) goto label_0x034ec8;
    r156 = DYMsg(self, @selector(progressLabel));
    r157 = DYMsg(r156, @selector(setFrame:), CGRectMake(((d1 + -14) - d8), ((d9 + -16) * 0.5), 0.5, 16));

label_0x034ec8: ;
    r158 = DYMsg(self, @selector(track));
    r159 = DYMsg(r158, @selector(setHidden:), 0);
    r160 = DYMsg(self, @selector(track));
    r161 = DYMsg(r160, @selector(setFrame:), CGRectMake(22, (d9 + -2.5), d2, 2.5));
    if (DYVal(0xc046000000000000)[0x18] != 1) goto label_0x035054;
    r162 = DYMsg(self, @selector(displayContent));
    r163 = DYMsg(r162, @selector(progress));
    if (DYVal(0xc046000000000000)[0x18] > 9218868437227405311) goto label_0x034f7c;
    r164 = DYMsg(self, @selector(displayContent));
    r165 = DYMsg(r164, @selector(progress));
    r166 = DYMsg(self, @selector(displayContent));
    r167 = DYMsg(r166, @selector(progressMode));
    r168 = DYMsg(self, @selector(insRingProgress));
    r169 = DYMsg(r168, @selector(setStrokeEnd:), 0);
    r170 = DYMsg(self, @selector(displayContent));
    r171 = DYMsg(r170, @selector(progressMode));
    r172 = DYMsg(self, @selector(fill));
    r173 = DYMsg(r172, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 2.5));
    r174 = DYMsg(self, @selector(insFillGradient));
    r175 = DYMsg(r174, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 2.5));
    goto label_0x035098;

label_0x035054: ;
    r176 = DYMsg(r174, @selector(fill));
    r177 = DYMsg(r176, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 2.5));
    r178 = DYMsg(r174, @selector(insFillGradient));
    r179 = DYMsg(r178, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 2.5));
    goto label_0x035450;

label_0x0350a8: ;
    r180 = DYMsg(r178, @selector(iconWell));
    r181 = DYMsg(r180, @selector(bounds));
    r182 = DYCallSDK(CGRectInset, r181);

label_0x0350c4: ;
    r183 = DYMsg(r178, @selector(glyph));
    r184 = DYMsg(r183, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x035124: ;
    r185 = DYMsg(r178, @selector(titleLabel));
    r186 = DYMsg(r185, @selector(setHidden:), (d8 == 0.0));
    r187 = DYMsg(r178, @selector(titleLabel));
    r188 = DYMsg(r187, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r189 = DYMsg(r178, @selector(subtitleLabel));
    r190 = DYMsg(r189, @selector(setHidden:), (v8[0x18] == 0.0));
    r191 = DYMsg(r178, @selector(subtitleLabel));
    r192 = DYMsg(r191, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r193 = DYMsg(r178, @selector(progressLabel));
    r194 = DYMsg(r193, @selector(setHidden:), (v8[0x18] == 0.0));
    if (v8[0x18] != 1) goto label_0x035240;
    r195 = DYMsg(r178, @selector(progressLabel));
    r196 = DYMsg(r195, @selector(setFrame:), CGRectMake(16, (((d11 + v8[0x18]) + v8[0x18]) + 5), d2, 15));

label_0x035240: ;
    r197 = DYMsg(r178, @selector(track));
    r198 = DYMsg(r197, @selector(setHidden:), v2);
    if (v8[0x18] != 1) goto label_0x03536c;
    r199 = DYMsg(r178, @selector(track));
    r200 = DYMsg(r199, @selector(setFrame:), CGRectMake(((128 - d12) * 0.5), 0.5, d2, 3));
    r201 = DYMsg(r178, @selector(displayContent));
    r202 = DYMsg(r201, @selector(progress));
    if (0x4060000000000000 > 9218868437227405311) goto label_0x035304;
    r203 = DYMsg(r178, @selector(displayContent));
    r204 = DYMsg(r203, @selector(progress));
    r205 = DYMsg(r178, @selector(displayContent));
    r206 = DYMsg(r205, @selector(progressMode));
    r207 = DYMsg(r178, @selector(fill));
    r208 = DYMsg(r207, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 3));

label_0x03536c: ;

label_0x03538c: ;
    if (((r14 < 2) ? DYVal(r14 ) : DYVal(2)) == 0) goto label_0x03541c;
    r209 = DYMsg(r178, @selector(buttons));
    r210 = DYMsg(r209, @selector(objectAtIndexedSubscript:), 0);
    r211 = DYMsg(r210, @selector(setFrame:), CGRectMake((d0 * 44), (d12 + d13), d2, 44));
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
    return (DYVal(0x4046000000000000)[0x18] + (d12 + d0));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(shadowView));
    r4 = DYMsg(r3, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), v2, v3);
    r7 = DYMsg(r6, @selector(CGPath));
    r8 = DYMsg(self, @selector(shadowView));
    r9 = DYMsg(r8, @selector(layer));
    r10 = DYMsg(r9, @selector(setShadowPath:), r7);
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYMsg(self, @selector(material));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r14 = DYMsg(self, @selector(bounds));
    r15 = DYMsg(self, @selector(contentView));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r17 = DYMsg(self, @selector(bounds));
    r18 = DYMsg(self, @selector(transitionSnapshot));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    return;
}

// [0x035654..0x0356b4]
- (CGAffineTransform)dk_hiddenTransform {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, self);
    if (!r1) goto label_0x035684;
    goto label_0x0356ac;

label_0x035684: ;
    r2 = DYCallSDK(CGAffineTransformMakeTranslation);
    r3 = DYCallSDK(CGAffineTransformScale, &local_0x0);

label_0x0356ac: ;
    return v0;
}

// [0x0356b4..0x0356f8]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptView")), @selector(setHidden:), hidden);
    if (!hidden) goto label_0x0356e8;
    r2 = DYMsg(self, @selector(dk_endInteraction));

label_0x0356e8: ;
    r3 = DYMsg(self, @selector(dk_updateIndeterminateAnimation));
    return;
}

// [0x0356f8..0x0359bc]
- (void)dk_updateIndeterminateAnimation {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal v3, v30;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(presented));
    if (!r1) goto label_0x03581c;
    r2 = DYMsg(self, @selector(isHidden));
    if ((r2 & 1)) goto label_0x03581c;
    r3 = DYMsg(self, @selector(track));
    r4 = DYMsg(r3, @selector(isHidden));
    if ((r4 & 1)) goto label_0x035818;
    r5 = DYMsg(self, @selector(displayContent));
    r6 = DYMsg(r5, @selector(progressMode));
    if (r6 != 2) goto label_0x035814;
    r7 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r6, v30);
    if ((r7 & 1)) goto label_0x03581c;
    r8 = DYMsg(self, @selector(track));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, v30);
    r11 = DYMsg(self, @selector(fill));
    r12 = DYMsg(r11, @selector(bounds));
    r13 = DYCallSDK(CGRectGetWidth, r12, v30);
    r14 = DYMsg(self, @selector(fill));
    r15 = DYMsg(r14, @selector(layer));
    r16 = DYMsg(r15, @selector(animationForKey:), @"DKPromptIndeterminate");
    if (!r16) goto label_0x035854;
    r17 = DYMsg(self, @selector(indeterminateTrackWidth));
    if (d0 != d8) goto label_0x035854;
    r18 = DYMsg(self, @selector(indeterminateFillWidth));
    if (d10 != d9) goto label_0x035860;
    return;

label_0x03581c: ;
    r19 = DYMsg(self, @selector(fill));
    r20 = DYMsg(r19, @selector(layer));
    r21 = DYMsg(r20, @selector(removeAnimationForKey:), @"DKPromptIndeterminate");
    return;
    r22 = DYMsg(r20, @selector(setIndeterminateTrackWidth:), @"DKPromptIndeterminate");
    r23 = DYMsg(r20, @selector(setIndeterminateFillWidth:), @"DKPromptIndeterminate");
    r24 = DYMsg(r20, @selector(fill));
    r25 = DYMsg(r24, @selector(layer));
    r26 = DYMsg(r25, @selector(removeAnimationForKey:), @"DKPromptIndeterminate");
    r27 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.translation.x");
    r28 = DYMsg(r20, @selector(fill));
    r29 = DYMsg(r28, @selector(layer));
    r30 = DYCallSDK(CACurrentMediaTime, r29, @"transform.translation.x");
    r31 = DYMsg(r29, @selector(convertTime:fromLayer:), 0, v3);
    r32 = DYMsg(r27, @selector(setBeginTime:), 0);
    r33 = DYMsg(r20, @selector(fill));
    r34 = DYMsg(r33, @selector(bounds));
    r35 = DYCallSDK(CGRectGetWidth, r34, 0);
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r37 = DYMsg(r27, @selector(setFromValue:), r36);
    r38 = DYMsg(r20, @selector(track));
    r39 = DYMsg(r38, @selector(bounds));
    r40 = DYCallSDK(CGRectGetWidth, r39, r36);
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r42 = DYMsg(r27, @selector(setToValue:), r41);
    r43 = DYMsg(r27, @selector(setDuration:), r41);
    r44 = DYMsg(r27, @selector(setRepeatCount:), r41);
    r45 = DYMsg(r20, @selector(fill));
    r46 = DYMsg(r45, @selector(layer));
    r47 = DYMsg(r46, @selector(addAnimation:forKey:), r27, @"DKPromptIndeterminate");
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if ((r1 & 1)) goto label_0x035a20;
    r2 = DYMsg(objc_getClass("NSAssertionHandler"), @selector(currentHandler));
    r3 = DYMsg(r2, @selector(handleFailureInMethod:object:file:lineNumber:description:), _cmd, self, @"DKPromptView.m", 733, @"Prompt UI requires the main thread");
    r4 = DYMsg(self, @selector(generation));
    r5 = DYMsg(self, @selector(setGeneration:), (r4 + 1));
    r6 = DYMsg(self, @selector(superview));
    if (r6 == inWindow) goto label_0x035a58;
    goto label_0x035a64;

label_0x035a58: ;
    r7 = DYMsg(self, @selector(presented));
    if (!animated) goto label_0x035a7c;
    r8 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r6);
    goto label_0x035a80;

label_0x035a7c: ;

label_0x035a80: ;
    r9 = DYMsg(self, @selector(displayContent));
    if (!r9) goto label_0x035aec;
    r10 = DYMsg(self, @selector(sessionIdentifier));
    if (!r10) goto label_0x035af4;
    r11 = DYMsg(self, @selector(appliedIdentifier));
    r12 = DYMsg(self, @selector(sessionIdentifier));
    r13 = DYMsg(r11, @selector(isEqual:), r12);
    goto label_0x035af8;

label_0x035aec: ;
    goto label_0x035afc;

label_0x035af4: ;
    r14 = DYMsg(self, @selector(displayContent));
    r15 = DYMsg(r14, @selector(icon));
    r16 = DYMsg(applyContent, @selector(icon));
    if (r15 == r16) goto label_0x035b88;
    r17 = DYMsg(self, @selector(displayContent));
    r18 = DYMsg(r17, @selector(icon));
    r19 = DYMsg(applyContent, @selector(icon));
    r20 = DYMsg(r18, @selector(isEqual:), r19);
    goto label_0x035b8c;

label_0x035b88: ;
    r21 = DYMsg(self, @selector(sessionIdentifier));
    r22 = DYMsg(self, @selector(setAppliedIdentifier:), r21);
    r23 = DYMsg(self, @selector(shadowView));
    r24 = DYMsg(r23, @selector(layer));
    r25 = DYMsg(r24, @selector(shadowPath));
    r26 = DYMsg(self, @selector(transitionSnapshot));
    r27 = DYMsg(r26, @selector(removeFromSuperview));
    r28 = DYMsg(self, @selector(setTransitionSnapshot:), 0);
    if (0 != 1) goto label_0x035ca4;
    r29 = DYMsg(self, @selector(contentView));
    r30 = DYMsg(r29, @selector(snapshotViewAfterScreenUpdates:), 0);
    r31 = DYMsg(self, @selector(setTransitionSnapshot:), r30);
    r32 = DYMsg(self, @selector(transitionSnapshot));
    r33 = DYMsg(r32, @selector(setUserInteractionEnabled:), 0);
    r34 = DYMsg(self, @selector(transitionSnapshot));
    if (!r34) goto label_0x035ca4;
    r35 = DYMsg(self, @selector(transitionSnapshot));
    r36 = DYMsg(self, @selector(addSubview:), r35);

label_0x035ca4: ;
    r37 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r38 = DYMsg(applyContent, @selector(title));
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x035ce4;
    r40 = DYMsg(applyContent, @selector(title));
    goto label_0x035cf4;

label_0x035ce4: ;
    r41 = DYMsg(applyContent, @selector(subtitle));
    r42 = DYMsg(r37, @selector(setTitle:), r41);
    r43 = DYMsg(r37, @selector(setSubtitle:), 0);
    r44 = DYMsg(applyContent, @selector(progressText));
    r45 = DYMsg(r37, @selector(setProgressText:), r44);
    r46 = DYMsg(applyContent, @selector(icon));
    r47 = DYMsg(r37, @selector(setIcon:), r46);
    r48 = DYMsg(applyContent, @selector(tone));
    r49 = DYMsg(r37, @selector(setTone:), r48);
    r50 = DYMsg(applyContent, @selector(progressMode));
    r51 = DYMsg(r37, @selector(setProgressMode:), r50);
    r52 = DYMsg(applyContent, @selector(progress));
    r53 = DYMsg(r37, @selector(setProgress:), r50);
    r54 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r55 = DYMsg(applyContent, @selector(actions));
    r56 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x268, 16);
    if (!r56) goto label_0x035e64;

label_0x035dc4: ;

label_0x035dc8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x035dd8;
    r57 = DYCallSDK(objc_enumerationMutation, r55);

label_0x035dd8: ;
    r58 = DYMsg(r54, @selector(count));
    if (r58 == 2) goto label_0x035e64;
    r59 = DYMsg(objc_getClass("DKPromptAction"), @selector(new));
    r60 = DYMsg(v8[0], @selector(identifier));
    r61 = DYMsg(r59, @selector(setIdentifier:), r60);
    r62 = DYMsg(v8[0], @selector(title));
    r63 = DYMsg(r59, @selector(setTitle:), r62);
    r64 = DYMsg(v8[0], @selector(destructive));
    r65 = DYMsg(r59, @selector(setDestructive:), r64);
    r66 = DYMsg(r54, @selector(addObject:), r59);
    if ((0 + 1) < r56) goto label_0x035dc8;
    r67 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x268, 16);
    if (r67) goto label_0x035dc4;
    r68 = DYMsg(r37, @selector(setActions:), r54);
    r69 = DYMsg(self, @selector(setDisplayContent:), r37);
    r70 = DYMsg(applyContent, @selector(cardAction));
    if (!r70) goto label_0x035ea0;
    goto label_0x035eac;

label_0x035ea0: ;
    r71 = DYMsg(applyContent, @selector(cardActionDismisses));

label_0x035eac: ;
    r72 = DYMsg(self, @selector(setHasCardAction:), v2);
    r73 = DYMsg(self, @selector(titleLabel));
    r74 = DYMsg(r37, @selector(title));
    r75 = hook_or_fn_0x037308(r73, r74);
    r76 = DYMsg(self, @selector(subtitleLabel));
    r77 = hook_or_fn_0x037308(r76, 0);
    r78 = DYMsg(self, @selector(progressLabel));
    r79 = DYMsg(applyContent, @selector(progressText));
    r80 = hook_or_fn_0x037308(r78, r79);
    r81 = DYMsg(applyContent, @selector(icon));
    if (!r81) goto label_0x035f74;
    goto label_0x035f8c;
    r82 = DYMsg(applyContent, @selector(tone));
    r83 = DYMsg(self, @selector(dk_defaultIconForTone:), r82);
    r84 = DYMsg(r37, @selector(setIcon:), r83);
    if (!(0 & 1)) goto label_0x035fdc;
    r85 = DYMsg(self, @selector(glyph));
    r86 = DYMsg(r85, @selector(setImage:), r83);
    goto label_0x036038;

label_0x035fdc: ;
    r87 = DYMsg(self, @selector(glyph));
    r88 = DYMsg(v9[0xba8], @selector(transitionWithView:duration:options:animations:completion:), r87, 0x500002, &local_0x1e0, 0, v6);

label_0x036038: ;
    r89 = DYMsg(self, @selector(dk_updateActions));
    r90 = DYMsg(inWindow, @selector(windowScene));
    r91 = DYMsg(r90, @selector(traitCollection));
    r92 = DYMsg(r91, @selector(userInterfaceStyle));
    if (r92) goto label_0x036090;
    r93 = DYMsg(inWindow, @selector(traitCollection));
    r94 = DYMsg(r93, @selector(userInterfaceStyle));

label_0x036090: ;
    r95 = DYMsg(applyContent, @selector(materialOverride));
    if ((r95 - 1) < 3) goto label_0x03615c;
    r96 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r97 = DYMsg(r96, @selector(objectForKey:), @"DYInsPromptMaterialMode");
    if (!r97) goto label_0x036104;
    r98 = DYMsg(r96, @selector(integerForKey:), @"DYInsPromptMaterialMode");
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
    r103 = DYMsg(self, @selector(materialKind));
    if (((r102 != 0) ? DYVal(3 ) : DYVal(0)) != r103) goto label_0x036180;
    r104 = DYMsg(self, @selector(style));
    goto label_0x036184;

label_0x036180: ;

label_0x036184: ;
    r105 = DYMsg(self, @selector(setMaterialKind:), ((r102 != 0) ? DYVal(3 ) : DYVal(0)));
    r106 = DYMsg(self, @selector(setStyle:), ((r94 > 1) ? r94 : (0 + 1)));
    r107 = DYMsg(self, @selector(dk_configureMaterial));
    r108 = hook_or_fn_0x45a5f0(r107, ((r94 > 1) ? r94 : (0 + 1)));
    if ((r108 & 1)) goto label_0x036210;
    if (v8 != 2) goto label_0x0361f4;
    r109 = DYMsg(self, @selector(material));
    r110 = hook_or_fn_0x45f55c(r109, ((r94 != 2) ? 0 : (((r102 != 0) ? DYVal(3 ) : DYVal(0)) != 3)), (((r102 != 0) ? DYVal(3 ) : DYVal(0)) == 3));
    goto label_0x03620c;

label_0x0361f4: ;
    r111 = DYMsg(self, @selector(material));
    r112 = hook_or_fn_0x45f328(r111);

label_0x036210: ;
    r113 = DYMsg(self, @selector(superview));
    if (r113 == inWindow) goto label_0x036238;
    r114 = DYMsg(self, @selector(removeFromSuperview));
    r115 = DYMsg(inWindow, @selector(addSubview:), self);
    r116 = DYMsg(inWindow, @selector(bringSubviewToFront:), self);
    r117 = DYMsg(self, @selector(setPresented:), 1);
    r118 = DYMsg(self, @selector(setUserInteractionEnabled:), 1);
    r119 = DYMsg(inWindow, @selector(bounds));
    r120 = DYMsg(inWindow, @selector(safeAreaInsets));
    r121 = DYCallSDK(CGRectGetWidth, r120, 1);
    r122 = DYCallSDK(CGRectGetHeight, r121, 1);
    r123 = DYMsg(self, @selector(dk_widthWithin:), 1);
    if ((0 & 1)) goto label_0x0362e8;
    r124 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x180);
    if (!1) goto label_0x036318;
    r125 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x158);
    goto label_0x036348;

label_0x036318: ;
    r126 = DYMsg(self, @selector(transitionSnapshot));
    if (!r126) goto label_0x036348;
    r127 = DYMsg(self, @selector(contentView));
    r128 = DYMsg(r127, @selector(setAlpha:), 0.0);

label_0x036348: ;
    r129 = DYMsg(self, @selector(transitionSnapshot));
    if (!(0 & 1)) goto label_0x036414;
    if (!1) goto label_0x036428;
    r130 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x118, &local_0xe0, v5, v6, v7, 0x5c0000);
    goto label_0x036464;
    r131 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x118);
    (DYVal(&local_0xe0[0x10]))(&local_0xe0, 1, &local_0x118, &local_0x118);
    return;
    goto label_0x036464;

label_0x036428: ;
    if (!(0 & 1)) goto label_0x036438;
    goto label_0x036450;
    r132 = DYMsg(applyContent, @selector(tone));
    r133 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), ((r132 == 0) ? DYVal(0x30006 ) : DYVal(6)), &local_0x118, &local_0xe0, v5, v6);

label_0x036464: ;
    if (((r25 == 0) ? DYVal(0 ) : DYVal(0)) != 1) goto label_0x036534;
    r134 = DYMsg(self, @selector(shadowView));
    r135 = DYMsg(r134, @selector(isHidden));
    if ((r135 & 1)) goto label_0x036534;
    r136 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"shadowPath");
    r137 = DYMsg(r136, @selector(setFromValue:), r25);
    r138 = DYMsg(r136, @selector(setDuration:), r25);
    r139 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r140 = DYMsg(r136, @selector(setTimingFunction:), r139);
    r141 = DYMsg(self, @selector(shadowView));
    r142 = DYMsg(r141, @selector(layer));
    r143 = DYMsg(r142, @selector(addAnimation:forKey:), r136, @"shadowPath");

label_0x036534: ;
    if (!0) goto label_0x036880;
    if ((1 & 1)) goto label_0x036558;
    r144 = DYMsg(self, @selector(lastAnimatedTone));
    r145 = DYMsg(applyContent, @selector(tone));
    if (r144 == r145) goto label_0x036880;
    r146 = DYMsg(applyContent, @selector(tone));
    r147 = DYMsg(self, @selector(setLastAnimatedTone:), r146);
    r148 = DYMsg(applyContent, @selector(tone));
    if (r148 != 2) goto label_0x03658c;
    r149 = DYMsg(applyContent, @selector(actions));
    r150 = DYMsg(r149, @selector(count));
    if (!r150) goto label_0x0365fc;
    r151 = DYMsg(applyContent, @selector(tone));
    if (r151 != 4) goto label_0x036880;
    r152 = DYMsg(objc_getClass("CAKeyframeAnimation"), @selector(animationWithKeyPath:), @"transform.translation.x");
    r153 = DYMsg(r152, @selector(setValues:), @[@(0x800790), @(9007199261256542), @(0x8007c0), @(-2.5), @(2.5), @(0x800790)]);
    r154 = DYMsg(r152, @selector(setDuration:), @[@(0x800790), @(9007199261256542), @(0x8007c0), @(-2.5), @(2.5), @(0x800790)]);
    r155 = DYMsg(self, @selector(layer));
    r156 = DYMsg(r155, @selector(addAnimation:forKey:), r152, @"insFailShake");
    goto label_0x036874;

label_0x0365fc: ;
    r157 = DYMsg(self, @selector(insCheckLayer));
    r158 = DYMsg(r157, @selector(removeAnimationForKey:), @"insCheckStroke");
    r159 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"strokeEnd");
    r160 = DYMsg(r159, @selector(setFromValue:), @(0.0));
    r161 = DYMsg(r159, @selector(setToValue:), @(1.0));
    r162 = DYMsg(r159, @selector(setDuration:), @(1.0));
    r163 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseOut));
    r164 = DYMsg(r159, @selector(setTimingFunction:), r163);
    r165 = DYMsg(self, @selector(insCheckLayer));
    r166 = DYMsg(r165, @selector(setStrokeEnd:), r163);
    r167 = DYMsg(self, @selector(insCheckLayer));
    r168 = DYMsg(r167, @selector(addAnimation:forKey:), r159, @"insCheckStroke");
    r169 = DYMsg(self, @selector(insPulseHalo));
    r170 = DYMsg(r169, @selector(removeAllAnimations));
    r171 = DYMsg(objc_getClass("CAAnimationGroup"), @selector(animation));
    r172 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.scale");
    r173 = DYMsg(r172, @selector(setFromValue:), @(0.95));
    r174 = DYMsg(r172, @selector(setToValue:), @(1.52));
    r175 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r176 = DYMsg(r175, @selector(setFromValue:), @(0.75));
    r177 = DYMsg(r175, @selector(setToValue:), @(0.0));
    r178 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x258, 2);
    r179 = DYMsg(r171, @selector(setAnimations:), r178);
    r180 = DYMsg(r171, @selector(setDuration:), r178);
    r181 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseOut));
    r182 = DYMsg(r171, @selector(setTimingFunction:), r181);
    r183 = DYMsg(self, @selector(insPulseHalo));
    r184 = DYMsg(r183, @selector(addAnimation:forKey:), r171, @"insPulse");
    r185 = DYCallSDK(CGAffineTransformMakeScale, r183, r171, @"insPulse");
    r186 = DYMsg(self, @selector(iconWell));
    r187 = DYMsg(r186, @selector(setTransform:), &local_0x80);
    r188 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x58, 0, v5, v6, v7, 0x5c0000);

label_0x036880: ;
    r189 = DYMsg(self, @selector(dk_updateIndeterminateAnimation));
    if (stack_chk_guard != v8) goto label_0x0368d8;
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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if ((r1 & 1)) goto label_0x036928;
    r2 = DYMsg(objc_getClass("NSAssertionHandler"), @selector(currentHandler));
    r3 = DYMsg(r2, @selector(handleFailureInMethod:object:file:lineNumber:description:), _cmd, self, @"DKPromptView.m", 929, @"Prompt UI requires the main thread");
    r4 = DYMsg(self, @selector(generation));
    r5 = DYMsg(self, @selector(setGeneration:), (r4 + 1));
    r6 = DYMsg(self, @selector(setPresented:), 0);
    r7 = DYMsg(self, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(self, @selector(dk_endInteraction));
    r9 = DYMsg(self, @selector(fill));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(removeAnimationForKey:), @"DKPromptIndeterminate");
    r12 = DYMsg(self, @selector(transitionSnapshot));
    r13 = DYMsg(r12, @selector(removeFromSuperview));
    r14 = DYMsg(self, @selector(setTransitionSnapshot:), 0);
    r15 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r14, 0, self);
    r16 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10004, &local_0x38, &local_0x0, 929, @"Prompt UI requires the main thread");
    return;

label_0x036928: ;
    return;
}

// [0x036a1c..0x036a7c]
- (void)nudge {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(self, @selector(presented));
    if (!r1) goto label_0x036a74;
    r2 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r1);
    if ((r2 & 1)) goto label_0x036a74;
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateKeyframesWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);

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


@end
