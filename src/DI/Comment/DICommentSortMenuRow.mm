// ============================================================================
//  DICommentSortMenuRow.mm
//  Subsystem : DI / Comment
//  Hierarchy : DICommentSortMenuRow : UIControl
//  Layout    : Binary Class @ 0x882028 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 16 methods, 5 helper/hook funcs
//  Pref Keys : DYInsCommentSortFrostBlur, DYInsCommentSortFrostTone, DYInsCommentSortMenuStyle
//  Class Refs: NSUserDefaults, UIBlurEffect, UIColor, UIGlassEffect, UIViewPropertyAnimator, UIVisualEffectView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14d7d8..0x14d800] // Keys: DYInsCommentSortMenuStyle
DYVal hook_or_fn_0x14d7d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c590(@"DYInsCommentSortMenuStyle", arg1, arg2, arg3);
    return ((r1 != 1) ? ((r1 == 2) ? r1 : 0) : (0 + 1));
}

// [0x14d800..0x14dad8] // Keys: DYInsCommentSortFrostBlur, DYInsCommentSortFrostTone | Refs: NSUserDefaults, UIBlurEffect, UIColor, UIGlassEffect
DYVal hook_or_fn_0x14d800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0;
    DYVal v0, v2, v3, v30, v4, v5, v8, v9;
    double d8 = 0.0;
    if (!arg0) goto label_0x14d8c0;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", arg1, v30, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x14d8a0;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x14d8a0;
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, (arg0 == 2));
    if (!r3) goto label_0x14d8a0;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"setTintColor:", r1, (arg0 == 2), arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, (arg0 == 2), arg3);
    if (!(r5 & 1)) goto label_0x14d95c;
    if (arg0 != 2) goto label_0x14da6c;
    if (!arg1) goto label_0x14da9c;
    goto label_0x14dab4;

label_0x14d8a0: ;
    if (arg0 != 2) goto label_0x14d93c;
    goto label_0x14d948;
    r6 = hook_or_fn_0x02c590(@"DYInsCommentSortFrostTone");
    r7 = [UIBlurEffect effectWithStyle:((((r6 != 2) ? ((r6 == 1) ? 0 : arg1) : (0 + 1)) != 0) ? 17 : 13)];
    r8 = NSUserDefaults.standardUserDefaults;
    r9 = [(id)r8 objectForKey:@"DYInsCommentSortFrostBlur"];
    if (!r9) goto label_0x14d970;
    r10 = [(id)r9 integerValue];
    goto label_0x14d978;

label_0x14d93c: ;

label_0x14d948: ;
    r11 = [(id)v0 effectWithStyle:((r8 != 0) ? v9 : v8)];
    r12 = [[UIVisualEffectView alloc] initWithEffect:r11];
    goto label_0x14da5c;

label_0x14d970: ;
    r13 = hook_or_fn_0x02c590(@"DYInsCommentSortFrostTone");
    if (d8 != 0.96) goto label_0x14d9d0;
    r14 = [[UIVisualEffectView alloc] initWithEffect:r11];
    if ((r13 - 1) hi 1) goto label_0x14da58;
    r15 = [(id)r14 setOverrideUserInterfaceStyle:r13];
    goto label_0x14da58;
    r16 = [(id)r15 initWithEffect:0];
    r17 = [[UIViewPropertyAnimator alloc] initWithDuration:3 curve:&local_0x0 animations:v4];
    r18 = [(id)r17 setPausesOnCompletion:1];
    r19 = [(id)r17 setFractionComplete:1];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, r16, "di_sort_frost_anim", r17, 1);
    if ((r13 - 1) hi 1) goto label_0x14da44;
    r21 = [(id)r16 setOverrideUserInterfaceStyle:r13];
    return r16;

label_0x14da6c: ;
    if (!r16) goto label_0x14daa8;
    r22 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x14dac0;

label_0x14da9c: ;
    goto label_0x14dab0;

label_0x14daa8: ;

label_0x14dab0: ;

label_0x14dab4: ;
    r23 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r24 = objc_msgSend(r11, r9, r23);
    goto label_0x14d95c;

label_0x14d8c0: ;
label_0x14d95c: ;
label_0x14d978: ;
label_0x14d9d0: ;
label_0x14da44: ;
label_0x14da58: ;
label_0x14da5c: ;
label_0x14dac0: ;
    return (DYVal)DYVal();
}

// [0x14dad8..0x14db00]
DYVal hook_or_fn_0x14dad8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x28] setTransform:&local_0x0];
    return r2;
}

// [0x14db00..0x14db08]
DYVal hook_or_fn_0x14db00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] becomeFirstResponder];
}

// [0x14db08..0x14db0c]
DYVal hook_or_fn_0x14db08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg0 setEffect:arg2];
}

#pragma mark - @implementation DICommentSortMenuRow

@implementation DICommentSortMenuRow

// [0x14db0c..0x14db6c]
- (void)setHighlighted:(BOOL)highlighted {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [super setHighlighted:highlighted];
    if (!highlighted) goto label_0x14db50;
    r2 = [self highlightBg];
    goto label_0x14db5c;

label_0x14db50: ;
    r3 = [(id)v0 normalBg];
    r4 = [self setBackgroundColor:r3];
    return;

label_0x14db5c: ;
    return;
}

// [0x14db6c..0x14db78]
- (id)iconView {
    return self->_iconView;
}

// [0x14db78..0x14dba4]
- (void)setIconView:(id)iconView {
    self->_iconView = iconView;
    return;
}

// [0x14dba4..0x14dbb0]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x14dbb0..0x14dbdc]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x14dbdc..0x14dbe8]
- (id)badgeLabel {
    return self->_badgeLabel;
}

// [0x14dbe8..0x14dc14]
- (void)setBadgeLabel:(id)badgeLabel {
    self->_badgeLabel = badgeLabel;
    return;
}

// [0x14dc14..0x14dc20]
- (id)checkView {
    return self->_checkView;
}

// [0x14dc20..0x14dc4c]
- (void)setCheckView:(id)checkView {
    self->_checkView = checkView;
    return;
}

// [0x14dc4c..0x14dc58]
- (id)normalBg {
    return self->_normalBg;
}

// [0x14dc58..0x14dc84]
- (void)setNormalBg:(id)normalBg {
    self->_normalBg = normalBg;
    return;
}

// [0x14dc84..0x14dc90]
- (id)highlightBg {
    return self->_highlightBg;
}

// [0x14dc90..0x14dcbc]
- (void)setHighlightBg:(id)highlightBg {
    self->_highlightBg = highlightBg;
    return;
}

// [0x14dcbc..0x14dcc8]
- (id /* block */)onTap {
    return self->_onTap;
}

// [0x14dcc8..0x14dcd4]
- (void)setOnTap:(id /* block */)onTap {
    self->_onTap = onTap;
    return;
}

// [0x14dcd4..0x14dd10]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
