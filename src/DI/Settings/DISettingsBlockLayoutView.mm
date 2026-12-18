// ============================================================================
//  DISettingsBlockLayoutView.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsBlockLayoutView : UIView
//  Layout    : Binary Class @ 0x889580 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 2 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4bbe10..0x4bbe5c]
DYVal hook_or_fn_0x4bbe10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg1, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(sizeThatFits:), arg2);
    return DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(24, 8, d2, d3));
}

// [0x4bbedc..0x4bbf78]
DYVal hook_or_fn_0x4bbedc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(16, 6, d2, d3));
    r4 = DYMsg(arg0[0x28], @selector(setFrame:), CGRectMake(14, 0.0, d2, d3));
    return DYMsg(arg0[0x30], @selector(setFrame:), CGRectMake((d8 + -74), 10, 60, 22));
}

#pragma mark - @implementation DISettingsBlockLayoutView

@implementation DISettingsBlockLayoutView

// [0x4bbe5c..0x4bbeb8]
- (void)layoutSubviews {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsBlockLayoutView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(onLayout));
    if (!r2) goto label_0x4bbeb0;
    r3 = DYMsg(self, @selector(onLayout));
    (r3[0x10])(r3, self);
    return;

label_0x4bbeb0: ;
    return;
}

// [0x4bbeb8..0x4bbec4]
- (id /* block */)onLayout {
    return self->_onLayout;
}

// [0x4bbec4..0x4bbed0]
- (void)setOnLayout:(id /* block */)onLayout {
    self->_onLayout = onLayout;
    return;
}


@end
