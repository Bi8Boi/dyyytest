// ============================================================================
//  DIInsHomeStoryCell.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeStoryCell : UICollectionViewCell
//  Layout    : Binary Class @ 0x887f78 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 33 methods, 6 helper/hook funcs
//  Class Refs: CAGradientLayer, CAShapeLayer, CATransaction, DIInsHomeImageLoader, NSArray, NSCache, NSData, NSMutableArray (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3f7638..0x3f7684]
DYVal hook_or_fn_0x3f7638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88fb70 != -1) goto label_0x3f766c;

label_0x3f7654: ;
    return g_data_0x88fb68;

label_0x3f766c: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88fb70, __global_block_0x3f7684);
    goto label_0x3f7654;
    return (DYVal)DYVal();
}

// [0x3f7684..0x3f76a8] // GlobalBlock struct @ 0x74b828 | Refs: NSCache
DYVal __global_block_invoke_0x3f7684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSCache new];
    g_data_0x88fb68 = r1;
    return g_data_0x88fb68;
}

// [0x3f76a8..0x3f76d0]
DYVal hook_or_fn_0x3f76a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bc90 != -1) goto label_0x3f76bc;
    return arg0;

label_0x3f76bc: ;
    return DY_SDK_CALL(dispatch_once, 0x88bc90, __global_block_0x3f76d0);
}

// [0x3f76d0..0x3f7770] // GlobalBlock struct @ 0x74b7c8
DYVal __global_block_invoke_0x3f76d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;

label_0x3f7710: ;
    if (0 == 16) goto label_0x3f7768;
    r1 = DY_SDK_CALL(CFDataCreateWithBytesNoCopy, (*kCFAllocatorDefault), 0x74b7e8[0], 0x6111b0[0], (*kCFAllocatorNull));
    if (!r1) goto label_0x3f7760;
    r2 = DY_SDK_CALL(CGDataProviderCreateWithCFData, r1, 0x74b7e8[0], 0x6111b0[0], (*kCFAllocatorNull));
    if (!r2) goto label_0x3f775c;
    r3 = DY_SDK_CALL(CGFontCreateWithDataProvider, r2, 0x74b7e8[0], 0x6111b0[0], (*kCFAllocatorNull));
    if (!r3) goto label_0x3f7754;
    r4 = DY_SDK_CALL(CTFontManagerRegisterGraphicsFont, r3, 0, 0x6111b0[0], (*kCFAllocatorNull));
    r5 = DY_SDK_CALL(CGFontRelease, r3, 0, 0x6111b0[0], (*kCFAllocatorNull));

label_0x3f7754: ;
    r6 = DY_SDK_CALL(CGDataProviderRelease, r2);
    r7 = DY_SDK_CALL(CFRelease, r1);

label_0x3f7760: ;
    goto label_0x3f7710;

label_0x3f7768: ;
    return v0;

label_0x3f775c: ;
    return (DYVal)DYVal();
}

// [0x3f8f58..0x3f9028]
DYVal hook_or_fn_0x3f8f58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    if (!arg1) goto label_0x3f9018;
    if (!*(arg0 + 0x20)) goto label_0x3f9018;
    r1 = [(id)*(arg0 + 0x20) addBadgeBtn];
    r2 = [(id)r1 isHidden];
    if (!(r2 & 1)) goto label_0x3f8fa4;
    goto label_0x3f9014;
    r3 = [(id)*(arg0 + 0x20) avatarIV];
    r4 = DY_SDK_CALL(objc_getAssociatedObject, r3, 0x88beee, v30, arg3);
    r5 = [(id)r4 isEqualToString:@"__self_avatar__"];
    if (!r5) goto label_0x3f901c;
    r6 = [(id)*(arg0 + 0x20) avatarIV];
    r7 = [(id)r6 setImage:arg1];

label_0x3f901c: ;
    return arg1;

label_0x3f8fa4: ;
label_0x3f9014: ;
label_0x3f9018: ;
    return (DYVal)DYVal();
}

// [0x3f9028..0x3f9404] // Refs: DIInsHomeImageLoader, NSMutableArray, NSURL
DYVal hook_or_fn_0x3f9028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x28, local_0x68, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v2, v30, v8, w1;
    if (!arg0) goto label_0x3f93ac;
    r1 = [(id)arg1 firstObject];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88beee, v30, arg3);
    r3 = [((r1 == 0) ? @"" : r1) length];
    if (!r3) goto label_0x3f90b4;
    r4 = [(id)r2 isEqualToString:((r1 == 0) ? @"" : r1)];
    if (!r4) goto label_0x3f90b4;
    r5 = [(id)arg0 image];
    if (r5) goto label_0x3f93a4;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88beee, ((r1 == 0) ? @"" : r1), 3);
    if (g_data_0x88fb90 != -1) goto label_0x3f92b4;

label_0x3f90d0: ;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, g_data_0x88fb88);
    if (!(r7 & 1)) goto label_0x3f90ec;
    r8 = objc_msgSend(arg0, g_data_0x88fb88, v2);
    r9 = [(id)arg0 setImage:0];
    r10 = [(id)arg1 count];
    if (!r10) goto label_0x3f93a4;
    r11 = [DIInsHomeImageLoader shared];
    r12 = [(id)r11 cachedImageForURL:((r1 == 0) ? @"" : r1)];
    if (!r12) goto label_0x3f913c;
    r13 = [(id)arg0 setImage:r12];
    goto label_0x3f939c;

label_0x3f913c: ;
    r14 = [(id)arg1 count];
    r15 = [NSMutableArray arrayWithCapacity:r14];
    r16 = [(id)arg1 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r16) goto label_0x3f9224;

label_0x3f9190: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f91a0;
    r17 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x3f91a0: ;
    r18 = [v8[0] hasPrefix:@"http://"];
    if (!(r18 & 1)) goto label_0x3f91e0;
    r19 = [v8[0] substringFromIndex:7];
    r20 = [@"https://" stringByAppendingString:r19];
    goto label_0x3f91e4;

label_0x3f91e4: ;
    r21 = [NSURL URLWithString:r20];
    if (!r21) goto label_0x3f9204;
    r22 = [(id)r15 addObject:r21];
    if ((0 + 1) < r16) goto label_0x3f9194;
    r23 = [(id)arg1 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r23) goto label_0x3f9190;
    r24 = [(id)r15 count];
    if (!r24) goto label_0x3f9254;
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, g_data_0x88fb78, &local_0x70, &local_0xb0);
    if (!(r25 & 1)) goto label_0x3f9254;
    r26 = objc_msgSend(arg0, g_data_0x88fb78, r15);
    goto label_0x3f92ac;

label_0x3f9254: ;
    r27 = [(id)r15 firstObject];
    if (!r27) goto label_0x3f92e0;
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, g_data_0x88fb80);
    if (!(r28 & 1)) goto label_0x3f92e0;
    r29 = [(id)r15 firstObject];
    r30 = objc_msgSend(arg0, g_data_0x88fb80, r29);

label_0x3f92ac: ;
    goto label_0x3f92e4;

label_0x3f92b4: ;
    r31 = DY_SDK_CALL(dispatch_once, 0x88fb90, __global_block_0x3f98ac);
    goto label_0x3f90d0;
    goto label_0x3f92d0;
    if (__global_block_0x3f98ac != 1) goto label_0x3f9400;
    r32 = DY_SDK_CALL(objc_begin_catch, r31, __global_block_0x3f98ac);
    r33 = DY_SDK_CALL(objc_end_catch, r32, __global_block_0x3f98ac);

label_0x3f92e0: ;

label_0x3f92e4: ;
    *&local_0x68 = /* weak */ arg0;
    r34 = [((r1 == 0) ? @"" : r1) copy];
    r35 = [(id)arg1 copy];
    if (!(0 & 1)) goto label_0x3f935c;
    r36 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280);
    r37 = DY_SDK_CALL(dispatch_after, r36, dispatch_main_q, &local_0x28);
    goto label_0x3f9368;

label_0x3f935c: ;
    r38 = (&local_0x28[0x10])(&local_0x28);
    if ((*stack_chk_guard) != &local_0x28[0x10]) goto label_0x3f93c4;
    return arg0;

label_0x3f93c4: ;
    goto label_0x3f93dc;
    goto label_0x3f93d8;

label_0x3f93d8: ;
    goto label_0x3f9400;
    if (w1 != 1) goto label_0x3f9400;
    r39 = DY_SDK_CALL(objc_begin_catch, &local_0x68);
    r40 = DY_SDK_CALL(objc_end_catch, r39);
    goto label_0x3f90ec;
    r41 = __Unwind_Resume(r40);

label_0x3f90b4: ;
label_0x3f90ec: ;
label_0x3f9194: ;
label_0x3f91e0: ;
label_0x3f9204: ;
label_0x3f9224: ;
label_0x3f92d0: ;
label_0x3f9368: ;
label_0x3f939c: ;
label_0x3f93a4: ;
label_0x3f93ac: ;
label_0x3f93dc: ;
label_0x3f9400: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsHomeStoryCell

@implementation DIInsHomeStoryCell

// [0x3f7770..0x3f7ce8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92;
    DYVal local_0x18;
    DYVal stack_chk_guard, v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3f7cd0;
    r2 = CAGradientLayer.layer;
    r1->_ringGrad = r2;
    r3 = [r1->_ringGrad setStartPoint:frame];
    r4 = [r1->_ringGrad setEndPoint:frame];
    r5 = [UIColor colorWithRed:frame green:v3 blue:v4 alpha:v5];
    r6 = [(id)r5 CGColor];
    r7 = [UIColor colorWithRed:frame green:v3 blue:v4 alpha:v5];
    r8 = [(id)r7 CGColor];
    r9 = [UIColor colorWithRed:frame green:v3 blue:v4 alpha:v5];
    r10 = [(id)r9 CGColor];
    r11 = [UIColor colorWithRed:frame green:v3 blue:v4 alpha:v5];
    r12 = [(id)r11 CGColor];
    r13 = [NSArray arrayWithObjects:&local_0x18 count:4];
    r14 = [r1->_ringGrad setColors:r13];
    r15 = [r1->_ringGrad setLocations:@[@(0.0), @(0.32), @(0.68), @(1.0)]];
    r16 = CAShapeLayer.layer;
    r1->_ringMask = r16;
    r17 = [UIColor clearColor];
    r18 = [(id)r17 CGColor];
    r19 = [r1->_ringMask setFillColor:r18];
    r20 = [UIColor whiteColor];
    r21 = [(id)r20 CGColor];
    r22 = [r1->_ringMask setStrokeColor:r21];
    r23 = [r1->_ringMask setLineWidth:r21];
    r24 = [r1->_ringGrad setMask:r1->_ringMask];
    r25 = [(id)r1 contentView];
    r26 = [(id)r25 layer];
    r27 = [(id)r26 addSublayer:r1->_ringGrad];
    r28 = [UIView new];
    r1->_whiteLinerView = r28;
    r29 = [(id)r1 contentView];
    r30 = [(id)r29 addSubview:r1->_whiteLinerView];
    r31 = [UIImageView new];
    r1->_avatarIV = r31;
    r32 = [r1->_avatarIV setContentMode:2];
    r33 = [r1->_avatarIV setClipsToBounds:1];
    r34 = [(id)r1 contentView];
    r35 = [(id)r34 addSubview:r1->_avatarIV];
    r36 = [UIButton buttonWithType:0];
    r1->_addBadgeBtn = r36;
    r37 = [r1->_addBadgeBtn setHidden:1];
    r38 = [r1->_addBadgeBtn addTarget:r1 action:@selector(handleAddBadgeTap) forControlEvents:64];
    r39 = [(id)r1 contentView];
    r40 = [(id)r39 addSubview:r1->_addBadgeBtn];
    r41 = [UIView new];
    r1->_addBadgeOuter = r41;
    r42 = [r1->_addBadgeOuter setUserInteractionEnabled:0];
    r43 = [r1->_addBadgeOuter layer];
    r44 = [(id)r43 setCornerRadius:15.5];
    r45 = [r1->_addBadgeBtn addSubview:r1->_addBadgeOuter];
    r46 = [UIImageView new];
    r1->_addBadgeIV = r46;
    r47 = [r1->_addBadgeIV setUserInteractionEnabled:0];
    r48 = [r1->_addBadgeIV setContentMode:1];
    r49 = [r1->_addBadgeIV layer];
    r50 = [(id)r49 setCornerRadius:12];
    r51 = [r1->_addBadgeIV setClipsToBounds:1];
    r52 = [r1->_addBadgeOuter addSubview:r1->_addBadgeIV];
    r53 = [UIView new];
    r1->_onlineDotOuter = r53;
    r54 = [r1->_onlineDotOuter setHidden:1];
    r55 = [r1->_onlineDotOuter layer];
    r56 = [(id)r55 setCornerRadius:9];
    r57 = [(id)r1 contentView];
    r58 = [(id)r57 addSubview:r1->_onlineDotOuter];
    r59 = [UIView new];
    r1->_onlineDotInner = r59;
    r60 = [UIColor colorWithRed:r1->_onlineDotOuter green:@selector(handleAddBadgeTap) blue:64 alpha:v5];
    r61 = [r1->_onlineDotInner setBackgroundColor:r60];
    r62 = [r1->_onlineDotInner layer];
    r63 = [(id)r62 setCornerRadius:6.5];
    r64 = [r1->_onlineDotOuter addSubview:r1->_onlineDotInner];
    r65 = [UILabel new];
    r1->_liveBadgeLbl = r65;
    r66 = [r1->_liveBadgeLbl setText:@"LIVE"];
    r67 = [UIFont systemFontOfSize:@"LIVE" weight:@selector(handleAddBadgeTap)];
    r68 = [r1->_liveBadgeLbl setFont:r67];
    r69 = [UIColor whiteColor];
    r70 = [r1->_liveBadgeLbl setTextColor:r69];
    r71 = [r1->_liveBadgeLbl setTextAlignment:1];
    r72 = [UIColor colorWithRed:1 green:@selector(handleAddBadgeTap) blue:64 alpha:v5];
    r73 = [r1->_liveBadgeLbl setBackgroundColor:r72];
    r74 = [r1->_liveBadgeLbl layer];
    r75 = [(id)r74 setCornerRadius:8];
    r76 = [r1->_liveBadgeLbl layer];
    r77 = [(id)r76 setBorderWidth:2];
    r78 = [r1->_liveBadgeLbl setClipsToBounds:1];
    r79 = [r1->_liveBadgeLbl setHidden:1];
    r80 = [(id)r1 contentView];
    r81 = [(id)r80 addSubview:r1->_liveBadgeLbl];
    r82 = [UILabel new];
    r1->_nameLbl = r82;
    r83 = [UIFont systemFontOfSize:r1->_liveBadgeLbl weight:@selector(handleAddBadgeTap)];
    r84 = [r1->_nameLbl setFont:r83];
    r85 = [r1->_nameLbl setTextAlignment:1];
    r86 = [r1->_nameLbl setLineBreakMode:4];
    r87 = [(id)r1 contentView];
    r88 = [(id)r87 addSubview:r1->_nameLbl];
    r89 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleCellTap:)];
    r90 = [(id)r89 setCancelsTouchesInView:0];
    r91 = [(id)r1 contentView];
    r92 = [(id)r91 addGestureRecognizer:r89];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3f7ce4;
    return r1;

label_0x3f7ce4: ;

label_0x3f7cd0: ;
    return (id)DYVal();
}

// [0x3f7ce8..0x3f7dac]
- (void)handleCellTap:(id)handleCellTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self addBadgeBtn];
    r2 = [(id)r1 isHidden];
    if (!r2) goto label_0x3f7d20;
    goto label_0x3f7d70;

label_0x3f7d20: ;
    r3 = [self addBadgeBtn];
    r4 = [(id)r3 frame];
    r5 = DY_SDK_CALL(CGRectInset, r4);
    r6 = [self contentView];
    r7 = [handleCellTap locationInView:r6];
    r8 = DY_SDK_CALL(CGRectContainsPoint, r7, r6);
    if ((r8 & 1)) goto label_0x3f7da0;

label_0x3f7d70: ;
    r9 = [self onCellTap];
    if (!r9) goto label_0x3f7da0;
    r10 = [self onCellTap];
    (r10[0x10])(r10);
    return;

label_0x3f7da0: ;
    return;
}

// [0x3f7dac..0x3f7e0c]
- (void)handleAddBadgeTap {
    DYVal r1, r2, r3, r4;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self onSelfAddDailyTap];
    if (!r3) goto label_0x3f7e04;
    r4 = [self onSelfAddDailyTap];
    (r4[0x10])(r4, _cmd, 0);
    return;
    return;

label_0x3f7e04: ;
    return;
}

// [0x3f7e0c..0x3f8234]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    double d3 = 0.0, d8 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self contentView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = [CATransaction begin];
    r6 = [CATransaction setDisableActions:1];
    r7 = [self ringGrad];
    r8 = [(id)r7 setFrame:CGRectMake((d8 + -92.5), 2, 92.5, d3)];
    r9 = [self ringGrad];
    r10 = [(id)r9 bounds];
    r11 = [self ringMask];
    r12 = [(id)r11 setFrame:CGRectMake((d8 + -92.5), 2, 92.5, d3)];
    r13 = [self ringGrad];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectInset, r14, @selector(layoutSubviews), 1);
    r16 = [UIBezierPath bezierPathWithOvalInRect:1];
    r17 = [(id)r16 CGPath];
    r18 = [self ringMask];
    r19 = [(id)r18 setPath:r17];
    r20 = [CATransaction commit];
    r21 = [self contentView];
    r22 = [(id)r21 layer];
    r23 = [self ringGrad];
    r24 = [(id)r23 frame];
    r25 = [self liveBadgeLbl];
    r26 = [(id)r25 isHidden];
    r27 = hook_or_fn_0x3f9404(r22, @selector(layoutSubviews), r17);
    r28 = [self whiteLinerView];
    r29 = [(id)r28 setFrame:CGRectMake((d8 + -85.5), 5.5, 85.5, d3)];
    r30 = [self whiteLinerView];
    r31 = [(id)r30 layer];
    r32 = [(id)r31 setCornerRadius:42.75];
    r33 = [self avatarIV];
    r34 = [(id)r33 setFrame:CGRectMake((d8 + -79.33), 8.585, 79.33, d3)];
    r35 = [self avatarIV];
    r36 = [(id)r35 layer];
    r37 = [(id)r36 setCornerRadius:39.665];
    r38 = [self avatarIV];
    r39 = [(id)r38 frame];
    r40 = DY_SDK_CALL(CGRectGetMaxX, r39, @selector(layoutSubviews), r17);
    r41 = [self avatarIV];
    r42 = [(id)r41 frame];
    r43 = DY_SDK_CALL(CGRectGetMaxY, r42, @selector(layoutSubviews), r17);
    r44 = [self addBadgeBtn];
    r45 = [(id)r44 setFrame:CGRectMake(39.665, 8.585, 38, d3)];
    r46 = [self addBadgeOuter];
    r47 = [(id)r46 setFrame:CGRectMake(3.5, 3.5, 31, 31)];
    r48 = [self addBadgeIV];
    r49 = [(id)r48 setFrame:CGRectMake(3.5, 3.5, 24, 24)];
    r50 = [self avatarIV];
    r51 = [(id)r50 frame];
    r52 = DY_SDK_CALL(CGRectGetMaxX, r51, @selector(layoutSubviews), r17);
    r53 = [self avatarIV];
    r54 = [(id)r53 frame];
    r55 = DY_SDK_CALL(CGRectGetMaxY, r54, @selector(layoutSubviews), r17);
    r56 = [self onlineDotOuter];
    r57 = [(id)r56 setFrame:CGRectMake(3.5, 3.5, 18, 18)];
    r58 = [self onlineDotInner];
    r59 = [(id)r58 setFrame:CGRectMake(2.5, 2.5, 13, 13)];
    r60 = [self liveBadgeLbl];
    r61 = [(id)r60 setFrame:CGRectMake((d8 + -48), 79.5, 48, 18)];
    r62 = [self nameLbl];
    r63 = [(id)r62 setFrame:CGRectMake(3, 98.5, 48, 16)];
    return;
}

// [0x3f8234..0x3f8354]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2;
    r1 = [super prepareForReuse];
    r2 = [self contentView];
    r3 = [(id)r2 layer];
    r4 = hook_or_fn_0x3f9404(r3, 0);
    r5 = DY_SDK_CALL(NSSelectorFromString, @"bd_cancelImageLoad", 0);
    r6 = [self avatarIV];
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, r5);
    if (!(r7 & 1)) goto label_0x3f82dc;
    r8 = [self avatarIV];
    r9 = objc_msgSend(r8, r5, v2);

label_0x3f82dc: ;
    r10 = [self avatarIV];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, r10, 0x88beee, 0, 3);
    r12 = [self avatarIV];
    r13 = [(id)r12 setImage:0];
    r14 = [self nameLbl];
    r15 = [(id)r14 setText:@""];
    return;
    if (0x88beee != 1) goto label_0x3f8350;
    r16 = DY_SDK_CALL(objc_begin_catch, r14, 0x88beee, @"", 3);
    r17 = DY_SDK_CALL(objc_end_catch, r16, 0x88beee, @"", 3);
    goto label_0x3f82dc;

label_0x3f8350: ;
    r18 = __Unwind_Resume();
    return;
}

// [0x3f8354..0x3f8c68]
- (void)configureWithAuthor:(id)author dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal local_0x0, local_0x28, local_0x30, local_0x50;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5, w1;
    r1 = hook_or_fn_0x3f5c30(dark, v30, author, dark);
    r2 = hook_or_fn_0x3f50fc(dark, v30, author, dark);
    r3 = [author name];
    r4 = [self nameLbl];
    r5 = [(id)r4 setText:((r3 == 0) ? @"" : r3)];
    r6 = [self nameLbl];
    r7 = [(id)r6 setTextColor:r2];
    r8 = [self whiteLinerView];
    r9 = [(id)r8 setBackgroundColor:r1];
    r10 = hook_or_fn_0x3f5774(dark, v30, r1, dark);
    r11 = [self avatarIV];
    r12 = [(id)r11 setBackgroundColor:r10];
    r13 = [self avatarIV];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 setBorderWidth:0.5];
    if (!dark) goto label_0x3f8494;
    r16 = [UIColor colorWithWhite:r10 alpha:dark];
    goto label_0x3f84bc;

label_0x3f8494: ;
    r17 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r18 = [(id)r17 CGColor];
    r19 = [self avatarIV];
    r20 = [(id)r19 layer];
    r21 = [(id)r20 setBorderColor:r18];
    r22 = [author isSelf];
    if (!r22) goto label_0x3f85e4;
    r23 = [self ringGrad];
    r24 = [(id)r23 setHidden:1];
    r25 = [self onlineDotOuter];
    r26 = [(id)r25 setHidden:1];
    r27 = [self liveBadgeLbl];
    r28 = [(id)r27 setHidden:1];
    r29 = [self whiteLinerView];
    r30 = [(id)r29 setHidden:1];
    r31 = [self addBadgeBtn];
    r32 = [(id)r31 setHidden:0];
    r33 = [self addBadgeOuter];
    r34 = [(id)r33 setBackgroundColor:r1];
    r35 = [NSNumber numberWithUnsignedLong:/* Embedded Asset: Resources/asset_png_03_0x5d4f93.png */ &kAsset_0x5d4f93];
    r36 = hook_or_fn_0x3f7638(r35, /* Embedded Asset: Resources/asset_png_03_0x5d4f93.png */ &kAsset_0x5d4f93);
    r37 = [(id)r36 objectForKey:r35];
    if (!r37) goto label_0x3f8764;
    goto label_0x3f87dc;

label_0x3f85e4: ;
    r38 = [self addBadgeBtn];
    r39 = [(id)r38 setHidden:1];
    r40 = [author isLiving];
    if (!(r40 & 1)) goto label_0x3f8638;
    r41 = [self ringGrad];
    r42 = [(id)r41 setHidden:0];
    r43 = [self whiteLinerView];
    r44 = [(id)r43 setHidden:0];
    goto label_0x3f8678;
    r45 = [author hasStoryRing];
    r46 = [self ringGrad];
    r47 = [(id)r46 setHidden:0];
    r48 = [self whiteLinerView];
    r49 = [(id)r48 setHidden:0];
    if (!(r45 & 1)) goto label_0x3f8a24;

label_0x3f8678: ;
    r50 = [CATransaction begin];
    r51 = [CATransaction setDisableActions:1];
    r52 = [author isLiving];
    if (!r52) goto label_0x3f88d4;
    r53 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r54 = [(id)r53 CGColor];
    r55 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r56 = [(id)r55 CGColor];
    r57 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r58 = [(id)r57 CGColor];
    r59 = [NSArray arrayWithObjects:&local_0x50 count:3];
    r60 = [self ringGrad];
    r61 = [(id)r60 setColors:r59];
    goto label_0x3f89ec;

label_0x3f8764: ;
    r62 = [NSData dataWithBytesNoCopy:/* Embedded Asset: Resources/asset_png_03_0x5d4f93.png */ &kAsset_0x5d4f93 length:897 freeWhenDone:0];
    r63 = [UIImage imageWithData:r62 scale:897];
    r64 = [(id)r63 imageWithRenderingMode:1];
    if (!r64) goto label_0x3f87d8;
    r65 = hook_or_fn_0x3f7638(r63, 1, 897);
    r66 = [(id)r65 setObject:r64 forKey:r53];
    r67 = [self addBadgeIV];
    r68 = [(id)r67 setImage:r64];
    r69 = DY_SDK_CALL(NSSelectorFromString, @"bd_cancelImageLoad", r64, r53);
    r70 = [self avatarIV];
    r71 = DY_SDK_CALL(objc_opt_respondsToSelector, r70, r69, r64, r53);
    if (!(r71 & 1)) goto label_0x3f8844;
    r72 = [self avatarIV];
    r73 = objc_msgSend(r72, r69, r64);

label_0x3f8844: ;
    r74 = [self avatarIV];
    r75 = DY_SDK_CALL(objc_setAssociatedObject, r74, 0x88beee, @"__self_avatar__", 3);
    r76 = hook_or_fn_0x445f08(r74, 0x88beee, @"__self_avatar__", 3);
    r77 = [self avatarIV];
    r78 = [(id)r77 setImage:r76];
    *&local_0x28 = /* weak */ self;
    r79 = hook_or_fn_0x445f44(&local_0x0, &local_0x28, r76, 3);
    goto label_0x3f8ba4;

label_0x3f88d4: ;
    r80 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r81 = [(id)r80 CGColor];
    r82 = [r65[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r83 = [(id)r82 CGColor];
    r84 = [r65[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r85 = [(id)r84 CGColor];
    r86 = [r65[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r87 = [(id)r86 CGColor];
    r88 = [(id)g_data_0x7ff548 arrayWithObjects:&local_0x30 count:4];
    r89 = [self ringGrad];
    r90 = [(id)r89 setColors:r88];
    r91 = [self ringGrad];
    r92 = [(id)r91 setLocations:@[@(0.0), @(0.32), @(0.68), @(1.0)]];
    r93 = [CATransaction commit];
    r94 = [author isLiving];
    r95 = [self liveBadgeLbl];
    r96 = [(id)r95 setHidden:@[@(0.0), @(0.32), @(0.68), @(1.0)]];
    r97 = [(id)r1 CGColor];
    r98 = [self liveBadgeLbl];
    r99 = [(id)r98 layer];
    r100 = [(id)r99 setBorderColor:r97];
    r101 = [author isLiving];
    if (!(r101 & 1)) goto label_0x3f8a88;
    goto label_0x3f8a90;
    r102 = [author isOnline];

label_0x3f8a90: ;
    r103 = [self onlineDotOuter];
    r104 = [(id)r103 setHidden:1];
    r105 = [self onlineDotOuter];
    r106 = [(id)r105 setBackgroundColor:r1];
    r107 = [author avatarURLs];
    r108 = [(id)r107 count];
    if (((r108 == 0) & 1)) goto label_0x3f8b1c;
    r109 = [self avatarIV];
    r110 = [author avatarURLs];
    r111 = hook_or_fn_0x3f9028(r109, r110, r1);
    goto label_0x3f8ba4;

label_0x3f8b1c: ;
    r112 = [author directAvatarImage];
    r113 = [self avatarIV];
    if (((r112 == 0) & 1)) goto label_0x3f8b98;
    r114 = DY_SDK_CALL(objc_setAssociatedObject, r113, 0x88beee, @"__direct__", 3);
    r115 = [author directAvatarImage];
    r116 = [self avatarIV];
    r117 = [(id)r116 setImage:r115];
    goto label_0x3f8ba4;
    r118 = hook_or_fn_0x3f9028(r115, 0, r115, 3);

label_0x3f8ba4: ;
    r119 = [self contentView];
    r120 = [(id)r119 layer];
    r121 = [self ringGrad];
    r122 = [(id)r121 frame];
    r123 = [author isSelf];
    if (!(r123 & 1)) goto label_0x3f8bec;
    goto label_0x3f8bf4;
    r124 = [author isLiving];

label_0x3f8bf4: ;
    r125 = hook_or_fn_0x3f9404(r120);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3f8c38;
    return;

label_0x3f8c38: ;
    goto label_0x3f8c64;
    if (w1 != 1) goto label_0x3f8c64;
    r126 = DY_SDK_CALL(objc_begin_catch, &local_0x28);
    r127 = DY_SDK_CALL(objc_end_catch, r126);
    goto label_0x3f8844;
    r128 = __Unwind_Resume(r127);

label_0x3f84bc: ;
label_0x3f8638: ;
label_0x3f87d8: ;
label_0x3f87dc: ;
label_0x3f89ec: ;
label_0x3f8a24: ;
label_0x3f8a88: ;
label_0x3f8b98: ;
label_0x3f8bec: ;
label_0x3f8c64: ;
    return;
}

// [0x3f8c68..0x3f8c74]
- (id)ringGrad {
    return self->_ringGrad;
}

// [0x3f8c74..0x3f8ca0]
- (void)setRingGrad:(id)ringGrad {
    self->_ringGrad = ringGrad;
    return;
}

// [0x3f8ca0..0x3f8cac]
- (id)ringMask {
    return self->_ringMask;
}

// [0x3f8cac..0x3f8cd8]
- (void)setRingMask:(id)ringMask {
    self->_ringMask = ringMask;
    return;
}

// [0x3f8cd8..0x3f8ce4]
- (id)whiteLinerView {
    return self->_whiteLinerView;
}

// [0x3f8ce4..0x3f8d10]
- (void)setWhiteLinerView:(id)whiteLinerView {
    self->_whiteLinerView = whiteLinerView;
    return;
}

// [0x3f8d10..0x3f8d1c]
- (id)avatarIV {
    return self->_avatarIV;
}

// [0x3f8d1c..0x3f8d48]
- (void)setAvatarIV:(id)avatarIV {
    self->_avatarIV = avatarIV;
    return;
}

// [0x3f8d48..0x3f8d54]
- (id)addBadgeBtn {
    return self->_addBadgeBtn;
}

// [0x3f8d54..0x3f8d80]
- (void)setAddBadgeBtn:(id)addBadgeBtn {
    self->_addBadgeBtn = addBadgeBtn;
    return;
}

// [0x3f8d80..0x3f8d8c]
- (id)addBadgeOuter {
    return self->_addBadgeOuter;
}

// [0x3f8d8c..0x3f8db8]
- (void)setAddBadgeOuter:(id)addBadgeOuter {
    self->_addBadgeOuter = addBadgeOuter;
    return;
}

// [0x3f8db8..0x3f8dc4]
- (id)addBadgeIV {
    return self->_addBadgeIV;
}

// [0x3f8dc4..0x3f8df0]
- (void)setAddBadgeIV:(id)addBadgeIV {
    self->_addBadgeIV = addBadgeIV;
    return;
}

// [0x3f8df0..0x3f8dfc]
- (id)onlineDotOuter {
    return self->_onlineDotOuter;
}

// [0x3f8dfc..0x3f8e28]
- (void)setOnlineDotOuter:(id)onlineDotOuter {
    self->_onlineDotOuter = onlineDotOuter;
    return;
}

// [0x3f8e28..0x3f8e34]
- (id)onlineDotInner {
    return self->_onlineDotInner;
}

// [0x3f8e34..0x3f8e60]
- (void)setOnlineDotInner:(id)onlineDotInner {
    self->_onlineDotInner = onlineDotInner;
    return;
}

// [0x3f8e60..0x3f8e6c]
- (id)liveBadgeLbl {
    return self->_liveBadgeLbl;
}

// [0x3f8e6c..0x3f8e98]
- (void)setLiveBadgeLbl:(id)liveBadgeLbl {
    self->_liveBadgeLbl = liveBadgeLbl;
    return;
}

// [0x3f8e98..0x3f8ea4]
- (id)nameLbl {
    return self->_nameLbl;
}

// [0x3f8ea4..0x3f8ed0]
- (void)setNameLbl:(id)nameLbl {
    self->_nameLbl = nameLbl;
    return;
}

// [0x3f8ed0..0x3f8edc]
- (id /* block */)onSelfAddDailyTap {
    return self->_onSelfAddDailyTap;
}

// [0x3f8edc..0x3f8ee8]
- (void)setOnSelfAddDailyTap:(id /* block */)onSelfAddDailyTap {
    self->_onSelfAddDailyTap = onSelfAddDailyTap;
    return;
}

// [0x3f8ee8..0x3f8ef4]
- (id /* block */)onCellTap {
    return self->_onCellTap;
}

// [0x3f8ef4..0x3f8f00]
- (void)setOnCellTap:(id /* block */)onCellTap {
    self->_onCellTap = onCellTap;
    return;
}

// [0x3f8f00..0x3f8f58]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
