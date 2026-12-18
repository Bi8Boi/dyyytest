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
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"id");
    r2 = DYMsg(arg0[0x20], @selector(containsObject:), r1);
    return r1;
}

// [0x083734..0x08378c] // Refs: TKKSGlassCardView
DYVal hook_or_fn_0x083734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setCapsuleShape:), 1);
    r3 = DYMsg(r1, @selector(setPrefersClearGlass:), 1);
    r4 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r5 = DYMsg(r1, @selector(setAccessibilityElementsHidden:), 1);
    r6 = DYMsg(r1, @selector(setOverrideUserInterfaceStyle:), 0);
    return r1;
}

// [0x08378c..0x0837e0]
DYVal hook_or_fn_0x08378c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x30;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x30);
    r2 = DYCallSDK(CGAffineTransformMakeRotation, r1, arg1, &local_0x30, arg3);
    r3 = DYMsg(arg0[0x28], @selector(channelArrow));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x30);
    return r3;
}

// [0x0837e0..0x08380c]
DYVal hook_or_fn_0x0837e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setUpdatePending:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(syncTop));
    return *(arg0 + 0x20);
}

// [0x08380c..0x0838b0] // Refs: NSArray, TKKSRuntime, UIView
DYVal hook_or_fn_0x08380c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, r1);
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg0, r1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x0838ac;
    return ((cond != 0) ? DYVal(r2 ) : DYVal(0));

label_0x0838ac: ;
    return (DYVal)DYVal();
}

// [0x0838b0..0x083938]
DYVal hook_or_fn_0x0838b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;

label_0x0838d0: ;
    if (!arg0) goto label_0x083920;
    if (arg0 == arg1) goto label_0x083920;
    r1 = DYMsg(arg0, @selector(superview));
    if (r1 == arg1) goto label_0x083918;
    r2 = DYMsg(arg0, @selector(superview));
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
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, v30, arg3);
    if (!(r2 & 1)) goto label_0x083f1c;

label_0x083f14: ;
    goto label_0x083f9c;

label_0x083f2c: ;
    if (arg0 == 0) goto label_0x083f94;
    r3 = DYMsg(arg0, @selector(isHidden));
    if ((r3 & 1)) goto label_0x083f88;
    r4 = DYMsg(arg0, @selector(alpha));
    if (d0 > d8) goto label_0x083f88;
    r5 = DYMsg(arg0, @selector(superview));
    if (r5 == arg1) goto label_0x083f90;
    r6 = DYMsg(arg0, @selector(superview));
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
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x084004;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x084004;
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYCallSDK(CGRectIsEmpty, r3, arg1, arg2, v30);
    if (!r4) goto label_0x084034;
    if (stack_chk_guard != CGRectNull) goto label_0x084214;
    return v30;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6, arg2, v30);
    if (!(r7 & 1)) goto label_0x084074;
    r8 = DYMsg(arg0, @selector(text));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x0841b4;
    goto label_0x0841d4;
    r10 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, r10, arg2, v30);
    if (!(r11 & 1)) goto label_0x08413c;
    r12 = DYMsg(arg0, @selector(image));
    r13 = DYMsg(r12, @selector(size));
    if (d12 <= 0.0) goto label_0x0841f0;
    if (d13 <= 0.0) goto label_0x0841f0;
    r14 = DYMsg(arg0, @selector(contentMode));
    if (r14 == 1) goto label_0x0840cc;
    r15 = DYMsg(arg0, @selector(contentMode));
    if (r15 != 4) goto label_0x084130;
    r16 = DYCallSDK(CGRectGetWidth, r15, r10, arg2, v30);
    r17 = DYCallSDK(CGRectGetHeight, r16, r10, arg2, v30);
    r18 = DYMsg(arg0, @selector(contentMode));
    r19 = DYCallSDK(CGRectGetMidX, r18, r10, arg2, v30);
    r20 = DYCallSDK(CGRectGetMidY, r19, r10, arg2, v30);

label_0x084130: ;
    goto label_0x084200;
    r21 = DYMsg(arg0, @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r22) goto label_0x0841ac;

label_0x084160: ;
    if ((*DYVal(v8)) == DYVal(CGRectNull)) goto label_0x084170;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = hook_or_fn_0x083fb0((*DYVal(v8))[0], arg1, (arg2 - 1));
    r25 = DYCallSDK(CGRectIsNull, r24, arg1, (arg2 - 1));
    if ((r25 & 1)) goto label_0x084198;
    r26 = DYCallSDK(CGRectUnion, r25, arg1, (arg2 - 1));
    if ((0 + 1) < r22) goto label_0x084164;
    r27 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r27) goto label_0x084160;

label_0x0841ac: ;
    goto label_0x08420c;

label_0x0841b4: ;
    r28 = DYMsg(arg0, @selector(attributedText));
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x0841f0;
    r30 = DYMsg(arg0, @selector(numberOfLines));
    r31 = DYMsg(arg0, @selector(textRectForBounds:limitedToNumberOfLines:), r30, v3);
    r32 = DYCallSDK(CGRectIsEmpty, r31, r30);
    if (!r32) goto label_0x0841f8;
    goto label_0x084208;

label_0x0841f8: ;
    r33 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);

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
    r1 = DYMsg(self, @selector(cover));
    if (!r1) goto label_0x083a00;
    r2 = DYMsg(self, @selector(maskedImage));
    r3 = DYMsg(r2, @selector(layer));
    r4 = DYMsg(r3, @selector(mask));
    r5 = DYMsg(self, @selector(cover));
    if (r4 != r5) goto label_0x083a00;
    r6 = DYMsg(self, @selector(sourceMask));
    r7 = DYMsg(self, @selector(maskedImage));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(setMask:), r6);
    r10 = DYMsg(self, @selector(setMaskedImage:), 0);
    r11 = DYMsg(self, @selector(setSourceMask:), 0);
    DYMsg(self, @selector(setCover:), 0);
    return;

label_0x083a00: ;
    return;
}

// [0x083a28..0x083a5c]
- (void)clearIcon {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(restoreGlyph));
    r2 = DYMsg(self, @selector(replacement));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    return;
}

// [0x083a5c..0x083e4c]
- (void)replaceGlyph:(id)replaceGlyph inRail:(id)inRail withImage:(id)withImage tint:(id)tint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(replaceGlyph, @selector(superview));
    if (!withImage) goto label_0x083ae4;
    if (!r1) goto label_0x083ae4;
    r2 = hook_or_fn_0x083ee8(replaceGlyph, inRail, replaceGlyph, inRail);
    if (!(r2 & 1)) goto label_0x083ae4;
    r3 = hook_or_fn_0x083fb0(replaceGlyph, r1, 0, inRail);
    r4 = hook_or_fn_0x084218(r3, r1, 0, inRail);
    r5 = DYCallSDK(CGRectIsEmpty, r4, r1, 0, inRail);
    if (!r5) goto label_0x083ad8;
    r6 = DYMsg(replaceGlyph, @selector(bounds));
    r7 = DYMsg(replaceGlyph, @selector(convertRect:toView:), r1, inRail);
    r8 = hook_or_fn_0x084218(r7, r1, r1, inRail);
    r9 = DYCallSDK(CGRectIsEmpty, r8, r1, r1, inRail);
    if (!r9) goto label_0x083b08;

label_0x083ae4: ;
    r10 = DYMsg(self, @selector(clearIcon));
    return;

label_0x083b08: ;
    r11 = DYMsg(self, @selector(maskedImage));
    if (r11 == replaceGlyph) goto label_0x083b2c;
    r12 = DYMsg(self, @selector(restoreGlyph));

label_0x083b2c: ;
    r13 = DYMsg(self, @selector(cover));
    if (r13) goto label_0x083b64;
    r14 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r15 = DYMsg(self, @selector(setCover:), r14);

label_0x083b64: ;
    r16 = DYMsg(replaceGlyph, @selector(layer));
    r17 = DYMsg(r16, @selector(mask));
    r18 = DYMsg(self, @selector(cover));
    if (r17 == r18) goto label_0x083c10;
    r19 = DYMsg(replaceGlyph, @selector(layer));
    r20 = DYMsg(r19, @selector(mask));
    r21 = DYMsg(self, @selector(setSourceMask:), r20);
    r22 = DYMsg(self, @selector(setMaskedImage:), replaceGlyph);
    r23 = DYMsg(self, @selector(cover));
    r24 = DYMsg(replaceGlyph, @selector(layer));
    r25 = DYMsg(r24, @selector(setMask:), r23);

label_0x083c10: ;
    r26 = DYMsg(self, @selector(replacement));
    if (r26) goto label_0x083c98;
    r27 = DYMsg(DYMsg(objc_getClass("TKKSHomeRailGlyphView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r28 = DYMsg(self, @selector(setReplacement:), r27);
    r29 = DYMsg(self, @selector(replacement));
    r30 = DYMsg(r29, @selector(setContentMode:), 1);
    r31 = DYMsg(self, @selector(replacement));
    r32 = DYMsg(r31, @selector(setUserInteractionEnabled:), 0);
    r33 = DYMsg(self, @selector(replacement));
    r34 = DYMsg(r33, @selector(setAccessibilityElementsHidden:), 1);

label_0x083c98: ;
    r35 = DYMsg(self, @selector(replacement));
    r36 = DYMsg(r35, @selector(superview));
    if (r36 == r1) goto label_0x083ce4;
    r37 = DYMsg(self, @selector(replacement));
    r38 = DYMsg(r1, @selector(insertSubview:aboveSubview:), r37, replaceGlyph);

label_0x083ce4: ;
    r39 = DYMsg(self, @selector(replacement));
    r40 = DYMsg(r39, @selector(image));
    if (r40 == withImage) goto label_0x083d30;
    r41 = DYMsg(self, @selector(replacement));
    r42 = DYMsg(r41, @selector(setImage:), withImage);

label_0x083d30: ;
    if (!tint) goto label_0x083d84;
    r43 = DYMsg(self, @selector(replacement));
    r44 = DYMsg(r43, @selector(tintColor));
    r45 = DYMsg(r44, @selector(isEqual:), tint);
    if ((r45 & 1)) goto label_0x083d84;
    r46 = DYMsg(self, @selector(replacement));
    r47 = DYMsg(r46, @selector(setTintColor:), tint);

label_0x083d84: ;
    r48 = DYMsg(self, @selector(replacement));
    r49 = DYMsg(r48, @selector(frame));
    r50 = DYCallSDK(CGRectEqualToRect, r49);
    if ((r50 & 1)) goto label_0x083dc4;
    r51 = DYMsg(self, @selector(replacement));
    r52 = DYMsg(r51, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x083dc4: ;
    r53 = DYMsg(replaceGlyph, @selector(layer));
    r54 = DYMsg(r53, @selector(cornerRadius));
    r55 = DYMsg(self, @selector(replacement));
    r56 = DYMsg(r55, @selector(layer));
    r57 = DYMsg(r56, @selector(setCornerRadius:), d0);
    r58 = DYMsg(replaceGlyph, @selector(clipsToBounds));
    r59 = DYMsg(self, @selector(replacement));
    r60 = DYMsg(r59, @selector(setClipsToBounds:), r58);
    r61 = DYMsg(self, @selector(replacement));
    r62 = DYMsg(r61, @selector(setHidden:), 0);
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


@end
