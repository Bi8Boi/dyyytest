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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSDailyAvatarCell")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x134844;
    r2 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 2, 54, d3));
    ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost = r2;
    r3 = DYMsg(r1, @selector(contentView));
    r4 = DYMsg(r3, @selector(addSubview:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost);
    r5 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringGradient = r5;
    r6 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, @selector(bounds));
    r7 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringGradient, @selector(setFrame:), CGRectMake(6, 2, 54, d3));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, v3, v4, v5);
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, v3, v4, v5);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, v3, v4, v5);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 3);
    r15 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringGradient, @selector(setColors:), r14);
    r16 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringGradient, @selector(setStartPoint:), r14);
    r17 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringGradient, @selector(setEndPoint:), r14);
    r18 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringMask = r18;
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringMask, @selector(setFillColor:), r20);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringMask, @selector(setStrokeColor:), r23);
    r25 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringMask, @selector(setLineWidth:), r23);
    r26 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, @selector(bounds));
    r27 = DYCallSDK(CGRectInset, r26, @selector(initWithFrame:), r23, 3);
    r28 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), r23);
    r29 = DYMsg(r28, @selector(CGPath));
    r30 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringMask, @selector(setPath:), r29);
    r31 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringGradient, @selector(setMask:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringMask);
    r32 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, @selector(layer));
    r33 = DYMsg(r32, @selector(addSublayer:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringGradient);
    r34 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, @selector(bounds));
    r35 = DYCallSDK(CGRectInset, r34, @selector(initWithFrame:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringGradient, 3);
    r36 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(2.2, 1, 0.78, 1));
    ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_avatarView = r36;
    r37 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r38 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r39 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_avatarView, @selector(bounds));
    r40 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r41 = DYMsg(r40, @selector(setCornerRadius:), 0.5);
    r42 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, @selector(addSubview:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_avatarView);
    r43 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(39, 1, 12, 12));
    ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_onlineDotView = r43;
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_avatarView, 3, v4, v5);
    r45 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_onlineDotView, @selector(setBackgroundColor:), r44);
    r46 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_onlineDotView, @selector(layer));
    r47 = DYMsg(r46, @selector(setCornerRadius:), 6);
    r48 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_onlineDotView, @selector(layer));
    r49 = DYMsg(r48, @selector(setBorderWidth:), 2);
    r50 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r51 = DYMsg(r50, @selector(CGColor));
    r52 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_onlineDotView, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderColor:), r51);
    r54 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_onlineDotView, @selector(setHidden:), 1);
    r55 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_ringHost, @selector(addSubview:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_onlineDotView);
    r56 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 60, 66, 15));
    ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_nameLabel = r56;
    r57 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_onlineDotView, 3);
    r58 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_nameLabel, @selector(setFont:), r57);
    r59 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r60 = hook_or_fn_0x13eb58(r59, 0, __global_block_0x13e4fc, 3);
    r61 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_nameLabel, @selector(setTextColor:), r60);
    r62 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_nameLabel, @selector(setTextAlignment:), 1);
    r63 = DYMsg(((TKKSDailyAvatarCell *)(id)DYVal(r1))->_nameLabel, @selector(setLineBreakMode:), 4);
    r64 = DYMsg(r1, @selector(contentView));
    r65 = DYMsg(r64, @selector(addSubview:), ((TKKSDailyAvatarCell *)(id)DYVal(r1))->_nameLabel);
    if (stack_chk_guard != stack_chk_guard) goto label_0x134858;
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
    r1 = DYMsg(self->_representedItem, @selector(identifier));
    r2 = DYMsg(item, @selector(identifier));
    r3 = DYMsg(r1, @selector(isEqualToString:), r2);
    if (!r3) goto label_0x134904;
    r4 = DYMsg(self->_representedItem, @selector(avatarURL));
    r5 = DYMsg(item, @selector(avatarURL));
    r6 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(isEqualToString:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!(r6 & 1)) goto label_0x13490c;
    goto label_0x134924;

label_0x13490c: ;
    r7 = DYMsg(self->_avatarView, @selector(setAccessibilityIdentifier:), 0);
    r8 = DYMsg(self->_avatarView, @selector(setImage:), 0);
    self->_representedItem = item;
    r9 = DYMsg(item, @selector(displayName));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x134968;
    r11 = DYMsg(item, @selector(displayName));
    goto label_0x134970;

label_0x134968: ;

label_0x134970: ;
    r12 = DYMsg(self->_nameLabel, @selector(setText:), @"好友");
    if (!r10) goto label_0x134988;
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r14 = hook_or_fn_0x13eb58(r13, 0, __global_block_0x13e4fc);
    r15 = DYMsg(self->_nameLabel, @selector(setTextColor:), r14);
    r16 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r17 = DYMsg(item, @selector(avatarURL));
    r18 = DYMsg(item, @selector(fallbackImage));
    r19 = DYMsg(item, @selector(displayName));
    r20 = DYMsg(r16, @selector(loadURL:placeholder:title:intoImageView:), r17, r18, r19, self->_avatarView);
    r21 = DYMsg(item, @selector(hasStory));
    if (!r21) goto label_0x134a88;
    r22 = DYMsg(item, @selector(storyUnread));
    r23 = DYMsg(self->_ringGradient, @selector(setOpacity:), r17);
    r24 = DYMsg(self->_ringMask, @selector(setLineWidth:), r17);
    r25 = DYMsg(item, @selector(isOnline));
    goto label_0x134aec;
    r26 = DYMsg(item, @selector(isSystemShortcut));
    if ((r26 & 1)) goto label_0x134ac0;
    r27 = DYMsg(item, @selector(isOnline));
    if (!r27) goto label_0x134ac0;
    r28 = DYMsg(self->_ringGradient, @selector(setOpacity:), r17);
    r29 = DYMsg(self->_ringMask, @selector(setLineWidth:), r17);
    goto label_0x134aec;

label_0x134ac0: ;
    r30 = DYMsg(self->_ringGradient, @selector(setOpacity:), v2);
    r31 = DYMsg(self->_ringMask, @selector(setLineWidth:), v2);

label_0x134aec: ;
    r32 = DYMsg(self->_onlineDotView, @selector(setHidden:), v2);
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


@end
