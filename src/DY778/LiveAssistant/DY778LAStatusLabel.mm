// ============================================================================
//  DY778LAStatusLabel.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAStatusLabel : UILabel
//  Layout    : Binary Class @ 0x885340 | Instance Size: 40 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAStatusLabel

@implementation DY778LAStatusLabel

// [0x2c03d0..0x2c042c]
- (CGSize)intrinsicContentSize {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d2 = 0.0, d9 = 0.0;
    r1 = [super intrinsicContentSize];
    r2 = [self textInsets];
    r3 = [self textInsets];
    r4 = [self textInsets];
    r5 = [self textInsets];
    return CGSizeMake(d0, ((d9 + d0) + d2));
}

// [0x2c042c..0x2c0480]
- (void)drawTextInRect:(CGRect)drawTextInRect {
    DYVal r1, r2;
    r1 = [self textInsets];
    r2 = [super drawTextInRect:drawTextInRect];
    return;
}

// [0x2c0480..0x2c048c]
- (UIEdgeInsets)textInsets {
    return self->_textInsets;
}

// [0x2c048c..0x2c0498]
- (void)setTextInsets:(UIEdgeInsets)textInsets {
    self->_textInsets = textInsets;
    return;
}

@end
