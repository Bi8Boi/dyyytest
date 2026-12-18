// ============================================================================
//  DY778OverlaySession.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778OverlaySession : NSObject <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x885d68 | Instance Size: 112 bytes
//  Members   : 7 ivars, 11 properties, 19 methods, 6 helper/hook funcs
//  Class Refs: DY778LiveFloatingButton, DY778LuckyCard, NSNotificationCenter, UIApplication, UIControl, UITextField, UITextView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2e2910..0x2e2ba4] // Refs: UIApplication, UIControl
DYVal hook_or_fn_0x2e2910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!arg1) goto label_0x2e2954;
    r2 = DYMsg(arg1, @selector(type));
    if (!r2) goto label_0x2e295c;

label_0x2e294c: ;
    goto label_0x2e2b8c;

label_0x2e2954: ;
    goto label_0x2e2aa4;

label_0x2e295c: ;
    r3 = DYMsg(arg1, @selector(view));
    if (r3 == r1) goto label_0x2e299c;
    r4 = DYMsg(arg1, @selector(view));
    r5 = DYMsg(r4, @selector(isDescendantOfView:), r1);
    if (!r5) goto label_0x2e294c;
    goto label_0x2e29a0;

label_0x2e29a0: ;
    r6 = DYMsg(arg1, @selector(view));
    if (!r6) goto label_0x2e2a90;
    r7 = DYMsg(r6, @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7);
    r9 = DYMsg(r8, @selector(lowercaseString));
    r10 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r6, r10);
    if ((r11 & 1)) goto label_0x2e2a98;
    r12 = DYMsg(r6, @selector(conformsToProtocol:), g_data_0x878b68);
    if ((r12 & 1)) goto label_0x2e2a98;
    r13 = DYMsg(r9, @selector(containsString:), @"flex");
    if ((r13 & 1)) goto label_0x2e2a98;
    r14 = DYMsg(r9, @selector(containsString:), @"popup");
    if ((r14 & 1)) goto label_0x2e2a98;
    r15 = DYMsg(r9, @selector(containsString:), @"alert");
    if ((r15 & 1)) goto label_0x2e2a98;
    r16 = DYMsg(r9, @selector(containsString:), @"keyboard");
    if ((r16 & 1)) goto label_0x2e2a98;
    r17 = DYMsg(r9, @selector(containsString:), @"sheet");
    if (r17) goto label_0x2e2a98;
    if (r6 == r1) goto label_0x2e2a90;
    r18 = DYMsg(r6, @selector(superview));
    if (r18) goto label_0x2e29d0;

label_0x2e2a90: ;
    goto label_0x2e2aa0;

label_0x2e2aa4: ;
    r19 = DYMsg(r1, @selector(window));
    if (!r19) goto label_0x2e2ac4;
    r20 = DYMsg(arg0, @selector(isBeingDismissed));
    if (!(r20 & 1)) goto label_0x2e2acc;

label_0x2e2ac4: ;
    goto label_0x2e2ad4;
    r21 = DYMsg(arg0, @selector(isMovingFromParentViewController));
    r22 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r23 = DYMsg(r22, @selector(applicationState));
    if (!arg0) goto label_0x2e2b5c;

label_0x2e2b00: ;
    r24 = DYMsg(arg0, @selector(presentedViewController));
    if (!r24) goto label_0x2e2b38;
    r25 = DYMsg(arg0, @selector(presentedViewController));
    r26 = DYMsg(r25, @selector(isBeingDismissed));
    if (!r26) goto label_0x2e2b58;

label_0x2e2b38: ;
    r27 = DYMsg(arg0, @selector(parentViewController));
    if (!r27) goto label_0x2e2b5c;
    goto label_0x2e2b00;
    r28 = hook_or_fn_0x2e2ba4(r1);
    return ((r27 != 0) ? 0 : ((r23 == 0) ? r21 : (0 + 1)));

label_0x2e299c: ;
label_0x2e29d0: ;
label_0x2e2a98: ;
label_0x2e2aa0: ;
label_0x2e2acc: ;
label_0x2e2ad4: ;
label_0x2e2b58: ;
label_0x2e2b5c: ;
label_0x2e2b8c: ;
    return (DYVal)DYVal();
}

// [0x2e2ba4..0x2e2ca8] // Refs: UITextField, UITextView
DYVal hook_or_fn_0x2e2ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x2e2bdc;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x2e2bdc;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x2e2bf8;

label_0x2e2bdc: ;
    if (stack_chk_guard != v8) goto label_0x2e2ca4;
    return 0;
    r3 = DYMsg(arg0, @selector(isFirstResponder));
    if (!r3) goto label_0x2e2c44;
    r4 = DYMsg(arg0, @selector(conformsToProtocol:), g_data_0x878b68);
    if ((r4 & 1)) goto label_0x2e2c3c;
    r5 = DYMsg(objc_getClass("UITextField"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, g_data_0x878b68);
    if ((r6 & 1)) goto label_0x2e2c3c;
    r7 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7, g_data_0x878b68);
    if (!(r8 & 1)) goto label_0x2e2c44;

label_0x2e2c3c: ;
    goto label_0x2e2be0;
    r9 = DYMsg(arg0, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x2e2c9c;

label_0x2e2c64: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2e2c74;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x2e2ba4((*DYVal(v8))[0]);
    if ((r12 & 1)) goto label_0x2e2c98;
    if ((0 + 1) < r10) goto label_0x2e2c68;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x2e2c64;
    goto label_0x2e2c9c;

label_0x2e2c98: ;
    goto label_0x2e2be0;

label_0x2e2ca4: ;

label_0x2e2be0: ;
label_0x2e2bf8: ;
label_0x2e2c44: ;
label_0x2e2c68: ;
label_0x2e2c74: ;
label_0x2e2c9c: ;
    return (DYVal)DYVal();
}

// [0x2e2ca8..0x2e3018] // Refs: DY778LiveFloatingButton, DY778LuckyCard
DYVal hook_or_fn_0x2e2ca8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x100, local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x2e2e40;
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYMsg(r1, @selector(safeAreaInsets));
    r4 = hook_or_fn_0x2e3018(r3, v30, arg2, arg3);
    r5 = DYCallSDK(CGRectInset, r4, v30, arg2, arg3);
    r6 = DYMsg(r1, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r7) goto label_0x2e2e5c;

label_0x2e2d5c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2e2d6c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x2e2d6c: ;
    if (v8[0] == arg0) goto label_0x2e2e24;
    r9 = DYMsg(v8[0], @selector(isHidden));
    if ((r9 & 1)) goto label_0x2e2e24;
    r10 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x2e2e24;
    r11 = DYMsg(v8[0], @selector(frame));
    r12 = DYCallSDK(CGRectIsEmpty, r11);
    if ((r12 & 1)) goto label_0x2e2e24;
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"DY778LiveFloatingButton"));
    if ((r13 & 1)) goto label_0x2e2dbc;
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"DY778LuckyCard"));
    if (!(r14 & 1)) goto label_0x2e2e24;

label_0x2e2dbc: ;
    if (0 == 16) goto label_0x2e2e4c;
    r15 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be71);
    r16 = DYMsg(r15, @selector(placed));
    if (!r16) goto label_0x2e2df0;
    r17 = DYMsg(r15, @selector(interacting));
    if (!(r17 & 1)) goto label_0x2e2df8;
    r18 = DYMsg(v8[0], @selector(frame));
    goto label_0x2e2e00;

label_0x2e2df8: ;
    r19 = DYMsg(r15, @selector(restingFrame));
    if ((0 + 1) < r7) goto label_0x2e2d60;
    r20 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r20) goto label_0x2e2d5c;
    goto label_0x2e2e60;
    goto label_0x2e2fd4;
    goto label_0x2e2fc0;

label_0x2e2e5c: ;
    r21 = hook_or_fn_0x190cc4(@"liveEntries.snapToEdge");
    if (!r21) goto label_0x2e2f9c;
    r22 = hook_or_fn_0x2e301c(r21);
    if (!r22) goto label_0x2e2fc8;
    r23 = hook_or_fn_0x2e301c(r22);
    if (!r23) goto label_0x2e2fc8;
    if (d10 > d9) goto label_0x2e2fd4;
    r24 = hook_or_fn_0x2e3068(&local_0x100, 0);
    r25 = hook_or_fn_0x2e3068(&local_0x100, 0);
    r26 = hook_or_fn_0x2e301c(r25, 0);
    if (!r26) goto label_0x2e2fd4;
    r27 = hook_or_fn_0x2e301c(r26, 0);
    if (!r27) goto label_0x2e3000;
    goto label_0x2e2fd4;

label_0x2e2f9c: ;
    r28 = hook_or_fn_0x2e3068(&local_0x100, 0);

label_0x2e2fc0: ;
    goto label_0x2e2fd4;

label_0x2e2fc8: ;
    if (stack_chk_guard != v8) goto label_0x2e3014;
    return v30;

label_0x2e3000: ;
    goto label_0x2e2fd4;

label_0x2e3014: ;

label_0x2e2d60: ;
label_0x2e2df0: ;
label_0x2e2e00: ;
label_0x2e2e24: ;
label_0x2e2e40: ;
label_0x2e2e4c: ;
label_0x2e2e60: ;
label_0x2e2fd4: ;
    return (DYVal)DYVal();
}

// [0x2e3018..0x2e301c]
DYVal hook_or_fn_0x2e3018(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x2e301c..0x2e3068]
DYVal hook_or_fn_0x2e301c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    DYVal v0, v10, v9;
    double d2 = 0.0, d3 = 0.0;
    if (v10 > 9218868437227405311) goto label_0x2e3064;
    if (((v9 > 9218868437227405311) & 1)) goto label_0x2e3064;
    tmp1 = (((v9 > 9218868437227405311) >= 0x7ff0000000000000) ? 0 : ((d3 <= 0.0) ? 0 : (d2 > 0.0)));

label_0x2e3064: ;
    return v0;
}

// [0x2e3068..0x2e3308]
DYVal hook_or_fn_0x2e3068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x140, local_0x28;
    DYVal stack_chk_guard, v12, v13, v14, v15, v16, v30, v8, v9;
    double d10 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d4 = 0.0, d5 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x2e301c(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x2e32d8;
    r2 = hook_or_fn_0x2e301c(r1, arg1, v30, arg3);
    if (arg1 > 16) goto label_0x2e32d8;
    if (!r2) goto label_0x2e32d8;
    if (d4 > d15) goto label_0x2e32dc;
    r3 = DYCallSDK(bzero, (&local_0x140 + 0x18), 256, v30, arg3);
    r4 = DYCallSDK(bzero, (&local_0x28 + 0x18), 256, v30, arg3);
    if (!arg1) goto label_0x2e31c0;

label_0x2e315c: ;
    r5 = hook_or_fn_0x2e301c();
    if (!r5) goto label_0x2e32d4;
    (&local_0x140)[3] = ((d12 - 0.0) + -8);
    (&local_0x28)[3] = ((d9 - d10) + -8);
    (&local_0x140)[(3 + 1)] = ((d12 + d14) + 8);
    (&local_0x28)[(3 + 1)] = ((d9 + d13) + 8);
    if ((arg1 - 1)) goto label_0x2e315c;

label_0x2e31c0: ;

label_0x2e31f0: ;
    if (v8 == v9) goto label_0x2e32dc;

label_0x2e321c: ;
    if (v13 == v9) goto label_0x2e32cc;
    if ((v14 & 1)) goto label_0x2e32c4;
    if (v12[v13] > d8) goto label_0x2e32c4;

label_0x2e3248: ;
    if (arg1 == v15) goto label_0x2e3294;
    if (d5 <= ((0.0 + (*DYVal(v16))) + d4)) goto label_0x2e3288;
    if (0.0 > ((((0.0 + (*DYVal(v16))) + d4) + v16[0x8]) + d4)) goto label_0x2e3298;

label_0x2e3288: ;
    goto label_0x2e3248;

label_0x2e3294: ;

label_0x2e3298: ;
    if (v15 <= arg1) goto label_0x2e32c4;

label_0x2e32c4: ;
    goto label_0x2e321c;

label_0x2e32cc: ;
    goto label_0x2e31f0;

label_0x2e32d4: ;

label_0x2e32dc: ;
    if (stack_chk_guard != v8) goto label_0x2e3304;
    return v30;

label_0x2e3304: ;

label_0x2e32d8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778OverlaySession

@implementation DY778OverlaySession

// [0x2e2688..0x2e275c]
- (void)toggle:(id)toggle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(toggle, @selector(state));
    if (r1 != 3) goto label_0x2e2754;
    r2 = DYMsg(self, @selector(host));
    r3 = DYMsg(self, @selector(roomID));
    r4 = hook_or_fn_0x302d00(r2, r3, toggle);
    if (!r4) goto label_0x2e2744;
    r5 = DYMsg(self, @selector(host));
    r6 = hook_or_fn_0x2e2910(r5, 0, toggle);
    if (!r6) goto label_0x2e2754;
    r7 = DYMsg(self, @selector(hidden));
    r8 = DYMsg(self, @selector(setHidden:), toggle);
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(self, @selector(root));
    r11 = DYMsg(r9, @selector(postNotificationName:object:), @"DY778LiveOverlaysVisibilityDidChange", r10);
    return;

label_0x2e2754: ;
    return;

label_0x2e2744: ;
    return;
}

// [0x2e275c..0x2e27d0]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(host));
    r2 = DYMsg(self, @selector(roomID));
    r3 = hook_or_fn_0x302d00(r1, r2, gestureRecognizerShouldBegin);
    if (!r3) goto label_0x2e27b8;
    r4 = DYMsg(self, @selector(host));
    r5 = hook_or_fn_0x2e2910(r4, 0, gestureRecognizerShouldBegin);
    goto label_0x2e27bc;

label_0x2e27b8: ;
    return 0;

label_0x2e27bc: ;
    return (BOOL)DYVal();
}

// [0x2e27d0..0x2e2868]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(host));
    r2 = DYMsg(self, @selector(roomID));
    r3 = hook_or_fn_0x302d00(r1, r2, gestureRecognizer, shouldReceiveTouch);
    if (!r3) goto label_0x2e283c;
    r4 = DYMsg(self, @selector(host));
    r5 = hook_or_fn_0x2e2910(r4, shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    goto label_0x2e2840;

label_0x2e283c: ;
    if ((0 & 1)) goto label_0x2e2854;
    r6 = DYMsg(gestureRecognizer, @selector(setState:), 5);
    return 0;

label_0x2e2840: ;
label_0x2e2854: ;
    return (BOOL)DYVal();
}

// [0x2e2868..0x2e286c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    return 1;
}

// [0x2e286c..0x2e2880]
- (id)host {
    return self->_host;
}

// [0x2e2880..0x2e2884]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x2e2884..0x2e2898]
- (id)root {
    return self->_root;
}

// [0x2e2898..0x2e289c]
- (void)setRoot:(id)root {
    self->_root = root;
    return;
}

// [0x2e289c..0x2e28a0]
- (id)roomID {
    return self->_roomID;
}

// [0x2e28a0..0x2e28a4]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x2e28a4..0x2e28a8]
- (id)gesture {
    return self->_gesture;
}

// [0x2e28a8..0x2e28c4]
- (void)setGesture:(id)gesture {
    self->_gesture = gesture;
    return;
}

// [0x2e28c4..0x2e28c8]
- (BOOL)hidden {
    return self->_hidden;
}

// [0x2e28c8..0x2e28cc]
- (void)setHidden:(BOOL)hidden {
    self->_hidden = hidden;
    return;
}

// [0x2e28cc..0x2e28d8]
- (CGRect)bounds {
    return self->_bounds;
}

// [0x2e28d8..0x2e28e4]
- (void)setBounds:(CGRect)bounds {
    self->_bounds = bounds;
    return;
}

// [0x2e28e4..0x2e28e8]
- (UIEdgeInsets)insets {
    return self->_insets;
}

// [0x2e28e8..0x2e28ec]
- (void)setInsets:(UIEdgeInsets)insets {
    self->_insets = insets;
    return;
}


@end
