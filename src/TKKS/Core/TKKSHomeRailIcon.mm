// ============================================================================
//  TKKSHomeRailIcon.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSHomeRailIcon : NSObject
//  Layout    : Binary Class @ 0x880db8 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 12 methods, 8 helper/hook funcs
//  Class Refs: CALayer, NSArray, TKKSGlassCardView, TKKSHomeRailGlyphView, TKKSRuntime, UIImageView, UILabel, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0836f4..0x083734]
DYVal hook_or_fn_0x0836f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 objectForKeyedSubscript:@"id"];
    r2 = [arg0[0x20] containsObject:r1];
    return r1;
}

// [0x083734..0x08378c] // Refs: TKKSGlassCardView
DYVal hook_or_fn_0x083734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:arg2 tintAlpha:arg3];
    r2 = [(id)r1 setCapsuleShape:1];
    r3 = [(id)r1 setPrefersClearGlass:1];
    r4 = [(id)r1 setUserInteractionEnabled:0];
    r5 = [(id)r1 setAccessibilityElementsHidden:1];
    r6 = [(id)r1 setOverrideUserInterfaceStyle:0];
    return r1;
}

// [0x08378c..0x0837e0]
DYVal hook_or_fn_0x08378c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x30;
    r1 = [arg0[0x20] setTransform:&local_0x30];
    r2 = DY_SDK_CALL(CGAffineTransformMakeRotation, r1, arg1, &local_0x30, arg3);
    r3 = [arg0[0x28] channelArrow];
    r4 = [(id)r3 setTransform:&local_0x30];
    return r3;
}

// [0x0837e0..0x08380c]
DYVal hook_or_fn_0x0837e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setUpdatePending:0];
    r2 = [(id)*(arg0 + 0x20) syncTop];
    return *(arg0 + 0x20);
}

// [0x08380c..0x0838b0] // Refs: NSArray, TKKSRuntime, UIView
DYVal hook_or_fn_0x08380c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard;
    r1 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r2 = [TKKSRuntime safeObjectFrom:arg0 selectors:r1];
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg0, r1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0838ac;
    return ((cond != 0) ? r2 : 0);

label_0x0838ac: ;
    return (DYVal)DYVal();
}

// [0x0838b0..0x083938]
DYVal hook_or_fn_0x0838b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;

label_0x0838d0: ;
    if (!arg0) goto label_0x083920;
    if (arg0 == arg1) goto label_0x083920;
    r1 = [(id)arg0 superview];
    if (r1 == arg1) goto label_0x083918;
    r2 = [(id)arg0 superview];
    goto label_0x0838d0;

label_0x083918: ;
    return r2;

label_0x083920: ;
    return (DYVal)DYVal();
}

// [0x083ee8..0x083fb0]
DYVal hook_or_fn_0x083ee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x083f14;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, arg1, v30, arg3);
    if (!(r2 & 1)) goto label_0x083f1c;

label_0x083f14: ;
    goto label_0x083f9c;

label_0x083f2c: ;
    if (arg0 == 0) goto label_0x083f94;
    r3 = [(id)arg0 isHidden];
    if ((r3 & 1)) goto label_0x083f88;
    r4 = [(id)arg0 alpha];
    if (d0 > d8) goto label_0x083f88;
    r5 = [(id)arg0 superview];
    if (r5 == arg1) goto label_0x083f90;
    r6 = [(id)arg0 superview];
    goto label_0x083f2c;

label_0x083f88: ;
    goto label_0x083f94;

label_0x083f90: ;
    return r6;

label_0x083f1c: ;
label_0x083f94: ;
label_0x083f9c: ;
    return (DYVal)DYVal();
}

// [0x083fb0..0x084218] // Refs: UIImageView, UILabel
DYVal hook_or_fn_0x083fb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0;
    if (!arg0) goto label_0x084004;
    if (((arg2 >> 63) & 1)) goto label_0x084004;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x084004;
    r2 = [(id)arg0 alpha];
    if (d0 > 0.05) goto label_0x084004;
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectIsEmpty, r3, arg1, arg2, v30);
    if (!r4) goto label_0x084034;
    if ((*stack_chk_guard) != CGRectNull) goto label_0x084214;
    return v30;
    r5 = [(id)arg0 bounds];
    r6 = [UILabel class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6, arg2, v30);
    if (!(r7 & 1)) goto label_0x084074;
    r8 = [(id)arg0 text];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x0841b4;
    goto label_0x0841d4;
    r10 = [UIImageView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r10, arg2, v30);
    if (!(r11 & 1)) goto label_0x08413c;
    r12 = [(id)arg0 image];
    r13 = [(id)r12 size];
    if (d12 ls 0.0) goto label_0x0841f0;
    if (d13 ls 0.0) goto label_0x0841f0;
    r14 = [(id)arg0 contentMode];
    if (r14 == 1) goto label_0x0840cc;
    r15 = [(id)arg0 contentMode];
    if (r15 != 4) goto label_0x084130;
    r16 = DY_SDK_CALL(CGRectGetWidth, r15, r10, arg2, v30);
    r17 = DY_SDK_CALL(CGRectGetHeight, r16, r10, arg2, v30);
    r18 = [(id)arg0 contentMode];
    r19 = DY_SDK_CALL(CGRectGetMidX, r18, r10, arg2, v30);
    r20 = DY_SDK_CALL(CGRectGetMidY, r19, r10, arg2, v30);

label_0x084130: ;
    goto label_0x084200;
    r21 = [(id)arg0 subviews];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r22) goto label_0x0841ac;

label_0x084160: ;
    if ((*v8) == (*CGRectNull)) goto label_0x084170;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);
    r24 = hook_or_fn_0x083fb0((*v8)[0], arg1, (arg2 - 1));
    r25 = DY_SDK_CALL(CGRectIsNull, r24, arg1, (arg2 - 1));
    if ((r25 & 1)) goto label_0x084198;
    r26 = DY_SDK_CALL(CGRectUnion, r25, arg1, (arg2 - 1));
    if ((0 + 1) < r22) goto label_0x084164;
    r27 = [(id)r21 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r27) goto label_0x084160;

label_0x0841ac: ;
    goto label_0x08420c;

label_0x0841b4: ;
    r28 = [(id)arg0 attributedText];
    r29 = [(id)r28 length];
    if (!r29) goto label_0x0841f0;
    r30 = [(id)arg0 numberOfLines];
    r31 = [(id)arg0 textRectForBounds:r30 limitedToNumberOfLines:v3];
    r32 = DY_SDK_CALL(CGRectIsEmpty, r31, r30);
    if (!r32) goto label_0x0841f8;
    goto label_0x084208;

label_0x0841f8: ;
    r33 = [(id)arg0 convertRect:arg1 toView:v3];

label_0x084208: ;

label_0x08420c: ;
    goto label_0x084008;

label_0x084214: ;

label_0x084004: ;
label_0x084008: ;
label_0x084034: ;
label_0x084074: ;
label_0x0840cc: ;
label_0x08413c: ;
label_0x084164: ;
label_0x084170: ;
label_0x084198: ;
label_0x0841d4: ;
label_0x0841f0: ;
label_0x084200: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSHomeRailIcon

@implementation TKKSHomeRailIcon

// [0x083938..0x083a28]
- (void)restoreGlyph {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self cover];
    if (!r1) goto label_0x083a00;
    r2 = [self maskedImage];
    r3 = [(id)r2 layer];
    r4 = [(id)r3 mask];
    r5 = [self cover];
    if (r4 != r5) goto label_0x083a00;
    r6 = [self sourceMask];
    r7 = [self maskedImage];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 setMask:r6];
    r10 = [self setMaskedImage:0];
    r11 = [self setSourceMask:0];
    [self setCover:0];
    return;

label_0x083a00: ;
    return;
}

// [0x083a28..0x083a5c]
- (void)clearIcon {
    DYVal r1, r2, r3;
    r1 = [self restoreGlyph];
    r2 = [self replacement];
    r3 = [(id)r2 setHidden:1];
    return;
}

// [0x083a5c..0x083e4c]
- (void)replaceGlyph:(id)replaceGlyph inRail:(id)inRail withImage:(id)withImage tint:(id)tint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = replaceGlyph.superview;
    if (!withImage) goto label_0x083ae4;
    if (!r1) goto label_0x083ae4;
    r2 = hook_or_fn_0x083ee8(replaceGlyph, inRail, replaceGlyph, inRail);
    if (!(r2 & 1)) goto label_0x083ae4;
    r3 = hook_or_fn_0x083fb0(replaceGlyph, r1, 0, inRail);
    r4 = hook_or_fn_0x084218(r3, r1, 0, inRail);
    r5 = DY_SDK_CALL(CGRectIsEmpty, r4, r1, 0, inRail);
    if (!r5) goto label_0x083ad8;
    r6 = replaceGlyph.bounds;
    r7 = [replaceGlyph convertRect:r1 toView:inRail];
    r8 = hook_or_fn_0x084218(r7, r1, r1, inRail);
    r9 = DY_SDK_CALL(CGRectIsEmpty, r8, r1, r1, inRail);
    if (!r9) goto label_0x083b08;

label_0x083ae4: ;
    r10 = [self clearIcon];
    return;

label_0x083b08: ;
    r11 = [self maskedImage];
    if (r11 == replaceGlyph) goto label_0x083b2c;
    r12 = [self restoreGlyph];

label_0x083b2c: ;
    r13 = [self cover];
    if (r13) goto label_0x083b64;
    r14 = CALayer.layer;
    r15 = [self setCover:r14];

label_0x083b64: ;
    r16 = replaceGlyph.layer;
    r17 = [(id)r16 mask];
    r18 = [self cover];
    if (r17 == r18) goto label_0x083c10;
    r19 = replaceGlyph.layer;
    r20 = [(id)r19 mask];
    r21 = [self setSourceMask:r20];
    r22 = [self setMaskedImage:replaceGlyph];
    r23 = [self cover];
    r24 = replaceGlyph.layer;
    r25 = [(id)r24 setMask:r23];

label_0x083c10: ;
    r26 = [self replacement];
    if (r26) goto label_0x083c98;
    r27 = [[TKKSHomeRailGlyphView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r28 = [self setReplacement:r27];
    r29 = [self replacement];
    r30 = [(id)r29 setContentMode:1];
    r31 = [self replacement];
    r32 = [(id)r31 setUserInteractionEnabled:0];
    r33 = [self replacement];
    r34 = [(id)r33 setAccessibilityElementsHidden:1];

label_0x083c98: ;
    r35 = [self replacement];
    r36 = [(id)r35 superview];
    if (r36 == r1) goto label_0x083ce4;
    r37 = [self replacement];
    r38 = [(id)r1 insertSubview:r37 aboveSubview:replaceGlyph];

label_0x083ce4: ;
    r39 = [self replacement];
    r40 = [(id)r39 image];
    if (r40 == withImage) goto label_0x083d30;
    r41 = [self replacement];
    r42 = [(id)r41 setImage:withImage];

label_0x083d30: ;
    if (!tint) goto label_0x083d84;
    r43 = [self replacement];
    r44 = [(id)r43 tintColor];
    r45 = [(id)r44 isEqual:tint];
    if ((r45 & 1)) goto label_0x083d84;
    r46 = [self replacement];
    r47 = [(id)r46 setTintColor:tint];

label_0x083d84: ;
    r48 = [self replacement];
    r49 = [(id)r48 frame];
    r50 = DY_SDK_CALL(CGRectEqualToRect, r49);
    if ((r50 & 1)) goto label_0x083dc4;
    r51 = [self replacement];
    r52 = [(id)r51 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x083dc4: ;
    r53 = replaceGlyph.layer;
    r54 = [(id)r53 cornerRadius];
    r55 = [self replacement];
    r56 = [(id)r55 layer];
    r57 = [(id)r56 setCornerRadius:d0];
    r58 = [replaceGlyph clipsToBounds];
    r59 = [self replacement];
    r60 = [(id)r59 setClipsToBounds:r58];
    r61 = [self replacement];
    r62 = [(id)r61 setHidden:0];
    goto label_0x083aec;

label_0x083ad8: ;
label_0x083aec: ;
    return;
}

// [0x083e4c..0x083e50]
- (id)replacement {
    return self->_replacement;
}

// [0x083e50..0x083e6c]
- (void)setReplacement:(id)replacement {
    self->_replacement = replacement;
    return;
}

// [0x083e6c..0x083e80]
- (id)maskedImage {
    return self->_maskedImage;
}

// [0x083e80..0x083e84]
- (void)setMaskedImage:(id)maskedImage {
    self->_maskedImage = maskedImage;
    return;
}

// [0x083e84..0x083e88]
- (id)sourceMask {
    return self->_sourceMask;
}

// [0x083e88..0x083ea4]
- (void)setSourceMask:(id)sourceMask {
    self->_sourceMask = sourceMask;
    return;
}

// [0x083ea4..0x083ea8]
- (id)cover {
    return self->_cover;
}

// [0x083ea8..0x083ec4]
- (void)setCover:(id)cover {
    self->_cover = cover;
    return;
}

// [0x083ec4..0x083ee8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
