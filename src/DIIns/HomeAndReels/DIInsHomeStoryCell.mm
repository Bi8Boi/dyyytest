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
    r1 = DYCallSDK(dispatch_once, 0x88fb70, __global_block_0x3f7684);
    goto label_0x3f7654;
    return (DYVal)DYVal();
}

// [0x3f7684..0x3f76a8] // GlobalBlock struct @ 0x74b828 | Refs: NSCache
DYVal __global_block_invoke_0x3f7684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCache"), @selector(new));
    g_data_0x88fb68 = r1;
    return g_data_0x88fb68;
}

// [0x3f76a8..0x3f76d0]
DYVal hook_or_fn_0x3f76a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bc90 != -1) goto label_0x3f76bc;
    return arg0;

label_0x3f76bc: ;
    return DYCallSDK(dispatch_once, 0x88bc90, __global_block_0x3f76d0);
}

// [0x3f76d0..0x3f7770] // GlobalBlock struct @ 0x74b7c8
DYVal __global_block_invoke_0x3f76d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;

label_0x3f7710: ;
    if (0 == 16) goto label_0x3f7768;
    r1 = DYCallSDK(CFDataCreateWithBytesNoCopy, DYVal(kCFAllocatorDefault), DYVal(0x74b7e8)[0], DYVal(0x6111b0)[0], DYVal(kCFAllocatorNull));
    if (!r1) goto label_0x3f7760;
    r2 = DYCallSDK(CGDataProviderCreateWithCFData, r1, DYVal(0x74b7e8)[0], DYVal(0x6111b0)[0], DYVal(kCFAllocatorNull));
    if (!r2) goto label_0x3f775c;
    r3 = DYCallSDK(CGFontCreateWithDataProvider, r2, DYVal(0x74b7e8)[0], DYVal(0x6111b0)[0], DYVal(kCFAllocatorNull));
    if (!r3) goto label_0x3f7754;
    r4 = DYCallSDK(CTFontManagerRegisterGraphicsFont, r3, 0, DYVal(0x6111b0)[0], DYVal(kCFAllocatorNull));
    r5 = DYCallSDK(CGFontRelease, r3, 0, DYVal(0x6111b0)[0], DYVal(kCFAllocatorNull));

label_0x3f7754: ;
    r6 = DYCallSDK(CGDataProviderRelease, r2);
    r7 = DYCallSDK(CFRelease, r1);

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
    r1 = DYMsg(*(arg0 + 0x20), @selector(addBadgeBtn));
    r2 = DYMsg(r1, @selector(isHidden));
    if (!(r2 & 1)) goto label_0x3f8fa4;
    goto label_0x3f9014;
    r3 = DYMsg(*(arg0 + 0x20), @selector(avatarIV));
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88beee, v30, arg3);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"__self_avatar__");
    if (!r5) goto label_0x3f901c;
    r6 = DYMsg(*(arg0 + 0x20), @selector(avatarIV));
    r7 = DYMsg(r6, @selector(setImage:), arg1);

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
    r1 = DYMsg(arg1, @selector(firstObject));
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beee, v30, arg3);
    r3 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(length));
    if (!r3) goto label_0x3f90b4;
    r4 = DYMsg(r2, @selector(isEqualToString:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    if (!r4) goto label_0x3f90b4;
    r5 = DYMsg(arg0, @selector(image));
    if (r5) goto label_0x3f93a4;
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beee, ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), 3);
    if (g_data_0x88fb90 != -1) goto label_0x3f92b4;

label_0x3f90d0: ;
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, g_data_0x88fb88);
    if (!(r7 & 1)) goto label_0x3f90ec;
    r8 = DYMsg(arg0, g_data_0x88fb88, v2);
    r9 = DYMsg(arg0, @selector(setImage:), 0);
    r10 = DYMsg(arg1, @selector(count));
    if (!r10) goto label_0x3f93a4;
    r11 = DYMsg(objc_getClass("DIInsHomeImageLoader"), @selector(shared));
    r12 = DYMsg(r11, @selector(cachedImageForURL:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    if (!r12) goto label_0x3f913c;
    r13 = DYMsg(arg0, @selector(setImage:), r12);
    goto label_0x3f939c;

label_0x3f913c: ;
    r14 = DYMsg(arg1, @selector(count));
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r14);
    r16 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r16) goto label_0x3f9224;

label_0x3f9190: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3f91a0;
    r17 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x3f91a0: ;
    r18 = DYMsg(v8[0], @selector(hasPrefix:), @"http://");
    if (!(r18 & 1)) goto label_0x3f91e0;
    r19 = DYMsg(v8[0], @selector(substringFromIndex:), 7);
    r20 = DYMsg(@"https://", @selector(stringByAppendingString:), r19);
    goto label_0x3f91e4;

label_0x3f91e4: ;
    r21 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r20);
    if (!r21) goto label_0x3f9204;
    r22 = DYMsg(r15, @selector(addObject:), r21);
    if ((0 + 1) < r16) goto label_0x3f9194;
    r23 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r23) goto label_0x3f9190;
    r24 = DYMsg(r15, @selector(count));
    if (!r24) goto label_0x3f9254;
    r25 = DYCallSDK(objc_opt_respondsToSelector, arg0, g_data_0x88fb78, &local_0x70, &local_0xb0);
    if (!(r25 & 1)) goto label_0x3f9254;
    r26 = DYMsg(arg0, g_data_0x88fb78, r15);
    goto label_0x3f92ac;

label_0x3f9254: ;
    r27 = DYMsg(r15, @selector(firstObject));
    if (!r27) goto label_0x3f92e0;
    r28 = DYCallSDK(objc_opt_respondsToSelector, arg0, g_data_0x88fb80);
    if (!(r28 & 1)) goto label_0x3f92e0;
    r29 = DYMsg(r15, @selector(firstObject));
    r30 = DYMsg(arg0, g_data_0x88fb80, r29);

label_0x3f92ac: ;
    goto label_0x3f92e4;

label_0x3f92b4: ;
    r31 = DYCallSDK(dispatch_once, 0x88fb90, __global_block_0x3f98ac);
    goto label_0x3f90d0;
    goto label_0x3f92d0;
    if (__global_block_0x3f98ac != 1) goto label_0x3f9400;
    r32 = DYCallSDK(objc_begin_catch, r31, __global_block_0x3f98ac);
    r33 = DYCallSDK(objc_end_catch, r32, __global_block_0x3f98ac);

label_0x3f92e0: ;

label_0x3f92e4: ;
    *&local_0x68 = /* weak */ arg0;
    r34 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(copy));
    r35 = DYMsg(arg1, @selector(copy));
    if (!(0 & 1)) goto label_0x3f935c;
    r36 = DYCallSDK(dispatch_time, 0, 0xee6b280);
    r37 = DYCallSDK(dispatch_after, r36, dispatch_main_q, &local_0x28);
    goto label_0x3f9368;

label_0x3f935c: ;
    r38 = (DYVal(&local_0x28[0x10]))(&local_0x28);
    if (stack_chk_guard != &local_0x28[0x10]) goto label_0x3f93c4;
    return arg0;

label_0x3f93c4: ;
    goto label_0x3f93dc;
    goto label_0x3f93d8;

label_0x3f93d8: ;
    goto label_0x3f9400;
    if (w1 != 1) goto label_0x3f9400;
    r39 = DYCallSDK(objc_begin_catch, &local_0x68);
    r40 = DYCallSDK(objc_end_catch, r39);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeStoryCell")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3f7cd0;
    r2 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringGrad = r2;
    r3 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringGrad, @selector(setStartPoint:), frame);
    r4 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringGrad, @selector(setEndPoint:), frame);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), frame, v3, v4, v5);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), frame, v3, v4, v5);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), frame, v3, v4, v5);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), frame, v3, v4, v5);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    r14 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringGrad, @selector(setColors:), r13);
    r15 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringGrad, @selector(setLocations:), @[@(0.0), @(0.32), @(0.68), @(1.0)]);
    r16 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringMask = r16;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringMask, @selector(setFillColor:), r18);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringMask, @selector(setStrokeColor:), r21);
    r23 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringMask, @selector(setLineWidth:), r21);
    r24 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringGrad, @selector(setMask:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringMask);
    r25 = DYMsg(r1, @selector(contentView));
    r26 = DYMsg(r25, @selector(layer));
    r27 = DYMsg(r26, @selector(addSublayer:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_ringGrad);
    r28 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_whiteLinerView = r28;
    r29 = DYMsg(r1, @selector(contentView));
    r30 = DYMsg(r29, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_whiteLinerView);
    r31 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_avatarIV = r31;
    r32 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_avatarIV, @selector(setContentMode:), 2);
    r33 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_avatarIV, @selector(setClipsToBounds:), 1);
    r34 = DYMsg(r1, @selector(contentView));
    r35 = DYMsg(r34, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_avatarIV);
    r36 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeBtn = r36;
    r37 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeBtn, @selector(setHidden:), 1);
    r38 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleAddBadgeTap), 64);
    r39 = DYMsg(r1, @selector(contentView));
    r40 = DYMsg(r39, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeBtn);
    r41 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeOuter = r41;
    r42 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeOuter, @selector(setUserInteractionEnabled:), 0);
    r43 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeOuter, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerRadius:), 15.5);
    r45 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeBtn, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeOuter);
    r46 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeIV = r46;
    r47 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeIV, @selector(setUserInteractionEnabled:), 0);
    r48 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeIV, @selector(setContentMode:), 1);
    r49 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeIV, @selector(layer));
    r50 = DYMsg(r49, @selector(setCornerRadius:), 12);
    r51 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeIV, @selector(setClipsToBounds:), 1);
    r52 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeOuter, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_addBadgeIV);
    r53 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotOuter = r53;
    r54 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotOuter, @selector(setHidden:), 1);
    r55 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotOuter, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 9);
    r57 = DYMsg(r1, @selector(contentView));
    r58 = DYMsg(r57, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotOuter);
    r59 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotInner = r59;
    r60 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotOuter, @selector(handleAddBadgeTap), 64, v5);
    r61 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotInner, @selector(setBackgroundColor:), r60);
    r62 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotInner, @selector(layer));
    r63 = DYMsg(r62, @selector(setCornerRadius:), 6.5);
    r64 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotOuter, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_onlineDotInner);
    r65 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl = r65;
    r66 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(setText:), @"LIVE");
    r67 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"LIVE", @selector(handleAddBadgeTap));
    r68 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(setFont:), r67);
    r69 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r70 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(setTextColor:), r69);
    r71 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(setTextAlignment:), 1);
    r72 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleAddBadgeTap), 64, v5);
    r73 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(setBackgroundColor:), r72);
    r74 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(layer));
    r75 = DYMsg(r74, @selector(setCornerRadius:), 8);
    r76 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(layer));
    r77 = DYMsg(r76, @selector(setBorderWidth:), 2);
    r78 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(setClipsToBounds:), 1);
    r79 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(setHidden:), 1);
    r80 = DYMsg(r1, @selector(contentView));
    r81 = DYMsg(r80, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl);
    r82 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeStoryCell *)(id)DYVal(r1))->_nameLbl = r82;
    r83 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_liveBadgeLbl, @selector(handleAddBadgeTap));
    r84 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_nameLbl, @selector(setFont:), r83);
    r85 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_nameLbl, @selector(setTextAlignment:), 1);
    r86 = DYMsg(((DIInsHomeStoryCell *)(id)DYVal(r1))->_nameLbl, @selector(setLineBreakMode:), 4);
    r87 = DYMsg(r1, @selector(contentView));
    r88 = DYMsg(r87, @selector(addSubview:), ((DIInsHomeStoryCell *)(id)DYVal(r1))->_nameLbl);
    r89 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleCellTap:));
    r90 = DYMsg(r89, @selector(setCancelsTouchesInView:), 0);
    r91 = DYMsg(r1, @selector(contentView));
    r92 = DYMsg(r91, @selector(addGestureRecognizer:), r89);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3f7ce4;
    return r1;

label_0x3f7ce4: ;

label_0x3f7cd0: ;
    return (id)DYVal();
}

// [0x3f7ce8..0x3f7dac]
- (void)handleCellTap:(id)handleCellTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(addBadgeBtn));
    r2 = DYMsg(r1, @selector(isHidden));
    if (!r2) goto label_0x3f7d20;
    goto label_0x3f7d70;

label_0x3f7d20: ;
    r3 = DYMsg(self, @selector(addBadgeBtn));
    r4 = DYMsg(r3, @selector(frame));
    r5 = DYCallSDK(CGRectInset, r4);
    r6 = DYMsg(self, @selector(contentView));
    r7 = DYMsg(handleCellTap, @selector(locationInView:), r6);
    r8 = DYCallSDK(CGRectContainsPoint, r7, r6);
    if ((r8 & 1)) goto label_0x3f7da0;

label_0x3f7d70: ;
    r9 = DYMsg(self, @selector(onCellTap));
    if (!r9) goto label_0x3f7da0;
    r10 = DYMsg(self, @selector(onCellTap));
    (r10[0x10])(r10);
    return;

label_0x3f7da0: ;
    return;
}

// [0x3f7dac..0x3f7e0c]
- (void)handleAddBadgeTap {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(onSelfAddDailyTap));
    if (!r3) goto label_0x3f7e04;
    r4 = DYMsg(self, @selector(onSelfAddDailyTap));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeStoryCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r6 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r7 = DYMsg(self, @selector(ringGrad));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake((d8 + -92.5), 2, 92.5, d3));
    r9 = DYMsg(self, @selector(ringGrad));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYMsg(self, @selector(ringMask));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake((d8 + -92.5), 2, 92.5, d3));
    r13 = DYMsg(self, @selector(ringGrad));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectInset, r14, @selector(layoutSubviews), 1);
    r16 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r17 = DYMsg(r16, @selector(CGPath));
    r18 = DYMsg(self, @selector(ringMask));
    r19 = DYMsg(r18, @selector(setPath:), r17);
    r20 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r21 = DYMsg(self, @selector(contentView));
    r22 = DYMsg(r21, @selector(layer));
    r23 = DYMsg(self, @selector(ringGrad));
    r24 = DYMsg(r23, @selector(frame));
    r25 = DYMsg(self, @selector(liveBadgeLbl));
    r26 = DYMsg(r25, @selector(isHidden));
    r27 = hook_or_fn_0x3f9404(r22, @selector(layoutSubviews), r17);
    r28 = DYMsg(self, @selector(whiteLinerView));
    r29 = DYMsg(r28, @selector(setFrame:), CGRectMake((d8 + -85.5), 5.5, 85.5, d3));
    r30 = DYMsg(self, @selector(whiteLinerView));
    r31 = DYMsg(r30, @selector(layer));
    r32 = DYMsg(r31, @selector(setCornerRadius:), 42.75);
    r33 = DYMsg(self, @selector(avatarIV));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake((d8 + -79.33), 8.585, 79.33, d3));
    r35 = DYMsg(self, @selector(avatarIV));
    r36 = DYMsg(r35, @selector(layer));
    r37 = DYMsg(r36, @selector(setCornerRadius:), 39.665);
    r38 = DYMsg(self, @selector(avatarIV));
    r39 = DYMsg(r38, @selector(frame));
    r40 = DYCallSDK(CGRectGetMaxX, r39, @selector(layoutSubviews), r17);
    r41 = DYMsg(self, @selector(avatarIV));
    r42 = DYMsg(r41, @selector(frame));
    r43 = DYCallSDK(CGRectGetMaxY, r42, @selector(layoutSubviews), r17);
    r44 = DYMsg(self, @selector(addBadgeBtn));
    r45 = DYMsg(r44, @selector(setFrame:), CGRectMake(39.665, 8.585, 38, d3));
    r46 = DYMsg(self, @selector(addBadgeOuter));
    r47 = DYMsg(r46, @selector(setFrame:), CGRectMake(3.5, 3.5, 31, 31));
    r48 = DYMsg(self, @selector(addBadgeIV));
    r49 = DYMsg(r48, @selector(setFrame:), CGRectMake(3.5, 3.5, 24, 24));
    r50 = DYMsg(self, @selector(avatarIV));
    r51 = DYMsg(r50, @selector(frame));
    r52 = DYCallSDK(CGRectGetMaxX, r51, @selector(layoutSubviews), r17);
    r53 = DYMsg(self, @selector(avatarIV));
    r54 = DYMsg(r53, @selector(frame));
    r55 = DYCallSDK(CGRectGetMaxY, r54, @selector(layoutSubviews), r17);
    r56 = DYMsg(self, @selector(onlineDotOuter));
    r57 = DYMsg(r56, @selector(setFrame:), CGRectMake(3.5, 3.5, 18, 18));
    r58 = DYMsg(self, @selector(onlineDotInner));
    r59 = DYMsg(r58, @selector(setFrame:), CGRectMake(2.5, 2.5, 13, 13));
    r60 = DYMsg(self, @selector(liveBadgeLbl));
    r61 = DYMsg(r60, @selector(setFrame:), CGRectMake((d8 + -48), 79.5, 48, 18));
    r62 = DYMsg(self, @selector(nameLbl));
    r63 = DYMsg(r62, @selector(setFrame:), CGRectMake(3, 98.5, 48, 16));
    return;
}

// [0x3f8234..0x3f8354]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeStoryCell")), @selector(prepareForReuse));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(layer));
    r4 = hook_or_fn_0x3f9404(r3, 0);
    r5 = DYCallSDK(NSSelectorFromString, @"bd_cancelImageLoad", 0);
    r6 = DYMsg(self, @selector(avatarIV));
    r7 = DYCallSDK(objc_opt_respondsToSelector, r6, r5);
    if (!(r7 & 1)) goto label_0x3f82dc;
    r8 = DYMsg(self, @selector(avatarIV));
    r9 = DYMsg(r8, r5, v2);

label_0x3f82dc: ;
    r10 = DYMsg(self, @selector(avatarIV));
    r11 = DYCallSDK(objc_setAssociatedObject, r10, 0x88beee, 0, 3);
    r12 = DYMsg(self, @selector(avatarIV));
    r13 = DYMsg(r12, @selector(setImage:), 0);
    r14 = DYMsg(self, @selector(nameLbl));
    r15 = DYMsg(r14, @selector(setText:), @"");
    return;
    if (0x88beee != 1) goto label_0x3f8350;
    r16 = DYCallSDK(objc_begin_catch, r14, 0x88beee, @"", 3);
    r17 = DYCallSDK(objc_end_catch, r16, 0x88beee, @"", 3);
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
    r3 = DYMsg(author, @selector(name));
    r4 = DYMsg(self, @selector(nameLbl));
    r5 = DYMsg(r4, @selector(setText:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    r6 = DYMsg(self, @selector(nameLbl));
    r7 = DYMsg(r6, @selector(setTextColor:), r2);
    r8 = DYMsg(self, @selector(whiteLinerView));
    r9 = DYMsg(r8, @selector(setBackgroundColor:), r1);
    r10 = hook_or_fn_0x3f5774(dark, v30, r1, dark);
    r11 = DYMsg(self, @selector(avatarIV));
    r12 = DYMsg(r11, @selector(setBackgroundColor:), r10);
    r13 = DYMsg(self, @selector(avatarIV));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(setBorderWidth:), 0.5);
    if (!dark) goto label_0x3f8494;
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, dark);
    goto label_0x3f84bc;

label_0x3f8494: ;
    r17 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(self, @selector(avatarIV));
    r20 = DYMsg(r19, @selector(layer));
    r21 = DYMsg(r20, @selector(setBorderColor:), r18);
    r22 = DYMsg(author, @selector(isSelf));
    if (!r22) goto label_0x3f85e4;
    r23 = DYMsg(self, @selector(ringGrad));
    r24 = DYMsg(r23, @selector(setHidden:), 1);
    r25 = DYMsg(self, @selector(onlineDotOuter));
    r26 = DYMsg(r25, @selector(setHidden:), 1);
    r27 = DYMsg(self, @selector(liveBadgeLbl));
    r28 = DYMsg(r27, @selector(setHidden:), 1);
    r29 = DYMsg(self, @selector(whiteLinerView));
    r30 = DYMsg(r29, @selector(setHidden:), 1);
    r31 = DYMsg(self, @selector(addBadgeBtn));
    r32 = DYMsg(r31, @selector(setHidden:), 0);
    r33 = DYMsg(self, @selector(addBadgeOuter));
    r34 = DYMsg(r33, @selector(setBackgroundColor:), r1);
    r35 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:Asset:), /* Embedded, Resources/asset_png_03_0x5d4f93.png */ &kAsset_0x5d4f93);
    r36 = hook_or_fn_0x3f7638(r35, /* Embedded Asset: Resources/asset_png_03_0x5d4f93.png */ &kAsset_0x5d4f93);
    r37 = DYMsg(r36, @selector(objectForKey:), r35);
    if (!r37) goto label_0x3f8764;
    goto label_0x3f87dc;

label_0x3f85e4: ;
    r38 = DYMsg(self, @selector(addBadgeBtn));
    r39 = DYMsg(r38, @selector(setHidden:), 1);
    r40 = DYMsg(author, @selector(isLiving));
    if (!(r40 & 1)) goto label_0x3f8638;
    r41 = DYMsg(self, @selector(ringGrad));
    r42 = DYMsg(r41, @selector(setHidden:), 0);
    r43 = DYMsg(self, @selector(whiteLinerView));
    r44 = DYMsg(r43, @selector(setHidden:), 0);
    goto label_0x3f8678;
    r45 = DYMsg(author, @selector(hasStoryRing));
    r46 = DYMsg(self, @selector(ringGrad));
    r47 = DYMsg(r46, @selector(setHidden:), 0);
    r48 = DYMsg(self, @selector(whiteLinerView));
    r49 = DYMsg(r48, @selector(setHidden:), 0);
    if (!(r45 & 1)) goto label_0x3f8a24;

label_0x3f8678: ;
    r50 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r51 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r52 = DYMsg(author, @selector(isLiving));
    if (!r52) goto label_0x3f88d4;
    r53 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r54 = DYMsg(r53, @selector(CGColor));
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r56 = DYMsg(r55, @selector(CGColor));
    r57 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r58 = DYMsg(r57, @selector(CGColor));
    r59 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 3);
    r60 = DYMsg(self, @selector(ringGrad));
    r61 = DYMsg(r60, @selector(setColors:), r59);
    goto label_0x3f89ec;

label_0x3f8764: ;
    r62 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytesNoCopy:Asset:length:freeWhenDone:), /* Embedded, Resources/asset_png_03_0x5d4f93.png */ &kAsset_0x5d4f93, 897, 0);
    r63 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:scale:), r62, 897);
    r64 = DYMsg(r63, @selector(imageWithRenderingMode:), 1);
    if (!r64) goto label_0x3f87d8;
    r65 = hook_or_fn_0x3f7638(r63, 1, 897);
    r66 = DYMsg(r65, @selector(setObject:forKey:), r64, r53);
    r67 = DYMsg(self, @selector(addBadgeIV));
    r68 = DYMsg(r67, @selector(setImage:), r64);
    r69 = DYCallSDK(NSSelectorFromString, @"bd_cancelImageLoad", r64, r53);
    r70 = DYMsg(self, @selector(avatarIV));
    r71 = DYCallSDK(objc_opt_respondsToSelector, r70, r69, r64, r53);
    if (!(r71 & 1)) goto label_0x3f8844;
    r72 = DYMsg(self, @selector(avatarIV));
    r73 = DYMsg(r72, r69, r64);

label_0x3f8844: ;
    r74 = DYMsg(self, @selector(avatarIV));
    r75 = DYCallSDK(objc_setAssociatedObject, r74, 0x88beee, @"__self_avatar__", 3);
    r76 = hook_or_fn_0x445f08(r74, 0x88beee, @"__self_avatar__", 3);
    r77 = DYMsg(self, @selector(avatarIV));
    r78 = DYMsg(r77, @selector(setImage:), r76);
    *&local_0x28 = /* weak */ self;
    r79 = hook_or_fn_0x445f44(&local_0x0, &local_0x28, r76, 3);
    goto label_0x3f8ba4;

label_0x3f88d4: ;
    r80 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r81 = DYMsg(r80, @selector(CGColor));
    r82 = DYMsg(r65[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r83 = DYMsg(r82, @selector(CGColor));
    r84 = DYMsg(r65[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r85 = DYMsg(r84, @selector(CGColor));
    r86 = DYMsg(r65[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r87 = DYMsg(r86, @selector(CGColor));
    r88 = DYMsg(g_data_0x7ff548, @selector(arrayWithObjects:count:), &local_0x30, 4);
    r89 = DYMsg(self, @selector(ringGrad));
    r90 = DYMsg(r89, @selector(setColors:), r88);
    r91 = DYMsg(self, @selector(ringGrad));
    r92 = DYMsg(r91, @selector(setLocations:), @[@(0.0), @(0.32), @(0.68), @(1.0)]);
    r93 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r94 = DYMsg(author, @selector(isLiving));
    r95 = DYMsg(self, @selector(liveBadgeLbl));
    r96 = DYMsg(r95, @selector(setHidden:), @[@(0.0), @(0.32), @(0.68), @(1.0)]);
    r97 = DYMsg(r1, @selector(CGColor));
    r98 = DYMsg(self, @selector(liveBadgeLbl));
    r99 = DYMsg(r98, @selector(layer));
    r100 = DYMsg(r99, @selector(setBorderColor:), r97);
    r101 = DYMsg(author, @selector(isLiving));
    if (!(r101 & 1)) goto label_0x3f8a88;
    goto label_0x3f8a90;
    r102 = DYMsg(author, @selector(isOnline));

label_0x3f8a90: ;
    r103 = DYMsg(self, @selector(onlineDotOuter));
    r104 = DYMsg(r103, @selector(setHidden:), 1);
    r105 = DYMsg(self, @selector(onlineDotOuter));
    r106 = DYMsg(r105, @selector(setBackgroundColor:), r1);
    r107 = DYMsg(author, @selector(avatarURLs));
    r108 = DYMsg(r107, @selector(count));
    if (((r108 == 0) & 1)) goto label_0x3f8b1c;
    r109 = DYMsg(self, @selector(avatarIV));
    r110 = DYMsg(author, @selector(avatarURLs));
    r111 = hook_or_fn_0x3f9028(r109, r110, r1);
    goto label_0x3f8ba4;

label_0x3f8b1c: ;
    r112 = DYMsg(author, @selector(directAvatarImage));
    r113 = DYMsg(self, @selector(avatarIV));
    if (((r112 == 0) & 1)) goto label_0x3f8b98;
    r114 = DYCallSDK(objc_setAssociatedObject, r113, 0x88beee, @"__direct__", 3);
    r115 = DYMsg(author, @selector(directAvatarImage));
    r116 = DYMsg(self, @selector(avatarIV));
    r117 = DYMsg(r116, @selector(setImage:), r115);
    goto label_0x3f8ba4;
    r118 = hook_or_fn_0x3f9028(r115, 0, r115, 3);

label_0x3f8ba4: ;
    r119 = DYMsg(self, @selector(contentView));
    r120 = DYMsg(r119, @selector(layer));
    r121 = DYMsg(self, @selector(ringGrad));
    r122 = DYMsg(r121, @selector(frame));
    r123 = DYMsg(author, @selector(isSelf));
    if (!(r123 & 1)) goto label_0x3f8bec;
    goto label_0x3f8bf4;
    r124 = DYMsg(author, @selector(isLiving));

label_0x3f8bf4: ;
    r125 = hook_or_fn_0x3f9404(r120);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3f8c38;
    return;

label_0x3f8c38: ;
    goto label_0x3f8c64;
    if (w1 != 1) goto label_0x3f8c64;
    r126 = DYCallSDK(objc_begin_catch, &local_0x28);
    r127 = DYCallSDK(objc_end_catch, r126);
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


@end
