// ============================================================================
//  DIInsMoreHitView.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsMoreHitView : UIView
//  Layout    : Binary Class @ 0x8879d8 | Instance Size: 48 bytes
//  Members   : 4 ivars, 4 properties, 16 methods, 14 helper/hook funcs
//  Class Refs: NSMutableSet, NSString, UIColor, UIImageView, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3cdab8..0x3cdb14]
DYVal hook_or_fn_0x3cdab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    g_data_0x88bed1 = 1;
    r1 = DY_SDK_CALL(dispatch_time, 0, 0x5f5e1000, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);
    return r2;
}

// [0x3cdb14..0x3cdb70]
DYVal hook_or_fn_0x3cdb14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    g_data_0x88bed1 = 1;
    r1 = DY_SDK_CALL(dispatch_time, 0, 0x5f5e1000, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);
    return r2;
}

// [0x3cdb70..0x3cdb94]
DYVal hook_or_fn_0x3cdb70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (g_data_0x88f6c8 != arg0[0x20]) goto label_0x3cdb90;
    g_data_0x88bed1 = 0;
    g_data_0x88f6c0 = 0;

label_0x3cdb90: ;
    return v0;
}

// [0x3cdb94..0x3cdbb8]
DYVal hook_or_fn_0x3cdb94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (g_data_0x88f6c8 != arg0[0x20]) goto label_0x3cdbb4;
    g_data_0x88bed1 = 0;
    g_data_0x88f6c0 = 0;

label_0x3cdbb4: ;
    return v0;
}

// [0x3cdbb8..0x3cdc04]
DYVal hook_or_fn_0x3cdbb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3cd778(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(longLongValue), arg2, arg3);
    if (!(r2 & 1)) goto label_0x3cdbf0;
    r3 = [(id)r1 longLongValue];
    goto label_0x3cdbf4;

label_0x3cdbf0: ;
    return 0;

label_0x3cdbf4: ;
    return (DYVal)DYVal();
}

// [0x3cdc04..0x3cdc50]
DYVal hook_or_fn_0x3cdc04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f988 != -1) goto label_0x3cdc38;

label_0x3cdc20: ;
    return g_data_0x88f980;

label_0x3cdc38: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88f988, __global_block_0x3cddc0);
    goto label_0x3cdc20;
    return (DYVal)DYVal();
}

// [0x3cdc50..0x3cdd78] // Refs: NSString
DYVal hook_or_fn_0x3cdc50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30, v8;
    if (arg1 < 29) goto label_0x3cdd74;
    r1 = [(id)arg0 length];
    r2 = hook_or_fn_0x3cdd78(((r1 == 0) ? @"0" : arg0), arg1, arg2, v30);
    r3 = [NSString stringWithFormat:@"rp_%@"];
    r4 = hook_or_fn_0x3cdd78(r3, arg1, @"rp_%@", v30);
    if (arg2 < 1) goto label_0x3cdd60;

label_0x3cdd60: ;
    return ((v8 > 1) ? v8 : (0 + 1));
    return 0;

label_0x3cdd74: ;
    return (DYVal)DYVal();
}

// [0x3cdd78..0x3cddc0]
DYVal hook_or_fn_0x3cdd78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v9;
    r1 = [(id)arg0 UTF8String];
    if (!r1) goto label_0x3cddb0;

label_0x3cdd9c: ;
    if (!v9) goto label_0x3cddb0;
    goto label_0x3cdd9c;
    return 0xcbf29ce484222325;

label_0x3cddb0: ;
    return (DYVal)DYVal();
}

// [0x3cddc0..0x3cddf4] // GlobalBlock struct @ 0x74a7d8 | Refs: NSMutableSet
DYVal __global_block_invoke_0x3cddc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableSet set];
    g_data_0x88f980 = r1;
    return g_data_0x88f980;
}

// [0x3cddf4..0x3cde50]
DYVal hook_or_fn_0x3cddf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x60;
    r1 = DY_SDK_CALL(CGAffineTransformMakeRotation, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x60, &local_0x30, arg2, arg3);
    r4 = [arg0[0x20] repostBtn];
    r5 = [(id)r4 setTransform:&local_0x60];
    return r4;
}

// [0x3cde50..0x3cdf40] // Refs: UIView
DYVal hook_or_fn_0x3cde50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x60, local_0x8, local_0x90;
    DYVal v5, v6, v7;
    r1 = [arg0[0x20] refreshIcon];
    r2 = DY_SDK_CALL(CGAffineTransformMakeRotation, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x90, &local_0x60, arg2, arg3);
    r5 = [arg0[0x20] repostBtn];
    r6 = [(id)r5 setTransform:&local_0x90];
    r7 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return r7;
}

// [0x3cdf40..0x3cdf70]
DYVal hook_or_fn_0x3cdf40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] repostBtn];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x3ce364..0x3ce394]
DYVal hook_or_fn_0x3ce364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] iconView];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x3ce394..0x3ce3c4]
DYVal hook_or_fn_0x3ce394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] iconView];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

#pragma mark - @implementation DIInsMoreHitView

@implementation DIInsMoreHitView

// [0x3cdf70..0x3ce028]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3ce01c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setUserInteractionEnabled:1];
    r5 = [(id)r1 setExclusiveTouch:1];
    r6 = [(id)r1 setIsAccessibilityElement:1];
    r7 = [(id)r1 setAccessibilityLabel:@"更多"];
    r8 = [(id)r1 setAccessibilityTraits:(*UIAccessibilityTraitButton)];
    r9 = hook_or_fn_0x41b9b8(5, 0, (*UIAccessibilityTraitButton));
    r10 = [[UIImageView alloc] initWithImage:r9];
    r1->_iconView = r10;
    r11 = [r1->_iconView setContentMode:1];
    r12 = [r1->_iconView setUserInteractionEnabled:0];
    r13 = [(id)r1 addSubview:r1->_iconView];

label_0x3ce01c: ;
    return r1;
}

// [0x3ce028..0x3ce094]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self iconView];
    r7 = [(id)r6 setFrame:CGRectMake((d0 + -36), -36, 36, 0.5)];
    return;
}

// [0x3ce094..0x3ce0b8]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectInset, r1, pointInside, withEvent);
    return DY_SDK_CALL(CGRectContainsPoint, r2, pointInside, withEvent);
}

// [0x3ce0b8..0x3ce130]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v2, v5, v6;
    r1 = [touchesBegan anyObject];
    if (!r1) goto label_0x3ce0e8;
    r2 = [(id)r1 locationInView:self];
    goto label_0x3ce0ec;

label_0x3ce0ec: ;
    r3 = [self setTouchDownPoint:v2];
    r4 = [self setTrackingTouch:1];
    r5 = [UIView animateWithDuration:6 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return;

label_0x3ce0e8: ;
    return;
}

// [0x3ce130..0x3ce1e4]
- (void)touchesMoved:(id)touchesMoved withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v30, v5, v6;
    r1 = [self trackingTouch];
    if (!r1) goto label_0x3ce1d8;
    r2 = [touchesMoved anyObject];
    if (!r2) goto label_0x3ce1d4;
    r3 = [(id)r2 locationInView:self];
    r4 = [self touchDownPoint];
    r5 = [self touchDownPoint];
    r6 = DY_SDK_CALL(hypot, r5, v30, self, withEvent);
    if (touchesMoved <= 22) goto label_0x3ce1d4;
    r7 = [self setTrackingTouch:0];
    r8 = [UIView animateWithDuration:6 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return;

label_0x3ce1d4: ;
label_0x3ce1d8: ;
    return;
}

// [0x3ce1e4..0x3ce274]
- (void)touchesEnded:(id)touchesEnded withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [self trackingTouch];
    r2 = [self setTrackingTouch:0];
    r3 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if (!r1) goto label_0x3ce26c;
    r4 = [self onTap];
    if (!r4) goto label_0x3ce26c;
    r5 = [self onTap];
    (r5[0x10])(r5, _cmd, 6, &local_0x8);
    return;

label_0x3ce26c: ;
    return;
}

// [0x3ce274..0x3ce2bc]
- (void)touchesCancelled:(id)touchesCancelled withEvent:(id)withEvent {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = [self setTrackingTouch:0];
    r2 = [UIView animateWithDuration:6 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return;
}

// [0x3ce2bc..0x3ce2c8]
- (id)iconView {
    return self->_iconView;
}

// [0x3ce2c8..0x3ce2f4]
- (void)setIconView:(id)iconView {
    self->_iconView = iconView;
    return;
}

// [0x3ce2f4..0x3ce300]
- (CGPoint)touchDownPoint {
    return self->_touchDownPoint;
}

// [0x3ce300..0x3ce30c]
- (void)setTouchDownPoint:(CGPoint)touchDownPoint {
    self->_touchDownPoint = touchDownPoint;
    return;
}

// [0x3ce30c..0x3ce318]
- (BOOL)trackingTouch {
    return self->_trackingTouch;
}

// [0x3ce318..0x3ce324]
- (void)setTrackingTouch:(BOOL)trackingTouch {
    self->_trackingTouch = trackingTouch;
    return;
}

// [0x3ce324..0x3ce330]
- (id /* block */)onTap {
    return self->_onTap;
}

// [0x3ce330..0x3ce33c]
- (void)setOnTap:(id /* block */)onTap {
    self->_onTap = onTap;
    return;
}

// [0x3ce33c..0x3ce364]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
