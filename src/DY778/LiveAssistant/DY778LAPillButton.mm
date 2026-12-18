// ============================================================================
//  DY778LAPillButton.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPillButton : UIButton
//  Layout    : Binary Class @ 0x885390 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 11 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAPillButton

@implementation DY778LAPillButton

// [0x2c0498..0x2c0654]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!self) goto label_0x2c04f4;
    r1 = DYCallSDK(objc_getAssociatedObject, self, 0x88bb50);
    if (r1) goto label_0x2c04fc;
    r2 = DYMsg(self, @selector(superview));
    if (r2) goto label_0x2c04c4;

label_0x2c04f4: ;
    goto label_0x2c0510;
    r3 = DYMsg(v0, @selector(doubleValue));
    r4 = DYMsg(self, @selector(hitHeight));
    r5 = DYMsg(r4, @selector(constant));
    if (d9 <= 0.01) goto label_0x2c0588;
    r6 = DYMsg(self, @selector(hitHeight));
    r7 = DYMsg(r6, @selector(setConstant:), v2);
    r8 = DYMsg(self, @selector(hitWidth));
    r9 = DYMsg(r8, @selector(setConstant:), v2);

label_0x2c0588: ;
    r10 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPillButton")), @selector(layoutSubviews));
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYMsg(self, @selector(roundIcon));
    if (!r12) goto label_0x2c05d8;
    r13 = DYCallSDK(CGRectGetMidX, r12, @selector(layoutSubviews));
    r14 = DYCallSDK(CGRectGetMidY, r13, @selector(layoutSubviews));
    goto label_0x2c05ec;

label_0x2c05d8: ;
    r15 = DYCallSDK(CGRectInset);

label_0x2c05ec: ;
    r16 = DYMsg(self, @selector(fill));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r18 = DYMsg(self, @selector(fill));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYCallSDK(CGRectGetHeight, r19);
    r21 = DYMsg(self, @selector(fill));
    r22 = DYMsg(r21, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), d0);
    return;

label_0x2c04c4: ;
label_0x2c04fc: ;
label_0x2c0510: ;
    return;
}

// [0x2c0654..0x2c06b8]
- (void)setHighlighted:(BOOL)highlighted {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPillButton")), @selector(setHighlighted:), highlighted);
    r2 = DYMsg(self, @selector(fill));
    r3 = DYMsg(r2, @selector(setAlpha:), 0.55);
    return;
}

// [0x2c06b8..0x2c06c4]
- (id)fill {
    return self->_fill;
}

// [0x2c06c4..0x2c06f0]
- (void)setFill:(id)fill {
    self->_fill = fill;
    return;
}

// [0x2c06f0..0x2c06fc]
- (BOOL)roundIcon {
    return self->_roundIcon;
}

// [0x2c06fc..0x2c0708]
- (void)setRoundIcon:(BOOL)roundIcon {
    self->_roundIcon = roundIcon;
    return;
}

// [0x2c0708..0x2c0714]
- (id)hitWidth {
    return self->_hitWidth;
}

// [0x2c0714..0x2c0740]
- (void)setHitWidth:(id)hitWidth {
    self->_hitWidth = hitWidth;
    return;
}

// [0x2c0740..0x2c074c]
- (id)hitHeight {
    return self->_hitHeight;
}

// [0x2c074c..0x2c0778]
- (void)setHitHeight:(id)hitHeight {
    self->_hitHeight = hitHeight;
    return;
}


@end
