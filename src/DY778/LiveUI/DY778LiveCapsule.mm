// ============================================================================
//  DY778LiveCapsule.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveCapsule : UIView
//  Layout    : Binary Class @ 0x886060 | Instance Size: 40 bytes
//  Members   : 5 ivars, 5 properties, 16 methods, 2 helper/hook funcs
//  Pref Keys : DYInsDanmakuGradientColors
//  Class Refs: NSMethodSignature, NSString, NSUserDefaults, UIColor, UIFont, UIImage, UIImageSymbolConfiguration, UIImageView (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2e1a1c..0x2e1b50] // Refs: NSMethodSignature
DYVal hook_or_fn_0x2e1a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, @selector(initWithRoomID:), arg2, arg3);
    r2 = DY_SDK_CALL(class_getInstanceMethod, arg0, @selector(fetchRoomInfoWithRoomID:completion:), arg2, arg3);
    if (!r1) goto label_0x2e1b44;
    if (!r2) goto label_0x2e1b44;
    r3 = DY_SDK_CALL(method_getTypeEncoding, r1, @selector(fetchRoomInfoWithRoomID:completion:), arg2, arg3);
    r4 = [NSMethodSignature signatureWithObjCTypes:r3];
    r5 = DY_SDK_CALL(method_getTypeEncoding, r2, @selector(fetchRoomInfoWithRoomID:completion:), r3, arg3);
    r6 = [NSMethodSignature signatureWithObjCTypes:r5];
    r7 = [(id)r4 numberOfArguments];
    if (r7 != 3) goto label_0x2e1b38;
    r8 = [(id)r4 methodReturnType];
    if ((*r8) != 64) goto label_0x2e1b38;
    if (r8[0x1]) goto label_0x2e1b38;
    r9 = [(id)r4 getArgumentTypeAtIndex:2];
    if ((*r9) != 64) goto label_0x2e1b38;
    if (r9[0x1]) goto label_0x2e1b38;
    r10 = [(id)r6 numberOfArguments];
    if (r10 != 4) goto label_0x2e1b38;
    r11 = [(id)r6 methodReturnType];
    if ((*r11) != 0x76) goto label_0x2e1b38;
    if (r11[0x1]) goto label_0x2e1b38;
    r12 = [(id)r6 getArgumentTypeAtIndex:2];
    if ((*r12) != 64) goto label_0x2e1b38;
    if (r12[0x1]) goto label_0x2e1b38;
    r13 = [(id)r6 getArgumentTypeAtIndex:3];
    if ((*r13) != 64) goto label_0x2e1b38;
    if (r13[0x1] != 63) goto label_0x2e1b38;
    goto label_0x2e1b3c;

label_0x2e1b38: ;

label_0x2e1b44: ;
    return 0;

label_0x2e1b3c: ;
    return (DYVal)DYVal();
}

// [0x2e1bd0..0x2e1d0c] // GlobalBlock struct @ 0x7466b8 | Keys: DYInsDanmakuGradientColors | Refs: NSUserDefaults
DYVal __global_block_invoke_0x2e1bd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x38;
    DYVal v30;
    r1 = hook_or_fn_0x2e1d0c(v30, arg1, arg2, arg3);
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 stringForKey:@"DYInsDanmakuGradientColors"];
    r4 = hook_or_fn_0x4c010c(@"DYInsDanmakuGradientColors", @"渐变颜色", 26, @"input");
    r5 = [(id)r3 length];
    r6 = [(id)r4 setDetail:((r5 == 0) ? @"默认渐变" : r3)];
    *&local_0x38 = /* weak */ r4;
    r7 = [(id)r4 setCellTappedBlock:&local_0x0];
    r8 = hook_or_fn_0x2e1d60(r4, &local_0x38, &local_0x0, @"input");
    return r4;
    r9 = __Unwind_Resume(r4, &local_0x38, &local_0x0, @"input");
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveCapsule

@implementation DY778LiveCapsule

// [0x2e10f8..0x2e12c4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x2e12b8;
    r1->_appearanceScale = 0x3ff0000000000000;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIColor blackColor];
    r4 = [(id)r3 colorWithAlphaComponent:0];
    r5 = [(id)r1 setBackgroundColor:r4];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setCornerRadius:14];
    r8 = [(id)r1 layer];
    r9 = [(id)r8 setCornerCurve:(*kCACornerCurveContinuous)];
    r10 = [UILabel new];
    r1->_label = r10;
    r11 = [UIColor whiteColor];
    r12 = [r1->_label setTextColor:r11];
    r13 = [UIFont monospacedDigitSystemFontOfSize:r11 weight:v3];
    r14 = [r1->_label setFont:r13];
    r15 = [r1->_label setTextAlignment:1];
    r16 = [r1->_label setNumberOfLines:1];
    r17 = [r1->_label setAdjustsFontSizeToFitWidth:1];
    r18 = [r1->_label setMinimumScaleFactor:1];
    r19 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r20 = [UIImage systemImageNamed:@"person.2.fill" withConfiguration:r19];
    r21 = [[UIImageView alloc] initWithImage:r20];
    r1->_symbol = r21;
    r22 = [UIColor whiteColor];
    r23 = [r1->_symbol setTintColor:r22];
    r24 = [r1->_symbol setContentMode:1];
    r25 = [(id)r1 addSubview:r1->_symbol];
    r26 = [(id)r1 addSubview:r1->_label];
    r27 = [(id)r1 setIsAccessibilityElement:1];

label_0x2e12b8: ;
    return r1;
}

// [0x2e12c4..0x2e1460]
- (void)setAppearanceScale:(double)appearanceScale {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v3, v8;
    double d8 = 0.0;
    if (self->_appearanceScale != d8) goto label_0x2e1314;
    return;

label_0x2e1314: ;
    v0[v8] = d8;
    r1 = [(id)v0 label];
    r2 = [(id)r1 font];
    r3 = [(id)v0 compact];
    if (!(r3 & 1)) goto label_0x2e1350;
    goto label_0x2e138c;

label_0x2e1350: ;
    r4 = [(id)v0 label];
    r5 = [(id)r4 font];
    r6 = [(id)r5 pointSize];

label_0x2e138c: ;
    r7 = [(id)r2 fontWithSize:v2];
    r8 = [(id)v0 label];
    r9 = [(id)r8 setFont:r7];
    if ((r3 & 1)) goto label_0x2e13c4;
    r10 = [(id)v0 clock];
    r11 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r12 = [UIImage systemImageNamed:((r10 != 0) ? @"clock" : @"person.2.fill") withConfiguration:r11];
    r13 = [(id)v0 symbol];
    r14 = [(id)r13 setImage:r12];
    r15 = [(id)v0 invalidateIntrinsicContentSize];
    [(id)v0 setNeedsLayout];
    return;

label_0x2e13c4: ;
    return;
}

// [0x2e1460..0x2e1588]
- (void)setCompact:(BOOL)compact {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0, v2, v3, v8, w2;
    if (self->_compact != compact) goto label_0x2e1478;
    return;

label_0x2e1478: ;
    v0[v8] = w2;
    if (!(v2 & 1)) goto label_0x2e14b8;
    goto label_0x2e14d8;

label_0x2e14b8: ;
    r1 = [(id)v0 appearanceScale];
    r2 = [UIFont monospacedDigitSystemFontOfSize:v2 weight:v3];
    r3 = [(id)v0 label];
    r4 = [(id)r3 setFont:r2];
    r5 = [(id)v0 label];
    r6 = [(id)r5 setMinimumScaleFactor:r2];
    r7 = [(id)v0 symbol];
    r8 = [(id)r7 setHidden:v2];
    r9 = [UIColor blackColor];
    r10 = [(id)r9 colorWithAlphaComponent:v2];
    r11 = [(id)v0 setBackgroundColor:r10];
    r12 = [(id)v0 invalidateIntrinsicContentSize];
    [(id)v0 setNeedsLayout];
    return;

label_0x2e14d8: ;
    return;
}

// [0x2e1588..0x2e1628]
- (void)setViewerCountString:(id)viewerCountString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self label];
    r2 = [(id)r1 text];
    r3 = [(id)r2 isEqualToString:viewerCountString];
    if ((r3 & 1)) goto label_0x2e161c;
    r4 = [self label];
    r5 = [(id)r4 setText:viewerCountString];
    r6 = [NSString stringWithFormat:@"在线人数 %@"];
    r7 = [self setAccessibilityLabel:r6];
    r8 = [self invalidateIntrinsicContentSize];
    r9 = [self setNeedsLayout];

label_0x2e161c: ;
    return;
}

// [0x2e1628..0x2e1750]
- (void)setElapsedString:(id)elapsedString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v3;
    r1 = [self clock];
    if ((r1 & 1)) goto label_0x2e16c8;
    r2 = [self setClock:1];
    r3 = [self appearanceScale];
    r4 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r5 = [UIImage systemImageNamed:@"clock" withConfiguration:r4];
    r6 = [self symbol];
    r7 = [(id)r6 setImage:r5];

label_0x2e16c8: ;
    r8 = [self label];
    r9 = [(id)r8 text];
    r10 = [(id)r9 isEqualToString:elapsedString];
    if ((r10 & 1)) goto label_0x2e1744;
    r11 = [self label];
    r12 = [(id)r11 setText:elapsedString];
    r13 = [NSString stringWithFormat:@"开播时长 %@"];
    r14 = [self setAccessibilityLabel:r13];
    r15 = [self invalidateIntrinsicContentSize];
    r16 = [self setNeedsLayout];

label_0x2e1744: ;
    return;
}

// [0x2e1750..0x2e1840]
- (CGSize)intrinsicContentSize {
    DYVal r1, r2, r3, r4, tmp5;
    DYVal v10, v2;
    double d0 = 0.0, d1 = 0.0;
    r1 = [self appearanceScale];
    r2 = [self label];
    r3 = [(id)r2 sizeThatFits:v2];
    r4 = [self compact];
    if (!r4) goto label_0x2e17b8;
    goto label_0x2e1838;
    tmp5 = ((v10 != 0x7ff0000000000000) ? ((0x5c0000 >= 0) ? 0 : ((v10 - 1) < 4503599627370495)) : (0 + 1));

label_0x2e1838: ;
    return CGSizeMake(d0, d1);

label_0x2e17b8: ;
    return (CGSize)DYVal();
}

// [0x2e1840..0x2e1954]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self compact];
    if (!r2) goto label_0x2e1894;
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectInset, r3, @selector(layoutSubviews));
    goto label_0x2e1908;

label_0x2e1894: ;
    r5 = [self appearanceScale];
    r6 = [self bounds];
    r7 = [self symbol];
    r8 = [(id)r7 setFrame:CGRectMake(12, 0.5, d2, d3)];
    r9 = [self bounds];
    r10 = [self bounds];

label_0x2e1908: ;
    r11 = [self label];
    r12 = [(id)r11 setFrame:CGRectMake(d0, d1, d2, d3)];
    r13 = [self bounds];
    r14 = [self layer];
    r15 = [(id)r14 setCornerRadius:0.5];
    return;
}

// [0x2e1954..0x2e1960]
- (id)label {
    return self->_label;
}

// [0x2e1960..0x2e198c]
- (void)setLabel:(id)label {
    self->_label = label;
    return;
}

// [0x2e198c..0x2e1998]
- (id)symbol {
    return self->_symbol;
}

// [0x2e1998..0x2e19c4]
- (void)setSymbol:(id)symbol {
    self->_symbol = symbol;
    return;
}

// [0x2e19c4..0x2e19d0]
- (BOOL)clock {
    return self->_clock;
}

// [0x2e19d0..0x2e19dc]
- (void)setClock:(BOOL)clock {
    self->_clock = clock;
    return;
}

// [0x2e19dc..0x2e19e8]
- (BOOL)compact {
    return self->_compact;
}

// [0x2e19e8..0x2e19f4]
- (double)appearanceScale {
    return self->_appearanceScale;
}

// [0x2e19f4..0x2e1a1c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
