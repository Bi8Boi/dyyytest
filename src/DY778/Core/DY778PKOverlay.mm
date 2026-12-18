// ============================================================================
//  DY778PKOverlay.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778PKOverlay : UIView
//  Layout    : Binary Class @ 0x885e30 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 20 methods, 2 helper/hook funcs
//  Class Refs: DY778PKNumber, UIColor, UIFont, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2e46c4..0x2e4858]
DYVal hook_or_fn_0x2e46c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x28] bounds];
    r2 = [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [arg0[0x28] bounds];
    r4 = [arg0[0x20] setBounds:arg2];
    r5 = [arg0[0x20] mine];
    r6 = [arg0[0x30] objectForKeyedSubscript:@"left"];
    r7 = [(id)r5 display:r6];
    r8 = [arg0[0x20] other];
    r9 = [arg0[0x30] objectForKeyedSubscript:@"right"];
    r10 = [(id)r8 display:r9];
    r11 = [arg0[0x20] gap];
    r12 = [arg0[0x30] objectForKeyedSubscript:@"gap"];
    r13 = [(id)r11 display:r12];
    r14 = [arg0[0x20] mine];
    r15 = [arg0[0x20] nodes];
    r16 = [(id)r15 mine];
    r17 = [(id)r14 place:r16 bar:arg0[0x28] right:0];
    r18 = [arg0[0x20] setLeading:r16];
    r19 = [arg0[0x20] other];
    r20 = [arg0[0x20] nodes];
    r21 = [(id)r20 other];
    r22 = [(id)r19 place:r21 bar:arg0[0x28] right:1];
    r23 = [arg0[0x20] setTrailing:r21];
    return [arg0[0x20] tick:0];
}

// [0x2e4858..0x2e4a54]
DYVal hook_or_fn_0x2e4858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v3, v30;
    double d0 = 0.0;
    r1 = [(id)arg0 bar];
    r2 = [(id)arg0 left];
    r3 = [(id)arg0 right];
    if (!r2) goto label_0x2e48f4;
    if (!r3) goto label_0x2e48f4;
    r4 = [(id)r2 isHidden];
    if ((r4 & 1)) goto label_0x2e48f0;
    r5 = [(id)r3 isHidden];
    if ((r5 & 1)) goto label_0x2e48f0;
    r6 = [(id)r2 alpha];
    if (d0 > 0.02) goto label_0x2e48f0;
    r7 = [(id)r3 alpha];
    if (d0 <= 0.02) goto label_0x2e4924;
    return v30;

label_0x2e4924: ;
    r8 = [(id)r2 superview];
    r9 = [(id)r3 superview];
    if (r8 == r9) goto label_0x2e4954;
    goto label_0x2e4a48;
    r10 = [(id)r2 isDescendantOfView:r1];
    if (!r10) goto label_0x2e48f0;
    r11 = [(id)r1 layer];
    r12 = [(id)r11 presentationLayer];
    r13 = [(id)r2 layer];
    r14 = [(id)r13 presentationLayer];
    r15 = [(id)r3 layer];
    r16 = [(id)r15 presentationLayer];
    if (!r12) goto label_0x2e4a14;
    r17 = hook_or_fn_0x2e4b20(r14, r12, r1);
    if (!r17) goto label_0x2e4a14;
    r18 = hook_or_fn_0x2e4b20(r16, r12, r1);
    if (!r18) goto label_0x2e4a14;
    r19 = [(id)r12 bounds];
    r20 = [(id)r14 bounds];
    r21 = [(id)r14 convertRect:r12 toLayer:v3];
    r22 = [(id)r16 bounds];
    r23 = [(id)r16 convertRect:r12 toLayer:v3];
    goto label_0x2e4a30;
    r24 = [(id)r1 bounds];
    r25 = [(id)r2 bounds];
    r26 = [(id)r2 convertRect:r1 toView:v3];
    r27 = [(id)r3 bounds];
    r28 = [(id)r3 convertRect:r1 toView:v3];

label_0x2e4a30: ;
    r29 = hook_or_fn_0x2e4b8c();
    goto label_0x2e48f4;

label_0x2e48f0: ;
label_0x2e48f4: ;
label_0x2e4954: ;
label_0x2e4a14: ;
label_0x2e4a48: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778PKOverlay

@implementation DY778PKOverlay

// [0x2e3e7c..0x2e3f60]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x2e3f54;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setAccessibilityElementsHidden:1];
    r4 = [DY778PKNumber new];
    r5 = [(id)r1 setMine:r4];
    r6 = [DY778PKNumber new];
    r7 = [(id)r1 setOther:r6];
    r8 = [DY778PKNumber new];
    r9 = [(id)r1 setGap:r8];
    r10 = [(id)r1 gap];
    r11 = [(id)r10 setClipsToBounds:1];
    r12 = [(id)r1 mine];
    r13 = [(id)r1 addSubview:r12];
    r14 = [(id)r1 other];
    r15 = [(id)r1 addSubview:r14];
    r16 = [(id)r1 gap];
    r17 = [(id)r1 addSubview:r16];
    r18 = [(id)r1 style];

label_0x2e3f54: ;
    return r1;
}

// [0x2e3f60..0x2e41e0]
- (void)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v2, v3, v30;
    r1 = hook_or_fn_0x191ba4(@"livePK.scoreSize", v30);
    r2 = hook_or_fn_0x191bfc(@"livePK.scoreColor", v30);
    r3 = hook_or_fn_0x191ba4(@"livePK.scale", v30);
    r4 = [self setScale:v2];
    r5 = [UIFont monospacedDigitSystemFontOfSize:v2 weight:v3];
    r6 = [self other];
    r7 = [(id)r6 setFont:r5];
    r8 = [self mine];
    r9 = [(id)r8 setFont:r5];
    r10 = [UIColor whiteColor];
    r11 = hook_or_fn_0x192304(r2, r10, r5);
    r12 = [self other];
    r13 = [(id)r12 setTextColor:r11];
    r14 = [self mine];
    r15 = [(id)r14 setTextColor:r11];
    r16 = hook_or_fn_0x191ba4(@"livePK.fontSize", r10, r11);
    r17 = [UIFont monospacedDigitSystemFontOfSize:r11 weight:v3];
    r18 = [self gap];
    r19 = [(id)r18 setFont:r17];
    r20 = hook_or_fn_0x191bfc(@"livePK.textColor", r10, r17);
    r21 = [UIColor whiteColor];
    r22 = hook_or_fn_0x192304(r20, r21, r17);
    r23 = [self gap];
    r24 = [(id)r23 setTextColor:r22];
    r25 = hook_or_fn_0x191bfc(@"livePK.backgroundColor", r21, r22);
    r26 = [UIColor blackColor];
    r27 = hook_or_fn_0x192304(r25, r26, r22);
    r28 = hook_or_fn_0x191ba4(@"livePK.opacity", r26, r22);
    r29 = [(id)r27 colorWithAlphaComponent:r22];
    r30 = [self gap];
    r31 = [(id)r30 setBackgroundColor:r29];
    r32 = [self gap];
    r33 = [(id)r32 setMeasured:r29];
    r34 = [self other];
    r35 = [(id)r34 setMeasured:r29];
    r36 = [self mine];
    r37 = [(id)r36 setMeasured:r29];
    return;
}

// [0x2e41e0..0x2e4494]
- (void)tick:(id)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0;
    DYVal v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self nodes];
    r2 = [(id)r1 bar];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x2e4254;
    r4 = [self superview];
    if (r4 != r2) goto label_0x2e424c;
    r5 = [(id)r2 isHidden];
    if (!(r5 & 1)) goto label_0x2e4288;

label_0x2e4254: ;
    r6 = [self gap];
    r7 = [(id)r6 setHidden:1];

label_0x2e426c: ;
    return;
    r8 = [(id)r6 bounds];
    r9 = [(id)r2 bounds];
    r10 = DY_SDK_CALL(CGRectEqualToRect, r9, v30);
    if (!(r10 & 1)) goto label_0x2e4254;
    r11 = [(id)r6 nodes];
    r12 = hook_or_fn_0x2e4858(r11, v30);
    r13 = [(id)r6 leading];
    r14 = [(id)r6 trailing];
    r15 = [(id)r6 gap];
    r16 = [(id)r15 measured];
    r17 = [(id)r6 scale];
    if (v8 > 9218868437227405311) goto label_0x2e4350;
    if (d8 <= 0.0) goto label_0x2e4350;
    if (d0 <= 0.0) goto label_0x2e4350;
    if ((((d9 - d10) + -3) + ((d9 - d10) + -3)) <= ((d8 * 0.74) + 4)) goto label_0x2e4374;

label_0x2e4354: ;
    r18 = [(id)r6 gap];
    r19 = [(id)r18 isHidden];
    if (!(r19 & 1)) goto label_0x2e4254;
    goto label_0x2e426c;

label_0x2e4374: ;
    if (d8 == 0.0) goto label_0x2e4354;
    r20 = [(id)r6 bounds];
    r21 = [(id)r6 gap];
    r22 = [(id)r21 font];
    r23 = [(id)r22 lineHeight];
    r24 = [(id)r6 scale];
    r25 = [(id)r6 bounds];
    r26 = DY_SDK_CALL(CGRectGetMidY, r25);
    r27 = [(id)r6 gap];
    r28 = [(id)r27 isHidden];
    if (!r28) goto label_0x2e441c;
    goto label_0x2e4450;

label_0x2e441c: ;
    r29 = [(id)r6 gap];
    r30 = [(id)r29 frame];
    r31 = DY_SDK_CALL(CGRectEqualToRect, r30);
    if ((r31 & 1)) goto label_0x2e426c;

label_0x2e4450: ;
    r32 = [UIView performWithoutAnimation:&local_0x0];
    goto label_0x2e426c;

label_0x2e424c: ;
label_0x2e4288: ;
label_0x2e4350: ;
    return;
}

// [0x2e4494..0x2e4524]
- (void)update:(id)update {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [self nodes];
    r2 = [(id)r1 bar];
    r3 = [UIView performWithoutAnimation:&local_0x8];
    return;
}

// [0x2e4524..0x2e456c]
- (void)detach {
    DYVal r1, r2, r3, r4;
    r1 = [self mine];
    r2 = [(id)r1 restore];
    r3 = [self other];
    r4 = [(id)r3 restore];
    [self removeFromSuperview];
    return;
}

// [0x2e456c..0x2e4578]
- (id)nodes {
    return self->_nodes;
}

// [0x2e4578..0x2e45a4]
- (void)setNodes:(id)nodes {
    self->_nodes = nodes;
    return;
}

// [0x2e45a4..0x2e45b0]
- (id)mine {
    return self->_mine;
}

// [0x2e45b0..0x2e45dc]
- (void)setMine:(id)mine {
    self->_mine = mine;
    return;
}

// [0x2e45dc..0x2e45e8]
- (id)other {
    return self->_other;
}

// [0x2e45e8..0x2e4614]
- (void)setOther:(id)other {
    self->_other = other;
    return;
}

// [0x2e4614..0x2e4620]
- (id)gap {
    return self->_gap;
}

// [0x2e4620..0x2e464c]
- (void)setGap:(id)gap {
    self->_gap = gap;
    return;
}

// [0x2e464c..0x2e4658]
- (double)leading {
    return self->_leading;
}

// [0x2e4658..0x2e4664]
- (void)setLeading:(double)leading {
    self->_leading = leading;
    return;
}

// [0x2e4664..0x2e4670]
- (double)trailing {
    return self->_trailing;
}

// [0x2e4670..0x2e467c]
- (void)setTrailing:(double)trailing {
    self->_trailing = trailing;
    return;
}

// [0x2e467c..0x2e4688]
- (double)scale {
    return self->_scale;
}

// [0x2e4688..0x2e4694]
- (void)setScale:(double)scale {
    self->_scale = scale;
    return;
}

// [0x2e4694..0x2e46c4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
