// ============================================================================
//  DIInsCustomProgressOverlayView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsCustomProgressOverlayView : UIView
//  Layout    : Binary Class @ 0x8886a8 | Instance Size: 96 bytes
//  Members   : 11 ivars, 3 properties, 15 methods, 52 helper/hook funcs
//  Pref Keys : DYInsProfileHideBannerCover, DYInsProfileHideMixBar, DYInsProfileHideShake, DYInsProfileHideTagArea, DYInsProfileHideVirtualAvatar, DYInsProfileHideWorkPlayCount, DYInsSpeedLockGlass, DYInsSpeedLockGlassClear (+2 more)
//  Class Refs: CADisplayLink, CAGradientLayer, CALayer, CAShapeLayer, CATransaction, DIInsProfileHeaderCardView, DIInsProfileNavOverlay, DIProfAvatarVCLongPressHandler (+27 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x438e60..0x438e68]
DYVal hook_or_fn_0x438e60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x438b8c(arg0[0x20], arg1, arg2, arg3);
}

// [0x438e68..0x438eac]
DYVal hook_or_fn_0x438e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x438ea4;
    r1 = DYMsg(*(arg0 + 0x28), @selector(p_handleComponentButtonTapped:), arg0[0x20]);
    return *(arg0 + 0x28);

label_0x438ea4: ;
    return v0;
}

// [0x438eac..0x438f90] // Refs: UIViewController
DYVal hook_or_fn_0x438eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x438f38;

label_0x438ee8: ;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x438f1c;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, r1);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"AWEUserHomeViewControllerV2");
    if ((r5 & 1)) goto label_0x438f44;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"AWEUserDetailViewControllerV2");
    if (r6) goto label_0x438f4c;

label_0x438f1c: ;
    r7 = DYMsg(arg0, @selector(nextResponder));
    if (r7) goto label_0x438ee8;

label_0x438f38: ;
    goto label_0x438f60;

label_0x438f44: ;
    goto label_0x438f58;

label_0x438f4c: ;
    r8 = hook_or_fn_0x43a0a4(r7);
    if (!r7) goto label_0x438f7c;
    r9 = hook_or_fn_0x43a1f4(r7, r8);
    return r9;

label_0x438f58: ;
label_0x438f60: ;
label_0x438f7c: ;
    return (DYVal)DYVal();
}

// [0x438f90..0x439c60] // Keys: DYInsStyleProfileIconTabs, DYInsStyleProfileTabStyle | Refs: NSCharacterSet, NSMutableArray, NSUserDefaults, UIColor
DYVal hook_or_fn_0x438f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal local_0x118, local_0x140, local_0x180, local_0x1c0, local_0x240, local_0x2c0, local_0x340, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v3, v30, v5, v8, v9;
    double d10 = 0.0, d11 = 0.0, d12 = 0.0, d14 = 0.0, d15 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x438eac(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x439c40;
    r2 = DYMsg(r1, @selector(setNativeSegmentView:), arg0);
    r3 = hook_or_fn_0x439c60(r1, v30, arg0, arg3);
    if (!r3) goto label_0x439070;
    r4 = hook_or_fn_0x3812a4(r3, v30, arg0, arg3);
    if (!r4) goto label_0x43907c;
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(objectForKey:), @"DYInsStyleProfileTabStyle");
    if (!r6) goto label_0x439034;
    r7 = DYMsg(r5, @selector(integerForKey:), @"DYInsStyleProfileTabStyle");
    if (r7 < 3) goto label_0x439090;

label_0x439034: ;
    r8 = DYMsg(r5, @selector(objectForKey:), @"DYInsStyleProfileIconTabs");
    if (!r8) goto label_0x439068;
    r9 = DYMsg(r5, @selector(boolForKey:), @"DYInsStyleProfileIconTabs");
    if (!r9) goto label_0x439088;

label_0x439068: ;
    goto label_0x439090;

label_0x439070: ;
    goto label_0x4390dc;

label_0x43907c: ;
    goto label_0x439094;

label_0x439088: ;

label_0x439094: ;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r11 = DYMsg(arg0, @selector(traitCollection));
    r12 = DYMsg(r10, @selector(resolvedColorWithTraitCollection:), r11);
    r13 = DYMsg(arg0, @selector(setBackgroundColor:), r12);

label_0x4390dc: ;
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r16 = DYMsg(r15, @selector(count));
    if (!r16) goto label_0x4391c8;
    r17 = DYMsg(r15, @selector(firstObject));
    r18 = DYMsg(r15, @selector(removeObjectAtIndex:), 0);
    if (r17 == arg0) goto label_0x439154;
    r19 = hook_or_fn_0x42cb80(r17, @"AWERLSegmentItemView", 0);
    if (!r19) goto label_0x439154;
    r20 = DYMsg(r14, @selector(addObject:), r17);
    goto label_0x4391c0;
    r21 = DYMsg(r17, @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x2c0, 16);
    if (!r22) goto label_0x4391bc;

label_0x439184: ;

label_0x439188: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x439198;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x439198: ;
    r24 = DYMsg(r15, @selector(addObject:), v8[0]);
    if ((0 + 1) < r22) goto label_0x439188;
    r25 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x2c0, 16);
    if (r25) goto label_0x439184;
    goto label_0x439114;
    r26 = DYMsg(r14, @selector(sortUsingComparator:), &local_0x118);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x427560);
    r28 = DYMsg(arg0, @selector(traitCollection));
    r29 = DYMsg(r27, @selector(resolvedColorWithTraitCollection:), r28);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r28, &local_0x2c0, 16, v5);
    r31 = DYMsg(r14, @selector(count));
    if (0 >= r31) goto label_0x439c28;
    r32 = DYMsg(r14, @selector(objectAtIndexedSubscript:), 0);
    r33 = DYCallSDK(objc_getAssociatedObject, r32, 0x88beff, 0, &local_0x2c0);
    r34 = DYCallSDK(objc_getAssociatedObject, r32, 0x88bf00, 0, &local_0x2c0);
    if (1 != 1) goto label_0x4393e4;
    if (!r33) goto label_0x439328;
    r35 = DYMsg(r33, @selector(removeFromSuperview));
    r36 = DYCallSDK(objc_setAssociatedObject, r32, 0x88beff, 0, 1);

label_0x439328: ;
    if (!r34) goto label_0x439340;
    r37 = DYMsg(r34, @selector(removeFromSuperview));
    r38 = DYCallSDK(objc_setAssociatedObject, r32, 0x88bf00, 0, 1);
    r39 = DYMsg(r32, @selector(subviews));
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x240, 16);
    if (!r40) goto label_0x439c10;

label_0x439378: ;

label_0x43937c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43938c;
    r41 = DYCallSDK(objc_enumerationMutation, r39);

label_0x43938c: ;
    r42 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf01);
    if (!r42) goto label_0x4393bc;
    r43 = DYMsg(v8[0], @selector(setAlpha:), 1);
    r44 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bf01, 0, 1);
    if ((0 + 1) < r40) goto label_0x43937c;
    r45 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x240, 16);
    if (r45) goto label_0x439378;
    goto label_0x439c10;
    r46 = DYMsg(v8[0], @selector(accessibilityLabel));
    r47 = DYMsg(((r46 == 0) ? DYVal(@"" ) : DYVal(r46)), @selector(containsString:), @"已选中");
    if (!(r47 & 1)) goto label_0x43942c;

label_0x439424: ;
    goto label_0x439498;

label_0x43942c: ;
    r48 = DYMsg(((r46 == 0) ? DYVal(@"" ) : DYVal(r46)), @selector(containsString:), @"未选中");
    if (!(r48 & 1)) goto label_0x439448;
    goto label_0x439498;
    r49 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r49, @"未选中");
    if (!(r50 & 1)) goto label_0x439460;
    r51 = DYMsg(v8[0], @selector(isSelected));
    if ((r51 & 1)) goto label_0x439424;

label_0x439460: ;
    r52 = hook_or_fn_0x42c810(v8[0], @"selected");
    r53 = DYCallSDK(objc_opt_respondsToSelector, r52, @selector(boolValue));
    if (!(r53 & 1)) goto label_0x439490;
    r54 = DYMsg(r52, @selector(boolValue));
    goto label_0x439494;

label_0x439490: ;

label_0x439498: ;
    r55 = hook_or_fn_0x439cd8(v8[0]);
    r56 = DYMsg(r55, @selector(containsString:), @"橱窗");
    if ((r56 & 1)) goto label_0x439504;
    r57 = DYMsg(r55, @selector(containsString:), @"商品");
    if ((r57 & 1)) goto label_0x439504;
    r58 = DYMsg(r55, @selector(containsString:), @"店铺");
    if ((r58 & 1)) goto label_0x439504;
    r59 = DYMsg(r55, @selector(containsString:), @"好物");
    if (!(r59 & 1)) goto label_0x439798;

label_0x439504: ;
    r60 = hook_or_fn_0x439cd8(v8[0]);
    r61 = DYMsg(r60, @selector(containsString:), @"橱窗");
    if ((r61 & 1)) goto label_0x4398f4;
    r62 = DYMsg(r60, @selector(containsString:), @"商品");
    if ((r62 & 1)) goto label_0x4398f4;
    r63 = DYMsg(r60, @selector(containsString:), @"店铺");
    if ((r63 & 1)) goto label_0x4398f4;
    r64 = DYMsg(r60, @selector(containsString:), @"作品");
    if ((r64 & 1)) goto label_0x4398f4;
    r65 = DYMsg(r60, @selector(containsString:), @"日常");
    if ((r65 & 1)) goto label_0x4398f4;
    r66 = DYMsg(r60, @selector(containsString:), @"推荐");
    if ((r66 & 1)) goto label_0x4398f4;
    r67 = DYMsg(r60, @selector(containsString:), @"收藏");
    if ((r67 & 1)) goto label_0x4398f4;
    r68 = DYMsg(r60, @selector(containsString:), @"喜欢");
    if ((r68 & 1)) goto label_0x4398f4;
    r69 = DYMsg(r60, @selector(containsString:), @"足迹");
    if ((r69 & 1)) goto label_0x4398f4;
    r70 = DYMsg(r60, @selector(containsString:), @"合集");
    if ((r70 & 1)) goto label_0x4398f4;
    r71 = DYMsg(r60, @selector(containsString:), @"音乐");
    if ((r71 & 1)) goto label_0x4398f4;
    r72 = DYMsg(r60, @selector(containsString:), @"动态");
    if ((r72 & 1)) goto label_0x4398f4;
    r73 = DYMsg(r60, @selector(containsString:), @"服务");
    if ((r73 & 1)) goto label_0x4398f4;
    r74 = DYMsg(r60, @selector(containsString:), @"活动");
    if ((r74 & 1)) goto label_0x4398f4;
    r75 = DYMsg(r60, @selector(length));
    if (!r75) goto label_0x4398d0;
    r76 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @" ，,0123456789·()（）");
    r77 = DYMsg(r60, @selector(componentsSeparatedByCharactersInSet:), r76);
    r78 = DYMsg(r77, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x340, 16);
    if (!r78) goto label_0x439874;

label_0x4396e0: ;

label_0x4396e4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4396f4;
    r79 = DYCallSDK(objc_enumerationMutation, r77);

label_0x4396f4: ;
    r80 = hook_or_fn_0x439f60(v8[0]);
    r81 = DYMsg(r80, @selector(length));
    if (r81 < 2) goto label_0x439770;
    r82 = DYMsg(r80, @selector(isEqualToString:), @"已选中");
    if ((r82 & 1)) goto label_0x439770;
    r83 = DYMsg(r80, @selector(isEqualToString:), @"未选中");
    if ((r83 & 1)) goto label_0x439770;
    r84 = DYMsg(r80, @selector(isEqualToString:), @"按钮");
    if ((r84 & 1)) goto label_0x439770;
    r85 = DYMsg(r80, @selector(containsString:), @"三列展示");
    if ((r85 & 1)) goto label_0x439770;
    r86 = hook_or_fn_0x43a034(r80, @"三列展示");
    if (!(r86 & 1)) goto label_0x43987c;
    if ((0 + 1) < r78) goto label_0x4396e4;
    r87 = DYMsg(r77, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x340, 16);
    if (r87) goto label_0x4396e0;
    goto label_0x4398b0;

label_0x439798: ;
    r88 = DYMsg(1, @selector(containsString:), @"作品");
    if (!r42) goto label_0x4397dc;
    if ((r88 & 1)) goto label_0x43950c;
    r89 = DYMsg(1, @selector(containsString:), @"日常");
    if (!(r89 & 1)) goto label_0x4397e8;

label_0x4397d0: ;
    goto label_0x43950c;

label_0x4397dc: ;
    goto label_0x43950c;

label_0x4397e8: ;
    r90 = DYMsg(1, @selector(containsString:), @"推荐");
    if ((r90 & 1)) goto label_0x43950c;
    r91 = DYMsg(1, @selector(containsString:), @"收藏");
    if ((r91 & 1)) goto label_0x43950c;
    r92 = DYMsg(1, @selector(containsString:), @"喜欢");
    if ((r92 & 1)) goto label_0x43950c;
    r93 = DYMsg(1, @selector(containsString:), @"足迹");
    if ((r93 & 1)) goto label_0x4397d0;
    r94 = DYMsg(1, @selector(containsString:), @"历史");
    goto label_0x43950c;

label_0x439874: ;
    goto label_0x4398b8;
    r95 = DYMsg(r80, @selector(length));
    if (r95 <= 4) goto label_0x4398a0;
    r96 = DYMsg(r80, @selector(substringToIndex:), 4);
    goto label_0x4398a8;

label_0x4398b0: ;

label_0x4398b8: ;
    if (!0) goto label_0x4398f4;

label_0x4398d0: ;

label_0x4398f4: ;
    r97 = DYMsg(v8[0], @selector(subviews));
    r98 = DYMsg(r97, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1c0, 16);
    if (!r98) goto label_0x439980;

label_0x439938: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x439948;
    r99 = DYCallSDK(objc_enumerationMutation, r97);

label_0x439948: ;
    if (v8[0] == r33) goto label_0x439968;
    r100 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    r101 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bf01, kCFBooleanTrue, 1);
    if ((0 + 1) < r98) goto label_0x43993c;
    r102 = DYMsg(r97, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1c0, 16);
    if (r102) goto label_0x439938;
    r103 = DYMsg(v8[0], @selector(bounds));
    r104 = DYCallSDK(CGRectGetWidth, r103, 0x88bf01, &local_0x90, &local_0x1c0);
    r105 = DYMsg(v8[0], @selector(bounds));
    r106 = DYCallSDK(CGRectGetHeight, r105, 0x88bf01, &local_0x90, &local_0x1c0);
    if (!1) goto label_0x439b74;
    if (!r33) goto label_0x4399b8;
    r107 = DYMsg(r33, @selector(removeFromSuperview));
    r108 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88beff, 0, 1);

label_0x4399b8: ;
    if (r34) goto label_0x439a28;
    r109 = DYMsg(objc_getClass("UIView"), @selector(new));
    r110 = DYMsg(r109, @selector(setTag:), 0x17427);
    r111 = DYMsg(r109, @selector(setUserInteractionEnabled:), 0);
    r112 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    r113 = DYMsg(r112, @selector(setTag:), 101);
    r114 = DYMsg(r112, @selector(setContentMode:), 1);
    r115 = DYMsg(r109, @selector(addSubview:), r112);
    r116 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r117 = DYMsg(r116, @selector(setTag:), 102);
    r118 = DYMsg(r116, @selector(setLineBreakMode:), 2);
    r119 = DYMsg(r109, @selector(addSubview:), r116);
    r120 = DYMsg(v8[0], @selector(addSubview:), r109);
    r121 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bf00, r109, 1);

label_0x439a28: ;
    r122 = DYMsg(r109, @selector(viewWithTag:), 101);
    r123 = DYMsg(r109, @selector(viewWithTag:), 102);
    r124 = hook_or_fn_0x41e8b4(((r94 != 0) ? DYVal(@"clock" ) : DYVal(@"reels")), 0, ((0 != 0) ? DYVal(v8 ) : DYVal(v9)));
    r125 = DYMsg(r122, @selector(setImage:), r124);
    r126 = DYMsg(r123, @selector(setText:), ((r42 == 0) ? DYVal(@"作品" ) : DYVal(@"动态")));
    r127 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r42 == 0) ? DYVal(@"作品" ) : DYVal(@"动态")), v3);
    r128 = DYMsg(r123, @selector(setFont:), r127);
    r129 = DYMsg(r123, @selector(setTextColor:), ((0 != 0) ? DYVal(v8 ) : DYVal(v9)));
    r130 = DYMsg(r123, @selector(sizeThatFits:), ((0 != 0) ? DYVal(v8 ) : DYVal(v9)));
    r131 = DYMsg(r109, @selector(setFrame:), CGRectMake(((d8 - (d10 + d12)) * d15), ((d9 + -20) * d15), (d10 + d12), 20));
    r132 = DYMsg(r122, @selector(setFrame:), CGRectMake(0.0, ((d14 - d11) * d15), (d10 + d12), 20));
    r133 = DYMsg(r123, @selector(setFrame:), CGRectMake(0.0, 0.0, (d10 + d12), 20));
    goto label_0x439c08;

label_0x439b74: ;
    if (!r109) goto label_0x439b90;
    r134 = DYMsg(r109, @selector(removeFromSuperview));
    r135 = DYCallSDK(objc_setAssociatedObject, ((r42 == 0) ? DYVal(@"作品" ) : DYVal(@"动态")), 0x88bf00, 0, 1);

label_0x439b90: ;
    if (r33) goto label_0x439bc0;
    r136 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    r137 = DYMsg(r136, @selector(setTag:), 0x17427);
    r138 = DYMsg(r136, @selector(setContentMode:), 1);
    r139 = DYMsg(r136, @selector(setUserInteractionEnabled:), 0);
    r140 = DYMsg(((r42 == 0) ? DYVal(@"作品" ) : DYVal(@"动态")), @selector(addSubview:), r136);
    r141 = DYCallSDK(objc_setAssociatedObject, ((r42 == 0) ? DYVal(@"作品" ) : DYVal(@"动态")), 0x88beff, r136, 1);

label_0x439bc0: ;
    r142 = hook_or_fn_0x41e8b4(((r94 != 0) ? DYVal(@"clock" ) : DYVal(@"reels")), 0, ((r42 == 0) ? DYVal(@"作品" ) : DYVal(@"动态")));
    r143 = DYMsg(r136, @selector(setImage:), r142);
    r144 = DYMsg(r136, @selector(setFrame:), CGRectMake(((d8 + -24) * d15), ((d9 + -24) * d15), 24, 24));
    goto label_0x4392b8;
    if (stack_chk_guard != v8) goto label_0x439c5c;
    return (r42 + 1);

label_0x439c5c: ;

label_0x439090: ;
label_0x439114: ;
label_0x439154: ;
label_0x4391bc: ;
label_0x4391c0: ;
label_0x4391c8: ;
label_0x4392b8: ;
label_0x439340: ;
label_0x4393bc: ;
label_0x4393e4: ;
label_0x439448: ;
label_0x439494: ;
label_0x43950c: ;
label_0x439770: ;
label_0x43987c: ;
label_0x4398a0: ;
label_0x4398a8: ;
label_0x43993c: ;
label_0x439968: ;
label_0x439980: ;
label_0x439c08: ;
label_0x439c10: ;
label_0x439c28: ;
label_0x439c40: ;
    return (DYVal)DYVal();
}

// [0x439c60..0x439c80]
DYVal hook_or_fn_0x439c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0, @selector(isMine));
    if (!r1) goto label_0x439c78;
    return hook_or_fn_0x45ee74(r1, arg1, arg2, arg3);

label_0x439c78: ;
    return hook_or_fn_0x45ee9c();
}

// [0x439c80..0x439cd8]
DYVal hook_or_fn_0x439c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg1, @selector(convertPoint:toView:), arg0[0x20], v30);
    r2 = DYMsg(arg2, @selector(convertPoint:toView:), arg0[0x20], v30);
    return ((d8 > d9) ? -1 : (0 + 1));
}

// [0x439cd8..0x439f60] // Refs: NSMutableArray, NSString, UILabel
DYVal hook_or_fn_0x439cd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x439df0;
    r3 = DYMsg(r1, @selector(firstObject));
    r4 = DYMsg(r1, @selector(removeObjectAtIndex:), 0);
    r5 = DYMsg(r3, @selector(tag));
    if (r5 == 0x17427) goto label_0x439de8;
    r6 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r3, r6, 0, arg3);
    if (!(r7 & 1)) goto label_0x439d8c;
    r8 = DYMsg(r3, @selector(text));
    r9 = hook_or_fn_0x439f60(r8, r6, 0, arg3);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x439d88;
    r11 = hook_or_fn_0x43a034(r9, r6, 0, arg3);
    if (!r11) goto label_0x439f3c;
    r12 = DYMsg(r3, @selector(subviews));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r13) goto label_0x439de4;

label_0x439db0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x439dc0;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x439dc0: ;
    r15 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r13) goto label_0x439db4;
    r16 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r16) goto label_0x439db0;
    goto label_0x439d14;
    r17 = DYMsg(@[@"title", @"titleText", @"normalTitle"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r17) goto label_0x439eb4;

label_0x439e0c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x439e24;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"title", @"titleText", @"normalTitle"]);
    r19 = hook_or_fn_0x42c810(arg0, (*DYVal(v8))[0]);
    r20 = DYMsg(objc_getClass("NSString"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x439e74;
    r22 = hook_or_fn_0x439f60(r19, r20);
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x439e6c;
    r24 = hook_or_fn_0x43a034(r22, r20);
    if (!(r24 & 1)) goto label_0x439e7c;

label_0x439e6c: ;
    goto label_0x439e88;
    goto label_0x439e94;
    if (!0) goto label_0x439f40;
    if ((0 + 1) < r17) goto label_0x439e10;
    r25 = DYMsg(@[@"title", @"titleText", @"normalTitle"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r25) goto label_0x439e0c;

label_0x439eb4: ;
    r26 = hook_or_fn_0x42c810(arg0, @"titleLabel");
    r27 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27);
    if (!(r28 & 1)) goto label_0x439f18;
    r29 = DYMsg(r26, @selector(text));
    r30 = hook_or_fn_0x439f60(r29, r27);
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x439f14;
    r32 = hook_or_fn_0x43a034(r30, r27);
    if (!r32) goto label_0x439f3c;

label_0x439f18: ;
    r33 = DYMsg(arg0, @selector(accessibilityLabel));
    r34 = hook_or_fn_0x439f60(r33);
    if (stack_chk_guard != v8) goto label_0x439f5c;
    return r34;

label_0x439f5c: ;

label_0x439d14: ;
label_0x439d88: ;
label_0x439d8c: ;
label_0x439db4: ;
label_0x439de4: ;
label_0x439de8: ;
label_0x439df0: ;
label_0x439e10: ;
label_0x439e24: ;
label_0x439e74: ;
label_0x439e7c: ;
label_0x439e88: ;
label_0x439e94: ;
label_0x439f14: ;
label_0x439f3c: ;
label_0x439f40: ;
    return (DYVal)DYVal();
}

// [0x439f60..0x43a034] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x439f60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x43a01c;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x43a024;
    r4 = DYMsg(arg0, @selector(stringByReplacingOccurrencesOfString:withString:), @"(null)", @"");
    r5 = DYMsg(r4, @selector(length));
    r6 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:options:range:), @"null", @"", 1, 0);
    r7 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @" \t\n,，·:：");
    r8 = DYMsg(r6, @selector(stringByTrimmingCharactersInSet:), r7);
    goto label_0x43a024;

label_0x43a01c: ;
    return @"";

label_0x43a024: ;
    return (DYVal)DYVal();
}

// [0x43a034..0x43a0a4] // Refs: NSCharacterSet
DYVal hook_or_fn_0x43a034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x43a090;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789.+万wWkK");
    r3 = DYMsg(r2, @selector(invertedSet));
    r4 = DYMsg(arg0, @selector(rangeOfCharacterFromSet:), r3);
    goto label_0x43a094;

label_0x43a090: ;
    return 0;

label_0x43a094: ;
    return (DYVal)DYVal();
}

// [0x43a0a4..0x43a1f4]
DYVal hook_or_fn_0x43a0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!arg0) goto label_0x43a0ec;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserHomeViewControllerV2");
    if (!(r3 & 1)) goto label_0x43a0f4;

label_0x43a0e4: ;
    goto label_0x43a1e0;

label_0x43a0ec: ;
    goto label_0x43a1e4;

label_0x43a0f4: ;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserDetailViewControllerV2");
    if (!r4) goto label_0x43a178;
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isCurrentUserProfilePage), @"AWEUserDetailViewControllerV2");
    if (!(r5 & 1)) goto label_0x43a120;
    r6 = DYMsg(arg0, @selector(isCurrentUserProfilePage));
    if ((r6 & 1)) goto label_0x43a0e4;

label_0x43a120: ;
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isCurrentUser));
    if (!(r7 & 1)) goto label_0x43a138;
    r8 = DYMsg(arg0, @selector(isCurrentUser));
    if ((r8 & 1)) goto label_0x43a0e4;
    r9 = hook_or_fn_0x42c810(arg0, @"profileContext");
    r10 = hook_or_fn_0x43a2a4(r9, @"profileContext");
    if ((r10 & 1)) goto label_0x43a0e4;
    r11 = hook_or_fn_0x42c810(arg0, @"userModel");
    if (!r11) goto label_0x43a180;
    goto label_0x43a19c;

label_0x43a178: ;
    goto label_0x43a1e0;
    r12 = hook_or_fn_0x42c810(arg0, @"user");
    if (!r12) goto label_0x43a1d8;

label_0x43a19c: ;
    r13 = DYCallSDK(objc_opt_respondsToSelector, r12, @selector(isMe));
    if (!(r13 & 1)) goto label_0x43a1c0;
    r14 = DYMsg(r12, @selector(isMe));
    if (!(r14 & 1)) goto label_0x43a1c0;
    goto label_0x43a1dc;
    r15 = DYCallSDK(objc_opt_respondsToSelector, r12, 1);
    if (!(r15 & 1)) goto label_0x43a1d8;
    r16 = DYMsg(r12, @selector(isCurrentUser));
    goto label_0x43a1dc;

label_0x43a1d8: ;
    return 0;

label_0x43a138: ;
label_0x43a180: ;
label_0x43a1c0: ;
label_0x43a1dc: ;
label_0x43a1e0: ;
label_0x43a1e4: ;
    return (DYVal)DYVal();
}

// [0x43a1f4..0x43a2a4] // Refs: DIProfilePageBridge
DYVal hook_or_fn_0x43a1f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x43a270;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88befe, arg2, arg3);
    if (r1) goto label_0x43a24c;
    r2 = DYMsg(objc_getClass("DIProfilePageBridge"), @selector(new));
    r3 = DYMsg(r2, @selector(setOwnerVC:), arg0);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88befe, r2, 1);
    r5 = DYMsg(r2, @selector(setIsMine:), arg1);
    if (!arg1) goto label_0x43a288;
    g_data_0x88fef8 = r2;
    goto label_0x43a294;

label_0x43a270: ;
    goto label_0x43a294;

label_0x43a288: ;
    (*DYVal(0x88ff00)) = /* weak */ ((arg1 != 0) ? DYVal(g_data_0x88fef8 ) : DYVal(0));
    return ((arg1 != 0) ? DYVal(g_data_0x88fef8 ) : DYVal(0));

label_0x43a24c: ;
label_0x43a294: ;
    return (DYVal)DYVal();
}

// [0x43a2a4..0x43a2e4]
DYVal hook_or_fn_0x43a2a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isCurrentUser), arg2, arg3);
    if (!(r1 & 1)) goto label_0x43a2d0;
    r2 = DYMsg(arg0, @selector(isCurrentUser));
    goto label_0x43a2d4;

label_0x43a2d0: ;
    return 0;

label_0x43a2d4: ;
    return (DYVal)DYVal();
}

// [0x43a2e4..0x43a480] // Keys: DYInsProfileHideWorkPlayCount | Refs: NSMutableArray, UIImageView, UILabel
DYVal hook_or_fn_0x43a2e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d10 = 0.0;
    r1 = hook_or_fn_0x438eac(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x43a464;
    r2 = DYMsg(r1, @selector(isMine));
    r3 = DKPrefBool(@"DYInsProfileHideWorkPlayCount", v30, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x43a45c;
    r6 = DYMsg(r4, @selector(firstObject));
    r7 = DYMsg(r4, @selector(removeObjectAtIndex:), 0);
    r8 = hook_or_fn_0x42cb80(r6, @"AWEUserWorkNormalMaskLayerGradientView", 0, arg3);
    if (!r8) goto label_0x43a38c;
    r9 = DYMsg(r6, @selector(setHidden:), r3);
    goto label_0x43a454;
    r10 = DYMsg(r6, @selector(frame));
    r11 = DYCallSDK(CGRectGetMidY, r10, @"AWEUserWorkNormalMaskLayerGradientView", r3, arg3);
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12, @"AWEUserWorkNormalMaskLayerGradientView", r3, arg3);
    if (d0 <= 80) goto label_0x43a3f8;
    r14 = DYMsg(r6, @selector(frame));
    r15 = DYCallSDK(CGRectGetMinX, r14, @"AWEUserWorkNormalMaskLayerGradientView", r3, arg3);
    if (d0 <= 80) goto label_0x43a3f8;
    r16 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r6, r16, r3, arg3);
    if (!(r17 & 1)) goto label_0x43a3d8;

label_0x43a3cc: ;
    r18 = DYMsg(r6, @selector(setHidden:), r3);
    goto label_0x43a3f8;
    r19 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r6, r19, r3);
    if (!(r20 & 1)) goto label_0x43a3f8;
    r21 = DYMsg(r6, @selector(bounds));
    r22 = DYCallSDK(CGRectGetWidth, r21, r19, r3);
    if (d0 <= d10) goto label_0x43a3cc;
    r23 = DYMsg(r6, @selector(subviews));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r24) goto label_0x43a450;

label_0x43a41c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x43a42c;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x43a42c: ;
    r26 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r24) goto label_0x43a420;
    r27 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r27) goto label_0x43a41c;
    goto label_0x43a354;

label_0x43a464: ;
    if (stack_chk_guard != v8) goto label_0x43a47c;
    return arg0;

label_0x43a47c: ;

label_0x43a354: ;
label_0x43a38c: ;
label_0x43a3d8: ;
label_0x43a3f8: ;
label_0x43a420: ;
label_0x43a450: ;
label_0x43a454: ;
label_0x43a45c: ;
    return (DYVal)DYVal();
}

// [0x43a480..0x43a574] // Refs: UIViewController
DYVal hook_or_fn_0x43a480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    if (!arg0) goto label_0x43a4c0;
    r1 = hook_or_fn_0x438eac(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x43a4c8;
    r2 = DYMsg(r1, @selector(isMine));
    goto label_0x43a560;

label_0x43a4c0: ;
    goto label_0x43a564;
    if (!arg0) goto label_0x43a540;

label_0x43a4e8: ;
    r3 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x43a524;
    r5 = DYMsg(arg0, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5, r3);
    r7 = DYMsg(r6, @selector(containsString:), @"UserDetail");
    if (r7) goto label_0x43a548;
    r8 = DYMsg(r6, @selector(containsString:), @"AWEUserHomeViewController");
    if ((r8 & 1)) goto label_0x43a558;

label_0x43a524: ;
    r9 = DYMsg(arg0, @selector(nextResponder));
    if (r9) goto label_0x43a4e8;

label_0x43a540: ;
    goto label_0x43a55c;

label_0x43a548: ;
    r10 = hook_or_fn_0x43a0a4(r9);
    goto label_0x43a55c;

label_0x43a558: ;
    return 1;

label_0x43a4c8: ;
label_0x43a55c: ;
label_0x43a560: ;
label_0x43a564: ;
    return (DYVal)DYVal();
}

// [0x43a574..0x43a580] // Keys: DYInsProfileHideMixBar
DYVal hook_or_fn_0x43a574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsProfileHideMixBar", arg1, arg2, arg3);
}

// [0x43a580..0x43a5ac] // Keys: DYInsProfileHideTagArea
DYVal hook_or_fn_0x43a580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x43a59c;
    r1 = hook_or_fn_0x45ee74(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x43a5a0;
    return 1;

label_0x43a59c: ;
    return hook_or_fn_0x45ee9c();

label_0x43a5a0: ;
    return DKPrefBool(@"DYInsProfileHideTagArea");
}

// [0x43a5ac..0x43a5d8] // Keys: DYInsProfileHideVirtualAvatar
DYVal hook_or_fn_0x43a5ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x43a5c8;
    r1 = hook_or_fn_0x45ee74(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x43a5cc;
    return 1;

label_0x43a5c8: ;
    return hook_or_fn_0x45ee9c();

label_0x43a5cc: ;
    return DKPrefBool(@"DYInsProfileHideVirtualAvatar");
}

// [0x43a5d8..0x43a630]
DYVal hook_or_fn_0x43a5d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg1, @selector(convertPoint:toView:), arg0[0x20], v30);
    r2 = DYMsg(arg2, @selector(convertPoint:toView:), arg0[0x20], v30);
    return ((d8 > d9) ? -1 : (0 + 1));
}

// [0x43a630..0x43a874] // Refs: DIProfAvatarVCLongPressHandler, NSArray, NSNull, TKKSChatBackingState
DYVal hook_or_fn_0x43a630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x43a85c;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x43a85c;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88ad38, arg2, arg3);
    if (r2) goto label_0x43a698;
    r3 = DYMsg(objc_getClass("DIProfAvatarVCLongPressHandler"), @selector(new));
    r4 = DYMsg(r3, @selector(setVc:), arg0);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88ad38, r3, 1);

label_0x43a698: ;
    r6 = DYMsg(arg0, @selector(view));
    if (r6) goto label_0x43a6cc;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x43a6cc: ;
    r8 = hook_or_fn_0x42c810(arg0, @"avatarGestureView");
    if (r8) goto label_0x43a704;
    r9 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x43a704: ;
    r10 = hook_or_fn_0x42c810(arg0, @"avatarContainer");
    if (r10) goto label_0x43a73c;
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x43a73c: ;
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 3);
    if (r10) goto label_0x43a760;
    if (r8) goto label_0x43a76c;
    if (r6) goto label_0x43a778;
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r13) goto label_0x43a84c;

label_0x43a79c: ;
    if (g_data_0x85e000 == @selector(iconOnlyMode)) goto label_0x43a7b4;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x43a7b4: ;
    r15 = DYMsg(objc_getClass("UIView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x43a834;
    r17 = DYCallSDK(objc_getAssociatedObject, v8[0], g_data_0x88ad38);
    if (r17) goto label_0x43a830;
    r18 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r3, @selector(handleLongPress:));
    r19 = DYMsg(r18, @selector(setMinimumPressDuration:), r3);
    r20 = DYMsg(r18, @selector(setCancelsTouchesInView:), 0);
    r21 = DYMsg(r18, @selector(setDelegate:), r3);
    r22 = DYMsg(v8[0], @selector(addGestureRecognizer:), r18);
    r23 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88ad38, kCFBooleanTrue, 1);
    if ((0 + 1) < r13) goto label_0x43a7a8;
    r24 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r24) goto label_0x43a79c;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x43a870;
    return arg0;

label_0x43a870: ;

label_0x43a760: ;
label_0x43a76c: ;
label_0x43a778: ;
label_0x43a7a8: ;
label_0x43a830: ;
label_0x43a834: ;
label_0x43a84c: ;
label_0x43a85c: ;
    return (DYVal)DYVal();
}

// [0x43a874..0x43a90c] // Refs: DIProfPreviewLongPressHandler, UILongPressGestureRecognizer
DYVal hook_or_fn_0x43a874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x43a900;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88ad30, arg2, arg3);
    if (r1) goto label_0x43a900;
    r2 = DYMsg(objc_getClass("DIProfPreviewLongPressHandler"), @selector(new));
    r3 = DYMsg(r2, @selector(setPreviewView:), arg0);
    r4 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r2, @selector(handleLongPress:));
    r5 = DYMsg(r4, @selector(setMinimumPressDuration:), r2);
    r6 = DYMsg(r4, @selector(setCancelsTouchesInView:), 0);
    r7 = DYMsg(arg0, @selector(addGestureRecognizer:), r4);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88ad30, r2, 1);

label_0x43a900: ;
    return arg0;
}

// [0x43a90c..0x43a910] // GlobalBlock struct @ 0x74c638
DYVal __global_block_invoke_0x43a90c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x43a910(arg0, arg1, arg2, arg3);
}

// [0x43a910..0x43ad24] // Refs: NSMutableSet, UICollectionView
DYVal hook_or_fn_0x43a910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x0, local_0x100, local_0x140, local_0x180, local_0x1c8, local_0x248, local_0x2c8, local_0x348, local_0x3c8, local_0x40, local_0x448, local_0x80;
    DYVal local_0xc0;
    DYVal stack_chk_guard, v29, v8, w1;
    double d0 = 0.0;
    r1 = DYMsg(g_data_0x88fed8, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, (v29 - 0xe8), 16);
    if (!r2) goto label_0x43a99c;

label_0x43a960: ;

label_0x43a964: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x43a974;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x43a974: ;
    r4 = hook_or_fn_0x43ad24(v8[0]);
    if ((0 + 1) < r2) goto label_0x43a964;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, (v29 - 0xe8), 16);
    if (r5) goto label_0x43a960;
    r6 = DYMsg(g_data_0x88fec8, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x448, 16);
    if (!r7) goto label_0x43aa0c;

label_0x43a9d0: ;

label_0x43a9d4: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x43a9e4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x43a9e4: ;
    r9 = hook_or_fn_0x43b104(v8[0]);
    if ((0 + 1) < r7) goto label_0x43a9d4;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x448, 16);
    if (r10) goto label_0x43a9d0;
    r11 = DYMsg(g_data_0x88fed0, @selector(allObjects));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x3c8, 16);
    if (!r12) goto label_0x43aa7c;

label_0x43aa40: ;

label_0x43aa44: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x43aa54;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x43aa54: ;
    r14 = hook_or_fn_0x43b5dc(v8[0]);
    if ((0 + 1) < r12) goto label_0x43aa44;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x3c8, 16);
    if (r15) goto label_0x43aa40;
    r16 = DYMsg(g_data_0x88fee0, @selector(allObjects));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x348, 16);
    if (!r17) goto label_0x43aae4;

label_0x43aab0: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x43aac0;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x438f90((*DYVal(v8))[0]);
    if ((0 + 1) < r17) goto label_0x43aab4;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x348, 16);
    if (r20) goto label_0x43aab0;
    r21 = DYMsg(g_data_0x88fee8, @selector(allObjects));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x2c8, 16);
    if (!r22) goto label_0x43ab4c;

label_0x43ab18: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x43ab28;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = hook_or_fn_0x43a2e4((*DYVal(v8))[0]);
    if ((0 + 1) < r22) goto label_0x43ab1c;
    r25 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x2c8, 16);
    if (r25) goto label_0x43ab18;
    r26 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r27 = DYMsg(g_data_0x88fef0, @selector(allObjects));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x248, 16);
    if (!r28) goto label_0x43ac44;

label_0x43aba0: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x43abb0;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x43abb0: ;
    r30 = hook_or_fn_0x43a574();
    r31 = DYMsg(v8[0], @selector(setHidden:), r30);
    r32 = hook_or_fn_0x43a574(r31, r30);
    r33 = DYMsg(v8[0], @selector(setAlpha:), d0);
    r34 = DYMsg(v8[0], @selector(superview));
    if (!r34) goto label_0x43ac24;

label_0x43abec: ;
    r35 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35);
    if ((r36 & 1)) goto label_0x43ac20;
    r37 = DYMsg(r34, @selector(superview));
    if (!r37) goto label_0x43ac24;
    goto label_0x43abec;
    r38 = DYMsg(r26, @selector(addObject:), r37);
    if ((0 + 1) < r28) goto label_0x43aba4;
    r39 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x248, 16);
    if (r39) goto label_0x43aba0;
    r40 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x1c8, 16);
    if (!r40) goto label_0x43ace8;

label_0x43ac68: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43ac78;
    r41 = DYCallSDK(objc_enumerationMutation, r26);
    r42 = DYMsg((*DYVal(v8))[0], @selector(collectionViewLayout));
    r43 = DYMsg(r42, @selector(invalidateLayout));
    r44 = DYMsg((*DYVal(v8))[0], @selector(performBatchUpdates:completion:), 0, 0);
    if ((0 + 1) < r40) goto label_0x43ac6c;
    goto label_0x43acd4;
    if (w1 != 1) goto label_0x43ad20;
    r45 = DYCallSDK(objc_begin_catch, r44, 0, 0);
    r46 = DYMsg((*DYVal(v8))[0], @selector(setNeedsLayout));
    r47 = DYMsg((*DYVal(v8))[0], @selector(layoutIfNeeded));
    r48 = DYCallSDK(objc_end_catch, r45, 0, 0);
    goto label_0x43aca4;

label_0x43acd4: ;
    r49 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x1c8, 16);
    if (r49) goto label_0x43ac68;
    r50 = hook_or_fn_0x50166c(r26, &local_0x0, &local_0x1c8);
    r51 = hook_or_fn_0x4ff140(r50, &local_0x0, &local_0x1c8);
    r52 = hook_or_fn_0x500dcc(r51, &local_0x0, &local_0x1c8);
    if (stack_chk_guard != v8) goto label_0x43ad10;
    return r26;

label_0x43ad10: ;
    r53 = DYCallSDK(objc_end_catch);
    goto label_0x43ad20;
    r54 = __Unwind_Resume(r53);

label_0x43a99c: ;
label_0x43aa0c: ;
label_0x43aa7c: ;
label_0x43aab4: ;
label_0x43aac0: ;
label_0x43aae4: ;
label_0x43ab1c: ;
label_0x43ab28: ;
label_0x43ab4c: ;
label_0x43aba4: ;
label_0x43ac20: ;
label_0x43ac24: ;
label_0x43ac44: ;
label_0x43ac6c: ;
label_0x43ac78: ;
label_0x43aca4: ;
label_0x43ace8: ;
label_0x43ad20: ;
    return (DYVal)DYVal();
}

// [0x43ad24..0x43b104] // Keys: DYInsProfileHideBannerCover | Refs: NSArray, NSNull, NSNumber, UIColor
DYVal hook_or_fn_0x43ad24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x30, local_0x78, local_0x90;
    DYVal stack_chk_guard, v0, v2, v30, v8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x438eac(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x43b0d8;
    r2 = DYMsg(r1, @selector(isMine));
    if (!r2) goto label_0x43ad70;
    r3 = hook_or_fn_0x45ee74(r2, v30, arg2, arg3);
    if (!(r3 & 1)) goto label_0x43ad78;
    goto label_0x43ad88;

label_0x43ad70: ;
    r4 = hook_or_fn_0x45ee9c();
    goto label_0x43ad84;

label_0x43ad78: ;
    r5 = DKPrefBool(@"DYInsProfileHideBannerCover");

label_0x43ad84: ;

label_0x43ad88: ;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88befa);
    r7 = DYMsg(r6, @selector(boolValue));
    if ((v0 & 1)) goto label_0x43adb0;
    if (!r7) goto label_0x43b0d8;

label_0x43adb0: ;
    if ((v8 & 1)) goto label_0x43adc8;
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88befa, kCFBooleanTrue, 1);

label_0x43adc8: ;
    r9 = hook_or_fn_0x43b84c(arg0, "_bannerBGCoverView");
    r10 = hook_or_fn_0x43b84c(arg0, "_videoMaskView");
    r11 = hook_or_fn_0x43b84c(arg0, "_videoContainerView");
    if (r9) goto label_0x43ae40;
    r12 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x43ae40: ;
    if (r10) goto label_0x43ae64;
    r13 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x43ae64: ;
    if (r11) goto label_0x43ae84;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x43ae84: ;
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 3);
    if (!r11) goto label_0x43b0f0;
    if (!r10) goto label_0x43b0f8;

label_0x43aea8: ;
    if (r9) goto label_0x43aeb8;

label_0x43aeb8: ;
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x90, 16);
    if (!r16) goto label_0x43b050;

label_0x43aedc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43aeec;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x43aeec: ;
    r18 = DYMsg(objc_getClass("UIView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r18);
    if (!(r19 & 1)) goto label_0x43b034;
    r20 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88befb);
    r21 = DYMsg(r20, @selector(boolValue));
    if (!v0) goto label_0x43af9c;
    if ((r21 & 1)) goto label_0x43af90;
    r22 = DYMsg(v8[0], @selector(isHidden));
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r22);
    r24 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88befc, r23, 1);
    r25 = DYMsg(v8[0], @selector(alpha));
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r27 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88befd, r26, 1);
    r28 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88befb, kCFBooleanTrue, 1);
    r29 = DYMsg(v8[0], @selector(setHidden:), 1);
    r30 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    goto label_0x43b030;

label_0x43af9c: ;
    if (!r26) goto label_0x43b030;
    r31 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88befc);
    r32 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88befd);
    if (!r31) goto label_0x43afe8;
    r33 = DYMsg(r31, @selector(boolValue));
    goto label_0x43afec;

label_0x43afe8: ;

label_0x43afec: ;
    r34 = DYMsg(v8[0], @selector(setHidden:), v2);
    if (!r32) goto label_0x43b000;
    r35 = DYMsg(r32, @selector(doubleValue));
    goto label_0x43b004;

label_0x43b000: ;
    r36 = DYMsg(v8[0], @selector(setAlpha:), 1);
    r37 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88befb, 0, 1);
    r38 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88befc, 0, 1);
    r39 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88befd, 0, 1);
    if ((0 + 1) < r16) goto label_0x43aee0;
    r40 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x90, 16);
    if (r40) goto label_0x43aedc;
    if (!v0) goto label_0x43b0ac;
    r41 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r42 = DYMsg(arg0, @selector(traitCollection));
    r43 = DYMsg(r41, @selector(resolvedColorWithTraitCollection:), r42);
    r44 = DYMsg(arg0, @selector(setBackgroundColor:), r43);
    goto label_0x43b0cc;

label_0x43b0ac: ;
    if (!r7) goto label_0x43b0cc;
    r45 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88befa, 0, 1);
    if (stack_chk_guard != r7) goto label_0x43b100;
    return arg0;
    if (r31) goto label_0x43aea8;
    goto label_0x43aea8;

label_0x43b100: ;

label_0x43aee0: ;
label_0x43af90: ;
label_0x43b004: ;
label_0x43b030: ;
label_0x43b034: ;
label_0x43b050: ;
label_0x43b0cc: ;
label_0x43b0d8: ;
label_0x43b0f0: ;
label_0x43b0f8: ;
    return (DYVal)DYVal();
}

// [0x43b104..0x43b5dc] // Refs: DIInsProfileNavOverlay
DYVal hook_or_fn_0x43b104(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal local_0x120, local_0x1a0, local_0x20, local_0x220, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x438eac(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x43b5bc;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (!r3) goto label_0x43b3d4;

label_0x43b180: ;

label_0x43b184: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x43b194;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x43b194: ;
    r5 = DYMsg(objc_getClass("DIInsProfileNavOverlay"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if ((r6 & 1)) goto label_0x43b208;
    r7 = DYMsg(v8[0], @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7, r5);
    r9 = DYMsg(r8, @selector(isEqualToString:), @"AWEProfileNavigationButton");
    if ((r9 & 1)) goto label_0x43b1fc;
    r10 = DYMsg(v8[0], @selector(accessibilityLabel));
    r11 = DYMsg(r10, @selector(containsString:), @"添加好友");
    if (!r11) goto label_0x43b214;
    r12 = DYMsg(r1, @selector(setNativeAddFriendView:), v8[0]);
    if ((0 + 1) < r3) goto label_0x43b184;
    goto label_0x43b3c4;

label_0x43b214: ;
    r13 = DYMsg(r8, @selector(isEqualToString:), @"AWEUserPersonalSearchButton");
    if ((r13 & 1)) goto label_0x43b24c;
    r14 = DYMsg(v8[0], @selector(accessibilityLabel));
    r15 = DYMsg(r14, @selector(containsString:), @"搜索");
    if (!r15) goto label_0x43b258;
    r16 = DYMsg(r1, @selector(setNativeSearchView:), v8[0]);
    goto label_0x43b204;

label_0x43b258: ;
    r17 = DYMsg(r8, @selector(isEqualToString:), @"AWELeftSideBarEntranceView");
    if ((r17 & 1)) goto label_0x43b2c8;
    r18 = DYMsg(v8[0], @selector(accessibilityLabel));
    r19 = DYMsg(r18, @selector(containsString:), @"菜单");
    if (!r19) goto label_0x43b298;
    goto label_0x43b2c8;

label_0x43b298: ;
    r20 = DYMsg(v8[0], @selector(accessibilityLabel));
    r21 = DYMsg(r20, @selector(containsString:), @"侧边栏");
    if (!r21) goto label_0x43b2d8;
    r22 = DYMsg(r1, @selector(setNativeSideBarView:), v8[0]);

label_0x43b2d0: ;
    goto label_0x43b204;
    r23 = DYMsg(v8[0], @selector(frame));
    r24 = DYCallSDK(CGRectGetMinX, r23);
    if (d0 <= 40) goto label_0x43b304;
    r25 = DYMsg(v8[0], @selector(frame));
    r26 = DYCallSDK(CGRectGetWidth, r25);
    if (d0 > 44) goto label_0x43b304;
    r27 = DYMsg(r1, @selector(isMine));
    if (!(r27 & 1)) goto label_0x43b3b8;
    r28 = DYMsg(v8[0], @selector(subviews));
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (!r29) goto label_0x43b3a4;

label_0x43b330: ;

label_0x43b334: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4046000000000000)))) goto label_0x43b344;
    r30 = DYCallSDK(objc_enumerationMutation, r28);

label_0x43b344: ;
    r31 = DYMsg(v8[0], @selector(class));
    r32 = DYCallSDK(NSStringFromClass, r31);
    r33 = DYMsg(r32, @selector(isEqualToString:), @"AWELeftSideBarEntranceView");
    if (!r33) goto label_0x43b374;
    r34 = DYMsg(r1, @selector(setNativeSideBarView:), v8[0]);
    goto label_0x43b388;

label_0x43b374: ;
    r35 = DYMsg(r32, @selector(isEqualToString:), @"AWEUserPersonalSearchButton");
    if (!r35) goto label_0x43b388;
    r36 = DYMsg(r1, @selector(setNativeSearchView:), v8[0]);
    if ((0 + 1) < r29) goto label_0x43b334;
    r37 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (r37) goto label_0x43b330;
    goto label_0x43b204;
    r38 = DYMsg(r1, @selector(setNativeBackView:), r28);
    goto label_0x43b2d0;
    r39 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (r39) goto label_0x43b180;
    r40 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bca0, &local_0xe0, (v29 - 0x100));
    r41 = hook_or_fn_0x439c60(r1, 0x88bca0, &local_0xe0, (v29 - 0x100));
    if (!(r41 & 1)) goto label_0x43b51c;
    r42 = DYMsg(arg0, @selector(subviews));
    r43 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (!r43) goto label_0x43b464;

label_0x43b42c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43b43c;
    r44 = DYCallSDK(objc_enumerationMutation, r42);
    if ((*DYVal(v8))[0] == r40) goto label_0x43b44c;
    r45 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r43) goto label_0x43b430;
    r46 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (r46) goto label_0x43b42c;
    if (r40) goto label_0x43b498;
    r47 = DYMsg(arg0, @selector(bounds));
    r48 = DYMsg(DYMsg(objc_getClass("DIInsProfileNavOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    r49 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bca0, r48, 1);

label_0x43b498: ;
    r50 = DYMsg(r48, @selector(superview));
    if (r50 == arg0) goto label_0x43b4bc;
    r51 = DYMsg(arg0, @selector(addSubview:), r48);

label_0x43b4bc: ;
    r52 = DYMsg(arg0, @selector(subviews));
    r53 = DYMsg(r52, @selector(lastObject));
    if (r53 == r48) goto label_0x43b4f4;
    r54 = DYMsg(arg0, @selector(bringSubviewToFront:), r48);
    r55 = DYMsg(r48, @selector(frame));
    r56 = DYMsg(arg0, @selector(bounds));
    r57 = DYCallSDK(CGRectEqualToRect, r56, r48);
    if ((r57 & 1)) goto label_0x43b510;
    r58 = DYMsg(arg0, @selector(bounds));
    r59 = DYMsg(r48, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r60 = DYMsg(r48, @selector(refreshWithBridge:), r1);
    goto label_0x43b5b8;

label_0x43b51c: ;
    if (!r48) goto label_0x43b534;
    r61 = DYMsg(r48, @selector(removeFromSuperview));
    r62 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bca0, 0, 1);
    r63 = DYMsg(arg0, @selector(subviews));
    r64 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (!r64) goto label_0x43b5b4;

label_0x43b564: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43b574;
    r65 = DYCallSDK(objc_enumerationMutation, r63);

label_0x43b574: ;
    r66 = DYMsg(v8[0], @selector(setAlpha:), 1);
    r67 = hook_or_fn_0x42cb80(v8[0], @"AWEUserHomeShakeButton");
    if (!r67) goto label_0x43b59c;
    r68 = DYMsg(r1, @selector(isMine));
    r69 = hook_or_fn_0x43b820(r68, @"AWEUserHomeShakeButton");
    if (!r69) goto label_0x43b59c;
    r70 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r64) goto label_0x43b568;
    r71 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (r71) goto label_0x43b564;
    if (stack_chk_guard != v8) goto label_0x43b5d8;
    return arg0;

label_0x43b5d8: ;

label_0x43b1fc: ;
label_0x43b204: ;
label_0x43b208: ;
label_0x43b24c: ;
label_0x43b2c8: ;
label_0x43b2d8: ;
label_0x43b304: ;
label_0x43b388: ;
label_0x43b3a4: ;
label_0x43b3b8: ;
label_0x43b3c4: ;
label_0x43b3d4: ;
label_0x43b430: ;
label_0x43b43c: ;
label_0x43b44c: ;
label_0x43b464: ;
label_0x43b4f4: ;
label_0x43b510: ;
label_0x43b534: ;
label_0x43b568: ;
label_0x43b59c: ;
label_0x43b5b4: ;
label_0x43b5b8: ;
label_0x43b5bc: ;
    return (DYVal)DYVal();
}

// [0x43b5dc..0x43b820] // Refs: DIInsProfileHeaderCardView, UIColor
DYVal hook_or_fn_0x43b5dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x438eac(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x43b800;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bca1, arg2, arg3);
    r3 = hook_or_fn_0x439c60(r1, 0x88bca1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x43b77c;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x42b190);
    r5 = DYMsg(arg0, @selector(traitCollection));
    r6 = DYMsg(r4, @selector(resolvedColorWithTraitCollection:), r5);
    r7 = DYMsg(arg0, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(arg0, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r9) goto label_0x43b6d4;

label_0x43b69c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x43b6ac;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    if ((*DYVal(v8))[0] == r2) goto label_0x43b6bc;
    r11 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r9) goto label_0x43b6a0;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r12) goto label_0x43b69c;
    if (r2) goto label_0x43b700;
    r13 = DYMsg(arg0, @selector(bounds));
    r14 = DYMsg(DYMsg(objc_getClass("DIInsProfileHeaderCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bca1, r14, 1);

label_0x43b700: ;
    r16 = DYMsg(r14, @selector(superview));
    if (r16 == arg0) goto label_0x43b720;
    r17 = DYMsg(arg0, @selector(addSubview:), r14);

label_0x43b720: ;
    r18 = DYMsg(arg0, @selector(subviews));
    r19 = DYMsg(r18, @selector(lastObject));
    if (r19 == r14) goto label_0x43b754;
    r20 = DYMsg(arg0, @selector(bringSubviewToFront:), r14);
    r21 = DYMsg(r14, @selector(frame));
    r22 = DYMsg(arg0, @selector(bounds));
    r23 = DYCallSDK(CGRectEqualToRect, r22, r14);
    if ((r23 & 1)) goto label_0x43b770;
    r24 = DYMsg(arg0, @selector(bounds));
    r25 = DYMsg(r14, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r26 = DYMsg(r14, @selector(refreshWithBridge:), r1);
    goto label_0x43b7fc;

label_0x43b77c: ;
    if (!r14) goto label_0x43b790;
    r27 = DYMsg(r14, @selector(removeFromSuperview));
    r28 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bca1, 0, 1);
    r29 = DYMsg(arg0, @selector(subviews));
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf8), 16);
    if (!r30) goto label_0x43b7f8;

label_0x43b7b8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43b7c8;
    r31 = DYCallSDK(objc_enumerationMutation, r29);
    r32 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d8) goto label_0x43b7dc;
    r33 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 1);
    if ((0 + 1) < r30) goto label_0x43b7bc;
    r34 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf8), 16);
    if (r34) goto label_0x43b7b8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x43b81c;
    return arg0;

label_0x43b81c: ;

label_0x43b6a0: ;
label_0x43b6ac: ;
label_0x43b6bc: ;
label_0x43b6d4: ;
label_0x43b754: ;
label_0x43b770: ;
label_0x43b790: ;
label_0x43b7bc: ;
label_0x43b7c8: ;
label_0x43b7dc: ;
label_0x43b7f8: ;
label_0x43b7fc: ;
label_0x43b800: ;
    return (DYVal)DYVal();
}

// [0x43b820..0x43b84c] // Keys: DYInsProfileHideShake
DYVal hook_or_fn_0x43b820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x43b83c;
    r1 = hook_or_fn_0x45ee74(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x43b840;
    return 1;

label_0x43b83c: ;
    return hook_or_fn_0x45ee9c();

label_0x43b840: ;
    return DKPrefBool(@"DYInsProfileHideShake");
}

// [0x43b84c..0x43b8c4] // Refs: UIView
DYVal hook_or_fn_0x43b84c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x43b8b4;
    if (!arg1) goto label_0x43b8b4;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceVariable, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x43b8b0;
    r3 = DYCallSDK(object_getIvar, arg0, r2, arg2, arg3);
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    goto label_0x43b8b4;

label_0x43b8b0: ;
    return 0;

label_0x43b8b4: ;
    return (DYVal)DYVal();
}

// [0x43b8c4..0x43ba40] // Refs: NSArray, NSDictionary, NSSet
DYVal hook_or_fn_0x43b8c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    if (!arg1) goto label_0x43ba28;
    r1 = hook_or_fn_0x42c810(arg1, @"subControllerManager", v30, arg3);
    if (!r1) goto label_0x43b920;
    r2 = hook_or_fn_0x42c810(r1, @"subControllers", v30, arg3);
    goto label_0x43b924;

label_0x43b920: ;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, 0, r3);
    if (!(r4 & 1)) goto label_0x43b94c;
    r5 = DYMsg(0, @selector(allValues));

label_0x43b944: ;
    goto label_0x43b990;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, 0, r6);
    if (!(r7 & 1)) goto label_0x43b964;
    goto label_0x43b990;

label_0x43b964: ;
    r8 = DYMsg(objc_getClass("NSSet"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, 0, r8);
    if (!(r9 & 1)) goto label_0x43b98c;
    r10 = DYMsg(0, @selector(allObjects));
    goto label_0x43b944;

label_0x43b98c: ;
    r11 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r11) goto label_0x43ba18;

label_0x43b9b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43b9c0;
    r12 = DYCallSDK(objc_enumerationMutation, 0);
    r13 = DYMsg((*DYVal(v8))[0], @selector(class));
    r14 = DYCallSDK(NSStringFromClass, r13);
    r15 = DYMsg(r14, @selector(isEqualToString:), @"AWEProfileAvatarStoryColorRingController");
    if (!r15) goto label_0x43b9ec;
    r16 = DYMsg(arg0, @selector(setStoryRingCtrl:), (*DYVal(v8))[0]);
    goto label_0x43ba00;
    r17 = DYMsg(r14, @selector(isEqualToString:), @"AWEProfileAvatarLiveController");
    if (!r17) goto label_0x43ba00;
    r18 = DYMsg(arg0, @selector(setLiveCtrl:), (*DYVal(v8))[0]);
    if ((0 + 1) < r11) goto label_0x43b9b4;
    r19 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r19) goto label_0x43b9b0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x43ba3c;
    return arg0;

label_0x43ba3c: ;

label_0x43b924: ;
label_0x43b94c: ;
label_0x43b990: ;
label_0x43b9b4: ;
label_0x43b9c0: ;
label_0x43b9ec: ;
label_0x43ba00: ;
label_0x43ba18: ;
label_0x43ba28: ;
    return (DYVal)DYVal();
}

// [0x43ba40..0x43ba44] // GlobalBlock struct @ 0x74c618
DYVal __global_block_invoke_0x43ba40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x43a910(arg0, arg1, arg2, arg3);
}

// [0x43ba44..0x43bac0]
DYVal hook_or_fn_0x43ba44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg1) goto label_0x43ba78;
    r1 = hook_or_fn_0x438eac(arg1, arg1, arg2, arg3);
    if (r1) goto label_0x43baac;
    r2 = hook_or_fn_0x42c810(arg0, @"profileContext", arg2, arg3);
    r3 = hook_or_fn_0x43a2a4(r2, @"profileContext", arg2, arg3);
    if (!r3) goto label_0x43baa0;
    goto label_0x43baa8;
    return (*DYVal(0x88ff00));

label_0x43ba78: ;
label_0x43baa0: ;
label_0x43baa8: ;
label_0x43baac: ;
    return (DYVal)DYVal();
}

// [0x43bac0..0x43bac4] // GlobalBlock struct @ 0x74c5f8
DYVal __global_block_invoke_0x43bac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x43a910(arg0, arg1, arg2, arg3);
}

// [0x43bac4..0x43bac8] // GlobalBlock struct @ 0x74c5d8
DYVal __global_block_invoke_0x43bac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x43a910(arg0, arg1, arg2, arg3);
}

// [0x43bac8..0x43bacc] // GlobalBlock struct @ 0x74c5b8
DYVal __global_block_invoke_0x43bac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x43a910(arg0, arg1, arg2, arg3);
}

// [0x43bacc..0x43bb18]
DYVal hook_or_fn_0x43bacc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = DKMakeSwitchSettingItem(v8, arg1, 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x43bb18, 0, arg3);
    return r1;
}

// [0x43bb18..0x43bb30] // GlobalBlock struct @ 0x74c3b8
DYVal __global_block_invoke_0x43bb18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x43bb30, arg2, arg3);
}

// [0x43bb30..0x43bb34] // GlobalBlock struct @ 0x74c3d8
DYVal __global_block_invoke_0x43bb30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x43a910(arg0, arg1, arg2, arg3);
}

// [0x43d300..0x43d328]
DYVal hook_or_fn_0x43d300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8901d8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43dc9c(arg0, arg1, arg2, arg3);
}

// [0x43d328..0x43d360]
DYVal hook_or_fn_0x43d328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8901e0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45cc94(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x43d358;
    return hook_or_fn_0x43dc9c(arg0, arg1, arg2, arg3);

label_0x43d358: ;
    return v0;
}

// [0x43d360..0x43d398]
DYVal hook_or_fn_0x43d360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8901e8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45cc94(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x43d390;
    return hook_or_fn_0x43dc9c(arg0, arg1, arg2, arg3);

label_0x43d390: ;
    return v0;
}

// [0x43d398..0x43d3d0]
DYVal hook_or_fn_0x43d398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8901f0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45cc94(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x43d3c8;
    return hook_or_fn_0x43dc9c(arg0, arg1, arg2, arg3);

label_0x43d3c8: ;
    return v0;
}

// [0x43d3d0..0x43d408]
DYVal hook_or_fn_0x43d3d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8901f8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45cc94(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x43d400;
    return hook_or_fn_0x43dc9c(arg0, arg1, arg2, arg3);

label_0x43d400: ;
    return v0;
}

// [0x43d408..0x43d444]
DYVal hook_or_fn_0x43d408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg2) goto label_0x43d42c;
    r1 = hook_or_fn_0x45cc94(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x43d42c;

label_0x43d42c: ;
    return (g_data_0x890200)(arg0, arg1, 0, g_data_0x890200);
}

// [0x43d444..0x43d47c]
DYVal hook_or_fn_0x43d444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890208)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45cc94(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x43d474;
    return hook_or_fn_0x43dc9c(arg0, arg1, arg2, arg3);

label_0x43d474: ;
    return v0;
}

// [0x43d47c..0x43d4a4]
DYVal hook_or_fn_0x43d47c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890218)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43d664(arg0, arg1, arg2, arg3);
}

// [0x43d4a4..0x43d4cc]
DYVal hook_or_fn_0x43d4a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890220)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43d664(arg0, arg1, arg2, arg3);
}

// [0x43d4cc..0x43d4f4]
DYVal hook_or_fn_0x43d4cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890228)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43d664(arg0, arg1, arg2, arg3);
}

// [0x43d4f4..0x43d51c]
DYVal hook_or_fn_0x43d4f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890230)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x43d664(arg0, arg1, arg2, arg3);
}

// [0x43d51c..0x43d550]
DYVal hook_or_fn_0x43d51c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x890238)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x43d664(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x46a48c(1, arg1, arg2, arg3);
}

// [0x43d550..0x43d5e4]
DYVal hook_or_fn_0x43d550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d8 = 0.0;
    r1 = (g_data_0x890240)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x43d594;
    r3 = DYMsg(arg0, @selector(isHidden));
    if (!(r3 & 1)) goto label_0x43d5b8;

label_0x43d598: ;
    r4 = DYMsg(arg0, @selector(window));
    if (r4) goto label_0x43d5d8;
    goto label_0x43d5d4;
    r5 = DYMsg(arg0, @selector(alpha));
    if (d8 <= 0.05) goto label_0x43d598;

label_0x43d5d4: ;
    r6 = hook_or_fn_0x46a48c();

label_0x43d5d8: ;
    return arg0;

label_0x43d594: ;
label_0x43d5b8: ;
    return (DYVal)DYVal();
}

// [0x43d5e4..0x43d604]
DYVal hook_or_fn_0x43d5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890248)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x46a48c(0, arg1, arg2, arg3);
}

// [0x43d604..0x43d664]
DYVal hook_or_fn_0x43d604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890250)(arg0, arg1, arg2, arg3);
    if (!(arg2 & 1)) goto label_0x43d634;
    goto label_0x43d64c;

label_0x43d634: ;
    r2 = DYMsg(arg0, @selector(window));

label_0x43d64c: ;
    r3 = hook_or_fn_0x46a48c();
    if ((arg2 & 1)) goto label_0x43d658;

label_0x43d658: ;
    return arg0;
}

// [0x43d664..0x43dc00] // Keys: DYInsSpeedLockGlass, DYInsSpeedLockGlassClear | Refs: NSHashTable, NSNumber, NSUserDefaults, UICornerConfiguration
DYVal hook_or_fn_0x43d664(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8, w1;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x43dbb4;
    if (g_data_0x8901c8) goto label_0x43d6b0;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8901c8 = r1;
    r2 = DYMsg(g_data_0x8901c8, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x3812a4(r2, v30, arg0, arg3);
    if (!r3) goto label_0x43d6e8;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(boolForKey:), @"DYInsSpeedLockGlass");
    goto label_0x43d6ec;

label_0x43d6e8: ;

label_0x43d6ec: ;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf03);
    r7 = DYMsg(arg0, @selector(valueForKey:), @"bottomBlackView");

label_0x43d724: ;
    r8 = DYMsg(arg0, @selector(valueForKey:), @"bottomBackGroundView");

label_0x43d740: ;
    r9 = DYMsg(arg0, @selector(valueForKey:), @"foldableBottomTextBackgroundView");
    if (!(0 & 1)) goto label_0x43db74;

label_0x43d760: ;
    if (!r7) goto label_0x43d76c;
    r10 = DYMsg(r7, @selector(setAlpha:), 0.0);

label_0x43d76c: ;
    if (!r8) goto label_0x43d774;
    r11 = DYMsg(r8, @selector(setAlpha:), 0.0);

label_0x43d774: ;
    if (!r9) goto label_0x43d77c;
    r12 = DYMsg(r9, @selector(setAlpha:), 0.0);
    r13 = DYMsg(@[@"downLockArrowView", @"bottomTextView", @"bottomSpeedTextView", @"bottomArrowView", @"drageToPureModeTextView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r13) goto label_0x43d8c4;

label_0x43d7c4: ;
    if ((*DYVal(v8)) == DYVal(CGRectNull)) goto label_0x43d7d4;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"downLockArrowView", @"bottomTextView", @"bottomSpeedTextView", @"bottomArrowView", @"drageToPureModeTextView"]);
    r15 = DYMsg(arg0, @selector(valueForKey:), (*DYVal(v8))[0]);

label_0x43d7ec: ;
    r16 = DYMsg(objc_getClass("UIView"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x43d88c;
    r18 = DYMsg(r15, @selector(isHidden));
    if ((r18 & 1)) goto label_0x43d88c;
    r19 = DYMsg(r15, @selector(alpha));
    if (d0 > d9) goto label_0x43d88c;
    r20 = DYMsg(r15, @selector(frame));
    r21 = DYCallSDK(CGRectGetWidth, r20, r16);
    if (d0 > d10) goto label_0x43d88c;
    r22 = DYCallSDK(CGRectGetHeight, r21, r16);
    if (d0 > d10) goto label_0x43d88c;
    r23 = DYCallSDK(CGRectGetMinY, r22, r16);
    r24 = DYMsg(arg0, @selector(bounds));
    r25 = DYCallSDK(CGRectGetHeight, r24, r16);
    if (d8 > (d0 * 0.5)) goto label_0x43d88c;
    r26 = DYCallSDK(CGRectIsNull, r25, r16);
    if (!(r26 & 1)) goto label_0x43d874;
    goto label_0x43d88c;
    r27 = DYCallSDK(CGRectUnion, r26, r16);
    if ((0 + 1) < r13) goto label_0x43d7c8;
    goto label_0x43d8b4;
    if (r16 != 1) goto label_0x43dbfc;
    r28 = DYCallSDK(objc_begin_catch, r15, r16);
    r29 = DYCallSDK(objc_end_catch, r28, r16);
    goto label_0x43d7ec;
    r30 = DYMsg(@[@"downLockArrowView", @"bottomTextView", @"bottomSpeedTextView", @"bottomArrowView", @"drageToPureModeTextView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r30) goto label_0x43d7c4;
    r31 = DYCallSDK(CGRectIsNull, r30, r16, &local_0x20, &local_0x60);
    if (!r31) goto label_0x43d8dc;
    if (!r6) goto label_0x43dba4;
    r32 = DYMsg(r6, @selector(setHidden:), 1);
    goto label_0x43dba4;
    r33 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r34 = DYMsg(r33, @selector(boolForKey:), @"DYInsSpeedLockGlassClear");
    if (!r6) goto label_0x43d9a8;
    r35 = DYCallSDK(objc_getAssociatedObject, r6, 0x88bf04, @"DYInsSpeedLockGlassClear", &local_0x60);
    r36 = DYMsg(r35, @selector(boolValue));
    if (r34 == r36) goto label_0x43d980;
    r37 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r34);
    r38 = DYCallSDK(objc_setAssociatedObject, r6, 0x88bf04, r37, 1);
    r39 = hook_or_fn_0x43dc00(r34, 0x88bf04, r37, 1);
    r40 = DYMsg(r6, @selector(setEffect:), r39);
    r41 = hook_or_fn_0x02b0e4(r39, 0x88bf04, r39, 1);
    if ((r41 & 1)) goto label_0x43d980;
    r42 = hook_or_fn_0x45f55c(r6, 1, r34, 1);

label_0x43d980: ;
    r43 = DYMsg(r6, @selector(superview));
    if (((r43 == arg0) & 1)) goto label_0x43da28;
    r44 = DYMsg(arg0, @selector(insertSubview:atIndex:), r6, 0);
    goto label_0x43da30;

label_0x43d9a8: ;
    r45 = hook_or_fn_0x43dc00(r34);
    r46 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r45);
    r47 = DYMsg(r46, @selector(setUserInteractionEnabled:), 0);
    r48 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf03, r46, 1);
    r49 = DYMsg((r43 == arg0)[0xba0], @selector(numberWithBool:), r34);
    r50 = DYCallSDK(objc_setAssociatedObject, r46, 0x88bf04, r49, 1);
    r51 = DYMsg(arg0, @selector(insertSubview:atIndex:), r46, 0);
    r52 = hook_or_fn_0x02b0e4(r51, 0x88bf04, r46, 0);
    if ((r52 & 1)) goto label_0x43da30;
    r53 = hook_or_fn_0x45f55c(r46, 1, r34, 0);
    goto label_0x43da30;
    r54 = DYMsg(arg0, @selector(sendSubviewToBack:), r46);

label_0x43da30: ;
    r55 = DYCallSDK(CGRectInset);
    r56 = DYMsg(arg0, @selector(bounds));
    r57 = DYCallSDK(CGRectGetWidth, r56);
    r58 = DYMsg(arg0, @selector(bounds));
    r59 = DYCallSDK(CGRectGetWidth, r58);
    if (!(d10 > d11)) goto label_0x43daa0;
    goto label_0x43dab0;

label_0x43daa0: ;
    r60 = DYMsg(r46, @selector(setHidden:), 0);
    r61 = DYMsg(r46, @selector(setFrame:), CGRectMake(((d0 - d10) * 0.5), 0.5, d2, d3));
    r62 = hook_or_fn_0x038560(r61, 26, 0, 0);
    if (!r62) goto label_0x43db0c;
    r63 = hook_or_fn_0x02b0e4(r62, 26, 0, 0);
    if (!r63) goto label_0x43db34;
    r64 = DYMsg(r46, @selector(setOverrideUserInterfaceStyle:), ((r34 != 0) ? DYVal(0 ) : DYVal(2)));
    r65 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(capsuleConfiguration));
    r66 = DYMsg(r46, @selector(setCornerConfiguration:), r65);
    goto label_0x43dba4;

label_0x43db0c: ;
    r67 = DYMsg(r46, @selector(layer));
    r68 = DYMsg(r67, @selector(setCornerRadius:), d0);
    r69 = DYMsg(r46, @selector(setClipsToBounds:), 1);
    r70 = hook_or_fn_0x45f670(r46, 1);
    goto label_0x43dba4;

label_0x43db34: ;
    r71 = DYMsg(r46, @selector(layer));
    r72 = DYMsg(r71, @selector(setCornerRadius:), d0);
    r73 = DYMsg(r46, @selector(setClipsToBounds:), 1);
    r74 = hook_or_fn_0x45f670(r46, 1);
    goto label_0x43dba4;
    if (w1 != 1) goto label_0x43dbfc;
    r75 = DYCallSDK(objc_begin_catch, r74, 1);
    r76 = DYCallSDK(objc_end_catch, r75, 1);
    if ((r71 & 1)) goto label_0x43d760;

label_0x43db74: ;
    if (!r46) goto label_0x43db88;
    r77 = DYMsg(r46, @selector(removeFromSuperview));
    r78 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf03, 0, 1);

label_0x43db88: ;
    if (!r7) goto label_0x43db94;
    r79 = DYMsg(r7, @selector(setAlpha:), 1);

label_0x43db94: ;
    if (!r8) goto label_0x43db9c;
    r80 = DYMsg(r8, @selector(setAlpha:), 1);

label_0x43db9c: ;
    if (!0) goto label_0x43dba4;
    r81 = DYMsg(0, @selector(setAlpha:), 1);
    if (stack_chk_guard != v8) goto label_0x43dbc8;
    return arg0;

label_0x43dbc8: ;
    if (w1 != 1) goto label_0x43dbfc;
    r82 = DYCallSDK(objc_begin_catch);
    r83 = DYCallSDK(objc_end_catch, r82);
    goto label_0x43d740;
    if (w1 != 1) goto label_0x43dbfc;
    r84 = DYCallSDK(objc_begin_catch, r83);
    r85 = DYCallSDK(objc_end_catch, r84);
    goto label_0x43d724;

label_0x43dbfc: ;
    r86 = __Unwind_Resume();

label_0x43d6b0: ;
label_0x43d77c: ;
label_0x43d7c8: ;
label_0x43d7d4: ;
label_0x43d874: ;
label_0x43d88c: ;
label_0x43d8b4: ;
label_0x43d8c4: ;
label_0x43d8dc: ;
label_0x43da28: ;
label_0x43dab0: ;
label_0x43dba4: ;
label_0x43dbb4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsCustomProgressOverlayView

@implementation DIInsCustomProgressOverlayView

// [0x43bb34..0x43bf2c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x18;
    DYVal stack_chk_guard, v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCustomProgressOverlayView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x43bf14;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r6 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_bgLayer = r6;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_bgLayer, @selector(setFillColor:), r8);
    r10 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_bgLayer, @selector(setLineCap:), DYVal(kCALineCapRound));
    r11 = DYMsg(r1, @selector(layer));
    r12 = DYMsg(r11, @selector(addSublayer:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_bgLayer);
    r13 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer = r13;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer, @selector(setFillColor:), r15);
    r17 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer, @selector(setLineCap:), DYVal(kCALineCapRound));
    r18 = DYMsg(r1, @selector(layer));
    r19 = DYMsg(r18, @selector(addSublayer:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer);
    r20 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradLayer = r20;
    r21 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradLayer, @selector(setStartPoint:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer);
    r22 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradLayer, @selector(setEndPoint:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer, v3, v4, v5);
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer, v3, v4, v5);
    r26 = DYMsg(r25, @selector(CGColor));
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer, v3, v4, v5);
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_playedLayer, v3, v4, v5);
    r30 = DYMsg(r29, @selector(CGColor));
    r31 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    r32 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradLayer, @selector(setColors:), r31);
    r33 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradMaskLayer = r33;
    r34 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradMaskLayer, @selector(setFillColor:), r35);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradMaskLayer, @selector(setStrokeColor:), r38);
    r40 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradMaskLayer, @selector(setLineCap:), DYVal(kCALineCapRound));
    r41 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradLayer, @selector(setMask:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradMaskLayer);
    r42 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradLayer, @selector(setHidden:), 1);
    r43 = DYMsg(r1, @selector(layer));
    r44 = DYMsg(r43, @selector(addSublayer:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradLayer);
    r45 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbGlowLayer = r45;
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_gradLayer, 4);
    r47 = DYMsg(r46, @selector(CGColor));
    r48 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbGlowLayer, @selector(setBackgroundColor:), r47);
    r49 = DYMsg(r1, @selector(layer));
    r50 = DYMsg(r49, @selector(addSublayer:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbGlowLayer);
    r51 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbDotLayer = r51;
    r52 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r53 = DYMsg(r52, @selector(CGColor));
    r54 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbDotLayer, @selector(setBackgroundColor:), r53);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r56 = DYMsg(r55, @selector(CGColor));
    r57 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbDotLayer, @selector(setShadowColor:), r56);
    r58 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbDotLayer, @selector(setShadowOpacity:), r56);
    r59 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbDotLayer, @selector(setShadowRadius:), r56);
    r60 = DYMsg(((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbDotLayer, @selector(setShadowOffset:), r56);
    r61 = DYMsg(r1, @selector(layer));
    r62 = DYMsg(r61, @selector(addSublayer:), ((DIInsCustomProgressOverlayView *)(id)DYVal(r1))->_thumbDotLayer);
    if (stack_chk_guard != stack_chk_guard) goto label_0x43bf28;
    return r1;

label_0x43bf28: ;

label_0x43bf14: ;
    return (id)DYVal();
}

// [0x43bf2c..0x43bf70]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self->_displayLink, @selector(invalidate));
    self->_displayLink = 0;
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCustomProgressOverlayView")), @selector(dealloc));
    return;
}

// [0x43bf70..0x43bfc0]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCustomProgressOverlayView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(syncDisplayLinkState));
    r3 = DYMsg(self, @selector(window));
    if (!r3) goto label_0x43bfb8;
    r4 = DYMsg(self, @selector(redrawAll));

label_0x43bfb8: ;
    return;
}

// [0x43bfc0..0x43bff0]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCustomProgressOverlayView")), @selector(setHidden:), hidden);
    r2 = DYMsg(self, @selector(syncDisplayLinkState));
    return;
}

// [0x43bff0..0x43c02c]
- (void)setStyleMode:(NSInteger)styleMode {
    DYVal r1;
    DYVal v0, v2, v8;
    if (self->_styleMode != styleMode) goto label_0x43c008;
    return;

label_0x43c008: ;
    v0[v8] = v2;
    r1 = DYMsg(v0, @selector(syncDisplayLinkState));
    DYMsg(v0, @selector(redrawAll));
    return;
}

// [0x43c02c..0x43c070]
- (void)setProgress:(double)progress {
    DYVal v0, v8;
    double d0 = 0.0;
    if (self->_progress <= 0.0005) goto label_0x43c068;
    return;

label_0x43c068: ;
    v0[v8] = d0;
    DYMsg(v0, @selector(redrawAll));
    return;
}

// [0x43c070..0x43c1a8]
- (void)syncDisplayLinkState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x43c128;
    r2 = DYMsg(self, @selector(isHidden));
    if ((r2 & 1)) goto label_0x43c128;
    r3 = DYMsg(self, @selector(alpha));
    if (d0 <= 0.02) goto label_0x43c128;
    r4 = DYMsg(self, @selector(styleMode));
    if (r4 == 1) goto label_0x43c0cc;
    r5 = DYMsg(self, @selector(styleMode));
    if (r5 != 4) goto label_0x43c15c;

label_0x43c0d0: ;
    if (self->_displayLink) goto label_0x43c154;
    r6 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), self, @selector(onTick:));
    self->_displayLink = r6;
    r7 = hook_or_fn_0x038560(self->_displayLink, 15, 0, 0);
    if (!r7) goto label_0x43c170;
    r8 = DYCallSDK(CAFrameRateRangeMake, r7, 15, 0, 0);
    r9 = DYMsg(self->_displayLink, @selector(setPreferredFrameRateRange:), 0);
    goto label_0x43c17c;

label_0x43c12c: ;
    if (!self->_displayLink) goto label_0x43c154;
    r10 = DYMsg(self->_displayLink, @selector(invalidate));
    self->_displayLink = 0;

label_0x43c148: ;
    return;

label_0x43c154: ;
    return;
    r11 = DYMsg(self, @selector(styleMode));
    if (r11 == 5) goto label_0x43c0d0;
    goto label_0x43c12c;

label_0x43c170: ;
    r12 = DYMsg(self[self->_displayLink], @selector(setPreferredFramesPerSecond:), 30);

label_0x43c17c: ;
    r13 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r14 = DYMsg(self[self->_displayLink], @selector(addToRunLoop:forMode:), r13, DYVal(NSRunLoopCommonModes));
    goto label_0x43c148;

label_0x43c0cc: ;
label_0x43c128: ;
label_0x43c15c: ;
    return;
}

// [0x43c1a8..0x43c254]
- (void)onTick:(id)onTick {
    DYVal r1, r2, r3, r4, r5, r6;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x43c1e0;
    r2 = DYMsg(self, @selector(isHidden));
    if (!(r2 & 1)) goto label_0x43c1f8;

label_0x43c1e4: ;
    r3 = DYMsg(self, @selector(syncDisplayLinkState));

label_0x43c1ec: ;
    return;
    r4 = DYMsg(self, @selector(alpha));
    if (d8 > 0.02) goto label_0x43c1e4;
    r5 = DYMsg(onTick, @selector(duration));
    self->_phase = 0.02;
    r6 = DYMsg(self, @selector(redrawAll));
    goto label_0x43c1ec;

label_0x43c1e0: ;
label_0x43c1f8: ;
    return;
}

// [0x43c254..0x43c284]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsCustomProgressOverlayView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(redrawAll));
    return;
}

// [0x43c284..0x43d090]
- (void)redrawAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245;
    DYVal v0, v2, v3, v30;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30);
    if (d9 <= 12) goto label_0x43c2cc;
    return;

label_0x43c2cc: ;
    r5 = DYMsg(self, @selector(progress));
    r6 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r7 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r8 = DYMsg(self, @selector(bounds));
    r9 = DYMsg(self->_bgLayer, @selector(setFrame:), CGRectMake((d9 + -8), 0.5, d2, d3));
    r10 = DYMsg(self, @selector(bounds));
    r11 = DYMsg(self->_playedLayer, @selector(setFrame:), CGRectMake((d9 + -8), 0.5, d2, d3));
    r12 = DYMsg(self, @selector(bounds));
    r13 = DYMsg(self->_gradLayer, @selector(setFrame:), CGRectMake((d9 + -8), 0.5, d2, d3));
    r14 = DYMsg(self, @selector(bounds));
    r15 = DYMsg(self->_gradMaskLayer, @selector(setFrame:), CGRectMake((d9 + -8), 0.5, d2, d3));
    r16 = DYMsg(self, @selector(styleMode));
    if (r16 != 1) goto label_0x43c490;
    r17 = DYMsg(self->_gradLayer, @selector(setHidden:), 1);
    r18 = DYMsg(self->_playedLayer, @selector(setHidden:), 0);
    r19 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r20 = DYMsg(r19, @selector(moveToPoint:), 0);
    r21 = DYMsg(r19, @selector(addLineToPoint:), 0);
    r22 = DYMsg(r19, @selector(CGPath));
    r23 = DYMsg(self->_bgLayer, @selector(setPath:), r22);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r22, v3);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(self->_bgLayer, @selector(setStrokeColor:), r25);
    r27 = DYMsg(self->_bgLayer, @selector(setLineWidth:), r25);
    r28 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r29 = DYMsg(self, @selector(dragging));
    r30 = DYCallSDK(sin, r29, r25);
    r31 = DYMsg(r28, @selector(moveToPoint:), r25);

label_0x43c438: ;
    if (d13 > d11) goto label_0x43c5b4;
    r32 = DYCallSDK(sin);
    r33 = DYMsg(r28, @selector(addLineToPoint:), v2);
    goto label_0x43c438;
    r34 = DYMsg(self, @selector(styleMode));
    if (r34 != 2) goto label_0x43c6dc;
    r35 = DYMsg(self->_playedLayer, @selector(setHidden:), 1);
    r36 = DYMsg(self[r19], @selector(setHidden:), 0);
    r37 = DYMsg(self, @selector(dragging));
    r38 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r39 = DYMsg(r38, @selector(moveToPoint:), 0);
    r40 = DYMsg(r38, @selector(addLineToPoint:), 0);
    r41 = DYMsg(r38, @selector(CGPath));
    r42 = DYMsg(self->_bgLayer, @selector(setPath:), r41);
    r43 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r41, v3);
    r44 = DYMsg(r43, @selector(CGColor));
    r45 = DYMsg(self->_bgLayer, @selector(setStrokeColor:), r44);
    r46 = DYMsg(self->_bgLayer, @selector(setLineWidth:), r44);
    r47 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r48 = DYMsg(r47, @selector(moveToPoint:), r44);
    r49 = DYMsg(r47, @selector(addLineToPoint:), r44);
    r50 = DYMsg(r47, @selector(CGPath));
    r51 = DYMsg(self->_phase, @selector(setPath:), r50);
    r52 = DYMsg(self->_phase, @selector(setLineWidth:), r50);
    r53 = DYMsg(self, @selector(dragging));

label_0x43c570: ;
    r54 = DYMsg(self->_thumbGlowLayer, @selector(setHidden:), 0);
    r55 = DYMsg(self->_thumbDotLayer, @selector(setHidden:), 0);
    r56 = DYMsg(self->_thumbGlowLayer, @selector(setFrame:), CGRectMake((d15 - d10), (d14 - d10), (d10 + d10), d3));

label_0x43c5a0: ;
    r57 = DYMsg(v0, @selector(setCornerRadius:), d0);
    goto label_0x43c6a8;

label_0x43c5b4: ;
    r58 = DYMsg(r47, @selector(addLineToPoint:), v2);
    r59 = DYMsg(r47, @selector(CGPath));
    r60 = DYMsg(self->_thumbGlowLayer, @selector(setPath:), r59);
    r61 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r59, v3);
    r62 = DYMsg(r61, @selector(CGColor));
    r63 = DYMsg(self->_thumbGlowLayer, @selector(setStrokeColor:), r62);
    r64 = DYMsg(self, @selector(dragging));
    r65 = DYMsg(self->_thumbGlowLayer, @selector(setLineWidth:), r62);
    r66 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r67 = DYMsg(r66, @selector(CGColor));
    r68 = DYMsg(self->_thumbGlowLayer, @selector(setShadowColor:), r67);
    r69 = DYMsg(self->_thumbGlowLayer, @selector(setShadowOpacity:), r67);
    r70 = DYMsg(self->_thumbGlowLayer, @selector(setShadowRadius:), r67);
    r71 = DYMsg(self->_thumbGlowLayer, @selector(setShadowOffset:), r67);
    r72 = DYMsg(self, @selector(dragging));

label_0x43c66c: ;
    r73 = DYMsg(self->_thumbGlowLayer, @selector(setHidden:), 0);
    r74 = DYMsg(self->_thumbDotLayer, @selector(setHidden:), 0);
    r75 = DYMsg(self->_thumbGlowLayer, @selector(setFrame:), CGRectMake((d11 - d10), (d9 - d10), (d10 + d10), d3));
    r76 = DYMsg(self->_thumbGlowLayer, @selector(setCornerRadius:), (d11 - d10));

label_0x43c6a8: ;
    r77 = DYMsg(self->_thumbDotLayer, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x43c6b4: ;
    r78 = DYMsg(self->_thumbDotLayer, @selector(setCornerRadius:), d0);

label_0x43c6c4: ;
    DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;
    r79 = DYMsg(self, @selector(styleMode));
    if (r79 != 3) goto label_0x43c864;
    r80 = DYMsg(self[r38], @selector(setHidden:), 1);
    r81 = DYMsg(self->_thumbGlowLayer, @selector(setHidden:), 0);
    r82 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r83 = DYMsg(r82, @selector(moveToPoint:), 0);
    r84 = DYMsg(r82, @selector(addLineToPoint:), 0);
    r85 = DYMsg(r82, @selector(CGPath));
    r86 = DYMsg(self->_bgLayer, @selector(setPath:), r85);
    r87 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r85, v3);
    r88 = DYMsg(r87, @selector(CGColor));
    r89 = DYMsg(self->_bgLayer, @selector(setStrokeColor:), r88);
    r90 = DYMsg(self->_bgLayer, @selector(setLineWidth:), r88);
    r91 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r92 = DYMsg(r91, @selector(moveToPoint:), r88);
    r93 = DYMsg(r91, @selector(addLineToPoint:), r88);
    r94 = DYMsg(r91, @selector(CGPath));
    r95 = DYMsg(self->_thumbGlowLayer, @selector(setPath:), r94);
    r96 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r97 = DYMsg(r96, @selector(CGColor));
    r98 = DYMsg(self->_thumbGlowLayer, @selector(setStrokeColor:), r97);
    r99 = DYMsg(self, @selector(dragging));
    r100 = DYMsg(self->_thumbGlowLayer, @selector(setLineWidth:), r97);
    r101 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r102 = DYMsg(r101, @selector(CGColor));
    r103 = DYMsg(self->_thumbGlowLayer, @selector(setShadowColor:), r102);
    r104 = DYMsg(self->_thumbGlowLayer, @selector(setShadowOpacity:), r102);
    r105 = DYMsg(self->_thumbGlowLayer, @selector(setShadowRadius:), r102);
    r106 = DYMsg(self->_thumbGlowLayer, @selector(setShadowOffset:), r102);
    r107 = DYMsg(self, @selector(dragging));
    r108 = DYMsg(self, @selector(dragging));
    r109 = DYMsg(self->_thumbGlowLayer, @selector(setHidden:), 1);
    r110 = DYMsg(self->_thumbDotLayer, @selector(setHidden:), 0);
    r111 = DYMsg(self->_thumbDotLayer, @selector(setFrame:), CGRectMake(3.4, 12, d2, d3));
    goto label_0x43c6b4;
    r112 = DYMsg(self, @selector(styleMode));
    if (r112 != 4) goto label_0x43c9ac;
    r113 = DYMsg(self[r82], @selector(setHidden:), 1);
    r114 = DYMsg(self->_thumbGlowLayer, @selector(setHidden:), 0);
    r115 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r116 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));

label_0x43c904: ;
    if (0 == 46) goto label_0x43caf8;
    if (d9 > 4) goto label_0x43c944;

label_0x43c944: ;
    r117 = DYCallSDK(sin);
    r118 = DYMsg(self, @selector(dragging));
    r119 = DYMsg(r116, @selector(moveToPoint:), v2);
    r120 = DYMsg(r116, @selector(addLineToPoint:), v2);
    goto label_0x43c904;
    r121 = DYMsg(self, @selector(styleMode));
    if (r121 != 5) goto label_0x43cba4;
    r122 = DYMsg(self->_thumbGlowLayer, @selector(setHidden:), 1);
    r123 = DYMsg(self[r115], @selector(setHidden:), 0);
    r124 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r125 = DYMsg(r124, @selector(moveToPoint:), 0);
    r126 = DYMsg(r124, @selector(addLineToPoint:), 0);
    r127 = DYMsg(r124, @selector(CGPath));
    r128 = DYMsg(self->_bgLayer, @selector(setPath:), r127);
    r129 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r127, v3);
    r130 = DYMsg(r129, @selector(CGColor));
    r131 = DYMsg(self->_bgLayer, @selector(setStrokeColor:), r130);
    r132 = DYMsg(self->_bgLayer, @selector(setLineWidth:), r130);
    r133 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r134 = DYMsg(self, @selector(dragging));
    r135 = DYCallSDK(sin, r134, r130);
    r136 = DYMsg(r133, @selector(moveToPoint:), r130);

label_0x43caa0: ;
    if (d14 > d13) goto label_0x43cc48;
    r137 = DYCallSDK(sin);
    r138 = DYMsg(r133, @selector(addLineToPoint:), v2);
    goto label_0x43caa0;
    r139 = DYMsg(r124, @selector(CGPath));
    r140 = DYMsg(self->_bgLayer, @selector(setPath:), r139);
    r141 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r139, v3);
    r142 = DYMsg(r141, @selector(CGColor));
    r143 = DYMsg(self->_bgLayer, @selector(setStrokeColor:), r142);
    r144 = DYMsg(self->_bgLayer, @selector(setLineWidth:), r142);
    r145 = DYMsg(r133, @selector(CGPath));
    r146 = DYMsg(self->_phase, @selector(setPath:), r145);
    r147 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r145, v3);
    r148 = DYMsg(r147, @selector(CGColor));
    r149 = DYMsg(self->_phase, @selector(setStrokeColor:), r148);
    r150 = DYMsg(self->_phase, @selector(setLineWidth:), r148);
    r151 = DYMsg(self->_phase, @selector(setShadowOpacity:), r148);
    r152 = DYMsg(self->_thumbGlowLayer, @selector(setHidden:), 1);
    r153 = DYMsg(self->_thumbDotLayer, @selector(setHidden:), 1);
    goto label_0x43c6bc;
    r154 = DYMsg(self, @selector(styleMode));
    if (r154 != 6) goto label_0x43cc9c;
    r155 = DYMsg(self[r124], @selector(setHidden:), 1);
    r156 = DYMsg(self->_phase, @selector(setHidden:), 0);
    r157 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r158 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));

label_0x43cc08: ;
    if (0 == 38) goto label_0x43ce08;
    r159 = DYMsg(((d10 <= d11) ? DYVal(r158 ) : DYVal(r157)), @selector(moveToPoint:), v2);
    r160 = DYMsg(((d10 <= d11) ? DYVal(r158 ) : DYVal(r157)), @selector(addLineToPoint:), v2);
    goto label_0x43cc08;

label_0x43cc48: ;
    r161 = DYMsg(r158, @selector(addLineToPoint:), v2);
    r162 = DYMsg(r158, @selector(CGPath));
    r163 = DYMsg(self[((d10 <= d11) ? DYVal(r158 ) : DYVal(r157))], @selector(setPath:), r162);
    r164 = DYMsg(self, @selector(dragging));
    r165 = DYMsg(self[((d10 <= d11) ? DYVal(r158 ) : DYVal(r157))], @selector(setLineWidth:), r162);
    r166 = DYMsg(self, @selector(dragging));
    goto label_0x43c66c;
    r167 = DYMsg(self, @selector(styleMode));
    if (r167 != 7) goto label_0x43cf08;
    r168 = DYMsg(self->_phase, @selector(setHidden:), 1);
    r169 = DYMsg(self[r157], @selector(setHidden:), 0);
    r170 = DYMsg(self, @selector(dragging));
    r171 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r172 = DYMsg(r171, @selector(moveToPoint:), 0);
    r173 = DYMsg(r171, @selector(addLineToPoint:), 0);
    r174 = DYMsg(r171, @selector(moveToPoint:), 0);
    r175 = DYMsg(r171, @selector(addLineToPoint:), 0);
    r176 = DYMsg(r171, @selector(CGPath));
    r177 = DYMsg(self->_bgLayer, @selector(setPath:), r176);
    r178 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r176, v3);
    r179 = DYMsg(r178, @selector(CGColor));
    r180 = DYMsg(self->_bgLayer, @selector(setStrokeColor:), r179);
    r181 = DYMsg(self->_bgLayer, @selector(setLineWidth:), r179);
    r182 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r183 = DYMsg(r182, @selector(moveToPoint:), r179);
    r184 = DYMsg(r182, @selector(addLineToPoint:), r179);
    r185 = DYMsg(r182, @selector(moveToPoint:), r179);
    r186 = DYMsg(r182, @selector(addLineToPoint:), r179);
    r187 = DYMsg(r182, @selector(CGPath));
    r188 = DYMsg(self[((d10 <= d11) ? DYVal(r158 ) : DYVal(r157))], @selector(setPath:), r187);
    r189 = DYMsg(self, @selector(dragging));
    r190 = DYMsg(self[((d10 <= d11) ? DYVal(r158 ) : DYVal(r157))], @selector(setLineWidth:), r187);
    r191 = DYMsg(self, @selector(dragging));
    r192 = DYMsg(self, @selector(dragging));
    goto label_0x43c838;
    r193 = DYMsg(r171, @selector(CGPath));
    r194 = DYMsg(self->_bgLayer, @selector(setPath:), r193);
    r195 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r193, v3);
    r196 = DYMsg(r195, @selector(CGColor));
    r197 = DYMsg(self->_bgLayer, @selector(setStrokeColor:), r196);
    r198 = DYMsg(self, @selector(dragging));
    r199 = DYMsg(self->_bgLayer, @selector(setLineWidth:), r196);
    r200 = DYMsg(r182, @selector(CGPath));
    r201 = DYMsg(self[@selector(iconOnlyMode)], @selector(setPath:), r200);
    r202 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r200, v3);
    r203 = DYMsg(r202, @selector(CGColor));
    r204 = DYMsg(self[@selector(iconOnlyMode)], @selector(setStrokeColor:), r203);
    r205 = DYMsg(self, @selector(dragging));
    r206 = DYMsg(self[@selector(iconOnlyMode)], @selector(setLineWidth:), r203);
    r207 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r208 = DYMsg(r207, @selector(CGColor));
    r209 = DYMsg(self[@selector(iconOnlyMode)], @selector(setShadowColor:), r208);
    r210 = DYMsg(self[@selector(iconOnlyMode)], @selector(setShadowOpacity:), r208);
    r211 = DYMsg(self[@selector(iconOnlyMode)], @selector(setShadowRadius:), r208);
    r212 = DYMsg(self[@selector(iconOnlyMode)], @selector(setShadowOffset:), r208);
    r213 = DYMsg(self, @selector(dragging));
    goto label_0x43c570;
    r214 = DYMsg(self, @selector(styleMode));
    if (r214 != 8) goto label_0x43c6c4;
    r215 = DYMsg(self[r171], @selector(setHidden:), 1);
    r216 = DYMsg(self[@selector(iconOnlyMode)], @selector(setHidden:), 0);
    r217 = DYMsg(self, @selector(dragging));
    r218 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r219 = DYMsg(r218, @selector(moveToPoint:), 0);
    r220 = DYMsg(r218, @selector(addLineToPoint:), 0);
    r221 = DYMsg(r218, @selector(CGPath));
    r222 = DYMsg(self->_bgLayer, @selector(setPath:), r221);
    r223 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r221, v3);
    r224 = DYMsg(r223, @selector(CGColor));
    r225 = DYMsg(self->_bgLayer, @selector(setStrokeColor:), r224);
    r226 = DYMsg(self->_bgLayer, @selector(setLineWidth:), r224);
    r227 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r228 = DYMsg(r227, @selector(moveToPoint:), r224);
    r229 = DYMsg(r227, @selector(addLineToPoint:), r224);
    r230 = DYMsg(r227, @selector(CGPath));
    r231 = DYMsg(self[@selector(iconOnlyMode)], @selector(setPath:), r230);
    r232 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r230, v3);
    r233 = DYMsg(r232, @selector(CGColor));
    r234 = DYMsg(self[@selector(iconOnlyMode)], @selector(setStrokeColor:), r233);
    r235 = DYMsg(self[@selector(iconOnlyMode)], @selector(setLineWidth:), r233);
    r236 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r237 = DYMsg(r236, @selector(CGColor));
    r238 = DYMsg(self[@selector(iconOnlyMode)], @selector(setShadowColor:), r237);
    r239 = DYMsg(self[@selector(iconOnlyMode)], @selector(setShadowOpacity:), r237);
    r240 = DYMsg(self[@selector(iconOnlyMode)], @selector(setShadowRadius:), r237);
    r241 = DYMsg(self[@selector(iconOnlyMode)], @selector(setShadowOffset:), r237);
    r242 = DYMsg(self, @selector(dragging));
    r243 = DYMsg(self->_thumbGlowLayer, @selector(setHidden:), 0);
    r244 = DYMsg(self->_thumbDotLayer, @selector(setHidden:), 0);
    r245 = DYMsg(self->_thumbGlowLayer, @selector(setFrame:), CGRectMake(8, 11.5, ((d14 - d8) * 1.7), d3));
    goto label_0x43c5a0;

label_0x43c490: ;
label_0x43c6bc: ;
label_0x43c6dc: ;
label_0x43c838: ;
label_0x43c864: ;
label_0x43c9ac: ;
label_0x43caf8: ;
label_0x43cba4: ;
label_0x43cc9c: ;
label_0x43ce08: ;
label_0x43cf08: ;
    return;
}

// [0x43d090..0x43d09c]
- (NSInteger)styleMode {
    return self->_styleMode;
}

// [0x43d09c..0x43d0a8]
- (double)progress {
    return self->_progress;
}

// [0x43d0a8..0x43d0b4]
- (BOOL)dragging {
    return self->_dragging;
}

// [0x43d0b4..0x43d0c0]
- (void)setDragging:(BOOL)dragging {
    self->_dragging = dragging;
    return;
}


@end
