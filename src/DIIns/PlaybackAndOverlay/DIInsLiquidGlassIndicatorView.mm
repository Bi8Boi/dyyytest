// ============================================================================
//  DIInsLiquidGlassIndicatorView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsLiquidGlassIndicatorView : UIView
//  Layout    : Binary Class @ 0x888b58 | Instance Size: 24 bytes
//  Members   : 3 ivars, 3 properties, 11 methods, 2 helper/hook funcs
//  Class Refs: UIBlurEffect, UIColor, UICornerConfiguration, UIView, UIVisualEffectView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x45fdc0..0x45fe18]
DYVal hook_or_fn_0x45fdc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(pillView));
    r2 = DYMsg(r1, @selector(setAlpha:), d0);
    r3 = DYMsg(arg0[0x20], @selector(pillView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x45fe18..0x45febc] // Refs: UICornerConfiguration
DYVal hook_or_fn_0x45fe18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal w1;
    if (!arg0) goto label_0x45fe98;
    r1 = DYCallSDK(NSSelectorFromString, @"capsuleConfiguration", arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"setCornerConfiguration:", arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"UICornerConfiguration")) goto label_0x45fe98;
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UICornerConfiguration"), r1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x45fe98;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r4 & 1)) goto label_0x45fe98;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"UICornerConfiguration"), r1, arg2);
    if (!r5) goto label_0x45fe94;
    r6 = DYMsg(arg0, r2, r5);

label_0x45fe98: ;
    return arg0;
    if (w1 != 1) goto label_0x45feb8;
    r7 = DYCallSDK(objc_begin_catch, arg0);
    r8 = DYCallSDK(objc_end_catch, r7);
    goto label_0x45fe98;

label_0x45feb8: ;
    r9 = __Unwind_Resume();

label_0x45fe94: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsLiquidGlassIndicatorView

@implementation DIInsLiquidGlassIndicatorView

// [0x45f78c..0x45f89c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiquidGlassIndicatorView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x45f890;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    ((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_darkAppearance = 1;
    r5 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 11);
    r6 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r5);
    ((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView = r6;
    r7 = DYMsg(((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView, @selector(setClipsToBounds:), 1);
    r9 = DYMsg(((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), 25);
    r11 = DYMsg(((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderWidth:), 0.0);
    r13 = DYMsg(((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r15 = hook_or_fn_0x45fe18(((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView, @selector(initWithFrame:), DYVal(kCACornerCurveContinuous));
    r16 = DYMsg(((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView, @selector(setAlpha:), 0.6);
    r17 = DYMsg(r1, @selector(addSubview:), ((DIInsLiquidGlassIndicatorView *)(id)DYVal(r1))->_pillView);

label_0x45f890: ;
    return r1;
}

// [0x45f89c..0x45fab0]
- (void)applyAppearanceDark:(BOOL)applyAppearanceDark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v0, v2, v3;
    double d0 = 0.0;
    self->_darkAppearance = applyAppearanceDark;
    r1 = DYMsg(self, @selector(pillView));
    r2 = DYMsg(r1, @selector(setOverrideUserInterfaceStyle:), ((applyAppearanceDark == 0) ? 1 : (1 + 1)));
    r3 = hook_or_fn_0x45c78c(r1, ((applyAppearanceDark == 0) ? 1 : (1 + 1)));
    if (!(r3 & 1)) goto label_0x45f93c;
    r4 = DYMsg(self, @selector(pillView));
    r5 = DYMsg(r4, @selector(setEffect:), 0);
    if (!applyAppearanceDark) goto label_0x45fa10;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    goto label_0x45fa3c;

label_0x45f93c: ;
    r7 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r6 != 0) ? DYVal(11 ) : DYVal(16)));
    r8 = DYMsg(self, @selector(pillView));
    r9 = DYMsg(r8, @selector(setEffect:), r7);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(self, @selector(pillView));
    r12 = DYMsg(r11, @selector(setBackgroundColor:), r10);
    r13 = DYMsg(self, @selector(pillView));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setBorderWidth:), 0.0);
    r16 = DYMsg(self, @selector(dragging));
    goto label_0x45fa90;

label_0x45fa10: ;
    r17 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x45fa3c: ;
    r18 = DYMsg(self, @selector(pillView));
    r19 = DYMsg(r18, @selector(setBackgroundColor:), r17);
    r20 = DYMsg(self, @selector(pillView));
    r21 = DYMsg(r20, @selector(layer));
    r22 = DYMsg(r21, @selector(setBorderWidth:), 0.0);
    r23 = DYMsg(self, @selector(dragging));

label_0x45fa90: ;
    r24 = DYMsg(self, @selector(pillView));
    r25 = DYMsg(r24, @selector(setAlpha:), d0);
    return;
}

// [0x45fab0..0x45fc50]
- (void)setDragging:(BOOL)dragging animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6, v7;
    double d0 = 0.0;
    if (self->_dragging == dragging) goto label_0x45fc4c;
    self->_dragging = dragging;
    r1 = hook_or_fn_0x45c78c(self, dragging, animated);
    r2 = DYMsg(self, @selector(darkAppearance));
    if (!(r1 & 1)) goto label_0x45fb18;
    if (!dragging) goto label_0x45fb40;
    goto label_0x45fb2c;

label_0x45fb18: ;
    if (!dragging) goto label_0x45fb54;

label_0x45fb2c: ;
    r3 = DYCallSDK(CGAffineTransformMakeScale);
    goto label_0x45fb78;

label_0x45fb40: ;
    goto label_0x45fb64;

label_0x45fb54: ;

label_0x45fb64: ;

label_0x45fb78: ;
    r4 = DYMsg(self, @selector(pillView));
    r5 = hook_or_fn_0x45f6c0(r4, dragging);
    if (!animated) goto label_0x45fbf4;
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x30, 0, v5, v6, v7, 0x5c0000);
    goto label_0x45fc34;

label_0x45fbf4: ;
    r7 = DYMsg(self, @selector(pillView));
    r8 = DYMsg(r7, @selector(setAlpha:), d0);
    r9 = DYMsg(self, @selector(pillView));
    r10 = DYMsg(r9, @selector(setTransform:), &local_0x0);

label_0x45fc34: ;

label_0x45fc4c: ;
    return;
}

// [0x45fc50..0x45fd4c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiquidGlassIndicatorView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectInset, r2, @selector(layoutSubviews));
    r4 = DYCallSDK(CGRectGetHeight, r3, @selector(layoutSubviews));
    r5 = DYCallSDK(CGRectGetWidth, r4, @selector(layoutSubviews));
    r6 = DYCallSDK(CGRectGetHeight, r5, @selector(layoutSubviews));
    r7 = DYMsg(self, @selector(pillView));
    r8 = DYMsg(r7, @selector(setBounds:), v2);
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYCallSDK(CGRectGetMidX, r9, @selector(layoutSubviews));
    r11 = DYMsg(self, @selector(bounds));
    r12 = DYCallSDK(CGRectGetMidY, r11, @selector(layoutSubviews));
    r13 = DYMsg(self, @selector(pillView));
    r14 = DYMsg(r13, @selector(setCenter:), v2);
    r15 = DYMsg(self, @selector(pillView));
    r16 = DYMsg(r15, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerRadius:), 0.0);
    r18 = DYMsg(self, @selector(pillView));
    r19 = hook_or_fn_0x45f670(r18, @selector(layoutSubviews));
    return;
}

// [0x45fd4c..0x45fd58]
- (id)pillView {
    return self->_pillView;
}

// [0x45fd58..0x45fd84]
- (void)setPillView:(id)pillView {
    self->_pillView = pillView;
    return;
}

// [0x45fd84..0x45fd90]
- (BOOL)darkAppearance {
    return self->_darkAppearance;
}

// [0x45fd90..0x45fd9c]
- (void)setDarkAppearance:(BOOL)darkAppearance {
    self->_darkAppearance = darkAppearance;
    return;
}

// [0x45fd9c..0x45fda8]
- (BOOL)dragging {
    return self->_dragging;
}

// [0x45fda8..0x45fdb4]
- (void)setDragging:(BOOL)dragging {
    self->_dragging = dragging;
    return;
}


@end
