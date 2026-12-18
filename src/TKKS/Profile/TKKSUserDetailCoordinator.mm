// ============================================================================
//  TKKSUserDetailCoordinator.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailCoordinator : NSObject <TKKSUserDetailNavBarDelegate, TKKSUserDetailHeaderDelegate, TKKSProfileTabPillBarDelegate>
//  Layout    : Binary Class @ 0x881380 | Instance Size: 352 bytes
//  Members   : 46 ivars, 50 properties, 143 methods, 25 helper/hook funcs
//  Class Refs: AWENormalModeTabBarGeneralButton, AWEProfileExtensionAreaHelper, AWEProfileKMPCardEntryBridge, AWERouter, DKPromptContent, NSArray, NSCharacterSet, NSDictionary (+40 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0e2b18..0x0e2b98] // Refs: TKKSConfig, TKKSTabBarHook
DYVal hook_or_fn_0x0e2b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x0e2b8c;
    if ((g_data_0x88bdec & 1)) goto label_0x0e2b8c;
    *0x88d120 = /* weak */ arg0;
    r1 = hook_or_fn_0x0e0cdc(arg0, arg0, arg2, arg3);
    if (!r1) goto label_0x0e2b84;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 homeDockEnabled];
    if (!r3) goto label_0x0e2b84;
    r4 = [(id)r1 scheduleDock];
    goto label_0x0e2b88;
    r5 = [TKKSTabBarHook applyFloatingGlassStyleToTabBar:arg0];

label_0x0e2b8c: ;
    return arg0;

label_0x0e2b84: ;
label_0x0e2b88: ;
    return (DYVal)DYVal();
}

// [0x0e2b98..0x0e2c14] // Refs: TKKSConfig, TKKSTabBarHook
DYVal hook_or_fn_0x0e2b98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x0e2c08;
    if ((g_data_0x88bdec & 1)) goto label_0x0e2c08;
    *0x88d120 = /* weak */ arg0;
    r1 = hook_or_fn_0x0e0cdc(arg0, arg0, arg2, arg3);
    if (!r1) goto label_0x0e2c00;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 homeDockEnabled];
    if (!r3) goto label_0x0e2c00;
    r4 = [(id)r1 sync];
    goto label_0x0e2c04;
    r5 = [TKKSTabBarHook applyFloatingGlassStyleToTabBar:arg0];

label_0x0e2c08: ;
    return arg0;

label_0x0e2c00: ;
label_0x0e2c04: ;
    return (DYVal)DYVal();
}

// [0x0e2c14..0x0e2c6c] // GlobalBlock struct @ 0x73d2e8 | Refs: TKKSTabBarHook
DYVal __global_block_invoke_0x0e2c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (*0x88d120) goto label_0x0e2c40;
    r1 = hook_or_fn_0x0e0d70(g_data_0x88d150, arg1, arg2, arg3);
    if (!r1) goto label_0x0e2c64;

label_0x0e2c40: ;
    *0x88d120 = /* weak */ v0;
    r2 = [TKKSTabBarHook applyFloatingGlassStyleToTabBar:v0];
    r3 = [(id)v0 setNeedsLayout];
    r4 = [(id)v0 layoutIfNeeded];
    return v0;

label_0x0e2c64: ;
    return v0;
}

// [0x0e2c6c..0x0e2d38] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e2c6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if ((g_data_0x88bded & 1)) goto label_0x0e2ca8;
    r1 = [(id)g_data_0x88d138 superview];
    if (!r1) goto label_0x0e2d2c;

label_0x0e2ca8: ;
    g_data_0x88bded = 0;
    *0x88d140 = /* weak */ 0;
    *0x88d148 = /* weak */ 0;
    r2 = [(id)g_data_0x88d138 setHidden:1];
    r3 = [(id)g_data_0x88d138 removeFromSuperview];
    g_data_0x88d138 = 0;
    if (!*0x88d120) goto label_0x0e2d2c;
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 homeDockEnabled];
    if (!r5) goto label_0x0e2d2c;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, 1);
    if (!r6) goto label_0x0e2d28;
    r7 = [(id)r6 sync];

label_0x0e2d2c: ;
    return arg0;

label_0x0e2d28: ;
    return (DYVal)DYVal();
}

// [0x0e2d38..0x0e3d18] // Refs: NSDictionary, TKKSConfig, TKKSRuntime, UIColor
DYVal hook_or_fn_0x0e2d38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220;
    DYVal local_0xc8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v4, v5, v9;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!(r2 & 1)) goto label_0x0e3cf4;
    if (!*0x88d120) goto label_0x0e3cf8;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, arg2, v30);
    if (!r3) goto label_0x0e3cf4;
    r4 = [(id)r3 applied];
    if (!r4) goto label_0x0e3cf4;
    if (!arg1) goto label_0x0e2dc0;
    goto label_0x0e2de8;

label_0x0e2dc0: ;
    r5 = [(id)arg0 viewControllers];
    r6 = [(id)r5 firstObject];
    if (!r6) goto label_0x0e3cf0;
    r7 = [(id)r6 isViewLoaded];
    if (!r7) goto label_0x0e3cf0;
    r8 = [(id)r6 view];
    if (!r8) goto label_0x0e3cf0;
    r9 = [(id)r6 view];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectGetWidth, r10);
    r12 = [(id)r9 bounds];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12);
    if (d8 > 80) goto label_0x0e3cec;
    r14 = [*0x88d120 bounds];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14);
    if (200 <= 30) goto label_0x0e2e70;
    r16 = [*0x88d120 bounds];
    r17 = DY_SDK_CALL(CGRectGetHeight, r16);
    goto label_0x0e2e80;
    r18 = [(id)r9 safeAreaInsets];
    r19 = [(id)g_data_0x88d138 removeFromSuperview];
    r20 = [(id)r3 bar];
    if (!r20) goto label_0x0e2f38;
    r21 = [(id)r3 applied];
    if (!r21) goto label_0x0e2f38;
    r22 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 30, d2, d3)];
    r23 = [UIColor clearColor];
    r24 = [(id)r22 setBackgroundColor:r23];
    r25 = [(id)r22 setUserInteractionEnabled:0];
    r26 = [(id)r22 setClipsToBounds:0];
    r27 = [(id)r3 lastDockLightMode];
    if (!(r27 & 1)) goto label_0x0e2f40;
    r28 = [UIColor blackColor];
    goto label_0x0e2f4c;

label_0x0e2f38: ;
    goto label_0x0e3c08;

label_0x0e2f40: ;
    r29 = [(id)v0 whiteColor];

label_0x0e2f4c: ;
    r30 = [(id)v0 colorWithAlphaComponent:v2];
    r31 = [(id)r3 idleCollapsed];
    if (!r31) goto label_0x0e2fac;
    r32 = [(id)r3 idleCollapseBtn];
    if (!r32) goto label_0x0e2fac;
    r33 = [(id)r3 idleCollapseBtn];
    r34 = [(id)r33 isHidden];
    if (!(r34 & 1)) goto label_0x0e3260;
    r35 = [(id)r3 systemDock];
    r36 = [(id)r35 activePlatter];
    if (!r36) goto label_0x0e307c;
    r37 = [(id)r3 systemDock];
    r38 = [(id)r37 activePlatter];
    r39 = [(id)r38 isDescendantOfView:r20];
    if (!r39) goto label_0x0e3080;
    r40 = [(id)r3 systemDock];
    r41 = [(id)r40 activePlatter];
    r42 = [(id)r3 systemDock];
    r43 = [(id)r42 activePlatter];
    r44 = [(id)r43 bounds];
    r45 = [(id)r41 convertRect:r20 toView:v3];
    r46 = DY_SDK_CALL(CGRectIsEmpty, r40, r20);
    if ((r46 & 1)) goto label_0x0e3098;
    r47 = DY_SDK_CALL(CGRectIsNull, r46, r20);
    if (!r47) goto label_0x0e30b4;

label_0x0e3098: ;
    r48 = [(id)r3 navigation];
    r49 = [(id)r48 frame];
    r50 = DY_SDK_CALL(CGRectIsEmpty, r48);
    if ((r50 & 1)) goto label_0x0e3978;
    r51 = DY_SDK_CALL(CGRectGetWidth, r50);
    if (d0 <= 60) goto label_0x0e3978;
    r52 = hook_or_fn_0x0dd384(r51);
    r53 = [(id)r52 setOverrideUserInterfaceStyle:((r27 != 0) ? 1 : (1 + 1))];
    r54 = [(id)r52 setFrame:CGRectMake(d0, 60, d2, d3)];
    r55 = DY_SDK_CALL(CGRectGetHeight, r54, ((r27 != 0) ? 1 : (1 + 1)));
    r56 = [(id)r52 setCornerRadius:(d0 * 0.5)];
    r57 = [(id)r22 addSubview:r52];
    r58 = [(id)r3 systemTabChoices];
    r59 = [(id)r58 count];
    if (!r59) goto label_0x0e396c;
    r60 = [(id)r3 systemDock];
    r61 = [(id)r60 selectedItem];
    if (!r61) goto label_0x0e31b8;
    r62 = [(id)r3 systemDock];
    r63 = [(id)r62 items];
    r64 = [(id)r3 systemDock];
    r65 = [(id)r64 selectedItem];
    r66 = [(id)r63 indexOfObjectIdenticalTo:r65];
    if (r66 != 9223372036854775807) goto label_0x0e32e4;

label_0x0e31b8: ;

label_0x0e31bc: ;
    r67 = [(id)r3 tabController];
    r68 = [TKKSRuntime safeIntegerFrom:r67 selectors:@[@"selectedIndex"] defaultValue:0];
    r69 = DY_SDK_CALL(CGRectGetWidth, r67, r67, @[@"selectedIndex"]);
    r70 = DY_SDK_CALL(CGRectGetHeight, r69, r67, @[@"selectedIndex"]);
    if (((((r68 > r59) ? r68 : -1) >> 63) & 1)) goto label_0x0e34d4;
    if (((r68 > r59) ? r68 : -1) >= r59) goto label_0x0e34d4;
    r71 = [[UIView alloc] initWithFrame:CGRectMake((d0 + -8), 3, d2, d3)];
    if (!r27) goto label_0x0e3470;
    goto label_0x0e347c;

label_0x0e3260: ;
    r72 = [(id)r3 idleCollapseBtn];
    r73 = [(id)r72 frame];
    r74 = DY_SDK_CALL(CGRectIsEmpty, r72);
    if ((r74 & 1)) goto label_0x0e3bf4;
    r75 = hook_or_fn_0x0dd384(r74);
    r76 = [(id)r75 setOverrideUserInterfaceStyle:((r27 != 0) ? 1 : (1 + 1))];
    r77 = [(id)r75 setFrame:CGRectMake(d0, d1, d2, d3)];
    r78 = DY_SDK_CALL(CGRectGetHeight, r77, ((r27 != 0) ? 1 : (1 + 1)));
    r79 = [(id)r75 setCornerRadius:(d0 * 0.5)];
    r80 = [(id)r22 addSubview:r75];
    r81 = [(id)r3 idleCollapseAvatarView];
    r82 = [(id)r81 isHidden];
    if (!r82) goto label_0x0e32ec;
    goto label_0x0e33cc;

label_0x0e32e4: ;
    if (((((r68 > r59) ? r68 : -1) >> 63) & 1)) goto label_0x0e31bc;
    goto label_0x0e31f8;

label_0x0e32ec: ;
    r83 = [(id)r3 idleCollapseAvatarView];
    r84 = [(id)r83 image];
    if (!r84) goto label_0x0e33cc;
    r85 = [(id)r3 idleCollapseAvatarView];
    r86 = [(id)r85 frame];
    r87 = DY_SDK_CALL(CGRectIsEmpty, r85);
    if (!r87) goto label_0x0e3358;
    r88 = DY_SDK_CALL(CGRectInset, r87);
    r89 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r90 = [(id)r3 idleCollapseAvatarView];
    r91 = [(id)r90 image];
    r92 = [(id)r89 setImage:r91];
    r93 = [(id)r89 setContentMode:2];
    r94 = [(id)r89 setClipsToBounds:1];
    r95 = [(id)r89 bounds];
    r96 = DY_SDK_CALL(CGRectGetWidth, r95, 1);
    r97 = [(id)r89 layer];
    r98 = [(id)r97 setCornerRadius:0.0];
    goto label_0x0e344c;

label_0x0e33cc: ;
    r99 = [(id)r3 idleCollapseIconView];
    r100 = [(id)r99 image];
    if (!r100) goto label_0x0e3bf0;
    r101 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r102 = [(id)r101 setAutoresizingMask:18];
    r103 = [(id)r3 idleCollapseIconView];
    r104 = [(id)r103 image];
    r105 = [(id)r101 setImage:r104];
    r106 = [(id)r101 setContentMode:4];
    r107 = [(id)r101 setTintColor:v0];

label_0x0e344c: ;
    r108 = [(id)r75 contentView];
    r109 = [(id)r108 addSubview:r101];
    goto label_0x0e3bec;

label_0x0e3470: ;

label_0x0e347c: ;
    r110 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r111 = [(id)r101 setBackgroundColor:r110];
    r112 = [(id)r101 layer];
    r113 = [(id)r112 setCornerRadius:0.5];
    r114 = [(id)r52 contentView];
    r115 = [(id)r114 addSubview:r101];

label_0x0e34d4: ;
    r116 = [(id)r3 systemTabShowsTitles];

label_0x0e353c: ;
    if (r59 == 0) goto label_0x0e396c;
    r117 = [(id)r58 objectAtIndexedSubscript:0];
    r118 = [(id)r3 systemDock];
    r119 = [(id)r118 items];
    r120 = [(id)r119 count];
    if (0 >= r120) goto label_0x0e35f8;
    r121 = [(id)r3 systemDock];
    r122 = [(id)r121 items];
    r123 = [(id)r122 objectAtIndexedSubscript:0];
    if (r108 != 0) goto label_0x0e3600;
    r124 = [(id)r123 selectedImage];
    if (!r124) goto label_0x0e3614;
    goto label_0x0e3648;

label_0x0e35f8: ;
    goto label_0x0e3658;

label_0x0e3600: ;
    r125 = [(id)v0 image];
    goto label_0x0e3630;

label_0x0e3614: ;
    r126 = [(id)r123 image];
    if (r108 != 0) goto label_0x0e3648;
    if (r126) goto label_0x0e3684;

label_0x0e3658: ;
    r127 = hook_or_fn_0x0dc01c(r117, r116, (r108 == 0), r27);
    if (!r127) goto label_0x0e3960;
    r128 = [(id)r127 size];
    r129 = [(id)r127 size];
    r130 = [[UIImageView alloc] initWithImage:r127];
    r131 = [(id)r130 setTintColor:((r108 == 0) ? @selector(iconOnlyMode) : v9)];
    r132 = [(id)r130 setContentMode:1];
    r133 = DY_SDK_CALL(CGRectGetMidX, r132, r116, 1, r27);
    r134 = DY_SDK_CALL(CGRectGetMidY, r133, r116, 1, r27);
    r135 = [(id)r130 setFrame:CGRectMake((d14 / 1), 3, d2, d3)];
    r136 = [(id)r52 contentView];
    r137 = [(id)r136 addSubview:r130];
    r138 = [(id)r3 systemDock];
    r139 = [(id)r138 items];
    r140 = [(id)r139 count];
    if (0 >= r140) goto label_0x0e3954;
    r141 = [(id)r3 systemDock];
    r142 = [(id)r141 items];
    r143 = [(id)r142 objectAtIndexedSubscript:0];
    r144 = [(id)r143 badgeValue];
    r145 = [(id)r144 length];
    if (!r145) goto label_0x0e394c;
    r146 = [r22[0xd70] shared];
    r147 = [(id)r146 dockHidesUnreadBadges];
    if ((r147 & 1)) goto label_0x0e394c;
    r148 = [[UILabel alloc] init];
    r149 = [(id)r148 setText:r144];
    r150 = [UIFont systemFontOfSize:r144 weight:r27];
    r151 = [(id)r148 setFont:r150];
    r152 = [UIColor whiteColor];
    r153 = [(id)r148 setTextColor:r152];
    r154 = [(id)r148 setTextAlignment:1];
    r155 = [UIColor colorWithRed:1 green:r27 blue:v4 alpha:v5];
    r156 = [(id)r148 setBackgroundColor:r155];
    r157 = [(id)r148 setClipsToBounds:1];
    r158 = [(id)r148 font];
    r159 = [NSDictionary dictionaryWithObjects:(v29 - 0xa8) forKeys:(v29 - 0xb0) count:1];
    r160 = [(id)r144 sizeWithAttributes:r159];
    r161 = [(id)r130 frame];
    r162 = DY_SDK_CALL(CGRectGetMaxX, r161, r116, r159, (v29 - 0xb0));
    r163 = DY_SDK_CALL(CGRectGetMinY, r162, r116, r159, (v29 - 0xb0));
    r164 = [(id)r148 setFrame:CGRectMake(17, (17 + 1), d2, 17)];
    r165 = [(id)r148 layer];
    r166 = [(id)r165 setCornerRadius:8.5];
    r167 = [(id)r52 contentView];
    r168 = [(id)r167 addSubview:r148];
    goto label_0x0e353c;

label_0x0e3978: ;
    r169 = [(id)r3 publish];
    if (!r169) goto label_0x0e3bf4;
    r170 = [(id)r3 publish];
    r171 = [(id)r170 isHidden];
    if ((r171 & 1)) goto label_0x0e3be4;
    r172 = [(id)r3 publish];
    r173 = [(id)r172 frame];
    r174 = DY_SDK_CALL(CGRectIsEmpty, r173);
    if ((r174 & 1)) goto label_0x0e3bf4;
    r175 = [(id)r3 publish];
    r176 = [(id)r175 frame];
    r177 = hook_or_fn_0x0dd384(r175);
    r178 = [(id)r177 setOverrideUserInterfaceStyle:((r27 != 0) ? 1 : (1 + 1))];
    r179 = [(id)r177 setFrame:CGRectMake(d0, d1, d2, d3)];
    r180 = DY_SDK_CALL(CGRectGetHeight, r179, ((r27 != 0) ? 1 : (1 + 1)));
    r181 = [(id)r177 setCornerRadius:(d0 * 0.5)];
    r182 = [(id)r177 layoutIfNeeded];
    r183 = [(id)r22 addSubview:r177];
    r184 = [(id)r3 publishAvatarView];
    if (!r184) goto label_0x0e3b14;
    r185 = [(id)r3 publishAvatarView];
    r186 = [(id)r185 isHidden];
    if (!(r186 & 1)) goto label_0x0e3a60;
    goto label_0x0e3b14;

label_0x0e3a60: ;
    r187 = [(id)r3 publishAvatarView];
    r188 = [(id)r187 image];
    if (!r188) goto label_0x0e3b14;
    r189 = DY_SDK_CALL(CGRectInset, r184);
    r190 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r191 = [(id)r190 setAutoresizingMask:18];
    r192 = [(id)r3 publishAvatarView];
    r193 = [(id)r192 image];
    r194 = [(id)r190 setImage:r193];
    r195 = [(id)r190 setContentMode:2];
    r196 = [(id)r190 setClipsToBounds:1];
    r197 = DY_SDK_CALL(CGRectGetWidth, r196, 1);
    r198 = [(id)r190 layer];
    r199 = [(id)r198 setCornerRadius:0.0];
    goto label_0x0e3bc4;

label_0x0e3b14: ;
    r200 = [(id)r3 plusGlyph];
    if (!r200) goto label_0x0e3bec;
    r201 = [(id)r3 plusGlyph];
    r202 = [(id)r201 isHidden];
    if ((r202 & 1)) goto label_0x0e3bdc;
    r203 = [(id)r3 plusGlyph];
    r204 = [(id)r203 image];
    if (!r204) goto label_0x0e3bec;
    r205 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r206 = [(id)r205 setAutoresizingMask:18];
    r207 = [(id)r3 plusGlyph];
    r208 = [(id)r207 image];
    r209 = [(id)r205 setImage:r208];
    r210 = [(id)r205 setContentMode:4];
    r211 = [(id)r205 setTintColor:v0];

label_0x0e3bc4: ;
    r212 = [(id)r177 contentView];
    r213 = [(id)r212 addSubview:r205];

label_0x0e3bdc: ;
    goto label_0x0e3bf0;

label_0x0e3bec: ;
    g_data_0x88d138 = r22;
    if (!g_data_0x88d138) goto label_0x0e3cec;
    r214 = [(id)g_data_0x88d138 setAutoresizingMask:10];
    r215 = [(id)g_data_0x88d138 layer];
    r216 = [(id)r215 setZPosition:10];
    r217 = [(id)r9 addSubview:g_data_0x88d138];
    r218 = [(id)r9 bringSubviewToFront:g_data_0x88d138];
    *0x88d138 = /* weak */ r9;
    if (!arg2) goto label_0x0e3c78;
    *0x88d148 = /* weak */ arg2;

label_0x0e3c78: ;
    g_data_0x88bded = 1;
    g_data_0x88d160 = (g_data_0x88d160 + 1);
    r219 = hook_or_fn_0x0e3fec(arg0);
    *(v29 - 0xa8) = /* weak */ arg0;
    r220 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0xc8);
    if ((*stack_chk_guard) != &hook_or_fn_0x0e44b0) goto label_0x0e3d14;
    return arg0;

label_0x0e3d14: ;

label_0x0e2de8: ;
label_0x0e2e70: ;
label_0x0e2e80: ;
label_0x0e2fac: ;
label_0x0e307c: ;
label_0x0e3080: ;
label_0x0e30b4: ;
label_0x0e31f8: ;
label_0x0e3358: ;
label_0x0e3630: ;
label_0x0e3648: ;
label_0x0e3684: ;
label_0x0e394c: ;
label_0x0e3954: ;
label_0x0e3960: ;
label_0x0e396c: ;
label_0x0e3be4: ;
label_0x0e3bf0: ;
label_0x0e3bf4: ;
label_0x0e3c08: ;
label_0x0e3cec: ;
label_0x0e3cf0: ;
label_0x0e3cf4: ;
label_0x0e3cf8: ;
    return (DYVal)DYVal();
}

// [0x0e3d18..0x0e3e30]
DYVal hook_or_fn_0x0e3d18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30, local_0x60;
    DYVal v29;
    r1 = [(id)arg0 transitionCoordinator];
    if (!r1) goto label_0x0e3dcc;
    *(v29 - 0x48) = /* weak */ arg0;
    r2 = [(id)r1 animateAlongsideTransition:&local_0x60 completion:&local_0x30];
    goto label_0x0e3e08;
    *(v29 - 0x48) = /* weak */ arg0;
    r3 = DY_SDK_CALL(dispatch_time, 0, 0x16a65700, &local_0x60, &local_0x30);
    r4 = DY_SDK_CALL(dispatch_after, r3, dispatch_main_q, &local_0x0, &local_0x30);

label_0x0e3e08: ;
    return arg0;
    r5 = __Unwind_Resume(arg0);

label_0x0e3dcc: ;
    return (DYVal)DYVal();
}

// [0x0e3e30..0x0e3e54]
DYVal hook_or_fn_0x0e3e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x0e3fec(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x0e3e54..0x0e3e90]
DYVal hook_or_fn_0x0e3e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (g_data_0x88d160 != arg0[0x28]) goto label_0x0e3e8c;
    r1 = hook_or_fn_0x0e2c6c(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x0e3e8c: ;
    return v0;
}

// [0x0e3e90..0x0e3f40]
DYVal hook_or_fn_0x0e3e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (g_data_0x88d160 != arg0[0x28]) goto label_0x0e3eb4;
    return arg0;

label_0x0e3eb4: ;
    if (!*(v0 + 0x20)) goto label_0x0e3eec;
    r1 = [(id)*(v0 + 0x20) transitionCoordinator];
    if (!r1) goto label_0x0e3eec;
    r2 = hook_or_fn_0x0e3d18(*(v0 + 0x20));
    goto label_0x0e3f34;

label_0x0e3eec: ;
    if (!*0x88d148) goto label_0x0e3f18;
    r3 = [*0x88d148 state];
    if (r3 == 1) goto label_0x0e3f20;
    r4 = [*0x88d148 state];
    if (r4 == 2) goto label_0x0e3f20;

label_0x0e3f18: ;
    r5 = hook_or_fn_0x0e3f40();
    if (!r5) goto label_0x0e3f28;
    r6 = hook_or_fn_0x0e3d18(*(v0 + 0x20));
    goto label_0x0e3f30;

label_0x0e3f28: ;
    r7 = hook_or_fn_0x0e2c6c(*(v0 + 0x20));

label_0x0e3f34: ;
    return *(v0 + 0x20);

label_0x0e3f20: ;
label_0x0e3f30: ;
    return (DYVal)DYVal();
}

// [0x0e3f40..0x0e3fec]
DYVal hook_or_fn_0x0e3f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, arg2, arg3);
    r2 = [(id)r1 tabController];
    if (!r2) goto label_0x0e3fd4;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"navigationTransitionFlag", g_data_0x88b388, arg2, arg3);
    r4 = DY_SDK_CALL(NSSelectorFromString, @"navigationPopTransitionFlag", g_data_0x88b388, arg2, arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r3, arg2, arg3);
    if (!(r5 & 1)) goto label_0x0e3fb8;
    r6 = objc_msgSend(r2, r3, arg2);
    if ((r6 & 1)) goto label_0x0e3fcc;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r4, arg2, arg3);
    if (!(r7 & 1)) goto label_0x0e3fd4;
    r8 = objc_msgSend(r2, r4, arg2);
    if (!(r8 & 1)) goto label_0x0e3fd4;

label_0x0e3fcc: ;
    goto label_0x0e3fd8;

label_0x0e3fd4: ;
    return 0;

label_0x0e3fb8: ;
label_0x0e3fd8: ;
    return (DYVal)DYVal();
}

// [0x0e3fec..0x0e40d4]
DYVal hook_or_fn_0x0e3fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x30;
    if (!arg0) goto label_0x0e40c0;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x0e40c0;
    r2 = [(id)arg0 view];
    if (!r2) goto label_0x0e40c0;
    r3 = [(id)arg0 view];
    g_data_0x73d880 = &local_0x0;
    return (&local_0x0[0x10])(&local_0x0, r3, 0, arg3);
    r4 = __Block_object_dispose(&local_0x30, 8, 0, arg3);
    return arg0;
    r5 = __Block_object_dispose(&local_0x30, 8, 0, arg3);
    r6 = __Unwind_Resume(arg0, 8, 0, arg3);

label_0x0e40c0: ;
    return (DYVal)DYVal();
}

// [0x0e40d4..0x0e40f0]
DYVal hook_or_fn_0x0e40d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x0e40f0..0x0e40f4]
DYVal hook_or_fn_0x0e40f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x0e40f4..0x0e42cc] // Refs: UIView
DYVal hook_or_fn_0x0e40f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg1) goto label_0x0e42b8;
    if (arg2 > 5) goto label_0x0e42b8;
    r1 = [(id)arg1 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x0e42b4;

label_0x0e415c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0e416c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if ((*v8)[0] == g_data_0x88d138) goto label_0x0e42a0;
    if (!*0x88d120) goto label_0x0e41f0;
    if ((*v8)[0] == *0x88d120) goto label_0x0e4298;
    r4 = [(*v8)[0] isDescendantOfView:*0x88d120];
    if ((r4 & 1)) goto label_0x0e42a0;

label_0x0e41f0: ;
    r5 = hook_or_fn_0x0e42cc((*v8)[0], arg0[0x20]);
    r6 = [(*v8)[0] isHidden];
    if ((r6 & 1)) goto label_0x0e42a0;
    r7 = [(*v8)[0] alpha];
    if (arg2 > 4) goto label_0x0e42a0;
    if (d0 <= d8) goto label_0x0e42a0;
    r8 = [(*v8)[0] class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8, arg0[0x20]);
    r10 = [(id)r9 containsString:@"TransitionView"];
    if ((r10 & 1)) goto label_0x0e4278;
    r11 = [(id)r9 containsString:@"WrapperView"];
    if ((r11 & 1)) goto label_0x0e4278;
    r12 = [(id)r9 containsString:@"LayoutContainer"];
    if ((r12 & 1)) goto label_0x0e4278;
    r13 = [UIView class];
    r14 = [(*v8)[0] isMemberOfClass:r13];
    if (!r14) goto label_0x0e429c;

label_0x0e4278: ;
    r15 = (arg0[0x28][0x8][0x28][0x10])(arg0[0x28][0x8][0x28], (*v8)[0], (arg2 + 1));
    goto label_0x0e429c;
    if ((0 + 1) < r2) goto label_0x0e4160;
    r16 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r16) goto label_0x0e415c;
    if ((*stack_chk_guard) != arg0[0x28][0x8][0x28][0x10]) goto label_0x0e42c8;
    return r1;

label_0x0e42c8: ;

label_0x0e4160: ;
label_0x0e416c: ;
label_0x0e4298: ;
label_0x0e429c: ;
label_0x0e42a0: ;
label_0x0e42b4: ;
label_0x0e42b8: ;
    return (DYVal)DYVal();
}

// [0x0e42cc..0x0e44b0] // Refs: UIImageView
DYVal hook_or_fn_0x0e42cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    double d12 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x0e44a0;
    if (!arg1) goto label_0x0e44a0;
    if (arg0 == g_data_0x88d138) goto label_0x0e44a0;
    if (!*0x88d120) goto label_0x0e4354;
    if (arg0 == *0x88d120) goto label_0x0e432c;
    r1 = [(id)arg0 isDescendantOfView:*0x88d120];
    if (!(r1 & 1)) goto label_0x0e4334;
    goto label_0x0e449c;
    r2 = [*0x88d120 isDescendantOfView:arg0];
    if ((r2 & 1)) goto label_0x0e44a0;
    r3 = [(id)arg1 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, arg1, arg0, arg3);
    r5 = [(id)arg1 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, arg1, arg0, arg3);
    if (d9 > 100) goto label_0x0e44a0;
    r7 = [(id)arg0 class];
    r8 = DY_SDK_CALL(NSStringFromClass, r7, arg1, arg0, arg3);
    r9 = [UIImageView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r9, arg0, arg3);
    if ((r10 & 1)) goto label_0x0e43d4;
    r11 = [(id)r8 containsString:@"FakeTabBar"];
    if ((r11 & 1)) goto label_0x0e43d4;
    r12 = [(id)r8 containsString:@"Replicant"];
    if ((r12 & 1)) goto label_0x0e43d4;
    r13 = [(id)r8 containsString:@"Snapshot"];
    if (!r13) goto label_0x0e449c;
    r14 = [(id)arg0 isHidden];
    if ((r14 & 1)) goto label_0x0e449c;
    r15 = [(id)arg0 alpha];
    if (200 ls 0.01) goto label_0x0e449c;
    r16 = [(id)arg0 superview];
    if (!r16) goto label_0x0e4434;
    r17 = [(id)arg0 superview];
    r18 = [(id)arg0 frame];
    r19 = [(id)r17 convertRect:arg1 toView:arg3];
    goto label_0x0e443c;
    r20 = [(id)arg0 frame];
    if (d12 < (d9 + -12)) goto label_0x0e449c;
    if (d13 hi 125) goto label_0x0e449c;
    r21 = DY_SDK_CALL(CGRectGetMaxY, r16, r9, arg1, arg3);
    if (125 < (d8 + -8)) goto label_0x0e449c;
    r22 = DY_SDK_CALL(CGRectGetMinY, r21, r9, arg1, arg3);
    if (125 < (d8 + -135)) goto label_0x0e449c;
    r23 = [(id)arg0 setAlpha:0.0];
    r24 = [(id)arg0 setHidden:1];
    return arg0;

label_0x0e432c: ;
label_0x0e4334: ;
label_0x0e4354: ;
label_0x0e43d4: ;
label_0x0e4434: ;
label_0x0e443c: ;
label_0x0e449c: ;
label_0x0e44a0: ;
    return (DYVal)DYVal();
}

// [0x0e44b0..0x0e44e8]
DYVal hook_or_fn_0x0e44b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v30;
    if (g_data_0x88bded != 1) goto label_0x0e44e4;
    r1 = hook_or_fn_0x0e3fec(*(arg0 + 0x20), v30, arg2, arg3);
    return *(arg0 + 0x20);

label_0x0e44e4: ;
    return v0;
}

// [0x0e44e8..0x0e47e8] // Refs: NSArray, TKKSConfig, TKKSRuntime, UIColor
DYVal hook_or_fn_0x0e44e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x10, local_0x148, local_0x50, local_0x90, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e47cc;
    if (!*0x88d120) goto label_0x0e4600;
    if (!*0x88d120) goto label_0x0e4544;
    r3 = [*0x88d120 transform];
    goto label_0x0e4550;

label_0x0e4544: ;

label_0x0e4550: ;
    r4 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x90);
    if ((r4 & 1)) goto label_0x0e4578;
    r5 = [*0x88d120 setTransform:&local_0x90];
    r6 = [*0x88d120 frame];
    if (d8 <= 0.5) goto label_0x0e45bc;
    r7 = [*0x88d120 frame];
    r8 = [*0x88d120 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r9 = [*0x88d120 isHidden];
    if (!r9) goto label_0x0e45d8;
    r10 = [*0x88d120 setHidden:0];
    r11 = [*0x88d120 alpha];
    if (d8 <= 0.99) goto label_0x0e4600;
    r12 = [*0x88d120 setAlpha:1];

label_0x0e4600: ;
    if (!arg0) goto label_0x0e47cc;
    r13 = [(id)arg0 isViewLoaded];
    if (!r13) goto label_0x0e47cc;
    r14 = [(id)arg0 view];
    r15 = [UIColor clearColor];
    r16 = [(id)r14 setBackgroundColor:r15];
    r17 = [@[@"tabBarViewControllerSnapshot", @"tabBarSnapshot"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (!r17) goto label_0x0e46f4;

label_0x0e4670: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e4680;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"tabBarViewControllerSnapshot", @"tabBarSnapshot"]);

label_0x0e4680: ;
    r19 = [NSArray arrayWithObjects:&local_0x148 count:1];
    r20 = [TKKSRuntime safeObjectFrom:arg0 selectors:r19];
    r21 = [UIView class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, arg0, r19);
    if (!(r22 & 1)) goto label_0x0e46d8;
    r23 = [(id)r20 setHidden:1];
    r24 = [(id)r20 setAlpha:0.0];
    if ((0 + 1) < r17) goto label_0x0e4674;
    r25 = [@[@"tabBarViewControllerSnapshot", @"tabBarSnapshot"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (r25) goto label_0x0e4670;

label_0x0e46f4: ;
    r26 = [(id)r14 bounds];
    r27 = DY_SDK_CALL(CGRectGetWidth, r26);
    r28 = [(id)r14 bounds];
    r29 = DY_SDK_CALL(CGRectGetHeight, r28);
    if (d8 <= 100) goto label_0x0e47c8;
    r30 = [(id)r14 subviews];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x10 objects:&local_0xc8 count:16];
    if (!r31) goto label_0x0e47c4;

label_0x0e4754: ;
    if ((*v8) == (*0x4069000000000000)) goto label_0x0e4764;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x0e4764: ;
    r33 = [UIImageView class];
    r34 = [v8[0] isMemberOfClass:r33];
    if (!r34) goto label_0x0e47a8;
    r35 = [v8[0] frame];
    r36 = DY_SDK_CALL(CGRectGetWidth, r35, r33);
    if (d0 < d8) goto label_0x0e47a8;
    r37 = [v8[0] frame];
    r38 = DY_SDK_CALL(CGRectGetHeight, r37, r33);
    if (d0 < d9) goto label_0x0e47a8;
    r39 = [v8[0] setHidden:1];
    r40 = [v8[0] setAlpha:0.0];
    if ((0 + 1) < r31) goto label_0x0e4758;
    r41 = [(id)r30 countByEnumeratingWithState:&local_0x10 objects:&local_0xc8 count:16];
    if (r41) goto label_0x0e4754;
    if ((*stack_chk_guard) != v8) goto label_0x0e47e4;
    return arg0;

label_0x0e47e4: ;

label_0x0e4578: ;
label_0x0e45bc: ;
label_0x0e45d8: ;
label_0x0e4674: ;
label_0x0e46d8: ;
label_0x0e4758: ;
label_0x0e47a8: ;
label_0x0e47c4: ;
label_0x0e47c8: ;
label_0x0e47cc: ;
    return (DYVal)DYVal();
}

// [0x0e47e8..0x0e48a4] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e47e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    if (g_data_0x88d158 != arg0[0x20]) goto label_0x0e489c;
    g_data_0x88bdeb = 0;
    if (!*0x88d120) goto label_0x0e489c;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e489c;
    r3 = [*0x88d120 setHidden:0];
    r4 = [*0x88d120 setAlpha:1];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, 0, arg3);
    if (!r5) goto label_0x0e4890;
    r6 = [(id)r5 setSidebarCover:0];
    r7 = [(id)r5 updateDockPresentationMask];
    r8 = [(id)r5 sync];

label_0x0e4890: ;
    return r5;

label_0x0e489c: ;
    return v0;
}

// [0x0e48a4..0x0e4a48] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e48a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e4920;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, arg2, arg3);
    r4 = [(id)arg0 viewIfLoaded];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x0e4928;
    goto label_0x0e4960;

label_0x0e4920: ;
    goto label_0x0e4a34;

label_0x0e4928: ;
    r6 = [(id)arg0 navigationController];
    r7 = [(id)r6 viewIfLoaded];
    r8 = [(id)r7 window];
    r9 = [*0x88d120 window];
    if (!r9) goto label_0x0e498c;
    goto label_0x0e49c4;

label_0x0e498c: ;
    r10 = [(id)r3 tabController];
    r11 = [(id)r10 viewIfLoaded];
    r12 = [(id)r11 window];
    r13 = [(id)r3 applied];
    if (!r13) goto label_0x0e4a20;
    r14 = [(id)r3 dockPresentation];
    r15 = [(id)r14 superview];
    if (!r15) goto label_0x0e4a18;
    if (!r12) goto label_0x0e4a18;
    if (!r8) goto label_0x0e4a0c;
    if (r12 != r8) goto label_0x0e4a20;
    goto label_0x0e4a24;

label_0x0e4a18: ;

label_0x0e4a20: ;
    return 0;

label_0x0e4960: ;
label_0x0e49c4: ;
label_0x0e4a0c: ;
label_0x0e4a24: ;
label_0x0e4a34: ;
    return (DYVal)DYVal();
}

// [0x0e4a48..0x0e4bb4] // Refs: TKKSConfig, UIDevice
DYVal hook_or_fn_0x0e4a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e4a98;
    r3 = UIDevice.currentDevice;
    r4 = [(id)r3 userInterfaceIdiom];
    if (!r4) goto label_0x0e4ab0;

label_0x0e4a98: ;
    return 0;

label_0x0e4ab0: ;
    r5 = [(id)arg0 viewIfLoaded];
    r6 = [(id)r5 window];
    if (!r6) goto label_0x0e4ae4;
    goto label_0x0e4b1c;

label_0x0e4ae4: ;
    r7 = [(id)arg0 navigationController];
    r8 = [(id)r7 viewIfLoaded];
    r9 = [(id)r8 window];
    r10 = [(id)arg0 tabBarController];
    r11 = hook_or_fn_0x0e4bb4(r10);
    if (!r11) goto label_0x0e4b58;
    goto label_0x0e4b60;
    if (!r9) goto label_0x0e4b88;
    r12 = [*0x88d120 window];
    if (r12 == r9) goto label_0x0e4b90;

label_0x0e4b88: ;
    goto label_0x0e4ba8;
    r13 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388);
    goto label_0x0e4a9c;

label_0x0e4a9c: ;
label_0x0e4b1c: ;
label_0x0e4b58: ;
label_0x0e4b60: ;
label_0x0e4b90: ;
label_0x0e4ba8: ;
    return (DYVal)DYVal();
}

// [0x0e4bb4..0x0e4cb0] // Refs: NSArray, TKKSRuntime, UIView
DYVal hook_or_fn_0x0e4bb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"awe_tabBar", @"awe_hp_tabBar", @"customTabBar", @"tabBar"] countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (!r1) goto label_0x0e4c90;

label_0x0e4c00: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0e4c10;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"awe_tabBar", @"awe_hp_tabBar", @"customTabBar", @"tabBar"]);

label_0x0e4c10: ;
    r3 = [NSArray arrayWithObjects:&local_0x48 count:1];
    r4 = [TKKSRuntime safeObjectFrom:arg0 selectors:r3];
    r5 = [UIView class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg0, r3);
    if (!(r6 & 1)) goto label_0x0e4c70;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtons", r5, arg0, r3);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r7, arg0, r3);
    if ((r8 & 1)) goto label_0x0e4c94;
    if ((0 + 1) < r1) goto label_0x0e4c04;
    r9 = [@[@"awe_tabBar", @"awe_hp_tabBar", @"customTabBar", @"tabBar"] countByEnumeratingWithState:&local_0x0 objects:&local_0x50 count:16];
    if (r9) goto label_0x0e4c00;

label_0x0e4c90: ;
    if ((*stack_chk_guard) != v8) goto label_0x0e4cac;
    return 0;

label_0x0e4cac: ;

label_0x0e4c04: ;
label_0x0e4c70: ;
label_0x0e4c94: ;
    return (DYVal)DYVal();
}

// [0x0e4cb0..0x0e4dc8] // Refs: AWENormalModeTabBarGeneralButton
DYVal hook_or_fn_0x0e4cb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0) goto label_0x0e4db4;

label_0x0e4ce4: ;
    if (0) goto label_0x0e4d04;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralButton"));
    if (!(r1 & 1)) goto label_0x0e4d00;
    goto label_0x0e4d04;

label_0x0e4d00: ;

label_0x0e4d04: ;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b388);
    r3 = [(id)r2 applied];
    if (r3) goto label_0x0e4d44;
    r4 = [(id)arg0 superview];
    if (!r4) goto label_0x0e4db4;
    goto label_0x0e4ce4;

label_0x0e4d44: ;
    if (!0) goto label_0x0e4da0;
    r5 = [(id)r4 tabIcons];
    r6 = [(id)r5 objectForKey:0];
    if (!r6) goto label_0x0e4da4;
    r7 = hook_or_fn_0x0cdee0(0, 0, 0);
    if (!r7) goto label_0x0e4da4;
    r8 = [(id)r6 superview];
    if (!r8) goto label_0x0e4da4;
    r9 = [(id)r6 restoreIcon];
    goto label_0x0e4da4;

label_0x0e4da0: ;

label_0x0e4da4: ;
    r10 = [(id)r4 scheduleDock];
    return arg0;

label_0x0e4db4: ;
    return (DYVal)DYVal();
}

// [0x0e4dc8..0x0e4e90]
DYVal hook_or_fn_0x0e4dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x0e4e74;
    if (arg2 > 14) goto label_0x0e4e74;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x0e4e08;
    goto label_0x0e4e74;
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x0e4e64;

label_0x0e4e24: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0e4e34;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x0e4dc8((*v8)[0], arg1, (arg2 + 1));
    if (r5) goto label_0x0e4e70;
    if ((0 + 1) < r3) goto label_0x0e4e28;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x0e4e24;
    goto label_0x0e4e74;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0e4e8c;
    return r2;

label_0x0e4e8c: ;

label_0x0e4e08: ;
label_0x0e4e28: ;
label_0x0e4e34: ;
label_0x0e4e64: ;
label_0x0e4e70: ;
label_0x0e4e74: ;
    return (DYVal)DYVal();
}

// [0x0eda00..0x0eda08]
DYVal hook_or_fn_0x0eda00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0eda08(arg0, 6, arg2, arg3);
}

// [0x0eda08..0x0ede20] // Refs: NSArray, NSCharacterSet, UIControl, UITapGestureRecognizer
DYVal hook_or_fn_0x0eda08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v1, v2, v29, v30, v8, w1;
    if (!arg0) goto label_0x0edd98;
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x0eda74;
    r3 = [(id)arg0 allTargets];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x0eda70;
    r5 = [(id)arg0 sendActionsForControlEvents:64];
    goto label_0x0eddf0;

label_0x0eda70: ;
    r6 = [(id)arg0 gestureRecognizers];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x0edd1c;

label_0x0edaa4: ;

label_0x0edaa8: ;
    if ((*v8) == (*r7)) goto label_0x0edab8;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x0edab8: ;
    r9 = [UITapGestureRecognizer class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x0edcdc;
    r11 = [v8[0] valueForKey:@"_targets"];

label_0x0edafc: ;
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x0edcd8;
    r14 = [(id)r11 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (!r14) goto label_0x0edcd4;

label_0x0edb2c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0edb3c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x0edb3c: ;
    r16 = [v8[0] valueForKey:@"_target"];
    r17 = [v8[0] class];
    r18 = DY_SDK_CALL(class_getInstanceVariable, r17, "_action", @"_target");
    if (!r18) goto label_0x0edba0;
    r19 = DY_SDK_CALL(ivar_getOffset, r18, "_action", @"_target");
    if (!r16) goto label_0x0edba8;
    goto label_0x0edbc4;
    goto label_0x0edb90;
    goto label_0x0edb90;

label_0x0edb90: ;
    if (w1 != 1) goto label_0x0ede1c;
    r20 = DY_SDK_CALL(objc_begin_catch);
    r21 = DY_SDK_CALL(objc_end_catch, r20);

label_0x0edba0: ;
    if (0) goto label_0x0edbc4;

label_0x0edba8: ;
    r22 = [v8[0] valueForKey:@"target"];

label_0x0edbc4: ;
    if (0) goto label_0x0edc88;

label_0x0edbc8: ;
    r23 = [v8[0] description];
    r24 = [(id)r23 rangeOfString:@"action="];
    if (r24 != 9223372036854775807) goto label_0x0edbf8;
    goto label_0x0edc84;

label_0x0edbf8: ;
    r25 = [(id)r23 substringFromIndex:(v0 + v1)];
    r26 = [(id)r25 rangeOfString:@","];
    if (r26 != 9223372036854775807) goto label_0x0edc34;
    goto label_0x0edc48;

label_0x0edc34: ;
    r27 = [(id)r25 substringToIndex:v2];
    r28 = [NSCharacterSet characterSetWithCharactersInString:@" >)\n"];
    r29 = [(id)r27 stringByTrimmingCharactersInSet:r28];
    r30 = DY_SDK_CALL(NSSelectorFromString, r29, r28);

label_0x0edc88: ;
    if (!r22) goto label_0x0edc9c;
    if (!r30) goto label_0x0edc9c;
    r31 = DY_SDK_CALL(objc_opt_respondsToSelector, r22, r30);
    if ((r31 & 1)) goto label_0x0edda0;
    if ((0 + 1) < r14) goto label_0x0edb30;
    goto label_0x0edcc8;
    if (r30 != 1) goto label_0x0ede1c;
    r32 = DY_SDK_CALL(objc_begin_catch, r22, r30);
    r33 = DY_SDK_CALL(objc_end_catch, r32, r30);
    if (!r30) goto label_0x0edbc8;
    goto label_0x0edc88;
    r34 = [(id)r11 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (r34) goto label_0x0edb2c;

label_0x0edcdc: ;
    if ((0 + 1) < r7) goto label_0x0edaa8;
    goto label_0x0edd08;
    if (w1 != 1) goto label_0x0ede1c;
    r35 = DY_SDK_CALL(objc_begin_catch);
    r36 = DY_SDK_CALL(objc_end_catch, r35);
    goto label_0x0edafc;
    r37 = [(id)r6 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r37) goto label_0x0edaa4;
    if (!arg1) goto label_0x0edd98;
    r38 = [(id)arg0 subviews];
    r39 = [(id)r38 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (!r39) goto label_0x0edd94;

label_0x0edd5c: ;
    if ((*v8) == (*arg1)) goto label_0x0edd6c;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r38);
    r41 = hook_or_fn_0x0eda08((*v8)[0], (arg1 - 1));
    if ((r41 & 1)) goto label_0x0ede10;
    if ((0 + 1) < r39) goto label_0x0edd60;
    r42 = [(id)r38 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (r42) goto label_0x0edd5c;

label_0x0edd98: ;
    goto label_0x0eddf4;

label_0x0edda0: ;
    r43 = DY_SDK_CALL(NSStringFromSelector, r30);
    r44 = [(id)r43 hasSuffix:@":"];
    if (!r44) goto label_0x0eddd8;
    r45 = objc_msgSend((arg1 - 1), r30, v8[0]);
    goto label_0x0edde0;
    r46 = objc_msgSend((arg1 - 1), r30, v8[0]);

label_0x0eddf0: ;
    if ((*stack_chk_guard) != v8) goto label_0x0ede18;
    return 1;
    goto label_0x0eddf0;

label_0x0ede18: ;

label_0x0ede1c: ;
    r47 = __Unwind_Resume();

label_0x0eda74: ;
label_0x0edb30: ;
label_0x0edc48: ;
label_0x0edc84: ;
label_0x0edc9c: ;
label_0x0edcc8: ;
label_0x0edcd4: ;
label_0x0edcd8: ;
label_0x0edd08: ;
label_0x0edd1c: ;
label_0x0edd60: ;
label_0x0edd6c: ;
label_0x0edd94: ;
label_0x0eddd8: ;
label_0x0edde0: ;
label_0x0eddf4: ;
label_0x0ede10: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSUserDetailCoordinator

@implementation TKKSUserDetailCoordinator

// [0x0e4e90..0x0e4f2c]
- (id)initWithDetailVC:(id)detailVC {
    DYVal r1, r2, r3, r4;
    r1 = [super init];
    if (!r1) goto label_0x0e4f1c;
    *(r1 + 16) = /* weak */ detailVC;
    *(r1 + 0x148) = -1;
    *(r1 + 0xe0) = NSArray0__struct;
    *(r1 + 0xc0) = NSArray0__struct;
    r2 = [[TKKSUserDetailSnapshot alloc] init];
    *(r1 + 0x138) = r2;
    r3 = hook_or_fn_0x0f0ec8(r1[0x138], detailVC, detailVC);
    r4 = [(id)r3 addObject:r1];
    return r1;

label_0x0e4f1c: ;
    return (id)DYVal();
}

// [0x0e4f2c..0x0e4f64]
- (BOOL)isEnabled {
    DYVal r1, r2;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 userDetailStyle];
    return (r2 != 0);
}

// [0x0e4f64..0x0e4fc0]
- (void)scheduleRefreshUI {
    DYVal r1;
    DYVal local_0x0;
    DYVal v29;
    if ((self[0x8] & 1)) goto label_0x0e4fbc;
    *(self + 0x8) = 1;
    *(v29 - 0x18) = /* weak */ self;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);

label_0x0e4fbc: ;
    return;
}

// [0x0e4fc0..0x0e50a4]
- (id)findChildVCOfClassName:(id)findChildVCOfClassName underVC:(id)underVC depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    if (!underVC) goto label_0x0e5084;
    if (((depth >> 63) & 1)) goto label_0x0e5084;
    r1 = [underVC class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, findChildVCOfClassName, underVC);
    r3 = [(id)r2 isEqualToString:findChildVCOfClassName];
    if (!r3) goto label_0x0e5014;
    goto label_0x0e5084;

label_0x0e5014: ;
    if (!depth) goto label_0x0e5078;
    r4 = [underVC childViewControllers];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0e5074;

label_0x0e5038: ;
    if ((*v8) == (*v8)) goto label_0x0e5048;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [self findChildVCOfClassName:findChildVCOfClassName underVC:(*v8)[0] depth:(depth - 1)];
    if (r7) goto label_0x0e5080;
    if ((0 + 1) < r5) goto label_0x0e503c;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x0e5038;

label_0x0e5078: ;
    goto label_0x0e5084;
    if ((*stack_chk_guard) != v8) goto label_0x0e50a0;
    return v0;

label_0x0e50a0: ;

label_0x0e503c: ;
label_0x0e5048: ;
label_0x0e5074: ;
label_0x0e5080: ;
label_0x0e5084: ;
    return (id)DYVal();
}

// [0x0e50a4..0x0e518c]
- (id)findSubviewContainingClassName:(id)findSubviewContainingClassName inView:(id)inView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    if (!inView) goto label_0x0e516c;
    if (((depth >> 63) & 1)) goto label_0x0e516c;
    r1 = [inView class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, findSubviewContainingClassName, inView);
    r3 = [(id)r2 containsString:findSubviewContainingClassName];
    if (!r3) goto label_0x0e50fc;
    goto label_0x0e516c;

label_0x0e50fc: ;
    if (!depth) goto label_0x0e5160;
    r4 = inView.subviews;
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0e515c;

label_0x0e5120: ;
    if ((*v8) == (*v8)) goto label_0x0e5130;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [self findSubviewContainingClassName:findSubviewContainingClassName inView:(*v8)[0] depth:(depth - 1)];
    if (r7) goto label_0x0e5168;
    if ((0 + 1) < r5) goto label_0x0e5124;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x0e5120;

label_0x0e5160: ;
    goto label_0x0e516c;
    if ((*stack_chk_guard) != v8) goto label_0x0e5188;
    return v0;

label_0x0e5188: ;

label_0x0e5124: ;
label_0x0e5130: ;
label_0x0e515c: ;
label_0x0e5168: ;
label_0x0e516c: ;
    return (id)DYVal();
}

// [0x0e518c..0x0e52f4]
- (void)clearBackgroundsInView:(id)clearBackgroundsInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!clearBackgroundsInView) goto label_0x0e52dc;
    if (((depth >> 63) & 1)) goto label_0x0e52dc;
    r1 = [clearBackgroundsInView tag];
    if (r1 <= 0xbdfd8) goto label_0x0e51d4;
    r2 = [clearBackgroundsInView tag];
    if (r2 < (0xbdfd8 + 7)) goto label_0x0e52dc;
    r3 = [UICollectionViewCell class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, clearBackgroundsInView, r3, clearBackgroundsInView, depth);
    if ((r4 & 1)) goto label_0x0e52dc;
    r5 = [clearBackgroundsInView backgroundColor];
    if (!r5) goto label_0x0e5284;
    r6 = [clearBackgroundsInView backgroundColor];
    r7 = [UIColor clearColor];
    if (r6 == r7) goto label_0x0e5284;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, clearBackgroundsInView, g_data_0x88a468, clearBackgroundsInView, depth);
    if (r8) goto label_0x0e526c;
    r9 = [clearBackgroundsInView backgroundColor];
    r10 = DY_SDK_CALL(objc_setAssociatedObject, clearBackgroundsInView, g_data_0x88a468, r9, 1);

label_0x0e526c: ;
    r11 = [UIColor clearColor];
    r12 = [clearBackgroundsInView setBackgroundColor:r11];

label_0x0e5284: ;
    if (!depth) goto label_0x0e52dc;
    r13 = clearBackgroundsInView.subviews;
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r14) goto label_0x0e52d8;

label_0x0e52a8: ;
    if ((*v8) == (*v8)) goto label_0x0e52b8;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = [self clearBackgroundsInView:(*v8)[0] depth:(depth - 1)];
    if ((0 + 1) < r14) goto label_0x0e52ac;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r17) goto label_0x0e52a8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0e52f0;
    return;

label_0x0e52f0: ;

label_0x0e51d4: ;
label_0x0e52ac: ;
label_0x0e52b8: ;
label_0x0e52d8: ;
label_0x0e52dc: ;
    return;
}

// [0x0e52f4..0x0e53b8]
- (void)restoreBackgroundsInView:(id)restoreBackgroundsInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!restoreBackgroundsInView) goto label_0x0e53a0;
    if (((depth >> 63) & 1)) goto label_0x0e53a0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, restoreBackgroundsInView, g_data_0x88a468, restoreBackgroundsInView, depth);
    if (!r1) goto label_0x0e5344;
    r2 = [restoreBackgroundsInView setBackgroundColor:r1];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, restoreBackgroundsInView, g_data_0x88a468, 0, 1);

label_0x0e5344: ;
    if (!depth) goto label_0x0e539c;
    r4 = restoreBackgroundsInView.subviews;
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x0e5398;

label_0x0e5368: ;
    if ((*v8) == (*v8)) goto label_0x0e5378;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [self restoreBackgroundsInView:(*v8)[0] depth:(depth - 1)];
    if ((0 + 1) < r5) goto label_0x0e536c;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x0e5368;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0e53b4;
    return;

label_0x0e53b4: ;

label_0x0e536c: ;
label_0x0e5378: ;
label_0x0e5398: ;
label_0x0e539c: ;
label_0x0e53a0: ;
    return;
}

// [0x0e53b8..0x0e54c0]
- (void)scanNativeNavUrgeButtonInRoot:(id)scanNativeNavUrgeButtonInRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = scanNativeNavUrgeButtonInRoot.subviews;
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x0e54a8;

label_0x0e5410: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0e5420;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] tag];
    if (r4 <= 0xbdfd8) goto label_0x0e5440;
    r5 = [(*v8)[0] tag];
    if (r5 < (0xbdfd8 + 7)) goto label_0x0e5480;
    r6 = [(*v8)[0] class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6);
    r8 = [(id)r7 containsString:@"ProfileNavigation"];
    if ((r8 & 1)) goto label_0x0e5464;
    r9 = [(id)r7 containsString:@"UserDetailNav"];
    if (!r9) goto label_0x0e547c;
    r10 = [self findUrgeButtonInView:(*v8)[0] depth:6];
    if (r10) goto label_0x0e5498;
    if ((0 + 1) < r2) goto label_0x0e5414;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r11) goto label_0x0e5410;
    goto label_0x0e54a8;
    r12 = [self setNativeUrgeButton:r11];
    if ((*stack_chk_guard) != (0xbdfd8 + 7)) goto label_0x0e54bc;
    return;

label_0x0e54bc: ;

label_0x0e5414: ;
label_0x0e5420: ;
label_0x0e5440: ;
label_0x0e5464: ;
label_0x0e547c: ;
label_0x0e5480: ;
label_0x0e5498: ;
label_0x0e54a8: ;
    return;
}

// [0x0e54c0..0x0e55e0]
- (id)findUrgeButtonInView:(id)findUrgeButtonInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    if (!findUrgeButtonInView) goto label_0x0e55c4;
    if (((depth >> 63) & 1)) goto label_0x0e55c4;
    r1 = hook_or_fn_0x0ede20(findUrgeButtonInView, 2, findUrgeButtonInView, depth);
    r2 = [(id)r1 containsString:@"求更新"];
    if ((r2 & 1)) goto label_0x0e551c;
    r3 = [(id)r1 containsString:@"催更"];
    if (!r3) goto label_0x0e5550;
    r4 = [UIControl class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, findUrgeButtonInView, r4, @"催更", depth);
    if ((r5 & 1)) goto label_0x0e5544;
    r6 = [findUrgeButtonInView gestureRecognizers];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x0e5550;
    goto label_0x0e55c0;

label_0x0e5550: ;
    if (!depth) goto label_0x0e55b4;
    r8 = findUrgeButtonInView.subviews;
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x0e55b0;

label_0x0e5574: ;
    if ((*v8) == (*v8)) goto label_0x0e5584;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [self findUrgeButtonInView:(*v8)[0] depth:(depth - 1)];
    if (r11) goto label_0x0e55bc;
    if ((0 + 1) < r9) goto label_0x0e5578;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x0e5574;

label_0x0e55b4: ;
    goto label_0x0e55c0;
    if ((*stack_chk_guard) != v8) goto label_0x0e55dc;
    return v0;

label_0x0e55dc: ;

label_0x0e551c: ;
label_0x0e5544: ;
label_0x0e5578: ;
label_0x0e5584: ;
label_0x0e55b0: ;
label_0x0e55bc: ;
label_0x0e55c0: ;
label_0x0e55c4: ;
    return (id)DYVal();
}

// [0x0e55e0..0x0e5a14]
- (void)captureFollowAreaView:(id)captureFollowAreaView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v29, v8;
    double d2 = 0.0, d8 = 0.0;
    if (!captureFollowAreaView) goto label_0x0e59f8;
    r1 = [self setFollowAreaView:captureFollowAreaView];
    r2 = [TKKSRuntime safeObjectFrom:captureFollowAreaView selectors:@[@"stackView"]];
    r3 = [UIStackView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, captureFollowAreaView, @[@"stackView"]);
    if (!(r4 & 1)) goto label_0x0e565c;
    r5 = [(id)r2 arrangedSubviews];
    goto label_0x0e566c;

label_0x0e565c: ;
    r6 = captureFollowAreaView.subviews;

label_0x0e566c: ;
    r7 = [(id)v0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r7) goto label_0x0e5808;

label_0x0e56a0: ;
    if ((*v8) == (*v8)) goto label_0x0e56b0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, v0);
    r9 = [(*v8)[0] isHidden];
    if (!r9) goto label_0x0e56c8;
    r10 = [(*v8)[0] bounds];
    if (d2 > d8) goto label_0x0e5798;

label_0x0e56c8: ;
    r11 = hook_or_fn_0x0ede20((*v8)[0], 3);
    r12 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r13 = [(id)r11 stringByTrimmingCharactersInSet:r12];
    r14 = [(id)r13 containsString:@"关注"];
    if ((r14 & 1)) goto label_0x0e576c;
    r15 = [(id)r13 containsString:@"回关"];
    if ((r15 & 1)) goto label_0x0e576c;
    r16 = [(id)r13 containsString:@"请求"];
    if ((r16 & 1)) goto label_0x0e576c;
    r17 = [(id)r13 containsString:@"互关"];
    if ((r17 & 1)) goto label_0x0e576c;
    r18 = [(id)r13 containsString:@"密友"];
    if (!r18) goto label_0x0e57a4;

label_0x0e5784: ;
    if ((0 + 1) < r7) goto label_0x0e56a4;
    goto label_0x0e57f4;

label_0x0e57a4: ;
    r19 = [(id)r13 containsString:@"私信"];
    if ((r19 & 1)) goto label_0x0e57cc;
    r20 = [(id)r13 containsString:@"发消息"];
    if (!(r20 & 1)) goto label_0x0e57d4;
    goto label_0x0e5784;

label_0x0e57d4: ;
    r21 = [(id)r13 containsString:@"聊天"];
    if (r21) goto label_0x0e5784;
    goto label_0x0e5794;
    r22 = [(id)v0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r22) goto label_0x0e56a0;
    goto label_0x0e5814;

label_0x0e5808: ;

label_0x0e5814: ;
    r23 = [NSMutableArray array];
    r24 = [(id)v0 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r24) goto label_0x0e5880;

label_0x0e5848: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e5858;
    r25 = DY_SDK_CALL(objc_enumerationMutation, v0);

label_0x0e5858: ;
    r26 = [v8[0] isHidden];
    if ((r26 & 1)) goto label_0x0e586c;
    r27 = [(id)r23 addObject:v8[0]];
    if ((0 + 1) < r24) goto label_0x0e584c;
    r28 = [(id)v0 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r28) goto label_0x0e5848;
    if (!0) goto label_0x0e5894;

label_0x0e5888: ;
    if (!0) goto label_0x0e590c;
    goto label_0x0e5954;
    r29 = [(id)r23 count];
    if (!r29) goto label_0x0e5944;
    r30 = [(id)r23 objectAtIndexedSubscript:0];
    r31 = hook_or_fn_0x0ede20(r30, 3, 0);
    r32 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r33 = [(id)r31 stringByTrimmingCharactersInSet:r32];
    r34 = [(id)r33 length];
    if (!r34) goto label_0x0e5900;

label_0x0e5900: ;
    if (0) goto label_0x0e5954;
    r35 = [(id)r23 count];
    if (r35 < 2) goto label_0x0e593c;
    r36 = [(id)r23 objectAtIndexedSubscript:1];
    if (r36 == r30) goto label_0x0e594c;
    goto label_0x0e5950;

label_0x0e593c: ;
    goto label_0x0e5954;

label_0x0e5944: ;
    goto label_0x0e5888;

label_0x0e594c: ;
    r37 = [(id)r23 count];
    if (r37 < 3) goto label_0x0e5984;
    r38 = [(id)r23 objectAtIndexedSubscript:2];
    if (r38 != 0) goto label_0x0e5990;
    goto label_0x0e5998;

label_0x0e5984: ;
    if (0) goto label_0x0e59a0;
    goto label_0x0e59a8;
    if (!0) goto label_0x0e59a8;
    r39 = [self setNativeFollowButton:0];

label_0x0e59a8: ;
    if (!0) goto label_0x0e59b4;
    r40 = [self setNativeMessageButton:0];

label_0x0e59b4: ;
    if (!r38) goto label_0x0e59c0;
    r41 = [self setNativeRecommendButton:r38];
    r42 = [(id)r33 length];
    if (!r42) goto label_0x0e59d0;
    r43 = [self setHarvestedFollowTitle:r33];

label_0x0e59d0: ;
    r44 = [self scheduleRefreshUI];
    if ((*stack_chk_guard) != v8) goto label_0x0e5a10;
    return;

label_0x0e5a10: ;

label_0x0e56a4: ;
label_0x0e56b0: ;
label_0x0e576c: ;
label_0x0e5794: ;
label_0x0e5798: ;
label_0x0e57cc: ;
label_0x0e57f4: ;
label_0x0e584c: ;
label_0x0e586c: ;
label_0x0e5880: ;
label_0x0e5894: ;
label_0x0e590c: ;
label_0x0e5950: ;
label_0x0e5954: ;
label_0x0e5990: ;
label_0x0e5998: ;
label_0x0e59a0: ;
label_0x0e59c0: ;
label_0x0e59f8: ;
    return;
}

// [0x0e5a14..0x0e5d20]
- (void)harvestTagsFromAgeLocationCell:(id)harvestTagsFromAgeLocationCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x178, local_0x50, local_0x90, local_0xd0, local_0xf8;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!harvestTagsFromAgeLocationCell) goto label_0x0e5d04;
    r1 = [NSMutableArray array];
    r2 = [@[@"ipLocationBtn", @"locationBtn", @"genderAndAgeButton", @"schoolBtn", @"jobNameBtn", @"realNameBtn", @"unknownButton"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (!r2) goto label_0x0e5b80;

label_0x0e5ab8: ;
    if ((*v8) == g_data_0x0f26c0) goto label_0x0e5ad0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"ipLocationBtn", @"locationBtn", @"genderAndAgeButton", @"schoolBtn", @"jobNameBtn", @"realNameBtn", @"unknownButton"]);

label_0x0e5ad0: ;
    r4 = [NSArray arrayWithObjects:(v29 - 0xf8) count:1];
    r5 = [TKKSRuntime safeObjectFrom:harvestTagsFromAgeLocationCell selectors:r4];
    r6 = [UIView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, harvestTagsFromAgeLocationCell, r4);
    if (!(r7 & 1)) goto label_0x0e5b5c;
    r8 = [(id)r5 isHidden];
    if ((r8 & 1)) goto label_0x0e5b58;
    r9 = [(id)r5 alpha];
    if (d0 > d8) goto label_0x0e5b58;
    r10 = hook_or_fn_0x0ede20(r5, 2, harvestTagsFromAgeLocationCell, r4);
    (&local_0xd0[0x10])(&local_0xd0, r10, harvestTagsFromAgeLocationCell, r4);
    return;
    if ((0 + 1) < r2) goto label_0x0e5abc;
    r11 = [@[@"ipLocationBtn", @"locationBtn", @"genderAndAgeButton", @"schoolBtn", @"jobNameBtn", @"realNameBtn", @"unknownButton"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xf0) count:16];
    if (r11) goto label_0x0e5ab8;

label_0x0e5b80: ;
    r12 = [TKKSRuntime safeObjectFrom:harvestTagsFromAgeLocationCell selectors:@[@"personalTagList"]];
    r13 = [NSArray class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, harvestTagsFromAgeLocationCell, @[@"personalTagList"]);
    if (!(r14 & 1)) goto label_0x0e5c38;
    r15 = [(id)r12 countByEnumeratingWithState:&local_0x50 objects:&local_0x178 count:16];
    if (!r15) goto label_0x0e5c34;

label_0x0e5bd8: ;
    if ((*v8) == (*v8)) goto label_0x0e5be8;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x0e5be8: ;
    r17 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"title", @"text", @"tagText", @"content", @"displayText", @"name"]];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x0e5c14;
    (&local_0xd0[0x10])(&local_0xd0, r17, v8[0], @[@"title", @"text", @"tagText", @"content", @"displayText", @"name"]);
    return;
    if ((0 + 1) < r15) goto label_0x0e5bdc;
    r19 = [(id)r12 countByEnumeratingWithState:&local_0x50 objects:&local_0x178 count:16];
    if (r19) goto label_0x0e5bd8;
    r20 = [NSMutableArray array];
    r21 = hook_or_fn_0x0f1b7c(harvestTagsFromAgeLocationCell, r20, 5, 1);
    r22 = [(id)r20 countByEnumeratingWithState:&local_0x10 objects:&local_0xf8 count:16];
    if (!r22) goto label_0x0e5ca8;

label_0x0e5c70: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e5c80;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r20);
    r24 = (&local_0xd0[0x10])(&local_0xd0, (*v8)[0]);
    if ((0 + 1) < r22) goto label_0x0e5c74;
    r25 = [(id)r20 countByEnumeratingWithState:&local_0x10 objects:&local_0xf8 count:16];
    if (r25) goto label_0x0e5c70;
    r26 = [(id)r1 count];
    if (!r26) goto label_0x0e5cf0;
    r27 = [self harvestedNativeTags];
    r28 = [(id)r1 isEqualToArray:r27];
    if ((r28 & 1)) goto label_0x0e5cf0;
    r29 = [(id)r1 copy];
    r30 = [self setHarvestedNativeTags:r29];
    r31 = [self scheduleRefreshUI];
    if ((*stack_chk_guard) != &local_0xd0[0x10]) goto label_0x0e5d1c;
    return;

label_0x0e5d1c: ;

label_0x0e5abc: ;
label_0x0e5b58: ;
label_0x0e5b5c: ;
label_0x0e5bdc: ;
label_0x0e5c14: ;
label_0x0e5c34: ;
label_0x0e5c38: ;
label_0x0e5c74: ;
label_0x0e5c80: ;
label_0x0e5ca8: ;
label_0x0e5cf0: ;
label_0x0e5d04: ;
    return;
}

// [0x0e5d20..0x0e6608]
- (id)harvestExtensionItemsForUser:(id)harvestExtensionItemsForUser {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [self nativeExtensionContainer];
    if (!r2) goto label_0x0e5e04;

label_0x0e5d70: ;
    r3 = [self nativeExtensionContainer];
    if (!r3) goto label_0x0e5ec8;
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"context"]];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"dataSource"]];
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"cardList", @"allCardModels", @"visibleCardModels", @"cardModels", @"dataList", @"showCardList"]];
    if (!r6) goto label_0x0e5e7c;
    goto label_0x0e5e9c;

label_0x0e5e04: ;
    r7 = [self headerContainerVC];
    r8 = [(id)r7 isViewLoaded];
    if (!r8) goto label_0x0e5d70;
    r9 = [self headerContainerVC];
    r10 = [(id)r9 view];
    r11 = [self findSubviewContainingClassName:@"ExtensionAreaContainer" inView:r10 depth:8];
    if (!r11) goto label_0x0e5d6c;
    r12 = [self setNativeExtensionContainer:r11];
    goto label_0x0e5d6c;

label_0x0e5e7c: ;
    r13 = [TKKSRuntime safeObjectFrom:r11 selectors:@[@"cardList", @"cardModels", @"extensionAreaCardList"]];
    r14 = [NSArray class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, r11, @[@"cardList", @"cardModels", @"extensionAreaCardList"]);
    if (!(r15 & 1)) goto label_0x0e5ebc;
    r16 = [(id)r13 count];
    if (!r16) goto label_0x0e5ebc;
    r17 = [(id)r1 addObjectsFromArray:r13];

label_0x0e5ec8: ;
    if (!harvestExtensionItemsForUser) goto label_0x0e5f8c;
    r18 = [TKKSRuntime safeObjectFrom:harvestExtensionItemsForUser selectors:@[@"profileExpandCardInfoModel"]];
    r19 = [TKKSRuntime safeObjectFrom:r18 selectors:@[@"showMoreCard"]];
    r20 = [TKKSRuntime safeIntegerFrom:r19 selectors:@[@"cardType"] defaultValue:9223372036854775807];
    r21 = [(id)r1 count];
    if (!r21) goto label_0x0e65a0;
    r22 = [(id)r1 count];
    if (!r18) goto label_0x0e5f80;
    if (r22) goto label_0x0e5f80;
    r23 = [TKKSRuntime safeObjectFrom:r18 selectors:@[@"cardList", @"extensionAreaCardList", @"cardModels", @"showCardList", @"originCardList"]];
    r24 = [NSArray class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24, r18, @[@"cardList", @"extensionAreaCardList", @"cardModels", @"showCardList", @"originCardList"]);
    if (!(r25 & 1)) goto label_0x0e5f7c;
    r26 = [(id)r23 count];
    if (!r26) goto label_0x0e5f7c;
    r27 = [(id)r1 addObjectsFromArray:r23];
    goto label_0x0e5f90;

label_0x0e5f8c: ;

label_0x0e5f90: ;
    r28 = [NSMutableArray array];
    r29 = [NSMutableArray array];
    r30 = [NSMutableSet set];
    r31 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r31) goto label_0x0e654c;

label_0x0e5ff0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e6000;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r33 = [TKKSRuntime safeStringFrom:(*v8)[0] selectors:@[@"title", @"cardTitle", @"name", @"mainTitle"]];
    r34 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r35 = [(id)r33 stringByTrimmingCharactersInSet:r34];
    r36 = [TKKSRuntime safeIntegerFrom:(*v8)[0] selectors:@[@"cardType", @"type"] defaultValue:9223372036854775807];
    r37 = [(id)r35 length];
    if (!r37) goto label_0x0e6254;
    if (((9223372036854775807 == 9223372036854775807) & 1)) goto label_0x0e6254;
    r38 = [(id)r35 isEqualToString:@"全部功能"];
    if ((r38 & 1)) goto label_0x0e6254;
    r39 = [(id)r35 isEqualToString:@"更多功能"];
    if ((r39 & 1)) goto label_0x0e6254;
    r40 = [(id)r35 isEqualToString:@"更多服务"];
    if ((r40 & 1)) goto label_0x0e6254;
    r41 = [(id)r30 containsObject:r35];
    if ((r41 & 1)) goto label_0x0e6254;
    r42 = [(id)r30 addObject:r35];
    r43 = [TKKSRuntime safeStringFrom:(*v8)[0] selectors:@[@"subtitle", @"subTitle", @"desc", @"descriptionText", @"detailText", @"subTitleText", @"tips"]];
    r44 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r45 = [(id)r43 stringByTrimmingCharactersInSet:r44];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x0e6130;
    r47 = [(id)r45 isEqualToString:r35];
    if (!r47) goto label_0x0e6130;

label_0x0e6130: ;
    r48 = [[TKKSUserDetailExtensionItem alloc] init];
    r49 = [(id)r48 setTitle:r35];
    r50 = [0 length];
    r51 = [(id)r48 setSubtitle:((r50 == 0) ? 0 : 0)];
    r52 = [(id)r48 setCardType:r36];
    r53 = [(id)r35 length];
    if (!r53) goto label_0x0e61f0;
    r54 = [(id)r35 containsString:@"橱窗"];
    if ((r54 & 1)) goto label_0x0e61e4;
    r55 = [(id)r35 containsString:@"商品"];
    if ((r55 & 1)) goto label_0x0e61e4;
    r56 = [(id)r35 containsString:@"店铺"];
    if ((r56 & 1)) goto label_0x0e61e4;
    r57 = [(id)r35 containsString:@"好物"];
    if ((r57 & 1)) goto label_0x0e61e4;
    r58 = [(id)r35 containsString:@"买手"];
    if ((r58 & 1)) goto label_0x0e61e4;
    r59 = [(id)r35 containsString:@"商城"];
    if (!(r59 & 1)) goto label_0x0e6264;

label_0x0e61e4: ;
    goto label_0x0e61f8;

label_0x0e61f0: ;
    r60 = [(id)r48 setIconSymbol:@"sparkles"];
    r61 = [TKKSRuntime safeObjectFrom:(*v8)[0] selectors:@[@"lightIconURL", @"darkIconURL", @"iconURL", @"icon"]];
    r62 = hook_or_fn_0x0eff90(r61, (*v8)[0], @[@"lightIconURL", @"darkIconURL", @"iconURL", @"icon"]);
    r63 = [(id)r48 setIconURL:r62];
    r64 = [(id)r28 addObject:(*v8)[0]];
    r65 = [(id)r29 addObject:r48];
    if ((0 + 1) < r31) goto label_0x0e5ff4;
    goto label_0x0e653c;

label_0x0e6264: ;
    r66 = [(id)r35 containsString:@"直播"];
    if ((r66 & 1)) goto label_0x0e61f8;
    r67 = [(id)r35 containsString:@"群聊"];
    if ((r67 & 1)) goto label_0x0e62d0;
    r68 = [(id)r35 containsString:@"粉丝群"];
    if ((r68 & 1)) goto label_0x0e62d0;
    r69 = [(id)r35 containsString:@"社群"];
    if ((r69 & 1)) goto label_0x0e62d0;
    r70 = [(id)r35 containsString:@"群"];
    if (!(r70 & 1)) goto label_0x0e62dc;

label_0x0e62d0: ;
    goto label_0x0e61f8;

label_0x0e62dc: ;
    r71 = [(id)r35 containsString:@"团购"];
    if ((r71 & 1)) goto label_0x0e632c;
    r72 = [(id)r35 containsString:@"门店"];
    if ((r72 & 1)) goto label_0x0e632c;
    r73 = [(id)r35 containsString:@"美食"];
    if ((r73 & 1)) goto label_0x0e632c;
    r74 = [(id)r35 containsString:@"优惠"];
    if (!(r74 & 1)) goto label_0x0e6338;

label_0x0e632c: ;
    goto label_0x0e61f8;

label_0x0e6338: ;
    r75 = [(id)r35 containsString:@"音乐"];
    if ((r75 & 1)) goto label_0x0e6388;
    r76 = [(id)r35 containsString:@"歌单"];
    if ((r76 & 1)) goto label_0x0e6388;
    r77 = [(id)r35 containsString:@"汽水"];
    if ((r77 & 1)) goto label_0x0e6388;
    r78 = [(id)r35 containsString:@"播客"];
    if (!(r78 & 1)) goto label_0x0e6394;

label_0x0e6388: ;
    goto label_0x0e61f8;

label_0x0e6394: ;
    r79 = [(id)r35 containsString:@"粉丝团"];
    if ((r79 & 1)) goto label_0x0e63e4;
    r80 = [(id)r35 containsString:@"会员"];
    if ((r80 & 1)) goto label_0x0e63e4;
    r81 = [(id)r35 containsString:@"VIP"];
    if ((r81 & 1)) goto label_0x0e63e4;
    r82 = [(id)r35 containsString:@"守护"];
    if (!(r82 & 1)) goto label_0x0e63f0;

label_0x0e63e4: ;
    goto label_0x0e61f8;

label_0x0e63f0: ;
    r83 = [(id)r35 containsString:@"小程序"];
    if ((r83 & 1)) goto label_0x0e6440;
    r84 = [(id)r35 containsString:@"应用"];
    if ((r84 & 1)) goto label_0x0e6440;
    r85 = [(id)r35 containsString:@"游戏"];
    if ((r85 & 1)) goto label_0x0e6440;
    r86 = [(id)r35 containsString:@"服务"];
    if (!(r86 & 1)) goto label_0x0e644c;

label_0x0e6440: ;
    goto label_0x0e61f8;

label_0x0e644c: ;
    r87 = [(id)r35 containsString:@"预约"];
    if ((r87 & 1)) goto label_0x0e649c;
    r88 = [(id)r35 containsString:@"活动"];
    if ((r88 & 1)) goto label_0x0e649c;
    r89 = [(id)r35 containsString:@"演出"];
    if ((r89 & 1)) goto label_0x0e649c;
    r90 = [(id)r35 containsString:@"预告"];
    if (!(r90 & 1)) goto label_0x0e64a8;

label_0x0e649c: ;
    goto label_0x0e61f8;

label_0x0e64a8: ;
    r91 = [(id)r35 containsString:@"门票"];
    if ((r91 & 1)) goto label_0x0e64d0;
    r92 = [(id)r35 containsString:@"券"];
    if (!(r92 & 1)) goto label_0x0e64dc;

label_0x0e64d0: ;
    goto label_0x0e61f8;

label_0x0e64dc: ;
    r93 = [(id)r35 containsString:@"课程"];
    if ((r93 & 1)) goto label_0x0e6504;
    r94 = [(id)r35 containsString:@"专栏"];
    if (!(r94 & 1)) goto label_0x0e6510;

label_0x0e6504: ;
    goto label_0x0e61f8;

label_0x0e6510: ;
    r95 = [(id)r35 containsString:@"书单"];
    goto label_0x0e61f8;
    r96 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r96) goto label_0x0e5ff0;
    r97 = [(id)r28 copy];
    r98 = [(id)r97 setExtensionCardModels:r97];
    r99 = [(id)r29 copy];
    if ((*stack_chk_guard) != @"sparkles") goto label_0x0e6604;
    return r99;

label_0x0e65a0: ;
    r100 = DY_SDK_CALL(NSSelectorFromString, @"showExtensionAreaCardList:");
    if (!DY_SDK_CALL(NSClassFromString, @"AWEProfileExtensionAreaHelper")) goto label_0x0e5f34;
    r101 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r100);
    if (!(r101 & 1)) goto label_0x0e5f34;
    r102 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEProfileExtensionAreaHelper"), r100, (0 + 1));
    r103 = [r1[0xc48] class];
    r104 = DY_SDK_CALL(objc_opt_isKindOfClass, r102, r103, (0 + 1));
    if (!(r104 & 1)) goto label_0x0e65fc;
    r105 = [(id)r102 count];
    if (!r105) goto label_0x0e65fc;
    r106 = [(id)r1 addObjectsFromArray:r102];
    goto label_0x0e5f34;

label_0x0e6604: ;

label_0x0e5d6c: ;
label_0x0e5e9c: ;
label_0x0e5ebc: ;
label_0x0e5f34: ;
label_0x0e5f7c: ;
label_0x0e5f80: ;
label_0x0e5ff4: ;
label_0x0e6000: ;
label_0x0e61f8: ;
label_0x0e6254: ;
label_0x0e653c: ;
label_0x0e654c: ;
label_0x0e65fc: ;
    return (id)DYVal();
}

// [0x0e6608..0x0e7e3c]
- (id)buildSnapshot {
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
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x2a0, local_0x320, local_0x3a0, local_0x420, local_0x428, local_0x70, local_0xa0;
    DYVal local_0xe0;
    DYVal stack_chk_guard, v0, v2, v29, v8, w8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [[TKKSUserDetailSnapshot alloc] init];
    r2 = [self detailVC];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"getUserModel", @"user"]];
    if (!r3) goto label_0x0e6670;
    goto label_0x0e66b8;

label_0x0e6670: ;
    r4 = [self headerContainerVC];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"user", @"userModel"]];
    if (!r5) goto label_0x0e6d90;

label_0x0e66b8: ;
    r6 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"userID", @"uid"]];
    r7 = [(id)r1 setUserID:((r6 == 0) ? @"" : r6)];
    r8 = [(id)r1 userID];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x0e6840;
    r10 = [(id)r1 userID];
    r11 = [self lastLoadedUserID];
    r12 = [(id)r10 isEqualToString:r11];
    if ((r12 & 1)) goto label_0x0e6844;
    r13 = [(id)r1 userID];
    r14 = [self setLastLoadedUserID:r13];
    r15 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"secUserID", @"secUid"]];
    r16 = [(id)r1 userID];
    r17 = [TKKSConfig shared];
    r18 = [(id)r17 setLastVisitedUserID:r16];
    r19 = [TKKSConfig shared];
    r20 = [(id)r19 setLastVisitedSecUID:((r15 == 0) ? @"" : r15)];
    r21 = [self setFullUserLoaded:0];
    r22 = [self setDidSyncSegmentAfterLoad:0];
    r23 = [self setHarvestedNativeTags:NSArray0__struct];
    r24 = [self setHarvestedCoverURL:0];
    r25 = [self setHarvestedCoverImage:0];
    r26 = [self setHarvestedAvatarImage:0];
    r27 = [self setNativeExtensionContainer:0];
    r28 = [self setNativeExtensionPageHost:0];
    r29 = [self setExtensionCardModels:NSArray0__struct];
    r30 = [self dismissExtensionPopoverAnimated:0];

label_0x0e6844: ;
    r31 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"nickname", @"passport_nickname"]];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x0e6870;
    r33 = [(id)r1 setNickname:r31];

label_0x0e6870: ;
    r34 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"uniqueIDForShow", @"uniqueID", @"shortID"]];
    r35 = [(id)r34 length];
    if (!r35) goto label_0x0e68a0;
    r36 = [(id)r1 setDouyinID:r34];

label_0x0e68a0: ;
    r37 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"signature", @"profileSignature"]];
    r38 = [(id)r37 length];
    if (!r38) goto label_0x0e6c18;
    r39 = [(id)r1 setSignature:r37];
    r40 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"signatureExtra"]];
    r41 = [(id)r37 length];
    if (!r41) goto label_0x0e6bf8;
    r42 = [NSArray class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r42, r5, @[@"signatureExtra"]);
    if (!(r43 & 1)) goto label_0x0e6bf8;
    r44 = [NSMutableDictionary dictionary];
    r45 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789"];
    r46 = [(id)r45 invertedSet];
    r47 = [(id)r40 countByEnumeratingWithState:&local_0x1e0 objects:(v29 - 0xf0) count:16];
    if (!r47) goto label_0x0e6bd4;

label_0x0e6990: ;

label_0x0e6994: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e69a4;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x0e69a4: ;
    r49 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"type"] defaultValue:-1];
    if (!r49) goto label_0x0e69c8;
    if ((0 + 1) < r47) goto label_0x0e6994;
    goto label_0x0e6bc4;
    r50 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"start"] defaultValue:-1];
    r51 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"end"] defaultValue:-1];
    if (((r50 >> 63) & 1)) goto label_0x0e69bc;
    if ((0 + 1) <= r47) goto label_0x0e69bc;
    r52 = [(id)r37 length];
    if (r51 hi r52) goto label_0x0e69bc;
    r53 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"userId"]];
    r54 = [TKKSRuntime safeStringFrom:v8[0] selectors:@[@"secUserID"]];
    r55 = [(id)r53 length];
    if (!r55) goto label_0x0e6a7c;
    r56 = [(id)r53 isEqualToString:@"0"];
    if ((r56 & 1)) goto label_0x0e6a7c;
    r57 = [(id)r53 rangeOfCharacterFromSet:r46];
    if (r57 != 9223372036854775807) goto label_0x0e6a7c;
    goto label_0x0e6a88;
    r58 = [(id)r54 length];
    if (!r58) goto label_0x0e6bb4;

label_0x0e6a88: ;
    r59 = [[NSURLComponents alloc] init];
    r60 = [(id)r59 setScheme:@"aweme"];
    r61 = [(id)r59 setHost:@"user"];
    if (!0) goto label_0x0e6ae0;
    r62 = [@"/profile/" stringByAppendingString:r53];

label_0x0e6ae0: ;
    r63 = [(id)r59 setPath:v2];
    if (!0) goto label_0x0e6af0;
    r64 = [(id)r54 length];
    if (!r64) goto label_0x0e6b54;
    r65 = [NSURLQueryItem queryItemWithName:@"sec_uid" value:r54];
    r66 = [NSArray arrayWithObjects:(v29 - 0xf8) count:1];
    r67 = [(id)r59 setQueryItems:r66];

label_0x0e6b54: ;
    r68 = [(id)r59 URL];
    if (!r68) goto label_0x0e6bac;
    r69 = [(id)r59 URL];
    r70 = [NSValue valueWithRange:r50];
    r71 = [(id)r44 setObject:r69 forKeyedSubscript:r70];
    goto label_0x0e69bc;
    r72 = [(id)r40 countByEnumeratingWithState:&local_0x1e0 objects:(v29 - 0xf0) count:16];
    if (r72) goto label_0x0e6990;
    r73 = [(id)r44 copy];
    goto label_0x0e6bfc;
    r74 = [(id)r1 setSignatureLinks:NSDictionary0__struct];

label_0x0e6c18: ;
    r75 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"]];
    r76 = hook_or_fn_0x0eff90(r75, r5, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"]);
    r77 = [(id)r1 setAvatarURL:r76];
    r78 = [self harvestedAvatarImage];
    if (r78) goto label_0x0e6da8;
    r79 = [@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"] countByEnumeratingWithState:&local_0x1a0 objects:&local_0x428 count:16];
    if (!r79) goto label_0x0e6da4;

label_0x0e6ca0: ;

label_0x0e6ca4: ;
    if ((*v8) == (*v8)) goto label_0x0e6cb4;
    r80 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"]);

label_0x0e6cb4: ;
    r81 = [NSArray arrayWithObjects:&local_0x420 count:1];
    r82 = [TKKSRuntime safeObjectFrom:r5 selectors:r81];
    r83 = hook_or_fn_0x0eff90(r82, r5, r81);
    r84 = [(id)r83 length];
    if (!r84) goto label_0x0e6d50;
    r85 = [TKKSImageLoader cachedDouyinImageForURLString:r83];
    if (!r85) goto label_0x0e6d4c;
    goto label_0x0e6d50;

label_0x0e6d4c: ;
    if (!1) goto label_0x0e6d84;
    if ((0 + 1) < r79) goto label_0x0e6ca4;
    r86 = [@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb", @"avatarURLs"] countByEnumeratingWithState:&local_0x1a0 objects:&local_0x428 count:16];
    if (r86) goto label_0x0e6ca0;
    goto label_0x0e6da8;

label_0x0e6d84: ;
    goto label_0x0e6da8;
    goto label_0x0e71f8;

label_0x0e6da4: ;
    r87 = [(id)r1 setAvatarImage:0];
    r88 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"profileCover", @"whiteProfileCover", @"coverURL", @"coverUrls", @"coverAndHeadImageInfo", @"coverUrl"]];
    r89 = hook_or_fn_0x0eff90(r88, r5, @[@"profileCover", @"whiteProfileCover", @"coverURL", @"coverUrls", @"coverAndHeadImageInfo", @"coverUrl"]);
    r90 = [(id)r89 length];
    if (!r88) goto label_0x0e6e24;
    if (r90) goto label_0x0e6e24;
    r91 = [TKKSRuntime safeObjectFrom:r88 selectors:@[@"coverList", @"bannerList", @"coverURL", @"originURLList", @"urlList"]];
    r92 = hook_or_fn_0x0eff90(r91, r88, @[@"coverList", @"bannerList", @"coverURL", @"originURLList", @"urlList"]);

label_0x0e6e24: ;
    r93 = [self harvestedCoverURL];
    r94 = [(id)r93 length];
    if (!r94) goto label_0x0e6e58;
    r95 = [self harvestedCoverURL];
    goto label_0x0e6e5c;

label_0x0e6e58: ;
    r96 = [(id)r1 setCoverURL:r92];
    if (!r94) goto label_0x0e6e6c;
    r97 = [TKKSRuntime safeBoolFrom:r5 selectors:@[@"hasStory", @"showStory"] defaultValue:0];
    if (!(r97 & 1)) goto label_0x0e6e90;
    goto label_0x0e6ea8;

label_0x0e6e90: ;
    r98 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"storyCount"] defaultValue:0];

label_0x0e6ea8: ;
    r99 = [(id)r1 setHasStory:v2];
    r100 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"totalFavorited", @"favoritedCount"] defaultValue:0];
    r101 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"followingCount"] defaultValue:0];
    r102 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"displayedFollowerCount", @"followerCount", @"fansCount"] defaultValue:0];
    r103 = hook_or_fn_0x0f1ae8(r100, r5, @[@"displayedFollowerCount", @"followerCount", @"fansCount"]);
    r104 = [(id)r1 setPraiseText:r103];
    r105 = hook_or_fn_0x0f1ae8(r101, r103, @[@"displayedFollowerCount", @"followerCount", @"fansCount"]);
    r106 = [(id)r1 setFollowingText:r105];
    r107 = hook_or_fn_0x0f1ae8(r102, r105, @[@"displayedFollowerCount", @"followerCount", @"fansCount"]);
    r108 = [(id)r1 setFollowerText:r107];
    r109 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"followStatus", @"cacheFollowStatus"] defaultValue:0];
    r110 = [(id)r1 setFollowStatus:r109];
    r111 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"followerStatus"] defaultValue:0];
    r112 = [(id)r1 setFollowerStatus:r111];
    r113 = [TKKSRuntime safeBoolFrom:r5 selectors:@[@"hideLocation"] defaultValue:0];
    if (!(r113 & 1)) goto label_0x0e6fb0;
    goto label_0x0e71f8;
    r114 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r115 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"country", @"countryName"]];
    r116 = [(id)r115 stringByTrimmingCharactersInSet:r114];
    r117 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"province"]];
    r118 = [(id)r117 stringByTrimmingCharactersInSet:r114];
    r119 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"city"]];
    r120 = [(id)r119 stringByTrimmingCharactersInSet:r114];
    r121 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"district"]];
    r122 = [(id)r121 stringByTrimmingCharactersInSet:r114];
    r123 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"displayLocation", @"location"]];
    r124 = [(id)r123 stringByTrimmingCharactersInSet:r114];
    r125 = [NSMutableArray array];
    r126 = [(id)r116 isEqualToString:@"中国"];
    if ((r126 & 1)) goto label_0x0e714c;
    r127 = [(id)r116 isEqualToString:@"中国大陆"];
    if ((r127 & 1)) goto label_0x0e714c;
    r128 = [(id)r116 isEqualToString:@"中国内地"];
    if ((r128 & 1)) goto label_0x0e714c;
    r129 = [(id)r116 isEqualToString:@"中华人民共和国"];
    if (!(r129 & 1)) goto label_0x0e7d10;

label_0x0e714c: ;
    r130 = [(id)r118 length];
    if (r130) goto label_0x0e716c;
    r131 = [(id)r120 length];
    if (r131) goto label_0x0e716c;
    r132 = [(id)r122 length];
    r133 = [(id)r116 length];
    if (!r133) goto label_0x0e7180;
    if ((1 & 1)) goto label_0x0e7180;
    return ((v29 - 0xf0)[0x10])((v29 - 0xf0), r116);

label_0x0e7180: ;
    r134 = ((v29 - 0xf0)[0x10])((v29 - 0xf0), r118);
    r135 = ((v29 - 0xf0)[0x10])((v29 - 0xf0), r120);
    r136 = ((v29 - 0xf0)[0x10])((v29 - 0xf0), r122);
    r137 = [(id)r125 count];
    if (r137) goto label_0x0e71c0;
    r138 = [(id)r124 length];
    if (!r138) goto label_0x0e71c0;
    r139 = [(id)r125 addObject:r124];
    r140 = [(id)r125 componentsJoinedByString:@" · "];
    r141 = [NSMutableArray array];
    r142 = [self harvestedNativeTags];
    r143 = [(id)r142 count];
    if (!r143) goto label_0x0e7268;
    r144 = [self harvestedNativeTags];
    r145 = [(id)r141 addObjectsFromArray:r144];
    goto label_0x0e7388;

label_0x0e7268: ;
    if (!1) goto label_0x0e72b8;
    r146 = [(id)r140 length];
    if (!r146) goto label_0x0e727c;
    r147 = [(id)r141 addObject:r140];

label_0x0e727c: ;
    r148 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"genderDisplayString", @"defaultGenderDisplayString"]];
    r149 = [(id)r148 isEqualToString:@"他"];
    if (!(r149 & 1)) goto label_0x0e72c0;
    goto label_0x0e72d8;

label_0x0e72b8: ;
    goto label_0x0e738c;

label_0x0e72c0: ;
    r150 = [(id)r148 isEqualToString:@"她"];
    if (!r150) goto label_0x0e72e0;

label_0x0e72e0: ;
    r151 = [TKKSRuntime safeIntegerFrom:r5 selectors:@[@"userAge"] defaultValue:0];
    r152 = [@"女" length];
    if (!r152) goto label_0x0e7330;
    if ((r151 - 1) hi 0x76) goto label_0x0e7330;

label_0x0e7314: ;
    r153 = [(id)v0 stringWithFormat:v2];
    r154 = [(id)r141 addObject:r153];
    goto label_0x0e735c;
    r155 = [@"女" length];
    if (!r155) goto label_0x0e7340;
    r156 = [(id)r141 addObject:@"女"];
    goto label_0x0e735c;

label_0x0e7340: ;
    if ((r151 - 1) hi 0x76) goto label_0x0e735c;
    goto label_0x0e7314;

label_0x0e735c: ;
    r157 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"schoolName"]];
    r158 = [(id)r157 length];
    if (!r158) goto label_0x0e7384;
    r159 = [(id)r141 addObject:r157];
    r160 = [(id)r140 length];
    if (!r160) goto label_0x0e74d0;
    r161 = [(id)r141 countByEnumeratingWithState:&local_0x160 objects:&local_0x3a0 count:16];
    if (!r161) goto label_0x0e74ac;

label_0x0e73d0: ;

label_0x0e73d4: ;
    if ((*v8) == (*v8)) goto label_0x0e73e4;
    r162 = DY_SDK_CALL(objc_enumerationMutation, r141);

label_0x0e73e4: ;
    r163 = [v8[0] containsString:@"IP"];
    if ((r163 & 1)) goto label_0x0e7490;
    r164 = [v8[0] containsString:@"属地"];
    if ((r164 & 1)) goto label_0x0e7490;
    r165 = [v8[0] containsString:r140];
    if ((r165 & 1)) goto label_0x0e74c4;
    r166 = [(id)r125 countByEnumeratingWithState:&local_0x120 objects:&local_0x320 count:16];
    if (!r166) goto label_0x0e7480;

label_0x0e7434: ;

label_0x0e7438: ;
    if ((*v8) == (*v8)) goto label_0x0e7448;
    r167 = DY_SDK_CALL(objc_enumerationMutation, r125);

label_0x0e7448: ;
    r168 = [v8[0] length];
    if (!r168) goto label_0x0e7464;
    r169 = [v8[0] containsString:v8[0]];
    if ((r169 & 1)) goto label_0x0e74b8;
    if ((0 + 1) < r166) goto label_0x0e7438;
    r170 = [(id)r125 countByEnumeratingWithState:&local_0x120 objects:&local_0x320 count:16];
    if (r170) goto label_0x0e7434;
    if ((0 + 1) < r161) goto label_0x0e73d4;
    r171 = [(id)r141 countByEnumeratingWithState:&local_0x160 objects:&local_0x3a0 count:16];
    if (r171) goto label_0x0e73d0;
    r172 = [(id)r141 addObject:r140];
    goto label_0x0e74cc;

label_0x0e74cc: ;
    r173 = [(id)r141 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2a0 count:16];
    if (!r173) goto label_0x0e7548;

label_0x0e74fc: ;

label_0x0e7500: ;
    if ((*v8) == (*v8)) goto label_0x0e7510;
    r174 = DY_SDK_CALL(objc_enumerationMutation, r141);

label_0x0e7510: ;
    r175 = [v8[0] containsString:@"IP"];
    if ((r175 & 1)) goto label_0x0e7678;
    r176 = [v8[0] containsString:@"属地"];
    if ((r176 & 1)) goto label_0x0e7678;
    if ((0 + 1) < r173) goto label_0x0e7500;
    r177 = [(id)r141 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2a0 count:16];
    if (r177) goto label_0x0e74fc;
    if (!0) goto label_0x0e7870;
    r178 = [TKKSRuntime safeStringFrom:r5 selectors:@[@"ipLocation", @"iplocation"]];
    r179 = [(id)r178 length];
    if (r179) goto label_0x0e7d6c;
    r180 = [self headerContainerVC];
    r181 = [(id)r180 isViewLoaded];
    if (!r181) goto label_0x0e7d08;
    r182 = [NSMutableArray array];
    r183 = [self headerContainerVC];
    r184 = [(id)r183 view];
    r185 = hook_or_fn_0x0f1b7c(r184, r182, 7, 1);
    r186 = [(id)r182 countByEnumeratingWithState:&local_0xa0 objects:&local_0x220 count:16];
    if (!r186) goto label_0x0e7d58;

label_0x0e7618: ;

label_0x0e761c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e762c;
    r187 = DY_SDK_CALL(objc_enumerationMutation, r182);

label_0x0e762c: ;
    r188 = [v8[0] containsString:@"IP"];
    if ((r188 & 1)) goto label_0x0e764c;
    r189 = [v8[0] containsString:@"属地"];
    if (!r189) goto label_0x0e7658;
    r190 = [v8[0] length];
    if (r190 ls 24) goto label_0x0e7d3c;
    if ((0 + 1) < r186) goto label_0x0e761c;
    r191 = [(id)r182 countByEnumeratingWithState:&local_0xa0 objects:&local_0x220 count:16];
    if (r191) goto label_0x0e7618;
    goto label_0x0e7d44;

label_0x0e7678: ;
    r192 = [(id)r5 copy];
    r193 = [(id)r1 setTags:r192];
    r194 = [self harvestedFollowTitle];
    r195 = [(id)r1 setFollowButtonTitle:r194];
    r196 = [self nativeUrgeButton];
    r197 = [(id)r1 setCanShowUrgeButton:(r196 != 0)];
    r198 = [self nativeMessageButton];
    if (!r198) goto label_0x0e76f8;
    goto label_0x0e7710;

label_0x0e76f8: ;
    r199 = [@selector(iconOnlyMode)[0xf60] safeBoolFrom:(0 + 1) selectors:@[@"shouldShowMessageEntry"] defaultValue:1];

label_0x0e7710: ;
    r200 = [(id)r1 setCanShowMessageButton:v2];
    r201 = [self nativeMessageButton];
    if ((((r201 == 0) ? w8 : (0 + 1)) & 1)) goto label_0x0e7748;
    r202 = [(id)r1 setCanShowMessageButton:1];

label_0x0e7748: ;
    r203 = [self nativeRecommendButton];
    r204 = [(id)r1 setCanShowRecommendButton:(r203 != 0)];
    r205 = [self harvestExtensionItemsForUser:(0 + 1)];
    r206 = [(id)r1 setExtensionItems:r205];
    r207 = [self fullUserLoaded];
    if (w8 != 1) goto label_0x0e77d0;
    r208 = DY_SDK_CALL(NSSelectorFromString, @"showFavoriteList", r205);
    r209 = DY_SDK_CALL(objc_opt_respondsToSelector, (0 + 1), r208, r205);
    if (!(r209 & 1)) goto label_0x0e77d8;
    r210 = [@selector(iconOnlyMode)[0xf60] safeBoolFrom:(0 + 1) selectors:@[@"showFavoriteList"] defaultValue:1];
    goto label_0x0e77dc;

label_0x0e77d0: ;
    goto label_0x0e77f8;

label_0x0e77d8: ;

label_0x0e77dc: ;
    r211 = [@selector(iconOnlyMode)[0xf60] safeBoolFrom:(0 + 1) selectors:@[@"secret", @"privateAccount"] defaultValue:0];
    r212 = [NSMutableArray array];
    r213 = [self nativeSegmentView];
    if (!r213) goto label_0x0e7828;
    goto label_0x0e78ac;

label_0x0e7828: ;
    r214 = [self tabListVC];
    r215 = [TKKSRuntime safeObjectFrom:r214 selectors:@[@"segmentView"]];
    if (!r215) goto label_0x0e7878;
    goto label_0x0e789c;

label_0x0e7870: ;
    goto label_0x0e7688;

label_0x0e7878: ;
    r216 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"segmentView"]];
    if (!r216) goto label_0x0e7bac;
    r217 = [self setNativeSegmentView:r216];
    r218 = [TKKSRuntime safeIntegerFrom:r216 selectors:@[@"selectedIndex"] defaultValue:0];

label_0x0e78d0: ;
    r219 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"tabHelper"]];
    r220 = [TKKSRuntime safeObjectFrom:r219 selectors:@[@"tabArray"]];
    r221 = [NSArray class];
    r222 = DY_SDK_CALL(objc_opt_isKindOfClass, r220, r221, r219, @[@"tabArray"]);
    if (!(r207 & 1)) goto label_0x0e7bc8;
    r223 = [TKKSRuntime safeObjectFrom:r219 selectors:@[@"tabTitles"]];
    r224 = [NSArray class];
    r225 = DY_SDK_CALL(objc_opt_isKindOfClass, r223, r224, r219, @[@"tabTitles"]);
    if (!(r225 & 1)) goto label_0x0e7a78;
    r226 = [(id)r223 count];
    if (!r226) goto label_0x0e7a78;
    r227 = [(id)r223 count];
    if (0 >= r227) goto label_0x0e7a74;
    r228 = [(id)r223 objectAtIndexedSubscript:0];
    r229 = [NSString class];
    r230 = DY_SDK_CALL(objc_opt_isKindOfClass, r228, r229, 0, @[@"tabTitles"]);
    r231 = [((0 != r227) ? r228 : 0) length];
    if (!r231) goto label_0x0e7a60;
    r232 = (&local_0x70[0x10])(&local_0x70, 0, ((0 != r227) ? r228 : 0), 0);
    if (!r232) goto label_0x0e7a14;
    r233 = [((0 != r227) ? r228 : 0) containsString:@"🔒"];
    if (!(r233 & 1)) goto label_0x0e7a34;
    r234 = hook_or_fn_0x0f1dc8(((0 != r227) ? r228 : 0), 0, r216, r219);
    goto label_0x0e7a50;
    r235 = [NSString stringWithFormat:@"%@ 🔒"];
    r236 = [(id)r212 addObject:r235];
    goto label_0x0e79b4;

label_0x0e7a78: ;
    if ((0 & 1)) goto label_0x0e7bc4;
    r237 = [(id)r212 count];
    if (r237) goto label_0x0e7bc4;
    r238 = [TKKSRuntime safeObjectFrom:r216 selectors:@[@"segmentItems", @"segmentItemArray", @"itemModels", @"items", @"titles", @"titleArray"]];
    r239 = [NSArray class];
    r240 = DY_SDK_CALL(objc_opt_isKindOfClass, r238, r239, r216, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items", @"titles", @"titleArray"]);
    if (!(r240 & 1)) goto label_0x0e7bc0;
    r241 = [(id)r238 count];
    if (0 >= r241) goto label_0x0e7bbc;
    r242 = [(id)r238 objectAtIndexedSubscript:0];
    r243 = [NSString class];
    r244 = DY_SDK_CALL(objc_opt_isKindOfClass, r242, r243, 0, @[@"segmentItems", @"segmentItemArray", @"itemModels", @"items", @"titles", @"titleArray"]);
    if (!(r244 & 1)) goto label_0x0e7af4;
    goto label_0x0e7b14;
    r245 = [TKKSRuntime safeStringFrom:r242 selectors:@[@"title", @"selectedTitle", @"backupTitle", @"text", @"displayTitle"]];
    r246 = [(id)r245 length];
    if (!r246) goto label_0x0e7b98;
    r247 = [NSString class];
    r248 = DY_SDK_CALL(objc_opt_isKindOfClass, r242, r247, r242, @[@"title", @"selectedTitle", @"backupTitle", @"text", @"displayTitle"]);
    r249 = (&local_0x70[0x10])(&local_0x70, 0, r245, ((0 != r241) ? 0 : r242));
    if (!r249) goto label_0x0e7b4c;
    r250 = [(id)r245 containsString:@"🔒"];
    if (!(r250 & 1)) goto label_0x0e7b6c;
    r251 = hook_or_fn_0x0f1dc8(r245, 0, r216, r219);
    goto label_0x0e7b88;
    r252 = [NSString stringWithFormat:@"%@ 🔒"];
    r253 = [(id)r212 addObject:r252];
    goto label_0x0e7abc;

label_0x0e7bac: ;
    goto label_0x0e78d0;

label_0x0e7bc8: ;
    if (0 <= 0) goto label_0x0e7be0;
    goto label_0x0e7c1c;

label_0x0e7be0: ;
    r254 = [0 tabListVC];
    r255 = [TKKSRuntime safeIntegerFrom:r254 selectors:@[@"selectedIndex"] defaultValue:-1];
    r256 = [(id)r212 count];
    if (r256) goto label_0x0e7c64;
    r257 = hook_or_fn_0x0f1dc8(@"作品", 0, r216, r219);
    r258 = [(id)r257 length];
    r259 = [(id)r212 addObject:((r258 == 0) ? @"作品" : r257)];
    r260 = [self pendingSelectedTabIndex];
    if (((r260 >> 63) & 1)) goto label_0x0e7c90;
    r261 = DY_SDK_CALL(CACurrentMediaTime, r260, 0, ((r258 == 0) ? @"作品" : r257), r219);
    r262 = [self pendingSelectedTabUntil];
    if (d8 <= d0) goto label_0x0e7c90;
    r263 = [self pendingSelectedTabIndex];

label_0x0e7c90: ;
    if (((r263 >> 63) & 1)) goto label_0x0e7ca0;
    r264 = [(id)r212 count];
    if (r263 < r264) goto label_0x0e7ca4;

label_0x0e7ca0: ;

label_0x0e7ca4: ;
    r265 = [(id)r1 setTabTitles:r212];
    r266 = [(id)r1 setSelectedTabIndex:0];
    if ((*stack_chk_guard) != v8) goto label_0x0e7e38;
    return r1;

label_0x0e7d08: ;
    goto label_0x0e7d6c;

label_0x0e7d10: ;
    r267 = [((r255 < 0) ? 0 : r255) lowercaseString];
    r268 = [(id)r267 isEqualToString:@"china"];
    if (!(r268 & 1)) goto label_0x0e7e04;
    goto label_0x0e7e2c;

label_0x0e7d44: ;
    goto label_0x0e7d5c;

label_0x0e7d58: ;
    r269 = [(id)r1 length];
    if (!r269) goto label_0x0e7684;
    r270 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r271 = [(id)r1 stringByTrimmingCharactersInSet:r270];
    r272 = [(id)r271 containsString:@"IP"];
    if ((r272 & 1)) goto label_0x0e7db8;
    r273 = [(id)r271 containsString:@"属地"];
    if (!r273) goto label_0x0e7dc4;
    goto label_0x0e7de8;
    r274 = [NSString stringWithFormat:@"IP：%@"];

label_0x0e7de8: ;
    r275 = [(id)r141 insertObject:r274 atIndex:0];
    goto label_0x0e7684;

label_0x0e7e04: ;
    r276 = [self lowercaseString];
    r277 = [(id)r276 isEqualToString:@"cn"];
    goto label_0x0e7150;

label_0x0e7e38: ;

label_0x0e6840: ;
label_0x0e69bc: ;
label_0x0e69c8: ;
label_0x0e6a7c: ;
label_0x0e6af0: ;
label_0x0e6bac: ;
label_0x0e6bb4: ;
label_0x0e6bc4: ;
label_0x0e6bd4: ;
label_0x0e6bf8: ;
label_0x0e6bfc: ;
label_0x0e6d50: ;
label_0x0e6d90: ;
label_0x0e6da8: ;
label_0x0e6e5c: ;
label_0x0e6e6c: ;
label_0x0e6fb0: ;
label_0x0e7150: ;
label_0x0e716c: ;
label_0x0e71c0: ;
label_0x0e71f8: ;
label_0x0e72d8: ;
label_0x0e7330: ;
label_0x0e7384: ;
label_0x0e7388: ;
label_0x0e738c: ;
label_0x0e7464: ;
label_0x0e7480: ;
label_0x0e7490: ;
label_0x0e74ac: ;
label_0x0e74b8: ;
label_0x0e74c4: ;
label_0x0e74d0: ;
label_0x0e7548: ;
label_0x0e764c: ;
label_0x0e7658: ;
label_0x0e7684: ;
label_0x0e7688: ;
label_0x0e77f8: ;
label_0x0e789c: ;
label_0x0e78ac: ;
label_0x0e79b4: ;
label_0x0e7a14: ;
label_0x0e7a34: ;
label_0x0e7a50: ;
label_0x0e7a60: ;
label_0x0e7a74: ;
label_0x0e7abc: ;
label_0x0e7af4: ;
label_0x0e7b14: ;
label_0x0e7b4c: ;
label_0x0e7b6c: ;
label_0x0e7b88: ;
label_0x0e7b98: ;
label_0x0e7bbc: ;
label_0x0e7bc0: ;
label_0x0e7bc4: ;
label_0x0e7c1c: ;
label_0x0e7c64: ;
label_0x0e7d3c: ;
label_0x0e7d5c: ;
label_0x0e7d6c: ;
label_0x0e7db8: ;
label_0x0e7dc4: ;
label_0x0e7e2c: ;
    return (id)DYVal();
}

// [0x0e7e3c..0x0e7ff4]
- (double)baseHeaderHeight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3;
    double d0 = 0.0, d2 = 0.0;
    r1 = [self detailVC];
    if (!r1) goto label_0x0e7eac;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x0e7eac;
    r3 = [(id)r1 view];
    r4 = [(id)r3 bounds];
    if (d2 <= 50) goto label_0x0e7fec;
    r5 = [(id)r1 view];
    r6 = [(id)r5 bounds];
    goto label_0x0e7ed0;

label_0x0e7eac: ;

label_0x0e7eb0: ;
    r7 = UIScreen.mainScreen;
    r8 = [(id)r7 bounds];
    if (!0) goto label_0x0e7ed4;

label_0x0e7ed4: ;
    r9 = [(id)r1 view];
    r10 = hook_or_fn_0x0f1500(r9);
    r11 = [self headerView];
    if (r11) goto label_0x0e7f68;
    r12 = [[TKKSUserDetailHeaderView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 360)];
    r13 = [self setHeaderView:r12];
    r14 = [self headerView];
    r15 = [(id)r14 setDelegate:self];
    r16 = [self headerView];
    r17 = [(id)r16 setTag:0xbdfdb];

label_0x0e7f68: ;
    r18 = [TKKSConfig shared];
    r19 = [(id)r18 userDetailStyle];
    r20 = [self headerView];
    r21 = [(id)r20 setDetailStyle:r19];
    r22 = [self headerView];
    r23 = [(id)r22 setSyncedProfileMode:0];
    r24 = [self headerView];
    r25 = [(id)r24 preferredHeightForWidth:0 safeAreaTop:v3];
    return d0;

label_0x0e7fec: ;
    goto label_0x0e7eb0;

label_0x0e7ed0: ;
    return (double)DYVal();
}

// [0x0e7ff4..0x0e800c]
- (double)reportedHeaderHeight {
    DYVal r1;
    double d0 = 0.0;
    r1 = [self baseHeaderHeight];
    return (d0 + 10);
}

// [0x0e800c..0x0e81a4]
- (void)harvestCoverFromBannerView:(id)harvestCoverFromBannerView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    if (!harvestCoverFromBannerView) goto label_0x0e8198;
    r1 = [TKKSRuntime safeObjectFrom:harvestCoverFromBannerView selectors:@[@"bannerList", @"infiniteBannerList"]];
    r2 = hook_or_fn_0x0eff90(r1, v30, harvestCoverFromBannerView, @[@"bannerList", @"infiniteBannerList"]);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x0e80c8;
    r4 = [self harvestedCoverURL];
    r5 = [(id)r4 isEqualToString:r2];
    if ((r5 & 1)) goto label_0x0e80c8;
    r6 = [self setHarvestedCoverURL:r2];
    r7 = [self backdropView];
    r8 = [self lastSnapshot];
    r9 = [(id)r8 avatarURL];
    r10 = [(id)r7 applyCoverURL:r2 fallbackAvatarURL:r9];

label_0x0e80c8: ;
    r11 = [TKKSRuntime safeObjectFrom:harvestCoverFromBannerView selectors:@[@"imageView", @"scaleImageView"]];
    r12 = [UIImageView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, harvestCoverFromBannerView, @[@"imageView", @"scaleImageView"]);
    if (!(r13 & 1)) goto label_0x0e8110;
    r14 = [(id)r11 image];
    if (!r14) goto label_0x0e8110;
    goto label_0x0e812c;
    r15 = [self findFirstLargeImageInView:harvestCoverFromBannerView depth:5];
    if (!r15) goto label_0x0e8188;

label_0x0e812c: ;
    r16 = [self harvestedCoverImage];
    if (r16 == r15) goto label_0x0e8188;
    r17 = [self setHarvestedCoverImage:r15];
    r18 = [self harvestedCoverURL];
    r19 = [(id)r18 length];
    if (r19) goto label_0x0e8188;
    r20 = [self backdropView];
    r21 = [(id)r20 applyDirectCoverImage:r15];

label_0x0e8198: ;
    return;

label_0x0e8110: ;
label_0x0e8188: ;
    return;
}

// [0x0e81a4..0x0e82a8]
- (id)findFirstAvatarImageInView:(id)findFirstAvatarImageInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!findFirstAvatarImageInView) goto label_0x0e828c;
    if (((depth >> 63) & 1)) goto label_0x0e828c;
    r1 = [UIImageView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, findFirstAvatarImageInView, r1, findFirstAvatarImageInView, depth);
    if (!(r2 & 1)) goto label_0x0e8214;
    r3 = [findFirstAvatarImageInView image];
    if (!r3) goto label_0x0e8210;
    r4 = [(id)r3 size];
    if (findFirstAvatarImageInView < 30) goto label_0x0e8210;
    r5 = [(id)r3 size];
    if (depth >= 30) goto label_0x0e828c;

label_0x0e8214: ;
    if (!depth) goto label_0x0e8288;
    r6 = findFirstAvatarImageInView.subviews;
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x0e8274;

label_0x0e8238: ;
    if ((*v8) == (*v8)) goto label_0x0e8248;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [self findFirstAvatarImageInView:(*v8)[0] depth:(depth - 1)];
    if (r9) goto label_0x0e827c;
    if ((0 + 1) < r7) goto label_0x0e823c;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x0e8238;

label_0x0e8274: ;
    goto label_0x0e8280;

label_0x0e827c: ;
    goto label_0x0e828c;

label_0x0e8288: ;
    if ((*stack_chk_guard) != v8) goto label_0x0e82a4;
    return 0;

label_0x0e82a4: ;

label_0x0e8210: ;
label_0x0e823c: ;
label_0x0e8248: ;
label_0x0e8280: ;
label_0x0e828c: ;
    return (id)DYVal();
}

// [0x0e82a8..0x0e8310]
- (void)harvestAvatarFromNativeCell:(id)harvestAvatarFromNativeCell {
    DYVal r1, r2, r3, r4;
    if (!harvestAvatarFromNativeCell) goto label_0x0e830c;
    r1 = [self findFirstAvatarImageInView:harvestAvatarFromNativeCell depth:5];
    if (!r1) goto label_0x0e8300;
    r2 = [self harvestedAvatarImage];
    if (r2 == r1) goto label_0x0e8300;
    r3 = [self setHarvestedAvatarImage:r1];
    r4 = [self scheduleRefreshUI];

label_0x0e8300: ;
    return;

label_0x0e830c: ;
    return;
}

// [0x0e8310..0x0e8414]
- (id)findFirstLargeImageInView:(id)findFirstLargeImageInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!findFirstLargeImageInView) goto label_0x0e83f8;
    if (((depth >> 63) & 1)) goto label_0x0e83f8;
    r1 = [UIImageView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, findFirstLargeImageInView, r1, findFirstLargeImageInView, depth);
    if (!(r2 & 1)) goto label_0x0e8380;
    r3 = [findFirstLargeImageInView image];
    if (!r3) goto label_0x0e837c;
    r4 = [(id)r3 size];
    if (findFirstLargeImageInView < 80) goto label_0x0e837c;
    r5 = [(id)r3 size];
    if (80 >= 40) goto label_0x0e83f8;

label_0x0e8380: ;
    if (!depth) goto label_0x0e83f4;
    r6 = findFirstLargeImageInView.subviews;
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x0e83e0;

label_0x0e83a4: ;
    if ((*v8) == (*v8)) goto label_0x0e83b4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [self findFirstLargeImageInView:(*v8)[0] depth:(depth - 1)];
    if (r9) goto label_0x0e83e8;
    if ((0 + 1) < r7) goto label_0x0e83a8;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x0e83a4;

label_0x0e83e0: ;
    goto label_0x0e83ec;

label_0x0e83e8: ;
    goto label_0x0e83f8;

label_0x0e83f4: ;
    if ((*stack_chk_guard) != v8) goto label_0x0e8410;
    return 0;

label_0x0e8410: ;

label_0x0e837c: ;
label_0x0e83a8: ;
label_0x0e83b4: ;
label_0x0e83ec: ;
label_0x0e83f8: ;
    return (id)DYVal();
}

// [0x0e8414..0x0e8514]
- (void)silenceBannersInView:(id)silenceBannersInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!silenceBannersInView) goto label_0x0e84fc;
    if (((depth >> 63) & 1)) goto label_0x0e84fc;
    r1 = [silenceBannersInView tag];
    if (r1 <= 0xbdfd8) goto label_0x0e845c;
    r2 = [silenceBannersInView tag];
    if (r2 < (0xbdfd8 + 7)) goto label_0x0e84fc;
    r3 = [silenceBannersInView class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, v30, silenceBannersInView, depth);
    r5 = [(id)r4 containsString:@"BannerBGCover"];
    if (!r5) goto label_0x0e84a0;
    r6 = [(id)r4 isEqualToString:@"AWEProfileBannerBGCoverView"];
    if (!r6) goto label_0x0e8498;
    r7 = [self harvestCoverFromBannerView:silenceBannersInView];
    r8 = hook_or_fn_0x0efe10(silenceBannersInView, 1, silenceBannersInView, depth);
    goto label_0x0e84f8;

label_0x0e84a0: ;
    if (!depth) goto label_0x0e84f8;
    r9 = silenceBannersInView.subviews;
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x0e84f4;

label_0x0e84c4: ;
    if ((*v8) == (*v8)) goto label_0x0e84d4;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [self silenceBannersInView:(*v8)[0] depth:(depth - 1)];
    if ((0 + 1) < r10) goto label_0x0e84c8;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x0e84c4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0e8510;
    return;

label_0x0e8510: ;

label_0x0e845c: ;
label_0x0e8498: ;
label_0x0e84c8: ;
label_0x0e84d4: ;
label_0x0e84f4: ;
label_0x0e84f8: ;
label_0x0e84fc: ;
    return;
}

// [0x0e8514..0x0e86b4]
- (void)enforceNativeSilence {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self isEnabled];
    if (!r1) goto label_0x0e86a0;
    r2 = [self detailVC];
    if (!r2) goto label_0x0e869c;
    r3 = [(id)r2 isViewLoaded];
    if (!r3) goto label_0x0e869c;
    r4 = [self headerContainerVC];
    r5 = [(id)r4 isViewLoaded];
    if (!r5) goto label_0x0e85a4;
    r6 = [self headerContainerVC];
    r7 = [(id)r6 view];
    r8 = hook_or_fn_0x0f0f98(r7, 1);

label_0x0e85a4: ;
    r9 = [self nativeSegmentView];
    if (!r9) goto label_0x0e85d8;
    r10 = [self nativeSegmentView];
    r11 = hook_or_fn_0x0efe10(r10, 1);

label_0x0e85d8: ;
    r12 = [(id)r2 view];
    r13 = hook_or_fn_0x0f1500(r12);
    r14 = [(id)r2 view];
    r15 = [(id)r14 subviews];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r16) goto label_0x0e8678;

label_0x0e8624: ;
    if ((*v8) == (*v8)) goto label_0x0e8634;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = [(id)r2 view];
    r19 = hook_or_fn_0x0f16bc((*v8)[0], r18);
    if (!r19) goto label_0x0e8664;
    r20 = hook_or_fn_0x0efe10((*v8)[0], 1);
    if ((0 + 1) < r16) goto label_0x0e8628;
    r21 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r21) goto label_0x0e8624;
    r22 = [(id)r2 view];
    r23 = [self silenceBannersInView:r22 depth:5];
    if ((*stack_chk_guard) != (*v8)) goto label_0x0e86b0;
    return;

label_0x0e86b0: ;

label_0x0e8628: ;
label_0x0e8634: ;
label_0x0e8664: ;
label_0x0e8678: ;
label_0x0e869c: ;
label_0x0e86a0: ;
    return;
}

// [0x0e86b4..0x0e8998]
- (void)syncScrollWithTabListVC:(id)tabListVC scrollView:(id)scrollView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0;
    DYVal v2, v30;
    double d15 = 0.0, d8 = 0.0;
    r1 = [self detailVC];
    if (!r1) goto label_0x0e8968;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x0e8968;
    r3 = [self isEnabled];
    if (!r3) goto label_0x0e8968;
    r4 = [self headerView];
    if (!r4) goto label_0x0e8968;
    r5 = [self tabPillBar];
    if (!r5) goto label_0x0e8968;
    r6 = [self enforceNativeSilence];
    r7 = [(id)r1 view];
    r8 = [(id)r7 bounds];
    if (d8 > 40) goto label_0x0e8968;
    r9 = [(id)r1 view];
    r10 = hook_or_fn_0x0f1500(r9, v30, tabListVC, scrollView);
    r11 = [self baseHeaderHeight];
    r12 = DY_SDK_CALL(NSSelectorFromString, @"headerFrame", v30, tabListVC, scrollView);
    if (!tabListVC) goto label_0x0e87b8;
    goto label_0x0e87d0;

label_0x0e87b8: ;
    r13 = [self tabListVC];
    if (!r13) goto label_0x0e8810;
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, r12);
    if (!(r14 & 1)) goto label_0x0e8810;
    r15 = objc_msgSend(r13, r12, v2);
    goto label_0x0e8830;

label_0x0e8810: ;
    if (!scrollView) goto label_0x0e882c;
    r16 = [scrollView contentOffset];
    r17 = [scrollView contentInset];
    goto label_0x0e8830;

label_0x0e882c: ;

label_0x0e8830: ;
    r18 = [self setLastScrollTopY:v2];
    r19 = [self extensionPopover];
    if (!r19) goto label_0x0e88c0;
    r20 = [self extensionPopover];
    r21 = [(id)r20 superview];
    if (!r21) goto label_0x0e88b8;
    r22 = [self popoverAnchorScrollTopY];
    if (d15 <= 8) goto label_0x0e88c0;
    r23 = [self dismissExtensionPopoverAnimated:1];
    goto label_0x0e88c0;

label_0x0e88c0: ;
    r24 = [UIView performWithoutAnimation:&local_0x0];
    return;

label_0x0e87d0: ;
label_0x0e88b8: ;
label_0x0e8968: ;
    return;
}

// [0x0e8998..0x0e9fe8]
- (void)refreshAllDetailUI {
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
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311;
    DYVal local_0x120, local_0x1a0, local_0x70, local_0xb0, local_0xd8, local_0xe0;
    DYVal stack_chk_guard, v2, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self detailVC];
    if (!r1) goto label_0x0e9f78;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x0e9f78;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 userDetailStyle];
    r5 = [self tabListVC];
    if (!r5) goto label_0x0e8a1c;
    goto label_0x0e8a78;

label_0x0e8a1c: ;
    r6 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"tabListViewController", @"tabListVC"]];
    if (!r6) goto label_0x0e8a4c;
    goto label_0x0e8a74;

label_0x0e8a4c: ;
    r7 = [self findChildVCOfClassName:@"AWERLTabListViewController" underVC:r1 depth:5];
    r8 = [UIViewController class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"AWERLTabListViewController", r1);
    if (!(r9 & 1)) goto label_0x0e8a90;
    r10 = [self setTabListVC:r7];

label_0x0e8a90: ;
    r11 = [self headerContainerVC];
    if (r11) goto label_0x0e8ac4;
    r12 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"profileHeaderVC"]];
    if (!r12) goto label_0x0e9b1c;

label_0x0e8acc: ;
    r13 = [self setHeaderContainerVC:r12];

label_0x0e8adc: ;
    if (!r4) goto label_0x0e8d84;
    r14 = [(id)r1 view];
    r15 = [self scanNativeNavUrgeButtonInRoot:r14];
    r16 = [(id)r12 isViewLoaded];
    if (!r16) goto label_0x0e8b54;
    r17 = [(id)r12 view];
    r18 = [self findSubviewContainingClassName:@"AgeAndLocationCollectionViewCell" inView:r17 depth:7];
    if (!r18) goto label_0x0e8b50;
    r19 = [self harvestTagsFromAgeLocationCell:r18];

label_0x0e8b54: ;
    r20 = [(id)r1 view];
    r21 = [(id)r20 bounds];
    if (d8 <= 40) goto label_0x0e8b90;
    r22 = UIScreen.mainScreen;
    r23 = [(id)r22 bounds];

label_0x0e8b90: ;
    r24 = [(id)r1 view];
    r25 = hook_or_fn_0x0f1500(r24);
    r26 = [self backdropView];
    if (r26) goto label_0x0e8c9c;
    r27 = [(id)r1 view];
    r28 = [(id)r27 bounds];
    r29 = [[TKKSUserDetailBackdropView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r30 = [self setBackdropView:r29];
    r31 = [self backdropView];
    r32 = [(id)r31 setTag:0xbdfd9];
    r33 = [self backdropView];
    r34 = [(id)r33 setAutoresizingMask:18];
    *&local_0xd8 = /* weak */ self;
    r35 = [self backdropView];
    r36 = [(id)r35 setOnBackdropLuminanceChanged:&local_0xb0];

label_0x0e8c9c: ;
    r37 = [self backdropView];
    r38 = [(id)r37 setHidden:0];
    r39 = [self backdropView];
    r40 = [(id)r39 setDetailStyle:r4];
    r41 = [self backdropView];
    r42 = [(id)r41 superview];
    r43 = [(id)r1 view];
    r44 = [(id)r1 view];
    if (((r42 == r43) & 1)) goto label_0x0e904c;
    r45 = [(id)r44 bounds];
    r46 = [self backdropView];
    r47 = [(id)r46 setFrame:CGRectMake(d0, d1, d2, d3)];
    r48 = [(id)r1 view];
    r49 = [self backdropView];
    r50 = [(id)r48 insertSubview:r49 atIndex:0];
    goto label_0x0e90c0;
    r51 = [(id)r44 dismissExtensionPopoverAnimated:0];
    r52 = [(id)r44 backdropView];
    r53 = [(id)r52 setHidden:1];
    r54 = [(id)r44 navBar];
    r55 = [(id)r54 setHidden:1];
    r56 = [(id)r44 topFeatherMist];
    r57 = [(id)r56 setHidden:1];
    r58 = [(id)r44 bottomFeatherMist];
    r59 = [(id)r58 setHidden:1];
    r60 = [(id)r44 headerView];
    r61 = [(id)r60 setHidden:1];
    r62 = [(id)r44 tabPillBar];
    r63 = [(id)r62 setHidden:1];
    r64 = [(id)r12 isViewLoaded];
    if (!r64) goto label_0x0e8e44;
    r65 = [(id)r12 view];
    r66 = hook_or_fn_0x0f0f98(r65, 0, 1, 0);

label_0x0e8e44: ;
    r67 = [(id)r44 nativeSegmentView];
    if (!r67) goto label_0x0e8e78;
    r68 = [(id)r44 nativeSegmentView];
    r69 = hook_or_fn_0x0efe10(r68, 0);

label_0x0e8e78: ;
    r70 = [(id)r1 view];
    r71 = hook_or_fn_0x0f1500(r70);
    r72 = [(id)r1 view];
    r73 = [(id)r72 subviews];
    r74 = [(id)r73 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1a0 count:16];
    if (!r74) goto label_0x0e8f60;

label_0x0e8edc: ;

label_0x0e8ee0: ;
    if ((*v8) == (*v8)) goto label_0x0e8ef0;
    r75 = DY_SDK_CALL(objc_enumerationMutation, r73);

label_0x0e8ef0: ;
    r76 = [v8[0] class];
    r77 = DY_SDK_CALL(NSStringFromClass, r76);
    r78 = [(id)r1 view];
    r79 = hook_or_fn_0x0f16bc(v8[0], r78);
    if (!(r79 & 1)) goto label_0x0e8f30;
    goto label_0x0e8f3c;
    r80 = [(id)r77 containsString:@"BannerBGCover"];
    if (!(r80 & 1)) goto label_0x0e8f44;
    r81 = hook_or_fn_0x0efe10(v8[0], 0, @"BannerBGCover");
    if ((0 + 1) < r74) goto label_0x0e8ee0;
    r82 = [(id)r73 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1a0 count:16];
    if (r82) goto label_0x0e8edc;
    r83 = [(id)r1 view];
    r84 = [(id)r44 findSubviewContainingClassName:@"BannerBGCoverView" inView:r83 depth:5];
    if (!r84) goto label_0x0e8fb0;
    r85 = hook_or_fn_0x0efe10(r84, 0, @"BannerBGCoverView", r83);

label_0x0e8fb0: ;
    r86 = [(id)r1 view];
    r87 = [(id)r44 findSubviewContainingClassName:@"BannerBGCoverMaskView" inView:r86 depth:5];
    if (!r87) goto label_0x0e8ff4;
    r88 = hook_or_fn_0x0efe10(r87, 0, @"BannerBGCoverMaskView", r86);

label_0x0e8ff4: ;
    r89 = [(id)r1 view];
    r90 = [(id)r44 restoreBackgroundsInView:r89 depth:5];
    r91 = [(id)r44 lastAppliedHeaderHeight];
    if (d0 <= 0.0) goto label_0x0e9044;
    r92 = [(id)r44 setLastAppliedHeaderHeight:r89];
    if (!r7) goto label_0x0e9044;
    r93 = [TKKSRuntime safePerformVoid:r7 selectorName:@"updateHeader"];
    r94 = [(id)r1 setNeedsStatusBarAppearanceUpdate];
    goto label_0x0e9f68;

label_0x0e904c: ;
    r95 = [(id)r73 subviews];
    r96 = [(id)r95 firstObject];
    r97 = [(id)r77 backdropView];
    if (((r96 == r97) & 1)) goto label_0x0e90c8;
    r98 = [(id)r1 view];
    r99 = [(id)r77 backdropView];
    r100 = [(id)r98 sendSubviewToBack:r99];

label_0x0e90c8: ;
    r101 = [(id)r77 navBar];
    if (((r101 == 0) & 1)) goto label_0x0e90f4;
    goto label_0x0e915c;

label_0x0e90f4: ;
    r102 = [[TKKSUserDetailNavBar alloc] initWithFrame:CGRectMake(0.0, d1, d2, d3)];
    r103 = [(id)r77 setNavBar:r102];
    r104 = [(id)r77 navBar];
    r105 = [(id)r104 setDelegate:r77];
    r106 = [(id)r77 navBar];
    r107 = [(id)r106 setTag:(r87 + 1)];

label_0x0e915c: ;
    r108 = [(id)r77 navBar];
    r109 = [(id)r108 setHidden:0];
    r110 = [(id)r77 navBar];
    r111 = [(id)r110 setDetailStyle:r44];
    r112 = [(id)r77 navBar];
    r113 = [(id)r112 frame];
    r114 = DY_SDK_CALL(CGRectEqualToRect, r113, r44);
    if ((r114 & 1)) goto label_0x0e91d8;
    r115 = [(id)r77 navBar];
    r116 = [(id)r115 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0e91d8: ;
    r117 = [(id)r77 navBar];
    r118 = [(id)r117 superview];
    r119 = [(id)r1 view];
    if (((r118 == r119) & 1)) goto label_0x0e924c;
    r120 = [(id)r1 view];
    r121 = [(id)r77 navBar];
    r122 = [(id)r120 addSubview:r121];

label_0x0e924c: ;
    r123 = [(id)r77 headerView];
    if (!(r123 == 0)) goto label_0x0e92cc;
    r124 = [[TKKSUserDetailHeaderView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 360)];
    r125 = [(id)r77 setHeaderView:r124];
    r126 = [(id)r77 headerView];
    r127 = [(id)r126 setDelegate:r77];
    r128 = [(id)r77 headerView];
    r129 = [(id)r128 setTag:(r87 + 2)];

label_0x0e92cc: ;
    r130 = [(id)r77 headerView];
    r131 = [(id)r130 setHidden:0];
    r132 = [(id)r77 headerView];
    r133 = [(id)r132 setDetailStyle:r44];
    r134 = [(id)r77 headerView];
    r135 = [(id)r134 setSyncedProfileMode:0];
    r136 = [(id)r77 headerView];
    r137 = [(id)r136 superview];
    r138 = [(id)r1 view];
    if (((r137 == r138) & 1)) goto label_0x0e938c;
    r139 = [(id)r1 view];
    r140 = [(id)r77 headerView];
    r141 = [(id)r139 addSubview:r140];

label_0x0e938c: ;
    r142 = [(id)r77 tabPillBar];
    if (!(r142 == 0)) goto label_0x0e942c;
    r143 = [[TKKSProfileTabPillBar alloc] initWithFrame:CGRectMake(0.0, 360, d2, 40)];
    r144 = [(id)r77 setTabPillBar:r143];
    r145 = [(id)r77 tabPillBar];
    r146 = [(id)r145 setDelegate:r77];
    r147 = [(id)r77 tabPillBar];
    r148 = [(id)r147 setUsesVisitorPalette:1];
    r149 = [(id)r77 tabPillBar];
    r150 = [(id)r149 setTag:(r87 + 3)];

label_0x0e942c: ;
    r151 = [(id)r77 tabPillBar];
    r152 = [(id)r151 setHidden:0];
    r153 = [(id)r77 tabPillBar];
    r154 = [(id)r153 superview];
    r155 = [(id)r1 view];
    if (((r154 == r155) & 1)) goto label_0x0e94b8;
    r156 = [(id)r1 view];
    r157 = [(id)r77 tabPillBar];
    r158 = [(id)r156 addSubview:r157];

label_0x0e94b8: ;
    r159 = [r82[0xd70] shared];
    r160 = [(id)r159 userDetailTopMistEnabled];
    if (!r160) goto label_0x0e9518;
    r161 = [(id)r77 topFeatherMist];
    if (!(r161 == 0)) goto label_0x0e9518;
    r162 = [[TKKSFeatherMistView alloc] initWithBottom:0];
    r163 = [(id)r77 setTopFeatherMist:r162];

label_0x0e9518: ;
    r164 = [(id)r77 topFeatherMist];
    if (!r164) goto label_0x0e96ac;
    r165 = [(id)r77 topFeatherMist];
    r166 = [(id)r165 setHidden:v2];
    if (!r160) goto label_0x0e96ac;
    r167 = [(id)r159 userDetailTopMistRange];
    r168 = [(id)r77 topFeatherMist];
    r169 = [(id)r168 frame];
    r170 = DY_SDK_CALL(CGRectEqualToRect, r169);
    if ((r170 & 1)) goto label_0x0e9598;
    r171 = [(id)r77 topFeatherMist];
    r172 = [(id)r171 setFrame:CGRectMake(0.0, 0.0, d2, d3)];

label_0x0e9598: ;
    r173 = [(id)r77 topFeatherMist];
    r174 = [(id)r173 setHasWallpaper:1];
    r175 = [(id)r1 traitCollection];
    r176 = [(id)r175 userInterfaceStyle];
    r177 = [(id)r77 topFeatherMist];
    r178 = [(id)r177 setLightBackdrop:(r176 != 2)];
    r179 = [(id)r159 userDetailTopMistIntensity];
    r180 = [(id)r77 topFeatherMist];
    r181 = [(id)r180 setIntensity:(r176 != 2)];
    r182 = [(id)r77 topFeatherMist];
    r183 = [(id)r182 refreshAppearance];
    r184 = [(id)r77 topFeatherMist];
    r185 = [(id)r184 superview];
    r186 = [(id)r1 view];
    if (((r185 == r186) & 1)) goto label_0x0e96ac;
    r187 = [(id)r1 view];
    r188 = [(id)r77 topFeatherMist];
    r189 = [(id)r187 addSubview:r188];

label_0x0e96ac: ;
    r190 = [(id)r77 bottomFeatherMist];
    if (!r190) goto label_0x0e96dc;
    r191 = [(id)r77 bottomFeatherMist];
    r192 = [(id)r191 setHidden:1];

label_0x0e96dc: ;
    r193 = [(id)r77 headerView];
    r194 = [(id)r77 tabPillBar];
    r195 = [NSMutableArray arrayWithObjects:r193];
    r196 = [(id)r77 topFeatherMist];
    if (!r196) goto label_0x0e97c8;
    r197 = [(id)r77 topFeatherMist];
    r198 = [(id)r197 isHidden];
    if (!(r198 & 1)) goto label_0x0e975c;
    goto label_0x0e97c4;

label_0x0e975c: ;
    r199 = [(id)r77 topFeatherMist];
    r200 = [(id)r199 superview];
    r201 = [(id)r1 view];
    if (!(r200 == r201)) goto label_0x0e97c8;
    r202 = [(id)r77 topFeatherMist];
    r203 = [(id)r195 addObject:r202];

label_0x0e97c8: ;
    r204 = [(id)r77 navBar];
    r205 = [(id)r195 addObject:r204];
    r206 = [(id)r77 extensionPopover];
    if (!r206) goto label_0x0e9864;
    r207 = [(id)r77 extensionPopover];
    r208 = [(id)r207 superview];
    r209 = [(id)r1 view];
    if (!(r208 == r209)) goto label_0x0e9864;
    r210 = [(id)r77 extensionPopover];
    r211 = [(id)r195 addObject:r210];

label_0x0e9864: ;
    r212 = [(id)r1 view];
    r213 = [(id)r212 viewWithTag:0xf1206];
    if (!r213) goto label_0x0e9918;
    r214 = [(id)r213 superview];
    r215 = [(id)r1 view];
    if (!(r214 == r215)) goto label_0x0e9918;
    r216 = [(id)r213 layer];
    r217 = [(id)r216 setMask:0];
    r218 = [(id)r213 layer];
    r219 = [(id)r218 setZPosition:0];
    r220 = [(id)r195 addObject:r213];

label_0x0e9918: ;
    r221 = [(id)r1 view];
    r222 = [(id)r221 subviews];
    r223 = [(id)r222 count];
    r224 = [(id)r195 count];
    if (r223 < r224) goto label_0x0e99b0;
    r225 = [(id)r222 count];
    r226 = [(id)r195 count];
    r227 = [(id)r195 count];
    if (0 >= r227) goto label_0x0e9a24;
    r228 = [(id)r222 objectAtIndexedSubscript:(r225 - r226)];
    r229 = [(id)r195 objectAtIndexedSubscript:0];
    if (((r228 == r229) & 1)) goto label_0x0e9964;
    r230 = [(id)r195 countByEnumeratingWithState:&local_0x70 objects:&local_0x120 count:16];
    if (!r230) goto label_0x0e9a20;

label_0x0e99d0: ;
    if ((*v8) == (*v8)) goto label_0x0e99e0;
    r231 = DY_SDK_CALL(objc_enumerationMutation, r195);

label_0x0e99e0: ;
    r232 = [(id)r1 view];
    r233 = [(id)r232 bringSubviewToFront:v8[0]];
    if ((0 + 1) < r230) goto label_0x0e99d4;
    r234 = [(id)r195 countByEnumeratingWithState:&local_0x70 objects:&local_0x120 count:16];
    if (r234) goto label_0x0e99d0;

label_0x0e9a24: ;
    r235 = [(id)r77 buildSnapshot];
    r236 = [(id)r77 setLastSnapshot:r235];
    r237 = [(id)r235 canShowUrgeButton];
    r238 = [(id)r77 navBar];
    r239 = [(id)r238 setShowsUrgePill:r237];
    r240 = [(id)r235 coverURL];
    r241 = [(id)r240 length];
    if (((r241 == 0) & 1)) goto label_0x0e9acc;
    r242 = [(id)r77 backdropView];
    r243 = [(id)r235 coverURL];
    r244 = [(id)r235 avatarURL];
    r245 = [(id)r242 applyCoverURL:r243 fallbackAvatarURL:r244];
    goto label_0x0e9b68;

label_0x0e9acc: ;
    r246 = [(id)r77 harvestedCoverImage];
    r247 = [(id)r77 backdropView];
    if (((r246 == 0) & 1)) goto label_0x0e9b4c;
    r248 = [(id)r77 harvestedCoverImage];
    r249 = [(id)r247 applyDirectCoverImage:r248];
    goto label_0x0e9b68;

label_0x0e9b1c: ;
    r250 = [r195[0xf60] safeObjectFrom:(*v8) selectors:@[@"headerViewController"]];
    if (!r250) goto label_0x0e9f90;
    goto label_0x0e9fb8;

label_0x0e9b4c: ;
    r251 = [(id)r235 avatarURL];
    r252 = [(id)r247 applyCoverURL:0 fallbackAvatarURL:r251];
    r253 = [(id)r77 headerView];
    r254 = [(id)r253 applySnapshot:r235];
    r255 = [(id)r77 tabPillBar];
    r256 = [(id)r235 tabTitles];
    r257 = [(id)r235 selectedTabIndex];
    r258 = [(id)r255 updateWithTitles:r256 selectedIndex:r257];
    r259 = [(id)r77 applyAdaptiveContrast];
    r260 = [(id)r77 enforceNativeSilence];
    r261 = [(id)r1 view];
    r262 = [(id)r261 backgroundColor];
    r263 = [UIColor clearColor];
    if (((r262 == r263) & 1)) goto label_0x0e9cdc;
    r264 = [(id)r1 view];
    r265 = DY_SDK_CALL(objc_getAssociatedObject, r264, g_data_0x88a468, r256, r257);
    if (!(r265 == 0)) goto label_0x0e9cb0;
    r266 = [(id)r1 view];
    r267 = [(id)r1 view];
    r268 = [(id)r267 backgroundColor];
    r269 = DY_SDK_CALL(objc_setAssociatedObject, r266, g_data_0x88a468, r268, 1);
    r270 = [UIColor clearColor];
    r271 = [(id)r1 view];
    r272 = [(id)r271 setBackgroundColor:r270];

label_0x0e9cdc: ;
    r273 = [UIViewController class];
    r274 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r273);
    if (!(r274 & 1)) goto label_0x0e9e58;
    r275 = [(id)r7 isViewLoaded];
    if (!r275) goto label_0x0e9d20;
    r276 = [(id)r7 view];
    r277 = [(id)r77 clearBackgroundsInView:r276 depth:5];
    r278 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"topBackgroundView"]];
    r279 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"topContainerView"]];
    r280 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"segmentPlaceholderView"]];
    r281 = [UIColor clearColor];
    r282 = [(id)r278 setBackgroundColor:r281];
    r283 = [UIColor clearColor];
    r284 = [(id)r279 setBackgroundColor:r283];
    r285 = [UIColor clearColor];
    r286 = [(id)r280 setBackgroundColor:r285];
    r287 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"pageViewController"]];
    r288 = [(id)r287 isViewLoaded];
    if (!r288) goto label_0x0e9e14;
    r289 = [(id)r287 view];
    r290 = [(id)r77 clearBackgroundsInView:r289 depth:5];
    r291 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"selectedItemViewController"]];
    if (!r291) goto label_0x0e9e40;
    r292 = [(id)r77 styleChildListViewController:r291];

label_0x0e9e58: ;
    r293 = [(id)r77 reportedHeaderHeight];
    r294 = [(id)r77 lastAppliedHeaderHeight];
    if (d0 <= 2) goto label_0x0e9e90;
    r295 = [(id)r77 setLastAppliedHeaderHeight:v2];
    if (!r7) goto label_0x0e9e90;
    r296 = [TKKSRuntime safePerformVoid:r7 selectorName:@"updateHeader"];

label_0x0e9e90: ;
    r297 = [(id)r77 syncScrollWithTabListVC:r7 scrollView:0];
    r298 = [(id)r77 didLogReady];
    if ((r298 & 1)) goto label_0x0e9f5c;
    r299 = [(id)r235 nickname];
    r300 = [(id)r299 length];
    if (((r300 == 0) & 1)) goto label_0x0e9f5c;
    r301 = [(id)r77 setDidLogReady:1];
    r302 = [(id)r235 nickname];
    r303 = [(id)r235 tags];
    r304 = [(id)r303 count];
    r305 = [(id)r235 followStatus];
    r306 = [(id)r235 followerStatus];
    r307 = [(id)r235 tabTitles];
    r308 = [(id)r307 count];
    r309 = [TKKSRuntime log:@"[UserDetailReady] style=%ld nick=%@ tags=%lu follow=%ld/%ld tabs=%lu h=%.0f"];
    if ((*stack_chk_guard) != r44) goto label_0x0e9fcc;
    return;

label_0x0e9f90: ;
    r310 = [(id)r303 findChildVCOfClassName:@"AWEProfileHeaderContainerViewController" underVC:r1 depth:5];
    if (r310) goto label_0x0e8acc;
    goto label_0x0e8adc;

label_0x0e9fcc: ;
    goto label_0x0e9fe4;
    r311 = __Unwind_Resume(&local_0xd8);

label_0x0e8a74: ;
label_0x0e8a78: ;
label_0x0e8ac4: ;
label_0x0e8b50: ;
label_0x0e8d84: ;
label_0x0e8f30: ;
label_0x0e8f3c: ;
label_0x0e8f44: ;
label_0x0e8f60: ;
label_0x0e9044: ;
label_0x0e90c0: ;
label_0x0e97c4: ;
label_0x0e9964: ;
label_0x0e99b0: ;
label_0x0e99d4: ;
label_0x0e9a20: ;
label_0x0e9b68: ;
label_0x0e9cb0: ;
label_0x0e9d20: ;
label_0x0e9e14: ;
label_0x0e9e40: ;
label_0x0e9f5c: ;
label_0x0e9f68: ;
label_0x0e9f78: ;
label_0x0e9fb8: ;
label_0x0e9fe4: ;
    return;
}

// [0x0e9fe8..0x0ea17c]
- (void)applyAdaptiveContrast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = [self backdropView];
    r2 = [(id)r1 isLightBackdrop];
    r3 = [self backdropView];
    r4 = [(id)r3 isTopLightBackdrop];
    r5 = [self tabPillBar];
    r6 = [(id)r5 overrideUserInterfaceStyle];
    if (r6 == ((r2 != 0) ? 1 : (1 + 1))) goto label_0x0ea074;
    r7 = [self tabPillBar];
    r8 = [(id)r7 setOverrideUserInterfaceStyle:((r2 != 0) ? 1 : (1 + 1))];

label_0x0ea074: ;
    r9 = [self navBar];
    r10 = [(id)r9 setLightBackdrop:r4];
    r11 = [self headerView];
    r12 = [(id)r11 setLightBackdrop:r2];
    r13 = [self tabPillBar];
    r14 = [(id)r13 setLightBackdrop:r2];
    r15 = [self tabPillBar];
    r16 = [(id)r15 refreshAppearance];
    r17 = [self tabListVC];
    r18 = [UIViewController class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, r2);
    if (!(r19 & 1)) goto label_0x0ea158;
    r20 = [self tabListVC];
    r21 = [TKKSRuntime safeObjectFrom:r20 selectors:@[@"selectedItemViewController"]];
    if (!r21) goto label_0x0ea154;
    r22 = [(id)r21 isViewLoaded];
    if (!r22) goto label_0x0ea154;
    r23 = [self styleChildListViewController:r21];

label_0x0ea158: ;
    r24 = [self detailVC];
    r25 = [(id)r24 setNeedsStatusBarAppearanceUpdate];
    return;

label_0x0ea154: ;
    return;
}

// [0x0ea17c..0x0ea33c]
- (void)styleChildListViewController:(id)styleChildListViewController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!styleChildListViewController) goto label_0x0ea324;
    r1 = [styleChildListViewController isViewLoaded];
    if (!r1) goto label_0x0ea324;
    r2 = [self isEnabled];
    if (!r2) goto label_0x0ea324;
    r3 = styleChildListViewController.view;
    r4 = [self clearBackgroundsInView:r3 depth:5];
    r5 = [TKKSRuntime safeObjectFrom:styleChildListViewController selectors:@[@"collectionView", @"postCollectionView"]];
    r6 = [UICollectionView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, styleChildListViewController, @[@"collectionView", @"postCollectionView"]);
    if (!(r7 & 1)) goto label_0x0ea2e4;
    r8 = [UIColor clearColor];
    r9 = [(id)r5 setBackgroundColor:r8];
    r10 = [(id)r5 superview];
    if (!r10) goto label_0x0ea254;
    r11 = [UIColor clearColor];
    r12 = [(id)r5 superview];
    r13 = [(id)r12 setBackgroundColor:r11];
    r14 = [(id)r5 visibleCells];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r15) goto label_0x0ea2e0;

label_0x0ea280: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0ea290;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);
    r17 = [(*v8)[0] bounds];
    if (d2 <= d8) goto label_0x0ea2ac;
    r18 = [(*v8)[0] bounds];
    if (d3 >= d9) goto label_0x0ea2b4;

label_0x0ea2ac: ;
    goto label_0x0ea2c4;
    r19 = [(*v8)[0] bounds];
    r20 = [self polishPostWorkCell:(*v8)[0] isHorizontal:(d3 ls 76)];
    if ((0 + 1) < r15) goto label_0x0ea284;
    r21 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r21) goto label_0x0ea280;

label_0x0ea2e4: ;
    r22 = styleChildListViewController.view;
    r23 = [self backdropView];
    r24 = [(id)r23 isLightBackdrop];
    r25 = hook_or_fn_0x0f112c(r22, r24, 8);
    if ((*stack_chk_guard) != v8) goto label_0x0ea338;
    return;

label_0x0ea338: ;

label_0x0ea254: ;
label_0x0ea284: ;
label_0x0ea290: ;
label_0x0ea2b4: ;
label_0x0ea2c4: ;
label_0x0ea2e0: ;
label_0x0ea324: ;
    return;
}

// [0x0ea33c..0x0ea484]
- (void)clearCollectionInnerChromeInView:(id)clearCollectionInnerChromeInView depth:(NSInteger)depth skipView:(id)skipView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d3 = 0.0, d8 = 0.0;
    if (!clearCollectionInnerChromeInView) goto label_0x0ea460;
    if (((depth >> 63) & 1)) goto label_0x0ea460;
    if (clearCollectionInnerChromeInView == skipView) goto label_0x0ea460;
    r1 = [UIColor clearColor];
    r2 = [clearCollectionInnerChromeInView setBackgroundColor:r1];
    r3 = clearCollectionInnerChromeInView.layer;
    r4 = [(id)r3 borderWidth];
    if (d8 <= 0.0) goto label_0x0ea3c0;
    r5 = clearCollectionInnerChromeInView.layer;
    r6 = [(id)r5 setBorderWidth:0.0];
    r7 = [UILabel class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCollectionInnerChromeInView, r7, r1, depth);
    if ((r8 & 1)) goto label_0x0ea404;
    r9 = [UIImageView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, clearCollectionInnerChromeInView, r9, r1, depth);
    if ((r10 & 1)) goto label_0x0ea404;
    r11 = clearCollectionInnerChromeInView.bounds;
    if (skipView <= 0.0) goto label_0x0ea404;
    r12 = clearCollectionInnerChromeInView.bounds;
    if (skipView hi 2) goto label_0x0ea404;
    r13 = clearCollectionInnerChromeInView.bounds;
    if (d3 >= 10) goto label_0x0ea478;

label_0x0ea404: ;
    if (!depth) goto label_0x0ea460;
    r14 = clearCollectionInnerChromeInView.subviews;
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r15) goto label_0x0ea45c;

label_0x0ea428: ;
    if ((*v8) == (*v8)) goto label_0x0ea438;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);
    r17 = [self clearCollectionInnerChromeInView:(*v8)[0] depth:(depth - 1) skipView:skipView];
    if ((0 + 1) < r15) goto label_0x0ea42c;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r18) goto label_0x0ea428;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0ea480;
    return;
    r19 = [clearCollectionInnerChromeInView setHidden:1];
    goto label_0x0ea460;

label_0x0ea480: ;

label_0x0ea3c0: ;
label_0x0ea42c: ;
label_0x0ea438: ;
label_0x0ea45c: ;
label_0x0ea460: ;
label_0x0ea478: ;
    return;
}

// [0x0ea484..0x0ea648]
- (void)applyCollectionPillInkToView:(id)applyCollectionPillInkToView depth:(NSInteger)depth skipView:(id)skipView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v2, v3, v5, v8;
    double d2 = 0.0, d3 = 0.0;
    if (!applyCollectionPillInkToView) goto label_0x0ea62c;
    if (((depth >> 63) & 1)) goto label_0x0ea62c;
    if (applyCollectionPillInkToView == skipView) goto label_0x0ea62c;
    r1 = [self backdropView];
    r2 = [(id)r1 isLightBackdrop];
    if (!(r2 & 1)) goto label_0x0ea50c;
    r3 = [UIColor colorWithRed:applyCollectionPillInkToView green:depth blue:skipView alpha:v5];
    goto label_0x0ea524;

label_0x0ea50c: ;
    r4 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x0ea524: ;
    r5 = [UILabel class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, applyCollectionPillInkToView, r5);
    if (!(r6 & 1)) goto label_0x0ea53c;
    r7 = [applyCollectionPillInkToView setTextColor:v0];
    goto label_0x0ea628;
    r8 = [UIImageView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, applyCollectionPillInkToView, r8, v0);
    if (!(r9 & 1)) goto label_0x0ea5c0;
    r10 = applyCollectionPillInkToView.bounds;
    if (d2 hi 0.0) goto label_0x0ea5b8;
    if (d3 hi 0.0) goto label_0x0ea5b8;
    r11 = [applyCollectionPillInkToView image];
    if (!r11) goto label_0x0ea5b8;
    r12 = [applyCollectionPillInkToView image];
    r13 = [(id)r12 imageWithRenderingMode:2];
    r14 = [applyCollectionPillInkToView setImage:r13];
    r15 = [applyCollectionPillInkToView setTintColor:v0];

label_0x0ea5b8: ;
    goto label_0x0ea624;

label_0x0ea5c0: ;
    if (!r13) goto label_0x0ea628;
    r16 = applyCollectionPillInkToView.subviews;
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r17) goto label_0x0ea620;

label_0x0ea5e8: ;
    if ((*v8) == (*v8)) goto label_0x0ea5f8;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r19 = [(id)r12 applyCollectionPillInkToView:(*v8)[0] depth:(r13 - 1) skipView:skipView];
    if ((0 + 1) < r17) goto label_0x0ea5ec;
    r20 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r20) goto label_0x0ea5e8;

label_0x0ea620: ;

label_0x0ea624: ;
    if ((*stack_chk_guard) != v8) goto label_0x0ea644;
    return;

label_0x0ea644: ;

label_0x0ea53c: ;
label_0x0ea5ec: ;
label_0x0ea5f8: ;
label_0x0ea628: ;
label_0x0ea62c: ;
    return;
}

// [0x0ea648..0x0ea888]
- (void)polishIndividualMixChipCell:(id)polishIndividualMixChipCell {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v2, v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!polishIndividualMixChipCell) goto label_0x0ea87c;
    r1 = [self isEnabled];
    if (!r1) goto label_0x0ea87c;
    r2 = [self backdropView];
    r3 = [(id)r2 isLightBackdrop];
    r4 = [UIColor clearColor];
    r5 = [polishIndividualMixChipCell setBackgroundColor:r4];
    r6 = [UICollectionViewCell class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, polishIndividualMixChipCell, r6, r4);
    if (!(r7 & 1)) goto label_0x0ea6c4;
    r8 = polishIndividualMixChipCell.contentView;
    goto label_0x0ea6cc;

label_0x0ea6cc: ;
    r9 = [UIColor clearColor];
    r10 = [polishIndividualMixChipCell setBackgroundColor:r9];
    r11 = polishIndividualMixChipCell.bounds;
    if (d2 > 24) goto label_0x0ea878;
    r12 = DY_SDK_CALL(CGRectInset, r11, r9);
    if (d3 <= 26) goto label_0x0ea74c;
    r13 = DY_SDK_CALL(CGRectInset, r12, r9);
    r14 = DY_SDK_CALL(objc_getAssociatedObject, polishIndividualMixChipCell, g_data_0x88a470, r9);
    if (!r14) goto label_0x0ea798;
    r15 = [(id)r14 superview];
    if (r15 == polishIndividualMixChipCell) goto label_0x0ea7e0;

label_0x0ea798: ;
    r16 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r17 = [(id)r16 setUserInteractionEnabled:0];
    r18 = [(id)r16 setInteractiveGlass:1];
    r19 = [(id)r16 setFrame:CGRectMake(d0, 0.16, d2, d3)];
    r20 = [polishIndividualMixChipCell insertSubview:r16 atIndex:0];
    r21 = DY_SDK_CALL(objc_setAssociatedObject, polishIndividualMixChipCell, g_data_0x88a470, r16, 1);
    goto label_0x0ea7f0;

label_0x0ea7e0: ;
    r22 = [(id)r16 setFrame:CGRectMake(d0, d1, d2, d3)];
    r23 = [(id)r16 setCornerRadius:d0];

label_0x0ea7f0: ;
    r24 = [(id)r16 setOverrideUserInterfaceStyle:((r3 != 0) ? 1 : (1 + 1))];
    if (!r3) goto label_0x0ea83c;
    r25 = [UIColor colorWithWhite:((r3 != 0) ? 1 : (1 + 1)) alpha:v3];
    r26 = [(id)r16 setGlassTintColor:r25];
    goto label_0x0ea848;
    r27 = [(id)r16 setGlassTintColor:0];

label_0x0ea848: ;
    r28 = [(id)r16 setTintAlpha:v2];
    r29 = [(id)r16 refreshGlassAppearance];
    r30 = [self clearCollectionInnerChromeInView:polishIndividualMixChipCell depth:5 skipView:r16];
    r31 = [self applyCollectionPillInkToView:polishIndividualMixChipCell depth:6 skipView:r16];

label_0x0ea87c: ;
    return;

label_0x0ea6c4: ;
label_0x0ea74c: ;
label_0x0ea83c: ;
label_0x0ea878: ;
    return;
}

// [0x0ea888..0x0eaac4]
- (void)polishNestedMixChipsInView:(id)polishNestedMixChipsInView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x58, local_0x80, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    if (!polishNestedMixChipsInView) goto label_0x0eaa7c;
    if (((depth >> 63) & 1)) goto label_0x0eaa7c;
    r1 = [UICollectionView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, polishNestedMixChipsInView, r1, polishNestedMixChipsInView, depth);
    if (!(r2 & 1)) goto label_0x0eaa08;
    r3 = [UIColor clearColor];
    r4 = [polishNestedMixChipsInView setBackgroundColor:r3];
    if (g_data_0x88d170 != -1) goto label_0x0eaa94;
    r5 = [polishNestedMixChipsInView visibleCells];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf0) count:16];
    if (!r6) goto label_0x0ea9fc;

label_0x0ea928: ;
    if ((*@selector(layoutSubviews)) == (*g_data_0x88d170)) goto label_0x0ea944;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x0ea944: ;
    r8 = [v8[0] class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8);
    r10 = [(id)r9 length];
    if (!r10) goto label_0x0ea9d8;
    r11 = [(id)g_data_0x88d168 containsObject:r9];
    if ((r11 & 1)) goto label_0x0ea9d8;
    r12 = [(id)g_data_0x88d168 addObject:r9];
    r13 = [v8[0] class];
    r14 = [TKKSRuntime hookInstanceMethod:r13 selector:@selector(layoutSubviews) withBlock:&local_0x58];
    *(&local_0x80 + 0x18) = r14;
    r15 = __Block_object_dispose(&local_0x80, 8, r13, @selector(layoutSubviews));
    r16 = [self polishIndividualMixChipCell:v8[0]];
    if ((0 + 1) < r6) goto label_0x0ea938;
    r17 = [(id)r5 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf0) count:16];
    if (r17) goto label_0x0ea928;
    goto label_0x0eaa74;

label_0x0eaa08: ;
    if (!r17) goto label_0x0eaa7c;
    r18 = [(*g_data_0x88d170) subviews];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x10 objects:&local_0xe0 count:16];
    if (!r19) goto label_0x0eaa74;

label_0x0eaa3c: ;
    if ((*v8) == (*v8)) goto label_0x0eaa4c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [self polishNestedMixChipsInView:(*v8)[0] depth:(r17 - 1)];
    if ((0 + 1) < r19) goto label_0x0eaa40;
    r22 = [(id)r18 countByEnumeratingWithState:&local_0x10 objects:&local_0xe0 count:16];
    if (r22) goto label_0x0eaa3c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0eaaac;
    return;

label_0x0eaa94: ;
    r23 = DY_SDK_CALL(dispatch_once, 0x88d170, __global_block_0x0f10f0);
    goto label_0x0ea8ec;

label_0x0eaaac: ;
    r24 = __Block_object_dispose(&local_0x80, 8);
    goto label_0x0eaac0;
    r25 = __Unwind_Resume(r24, 8);

label_0x0ea8ec: ;
label_0x0ea938: ;
label_0x0ea9d8: ;
label_0x0ea9fc: ;
label_0x0eaa40: ;
label_0x0eaa4c: ;
label_0x0eaa74: ;
label_0x0eaa7c: ;
label_0x0eaac0: ;
    return;
}

// [0x0eaac4..0x0eae60]
- (void)polishPostWorkCell:(id)polishPostWorkCell isHorizontal:(BOOL)isHorizontal {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    double d2 = 0.0, d3 = 0.0;
    if (!polishPostWorkCell) goto label_0x0ead34;
    r1 = [self isEnabled];
    if (!r1) goto label_0x0ead34;
    r2 = polishPostWorkCell.superview;
    r3 = [UICollectionView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, polishPostWorkCell, isHorizontal);
    if (!(r4 & 1)) goto label_0x0eac50;
    r5 = polishPostWorkCell.superview;
    r6 = [(id)r5 backgroundColor];
    r7 = [UIColor clearColor];
    if (r6 == r7) goto label_0x0eab88;
    r8 = [UIColor clearColor];
    r9 = polishPostWorkCell.superview;
    r10 = [(id)r9 setBackgroundColor:r8];

label_0x0eab88: ;
    r11 = polishPostWorkCell.superview;
    r12 = [(id)r11 superview];
    if (!r12) goto label_0x0eac4c;
    r13 = polishPostWorkCell.superview;
    r14 = [(id)r13 superview];
    r15 = [(id)r14 backgroundColor];
    r16 = [UIColor clearColor];
    if (r15 == r16) goto label_0x0eac50;
    r17 = [UIColor clearColor];
    r18 = polishPostWorkCell.superview;
    r19 = [(id)r18 superview];
    r20 = [(id)r19 setBackgroundColor:r17];
    r21 = polishPostWorkCell.bounds;
    if ((isHorizontal & 1)) goto label_0x0eac7c;
    if (d2 < 240) goto label_0x0ead40;
    if (d3 hi 74) goto label_0x0ead40;

label_0x0eac7c: ;
    r22 = [UIColor clearColor];
    r23 = [polishPostWorkCell setBackgroundColor:r22];
    r24 = [UIColor clearColor];
    r25 = polishPostWorkCell.contentView;
    r26 = [(id)r25 setBackgroundColor:r24];
    r27 = DY_SDK_CALL(objc_getAssociatedObject, polishPostWorkCell, g_data_0x88a470, r24);
    if (!r27) goto label_0x0eacec;
    r28 = [(id)r27 removeFromSuperview];
    r29 = DY_SDK_CALL(objc_setAssociatedObject, polishPostWorkCell, g_data_0x88a470, 0, 1);

label_0x0eacec: ;
    r30 = polishPostWorkCell.contentView;
    r31 = [self clearCollectionInnerChromeInView:r30 depth:4 skipView:0];
    r32 = polishPostWorkCell.contentView;
    r33 = [self polishNestedMixChipsInView:r32 depth:4];

label_0x0ead34: ;
    return;

label_0x0ead40: ;
    if (d2 <= 80) goto label_0x0ead34;
    if (d2 <= 180) goto label_0x0ead34;
    r34 = [TKKSConfig shared];
    r35 = [(id)r34 profileGridGlassEnabled];
    if ((r35 & 1)) goto label_0x0ead30;
    r36 = [TKKSConfig shared];
    r37 = [(id)r36 profileGridGlowEnabled];
    if ((r37 & 1)) goto label_0x0ead34;
    r38 = [TKKSConfig shared];
    r39 = [(id)r38 userDetailStyle];
    r40 = polishPostWorkCell.contentView;
    r41 = [(id)r40 layer];
    r42 = [(id)r41 setCornerRadius:10];
    r43 = polishPostWorkCell.contentView;
    r44 = [(id)r43 layer];
    r45 = [(id)r44 setCornerCurve:(*kCACornerCurveContinuous)];
    r46 = polishPostWorkCell.contentView;
    r47 = [(id)r46 setClipsToBounds:1];
    r48 = [UIColor clearColor];
    r49 = [polishPostWorkCell setBackgroundColor:r48];
    goto label_0x0ead30;

label_0x0eac4c: ;
label_0x0eac50: ;
label_0x0ead30: ;
    return;
}

// [0x0eae60..0x0eaf70]
- (void)showToast:(id)showToast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = showToast.length;
    if (!r1) goto label_0x0eaf64;
    r2 = [self detailVC];
    r3 = [(id)r2 view];
    r4 = [(id)r3 viewWithTag:0xbdfdd];
    r5 = [(id)r4 removeFromSuperview];
    r6 = [(id)r3 window];
    r7 = [(id)r6 windowScene];
    if (!r7) goto label_0x0eaef8;
    goto label_0x0eaf1c;

label_0x0eaef8: ;
    r8 = [(id)r7 detailVC];
    r9 = hook_or_fn_0x031004(r8);
    r10 = [DKPromptContent new];
    r11 = [(id)r10 setTone:2];
    r12 = [(id)r10 setTitle:showToast];
    r13 = hook_or_fn_0x02e570(r10, r9, @"dyins.userdetail.toast");

label_0x0eaf64: ;
    return;

label_0x0eaf1c: ;
    return;
}

// [0x0eaf70..0x0eb09c]
- (void)userDetailNavBarDidTapBack {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [self detailVC];
    if (!r1) goto label_0x0eb090;
    r2 = [(id)r1 navigationController];
    if (!r2) goto label_0x0eb00c;
    r3 = [(id)r1 navigationController];
    r4 = [(id)r3 viewControllers];
    r5 = [(id)r4 count];
    if (r5 < 2) goto label_0x0eb00c;
    r6 = [(id)r1 navigationController];
    r7 = [(id)r6 popViewControllerAnimated:1];
    goto label_0x0eb080;

label_0x0eb00c: ;
    r8 = [(id)r6 backItemController];
    if (!r8) goto label_0x0eb088;
    r9 = [(id)r6 backItemController];
    r10 = DY_SDK_CALL(NSSelectorFromString, @"backBtnClicked:");
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, r10);
    if (!(r11 & 1)) goto label_0x0eb088;
    r12 = [(id)r6 backItemController];
    r13 = [TKKSRuntime safePerform:r12 selectorName:@"backBtnClicked:" withObject:0];
    goto label_0x0eb090;

label_0x0eb088: ;
    r14 = [(id)r1 dismissViewControllerAnimated:1 completion:0];

label_0x0eb090: ;
    return;

label_0x0eb080: ;
    return;
}

// [0x0eb09c..0x0eb0a0]
- (void)userDetailNavBarDidTapUrge {
    [self userDetailHeaderDidTapUrge];
    return;
}

// [0x0eb0a0..0x0eb10c]
- (void)userDetailNavBarDidTapStar {
    DYVal r1, r2, r3, r4;
    r1 = [self detailVC];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"getUserModel", @"user"]];
    r3 = hook_or_fn_0x23e2a8(r2, r1, @[@"getUserModel", @"user"]);
    if (!r3) goto label_0x0eb0fc;
    r4 = hook_or_fn_0x254d84(r3, r1, @[@"getUserModel", @"user"]);
    return;

label_0x0eb0fc: ;
    return;
}

// [0x0eb10c..0x0eb280]
- (void)userDetailNavBarDidTapSearch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = [self searchItemController];
    if (!r1) goto label_0x0eb1a4;
    r2 = [self searchItemController];
    r3 = [TKKSRuntime safePerformVoid:r2 selectorName:@"searchButtonClicked"];
    if ((r3 & 1)) goto label_0x0eb26c;
    r4 = [self searchItemController];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"searchBtn", @"searchItemView"]];
    r6 = hook_or_fn_0x0eda00(r5, v30, r4, @[@"searchBtn", @"searchItemView"]);
    if ((r6 & 1)) goto label_0x0eb26c;
    r7 = [self detailVC];
    r8 = [(id)r7 view];
    r9 = [(id)r8 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r10) goto label_0x0eb268;

label_0x0eb1f8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0eb208;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(*v8)[0] class];
    r13 = DY_SDK_CALL(NSStringFromClass, r12);
    r14 = [(id)r13 containsString:@"ProfileNavigation"];
    if (!r14) goto label_0x0eb254;
    r15 = [self findSubviewContainingClassName:@"Search" inView:(*v8)[0] depth:6];
    r16 = hook_or_fn_0x0eda00(r15, @"Search", (*v8)[0]);
    if ((r16 & 1)) goto label_0x0eb268;
    if ((0 + 1) < r10) goto label_0x0eb1fc;
    r17 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r17) goto label_0x0eb1f8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0eb27c;
    return;

label_0x0eb27c: ;

label_0x0eb1a4: ;
label_0x0eb1fc: ;
label_0x0eb208: ;
label_0x0eb254: ;
label_0x0eb268: ;
label_0x0eb26c: ;
    return;
}

// [0x0eb280..0x0eb3f8]
- (void)userDetailNavBarDidTapMore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = [self moreFuncItemController];
    if (!r1) goto label_0x0eb31c;
    r2 = [self moreFuncItemController];
    r3 = [TKKSRuntime safePerform:r2 selectorName:@"moreButtonClicked:" withObject:0];
    if ((r3 & 1)) goto label_0x0eb3e4;
    r4 = [self moreFuncItemController];
    r5 = [TKKSRuntime safeObjectFrom:r4 selectors:@[@"detailMoreBtn", @"navDetailMoreBtn", @"moreFuncItemView"]];
    r6 = hook_or_fn_0x0eda00(r5, v30, r4, @[@"detailMoreBtn", @"navDetailMoreBtn", @"moreFuncItemView"]);
    if ((r6 & 1)) goto label_0x0eb3e4;
    r7 = [self detailVC];
    r8 = [(id)r7 view];
    r9 = [(id)r8 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r10) goto label_0x0eb3e0;

label_0x0eb370: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0eb380;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(*v8)[0] class];
    r13 = DY_SDK_CALL(NSStringFromClass, r12);
    r14 = [(id)r13 containsString:@"ProfileNavigation"];
    if (!r14) goto label_0x0eb3cc;
    r15 = [self findSubviewContainingClassName:@"More" inView:(*v8)[0] depth:6];
    r16 = hook_or_fn_0x0eda00(r15, @"More", (*v8)[0]);
    if ((r16 & 1)) goto label_0x0eb3e0;
    if ((0 + 1) < r10) goto label_0x0eb374;
    r17 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r17) goto label_0x0eb370;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0eb3f4;
    return;

label_0x0eb3f4: ;

label_0x0eb31c: ;
label_0x0eb374: ;
label_0x0eb380: ;
label_0x0eb3cc: ;
label_0x0eb3e0: ;
label_0x0eb3e4: ;
    return;
}

// [0x0eb3f8..0x0eb654]
- (void)presentFallbackAvatarPreviewWithURL:(id)uRL {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x28;
    DYVal v2, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self detailVC];
    if (!r1) goto label_0x0eb62c;
    r2 = uRL.length;
    if (!r2) goto label_0x0eb62c;
    r3 = [[UIViewController alloc] init];
    r4 = [(id)r3 setModalPresentationStyle:5];
    r5 = [(id)r3 setModalTransitionStyle:2];
    r6 = [UIColor colorWithWhite:2 alpha:v3];
    r7 = [(id)r3 view];
    r8 = [(id)r7 setBackgroundColor:r6];
    r9 = [(id)r3 view];
    r10 = [(id)r9 bounds];
    r11 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.92, d2, d3)];
    r12 = [(id)r11 setAutoresizingMask:18];
    r13 = [(id)r11 setContentMode:1];
    r14 = [(id)r11 setUserInteractionEnabled:1];
    r15 = [(id)r3 view];
    r16 = [(id)r15 addSubview:r11];
    r17 = [self lastSnapshot];
    r18 = [(id)r17 avatarImage];
    if (!r18) goto label_0x0eb50c;
    goto label_0x0eb528;

label_0x0eb50c: ;
    r19 = [TKKSImageLoader softAvatarPlaceholderOfSize:v2];
    r20 = [TKKSImageLoader shared];
    r21 = [(id)r20 loadURL:uRL placeholder:r19 title:@"" intoImageView:r11];
    *&local_0x28 = /* weak */ r3;
    r22 = [UIButton buttonWithType:0];
    r23 = [(id)r3 view];
    r24 = [(id)r23 bounds];
    r25 = [(id)r22 setFrame:CGRectMake(240, d1, d2, d3)];
    r26 = [(id)r22 setAutoresizingMask:18];
    r27 = [UIAction actionWithHandler:&local_0x0];
    r28 = [(id)r22 addAction:r27 forControlEvents:64];
    r29 = [(id)r3 view];
    r30 = [(id)r29 addSubview:r22];
    r31 = [(id)r1 presentViewController:r3 animated:1 completion:0];
    return;
    goto label_0x0eb640;
    goto label_0x0eb64c;
    r32 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, r3, 1);

label_0x0eb528: ;
label_0x0eb62c: ;
label_0x0eb640: ;
label_0x0eb64c: ;
    return;
}

// [0x0eb654..0x0eb868]
- (void)userDetailHeaderDidTapAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v2;
    r1 = [self nativeAvatarCell];
    if (r1) goto label_0x0eb6f8;
    r2 = [self headerContainerVC];
    r3 = [(id)r2 isViewLoaded];
    if (!r3) goto label_0x0eb6f4;
    r4 = [self headerContainerVC];
    r5 = [(id)r4 view];
    r6 = [self findSubviewContainingClassName:@"AvatarCollectionViewCell" inView:r5 depth:8];
    if (!r6) goto label_0x0eb6f8;
    r7 = [self setNativeAvatarCell:r6];
    goto label_0x0eb6f8;

label_0x0eb6f4: ;

label_0x0eb6f8: ;
    r8 = [self nativeAvatarSectionController];
    if (!r8) goto label_0x0eb718;
    goto label_0x0eb73c;

label_0x0eb718: ;
    r9 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"delegate"]];
    if (!r9) goto label_0x0eb76c;

label_0x0eb73c: ;
    r10 = [TKKSRuntime safePerformVoid:r9 selectorName:@"showProfileAvatarPreview"];
    if (!r10) goto label_0x0eb764;
    r11 = [TKKSRuntime log:@"[UserDetailAvatar] Triggered via showProfileAvatarPreview"];
    goto label_0x0eb858;

label_0x0eb764: ;
    goto label_0x0eb770;

label_0x0eb76c: ;

label_0x0eb770: ;
    r12 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"tapGesture"]];
    if (!0) goto label_0x0eb7c8;
    if (!r12) goto label_0x0eb7c8;
    r13 = [TKKSRuntime safePerform:r9 selectorName:@"onTapGestureAction:" withObject:r12];
    if (!r13) goto label_0x0eb7c8;
    r14 = [TKKSRuntime log:@"[UserDetailAvatar] Triggered via onTapGestureAction:"];
    goto label_0x0eb854;

label_0x0eb7c8: ;
    r15 = [TKKSRuntime safeObjectFrom:0 selectors:@[@"avatarContainerView"]];
    r16 = hook_or_fn_0x0eda00(r15, 0, @[@"avatarContainerView"]);
    if (!r16) goto label_0x0eb800;
    goto label_0x0eb818;

label_0x0eb800: ;
    r17 = hook_or_fn_0x0eda00(0);
    if (!r17) goto label_0x0eb820;

label_0x0eb818: ;
    r18 = [(id)v0 log:v2];
    goto label_0x0eb850;

label_0x0eb820: ;
    r19 = [self lastSnapshot];
    r20 = [(id)r19 avatarURL];
    r21 = [self presentFallbackAvatarPreviewWithURL:r20];
    return;

label_0x0eb850: ;
label_0x0eb854: ;
label_0x0eb858: ;
    return;
}

// [0x0eb868..0x0eb8f4]
- (void)userDetailHeaderDidTapCopyDouyinID:(id)userDetailHeaderDidTapCopyDouyinID {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = userDetailHeaderDidTapCopyDouyinID.length;
    if (!r1) goto label_0x0eb8e8;
    r2 = [UIPasteboard generalPasteboard];
    r3 = [(id)r2 setString:userDetailHeaderDidTapCopyDouyinID];
    r4 = [[UINotificationFeedbackGenerator alloc] init];
    r5 = [(id)r4 notificationOccurred:0];
    r6 = [NSString stringWithFormat:@"已复制抖音号 %@"];
    r7 = [self showToast:r6];

label_0x0eb8e8: ;
    return;
}

// [0x0eb8f4..0x0eba48]
- (void)userDetailHeaderDidTapMentionURL:(id)userDetailHeaderDidTapMentionURL releasedAt:(double)releasedAt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d9 = 0.0;
    r1 = [self isEnabled];
    if (!r1) goto label_0x0eba2c;
    r2 = [userDetailHeaderDidTapMentionURL absoluteString];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x0eba2c;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", userDetailHeaderDidTapMentionURL, releasedAt);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r4, userDetailHeaderDidTapMentionURL, releasedAt);
    if (!(r5 & 1)) goto label_0x0eba2c;
    r6 = [NSProcessInfo processInfo];
    r7 = [(id)r6 systemUptime];
    g_data_0x88d178 = userDetailHeaderDidTapMentionURL;
    g_data_0x88d180 = d9;
    r8 = [userDetailHeaderDidTapMentionURL absoluteString];
    r9 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r4, r8);
    r10 = [NSProcessInfo processInfo];
    r11 = [(id)r10 systemUptime];
    if ((r9 & 1)) goto label_0x0eb9ec;
    if (userDetailHeaderDidTapMentionURL != d9) goto label_0x0eb9ec;
    g_data_0x88d178 = 0;

label_0x0eb9ec: ;
    r12 = [TKKSRuntime log:@"[ProfileBio] Mention opened=%d releaseToRoute=%.0fms router=%.0fms"];

label_0x0eba2c: ;
    return;
}

// [0x0eba48..0x0ec1f4]
- (void)userDetailHeaderDidTapStatAtIndex:(NSInteger)userDetailHeaderDidTapStatAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81;
    DYVal local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v8;
    if (userDetailHeaderDidTapStatAtIndex == 1) goto label_0x0eba8c;
    if (userDetailHeaderDidTapStatAtIndex) goto label_0x0ebaa8;
    r1 = [self praiseComponent];
    goto label_0x0ebac0;

label_0x0eba8c: ;
    r2 = [(id)v0 followStatComponent];
    goto label_0x0ebac0;

label_0x0ebaa8: ;
    r3 = [(id)v0 fansComponent];

label_0x0ebac0: ;
    r4 = [self socialStatisticSectionController];
    r5 = DY_SDK_CALL(NSSelectorFromString, @"socialStatisticCellDidClickItemId:");
    if (!r4) goto label_0x0ebb34;
    if (!r3) goto label_0x0ebb34;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x0ebb34;
    r7 = [TKKSRuntime safeIntegerFrom:r3 selectors:@[@"itemId"] defaultValue:-1];
    if (((r7 >> 63) & 1)) goto label_0x0ebb34;
    r8 = objc_msgSend(r4, r5, r7);
    r9 = [TKKSRuntime log:@"[UDStat] Triggered secCtrl socialStatisticCellDidClickItemId:%ld (%@)"];
    goto label_0x0ec1d4;

label_0x0ebb34: ;
    r10 = [self socialStatisticView];
    if (!r10) goto label_0x0ebca4;
    r11 = [@"粉丝" length];
    if (!r11) goto label_0x0ebd1c;
    r12 = [TKKSRuntime safeObjectFrom:r10 selectors:@[@"titleLabels"]];
    r13 = [TKKSRuntime safeObjectFrom:r10 selectors:@[@"itemOrder"]];
    r14 = [TKKSRuntime safeObjectFrom:r10 selectors:@[@"itemContainers"]];
    r15 = [TKKSRuntime safeObjectFrom:r10 selectors:@[@"itemClickHandler"]];
    r16 = [NSDictionary class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r16, r10, @[@"itemClickHandler"]);
    if (!(r17 & 1)) goto label_0x0ebd28;
    r18 = [(id)r12 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r18) goto label_0x0ebdd8;

label_0x0ebc1c: ;

label_0x0ebc20: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0ebc30;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x0ebc30: ;
    r20 = [(id)r12 objectForKeyedSubscript:v8[0]];
    r21 = [UILabel class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, v8[0]);
    if (!(r22 & 1)) goto label_0x0ebc74;
    r23 = [(id)r20 text];
    r24 = [(id)r23 containsString:@"粉丝"];
    if (r24) goto label_0x0ebdb0;
    if ((0 + 1) < r18) goto label_0x0ebc20;
    r25 = [(id)r12 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r25) goto label_0x0ebc1c;
    goto label_0x0ebddc;

label_0x0ebca4: ;
    r26 = [(id)r24 headerContainerVC];
    r27 = [(id)r26 isViewLoaded];
    if (!r27) goto label_0x0ebda0;
    r28 = [(id)r24 headerContainerVC];
    r29 = [(id)r28 view];
    r30 = [(id)r24 findSubviewContainingClassName:@"SocialStatisticView" inView:r29 depth:10];
    if (!r30) goto label_0x0ebda4;
    r31 = [(id)r24 setSocialStatisticView:r30];
    goto label_0x0ebb50;

label_0x0ebd1c: ;
    if (r3) goto label_0x0ebfd4;
    goto label_0x0ec008;
    r32 = [NSArray class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r32);
    if (!(r33 & 1)) goto label_0x0ebdcc;
    r34 = [(id)r28 count];
    if (0 >= r34) goto label_0x0ebde4;
    r35 = [(id)r28 objectAtIndexedSubscript:0];
    r36 = [r3[0xbf8] class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, r35, r36, 0);
    if (!(r37 & 1)) goto label_0x0ebd94;
    r38 = [(id)r35 text];
    r39 = [(id)r38 containsString:@"粉丝"];
    if (r39) goto label_0x0ebe3c;
    goto label_0x0ebd48;

label_0x0ebda0: ;

label_0x0ebda4: ;
    if (r3) goto label_0x0ebfd4;
    goto label_0x0ec008;

label_0x0ebdb0: ;
    r40 = DY_SDK_CALL(objc_opt_respondsToSelector, (0 + 1), @selector(integerValue));
    if (!(r40 & 1)) goto label_0x0ebdec;
    r41 = [(0 + 1) integerValue];
    goto label_0x0ebdf0;

label_0x0ebdcc: ;
    goto label_0x0ebfb4;

label_0x0ebddc: ;
    goto label_0x0ebe2c;
    goto label_0x0ebef0;

label_0x0ebdec: ;

label_0x0ebdf0: ;
    r42 = [NSDictionary class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r42);
    if (!(r43 & 1)) goto label_0x0ebe20;
    r44 = [(id)r14 objectForKeyedSubscript:0];
    goto label_0x0ebe24;

label_0x0ebe20: ;
    if (r4) goto label_0x0ebefc;
    goto label_0x0ebf34;

label_0x0ebe3c: ;
    r45 = [NSArray class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, -1, r45);
    if (!(r46 & 1)) goto label_0x0ebe94;
    r47 = [-1 count];
    if (0 >= r47) goto label_0x0ebea0;
    r48 = [-1 objectAtIndexedSubscript:0];
    r49 = DY_SDK_CALL(objc_opt_respondsToSelector, r48, @selector(integerValue), 0);
    if (!(r49 & 1)) goto label_0x0ebea8;
    r50 = [(id)r48 integerValue];
    goto label_0x0ebeb0;

label_0x0ebe94: ;
    goto label_0x0ebeb4;

label_0x0ebea0: ;
    goto label_0x0ebeb4;

label_0x0ebea8: ;

label_0x0ebeb4: ;
    r51 = [NSArray class];
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r51);
    if (!(r52 & 1)) goto label_0x0ebee8;
    r53 = [(id)r14 count];
    if (0 >= r53) goto label_0x0ebee8;
    r54 = [(id)r14 objectAtIndexedSubscript:0];
    goto label_0x0ebeec;

label_0x0ebee8: ;
    if (!r4) goto label_0x0ebf34;

label_0x0ebefc: ;
    if (((-1 >> 63) & 1)) goto label_0x0ebf34;
    r55 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, 0);
    if (!(r55 & 1)) goto label_0x0ebf34;
    r56 = objc_msgSend(r4, 0, -1);
    r57 = [TKKSRuntime log:@"[UDStat] Triggered secCtrl via statView(%@) itemId=%ld"];
    goto label_0x0ebf94;

label_0x0ebf34: ;
    if (((r29 >> 63) & 1)) goto label_0x0ebf6c;
    if (!r15) goto label_0x0ebf6c;
    (r15[0x10])(r15, r29);
    return;
    r58 = [TKKSRuntime log:@"[UDStat] Triggered statView.itemClickHandler(%ld) for %@"];
    goto label_0x0ebf98;

label_0x0ebf6c: ;
    if (!0) goto label_0x0ebfb0;
    r59 = hook_or_fn_0x0eda00(0);
    if (!r59) goto label_0x0ebfb4;
    r60 = [TKKSRuntime log:@"[UDStat] Triggered matchedContainer tap for %@"];

label_0x0ebf94: ;
    goto label_0x0ec1cc;

label_0x0ebfb0: ;
    if (!r3) goto label_0x0ec008;

label_0x0ebfd4: ;
    r61 = [TKKSRuntime safePerformVoid:r3 selectorName:@"onClick"];
    if (!r61) goto label_0x0ec008;
    r62 = [TKKSRuntime log:@"[UDStat] Triggered comp.onClick for %@"];
    goto label_0x0ec1d0;

label_0x0ec008: ;
    if (!0) goto label_0x0ec04c;
    r63 = [self headerContainerVC];
    r64 = [(id)r63 isViewLoaded];
    if (!r64) goto label_0x0ec05c;
    r65 = [self headerContainerVC];
    r66 = [(id)r65 view];
    goto label_0x0ec060;
    if (r10) goto label_0x0ec068;
    goto label_0x0ec110;

label_0x0ec05c: ;
    if (!0) goto label_0x0ec110;
    r67 = [@"粉丝" length];
    if (!r67) goto label_0x0ec110;
    r68 = [0 subviews];
    r69 = [(id)r68 countByEnumeratingWithState:&local_0x60 objects:&local_0xe0 count:16];
    if (!r69) goto label_0x0ec104;

label_0x0ec0a4: ;
    if ((*v8) == (*v8)) goto label_0x0ec0b4;
    r70 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x0ec0b4: ;
    r71 = hook_or_fn_0x0ede20(v8[0], 4);
    r72 = [(id)r71 containsString:@"粉丝"];
    if (!r72) goto label_0x0ec0ec;
    r73 = hook_or_fn_0x0eda00(v8[0], 4, @"粉丝");
    if ((r73 & 1)) goto label_0x0ec1b8;
    if ((0 + 1) < r69) goto label_0x0ec0a8;
    r74 = [(id)r68 countByEnumeratingWithState:&local_0x60 objects:&local_0xe0 count:16];
    if (r74) goto label_0x0ec0a4;

label_0x0ec110: ;
    if (!r4) goto label_0x0ec150;
    r75 = [(id)r4 class];
    r76 = DY_SDK_CALL(NSStringFromClass, r75);
    if (!(0 & 1)) goto label_0x0ec15c;

label_0x0ec138: ;
    if (r3) goto label_0x0ec174;

label_0x0ec144: ;
    goto label_0x0ec188;

label_0x0ec150: ;
    if ((0 & 1)) goto label_0x0ec138;
    r77 = [(id)r10 class];
    r78 = DY_SDK_CALL(NSStringFromClass, r77);
    if (!r3) goto label_0x0ec144;
    r79 = [(id)r3 class];
    r80 = DY_SDK_CALL(NSStringFromClass, r79);

label_0x0ec188: ;
    r81 = [TKKSRuntime log:@"[UDStat] Tap unresolved for %@ | secCtrl=%@ statView=%@ comp=%@"];
    if (!r3) goto label_0x0ec1a4;

label_0x0ec1a4: ;
    if ((0 & 1)) goto label_0x0ec1ac;

label_0x0ec1ac: ;
    if (r4) goto label_0x0ec1c4;
    goto label_0x0ec1c8;

label_0x0ec1b8: ;

label_0x0ec1c8: ;

label_0x0ec1cc: ;
    if ((*stack_chk_guard) != v8) goto label_0x0ec1f0;
    return;

label_0x0ec1f0: ;

label_0x0ebb50: ;
label_0x0ebc74: ;
label_0x0ebd28: ;
label_0x0ebd48: ;
label_0x0ebd94: ;
label_0x0ebdd8: ;
label_0x0ebde4: ;
label_0x0ebe24: ;
label_0x0ebe2c: ;
label_0x0ebeb0: ;
label_0x0ebeec: ;
label_0x0ebef0: ;
label_0x0ebf98: ;
label_0x0ebfb4: ;
label_0x0ec04c: ;
label_0x0ec060: ;
label_0x0ec068: ;
label_0x0ec0a8: ;
label_0x0ec0ec: ;
label_0x0ec104: ;
label_0x0ec15c: ;
label_0x0ec174: ;
label_0x0ec1c4: ;
label_0x0ec1d0: ;
label_0x0ec1d4: ;
    return;
}

// [0x0ec1f4..0x0ec374]
- (void)userDetailHeaderDidTapFollow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x30, local_0x8;
    DYVal v29, v30;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self nativeFollowButton];
    r4 = hook_or_fn_0x0eda00(r3, v30, 0);
    if ((r4 & 1)) goto label_0x0ec2dc;
    r5 = [self followAreaView];
    if (!r5) goto label_0x0ec28c;
    r6 = [self followAreaView];
    r7 = [self captureFollowAreaView:r6];
    r8 = [self nativeFollowButton];
    r9 = hook_or_fn_0x0eda00(r8, v30, r6);
    if ((r9 & 1)) goto label_0x0ec2dc;

label_0x0ec28c: ;
    r10 = [self followSectionController];
    if (!r10) goto label_0x0ec2dc;
    r11 = [self followSectionController];
    r12 = [TKKSRuntime safePerform:r11 selectorName:@"p_handleRelationButtonClickWithTag:" withObject:0x800940];

label_0x0ec2dc: ;
    *(v29 - 0x48) = /* weak */ self;
    r13 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500);
    r14 = DY_SDK_CALL(dispatch_after, r13, dispatch_main_q, &local_0x30);
    r15 = DY_SDK_CALL(dispatch_time, 0, 0x20c85580, &local_0x30);
    r16 = DY_SDK_CALL(dispatch_after, r15, dispatch_main_q, &local_0x8);
    return;
}

// [0x0ec374..0x0ec474]
- (void)userDetailHeaderDidTapMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self nativeMessageButton];
    r2 = hook_or_fn_0x0eda00(r1);
    if ((r2 & 1)) goto label_0x0ec46c;
    r3 = [self followSectionController];
    if (!r3) goto label_0x0ec418;
    r4 = [self followSectionController];
    r5 = DY_SDK_CALL(NSSelectorFromString, @"p_handleTopMessageButtonClick");
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r5);
    if (!(r6 & 1)) goto label_0x0ec418;
    r7 = [self followSectionController];
    r8 = [TKKSRuntime safePerformVoid:r7 selectorName:@"p_handleTopMessageButtonClick"];
    goto label_0x0ec460;

label_0x0ec418: ;
    r9 = [(id)r7 followAreaView];
    if (!r9) goto label_0x0ec46c;
    r10 = [(id)r7 followAreaView];
    r11 = [(id)r7 captureFollowAreaView:r10];
    r12 = [(id)r7 nativeMessageButton];
    r13 = hook_or_fn_0x0eda00(r12, r10);

label_0x0ec460: ;
    return;

label_0x0ec46c: ;
    return;
}

// [0x0ec474..0x0ec500]
- (void)userDetailHeaderDidTapRecommend {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self nativeRecommendButton];
    r2 = hook_or_fn_0x0eda00(r1);
    if ((r2 & 1)) goto label_0x0ec4f8;
    r3 = [self followAreaView];
    if (!r3) goto label_0x0ec4f8;
    r4 = [self followAreaView];
    r5 = [self captureFollowAreaView:r4];
    r6 = [self nativeRecommendButton];
    r7 = hook_or_fn_0x0eda00(r6, r4);
    return;

label_0x0ec4f8: ;
    return;
}

// [0x0ec500..0x0ec5a4]
- (void)userDetailHeaderDidTapUrge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self nativeUrgeButton];
    r2 = hook_or_fn_0x0eda00(r1);
    if ((r2 & 1)) goto label_0x0ec59c;
    r3 = [self detailVC];
    r4 = [(id)r3 isViewLoaded];
    if (!r4) goto label_0x0ec59c;
    r5 = [self detailVC];
    r6 = [(id)r5 view];
    r7 = [self scanNativeNavUrgeButtonInRoot:r6];
    r8 = [self nativeUrgeButton];
    r9 = hook_or_fn_0x0eda00(r8, r6);
    return;

label_0x0ec59c: ;
    return;
}

// [0x0ec5a4..0x0ec5e8]
- (void)dismissExtensionPopoverAnimated:(BOOL)dismissExtensionPopoverAnimated {
    DYVal r1, r2, r3;
    r1 = [self extensionPopover];
    if (!r1) goto label_0x0ec5dc;
    r2 = [self setExtensionPopover:0];
    r3 = [(id)r1 dismissAnimated:dismissExtensionPopoverAnimated];

label_0x0ec5dc: ;
    return;
}

// [0x0ec5e8..0x0ec848]
- (void)userDetailHeaderDidTapExtensionFromAnchorRect:(CGRect)userDetailHeaderDidTapExtensionFromAnchorRect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x30, local_0x60, local_0x68, local_0x8;
    DYVal v3, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self detailVC];
    r2 = [(id)r1 view];
    if (!r2) goto label_0x0ec7fc;
    r3 = [self headerView];
    if (!r3) goto label_0x0ec7fc;
    r4 = [self extensionPopover];
    if (!r4) goto label_0x0ec6a0;
    r5 = [self extensionPopover];
    r6 = [(id)r5 superview];
    if (!r6) goto label_0x0ec6a0;
    r7 = [self dismissExtensionPopoverAnimated:1];
    goto label_0x0ec7fc;

label_0x0ec6a0: ;
    r8 = [self lastSnapshot];
    r9 = [(id)r8 extensionItems];
    r10 = [(id)r9 count];
    if (!r10) goto label_0x0ec7f8;
    r11 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r12 = [(id)r11 impactOccurred];
    r13 = [self headerView];
    r14 = [(id)r13 convertRect:r2 toView:v3];
    r15 = [(id)r2 bounds];
    r16 = [[TKKSUserDetailExtensionPopoverView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r17 = [(id)r16 setTag:0xbdfde];
    r18 = [self setExtensionPopover:r16];
    r19 = [self lastScrollTopY];
    r20 = [self setPopoverAnchorScrollTopY:r16];
    *&local_0x68 = /* weak */ self;
    *&local_0x60 = /* weak */ r16;
    r21 = [(id)r16 setOnDismiss:&local_0x30];
    r22 = [(id)r16 setOnSelectIndex:&local_0x8];
    r23 = [self backdropView];
    r24 = [(id)r23 isLightBackdrop];
    r25 = [(id)r16 presentInView:r2 anchorRect:r9 items:r24 lightBackdrop:v5];
    return;
    goto label_0x0ec830;
    goto label_0x0ec834;
    r26 = __Unwind_Resume(r2, &local_0x68, r2, r9);

label_0x0ec7f8: ;
label_0x0ec7fc: ;
label_0x0ec830: ;
label_0x0ec834: ;
    return;
}

// [0x0ec848..0x0ec960]
- (id)findExtensionCellMatchingTitle:(id)findExtensionCellMatchingTitle inView:(id)inView depth:(NSInteger)depth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!inView) goto label_0x0ec934;
    r1 = findExtensionCellMatchingTitle.length;
    if (((depth >> 63) & 1)) goto label_0x0ec938;
    if (!r1) goto label_0x0ec938;
    r2 = [UICollectionViewCell class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r2, findExtensionCellMatchingTitle, inView);
    if ((r3 & 1)) goto label_0x0ec894;
    r4 = [UIControl class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, inView, r4, findExtensionCellMatchingTitle, inView);
    if (!(r5 & 1)) goto label_0x0ec8d0;

label_0x0ec894: ;
    r6 = hook_or_fn_0x0ede20(inView, 5);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x0ec8cc;
    r8 = [(id)r6 containsString:findExtensionCellMatchingTitle];
    if (!r8) goto label_0x0ec8cc;
    goto label_0x0ec938;

label_0x0ec8d0: ;
    if (!depth) goto label_0x0ec934;
    r9 = inView.subviews;
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x0ec930;

label_0x0ec8f4: ;
    if ((*v8) == (*v8)) goto label_0x0ec904;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [self findExtensionCellMatchingTitle:findExtensionCellMatchingTitle inView:(*v8)[0] depth:(depth - 1)];
    if (r12) goto label_0x0ec954;
    if ((0 + 1) < r10) goto label_0x0ec8f8;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x0ec8f4;

label_0x0ec934: ;
    if ((*stack_chk_guard) != v8) goto label_0x0ec95c;
    return 0;
    goto label_0x0ec938;

label_0x0ec95c: ;

label_0x0ec8cc: ;
label_0x0ec8f8: ;
label_0x0ec904: ;
label_0x0ec930: ;
label_0x0ec938: ;
label_0x0ec954: ;
    return (id)DYVal();
}

// [0x0ec960..0x0ed30c]
- (void)openExtensionCardAtIndex:(NSUInteger)openExtensionCardAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92;
    DYVal v0, v1, v2, v8;
    r1 = [self extensionCardModels];
    r2 = [(id)r1 count];
    if (openExtensionCardAtIndex >= r2) goto label_0x0eca28;
    r3 = [self extensionCardModels];
    r4 = [(id)r3 objectAtIndexedSubscript:openExtensionCardAtIndex];
    r5 = [self lastSnapshot];
    r6 = [(id)r5 extensionItems];
    r7 = [(id)r6 count];
    if (openExtensionCardAtIndex >= r7) goto label_0x0eca30;
    r8 = [self lastSnapshot];
    r9 = [(id)r8 extensionItems];
    r10 = [(id)r9 objectAtIndexedSubscript:openExtensionCardAtIndex];
    goto label_0x0eca34;

label_0x0eca28: ;
    return;

label_0x0eca30: ;
    r11 = [0 title];
    if (!r11) goto label_0x0eca64;
    goto label_0x0eca94;

label_0x0eca64: ;
    r12 = [TKKSRuntime safeStringFrom:r4 selectors:@[@"title", @"cardTitle", @"name"]];
    r13 = [TKKSRuntime safeIntegerFrom:r4 selectors:@[@"cardType", @"type"] defaultValue:9223372036854775807];
    r14 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r15 = [(id)r14 impactOccurred];
    r16 = [self detailVC];
    r17 = [TKKSRuntime safeObjectFrom:r16 selectors:@[@"profileContext"]];
    r18 = [TKKSRuntime safeObjectFrom:r16 selectors:@[@"getUserModel", @"user"]];
    if (!r18) goto label_0x0ecb28;
    goto label_0x0ecb60;

label_0x0ecb28: ;
    r19 = [self headerContainerVC];
    r20 = [TKKSRuntime safeObjectFrom:r19 selectors:@[@"user", @"userModel"]];
    r21 = [self nativeExtensionContainer];
    if (!r21) goto label_0x0eccb4;

label_0x0ecb84: ;
    r22 = [TKKSRuntime safeObjectFrom:r21 selectors:@[@"profileContext"]];
    if (!r17) goto label_0x0ecbb0;
    if (!r22) goto label_0x0ecbb0;
    if (r22 != r17) goto label_0x0ecea4;

label_0x0ecbb0: ;
    r23 = [TKKSRuntime safeObjectFrom:r21 selectors:@[@"context"]];
    r24 = [TKKSRuntime safeObjectFrom:r23 selectors:@[@"dataSource"]];
    r25 = [TKKSRuntime safeObjectFrom:r21 selectors:@[@"viewHolder"]];
    r26 = DY_SDK_CALL(NSSelectorFromString, @"indexPathWithCardType:", r21, @[@"viewHolder"]);
    r27 = DY_SDK_CALL(NSSelectorFromString, @"cardDidClickAtIndexPath:", r21, @[@"viewHolder"]);
    if (!r25) goto label_0x0ece90;
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r25, r27, r21, @[@"viewHolder"]);
    if (!(r28 & 1)) goto label_0x0ece90;
    if (r13 == 9223372036854775807) goto label_0x0ecd34;
    if (!9223372036854775807) goto label_0x0ecd58;
    r29 = DY_SDK_CALL(objc_opt_respondsToSelector, 9223372036854775807, r26, r21, @[@"viewHolder"]);
    if (!(r29 & 1)) goto label_0x0ecd3c;
    r30 = objc_msgSend(9223372036854775807, r26, r13);
    r31 = [NSIndexPath class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r31, r13, @[@"viewHolder"]);
    if (!(r32 & 1)) goto label_0x0ecd48;
    goto label_0x0ecd4c;

label_0x0eccb4: ;
    r33 = [(id)r25 headerContainerVC];
    r34 = [(id)r33 isViewLoaded];
    if (!r34) goto label_0x0ecd2c;
    r35 = [(id)r25 headerContainerVC];
    r36 = [(id)r35 view];
    r37 = [(id)r25 findSubviewContainingClassName:@"ExtensionAreaContainer" inView:r36 depth:8];
    if (!r37) goto label_0x0ecea8;
    r38 = [(id)r25 setNativeExtensionContainer:r37];
    goto label_0x0ecb84;

label_0x0ecd2c: ;
    goto label_0x0ecea8;

label_0x0ecd34: ;
    goto label_0x0ecd58;

label_0x0ecd3c: ;
    goto label_0x0ecd54;

label_0x0ecd48: ;

label_0x0ecd54: ;

label_0x0ecd58: ;
    if (0) goto label_0x0ece68;
    if (!v8) goto label_0x0ece68;
    r39 = [TKKSRuntime safeObjectFrom:v2 selectors:@[@"cardList", @"allCardModels", @"visibleCardModels", @"cardModels", @"dataList"]];
    r40 = [NSArray class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40, @[@"cardList", @"allCardModels", @"visibleCardModels", @"cardModels", @"dataList"]);
    if (!(r41 & 1)) goto label_0x0ece2c;
    r42 = [(id)r39 indexOfObject:r4];
    if (r42 != 9223372036854775807) goto label_0x0ece34;
    r43 = [((r12 == 0) ? @"" : r12) length];
    if (!r43) goto label_0x0ece2c;
    r44 = [(id)r39 count];
    if (0 >= r44) goto label_0x0ece14;
    r45 = [(id)r39 objectAtIndexedSubscript:0];
    r46 = [TKKSRuntime safeStringFrom:r45 selectors:@[@"title", @"cardTitle", @"name"]];
    r47 = [(id)r46 isEqualToString:((r12 == 0) ? @"" : r12)];
    if ((r47 & 1)) goto label_0x0ece20;
    goto label_0x0ecdc4;

label_0x0ece14: ;
    goto label_0x0ece50;
    if (0 != 9223372036854775807) goto label_0x0ece34;

label_0x0ece2c: ;
    goto label_0x0ece50;

label_0x0ece34: ;
    r48 = [NSIndexPath indexPathForItem:0 inSection:0];

label_0x0ece68: ;
    if (!r48) goto label_0x0ece90;
    r49 = objc_msgSend(r25, v1, r48);
    r50 = [TKKSRuntime log:@"[UserDetailExt] Opened idx=%lu title=%@ via=viewHolder"];
    goto label_0x0ed2b8;

label_0x0ecea4: ;

label_0x0ecea8: ;
    r51 = [self nativeExtensionPageHost];
    r52 = [TKKSRuntime safeObjectFrom:r51 selectors:@[@"profileContext"]];
    if (!r17) goto label_0x0ecf00;
    if (!r52) goto label_0x0ecf00;
    if (r52 == r17) goto label_0x0ecf00;
    goto label_0x0ecf04;

label_0x0ecf00: ;

label_0x0ecf04: ;
    r53 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEProfileKMPCardEntryBridge") selectors:@[@"sharedBridge"]];
    r54 = DY_SDK_CALL(NSSelectorFromString, @"createSessionForCardModel:userModel:index:listSize:eventExtra:currentPage:pageHost:", DY_SDK_CALL(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    r55 = DY_SDK_CALL(NSSelectorFromString, @"prepareClickForCardModel:pageHost:", DY_SDK_CALL(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    if (!r20) goto label_0x0ed02c;
    if (!r20) goto label_0x0ed02c;
    r56 = DY_SDK_CALL(objc_opt_respondsToSelector, r55, r54, DY_SDK_CALL(NSClassFromString, @"AWEProfileKMPCardEntryBridge"), @[@"sharedBridge"]);
    if (!(r56 & 1)) goto label_0x0ed02c;

label_0x0ecf80: ;
    if (0 == 16) goto label_0x0ed02c;
    r57 = [self extensionCardModels];
    r58 = [(id)r57 count];
    r59 = objc_msgSend(r58, r54, r4);
    if (!0) goto label_0x0ed004;
    if (!r59) goto label_0x0ed004;
    r60 = DY_SDK_CALL(objc_opt_respondsToSelector, r57, r55, r4, r20);
    if (!(r60 & 1)) goto label_0x0ed004;
    r61 = objc_msgSend(r60, r55, r4);

label_0x0ed004: ;
    r62 = [TKKSRuntime safeBoolFrom:r59 selectors:@[@"handleClick"] defaultValue:0];
    if (r62) goto label_0x0ed100;
    goto label_0x0ecf80;
    r63 = [UIView class];
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r63, r59, @[@"handleClick"]);
    if (!(r64 & 1)) goto label_0x0ed058;
    if (0) goto label_0x0ed0b8;
    goto label_0x0ed248;

label_0x0ed058: ;
    r65 = [0 headerContainerVC];
    r66 = [(id)r65 isViewLoaded];
    if (!r66) goto label_0x0ed0a8;
    r67 = [0 headerContainerVC];
    r68 = [(id)r67 view];
    goto label_0x0ed0ac;

label_0x0ed0a8: ;

label_0x0ed0ac: ;
    if (!0) goto label_0x0ed248;
    r69 = [0x610fa0[0] length];
    if (!r69) goto label_0x0ed248;
    r70 = [self findExtensionCellMatchingTitle:0x610fa0[0] inView:0 depth:8];
    if (!r70) goto label_0x0ed244;
    r71 = hook_or_fn_0x0eda00(r70, 0x610fa0[0], 0);
    if (!r71) goto label_0x0ed12c;
    goto label_0x0ed2ac;

label_0x0ed100: ;
    r72 = [TKKSRuntime log:@"[UserDetailExt] Opened idx=%lu title=%@ via=kmpBridge(page=%lu)"];
    goto label_0x0ed2b8;
    r73 = [UICollectionViewCell class];
    r74 = DY_SDK_CALL(objc_opt_isKindOfClass, r70, r73, @"[UserDetailExt] Opened idx=%lu title=%@ via=kmpBridge(page=%lu)");
    if (!(r74 & 1)) goto label_0x0ed244;
    r75 = [(id)r70 superview];
    if (!r75) goto label_0x0ed180;

label_0x0ed154: ;
    r76 = [UICollectionView class];
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, r75, r76);
    if ((r77 & 1)) goto label_0x0ed180;
    r78 = [(id)r75 superview];
    if (r78) goto label_0x0ed154;

label_0x0ed180: ;
    r79 = [UICollectionView class];
    r80 = DY_SDK_CALL(objc_opt_isKindOfClass, r78, r79);
    if (!(r80 & 1)) goto label_0x0ed23c;
    r81 = [(id)r78 indexPathForCell:r70];
    if (!r81) goto label_0x0ed234;
    r82 = [(id)r78 delegate];
    r83 = DY_SDK_CALL(objc_opt_respondsToSelector, r82, @selector(collectionView:didSelectItemAtIndexPath:), r70);
    if (!(r83 & 1)) goto label_0x0ed234;
    r84 = [(id)r78 delegate];
    r85 = [(id)r84 collectionView:r78 didSelectItemAtIndexPath:r81];
    r86 = [TKKSRuntime log:@"[UserDetailExt] Opened idx=%lu title=%@ via=collectionViewDelegate"];
    goto label_0x0ed2b0;

label_0x0ed248: ;
    r87 = [r84[0xf60] safeStringFrom:r4 selectors:@[@"schema", @"schemaURL", @"linkURL", @"originSchema", @"url"]];
    r88 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:", r4, @[@"schema", @"schemaURL", @"linkURL", @"originSchema", @"url"]);
    r89 = [(id)r87 length];
    if (!r89) goto label_0x0ed2b0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x0ed2b0;
    r90 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r88, r4, @[@"schema", @"schemaURL", @"linkURL", @"originSchema", @"url"]);
    if (!(r90 & 1)) goto label_0x0ed2b0;
    r91 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r88, r87);

label_0x0ed2ac: ;
    r92 = [(id)v0 log:v2];

label_0x0ed2b8: ;
    return;

label_0x0eca34: ;
label_0x0eca94: ;
label_0x0ecb60: ;
label_0x0ecd4c: ;
label_0x0ecdc4: ;
label_0x0ece20: ;
label_0x0ece50: ;
label_0x0ece90: ;
label_0x0ed02c: ;
label_0x0ed0b8: ;
label_0x0ed12c: ;
label_0x0ed234: ;
label_0x0ed23c: ;
label_0x0ed244: ;
label_0x0ed2b0: ;
    return;
}

// [0x0ed30c..0x0ed534]
- (void)profileTabPillBarDidSelectIndex:(NSInteger)profileTabPillBarDidSelectIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v2;
    r1 = [self setPendingSelectedTabIndex:profileTabPillBarDidSelectIndex];
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, profileTabPillBarDidSelectIndex);
    r3 = [self setPendingSelectedTabUntil:profileTabPillBarDidSelectIndex];
    r4 = [self tabPillBar];
    r5 = [(id)r4 setSelectedIndex:profileTabPillBarDidSelectIndex animated:1];
    r6 = [self tabListVC];
    if (!r6) goto label_0x0ed37c;
    goto label_0x0ed3b0;

label_0x0ed37c: ;
    r7 = [self detailVC];
    r8 = [TKKSRuntime safeObjectFrom:r7 selectors:@[@"tabListViewController", @"tabListVC"]];
    r9 = DY_SDK_CALL(NSSelectorFromString, @"scrollToItemAtIndex:animated:", r7, @[@"tabListViewController", @"tabListVC"]);
    r10 = DY_SDK_CALL(NSSelectorFromString, @"scrollToIndex:", r7, @[@"tabListViewController", @"tabListVC"]);
    if (!r8) goto label_0x0ed448;
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r9, r7, @[@"tabListViewController", @"tabListVC"]);
    if (!(r11 & 1)) goto label_0x0ed430;
    r12 = objc_msgSend(r8, r9, profileTabPillBarDidSelectIndex);
    r13 = DY_SDK_CALL(NSSelectorFromString, @"itemViewControllerAtIndex:", r9, profileTabPillBarDidSelectIndex, 1);
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r13, profileTabPillBarDidSelectIndex, 1);
    if (!(r14 & 1)) goto label_0x0ed528;
    r15 = objc_msgSend(r8, r13, profileTabPillBarDidSelectIndex);
    r16 = [UIViewController class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, profileTabPillBarDidSelectIndex, 1);
    if (!(r17 & 1)) goto label_0x0ed428;
    r18 = [self styleChildListViewController:r15];

label_0x0ed428: ;
    goto label_0x0ed524;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r13);
    if (!(r19 & 1)) goto label_0x0ed448;
    r20 = objc_msgSend(r8, r13, v2);
    goto label_0x0ed528;

label_0x0ed448: ;
    r21 = [self nativeSegmentView];
    if (!r21) goto label_0x0ed464;
    goto label_0x0ed4cc;

label_0x0ed464: ;
    r22 = [TKKSRuntime safeObjectFrom:r8 selectors:@[@"segmentView"]];
    if (!r22) goto label_0x0ed490;
    goto label_0x0ed4cc;

label_0x0ed490: ;
    r23 = [self detailVC];
    r24 = [TKKSRuntime safeObjectFrom:r23 selectors:@[@"segmentView"]];
    if (!r24) goto label_0x0ed528;

label_0x0ed4cc: ;
    r25 = [TKKSRuntime safeObjectFrom:r24 selectors:@[@"onSelectBlock"]];
    if (!r25) goto label_0x0ed4fc;
    r26 = (r25[0x10])(r25, r15, r24, @[@"onSelectBlock"]);

label_0x0ed4fc: ;
    r27 = DY_SDK_CALL(NSSelectorFromString, @"setSelectedIndex:animated:");
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, r27);
    if (!(r28 & 1)) goto label_0x0ed51c;
    r29 = objc_msgSend(r24, r27, r15);

label_0x0ed524: ;

label_0x0ed528: ;
    return;

label_0x0ed3b0: ;
label_0x0ed430: ;
label_0x0ed51c: ;
    return;
}

// [0x0ed534..0x0ed548]
- (id)detailVC {
    return self->_detailVC;
}

// [0x0ed548..0x0ed54c]
- (void)setDetailVC:(id)detailVC {
    self->_detailVC = detailVC;
    return;
}

// [0x0ed54c..0x0ed560]
- (id)headerContainerVC {
    return self->_headerContainerVC;
}

// [0x0ed560..0x0ed564]
- (void)setHeaderContainerVC:(id)headerContainerVC {
    self->_headerContainerVC = headerContainerVC;
    return;
}

// [0x0ed564..0x0ed578]
- (id)tabListVC {
    return self->_tabListVC;
}

// [0x0ed578..0x0ed57c]
- (void)setTabListVC:(id)tabListVC {
    self->_tabListVC = tabListVC;
    return;
}

// [0x0ed57c..0x0ed590]
- (id)nativeSegmentView {
    return self->_nativeSegmentView;
}

// [0x0ed590..0x0ed594]
- (void)setNativeSegmentView:(id)nativeSegmentView {
    self->_nativeSegmentView = nativeSegmentView;
    return;
}

// [0x0ed594..0x0ed5a8]
- (id)backItemController {
    return self->_backItemController;
}

// [0x0ed5a8..0x0ed5ac]
- (void)setBackItemController:(id)backItemController {
    self->_backItemController = backItemController;
    return;
}

// [0x0ed5ac..0x0ed5c0]
- (id)searchItemController {
    return self->_searchItemController;
}

// [0x0ed5c0..0x0ed5c4]
- (void)setSearchItemController:(id)searchItemController {
    self->_searchItemController = searchItemController;
    return;
}

// [0x0ed5c4..0x0ed5d8]
- (id)moreFuncItemController {
    return self->_moreFuncItemController;
}

// [0x0ed5d8..0x0ed5dc]
- (void)setMoreFuncItemController:(id)moreFuncItemController {
    self->_moreFuncItemController = moreFuncItemController;
    return;
}

// [0x0ed5dc..0x0ed5f0]
- (id)followSectionController {
    return self->_followSectionController;
}

// [0x0ed5f0..0x0ed5f4]
- (void)setFollowSectionController:(id)followSectionController {
    self->_followSectionController = followSectionController;
    return;
}

// [0x0ed5f4..0x0ed608]
- (id)followAreaView {
    return self->_followAreaView;
}

// [0x0ed608..0x0ed60c]
- (void)setFollowAreaView:(id)followAreaView {
    self->_followAreaView = followAreaView;
    return;
}

// [0x0ed60c..0x0ed620]
- (id)nativeFollowButton {
    return self->_nativeFollowButton;
}

// [0x0ed620..0x0ed624]
- (void)setNativeFollowButton:(id)nativeFollowButton {
    self->_nativeFollowButton = nativeFollowButton;
    return;
}

// [0x0ed624..0x0ed638]
- (id)nativeMessageButton {
    return self->_nativeMessageButton;
}

// [0x0ed638..0x0ed63c]
- (void)setNativeMessageButton:(id)nativeMessageButton {
    self->_nativeMessageButton = nativeMessageButton;
    return;
}

// [0x0ed63c..0x0ed650]
- (id)nativeRecommendButton {
    return self->_nativeRecommendButton;
}

// [0x0ed650..0x0ed654]
- (void)setNativeRecommendButton:(id)nativeRecommendButton {
    self->_nativeRecommendButton = nativeRecommendButton;
    return;
}

// [0x0ed654..0x0ed668]
- (id)nativeUrgeButton {
    return self->_nativeUrgeButton;
}

// [0x0ed668..0x0ed66c]
- (void)setNativeUrgeButton:(id)nativeUrgeButton {
    self->_nativeUrgeButton = nativeUrgeButton;
    return;
}

// [0x0ed66c..0x0ed680]
- (id)nativeAvatarCell {
    return self->_nativeAvatarCell;
}

// [0x0ed680..0x0ed684]
- (void)setNativeAvatarCell:(id)nativeAvatarCell {
    self->_nativeAvatarCell = nativeAvatarCell;
    return;
}

// [0x0ed684..0x0ed698]
- (id)nativeAvatarSectionController {
    return self->_nativeAvatarSectionController;
}

// [0x0ed698..0x0ed69c]
- (void)setNativeAvatarSectionController:(id)nativeAvatarSectionController {
    self->_nativeAvatarSectionController = nativeAvatarSectionController;
    return;
}

// [0x0ed69c..0x0ed6b0]
- (id)socialStatisticSectionController {
    return self->_socialStatisticSectionController;
}

// [0x0ed6b0..0x0ed6b4]
- (void)setSocialStatisticSectionController:(id)socialStatisticSectionController {
    self->_socialStatisticSectionController = socialStatisticSectionController;
    return;
}

// [0x0ed6b4..0x0ed6c8]
- (id)socialStatisticView {
    return self->_socialStatisticView;
}

// [0x0ed6c8..0x0ed6cc]
- (void)setSocialStatisticView:(id)socialStatisticView {
    self->_socialStatisticView = socialStatisticView;
    return;
}

// [0x0ed6cc..0x0ed6e0]
- (id)praiseComponent {
    return self->_praiseComponent;
}

// [0x0ed6e0..0x0ed6e4]
- (void)setPraiseComponent:(id)praiseComponent {
    self->_praiseComponent = praiseComponent;
    return;
}

// [0x0ed6e4..0x0ed6f8]
- (id)followStatComponent {
    return self->_followStatComponent;
}

// [0x0ed6f8..0x0ed6fc]
- (void)setFollowStatComponent:(id)followStatComponent {
    self->_followStatComponent = followStatComponent;
    return;
}

// [0x0ed6fc..0x0ed710]
- (id)fansComponent {
    return self->_fansComponent;
}

// [0x0ed710..0x0ed714]
- (void)setFansComponent:(id)fansComponent {
    self->_fansComponent = fansComponent;
    return;
}

// [0x0ed714..0x0ed728]
- (id)nativeExtensionContainer {
    return self->_nativeExtensionContainer;
}

// [0x0ed728..0x0ed72c]
- (void)setNativeExtensionContainer:(id)nativeExtensionContainer {
    self->_nativeExtensionContainer = nativeExtensionContainer;
    return;
}

// [0x0ed72c..0x0ed744]
- (id)nativeExtensionPageHost {
    return self->_nativeExtensionPageHost;
}

// [0x0ed744..0x0ed748]
- (void)setNativeExtensionPageHost:(id)nativeExtensionPageHost {
    self->_nativeExtensionPageHost = nativeExtensionPageHost;
    return;
}

// [0x0ed748..0x0ed74c]
- (id)extensionCardModels {
    return self->_extensionCardModels;
}

// [0x0ed74c..0x0ed750]
- (void)setExtensionCardModels:(id)extensionCardModels {
    self->_extensionCardModels = extensionCardModels;
    return;
}

// [0x0ed750..0x0ed754]
- (id)extensionPopover {
    return self->_extensionPopover;
}

// [0x0ed754..0x0ed770]
- (void)setExtensionPopover:(id)extensionPopover {
    self->_extensionPopover = extensionPopover;
    return;
}

// [0x0ed770..0x0ed774]
- (double)lastScrollTopY {
    return self->_lastScrollTopY;
}

// [0x0ed774..0x0ed778]
- (void)setLastScrollTopY:(double)lastScrollTopY {
    self->_lastScrollTopY = lastScrollTopY;
    return;
}

// [0x0ed778..0x0ed780]
- (double)popoverAnchorScrollTopY {
    return self->_popoverAnchorScrollTopY;
}

// [0x0ed780..0x0ed788]
- (void)setPopoverAnchorScrollTopY:(double)popoverAnchorScrollTopY {
    self->_popoverAnchorScrollTopY = popoverAnchorScrollTopY;
    return;
}

// [0x0ed788..0x0ed78c]
- (id)harvestedNativeTags {
    return self->_harvestedNativeTags;
}

// [0x0ed78c..0x0ed794]
- (void)setHarvestedNativeTags:(id)harvestedNativeTags {
    self->_harvestedNativeTags = harvestedNativeTags;
    return;
}

// [0x0ed794..0x0ed798]
- (id)harvestedFollowTitle {
    return self->_harvestedFollowTitle;
}

// [0x0ed798..0x0ed7a0]
- (void)setHarvestedFollowTitle:(id)harvestedFollowTitle {
    self->_harvestedFollowTitle = harvestedFollowTitle;
    return;
}

// [0x0ed7a0..0x0ed7a4]
- (id)harvestedCoverURL {
    return self->_harvestedCoverURL;
}

// [0x0ed7a4..0x0ed7ac]
- (void)setHarvestedCoverURL:(id)harvestedCoverURL {
    self->_harvestedCoverURL = harvestedCoverURL;
    return;
}

// [0x0ed7ac..0x0ed7b0]
- (id)harvestedCoverImage {
    return self->_harvestedCoverImage;
}

// [0x0ed7b0..0x0ed7cc]
- (void)setHarvestedCoverImage:(id)harvestedCoverImage {
    self->_harvestedCoverImage = harvestedCoverImage;
    return;
}

// [0x0ed7cc..0x0ed7d0]
- (id)harvestedAvatarImage {
    return self->_harvestedAvatarImage;
}

// [0x0ed7d0..0x0ed7ec]
- (void)setHarvestedAvatarImage:(id)harvestedAvatarImage {
    self->_harvestedAvatarImage = harvestedAvatarImage;
    return;
}

// [0x0ed7ec..0x0ed7f0]
- (id)backdropView {
    return self->_backdropView;
}

// [0x0ed7f0..0x0ed810]
- (void)setBackdropView:(id)backdropView {
    *(self + 0x108) = backdropView;
    return;
}

// [0x0ed810..0x0ed814]
- (id)topFeatherMist {
    return self->_topFeatherMist;
}

// [0x0ed814..0x0ed834]
- (void)setTopFeatherMist:(id)topFeatherMist {
    *(self + 0x110) = topFeatherMist;
    return;
}

// [0x0ed834..0x0ed838]
- (id)bottomFeatherMist {
    return self->_bottomFeatherMist;
}

// [0x0ed838..0x0ed854]
- (void)setBottomFeatherMist:(id)bottomFeatherMist {
    self->_bottomFeatherMist = bottomFeatherMist;
    return;
}

// [0x0ed854..0x0ed858]
- (id)navBar {
    return self->_navBar;
}

// [0x0ed858..0x0ed878]
- (void)setNavBar:(id)navBar {
    *(self + 0x120) = navBar;
    return;
}

// [0x0ed878..0x0ed87c]
- (id)headerView {
    return self->_headerView;
}

// [0x0ed87c..0x0ed89c]
- (void)setHeaderView:(id)headerView {
    *(self + 0x128) = headerView;
    return;
}

// [0x0ed89c..0x0ed8a0]
- (id)tabPillBar {
    return self->_tabPillBar;
}

// [0x0ed8a0..0x0ed8c0]
- (void)setTabPillBar:(id)tabPillBar {
    *(self + 0x130) = tabPillBar;
    return;
}

// [0x0ed8c0..0x0ed8c4]
- (id)lastSnapshot {
    return self->_lastSnapshot;
}

// [0x0ed8c4..0x0ed8e4]
- (void)setLastSnapshot:(id)lastSnapshot {
    *(self + 0x138) = lastSnapshot;
    return;
}

// [0x0ed8e4..0x0ed8e8]
- (BOOL)refreshScheduled {
    return self->_refreshScheduled;
}

// [0x0ed8e8..0x0ed8ec]
- (void)setRefreshScheduled:(BOOL)refreshScheduled {
    self->_refreshScheduled = refreshScheduled;
    return;
}

// [0x0ed8ec..0x0ed8f0]
- (double)lastAppliedHeaderHeight {
    return self->_lastAppliedHeaderHeight;
}

// [0x0ed8f0..0x0ed8f4]
- (void)setLastAppliedHeaderHeight:(double)lastAppliedHeaderHeight {
    self->_lastAppliedHeaderHeight = lastAppliedHeaderHeight;
    return;
}

// [0x0ed8f4..0x0ed8f8]
- (NSInteger)pendingSelectedTabIndex {
    return self->_pendingSelectedTabIndex;
}

// [0x0ed8f8..0x0ed900]
- (void)setPendingSelectedTabIndex:(NSInteger)pendingSelectedTabIndex {
    self->_pendingSelectedTabIndex = pendingSelectedTabIndex;
    return;
}

// [0x0ed900..0x0ed908]
- (double)pendingSelectedTabUntil {
    return self->_pendingSelectedTabUntil;
}

// [0x0ed908..0x0ed910]
- (void)setPendingSelectedTabUntil:(double)pendingSelectedTabUntil {
    self->_pendingSelectedTabUntil = pendingSelectedTabUntil;
    return;
}

// [0x0ed910..0x0ed914]
- (BOOL)didLogReady {
    return self->_didLogReady;
}

// [0x0ed914..0x0ed918]
- (void)setDidLogReady:(BOOL)didLogReady {
    self->_didLogReady = didLogReady;
    return;
}

// [0x0ed918..0x0ed91c]
- (BOOL)fullUserLoaded {
    return self->_fullUserLoaded;
}

// [0x0ed91c..0x0ed920]
- (void)setFullUserLoaded:(BOOL)fullUserLoaded {
    self->_fullUserLoaded = fullUserLoaded;
    return;
}

// [0x0ed920..0x0ed924]
- (BOOL)didSyncSegmentAfterLoad {
    return self->_didSyncSegmentAfterLoad;
}

// [0x0ed924..0x0ed928]
- (void)setDidSyncSegmentAfterLoad:(BOOL)didSyncSegmentAfterLoad {
    self->_didSyncSegmentAfterLoad = didSyncSegmentAfterLoad;
    return;
}

// [0x0ed928..0x0ed92c]
- (id)lastLoadedUserID {
    return self->_lastLoadedUserID;
}

// [0x0ed92c..0x0ed934]
- (void)setLastLoadedUserID:(id)lastLoadedUserID {
    self->_lastLoadedUserID = lastLoadedUserID;
    return;
}

// [0x0ed934..0x0eda00]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
