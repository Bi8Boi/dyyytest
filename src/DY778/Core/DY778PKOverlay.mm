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
    r1 = DYMsg(arg0[0x28], @selector(bounds));
    r2 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(arg0[0x28], @selector(bounds));
    r4 = DYMsg(arg0[0x20], @selector(setBounds:), arg2);
    r5 = DYMsg(arg0[0x20], @selector(mine));
    r6 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"left");
    r7 = DYMsg(r5, @selector(display:), r6);
    r8 = DYMsg(arg0[0x20], @selector(other));
    r9 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"right");
    r10 = DYMsg(r8, @selector(display:), r9);
    r11 = DYMsg(arg0[0x20], @selector(gap));
    r12 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"gap");
    r13 = DYMsg(r11, @selector(display:), r12);
    r14 = DYMsg(arg0[0x20], @selector(mine));
    r15 = DYMsg(arg0[0x20], @selector(nodes));
    r16 = DYMsg(r15, @selector(mine));
    r17 = DYMsg(r14, @selector(place:bar:right:), r16, arg0[0x28], 0);
    r18 = DYMsg(arg0[0x20], @selector(setLeading:), r16);
    r19 = DYMsg(arg0[0x20], @selector(other));
    r20 = DYMsg(arg0[0x20], @selector(nodes));
    r21 = DYMsg(r20, @selector(other));
    r22 = DYMsg(r19, @selector(place:bar:right:), r21, arg0[0x28], 1);
    r23 = DYMsg(arg0[0x20], @selector(setTrailing:), r21);
    return DYMsg(arg0[0x20], @selector(tick:), 0);
}

// [0x2e4858..0x2e4a54]
DYVal hook_or_fn_0x2e4858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v3, v30;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(bar));
    r2 = DYMsg(arg0, @selector(left));
    r3 = DYMsg(arg0, @selector(right));
    if (!r2) goto label_0x2e48f4;
    if (!r3) goto label_0x2e48f4;
    r4 = DYMsg(r2, @selector(isHidden));
    if ((r4 & 1)) goto label_0x2e48f0;
    r5 = DYMsg(r3, @selector(isHidden));
    if ((r5 & 1)) goto label_0x2e48f0;
    r6 = DYMsg(r2, @selector(alpha));
    if (d0 > 0.02) goto label_0x2e48f0;
    r7 = DYMsg(r3, @selector(alpha));
    if (d0 <= 0.02) goto label_0x2e4924;
    return v30;

label_0x2e4924: ;
    r8 = DYMsg(r2, @selector(superview));
    r9 = DYMsg(r3, @selector(superview));
    if (r8 == r9) goto label_0x2e4954;
    goto label_0x2e4a48;
    r10 = DYMsg(r2, @selector(isDescendantOfView:), r1);
    if (!r10) goto label_0x2e48f0;
    r11 = DYMsg(r1, @selector(layer));
    r12 = DYMsg(r11, @selector(presentationLayer));
    r13 = DYMsg(r2, @selector(layer));
    r14 = DYMsg(r13, @selector(presentationLayer));
    r15 = DYMsg(r3, @selector(layer));
    r16 = DYMsg(r15, @selector(presentationLayer));
    if (!r12) goto label_0x2e4a14;
    r17 = hook_or_fn_0x2e4b20(r14, r12, r1);
    if (!r17) goto label_0x2e4a14;
    r18 = hook_or_fn_0x2e4b20(r16, r12, r1);
    if (!r18) goto label_0x2e4a14;
    r19 = DYMsg(r12, @selector(bounds));
    r20 = DYMsg(r14, @selector(bounds));
    r21 = DYMsg(r14, @selector(convertRect:toLayer:), r12, v3);
    r22 = DYMsg(r16, @selector(bounds));
    r23 = DYMsg(r16, @selector(convertRect:toLayer:), r12, v3);
    goto label_0x2e4a30;
    r24 = DYMsg(r1, @selector(bounds));
    r25 = DYMsg(r2, @selector(bounds));
    r26 = DYMsg(r2, @selector(convertRect:toView:), r1, v3);
    r27 = DYMsg(r3, @selector(bounds));
    r28 = DYMsg(r3, @selector(convertRect:toView:), r1, v3);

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778PKOverlay")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x2e3f54;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setAccessibilityElementsHidden:), 1);
    r4 = DYMsg(objc_getClass("DY778PKNumber"), @selector(new));
    r5 = DYMsg(r1, @selector(setMine:), r4);
    r6 = DYMsg(objc_getClass("DY778PKNumber"), @selector(new));
    r7 = DYMsg(r1, @selector(setOther:), r6);
    r8 = DYMsg(objc_getClass("DY778PKNumber"), @selector(new));
    r9 = DYMsg(r1, @selector(setGap:), r8);
    r10 = DYMsg(r1, @selector(gap));
    r11 = DYMsg(r10, @selector(setClipsToBounds:), 1);
    r12 = DYMsg(r1, @selector(mine));
    r13 = DYMsg(r1, @selector(addSubview:), r12);
    r14 = DYMsg(r1, @selector(other));
    r15 = DYMsg(r1, @selector(addSubview:), r14);
    r16 = DYMsg(r1, @selector(gap));
    r17 = DYMsg(r1, @selector(addSubview:), r16);
    r18 = DYMsg(r1, @selector(style));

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
    r4 = DYMsg(self, @selector(setScale:), v2);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v2, v3);
    r6 = DYMsg(self, @selector(other));
    r7 = DYMsg(r6, @selector(setFont:), r5);
    r8 = DYMsg(self, @selector(mine));
    r9 = DYMsg(r8, @selector(setFont:), r5);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r11 = hook_or_fn_0x192304(r2, r10, r5);
    r12 = DYMsg(self, @selector(other));
    r13 = DYMsg(r12, @selector(setTextColor:), r11);
    r14 = DYMsg(self, @selector(mine));
    r15 = DYMsg(r14, @selector(setTextColor:), r11);
    r16 = hook_or_fn_0x191ba4(@"livePK.fontSize", r10, r11);
    r17 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r11, v3);
    r18 = DYMsg(self, @selector(gap));
    r19 = DYMsg(r18, @selector(setFont:), r17);
    r20 = hook_or_fn_0x191bfc(@"livePK.textColor", r10, r17);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r22 = hook_or_fn_0x192304(r20, r21, r17);
    r23 = DYMsg(self, @selector(gap));
    r24 = DYMsg(r23, @selector(setTextColor:), r22);
    r25 = hook_or_fn_0x191bfc(@"livePK.backgroundColor", r21, r22);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r27 = hook_or_fn_0x192304(r25, r26, r22);
    r28 = hook_or_fn_0x191ba4(@"livePK.opacity", r26, r22);
    r29 = DYMsg(r27, @selector(colorWithAlphaComponent:), r22);
    r30 = DYMsg(self, @selector(gap));
    r31 = DYMsg(r30, @selector(setBackgroundColor:), r29);
    r32 = DYMsg(self, @selector(gap));
    r33 = DYMsg(r32, @selector(setMeasured:), r29);
    r34 = DYMsg(self, @selector(other));
    r35 = DYMsg(r34, @selector(setMeasured:), r29);
    r36 = DYMsg(self, @selector(mine));
    r37 = DYMsg(r36, @selector(setMeasured:), r29);
    return;
}

// [0x2e41e0..0x2e4494]
- (void)tick:(id)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0;
    DYVal v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(nodes));
    r2 = DYMsg(r1, @selector(bar));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x2e4254;
    r4 = DYMsg(self, @selector(superview));
    if (r4 != r2) goto label_0x2e424c;
    r5 = DYMsg(r2, @selector(isHidden));
    if (!(r5 & 1)) goto label_0x2e4288;

label_0x2e4254: ;
    r6 = DYMsg(self, @selector(gap));
    r7 = DYMsg(r6, @selector(setHidden:), 1);

label_0x2e426c: ;
    return;
    r8 = DYMsg(r6, @selector(bounds));
    r9 = DYMsg(r2, @selector(bounds));
    r10 = DYCallSDK(CGRectEqualToRect, r9, v30);
    if (!(r10 & 1)) goto label_0x2e4254;
    r11 = DYMsg(r6, @selector(nodes));
    r12 = hook_or_fn_0x2e4858(r11, v30);
    r13 = DYMsg(r6, @selector(leading));
    r14 = DYMsg(r6, @selector(trailing));
    r15 = DYMsg(r6, @selector(gap));
    r16 = DYMsg(r15, @selector(measured));
    r17 = DYMsg(r6, @selector(scale));
    if (v8 > 9218868437227405311) goto label_0x2e4350;
    if (d8 <= 0.0) goto label_0x2e4350;
    if (d0 <= 0.0) goto label_0x2e4350;
    if ((((d9 - d10) + -3) + ((d9 - d10) + -3)) <= ((d8 * 0.74) + 4)) goto label_0x2e4374;

label_0x2e4354: ;
    r18 = DYMsg(r6, @selector(gap));
    r19 = DYMsg(r18, @selector(isHidden));
    if (!(r19 & 1)) goto label_0x2e4254;
    goto label_0x2e426c;

label_0x2e4374: ;
    if (d8 == 0.0) goto label_0x2e4354;
    r20 = DYMsg(r6, @selector(bounds));
    r21 = DYMsg(r6, @selector(gap));
    r22 = DYMsg(r21, @selector(font));
    r23 = DYMsg(r22, @selector(lineHeight));
    r24 = DYMsg(r6, @selector(scale));
    r25 = DYMsg(r6, @selector(bounds));
    r26 = DYCallSDK(CGRectGetMidY, r25);
    r27 = DYMsg(r6, @selector(gap));
    r28 = DYMsg(r27, @selector(isHidden));
    if (!r28) goto label_0x2e441c;
    goto label_0x2e4450;

label_0x2e441c: ;
    r29 = DYMsg(r6, @selector(gap));
    r30 = DYMsg(r29, @selector(frame));
    r31 = DYCallSDK(CGRectEqualToRect, r30);
    if ((r31 & 1)) goto label_0x2e426c;

label_0x2e4450: ;
    r32 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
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
    r1 = DYMsg(self, @selector(nodes));
    r2 = DYMsg(r1, @selector(bar));
    r3 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    return;
}

// [0x2e4524..0x2e456c]
- (void)detach {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(mine));
    r2 = DYMsg(r1, @selector(restore));
    r3 = DYMsg(self, @selector(other));
    r4 = DYMsg(r3, @selector(restore));
    DYMsg(self, @selector(removeFromSuperview));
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


@end
