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
    r1 = [super intrinsicContentSize];
    return CGSizeMake((d0 + 12), (d1 + 6));
}

// [0x2c37d0..0x2c3808]
- (void)drawTextInRect:(CGRect)drawTextInRect {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(CGRectInset, self, drawTextInRect);
    r2 = [super drawTextInRect:drawTextInRect];
    return;
}

// [0x2c3808..0x2c3858]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = [self layer];
    r5 = [(id)r4 setCornerRadius:d0];
    return;
}

@end
