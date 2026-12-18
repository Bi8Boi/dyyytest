// ============================================================================
//  DKPromptWindowObserver.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptWindowObserver : UIView
//  Layout    : Binary Class @ 0x8804a8 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 6 methods, 6 helper/hook funcs
//  Class Refs: DKPromptCoordinator, NSArray, UITraitUserInterfaceStyle
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02e504..0x02e540]
DYVal hook_or_fn_0x02e504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(onDismiss));
    if (!r1) goto label_0x02e534;
    r2 = (r1[0x10])(r1, 3, arg2, arg3);

label_0x02e534: ;
    return r1;
}

// [0x02e540..0x02e570] // Refs: DKPromptCoordinator
DYVal hook_or_fn_0x02e540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DKPromptCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(submit:), arg0[0x20]);
    return r1;
}

// [0x02e570..0x02e578]
DYVal hook_or_fn_0x02e570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02dd30(arg0, arg1, arg2, 1);
}

// [0x02e578..0x02e5d4]
DYVal hook_or_fn_0x02e578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0, @selector(copy));
    r2 = hook_or_fn_0x02dc50(&local_0x0, arg1, arg2, arg3);
    return r1;
}

// [0x02e5d4..0x02e604] // Refs: DKPromptCoordinator
DYVal hook_or_fn_0x02e5d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DKPromptCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(dismissOwner:scene:), arg2, arg3);
    return r1;
}

// [0x02e790..0x02e7dc] // GlobalBlock struct @ 0x739e68
DYVal __global_block_invoke_0x02e790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(onLayout));
    if (!r1) goto label_0x02e7d0;
    r2 = DYMsg(arg1, @selector(onLayout));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x02e7d0: ;
    return arg1;
}

#pragma mark - @implementation DKPromptWindowObserver

@implementation DKPromptWindowObserver

// [0x02e604..0x02e6a8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x10;
    DYVal stack_chk_guard;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptWindowObserver")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x02e68c;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setAutoresizingMask:), 18);
    r4 = hook_or_fn_0x038560(r3, 17, 0, 0);
    if (!r4) goto label_0x02e68c;
    r5 = DYMsg(objc_getClass("UITraitUserInterfaceStyle"), @selector(class));
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 1);
    r7 = DYMsg(r1, @selector(registerForTraitChanges:withHandler:), r6, __global_block_0x02e790);
    if (stack_chk_guard != stack_chk_guard) goto label_0x02e6a4;
    return r1;

label_0x02e6a4: ;

label_0x02e68c: ;
    return (id)DYVal();
}

// [0x02e6a8..0x02e704]
- (void)layoutSubviews {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptWindowObserver")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(onLayout));
    if (!r2) goto label_0x02e6fc;
    r3 = DYMsg(self, @selector(onLayout));
    (r3[0x10])(r3, @selector(layoutSubviews));
    return;

label_0x02e6fc: ;
    return;
}

// [0x02e704..0x02e76c]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptWindowObserver")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = hook_or_fn_0x038560(r1, 17, 0, 0);
    if (r2) goto label_0x02e764;
    r3 = DYMsg(self, @selector(onLayout));
    if (!r3) goto label_0x02e764;
    r4 = DYMsg(self, @selector(onLayout));
    (r4[0x10])(r4, 17, 0, 0);
    return;

label_0x02e764: ;
    return;
}

// [0x02e76c..0x02e778]
- (id /* block */)onLayout {
    return self->_onLayout;
}

// [0x02e778..0x02e784]
- (void)setOnLayout:(id /* block */)onLayout {
    self->_onLayout = onLayout;
    return;
}


@end
