// ============================================================================
//  DY778LiveEntryRecord.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveEntryRecord : NSObject
//  Layout    : Binary Class @ 0x8858e0 | Instance Size: 56 bytes
//  Members   : 7 ivars, 7 properties, 15 methods, 8 helper/hook funcs
//  Class Refs: NSString, NSThread, UINavigationController, UIViewController
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2cc244..0x2cc278]
DYVal hook_or_fn_0x2cc244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2cbaa8(arg0[0x20], *(arg0 + 0x38), arg2, arg3);
    return *(arg0 + 0x38);
}

// [0x2cc278..0x2cc28c]
DYVal hook_or_fn_0x2cc278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x2cc288;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg0[0x20][0x10], arg3);

label_0x2cc288: ;
    return v0;
}

// [0x2cc28c..0x2cc3b0] // Refs: NSString
DYVal hook_or_fn_0x2cc28c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard, v8;
    if (!arg0) goto label_0x2cc370;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2cc370;
    r2 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r3 = DYCallSDK(class_getInstanceMethod, r2, arg1, arg2, arg3);
    if (!r3) goto label_0x2cc374;
    r4 = DYCallSDK(method_getNumberOfArguments, r3, arg1, arg2, arg3);
    r5 = DYMsg(arg3, @selector(count));
    if (cond != 0) goto label_0x2cc370;
    r6 = DYCallSDK(method_getReturnType, r3, &local_0x0, 128, arg3);
    r7 = DYCallSDK(strcmp, &local_0x0, arg2, 128, arg3);
    if (r7) goto label_0x2cc370;
    r8 = DYMsg(arg3, @selector(count));
    if (0 >= r8) goto label_0x2cc3a4;
    r9 = DYCallSDK(method_getArgumentType, r3, (0 + 2), &local_0x0, 128);
    r10 = DYMsg(arg3, @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), &local_0x0);
    r12 = DYMsg(r10, @selector(isEqualToString:), r11);
    if ((r12 & 1)) goto label_0x2cc314;

label_0x2cc370: ;
    if (stack_chk_guard != v8) goto label_0x2cc3ac;
    return 0;

label_0x2cc3a4: ;
    goto label_0x2cc374;

label_0x2cc3ac: ;

label_0x2cc314: ;
label_0x2cc374: ;
    return (DYVal)DYVal();
}

// [0x2cc3b0..0x2cc5e8] // Refs: UINavigationController, UIViewController
DYVal hook_or_fn_0x2cc3b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v30;
    if (!(arg0[0x38][0x8][0x18] & 1)) goto label_0x2cc3d4;
    return arg0;
    *(arg0[0x38][0x8] + 0x18) = 1;
    return (arg0[0x28][0x10])(arg0[0x28], v30, arg2, arg3);
    if (!arg0[0x28]) goto label_0x2cc3fc;
    r1 = DYMsg(arg0[0x28], v30, arg0[0x20]);
    if (!(r1 & 1)) goto label_0x2cc428;

label_0x2cc3f4: ;
    goto label_0x2cc40c;

label_0x2cc3fc: ;

label_0x2cc404: ;
    r2 = hook_or_fn_0x192488();

label_0x2cc408: ;

label_0x2cc40c: ;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x30][0x10], v30);

label_0x2cc428: ;
    r3 = (arg0[0x28][0x10])(arg0[0x28]);
    if (!r3) goto label_0x2cc4dc;
    r4 = DYCallSDK(NSSelectorFromString, @"viewControllerForURLString:");
    r5 = hook_or_fn_0x2cc28c(arg0[0x40], r4, "@", @[@"@"]);
    if (!(r5 & 1)) goto label_0x2cc4d8;
    r6 = hook_or_fn_0x19161c(r5, r4, "@", @[@"@"]);
    r7 = DYMsg(r6, @selector(navigationController));
    r8 = DYMsg(r6, @selector(viewIfLoaded));
    r9 = DYMsg(r8, @selector(window));
    if (!r9) goto label_0x2cc4c8;
    if (!r7) goto label_0x2cc4c8;
    r10 = DYMsg(r7, @selector(transitionCoordinator));
    if (!r10) goto label_0x2cc4f4;

label_0x2cc4dc: ;
    return (arg0[0x28][0x10])(arg0[0x28]);
    if (!(arg0[0x28] & 1)) goto label_0x2cc408;
    goto label_0x2cc404;

label_0x2cc4f4: ;
    r11 = DYMsg(r7, @selector(presentedViewController));
    if (r11) goto label_0x2cc4d0;
    r12 = DYMsg(arg0[0x40], r4, arg0[0x20]);
    r13 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, arg0[0x20]);
    if (!(r14 & 1)) goto label_0x2cc4cc;
    r15 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r12, r15, arg0[0x20]);
    if (((r12 == r6) & 1)) goto label_0x2cc4cc;
    r17 = DYMsg(r12, @selector(parentViewController));
    if (r17) goto label_0x2cc4c8;
    r18 = DYMsg(r12, @selector(presentingViewController));
    if (r18) goto label_0x2cc4cc;
    r19 = DYMsg(r7, @selector(pushViewController:animated:), r12, 1);
    r20 = DYMsg(r7, @selector(topViewController));
    if (r20 == r12) goto label_0x2cc3f4;
    goto label_0x2cc4dc;
    if (r15 != 1) goto label_0x2cc5e4;
    r21 = DYCallSDK(objc_begin_catch, arg0[0x20], r15, r12, 1);
    r22 = DYCallSDK(objc_end_catch, r21, r15, r12, 1);
    goto label_0x2cc4dc;

label_0x2cc5e4: ;
    r23 = __Unwind_Resume();

label_0x2cc3d4: ;
label_0x2cc4c8: ;
label_0x2cc4cc: ;
label_0x2cc4d0: ;
label_0x2cc4d8: ;
    return (DYVal)DYVal();
}

// [0x2cc5e8..0x2cc640]
DYVal hook_or_fn_0x2cc5e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v8;
    if (!(arg0[0x30][0x8][0x18] & 1)) goto label_0x2cc5fc;
    return arg0;

label_0x2cc5fc: ;
    *(v8 + 0x18) = 1;
    return (v0[0x20][0x10])(v0[0x20]);
    r1 = hook_or_fn_0x192488(((v0[0x20] != 0) ? DYVal(@"观众榜未能关闭，请关闭后重新打开榜单再试" ) : DYVal(@"直播间或账号已变化，已取消打开主页")));
    return (v0[0x28][0x10])(v0[0x28], 0, v0[0x28][0x10]);
}

// [0x2cc640..0x2cc674] // Refs: NSThread
DYVal hook_or_fn_0x2cc640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2cc664;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x2cc664: ;
    return DYCallSDK(dispatch_async, dispatch_main_q, arg0[0x20]);
}

// [0x2cc674..0x2cc698]
DYVal hook_or_fn_0x2cc674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
}

// [0x2cc698..0x2cc6bc]
DYVal hook_or_fn_0x2cc698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 7, arg3);
}

#pragma mark - @implementation DY778LiveEntryRecord

@implementation DY778LiveEntryRecord

// [0x2cc6bc..0x2cc6d0]
- (id)control {
    return self->_control;
}

// [0x2cc6d0..0x2cc6d4]
- (void)setControl:(id)control {
    self->_control = control;
    return;
}

// [0x2cc6d4..0x2cc6d8]
- (id)identifier {
    return self->_identifier;
}

// [0x2cc6d8..0x2cc6dc]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x2cc6dc..0x2cc6e0]
- (id)title {
    return self->_title;
}

// [0x2cc6e0..0x2cc6e4]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x2cc6e4..0x2cc6e8]
- (id)detail {
    return self->_detail;
}

// [0x2cc6e8..0x2cc6ec]
- (void)setDetail:(id)detail {
    self->_detail = detail;
    return;
}

// [0x2cc6ec..0x2cc6f0]
- (id)icon {
    return self->_icon;
}

// [0x2cc6f0..0x2cc70c]
- (void)setIcon:(id)icon {
    self->_icon = icon;
    return;
}

// [0x2cc70c..0x2cc710]
- (BOOL)requestedHidden {
    return self->_requestedHidden;
}

// [0x2cc710..0x2cc714]
- (void)setRequestedHidden:(BOOL)requestedHidden {
    self->_requestedHidden = requestedHidden;
    return;
}

// [0x2cc714..0x2cc718]
- (BOOL)synthetic {
    return self->_synthetic;
}

// [0x2cc718..0x2cc71c]
- (void)setSynthetic:(BOOL)synthetic {
    self->_synthetic = synthetic;
    return;
}


@end
