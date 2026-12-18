// ============================================================================
//  TKKSDailyAvatarCell.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSDailyAvatarCell : UICollectionViewCell
//  Layout    : Binary Class @ 0x881b50 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 17 methods, 0 helper/hook funcs
//  Class Refs: CAGradientLayer, CAShapeLayer, NSArray, TKKSImageLoader, UIBezierPath, UIColor, UIFont, UIImageView (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSDailyAvatarCell

@implementation TKKSDailyAvatarCell

// [0x13442c..0x13485c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x10;
    DYVal stack_chk_guard, v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x134844;
    r2 = [[UIView alloc] initWithFrame:CGRectMake(6, 2, 54, d3)];
    r1->_ringHost = r2;
    r3 = [(id)r1 contentView];
    r4 = [(id)r3 addSubview:r1->_ringHost];
    r5 = CAGradientLayer.layer;
    r1->_ringGradient = r5;
    r6 = [r1->_ringHost bounds];
    r7 = [r1->_ringGradient setFrame:CGRectMake(6, 2, 54, d3)];
    r8 = [UIColor colorWithRed:r1->_ringHost green:v3 blue:v4 alpha:v5];
    r9 = [(id)r8 CGColor];
    r10 = [UIColor colorWithRed:r1->_ringHost green:v3 blue:v4 alpha:v5];
    r11 = [(id)r10 CGColor];
    r12 = [UIColor colorWithRed:r1->_ringHost green:v3 blue:v4 alpha:v5];
    r13 = [(id)r12 CGColor];
    r14 = [NSArray arrayWithObjects:&local_0x10 count:3];
    r15 = [r1->_ringGradient setColors:r14];
    r16 = [r1->_ringGradient setStartPoint:r14];
    r17 = [r1->_ringGradient setEndPoint:r14];
    r18 = CAShapeLayer.layer;
    r1->_ringMask = r18;
    r19 = [UIColor clearColor];
    r20 = [(id)r19 CGColor];
    r21 = [r1->_ringMask setFillColor:r20];
    r22 = [UIColor whiteColor];
    r23 = [(id)r22 CGColor];
    r24 = [r1->_ringMask setStrokeColor:r23];
    r25 = [r1->_ringMask setLineWidth:r23];
    r26 = [r1->_ringHost bounds];
    r27 = DY_SDK_CALL(CGRectInset, r26, @selector(initWithFrame:), r23, 3);
    r28 = [UIBezierPath bezierPathWithOvalInRect:r23];
    r29 = [(id)r28 CGPath];
    r30 = [r1->_ringMask setPath:r29];
    r31 = [r1->_ringGradient setMask:r1->_ringMask];
    r32 = [r1->_ringHost layer];
    r33 = [(id)r32 addSublayer:r1->_ringGradient];
    r34 = [r1->_ringHost bounds];
    r35 = DY_SDK_CALL(CGRectInset, r34, @selector(initWithFrame:), r1->_ringGradient, 3);
    r36 = [[UIImageView alloc] initWithFrame:CGRectMake(2.2, 1, 0.78, 1)];
    r1->_avatarView = r36;
    r37 = [r1->_avatarView setContentMode:2];
    r38 = [r1->_avatarView setClipsToBounds:1];
    r39 = [r1->_avatarView bounds];
    r40 = [r1->_avatarView layer];
    r41 = [(id)r40 setCornerRadius:0.5];
    r42 = [r1->_ringHost addSubview:r1->_avatarView];
    r43 = [[UIView alloc] initWithFrame:CGRectMake(39, 1, 12, 12)];
    r1->_onlineDotView = r43;
    r44 = [UIColor colorWithRed:r1->_avatarView green:3 blue:v4 alpha:v5];
    r45 = [r1->_onlineDotView setBackgroundColor:r44];
    r46 = [r1->_onlineDotView layer];
    r47 = [(id)r46 setCornerRadius:6];
    r48 = [r1->_onlineDotView layer];
    r49 = [(id)r48 setBorderWidth:2];
    r50 = [UIColor whiteColor];
    r51 = [(id)r50 CGColor];
    r52 = [r1->_onlineDotView layer];
    r53 = [(id)r52 setBorderColor:r51];
    r54 = [r1->_onlineDotView setHidden:1];
    r55 = [r1->_ringHost addSubview:r1->_onlineDotView];
    r56 = [[UILabel alloc] initWithFrame:CGRectMake(0.0, 60, 66, 15)];
    r1->_nameLabel = r56;
    r57 = [UIFont systemFontOfSize:r1->_onlineDotView weight:3];
    r58 = [r1->_nameLabel setFont:r57];
    r59 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r60 = hook_or_fn_0x13eb58(r59, 0, __global_block_0x13e4fc, 3);
    r61 = [r1->_nameLabel setTextColor:r60];
    r62 = [r1->_nameLabel setTextAlignment:1];
    r63 = [r1->_nameLabel setLineBreakMode:4];
    r64 = [(id)r1 contentView];
    r65 = [(id)r64 addSubview:r1->_nameLabel];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x134858;
    return r1;

label_0x134858: ;

label_0x134844: ;
    return (id)DYVal();
}

// [0x13485c..0x134b04]
- (void)configureWithItem:(id)item {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v2;
    r1 = [self->_representedItem identifier];
    r2 = [item identifier];
    r3 = [(id)r1 isEqualToString:r2];
    if (!r3) goto label_0x134904;
    r4 = [self->_representedItem avatarURL];
    r5 = [item avatarURL];
    r6 = [((r4 == 0) ? @"" : r4) isEqualToString:((r5 == 0) ? @"" : r5)];
    if (!(r6 & 1)) goto label_0x13490c;
    goto label_0x134924;

label_0x13490c: ;
    r7 = [self->_avatarView setAccessibilityIdentifier:0];
    r8 = [self->_avatarView setImage:0];
    self->_representedItem = item;
    r9 = [item displayName];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x134968;
    r11 = [item displayName];
    goto label_0x134970;

label_0x134968: ;

label_0x134970: ;
    r12 = [self->_nameLabel setText:@"好友"];
    if (!r10) goto label_0x134988;
    r13 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r14 = hook_or_fn_0x13eb58(r13, 0, __global_block_0x13e4fc);
    r15 = [self->_nameLabel setTextColor:r14];
    r16 = [TKKSImageLoader shared];
    r17 = [item avatarURL];
    r18 = [item fallbackImage];
    r19 = [item displayName];
    r20 = [(id)r16 loadURL:r17 placeholder:r18 title:r19 intoImageView:self->_avatarView];
    r21 = [item hasStory];
    if (!r21) goto label_0x134a88;
    r22 = [item storyUnread];
    r23 = [self->_ringGradient setOpacity:r17];
    r24 = [self->_ringMask setLineWidth:r17];
    r25 = [item isOnline];
    goto label_0x134aec;
    r26 = [item isSystemShortcut];
    if ((r26 & 1)) goto label_0x134ac0;
    r27 = [item isOnline];
    if (!r27) goto label_0x134ac0;
    r28 = [self->_ringGradient setOpacity:r17];
    r29 = [self->_ringMask setLineWidth:r17];
    goto label_0x134aec;

label_0x134ac0: ;
    r30 = [self->_ringGradient setOpacity:v2];
    r31 = [self->_ringMask setLineWidth:v2];

label_0x134aec: ;
    r32 = [self->_onlineDotView setHidden:v2];
    return;

label_0x134904: ;
label_0x134924: ;
label_0x134988: ;
label_0x134a88: ;
    return;
}

// [0x134b04..0x134b10]
- (id)ringGradient {
    return self->_ringGradient;
}

// [0x134b10..0x134b3c]
- (void)setRingGradient:(id)ringGradient {
    self->_ringGradient = ringGradient;
    return;
}

// [0x134b3c..0x134b48]
- (id)ringMask {
    return self->_ringMask;
}

// [0x134b48..0x134b74]
- (void)setRingMask:(id)ringMask {
    self->_ringMask = ringMask;
    return;
}

// [0x134b74..0x134b80]
- (id)ringHost {
    return self->_ringHost;
}

// [0x134b80..0x134bac]
- (void)setRingHost:(id)ringHost {
    self->_ringHost = ringHost;
    return;
}

// [0x134bac..0x134bb8]
- (id)avatarView {
    return self->_avatarView;
}

// [0x134bb8..0x134be4]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x134be4..0x134bf0]
- (id)onlineDotView {
    return self->_onlineDotView;
}

// [0x134bf0..0x134c1c]
- (void)setOnlineDotView:(id)onlineDotView {
    self->_onlineDotView = onlineDotView;
    return;
}

// [0x134c1c..0x134c28]
- (id)nameLabel {
    return self->_nameLabel;
}

// [0x134c28..0x134c54]
- (void)setNameLabel:(id)nameLabel {
    self->_nameLabel = nameLabel;
    return;
}

// [0x134c54..0x134c60]
- (id)representedItem {
    return self->_representedItem;
}

// [0x134c60..0x134c8c]
- (void)setRepresentedItem:(id)representedItem {
    self->_representedItem = representedItem;
    return;
}

// [0x134c8c..0x134cc8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
