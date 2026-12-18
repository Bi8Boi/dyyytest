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
    r1 = [(id)*(arg0 + 0x28) p_handleComponentButtonTapped:arg0[0x20]];
    return *(arg0 + 0x28);

label_0x438ea4: ;
    return v0;
}

// [0x438eac..0x438f90] // Refs: UIViewController
DYVal hook_or_fn_0x438eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x438f38;

label_0x438ee8: ;
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x438f1c;
    r3 = [(id)arg0 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, r1);
    r5 = [(id)r4 isEqualToString:@"AWEUserHomeViewControllerV2"];
    if ((r5 & 1)) goto label_0x438f44;
    r6 = [(id)r4 isEqualToString:@"AWEUserDetailViewControllerV2"];
    if (r6) goto label_0x438f4c;

label_0x438f1c: ;
    r7 = [(id)arg0 nextResponder];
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
    r2 = [(id)r1 setNativeSegmentView:arg0];
    r3 = hook_or_fn_0x439c60(r1, v30, arg0, arg3);
    if (!r3) goto label_0x439070;
    r4 = hook_or_fn_0x3812a4(r3, v30, arg0, arg3);
    if (!r4) goto label_0x43907c;
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 objectForKey:@"DYInsStyleProfileTabStyle"];
    if (!r6) goto label_0x439034;
    r7 = [(id)r5 integerForKey:@"DYInsStyleProfileTabStyle"];
    if (r7 < 3) goto label_0x439090;

label_0x439034: ;
    r8 = [(id)r5 objectForKey:@"DYInsStyleProfileIconTabs"];
    if (!r8) goto label_0x439068;
    r9 = [(id)r5 boolForKey:@"DYInsStyleProfileIconTabs"];
    if (!r9) goto label_0x439088;

label_0x439068: ;
    goto label_0x439090;

label_0x439070: ;
    goto label_0x4390dc;

label_0x43907c: ;
    goto label_0x439094;

label_0x439088: ;

label_0x439094: ;
    r10 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r11 = [(id)arg0 traitCollection];
    r12 = [(id)r10 resolvedColorWithTraitCollection:r11];
    r13 = [(id)arg0 setBackgroundColor:r12];

label_0x4390dc: ;
    r14 = [NSMutableArray array];
    r15 = [NSMutableArray arrayWithObject:arg0];
    r16 = [(id)r15 count];
    if (!r16) goto label_0x4391c8;
    r17 = [(id)r15 firstObject];
    r18 = [(id)r15 removeObjectAtIndex:0];
    if (r17 == arg0) goto label_0x439154;
    r19 = hook_or_fn_0x42cb80(r17, @"AWERLSegmentItemView", 0);
    if (!r19) goto label_0x439154;
    r20 = [(id)r14 addObject:r17];
    goto label_0x4391c0;
    r21 = [(id)r17 subviews];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x140 objects:&local_0x2c0 count:16];
    if (!r22) goto label_0x4391bc;

label_0x439184: ;

label_0x439188: ;
    if ((*v8) == (*v8)) goto label_0x439198;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x439198: ;
    r24 = [(id)r15 addObject:v8[0]];
    if ((0 + 1) < r22) goto label_0x439188;
    r25 = [(id)r21 countByEnumeratingWithState:&local_0x140 objects:&local_0x2c0 count:16];
    if (r25) goto label_0x439184;
    goto label_0x439114;
    r26 = [(id)r14 sortUsingComparator:&local_0x118];
    r27 = [UIColor colorWithDynamicProvider:__global_block_0x427560];
    r28 = [(id)arg0 traitCollection];
    r29 = [(id)r27 resolvedColorWithTraitCollection:r28];
    r30 = [UIColor colorWithRed:r28 green:&local_0x2c0 blue:16 alpha:v5];
    r31 = [(id)r14 count];
    if (0 >= r31) goto label_0x439c28;
    r32 = [(id)r14 objectAtIndexedSubscript:0];
    r33 = DY_SDK_CALL(objc_getAssociatedObject, r32, 0x88beff, 0, &local_0x2c0);
    r34 = DY_SDK_CALL(objc_getAssociatedObject, r32, 0x88bf00, 0, &local_0x2c0);
    if (1 != 1) goto label_0x4393e4;
    if (!r33) goto label_0x439328;
    r35 = [(id)r33 removeFromSuperview];
    r36 = DY_SDK_CALL(objc_setAssociatedObject, r32, 0x88beff, 0, 1);

label_0x439328: ;
    if (!r34) goto label_0x439340;
    r37 = [(id)r34 removeFromSuperview];
    r38 = DY_SDK_CALL(objc_setAssociatedObject, r32, 0x88bf00, 0, 1);
    r39 = [(id)r32 subviews];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0xd0 objects:&local_0x240 count:16];
    if (!r40) goto label_0x439c10;

label_0x439378: ;

label_0x43937c: ;
    if ((*v8) == (*v8)) goto label_0x43938c;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x43938c: ;
    r42 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf01);
    if (!r42) goto label_0x4393bc;
    r43 = [v8[0] setAlpha:1];
    r44 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf01, 0, 1);
    if ((0 + 1) < r40) goto label_0x43937c;
    r45 = [(id)r39 countByEnumeratingWithState:&local_0xd0 objects:&local_0x240 count:16];
    if (r45) goto label_0x439378;
    goto label_0x439c10;
    r46 = [v8[0] accessibilityLabel];
    r47 = [((r46 == 0) ? @"" : r46) containsString:@"已选中"];
    if (!(r47 & 1)) goto label_0x43942c;

label_0x439424: ;
    goto label_0x439498;

label_0x43942c: ;
    r48 = [((r46 == 0) ? @"" : r46) containsString:@"未选中"];
    if (!(r48 & 1)) goto label_0x439448;
    goto label_0x439498;
    r49 = [UIControl class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r49, @"未选中");
    if (!(r50 & 1)) goto label_0x439460;
    r51 = [v8[0] isSelected];
    if ((r51 & 1)) goto label_0x439424;

label_0x439460: ;
    r52 = hook_or_fn_0x42c810(v8[0], @"selected");
    r53 = DY_SDK_CALL(objc_opt_respondsToSelector, r52, @selector(boolValue));
    if (!(r53 & 1)) goto label_0x439490;
    r54 = [(id)r52 boolValue];
    goto label_0x439494;

label_0x439490: ;

label_0x439498: ;
    r55 = hook_or_fn_0x439cd8(v8[0]);
    r56 = [(id)r55 containsString:@"橱窗"];
    if ((r56 & 1)) goto label_0x439504;
    r57 = [(id)r55 containsString:@"商品"];
    if ((r57 & 1)) goto label_0x439504;
    r58 = [(id)r55 containsString:@"店铺"];
    if ((r58 & 1)) goto label_0x439504;
    r59 = [(id)r55 containsString:@"好物"];
    if (!(r59 & 1)) goto label_0x439798;

label_0x439504: ;
    r60 = hook_or_fn_0x439cd8(v8[0]);
    r61 = [(id)r60 containsString:@"橱窗"];
    if ((r61 & 1)) goto label_0x4398f4;
    r62 = [(id)r60 containsString:@"商品"];
    if ((r62 & 1)) goto label_0x4398f4;
    r63 = [(id)r60 containsString:@"店铺"];
    if ((r63 & 1)) goto label_0x4398f4;
    r64 = [(id)r60 containsString:@"作品"];
    if ((r64 & 1)) goto label_0x4398f4;
    r65 = [(id)r60 containsString:@"日常"];
    if ((r65 & 1)) goto label_0x4398f4;
    r66 = [(id)r60 containsString:@"推荐"];
    if ((r66 & 1)) goto label_0x4398f4;
    r67 = [(id)r60 containsString:@"收藏"];
    if ((r67 & 1)) goto label_0x4398f4;
    r68 = [(id)r60 containsString:@"喜欢"];
    if ((r68 & 1)) goto label_0x4398f4;
    r69 = [(id)r60 containsString:@"足迹"];
    if ((r69 & 1)) goto label_0x4398f4;
    r70 = [(id)r60 containsString:@"合集"];
    if ((r70 & 1)) goto label_0x4398f4;
    r71 = [(id)r60 containsString:@"音乐"];
    if ((r71 & 1)) goto label_0x4398f4;
    r72 = [(id)r60 containsString:@"动态"];
    if ((r72 & 1)) goto label_0x4398f4;
    r73 = [(id)r60 containsString:@"服务"];
    if ((r73 & 1)) goto label_0x4398f4;
    r74 = [(id)r60 containsString:@"活动"];
    if ((r74 & 1)) goto label_0x4398f4;
    r75 = [(id)r60 length];
    if (!r75) goto label_0x4398d0;
    r76 = [NSCharacterSet characterSetWithCharactersInString:@" ，,0123456789·()（）"];
    r77 = [(id)r60 componentsSeparatedByCharactersInSet:r76];
    r78 = [(id)r77 countByEnumeratingWithState:&local_0x180 objects:&local_0x340 count:16];
    if (!r78) goto label_0x439874;

label_0x4396e0: ;

label_0x4396e4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4396f4;
    r79 = DY_SDK_CALL(objc_enumerationMutation, r77);

label_0x4396f4: ;
    r80 = hook_or_fn_0x439f60(v8[0]);
    r81 = [(id)r80 length];
    if (r81 < 2) goto label_0x439770;
    r82 = [(id)r80 isEqualToString:@"已选中"];
    if ((r82 & 1)) goto label_0x439770;
    r83 = [(id)r80 isEqualToString:@"未选中"];
    if ((r83 & 1)) goto label_0x439770;
    r84 = [(id)r80 isEqualToString:@"按钮"];
    if ((r84 & 1)) goto label_0x439770;
    r85 = [(id)r80 containsString:@"三列展示"];
    if ((r85 & 1)) goto label_0x439770;
    r86 = hook_or_fn_0x43a034(r80, @"三列展示");
    if (!(r86 & 1)) goto label_0x43987c;
    if ((0 + 1) < r78) goto label_0x4396e4;
    r87 = [(id)r77 countByEnumeratingWithState:&local_0x180 objects:&local_0x340 count:16];
    if (r87) goto label_0x4396e0;
    goto label_0x4398b0;

label_0x439798: ;
    r88 = [1 containsString:@"作品"];
    if (!r42) goto label_0x4397dc;
    if ((r88 & 1)) goto label_0x43950c;
    r89 = [1 containsString:@"日常"];
    if (!(r89 & 1)) goto label_0x4397e8;

label_0x4397d0: ;
    goto label_0x43950c;

label_0x4397dc: ;
    goto label_0x43950c;

label_0x4397e8: ;
    r90 = [1 containsString:@"推荐"];
    if ((r90 & 1)) goto label_0x43950c;
    r91 = [1 containsString:@"收藏"];
    if ((r91 & 1)) goto label_0x43950c;
    r92 = [1 containsString:@"喜欢"];
    if ((r92 & 1)) goto label_0x43950c;
    r93 = [1 containsString:@"足迹"];
    if ((r93 & 1)) goto label_0x4397d0;
    r94 = [1 containsString:@"历史"];
    goto label_0x43950c;

label_0x439874: ;
    goto label_0x4398b8;
    r95 = [(id)r80 length];
    if (r95 ls 4) goto label_0x4398a0;
    r96 = [(id)r80 substringToIndex:4];
    goto label_0x4398a8;

label_0x4398b0: ;

label_0x4398b8: ;
    if (!0) goto label_0x4398f4;

label_0x4398d0: ;

label_0x4398f4: ;
    r97 = [v8[0] subviews];
    r98 = [(id)r97 countByEnumeratingWithState:&local_0x90 objects:&local_0x1c0 count:16];
    if (!r98) goto label_0x439980;

label_0x439938: ;
    if ((*v8) == (*v8)) goto label_0x439948;
    r99 = DY_SDK_CALL(objc_enumerationMutation, r97);

label_0x439948: ;
    if (v8[0] == r33) goto label_0x439968;
    r100 = [v8[0] setAlpha:0.0];
    r101 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf01, kCFBooleanTrue, 1);
    if ((0 + 1) < r98) goto label_0x43993c;
    r102 = [(id)r97 countByEnumeratingWithState:&local_0x90 objects:&local_0x1c0 count:16];
    if (r102) goto label_0x439938;
    r103 = [v8[0] bounds];
    r104 = DY_SDK_CALL(CGRectGetWidth, r103, 0x88bf01, &local_0x90, &local_0x1c0);
    r105 = [v8[0] bounds];
    r106 = DY_SDK_CALL(CGRectGetHeight, r105, 0x88bf01, &local_0x90, &local_0x1c0);
    if (!1) goto label_0x439b74;
    if (!r33) goto label_0x4399b8;
    r107 = [(id)r33 removeFromSuperview];
    r108 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88beff, 0, 1);

label_0x4399b8: ;
    if (r34) goto label_0x439a28;
    r109 = [UIView new];
    r110 = [(id)r109 setTag:0x17427];
    r111 = [(id)r109 setUserInteractionEnabled:0];
    r112 = [UIImageView new];
    r113 = [(id)r112 setTag:101];
    r114 = [(id)r112 setContentMode:1];
    r115 = [(id)r109 addSubview:r112];
    r116 = [UILabel new];
    r117 = [(id)r116 setTag:102];
    r118 = [(id)r116 setLineBreakMode:2];
    r119 = [(id)r109 addSubview:r116];
    r120 = [v8[0] addSubview:r109];
    r121 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf00, r109, 1);

label_0x439a28: ;
    r122 = [(id)r109 viewWithTag:101];
    r123 = [(id)r109 viewWithTag:102];
    r124 = hook_or_fn_0x41e8b4(((r94 != 0) ? @"clock" : @"reels"), 0, ((0 != 0) ? v8 : v9));
    r125 = [(id)r122 setImage:r124];
    r126 = [(id)r123 setText:((r42 == 0) ? @"作品" : @"动态")];
    r127 = [UIFont systemFontOfSize:((r42 == 0) ? @"作品" : @"动态") weight:v3];
    r128 = [(id)r123 setFont:r127];
    r129 = [(id)r123 setTextColor:((0 != 0) ? v8 : v9)];
    r130 = [(id)r123 sizeThatFits:((0 != 0) ? v8 : v9)];
    r131 = [(id)r109 setFrame:CGRectMake(((d8 - (d10 + d12)) * d15), ((d9 + -20) * d15), (d10 + d12), 20)];
    r132 = [(id)r122 setFrame:CGRectMake(0.0, ((d14 - d11) * d15), (d10 + d12), 20)];
    r133 = [(id)r123 setFrame:CGRectMake(0.0, 0.0, (d10 + d12), 20)];
    goto label_0x439c08;

label_0x439b74: ;
    if (!r109) goto label_0x439b90;
    r134 = [(id)r109 removeFromSuperview];
    r135 = DY_SDK_CALL(objc_setAssociatedObject, ((r42 == 0) ? @"作品" : @"动态"), 0x88bf00, 0, 1);

label_0x439b90: ;
    if (r33) goto label_0x439bc0;
    r136 = [UIImageView new];
    r137 = [(id)r136 setTag:0x17427];
    r138 = [(id)r136 setContentMode:1];
    r139 = [(id)r136 setUserInteractionEnabled:0];
    r140 = [((r42 == 0) ? @"作品" : @"动态") addSubview:r136];
    r141 = DY_SDK_CALL(objc_setAssociatedObject, ((r42 == 0) ? @"作品" : @"动态"), 0x88beff, r136, 1);

label_0x439bc0: ;
    r142 = hook_or_fn_0x41e8b4(((r94 != 0) ? @"clock" : @"reels"), 0, ((r42 == 0) ? @"作品" : @"动态"));
    r143 = [(id)r136 setImage:r142];
    r144 = [(id)r136 setFrame:CGRectMake(((d8 + -24) * d15), ((d9 + -24) * d15), 24, 24)];
    goto label_0x4392b8;
    if ((*stack_chk_guard) != v8) goto label_0x439c5c;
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
    r1 = [(id)arg0 isMine];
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
    r1 = [(id)arg1 convertPoint:arg0[0x20] toView:v30];
    r2 = [(id)arg2 convertPoint:arg0[0x20] toView:v30];
    return ((d8 > d9) ? -1 : (0 + 1));
}

// [0x439cd8..0x439f60] // Refs: NSMutableArray, NSString, UILabel
DYVal hook_or_fn_0x439cd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSMutableArray arrayWithObject:arg0];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x439df0;
    r3 = [(id)r1 firstObject];
    r4 = [(id)r1 removeObjectAtIndex:0];
    r5 = [(id)r3 tag];
    if (r5 == 0x17427) goto label_0x439de8;
    r6 = [UILabel class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r6, 0, arg3);
    if (!(r7 & 1)) goto label_0x439d8c;
    r8 = [(id)r3 text];
    r9 = hook_or_fn_0x439f60(r8, r6, 0, arg3);
    r10 = [(id)r9 length];
    if (!r10) goto label_0x439d88;
    r11 = hook_or_fn_0x43a034(r9, r6, 0, arg3);
    if (!r11) goto label_0x439f3c;
    r12 = [(id)r3 subviews];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r13) goto label_0x439de4;

label_0x439db0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x439dc0;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x439dc0: ;
    r15 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r13) goto label_0x439db4;
    r16 = [(id)r12 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r16) goto label_0x439db0;
    goto label_0x439d14;
    r17 = [@[@"title", @"titleText", @"normalTitle"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r17) goto label_0x439eb4;

label_0x439e0c: ;
    if ((*v8) == (*v8)) goto label_0x439e24;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"title", @"titleText", @"normalTitle"]);
    r19 = hook_or_fn_0x42c810(arg0, (*v8)[0]);
    r20 = [NSString class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x439e74;
    r22 = hook_or_fn_0x439f60(r19, r20);
    r23 = [(id)r22 length];
    if (!r23) goto label_0x439e6c;
    r24 = hook_or_fn_0x43a034(r22, r20);
    if (!(r24 & 1)) goto label_0x439e7c;

label_0x439e6c: ;
    goto label_0x439e88;
    goto label_0x439e94;
    if (!0) goto label_0x439f40;
    if ((0 + 1) < r17) goto label_0x439e10;
    r25 = [@[@"title", @"titleText", @"normalTitle"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r25) goto label_0x439e0c;

label_0x439eb4: ;
    r26 = hook_or_fn_0x42c810(arg0, @"titleLabel");
    r27 = [UILabel class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27);
    if (!(r28 & 1)) goto label_0x439f18;
    r29 = [(id)r26 text];
    r30 = hook_or_fn_0x439f60(r29, r27);
    r31 = [(id)r30 length];
    if (!r31) goto label_0x439f14;
    r32 = hook_or_fn_0x43a034(r30, r27);
    if (!r32) goto label_0x439f3c;

label_0x439f18: ;
    r33 = [(id)arg0 accessibilityLabel];
    r34 = hook_or_fn_0x439f60(r33);
    if ((*stack_chk_guard) != v8) goto label_0x439f5c;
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x43a01c;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x43a024;
    r4 = [(id)arg0 stringByReplacingOccurrencesOfString:@"(null)" withString:@""];
    r5 = [(id)r4 length];
    r6 = [(id)r4 stringByReplacingOccurrencesOfString:@"null" withString:@"" options:1 range:0];
    r7 = [NSCharacterSet characterSetWithCharactersInString:@" \t\n,，·:："];
    r8 = [(id)r6 stringByTrimmingCharactersInSet:r7];
    goto label_0x43a024;

label_0x43a01c: ;
    return @"";

label_0x43a024: ;
    return (DYVal)DYVal();
}

// [0x43a034..0x43a0a4] // Refs: NSCharacterSet
DYVal hook_or_fn_0x43a034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x43a090;
    r2 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789.+万wWkK"];
    r3 = [(id)r2 invertedSet];
    r4 = [(id)arg0 rangeOfCharacterFromSet:r3];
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
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = [(id)r2 isEqualToString:@"AWEUserHomeViewControllerV2"];
    if (!(r3 & 1)) goto label_0x43a0f4;

label_0x43a0e4: ;
    goto label_0x43a1e0;

label_0x43a0ec: ;
    goto label_0x43a1e4;

label_0x43a0f4: ;
    r4 = [(id)r2 isEqualToString:@"AWEUserDetailViewControllerV2"];
    if (!r4) goto label_0x43a178;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isCurrentUserProfilePage), @"AWEUserDetailViewControllerV2");
    if (!(r5 & 1)) goto label_0x43a120;
    r6 = [(id)arg0 isCurrentUserProfilePage];
    if ((r6 & 1)) goto label_0x43a0e4;

label_0x43a120: ;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isCurrentUser));
    if (!(r7 & 1)) goto label_0x43a138;
    r8 = [(id)arg0 isCurrentUser];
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
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, r12, @selector(isMe));
    if (!(r13 & 1)) goto label_0x43a1c0;
    r14 = [(id)r12 isMe];
    if (!(r14 & 1)) goto label_0x43a1c0;
    goto label_0x43a1dc;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, r12, 1);
    if (!(r15 & 1)) goto label_0x43a1d8;
    r16 = [(id)r12 isCurrentUser];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88befe, arg2, arg3);
    if (r1) goto label_0x43a24c;
    r2 = [DIProfilePageBridge new];
    r3 = [(id)r2 setOwnerVC:arg0];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88befe, r2, 1);
    r5 = [(id)r2 setIsMine:arg1];
    if (!arg1) goto label_0x43a288;
    g_data_0x88fef8 = r2;
    goto label_0x43a294;

label_0x43a270: ;
    goto label_0x43a294;

label_0x43a288: ;
    *0x88ff00 = /* weak */ ((arg1 != 0) ? g_data_0x88fef8 : 0);
    return ((arg1 != 0) ? g_data_0x88fef8 : 0);

label_0x43a24c: ;
label_0x43a294: ;
    return (DYVal)DYVal();
}

// [0x43a2a4..0x43a2e4]
DYVal hook_or_fn_0x43a2a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isCurrentUser), arg2, arg3);
    if (!(r1 & 1)) goto label_0x43a2d0;
    r2 = [(id)arg0 isCurrentUser];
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
    r2 = [(id)r1 isMine];
    r3 = DKPrefBool(@"DYInsProfileHideWorkPlayCount", v30, arg2, arg3);
    r4 = [NSMutableArray arrayWithObject:arg0];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x43a45c;
    r6 = [(id)r4 firstObject];
    r7 = [(id)r4 removeObjectAtIndex:0];
    r8 = hook_or_fn_0x42cb80(r6, @"AWEUserWorkNormalMaskLayerGradientView", 0, arg3);
    if (!r8) goto label_0x43a38c;
    r9 = [(id)r6 setHidden:r3];
    goto label_0x43a454;
    r10 = [(id)r6 frame];
    r11 = DY_SDK_CALL(CGRectGetMidY, r10, @"AWEUserWorkNormalMaskLayerGradientView", r3, arg3);
    r12 = [(id)arg0 bounds];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, @"AWEUserWorkNormalMaskLayerGradientView", r3, arg3);
    if (d0 <= 80) goto label_0x43a3f8;
    r14 = [(id)r6 frame];
    r15 = DY_SDK_CALL(CGRectGetMinX, r14, @"AWEUserWorkNormalMaskLayerGradientView", r3, arg3);
    if (d0 <= 80) goto label_0x43a3f8;
    r16 = [UILabel class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r16, r3, arg3);
    if (!(r17 & 1)) goto label_0x43a3d8;

label_0x43a3cc: ;
    r18 = [(id)r6 setHidden:r3];
    goto label_0x43a3f8;
    r19 = [UIImageView class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r19, r3);
    if (!(r20 & 1)) goto label_0x43a3f8;
    r21 = [(id)r6 bounds];
    r22 = DY_SDK_CALL(CGRectGetWidth, r21, r19, r3);
    if (d0 ls d10) goto label_0x43a3cc;
    r23 = [(id)r6 subviews];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r24) goto label_0x43a450;

label_0x43a41c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x43a42c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x43a42c: ;
    r26 = [(id)r4 addObject:v8[0]];
    if ((0 + 1) < r24) goto label_0x43a420;
    r27 = [(id)r23 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r27) goto label_0x43a41c;
    goto label_0x43a354;

label_0x43a464: ;
    if ((*stack_chk_guard) != v8) goto label_0x43a47c;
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
    r2 = [(id)r1 isMine];
    goto label_0x43a560;

label_0x43a4c0: ;
    goto label_0x43a564;
    if (!arg0) goto label_0x43a540;

label_0x43a4e8: ;
    r3 = [UIViewController class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x43a524;
    r5 = [(id)arg0 class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5, r3);
    r7 = [(id)r6 containsString:@"UserDetail"];
    if (r7) goto label_0x43a548;
    r8 = [(id)r6 containsString:@"AWEUserHomeViewController"];
    if ((r8 & 1)) goto label_0x43a558;

label_0x43a524: ;
    r9 = [(id)arg0 nextResponder];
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
    r1 = [(id)arg1 convertPoint:arg0[0x20] toView:v30];
    r2 = [(id)arg2 convertPoint:arg0[0x20] toView:v30];
    return ((d8 > d9) ? -1 : (0 + 1));
}

// [0x43a630..0x43a874] // Refs: DIProfAvatarVCLongPressHandler, NSArray, NSNull, TKKSChatBackingState
DYVal hook_or_fn_0x43a630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x43a85c;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x43a85c;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88ad38, arg2, arg3);
    if (r2) goto label_0x43a698;
    r3 = [DIProfAvatarVCLongPressHandler new];
    r4 = [(id)r3 setVc:arg0];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88ad38, r3, 1);

label_0x43a698: ;
    r6 = [(id)arg0 view];
    if (r6) goto label_0x43a6cc;
    r7 = [NSNull null];

label_0x43a6cc: ;
    r8 = hook_or_fn_0x42c810(arg0, @"avatarGestureView");
    if (r8) goto label_0x43a704;
    r9 = [NSNull null];

label_0x43a704: ;
    r10 = hook_or_fn_0x42c810(arg0, @"avatarContainer");
    if (r10) goto label_0x43a73c;
    r11 = [NSNull null];

label_0x43a73c: ;
    r12 = [NSArray arrayWithObjects:(v29 - 0x88) count:3];
    if (r10) goto label_0x43a760;
    if (r8) goto label_0x43a76c;
    if (r6) goto label_0x43a778;
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r13) goto label_0x43a84c;

label_0x43a79c: ;
    if (g_data_0x85e000 == @selector(iconOnlyMode)) goto label_0x43a7b4;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x43a7b4: ;
    r15 = [UIView class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x43a834;
    r17 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], g_data_0x88ad38);
    if (r17) goto label_0x43a830;
    r18 = [[UILongPressGestureRecognizer alloc] initWithTarget:r3 action:@selector(handleLongPress:)];
    r19 = [(id)r18 setMinimumPressDuration:r3];
    r20 = [(id)r18 setCancelsTouchesInView:0];
    r21 = [(id)r18 setDelegate:r3];
    r22 = [v8[0] addGestureRecognizer:r18];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88ad38, kCFBooleanTrue, 1);
    if ((0 + 1) < r13) goto label_0x43a7a8;
    r24 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r24) goto label_0x43a79c;
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x43a870;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88ad30, arg2, arg3);
    if (r1) goto label_0x43a900;
    r2 = [DIProfPreviewLongPressHandler new];
    r3 = [(id)r2 setPreviewView:arg0];
    r4 = [[UILongPressGestureRecognizer alloc] initWithTarget:r2 action:@selector(handleLongPress:)];
    r5 = [(id)r4 setMinimumPressDuration:r2];
    r6 = [(id)r4 setCancelsTouchesInView:0];
    r7 = [(id)arg0 addGestureRecognizer:r4];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88ad30, r2, 1);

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
    r1 = [(id)g_data_0x88fed8 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x180 objects:(v29 - 0xe8) count:16];
    if (!r2) goto label_0x43a99c;

label_0x43a960: ;

label_0x43a964: ;
    if ((*v8) == g_data_0x88f000) goto label_0x43a974;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x43a974: ;
    r4 = hook_or_fn_0x43ad24(v8[0]);
    if ((0 + 1) < r2) goto label_0x43a964;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x180 objects:(v29 - 0xe8) count:16];
    if (r5) goto label_0x43a960;
    r6 = [(id)g_data_0x88fec8 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x140 objects:&local_0x448 count:16];
    if (!r7) goto label_0x43aa0c;

label_0x43a9d0: ;

label_0x43a9d4: ;
    if ((*v8) == g_data_0x88f000) goto label_0x43a9e4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x43a9e4: ;
    r9 = hook_or_fn_0x43b104(v8[0]);
    if ((0 + 1) < r7) goto label_0x43a9d4;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x140 objects:&local_0x448 count:16];
    if (r10) goto label_0x43a9d0;
    r11 = [(id)g_data_0x88fed0 allObjects];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x100 objects:&local_0x3c8 count:16];
    if (!r12) goto label_0x43aa7c;

label_0x43aa40: ;

label_0x43aa44: ;
    if ((*v8) == g_data_0x88f000) goto label_0x43aa54;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x43aa54: ;
    r14 = hook_or_fn_0x43b5dc(v8[0]);
    if ((0 + 1) < r12) goto label_0x43aa44;
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x100 objects:&local_0x3c8 count:16];
    if (r15) goto label_0x43aa40;
    r16 = [(id)g_data_0x88fee0 allObjects];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0xc0 objects:&local_0x348 count:16];
    if (!r17) goto label_0x43aae4;

label_0x43aab0: ;
    if ((*v8) == g_data_0x88f000) goto label_0x43aac0;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x438f90((*v8)[0]);
    if ((0 + 1) < r17) goto label_0x43aab4;
    r20 = [(id)r16 countByEnumeratingWithState:&local_0xc0 objects:&local_0x348 count:16];
    if (r20) goto label_0x43aab0;
    r21 = [(id)g_data_0x88fee8 allObjects];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x80 objects:&local_0x2c8 count:16];
    if (!r22) goto label_0x43ab4c;

label_0x43ab18: ;
    if ((*v8) == g_data_0x88f000) goto label_0x43ab28;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);
    r24 = hook_or_fn_0x43a2e4((*v8)[0]);
    if ((0 + 1) < r22) goto label_0x43ab1c;
    r25 = [(id)r21 countByEnumeratingWithState:&local_0x80 objects:&local_0x2c8 count:16];
    if (r25) goto label_0x43ab18;
    r26 = [NSMutableSet set];
    r27 = [(id)g_data_0x88fef0 allObjects];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0x40 objects:&local_0x248 count:16];
    if (!r28) goto label_0x43ac44;

label_0x43aba0: ;
    if ((*v8) == g_data_0x88f000) goto label_0x43abb0;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x43abb0: ;
    r30 = hook_or_fn_0x43a574();
    r31 = [v8[0] setHidden:r30];
    r32 = hook_or_fn_0x43a574(r31, r30);
    r33 = [v8[0] setAlpha:d0];
    r34 = [v8[0] superview];
    if (!r34) goto label_0x43ac24;

label_0x43abec: ;
    r35 = [UICollectionView class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r35);
    if ((r36 & 1)) goto label_0x43ac20;
    r37 = [(id)r34 superview];
    if (!r37) goto label_0x43ac24;
    goto label_0x43abec;
    r38 = [(id)r26 addObject:r37];
    if ((0 + 1) < r28) goto label_0x43aba4;
    r39 = [(id)r27 countByEnumeratingWithState:&local_0x40 objects:&local_0x248 count:16];
    if (r39) goto label_0x43aba0;
    r40 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0x1c8 count:16];
    if (!r40) goto label_0x43ace8;

label_0x43ac68: ;
    if ((*v8) == (*v8)) goto label_0x43ac78;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r26);
    r42 = [(*v8)[0] collectionViewLayout];
    r43 = [(id)r42 invalidateLayout];
    r44 = [(*v8)[0] performBatchUpdates:0 completion:0];
    if ((0 + 1) < r40) goto label_0x43ac6c;
    goto label_0x43acd4;
    if (w1 != 1) goto label_0x43ad20;
    r45 = DY_SDK_CALL(objc_begin_catch, r44, 0, 0);
    r46 = [(*v8)[0] setNeedsLayout];
    r47 = [(*v8)[0] layoutIfNeeded];
    r48 = DY_SDK_CALL(objc_end_catch, r45, 0, 0);
    goto label_0x43aca4;

label_0x43acd4: ;
    r49 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0x1c8 count:16];
    if (r49) goto label_0x43ac68;
    r50 = hook_or_fn_0x50166c(r26, &local_0x0, &local_0x1c8);
    r51 = hook_or_fn_0x4ff140(r50, &local_0x0, &local_0x1c8);
    r52 = hook_or_fn_0x500dcc(r51, &local_0x0, &local_0x1c8);
    if ((*stack_chk_guard) != v8) goto label_0x43ad10;
    return r26;

label_0x43ad10: ;
    r53 = DY_SDK_CALL(objc_end_catch);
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
    r2 = [(id)r1 isMine];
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
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88befa);
    r7 = [(id)r6 boolValue];
    if ((v0 & 1)) goto label_0x43adb0;
    if (!r7) goto label_0x43b0d8;

label_0x43adb0: ;
    if ((v8 & 1)) goto label_0x43adc8;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88befa, kCFBooleanTrue, 1);

label_0x43adc8: ;
    r9 = hook_or_fn_0x43b84c(arg0, "_bannerBGCoverView");
    r10 = hook_or_fn_0x43b84c(arg0, "_videoMaskView");
    r11 = hook_or_fn_0x43b84c(arg0, "_videoContainerView");
    if (r9) goto label_0x43ae40;
    r12 = [NSNull null];

label_0x43ae40: ;
    if (r10) goto label_0x43ae64;
    r13 = [NSNull null];

label_0x43ae64: ;
    if (r11) goto label_0x43ae84;
    r14 = [NSNull null];

label_0x43ae84: ;
    r15 = [NSArray arrayWithObjects:&local_0x78 count:3];
    if (!r11) goto label_0x43b0f0;
    if (!r10) goto label_0x43b0f8;

label_0x43aea8: ;
    if (r9) goto label_0x43aeb8;

label_0x43aeb8: ;
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x30 objects:&local_0x90 count:16];
    if (!r16) goto label_0x43b050;

label_0x43aedc: ;
    if ((*v8) == (*v8)) goto label_0x43aeec;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x43aeec: ;
    r18 = [UIView class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r18);
    if (!(r19 & 1)) goto label_0x43b034;
    r20 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88befb);
    r21 = [(id)r20 boolValue];
    if (!v0) goto label_0x43af9c;
    if ((r21 & 1)) goto label_0x43af90;
    r22 = [v8[0] isHidden];
    r23 = [NSNumber numberWithBool:r22];
    r24 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88befc, r23, 1);
    r25 = [v8[0] alpha];
    r26 = [NSNumber numberWithDouble:d0];
    r27 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88befd, r26, 1);
    r28 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88befb, kCFBooleanTrue, 1);
    r29 = [v8[0] setHidden:1];
    r30 = [v8[0] setAlpha:0.0];
    goto label_0x43b030;

label_0x43af9c: ;
    if (!r26) goto label_0x43b030;
    r31 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88befc);
    r32 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88befd);
    if (!r31) goto label_0x43afe8;
    r33 = [(id)r31 boolValue];
    goto label_0x43afec;

label_0x43afe8: ;

label_0x43afec: ;
    r34 = [v8[0] setHidden:v2];
    if (!r32) goto label_0x43b000;
    r35 = [(id)r32 doubleValue];
    goto label_0x43b004;

label_0x43b000: ;
    r36 = [v8[0] setAlpha:1];
    r37 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88befb, 0, 1);
    r38 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88befc, 0, 1);
    r39 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88befd, 0, 1);
    if ((0 + 1) < r16) goto label_0x43aee0;
    r40 = [(id)r15 countByEnumeratingWithState:&local_0x30 objects:&local_0x90 count:16];
    if (r40) goto label_0x43aedc;
    if (!v0) goto label_0x43b0ac;
    r41 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r42 = [(id)arg0 traitCollection];
    r43 = [(id)r41 resolvedColorWithTraitCollection:r42];
    r44 = [(id)arg0 setBackgroundColor:r43];
    goto label_0x43b0cc;

label_0x43b0ac: ;
    if (!r7) goto label_0x43b0cc;
    r45 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88befa, 0, 1);
    if ((*stack_chk_guard) != r7) goto label_0x43b100;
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
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (!r3) goto label_0x43b3d4;

label_0x43b180: ;

label_0x43b184: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x43b194;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x43b194: ;
    r5 = [DIInsProfileNavOverlay class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r5);
    if ((r6 & 1)) goto label_0x43b208;
    r7 = [v8[0] class];
    r8 = DY_SDK_CALL(NSStringFromClass, r7, r5);
    r9 = [(id)r8 isEqualToString:@"AWEProfileNavigationButton"];
    if ((r9 & 1)) goto label_0x43b1fc;
    r10 = [v8[0] accessibilityLabel];
    r11 = [(id)r10 containsString:@"添加好友"];
    if (!r11) goto label_0x43b214;
    r12 = [(id)r1 setNativeAddFriendView:v8[0]];
    if ((0 + 1) < r3) goto label_0x43b184;
    goto label_0x43b3c4;

label_0x43b214: ;
    r13 = [(id)r8 isEqualToString:@"AWEUserPersonalSearchButton"];
    if ((r13 & 1)) goto label_0x43b24c;
    r14 = [v8[0] accessibilityLabel];
    r15 = [(id)r14 containsString:@"搜索"];
    if (!r15) goto label_0x43b258;
    r16 = [(id)r1 setNativeSearchView:v8[0]];
    goto label_0x43b204;

label_0x43b258: ;
    r17 = [(id)r8 isEqualToString:@"AWELeftSideBarEntranceView"];
    if ((r17 & 1)) goto label_0x43b2c8;
    r18 = [v8[0] accessibilityLabel];
    r19 = [(id)r18 containsString:@"菜单"];
    if (!r19) goto label_0x43b298;
    goto label_0x43b2c8;

label_0x43b298: ;
    r20 = [v8[0] accessibilityLabel];
    r21 = [(id)r20 containsString:@"侧边栏"];
    if (!r21) goto label_0x43b2d8;
    r22 = [(id)r1 setNativeSideBarView:v8[0]];

label_0x43b2d0: ;
    goto label_0x43b204;
    r23 = [v8[0] frame];
    r24 = DY_SDK_CALL(CGRectGetMinX, r23);
    if (d0 <= 40) goto label_0x43b304;
    r25 = [v8[0] frame];
    r26 = DY_SDK_CALL(CGRectGetWidth, r25);
    if (d0 hi 44) goto label_0x43b304;
    r27 = [(id)r1 isMine];
    if (!(r27 & 1)) goto label_0x43b3b8;
    r28 = [v8[0] subviews];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0xa0 objects:&local_0x220 count:16];
    if (!r29) goto label_0x43b3a4;

label_0x43b330: ;

label_0x43b334: ;
    if ((*v8) == (*0x4046000000000000)) goto label_0x43b344;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x43b344: ;
    r31 = [v8[0] class];
    r32 = DY_SDK_CALL(NSStringFromClass, r31);
    r33 = [(id)r32 isEqualToString:@"AWELeftSideBarEntranceView"];
    if (!r33) goto label_0x43b374;
    r34 = [(id)r1 setNativeSideBarView:v8[0]];
    goto label_0x43b388;

label_0x43b374: ;
    r35 = [(id)r32 isEqualToString:@"AWEUserPersonalSearchButton"];
    if (!r35) goto label_0x43b388;
    r36 = [(id)r1 setNativeSearchView:v8[0]];
    if ((0 + 1) < r29) goto label_0x43b334;
    r37 = [(id)r28 countByEnumeratingWithState:&local_0xa0 objects:&local_0x220 count:16];
    if (r37) goto label_0x43b330;
    goto label_0x43b204;
    r38 = [(id)r1 setNativeBackView:r28];
    goto label_0x43b2d0;
    r39 = [(0 + 1) countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (r39) goto label_0x43b180;
    r40 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bca0, &local_0xe0, (v29 - 0x100));
    r41 = hook_or_fn_0x439c60(r1, 0x88bca0, &local_0xe0, (v29 - 0x100));
    if (!(r41 & 1)) goto label_0x43b51c;
    r42 = [(id)arg0 subviews];
    r43 = [(id)r42 countByEnumeratingWithState:&local_0x20 objects:&local_0x120 count:16];
    if (!r43) goto label_0x43b464;

label_0x43b42c: ;
    if ((*v8) == (*v8)) goto label_0x43b43c;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r42);
    if ((*v8)[0] == r40) goto label_0x43b44c;
    r45 = [(*v8)[0] setAlpha:0.0];
    if ((0 + 1) < r43) goto label_0x43b430;
    r46 = [(id)r42 countByEnumeratingWithState:&local_0x20 objects:&local_0x120 count:16];
    if (r46) goto label_0x43b42c;
    if (r40) goto label_0x43b498;
    r47 = [(id)arg0 bounds];
    r48 = [[DIInsProfileNavOverlay alloc] initWithFrame:CGRectMake(0.0, d1, d2, d3)];
    r49 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bca0, r48, 1);

label_0x43b498: ;
    r50 = [(id)r48 superview];
    if (r50 == arg0) goto label_0x43b4bc;
    r51 = [(id)arg0 addSubview:r48];

label_0x43b4bc: ;
    r52 = [(id)arg0 subviews];
    r53 = [(id)r52 lastObject];
    if (r53 == r48) goto label_0x43b4f4;
    r54 = [(id)arg0 bringSubviewToFront:r48];
    r55 = [(id)r48 frame];
    r56 = [(id)arg0 bounds];
    r57 = DY_SDK_CALL(CGRectEqualToRect, r56, r48);
    if ((r57 & 1)) goto label_0x43b510;
    r58 = [(id)arg0 bounds];
    r59 = [(id)r48 setFrame:CGRectMake(d0, d1, d2, d3)];
    r60 = [(id)r48 refreshWithBridge:r1];
    goto label_0x43b5b8;

label_0x43b51c: ;
    if (!r48) goto label_0x43b534;
    r61 = [(id)r48 removeFromSuperview];
    r62 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bca0, 0, 1);
    r63 = [(id)arg0 subviews];
    r64 = [(id)r63 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a0 count:16];
    if (!r64) goto label_0x43b5b4;

label_0x43b564: ;
    if ((*v8) == (*v8)) goto label_0x43b574;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r63);

label_0x43b574: ;
    r66 = [v8[0] setAlpha:1];
    r67 = hook_or_fn_0x42cb80(v8[0], @"AWEUserHomeShakeButton");
    if (!r67) goto label_0x43b59c;
    r68 = [(id)r1 isMine];
    r69 = hook_or_fn_0x43b820(r68, @"AWEUserHomeShakeButton");
    if (!r69) goto label_0x43b59c;
    r70 = [v8[0] setHidden:1];
    if ((0 + 1) < r64) goto label_0x43b568;
    r71 = [(id)r63 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a0 count:16];
    if (r71) goto label_0x43b564;
    if ((*stack_chk_guard) != v8) goto label_0x43b5d8;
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
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bca1, arg2, arg3);
    r3 = hook_or_fn_0x439c60(r1, 0x88bca1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x43b77c;
    r4 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r5 = [(id)arg0 traitCollection];
    r6 = [(id)r4 resolvedColorWithTraitCollection:r5];
    r7 = [(id)arg0 setBackgroundColor:r6];
    r8 = [(id)arg0 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r9) goto label_0x43b6d4;

label_0x43b69c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x43b6ac;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    if ((*v8)[0] == r2) goto label_0x43b6bc;
    r11 = [(*v8)[0] setAlpha:0.0];
    if ((0 + 1) < r9) goto label_0x43b6a0;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r12) goto label_0x43b69c;
    if (r2) goto label_0x43b700;
    r13 = [(id)arg0 bounds];
    r14 = [[DIInsProfileHeaderCardView alloc] initWithFrame:CGRectMake(0.0, d1, d2, d3)];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bca1, r14, 1);

label_0x43b700: ;
    r16 = [(id)r14 superview];
    if (r16 == arg0) goto label_0x43b720;
    r17 = [(id)arg0 addSubview:r14];

label_0x43b720: ;
    r18 = [(id)arg0 subviews];
    r19 = [(id)r18 lastObject];
    if (r19 == r14) goto label_0x43b754;
    r20 = [(id)arg0 bringSubviewToFront:r14];
    r21 = [(id)r14 frame];
    r22 = [(id)arg0 bounds];
    r23 = DY_SDK_CALL(CGRectEqualToRect, r22, r14);
    if ((r23 & 1)) goto label_0x43b770;
    r24 = [(id)arg0 bounds];
    r25 = [(id)r14 setFrame:CGRectMake(d0, d1, d2, d3)];
    r26 = [(id)r14 refreshWithBridge:r1];
    goto label_0x43b7fc;

label_0x43b77c: ;
    if (!r14) goto label_0x43b790;
    r27 = [(id)r14 removeFromSuperview];
    r28 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bca1, 0, 1);
    r29 = [(id)arg0 subviews];
    r30 = [(id)r29 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf8) count:16];
    if (!r30) goto label_0x43b7f8;

label_0x43b7b8: ;
    if ((*v8) == (*v8)) goto label_0x43b7c8;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);
    r32 = [(*v8)[0] alpha];
    if (d0 <= d8) goto label_0x43b7dc;
    r33 = [(*v8)[0] setAlpha:1];
    if ((0 + 1) < r30) goto label_0x43b7bc;
    r34 = [(id)r29 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf8) count:16];
    if (r34) goto label_0x43b7b8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x43b81c;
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
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(class_getInstanceVariable, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x43b8b0;
    r3 = DY_SDK_CALL(object_getIvar, arg0, r2, arg2, arg3);
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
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
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r3);
    if (!(r4 & 1)) goto label_0x43b94c;
    r5 = [0 allValues];

label_0x43b944: ;
    goto label_0x43b990;
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r6);
    if (!(r7 & 1)) goto label_0x43b964;
    goto label_0x43b990;

label_0x43b964: ;
    r8 = [NSSet class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r8);
    if (!(r9 & 1)) goto label_0x43b98c;
    r10 = [0 allObjects];
    goto label_0x43b944;

label_0x43b98c: ;
    r11 = [0 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r11) goto label_0x43ba18;

label_0x43b9b0: ;
    if ((*v8) == (*v8)) goto label_0x43b9c0;
    r12 = DY_SDK_CALL(objc_enumerationMutation, 0);
    r13 = [(*v8)[0] class];
    r14 = DY_SDK_CALL(NSStringFromClass, r13);
    r15 = [(id)r14 isEqualToString:@"AWEProfileAvatarStoryColorRingController"];
    if (!r15) goto label_0x43b9ec;
    r16 = [(id)arg0 setStoryRingCtrl:(*v8)[0]];
    goto label_0x43ba00;
    r17 = [(id)r14 isEqualToString:@"AWEProfileAvatarLiveController"];
    if (!r17) goto label_0x43ba00;
    r18 = [(id)arg0 setLiveCtrl:(*v8)[0]];
    if ((0 + 1) < r11) goto label_0x43b9b4;
    r19 = [0 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r19) goto label_0x43b9b0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x43ba3c;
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
    return *0x88ff00;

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
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x43bb30, arg2, arg3);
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
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x43d594;
    r3 = [(id)arg0 isHidden];
    if (!(r3 & 1)) goto label_0x43d5b8;

label_0x43d598: ;
    r4 = [(id)arg0 window];
    if (r4) goto label_0x43d5d8;
    goto label_0x43d5d4;
    r5 = [(id)arg0 alpha];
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
    r2 = [(id)arg0 window];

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
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x8901c8 = r1;
    r2 = [(id)g_data_0x8901c8 addObject:arg0];
    r3 = hook_or_fn_0x3812a4(r2, v30, arg0, arg3);
    if (!r3) goto label_0x43d6e8;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 boolForKey:@"DYInsSpeedLockGlass"];
    goto label_0x43d6ec;

label_0x43d6e8: ;

label_0x43d6ec: ;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf03);
    r7 = [(id)arg0 valueForKey:@"bottomBlackView"];

label_0x43d724: ;
    r8 = [(id)arg0 valueForKey:@"bottomBackGroundView"];

label_0x43d740: ;
    r9 = [(id)arg0 valueForKey:@"foldableBottomTextBackgroundView"];
    if (!(0 & 1)) goto label_0x43db74;

label_0x43d760: ;
    if (!r7) goto label_0x43d76c;
    r10 = [(id)r7 setAlpha:0.0];

label_0x43d76c: ;
    if (!r8) goto label_0x43d774;
    r11 = [(id)r8 setAlpha:0.0];

label_0x43d774: ;
    if (!r9) goto label_0x43d77c;
    r12 = [(id)r9 setAlpha:0.0];
    r13 = [@[@"downLockArrowView", @"bottomTextView", @"bottomSpeedTextView", @"bottomArrowView", @"drageToPureModeTextView"] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r13) goto label_0x43d8c4;

label_0x43d7c4: ;
    if ((*v8) == (*CGRectNull)) goto label_0x43d7d4;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@"downLockArrowView", @"bottomTextView", @"bottomSpeedTextView", @"bottomArrowView", @"drageToPureModeTextView"]);
    r15 = [(id)arg0 valueForKey:(*v8)[0]];

label_0x43d7ec: ;
    r16 = [UIView class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x43d88c;
    r18 = [(id)r15 isHidden];
    if ((r18 & 1)) goto label_0x43d88c;
    r19 = [(id)r15 alpha];
    if (d0 > d9) goto label_0x43d88c;
    r20 = [(id)r15 frame];
    r21 = DY_SDK_CALL(CGRectGetWidth, r20, r16);
    if (d0 > d10) goto label_0x43d88c;
    r22 = DY_SDK_CALL(CGRectGetHeight, r21, r16);
    if (d0 > d10) goto label_0x43d88c;
    r23 = DY_SDK_CALL(CGRectGetMinY, r22, r16);
    r24 = [(id)arg0 bounds];
    r25 = DY_SDK_CALL(CGRectGetHeight, r24, r16);
    if (d8 > (d0 * 0.5)) goto label_0x43d88c;
    r26 = DY_SDK_CALL(CGRectIsNull, r25, r16);
    if (!(r26 & 1)) goto label_0x43d874;
    goto label_0x43d88c;
    r27 = DY_SDK_CALL(CGRectUnion, r26, r16);
    if ((0 + 1) < r13) goto label_0x43d7c8;
    goto label_0x43d8b4;
    if (r16 != 1) goto label_0x43dbfc;
    r28 = DY_SDK_CALL(objc_begin_catch, r15, r16);
    r29 = DY_SDK_CALL(objc_end_catch, r28, r16);
    goto label_0x43d7ec;
    r30 = [@[@"downLockArrowView", @"bottomTextView", @"bottomSpeedTextView", @"bottomArrowView", @"drageToPureModeTextView"] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r30) goto label_0x43d7c4;
    r31 = DY_SDK_CALL(CGRectIsNull, r30, r16, &local_0x20, &local_0x60);
    if (!r31) goto label_0x43d8dc;
    if (!r6) goto label_0x43dba4;
    r32 = [(id)r6 setHidden:1];
    goto label_0x43dba4;
    r33 = NSUserDefaults.standardUserDefaults;
    r34 = [(id)r33 boolForKey:@"DYInsSpeedLockGlassClear"];
    if (!r6) goto label_0x43d9a8;
    r35 = DY_SDK_CALL(objc_getAssociatedObject, r6, 0x88bf04, @"DYInsSpeedLockGlassClear", &local_0x60);
    r36 = [(id)r35 boolValue];
    if (r34 == r36) goto label_0x43d980;
    r37 = [NSNumber numberWithBool:r34];
    r38 = DY_SDK_CALL(objc_setAssociatedObject, r6, 0x88bf04, r37, 1);
    r39 = hook_or_fn_0x43dc00(r34, 0x88bf04, r37, 1);
    r40 = [(id)r6 setEffect:r39];
    r41 = hook_or_fn_0x02b0e4(r39, 0x88bf04, r39, 1);
    if ((r41 & 1)) goto label_0x43d980;
    r42 = hook_or_fn_0x45f55c(r6, 1, r34, 1);

label_0x43d980: ;
    r43 = [(id)r6 superview];
    if (((r43 == arg0) & 1)) goto label_0x43da28;
    r44 = [(id)arg0 insertSubview:r6 atIndex:0];
    goto label_0x43da30;

label_0x43d9a8: ;
    r45 = hook_or_fn_0x43dc00(r34);
    r46 = [[UIVisualEffectView alloc] initWithEffect:r45];
    r47 = [(id)r46 setUserInteractionEnabled:0];
    r48 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf03, r46, 1);
    r49 = [(r43 == arg0)[0xba0] numberWithBool:r34];
    r50 = DY_SDK_CALL(objc_setAssociatedObject, r46, 0x88bf04, r49, 1);
    r51 = [(id)arg0 insertSubview:r46 atIndex:0];
    r52 = hook_or_fn_0x02b0e4(r51, 0x88bf04, r46, 0);
    if ((r52 & 1)) goto label_0x43da30;
    r53 = hook_or_fn_0x45f55c(r46, 1, r34, 0);
    goto label_0x43da30;
    r54 = [(id)arg0 sendSubviewToBack:r46];

label_0x43da30: ;
    r55 = DY_SDK_CALL(CGRectInset);
    r56 = [(id)arg0 bounds];
    r57 = DY_SDK_CALL(CGRectGetWidth, r56);
    r58 = [(id)arg0 bounds];
    r59 = DY_SDK_CALL(CGRectGetWidth, r58);
    if (!(d10 > d11)) goto label_0x43daa0;
    goto label_0x43dab0;

label_0x43daa0: ;
    r60 = [(id)r46 setHidden:0];
    r61 = [(id)r46 setFrame:CGRectMake(((d0 - d10) * 0.5), 0.5, d2, d3)];
    r62 = hook_or_fn_0x038560(r61, 26, 0, 0);
    if (!r62) goto label_0x43db0c;
    r63 = hook_or_fn_0x02b0e4(r62, 26, 0, 0);
    if (!r63) goto label_0x43db34;
    r64 = [(id)r46 setOverrideUserInterfaceStyle:((r34 != 0) ? 0 : 2)];
    r65 = [UICornerConfiguration capsuleConfiguration];
    r66 = [(id)r46 setCornerConfiguration:r65];
    goto label_0x43dba4;

label_0x43db0c: ;
    r67 = [(id)r46 layer];
    r68 = [(id)r67 setCornerRadius:d0];
    r69 = [(id)r46 setClipsToBounds:1];
    r70 = hook_or_fn_0x45f670(r46, 1);
    goto label_0x43dba4;

label_0x43db34: ;
    r71 = [(id)r46 layer];
    r72 = [(id)r71 setCornerRadius:d0];
    r73 = [(id)r46 setClipsToBounds:1];
    r74 = hook_or_fn_0x45f670(r46, 1);
    goto label_0x43dba4;
    if (w1 != 1) goto label_0x43dbfc;
    r75 = DY_SDK_CALL(objc_begin_catch, r74, 1);
    r76 = DY_SDK_CALL(objc_end_catch, r75, 1);
    if ((r71 & 1)) goto label_0x43d760;

label_0x43db74: ;
    if (!r46) goto label_0x43db88;
    r77 = [(id)r46 removeFromSuperview];
    r78 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf03, 0, 1);

label_0x43db88: ;
    if (!r7) goto label_0x43db94;
    r79 = [(id)r7 setAlpha:1];

label_0x43db94: ;
    if (!r8) goto label_0x43db9c;
    r80 = [(id)r8 setAlpha:1];

label_0x43db9c: ;
    if (!0) goto label_0x43dba4;
    r81 = [0 setAlpha:1];
    if ((*stack_chk_guard) != v8) goto label_0x43dbc8;
    return arg0;

label_0x43dbc8: ;
    if (w1 != 1) goto label_0x43dbfc;
    r82 = DY_SDK_CALL(objc_begin_catch);
    r83 = DY_SDK_CALL(objc_end_catch, r82);
    goto label_0x43d740;
    if (w1 != 1) goto label_0x43dbfc;
    r84 = DY_SDK_CALL(objc_begin_catch, r83);
    r85 = DY_SDK_CALL(objc_end_catch, r84);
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x43bf14;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 setClipsToBounds:0];
    r6 = CAShapeLayer.layer;
    r1->_bgLayer = r6;
    r7 = [UIColor clearColor];
    r8 = [(id)r7 CGColor];
    r9 = [r1->_bgLayer setFillColor:r8];
    r10 = [r1->_bgLayer setLineCap:(*kCALineCapRound)];
    r11 = [(id)r1 layer];
    r12 = [(id)r11 addSublayer:r1->_bgLayer];
    r13 = CAShapeLayer.layer;
    r1->_playedLayer = r13;
    r14 = [UIColor clearColor];
    r15 = [(id)r14 CGColor];
    r16 = [r1->_playedLayer setFillColor:r15];
    r17 = [r1->_playedLayer setLineCap:(*kCALineCapRound)];
    r18 = [(id)r1 layer];
    r19 = [(id)r18 addSublayer:r1->_playedLayer];
    r20 = CAGradientLayer.layer;
    r1->_gradLayer = r20;
    r21 = [r1->_gradLayer setStartPoint:r1->_playedLayer];
    r22 = [r1->_gradLayer setEndPoint:r1->_playedLayer];
    r23 = [UIColor colorWithRed:r1->_playedLayer green:v3 blue:v4 alpha:v5];
    r24 = [(id)r23 CGColor];
    r25 = [UIColor colorWithRed:r1->_playedLayer green:v3 blue:v4 alpha:v5];
    r26 = [(id)r25 CGColor];
    r27 = [UIColor colorWithRed:r1->_playedLayer green:v3 blue:v4 alpha:v5];
    r28 = [(id)r27 CGColor];
    r29 = [UIColor colorWithRed:r1->_playedLayer green:v3 blue:v4 alpha:v5];
    r30 = [(id)r29 CGColor];
    r31 = [NSArray arrayWithObjects:&local_0x18 count:4];
    r32 = [r1->_gradLayer setColors:r31];
    r33 = CAShapeLayer.layer;
    r1->_gradMaskLayer = r33;
    r34 = [UIColor clearColor];
    r35 = [(id)r34 CGColor];
    r36 = [r1->_gradMaskLayer setFillColor:r35];
    r37 = [UIColor whiteColor];
    r38 = [(id)r37 CGColor];
    r39 = [r1->_gradMaskLayer setStrokeColor:r38];
    r40 = [r1->_gradMaskLayer setLineCap:(*kCALineCapRound)];
    r41 = [r1->_gradLayer setMask:r1->_gradMaskLayer];
    r42 = [r1->_gradLayer setHidden:1];
    r43 = [(id)r1 layer];
    r44 = [(id)r43 addSublayer:r1->_gradLayer];
    r45 = CALayer.layer;
    r1->_thumbGlowLayer = r45;
    r46 = [UIColor colorWithWhite:r1->_gradLayer alpha:4];
    r47 = [(id)r46 CGColor];
    r48 = [r1->_thumbGlowLayer setBackgroundColor:r47];
    r49 = [(id)r1 layer];
    r50 = [(id)r49 addSublayer:r1->_thumbGlowLayer];
    r51 = CALayer.layer;
    r1->_thumbDotLayer = r51;
    r52 = [UIColor whiteColor];
    r53 = [(id)r52 CGColor];
    r54 = [r1->_thumbDotLayer setBackgroundColor:r53];
    r55 = [UIColor blackColor];
    r56 = [(id)r55 CGColor];
    r57 = [r1->_thumbDotLayer setShadowColor:r56];
    r58 = [r1->_thumbDotLayer setShadowOpacity:r56];
    r59 = [r1->_thumbDotLayer setShadowRadius:r56];
    r60 = [r1->_thumbDotLayer setShadowOffset:r56];
    r61 = [(id)r1 layer];
    r62 = [(id)r61 addSublayer:r1->_thumbDotLayer];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x43bf28;
    return r1;

label_0x43bf28: ;

label_0x43bf14: ;
    return (id)DYVal();
}

// [0x43bf2c..0x43bf70]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self->_displayLink invalidate];
    self->_displayLink = 0;
    r2 = [super dealloc];
    return;
}

// [0x43bf70..0x43bfc0]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4;
    r1 = [super didMoveToWindow];
    r2 = [self syncDisplayLinkState];
    r3 = [self window];
    if (!r3) goto label_0x43bfb8;
    r4 = [self redrawAll];

label_0x43bfb8: ;
    return;
}

// [0x43bfc0..0x43bff0]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2;
    r1 = [super setHidden:hidden];
    r2 = [self syncDisplayLinkState];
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
    r1 = [(id)v0 syncDisplayLinkState];
    [(id)v0 redrawAll];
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
    [(id)v0 redrawAll];
    return;
}

// [0x43c070..0x43c1a8]
- (void)syncDisplayLinkState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d0 = 0.0;
    r1 = [self window];
    if (!r1) goto label_0x43c128;
    r2 = [self isHidden];
    if ((r2 & 1)) goto label_0x43c128;
    r3 = [self alpha];
    if (d0 <= 0.02) goto label_0x43c128;
    r4 = [self styleMode];
    if (r4 == 1) goto label_0x43c0cc;
    r5 = [self styleMode];
    if (r5 != 4) goto label_0x43c15c;

label_0x43c0d0: ;
    if (self->_displayLink) goto label_0x43c154;
    r6 = [CADisplayLink displayLinkWithTarget:self selector:@selector(onTick:)];
    self->_displayLink = r6;
    r7 = hook_or_fn_0x038560(self->_displayLink, 15, 0, 0);
    if (!r7) goto label_0x43c170;
    r8 = DY_SDK_CALL(CAFrameRateRangeMake, r7, 15, 0, 0);
    r9 = [self->_displayLink setPreferredFrameRateRange:0];
    goto label_0x43c17c;

label_0x43c12c: ;
    if (!self->_displayLink) goto label_0x43c154;
    r10 = [self->_displayLink invalidate];
    self->_displayLink = 0;

label_0x43c148: ;
    return;

label_0x43c154: ;
    return;
    r11 = [self styleMode];
    if (r11 == 5) goto label_0x43c0d0;
    goto label_0x43c12c;

label_0x43c170: ;
    r12 = [self[self->_displayLink] setPreferredFramesPerSecond:30];

label_0x43c17c: ;
    r13 = [NSRunLoop mainRunLoop];
    r14 = [self[self->_displayLink] addToRunLoop:r13 forMode:(*NSRunLoopCommonModes)];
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
    r1 = [self window];
    if (!r1) goto label_0x43c1e0;
    r2 = [self isHidden];
    if (!(r2 & 1)) goto label_0x43c1f8;

label_0x43c1e4: ;
    r3 = [self syncDisplayLinkState];

label_0x43c1ec: ;
    return;
    r4 = [self alpha];
    if (d8 > 0.02) goto label_0x43c1e4;
    r5 = [onTick duration];
    self->_phase = 0.02;
    r6 = [self redrawAll];
    goto label_0x43c1ec;

label_0x43c1e0: ;
label_0x43c1f8: ;
    return;
}

// [0x43c254..0x43c284]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = [super layoutSubviews];
    r2 = [self redrawAll];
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
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30);
    if (d9 <= 12) goto label_0x43c2cc;
    return;

label_0x43c2cc: ;
    r5 = [self progress];
    r6 = [CATransaction begin];
    r7 = [CATransaction setDisableActions:1];
    r8 = [self bounds];
    r9 = [self->_bgLayer setFrame:CGRectMake((d9 + -8), 0.5, d2, d3)];
    r10 = [self bounds];
    r11 = [self->_playedLayer setFrame:CGRectMake((d9 + -8), 0.5, d2, d3)];
    r12 = [self bounds];
    r13 = [self->_gradLayer setFrame:CGRectMake((d9 + -8), 0.5, d2, d3)];
    r14 = [self bounds];
    r15 = [self->_gradMaskLayer setFrame:CGRectMake((d9 + -8), 0.5, d2, d3)];
    r16 = [self styleMode];
    if (r16 != 1) goto label_0x43c490;
    r17 = [self->_gradLayer setHidden:1];
    r18 = [self->_playedLayer setHidden:0];
    r19 = [UIBezierPath bezierPath];
    r20 = [(id)r19 moveToPoint:0];
    r21 = [(id)r19 addLineToPoint:0];
    r22 = [(id)r19 CGPath];
    r23 = [self->_bgLayer setPath:r22];
    r24 = [UIColor colorWithWhite:r22 alpha:v3];
    r25 = [(id)r24 CGColor];
    r26 = [self->_bgLayer setStrokeColor:r25];
    r27 = [self->_bgLayer setLineWidth:r25];
    r28 = [UIBezierPath bezierPath];
    r29 = [self dragging];
    r30 = DY_SDK_CALL(sin, r29, r25);
    r31 = [(id)r28 moveToPoint:r25];

label_0x43c438: ;
    if (d13 hi d11) goto label_0x43c5b4;
    r32 = DY_SDK_CALL(sin);
    r33 = [(id)r28 addLineToPoint:v2];
    goto label_0x43c438;
    r34 = [self styleMode];
    if (r34 != 2) goto label_0x43c6dc;
    r35 = [self->_playedLayer setHidden:1];
    r36 = [self[r19] setHidden:0];
    r37 = [self dragging];
    r38 = [UIBezierPath bezierPath];
    r39 = [(id)r38 moveToPoint:0];
    r40 = [(id)r38 addLineToPoint:0];
    r41 = [(id)r38 CGPath];
    r42 = [self->_bgLayer setPath:r41];
    r43 = [UIColor colorWithWhite:r41 alpha:v3];
    r44 = [(id)r43 CGColor];
    r45 = [self->_bgLayer setStrokeColor:r44];
    r46 = [self->_bgLayer setLineWidth:r44];
    r47 = [UIBezierPath bezierPath];
    r48 = [(id)r47 moveToPoint:r44];
    r49 = [(id)r47 addLineToPoint:r44];
    r50 = [(id)r47 CGPath];
    r51 = [self->_phase setPath:r50];
    r52 = [self->_phase setLineWidth:r50];
    r53 = [self dragging];

label_0x43c570: ;
    r54 = [self->_thumbGlowLayer setHidden:0];
    r55 = [self->_thumbDotLayer setHidden:0];
    r56 = [self->_thumbGlowLayer setFrame:CGRectMake((d15 - d10), (d14 - d10), (d10 + d10), d3)];

label_0x43c5a0: ;
    r57 = [(id)v0 setCornerRadius:d0];
    goto label_0x43c6a8;

label_0x43c5b4: ;
    r58 = [(id)r47 addLineToPoint:v2];
    r59 = [(id)r47 CGPath];
    r60 = [self->_thumbGlowLayer setPath:r59];
    r61 = [UIColor colorWithWhite:r59 alpha:v3];
    r62 = [(id)r61 CGColor];
    r63 = [self->_thumbGlowLayer setStrokeColor:r62];
    r64 = [self dragging];
    r65 = [self->_thumbGlowLayer setLineWidth:r62];
    r66 = [UIColor whiteColor];
    r67 = [(id)r66 CGColor];
    r68 = [self->_thumbGlowLayer setShadowColor:r67];
    r69 = [self->_thumbGlowLayer setShadowOpacity:r67];
    r70 = [self->_thumbGlowLayer setShadowRadius:r67];
    r71 = [self->_thumbGlowLayer setShadowOffset:r67];
    r72 = [self dragging];

label_0x43c66c: ;
    r73 = [self->_thumbGlowLayer setHidden:0];
    r74 = [self->_thumbDotLayer setHidden:0];
    r75 = [self->_thumbGlowLayer setFrame:CGRectMake((d11 - d10), (d9 - d10), (d10 + d10), d3)];
    r76 = [self->_thumbGlowLayer setCornerRadius:(d11 - d10)];

label_0x43c6a8: ;
    r77 = [self->_thumbDotLayer setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x43c6b4: ;
    r78 = [self->_thumbDotLayer setCornerRadius:d0];

label_0x43c6c4: ;
    [CATransaction commit];
    return;
    r79 = [self styleMode];
    if (r79 != 3) goto label_0x43c864;
    r80 = [self[r38] setHidden:1];
    r81 = [self->_thumbGlowLayer setHidden:0];
    r82 = [UIBezierPath bezierPath];
    r83 = [(id)r82 moveToPoint:0];
    r84 = [(id)r82 addLineToPoint:0];
    r85 = [(id)r82 CGPath];
    r86 = [self->_bgLayer setPath:r85];
    r87 = [UIColor colorWithWhite:r85 alpha:v3];
    r88 = [(id)r87 CGColor];
    r89 = [self->_bgLayer setStrokeColor:r88];
    r90 = [self->_bgLayer setLineWidth:r88];
    r91 = [UIBezierPath bezierPath];
    r92 = [(id)r91 moveToPoint:r88];
    r93 = [(id)r91 addLineToPoint:r88];
    r94 = [(id)r91 CGPath];
    r95 = [self->_thumbGlowLayer setPath:r94];
    r96 = [UIColor whiteColor];
    r97 = [(id)r96 CGColor];
    r98 = [self->_thumbGlowLayer setStrokeColor:r97];
    r99 = [self dragging];
    r100 = [self->_thumbGlowLayer setLineWidth:r97];
    r101 = [UIColor whiteColor];
    r102 = [(id)r101 CGColor];
    r103 = [self->_thumbGlowLayer setShadowColor:r102];
    r104 = [self->_thumbGlowLayer setShadowOpacity:r102];
    r105 = [self->_thumbGlowLayer setShadowRadius:r102];
    r106 = [self->_thumbGlowLayer setShadowOffset:r102];
    r107 = [self dragging];
    r108 = [self dragging];
    r109 = [self->_thumbGlowLayer setHidden:1];
    r110 = [self->_thumbDotLayer setHidden:0];
    r111 = [self->_thumbDotLayer setFrame:CGRectMake(3.4, 12, d2, d3)];
    goto label_0x43c6b4;
    r112 = [self styleMode];
    if (r112 != 4) goto label_0x43c9ac;
    r113 = [self[r82] setHidden:1];
    r114 = [self->_thumbGlowLayer setHidden:0];
    r115 = [UIBezierPath bezierPath];
    r116 = [UIBezierPath bezierPath];

label_0x43c904: ;
    if (0 == 46) goto label_0x43caf8;
    if (d9 hi 4) goto label_0x43c944;

label_0x43c944: ;
    r117 = DY_SDK_CALL(sin);
    r118 = [self dragging];
    r119 = [(id)r116 moveToPoint:v2];
    r120 = [(id)r116 addLineToPoint:v2];
    goto label_0x43c904;
    r121 = [self styleMode];
    if (r121 != 5) goto label_0x43cba4;
    r122 = [self->_thumbGlowLayer setHidden:1];
    r123 = [self[r115] setHidden:0];
    r124 = [UIBezierPath bezierPath];
    r125 = [(id)r124 moveToPoint:0];
    r126 = [(id)r124 addLineToPoint:0];
    r127 = [(id)r124 CGPath];
    r128 = [self->_bgLayer setPath:r127];
    r129 = [UIColor colorWithWhite:r127 alpha:v3];
    r130 = [(id)r129 CGColor];
    r131 = [self->_bgLayer setStrokeColor:r130];
    r132 = [self->_bgLayer setLineWidth:r130];
    r133 = [UIBezierPath bezierPath];
    r134 = [self dragging];
    r135 = DY_SDK_CALL(sin, r134, r130);
    r136 = [(id)r133 moveToPoint:r130];

label_0x43caa0: ;
    if (d14 hi d13) goto label_0x43cc48;
    r137 = DY_SDK_CALL(sin);
    r138 = [(id)r133 addLineToPoint:v2];
    goto label_0x43caa0;
    r139 = [(id)r124 CGPath];
    r140 = [self->_bgLayer setPath:r139];
    r141 = [UIColor colorWithWhite:r139 alpha:v3];
    r142 = [(id)r141 CGColor];
    r143 = [self->_bgLayer setStrokeColor:r142];
    r144 = [self->_bgLayer setLineWidth:r142];
    r145 = [(id)r133 CGPath];
    r146 = [self->_phase setPath:r145];
    r147 = [UIColor colorWithWhite:r145 alpha:v3];
    r148 = [(id)r147 CGColor];
    r149 = [self->_phase setStrokeColor:r148];
    r150 = [self->_phase setLineWidth:r148];
    r151 = [self->_phase setShadowOpacity:r148];
    r152 = [self->_thumbGlowLayer setHidden:1];
    r153 = [self->_thumbDotLayer setHidden:1];
    goto label_0x43c6bc;
    r154 = [self styleMode];
    if (r154 != 6) goto label_0x43cc9c;
    r155 = [self[r124] setHidden:1];
    r156 = [self->_phase setHidden:0];
    r157 = [UIBezierPath bezierPath];
    r158 = [UIBezierPath bezierPath];

label_0x43cc08: ;
    if (0 == 38) goto label_0x43ce08;
    r159 = [((d10 ls d11) ? r158 : r157) moveToPoint:v2];
    r160 = [((d10 ls d11) ? r158 : r157) addLineToPoint:v2];
    goto label_0x43cc08;

label_0x43cc48: ;
    r161 = [(id)r158 addLineToPoint:v2];
    r162 = [(id)r158 CGPath];
    r163 = [self[((d10 ls d11) ? r158 : r157)] setPath:r162];
    r164 = [self dragging];
    r165 = [self[((d10 ls d11) ? r158 : r157)] setLineWidth:r162];
    r166 = [self dragging];
    goto label_0x43c66c;
    r167 = [self styleMode];
    if (r167 != 7) goto label_0x43cf08;
    r168 = [self->_phase setHidden:1];
    r169 = [self[r157] setHidden:0];
    r170 = [self dragging];
    r171 = [UIBezierPath bezierPath];
    r172 = [(id)r171 moveToPoint:0];
    r173 = [(id)r171 addLineToPoint:0];
    r174 = [(id)r171 moveToPoint:0];
    r175 = [(id)r171 addLineToPoint:0];
    r176 = [(id)r171 CGPath];
    r177 = [self->_bgLayer setPath:r176];
    r178 = [UIColor colorWithWhite:r176 alpha:v3];
    r179 = [(id)r178 CGColor];
    r180 = [self->_bgLayer setStrokeColor:r179];
    r181 = [self->_bgLayer setLineWidth:r179];
    r182 = [UIBezierPath bezierPath];
    r183 = [(id)r182 moveToPoint:r179];
    r184 = [(id)r182 addLineToPoint:r179];
    r185 = [(id)r182 moveToPoint:r179];
    r186 = [(id)r182 addLineToPoint:r179];
    r187 = [(id)r182 CGPath];
    r188 = [self[((d10 ls d11) ? r158 : r157)] setPath:r187];
    r189 = [self dragging];
    r190 = [self[((d10 ls d11) ? r158 : r157)] setLineWidth:r187];
    r191 = [self dragging];
    r192 = [self dragging];
    goto label_0x43c838;
    r193 = [(id)r171 CGPath];
    r194 = [self->_bgLayer setPath:r193];
    r195 = [UIColor colorWithWhite:r193 alpha:v3];
    r196 = [(id)r195 CGColor];
    r197 = [self->_bgLayer setStrokeColor:r196];
    r198 = [self dragging];
    r199 = [self->_bgLayer setLineWidth:r196];
    r200 = [(id)r182 CGPath];
    r201 = [self[@selector(iconOnlyMode)] setPath:r200];
    r202 = [UIColor colorWithWhite:r200 alpha:v3];
    r203 = [(id)r202 CGColor];
    r204 = [self[@selector(iconOnlyMode)] setStrokeColor:r203];
    r205 = [self dragging];
    r206 = [self[@selector(iconOnlyMode)] setLineWidth:r203];
    r207 = [UIColor whiteColor];
    r208 = [(id)r207 CGColor];
    r209 = [self[@selector(iconOnlyMode)] setShadowColor:r208];
    r210 = [self[@selector(iconOnlyMode)] setShadowOpacity:r208];
    r211 = [self[@selector(iconOnlyMode)] setShadowRadius:r208];
    r212 = [self[@selector(iconOnlyMode)] setShadowOffset:r208];
    r213 = [self dragging];
    goto label_0x43c570;
    r214 = [self styleMode];
    if (r214 != 8) goto label_0x43c6c4;
    r215 = [self[r171] setHidden:1];
    r216 = [self[@selector(iconOnlyMode)] setHidden:0];
    r217 = [self dragging];
    r218 = [UIBezierPath bezierPath];
    r219 = [(id)r218 moveToPoint:0];
    r220 = [(id)r218 addLineToPoint:0];
    r221 = [(id)r218 CGPath];
    r222 = [self->_bgLayer setPath:r221];
    r223 = [UIColor colorWithWhite:r221 alpha:v3];
    r224 = [(id)r223 CGColor];
    r225 = [self->_bgLayer setStrokeColor:r224];
    r226 = [self->_bgLayer setLineWidth:r224];
    r227 = [UIBezierPath bezierPath];
    r228 = [(id)r227 moveToPoint:r224];
    r229 = [(id)r227 addLineToPoint:r224];
    r230 = [(id)r227 CGPath];
    r231 = [self[@selector(iconOnlyMode)] setPath:r230];
    r232 = [UIColor colorWithWhite:r230 alpha:v3];
    r233 = [(id)r232 CGColor];
    r234 = [self[@selector(iconOnlyMode)] setStrokeColor:r233];
    r235 = [self[@selector(iconOnlyMode)] setLineWidth:r233];
    r236 = [UIColor whiteColor];
    r237 = [(id)r236 CGColor];
    r238 = [self[@selector(iconOnlyMode)] setShadowColor:r237];
    r239 = [self[@selector(iconOnlyMode)] setShadowOpacity:r237];
    r240 = [self[@selector(iconOnlyMode)] setShadowRadius:r237];
    r241 = [self[@selector(iconOnlyMode)] setShadowOffset:r237];
    r242 = [self dragging];
    r243 = [self->_thumbGlowLayer setHidden:0];
    r244 = [self->_thumbDotLayer setHidden:0];
    r245 = [self->_thumbGlowLayer setFrame:CGRectMake(8, 11.5, ((d14 - d8) * 1.7), d3)];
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

// [0x43d0c0..0x43d0fc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
