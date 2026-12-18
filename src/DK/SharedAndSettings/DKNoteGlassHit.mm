// ============================================================================
//  DKNoteGlassHit.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKNoteGlassHit : NSObject
//  Layout    : Binary Class @ 0x889f08 | Instance Size: 48 bytes
//  Members   : 2 ivars, 2 properties, 6 methods, 4 helper/hook funcs
//  Pref Keys : DYInsNoteDetailGlass
//  Class Refs: AWETabListContainerScrollView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4efcdc..0x4efd04] // Keys: DYInsNoteDetailGlass
DYVal hook_or_fn_0x4efcdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4efcfc;
    return DKPrefBool(@"DYInsNoteDetailGlass", arg1, arg2, arg3);

label_0x4efcfc: ;
    return v0;
}

// [0x4efd04..0x4efd18]
DYVal hook_or_fn_0x4efd04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd49, arg1, 3);
}

// [0x4efd18..0x4efe54]
DYVal hook_or_fn_0x4efd18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d10 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd49, arg2, arg3);
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4efe20;

label_0x4efd6c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4efd7c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] rect];
    r5 = DY_SDK_CALL(CGRectContainsPoint, r4);
    if (!r5) goto label_0x4efdf8;
    r6 = [(*v8)[0] target];
    if (!r6) goto label_0x4efde8;
    r7 = [(id)r6 isHidden];
    if ((r7 & 1)) goto label_0x4efde8;
    r8 = [(id)r6 alpha];
    if (d0 ls d10) goto label_0x4efde8;
    r9 = [(id)r6 isUserInteractionEnabled];
    if (!r9) goto label_0x4efde8;
    if (r6 == arg0) goto label_0x4efe04;
    r10 = [(id)r6 superview];
    if (r10) goto label_0x4efda8;

label_0x4efde8: ;
    if (!1) goto label_0x4efe24;
    if ((0 + 1) < r2) goto label_0x4efd70;
    goto label_0x4efe14;
    goto label_0x4efdec;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x4efd6c;

label_0x4efe20: ;
    if ((*stack_chk_guard) != v8) goto label_0x4efe50;
    return 0;

label_0x4efe50: ;

label_0x4efd70: ;
label_0x4efd7c: ;
label_0x4efda8: ;
label_0x4efdec: ;
label_0x4efdf8: ;
label_0x4efe04: ;
label_0x4efe14: ;
label_0x4efe24: ;
    return (DYVal)DYVal();
}

// [0x4efe54..0x4effa4] // Refs: AWETabListContainerScrollView
DYVal hook_or_fn_0x4efe54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)arg0 superview];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x4eff68;

label_0x4efec0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4efed0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4efed0: ;
    if (v8[0] == arg0) goto label_0x4eff50;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(objc_getClass, "AWETabListContainerScrollView"));
    if ((r5 & 1)) goto label_0x4eff98;
    r6 = [v8[0] subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r7) goto label_0x4eff48;

label_0x4eff10: ;
    if ((*v8) == (*v8)) goto label_0x4eff20;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x4eff20: ;
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(objc_getClass, "AWETabListContainerScrollView"));
    if ((r9 & 1)) goto label_0x4eff70;
    if ((0 + 1) < r7) goto label_0x4eff14;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r10) goto label_0x4eff10;
    if ((0 + 1) < r3) goto label_0x4efec4;
    r11 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r11) goto label_0x4efec0;

label_0x4eff68: ;
    goto label_0x4eff78;
    if ((*stack_chk_guard) != v8) goto label_0x4effa0;
    return 0;
    goto label_0x4eff78;

label_0x4effa0: ;

label_0x4efec4: ;
label_0x4eff14: ;
label_0x4eff48: ;
label_0x4eff50: ;
label_0x4eff70: ;
label_0x4eff78: ;
label_0x4eff98: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKNoteGlassHit

@implementation DKNoteGlassHit

// [0x4efc70..0x4efcb8]
+ (id)hitWithRect:(CGRect)rect target:(id)target {
    DYVal r1, r2, r3;
    r1 = [self new];
    r2 = [(id)r1 setRect:rect];
    r3 = [(id)r1 setTarget:rect];
    return r1;
}

// [0x4efcb8..0x4efcbc]
- (CGRect)rect {
    return self->_rect;
}

// [0x4efcbc..0x4efcc0]
- (void)setRect:(CGRect)rect {
    self->_rect = rect;
    return;
}

// [0x4efcc0..0x4efcd4]
- (id)target {
    return self->_target;
}

// [0x4efcd4..0x4efcd8]
- (void)setTarget:(id)target {
    self->_target = target;
    return;
}

// [0x4efcd8..0x4efcdc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
