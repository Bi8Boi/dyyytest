// ============================================================================
//  DIInsHomeHeaderButton.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeHeaderButton : UIButton
//  Layout    : Binary Class @ 0x887ed8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 10 methods, 0 helper/hook funcs
//  Class Refs: UIColor, UIImageView, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsHomeHeaderButton

@implementation DIInsHomeHeaderButton

// [0x3f65cc..0x3f66d8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3f66cc;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIImageView new];
    r1->_iconIV = r4;
    r5 = [r1->_iconIV setUserInteractionEnabled:0];
    r6 = [r1->_iconIV setContentMode:1];
    r7 = [(id)r1 addSubview:r1->_iconIV];
    r8 = [UIView new];
    r1->_badgeCutout = r8;
    r9 = [r1->_badgeCutout setUserInteractionEnabled:0];
    r10 = [r1->_badgeCutout setHidden:1];
    r11 = [r1->_badgeCutout layer];
    r12 = [(id)r11 setCornerRadius:5.65];
    r13 = [(id)r1 addSubview:r1->_badgeCutout];
    r14 = [UIView new];
    r1->_badgeRedDot = r14;
    r15 = [r1->_badgeRedDot setUserInteractionEnabled:0];
    r16 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r17 = [r1->_badgeRedDot setBackgroundColor:r16];
    r18 = [r1->_badgeRedDot layer];
    r19 = [(id)r18 setCornerRadius:4];
    r20 = [r1->_badgeCutout addSubview:r1->_badgeRedDot];

label_0x3f66cc: ;
    return r1;
}

// [0x3f66d8..0x3f67a0]
- (void)applyThemeDark:(BOOL)applyThemeDark icon:(id)icon iconSize:(double)iconSize {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    r1 = hook_or_fn_0x3f50fc(applyThemeDark, v30, applyThemeDark, icon);
    r2 = [self iconIV];
    r3 = [(id)r2 setImage:icon];
    r4 = [self iconIV];
    r5 = [(id)r4 setTintColor:r1];
    r6 = [self iconIV];
    r7 = [(id)r6 setTag:r4];
    r8 = hook_or_fn_0x3f5c30(applyThemeDark, v30, r4, icon);
    r9 = [self badgeCutout];
    r10 = [(id)r9 setBackgroundColor:r8];
    r11 = [self setNeedsLayout];
    return;
}

// [0x3f67a0..0x3f68ac]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    double d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self iconIV];
    r7 = [(id)r6 tag];
    if (r7 < 1) goto label_0x3f6810;
    r8 = [self iconIV];
    r9 = [(id)r8 tag];
    goto label_0x3f6814;

label_0x3f6810: ;
    r10 = [self iconIV];
    r11 = [(id)r10 setFrame:CGRectMake((d9 - 24), 0.5, d2, d3)];
    r12 = [self badgeCutout];
    r13 = [(id)r12 setFrame:CGRectMake(25.3, 8.3, 11.3, d3)];
    r14 = [self badgeRedDot];
    r15 = [(id)r14 setFrame:CGRectMake(1.65, 8.3, 8, 8)];
    return;

label_0x3f6814: ;
    return;
}

// [0x3f68ac..0x3f68b8]
- (id)iconIV {
    return self->_iconIV;
}

// [0x3f68b8..0x3f68e4]
- (void)setIconIV:(id)iconIV {
    self->_iconIV = iconIV;
    return;
}

// [0x3f68e4..0x3f68f0]
- (id)badgeCutout {
    return self->_badgeCutout;
}

// [0x3f68f0..0x3f691c]
- (void)setBadgeCutout:(id)badgeCutout {
    self->_badgeCutout = badgeCutout;
    return;
}

// [0x3f691c..0x3f6928]
- (id)badgeRedDot {
    return self->_badgeRedDot;
}

// [0x3f6928..0x3f6954]
- (void)setBadgeRedDot:(id)badgeRedDot {
    self->_badgeRedDot = badgeRedDot;
    return;
}

// [0x3f6954..0x3f6980]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
