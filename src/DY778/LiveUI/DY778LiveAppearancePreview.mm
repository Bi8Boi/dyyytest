// ============================================================================
//  DY778LiveAppearancePreview.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveAppearancePreview : UIView
//  Layout    : Binary Class @ 0x8857c8 | Instance Size: 56 bytes
//  Members   : 4 ivars, 4 properties, 11 methods, 1 helper/hook funcs
//  Class Refs: DY778LiveCapsule, UIColor, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c9f0c..0x2ca158]
DYVal hook_or_fn_0x2c9f0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x20, local_0x38;
    DYVal v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x2cb7ec(&local_0x38, &local_0x20, arg2, arg3);
    *(arg1 + 0x10) = arg1[0x10];
    r2 = DYMsg(arg2, @selector(setAppearanceScale:), arg2);
    r3 = DYMsg(arg3, @selector(setAppearanceScale:), arg2);
    if (!arg2) goto label_0x2c9fb0;
    r4 = DYMsg(arg2, @selector(intrinsicContentSize));
    if (!arg3) goto label_0x2c9fc4;

label_0x2c9f94: ;
    r5 = DYMsg(arg3, @selector(intrinsicContentSize));
    goto label_0x2c9fd4;

label_0x2c9fb0: ;
    if (arg3) goto label_0x2c9f94;

label_0x2c9fc4: ;

label_0x2c9fd4: ;
    if (!v8) goto label_0x2ca074;
    r6 = hook_or_fn_0x2cb9ac();
    if (!r6) goto label_0x2ca074;
    if (!arg2) goto label_0x2ca010;
    r7 = hook_or_fn_0x2cb9ac(r6);
    if (!r7) goto label_0x2ca074;

label_0x2ca010: ;
    if (!arg3) goto label_0x2ca024;
    r8 = hook_or_fn_0x2cb9ac();
    if (!(r8 & 1)) goto label_0x2ca074;

label_0x2ca024: ;
    r9 = hook_or_fn_0x2cb7ec(&local_0x38, &local_0x20);
    if (d8 > (d0 * 52)) goto label_0x2ca074;
    if (0x404a000000000000 <= 9218868437227405311) goto label_0x2ca0a4;

label_0x2ca074: ;
    *(arg0 + 0x50) = 0;
    return arg2;

label_0x2ca0a4: ;
    *(arg0 + 0x50) = 0;
    *arg0 = 1;
    *(arg0 + 0x1) = (arg2 != 0);
    *(arg0 + 0x2) = (arg3 != 0);
    if (!arg2) goto label_0x2ca124;

label_0x2ca124: ;
    if (!arg3) goto label_0x2ca088;
    goto label_0x2ca088;

label_0x2ca088: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveAppearancePreview

@implementation DY778LiveAppearancePreview

// [0x2c9b04..0x2c9c54]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveAppearancePreview")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x2c9c38;
    *(&(((DY778LiveAppearancePreview *)(id)DYVal(r1))->_appearance) + 0x10) = 0x3ff0000000000000;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x2ca344);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 18);
    r6 = DYMsg(r1, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r8 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r9 = DYMsg(r1, @selector(setAccessibilityIdentifier:), @"liveAppearance.preview");
    r10 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DY778LiveAppearancePreview *)(id)DYVal(r1))->_group = r10;
    r11 = DYMsg(DYMsg(objc_getClass("DY778LiveCapsule"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, d1, d2, d3));
    ((DY778LiveAppearancePreview *)(id)DYVal(r1))->_viewers = r11;
    r12 = DYMsg(DYMsg(objc_getClass("DY778LiveCapsule"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, d1, d2, d3));
    ((DY778LiveAppearancePreview *)(id)DYVal(r1))->_duration = r12;
    r13 = DYMsg(((DY778LiveAppearancePreview *)(id)DYVal(r1))->_viewers, @selector(setViewerCountString:), @"12.8万");
    r14 = DYMsg(((DY778LiveAppearancePreview *)(id)DYVal(r1))->_duration, @selector(setElapsedString:), @"01:23:45");
    r15 = DYMsg(((DY778LiveAppearancePreview *)(id)DYVal(r1))->_group, @selector(addSubview:), ((DY778LiveAppearancePreview *)(id)DYVal(r1))->_viewers);
    r16 = DYMsg(((DY778LiveAppearancePreview *)(id)DYVal(r1))->_group, @selector(addSubview:), ((DY778LiveAppearancePreview *)(id)DYVal(r1))->_duration);
    r17 = DYMsg(r1, @selector(addSubview:), ((DY778LiveAppearancePreview *)(id)DYVal(r1))->_group);

label_0x2c9c38: ;
    return r1;
}

// [0x2c9c54..0x2c9cb0]
- (void)setAppearance:(void *)appearance {
    DYVal r1;
    DYVal local_0x0, local_0x18;
    r1 = hook_or_fn_0x2cb7ec(&local_0x18, &local_0x0, appearance);
    *(&(self->_appearance) + 0x10) = appearance[0x10];
    DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x2c9cb0..0x2c9e1c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x18;
    DYVal v22;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveAppearancePreview")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectInset, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(appearance));
    r5 = DYMsg(self, @selector(viewers));
    r6 = DYMsg(self, @selector(duration));
    r7 = hook_or_fn_0x2c9f0c(&local_0x18, &local_0x0, r5, r6);
    r8 = DYMsg(self, @selector(group));
    r9 = DYMsg(r8, @selector(setHidden:), r5);
    if ((v22 & 1)) goto label_0x2c9dc4;
    r10 = DYCallSDK(CGRectGetMidX, r8, &local_0x0, r5, r6);
    r11 = DYCallSDK(CGRectGetMidY, r10, &local_0x0, r5, r6);
    r12 = DYMsg(self, @selector(group));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(d0, (d8 * 0.5), d2, d3));

label_0x2c9dc4: ;
    r14 = DYMsg(self, @selector(viewers));
    r15 = DYMsg(self, @selector(duration));
    r16 = hook_or_fn_0x2ca158(&local_0x18, r14, r15);
    return;
}

// [0x2c9e1c..0x2c9e38]
- (void *)appearance {
    return self->_appearance;
}

// [0x2c9e38..0x2c9e44]
- (id)group {
    return self->_group;
}

// [0x2c9e44..0x2c9e70]
- (void)setGroup:(id)group {
    self->_group = group;
    return;
}

// [0x2c9e70..0x2c9e7c]
- (id)viewers {
    return self->_viewers;
}

// [0x2c9e7c..0x2c9ea8]
- (void)setViewers:(id)viewers {
    self->_viewers = viewers;
    return;
}

// [0x2c9ea8..0x2c9eb4]
- (id)duration {
    return self->_duration;
}

// [0x2c9eb4..0x2c9ee0]
- (void)setDuration:(id)duration {
    self->_duration = duration;
    return;
}


@end
