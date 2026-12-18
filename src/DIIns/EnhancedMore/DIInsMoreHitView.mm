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
    r1 = DYCallSDK(dispatch_time, 0, 0x5f5e1000, arg2, arg3);
    r2 = DYCallSDK(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);
    return r2;
}

// [0x3cdb14..0x3cdb70]
DYVal hook_or_fn_0x3cdb14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    g_data_0x88bed1 = 1;
    r1 = DYCallSDK(dispatch_time, 0, 0x5f5e1000, arg2, arg3);
    r2 = DYCallSDK(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);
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
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(longLongValue), arg2, arg3);
    if (!(r2 & 1)) goto label_0x3cdbf0;
    r3 = DYMsg(r1, @selector(longLongValue));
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
    r1 = DYCallSDK(dispatch_once, 0x88f988, __global_block_0x3cddc0);
    goto label_0x3cdc20;
    return (DYVal)DYVal();
}

// [0x3cdc50..0x3cdd78] // Refs: NSString
DYVal hook_or_fn_0x3cdc50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30, v8;
    if (arg1 < 29) goto label_0x3cdd74;
    r1 = DYMsg(arg0, @selector(length));
    r2 = hook_or_fn_0x3cdd78(((r1 == 0) ? DYVal(@"0" ) : DYVal(arg0)), arg1, arg2, v30);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"rp_%@");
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
    r1 = DYMsg(arg0, @selector(UTF8String));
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
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88f980 = r1;
    return g_data_0x88f980;
}

// [0x3cddf4..0x3cde50]
DYVal hook_or_fn_0x3cddf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x60;
    r1 = DYCallSDK(CGAffineTransformMakeRotation, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGAffineTransformConcat, &local_0x60, &local_0x30, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(repostBtn));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x60);
    return r4;
}

// [0x3cde50..0x3cdf40] // Refs: UIView
DYVal hook_or_fn_0x3cde50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x60, local_0x8, local_0x90;
    DYVal v5, v6, v7;
    r1 = DYMsg(arg0[0x20], @selector(refreshIcon));
    r2 = DYCallSDK(CGAffineTransformMakeRotation, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGAffineTransformConcat, &local_0x90, &local_0x60, arg2, arg3);
    r5 = DYMsg(arg0[0x20], @selector(repostBtn));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x90);
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return r7;
}

// [0x3cdf40..0x3cdf70]
DYVal hook_or_fn_0x3cdf40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(repostBtn));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x3ce364..0x3ce394]
DYVal hook_or_fn_0x3ce364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(iconView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x3ce394..0x3ce3c4]
DYVal hook_or_fn_0x3ce394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(iconView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

#pragma mark - @implementation DIInsMoreHitView

@implementation DIInsMoreHitView

// [0x3cdf70..0x3ce028]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreHitView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3ce01c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setUserInteractionEnabled:), 1);
    r5 = DYMsg(r1, @selector(setExclusiveTouch:), 1);
    r6 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r7 = DYMsg(r1, @selector(setAccessibilityLabel:), @"更多");
    r8 = DYMsg(r1, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitButton));
    r9 = hook_or_fn_0x41b9b8(5, 0, DYVal(UIAccessibilityTraitButton));
    r10 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r9);
    ((DIInsMoreHitView *)(id)DYVal(r1))->_iconView = r10;
    r11 = DYMsg(((DIInsMoreHitView *)(id)DYVal(r1))->_iconView, @selector(setContentMode:), 1);
    r12 = DYMsg(((DIInsMoreHitView *)(id)DYVal(r1))->_iconView, @selector(setUserInteractionEnabled:), 0);
    r13 = DYMsg(r1, @selector(addSubview:), ((DIInsMoreHitView *)(id)DYVal(r1))->_iconView);

label_0x3ce01c: ;
    return r1;
}

// [0x3ce028..0x3ce094]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreHitView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(iconView));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake((d0 + -36), -36, 36, 0.5));
    return;
}

// [0x3ce094..0x3ce0b8]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectInset, r1, pointInside, withEvent);
    return DYCallSDK(CGRectContainsPoint, r2, pointInside, withEvent);
}

// [0x3ce0b8..0x3ce130]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v2, v5, v6;
    r1 = DYMsg(touchesBegan, @selector(anyObject));
    if (!r1) goto label_0x3ce0e8;
    r2 = DYMsg(r1, @selector(locationInView:), self);
    goto label_0x3ce0ec;

label_0x3ce0ec: ;
    r3 = DYMsg(self, @selector(setTouchDownPoint:), v2);
    r4 = DYMsg(self, @selector(setTrackingTouch:), 1);
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
    return;

label_0x3ce0e8: ;
    return;
}

// [0x3ce130..0x3ce1e4]
- (void)touchesMoved:(id)touchesMoved withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v30, v5, v6;
    r1 = DYMsg(self, @selector(trackingTouch));
    if (!r1) goto label_0x3ce1d8;
    r2 = DYMsg(touchesMoved, @selector(anyObject));
    if (!r2) goto label_0x3ce1d4;
    r3 = DYMsg(r2, @selector(locationInView:), self);
    r4 = DYMsg(self, @selector(touchDownPoint));
    r5 = DYMsg(self, @selector(touchDownPoint));
    r6 = DYCallSDK(hypot, r5, v30, self, withEvent);
    if (touchesMoved <= 22) goto label_0x3ce1d4;
    r7 = DYMsg(self, @selector(setTrackingTouch:), 0);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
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
    r1 = DYMsg(self, @selector(trackingTouch));
    r2 = DYMsg(self, @selector(setTrackingTouch:), 0);
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    if (!r1) goto label_0x3ce26c;
    r4 = DYMsg(self, @selector(onTap));
    if (!r4) goto label_0x3ce26c;
    r5 = DYMsg(self, @selector(onTap));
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
    r1 = DYMsg(self, @selector(setTrackingTouch:), 0);
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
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


@end
