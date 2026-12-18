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
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x141ef4..0x141f24]
DYVal hook_or_fn_0x141ef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x141f24..0x141f94] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x141f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [[UILabel alloc] init];
    r2 = [(id)r1 setText:arg0];
    r3 = [UIFont systemFontOfSize:arg0 weight:arg3];
    r4 = [(id)r1 setFont:r3];
    r5 = [(id)r1 setTextColor:arg1];
    r6 = [(id)r1 setLineBreakMode:4];
    return r1;
}

// [0x141f94..0x142078] // Refs: TKKSImageLoader, UIColor, UIImageView
DYVal hook_or_fn_0x141f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d2 = 0.0, d3 = 0.0;
    r1 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r2 = [(id)r1 setContentMode:2];
    r3 = [(id)r1 setClipsToBounds:1];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:0.5];
    r6 = [UIColor colorWithWhite:1 alpha:arg3];
    r7 = [(id)r1 setBackgroundColor:r6];
    r8 = [TKKSImageLoader shared];
    r9 = [(id)arg0 avatarURL];
    r10 = [(id)arg0 placeholderAvatar];
    r11 = [(id)arg0 title];
    r12 = [(id)r8 loadURL:r9 placeholder:r10 title:r11 intoImageView:r1];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x140698;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [[TKKSGlassCardView alloc] initWithCornerRadius:r2 tintAlpha:v3];
    r1->_glassView = r4;
    r5 = [r1->_glassView setPrefersClearGlass:1];
    r6 = [r1->_glassView setUsesUntintedClearGlass:1];
    r7 = [r1->_glassView setInteractiveGlass:1];
    r8 = [r1->_glassView setUserInteractionEnabled:0];
    r9 = CAShapeLayer.layer;
    r1->_maskLayer = r9;
    r10 = [r1->_glassView layer];
    r11 = [(id)r10 setMask:r1->_maskLayer];
    r12 = [(id)r1 addSubview:r1->_glassView];
    r13 = CAShapeLayer.layer;
    r1->_shapeLayer = r13;
    r14 = [r1->_shapeLayer setLineWidth:r1->_glassView];
    r15 = [(id)r1 layer];
    r16 = [(id)r15 addSublayer:r1->_shapeLayer];
    r17 = [[UIView alloc] init];
    r1->_contentView = r17;
    r18 = [UIColor clearColor];
    r19 = [r1->_contentView setBackgroundColor:r18];
    r20 = CAShapeLayer.layer;
    r1->_contentMaskLayer = r20;
    r21 = [r1->_contentView layer];
    r22 = [(id)r21 setMask:r1->_contentMaskLayer];
    r23 = [(id)r1 addSubview:r1->_contentView];
    r24 = [UIColor blackColor];
    r25 = [(id)r24 CGColor];
    r26 = [(id)r1 layer];
    r27 = [(id)r26 setShadowColor:r25];
    r28 = [(id)r1 layer];
    r29 = [(id)r28 setShadowOpacity:r25];
    r30 = [(id)r1 layer];
    r31 = [(id)r30 setShadowRadius:r25];
    r32 = [(id)r1 layer];
    r33 = [(id)r32 setShadowOffset:r25];

label_0x140698: ;
    return r1;
}

// [0x1406a4..0x140700]
- (NSUInteger)visibleRowCount {
    DYVal r1, r2, r3, r4;
    r1 = [self expanded];
    r2 = [self group];
    r3 = [(id)r2 items];
    r4 = [(id)r3 count];
    return ((r1 != 0) ? r4 : (r4 != 0));
}

// [0x140700..0x14078c]
- (double)paperHeight {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    r1 = [self shrunk];
    if (!(r1 & 1)) goto label_0x140724;
    goto label_0x140784;
    r2 = [self expanded];
    if (!r2) goto label_0x140768;
    r3 = [self group];
    r4 = [(id)r3 items];
    r5 = [(id)r4 count];
    goto label_0x140770;

label_0x140768: ;
    r6 = [(id)r3 visibleRowCount];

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
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:paperPathInRect];
    r3 = [(id)r1 addLineToPoint:paperPathInRect];
    r4 = DY_SDK_CALL(CGRectGetMidX, r3, paperPathInRect);
    r5 = [(id)r1 addQuadCurveToPoint:paperPathInRect controlPoint:v3];
    r6 = DY_SDK_CALL(CGRectGetMaxX, r5, paperPathInRect);
    r7 = [(id)r1 addLineToPoint:paperPathInRect];
    r8 = DY_SDK_CALL(CGRectGetMaxX, r7, paperPathInRect);
    r9 = DY_SDK_CALL(CGRectGetMaxX, r8, paperPathInRect);
    r10 = [(id)r1 addQuadCurveToPoint:paperPathInRect controlPoint:v3];
    r11 = DY_SDK_CALL(CGRectGetMaxX, r10, paperPathInRect);
    r12 = DY_SDK_CALL(CGRectGetMaxY, r11, paperPathInRect);
    r13 = [(id)r1 addLineToPoint:paperPathInRect];
    r14 = DY_SDK_CALL(CGRectGetMaxX, r13, paperPathInRect);
    r15 = DY_SDK_CALL(CGRectGetMaxY, r14, paperPathInRect);
    r16 = DY_SDK_CALL(CGRectGetMaxX, r15, paperPathInRect);
    r17 = DY_SDK_CALL(CGRectGetMaxY, r16, paperPathInRect);
    r18 = [(id)r1 addQuadCurveToPoint:paperPathInRect controlPoint:v3];
    r19 = DY_SDK_CALL(CGRectGetMaxY, r18, paperPathInRect);
    r20 = [(id)r1 addLineToPoint:paperPathInRect];
    r21 = DY_SDK_CALL(CGRectGetMaxY, r20, paperPathInRect);
    r22 = DY_SDK_CALL(CGRectGetMaxY, r21, paperPathInRect);
    r23 = [(id)r1 addQuadCurveToPoint:paperPathInRect controlPoint:v3];
    r24 = [(id)r1 addLineToPoint:paperPathInRect];
    r25 = [(id)r1 addQuadCurveToPoint:paperPathInRect controlPoint:v3];
    r26 = [(id)r1 closePath];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self paperPathInRect:v2];
    r4 = [self layer];
    r5 = [(id)r4 animationForKey:@"bounds.size"];
    if (!r5) goto label_0x1409bc;
    goto label_0x1409e8;

label_0x1409bc: ;
    r6 = [self layer];
    r7 = [(id)r6 animationForKey:@"bounds"];
    r8 = [self bounds];
    r9 = [self->_glassView setFrame:CGRectMake(1.60807e-314, d1, d2, d3)];
    r10 = [self glassMode];
    r11 = [self->_glassView setHidden:@"bounds"];
    r12 = [self bounds];
    r13 = [self->_maskLayer setFrame:CGRectMake(1.60807e-314, d1, d2, d3)];
    r14 = [(id)r3 CGPath];
    r15 = (&local_0x0[0x10])(&local_0x0, self->_maskLayer, r14);
    r16 = [self bounds];
    r17 = [self->_shapeLayer setFrame:CGRectMake(1.60807e-314, d1, d2, d3)];
    r18 = [(id)r3 CGPath];
    r19 = (&local_0x0[0x10])(&local_0x0, self->_shapeLayer, r18);
    r20 = [UIColor colorWithWhite:r18 alpha:v3];
    r21 = [UIColor colorWithDynamicProvider:__global_block_0x14220c];
    r22 = [self glassMode];
    if ((r22 & 1)) goto label_0x140b2c;
    r23 = [UIColor colorWithDynamicProvider:&local_0x38];
    r24 = [(id)r23 CGColor];
    r25 = [self->_shapeLayer setFillColor:r24];
    if ((r22 & 1)) goto label_0x140b48;
    r26 = [self glassMode];
    if (!r26) goto label_0x140b68;
    r27 = [UIColor clearColor];
    goto label_0x140b80;

label_0x140b68: ;
    r28 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r29 = [(id)r28 CGColor];
    r30 = [self->_shapeLayer setStrokeColor:r29];
    r31 = [self glassMode];
    r32 = [self layer];
    r33 = [(id)r32 setShadowOpacity:r29];
    r34 = [self bounds];
    r35 = [self->_contentView setFrame:CGRectMake(0.1f, 0.06f, d2, d3)];
    r36 = [self bounds];
    r37 = [self->_contentMaskLayer setFrame:CGRectMake(0.1f, 0.06f, d2, d3)];
    r38 = [(id)r3 CGPath];
    r39 = (&local_0x0[0x10])(&local_0x0, self->_contentMaskLayer, r38);
    if (!r7) goto label_0x140d20;
    r40 = [self layer];
    r41 = [(id)r40 shadowPath];
    if (!r41) goto label_0x140d20;
    r42 = [self layer];
    r43 = [(id)r42 presentationLayer];
    if (!r43) goto label_0x140c78;
    r44 = [(id)r43 shadowPath];
    if (!r44) goto label_0x140c78;
    r45 = [(id)r43 shadowPath];
    goto label_0x140c94;

label_0x140c78: ;
    r46 = [self layer];
    r47 = [(id)r46 shadowPath];

label_0x140c94: ;
    r48 = [CABasicAnimation animationWithKeyPath:@"shadowPath"];
    r49 = [(id)r48 setFromValue:r47];
    r50 = [(id)r3 CGPath];
    r51 = [(id)r48 setToValue:r50];
    r52 = [(id)r7 duration];
    r53 = [(id)r48 setDuration:r50];
    r54 = [(id)r7 timingFunction];
    r55 = [(id)r48 setTimingFunction:r54];
    r56 = [self layer];
    r57 = [(id)r56 addAnimation:r48 forKey:@"tkks.shadowMorph"];
    r58 = [(id)r3 CGPath];
    r59 = [self layer];
    r60 = [(id)r59 setShadowPath:r58];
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
    r1 = [UIScrollView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, self->_rowsView, r1);
    if (!(r2 & 1)) goto label_0x140da4;
    r3 = [self->_rowsView contentOffset];

label_0x140da4: ;
    self->_savedScrollOffsetY = d1;
    r4 = [self->_contentView subviews];
    r5 = [(id)r4 copy];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r6) goto label_0x140e18;

label_0x140de8: ;
    if ((*v8) == 0) goto label_0x140df8;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x140df8: ;
    r8 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r6) goto label_0x140dec;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r9) goto label_0x140de8;
    r10 = [self bounds];
    if (d2 <= 0.0) goto label_0x140e38;
    r11 = [self bounds];
    goto label_0x140e40;

label_0x140e38: ;

label_0x140e40: ;
    r12 = [UIColor labelColor];
    r13 = [(id)r12 colorWithAlphaComponent:v2];
    r14 = [UIColor labelColor];
    r15 = [(id)r14 colorWithAlphaComponent:v2];
    r16 = [self group];
    r17 = [(id)r16 name];
    r18 = hook_or_fn_0x141f24(r17, r13);
    r19 = [(id)r18 sizeThatFits:v2];
    r20 = [[UIView alloc] initWithFrame:CGRectMake(16, 12, d2, 26)];
    r21 = [(id)r20 layer];
    r22 = [(id)r21 setCornerRadius:13];
    r23 = [(id)r20 layer];
    r24 = [(id)r23 setBorderWidth:1];
    r25 = [UIColor colorWithWhite:v2 alpha:v3];
    r26 = [(id)r25 CGColor];
    r27 = [(id)r20 layer];
    r28 = [(id)r27 setBorderColor:r26];
    r29 = [(id)r18 setFrame:CGRectMake(11, 3, (d8 + -22), 20)];
    r30 = [(id)r20 addSubview:r18];
    r31 = [self->_contentView addSubview:r20];
    r32 = [self group];
    r33 = [(id)r32 items];
    r34 = [(id)r33 count];
    r35 = [self group];
    r36 = [(id)r35 items];
    r37 = [(id)r36 count];
    if (r37 ls ((r34 < 4) ? r34 : 4)) goto label_0x1410e4;
    r38 = [self group];
    r39 = [(id)r38 items];
    r40 = [(id)r39 count];
    r41 = [NSString stringWithFormat:@"+%lu"];
    r42 = hook_or_fn_0x141f24(r41, r15, @"+%lu");
    r43 = [(id)r42 sizeThatFits:@"+%lu"];
    goto label_0x1410e8;

label_0x1410e4: ;

label_0x1410e8: ;

label_0x141108: ;
    if (((r34 < 4) ? r34 : 4) == 0) goto label_0x1411dc;
    r44 = [self group];
    r45 = [(id)r44 items];
    r46 = [(id)r45 objectAtIndexedSubscript:0];
    r47 = hook_or_fn_0x141f94(r46, 0);
    r48 = [(id)r47 setFrame:CGRectMake(26, 12, 26, 26)];
    r49 = [(id)r47 layer];
    r50 = [(id)r49 setBorderWidth:1.5];
    r51 = [UIColor colorWithWhite:0 alpha:v3];
    r52 = [(id)r51 CGColor];
    r53 = [(id)r47 layer];
    r54 = [(id)r53 setBorderColor:r52];
    r55 = [self->_contentView addSubview:r47];
    goto label_0x141108;

label_0x1411dc: ;
    if (!0) goto label_0x141208;
    r56 = [0 setFrame:CGRectMake((d12 + 6), 15, (d11 + -6), 20)];
    r57 = [self->_contentView addSubview:0];

label_0x141208: ;
    r58 = [self group];
    r59 = [(id)r58 unread];
    if (r59 < 1) goto label_0x141354;
    r60 = [self group];
    r61 = [(id)r60 unread];
    if (r61 > 0x63) goto label_0x141298;
    r62 = [self group];
    r63 = [(id)r62 unread];
    r64 = [NSString stringWithFormat:@"%ld"];
    goto label_0x1412a0;

label_0x141298: ;
    r65 = [UIColor whiteColor];
    r66 = hook_or_fn_0x141f24(@"99+", r65);
    r67 = [(id)r66 setTextAlignment:1];
    r68 = [(id)r66 sizeThatFits:1];
    r69 = [(id)r66 setFrame:CGRectMake(((d9 - d2) + -6), 17, d2, 16)];
    r70 = [UIColor systemRedColor];
    r71 = [(id)r66 setBackgroundColor:r70];
    r72 = [(id)r66 setClipsToBounds:1];
    r73 = [(id)r66 layer];
    r74 = [(id)r73 setCornerRadius:8];
    r75 = [self->_contentView addSubview:r66];

label_0x141354: ;
    r76 = [UIButton buttonWithType:0];
    r77 = [self shrunk];
    r78 = [(id)r76 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r79 = [(id)r76 addTarget:self action:@selector(paperPressDown) forControlEvents:1];
    r80 = [(id)r76 addTarget:self action:@selector(paperPressUp) forControlEvents:448];
    r81 = [(id)r76 addTarget:self action:@selector(headerTapped) forControlEvents:64];
    r82 = [self->_contentView addSubview:r76];
    r83 = [self shrunk];
    if (!r83) goto label_0x1413f8;
    self->_rowsView = 0;
    goto label_0x141a78;

label_0x1413f8: ;
    r84 = [self expanded];
    if (!r84) goto label_0x14151c;
    r85 = [self group];
    r86 = [(id)r85 items];
    r87 = [(id)r86 count];
    if (r87 < 2) goto label_0x14151c;
    r88 = [self paperHeight];
    r89 = [[UIScrollView alloc] initWithFrame:CGRectMake(0.0, 46, d2, ((d0 + -46) + -6))];
    r90 = [UIColor clearColor];
    r91 = [(id)r89 setBackgroundColor:r90];
    r92 = [(id)r89 setShowsVerticalScrollIndicator:1];
    r93 = [(id)r89 setIndicatorStyle:0];
    r94 = [(id)r89 setAlwaysBounceVertical:1];
    r95 = [self group];
    r96 = [(id)r95 items];
    r97 = [(id)r96 count];
    r98 = [(id)r89 setContentSize:1];
    r99 = [(id)r89 contentSize];
    r100 = [(id)r89 bounds];
    r101 = [(id)r89 setContentOffset:1];
    self->_rowsView = r89;
    goto label_0x141560;

label_0x14151c: ;
    self->_savedScrollOffsetY = 0;
    r102 = [self paperHeight];
    r103 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 46, d2, (d0 + -46))];
    self->_rowsView = r103;
    r104 = [UIColor clearColor];
    r105 = [self->_rowsView setBackgroundColor:r104];
    r106 = [self->_contentView addSubview:self->_rowsView];
    r107 = [self visibleRowCount];

label_0x1415e8: ;
    if (r107 == 0) goto label_0x141984;
    r108 = [self group];
    r109 = [(id)r108 items];
    r110 = [(id)r109 objectAtIndexedSubscript:0];
    r111 = hook_or_fn_0x141f94(r110, 0);
    r112 = [(id)r111 setFrame:CGRectMake(16, ((d0 * 54) + 6), d2, d3)];
    r113 = [self->_rowsView addSubview:r111];
    r114 = [(id)r110 title];
    r115 = hook_or_fn_0x141f24(((r114 == 0) ? @"" : r114), r13, r111);
    r116 = [(id)r115 setFrame:CGRectMake(7, ((d0 * 54) + 7), d2, 20)];
    r117 = [self->_rowsView addSubview:r115];
    r118 = [(id)r110 subtitle];
    r119 = hook_or_fn_0x141f24(((r118 == 0) ? @"" : r118), r15, r115);
    r120 = [(id)r119 setFrame:CGRectMake(29, ((d0 * 54) + 29), d2, 17)];
    r121 = [self->_rowsView addSubview:r119];
    r122 = [(id)r110 timeText];
    r123 = hook_or_fn_0x141f24(((r122 == 0) ? @"" : r122), r15, r119);
    r124 = [(id)r123 setTextAlignment:2];
    r125 = [(id)r123 setFrame:CGRectMake(8, ((d0 * 54) + 8), 52, 16)];
    r126 = [self->_rowsView addSubview:r123];
    r127 = [(id)r110 hasUnreadDot];
    r128 = [(id)r110 unreadCount];
    if (!((r122 > 0) ? r128 : r127)) goto label_0x141884;
    if (r128 > 0x63) goto label_0x1417d0;
    r129 = [NSString stringWithFormat:@"%ld"];

label_0x1417d0: ;
    r130 = [UIColor whiteColor];
    r131 = hook_or_fn_0x141f24(r129, r130);
    r132 = [(id)r131 setTextAlignment:1];
    r133 = [(id)r131 sizeThatFits:1];
    r134 = [(id)r131 setFrame:CGRectMake(((44 + 8) - d2), (d13 + 27), d2, 16)];
    r135 = [UIColor systemRedColor];
    r136 = [(id)r131 setBackgroundColor:r135];
    r137 = [(id)r131 setClipsToBounds:1];
    r138 = [(id)r131 layer];
    r139 = [(id)r138 setCornerRadius:8];
    r140 = [self->_rowsView addSubview:r131];

label_0x141884: ;
    if (!0) goto label_0x1418e4;
    r141 = [[UIView alloc] initWithFrame:CGRectMake(68, d1, d2, 0.5)];
    r142 = [UIColor labelColor];
    r143 = [(id)r142 colorWithAlphaComponent:v2];
    r144 = [(id)r141 setBackgroundColor:r143];
    r145 = [self->_rowsView addSubview:r141];

label_0x1418e4: ;
    r146 = [UIButton buttonWithType:0];
    r147 = [(id)r146 setFrame:CGRectMake(0.0, d1, d2, 54)];
    r148 = [(id)r146 setTag:0];
    r149 = [(id)r146 addTarget:self action:v3 forControlEvents:64];
    r150 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:v3];
    r151 = [(id)r150 setMinimumPressDuration:self];
    r152 = [(id)r150 setCancelsTouchesInView:1];
    r153 = [(id)r146 addGestureRecognizer:r150];
    r154 = [self->_rowsView addSubview:r146];
    goto label_0x1415e8;
    r155 = [self expanded];
    if (!(r155 & 1)) goto label_0x141a78;
    r156 = [self group];
    r157 = [(id)r156 items];
    r158 = [(id)r157 count];
    if (r158 < 9) goto label_0x141a78;
    r159 = [self group];
    r160 = [(id)r159 items];
    r161 = [(id)r160 count];
    r162 = [NSString stringWithFormat:@"共 %lu 个会话"];
    r163 = hook_or_fn_0x141f24(r162, r15, @"共 %lu 个会话");
    r164 = [(id)r163 setTextAlignment:1];
    r165 = [(id)r163 setFrame:CGRectMake(0.0, 54, -2, 18)];
    r166 = [self->_rowsView addSubview:r163];
    goto label_0x1413ec;
    if ((*stack_chk_guard) != 0x404b000000000000) goto label_0x141aa0;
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
    r1 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:UIView];
    return;
}

// [0x141b28..0x141b84]
- (void)paperPressUp {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:UIView];
    return;
}

// [0x141b84..0x141bd0]
- (void)headerTapped {
    DYVal r1, r2;
    r1 = [self onTapHeader];
    if (!r1) goto label_0x141bc8;
    r2 = [self onTapHeader];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x141bc8: ;
    return;
}

// [0x141bd0..0x141cb0]
- (void)rowTapped:(id)rowTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [rowTapped tag];
    if (((r1 >> 63) & 1)) goto label_0x141ca4;
    r2 = [rowTapped tag];
    r3 = [self group];
    r4 = [(id)r3 items];
    r5 = [(id)r4 count];
    if (r2 >= r5) goto label_0x141ca4;
    r6 = [self onTapItem];
    if (!r6) goto label_0x141ca4;
    r7 = [self onTapItem];
    r8 = [self group];
    r9 = [(id)r8 items];
    r10 = [rowTapped tag];
    r11 = [(id)r9 objectAtIndexedSubscript:r10];
    r12 = (r7[0x10])(r7, r11, r10);

label_0x141ca4: ;
    return;
}

// [0x141cb0..0x141dc4]
- (void)rowLongPressed:(id)rowLongPressed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [rowLongPressed state];
    if (r1 != 1) goto label_0x141db8;
    r2 = rowLongPressed.view;
    r3 = [(id)r2 tag];
    if (((r3 >> 63) & 1)) goto label_0x141db4;
    r4 = [self group];
    r5 = [(id)r4 items];
    r6 = [(id)r5 count];
    if (r3 >= r6) goto label_0x141db4;
    r7 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r8 = [(id)r7 impactOccurred];
    r9 = [self onLongPressItem];
    if (!r9) goto label_0x141db0;
    r10 = [self onLongPressItem];
    r11 = [self group];
    r12 = [(id)r11 items];
    r13 = [(id)r12 objectAtIndexedSubscript:r3];
    r14 = [rowLongPressed locationInView:r2];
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

// [0x141e8c..0x141ed8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
