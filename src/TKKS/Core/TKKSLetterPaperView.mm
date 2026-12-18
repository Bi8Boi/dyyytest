// ============================================================================
//  TKKSLetterPaperView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSLetterPaperView : UIView
//  Layout    : Binary Class @ 0x881d58 | Instance Size: 104 bytes
//  Members   : 14 ivars, 7 properties, 27 methods, 4 helper/hook funcs
//  Pref Keys : tkks.shadowMorph
//  Class Refs: CABasicAnimation, CAShapeLayer, NSString, TKKSGlassCardView, TKKSImageLoader, UIBezierPath, UIButton, UIColor (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x141ed8..0x141ef4]
DYVal hook_or_fn_0x141ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x141ef4..0x141f24]
DYVal hook_or_fn_0x141ef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x141f24..0x141f94] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x141f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setText:), arg0);
    r3 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg0, arg3);
    r4 = DYMsg(r1, @selector(setFont:), r3);
    r5 = DYMsg(r1, @selector(setTextColor:), arg1);
    r6 = DYMsg(r1, @selector(setLineBreakMode:), 4);
    return r1;
}

// [0x141f94..0x142078] // Refs: TKKSImageLoader, UIColor, UIImageView
DYVal hook_or_fn_0x141f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r2 = DYMsg(r1, @selector(setContentMode:), 2);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 0.5);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r7 = DYMsg(r1, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r9 = DYMsg(arg0, @selector(avatarURL));
    r10 = DYMsg(arg0, @selector(placeholderAvatar));
    r11 = DYMsg(arg0, @selector(title));
    r12 = DYMsg(r8, @selector(loadURL:placeholder:title:intoImageView:), r9, r10, r11, r1);
    return r1;
}

#pragma mark - @implementation TKKSLetterPaperView

@implementation TKKSLetterPaperView

// [0x140494..0x1406a4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSLetterPaperView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x140698;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r2, v3);
    ((TKKSLetterPaperView *)(id)DYVal(r1))->_glassView = r4;
    r5 = DYMsg(((TKKSLetterPaperView *)(id)DYVal(r1))->_glassView, @selector(setPrefersClearGlass:), 1);
    r6 = DYMsg(((TKKSLetterPaperView *)(id)DYVal(r1))->_glassView, @selector(setUsesUntintedClearGlass:), 1);
    r7 = DYMsg(((TKKSLetterPaperView *)(id)DYVal(r1))->_glassView, @selector(setInteractiveGlass:), 1);
    r8 = DYMsg(((TKKSLetterPaperView *)(id)DYVal(r1))->_glassView, @selector(setUserInteractionEnabled:), 0);
    r9 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((TKKSLetterPaperView *)(id)DYVal(r1))->_maskLayer = r9;
    r10 = DYMsg(((TKKSLetterPaperView *)(id)DYVal(r1))->_glassView, @selector(layer));
    r11 = DYMsg(r10, @selector(setMask:), ((TKKSLetterPaperView *)(id)DYVal(r1))->_maskLayer);
    r12 = DYMsg(r1, @selector(addSubview:), ((TKKSLetterPaperView *)(id)DYVal(r1))->_glassView);
    r13 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((TKKSLetterPaperView *)(id)DYVal(r1))->_shapeLayer = r13;
    r14 = DYMsg(((TKKSLetterPaperView *)(id)DYVal(r1))->_shapeLayer, @selector(setLineWidth:), ((TKKSLetterPaperView *)(id)DYVal(r1))->_glassView);
    r15 = DYMsg(r1, @selector(layer));
    r16 = DYMsg(r15, @selector(addSublayer:), ((TKKSLetterPaperView *)(id)DYVal(r1))->_shapeLayer);
    r17 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    ((TKKSLetterPaperView *)(id)DYVal(r1))->_contentView = r17;
    r18 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r19 = DYMsg(((TKKSLetterPaperView *)(id)DYVal(r1))->_contentView, @selector(setBackgroundColor:), r18);
    r20 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((TKKSLetterPaperView *)(id)DYVal(r1))->_contentMaskLayer = r20;
    r21 = DYMsg(((TKKSLetterPaperView *)(id)DYVal(r1))->_contentView, @selector(layer));
    r22 = DYMsg(r21, @selector(setMask:), ((TKKSLetterPaperView *)(id)DYVal(r1))->_contentMaskLayer);
    r23 = DYMsg(r1, @selector(addSubview:), ((TKKSLetterPaperView *)(id)DYVal(r1))->_contentView);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(r1, @selector(layer));
    r27 = DYMsg(r26, @selector(setShadowColor:), r25);
    r28 = DYMsg(r1, @selector(layer));
    r29 = DYMsg(r28, @selector(setShadowOpacity:), r25);
    r30 = DYMsg(r1, @selector(layer));
    r31 = DYMsg(r30, @selector(setShadowRadius:), r25);
    r32 = DYMsg(r1, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowOffset:), r25);

label_0x140698: ;
    return r1;
}

// [0x1406a4..0x140700]
- (NSUInteger)visibleRowCount {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(expanded));
    r2 = DYMsg(self, @selector(group));
    r3 = DYMsg(r2, @selector(items));
    r4 = DYMsg(r3, @selector(count));
    return ((r1 != 0) ? r4 : (r4 != 0));
}

// [0x140700..0x14078c]
- (double)paperHeight {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(shrunk));
    if (!(r1 & 1)) goto label_0x140724;
    goto label_0x140784;
    r2 = DYMsg(self, @selector(expanded));
    if (!r2) goto label_0x140768;
    r3 = DYMsg(self, @selector(group));
    r4 = DYMsg(r3, @selector(items));
    r5 = DYMsg(r4, @selector(count));
    goto label_0x140770;

label_0x140768: ;
    r6 = DYMsg(r3, @selector(visibleRowCount));

label_0x140770: ;

label_0x140784: ;
    return d0;

label_0x140724: ;
    return (double)DYVal();
}

// [0x14078c..0x140934]
- (id)paperPathInRect:(CGRect)paperPathInRect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), paperPathInRect);
    r3 = DYMsg(r1, @selector(addLineToPoint:), paperPathInRect);
    r4 = DYCallSDK(CGRectGetMidX, r3, paperPathInRect);
    r5 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), paperPathInRect, v3);
    r6 = DYCallSDK(CGRectGetMaxX, r5, paperPathInRect);
    r7 = DYMsg(r1, @selector(addLineToPoint:), paperPathInRect);
    r8 = DYCallSDK(CGRectGetMaxX, r7, paperPathInRect);
    r9 = DYCallSDK(CGRectGetMaxX, r8, paperPathInRect);
    r10 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), paperPathInRect, v3);
    r11 = DYCallSDK(CGRectGetMaxX, r10, paperPathInRect);
    r12 = DYCallSDK(CGRectGetMaxY, r11, paperPathInRect);
    r13 = DYMsg(r1, @selector(addLineToPoint:), paperPathInRect);
    r14 = DYCallSDK(CGRectGetMaxX, r13, paperPathInRect);
    r15 = DYCallSDK(CGRectGetMaxY, r14, paperPathInRect);
    r16 = DYCallSDK(CGRectGetMaxX, r15, paperPathInRect);
    r17 = DYCallSDK(CGRectGetMaxY, r16, paperPathInRect);
    r18 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), paperPathInRect, v3);
    r19 = DYCallSDK(CGRectGetMaxY, r18, paperPathInRect);
    r20 = DYMsg(r1, @selector(addLineToPoint:), paperPathInRect);
    r21 = DYCallSDK(CGRectGetMaxY, r20, paperPathInRect);
    r22 = DYCallSDK(CGRectGetMaxY, r21, paperPathInRect);
    r23 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), paperPathInRect, v3);
    r24 = DYMsg(r1, @selector(addLineToPoint:), paperPathInRect);
    r25 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), paperPathInRect, v3);
    r26 = DYMsg(r1, @selector(closePath));
    return r1;
}

// [0x140934..0x140d60] // Keys: tkks.shadowMorph
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x0, local_0x38;
    DYVal v0, v2, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSLetterPaperView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(paperPathInRect:), v2);
    r4 = DYMsg(self, @selector(layer));
    r5 = DYMsg(r4, @selector(animationForKey:), @"bounds.size");
    if (!r5) goto label_0x1409bc;
    goto label_0x1409e8;

label_0x1409bc: ;
    r6 = DYMsg(self, @selector(layer));
    r7 = DYMsg(r6, @selector(animationForKey:), @"bounds");
    r8 = DYMsg(self, @selector(bounds));
    r9 = DYMsg(self->_glassView, @selector(setFrame:), CGRectMake(1.60807e-314, d1, d2, d3));
    r10 = DYMsg(self, @selector(glassMode));
    r11 = DYMsg(self->_glassView, @selector(setHidden:), @"bounds");
    r12 = DYMsg(self, @selector(bounds));
    r13 = DYMsg(self->_maskLayer, @selector(setFrame:), CGRectMake(1.60807e-314, d1, d2, d3));
    r14 = DYMsg(r3, @selector(CGPath));
    r15 = (DYVal(&local_0x0[0x10]))(&local_0x0, self->_maskLayer, r14);
    r16 = DYMsg(self, @selector(bounds));
    r17 = DYMsg(self->_shapeLayer, @selector(setFrame:), CGRectMake(1.60807e-314, d1, d2, d3));
    r18 = DYMsg(r3, @selector(CGPath));
    r19 = (DYVal(&local_0x0[0x10]))(&local_0x0, self->_shapeLayer, r18);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r18, v3);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x14220c);
    r22 = DYMsg(self, @selector(glassMode));
    if ((r22 & 1)) goto label_0x140b2c;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0x38);
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(self->_shapeLayer, @selector(setFillColor:), r24);
    if ((r22 & 1)) goto label_0x140b48;
    r26 = DYMsg(self, @selector(glassMode));
    if (!r26) goto label_0x140b68;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x140b80;

label_0x140b68: ;
    r28 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(self->_shapeLayer, @selector(setStrokeColor:), r29);
    r31 = DYMsg(self, @selector(glassMode));
    r32 = DYMsg(self, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowOpacity:), r29);
    r34 = DYMsg(self, @selector(bounds));
    r35 = DYMsg(self->_contentView, @selector(setFrame:), CGRectMake(0.1.0f, 0.06.0f, d2, d3));
    r36 = DYMsg(self, @selector(bounds));
    r37 = DYMsg(self->_contentMaskLayer, @selector(setFrame:), CGRectMake(0.1.0f, 0.06.0f, d2, d3));
    r38 = DYMsg(r3, @selector(CGPath));
    r39 = (DYVal(&local_0x0[0x10]))(&local_0x0, self->_contentMaskLayer, r38);
    if (!r7) goto label_0x140d20;
    r40 = DYMsg(self, @selector(layer));
    r41 = DYMsg(r40, @selector(shadowPath));
    if (!r41) goto label_0x140d20;
    r42 = DYMsg(self, @selector(layer));
    r43 = DYMsg(r42, @selector(presentationLayer));
    if (!r43) goto label_0x140c78;
    r44 = DYMsg(r43, @selector(shadowPath));
    if (!r44) goto label_0x140c78;
    r45 = DYMsg(r43, @selector(shadowPath));
    goto label_0x140c94;

label_0x140c78: ;
    r46 = DYMsg(self, @selector(layer));
    r47 = DYMsg(r46, @selector(shadowPath));

label_0x140c94: ;
    r48 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"shadowPath");
    r49 = DYMsg(r48, @selector(setFromValue:), r47);
    r50 = DYMsg(r3, @selector(CGPath));
    r51 = DYMsg(r48, @selector(setToValue:), r50);
    r52 = DYMsg(r7, @selector(duration));
    r53 = DYMsg(r48, @selector(setDuration:), r50);
    r54 = DYMsg(r7, @selector(timingFunction));
    r55 = DYMsg(r48, @selector(setTimingFunction:), r54);
    r56 = DYMsg(self, @selector(layer));
    r57 = DYMsg(r56, @selector(addAnimation:forKey:), r48, @"tkks.shadowMorph");
    r58 = DYMsg(r3, @selector(CGPath));
    r59 = DYMsg(self, @selector(layer));
    r60 = DYMsg(r59, @selector(setShadowPath:), r58);
    return;

label_0x1409e8: ;
label_0x140b2c: ;
label_0x140b48: ;
label_0x140b80: ;
label_0x140d20: ;
    return;
}

// [0x140d60..0x141aa4]
- (void)rebuild {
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
    DYVal r161, r162, r163, r164, r165, r166;
    DYVal local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v3, v8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, self->_rowsView, r1);
    if (!(r2 & 1)) goto label_0x140da4;
    r3 = DYMsg(self->_rowsView, @selector(contentOffset));

label_0x140da4: ;
    self->_savedScrollOffsetY = d1;
    r4 = DYMsg(self->_contentView, @selector(subviews));
    r5 = DYMsg(r4, @selector(copy));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (!r6) goto label_0x140e18;

label_0x140de8: ;
    if ((*DYVal(v8)) == 0) goto label_0x140df8;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x140df8: ;
    r8 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r6) goto label_0x140dec;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (r9) goto label_0x140de8;
    r10 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x140e38;
    r11 = DYMsg(self, @selector(bounds));
    goto label_0x140e40;

label_0x140e38: ;

label_0x140e40: ;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r13 = DYMsg(r12, @selector(colorWithAlphaComponent:), v2);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r15 = DYMsg(r14, @selector(colorWithAlphaComponent:), v2);
    r16 = DYMsg(self, @selector(group));
    r17 = DYMsg(r16, @selector(name));
    r18 = hook_or_fn_0x141f24(r17, r13);
    r19 = DYMsg(r18, @selector(sizeThatFits:), v2);
    r20 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 12, d2, 26));
    r21 = DYMsg(r20, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerRadius:), 13);
    r23 = DYMsg(r20, @selector(layer));
    r24 = DYMsg(r23, @selector(setBorderWidth:), 1);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r26 = DYMsg(r25, @selector(CGColor));
    r27 = DYMsg(r20, @selector(layer));
    r28 = DYMsg(r27, @selector(setBorderColor:), r26);
    r29 = DYMsg(r18, @selector(setFrame:), CGRectMake(11, 3, (d8 + -22), 20));
    r30 = DYMsg(r20, @selector(addSubview:), r18);
    r31 = DYMsg(self->_contentView, @selector(addSubview:), r20);
    r32 = DYMsg(self, @selector(group));
    r33 = DYMsg(r32, @selector(items));
    r34 = DYMsg(r33, @selector(count));
    r35 = DYMsg(self, @selector(group));
    r36 = DYMsg(r35, @selector(items));
    r37 = DYMsg(r36, @selector(count));
    if (r37 ls ((r34 < 4) ? DYVal(r34 ) : DYVal(4))) goto label_0x1410e4;
    r38 = DYMsg(self, @selector(group));
    r39 = DYMsg(r38, @selector(items));
    r40 = DYMsg(r39, @selector(count));
    r41 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"+%lu");
    r42 = hook_or_fn_0x141f24(r41, r15, @"+%lu");
    r43 = DYMsg(r42, @selector(sizeThatFits:), @"+%lu");
    goto label_0x1410e8;

label_0x1410e4: ;

label_0x1410e8: ;

label_0x141108: ;
    if (((r34 < 4) ? DYVal(r34 ) : DYVal(4)) == 0) goto label_0x1411dc;
    r44 = DYMsg(self, @selector(group));
    r45 = DYMsg(r44, @selector(items));
    r46 = DYMsg(r45, @selector(objectAtIndexedSubscript:), 0);
    r47 = hook_or_fn_0x141f94(r46, 0);
    r48 = DYMsg(r47, @selector(setFrame:), CGRectMake(26, 12, 26, 26));
    r49 = DYMsg(r47, @selector(layer));
    r50 = DYMsg(r49, @selector(setBorderWidth:), 1.5);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r52 = DYMsg(r51, @selector(CGColor));
    r53 = DYMsg(r47, @selector(layer));
    r54 = DYMsg(r53, @selector(setBorderColor:), r52);
    r55 = DYMsg(self->_contentView, @selector(addSubview:), r47);
    goto label_0x141108;

label_0x1411dc: ;
    if (!0) goto label_0x141208;
    r56 = DYMsg(0, @selector(setFrame:), CGRectMake((d12 + 6), 15, (d11 + -6), 20));
    r57 = DYMsg(self->_contentView, @selector(addSubview:), 0);

label_0x141208: ;
    r58 = DYMsg(self, @selector(group));
    r59 = DYMsg(r58, @selector(unread));
    if (r59 < 1) goto label_0x141354;
    r60 = DYMsg(self, @selector(group));
    r61 = DYMsg(r60, @selector(unread));
    if (r61 > 0x63) goto label_0x141298;
    r62 = DYMsg(self, @selector(group));
    r63 = DYMsg(r62, @selector(unread));
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x1412a0;

label_0x141298: ;
    r65 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r66 = hook_or_fn_0x141f24(@"99+", r65);
    r67 = DYMsg(r66, @selector(setTextAlignment:), 1);
    r68 = DYMsg(r66, @selector(sizeThatFits:), 1);
    r69 = DYMsg(r66, @selector(setFrame:), CGRectMake(((d9 - d2) + -6), 17, d2, 16));
    r70 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r71 = DYMsg(r66, @selector(setBackgroundColor:), r70);
    r72 = DYMsg(r66, @selector(setClipsToBounds:), 1);
    r73 = DYMsg(r66, @selector(layer));
    r74 = DYMsg(r73, @selector(setCornerRadius:), 8);
    r75 = DYMsg(self->_contentView, @selector(addSubview:), r66);

label_0x141354: ;
    r76 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r77 = DYMsg(self, @selector(shrunk));
    r78 = DYMsg(r76, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r79 = DYMsg(r76, @selector(addTarget:action:forControlEvents:), self, @selector(paperPressDown), 1);
    r80 = DYMsg(r76, @selector(addTarget:action:forControlEvents:), self, @selector(paperPressUp), 448);
    r81 = DYMsg(r76, @selector(addTarget:action:forControlEvents:), self, @selector(headerTapped), 64);
    r82 = DYMsg(self->_contentView, @selector(addSubview:), r76);
    r83 = DYMsg(self, @selector(shrunk));
    if (!r83) goto label_0x1413f8;
    self->_rowsView = 0;
    goto label_0x141a78;

label_0x1413f8: ;
    r84 = DYMsg(self, @selector(expanded));
    if (!r84) goto label_0x14151c;
    r85 = DYMsg(self, @selector(group));
    r86 = DYMsg(r85, @selector(items));
    r87 = DYMsg(r86, @selector(count));
    if (r87 < 2) goto label_0x14151c;
    r88 = DYMsg(self, @selector(paperHeight));
    r89 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 46, d2, ((d0 + -46) + -6)));
    r90 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r91 = DYMsg(r89, @selector(setBackgroundColor:), r90);
    r92 = DYMsg(r89, @selector(setShowsVerticalScrollIndicator:), 1);
    r93 = DYMsg(r89, @selector(setIndicatorStyle:), 0);
    r94 = DYMsg(r89, @selector(setAlwaysBounceVertical:), 1);
    r95 = DYMsg(self, @selector(group));
    r96 = DYMsg(r95, @selector(items));
    r97 = DYMsg(r96, @selector(count));
    r98 = DYMsg(r89, @selector(setContentSize:), 1);
    r99 = DYMsg(r89, @selector(contentSize));
    r100 = DYMsg(r89, @selector(bounds));
    r101 = DYMsg(r89, @selector(setContentOffset:), 1);
    self->_rowsView = r89;
    goto label_0x141560;

label_0x14151c: ;
    self->_savedScrollOffsetY = 0;
    r102 = DYMsg(self, @selector(paperHeight));
    r103 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 46, d2, (d0 + -46)));
    self->_rowsView = r103;
    r104 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r105 = DYMsg(self->_rowsView, @selector(setBackgroundColor:), r104);
    r106 = DYMsg(self->_contentView, @selector(addSubview:), self->_rowsView);
    r107 = DYMsg(self, @selector(visibleRowCount));

label_0x1415e8: ;
    if (r107 == 0) goto label_0x141984;
    r108 = DYMsg(self, @selector(group));
    r109 = DYMsg(r108, @selector(items));
    r110 = DYMsg(r109, @selector(objectAtIndexedSubscript:), 0);
    r111 = hook_or_fn_0x141f94(r110, 0);
    r112 = DYMsg(r111, @selector(setFrame:), CGRectMake(16, ((d0 * 54) + 6), d2, d3));
    r113 = DYMsg(self->_rowsView, @selector(addSubview:), r111);
    r114 = DYMsg(r110, @selector(title));
    r115 = hook_or_fn_0x141f24(((r114 == 0) ? DYVal(@"" ) : DYVal(r114)), r13, r111);
    r116 = DYMsg(r115, @selector(setFrame:), CGRectMake(7, ((d0 * 54) + 7), d2, 20));
    r117 = DYMsg(self->_rowsView, @selector(addSubview:), r115);
    r118 = DYMsg(r110, @selector(subtitle));
    r119 = hook_or_fn_0x141f24(((r118 == 0) ? DYVal(@"" ) : DYVal(r118)), r15, r115);
    r120 = DYMsg(r119, @selector(setFrame:), CGRectMake(29, ((d0 * 54) + 29), d2, 17));
    r121 = DYMsg(self->_rowsView, @selector(addSubview:), r119);
    r122 = DYMsg(r110, @selector(timeText));
    r123 = hook_or_fn_0x141f24(((r122 == 0) ? DYVal(@"" ) : DYVal(r122)), r15, r119);
    r124 = DYMsg(r123, @selector(setTextAlignment:), 2);
    r125 = DYMsg(r123, @selector(setFrame:), CGRectMake(8, ((d0 * 54) + 8), 52, 16));
    r126 = DYMsg(self->_rowsView, @selector(addSubview:), r123);
    r127 = DYMsg(r110, @selector(hasUnreadDot));
    r128 = DYMsg(r110, @selector(unreadCount));
    if (!((r122 > 0) ? DYVal(r128 ) : DYVal(r127))) goto label_0x141884;
    if (r128 > 0x63) goto label_0x1417d0;
    r129 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");

label_0x1417d0: ;
    r130 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r131 = hook_or_fn_0x141f24(r129, r130);
    r132 = DYMsg(r131, @selector(setTextAlignment:), 1);
    r133 = DYMsg(r131, @selector(sizeThatFits:), 1);
    r134 = DYMsg(r131, @selector(setFrame:), CGRectMake(((44 + 8) - d2), (d13 + 27), d2, 16));
    r135 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r136 = DYMsg(r131, @selector(setBackgroundColor:), r135);
    r137 = DYMsg(r131, @selector(setClipsToBounds:), 1);
    r138 = DYMsg(r131, @selector(layer));
    r139 = DYMsg(r138, @selector(setCornerRadius:), 8);
    r140 = DYMsg(self->_rowsView, @selector(addSubview:), r131);

label_0x141884: ;
    if (!0) goto label_0x1418e4;
    r141 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(68, d1, d2, 0.5));
    r142 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r143 = DYMsg(r142, @selector(colorWithAlphaComponent:), v2);
    r144 = DYMsg(r141, @selector(setBackgroundColor:), r143);
    r145 = DYMsg(self->_rowsView, @selector(addSubview:), r141);

label_0x1418e4: ;
    r146 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r147 = DYMsg(r146, @selector(setFrame:), CGRectMake(0.0, d1, d2, 54));
    r148 = DYMsg(r146, @selector(setTag:), 0);
    r149 = DYMsg(r146, @selector(addTarget:action:forControlEvents:), self, v3, 64);
    r150 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, v3);
    r151 = DYMsg(r150, @selector(setMinimumPressDuration:), self);
    r152 = DYMsg(r150, @selector(setCancelsTouchesInView:), 1);
    r153 = DYMsg(r146, @selector(addGestureRecognizer:), r150);
    r154 = DYMsg(self->_rowsView, @selector(addSubview:), r146);
    goto label_0x1415e8;
    r155 = DYMsg(self, @selector(expanded));
    if (!(r155 & 1)) goto label_0x141a78;
    r156 = DYMsg(self, @selector(group));
    r157 = DYMsg(r156, @selector(items));
    r158 = DYMsg(r157, @selector(count));
    if (r158 < 9) goto label_0x141a78;
    r159 = DYMsg(self, @selector(group));
    r160 = DYMsg(r159, @selector(items));
    r161 = DYMsg(r160, @selector(count));
    r162 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"共 %lu 个会话");
    r163 = hook_or_fn_0x141f24(r162, r15, @"共 %lu 个会话");
    r164 = DYMsg(r163, @selector(setTextAlignment:), 1);
    r165 = DYMsg(r163, @selector(setFrame:), CGRectMake(0.0, 54, -2, 18));
    r166 = DYMsg(self->_rowsView, @selector(addSubview:), r163);
    goto label_0x1413ec;
    if (stack_chk_guard != 0x404b000000000000) goto label_0x141aa0;
    return;

label_0x141aa0: ;

label_0x140dec: ;
label_0x140e18: ;
label_0x1412a0: ;
label_0x1413ec: ;
label_0x141560: ;
label_0x141984: ;
label_0x141a78: ;
    return;
}

// [0x141aa4..0x141acc]
- (id)rowsView {
    return self->_rowsView;
}

// [0x141acc..0x141b28]
- (void)paperPressDown {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, objc_getClass("UIView"));
    return;
}

// [0x141b28..0x141b84]
- (void)paperPressUp {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, objc_getClass("UIView"));
    return;
}

// [0x141b84..0x141bd0]
- (void)headerTapped {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapHeader));
    if (!r1) goto label_0x141bc8;
    r2 = DYMsg(self, @selector(onTapHeader));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x141bc8: ;
    return;
}

// [0x141bd0..0x141cb0]
- (void)rowTapped:(id)rowTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(rowTapped, @selector(tag));
    if (((r1 >> 63) & 1)) goto label_0x141ca4;
    r2 = DYMsg(rowTapped, @selector(tag));
    r3 = DYMsg(self, @selector(group));
    r4 = DYMsg(r3, @selector(items));
    r5 = DYMsg(r4, @selector(count));
    if (r2 >= r5) goto label_0x141ca4;
    r6 = DYMsg(self, @selector(onTapItem));
    if (!r6) goto label_0x141ca4;
    r7 = DYMsg(self, @selector(onTapItem));
    r8 = DYMsg(self, @selector(group));
    r9 = DYMsg(r8, @selector(items));
    r10 = DYMsg(rowTapped, @selector(tag));
    r11 = DYMsg(r9, @selector(objectAtIndexedSubscript:), r10);
    r12 = (r7[0x10])(r7, r11, r10);

label_0x141ca4: ;
    return;
}

// [0x141cb0..0x141dc4]
- (void)rowLongPressed:(id)rowLongPressed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(rowLongPressed, @selector(state));
    if (r1 != 1) goto label_0x141db8;
    r2 = DYMsg(rowLongPressed, @selector(view));
    r3 = DYMsg(r2, @selector(tag));
    if (((r3 >> 63) & 1)) goto label_0x141db4;
    r4 = DYMsg(self, @selector(group));
    r5 = DYMsg(r4, @selector(items));
    r6 = DYMsg(r5, @selector(count));
    if (r3 >= r6) goto label_0x141db4;
    r7 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r8 = DYMsg(r7, @selector(impactOccurred));
    r9 = DYMsg(self, @selector(onLongPressItem));
    if (!r9) goto label_0x141db0;
    r10 = DYMsg(self, @selector(onLongPressItem));
    r11 = DYMsg(self, @selector(group));
    r12 = DYMsg(r11, @selector(items));
    r13 = DYMsg(r12, @selector(objectAtIndexedSubscript:), r3);
    r14 = DYMsg(rowLongPressed, @selector(locationInView:), r2);
    r15 = (r10[0x10])(r10, r13, r2);

label_0x141db8: ;
    return;

label_0x141db0: ;
label_0x141db4: ;
    return;
}

// [0x141dc4..0x141dd0]
- (id)group {
    return self->_group;
}

// [0x141dd0..0x141dfc]
- (void)setGroup:(id)group {
    self->_group = group;
    return;
}

// [0x141dfc..0x141e08]
- (BOOL)expanded {
    return self->_expanded;
}

// [0x141e08..0x141e14]
- (void)setExpanded:(BOOL)expanded {
    self->_expanded = expanded;
    return;
}

// [0x141e14..0x141e20]
- (BOOL)shrunk {
    return self->_shrunk;
}

// [0x141e20..0x141e2c]
- (void)setShrunk:(BOOL)shrunk {
    self->_shrunk = shrunk;
    return;
}

// [0x141e2c..0x141e38]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x141e38..0x141e44]
- (void)setGlassMode:(BOOL)glassMode {
    self->_glassMode = glassMode;
    return;
}

// [0x141e44..0x141e50]
- (id /* block */)onTapHeader {
    return self->_onTapHeader;
}

// [0x141e50..0x141e5c]
- (void)setOnTapHeader:(id /* block */)onTapHeader {
    self->_onTapHeader = onTapHeader;
    return;
}

// [0x141e5c..0x141e68]
- (id /* block */)onTapItem {
    return self->_onTapItem;
}

// [0x141e68..0x141e74]
- (void)setOnTapItem:(id /* block */)onTapItem {
    self->_onTapItem = onTapItem;
    return;
}

// [0x141e74..0x141e80]
- (id /* block */)onLongPressItem {
    return self->_onLongPressItem;
}

// [0x141e80..0x141e8c]
- (void)setOnLongPressItem:(id /* block */)onLongPressItem {
    self->_onLongPressItem = onLongPressItem;
    return;
}


@end
