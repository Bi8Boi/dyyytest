// ============================================================================
//  DY778PKNodes.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778PKNodes : NSObject
//  Layout    : Binary Class @ 0x885db8 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 6 helper/hook funcs
//  Class Refs: NSMapTable, NSNotificationCenter, NSThread, UIView, UIViewController
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2e3308..0x2e337c] // Refs: NSMapTable, NSThread
DYVal hook_or_fn_0x2e3308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (arg0 == arg1) goto label_0x2e336c;
    if (!arg1) goto label_0x2e336c;
    if (!arg0) goto label_0x2e336c;
    if (!r1) goto label_0x2e336c;
    if (g_data_0x88bba0) goto label_0x2e3368;
    r2 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToWeakObjectsMapTable));
    g_data_0x88bba0 = r2;
    r3 = DYMsg(g_data_0x88bba0, @selector(setObject:forKey:), arg1, arg0);
    return arg0;

label_0x2e3368: ;
label_0x2e336c: ;
    return (DYVal)DYVal();
}

// [0x2e337c..0x2e33e0] // Refs: NSThread
DYVal hook_or_fn_0x2e337c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x2e33cc;
    if (!arg1) goto label_0x2e33cc;
    if (!r1) goto label_0x2e33cc;
    r2 = DYMsg(g_data_0x88bba0, @selector(objectForKey:), arg0);
    return (r2 == arg1);

label_0x2e33cc: ;
    return (DYVal)DYVal();
}

// [0x2e33e0..0x2e3568] // Refs: NSThread
DYVal hook_or_fn_0x2e33e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x2e354c;
    if (!r1) goto label_0x2e354c;
    r2 = DYMsg(g_data_0x88bba0, @selector(keyEnumerator));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x2e34b0;

label_0x2e3430: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2e3440;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    r7 = DYMsg(g_data_0x88bba0, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (r7 != arg0) goto label_0x2e348c;
    goto label_0x2e3498;
    r8 = DYMsg(r6, @selector(isHidden));
    if (!(r8 & 1)) goto label_0x2e3540;
    if ((0 + 1) < r3) goto label_0x2e3434;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x2e3430;
    if (!arg0) goto label_0x2e3538;

label_0x2e34c4: ;
    if (0 == 64) goto label_0x2e3538;
    r10 = DYMsg(arg0, @selector(presentedViewController));
    if (!r10) goto label_0x2e3518;

label_0x2e34e8: ;
    if (!32) goto label_0x2e3518;
    r11 = hook_or_fn_0x2e337c(r10, arg0);
    if ((r11 & 1)) goto label_0x2e3540;
    r12 = DYMsg(r10, @selector(presentedViewController));
    if (r12) goto label_0x2e34e8;
    r13 = DYMsg(arg0, @selector(parentViewController));
    if (r13) goto label_0x2e34c4;

label_0x2e3538: ;
    goto label_0x2e3548;
    if (stack_chk_guard != v8) goto label_0x2e3564;
    return 1;

label_0x2e3564: ;

label_0x2e3434: ;
label_0x2e3440: ;
label_0x2e348c: ;
label_0x2e3498: ;
label_0x2e34b0: ;
label_0x2e3518: ;
label_0x2e3540: ;
label_0x2e3548: ;
label_0x2e354c: ;
    return (DYVal)DYVal();
}

// [0x2e3568..0x2e3630] // Refs: NSThread
DYVal hook_or_fn_0x2e3568(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x2e3620;
    if (!r1) goto label_0x2e3620;
    if (!arg0) goto label_0x2e3620;

label_0x2e35a0: ;
    if (0 == 64) goto label_0x2e3618;
    r2 = DYMsg(arg0, @selector(presentedViewController));
    if (!r2) goto label_0x2e35f4;

label_0x2e35c4: ;
    if (!32) goto label_0x2e3614;
    r3 = hook_or_fn_0x2e337c(r2, arg0);
    if (!r3) goto label_0x2e3614;
    r4 = DYMsg(r2, @selector(presentedViewController));
    if (r4) goto label_0x2e35c4;

label_0x2e35f4: ;
    r5 = DYMsg(arg0, @selector(parentViewController));
    if (!r5) goto label_0x2e3620;
    goto label_0x2e35a0;
    return 1;

label_0x2e3614: ;
label_0x2e3618: ;
label_0x2e3620: ;
    return (DYVal)DYVal();
}

// [0x2e3630..0x2e36e8] // Refs: UIView, UIViewController
DYVal hook_or_fn_0x2e3630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal cond, v0;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2e3670;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    goto label_0x2e3684;

label_0x2e3670: ;
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);

label_0x2e3684: ;
    if (!((cond != 0) ? DYVal(arg0 ) : DYVal(0))) goto label_0x2e36c0;
    r6 = DYCallSDK(objc_getAssociatedObject, ((cond != 0) ? DYVal(arg0 ) : DYVal(0)), 0x88be7d);
    if (r6) goto label_0x2e36c8;
    r7 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(0)), @selector(superview));
    if (r7) goto label_0x2e3690;

label_0x2e36c0: ;
    goto label_0x2e36d4;

label_0x2e36c8: ;
    r8 = DYMsg(v0, @selector(hidden));
    return r8;

label_0x2e3690: ;
label_0x2e36d4: ;
    return (DYVal)DYVal();
}

// [0x2e36e8..0x2e38cc] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x2e36e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88be70, arg2, arg3);
    r3 = DYMsg(r2, @selector(setRoomID:), 0);
    r4 = DYMsg(r2, @selector(setClockRecord:), 0);
    r5 = DYMsg(r2, @selector(close));
    r6 = DYMsg(r2, @selector(button));
    r7 = DYMsg(r6, @selector(removeFromSuperview));
    r8 = DYMsg(arg0, @selector(viewIfLoaded));
    r9 = DYMsg(r8, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x2e37d4;

label_0x2e3790: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2e37a0;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88be6f);
    if (!r12) goto label_0x2e37c0;
    r13 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 1);
    if ((0 + 1) < r10) goto label_0x2e3794;
    r14 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x2e3790;
    r15 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be7d, &local_0x0, &local_0x48);
    r16 = DYMsg(r15, @selector(setHidden:), 1);
    r17 = DYMsg(r15, @selector(gesture));
    r18 = DYMsg(r17, @selector(view));
    r19 = DYMsg(r15, @selector(gesture));
    r20 = DYMsg(r18, @selector(removeGestureRecognizer:), r19);
    r21 = DYMsg(r15, @selector(setGesture:), 0);
    r22 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be7d, 0, 1);
    r23 = DYMsg(r15, @selector(root));
    if (!r23) goto label_0x2e38a8;
    r24 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r25 = DYMsg(r15, @selector(root));
    r26 = DYMsg(r24, @selector(postNotificationName:object:), @"DY778LiveOverlaysVisibilityDidChange", r25);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2e38c8;
    return r15;

label_0x2e38c8: ;

label_0x2e3794: ;
label_0x2e37a0: ;
label_0x2e37c0: ;
label_0x2e37d4: ;
label_0x2e38a8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778PKNodes

@implementation DY778PKNodes

// [0x2e38cc..0x2e38e0]
- (id)bar {
    return self->_bar;
}

// [0x2e38e0..0x2e38e4]
- (void)setBar:(id)bar {
    self->_bar = bar;
    return;
}

// [0x2e38e4..0x2e38f8]
- (id)mine {
    return self->_mine;
}

// [0x2e38f8..0x2e38fc]
- (void)setMine:(id)mine {
    self->_mine = mine;
    return;
}

// [0x2e38fc..0x2e3910]
- (id)other {
    return self->_other;
}

// [0x2e3910..0x2e3914]
- (void)setOther:(id)other {
    self->_other = other;
    return;
}

// [0x2e3914..0x2e3928]
- (id)left {
    return self->_left;
}

// [0x2e3928..0x2e392c]
- (void)setLeft:(id)left {
    self->_left = left;
    return;
}

// [0x2e392c..0x2e3940]
- (id)right {
    return self->_right;
}

// [0x2e3940..0x2e3944]
- (void)setRight:(id)right {
    self->_right = right;
    return;
}


@end
