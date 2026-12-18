// ============================================================================
//  DIInsIGTabButton.mm
//  Subsystem : DIIns / NavigationAndBars
//  Hierarchy : DIInsIGTabButton : UIButton
//  Layout    : Binary Class @ 0x888ba8 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 8 methods, 0 helper/hook funcs
//  Class Refs: UIColor, UIFont, UILabel, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsIGTabButton

@implementation DIInsIGTabButton

// [0x45febc..0x460024]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGTabButton")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x460018;
    r2 = DYMsg(r1, @selector(setAdjustsImageWhenHighlighted:), 0);
    r3 = DYMsg(r1, @selector(imageView));
    r4 = DYMsg(r3, @selector(setContentMode:), 1);
    r5 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsIGTabButton *)(id)DYVal(r1))->_redDotView = r5;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r7 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_redDotView, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_redDotView, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 3.5);
    r10 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_redDotView, @selector(setUserInteractionEnabled:), 0);
    r11 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_redDotView, @selector(setHidden:), 1);
    r12 = DYMsg(r1, @selector(addSubview:), ((DIInsIGTabButton *)(id)DYVal(r1))->_redDotView);
    r13 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel = r13;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsIGTabButton *)(id)DYVal(r1))->_redDotView, v3, v4, v5);
    r15 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel, @selector(setBackgroundColor:), r14);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r17 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel, @selector(setTextColor:), r16);
    r18 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r16, v3);
    r19 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel, @selector(setFont:), r18);
    r20 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel, @selector(setTextAlignment:), 1);
    r21 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel, @selector(setClipsToBounds:), 1);
    r22 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), 8);
    r24 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel, @selector(setUserInteractionEnabled:), 0);
    r25 = DYMsg(((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel, @selector(setHidden:), 1);
    r26 = DYMsg(r1, @selector(addSubview:), ((DIInsIGTabButton *)(id)DYVal(r1))->_badgeLabel);

label_0x460018: ;
    return r1;
}

// [0x460024..0x4600dc]
- (void)updateBadge:(id)updateBadge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0, v2;
    if (!updateBadge) goto label_0x460090;
    r1 = DYMsg(updateBadge, @selector(length));
    r2 = DYMsg(self, @selector(redDotView));
    if (!r1) goto label_0x4600a8;
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    r4 = DYMsg(self, @selector(badgeLabel));
    r5 = DYMsg(r4, @selector(setHidden:), 0);
    r6 = DYMsg(self, @selector(badgeLabel));
    r7 = DYMsg(r6, @selector(setText:), updateBadge);
    goto label_0x4600c8;

label_0x460090: ;
    r8 = DYMsg(self, @selector(redDotView));
    goto label_0x4600ac;

label_0x4600a8: ;

label_0x4600ac: ;
    r9 = DYMsg(v0, @selector(setHidden:), v2);
    r10 = DYMsg(self, @selector(badgeLabel));
    r11 = DYMsg(r10, @selector(setHidden:), 1);
    r12 = DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x4600c8: ;
    return;
}

// [0x4600dc..0x4602a8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v2;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsIGTabButton")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(imageView));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake((d0 + -24), -24, 24, 24));
    r8 = DYMsg(self, @selector(redDotView));
    r9 = DYMsg(r8, @selector(isHidden));
    if ((r9 & 1)) goto label_0x4601c0;
    r10 = DYMsg(self, @selector(imageView));
    r11 = DYMsg(r10, @selector(frame));
    r12 = DYCallSDK(CGRectGetMaxX, r11, @selector(layoutSubviews));
    r13 = DYMsg(self, @selector(imageView));
    r14 = DYMsg(r13, @selector(frame));
    r15 = DYCallSDK(CGRectGetMinY, r14, @selector(layoutSubviews));
    r16 = DYMsg(self, @selector(redDotView));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake((d0 + -24), -24, 7, 7));

label_0x4601c0: ;
    r18 = DYMsg(self, @selector(badgeLabel));
    r19 = DYMsg(r18, @selector(isHidden));
    if ((r19 & 1)) goto label_0x4602a0;
    r20 = DYMsg(self, @selector(badgeLabel));
    r21 = DYMsg(r20, @selector(sizeThatFits:), v2);
    r22 = DYMsg(self, @selector(imageView));
    r23 = DYMsg(r22, @selector(frame));
    r24 = DYCallSDK(CGRectGetMaxX, r23);
    r25 = DYMsg(self, @selector(imageView));
    r26 = DYMsg(r25, @selector(frame));
    r27 = DYCallSDK(CGRectGetMinY, r26);
    r28 = DYMsg(self, @selector(badgeLabel));
    r29 = DYMsg(r28, @selector(setFrame:), CGRectMake((40 + 8), -6, d2, 16));
    r30 = DYMsg(self, @selector(badgeLabel));
    r31 = DYMsg(r30, @selector(layer));
    r32 = DYMsg(r31, @selector(setCornerRadius:), 8);

label_0x4602a0: ;
    return;
}

// [0x4602a8..0x4602b4]
- (id)badgeLabel {
    return self->_badgeLabel;
}

// [0x4602b4..0x4602e0]
- (void)setBadgeLabel:(id)badgeLabel {
    self->_badgeLabel = badgeLabel;
    return;
}

// [0x4602e0..0x4602ec]
- (id)redDotView {
    return self->_redDotView;
}

// [0x4602ec..0x460318]
- (void)setRedDotView:(id)redDotView {
    self->_redDotView = redDotView;
    return;
}


@end
