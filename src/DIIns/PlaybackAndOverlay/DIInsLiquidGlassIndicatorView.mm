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
    r1 = [arg0[0x20] pillView];
    r2 = [(id)r1 setAlpha:d0];
    r3 = [arg0[0x20] pillView];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x45fe18..0x45febc] // Refs: UICornerConfiguration
DYVal hook_or_fn_0x45fe18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal w1;
    if (!arg0) goto label_0x45fe98;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"capsuleConfiguration", arg1, arg2, arg3);
    r2 = DY_SDK_CALL(NSSelectorFromString, @"setCornerConfiguration:", arg1, arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"UICornerConfiguration")) goto label_0x45fe98;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UICornerConfiguration"), r1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x45fe98;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r4 & 1)) goto label_0x45fe98;
    r5 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UICornerConfiguration"), r1, arg2);
    if (!r5) goto label_0x45fe94;
    r6 = objc_msgSend(arg0, r2, r5);

label_0x45fe98: ;
    return arg0;
    if (w1 != 1) goto label_0x45feb8;
    r7 = DY_SDK_CALL(objc_begin_catch, arg0);
    r8 = DY_SDK_CALL(objc_end_catch, r7);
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x45f890;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r1->_darkAppearance = 1;
    r5 = [UIBlurEffect effectWithStyle:11];
    r6 = [[UIVisualEffectView alloc] initWithEffect:r5];
    r1->_pillView = r6;
    r7 = [r1->_pillView setUserInteractionEnabled:0];
    r8 = [r1->_pillView setClipsToBounds:1];
    r9 = [r1->_pillView layer];
    r10 = [(id)r9 setCornerRadius:25];
    r11 = [r1->_pillView layer];
    r12 = [(id)r11 setBorderWidth:0.0];
    r13 = [r1->_pillView layer];
    r14 = [(id)r13 setCornerCurve:(*kCACornerCurveContinuous)];
    r15 = hook_or_fn_0x45fe18(r1->_pillView, @selector(initWithFrame:), (*kCACornerCurveContinuous));
    r16 = [r1->_pillView setAlpha:0.6];
    r17 = [(id)r1 addSubview:r1->_pillView];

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
    r1 = [self pillView];
    r2 = [(id)r1 setOverrideUserInterfaceStyle:((applyAppearanceDark == 0) ? 1 : (1 + 1))];
    r3 = hook_or_fn_0x45c78c(r1, ((applyAppearanceDark == 0) ? 1 : (1 + 1)));
    if (!(r3 & 1)) goto label_0x45f93c;
    r4 = [self pillView];
    r5 = [(id)r4 setEffect:0];
    if (!applyAppearanceDark) goto label_0x45fa10;
    r6 = [UIColor colorWithWhite:0 alpha:v3];
    goto label_0x45fa3c;

label_0x45f93c: ;
    r7 = [UIBlurEffect effectWithStyle:((r6 != 0) ? 11 : 16)];
    r8 = [self pillView];
    r9 = [(id)r8 setEffect:r7];
    r10 = [UIColor clearColor];
    r11 = [self pillView];
    r12 = [(id)r11 setBackgroundColor:r10];
    r13 = [self pillView];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setBorderWidth:0.0];
    r16 = [self dragging];
    goto label_0x45fa90;

label_0x45fa10: ;
    r17 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x45fa3c: ;
    r18 = [self pillView];
    r19 = [(id)r18 setBackgroundColor:r17];
    r20 = [self pillView];
    r21 = [(id)r20 layer];
    r22 = [(id)r21 setBorderWidth:0.0];
    r23 = [self dragging];

label_0x45fa90: ;
    r24 = [self pillView];
    r25 = [(id)r24 setAlpha:d0];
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
    r2 = [self darkAppearance];
    if (!(r1 & 1)) goto label_0x45fb18;
    if (!dragging) goto label_0x45fb40;
    goto label_0x45fb2c;

label_0x45fb18: ;
    if (!dragging) goto label_0x45fb54;

label_0x45fb2c: ;
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale);
    goto label_0x45fb78;

label_0x45fb40: ;
    goto label_0x45fb64;

label_0x45fb54: ;

label_0x45fb64: ;

label_0x45fb78: ;
    r4 = [self pillView];
    r5 = hook_or_fn_0x45f6c0(r4, dragging);
    if (!animated) goto label_0x45fbf4;
    r6 = [UIView animateWithDuration:6 delay:&local_0x30 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x45fc34;

label_0x45fbf4: ;
    r7 = [self pillView];
    r8 = [(id)r7 setAlpha:d0];
    r9 = [self pillView];
    r10 = [(id)r9 setTransform:&local_0x0];

label_0x45fc34: ;

label_0x45fc4c: ;
    return;
}

// [0x45fc50..0x45fd4c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectInset, r2, @selector(layoutSubviews));
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, @selector(layoutSubviews));
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, @selector(layoutSubviews));
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, @selector(layoutSubviews));
    r7 = [self pillView];
    r8 = [(id)r7 setBounds:v2];
    r9 = [self bounds];
    r10 = DY_SDK_CALL(CGRectGetMidX, r9, @selector(layoutSubviews));
    r11 = [self bounds];
    r12 = DY_SDK_CALL(CGRectGetMidY, r11, @selector(layoutSubviews));
    r13 = [self pillView];
    r14 = [(id)r13 setCenter:v2];
    r15 = [self pillView];
    r16 = [(id)r15 layer];
    r17 = [(id)r16 setCornerRadius:0.0];
    r18 = [self pillView];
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

// [0x45fdb4..0x45fdc0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
