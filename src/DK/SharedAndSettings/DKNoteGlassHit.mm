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
    return DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd49, arg1, 3);
}

// [0x4efd18..0x4efe54]
DYVal hook_or_fn_0x4efd18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d10 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd49, arg2, arg3);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x4efe20;

label_0x4efd6c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4efd7c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(rect));
    r5 = DYCallSDK(CGRectContainsPoint, r4);
    if (!r5) goto label_0x4efdf8;
    r6 = DYMsg((*DYVal(v8))[0], @selector(target));
    if (!r6) goto label_0x4efde8;
    r7 = DYMsg(r6, @selector(isHidden));
    if ((r7 & 1)) goto label_0x4efde8;
    r8 = DYMsg(r6, @selector(alpha));
    if (d0 <= d10) goto label_0x4efde8;
    r9 = DYMsg(r6, @selector(isUserInteractionEnabled));
    if (!r9) goto label_0x4efde8;
    if (r6 == arg0) goto label_0x4efe04;
    r10 = DYMsg(r6, @selector(superview));
    if (r10) goto label_0x4efda8;

label_0x4efde8: ;
    if (!1) goto label_0x4efe24;
    if ((0 + 1) < r2) goto label_0x4efd70;
    goto label_0x4efe14;
    goto label_0x4efdec;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x4efd6c;

label_0x4efe20: ;
    if (stack_chk_guard != v8) goto label_0x4efe50;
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
    r1 = DYMsg(arg0, @selector(superview));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r3) goto label_0x4eff68;

label_0x4efec0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4efed0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4efed0: ;
    if (v8[0] == arg0) goto label_0x4eff50;
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "AWETabListContainerScrollView"));
    if ((r5 & 1)) goto label_0x4eff98;
    r6 = DYMsg(v8[0], @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r7) goto label_0x4eff48;

label_0x4eff10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4eff20;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x4eff20: ;
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "AWETabListContainerScrollView"));
    if ((r9 & 1)) goto label_0x4eff70;
    if ((0 + 1) < r7) goto label_0x4eff14;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r10) goto label_0x4eff10;
    if ((0 + 1) < r3) goto label_0x4efec4;
    r11 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r11) goto label_0x4efec0;

label_0x4eff68: ;
    goto label_0x4eff78;
    if (stack_chk_guard != v8) goto label_0x4effa0;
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
    r1 = DYMsg(self, @selector(new));
    r2 = DYMsg(r1, @selector(setRect:), rect);
    r3 = DYMsg(r1, @selector(setTarget:), rect);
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


@end
