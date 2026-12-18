// ============================================================================
//  DY778LATag.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LATag : UILabel
//  Layout    : Binary Class @ 0x885520 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 3 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LATag

@implementation DY778LATag

// [0x2c37a0..0x2c37d0]
- (CGSize)intrinsicContentSize {
    DYVal r1;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LATag")), @selector(intrinsicContentSize));
    return CGSizeMake((d0 + 12), (d1 + 6));
}

// [0x2c37d0..0x2c3808]
- (void)drawTextInRect:(CGRect)drawTextInRect {
    DYVal r1, r2;
    r1 = DYCallSDK(CGRectInset, self, drawTextInRect);
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LATag")), @selector(drawTextInRect:), drawTextInRect);
    return;
}

// [0x2c3808..0x2c3858]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LATag")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), d0);
    return;
}

@end
