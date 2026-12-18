// ============================================================================
//  TKKSDockPresentationView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSDockPresentationView : UIView
//  Layout    : Binary Class @ 0x8811c8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 4 helper/hook funcs
//  Class Refs: NSCharacterSet, TKKSRuntime, UIButton, UILabel, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0ce270..0x0ce394] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0ce270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0, @selector(accessibilityLabel));
    r2 = hook_or_fn_0x0ce394(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0ce2ac;
    goto label_0x0ce380;

label_0x0ce2ac: ;
    r3 = hook_or_fn_0x0ce424(arg0, 6);
    if (!(r3 & 1)) goto label_0x0ce2c8;
    goto label_0x0ce384;

label_0x0ce2c8: ;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"innerView"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"label"]);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r4, @[@"currentTitleText"]);
    r7 = hook_or_fn_0x0ce394(r6, r4, @[@"currentTitleText"]);
    if (!(r7 & 1)) goto label_0x0ce33c;
    goto label_0x0ce378;
    r8 = hook_or_fn_0x0ce548(r5, arg0, r4, @[@"currentTitleText"]);
    if (!r8) goto label_0x0ce374;
    r9 = DYMsg(DYVal(1)[0xf60], @selector(safeStringFrom:selectors:), r5, @[@"text"]);
    r10 = hook_or_fn_0x0ce394(r9, arg0, r5, @[@"text"]);
    goto label_0x0ce378;

label_0x0ce374: ;
    return 0;

label_0x0ce33c: ;
label_0x0ce378: ;
label_0x0ce380: ;
label_0x0ce384: ;
    return (DYVal)DYVal();
}

// [0x0ce394..0x0ce424] // Refs: NSCharacterSet
DYVal hook_or_fn_0x0ce394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"返回");
    if ((r3 & 1)) goto label_0x0ce3fc;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"返回推荐");
    if (!(r4 & 1)) goto label_0x0ce404;

label_0x0ce3fc: ;
    goto label_0x0ce414;

label_0x0ce404: ;
    r5 = DYMsg(r2, @selector(isEqualToString:), @"返回首页");
    return r5;

label_0x0ce414: ;
    return (DYVal)DYVal();
}

// [0x0ce424..0x0ce548] // Refs: UIButton, UILabel
DYVal hook_or_fn_0x0ce424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x0ce520;
    if (((arg1 >> 63) & 1)) goto label_0x0ce520;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0ce51c;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x0ce51c;
    r3 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x0ce494;
    r5 = DYMsg(arg0, @selector(text));
    r6 = hook_or_fn_0x0ce394(r5, r3, v30, arg3);
    goto label_0x0ce520;

label_0x0ce494: ;
    r7 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x0ce4c8;
    r9 = DYMsg(arg0, @selector(currentTitle));
    r10 = hook_or_fn_0x0ce394(r9, r7);
    if ((r10 & 1)) goto label_0x0ce53c;
    r11 = DYMsg(arg0, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r12) goto label_0x0ce518;

label_0x0ce4e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ce4f8;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x0ce424((*DYVal(v8))[0], (r5 - 1));
    if ((r14 & 1)) goto label_0x0ce538;
    if ((0 + 1) < r12) goto label_0x0ce4ec;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r15) goto label_0x0ce4e8;

label_0x0ce51c: ;
    if (stack_chk_guard != v8) goto label_0x0ce544;
    return 0;

label_0x0ce53c: ;
    goto label_0x0ce520;

label_0x0ce544: ;

label_0x0ce4c8: ;
label_0x0ce4ec: ;
label_0x0ce4f8: ;
label_0x0ce518: ;
label_0x0ce520: ;
label_0x0ce538: ;
    return (DYVal)DYVal();
}

// [0x0ce548..0x0ce604] // Refs: UIView
DYVal hook_or_fn_0x0ce548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0ce5d8;
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYCallSDK(CGRectIsEmpty, r3, r1, arg2, arg3);
    if ((r4 & 1)) goto label_0x0ce5e0;
    r5 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if (!r5) goto label_0x0ce5e0;

label_0x0ce598: ;
    if (arg0 == 0) goto label_0x0ce5e8;
    r6 = DYMsg(arg0, @selector(isHidden));
    if ((r6 & 1)) goto label_0x0ce5e8;
    r7 = DYMsg(arg0, @selector(alpha));
    if (d0 <= d8) goto label_0x0ce5e8;
    r8 = DYMsg(arg0, @selector(superview));
    goto label_0x0ce598;

label_0x0ce5d8: ;
    goto label_0x0ce5f0;

label_0x0ce5e0: ;
    goto label_0x0ce5ec;
    return 0;

label_0x0ce5e8: ;
label_0x0ce5ec: ;
label_0x0ce5f0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSDockPresentationView

@implementation TKKSDockPresentationView

// [0x0ce604..0x0ce650]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSDockPresentationView")), @selector(hitTest:withEvent:), hitTest, withEvent);
    return ((r1 == self) ? DYVal(0 ) : DYVal(r1));
}

@end
