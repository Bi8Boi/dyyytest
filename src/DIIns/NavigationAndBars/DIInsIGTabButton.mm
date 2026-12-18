// ============================================================================
//  DIInsIGTabButton.mm
//  Subsystem : DIIns / NavigationAndBars
//  Hierarchy : DIInsIGTabButton : UIButton
//  Layout    : Binary Class @ 0x888ba8 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 8 methods, 0 helper/hook funcs
//  Class Refs: UIColor, UIFont, UILabel, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsIGTabButton

@implementation DIInsIGTabButton

// [0x45febc..0x460024]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x460018;
    r2 = [(id)r1 setAdjustsImageWhenHighlighted:0];
    r3 = [(id)r1 imageView];
    r4 = [(id)r3 setContentMode:1];
    r5 = [UIView new];
    r1->_redDotView = r5;
    r6 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r7 = [r1->_redDotView setBackgroundColor:r6];
    r8 = [r1->_redDotView layer];
    r9 = [(id)r8 setCornerRadius:3.5];
    r10 = [r1->_redDotView setUserInteractionEnabled:0];
    r11 = [r1->_redDotView setHidden:1];
    r12 = [(id)r1 addSubview:r1->_redDotView];
    r13 = [UILabel new];
    r1->_badgeLabel = r13;
    r14 = [UIColor colorWithRed:r1->_redDotView green:v3 blue:v4 alpha:v5];
    r15 = [r1->_badgeLabel setBackgroundColor:r14];
    r16 = [UIColor whiteColor];
    r17 = [r1->_badgeLabel setTextColor:r16];
    r18 = [UIFont systemFontOfSize:r16 weight:v3];
    r19 = [r1->_badgeLabel setFont:r18];
    r20 = [r1->_badgeLabel setTextAlignment:1];
    r21 = [r1->_badgeLabel setClipsToBounds:1];
    r22 = [r1->_badgeLabel layer];
    r23 = [(id)r22 setCornerRadius:8];
    r24 = [r1->_badgeLabel setUserInteractionEnabled:0];
    r25 = [r1->_badgeLabel setHidden:1];
    r26 = [(id)r1 addSubview:r1->_badgeLabel];

label_0x460018: ;
    return r1;
}

// [0x460024..0x4600dc]
- (void)updateBadge:(id)updateBadge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0, v2;
    if (!updateBadge) goto label_0x460090;
    r1 = updateBadge.length;
    r2 = [self redDotView];
    if (!r1) goto label_0x4600a8;
    r3 = [(id)r2 setHidden:1];
    r4 = [self badgeLabel];
    r5 = [(id)r4 setHidden:0];
    r6 = [self badgeLabel];
    r7 = [(id)r6 setText:updateBadge];
    goto label_0x4600c8;

label_0x460090: ;
    r8 = [self redDotView];
    goto label_0x4600ac;

label_0x4600a8: ;

label_0x4600ac: ;
    r9 = [(id)v0 setHidden:v2];
    r10 = [self badgeLabel];
    r11 = [(id)r10 setHidden:1];
    r12 = [self setNeedsLayout];
    return;

label_0x4600c8: ;
    return;
}

// [0x4600dc..0x4602a8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v2;
    double d0 = 0.0, d2 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self imageView];
    r7 = [(id)r6 setFrame:CGRectMake((d0 + -24), -24, 24, 24)];
    r8 = [self redDotView];
    r9 = [(id)r8 isHidden];
    if ((r9 & 1)) goto label_0x4601c0;
    r10 = [self imageView];
    r11 = [(id)r10 frame];
    r12 = DY_SDK_CALL(CGRectGetMaxX, r11, @selector(layoutSubviews));
    r13 = [self imageView];
    r14 = [(id)r13 frame];
    r15 = DY_SDK_CALL(CGRectGetMinY, r14, @selector(layoutSubviews));
    r16 = [self redDotView];
    r17 = [(id)r16 setFrame:CGRectMake((d0 + -24), -24, 7, 7)];

label_0x4601c0: ;
    r18 = [self badgeLabel];
    r19 = [(id)r18 isHidden];
    if ((r19 & 1)) goto label_0x4602a0;
    r20 = [self badgeLabel];
    r21 = [(id)r20 sizeThatFits:v2];
    r22 = [self imageView];
    r23 = [(id)r22 frame];
    r24 = DY_SDK_CALL(CGRectGetMaxX, r23);
    r25 = [self imageView];
    r26 = [(id)r25 frame];
    r27 = DY_SDK_CALL(CGRectGetMinY, r26);
    r28 = [self badgeLabel];
    r29 = [(id)r28 setFrame:CGRectMake((40 + 8), -6, d2, 16)];
    r30 = [self badgeLabel];
    r31 = [(id)r30 layer];
    r32 = [(id)r31 setCornerRadius:8];

label_0x4602a0: ;
    return;
}

// [0x4602a8..0x4602b4]
- (id)badgeLabel {
    return self->_badgeLabel;
}

// [0x4602b4..0x4602e0]
- (void)setBadgeLabel:(id)badgeLabel {
    self->_badgeLabel = badgeLabel;
    return;
}

// [0x4602e0..0x4602ec]
- (id)redDotView {
    return self->_redDotView;
}

// [0x4602ec..0x460318]
- (void)setRedDotView:(id)redDotView {
    self->_redDotView = redDotView;
    return;
}

// [0x460318..0x460344]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
