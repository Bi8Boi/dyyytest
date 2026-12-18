// ============================================================================
//  DIInsHomeHeaderButton.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeHeaderButton : UIButton
//  Layout    : Binary Class @ 0x887ed8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 10 methods, 0 helper/hook funcs
//  Class Refs: UIColor, UIImageView, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsHomeHeaderButton

@implementation DIInsHomeHeaderButton

// [0x3f65cc..0x3f66d8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeHeaderButton")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3f66cc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomeHeaderButton *)(id)DYVal(r1))->_iconIV = r4;
    r5 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_iconIV, @selector(setUserInteractionEnabled:), 0);
    r6 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_iconIV, @selector(setContentMode:), 1);
    r7 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeHeaderButton *)(id)DYVal(r1))->_iconIV);
    r8 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeCutout = r8;
    r9 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeCutout, @selector(setUserInteractionEnabled:), 0);
    r10 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeCutout, @selector(setHidden:), 1);
    r11 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeCutout, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), 5.65);
    r13 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeCutout);
    r14 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeRedDot = r14;
    r15 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeRedDot, @selector(setUserInteractionEnabled:), 0);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r17 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeRedDot, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeRedDot, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 4);
    r20 = DYMsg(((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeCutout, @selector(addSubview:), ((DIInsHomeHeaderButton *)(id)DYVal(r1))->_badgeRedDot);

label_0x3f66cc: ;
    return r1;
}

// [0x3f66d8..0x3f67a0]
- (void)applyThemeDark:(BOOL)applyThemeDark icon:(id)icon iconSize:(double)iconSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    r1 = hook_or_fn_0x3f50fc(applyThemeDark, v30, applyThemeDark, icon);
    r2 = DYMsg(self, @selector(iconIV));
    r3 = DYMsg(r2, @selector(setImage:), icon);
    r4 = DYMsg(self, @selector(iconIV));
    r5 = DYMsg(r4, @selector(setTintColor:), r1);
    r6 = DYMsg(self, @selector(iconIV));
    r7 = DYMsg(r6, @selector(setTag:), r4);
    r8 = hook_or_fn_0x3f5c30(applyThemeDark, v30, r4, icon);
    r9 = DYMsg(self, @selector(badgeCutout));
    r10 = DYMsg(r9, @selector(setBackgroundColor:), r8);
    r11 = DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x3f67a0..0x3f68ac]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    double d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeHeaderButton")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(iconIV));
    r7 = DYMsg(r6, @selector(tag));
    if (r7 < 1) goto label_0x3f6810;
    r8 = DYMsg(self, @selector(iconIV));
    r9 = DYMsg(r8, @selector(tag));
    goto label_0x3f6814;

label_0x3f6810: ;
    r10 = DYMsg(self, @selector(iconIV));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake((d9 - 24), 0.5, d2, d3));
    r12 = DYMsg(self, @selector(badgeCutout));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(25.3, 8.3, 11.3, d3));
    r14 = DYMsg(self, @selector(badgeRedDot));
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(1.65, 8.3, 8, 8));
    return;

label_0x3f6814: ;
    return;
}

// [0x3f68ac..0x3f68b8]
- (id)iconIV {
    return self->_iconIV;
}

// [0x3f68b8..0x3f68e4]
- (void)setIconIV:(id)iconIV {
    self->_iconIV = iconIV;
    return;
}

// [0x3f68e4..0x3f68f0]
- (id)badgeCutout {
    return self->_badgeCutout;
}

// [0x3f68f0..0x3f691c]
- (void)setBadgeCutout:(id)badgeCutout {
    self->_badgeCutout = badgeCutout;
    return;
}

// [0x3f691c..0x3f6928]
- (id)badgeRedDot {
    return self->_badgeRedDot;
}

// [0x3f6928..0x3f6954]
- (void)setBadgeRedDot:(id)badgeRedDot {
    self->_badgeRedDot = badgeRedDot;
    return;
}


@end
