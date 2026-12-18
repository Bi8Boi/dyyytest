// ============================================================================
//  TKKSHomepageDockState.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSHomepageDockState : NSObject <UITabBarDelegate, UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x8812b8 | Instance Size: 672 bytes
//  Members   : 90 ivars, 94 properties, 240 methods, 6 helper/hook funcs
//  Pref Keys : DYInsDYskinDockOrder, DYInsDYskinDockTitleFriends, DYInsDYskinDockTitleHome, DYInsDYskinDockTitleMe, DYInsDYskinDockTitleMessage, DYInsDockCustomIconsEnabled
//  Class Refs: AWENormalModeTabBarButton, AWENormalModeTabBarGeneralPlusInnerButton, AWENormalModeTabBarItemConfigsMap, AWENormalModeTabBarPlusButton, AWETabBarSkinView, AWEUserService, CAAnimationGroup, CABasicAnimation (+46 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0d899c..0x0d89c4]
DYVal hook_or_fn_0x0d899c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setPending:0];
    r2 = [(id)*(arg0 + 0x20) sync];
    return *(arg0 + 0x20);
}

// [0x0d89c4..0x0d91a0] // Keys: DYInsDYskinDockTitleFriends, DYInsDYskinDockTitleHome, DYInsDYskinDockTitleMe, DYInsDYskinDockTitleMessage | Refs: AWENormalModeTabBarItemConfigsMap, NSCharacterSet, NSDictionary, NSMutableDictionary
DYVal hook_or_fn_0x0d89c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x30, local_0x50, local_0x70, local_0x90, local_0xb0, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    r1 = hook_or_fn_0x0d92b4(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0d89f8;
    goto label_0x0d8de4;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 dockIconPreset];
    r4 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"innerView"]];
    r5 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"viewController"]];
    r6 = [TKKSRuntime safeObjectFrom:r5 selectors:@[@"tabBarItem"]];
    r7 = [TKKSRuntime safeStringFrom:r6 selectors:@[@"title"]];
    if (!r7) goto label_0x0d8aac;
    goto label_0x0d8b04;

label_0x0d8aac: ;
    r8 = [TKKSRuntime safeStringFrom:arg0 selectors:@[@"accessibilityLabel"]];
    if (r8) goto label_0x0d8af8;
    r9 = [UIView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r9, arg0, @[@"accessibilityLabel"]);
    if (!(r10 & 1)) goto label_0x0d8af8;
    r11 = hook_or_fn_0x0dbc14(r4, 5, arg0, @[@"accessibilityLabel"]);
    goto label_0x0d8b00;
    r12 = [NSCharacterSet characterSetWithCharactersInString:@"，,。\n"];
    r13 = [(id)r8 componentsSeparatedByCharactersInSet:r12];
    r14 = [(id)r13 firstObject];
    r15 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r16 = [(id)r14 stringByTrimmingCharactersInSet:r15];
    r17 = [TKKSRuntime safeIntegerFrom:arg0 selectors:@[@"type"] defaultValue:-1];
    if (((r17 >> 63) & 1)) goto label_0x0d8c14;
    if (g_data_0x88b9a8) goto label_0x0d8bd0;
    r18 = [NSMutableDictionary dictionary];
    g_data_0x88b9a8 = r18;
    r19 = [NSNumber numberWithInteger:r17];
    r20 = [(id)g_data_0x88b9a8 objectForKeyedSubscript:r19];
    if (!r20) goto label_0x0d8c1c;
    goto label_0x0d8cc4;

label_0x0d8c14: ;
    goto label_0x0d8cd0;

label_0x0d8c1c: ;
    r21 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWENormalModeTabBarItemConfigsMap") selectors:@[@"sharedMap"]];
    r22 = DY_SDK_CALL(NSSelectorFromString, @"getTabIdWithTabBarItemType:", DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarItemConfigsMap"), @[@"sharedMap"]);
    r23 = DY_SDK_CALL(objc_opt_respondsToSelector, r21, r22, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarItemConfigsMap"), @[@"sharedMap"]);
    if (!(r23 & 1)) goto label_0x0d8ca4;
    r24 = objc_msgSend(r21, r22, r17);
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, r17, @[@"sharedMap"]);
    if (!(r26 & 1)) goto label_0x0d8cb0;
    r27 = [(id)r24 length];
    if (!r27) goto label_0x0d8cb0;
    r28 = [r16[0x9a8] setObject:r24 forKeyedSubscript:r19];
    goto label_0x0d8cb4;

label_0x0d8ca4: ;
    goto label_0x0d8cc0;

label_0x0d8cb0: ;

label_0x0d8cd0: ;
    r29 = [NSString stringWithFormat:@"%llu"];
    r30 = [0 isEqualToString:@"homepage_home"];
    if ((r30 & 1)) goto label_0x0d8d48;
    r31 = [(id)r16 hasPrefix:@"首页"];
    if ((r31 & 1)) goto label_0x0d8d48;
    r32 = [(id)r16 isEqualToString:@"返回"];
    if ((r32 & 1)) goto label_0x0d8d48;
    r33 = [(id)r16 isEqualToString:@"返回推荐"];
    if ((r33 & 1)) goto label_0x0d8d48;
    r34 = [(id)r16 isEqualToString:@"返回首页"];
    if (!r34) goto label_0x0d8e00;
    r35 = hook_or_fn_0x0dbd14(@"DYInsDYskinDockTitleHome", @"首页", @"返回首页");
    r36 = hook_or_fn_0x0dbdc4(@"home", r3, @"返回首页");

label_0x0d8db0: ;
    r37 = [(id)v0 dictionaryWithObjects:v2 forKeys:v3 count:4];

label_0x0d8dc8: ;
    if ((*stack_chk_guard) != v8) goto label_0x0d919c;
    return r37;

label_0x0d8e00: ;
    r38 = [0 isEqualToString:@"homepage_familiar"];
    if ((r38 & 1)) goto label_0x0d8e20;
    r39 = [(id)r16 hasPrefix:@"朋友"];
    if (!r39) goto label_0x0d8e90;
    r40 = hook_or_fn_0x0dbd14(@"DYInsDYskinDockTitleFriends", @"朋友", @"朋友");
    r41 = hook_or_fn_0x0dbdc4(@"friends", r3, @"朋友");
    goto label_0x0d8db0;

label_0x0d8e90: ;
    r42 = [0 isEqualToString:@"homepage_notification"];
    if ((r42 & 1)) goto label_0x0d8eb0;
    r43 = [(id)r16 hasPrefix:@"消息"];
    if (!r43) goto label_0x0d8f20;
    r44 = hook_or_fn_0x0dbd14(@"DYInsDYskinDockTitleMessage", @"消息", @"消息");
    r45 = hook_or_fn_0x0dbdc4(@"messages", r3, @"消息");
    goto label_0x0d8db0;

label_0x0d8f20: ;
    r46 = [0 isEqualToString:@"homepage_profile"];
    if ((r46 & 1)) goto label_0x0d8f50;
    r47 = [(id)r16 hasPrefix:@"我"];
    if ((r47 & 1)) goto label_0x0d8f50;
    r48 = [(id)r16 hasPrefix:@"个人主页"];
    if (!r48) goto label_0x0d8fc0;
    r49 = hook_or_fn_0x0dbd14(@"DYInsDYskinDockTitleMe", @"我", @"个人主页");
    r50 = hook_or_fn_0x0dbdc4(@"profile", r3, @"个人主页");
    goto label_0x0d8db0;

label_0x0d8fc0: ;
    r51 = [0 isEqualToString:@"homepage_mall"];
    if ((r51 & 1)) goto label_0x0d8ff0;
    r52 = [(id)r16 hasPrefix:@"商城"];
    if ((r52 & 1)) goto label_0x0d8ff0;
    r53 = [(id)r16 hasPrefix:@"购物"];
    if (!r53) goto label_0x0d9060;

label_0x0d8ff0: ;
    r54 = hook_or_fn_0x0dbdc4(@"shop", r3);
    r55 = [NSDictionary dictionaryWithObjects:&local_0xd0 forKeys:&local_0xb0 count:4];
    goto label_0x0d8dc8;

label_0x0d9060: ;
    r56 = [(id)r16 hasPrefix:@"团购"];
    if (!r56) goto label_0x0d90dc;
    r57 = [NSDictionary dictionaryWithObjects:&local_0x90 forKeys:&local_0x70 count:4];
    goto label_0x0d918c;

label_0x0d90dc: ;
    if (((r17 >> 63) & 1)) goto label_0x0d9100;
    r58 = [r49[0xb88] stringWithFormat:@"type:%ld"];
    goto label_0x0d911c;
    r59 = [@"title:" stringByAppendingString:((r57 == 0) ? @"" : r57)];

label_0x0d911c: ;
    r60 = [(id)r57 length];
    r61 = [NSDictionary dictionaryWithObjects:&local_0x50 forKeys:&local_0x30 count:4];

label_0x0d918c: ;
    goto label_0x0d8dcc;

label_0x0d919c: ;

label_0x0d89f8: ;
label_0x0d8af8: ;
label_0x0d8b00: ;
label_0x0d8b04: ;
label_0x0d8bd0: ;
label_0x0d8cb4: ;
label_0x0d8cc0: ;
label_0x0d8cc4: ;
label_0x0d8d48: ;
label_0x0d8dcc: ;
label_0x0d8de4: ;
label_0x0d8e20: ;
label_0x0d8eb0: ;
label_0x0d8f50: ;
label_0x0d9100: ;
    return (DYVal)DYVal();
}

// [0x0d91a0..0x0d92b4]
DYVal hook_or_fn_0x0d91a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [arg0[0x20] objectForKey:arg1];
    r2 = [(id)r1 objectForKeyedSubscript:@"id"];
    r3 = [arg0[0x20] objectForKey:arg2];
    r4 = [(id)r3 objectForKeyedSubscript:@"id"];
    r5 = [arg0[0x28] objectForKeyedSubscript:((r2 == 0) ? @"" : r2)];
    r6 = [arg0[0x28] objectForKeyedSubscript:((r4 == 0) ? @"" : r4)];
    r7 = [((r5 == 0) ? @(9007199261256542) : r5) compare:((r6 == 0) ? @(9007199261256542) : r6)];
    return r7;
}

// [0x0d92b4..0x0d9364] // Refs: AWENormalModeTabBarGeneralPlusInnerButton, AWENormalModeTabBarPlusButton, TKKSRuntime
DYVal hook_or_fn_0x0d92b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"innerView"]];
    if (!DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarPlusButton")) goto label_0x0d931c;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarPlusButton"), arg0, @[@"innerView"]);
    if ((r2 & 1)) goto label_0x0d9330;

label_0x0d931c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralPlusInnerButton")) goto label_0x0d9338;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralPlusInnerButton"));
    if ((r3 & 1)) goto label_0x0d9330;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralPlusInnerButton"));
    if (!(r4 & 1)) goto label_0x0d9338;

label_0x0d9330: ;
    goto label_0x0d9350;

label_0x0d9338: ;
    r5 = [TKKSRuntime safeIntegerFrom:arg0 selectors:@[@"type"] defaultValue:-1];
    return (r5 == 2);

label_0x0d9350: ;
    return (DYVal)DYVal();
}

// [0x0d9364..0x0d97d8] // Refs: TKKSConfig
DYVal hook_or_fn_0x0d9364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, r13, r14, r15, r16, r17;
    DYVal r18;
    double ftmp11 = 0.0;
    DYVal v4;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d6 = 0.0;
    if (!arg0) goto label_0x0d95fc;
    r1 = DY_SDK_CALL(CGRectGetMaxY, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0d93fc;
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, arg1, arg2, arg3);
    if (d0 >= 32) goto label_0x0d9604;

label_0x0d93fc: ;

label_0x0d940c: ;
    r4 = DY_SDK_CALL(CGRectGetMinY);
    r5 = [TKKSConfig shared];
    if ((v4 & 1)) goto label_0x0d94ac;
    r6 = [(id)r5 dockScale];
    r7 = [(id)r5 dockLengthDelta];
    r8 = [(id)r5 dockHeightDelta];

label_0x0d94ac: ;
    r9 = DY_SDK_CALL(CGRectGetMinX);
    r10 = DY_SDK_CALL(CGRectGetMaxX, r9);
    ftmp11 = (((d11 * (d13 + d0)) - ((34 + 12) + 12)) - ((34 + 12) + (d11 * (d13 + d0))));
    if (arg0 == 1) goto label_0x0d95b8;
    if (!arg3) goto label_0x0d95b8;

label_0x0d95b8: ;
    if (d15 > 36) goto label_0x0d95f4;
    if (((((d2 - d1) - d6) + -8) / -8) <= 34) goto label_0x0d965c;

label_0x0d95f4: ;
    goto label_0x0d97ac;

label_0x0d95fc: ;
    goto label_0x0d97b0;

label_0x0d9604: ;
    r12 = DY_SDK_CALL(CGRectGetMaxY);
    if (d0 <= (d11 + 4)) goto label_0x0d940c;
    r13 = DY_SDK_CALL(CGRectGetMaxY, r12);
    r14 = DY_SDK_CALL(CGRectGetMaxY, r13);
    goto label_0x0d940c;

label_0x0d965c: ;
    r15 = DY_SDK_CALL(CGRectIsEmpty);
    if (!r15) goto label_0x0d96f8;
    r16 = DY_SDK_CALL(CGRectGetMinY, r15);
    goto label_0x0d9710;
    r17 = DY_SDK_CALL(CGRectGetMidY, r16);
    r18 = DY_SDK_CALL(CGRectGetMinY, r17);
    if (!arg2) goto label_0x0d9770;
    if (0) goto label_0x0d977c;
    goto label_0x0d97a8;

label_0x0d9770: ;
    if (!0) goto label_0x0d97a8;

label_0x0d977c: ;
    if (d1 <= 0.0) goto label_0x0d97a0;
    goto label_0x0d97a8;

label_0x0d97a0: ;

label_0x0d97a8: ;

label_0x0d97b0: ;
    return 1;

label_0x0d96f8: ;
label_0x0d9710: ;
label_0x0d97ac: ;
    return (DYVal)DYVal();
}

// [0x0d97d8..0x0db6a0] // Keys: DYInsDockCustomIconsEnabled | Refs: AWETabBarSkinView, CATransaction, NSArray, NSMutableArray
DYVal hook_or_fn_0x0d97d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389;
    DYVal local_0x130, local_0x170, local_0x1b8, local_0x1f0, local_0x230, local_0x270, local_0x28, local_0x2b0, local_0x2f0, local_0x30, local_0x370, local_0x3f0;
    DYVal local_0x470, local_0x4f0, local_0x570, local_0x5f0, local_0x670, local_0x6f0, local_0x6f8, local_0x70, local_0x778, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v10, v2, v3, v4, v8, v9, w0, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x2b0 objects:&local_0x778 count:16];
    if (!r1) goto label_0x0d98cc;

label_0x0d9828: ;

label_0x0d982c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0d983c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x0d983c: ;
    r3 = [arg0[0x28] containsObject:v8[0]];
    r4 = [arg0[0x30] maskedTabs];
    if (!(r3 & 1)) goto label_0x0d9894;
    r5 = [(id)r4 containsObject:v8[0]];
    if (!r5) goto label_0x0d98b0;
    r6 = [arg0[0x30] maskedTabs];
    r7 = [(id)r6 removeObject:v8[0]];
    goto label_0x0d98a4;

label_0x0d9894: ;
    r8 = [(id)v0 addObject:v2];
    r9 = [v8[0] isHidden];
    if ((r9 & 1)) goto label_0x0d98b0;

label_0x0d98a4: ;
    r10 = [v8[0] setHidden:v2];
    if ((0 + 1) < r1) goto label_0x0d982c;
    r11 = [arg0[0x20] countByEnumeratingWithState:&local_0x2b0 objects:&local_0x778 count:16];
    if (r11) goto label_0x0d9828;
    r12 = [arg0[0x30] applied];
    if (!r12) goto label_0x0d9914;
    r13 = [arg0[0x38] backgroundColor];
    r14 = [UIColor clearColor];
    r15 = [(id)r13 isEqual:r14];
    if ((r15 & 1)) goto label_0x0d9934;

label_0x0d9914: ;
    r16 = [arg0[0x38] backgroundColor];
    r17 = [arg0[0x30] setNativeBarColor:r16];

label_0x0d9934: ;
    r18 = [arg0[0x30] setApplied:1];
    r19 = DY_SDK_CALL(CGRectGetMinY, r18, 1);
    r20 = [arg0[0x38] bounds];
    r21 = DY_SDK_CALL(CGRectGetMinY, r20, 1);
    if (d8 <= d0) goto label_0x0d9974;
    r22 = [arg0[0x38] clipsToBounds];
    if (!(r22 & 1)) goto label_0x0d9974;
    goto label_0x0d99a4;

label_0x0d9974: ;
    r23 = [arg0[0x30] ownsDockClipping];
    if (!r23) goto label_0x0d99b8;
    r24 = DY_SDK_CALL(CGRectGetMinY, r23);
    r25 = [arg0[0x38] bounds];
    r26 = DY_SDK_CALL(CGRectGetMinY, r25);
    if (d8 < d0) goto label_0x0d99b8;

label_0x0d99a4: ;
    r27 = [arg0[0x38] setClipsToBounds:v2];
    r28 = [arg0[0x30] setOwnsDockClipping:0];

label_0x0d99b8: ;
    r29 = [arg0[0x38] backgroundColor];
    r30 = [UIColor clearColor];
    r31 = [(id)r29 isEqual:r30];
    if ((r31 & 1)) goto label_0x0d9a0c;
    r32 = [UIColor clearColor];
    r33 = [arg0[0x38] setBackgroundColor:r32];

label_0x0d9a0c: ;
    r34 = DY_SDK_CALL(objc_getAssociatedObject, arg0[0x38], g_data_0x88b380);
    r35 = [(id)r34 setHidden:1];
    r36 = [@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] countByEnumeratingWithState:&local_0x270 objects:&local_0x6f8 count:16];
    if (!r36) goto label_0x0d9b90;

label_0x0d9a68: ;

label_0x0d9a6c: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x0d9a7c;
    r37 = DY_SDK_CALL(objc_enumerationMutation, @[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]);

label_0x0d9a7c: ;
    r38 = [NSArray arrayWithObjects:&local_0x6f0 count:1];
    r39 = [TKKSRuntime safeObjectFrom:arg0[0x38] selectors:r38];
    r40 = [UIView class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40, arg0[0x38], r38);
    if (!(r41 & 1)) goto label_0x0d9b70;
    r42 = [(id)r39 isDescendantOfView:arg0[0x38]];
    if (!r42) goto label_0x0d9b70;
    r43 = [arg0[0x30] backgroundHidden];
    r44 = [(id)r43 objectForKey:r39];
    if (!r44) goto label_0x0d9b1c;
    r45 = [(id)r39 isHidden];
    if (!(r45 & 1)) goto label_0x0d9b20;
    goto label_0x0d9b60;

label_0x0d9b20: ;
    r46 = [arg0[0x30] backgroundHidden];
    r47 = [(id)r39 isHidden];
    r48 = [NSNumber numberWithBool:r47];
    r49 = [(id)r46 setObject:r48 forKey:r39];
    r50 = [(id)r39 isHidden];
    if ((r50 & 1)) goto label_0x0d9b70;
    r51 = [(id)r39 setHidden:1];
    if ((0 + 1) < r36) goto label_0x0d9a6c;
    r52 = [@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] countByEnumeratingWithState:&local_0x270 objects:&local_0x6f8 count:16];
    if (r52) goto label_0x0d9a68;

label_0x0d9b90: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWETabBarSkinView")) goto label_0x0d9d90;
    r53 = [arg0[0x38] subviews];
    r54 = [NSMutableArray arrayWithArray:r53];
    r55 = [(id)r54 count];
    if (!r55) goto label_0x0d9d8c;
    if (0 hi 63) goto label_0x0d9d8c;
    r56 = [(id)r54 firstObject];
    r57 = [(id)r54 removeObjectAtIndex:0];
    r58 = [arg0[0x30] dockPresentation];
    if (r56 == r58) goto label_0x0d9d18;
    r59 = [arg0[0x30] systemDock];
    if (r56 == r59) goto label_0x0d9c9c;
    r60 = [arg0[0x30] navigation];
    if (r56 == r60) goto label_0x0d9d1c;
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, r56, DY_SDK_CALL(NSClassFromString, @"AWETabBarSkinView"), 0);
    if (!(r61 & 1)) goto label_0x0d9ca4;
    r62 = [arg0[0x30] backgroundHidden];
    r63 = [(id)r62 objectForKey:r56];
    if (!r63) goto label_0x0d9d28;
    r64 = [(id)r56 isHidden];
    if (!(r64 & 1)) goto label_0x0d9d2c;
    goto label_0x0d9d6c;
    goto label_0x0d9d18;

label_0x0d9ca4: ;
    r65 = [(id)r56 subviews];
    r66 = [(id)r65 countByEnumeratingWithState:&local_0x230 objects:&local_0x670 count:16];
    if (!r66) goto label_0x0d9d18;

label_0x0d9ce0: ;

label_0x0d9ce4: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x0d9cf4;
    r67 = DY_SDK_CALL(objc_enumerationMutation, r65);

label_0x0d9cf4: ;
    r68 = [(id)r54 addObject:v8[0]];
    if ((0 + 1) < r66) goto label_0x0d9ce4;
    r69 = [(id)r65 countByEnumeratingWithState:&local_0x230 objects:&local_0x670 count:16];
    if (r69) goto label_0x0d9ce0;

label_0x0d9d1c: ;
    goto label_0x0d9bdc;

label_0x0d9d2c: ;
    r70 = [arg0[0x30] backgroundHidden];
    r71 = [(id)r56 isHidden];
    r72 = [NSNumber numberWithBool:r71];
    r73 = [(id)r70 setObject:r72 forKey:r56];
    r74 = [(id)r56 isHidden];
    if ((r74 & 1)) goto label_0x0d9d78;
    r75 = [(id)r56 setHidden:1];
    r76 = [(id)r56 alpha];
    if (d0 <= d8) goto label_0x0d9d1c;
    r77 = [(id)r56 setAlpha:0.0];
    goto label_0x0d9d1c;

label_0x0d9d90: ;
    r78 = [(id)v0 preparePlatesInBar:v2];
    r79 = [arg0[0x30] setLastDockFloorY:v2];
    r80 = [arg0[0x40] boolValue];
    r81 = [arg0[0x30] setLastDockLightMode:r80];
    r82 = [arg0[0x30] setNativeProfileButton:0];
    r83 = [arg0[0x20] countByEnumeratingWithState:&local_0x1f0 objects:&local_0x5f0 count:16];
    if (!r83) goto label_0x0d9e74;

label_0x0d9df0: ;

label_0x0d9df4: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x0d9e04;
    r84 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x0d9e04: ;
    r85 = [arg0[0x48] objectForKey:v8[0]];
    r86 = [(id)r85 objectForKeyedSubscript:@"id"];
    r87 = [(id)r86 isEqualToString:@"profile"];
    if (r87) goto label_0x0d9e64;
    if ((0 + 1) < r83) goto label_0x0d9df4;
    r88 = [arg0[0x20] countByEnumeratingWithState:&local_0x1f0 objects:&local_0x5f0 count:16];
    if (r88) goto label_0x0d9df0;
    goto label_0x0d9e74;

label_0x0d9e64: ;
    r89 = [arg0[0x30] setNativeProfileButton:v8[0]];
    r90 = [arg0[0x50] dockFabSide];
    r91 = [arg0[0x50] dockFabMode];
    if (arg0[0xf0] != 1) goto label_0x0d9f50;
    if ((arg0[0xf1] & 1)) goto label_0x0d9f10;
    if (r91 == 3) goto label_0x0d9f10;
    r92 = DY_SDK_CALL(CGRectGetHeight, r91, v8[0]);
    r93 = DY_SDK_CALL(CGRectGetWidth, r92, v8[0]);
    r94 = [arg0[0x38] bounds];
    r95 = DY_SDK_CALL(CGRectGetWidth, r94, v8[0]);
    if (r90 != 1) goto label_0x0d9f58;
    *(arg0[0x70][0x8] + 0x20) = ((d8 + (((d0 + 10) - (d8 + (d0 + 10))) * 0.5)) + 10);
    goto label_0x0d9f78;

label_0x0d9f10: ;
    if (r91 != 3) goto label_0x0d9f50;
    r96 = [arg0[0x38] bounds];
    r97 = DY_SDK_CALL(CGRectGetWidth, r96);
    r98 = DY_SDK_CALL(CGRectGetWidth, r97);
    *(arg0[0x70][0x8] + 0x20) = ((d8 - d0) * 0.5);
    goto label_0x0d9f7c;

label_0x0d9f50: ;
    goto label_0x0d9f7c;
    *(arg0[0x70][0x8] + 0x20) = d0;
    r99 = [arg0[0x40] boolValue];
    r100 = hook_or_fn_0x0db78c(r99);
    r101 = [UIView performWithoutAnimation:&local_0x1b8];
    r102 = [arg0[0x30] navigation];
    r103 = [(id)r102 frame];
    r104 = DY_SDK_CALL(CGRectEqualToRect, r103, &local_0x1b8);
    if ((r104 & 1)) goto label_0x0da014;
    r105 = [arg0[0x30] navigation];
    r106 = [(id)r105 setFrame:CGRectMake(((d9 + d0) + d10), 1.60807e-314, d2, d3)];

label_0x0da014: ;
    r107 = DY_SDK_CALL(CGRectGetHeight);
    r108 = [arg0[0x30] navigation];
    r109 = [(id)r108 setCornerRadius:d0];
    if (!1) goto label_0x0da048;
    goto label_0x0da04c;

label_0x0da048: ;

label_0x0da04c: ;
    r110 = [arg0[0x30] setNativePublishButton:v2];
    r111 = [arg0[0x30] useFallbackForPresentation];
    if ((r111 & 1)) goto label_0x0da0dc;
    if ((arg0[0xf1] & 1)) goto label_0x0da0dc;
    if (!arg0[0x58]) goto label_0x0da07c;
    if (arg0[0xf0] != 1) goto label_0x0da0dc;

label_0x0da07c: ;
    r112 = [(id)v0 boolValue];
    r113 = [arg0[0x50] dockShowsTitles];
    r114 = [arg0[0x30] prepareSystemDock:arg0[0x60] choices:r85 frame:arg0[0xb8] compactFrame:r112 spacing:r113 light:arg0[0xf2] showsTitles:arg0[0x70] hasAvatar:v9];
    goto label_0x0da0e0;

label_0x0da0dc: ;

label_0x0da0e0: ;
    *(arg0[0x80][0x8] + 0x18) = w0;
    if ((arg0[0x80][0x8][0x18] & 1)) goto label_0x0da1ac;
    r115 = [arg0[0x30] useFallbackForPresentation];
    if ((r115 & 1)) goto label_0x0da1ac;
    if ((arg0[0xf1] & 1)) goto label_0x0da1ac;
    r116 = [arg0[0x30] chatCover];
    if (r116) goto label_0x0da148;
    r117 = [arg0[0x30] sidebarCover];
    if (r117) goto label_0x0da148;
    r118 = [arg0[0x30] presentationAwaitingFrame];
    if (!r118) goto label_0x0da1ac;

label_0x0da148: ;
    r119 = [arg0[0x30] systemDock];
    r120 = [(id)r119 activePlatter];
    r121 = [arg0[0x30] systemDock];
    r122 = [(id)r120 isDescendantOfView:r121];
    if (!r116) goto label_0x0db68c;
    if (!r122) goto label_0x0da1ac;

label_0x0da1a4: ;
    *(arg0[0x80][0x8] + 0x18) = 1;
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0da1bc;
    goto label_0x0da1c8;

label_0x0da1bc: ;
    r123 = [arg0[0x30] deactivateSystemDock];

label_0x0da1c8: ;
    if (1 != 1) goto label_0x0da384;
    r124 = [arg0[0x30] systemDock];
    r125 = [(id)r124 activePlatter];
    if (!r125) goto label_0x0da380;
    r126 = [arg0[0x30] systemDock];
    r127 = [(id)r126 activePlatter];
    r128 = [arg0[0x30] systemDock];
    r129 = [(id)r128 activePlatter];
    r130 = [(id)r129 bounds];
    r131 = [(id)r127 convertRect:arg0[0x38] toView:v3];
    r132 = DY_SDK_CALL(CGRectGetWidth, r126, arg0[0x38]);
    r133 = DY_SDK_CALL(CGRectGetHeight, r132, arg0[0x38]);
    if (d12 <= 80) goto label_0x0da480;
    r134 = DY_SDK_CALL(CGRectGetHeight, r133, arg0[0x38]);
    r135 = [arg0[0x38] bounds];
    r136 = DY_SDK_CALL(CGRectGetWidth, r135, arg0[0x38]);
    r137 = DY_SDK_CALL(CGRectGetMidX, r136, arg0[0x38]);
    if (((d15 + d14) + 10) <= 0.5) goto label_0x0da348;
    r138 = [arg0[0x30] systemDock];
    r139 = [(id)r138 center];
    r140 = [arg0[0x30] systemDock];
    r141 = [(id)r140 setCenter:arg0[0x38]];

label_0x0da348: ;
    r142 = DY_SDK_CALL(CGRectGetMidY);
    goto label_0x0da480;

label_0x0da384: ;
    if (!(v8 & 1)) goto label_0x0da480;
    if (r91 != 3) goto label_0x0da480;
    r143 = [arg0[0x30] systemDock];
    r144 = [(id)r143 activePlatter];
    if (!r144) goto label_0x0da480;
    r145 = [arg0[0x30] systemDock];
    r146 = [(id)r145 activePlatter];
    r147 = [arg0[0x30] systemDock];
    r148 = [(id)r147 activePlatter];
    r149 = [(id)r148 bounds];
    r150 = [(id)r146 convertRect:arg0[0x38] toView:v3];
    r151 = [arg0[0x38] bounds];
    r152 = DY_SDK_CALL(CGRectGetMidX, r151, arg0[0x38]);
    r153 = DY_SDK_CALL(CGRectGetMidX, r152, arg0[0x38]);
    if (d1 <= 0.5) goto label_0x0da480;
    r154 = [arg0[0x30] systemDock];
    r155 = [(id)r154 center];
    r156 = [arg0[0x30] systemDock];
    r157 = [(id)r156 setCenter:arg0[0x38]];

label_0x0da480: ;
    if (!1) goto label_0x0da4f8;
    r158 = [arg0[0x30] publish];
    r159 = [(id)r158 frame];
    r160 = DY_SDK_CALL(CGRectEqualToRect, r159);
    if ((r160 & 1)) goto label_0x0da4d4;
    r161 = [arg0[0x30] publish];
    r162 = [(id)r161 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0da4d4: ;
    r163 = DY_SDK_CALL(CGRectGetHeight);
    r164 = [arg0[0x30] publish];
    r165 = [(id)r164 setCornerRadius:d0];
    r166 = [arg0[0x30] tabIcons];
    r167 = [(id)r166 objectEnumerator];
    r168 = [(id)r167 countByEnumeratingWithState:&local_0x170 objects:&local_0x570 count:16];
    if (!r168) goto label_0x0da578;

label_0x0da53c: ;

label_0x0da540: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x0da550;
    r169 = DY_SDK_CALL(objc_enumerationMutation, r167);

label_0x0da550: ;
    r170 = [v8[0] restoreIcon];
    if ((0 + 1) < r168) goto label_0x0da540;
    r171 = [(id)r167 countByEnumeratingWithState:&local_0x170 objects:&local_0x570 count:16];
    if (r171) goto label_0x0da53c;
    r172 = [arg0[0x30] tabIcons];
    r173 = [(id)r172 removeAllObjects];
    r174 = [arg0[0x30] systemOriginalMasks];
    r175 = [(id)r174 keyEnumerator];
    r176 = [(id)r175 allObjects];
    r177 = [(id)r176 countByEnumeratingWithState:&local_0x130 objects:&local_0x4f0 count:16];
    if (!r177) goto label_0x0da690;

label_0x0da5fc: ;

label_0x0da600: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x0da610;
    r178 = DY_SDK_CALL(objc_enumerationMutation, r176);

label_0x0da610: ;
    if (arg0[0xf1] != 1) goto label_0x0da62c;
    goto label_0x0da644;
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0da640;
    goto label_0x0da644;

label_0x0da640: ;
    r179 = [arg0[0x68] containsObject:v8[0]];
    if ((r179 & 1)) goto label_0x0da668;
    if (!((r91 != 3) ? 1 : (0 + 1))) goto label_0x0da65c;
    if (v8[0] == arg0[0x58]) goto label_0x0da668;

label_0x0da65c: ;
    r180 = [arg0[0x30] restoreSystemTabMaskForButton:v8[0]];
    if ((0 + 1) < r177) goto label_0x0da600;
    r181 = [(id)r176 countByEnumeratingWithState:&local_0x130 objects:&local_0x4f0 count:16];
    if (r181) goto label_0x0da5fc;
    if (((r91 != 3) ? 1 : (0 + 1))) goto label_0x0da6a4;
    goto label_0x0da6b4;

label_0x0da690: ;
    if (!(((v8[0] != 3) ? 1 : (0 + 1)) & 1)) goto label_0x0da6b4;

label_0x0da6a4: ;
    if (!arg0[0x58]) goto label_0x0da6b4;
    r182 = [arg0[0x30] maskNativeDockButton:arg0[0x58]];

label_0x0da6b4: ;
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0da6e0;
    goto label_0x0da6e8;

label_0x0da6e0: ;
    if (!w8) goto label_0x0da778;

label_0x0da6e8: ;
    r183 = [arg0[v8] countByEnumeratingWithState:&local_0xf0 objects:&local_0x470 count:16];
    if (!r183) goto label_0x0da7dc;

label_0x0da718: ;

label_0x0da71c: ;
    if ((*v8) == (*v8)) goto label_0x0da72c;
    r184 = DY_SDK_CALL(objc_enumerationMutation, arg0[v8]);

label_0x0da72c: ;
    r185 = [arg0[0x30] maskNativeDockButton:v8[0]];
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0da758;
    r186 = [arg0[0x30] syncSystemBadgeForButton:v8[0]];
    if ((0 + 1) < r183) goto label_0x0da71c;
    r187 = [arg0[v8] countByEnumeratingWithState:&local_0xf0 objects:&local_0x470 count:16];
    if (r187) goto label_0x0da718;
    goto label_0x0da7dc;
    r188 = [arg0[0x68] countByEnumeratingWithState:&local_0xb0 objects:&local_0x3f0 count:16];
    if (!r188) goto label_0x0da7dc;

label_0x0da7a0: ;
    if ((*v8) == (*&local_0xb0)) goto label_0x0da7b0;
    r189 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x68]);

label_0x0da7b0: ;
    r190 = [arg0[0x30] maskNativeDockButton:v8[0]];
    if ((0 + 1) < r188) goto label_0x0da7a4;
    r191 = [arg0[0x68] countByEnumeratingWithState:&local_0xb0 objects:&local_0x3f0 count:16];
    if (r191) goto label_0x0da7a0;
    r192 = [arg0[0x30] appliedFrames];
    r193 = [(id)r192 keyEnumerator];
    r194 = [(id)r193 allObjects];
    r195 = [(id)r194 countByEnumeratingWithState:&local_0x70 objects:&local_0x370 count:16];
    if (!r195) goto label_0x0da870;

label_0x0da834: ;
    if ((*v8) == (*v8)) goto label_0x0da844;
    r196 = DY_SDK_CALL(objc_enumerationMutation, r194);

label_0x0da844: ;
    r197 = [arg0[0x30] restoreNativeDockFrameForButton:v8[0]];
    if ((0 + 1) < r195) goto label_0x0da838;
    r198 = [(id)r194 countByEnumeratingWithState:&local_0x70 objects:&local_0x370 count:16];
    if (r198) goto label_0x0da834;
    r199 = [arg0[0x30] idleCollapsed];
    if ((arg0[0x80][0x8][0x18] & 1)) goto label_0x0da894;
    if (!(arg0[0xf1] & 1)) goto label_0x0da8e8;

label_0x0da894: ;
    r200 = [(id)v0 dockShowsTitles];
    r201 = [arg0[0x40] boolValue];
    r202 = [arg0[0x30] updateFallbackProxyTabs:r198 choices:(0 + 1) navigationFrame:(0 + 1) layoutCount:(0 + 1) slotOffset:9223372036854775807 selectedIdx:r200 showsTitles:1 light:v9 hidden:v10];
    goto label_0x0dab4c;

label_0x0da8e8: ;
    r203 = [arg0[0x68] count];
    r204 = [NSMutableArray arrayWithCapacity:r203];
    r205 = [arg0[0x68] countByEnumeratingWithState:&local_0x30 objects:&local_0x2f0 count:16];
    if (!r205) goto label_0x0da984;

label_0x0da930: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0da940;
    r206 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x68]);

label_0x0da940: ;
    r207 = [arg0[0x48] objectForKey:v8[0]];
    r208 = [(id)r204 addObject:((r207 == 0) ? NSDictionary0__struct : r207)];
    if ((0 + 1) < r205) goto label_0x0da934;
    r209 = [arg0[0x68] countByEnumeratingWithState:&local_0x30 objects:&local_0x2f0 count:16];
    if (r209) goto label_0x0da930;
    r210 = [arg0[0x30] lastFallbackTapButton];
    if (!r210) goto label_0x0daa10;
    r211 = DY_SDK_CALL(CACurrentMediaTime, r210, &local_0x30, &local_0x2f0);
    r212 = [arg0[0x30] lastFallbackTapTime];
    if ((d8 - d0) <= 0.85) goto label_0x0daa10;
    r213 = [arg0[0x30] lastFallbackTapButton];
    r214 = [arg0[0x68] containsObject:r213];
    if (!(r214 & 1)) goto label_0x0daa14;
    r215 = [arg0[0x30] lastFallbackTapButton];
    r216 = [arg0[0x68] indexOfObjectIdenticalTo:r215];
    goto label_0x0daa6c;

label_0x0daa14: ;
    r217 = [arg0[0x30] tabController];
    r218 = [arg0[0x30] selectedNativeButton];
    r219 = [arg0[0x30] lastSyncedChoiceID];
    r220 = hook_or_fn_0x0db9ac(arg0[0x68], r204, r217, r218);
    if (r220 == 9223372036854775807) goto label_0x0daaf4;
    r221 = [(id)r204 count];
    if (r220 >= r221) goto label_0x0daaf4;
    r222 = [(id)r204 objectAtIndexedSubscript:r220];
    r223 = [(id)r222 objectForKeyedSubscript:@"id"];
    r224 = [(id)r223 length];
    if (!r224) goto label_0x0daaf4;
    r225 = [(id)r204 objectAtIndexedSubscript:r220];
    r226 = [(id)r225 objectForKeyedSubscript:@"id"];
    r227 = [arg0[0x30] setLastSyncedChoiceID:r226];

label_0x0daaf4: ;
    r228 = [(id)v0 dockShowsTitles];
    r229 = [arg0[0x40] boolValue];
    r230 = [arg0[0x30] updateFallbackProxyTabs:r226 choices:r121 navigationFrame:r224 layoutCount:CGRectNull slotOffset:r220 selectedIdx:r228 showsTitles:v8 light:v9 hidden:v10];

label_0x0dab4c: ;
    r231 = [arg0[0x30] publish];
    r232 = [(id)r231 setHidden:v2];
    r233 = [arg0[0x30] publishControl];
    r234 = [(id)r233 setHidden:v2];
    if ((v8[0x8] & 1)) goto label_0x0db1a0;
    r235 = DY_SDK_CALL(CGRectGetWidth, r233);
    r236 = DY_SDK_CALL(CGRectGetHeight, r235);
    r237 = [arg0[0x30] publish];
    r238 = [(id)r237 setCornerRadius:d0];
    r239 = [arg0[0x30] publish];
    r240 = [(id)r239 contentView];
    r241 = [(id)r240 bounds];
    r242 = [arg0[0x30] publishControl];
    r243 = [(id)r242 setFrame:CGRectMake(d0, 0.5, d2, d3)];
    r244 = [arg0[0x30] publishControl];
    r245 = [(id)r244 gestureRecognizers];
    r246 = [(id)r245 firstObject];
    r247 = [arg0[0x50] dockFabMode];
    if (!r247) goto label_0x0dac68;
    goto label_0x0dac80;

label_0x0dac68: ;
    r248 = [TKKSRuntime safeBoolFrom:arg0[0x58] selectors:@[@"canHandleLongPress"] defaultValue:0];
    r249 = [(id)r246 setEnabled:r248];
    r250 = NSUserDefaults.standardUserDefaults;
    r251 = [(id)r250 boolForKey:@"DYInsDockCustomIconsEnabled"];
    if (!r251) goto label_0x0dadc4;
    r252 = hook_or_fn_0x492c50(@"dock_fab", @"DYInsDockCustomIconsEnabled", @[@"canHandleLongPress"]);
    if (!r252) goto label_0x0dadc4;
    r253 = [arg0[0x30] publishAvatarView];
    r254 = [(id)r253 setHidden:1];
    r255 = [arg0[0x30] plusGlyph];
    r256 = [(id)r255 setHidden:0];
    r257 = [arg0[0x30] plusGlyph];
    r258 = [(id)r257 setContentMode:1];
    r259 = [(id)r252 imageWithRenderingMode:1];
    r260 = [arg0[0x30] plusGlyph];
    r261 = [(id)r260 setImage:r259];
    r262 = [arg0[0x30] plusGlyph];
    r263 = [(id)r262 setAccessibilityIdentifier:@"__custom_fab__"];
    r264 = [arg0[0x30] plusGlyph];
    r265 = [(id)r264 setFrame:CGRectMake((d1 - d8), d1, 0.5, 28)];
    goto label_0x0db0d8;
    r266 = [arg0[0x50] dockFabMode];
    if (r266 != 1) goto label_0x0dae94;
    r267 = [arg0[0x30] plusGlyph];
    r268 = [(id)r267 setHidden:1];
    r269 = [arg0[0x30] publishAvatarView];
    r270 = [(id)r269 setHidden:0];
    r271 = DY_SDK_CALL(CGRectInset, r269, 0, @[@"canHandleLongPress"]);
    r272 = [arg0[0x30] publishAvatarView];
    r273 = [(id)r272 setFrame:CGRectMake((d1 - d8), d1, 0.5, 28)];
    r274 = DY_SDK_CALL(CGRectGetWidth, r272, 0, @[@"canHandleLongPress"]);
    r275 = [arg0[0x30] publishAvatarView];
    r276 = [(id)r275 layer];
    r277 = [(id)r276 setCornerRadius:(d1 - d8)];
    r278 = [arg0[0x40] boolValue];
    if (!r278) goto label_0x0db038;
    goto label_0x0db044;

label_0x0dae94: ;
    r279 = [(id)v0 publishAvatarView];
    r280 = [(id)r279 setHidden:1];
    r281 = [arg0[0x30] plusGlyph];
    r282 = [(id)r281 setHidden:0];
    r283 = [arg0[0x30] plusGlyph];
    r284 = [(id)r283 setContentMode:4];
    r285 = [arg0[0x50] dockFabMode];
    r286 = [arg0[0x30] plusGlyph];
    r287 = [(id)r286 accessibilityIdentifier];
    r288 = [(id)r287 isEqualToString:((r285 == 2) ? @"magnifyingglass" : @"plus")];
    if ((r288 & 1)) goto label_0x0dafdc;
    r289 = [arg0[0x50] dockFabMode];
    r290 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r291 = [UIImage systemImageNamed:((r285 == 2) ? @"magnifyingglass" : @"plus") withConfiguration:r290];
    r292 = [(id)r291 imageWithRenderingMode:2];
    r293 = [arg0[0x30] plusGlyph];
    r294 = [(id)r293 setImage:r292];
    r295 = [arg0[0x30] plusGlyph];
    r296 = [(id)r295 setAccessibilityIdentifier:((r285 == 2) ? @"magnifyingglass" : @"plus")];

label_0x0dafdc: ;
    r297 = [CATransaction begin];
    r298 = [CATransaction setDisableActions:1];
    r299 = [arg0[0x30] plusGlyph];
    r300 = [(id)r299 setFrame:CGRectMake(d0, d1, d2, d3)];
    r301 = [arg0[0x40] boolValue];
    if (!r301) goto label_0x0db0e0;
    r302 = [UIColor blackColor];
    goto label_0x0db0ec;

label_0x0db038: ;

label_0x0db044: ;
    r303 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r304 = [(id)r303 CGColor];
    r305 = [arg0[0x30] publishAvatarView];
    r306 = [(id)r305 layer];
    r307 = [(id)r306 setBorderColor:r304];
    r308 = [arg0[0x30] publishAvatarURL];
    r309 = [arg0[0x30] publishAvatarView];
    r310 = [arg0[0x30] loadLoginAvatarIntoImageView:r309 urlCache:&local_0x28];
    r311 = [arg0[0x30] setPublishAvatarURL:r308];

label_0x0db0d8: ;
    goto label_0x0db124;

label_0x0db0e0: ;
    r312 = [(id)v0 whiteColor];

label_0x0db0ec: ;
    r313 = [arg0[0x30] plusGlyph];
    r314 = [(id)r313 setTintColor:v0];
    r315 = [CATransaction commit];

label_0x0db124: ;
    r316 = [arg0[0x30] publish];
    r317 = [(id)r316 contentView];
    r318 = [arg0[0x30] publishControl];
    r319 = [(id)r317 bringSubviewToFront:r318];
    r320 = [arg0[0x30] dockPresentation];
    r321 = [arg0[0x30] publish];
    r322 = [(id)r320 bringSubviewToFront:r321];
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0db1b0;
    goto label_0x0db1b8;

label_0x0db1b0: ;

label_0x0db1b8: ;
    r323 = [arg0[0x30] navigation];
    r324 = [(id)r323 setHidden:v2];
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0db1fc;
    r325 = [arg0[0x30] systemDock];
    r326 = [(id)r325 setHidden:r199];

label_0x0db1fc: ;
    r327 = [arg0[0x30] idleCollapseBtn];
    if (!r327) goto label_0x0db29c;
    r328 = [arg0[0x30] idleCollapseBtn];
    r329 = [(id)r328 setHidden:r327];
    if ((r327 & 1)) goto label_0x0db29c;
    r330 = [(id)r328 idleCollapsePillFrameInBar:r327];
    r331 = [arg0[0x30] idleCollapseBtn];
    r332 = [(id)r331 setFrame:CGRectMake(d0, d1, d2, d3)];
    r333 = [arg0[0x40] boolValue];
    r334 = [arg0[0x30] updateIdleCollapsePillAppearance:r333];
    r335 = [arg0[0x30] dockPresentation];
    r336 = [arg0[0x30] idleCollapseBtn];
    r337 = [(id)r335 bringSubviewToFront:r336];

label_0x0db29c: ;
    r338 = [arg0[0x30] syncIdleGyroMonitoring];
    r339 = [arg0[0x50] dockAutoCollapseSeconds];
    if (r339 < 1) goto label_0x0db2e0;
    r340 = [arg0[0x30] idleCollapsed];
    if ((r340 & 1)) goto label_0x0db2e0;
    r341 = [arg0[0x30] idleShrinkTimer];
    if (r341) goto label_0x0db2e0;
    r342 = [arg0[0x30] resetIdleShrinkTimer];
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0db354;
    r343 = [arg0[0x30] systemDock];
    r344 = [(id)r343 activePlatter];
    r345 = [arg0[0x30] systemDock];
    r346 = [(id)r345 activePlatter];
    r347 = [(id)r346 bounds];
    r348 = [(id)r344 convertRect:arg0[0x38] toView:v3];
    goto label_0x0db360;

label_0x0db360: ;
    r349 = [arg0[0x30] avatarControl];
    r350 = [(id)r349 setHidden:v2];
    r351 = [arg0[0x30] avatarControl];
    r352 = [(id)r351 isHidden];
    if (!r352) goto label_0x0db3b4;
    r353 = [arg0[0x30] avatarGlass];
    r354 = [(id)r353 setHidden:1];
    goto label_0x0db468;
    if (arg0[0xf3] != 1) goto label_0x0db3e0;
    if ((arg0[0xf1] & 1)) goto label_0x0db450;
    goto label_0x0db450;

label_0x0db3e0: ;
    if ((v8 & 1)) goto label_0x0db450;
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0db41c;
    r355 = [arg0[0x30] systemDock];
    r356 = [(id)r355 items];
    r357 = [(id)r356 count];
    goto label_0x0db420;

label_0x0db41c: ;
    r358 = DY_SDK_CALL(CGRectGetWidth);
    r359 = DY_SDK_CALL(CGRectGetMinX, r358);
    r360 = DY_SDK_CALL(CGRectGetMinY, r359);
    r361 = DY_SDK_CALL(CGRectGetHeight, r360);

label_0x0db450: ;
    r362 = [arg0[0x40] boolValue];
    r363 = [arg0[0x30] updateDockAvatarInFrame:r362 light:v3];

label_0x0db468: ;
    r364 = [arg0[0x50] homeDockGlowEnabled];
    r365 = [arg0[0x30] dockPresentation];
    r366 = [arg0[0x40] boolValue];
    r367 = [arg0[0x30] syncGroupRimInBar:r365 frame:r366 light:v4];
    if (!r364) goto label_0x0db4c0;
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0db4c0;
    goto label_0x0db4c4;

label_0x0db4c0: ;

label_0x0db4c4: ;
    r368 = [arg0[0x30] systemRim];
    r369 = [(id)r368 glowEnabled];
    if (!(0 & 1)) goto label_0x0db520;
    if (!r369) goto label_0x0db520;
    r370 = [arg0[0x30] systemRim];
    r371 = [(id)r370 lightBackdrop];
    r372 = [arg0[0x40] boolValue];
    if (r371 != r372) goto label_0x0db530;
    goto label_0x0db564;

label_0x0db520: ;
    if (r370 == r371) goto label_0x0db564;

label_0x0db530: ;
    r373 = [arg0[0x30] systemRim];
    r374 = [arg0[0x40] boolValue];
    r375 = [(id)r373 syncWithEnabled:v2 speed:r374 lightBackdrop:v4];

label_0x0db564: ;
    if (!r364) goto label_0x0db570;
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0db578;

label_0x0db570: ;
    goto label_0x0db57c;

label_0x0db57c: ;
    r376 = [arg0[0x30] navigation];
    r377 = [(id)r376 setOrbitalRimEnabled:v2];
    if (1 != 1) goto label_0x0db5a8;
    goto label_0x0db5ac;

label_0x0db5a8: ;

label_0x0db5ac: ;
    r378 = [arg0[0x30] publish];
    r379 = [(id)r378 setOrbitalRimEnabled:v2];
    r380 = [arg0[0x30] avatarControl];
    r381 = [(id)r380 isHidden];
    if ((r381 & 1)) goto label_0x0db610;
    r382 = [arg0[0x30] dockPresentation];
    r383 = [arg0[0x30] avatarControl];
    r384 = [(id)r382 bringSubviewToFront:r383];

label_0x0db610: ;
    r385 = [arg0[0x38] subviews];
    r386 = [(id)r385 lastObject];
    r387 = [arg0[0x30] dockPresentation];
    if (r386 == r387) goto label_0x0db674;
    r388 = [(id)r385 dockPresentation];
    r389 = [(id)r385 bringSubviewToFront:r388];
    if ((*stack_chk_guard) != v8) goto label_0x0db69c;
    return r34;
    if ((r372 & 1)) goto label_0x0da1a4;
    goto label_0x0da1ac;

label_0x0db69c: ;

label_0x0d98b0: ;
label_0x0d98cc: ;
label_0x0d9b1c: ;
label_0x0d9b60: ;
label_0x0d9b70: ;
label_0x0d9bdc: ;
label_0x0d9c9c: ;
label_0x0d9d18: ;
label_0x0d9d28: ;
label_0x0d9d6c: ;
label_0x0d9d78: ;
label_0x0d9d8c: ;
label_0x0d9e74: ;
label_0x0d9f58: ;
label_0x0d9f78: ;
label_0x0d9f7c: ;
label_0x0da1ac: ;
label_0x0da380: ;
label_0x0da4f8: ;
label_0x0da578: ;
label_0x0da62c: ;
label_0x0da644: ;
label_0x0da668: ;
label_0x0da758: ;
label_0x0da778: ;
label_0x0da7a4: ;
label_0x0da7dc: ;
label_0x0da838: ;
label_0x0da870: ;
label_0x0da934: ;
label_0x0da984: ;
label_0x0daa10: ;
label_0x0daa6c: ;
label_0x0dac80: ;
label_0x0dadc4: ;
label_0x0db1a0: ;
label_0x0db2e0: ;
label_0x0db354: ;
label_0x0db3b4: ;
label_0x0db420: ;
label_0x0db578: ;
label_0x0db674: ;
label_0x0db68c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSHomepageDockState

@implementation TKKSHomepageDockState

// [0x0ce734..0x0ce8b4]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [super init];
    if (!r1) goto label_0x0ce8a4;
    r2 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x210) = r2;
    r3 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x218) = r3;
    r4 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x220) = r4;
    r5 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0x228) = r5;
    r6 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x230) = r6;
    r7 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x138) = r7;
    r8 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x140) = r8;
    r9 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x200) = r9;
    r10 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0xd8) = r10;
    *(r1 + 0x58) = 9223372036854775807;
    r11 = NSNotificationCenter.defaultCenter;
    r12 = [(id)r11 addObserver:r1 selector:@selector(homeDockSettingsChanged:) name:@"TKKSConfigDidChangeNotification" object:0];
    return r1;

label_0x0ce8a4: ;
    return (id)DYVal();
}

// [0x0ce8b4..0x0ce938]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self idleShrinkTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setIdleShrinkTimer:0];
    r4 = [self idleMotionManager];
    r5 = [(id)r4 stopDeviceMotionUpdates];
    r6 = [self setIdleMotionManager:0];
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 removeObserver:self];
    r9 = [super dealloc];
    return;
}

// [0x0ce938..0x0ce9a4]
- (void)homeDockSettingsChanged:(id)homeDockSettingsChanged {
    DYVal r1, r2, r3, r4, r5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 dockAutoCollapseSeconds];
    if (r2 <= 0) goto label_0x0ce974;
    goto label_0x0ce988;
    r3 = [self idleCollapsed];
    if (!r3) goto label_0x0ce988;
    r4 = [self setIdleDockCollapsed:0 animated:1];

label_0x0ce988: ;
    r5 = [self syncIdleGyroMonitoring];
    [self scheduleDock];
    return;

label_0x0ce974: ;
    return;
}

// [0x0ce9a4..0x0cea84]
- (void)restoreNativeDockFrameForButton:(id)restoreNativeDockFrameForButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self nativeFrames];
    r2 = [(id)r1 objectForKey:restoreNativeDockFrameForButton];
    r3 = [self appliedFrames];
    r4 = [(id)r3 objectForKey:restoreNativeDockFrameForButton];
    if (!r2) goto label_0x0cea40;
    if (!r4) goto label_0x0cea40;
    r5 = restoreNativeDockFrameForButton.frame;
    r6 = [(id)r4 CGRectValue];
    r7 = DY_SDK_CALL(CGRectEqualToRect, r6, v30, restoreNativeDockFrameForButton);
    if (!r7) goto label_0x0cea40;
    r8 = restoreNativeDockFrameForButton.frame;
    r9 = [(id)r2 CGRectValue];
    r10 = DY_SDK_CALL(CGRectEqualToRect, r9, v30, restoreNativeDockFrameForButton);
    if ((r10 & 1)) goto label_0x0cea40;
    r11 = [(id)r2 CGRectValue];
    r12 = [restoreNativeDockFrameForButton setFrame:CGRectMake(restoreNativeDockFrameForButton, d1, d2, d3)];

label_0x0cea40: ;
    r13 = [self nativeFrames];
    r14 = [(id)r13 removeObjectForKey:restoreNativeDockFrameForButton];
    r15 = [self appliedFrames];
    r16 = [(id)r15 removeObjectForKey:restoreNativeDockFrameForButton];
    return;
}

// [0x0cea84..0x0cec50]
- (void)loadLoginAvatarIntoImageView:(id)loadLoginAvatarIntoImageView urlCache:(id *)urlCache {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal cond;
    if (!loadLoginAvatarIntoImageView) goto label_0x0cec44;
    r1 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEUserService") selectors:@[@"sharedService"]];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"currentLoginUser"]];
    r3 = [TKKSRuntime safeObjectFrom:r2 selectors:@[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarLarger"]];
    r4 = [TKKSRuntime safeObjectFrom:r3 selectors:@[@"originURLList", @"urlList", @"URLList"]];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, r3, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r6 & 1)) goto label_0x0ceb50;
    r7 = [(id)r4 firstObject];
    goto label_0x0ceb58;
    r8 = [NSURL class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r8, r3, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r9 & 1)) goto label_0x0ceb7c;
    r10 = [(id)r3 absoluteString];
    goto label_0x0ceb90;
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r11, r3, @[@"originURLList", @"urlList", @"URLList"]);

label_0x0ceb90: ;
    if (!urlCache) goto label_0x0cebdc;
    r13 = [(((*urlCache) == 0) ? @"" : (*urlCache)) isEqualToString:((((cond != 0) ? r3 : 0) == 0) ? @"" : ((cond != 0) ? r3 : 0))];
    if (!r13) goto label_0x0cebd4;
    r14 = [loadLoginAvatarIntoImageView image];
    if (r14) goto label_0x0cec28;
    *urlCache = ((((cond != 0) ? r3 : 0) == 0) ? @"" : ((cond != 0) ? r3 : 0));

label_0x0cebdc: ;
    r15 = [TKKSImageLoader shared];
    r16 = [UIImage systemImageNamed:@"person.crop.circle.fill"];
    r17 = [(id)r15 loadURL:((cond != 0) ? r3 : 0) placeholder:r16 title:0 intoImageView:loadLoginAvatarIntoImageView];

label_0x0cec44: ;
    return;

label_0x0ceb50: ;
label_0x0ceb58: ;
label_0x0ceb7c: ;
label_0x0cebd4: ;
label_0x0cec28: ;
    return;
}

// [0x0cec50..0x0ced18]
- (void)triggerNativeTabButton:(id)triggerNativeTabButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!triggerNativeTabButton) goto label_0x0ced0c;
    r1 = [self tabController];
    if (!r1) goto label_0x0ced0c;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", triggerNativeTabButton);
    r3 = [TKKSRuntime safeObjectFrom:triggerNativeTabButton selectors:@[@"singleTapGes"]];
    r4 = [self tabController];
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r2, triggerNativeTabButton, @[@"singleTapGes"]);
    if (!(r5 & 1)) goto label_0x0cecf0;
    r6 = [self tabController];
    r7 = objc_msgSend(r6, r2, triggerNativeTabButton);
    goto label_0x0ced08;

label_0x0cecf0: ;
    r8 = [UIControl class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, triggerNativeTabButton, r8);
    if (!(r9 & 1)) goto label_0x0ced08;
    r10 = [triggerNativeTabButton sendActionsForControlEvents:64];

label_0x0ced0c: ;
    return;

label_0x0ced08: ;
    return;
}

// [0x0ced18..0x0ceee8]
- (void)publishFromDock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v30;
    r1 = [self resetIdleShrinkTimer];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 dockFabMode];
    if (r3 != 2) goto label_0x0ced5c;
    r4 = hook_or_fn_0x3e55fc(r3, v30);
    goto label_0x0ceedc;

label_0x0ced5c: ;
    r5 = [(id)r2 dockFabMode];
    if (r5 != 1) goto label_0x0ceda0;
    r6 = [(id)r2 dockFabAction];
    if ((r6 - 1) hi 4) goto label_0x0cee70;
    ((0xced54 + (0x5c21ae[(r6 - 1)] << 2)))(r6);
    return;
    r7 = hook_or_fn_0x48e48c(r6);
    goto label_0x0ceedc;

label_0x0ceda0: ;
    r8 = [self nativePublishButton];
    r9 = [self tabController];
    if (!r8) goto label_0x0ceed4;
    r10 = [(id)r8 isHidden];
    if ((r10 & 1)) goto label_0x0ceed4;
    r11 = [(id)r8 window];
    if (!r11) goto label_0x0ceed4;
    r12 = [(id)r8 window];
    r13 = [self bar];
    r14 = [(id)r13 window];
    if (r12 != r14) goto label_0x0ceed4;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"plusTabBarButtonDidClick:");
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, r15);
    if (!(r16 & 1)) goto label_0x0cee94;
    r17 = objc_msgSend(r9, r15, r8);
    goto label_0x0ceed4;
    goto label_0x0cee68;
    r18 = hook_or_fn_0x48e474(@"custom_parse", r15, r8);
    goto label_0x0ceedc;

label_0x0cee68: ;
    r19 = hook_or_fn_0x3cc5e0();
    goto label_0x0ceedc;

label_0x0cee70: ;
    r20 = [(id)r15 nativeProfileButton];
    if (!r20) goto label_0x0ceed8;
    r21 = [(id)r15 triggerNativeTabButton:r20];
    goto label_0x0ceed8;
    r22 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", r20);
    r23 = [TKKSRuntime safeObjectFrom:r20 selectors:@[@"singleTapGes"]];
    r24 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, r22, r20, @[@"singleTapGes"]);
    if (!(r24 & 1)) goto label_0x0ceed0;
    r25 = objc_msgSend(r9, r22, r20);

label_0x0ceedc: ;
    return;

label_0x0cee94: ;
label_0x0ceed0: ;
label_0x0ceed4: ;
label_0x0ceed8: ;
    return;
}

// [0x0ceee8..0x0cefdc]
- (void)handlePublishTouchDown {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v5, v6, v7;
    r1 = [self resetIdleShrinkTimer];
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x0cef3c;
    r2 = [self publishAvatarView];
    r3 = [(id)r2 isHidden];
    if (!(r3 & 1)) goto label_0x0cef54;
    r4 = [self plusGlyph];
    goto label_0x0cef64;

label_0x0cef3c: ;
    r5 = [self publish];
    goto label_0x0cef68;

label_0x0cef54: ;
    r6 = [(id)r5 publishAvatarView];

label_0x0cef68: ;
    r7 = [UIView animateWithDuration:6 delay:&local_0x0 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x0cef64: ;
    return;
}

// [0x0cefdc..0x0cf0c8]
- (void)handlePublishTouchUp {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x0cf02c;
    r1 = [self publishAvatarView];
    r2 = [(id)r1 isHidden];
    if (!(r2 & 1)) goto label_0x0cf044;
    r3 = [self plusGlyph];
    goto label_0x0cf054;

label_0x0cf02c: ;
    r4 = [self publish];
    goto label_0x0cf058;

label_0x0cf044: ;
    r5 = [self publishAvatarView];

label_0x0cf058: ;
    r6 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x0cf054: ;
    return;
}

// [0x0cf0c8..0x0cf1ec]
- (void)pressDockPublish:(id)pressDockPublish {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = [pressDockPublish state];
    if (r1 != 3) goto label_0x0cf1e0;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 dockFabMode];
    if (r3) goto label_0x0cf1e0;
    r4 = [self nativePublishButton];
    r5 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtonHandleLongPress:gestureRecognizer:", v30, pressDockPublish);
    r6 = [(id)r4 isHidden];
    if ((r6 & 1)) goto label_0x0cf1dc;
    r7 = [(id)r4 window];
    if (!r7) goto label_0x0cf1dc;
    r8 = [(id)r4 window];
    r9 = [self bar];
    r10 = [(id)r9 window];
    if (r8 == r10) goto label_0x0cf18c;
    goto label_0x0cf1d8;

label_0x0cf18c: ;
    r11 = [self tabController];
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r11, r5);
    if (!(r12 & 1)) goto label_0x0cf1dc;
    r13 = [self tabController];
    r14 = objc_msgSend(r13, r5, r4);

label_0x0cf1e0: ;
    return;

label_0x0cf1d8: ;
label_0x0cf1dc: ;
    return;
}

// [0x0cf1ec..0x0cf26c]
- (BOOL)resolvedIdleCollapseOnRight {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 dockCollapseSide];
    if (r2 == 1) goto label_0x0cf258;
    if (r2 == 4) goto label_0x0cf248;
    if (r2 != 3) goto label_0x0cf260;
    return [self gyroRightSide];

label_0x0cf248: ;
    r3 = [self gyroRightSide];
    goto label_0x0cf264;

label_0x0cf258: ;
    goto label_0x0cf264;

label_0x0cf260: ;

label_0x0cf264: ;
    return v0;
}

// [0x0cf26c..0x0cf324]
- (CGRect)idleCollapsePillFrameInBar:(id)idleCollapsePillFrameInBar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d3 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 dockCollapseSide];
    if (r2 != 2) goto label_0x0cf2c4;
    r3 = idleCollapsePillFrameInBar.bounds;
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, idleCollapsePillFrameInBar);
    goto label_0x0cf2ec;

label_0x0cf2c4: ;
    r5 = [self resolvedIdleCollapseOnRight];
    if (!r5) goto label_0x0cf2ec;
    r6 = idleCollapsePillFrameInBar.bounds;
    r7 = DY_SDK_CALL(CGRectGetWidth, r6);

label_0x0cf2ec: ;
    r8 = [self lastDockFloorY];
    return CGRectMake((d0 + -54), -54, 54, d3);
}

// [0x0cf324..0x0cf4f0]
- (void)syncIdleGyroMonitoring {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x28;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0cf48c;
    r3 = [(id)r1 dockAutoCollapseSeconds];
    if (r3 < 1) goto label_0x0cf48c;
    r4 = [(id)r1 dockCollapseSide];
    if (r4 == 3) goto label_0x0cf380;
    r5 = [(id)r1 dockCollapseSide];
    if (r5 != 4) goto label_0x0cf48c;

label_0x0cf380: ;
    r6 = [self idleMotionManager];
    if (r6) goto label_0x0cf3dc;
    r7 = [[CMMotionManager alloc] init];
    r8 = [self setIdleMotionManager:r7];
    r9 = [self idleMotionManager];
    r10 = [(id)r9 setDeviceMotionUpdateInterval:r7];
    r11 = [self setGyroRightSide:1];

label_0x0cf3dc: ;
    r12 = [self idleMotionManager];
    r13 = [(id)r12 isDeviceMotionAvailable];
    if (!(r13 & 1)) goto label_0x0cf4c8;
    r14 = [self idleMotionManager];
    r15 = [(id)r14 isDeviceMotionActive];
    if ((r15 & 1)) goto label_0x0cf4d0;
    *&local_0x28 = /* weak */ self;
    r16 = [self idleMotionManager];
    r17 = [NSOperationQueue mainQueue];
    r18 = [(id)r16 startDeviceMotionUpdatesToQueue:r17 withHandler:&local_0x0];
    goto label_0x0cf4d0;

label_0x0cf48c: ;
    r19 = [(id)r16 idleMotionManager];
    r20 = [(id)r19 isDeviceMotionActive];
    if (!r20) goto label_0x0cf4d0;
    r21 = [(id)r16 idleMotionManager];
    r22 = [(id)r21 stopDeviceMotionUpdates];
    goto label_0x0cf4cc;

label_0x0cf4c8: ;

label_0x0cf4cc: ;
    return;
    goto label_0x0cf4e8;
    r23 = __Unwind_Resume((r20 + 0x20));

label_0x0cf4d0: ;
label_0x0cf4e8: ;
    return;
}

// [0x0cf4f0..0x0cfb38]
- (void)updateIdleCollapsePillAppearance:(BOOL)updateIdleCollapsePillAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal local_0x20, local_0x68, local_0x70, local_0x78, local_0x80;
    DYVal stack_chk_guard, v0, v3, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self idleCollapseBtn];
    if (!r1) goto label_0x0cfb14;
    r2 = [TKKSConfig shared];
    r3 = [self idleCollapseGlass];
    r4 = [(id)r3 overrideUserInterfaceStyle];
    if (r4 == ((updateIdleCollapsePillAppearance != 0) ? 1 : (1 + 1))) goto label_0x0cf588;
    r5 = [self idleCollapseGlass];
    r6 = [(id)r5 setOverrideUserInterfaceStyle:((updateIdleCollapsePillAppearance != 0) ? 1 : (1 + 1))];

label_0x0cf588: ;
    r7 = [self idleCollapseBtn];
    r8 = [(id)r7 bounds];
    r9 = DY_SDK_CALL(CGRectGetHeight, r8);
    r10 = [self idleCollapseGlass];
    r11 = [(id)r10 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r12 = [self idleCollapseGlass];
    r13 = [(id)r12 setCornerRadius:0.0];
    r14 = [(id)r2 dockCollapseIcon];
    if (!r14) goto label_0x0cf650;
    r15 = [self idleCollapseAvatarView];
    r16 = [(id)r15 setHidden:1];
    r17 = [self idleCollapseIconView];
    r18 = [(id)r17 setHidden:0];
    if ((r14 - 2) hi 3) goto label_0x0cf734;
    goto label_0x0cf73c;

label_0x0cf650: ;
    r19 = [self idleCollapseIconView];
    r20 = [(id)r19 setHidden:1];
    r21 = [self idleCollapseAvatarView];
    r22 = [(id)r21 setHidden:0];
    r23 = DY_SDK_CALL(CGRectInset, r21, 0);
    r24 = [self idleCollapseAvatarView];
    r25 = [(id)r24 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r26 = DY_SDK_CALL(CGRectGetWidth, r24, 0);
    r27 = [self idleCollapseAvatarView];
    r28 = [(id)r27 layer];
    r29 = [(id)r28 setCornerRadius:0.0];
    r30 = [self publishAvatarURL];
    r31 = [self idleCollapseAvatarView];
    r32 = [self loadLoginAvatarIntoImageView:r31 urlCache:&local_0x68];
    r33 = [self setPublishAvatarURL:r30];
    goto label_0x0cf808;

label_0x0cf734: ;
    r34 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r35 = [UIImage systemImageNamed:@"house.fill" withConfiguration:r34];
    r36 = [(id)r35 imageWithRenderingMode:2];
    r37 = [self idleCollapseIconView];
    r38 = [(id)r37 setImage:r36];
    if (!r31) goto label_0x0cf7b8;
    r39 = [UIColor blackColor];
    goto label_0x0cf7c4;

label_0x0cf7b8: ;
    r40 = [(id)v0 whiteColor];
    r41 = [self idleCollapseIconView];
    r42 = [(id)r41 setTintColor:r40];
    r43 = [self idleCollapseIconView];
    r44 = [(id)r43 setFrame:CGRectMake(0.0, 0.0, d2, d3)];

label_0x0cf808: ;
    r45 = [self idleCollapseBtn];
    r46 = [(id)r45 setClipsToBounds:0];
    r47 = [self idleCollapseBtn];
    r48 = [(id)r47 viewWithTag:0x18454];
    if (r48) goto label_0x0cf8f8;
    r49 = [[UILabel alloc] init];
    r50 = [(id)r49 setTag:0x18454];
    r51 = [UIColor colorWithRed:0x18454 green:v3 blue:v4 alpha:v5];
    r52 = [(id)r49 setBackgroundColor:r51];
    r53 = [UIColor whiteColor];
    r54 = [(id)r49 setTextColor:r53];
    r55 = [UIFont systemFontOfSize:r53 weight:v3];
    r56 = [(id)r49 setFont:r55];
    r57 = [(id)r49 setTextAlignment:1];
    r58 = [(id)r49 setClipsToBounds:1];
    r59 = [(id)r49 setUserInteractionEnabled:0];
    r60 = [self idleCollapseBtn];
    r61 = [(id)r60 addSubview:r49];
    r62 = [(id)r2 dockHidesUnreadBadges];
    if (!(r62 & 1)) goto label_0x0cf908;
    goto label_0x0cf9f4;
    r63 = [self systemTabButtons];
    r64 = [(id)r63 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (!r64) goto label_0x0cf9d0;

label_0x0cf948: ;
    if ((*v8) == (*UIFontWeightBold)) goto label_0x0cf958;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r63);

label_0x0cf958: ;
    r66 = hook_or_fn_0x0d89c4(v8[0]);
    r67 = [(id)r66 objectForKeyedSubscript:@"id"];
    r68 = [(id)r67 isEqualToString:@"messages"];
    if (r68) goto label_0x0cf9b0;
    if ((0 + 1) < r64) goto label_0x0cf94c;
    r69 = [(id)r63 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (r69) goto label_0x0cf948;
    goto label_0x0cf9c4;

label_0x0cf9b0: ;
    r70 = hook_or_fn_0x0dd12c(v8[0]);

label_0x0cf9c4: ;
    goto label_0x0cf9d4;

label_0x0cf9d0: ;
    r71 = [0 length];
    if (r71) goto label_0x0cf9f4;
    r72 = hook_or_fn_0x464340(r71);
    r73 = [(*UIFontWeightBold) dockHidesUnreadBadges];
    if ((r73 & 1)) goto label_0x0cfa5c;
    if (!r72) goto label_0x0cfa5c;
    r74 = [(0 + 1) setHidden:0];
    r75 = [(id)r72 length];
    if (!r75) goto label_0x0cfa1c;
    r76 = [(id)r72 isEqualToString:@"•"];
    if (!(r76 & 1)) goto label_0x0cfa64;

label_0x0cfa1c: ;
    r77 = [(0 + 1) setText:@""];
    r78 = [(0 + 1) layer];
    r79 = [(id)r78 setCornerRadius:5];
    goto label_0x0cfae4;
    r80 = [(0 + 1) setHidden:1];
    goto label_0x0cfb08;
    r81 = [(0 + 1) setText:r72];
    r82 = [(0 + 1) font];
    r83 = [NSDictionary dictionaryWithObjects:&local_0x78 forKeys:&local_0x70 count:1];
    r84 = [(id)r72 sizeWithAttributes:r83];
    r85 = [(0 + 1) layer];
    r86 = [(id)r85 setCornerRadius:9];

label_0x0cfae4: ;
    r87 = [(0 + 1) setFrame:CGRectMake(d0, d1, d2, d3)];
    r88 = [(id)r66 idleCollapseBtn];
    r89 = [(id)r88 bringSubviewToFront:(0 + 1)];
    if ((*stack_chk_guard) != v8) goto label_0x0cfb34;
    return;

label_0x0cfb34: ;

label_0x0cf73c: ;
label_0x0cf7c4: ;
label_0x0cf8f8: ;
label_0x0cf908: ;
label_0x0cf94c: ;
label_0x0cf9d4: ;
label_0x0cf9f4: ;
label_0x0cfa5c: ;
label_0x0cfa64: ;
label_0x0cfb08: ;
label_0x0cfb14: ;
    return;
}

// [0x0cfb38..0x0cfc04]
- (void)resetIdleShrinkTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = [self idleShrinkTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setIdleShrinkTimer:0];
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 dockAutoCollapseSeconds];
    if (r5 < 1) goto label_0x0cfbf0;
    r6 = [self idleCollapsed];
    if ((r6 & 1)) goto label_0x0cfbf0;
    r7 = [self applied];
    if (!r7) goto label_0x0cfbf0;
    *&local_0x28 = /* weak */ self;
    r8 = [NSTimer scheduledTimerWithTimeInterval:0 repeats:&local_0x0 block:v4];
    r9 = [self setIdleShrinkTimer:r8];

label_0x0cfbf0: ;
    return;
    r10 = __Unwind_Resume(v0);
    return;
}

// [0x0cfc04..0x0cfc2c]
- (void)handleIdleCollapsePillTap {
    DYVal r1;
    r1 = [self setIdleDockCollapsed:0 animated:1];
    [self resetIdleShrinkTimer];
    return;
}

// [0x0cfc2c..0x0d0148]
- (void)setIdleDockCollapsed:(BOOL)idleDockCollapsed animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x0, local_0x120, local_0x150, local_0x190, local_0x1f8, local_0x278, local_0x2f8, local_0x48, local_0x70, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v30, v5, v6, v7, v8;
    double d2 = 0.0, d3 = 0.0;
    r1 = [self idleCollapsed];
    if (idleDockCollapsed == r1) goto label_0x0d012c;
    r2 = [self setIdleCollapsed:idleDockCollapsed];
    r3 = [self bar];
    if (!r3) goto label_0x0d0128;
    r4 = [self idleCollapseBtn];
    if (!r4) goto label_0x0d0128;
    r5 = [self idleCollapsePillFrameInBar:r3];
    r6 = [self idleCollapseBtn];
    r7 = [(id)r6 setFrame:CGRectMake(idleDockCollapsed, animated, d2, d3)];
    r8 = [self lastDockLightMode];
    r9 = [self updateIdleCollapsePillAppearance:r8];
    r10 = [self expandedDockViews];
    r11 = DY_SDK_CALL(CGRectGetMidX, r10, v30, r8, animated);
    r12 = DY_SDK_CALL(CGRectGetMidY, r11, v30, r8, animated);
    if (!idleDockCollapsed) goto label_0x0cfe78;
    r13 = [self idleShrinkTimer];
    r14 = [(id)r13 invalidate];
    r15 = [self setIdleShrinkTimer:0];
    r16 = [self idleCollapseBtn];
    r17 = [(id)r16 setHidden:0];
    r18 = [self dockPresentation];
    r19 = [self idleCollapseBtn];
    r20 = [(id)r18 bringSubviewToFront:r19];
    r21 = [self publishControl];
    r22 = [(id)r21 setUserInteractionEnabled:0];
    r23 = [self systemDock];
    r24 = [(id)r23 setUserInteractionEnabled:0];
    if (!animated) goto label_0x0cff94;
    r25 = [self idleCollapseBtn];
    r26 = [(id)r25 setAlpha:0.0];
    r27 = DY_SDK_CALL(CGAffineTransformMakeScale, r25, v30, 0, animated);
    r28 = [self idleCollapseBtn];
    r29 = [(id)r28 setTransform:&local_0x190];
    r30 = [UIView animateWithDuration:6 delay:&local_0x150 usingSpringWithDamping:&local_0x120 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x0d0038;
    r31 = [(id)r10 countByEnumeratingWithState:&local_0xa0 objects:&local_0x278 count:16];
    if (!r31) goto label_0x0cfed0;

label_0x0cfe98: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x0cfea8;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x0cfea8: ;
    r33 = [v8[0] setHidden:0];
    if ((0 + 1) < r31) goto label_0x0cfe9c;
    r34 = [(id)r10 countByEnumeratingWithState:&local_0xa0 objects:&local_0x278 count:16];
    if (r34) goto label_0x0cfe98;
    r35 = [self publishControl];
    r36 = [(id)r35 setUserInteractionEnabled:1];
    r37 = [self systemDock];
    r38 = [(id)r37 setUserInteractionEnabled:1];
    if (!UIView) goto label_0x0d0040;
    r39 = [UIView animateWithDuration:6 delay:&local_0x70 usingSpringWithDamping:&local_0x48 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x0d0038;
    r40 = [(id)r10 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2f8 count:16];
    if (!r40) goto label_0x0cfff0;

label_0x0cffb4: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x0cffc4;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x0cffc4: ;
    r42 = [v8[0] setAlpha:0.0];
    r43 = [v8[0] setHidden:1];
    if ((0 + 1) < r40) goto label_0x0cffb8;
    r44 = [(id)r10 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2f8 count:16];
    if (r44) goto label_0x0cffb4;
    r45 = [self idleCollapseBtn];
    r46 = [(id)r45 setAlpha:1];
    r47 = [self idleCollapseBtn];
    r48 = [(id)r47 setTransform:&local_0x190];

label_0x0d0038: ;
    goto label_0x0d0124;
    r49 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x1f8 count:16];
    if (!r49) goto label_0x0d00c4;

label_0x0d005c: ;
    if ((*v8) == (*v8)) goto label_0x0d006c;
    r50 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r51 = [(*v8)[0] setAlpha:1];
    r52 = [(id)r47 systemDock];
    if ((*v8)[0] == r52) goto label_0x0d00a8;
    r53 = [(*v8)[0] setTransform:&local_0x190];
    if ((0 + 1) < r49) goto label_0x0d0060;
    r54 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x1f8 count:16];
    if (r54) goto label_0x0d005c;
    r55 = [(id)r47 idleCollapseBtn];
    r56 = [(id)r55 setHidden:1];
    r57 = [(id)r47 idleCollapseBtn];
    r58 = [(id)r57 setAlpha:0.0];
    r59 = [(id)r47 idleCollapseBtn];
    r60 = [(id)r59 setTransform:&local_0x190];
    r61 = [(id)r47 scheduleDock];

label_0x0d012c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0d0144;
    return;

label_0x0d0144: ;

label_0x0cfe78: ;
label_0x0cfe9c: ;
label_0x0cfed0: ;
label_0x0cff94: ;
label_0x0cffb8: ;
label_0x0cfff0: ;
label_0x0d0040: ;
label_0x0d0060: ;
label_0x0d006c: ;
label_0x0d00a8: ;
label_0x0d00c4: ;
label_0x0d0124: ;
label_0x0d0128: ;
    return;
}

// [0x0d0148..0x0d0448]
- (id)expandedDockViews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [self systemDock];
    r3 = [(id)r2 superview];
    r4 = [self dockPresentation];
    if (r3 == r4) goto label_0x0d02f4;

label_0x0d01b4: ;
    r5 = [self navigation];
    r6 = [(id)r5 superview];
    if (!r6) goto label_0x0d0210;
    r7 = [self navigation];
    r8 = [(id)r7 isHidden];
    if ((r8 & 1)) goto label_0x0d0214;
    r9 = [self navigation];
    r10 = [(id)r1 addObject:r9];

label_0x0d0214: ;
    r11 = [self selection];
    r12 = [(id)r11 superview];
    if (!r12) goto label_0x0d0270;
    r13 = [self selection];
    r14 = [(id)r13 isHidden];
    if ((r14 & 1)) goto label_0x0d0274;
    r15 = [self selection];
    r16 = [(id)r1 addObject:r15];
    r17 = [self appliedFrames];
    r18 = [(id)r17 keyEnumerator];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r19) goto label_0x0d0340;

label_0x0d02a4: ;
    if ((*v8) == (*v8)) goto label_0x0d02b4;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [(*v8)[0] superview];
    if (!r21) goto label_0x0d02dc;
    r22 = [(*v8)[0] isHidden];
    if ((r22 & 1)) goto label_0x0d02dc;
    r23 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r19) goto label_0x0d02a8;
    r24 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r24) goto label_0x0d02a4;
    goto label_0x0d0340;

label_0x0d02f4: ;
    r25 = [self systemDock];
    r26 = [(id)r25 activePlatter];
    if (!r26) goto label_0x0d01b4;
    r27 = [self systemDock];
    r28 = [(id)r1 addObject:r27];
    r29 = [self publish];
    r30 = [(id)r29 superview];
    if (!r30) goto label_0x0d03a0;
    r31 = [self publish];
    r32 = [(id)r31 isHidden];
    if ((r32 & 1)) goto label_0x0d03a4;
    r33 = [self publish];
    r34 = [(id)r1 addObject:r33];

label_0x0d03a4: ;
    r35 = [self groupRim];
    r36 = [(id)r35 superview];
    if (!r36) goto label_0x0d042c;
    r37 = [self groupRim];
    r38 = [(id)r37 isHidden];
    if (!(r38 & 1)) goto label_0x0d03ec;
    goto label_0x0d042c;

label_0x0d03ec: ;
    r39 = [self groupRim];
    r40 = [(id)r39 glowEnabled];
    if (!r40) goto label_0x0d0430;
    r41 = [self groupRim];
    r42 = [(id)r1 addObject:r41];
    if ((*stack_chk_guard) != v8) goto label_0x0d0444;
    return r1;

label_0x0d0444: ;

label_0x0d0210: ;
label_0x0d0270: ;
label_0x0d0274: ;
label_0x0d02a8: ;
label_0x0d02b4: ;
label_0x0d02dc: ;
label_0x0d0340: ;
label_0x0d03a0: ;
label_0x0d042c: ;
label_0x0d0430: ;
    return (id)DYVal();
}

// [0x0d0448..0x0d08e0]
- (void)animateDockExpansionFrom:(CGPoint)animateDockExpansionFrom duration:(double)duration {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1c0, local_0x240, local_0x30, local_0xb0;
    DYVal stack_chk_guard, v3, v8;
    double d11 = 0.0;
    r1 = [self expandedDockViews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x170 objects:&local_0x240 count:16];
    if (!r2) goto label_0x0d0568;

label_0x0d04a8: ;

label_0x0d04ac: ;
    if ((*v8) == (*CGRectNull)) goto label_0x0d04bc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x0d04bc: ;
    r4 = [self systemDock];
    if (v8[0] == r4) goto label_0x0d04e4;
    goto label_0x0d0508;

label_0x0d04e4: ;
    r5 = [self systemDock];
    r6 = [(id)r5 activePlatter];
    r7 = [(id)r6 bounds];
    r8 = [self dockPresentation];
    r9 = [(id)r6 convertRect:r8 toView:v3];
    r10 = DY_SDK_CALL(CGRectUnion, r9, r8);
    if ((0 + 1) < r2) goto label_0x0d04ac;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x170 objects:&local_0x240 count:16];
    if (r11) goto label_0x0d04a8;
    r12 = DY_SDK_CALL(CGRectIsEmpty, r11, &local_0x170, &local_0x240);
    if ((r12 & 1)) goto label_0x0d08c4;
    r13 = [self avatarGlass];
    r14 = [(id)r13 bounds];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, &local_0x170, &local_0x240);
    if (d11 ls 0.0) goto label_0x0d08c4;
    r16 = DY_SDK_CALL(CGRectGetWidth, r13, &local_0x170, &local_0x240);
    r17 = DY_SDK_CALL(CGRectGetHeight, r16, &local_0x170, &local_0x240);
    r18 = DY_SDK_CALL(CACurrentMediaTime, r17, &local_0x170, &local_0x240);
    r19 = [(id)r1 countByEnumeratingWithState:&local_0x130 objects:&local_0x1c0 count:16];
    if (!r19) goto label_0x0d08c0;

label_0x0d0628: ;

label_0x0d062c: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x0d063c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x0d063c: ;
    r21 = [v8[0] layer];
    r22 = [self dockPresentation];
    r23 = [v8[0] superview];
    r24 = [(id)r22 convertPoint:r23 toView:v3];
    r25 = [(id)r21 position];
    r26 = [CABasicAnimation animationWithKeyPath:@"position"];
    r27 = [NSValue valueWithCGPoint:@"position"];
    r28 = [(id)r26 setFromValue:r27];
    r29 = [NSValue valueWithCGPoint:r27];
    r30 = [(id)r26 setToValue:r29];
    r31 = [(id)r26 setDuration:r29];
    r32 = [CABasicAnimation animationWithKeyPath:@"transform"];
    r33 = [self publish];
    if (!r21) goto label_0x0d0764;
    r34 = [(id)r21 transform];
    goto label_0x0d0770;

label_0x0d0770: ;
    r35 = DY_SDK_CALL(CATransform3DScale, &local_0x30);
    r36 = [NSValue valueWithCATransform3D:&local_0xb0];
    r37 = [(id)r32 setFromValue:r36];
    if (!r21) goto label_0x0d07bc;
    r38 = [(id)r21 transform];
    goto label_0x0d07c8;

label_0x0d07c8: ;
    r39 = [NSValue valueWithCATransform3D:&local_0xb0];
    r40 = [(id)r32 setToValue:r39];
    r41 = [(id)r32 setDuration:r39];
    r42 = [CAAnimationGroup animation];
    r43 = [NSArray arrayWithObjects:&local_0x1b0 count:2];
    r44 = [(id)r42 setAnimations:r43];
    r45 = [(id)r42 setDuration:r43];
    r46 = [(id)r21 convertTime:0 fromLayer:2];
    r47 = [(id)r42 setBeginTime:0];
    r48 = [(id)r42 setFillMode:(*kCAFillModeBackwards)];
    r49 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r50 = [(id)r42 setTimingFunction:r49];
    r51 = [(id)r21 addAnimation:r42 forKey:@"TKKSDockExpansion"];
    if ((0 + 1) < r19) goto label_0x0d062c;
    r52 = [(id)r1 countByEnumeratingWithState:&local_0x130 objects:&local_0x1c0 count:16];
    if (r52) goto label_0x0d0628;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0d08dc;
    return;

label_0x0d08dc: ;

label_0x0d0508: ;
label_0x0d0568: ;
label_0x0d0764: ;
label_0x0d07bc: ;
label_0x0d08c0: ;
label_0x0d08c4: ;
    return;
}

// [0x0d08e0..0x0d0c08]
- (void)toggleDockAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x120, local_0x160, local_0x20, local_0x50, local_0xc8;
    DYVal stack_chk_guard, v2, v5, v6, v8;
    r1 = [self avatarControl];
    r2 = [(id)r1 isHidden];
    if ((r2 & 1)) goto label_0x0d0bf0;
    r3 = [self avatarControl];
    r4 = [(id)r3 layer];
    r5 = [(id)r4 presentationLayer];
    if (!r5) goto label_0x0d0958;
    goto label_0x0d097c;

label_0x0d0958: ;
    r6 = [self avatarControl];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 position];
    r9 = [self avatarImage];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 presentationLayer];
    if (!r11) goto label_0x0d09d4;
    goto label_0x0d09f8;

label_0x0d09d4: ;
    r12 = [self avatarImage];
    r13 = [(id)r12 layer];
    r14 = [(id)r13 bounds];
    r15 = [self avatarAnimation];
    r16 = [self setAvatarAnimation:(r15 + 1)];
    r17 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r16, (r15 + 1));
    r18 = [self setAvatarMoving:(r15 + 1)];
    r19 = [self avatarCollapsed];
    if ((r19 & 1)) goto label_0x0d0ac4;
    r20 = [self expandedDockViews];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x120 objects:&local_0x160 count:16];
    if (!r21) goto label_0x0d0abc;

label_0x0d0a6c: ;

label_0x0d0a70: ;
    if ((*v8) == (*v8)) goto label_0x0d0a80;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x0d0a80: ;
    r23 = [v8[0] layer];
    r24 = [(id)r23 removeAnimationForKey:@"TKKSDockExpansion"];
    if ((0 + 1) < r21) goto label_0x0d0a70;
    r25 = [(id)r20 countByEnumeratingWithState:&local_0x120 objects:&local_0x160 count:16];
    if (r25) goto label_0x0d0a6c;

label_0x0d0ac4: ;
    r26 = [self setAvatarCollapsed:v2];
    r27 = [self sync];
    if (!r27) goto label_0x0d0be8;
    r28 = [self avatarMoving];
    if (!r28) goto label_0x0d0be8;
    r29 = [self avatarControl];
    r30 = [(id)r29 center];
    r31 = [self avatarImage];
    r32 = [(id)r31 bounds];
    r33 = [UIView performWithoutAnimation:&local_0xc8];
    r34 = [UIView animateWithDuration:6 delay:&local_0x50 options:&local_0x20 animations:v5 completion:v6];
    if ((*stack_chk_guard) != &hook_or_fn_0x0dd558) goto label_0x0d0c04;
    return;

label_0x0d0c04: ;

label_0x0d097c: ;
label_0x0d09f8: ;
label_0x0d0abc: ;
label_0x0d0be8: ;
label_0x0d0bf0: ;
    return;
}

// [0x0d0c08..0x0d1184]
- (void)updateDockAvatarInFrame:(CGRect)updateDockAvatarInFrame light:(BOOL)light {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal v0, v2, v30;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = [self avatarControl];
    r2 = [(id)r1 frame];
    r3 = DY_SDK_CALL(CGRectEqualToRect, r2, v30, updateDockAvatarInFrame, light);
    if ((r3 & 1)) goto label_0x0d0c58;
    r4 = [(id)r1 setFrame:CGRectMake(updateDockAvatarInFrame, light, d2, d3)];
    r5 = [(id)r1 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30, updateDockAvatarInFrame, light);
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, v30, updateDockAvatarInFrame, light);
    r8 = DY_SDK_CALL(CGRectGetMidX, r7, v30, updateDockAvatarInFrame, light);
    r9 = DY_SDK_CALL(CGRectGetMidY, r8, v30, updateDockAvatarInFrame, light);
    r10 = [self avatarGlass];
    r11 = [(id)r10 frame];
    r12 = DY_SDK_CALL(CGRectEqualToRect, r11, v30, updateDockAvatarInFrame, light);
    if ((r12 & 1)) goto label_0x0d0ce0;
    r13 = [self avatarGlass];
    r14 = [(id)r13 setFrame:CGRectMake(updateDockAvatarInFrame, 0.5, d2, d3)];

label_0x0d0ce0: ;
    r15 = [self avatarGlass];
    r16 = [(id)r15 cornerRadius];
    if (d13 == d12) goto label_0x0d0d20;
    r17 = [self avatarGlass];
    r18 = [(id)r17 setCornerRadius:d0];

label_0x0d0d20: ;
    r19 = [self avatarGlass];
    r20 = [(id)r19 overrideUserInterfaceStyle];
    if (r20 == ((updateDockAvatarInFrame != 0) ? 1 : (1 + 1))) goto label_0x0d0d68;
    r21 = [self avatarGlass];
    r22 = [(id)r21 setOverrideUserInterfaceStyle:((updateDockAvatarInFrame != 0) ? 1 : (1 + 1))];

label_0x0d0d68: ;
    r23 = [self avatarStandalone];
    if (!r23) goto label_0x0d0d80;
    r24 = [self avatarCollapsed];
    goto label_0x0d0d84;

label_0x0d0d80: ;
    r25 = [self avatarCollapsed];
    if (!(r25 & 1)) goto label_0x0d0d94;
    goto label_0x0d0da4;

label_0x0d0d94: ;
    r26 = [self avatarMoving];

label_0x0d0da4: ;
    r27 = [self avatarGlass];
    r28 = [(id)r27 setHidden:v2];
    r29 = [TKKSConfig shared];
    r30 = [(id)r29 homeDockGlowEnabled];
    r31 = [self avatarGlass];
    r32 = [(id)r31 setOrbitalRimEnabled:r30];
    if (!0) goto label_0x0d0e20;
    r33 = DY_SDK_CALL(CGRectInset, r29, r30);
    goto label_0x0d0e8c;
    r34 = [self avatarCollapsed];
    r35 = DY_SDK_CALL(CGRectGetWidth, r34, r30);
    r36 = DY_SDK_CALL(CGRectGetHeight, r35, r30);
    r37 = DY_SDK_CALL(CGRectGetMidX, r36, r30);
    r38 = DY_SDK_CALL(CGRectGetMidY, r37, r30);

label_0x0d0e8c: ;
    r39 = [self avatarImage];
    r40 = [(id)r39 frame];
    r41 = DY_SDK_CALL(CGRectEqualToRect, r40);
    if ((r41 & 1)) goto label_0x0d0edc;
    r42 = [self avatarImage];
    r43 = [(id)r42 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0d0edc: ;
    r44 = DY_SDK_CALL(CGRectGetWidth);
    r45 = [self avatarImage];
    r46 = [(id)r45 layer];
    r47 = [(id)r46 cornerRadius];
    if (d9 == (d0 * 0.5)) goto label_0x0d0f4c;
    r48 = [self avatarImage];
    r49 = [(id)r48 layer];
    r50 = [(id)r49 setCornerRadius:d0];
    if (!updateDockAvatarInFrame) goto label_0x0d0f64;
    r51 = [UIColor blackColor];
    goto label_0x0d0f70;

label_0x0d0f64: ;
    r52 = [(id)v0 whiteColor];
    r53 = [self avatarImage];
    r54 = [(id)r53 setTintColor:r52];
    r55 = [self avatarCollapsed];
    r56 = [(id)r1 setAccessibilityLabel:((r55 != 0) ? @"展开底栏" : @"收起底栏")];
    r57 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEUserService") selectors:@[@"sharedService"]];
    r58 = [TKKSRuntime safeObjectFrom:r57 selectors:@[@"currentLoginUser"]];
    r59 = [TKKSRuntime safeObjectFrom:r58 selectors:@[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarLarger"]];
    r60 = [TKKSRuntime safeObjectFrom:r59 selectors:@[@"originURLList", @"urlList", @"URLList"]];
    r61 = [NSArray class];
    r62 = DY_SDK_CALL(objc_opt_isKindOfClass, r60, r61, r59, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r62 & 1)) goto label_0x0d1058;
    r63 = [(id)r60 firstObject];
    goto label_0x0d1060;
    r64 = [NSURL class];
    r65 = DY_SDK_CALL(objc_opt_isKindOfClass, r59, r64, r59, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r65 & 1)) goto label_0x0d1084;
    r66 = [(id)r59 absoluteString];
    goto label_0x0d1098;
    r67 = [NSString class];
    r68 = DY_SDK_CALL(objc_opt_isKindOfClass, r59, r67, r59, @[@"originURLList", @"urlList", @"URLList"]);

label_0x0d1098: ;
    r69 = [self avatarURL];
    r70 = [(id)r69 isEqualToString:((((r55 != 0) ? r59 : 0) == 0) ? @"" : ((r55 != 0) ? r59 : 0))];
    if ((r70 & 1)) goto label_0x0d1148;
    r71 = [self setAvatarURL:((((r55 != 0) ? r59 : 0) == 0) ? @"" : ((r55 != 0) ? r59 : 0))];
    r72 = [self avatarImage];
    r73 = [(id)r72 setImage:0];
    r74 = [TKKSImageLoader shared];
    r75 = [UIImage systemImageNamed:@"person.crop.circle.fill"];
    r76 = [self avatarImage];
    r77 = [(id)r74 loadURL:((r55 != 0) ? r59 : 0) placeholder:r75 title:0 intoImageView:r76];
    return;

label_0x0d0c58: ;
label_0x0d0d84: ;
label_0x0d0e20: ;
label_0x0d0f4c: ;
label_0x0d0f70: ;
label_0x0d1058: ;
label_0x0d1060: ;
label_0x0d1084: ;
label_0x0d1148: ;
    return;
}

// [0x0d1184..0x0d12b0]
- (void)syncGroupRimInBar:(id)syncGroupRimInBar frame:(CGRect)frame light:(BOOL)light {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v2, v30, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self groupRim];
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, v30, syncGroupRimInBar, frame);
    if (!r1) goto label_0x0d11ec;
    if (!r2) goto label_0x0d121c;
    r3 = [(id)r1 glowEnabled];
    if (!r3) goto label_0x0d12a0;
    r4 = [(id)r1 syncWithEnabled:0 speed:frame lightBackdrop:light];
    goto label_0x0d12a0;

label_0x0d11ec: ;
    if (!(v0 & 1)) goto label_0x0d11f8;
    goto label_0x0d12a0;
    r5 = [[TKKSOrbitalRimGlowView alloc] initWithCornerRadius:v2];
    r6 = [(id)r5 setUserInteractionEnabled:0];
    r7 = [(id)r5 setAccessibilityElementsHidden:1];
    r8 = [(id)r5 setHidden:1];
    r9 = [self setGroupRim:r5];

label_0x0d121c: ;
    r10 = [(id)r5 superview];
    if (r10 == syncGroupRimInBar) goto label_0x0d123c;
    r11 = [syncGroupRimInBar addSubview:r5];
    r12 = [(id)r5 frame];
    r13 = DY_SDK_CALL(CGRectEqualToRect, r12, r5);
    if ((r13 & 1)) goto label_0x0d1250;
    r14 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, r5);
    r16 = [(id)r5 setCornerRadius:(d0 * 0.5)];
    r17 = [(id)r5 isHidden];
    if ((r17 & 1)) goto label_0x0d1288;
    r18 = [(id)r5 glowEnabled];
    if (!r18) goto label_0x0d1288;
    r19 = [(id)r5 lightBackdrop];
    if (frame == r19) goto label_0x0d129c;

label_0x0d1288: ;
    r20 = [(id)r5 syncWithEnabled:1 speed:frame lightBackdrop:v4];
    r21 = [syncGroupRimInBar bringSubviewToFront:r5];
    return;

label_0x0d11f8: ;
label_0x0d123c: ;
label_0x0d1250: ;
label_0x0d129c: ;
label_0x0d12a0: ;
    return;
}

// [0x0d12b0..0x0d141c]
- (void)updateDockPresentationMask {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [self chatCover];
    if (r1) goto label_0x0d12ec;
    r2 = [self sidebarCover];
    if (!r2) goto label_0x0d1408;

label_0x0d12ec: ;

label_0x0d12f0: ;
    r3 = [self dockRevealMask];
    if (r3) goto label_0x0d1324;
    r4 = CALayer.layer;
    r5 = [self setDockRevealMask:r4];

label_0x0d1324: ;
    r6 = [self dockRevealMask];

label_0x0d133c: ;
    r7 = [self dockPresentation];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 mask];
    if (r9 == r6) goto label_0x0d13fc;
    r10 = [CATransaction begin];
    r11 = [CATransaction setDisableActions:1];
    r12 = [self dockPresentation];
    r13 = [(id)r12 layer];
    r14 = [(id)r13 setMask:r6];
    r15 = [self dockPresentation];
    r16 = [(id)r15 setUserInteractionEnabled:r6];
    r17 = [self dockPresentation];
    r18 = [(id)r17 setAccessibilityElementsHidden:1];
    r19 = [CATransaction commit];

label_0x0d13fc: ;
    return;
    r20 = [(id)r17 presentationAwaitingFrame];
    if ((r20 & 1)) goto label_0x0d12f0;
    goto label_0x0d133c;

label_0x0d1408: ;
    return;
}

// [0x0d141c..0x0d1460]
- (void)stopDockPresentationFrames {
    DYVal r1, r2, r3, r4;
    r1 = [self presentationDisplayLink];
    r2 = [(id)r1 invalidate];
    r3 = [self setPresentationDisplayLink:0];
    r4 = [self setPresentationReadyFrames:0];
    [self setPresentationFrameAttempts:0];
    return;
}

// [0x0d1460..0x0d1550]
- (void)coverDockForChat:(id)coverDockForChat {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self chatCover];
    if (r1 == coverDockForChat) goto label_0x0d1544;
    r2 = [self applied];
    if (!r2) goto label_0x0d1544;
    r3 = [self dockPresentation];
    r4 = [self bar];
    r5 = [(id)r3 isDescendantOfView:r4];
    if (!r5) goto label_0x0d153c;
    r6 = [self systemDock];
    r7 = [(id)r6 activePlatter];
    r8 = [self systemDock];
    r9 = [(id)r7 isDescendantOfView:r8];
    if (!r9) goto label_0x0d1544;
    r10 = [self stopDockPresentationFrames];
    r11 = [self setPresentationAwaitingFrame:0];
    r12 = [self setChatCover:coverDockForChat];
    r13 = [self updateDockPresentationMask];
    goto label_0x0d1544;

label_0x0d1544: ;
    return;

label_0x0d153c: ;
    return;
}

// [0x0d1550..0x0d15a4]
- (void)resumeDockAfterChat {
    DYVal r1, r2, r3, r4;
    r1 = [self chatCover];
    if (!r1) goto label_0x0d159c;
    r2 = [self setPresentationAwaitingFrame:1];
    r3 = [self setSidebarReturnPresentation:0];
    r4 = [self setChatCover:0];
    [self sync];
    return;

label_0x0d159c: ;
    return;
}

// [0x0d15a4..0x0d1600]
- (void)coverDockForSidebar:(id)coverDockForSidebar {
    DYVal r1, r2, r3, r4;
    r1 = [self sidebarCover];
    if (!r1) goto label_0x0d15cc;
    goto label_0x0d15d8;

label_0x0d15cc: ;
    r2 = [self sidebarReturnPresentation];
    if (!(r2 & 1)) goto label_0x0d15f8;
    r3 = [self setSidebarCover:0];
    r4 = [self setSidebarReturnPresentation:0];
    [self updateDockPresentationMask];
    return;

label_0x0d15f8: ;
    return;

label_0x0d15d8: ;
    return;
}

// [0x0d1600..0x0d165c]
- (void)resumeDockAfterSidebar:(id)resumeDockAfterSidebar {
    DYVal r1, r2, r3, r4;
    r1 = [self sidebarCover];
    if (!r1) goto label_0x0d1628;
    goto label_0x0d1634;

label_0x0d1628: ;
    r2 = [self sidebarReturnPresentation];
    if (!(r2 & 1)) goto label_0x0d1654;
    r3 = [self setSidebarCover:0];
    r4 = [self setSidebarReturnPresentation:0];
    [self updateDockPresentationMask];
    return;

label_0x0d1654: ;
    return;

label_0x0d1634: ;
    return;
}

// [0x0d165c..0x0d188c]
- (void)maskSidebarDockSnapshot:(id)maskSidebarDockSnapshot cutout:(CGRect)cutout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [UIImageView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, maskSidebarDockSnapshot, r1, maskSidebarDockSnapshot, cutout);
    if (!(r2 & 1)) goto label_0x0d1870;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, maskSidebarDockSnapshot, g_data_0x88b348, maskSidebarDockSnapshot, cutout);
    if (r3) goto label_0x0d16f8;
    r4 = CAShapeLayer.layer;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, maskSidebarDockSnapshot, g_data_0x88b348, r4, 1);
    r6 = DY_SDK_CALL(CGRectIsNull, r5, g_data_0x88b348, r4, 1);
    r7 = [TKKSRuntime log:@"[HomeDock] sidebar snapshot excluded %@"];

label_0x0d16f8: ;
    r8 = maskSidebarDockSnapshot.layer;
    r9 = [(id)r8 mask];
    if (r9 == r4) goto label_0x0d1790;
    r10 = [self sidebarSnapshotMasks];
    r11 = maskSidebarDockSnapshot.layer;
    r12 = [(id)r11 mask];
    if (r12) goto label_0x0d1774;
    r13 = [NSNull null];
    r14 = [(id)r10 setObject:r13 forKey:maskSidebarDockSnapshot];
    if (r12) goto label_0x0d1784;

label_0x0d1790: ;
    r15 = [UIBezierPath bezierPath];
    r16 = DY_SDK_CALL(CGRectIsNull, r15);
    if ((r16 & 1)) goto label_0x0d17f8;
    r17 = maskSidebarDockSnapshot.bounds;
    r18 = [UIBezierPath bezierPathWithRect:v2];
    r19 = [(id)r15 appendPath:r18];
    r20 = [UIBezierPath bezierPathWithRect:r18];
    r21 = [(id)r15 appendPath:r20];

label_0x0d17f8: ;
    r22 = [CATransaction begin];
    r23 = [CATransaction setDisableActions:1];
    r24 = maskSidebarDockSnapshot.bounds;
    r25 = [(id)r4 setFrame:CGRectMake(d0, d1, d2, d3)];
    r26 = maskSidebarDockSnapshot.bounds;
    r27 = [(id)r4 setBounds:1];
    r28 = [(id)r4 setFillRule:(*kCAFillRuleEvenOdd)];
    r29 = [(id)r15 CGPath];
    r30 = [(id)r4 setPath:r29];
    r31 = maskSidebarDockSnapshot.layer;
    r32 = [(id)r31 setMask:r4];
    r33 = [CATransaction commit];

label_0x0d1870: ;
    return;

label_0x0d1774: ;
label_0x0d1784: ;
    return;
}

// [0x0d188c..0x0d1bd0]
- (void)excludeDockFromSidebarHomeSnapshot:(id)excludeDockFromSidebarHomeSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x60, local_0xa0, local_0xc0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0;
    r1 = [self tabController];
    r2 = [(id)r1 viewIfLoaded];
    r3 = [self bar];
    r4 = [excludeDockFromSidebarHomeSnapshot image];
    if (!r4) goto label_0x0d1bb0;
    r5 = [(id)r3 isDescendantOfView:r2];
    if (!r5) goto label_0x0d1bb0;
    r6 = [self systemDock];
    r7 = [(id)r6 activePlatter];
    if (r7) goto label_0x0d1950;
    r8 = [self navigation];

label_0x0d1950: ;
    r9 = [self avatarControl];
    r10 = [self publish];
    r11 = [self groupRim];
    if (r11) goto label_0x0d19b4;
    r12 = [self selection];

label_0x0d19b4: ;
    r13 = [NSArray arrayWithObjects:&local_0xa0 count:4];
    if (r11) goto label_0x0d19d8;
    if (r7) goto label_0x0d19ec;
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x60 objects:&local_0xc0 count:16];
    if (!r14) goto label_0x0d1a88;

label_0x0d1a1c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0d1a2c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x0d1a2c: ;
    r16 = [v8[0] isHidden];
    if ((r16 & 1)) goto label_0x0d1a6c;
    r17 = [v8[0] isDescendantOfView:r3];
    if (!r17) goto label_0x0d1a6c;
    r18 = [v8[0] bounds];
    r19 = DY_SDK_CALL(CGRectIsEmpty, r18, r3);
    if ((r19 & 1)) goto label_0x0d1a6c;
    r20 = [v8[0] bounds];
    r21 = [v8[0] convertRect:r2 toView:v3];
    r22 = DY_SDK_CALL(CGRectUnion, r21, r2);
    if ((0 + 1) < r14) goto label_0x0d1a20;
    r23 = [(id)r13 countByEnumeratingWithState:&local_0x60 objects:&local_0xc0 count:16];
    if (r23) goto label_0x0d1a1c;

label_0x0d1a88: ;
    r24 = [(id)r2 bounds];
    r25 = excludeDockFromSidebarHomeSnapshot.bounds;
    r26 = DY_SDK_CALL(CGRectIsEmpty, r25);
    if ((r26 & 1)) goto label_0x0d1b90;
    r27 = DY_SDK_CALL(CGRectIsEmpty, r26);
    if ((r27 & 1)) goto label_0x0d1b90;
    r28 = DY_SDK_CALL(CGRectIsEmpty, r27);
    if ((r28 & 1)) goto label_0x0d1b90;
    r29 = DY_SDK_CALL(CGRectGetMinY, r28);
    r30 = DY_SDK_CALL(CGRectGetMinY, r29);
    r31 = DY_SDK_CALL(CGRectGetMaxY, r30);
    r32 = DY_SDK_CALL(CGRectGetMaxY, r31);
    if (((d0 + -2) + 2) ls 2) goto label_0x0d1b90;
    r33 = DY_SDK_CALL(CGRectGetHeight, r32);
    r34 = DY_SDK_CALL(CGRectGetHeight, r33);
    r35 = DY_SDK_CALL(CGRectGetMinX, r34);
    r36 = DY_SDK_CALL(CGRectGetMinY, r35);
    r37 = DY_SDK_CALL(CGRectGetMinY, r36);
    r38 = DY_SDK_CALL(CGRectGetWidth, r37);

label_0x0d1b90: ;
    r39 = DY_SDK_CALL(CGRectIsNull);
    if ((r39 & 1)) goto label_0x0d1bb0;
    r40 = [self maskSidebarDockSnapshot:excludeDockFromSidebarHomeSnapshot cutout:v3];
    if ((*stack_chk_guard) != v8) goto label_0x0d1bcc;
    return;

label_0x0d1bcc: ;

label_0x0d19d8: ;
label_0x0d19ec: ;
label_0x0d1a20: ;
label_0x0d1a6c: ;
label_0x0d1bb0: ;
    return;
}

// [0x0d1bd0..0x0d1edc]
- (void)presentDockOnDisplayFrame:(id)presentDockOnDisplayFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x8;
    DYVal v2;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self presentationDisplayLink];
    if (presentDockOnDisplayFrame == r1) goto label_0x0d1c10;
    return;

label_0x0d1c10: ;
    r2 = [self bar];
    r3 = [self chatCover];
    if (r3) goto label_0x0d1c48;
    r4 = [self sidebarCover];
    if (!r4) goto label_0x0d1c60;

label_0x0d1c48: ;
    r5 = [self stopDockPresentationFrames];

label_0x0d1c54: ;
    return;
    r6 = [self presentationAwaitingFrame];
    if (!r6) goto label_0x0d1cf8;
    r7 = [(id)r2 window];
    if (!r7) goto label_0x0d1c4c;
    r8 = [(id)r2 isHidden];
    if ((r8 & 1)) goto label_0x0d1c4c;
    r9 = [(id)r2 alpha];
    if (d8 > 0.05) goto label_0x0d1c50;
    r10 = [self systemDock];
    r11 = [(id)r10 activePlatter];
    r12 = [(id)r11 layer];
    r13 = [(id)r12 presentationLayer];
    if (!r13) goto label_0x0d1d00;
    goto label_0x0d1d14;

label_0x0d1cf8: ;
    goto label_0x0d1c4c;

label_0x0d1d00: ;
    r14 = [0 layer];
    r15 = [self systemDock];
    r16 = [(id)r15 superview];
    if (!r16) goto label_0x0d1dc4;
    r17 = [0 window];
    r18 = [(id)r2 window];
    if (r17 != r18) goto label_0x0d1ddc;
    r19 = [self systemDock];
    r20 = [0 isDescendantOfView:r19];
    if (!r20) goto label_0x0d1dd8;
    r21 = [0 isHidden];
    if ((r21 & 1)) goto label_0x0d1dd8;
    r22 = [(id)r14 opacity];
    if (d0 <= d9) goto label_0x0d1dd8;
    r23 = [(id)r14 bounds];
    r24 = DY_SDK_CALL(CGRectIsEmpty, r23, r19);
    if (!(r24 & 1)) goto label_0x0d1dc8;
    goto label_0x0d1dec;

label_0x0d1dc8: ;
    r25 = [self presentationReadyFrames];
    goto label_0x0d1df0;

label_0x0d1dec: ;

label_0x0d1df0: ;
    r26 = [self setPresentationReadyFrames:v2];
    r27 = [self presentationReadyFrames];
    if (r27 < 2) goto label_0x0d1e40;
    r28 = [self setPresentationAwaitingFrame:0];
    r29 = [self stopDockPresentationFrames];
    r30 = [self updateDockPresentationMask];
    r31 = [self sidebarReturnPresentation];
    goto label_0x0d1ec4;

label_0x0d1e40: ;
    r32 = [self presentationFrameAttempts];
    r33 = [self setPresentationFrameAttempts:(r32 + 1)];
    if ((r32 + 1) < 4) goto label_0x0d1ed0;
    r34 = [self setPresentationAwaitingFrame:0];
    r35 = [self stopDockPresentationFrames];
    r36 = [self setUseFallbackForPresentation:1];
    r37 = [UIView performWithoutAnimation:&local_0x8];
    r38 = [self setUseFallbackForPresentation:0];
    r39 = [self sidebarReturnPresentation];
    r40 = [TKKSRuntime log:@"[HomeDock] %@ return used ready glass fallback"];
    r41 = [self setSidebarReturnPresentation:0];
    goto label_0x0d1c54;

label_0x0d1c4c: ;
label_0x0d1c50: ;
label_0x0d1c60: ;
label_0x0d1d14: ;
label_0x0d1dc4: ;
label_0x0d1dd8: ;
label_0x0d1ddc: ;
label_0x0d1ec4: ;
label_0x0d1ed0: ;
    return;
}

// [0x0d1edc..0x0d2098]
- (void)queueDockPresentationFrames {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [self chatCover];
    if (r1) goto label_0x0d1f18;
    r2 = [self sidebarCover];
    if (!r2) goto label_0x0d1f58;

label_0x0d1f18: ;
    r3 = [self updateDockPresentationMask];
    r4 = [self chatCover];
    if (r4) goto label_0x0d1f48;
    r5 = [self sidebarCover];
    if (!r5) goto label_0x0d1fd4;

label_0x0d1f48: ;

label_0x0d1f4c: ;
    return;

label_0x0d1f58: ;
    r6 = [self dockRevealMask];
    if (!r6) goto label_0x0d1f1c;
    r7 = [self dockPresentation];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 mask];
    r10 = [self dockRevealMask];
    if (r9 != r10) goto label_0x0d1f1c;
    r11 = [self setPresentationAwaitingFrame:1];
    goto label_0x0d1f1c;
    r12 = [self presentationAwaitingFrame];
    if (!r12) goto label_0x0d2088;
    r13 = [self presentationDisplayLink];
    if (r13) goto label_0x0d1f48;
    r14 = [self dockPresentation];
    r15 = [(id)r14 window];
    if (!r15) goto label_0x0d2090;
    r16 = [CADisplayLink displayLinkWithTarget:self selector:@selector(presentDockOnDisplayFrame:)];
    r17 = [self setPresentationDisplayLink:r16];
    r18 = [self presentationDisplayLink];
    r19 = [NSRunLoop mainRunLoop];
    r20 = [(id)r18 addToRunLoop:r19 forMode:(*NSRunLoopCommonModes)];
    goto label_0x0d1f4c;

label_0x0d2088: ;
    goto label_0x0d1f4c;

label_0x0d2090: ;
    return;

label_0x0d1f1c: ;
label_0x0d1fd4: ;
    return;
}

// [0x0d2098..0x0d299c]
- (void)restoreDock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143;
    DYVal local_0x10, local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x290, local_0x310, local_0x390, local_0x410, local_0x490, local_0x50;
    DYVal local_0x510, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self applied];
    if (!r1) goto label_0x0d2984;
    r2 = [self expandedDockViews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x1d0 objects:(v29 - 0x100) count:16];
    if (!r3) goto label_0x0d2144;

label_0x0d20f8: ;

label_0x0d20fc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0d210c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x0d210c: ;
    r5 = [v8[0] layer];
    r6 = [(id)r5 removeAnimationForKey:@"TKKSDockExpansion"];
    if ((0 + 1) < r3) goto label_0x0d20fc;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x1d0 objects:(v29 - 0x100) count:16];
    if (r7) goto label_0x0d20f8;
    r8 = [self setApplied:0];
    r9 = [self stopDockPresentationFrames];
    r10 = [self setChatCover:0];
    r11 = [self setSidebarCover:0];
    r12 = [self setSidebarReturnPresentation:0];
    r13 = [self setPresentationAwaitingFrame:0];
    r14 = [self updateDockPresentationMask];
    r15 = [self sidebarSnapshotMasks];
    r16 = [(id)r15 keyEnumerator];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x190 objects:&local_0x510 count:16];
    if (!r17) goto label_0x0d22a8;

label_0x0d21c4: ;

label_0x0d21c8: ;
    if ((*v8) == (*v8)) goto label_0x0d21d8;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x0d21d8: ;
    r19 = [v8[0] layer];
    r20 = [(id)r19 mask];
    r21 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], g_data_0x88b348);
    if (r20 != r21) goto label_0x0d2280;
    r22 = [self sidebarSnapshotMasks];
    r23 = [(id)r22 objectForKey:v8[0]];
    r24 = [NSNull null];
    r25 = [v8[0] layer];
    r26 = [(id)r25 setMask:((r23 == r24) ? 0 : r23)];

label_0x0d2280: ;
    r27 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88b348, 0, 1);
    if ((0 + 1) < r17) goto label_0x0d21c8;
    r28 = [(id)r16 countByEnumeratingWithState:&local_0x190 objects:&local_0x510 count:16];
    if (r28) goto label_0x0d21c4;
    r29 = [self sidebarSnapshotMasks];
    r30 = [(id)r29 removeAllObjects];
    r31 = [self deactivateSystemDock];
    r32 = [self ownsDockClipping];
    if (!r32) goto label_0x0d22f4;
    r33 = [self bar];
    r34 = [(id)r33 setClipsToBounds:1];
    r35 = [self setOwnsDockClipping:0];
    r36 = [self navigation];
    r37 = [(id)r36 setHidden:1];
    r38 = [self selection];
    r39 = [(id)r38 setHidden:1];
    r40 = [self fallbackTabButtons];
    r41 = [(id)r40 countByEnumeratingWithState:&local_0x150 objects:&local_0x490 count:16];
    if (!r41) goto label_0x0d2390;

label_0x0d2358: ;

label_0x0d235c: ;
    if ((*v8) == (*v8)) goto label_0x0d236c;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x0d236c: ;
    r43 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r41) goto label_0x0d235c;
    r44 = [(id)r40 countByEnumeratingWithState:&local_0x150 objects:&local_0x490 count:16];
    if (r44) goto label_0x0d2358;
    r45 = [self fallbackTabButtons];
    r46 = [(id)r45 removeAllObjects];
    r47 = [self setFallbackNativeButtons:0];
    r48 = [self setFallbackChoices:0];
    r49 = [self idleShrinkTimer];
    r50 = [(id)r49 invalidate];
    r51 = [self setIdleShrinkTimer:0];
    r52 = [self idleMotionManager];
    r53 = [(id)r52 stopDeviceMotionUpdates];
    r54 = [self setIdleCollapsed:0];
    r55 = [self idleCollapseBtn];
    r56 = [(id)r55 setHidden:1];
    r57 = [self publish];
    r58 = [(id)r57 setHidden:1];
    r59 = [self publishControl];
    r60 = [(id)r59 setHidden:1];
    r61 = [self avatarControl];
    r62 = [(id)r61 setHidden:1];
    r63 = [self avatarGlass];
    r64 = [(id)r63 setHidden:1];
    r65 = [self setAvatarCollapsed:0];
    r66 = [self setAvatarMoving:0];
    r67 = [self setAvatarStandalone:0];
    r68 = [self groupRim];
    r69 = [(id)r68 setHidden:1];
    r70 = [self avatarAnimation];
    r71 = [self setAvatarAnimation:(r70 + 1)];
    r72 = [self setColumnHandoffUntil:(r70 + 1)];
    r73 = [self columnSnapshotMasks];
    r74 = [(id)r73 keyEnumerator];
    r75 = [(id)r74 countByEnumeratingWithState:&local_0x110 objects:&local_0x410 count:16];
    if (!r75) goto label_0x0d25e4;

label_0x0d2500: ;

label_0x0d2504: ;
    if ((*v8) == (*v8)) goto label_0x0d2514;
    r76 = DY_SDK_CALL(objc_enumerationMutation, r74);

label_0x0d2514: ;
    r77 = [v8[0] layer];
    r78 = [(id)r77 mask];
    r79 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], g_data_0x88b350);
    if (r78 != r79) goto label_0x0d25bc;
    r80 = [self columnSnapshotMasks];
    r81 = [(id)r80 objectForKey:v8[0]];
    r82 = [NSNull null];
    r83 = [v8[0] layer];
    r84 = [(id)r83 setMask:((r81 == r82) ? 0 : r81)];

label_0x0d25bc: ;
    r85 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], g_data_0x88b350, 0, 1);
    if ((0 + 1) < r75) goto label_0x0d2504;
    r86 = [(id)r74 countByEnumeratingWithState:&local_0x110 objects:&local_0x410 count:16];
    if (r86) goto label_0x0d2500;
    r87 = [self columnSnapshotMasks];
    r88 = [(id)r87 removeAllObjects];
    r89 = [self setColumnDockSnapshot:0];
    r90 = [self setNativePublishButton:0];
    r91 = [self restoreSystemTabMasks];
    r92 = [self maskedTabs];
    r93 = [(id)r92 countByEnumeratingWithState:&local_0xd0 objects:&local_0x390 count:16];
    if (!r93) goto label_0x0d2680;

label_0x0d264c: ;
    if ((*v8) == (*v8)) goto label_0x0d265c;
    r94 = DY_SDK_CALL(objc_enumerationMutation, r92);
    r95 = [(*v8)[0] setHidden:0];
    if ((0 + 1) < r93) goto label_0x0d2650;
    r96 = [(id)r92 countByEnumeratingWithState:&local_0xd0 objects:&local_0x390 count:16];
    if (r96) goto label_0x0d264c;
    r97 = [self maskedTabs];
    r98 = [(id)r97 removeAllObjects];
    r99 = [self tabIcons];
    r100 = [(id)r99 objectEnumerator];
    r101 = [(id)r100 countByEnumeratingWithState:&local_0x90 objects:&local_0x310 count:16];
    if (!r101) goto label_0x0d2714;

label_0x0d26dc: ;
    if ((*v8) == (*(*v8))) goto label_0x0d26ec;
    r102 = DY_SDK_CALL(objc_enumerationMutation, r100);

label_0x0d26ec: ;
    r103 = [v8[0] restoreIcon];
    if ((0 + 1) < r101) goto label_0x0d26e0;
    r104 = [(id)r100 countByEnumeratingWithState:&local_0x90 objects:&local_0x310 count:16];
    if (r104) goto label_0x0d26dc;
    r105 = [self tabIcons];
    r106 = [(id)r105 removeAllObjects];
    r107 = [self nativeFrames];
    r108 = [(id)r107 keyEnumerator];
    r109 = [(id)r108 countByEnumeratingWithState:&local_0x50 objects:&local_0x290 count:16];
    if (!r109) goto label_0x0d2814;

label_0x0d2770: ;
    if ((*v8) == (*v8)) goto label_0x0d2780;
    r110 = DY_SDK_CALL(objc_enumerationMutation, r108);
    r111 = [self appliedFrames];
    r112 = [(id)r111 objectForKey:(*v8)[0]];
    if (!r112) goto label_0x0d27f4;
    r113 = [(*v8)[0] frame];
    r114 = [(id)r112 CGRectValue];
    r115 = DY_SDK_CALL(CGRectEqualToRect, r114, (*v8)[0]);
    if (!r115) goto label_0x0d27f4;
    r116 = [self nativeFrames];
    r117 = [(id)r116 objectForKey:(*v8)[0]];
    r118 = [(id)r117 CGRectValue];
    r119 = [(*v8)[0] setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((0 + 1) < r109) goto label_0x0d2774;
    r120 = [(id)r108 countByEnumeratingWithState:&local_0x50 objects:&local_0x290 count:16];
    if (r120) goto label_0x0d2770;
    r121 = [self backgroundHidden];
    r122 = [(id)r121 keyEnumerator];
    r123 = [(id)r122 countByEnumeratingWithState:&local_0x10 objects:&local_0x210 count:16];
    if (!r123) goto label_0x0d28c4;

label_0x0d2858: ;
    if ((*v8) == (*(*v8))) goto label_0x0d2868;
    r124 = DY_SDK_CALL(objc_enumerationMutation, r122);
    r125 = [(*v8)[0] isHidden];
    if (!r125) goto label_0x0d28a8;
    r126 = [self backgroundHidden];
    r127 = [(id)r126 objectForKey:(*v8)[0]];
    r128 = [(id)r127 boolValue];
    r129 = [(*v8)[0] setHidden:r128];
    if ((0 + 1) < r123) goto label_0x0d285c;
    r130 = [(id)r122 countByEnumeratingWithState:&local_0x10 objects:&local_0x210 count:16];
    if (r130) goto label_0x0d2858;
    r131 = [self bar];
    r132 = [(id)r131 backgroundColor];
    r133 = [UIColor clearColor];
    r134 = [(id)r132 isEqual:r133];
    if (!r134) goto label_0x0d293c;
    r135 = [self nativeBarColor];
    r136 = [self bar];
    r137 = [(id)r136 setBackgroundColor:r135];

label_0x0d293c: ;
    r138 = [self nativeFrames];
    r139 = [(id)r138 removeAllObjects];
    r140 = [self appliedFrames];
    r141 = [(id)r140 removeAllObjects];
    r142 = [self backgroundHidden];
    r143 = [(id)r142 removeAllObjects];
    if ((*stack_chk_guard) != v8) goto label_0x0d2998;
    return;

label_0x0d2998: ;

label_0x0d2144: ;
label_0x0d22a8: ;
label_0x0d22f4: ;
label_0x0d2390: ;
label_0x0d25e4: ;
label_0x0d2650: ;
label_0x0d265c: ;
label_0x0d2680: ;
label_0x0d26e0: ;
label_0x0d2714: ;
label_0x0d2774: ;
label_0x0d2780: ;
label_0x0d27f4: ;
label_0x0d2814: ;
label_0x0d285c: ;
label_0x0d2868: ;
label_0x0d28a8: ;
label_0x0d28c4: ;
label_0x0d2984: ;
    return;
}

// [0x0d299c..0x0d2ad0]
- (void)placeHomeButton:(id)placeHomeButton frame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self bar];
    r2 = placeHomeButton.superview;
    r3 = [(id)r1 convertRect:r2 toView:frame];
    r4 = placeHomeButton.frame;
    r5 = [self appliedFrames];
    r6 = [(id)r5 objectForKey:placeHomeButton];
    if (!r6) goto label_0x0d2a38;
    r7 = [(id)r6 CGRectValue];
    r8 = DY_SDK_CALL(CGRectEqualToRect, r7, v30, placeHomeButton, frame);
    if ((r8 & 1)) goto label_0x0d2a70;

label_0x0d2a38: ;
    r9 = [self nativeFrames];
    r10 = [NSValue valueWithCGRect:v2];
    r11 = [(id)r9 setObject:r10 forKey:placeHomeButton];
    r12 = DY_SDK_CALL(CGRectEqualToRect, r9, r10, placeHomeButton);
    if ((r12 & 1)) goto label_0x0d2a88;
    r13 = [placeHomeButton setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0d2a88: ;
    r14 = [self appliedFrames];
    r15 = [NSValue valueWithCGRect:v2];
    r16 = [(id)r14 setObject:r15 forKey:placeHomeButton];
    return;

label_0x0d2a70: ;
    return;
}

// [0x0d2ad0..0x0d36c0]
- (void)preparePlatesInBar:(id)preparePlatesInBar {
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
    DYVal r193, r194, r195, r196;
    DYVal v2, v3, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self navigation];
    if (r1) goto label_0x0d34e8;
    r2 = preparePlatesInBar.bounds;
    r3 = [[TKKSDockPresentationView alloc] initWithFrame:CGRectMake(preparePlatesInBar, d1, d2, d3)];
    r4 = [self setDockPresentation:r3];
    r5 = [UIColor clearColor];
    r6 = [self dockPresentation];
    r7 = [(id)r6 setBackgroundColor:r5];
    r8 = [self dockPresentation];
    r9 = [(id)r8 setClipsToBounds:0];
    r10 = hook_or_fn_0x0dd384(r8, v30, 0);
    r11 = [self setNavigation:r10];
    r12 = [UIColor clearColor];
    r13 = [self navigation];
    r14 = [(id)r13 setGlassTintColor:r12];
    r15 = hook_or_fn_0x0dd384(r12, v30, r12);
    r16 = [self setSelection:r15];
    r17 = [UIColor colorWithWhite:r15 alpha:v3];
    r18 = [self selection];
    r19 = [(id)r18 setGlassTintColor:r17];
    r20 = hook_or_fn_0x0dd384(r17, v30, r17);
    r21 = [self setPublish:r20];
    r22 = [self publish];
    r23 = [(id)r22 setInteractiveGlass:1];
    r24 = [self publish];
    r25 = [(id)r24 setUserInteractionEnabled:1];
    r26 = [self publish];
    r27 = [(id)r26 setAccessibilityElementsHidden:0];
    r28 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r29 = [UIImage systemImageNamed:@"plus" withConfiguration:r28];
    r30 = [[UIImageView alloc] initWithImage:r29];
    r31 = [self setPlusGlyph:r30];
    r32 = [self plusGlyph];
    r33 = [(id)r32 setContentMode:4];
    r34 = [UIColor whiteColor];
    r35 = [self plusGlyph];
    r36 = [(id)r35 setTintColor:r34];
    r37 = [self plusGlyph];
    r38 = [(id)r37 setUserInteractionEnabled:0];
    r39 = [self publish];
    r40 = [(id)r39 contentView];
    r41 = [self plusGlyph];
    r42 = [(id)r40 addSubview:r41];
    r43 = [[UIImageView alloc] initWithFrame:CGRectMake(22, 0.11, d2, d3)];
    r44 = [self setPublishAvatarView:r43];
    r45 = [self publishAvatarView];
    r46 = [(id)r45 setContentMode:2];
    r47 = [self publishAvatarView];
    r48 = [(id)r47 setClipsToBounds:1];
    r49 = [self publishAvatarView];
    r50 = [(id)r49 setUserInteractionEnabled:0];
    r51 = [self publishAvatarView];
    r52 = [(id)r51 setHidden:1];
    r53 = [self publishAvatarView];
    r54 = [(id)r53 layer];
    r55 = [(id)r54 setBorderWidth:1];
    r56 = [UIColor colorWithWhite:1 alpha:r28];
    r57 = [(id)r56 CGColor];
    r58 = [self publishAvatarView];
    r59 = [(id)r58 layer];
    r60 = [(id)r59 setBorderColor:r57];
    r61 = [self publish];
    r62 = [(id)r61 contentView];
    r63 = [self publishAvatarView];
    r64 = [(id)r62 addSubview:r63];
    r65 = [UIButton buttonWithType:0];
    r66 = [self setPublishControl:r65];
    r67 = [self publishControl];
    r68 = [(id)r67 setAccessibilityLabel:@"发布"];
    r69 = [self publish];
    r70 = [(id)r69 contentView];
    r71 = [(id)r70 bounds];
    r72 = [self publishControl];
    r73 = [(id)r72 setFrame:CGRectMake(1, 0.35, d2, d3)];
    r74 = [self publishControl];
    r75 = [(id)r74 setAutoresizingMask:18];
    r76 = [self publishControl];
    r77 = DY_SDK_CALL(objc_setAssociatedObject, r76, g_data_0x88b358, kCFBooleanTrue, 1);
    r78 = [self publishControl];
    r79 = [(id)r78 addTarget:self action:@selector(handlePublishTouchDown) forControlEvents:1];
    r80 = [self publishControl];
    r81 = [(id)r80 addTarget:self action:@selector(handlePublishTouchUp) forControlEvents:480];
    r82 = [self publishControl];
    r83 = [(id)r82 addTarget:self action:@selector(publishFromDock) forControlEvents:64];
    r84 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(pressDockPublish:)];
    r85 = [self publishControl];
    r86 = [(id)r85 addGestureRecognizer:r84];
    r87 = [self publish];
    r88 = [(id)r87 contentView];
    r89 = [self publishControl];
    r90 = [(id)r88 addSubview:r89];
    r91 = [UIButton buttonWithType:0];
    r92 = [self setIdleCollapseBtn:r91];
    r93 = [self idleCollapseBtn];
    r94 = [(id)r93 setAccessibilityLabel:@"展开底栏"];
    r95 = [self idleCollapseBtn];
    r96 = [(id)r95 setHidden:1];
    r97 = [self idleCollapseBtn];
    r98 = DY_SDK_CALL(objc_setAssociatedObject, r97, g_data_0x88b358, kCFBooleanTrue, 1);
    r99 = [self idleCollapseBtn];
    r100 = [(id)r99 addTarget:self action:@selector(handleIdleCollapsePillTap) forControlEvents:64];
    r101 = hook_or_fn_0x0dd384(r99, g_data_0x88b358, self, @selector(handleIdleCollapsePillTap));
    r102 = [self setIdleCollapseGlass:r101];
    r103 = [self idleCollapseGlass];
    r104 = [(id)r103 setInteractiveGlass:1];
    r105 = [self idleCollapseBtn];
    r106 = [self idleCollapseGlass];
    r107 = [(id)r105 addSubview:r106];
    r108 = [[UIImageView alloc] initWithFrame:CGRectMake(1, 0.35, d2, d3)];
    r109 = [self setIdleCollapseIconView:r108];
    r110 = [self idleCollapseIconView];
    r111 = [(id)r110 setContentMode:4];
    r112 = [self idleCollapseIconView];
    r113 = [(id)r112 setUserInteractionEnabled:0];
    r114 = [self idleCollapseGlass];
    r115 = [(id)r114 contentView];
    r116 = [self idleCollapseIconView];
    r117 = [(id)r115 addSubview:r116];
    r118 = [[UIImageView alloc] initWithFrame:CGRectMake(1, 0.35, d2, d3)];
    r119 = [self setIdleCollapseAvatarView:r118];
    r120 = [self idleCollapseAvatarView];
    r121 = [(id)r120 setContentMode:2];
    r122 = [self idleCollapseAvatarView];
    r123 = [(id)r122 setClipsToBounds:1];
    r124 = [self idleCollapseAvatarView];
    r125 = [(id)r124 setUserInteractionEnabled:0];
    r126 = [self idleCollapseAvatarView];
    r127 = [(id)r126 setHidden:1];
    r128 = [self idleCollapseAvatarView];
    r129 = [(id)r128 layer];
    r130 = [(id)r129 setBorderWidth:1];
    r131 = [UIColor colorWithWhite:1 alpha:@selector(handleIdleCollapsePillTap)];
    r132 = [(id)r131 CGColor];
    r133 = [self idleCollapseAvatarView];
    r134 = [(id)r133 layer];
    r135 = [(id)r134 setBorderColor:r132];
    r136 = [self idleCollapseGlass];
    r137 = [(id)r136 contentView];
    r138 = [self idleCollapseAvatarView];
    r139 = [(id)r137 addSubview:r138];
    r140 = [UIButton buttonWithType:0];
    r141 = [self setAvatarControl:r140];
    r142 = [self avatarControl];
    r143 = DY_SDK_CALL(objc_setAssociatedObject, r142, g_data_0x88b358, kCFBooleanTrue, 1);
    r144 = [self avatarControl];
    r145 = [(id)r144 addTarget:self action:@selector(toggleDockAvatar) forControlEvents:64];
    r146 = hook_or_fn_0x0dd384(r144, g_data_0x88b358, self, @selector(toggleDockAvatar));
    r147 = [self setAvatarGlass:r146];
    r148 = [self avatarGlass];
    r149 = [(id)r148 setHidden:1];
    r150 = [self avatarControl];
    r151 = [self avatarGlass];
    r152 = [(id)r150 addSubview:r151];
    r153 = [[UIImageView alloc] initWithFrame:CGRectMake(1, 0.35, d2, d3)];
    r154 = [self setAvatarImage:r153];
    r155 = [self avatarImage];
    r156 = [(id)r155 setContentMode:2];
    r157 = [self avatarImage];
    r158 = [(id)r157 setClipsToBounds:1];
    r159 = [self avatarImage];
    r160 = [(id)r159 setUserInteractionEnabled:0];
    r161 = [self avatarControl];
    r162 = [self avatarImage];
    r163 = [(id)r161 addSubview:r162];

label_0x0d34e8: ;
    r164 = [self navigation];
    r165 = [(id)r164 superview];
    if (r165 == preparePlatesInBar) goto label_0x0d360c;
    r166 = [self navigation];
    r167 = [preparePlatesInBar insertSubview:r166 atIndex:0];
    r168 = [self selection];
    r169 = [self navigation];
    r170 = [preparePlatesInBar insertSubview:r168 aboveSubview:r169];
    r171 = [self dockPresentation];
    r172 = [preparePlatesInBar addSubview:r171];
    r173 = [self dockPresentation];
    r174 = [self publish];
    r175 = [(id)r173 addSubview:r174];
    r176 = [self dockPresentation];
    r177 = [self avatarControl];
    r178 = [(id)r176 addSubview:r177];
    r179 = [self dockPresentation];
    r180 = [self idleCollapseBtn];
    r181 = [(id)r179 addSubview:r180];
    r182 = hook_or_fn_0x0dc518(r179, r180, r169);

label_0x0d360c: ;
    r183 = [self dockPresentation];
    r184 = [(id)r183 frame];
    r185 = preparePlatesInBar.bounds;
    r186 = DY_SDK_CALL(CGRectEqualToRect, r185);
    if ((r186 & 1)) goto label_0x0d3654;
    r187 = preparePlatesInBar.bounds;
    r188 = [self dockPresentation];
    r189 = [(id)r188 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0d3654: ;
    r190 = [self dockPresentation];
    r191 = [(id)r190 bounds];
    r192 = preparePlatesInBar.bounds;
    r193 = DY_SDK_CALL(CGRectEqualToRect, r192);
    if ((r193 & 1)) goto label_0x0d369c;
    r194 = preparePlatesInBar.bounds;
    r195 = [self dockPresentation];
    r196 = [(id)r195 setBounds:v2];

label_0x0d369c: ;
    return;
}

// [0x0d36c0..0x0d3820]
- (void)restoreSystemTabMaskForButton:(id)restoreSystemTabMaskForButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, restoreSystemTabMaskForButton, g_data_0x88b360, restoreSystemTabMaskForButton);
    if (!r1) goto label_0x0d378c;
    r2 = restoreSystemTabMaskForButton.layer;
    r3 = [(id)r2 mask];
    if (r3 != r1) goto label_0x0d378c;
    r4 = [self systemOriginalMasks];
    r5 = [(id)r4 objectForKey:restoreSystemTabMaskForButton];
    r6 = [NSNull null];
    r7 = restoreSystemTabMaskForButton.layer;
    r8 = [(id)r7 setMask:((r5 == r6) ? 0 : r5)];

label_0x0d378c: ;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, restoreSystemTabMaskForButton, g_data_0x88b360, 0, 1);
    r10 = [self systemOriginalMasks];
    r11 = [(id)r10 removeObjectForKey:restoreSystemTabMaskForButton];
    r12 = [self systemOriginalInteraction];
    r13 = [(id)r12 objectForKey:restoreSystemTabMaskForButton];
    if (!r13) goto label_0x0d380c;
    r14 = [(id)r13 unsignedIntegerValue];
    r15 = [restoreSystemTabMaskForButton setUserInteractionEnabled:restoreSystemTabMaskForButton];
    r16 = [(id)r13 unsignedIntegerValue];
    r17 = [restoreSystemTabMaskForButton setAccessibilityElementsHidden:restoreSystemTabMaskForButton];
    r18 = [self systemOriginalInteraction];
    r19 = [(id)r18 removeObjectForKey:restoreSystemTabMaskForButton];
    return;

label_0x0d380c: ;
    return;
}

// [0x0d3820..0x0d38c0]
- (void)restoreSystemTabMasks {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self systemOriginalMasks];
    r2 = [(id)r1 keyEnumerator];
    r3 = [(id)r2 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x0d38a8;

label_0x0d387c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0d388c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [self restoreSystemTabMaskForButton:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x0d3880;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0d387c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0d38bc;
    return;

label_0x0d38bc: ;

label_0x0d3880: ;
label_0x0d388c: ;
label_0x0d38a8: ;
    return;
}

// [0x0d38c0..0x0d3a70]
- (void)maskNativeDockButton:(id)maskNativeDockButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = [self restoreNativeDockFrameForButton:maskNativeDockButton];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, maskNativeDockButton, g_data_0x88b360, maskNativeDockButton);
    if (r2) goto label_0x0d391c;
    r3 = CALayer.layer;
    r4 = DY_SDK_CALL(objc_setAssociatedObject, maskNativeDockButton, g_data_0x88b360, r3, 1);

label_0x0d391c: ;
    r5 = maskNativeDockButton.layer;
    r6 = [(id)r5 mask];
    if (r6 == r3) goto label_0x0d39d0;
    r7 = [self systemOriginalMasks];
    r8 = maskNativeDockButton.layer;
    r9 = [(id)r8 mask];
    if (r9) goto label_0x0d3998;
    r10 = [NSNull null];
    r11 = [(id)r7 setObject:r10 forKey:maskNativeDockButton];
    if (r9) goto label_0x0d39a8;
    r12 = maskNativeDockButton.layer;
    r13 = [(id)r12 setMask:r3];

label_0x0d39d0: ;
    r14 = [self systemOriginalInteraction];
    r15 = [(id)r14 objectForKey:maskNativeDockButton];
    if (r15) goto label_0x0d3a48;
    r16 = [maskNativeDockButton isUserInteractionEnabled];
    r17 = [maskNativeDockButton accessibilityElementsHidden];
    r18 = [self systemOriginalInteraction];
    r19 = [NSNumber numberWithUnsignedInteger:maskNativeDockButton];
    r20 = [(id)r18 setObject:r19 forKey:maskNativeDockButton];
    r21 = [maskNativeDockButton isUserInteractionEnabled];
    if (!r21) goto label_0x0d3a54;
    r22 = [maskNativeDockButton setUserInteractionEnabled:0];
    r23 = [maskNativeDockButton accessibilityElementsHidden];
    if ((r23 & 1)) goto label_0x0d3a60;
    r24 = [maskNativeDockButton setAccessibilityElementsHidden:1];
    return;

label_0x0d3998: ;
label_0x0d39a8: ;
label_0x0d3a48: ;
label_0x0d3a54: ;
label_0x0d3a60: ;
    return;
}

// [0x0d3a70..0x0d3b5c]
- (void)deactivateSystemDock {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self registeredDockWindow];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, g_data_0x88b368);
    r3 = [self systemDock];
    if (!r3) goto label_0x0d3ae0;
    r4 = [self systemDock];
    r5 = [(id)r2 removeObject:r4];
    r6 = [self setRegisteredDockWindow:0];
    r7 = [self systemDock];
    r8 = [(id)r7 setActivePlatter:0];
    r9 = [self setLastSystemTapButton:0];
    r10 = [self setPressedSystemTab:0];
    r11 = [self systemDock];
    r12 = [(id)r11 removeFromSuperview];
    r13 = [self systemRim];
    r14 = [(id)r13 removeFromSuperview];
    r15 = [self setSystemDockTarget:0];
    return;

label_0x0d3ae0: ;
    return;
}

// [0x0d3b5c..0x0d3cf0]
- (void)syncSystemBadgeForButton:(id)syncSystemBadgeForButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [self systemDock];
    r2 = [(id)r1 activePlatter];
    if (!r2) goto label_0x0d3ce4;
    r3 = [self systemTabButtons];
    r4 = [(id)r3 indexOfObjectIdenticalTo:syncSystemBadgeForButton];
    if (r4 == 9223372036854775807) goto label_0x0d3ce4;
    r5 = [self systemHasAvatar];
    r6 = [self systemDock];
    r7 = [(id)r6 items];
    r8 = [(id)r7 count];
    if (r4 >= r8) goto label_0x0d3ce4;
    r9 = [self systemDock];
    r10 = [(id)r9 items];
    r11 = [(id)r10 objectAtIndexedSubscript:r4];
    r12 = [TKKSConfig shared];
    r13 = [(id)r12 dockHidesUnreadBadges];
    if (!(r13 & 1)) goto label_0x0d3c60;
    goto label_0x0d3c74;

label_0x0d3c60: ;
    r14 = hook_or_fn_0x0dd12c(syncSystemBadgeForButton);
    r15 = [(id)r11 badgeValue];
    if (r15 == r14) goto label_0x0d3cc0;
    r16 = [(id)r11 badgeValue];
    r17 = [(id)r16 isEqualToString:r14];
    if ((r17 & 1)) goto label_0x0d3cc4;
    r18 = [(id)r11 setBadgeValue:r14];
    goto label_0x0d3cc4;
    r19 = [self idleCollapsed];
    if (!r19) goto label_0x0d3cdc;
    r20 = [self lastDockLightMode];
    r21 = [self updateIdleCollapsePillAppearance:r20];

label_0x0d3ce4: ;
    return;

label_0x0d3c74: ;
label_0x0d3cc0: ;
label_0x0d3cc4: ;
label_0x0d3cdc: ;
    return;
}

// [0x0d3cf0..0x0d3e5c]
- (id)systemTabAtGesture:(id)systemTabAtGesture {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v25, v30, v8;
    r1 = [self systemDock];
    r2 = [(id)r1 activePlatter];
    r3 = [self systemDock];
    r4 = [(id)r3 items];
    r5 = [(id)r4 count];
    if (!r2) goto label_0x0d3df0;
    if (!r5) goto label_0x0d3df0;
    r6 = [(id)r2 bounds];
    r7 = [systemTabAtGesture locationInView:r2];
    r8 = DY_SDK_CALL(CGRectContainsPoint, r7, v30, r2);
    if (!r8) goto label_0x0d3dec;
    r9 = DY_SDK_CALL(CGRectGetMinX, r8, v30, r2);
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, v30, r2);
    r11 = [self systemDock];
    r12 = [(id)r11 effectiveUserInterfaceLayoutDirection];
    if (((r12 == 1) ? (r5 + v8) : v25) >= r5) goto label_0x0d3dec;
    r13 = [self systemHasAvatar];
    if (((r12 == 1) ? (r5 + v8) : v25)) goto label_0x0d3e04;
    if (!(r13 & 1)) goto label_0x0d3e04;

label_0x0d3dec: ;
    return 0;
    r14 = [self systemHasAvatar];
    r15 = [self systemTabButtons];
    r16 = [(id)r15 count];
    if (0 >= r16) goto label_0x0d3e50;
    r17 = [self systemTabButtons];
    r18 = [(id)r17 objectAtIndexedSubscript:0];
    goto label_0x0d3e54;

label_0x0d3e50: ;
    goto label_0x0d3df0;

label_0x0d3df0: ;
label_0x0d3e04: ;
label_0x0d3e54: ;
    return (id)DYVal();
}

// [0x0d3e5c..0x0d3e98]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2;
    r1 = [self systemTabAtGesture:gestureRecognizerShouldBegin];
    r2 = [TKKSRuntime safeBoolFrom:r1 selectors:@[@"canHandleLongPress"] defaultValue:0];
    return r2;
}

// [0x0d3e98..0x0d3f68]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = gestureRecognizer.view;
    r2 = [self systemDock];
    if (r1 == r2) goto label_0x0d3ee4;
    goto label_0x0d3f50;

label_0x0d3ee4: ;
    r3 = shouldRecognizeSimultaneouslyWithGestureRecognizer.view;
    r4 = [0 systemDock];
    if (r3 == r4) goto label_0x0d3f44;
    r5 = shouldRecognizeSimultaneouslyWithGestureRecognizer.view;
    r6 = [0 systemDock];
    r7 = [(id)r5 isDescendantOfView:r6];
    goto label_0x0d3f48;

label_0x0d3f44: ;
    return 1;

label_0x0d3f48: ;
label_0x0d3f50: ;
    return (BOOL)DYVal();
}

// [0x0d3f68..0x0d40bc]
- (void)forwardStationarySystemPress:(id)forwardStationarySystemPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    r1 = [self systemDock];
    r2 = [forwardStationarySystemPress locationInView:r1];
    r3 = [forwardStationarySystemPress state];
    if (r3 != 1) goto label_0x0d3fd4;
    r4 = [self setSystemPressOrigin:r1];
    r5 = [self systemTabAtGesture:forwardStationarySystemPress];
    r6 = [self setPressedSystemTab:r5];
    goto label_0x0d4010;
    r7 = [forwardStationarySystemPress state];
    if (r7 != 2) goto label_0x0d401c;
    r8 = [self systemPressOrigin];
    r9 = [self systemPressOrigin];
    r10 = DY_SDK_CALL(hypot, r9, v30, r5);
    if (forwardStationarySystemPress <= 6) goto label_0x0d4010;
    r11 = [self setPressedSystemTab:0];

label_0x0d4010: ;
    return;
    r12 = [forwardStationarySystemPress state];
    if (r12 != 3) goto label_0x0d40ac;
    r13 = [self pressedSystemTab];
    r14 = [self setPressedSystemTab:0];
    r15 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtonHandleLongPress:gestureRecognizer:", 0);
    if (!r13) goto label_0x0d3fcc;
    r16 = [self systemTabAtGesture:forwardStationarySystemPress];
    if (r16 != r13) goto label_0x0d40a4;
    r17 = [self tabController];
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, r17, r15, forwardStationarySystemPress);
    if (!(r18 & 1)) goto label_0x0d3fcc;
    r19 = [self tabController];
    r20 = objc_msgSend(r19, r15, r13);
    goto label_0x0d3fcc;
    r21 = [forwardStationarySystemPress state];
    if (r21 == 4) goto label_0x0d4008;
    goto label_0x0d4010;

label_0x0d3fcc: ;
label_0x0d3fd4: ;
label_0x0d4008: ;
label_0x0d401c: ;
label_0x0d40a4: ;
label_0x0d40ac: ;
    return;
}

// [0x0d40bc..0x0d413c]
- (void)beginColumnDockHandoff {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v2, v29;
    r1 = DY_SDK_CALL(CACurrentMediaTime, self);
    r2 = [self setColumnHandoffUntil:v2];
    *(v29 - 0x28) = /* weak */ self;
    r3 = DY_SDK_CALL(dispatch_time, 0, 0x26be3680);
    r4 = DY_SDK_CALL(dispatch_after, r3, dispatch_main_q, &local_0x8);
    return;
}

// [0x0d413c..0x0d41e4]
- (BOOL)keepsDockDuringColumnHandoff {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self systemDock];
    r2 = [(id)r1 activePlatter];
    if (!r2) goto label_0x0d4184;
    r3 = [self avatarCollapsed];
    if (!(r3 & 1)) goto label_0x0d419c;

label_0x0d4184: ;
    return 0;

label_0x0d419c: ;
    r4 = [0 columnHandoffUntil];
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4);
    if (d8 <= d0) goto label_0x0d41b8;
    goto label_0x0d4188;

label_0x0d41b8: ;
    r6 = [1 columnDockSnapshot];
    r7 = [(id)r6 window];
    goto label_0x0d4188;

label_0x0d4188: ;
    return (BOOL)DYVal();
}

// [0x0d41e4..0x0d42c8]
- (void)maskReplacedDockButtonIfNeeded:(id)maskReplacedDockButtonIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0d42b8;
    r3 = [self applied];
    if (!r3) goto label_0x0d42b8;
    r4 = [self systemDock];
    r5 = [(id)r4 activePlatter];
    r6 = [self systemDock];
    r7 = [(id)r5 isDescendantOfView:r6];
    if (!(r7 & 1)) goto label_0x0d4268;
    goto label_0x0d427c;
    r8 = [self avatarCollapsed];
    if (!(r8 & 1)) goto label_0x0d42b8;

label_0x0d427c: ;
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, maskReplacedDockButtonIfNeeded, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarButton"));
    if (!(r9 & 1)) goto label_0x0d42b8;
    r10 = [self bar];
    r11 = [maskReplacedDockButtonIfNeeded isDescendantOfView:r10];
    if (!r11) goto label_0x0d42b8;
    r12 = [self maskNativeDockButton:maskReplacedDockButtonIfNeeded];
    return;

label_0x0d4268: ;
label_0x0d42b8: ;
    return;
}

// [0x0d42c8..0x0d451c]
- (void)hideColumnDockSnapshot:(id)hideColumnDockSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v30;
    r1 = [TKKSConfig shared];
    r2 = [self bar];
    r3 = [(id)r1 homeDockEnabled];
    if (!r3) goto label_0x0d435c;
    r4 = [self applied];
    if (!r4) goto label_0x0d435c;
    r5 = [(id)r2 window];
    if (!r5) goto label_0x0d4358;
    r6 = [(id)r2 isHidden];
    if ((r6 & 1)) goto label_0x0d4358;
    r7 = [(id)r2 alpha];
    if (hideColumnDockSnapshot > 0.05) goto label_0x0d4358;
    r8 = hideColumnDockSnapshot.bounds;
    r9 = DY_SDK_CALL(CGRectIsEmpty, r8, v30, hideColumnDockSnapshot);
    if (!(r9 & 1)) goto label_0x0d4370;
    return;
    r10 = [UIImageView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, hideColumnDockSnapshot, r10, hideColumnDockSnapshot);
    if (!(r11 & 1)) goto label_0x0d4358;
    if (hideColumnDockSnapshot == r2) goto label_0x0d4358;
    r12 = [(id)r2 isDescendantOfView:hideColumnDockSnapshot];
    if ((r12 & 1)) goto label_0x0d4358;
    r13 = [hideColumnDockSnapshot isDescendantOfView:r2];
    if ((r13 & 1)) goto label_0x0d435c;
    r14 = [self systemDock];
    r15 = [(id)r14 activePlatter];
    if (r15) goto label_0x0d43d0;
    r16 = [self avatarCollapsed];
    if (!r16) goto label_0x0d4358;

label_0x0d43d0: ;
    r17 = [self columnDockSnapshot];
    if (r17 == hideColumnDockSnapshot) goto label_0x0d435c;
    r18 = [self beginColumnDockHandoff];
    r19 = [self setColumnDockSnapshot:hideColumnDockSnapshot];
    r20 = DY_SDK_CALL(objc_getAssociatedObject, hideColumnDockSnapshot, g_data_0x88b350, hideColumnDockSnapshot);
    if (!r20) goto label_0x0d4454;
    r21 = hideColumnDockSnapshot.layer;
    r22 = [(id)r21 mask];
    if (r22 == r20) goto label_0x0d4358;

label_0x0d4454: ;
    r23 = [self columnSnapshotMasks];
    r24 = hideColumnDockSnapshot.layer;
    r25 = [(id)r24 mask];
    if (r25) goto label_0x0d44a0;
    r26 = [NSNull null];
    r27 = [(id)r23 setObject:r26 forKey:hideColumnDockSnapshot];
    if (r25) goto label_0x0d44b0;
    r28 = CALayer.layer;
    r29 = DY_SDK_CALL(objc_setAssociatedObject, hideColumnDockSnapshot, g_data_0x88b350, r28, 1);
    r30 = [CATransaction begin];
    r31 = [CATransaction setDisableActions:1];
    r32 = hideColumnDockSnapshot.layer;
    r33 = [(id)r32 setMask:r28];
    r34 = [CATransaction commit];
    r35 = [TKKSRuntime log:@"[HomeDock] column transition snapshot suppressed"];
    goto label_0x0d4358;

label_0x0d4358: ;
label_0x0d435c: ;
label_0x0d4370: ;
label_0x0d44a0: ;
label_0x0d44b0: ;
    return;
}

// [0x0d451c..0x0d4834]
- (void)tabBar:(id)tabBar didSelectItem:(id)didSelectItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self resetIdleShrinkTimer];
    r2 = [tabBar items];
    r3 = [(id)r2 indexOfObjectIdenticalTo:didSelectItem];
    r4 = [self systemDock];
    if (tabBar == r4) goto label_0x0d4588;
    r5 = [self systemHasAvatar];
    if (r3) goto label_0x0d459c;
    if (!(r5 & 1)) goto label_0x0d459c;
    return;

label_0x0d459c: ;
    r6 = [self systemDock];
    r7 = [(id)r6 activePlatter];
    if (!r7) goto label_0x0d458c;
    r8 = [self systemHasAvatar];
    r9 = [self systemTabButtons];
    r10 = [(id)r9 count];
    if (r3 >= r10) goto label_0x0d458c;
    r11 = [self systemTabButtons];
    r12 = [(id)r11 objectAtIndexedSubscript:r3];
    r13 = [(id)r12 isHidden];
    if ((r13 & 1)) goto label_0x0d4588;
    r14 = [(id)r12 window];
    r15 = [self bar];
    r16 = [(id)r15 window];
    if (r14 != r16) goto label_0x0d4588;
    r17 = [self tabController];
    r18 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", r3);
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, r17, r18, r3);
    if (!(r19 & 1)) goto label_0x0d4814;
    r20 = DY_SDK_CALL(CACurrentMediaTime, r19, r18, r3);
    r21 = [self lastSystemTapButton];
    if (r21 != r12) goto label_0x0d46c0;
    r22 = [self lastSystemTapTime];
    if ((d8 - d0) ls 0.25) goto label_0x0d481c;

label_0x0d46c0: ;
    r23 = [self setLastSystemTapButton:r12];
    r24 = [self setLastSystemTapTime:r12];
    r25 = [tabBar selectedItem];
    if (r25 == didSelectItem) goto label_0x0d46fc;
    r26 = [tabBar setSelectedItem:didSelectItem];

label_0x0d46fc: ;
    if (!0) goto label_0x0d4720;
    r27 = [self setLastSystemTapButton:0];
    r28 = [TKKSRuntime safePerformVoid:r12 selectorName:@"handleDoubleClick"];
    goto label_0x0d4814;
    r29 = [self setLastSystemTapButton:r12];
    r30 = [self setLastSystemTapTime:r12];
    r31 = [self systemHasAvatar];
    r32 = [self systemTabChoices];
    r33 = [(id)r32 count];
    if (r25 >= r33) goto label_0x0d47bc;
    r34 = [self systemTabChoices];
    r35 = [(id)r34 objectAtIndexedSubscript:r25];
    r36 = [(id)r35 objectForKeyedSubscript:@"id"];
    r37 = [(id)r36 length];
    if (!r37) goto label_0x0d47a4;
    r38 = [self setLastSyncedChoiceID:r36];
    r39 = [(id)r36 isEqualToString:@"home"];
    if (!r39) goto label_0x0d47b8;
    r40 = [self beginColumnDockHandoff];

label_0x0d47bc: ;
    r41 = [TKKSRuntime safeObjectFrom:r12 selectors:@[@"singleTapGes"]];
    r42 = [TKKSRuntime log:@"[HomeDock] UIKit selected tab %lu"];
    r43 = objc_msgSend(r17, r18, r12);
    r44 = [self setSystemTabNeedsSelection:1];
    r45 = [self scheduleDock];
    goto label_0x0d4588;

label_0x0d481c: ;
    r46 = [r35[0xf60] safeBoolFrom:r12 selectors:@[@"canHandleDoubleClick"] defaultValue:0];
    goto label_0x0d46c4;

label_0x0d4588: ;
label_0x0d458c: ;
label_0x0d46c4: ;
label_0x0d4720: ;
label_0x0d47a4: ;
label_0x0d47b8: ;
label_0x0d4814: ;
    return;
}

// [0x0d4834..0x0d4ab4]
- (void)handleFallbackTabTap:(id)handleFallbackTabTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self resetIdleShrinkTimer];
    r2 = [handleFallbackTabTap tag];
    r3 = [self fallbackNativeButtons];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x0d4a8c;
    r5 = [self fallbackNativeButtons];
    r6 = [(id)r5 objectAtIndexedSubscript:r2];
    if (!r6) goto label_0x0d4a88;
    r7 = [(id)r6 isHidden];
    if ((r7 & 1)) goto label_0x0d4a88;
    r8 = [(id)r6 window];
    r9 = [self bar];
    r10 = [(id)r9 window];
    if (r8 != r10) goto label_0x0d4a88;
    r11 = [self tabController];
    if (r11) goto label_0x0d4958;
    r12 = [self bar];

label_0x0d491c: ;
    r13 = [(id)r12 nextResponder];
    if (!r13) goto label_0x0d4954;
    r14 = [UITabBarController class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x0d491c;
    r16 = [self setTabController:r13];
    r17 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", r14, r13);
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, r17, r13);
    if (!(r18 & 1)) goto label_0x0d4a84;
    r19 = DY_SDK_CALL(CACurrentMediaTime, r18, r17, r13);
    r20 = [self lastFallbackTapButton];
    if (r20 != r6) goto label_0x0d499c;
    r21 = [self lastFallbackTapTime];
    if ((d8 - d0) ls 0.25) goto label_0x0d4a98;

label_0x0d499c: ;
    r22 = [self setLastFallbackTapButton:r6];
    r23 = [self setLastFallbackTapTime:r6];
    r24 = [self setSelectedNativeButton:r6];
    r25 = [self fallbackChoices];
    r26 = [(id)r25 count];
    if (r2 >= r26) goto label_0x0d4a2c;
    r27 = [self fallbackChoices];
    r28 = [(id)r27 objectAtIndexedSubscript:r2];
    r29 = [(id)r28 objectForKeyedSubscript:@"id"];
    r30 = [(id)r29 length];
    if (!r30) goto label_0x0d4a28;
    r31 = [self setLastSyncedChoiceID:r29];

label_0x0d4a2c: ;
    if (!0) goto label_0x0d4a4c;
    r32 = [self setLastFallbackTapButton:0];
    r33 = [TKKSRuntime safePerformVoid:r6 selectorName:@"handleDoubleClick"];
    goto label_0x0d4a84;

label_0x0d4a4c: ;
    r34 = [TKKSRuntime safeObjectFrom:r6 selectors:@[@"singleTapGes"]];
    r35 = objc_msgSend(r13, r17, r6);
    r36 = [self scheduleDock];

label_0x0d4a8c: ;
    return;

label_0x0d4a98: ;
    r37 = [TKKSRuntime safeBoolFrom:r6 selectors:@[@"canHandleDoubleClick"] defaultValue:0];
    goto label_0x0d49a0;

label_0x0d4954: ;
label_0x0d4958: ;
label_0x0d49a0: ;
label_0x0d4a28: ;
label_0x0d4a84: ;
label_0x0d4a88: ;
    return;
}

// [0x0d4ab4..0x0d4b98]
- (void)handleFallbackTabLongPress:(id)handleFallbackTabLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    r1 = [handleFallbackTabLongPress state];
    if (r1 != 1) goto label_0x0d4b8c;
    r2 = handleFallbackTabLongPress.view;
    r3 = [(id)r2 tag];
    r4 = [self fallbackNativeButtons];
    r5 = [(id)r4 count];
    if (r3 >= r5) goto label_0x0d4b88;
    r6 = [self fallbackNativeButtons];
    r7 = [(id)r6 objectAtIndexedSubscript:r3];
    r8 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtonHandleLongPress:gestureRecognizer:", v30, r3);
    if (!r7) goto label_0x0d4b84;
    r9 = [(id)r7 isHidden];
    if ((r9 & 1)) goto label_0x0d4b84;
    r10 = [self tabController];
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, r10, r8, r3);
    if (!(r11 & 1)) goto label_0x0d4b84;
    r12 = [self tabController];
    r13 = objc_msgSend(r12, r8, r7);

label_0x0d4b8c: ;
    return;

label_0x0d4b84: ;
label_0x0d4b88: ;
    return;
}

// [0x0d4b98..0x0d57c4] // Keys: DYInsDockCustomIconsEnabled
- (void)updateFallbackProxyTabs:(id)updateFallbackProxyTabs choices:(id)choices navigationFrame:(CGRect)navigationFrame layoutCount:(NSUInteger)layoutCount slotOffset:(NSUInteger)slotOffset selectedIdx:(NSUInteger)selectedIdx showsTitles:(BOOL)showsTitles light:(BOOL)light hidden:(BOOL)hidden {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154;
    DYVal local_0x110, local_0x150, local_0x1d0, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v5, v8;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self fallbackTabButtons];
    if (!r1) goto label_0x0d4c04;
    if (!(v29[0x11] & 1)) goto label_0x0d4c24;
    goto label_0x0d4f2c;

label_0x0d4c04: ;
    r2 = [NSMutableArray array];
    r3 = [self setFallbackTabButtons:r2];
    if ((v29[0x11] & 1)) goto label_0x0d4f2c;
    r4 = updateFallbackProxyTabs.count;
    if (!navigationFrame) goto label_0x0d4f2c;
    if (!r4) goto label_0x0d4f2c;
    r5 = [self setFallbackNativeButtons:updateFallbackProxyTabs];
    r6 = updateFallbackProxyTabs.count;
    r7 = [NSMutableArray arrayWithCapacity:r6];
    r8 = [updateFallbackProxyTabs countByEnumeratingWithState:&local_0xd0 objects:&local_0x150 count:16];
    if (!r8) goto label_0x0d4ce4;

label_0x0d4c8c: ;

label_0x0d4c90: ;
    if ((*v8) == (*v29[0x10])) goto label_0x0d4ca0;
    r9 = DY_SDK_CALL(objc_enumerationMutation, updateFallbackProxyTabs);

label_0x0d4ca0: ;
    r10 = [choices objectForKey:v8[0]];
    r11 = [(id)r7 addObject:((r10 == 0) ? NSDictionary0__struct : r10)];
    if ((0 + 1) < r8) goto label_0x0d4c90;
    r12 = [updateFallbackProxyTabs countByEnumeratingWithState:&local_0xd0 objects:&local_0x150 count:16];
    if (r12) goto label_0x0d4c8c;

label_0x0d4ce4: ;
    r13 = [self setFallbackChoices:r7];

label_0x0d4d34: ;
    r14 = [self fallbackTabButtons];
    r15 = [(id)r14 count];
    r16 = updateFallbackProxyTabs.count;
    if (r15 >= r16) goto label_0x0d4fb0;
    r17 = [UIButton buttonWithType:0];
    r18 = [UIColor clearColor];
    r19 = [(id)r17 setBackgroundColor:r18];
    r20 = [(id)r17 setClipsToBounds:0];
    r21 = DY_SDK_CALL(objc_setAssociatedObject, r17, g_data_0x88b358, kCFBooleanTrue, 1);
    r22 = [(id)r17 addTarget:self action:1 forControlEvents:64];
    r23 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:1];
    r24 = [(id)r23 setMinimumPressDuration:self];
    r25 = [(id)r17 addGestureRecognizer:r23];
    r26 = [[UIImageView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r27 = [(id)r26 setTag:0x238d];
    r28 = [(id)r26 setContentMode:1];
    r29 = [(id)r26 setUserInteractionEnabled:0];
    r30 = [(id)r17 addSubview:r26];
    r31 = [[UILabel alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r32 = [(id)r31 setTag:0x238e];
    r33 = [(id)r31 setTextAlignment:1];
    r34 = [(id)r31 setLineBreakMode:4];
    r35 = [(id)r31 setUserInteractionEnabled:0];
    r36 = [(id)r17 addSubview:r31];
    r37 = [[UILabel alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r38 = [(id)r37 setTag:0x238f];
    r39 = [UIColor colorWithRed:0x238f green:1 blue:64 alpha:v5];
    r40 = [(id)r37 setBackgroundColor:r39];
    r41 = [UIColor whiteColor];
    r42 = [(id)r37 setTextColor:r41];
    r43 = [UIFont systemFontOfSize:r41 weight:1];
    r44 = [(id)r37 setFont:r43];
    r45 = [(id)r37 setTextAlignment:1];
    r46 = [(id)r37 setClipsToBounds:1];
    r47 = [(id)r37 setHidden:1];
    r48 = [(id)r37 setUserInteractionEnabled:0];
    r49 = [(id)r17 addSubview:r37];
    r50 = [self dockPresentation];
    r51 = [(id)r50 addSubview:r17];
    r52 = [self fallbackTabButtons];
    r53 = [(id)r52 addObject:r17];
    goto label_0x0d4d34;
    r54 = [@selector(iconOnlyMode) fallbackTabButtons];
    r55 = [(id)r54 countByEnumeratingWithState:&local_0x110 objects:&local_0x1d0 count:16];
    if (!r55) goto label_0x0d4f94;

label_0x0d4f58: ;

label_0x0d4f5c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0d4f6c;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x0d4f6c: ;
    r57 = [v8[0] setHidden:1];
    if ((0 + 1) < r55) goto label_0x0d4f5c;
    r58 = [(id)r54 countByEnumeratingWithState:&local_0x110 objects:&local_0x1d0 count:16];
    if (r58) goto label_0x0d4f58;
    r59 = [@selector(iconOnlyMode) selection];
    r60 = [(id)r59 setHidden:1];
    goto label_0x0d57a0;
    r61 = NSUserDefaults.standardUserDefaults;
    r62 = [(id)r61 boolForKey:@"DYInsDockCustomIconsEnabled"];
    r63 = [TKKSConfig shared];
    r64 = [(id)r63 dockHidesUnreadBadges];
    r65 = DY_SDK_CALL(CGRectGetMinX, r63, @"DYInsDockCustomIconsEnabled", &local_0x1d0);
    r66 = DY_SDK_CALL(CGRectGetWidth, r65, @"DYInsDockCustomIconsEnabled", &local_0x1d0);
    r67 = DY_SDK_CALL(CGRectGetHeight, r66, @"DYInsDockCustomIconsEnabled", &local_0x1d0);

label_0x0d50bc: ;
    r68 = [self fallbackTabButtons];
    r69 = [(id)r68 count];
    if (0 >= r69) goto label_0x0d56b8;
    r70 = [self fallbackTabButtons];
    r71 = [(id)r70 objectAtIndexedSubscript:0];
    r72 = updateFallbackProxyTabs.count;
    if (0 >= r72) goto label_0x0d5250;
    r73 = [(id)r71 setHidden:0];
    r74 = [(id)r71 setTag:0];
    r75 = [(id)r71 superview];
    r76 = [self dockPresentation];
    if (r75 == r76) goto label_0x0d5164;
    r77 = [self dockPresentation];
    r78 = [(id)r77 addSubview:r71];

label_0x0d5164: ;
    r79 = DY_SDK_CALL(CGRectGetMinY);
    r80 = [(id)r71 frame];
    r81 = DY_SDK_CALL(CGRectEqualToRect, r80);
    if ((r81 & 1)) goto label_0x0d51ac;
    r82 = [(id)r71 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0d51ac: ;
    if (slotOffset != 0) goto label_0x0d51cc;
    r83 = DY_SDK_CALL(CGRectInset);
    r84 = [(id)r59 objectAtIndexedSubscript:0];
    r85 = [(id)r84 objectForKeyedSubscript:@"id"];
    if (!r62) goto label_0x0d5258;
    r86 = [((r85 == 0) ? @"" : r85) length];
    if (!r86) goto label_0x0d5264;
    r87 = [@"dock_" stringByAppendingString:((r85 == 0) ? @"" : r85)];
    r88 = hook_or_fn_0x492c50(r87, ((r85 == 0) ? @"" : r85));
    goto label_0x0d5268;
    r89 = [(id)r71 setHidden:1];
    goto label_0x0d56ac;

label_0x0d5258: ;
    goto label_0x0d5268;

label_0x0d5264: ;

label_0x0d5268: ;
    r90 = [(id)r71 viewWithTag:0x238d];
    r91 = [(id)r71 viewWithTag:0x238e];
    r92 = [(id)r71 viewWithTag:0x238f];
    r93 = [UIColor colorWithWhite:0x238f alpha:v3];
    if (!0) goto label_0x0d5310;
    r94 = [0 imageWithRenderingMode:1];
    r95 = [(id)r90 setImage:r94];
    r96 = [(id)r90 setAlpha:0.8];
    r97 = [(id)r90 setContentMode:1];
    goto label_0x0d5450;

label_0x0d5310: ;
    r98 = [(id)r84 objectForKeyedSubscript:@"symbol"];
    if (slotOffset != 0) goto label_0x0d537c;
    r99 = [((r98 == 0) ? @"circle" : r98) isEqualToString:@"plus"];
    if ((r99 & 1)) goto label_0x0d537c;
    r100 = [((r98 == 0) ? @"circle" : r98) stringByAppendingString:@".fill"];

label_0x0d537c: ;
    r101 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r102 = [UIImage systemImageNamed:r100 withConfiguration:r101];
    if (!r102) goto label_0x0d53c8;
    goto label_0x0d5408;

label_0x0d53c8: ;
    r103 = [(id)r84 objectForKeyedSubscript:@"symbol"];
    r104 = [r102[0xce8] systemImageNamed:((r103 == 0) ? @"circle" : r103) withConfiguration:r101];
    r105 = [(id)r104 imageWithRenderingMode:2];
    r106 = [(id)r90 setImage:r105];
    r107 = [(id)r90 setTintColor:r93];
    r108 = [(id)r90 setAlpha:1];
    r109 = [(id)r90 setContentMode:4];
    r110 = [(id)r71 bounds];
    r111 = DY_SDK_CALL(CGRectGetWidth, r110, 4, r101);
    r112 = [(id)r71 bounds];
    r113 = DY_SDK_CALL(CGRectGetHeight, r112, 4, r101);
    if (!selectedIdx) goto label_0x0d5560;
    r114 = [(id)r84 objectForKeyedSubscript:@"title"];
    r115 = [(id)r114 length];
    if (!r115) goto label_0x0d5560;
    r116 = [(id)r91 setHidden:0];
    r117 = [(id)r84 objectForKeyedSubscript:@"title"];
    r118 = [(id)r91 setText:r117];
    r119 = [(id)r91 setTextColor:r93];
    r120 = [UIFont systemFontOfSize:r93 weight:r101];
    r121 = [(id)r91 setFont:r120];
    r122 = [(id)r90 setFrame:CGRectMake(((d8 + -24) * d14), 13, 24, d3)];
    goto label_0x0d5598;

label_0x0d5560: ;
    r123 = [(id)r91 setHidden:1];

label_0x0d5598: ;
    r124 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    if (!(r64 & 1)) goto label_0x0d55ac;
    goto label_0x0d55d0;
    r125 = [updateFallbackProxyTabs objectAtIndexedSubscript:0];
    r126 = hook_or_fn_0x0dd12c(r125, 0);

label_0x0d55d0: ;
    r127 = [(id)r126 length];
    if (!r127) goto label_0x0d5668;
    r128 = [(id)r92 setHidden:0];
    r129 = [(id)r92 setText:r126];
    r130 = [(id)r92 sizeThatFits:r126];
    r131 = [(id)r92 layer];
    r132 = [(id)r131 setCornerRadius:7.5];
    r133 = [(id)r90 frame];
    r134 = DY_SDK_CALL(CGRectGetMaxX, r133, r126);
    r135 = [(id)r90 frame];
    r136 = DY_SDK_CALL(CGRectGetMinY, r135, r126);
    r137 = [(id)r92 setFrame:CGRectMake((((d8 - d9) + -4) + -3), -3, d2, 15)];
    goto label_0x0d5670;

label_0x0d5668: ;
    r138 = [(id)r92 setHidden:1];

label_0x0d5670: ;
    r139 = [self dockPresentation];
    r140 = [(id)r139 bringSubviewToFront:r71];
    goto label_0x0d50bc;

label_0x0d56b8: ;
    r141 = DY_SDK_CALL(CGRectIsNull);
    if ((r141 & 1)) goto label_0x0d5784;
    if (!v29[0x10]) goto label_0x0d56ec;
    goto label_0x0d56f8;

label_0x0d56ec: ;

label_0x0d56f8: ;
    r142 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r143 = [self selection];
    r144 = [(id)r143 setGlassTintColor:r142];
    r145 = [self selection];
    r146 = [(id)r145 frame];
    r147 = DY_SDK_CALL(CGRectEqualToRect, r146, r142);
    if ((r147 & 1)) goto label_0x0d5764;
    r148 = [self selection];
    r149 = [(id)r148 setFrame:CGRectMake(d0, d1, d2, d3)];
    r150 = DY_SDK_CALL(CGRectGetHeight, r148, r142);
    r151 = [self selection];
    r152 = [(id)r151 setCornerRadius:d0];

label_0x0d5784: ;
    r153 = [self selection];
    r154 = [(id)r153 setHidden:r141];
    if ((*stack_chk_guard) != v8) goto label_0x0d57c0;
    return;

label_0x0d57c0: ;

label_0x0d4c24: ;
label_0x0d4f2c: ;
label_0x0d4f94: ;
label_0x0d4fb0: ;
label_0x0d51cc: ;
label_0x0d5250: ;
label_0x0d5408: ;
label_0x0d5450: ;
label_0x0d55ac: ;
label_0x0d56ac: ;
label_0x0d5764: ;
label_0x0d57a0: ;
    return;
}

// [0x0d57c4..0x0d5990]
- (void)installClearEffectOnPlatter:(id)installClearEffectOnPlatter {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal w1;
    r1 = [UIGlassEffect effectWithStyle:1];
    r2 = [(id)r1 setInteractive:1];
    r3 = [TKKSRuntime safeIntegerFrom:r1 selectors:@[@"style"] defaultValue:-1];
    r4 = [self platterAcceptsGlassEffect];
    if (!r4) goto label_0x0d58e4;
    r5 = [installClearEffectOnPlatter valueForKey:@"glassEffect"];
    r6 = [UIGlassEffect class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"glassEffect", @[@"style"]);
    if (!(r7 & 1)) goto label_0x0d5858;
    r8 = [(id)r5 isInteractive];
    r9 = [(id)r1 setInteractive:r8];

label_0x0d5858: ;
    if (!r5) goto label_0x0d5870;
    r10 = [UIGlassEffect class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r10);
    if (!(r11 & 1)) goto label_0x0d58b8;
    r12 = hook_or_fn_0x0dce88(r5, r1, r3);
    if ((r12 & 1)) goto label_0x0d5898;
    r13 = [installClearEffectOnPlatter setValue:r1 forKey:@"glassEffect"];
    r14 = [installClearEffectOnPlatter setNeedsLayout];
    r15 = [installClearEffectOnPlatter layoutIfNeeded];

label_0x0d5898: ;
    r16 = [installClearEffectOnPlatter valueForKey:@"glassEffect"];
    goto label_0x0d58bc;

label_0x0d58b8: ;
    goto label_0x0d58e8;
    if (w1 != 1) goto label_0x0d598c;
    r17 = DY_SDK_CALL(objc_begin_catch, r5);
    r18 = [self setPlatterAcceptsGlassEffect:0];
    r19 = DY_SDK_CALL(objc_end_catch, r17, 0);

label_0x0d58e4: ;
    r20 = [self setRequestedPlatterEffect:r1];
    r21 = hook_or_fn_0x0dce88(0, r1, r3);
    if ((r21 & 1)) goto label_0x0d5974;
    r22 = [self platterBackgroundEffectView];
    r23 = [(id)r22 isDescendantOfView:installClearEffectOnPlatter];
    if ((r23 & 1)) goto label_0x0d5938;
    r24 = hook_or_fn_0x0dcf44(installClearEffectOnPlatter, installClearEffectOnPlatter, 5);
    r25 = [self setPlatterBackgroundEffectView:r24];
    if (!r24) goto label_0x0d5970;
    r26 = [(id)r24 effect];
    r27 = hook_or_fn_0x0dce88(r26, r1, r3);
    if ((r27 & 1)) goto label_0x0d5970;
    r28 = [(id)r24 setEffect:r1];
    return;
    r29 = DY_SDK_CALL(objc_end_catch, installClearEffectOnPlatter, r1, r1);
    r30 = __Unwind_Resume(installClearEffectOnPlatter, r1, r1);

label_0x0d5870: ;
label_0x0d58bc: ;
label_0x0d58e8: ;
label_0x0d5938: ;
label_0x0d5970: ;
label_0x0d5974: ;
label_0x0d598c: ;
    return;
}

// [0x0d5990..0x0d5aa4]
- (void)applyHomeCapsuleMaterial:(id)applyHomeCapsuleMaterial refresh:(BOOL)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x30, local_0x8;
    r1 = hook_or_fn_0x038560(applyHomeCapsuleMaterial, 26, 0, 0);
    if (!r1) goto label_0x0d5a98;
    r2 = [applyHomeCapsuleMaterial overrideUserInterfaceStyle];
    if (!r2) goto label_0x0d59c4;
    r3 = [applyHomeCapsuleMaterial setOverrideUserInterfaceStyle:0];

label_0x0d59c4: ;
    r4 = [self styledPlatter];
    if (r4 == applyHomeCapsuleMaterial) goto label_0x0d59fc;
    r5 = [self setStyledPlatter:applyHomeCapsuleMaterial];
    r6 = [self setPlatterAcceptsGlassEffect:1];
    r7 = [self setPlatterBackgroundEffectView:0];
    goto label_0x0d5a00;

label_0x0d59fc: ;
    if (!refresh) goto label_0x0d5a98;

label_0x0d5a00: ;
    r8 = applyHomeCapsuleMaterial.window;
    if (!r8) goto label_0x0d5a6c;
    r9 = [self systemDock];
    r10 = [applyHomeCapsuleMaterial isDescendantOfView:r9];
    if (!r10) goto label_0x0d5a6c;
    r11 = [UIView performWithoutAnimation:&local_0x30];

label_0x0d5a6c: ;
    r12 = [self platterMaterialCheckQueued];
    if ((r12 & 1)) goto label_0x0d5a98;
    r13 = [self setPlatterMaterialCheckQueued:1];
    r14 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 1);
    return;

label_0x0d5a98: ;
    return;
}

// [0x0d5aa4..0x0d6d48]
- (BOOL)prepareSystemDock:(id)prepareSystemDock choices:(id)choices frame:(CGRect)frame compactFrame:(CGRect)compactFrame spacing:(NSInteger)spacing light:(BOOL)light showsTitles:(BOOL)showsTitles hasAvatar:(BOOL)hasAvatar {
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
    DYVal r209, r210;
    DYVal local_0x138, local_0x170, local_0x1a0, local_0x1d0, local_0x210, local_0x258, local_0x290, local_0x2d8, local_0x358, local_0xd8;
    DYVal stack_chk_guard, v0, v2, v3, v8, w8;
    double d0 = 0.0, d1 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x038560(choices, 26, 0, 0);
    if (!r1) goto label_0x0d5e04;
    r2 = [self keepsDockDuringColumnHandoff];
    r3 = [self tabController];
    if (r3) goto label_0x0d5b70;
    r4 = [self bar];

label_0x0d5b38: ;
    r5 = [(id)r4 nextResponder];
    if (!r5) goto label_0x0d5b6c;
    r6 = [UITabBarController class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x0d5b38;
    r8 = [self setTabController:r5];

label_0x0d5b70: ;
    r9 = [self tabController];
    r10 = DY_SDK_CALL(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:");
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, r10);
    if (!(r11 & 1)) goto label_0x0d5e04;
    r12 = prepareSystemDock.count;
    r13 = [NSMutableArray arrayWithCapacity:v2];
    r14 = [prepareSystemDock countByEnumeratingWithState:&local_0x290 objects:&local_0x358 count:16];
    if (!r14) goto label_0x0d5cd0;

label_0x0d5c0c: ;

label_0x0d5c10: ;
    if ((*v8) == (*v8)) goto label_0x0d5c20;
    r15 = DY_SDK_CALL(objc_enumerationMutation, prepareSystemDock);

label_0x0d5c20: ;
    r16 = [choices objectForKey:v8[0]];
    r17 = [(id)r16 objectForKeyedSubscript:@"id"];
    r18 = [(id)r17 isEqualToString:@"home"];
    if (!r18) goto label_0x0d5c78;
    r19 = hook_or_fn_0x0ce270(v8[0], @"home");
    if (!r19) goto label_0x0d5c78;
    goto label_0x0d5ca8;

label_0x0d5c78: ;
    if ((r2 & 1)) goto label_0x0d5c90;
    r20 = hook_or_fn_0x0ce220(@{@"id": @"home", @"symbol": @"chevron.left", @"title": @"返回"});
    if ((r20 & 1)) goto label_0x0d5e0c;
    if (!(r18 & 1)) goto label_0x0d5c98;

label_0x0d5c90: ;
    goto label_0x0d5cac;

label_0x0d5c98: ;
    r21 = hook_or_fn_0x0ce190(@{@"id": @"home", @"symbol": @"chevron.left", @"title": @"返回"});
    if ((r21 & 1)) goto label_0x0d5e0c;

label_0x0d5ca8: ;
    r22 = [(id)r13 addObject:r16];
    if ((0 + 1) < r14) goto label_0x0d5c10;
    r23 = [prepareSystemDock countByEnumeratingWithState:&local_0x290 objects:&local_0x358 count:16];
    if (r23) goto label_0x0d5c0c;
    r24 = [(id)r16 systemDock];
    if (r24) goto label_0x0d5de0;
    r25 = [[TKKSSystemDockBar alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r26 = [(id)r25 setDelegate:r16];
    r27 = [UIColor clearColor];
    r28 = [(id)r25 setBackgroundColor:r27];
    r29 = [[TKKSSystemDockPress alloc] initWithTarget:r16 action:@selector(forwardStationarySystemPress:)];
    r30 = [(id)r29 setMinimumPressDuration:r16];
    r31 = [(id)r29 setCancelsTouchesInView:0];
    r32 = [(id)r29 setDelaysTouchesEnded:0];
    r33 = [(id)r29 setDelegate:r16];
    r34 = [(id)r25 addGestureRecognizer:r29];
    r35 = [(id)r16 setSystemDock:r25];
    r36 = [[TKKSOrbitalRimGlowView alloc] initWithCornerRadius:r25];
    r37 = [(id)r16 setSystemRim:r36];
    r38 = [(id)r16 systemRim];
    r39 = [(id)r38 setGlowEnabled:0];
    r40 = [(id)r16 systemRim];
    r41 = [(id)r40 setUserInteractionEnabled:0];
    r42 = [(id)r16 systemRim];
    r43 = [(id)r42 setAccessibilityElementsHidden:1];

label_0x0d5de0: ;
    if (g_data_0x88b998) goto label_0x0d5e30;
    if (!DY_SDK_CALL(NSClassFromString, @"UIKit._UITabBarPlatterView")) goto label_0x0d5e1c;
    g_data_0x88b998 = DY_SDK_CALL(NSClassFromString, @"UIKit._UITabBarPlatterView");
    goto label_0x0d5e30;

label_0x0d5e04: ;
    goto label_0x0d6d24;

label_0x0d5e0c: ;
    goto label_0x0d6d18;

label_0x0d5e1c: ;
    *(0 + 0x998) = DY_SDK_CALL(NSClassFromString, @"_UITabBarPlatterView");
    if (!DY_SDK_CALL(NSClassFromString, @"_UITabBarPlatterView")) goto label_0x0d6b04;

label_0x0d5e30: ;
    r44 = [prepareSystemDock overrideUserInterfaceStyle];
    if (r44 == ((compactFrame != 0) ? 1 : (1 + 1))) goto label_0x0d5ea8;
    r45 = [UIView performWithoutAnimation:&local_0x258];

label_0x0d5ea8: ;
    r46 = [(id)r16 systemTabChoices];
    r47 = [(id)r46 isEqualToArray:r13];
    if (!(r47 & 1)) goto label_0x0d5ef8;
    r48 = [(id)r16 systemTabShowsTitles];
    if (r44 != ((compactFrame != 0) ? 1 : (1 + 1))) goto label_0x0d5efc;
    if (spacing) goto label_0x0d5efc;
    goto label_0x0d5f20;
    r49 = [(id)r13 valueForKey:@"id"];

label_0x0d5f20: ;
    r50 = [prepareSystemDock items];
    r51 = [(id)r50 count];
    r52 = [(id)r13 count];
    if (r51 != r52) goto label_0x0d5f88;
    r53 = [(id)r52 systemTabChoices];
    r54 = [(id)r53 valueForKey:@"id"];
    r55 = [(id)r49 isEqualToArray:r54];
    goto label_0x0d5f8c;

label_0x0d5f88: ;
    if (r2 != 1) goto label_0x0d5fd0;
    if ((0 & 1)) goto label_0x0d5fd0;
    r56 = [prepareSystemDock activePlatter];
    r57 = [(id)r56 isDescendantOfView:prepareSystemDock];
    if (!(r57 & 1)) goto label_0x0d5fd0;
    goto label_0x0d6d18;

label_0x0d5fd0: ;
    r58 = [1 setSystemTabButtons:v2];
    r59 = [1 setSystemHasAvatar:0];
    r60 = [prepareSystemDock semanticContentAttribute];
    if (r60 == 3) goto label_0x0d6004;
    r61 = [prepareSystemDock setSemanticContentAttribute:3];

label_0x0d6004: ;
    r62 = [(id)v0 systemArtworkWidthFactor];
    if (!1) goto label_0x0d60a0;
    if (!0) goto label_0x0d60ac;
    r63 = [UIView performWithoutAnimation:&local_0x210];
    goto label_0x0d62f0;

label_0x0d60a0: ;
    goto label_0x0d632c;

label_0x0d60ac: ;
    r64 = [(id)r13 count];
    r65 = [r13[0xbe0] arrayWithCapacity:r64];
    r66 = [(id)r13 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x2d8 count:16];
    if (!r66) goto label_0x0d6204;

label_0x0d6100: ;

label_0x0d6104: ;
    if ((*v8) == (*&local_0x170)) goto label_0x0d6114;
    r67 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x0d6114: ;
    r68 = hook_or_fn_0x0dc01c(v8[0], spacing, 0, compactFrame);
    r69 = hook_or_fn_0x0dc01c(v8[0], spacing, 1, compactFrame);
    r70 = [[UITabBarItem alloc] initWithTitle:0 image:r68 selectedImage:r69];
    r71 = [v8[0] objectForKeyedSubscript:@"id"];
    r72 = [(id)r71 isEqualToString:@"dockAvatar"];
    if (!r72) goto label_0x0d61bc;
    r73 = [(id)r70 setEnabled:0];
    r74 = [(id)r70 setIsAccessibilityElement:0];
    goto label_0x0d61dc;

label_0x0d61bc: ;
    r75 = [v8[0] objectForKeyedSubscript:@"title"];
    r76 = [(id)r70 setAccessibilityLabel:r75];

label_0x0d61dc: ;
    r77 = [(id)r65 addObject:r70];
    if ((0 + 1) < r66) goto label_0x0d6104;
    r78 = [(id)r13 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x2d8 count:16];
    if (r78) goto label_0x0d6100;

label_0x0d6204: ;
    r79 = [prepareSystemDock setItems:r65 animated:0];
    r80 = [(0 + 1) tabController];
    r81 = [(0 + 1) selectedNativeButton];
    r82 = [(0 + 1) lastSyncedChoiceID];
    r83 = hook_or_fn_0x0db9ac(prepareSystemDock, r13, r80, r81);
    if (r83 != 9223372036854775807) goto label_0x0d6284;
    goto label_0x0d62ec;

label_0x0d6284: ;
    r84 = [prepareSystemDock items];
    r85 = [(id)r84 count];
    if (r83 >= r85) goto label_0x0d62e4;
    r86 = [UIView performWithoutAnimation:&local_0x1a0];

label_0x0d62e4: ;

label_0x0d62ec: ;
    r87 = [(0 + 1) setSystemTabChoices:r13];
    r88 = [(0 + 1) setSystemTabShowsTitles:spacing];
    if ((0 & 1)) goto label_0x0d6324;
    r89 = [(0 + 1) setLastSystemTapButton:0];
    r90 = [(0 + 1) setPressedSystemTab:0];
    r91 = [(0 + 1) setSystemTabNeedsSelection:1];

label_0x0d632c: ;
    r92 = [(0 + 1) bar];
    r93 = [(0 + 1) dockPresentation];
    r94 = prepareSystemDock.superview;
    if (r94 == r93) goto label_0x0d638c;
    r95 = [(0 + 1) publish];
    r96 = [(id)r93 insertSubview:prepareSystemDock aboveSubview:r95];
    r97 = [(id)r92 bounds];
    r98 = [prepareSystemDock activePlatter];
    r99 = [(id)r98 isDescendantOfView:prepareSystemDock];
    if ((1 & 1)) goto label_0x0d63c4;
    if (r2) goto label_0x0d678c;

label_0x0d63c4: ;
    if (w8 != 1) goto label_0x0d6414;
    r100 = [(0 + 1) systemDockSpacing];
    if (r100 != v8) goto label_0x0d6414;
    r101 = [(0 + 1) systemDockTarget];
    r102 = DY_SDK_CALL(CGRectEqualToRect, r101);
    if (!r102) goto label_0x0d6414;
    r103 = [(0 + 1) systemDockParentSize];
    if (d14 == d0) goto label_0x0d678c;

label_0x0d6414: ;
    r104 = DY_SDK_CALL(CGRectGetWidth);
    r105 = DY_SDK_CALL(CGRectGetHeight, r104);
    r106 = [prepareSystemDock setTransform:&local_0x170];
    r107 = [prepareSystemDock setBounds:&local_0x170];
    r108 = [prepareSystemDock setNeedsLayout];
    r109 = [prepareSystemDock layoutIfNeeded];
    r110 = hook_or_fn_0x0dc370(prepareSystemDock, g_data_0x88b998, 8);
    if (!r110) goto label_0x0d6aec;
    r111 = [(id)r110 bounds];
    r112 = [(id)r110 convertRect:prepareSystemDock toView:v3];
    r113 = DY_SDK_CALL(CGRectGetWidth, r112, g_data_0x88b998, prepareSystemDock);
    r114 = DY_SDK_CALL(CGRectGetHeight, r113, g_data_0x88b998, prepareSystemDock);
    if (d15 > 1) goto label_0x0d6924;
    if (1 <= 6) goto label_0x0d660c;
    if ((d3 / d13) <= 110) goto label_0x0d660c;
    r115 = [prepareSystemDock setBounds:prepareSystemDock];
    r116 = [prepareSystemDock setNeedsLayout];
    r117 = [prepareSystemDock layoutIfNeeded];
    r118 = hook_or_fn_0x0dc370(prepareSystemDock, g_data_0x88b998, 8);
    r119 = [((r118 == 0) ? r110 : r118) bounds];
    r120 = [((r118 == 0) ? r110 : r118) convertRect:prepareSystemDock toView:v3];
    r121 = DY_SDK_CALL(CGRectGetWidth, r120, g_data_0x88b998, prepareSystemDock);
    r122 = DY_SDK_CALL(CGRectGetHeight, r121, g_data_0x88b998, prepareSystemDock);

label_0x0d660c: ;
    if (1 <= 0.001) goto label_0x0d6698;
    r123 = [prepareSystemDock items];
    r124 = [(id)r123 enumerateObjectsUsingBlock:&local_0x138];

label_0x0d6698: ;
    r125 = [(0 + 1) setSystemArtworkWidthFactor:v2];
    r126 = prepareSystemDock.bounds;
    r127 = DY_SDK_CALL(CGRectGetWidth, r126);
    r128 = DY_SDK_CALL(CGAffineTransformMakeScale, r127);
    r129 = [prepareSystemDock setTransform:&local_0x170];
    r130 = DY_SDK_CALL(CGRectGetMidX, r129, &local_0x170);
    r131 = DY_SDK_CALL(CGRectGetMidX, r130, &local_0x170);
    r132 = DY_SDK_CALL(CGRectGetMidY, r131, &local_0x170);
    r133 = DY_SDK_CALL(CGRectGetMidY, r132, &local_0x170);
    r134 = [prepareSystemDock setCenter:&local_0x170];
    r135 = [prepareSystemDock setActivePlatter:((r118 == 0) ? r110 : r118)];
    r136 = [(0 + 1) setSystemDockTarget:((r118 == 0) ? r110 : r118)];
    r137 = [(0 + 1) setSystemDockParentSize:((r118 == 0) ? r110 : r118)];
    r138 = [(0 + 1) setSystemDockSpacing:((r118 == 0) ? r110 : r118)];

label_0x0d678c: ;
    r139 = [prepareSystemDock activePlatter];
    if (!r139) goto label_0x0d6924;
    r140 = [(0 + 1) systemRim];
    r141 = [(id)r140 superview];
    if (r141 == r139) goto label_0x0d67f0;
    r142 = [(0 + 1) systemRim];
    r143 = [(id)r139 addSubview:r142];

label_0x0d67f0: ;
    r144 = [(0 + 1) systemRim];
    r145 = [(id)r144 frame];
    r146 = [(id)r139 bounds];
    r147 = DY_SDK_CALL(CGRectEqualToRect, r146);
    if ((r147 & 1)) goto label_0x0d6840;
    r148 = [(id)r139 bounds];
    r149 = [(0 + 1) systemRim];
    r150 = [(id)r149 setFrame:CGRectMake(d0, d1, d2, d3)];
    r151 = [(id)r139 bounds];
    r152 = DY_SDK_CALL(CGRectGetHeight, r151);
    r153 = [(0 + 1) systemRim];
    r154 = [(id)r153 setCornerRadius:d0];
    r155 = [(0 + 1) systemRim];
    r156 = [(id)r139 bringSubviewToFront:r155];
    r157 = [(0 + 1) tabController];
    r158 = [TKKSRuntime safeIntegerFrom:r157 selectors:@[@"selectedIndex"] defaultValue:-1];
    r159 = [(0 + 1) selectedNativeButton];
    r160 = [(0 + 1) lastSystemTapButton];
    if (!r160) goto label_0x0d692c;
    r161 = DY_SDK_CALL(CACurrentMediaTime, r160, r157, @[@"selectedIndex"]);
    r162 = [(0 + 1) lastSystemTapTime];
    if (((d0 * 0.5) - d0) <= 0.85) goto label_0x0d692c;
    r163 = [(0 + 1) lastSystemTapButton];
    r164 = [prepareSystemDock containsObject:r163];
    goto label_0x0d6930;

label_0x0d6924: ;
    goto label_0x0d6d04;

label_0x0d692c: ;
    r165 = [(0 + 1) systemTabNeedsSelection];
    if ((r165 & 1)) goto label_0x0d6978;
    r166 = [(0 + 1) syncedDouyinIndex];
    if (r158 != r166) goto label_0x0d6978;
    r167 = [(0 + 1) syncedDouyinButton];
    if (!(0 & 1)) goto label_0x0d6b0c;

label_0x0d6978: ;
    if (!0) goto label_0x0d69a4;
    r168 = [(0 + 1) lastSystemTapButton];
    r169 = [prepareSystemDock indexOfObjectIdenticalTo:r168];
    goto label_0x0d69d8;

label_0x0d69a4: ;
    r170 = [(id)v0 tabController];
    r171 = [(0 + 1) lastSyncedChoiceID];
    r172 = hook_or_fn_0x0db9ac(prepareSystemDock, r13, r170, r159);
    if (r172 != 9223372036854775807) goto label_0x0d69ec;
    goto label_0x0d6b6c;

label_0x0d69ec: ;
    r173 = [prepareSystemDock items];
    r174 = [(id)r173 count];
    if (r172 >= r174) goto label_0x0d6af4;
    r175 = [prepareSystemDock items];
    r176 = [(id)r175 objectAtIndexedSubscript:r172];
    r177 = [(id)r13 count];
    if (r172 >= r177) goto label_0x0d6ab4;
    r178 = [(id)r13 objectAtIndexedSubscript:r172];
    r179 = [(id)r178 objectForKeyedSubscript:@"id"];
    r180 = [(id)r179 length];
    if (!r180) goto label_0x0d6ab4;
    r181 = [(id)r13 objectAtIndexedSubscript:r172];
    r182 = [(id)r181 objectForKeyedSubscript:@"id"];
    r183 = [(id)r182 setLastSyncedChoiceID:r182];

label_0x0d6ab4: ;
    if (!r176) goto label_0x0d6b14;
    r184 = [prepareSystemDock selectedItem];
    if (r184 == r176) goto label_0x0d6b6c;
    if (!0) goto label_0x0d6b1c;
    r185 = [prepareSystemDock setSelectedItem:r176];
    goto label_0x0d6b6c;

label_0x0d6aec: ;
    goto label_0x0d6d08;

label_0x0d6af4: ;
    goto label_0x0d6b6c;

label_0x0d6b04: ;
    goto label_0x0d6d1c;

label_0x0d6b0c: ;
    goto label_0x0d6b8c;

label_0x0d6b14: ;
    goto label_0x0d6b6c;

label_0x0d6b1c: ;
    r186 = [UIView performWithoutAnimation:&local_0xd8];
    r187 = [(id)r13 setSyncedDouyinIndex:r158];
    r188 = [(id)r13 setSyncedDouyinButton:r159];
    r189 = [(id)r13 setSystemTabNeedsSelection:0];

label_0x0d6b8c: ;
    r190 = [(id)r13 applyHomeCapsuleMaterial:r139 refresh:v3];
    r191 = prepareSystemDock.window;
    r192 = [(id)r13 registeredDockWindow];
    if (r191 == r192) goto label_0x0d6cfc;
    r193 = [(id)r13 registeredDockWindow];
    r194 = DY_SDK_CALL(objc_getAssociatedObject, r193, g_data_0x88b368, r139);
    r195 = [(id)r194 removeObject:prepareSystemDock];
    r196 = prepareSystemDock.window;
    r197 = [(id)r13 setRegisteredDockWindow:r196];
    r198 = prepareSystemDock.window;
    r199 = DY_SDK_CALL(objc_getAssociatedObject, r198, g_data_0x88b368, r196);
    if (r199) goto label_0x0d6c90;
    r200 = [NSHashTable weakObjectsHashTable];
    r201 = prepareSystemDock.window;
    r202 = DY_SDK_CALL(objc_setAssociatedObject, r201, g_data_0x88b368, r200, 1);
    r203 = [(id)r200 addObject:prepareSystemDock];
    r204 = hook_or_fn_0x0dc518(r203, g_data_0x88b368, prepareSystemDock, 1);
    r205 = prepareSystemDock.count;
    r206 = [(id)r139 bounds];
    r207 = prepareSystemDock.window;
    r208 = [(id)r139 convertRect:r207 toView:1];
    r209 = DY_SDK_CALL(NSStringFromCGRect, r208, g_data_0x88b368, r207, 1);
    r210 = [TKKSRuntime log:@"[HomeDock] UIKit drag ready (%lu tabs) capsule=%@"];

label_0x0d6d08: ;
    if ((*stack_chk_guard) != v8) goto label_0x0d6d44;
    return 1;

label_0x0d6d44: ;

label_0x0d5b6c: ;
label_0x0d5cac: ;
label_0x0d5cd0: ;
label_0x0d5ef8: ;
label_0x0d5efc: ;
label_0x0d5f8c: ;
label_0x0d62f0: ;
label_0x0d6324: ;
label_0x0d638c: ;
label_0x0d6840: ;
label_0x0d6930: ;
label_0x0d69d8: ;
label_0x0d6b6c: ;
label_0x0d6c90: ;
label_0x0d6cfc: ;
label_0x0d6d04: ;
label_0x0d6d18: ;
label_0x0d6d1c: ;
label_0x0d6d24: ;
    return (BOOL)DYVal();
}

// [0x0d6d48..0x0d6da4]
- (void)reportDock:(id)reportDock {
    DYVal r1, r2, r3, r4;
    r1 = [self lastReport];
    r2 = [(id)r1 isEqualToString:reportDock];
    if ((r2 & 1)) goto label_0x0d6d98;
    r3 = [self setLastReport:reportDock];
    r4 = [TKKSRuntime log:@"[HomeDock] %@"];

label_0x0d6d98: ;
    return;
}

// [0x0d6da4..0x0d7110]
- (id)dockBackdropLightForButtons:(id)dockBackdropLightForButtons choices:(id)choices {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self tabController];
    r2 = [TKKSRuntime safeIntegerFrom:r1 selectors:@[@"selectedIndex"] defaultValue:-1];
    r3 = [self selectedNativeButton];
    if (((r2 >> 63) & 1)) goto label_0x0d6ea0;
    if (!r3) goto label_0x0d6e2c;
    r4 = [TKKSRuntime safeIntegerFrom:r3 selectors:@[@"validIndex"] defaultValue:-1];
    if (r4 == r2) goto label_0x0d6ea4;
    r5 = [dockBackdropLightForButtons countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x0d6e90;

label_0x0d6e50: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0d6e60;
    r6 = DY_SDK_CALL(objc_enumerationMutation, dockBackdropLightForButtons);

label_0x0d6e60: ;
    r7 = [TKKSRuntime safeIntegerFrom:v8[0] selectors:@[@"validIndex"] defaultValue:-1];
    if (r7 == r2) goto label_0x0d6e98;
    if ((0 + 1) < r5) goto label_0x0d6e54;
    r8 = [dockBackdropLightForButtons countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r8) goto label_0x0d6e50;

label_0x0d6e90: ;
    goto label_0x0d6e9c;

label_0x0d6ea0: ;
    if (!0) goto label_0x0d6ef8;
    r9 = [choices objectForKey:0];
    if (r9) goto label_0x0d6ed0;
    r10 = hook_or_fn_0x0d89c4(0, 0);
    r11 = [(id)r10 objectForKeyedSubscript:@"id"];
    if (r9) goto label_0x0d6ef0;
    goto label_0x0d6efc;

label_0x0d6ef8: ;
    r12 = [TKKSConfig shared];
    r13 = [0 isEqualToString:@"messages"];
    if (!r13) goto label_0x0d6f34;

label_0x0d6f28: ;
    goto label_0x0d7020;

label_0x0d6f34: ;
    r14 = [0 isEqualToString:@"profile"];
    if (!r14) goto label_0x0d6f5c;
    r15 = [(id)r12 profileGlassEnabled];
    if (!r15) goto label_0x0d6f5c;
    goto label_0x0d6f28;

label_0x0d6f5c: ;
    if (!0) goto label_0x0d6f68;
    goto label_0x0d7020;

label_0x0d6f68: ;
    r16 = [self tabController];
    r17 = [TKKSRuntime safeObjectFrom:r16 selectors:@[@"selectedViewController"]];
    r18 = [(id)r17 viewIfLoaded];
    if (!r18) goto label_0x0d6fe0;
    r19 = [*0x88d128 isDescendantOfView:r18];
    if (!(r19 & 1)) goto label_0x0d6fe8;
    goto label_0x0d7014;

label_0x0d6fe0: ;
    goto label_0x0d7018;

label_0x0d6fe8: ;
    r20 = [(id)r12 profileGlassEnabled];
    if (!r20) goto label_0x0d7010;
    r21 = [*0x88d130 isDescendantOfView:r18];
    if (r21) goto label_0x0d6fd4;

label_0x0d7010: ;

label_0x0d7014: ;

label_0x0d7020: ;
    r22 = [self bar];
    r23 = [(id)r22 window];
    if (!r23) goto label_0x0d70d8;
    r24 = [0 window];
    if (r24 != r23) goto label_0x0d70d8;
    if (!0) goto label_0x0d70b0;

label_0x0d7078: ;
    if (0 == r23) goto label_0x0d70b0;
    r25 = [0 isHidden];
    if ((r25 & 1)) goto label_0x0d70d4;
    r26 = [0 alpha];
    if (d0 > d8) goto label_0x0d70d4;
    r27 = [0 superview];
    if (r27) goto label_0x0d7078;
    r28 = DY_SDK_CALL(objc_getAssociatedObject, 0, g_data_0x88b370);
    goto label_0x0d70dc;

label_0x0d70d8: ;
    if ((*stack_chk_guard) != v8) goto label_0x0d710c;
    return 0;

label_0x0d710c: ;

label_0x0d6e2c: ;
label_0x0d6e54: ;
label_0x0d6e98: ;
label_0x0d6e9c: ;
label_0x0d6ea4: ;
label_0x0d6ed0: ;
label_0x0d6ef0: ;
label_0x0d6efc: ;
label_0x0d6fd4: ;
label_0x0d7018: ;
label_0x0d70b0: ;
label_0x0d70d4: ;
label_0x0d70dc: ;
    return (id)DYVal();
}

// [0x0d7110..0x0d7f84] // Keys: DYInsDYskinDockOrder
- (BOOL)sync {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal tmp137;
    DYVal local_0x1e0, local_0x240, local_0x280, local_0x2c0, local_0x300, local_0x330, local_0x370, local_0x3b8, local_0x438, local_0x4b8, local_0xe8;
    DYVal stack_chk_guard, v2, v3, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = [self applying];
    if (!r1) goto label_0x0d715c;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0d7efc;
    return [self applied];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 homeDockEnabled];
    if (!(r3 & 1)) goto label_0x0d7268;
    r4 = [self bar];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x0d71b0;
    r6 = [(id)r4 isHidden];
    if (!(r6 & 1)) goto label_0x0d7290;

label_0x0d71b4: ;
    r7 = [self stopDockPresentationFrames];
    r8 = [self maskedTabs];
    r9 = [(id)r8 allObjects];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x370 objects:&local_0x4b8 count:16];
    if (!r10) goto label_0x0d7250;

label_0x0d720c: ;

label_0x0d7210: ;
    if ((*v8) == (*v8)) goto label_0x0d7220;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x0d7220: ;
    r12 = [v8[0] isHidden];
    if ((r12 & 1)) goto label_0x0d7234;
    r13 = [v8[0] setHidden:1];
    if ((0 + 1) < r10) goto label_0x0d7210;
    r14 = [(id)r9 countByEnumeratingWithState:&local_0x370 objects:&local_0x4b8 count:16];
    if (r14) goto label_0x0d720c;
    r15 = [self applied];
    goto label_0x0d7274;

label_0x0d7268: ;
    r16 = [(0 + 1) restoreDock];
    if ((*stack_chk_guard) != v8) goto label_0x0d7efc;
    return 0;
    r17 = [(*v8) alpha];
    if (d8 > 0.05) goto label_0x0d71b4;
    r18 = [TKKSRuntime safeObjectFrom:(*v8) selectors:@[@"tabBarButtons"]];
    r19 = [NSArray class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, (*v8), @[@"tabBarButtons"]);
    if (!(r20 & 1)) goto label_0x0d75f4;
    r21 = [NSMutableArray array];
    r22 = [NSMutableArray array];
    r23 = [NSMutableArray array];
    r24 = [NSMutableArray array];
    r25 = [NSMapTable weakToStrongObjectsMapTable];
    r26 = [(id)r2 hiddenDockTabs];
    r27 = [(id)r18 countByEnumeratingWithState:&local_0x330 objects:&local_0x438 count:16];
    if (!r27) goto label_0x0d7610;

label_0x0d73b0: ;
    if ((*v8) == (*CGRectNull)) goto label_0x0d73c4;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x0d73c4: ;
    r29 = [UIView class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x0d75d4;
    r31 = [v8[0] isHidden];
    if (!r31) goto label_0x0d7420;
    r32 = [(0 + 1) maskedTabs];
    r33 = [(id)r32 containsObject:v8[0]];
    if ((((v8[0] == r4) ? 0 : r33) & 1)) goto label_0x0d742c;
    goto label_0x0d75cc;

label_0x0d7420: ;
    if (v8[0] == r4) goto label_0x0d75d0;

label_0x0d742c: ;
    r34 = [v8[0] isDescendantOfView:v2];
    if (!r31) goto label_0x0d7448;
    if ((r34 & 1)) goto label_0x0d744c;
    goto label_0x0d75d0;

label_0x0d7448: ;
    if (!r34) goto label_0x0d75d0;

label_0x0d744c: ;
    r35 = hook_or_fn_0x0d89c4(v8[0]);
    r36 = [(id)r23 addObject:v8[0]];
    r37 = [(id)r24 addObject:r35];
    r38 = [(id)r25 setObject:r35 forKey:v8[0]];
    r39 = [(0 + 1) nativeFrames];
    r40 = [(id)r39 objectForKey:v8[0]];
    r41 = [(0 + 1) appliedFrames];
    r42 = [(id)r41 objectForKey:v8[0]];
    if (!r40) goto label_0x0d74e8;
    if (!r42) goto label_0x0d74e8;
    r43 = [v8[0] frame];
    r44 = [(id)r42 CGRectValue];
    r45 = DY_SDK_CALL(CGRectEqualToRect, r44, v8[0], v8[0]);
    if (!r45) goto label_0x0d74e8;
    r46 = [(id)r40 CGRectValue];
    goto label_0x0d74ec;
    r47 = [v8[0] frame];
    r48 = [v8[0] superview];
    r49 = [(id)r48 convertRect:r4 toView:v8[0]];
    r50 = DY_SDK_CALL(CGRectIsEmpty, r48, r4, v8[0]);
    if ((r50 & 1)) goto label_0x0d7534;
    r51 = DY_SDK_CALL(CGRectUnion, r50, r4, v8[0]);

label_0x0d7534: ;
    r52 = [(id)r35 objectForKeyedSubscript:@"id"];
    r53 = [(id)r52 isEqualToString:@"publish"];
    r54 = [(id)r35 objectForKeyedSubscript:@"id"];
    r55 = [(id)r26 containsObject:r54];
    if (!(r55 & 1)) goto label_0x0d7590;
    goto label_0x0d75b4;

label_0x0d7590: ;
    r56 = [(id)r22 addObject:v8[0]];
    if (!r53) goto label_0x0d75ac;
    goto label_0x0d75b4;

label_0x0d75ac: ;
    r57 = [(id)r21 addObject:v8[0]];
    if ((0 + 1) < r27) goto label_0x0d73b4;
    r58 = [(id)r18 countByEnumeratingWithState:&local_0x330 objects:&local_0x438 count:16];
    if (r58) goto label_0x0d73b0;
    goto label_0x0d7624;

label_0x0d75f4: ;
    r59 = [(id)r55 reportDock:@"waiting for native tab items"];
    r60 = [(id)r55 applied];
    goto label_0x0d7ef4;

label_0x0d7610: ;
    r61 = [(id)r2 recordDockTabChoices:r24];
    r62 = [(id)r21 count];
    if (r62 < 2) goto label_0x0d7734;
    r63 = hook_or_fn_0x493138(@"DYInsDYskinDockOrder", @[@"home", @"friends", @"messages", @"profile"], r24);
    r64 = [(id)r63 count];
    r65 = [NSMutableDictionary dictionaryWithCapacity:r64];
    r66 = [(id)r63 count];
    if (0 >= r66) goto label_0x0d76d8;
    r67 = [NSNumber numberWithUnsignedInteger:0];
    r68 = [(id)r63 objectAtIndexedSubscript:0];
    r69 = [(id)r65 setObject:r67 forKeyedSubscript:r68];
    goto label_0x0d768c;

label_0x0d76d8: ;
    r70 = [(id)r21 sortUsingComparator:&local_0x300];
    r71 = [(id)r21 count];
    if (r71) goto label_0x0d77d0;
    r72 = [(id)r23 countByEnumeratingWithState:&local_0x2c0 objects:&local_0x3b8 count:16];
    if (!r72) goto label_0x0d77cc;

label_0x0d7770: ;

label_0x0d7774: ;
    if ((*v8) == (*&local_0x1e0)) goto label_0x0d7784;
    r73 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x0d7784: ;
    r74 = hook_or_fn_0x0d92b4(v8[0]);
    if (!(r74 & 1)) goto label_0x0d77b8;
    if ((0 + 1) < r72) goto label_0x0d7774;
    r75 = [(id)r23 countByEnumeratingWithState:&local_0x2c0 objects:&local_0x3b8 count:16];
    if (r75) goto label_0x0d7770;
    goto label_0x0d77cc;

label_0x0d77b8: ;
    r76 = [(id)r21 addObject:v8[0]];
    r77 = [(id)r22 insertObject:v8[0] atIndex:0];

label_0x0d77d0: ;
    if (!(0 & 1)) goto label_0x0d77ec;

label_0x0d77d8: ;
    r78 = [(0 + 1) avatarCollapsed];
    goto label_0x0d7848;
    r79 = [(id)r26 count];
    if (!r79) goto label_0x0d780c;
    r80 = [(0 + 1) keepsDockDuringColumnHandoff];
    if (!r80) goto label_0x0d780c;
    r81 = [(0 + 1) systemHasAvatar];
    if ((r81 & 1)) goto label_0x0d77d8;

label_0x0d780c: ;
    r82 = [(0 + 1) setAvatarCollapsed:0];
    r83 = [(0 + 1) avatarMoving];
    if (!r83) goto label_0x0d7840;
    r84 = [(0 + 1) setAvatarMoving:0];
    r85 = [(0 + 1) avatarAnimation];
    r86 = [(0 + 1) setAvatarAnimation:(r85 + 1)];

label_0x0d7840: ;

label_0x0d7848: ;
    r87 = [(id)r2 dockTabSpacing];
    if (!0) goto label_0x0d7928;
    r88 = [(id)r4 bounds];
    r89 = [(id)r4 safeAreaInsets];
    r90 = [(id)r21 count];
    r91 = hook_or_fn_0x0d9364(r90, 0, 1, r87);
    if (!(r91 & 1)) goto label_0x0d7928;
    goto label_0x0d7994;
    r92 = [(id)r4 bounds];
    r93 = [(id)r4 safeAreaInsets];
    r94 = [(id)r22 count];
    r95 = [(id)r23 count];
    r96 = hook_or_fn_0x0d9364(r95, r95, 0, r87);
    if (!(r96 & 1)) goto label_0x0d7c70;

label_0x0d7994: ;
    if (!0) goto label_0x0d7ac4;
    r97 = DY_SDK_CALL(CGRectGetHeight, r22);
    r98 = [(id)r22 count];
    r99 = [(id)r4 bounds];
    r100 = [(id)r4 safeAreaInsets];
    if ((0 & 1)) goto label_0x0d79f8;
    r101 = [(id)r23 count];
    r102 = hook_or_fn_0x0d9364(r98, r101, 0, r87);
    if (((r98 == 0) ? 0 : r102) != 1) goto label_0x0d7ac4;
    r103 = DY_SDK_CALL(CGRectGetWidth, r102, r101, 0, r87);
    if ((44 + 8) < (8 * 44)) goto label_0x0d7ac4;
    if (!0) goto label_0x0d7ab4;
    r104 = DY_SDK_CALL(CGRectIsNull, r103, r101, 0, r87);
    if ((r104 & 1)) goto label_0x0d7ab4;

label_0x0d7ab4: ;
    r105 = DY_SDK_CALL(CGRectIsNull);
    r106 = [(0 + 1) setAvatarStandalone:CGRectNull];
    r107 = [(id)r22 count];
    r108 = [(id)r22 count];
    r109 = [(id)r4 bounds];
    r110 = [(id)r4 safeAreaInsets];
    if ((0 & 1)) goto label_0x0d7b24;
    r111 = [(id)r23 count];

label_0x0d7b24: ;
    r112 = hook_or_fn_0x0d9364((r107 + v8), r111, 0, -1);
    r113 = [(id)r4 window];
    r114 = [(id)r113 safeAreaInsets];
    r115 = [(id)r113 bounds];
    r116 = DY_SDK_CALL(CGRectGetMidX, r115, r111, 0, -1);
    r117 = [(id)r113 bounds];
    r118 = DY_SDK_CALL(CGRectGetMaxY, r117, r111, 0, -1);
    r119 = [(id)r4 convertPoint:r113 fromView:-1];
    r120 = DY_SDK_CALL(CGRectGetHeight, r119, r111, r113, -1);
    r121 = DY_SDK_CALL(CGRectGetMinY, r120, r111, r113, -1);
    *(&local_0x280 + 0x28) = d9;
    if (!0) goto label_0x0d7c08;
    r122 = DY_SDK_CALL(CGRectOffset, r121, r111, r113, -1);

label_0x0d7c08: ;
    if ((r105 & 1)) goto label_0x0d7c20;
    r123 = DY_SDK_CALL(CGRectOffset);

label_0x0d7c20: ;
    if (!(0 & 1)) goto label_0x0d7c8c;
    r124 = DY_SDK_CALL(CGRectGetHeight);
    r125 = [(id)r4 bounds];
    r126 = DY_SDK_CALL(CGRectGetMidX, r125);
    goto label_0x0d7c94;

label_0x0d7c70: ;
    r127 = [(0 + 1) reportDock:@"waiting for a laid-out tab row"];
    r128 = [(0 + 1) applied];
    goto label_0x0d7ec4;

label_0x0d7c8c: ;
    r129 = DY_SDK_CALL(CGRectGetMinX);
    r130 = DY_SDK_CALL(CGRectGetWidth, r129);
    r131 = [(0 + 1) dockBackdropLightForButtons:v2 choices:v3];
    if (!r131) goto label_0x0d7ccc;
    goto label_0x0d7ce8;

label_0x0d7ccc: ;
    r132 = DY_SDK_CALL(objc_getAssociatedObject, r4, g_data_0x88b378);

label_0x0d7ce8: ;
    r133 = [(0 + 1) setApplying:1];
    r134 = [UIView performWithoutAnimation:&local_0xe8];
    r135 = [(0 + 1) setApplying:0];
    r136 = [(0 + 1) queueDockPresentationFrames];
    if (!(0 & 1)) goto label_0x0d7e38;
    goto label_0x0d7e58;

label_0x0d7e38: ;
    tmp137 = ((v8[0x18] != 0) ? @"UIKit floating tab bar visible" : @"glass dock using native Douyin buttons");

label_0x0d7e58: ;
    r138 = [(0 + 1) reportDock:v2];
    r139 = __Block_object_dispose(&local_0x1e0, 8);

label_0x0d7ec4: ;
    r140 = __Block_object_dispose(&local_0x240, 8);
    r141 = __Block_object_dispose(&local_0x280, 8);
    goto label_0x0d7260;

label_0x0d7efc: ;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    goto label_0x0d7f64;
    r142 = __Block_object_dispose(&local_0x1e0, 8);
    goto label_0x0d7f68;

label_0x0d7f64: ;

label_0x0d7f68: ;
    r143 = __Block_object_dispose(&local_0x240, 8);
    r144 = __Block_object_dispose(&local_0x280, 8);
    goto label_0x0d7f80;
    r145 = __Unwind_Resume(r144, 8);

label_0x0d715c: ;
label_0x0d71b0: ;
label_0x0d7234: ;
label_0x0d7250: ;
label_0x0d7260: ;
label_0x0d7274: ;
label_0x0d7290: ;
label_0x0d73b4: ;
label_0x0d74e8: ;
label_0x0d74ec: ;
label_0x0d75b4: ;
label_0x0d75cc: ;
label_0x0d75d0: ;
label_0x0d75d4: ;
label_0x0d7624: ;
label_0x0d768c: ;
label_0x0d7734: ;
label_0x0d77cc: ;
label_0x0d77ec: ;
label_0x0d7928: ;
label_0x0d79f8: ;
label_0x0d7ac4: ;
label_0x0d7c94: ;
label_0x0d7ef4: ;
label_0x0d7f80: ;
    return (BOOL)DYVal();
}

// [0x0d7f84..0x0d7fd8]
- (void)scheduleDock {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self pending];
    if ((r1 & 1)) goto label_0x0d7fd0;
    r2 = [self setPending:1];
    *(v29 - 0x18) = /* weak */ self;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x0d7fd0: ;
    return;
}

// [0x0d7fd8..0x0d7fec]
- (id)tabController {
    return self->_tabController;
}

// [0x0d7fec..0x0d7ff0]
- (void)setTabController:(id)tabController {
    self->_tabController = tabController;
    return;
}

// [0x0d7ff0..0x0d8004]
- (id)progressOwner {
    return self->_progressOwner;
}

// [0x0d8004..0x0d8008]
- (void)setProgressOwner:(id)progressOwner {
    self->_progressOwner = progressOwner;
    return;
}

// [0x0d8008..0x0d800c]
- (CGRect)progressFrameInWindow {
    return self->_progressFrameInWindow;
}

// [0x0d800c..0x0d8010]
- (void)setProgressFrameInWindow:(CGRect)progressFrameInWindow {
    self->_progressFrameInWindow = progressFrameInWindow;
    return;
}

// [0x0d8010..0x0d8024]
- (id)bar {
    return self->_bar;
}

// [0x0d8024..0x0d8028]
- (void)setBar:(id)bar {
    self->_bar = bar;
    return;
}

// [0x0d8028..0x0d803c]
- (id)selectedNativeButton {
    return self->_selectedNativeButton;
}

// [0x0d803c..0x0d8040]
- (void)setSelectedNativeButton:(id)selectedNativeButton {
    self->_selectedNativeButton = selectedNativeButton;
    return;
}

// [0x0d8040..0x0d8054]
- (id)displayedButton {
    return self->_displayedButton;
}

// [0x0d8054..0x0d8058]
- (void)setDisplayedButton:(id)displayedButton {
    self->_displayedButton = displayedButton;
    return;
}

// [0x0d8058..0x0d805c]
- (id)systemTabButtons {
    return self->_systemTabButtons;
}

// [0x0d805c..0x0d8060]
- (void)setSystemTabButtons:(id)systemTabButtons {
    self->_systemTabButtons = systemTabButtons;
    return;
}

// [0x0d8060..0x0d8064]
- (id)systemTabChoices {
    return self->_systemTabChoices;
}

// [0x0d8064..0x0d8068]
- (void)setSystemTabChoices:(id)systemTabChoices {
    self->_systemTabChoices = systemTabChoices;
    return;
}

// [0x0d8068..0x0d806c]
- (BOOL)systemTabShowsTitles {
    return self->_systemTabShowsTitles;
}

// [0x0d806c..0x0d8070]
- (void)setSystemTabShowsTitles:(BOOL)systemTabShowsTitles {
    self->_systemTabShowsTitles = systemTabShowsTitles;
    return;
}

// [0x0d8070..0x0d8074]
- (BOOL)systemHasAvatar {
    return self->_systemHasAvatar;
}

// [0x0d8074..0x0d8078]
- (void)setSystemHasAvatar:(BOOL)systemHasAvatar {
    self->_systemHasAvatar = systemHasAvatar;
    return;
}

// [0x0d8078..0x0d807c]
- (BOOL)systemTabNeedsSelection {
    return self->_systemTabNeedsSelection;
}

// [0x0d807c..0x0d8080]
- (void)setSystemTabNeedsSelection:(BOOL)systemTabNeedsSelection {
    self->_systemTabNeedsSelection = systemTabNeedsSelection;
    return;
}

// [0x0d8080..0x0d8084]
- (NSInteger)syncedDouyinIndex {
    return self->_syncedDouyinIndex;
}

// [0x0d8084..0x0d8088]
- (void)setSyncedDouyinIndex:(NSInteger)syncedDouyinIndex {
    self->_syncedDouyinIndex = syncedDouyinIndex;
    return;
}

// [0x0d8088..0x0d809c]
- (id)syncedDouyinButton {
    return self->_syncedDouyinButton;
}

// [0x0d809c..0x0d80a0]
- (void)setSyncedDouyinButton:(id)syncedDouyinButton {
    self->_syncedDouyinButton = syncedDouyinButton;
    return;
}

// [0x0d80a0..0x0d80a4]
- (id)lastSyncedChoiceID {
    return self->_lastSyncedChoiceID;
}

// [0x0d80a4..0x0d80a8]
- (void)setLastSyncedChoiceID:(id)lastSyncedChoiceID {
    self->_lastSyncedChoiceID = lastSyncedChoiceID;
    return;
}

// [0x0d80a8..0x0d80bc]
- (id)lastSystemTapButton {
    return self->_lastSystemTapButton;
}

// [0x0d80bc..0x0d80c0]
- (void)setLastSystemTapButton:(id)lastSystemTapButton {
    self->_lastSystemTapButton = lastSystemTapButton;
    return;
}

// [0x0d80c0..0x0d80c4]
- (double)lastSystemTapTime {
    return self->_lastSystemTapTime;
}

// [0x0d80c4..0x0d80c8]
- (void)setLastSystemTapTime:(double)lastSystemTapTime {
    self->_lastSystemTapTime = lastSystemTapTime;
    return;
}

// [0x0d80c8..0x0d80cc]
- (id)fallbackTabButtons {
    return self->_fallbackTabButtons;
}

// [0x0d80cc..0x0d80e8]
- (void)setFallbackTabButtons:(id)fallbackTabButtons {
    self->_fallbackTabButtons = fallbackTabButtons;
    return;
}

// [0x0d80e8..0x0d80ec]
- (id)fallbackNativeButtons {
    return self->_fallbackNativeButtons;
}

// [0x0d80ec..0x0d80f0]
- (void)setFallbackNativeButtons:(id)fallbackNativeButtons {
    self->_fallbackNativeButtons = fallbackNativeButtons;
    return;
}

// [0x0d80f0..0x0d80f4]
- (id)fallbackChoices {
    return self->_fallbackChoices;
}

// [0x0d80f4..0x0d80f8]
- (void)setFallbackChoices:(id)fallbackChoices {
    self->_fallbackChoices = fallbackChoices;
    return;
}

// [0x0d80f8..0x0d810c]
- (id)lastFallbackTapButton {
    return self->_lastFallbackTapButton;
}

// [0x0d810c..0x0d8110]
- (void)setLastFallbackTapButton:(id)lastFallbackTapButton {
    self->_lastFallbackTapButton = lastFallbackTapButton;
    return;
}

// [0x0d8110..0x0d8114]
- (double)lastFallbackTapTime {
    return self->_lastFallbackTapTime;
}

// [0x0d8114..0x0d8118]
- (void)setLastFallbackTapTime:(double)lastFallbackTapTime {
    self->_lastFallbackTapTime = lastFallbackTapTime;
    return;
}

// [0x0d8118..0x0d812c]
- (id)pressedSystemTab {
    return self->_pressedSystemTab;
}

// [0x0d812c..0x0d8130]
- (void)setPressedSystemTab:(id)pressedSystemTab {
    self->_pressedSystemTab = pressedSystemTab;
    return;
}

// [0x0d8130..0x0d813c]
- (CGPoint)systemPressOrigin {
    return self->_systemPressOrigin;
}

// [0x0d813c..0x0d8148]
- (void)setSystemPressOrigin:(CGPoint)systemPressOrigin {
    self->_systemPressOrigin = systemPressOrigin;
    return;
}

// [0x0d8148..0x0d814c]
- (id)systemDock {
    return self->_systemDock;
}

// [0x0d814c..0x0d8168]
- (void)setSystemDock:(id)systemDock {
    self->_systemDock = systemDock;
    return;
}

// [0x0d8168..0x0d816c]
- (id)dockPresentation {
    return self->_dockPresentation;
}

// [0x0d816c..0x0d8188]
- (void)setDockPresentation:(id)dockPresentation {
    self->_dockPresentation = dockPresentation;
    return;
}

// [0x0d8188..0x0d818c]
- (id)dockRevealMask {
    return self->_dockRevealMask;
}

// [0x0d818c..0x0d81a8]
- (void)setDockRevealMask:(id)dockRevealMask {
    self->_dockRevealMask = dockRevealMask;
    return;
}

// [0x0d81a8..0x0d81c0]
- (id)chatCover {
    return self->_chatCover;
}

// [0x0d81c0..0x0d81c4]
- (void)setChatCover:(id)chatCover {
    self->_chatCover = chatCover;
    return;
}

// [0x0d81c4..0x0d81dc]
- (id)sidebarCover {
    return self->_sidebarCover;
}

// [0x0d81dc..0x0d81e8]
- (void)setSidebarCover:(id)sidebarCover {
    self->_sidebarCover = sidebarCover;
    return;
}

// [0x0d81e8..0x0d81ec]
- (BOOL)sidebarReturnPresentation {
    return self->_sidebarReturnPresentation;
}

// [0x0d81ec..0x0d81f0]
- (void)setSidebarReturnPresentation:(BOOL)sidebarReturnPresentation {
    self->_sidebarReturnPresentation = sidebarReturnPresentation;
    return;
}

// [0x0d81f0..0x0d81f4]
- (id)sidebarSnapshotMasks {
    return self->_sidebarSnapshotMasks;
}

// [0x0d81f4..0x0d8210]
- (void)setSidebarSnapshotMasks:(id)sidebarSnapshotMasks {
    self->_sidebarSnapshotMasks = sidebarSnapshotMasks;
    return;
}

// [0x0d8210..0x0d8214]
- (BOOL)presentationAwaitingFrame {
    return self->_presentationAwaitingFrame;
}

// [0x0d8214..0x0d8218]
- (void)setPresentationAwaitingFrame:(BOOL)presentationAwaitingFrame {
    self->_presentationAwaitingFrame = presentationAwaitingFrame;
    return;
}

// [0x0d8218..0x0d821c]
- (BOOL)useFallbackForPresentation {
    return self->_useFallbackForPresentation;
}

// [0x0d821c..0x0d8220]
- (void)setUseFallbackForPresentation:(BOOL)useFallbackForPresentation {
    self->_useFallbackForPresentation = useFallbackForPresentation;
    return;
}

// [0x0d8220..0x0d8224]
- (NSUInteger)presentationReadyFrames {
    return self->_presentationReadyFrames;
}

// [0x0d8224..0x0d8228]
- (void)setPresentationReadyFrames:(NSUInteger)presentationReadyFrames {
    self->_presentationReadyFrames = presentationReadyFrames;
    return;
}

// [0x0d8228..0x0d822c]
- (NSUInteger)presentationFrameAttempts {
    return self->_presentationFrameAttempts;
}

// [0x0d822c..0x0d8230]
- (void)setPresentationFrameAttempts:(NSUInteger)presentationFrameAttempts {
    self->_presentationFrameAttempts = presentationFrameAttempts;
    return;
}

// [0x0d8230..0x0d8234]
- (id)presentationDisplayLink {
    return self->_presentationDisplayLink;
}

// [0x0d8234..0x0d8250]
- (void)setPresentationDisplayLink:(id)presentationDisplayLink {
    self->_presentationDisplayLink = presentationDisplayLink;
    return;
}

// [0x0d8250..0x0d8254]
- (id)systemRim {
    return self->_systemRim;
}

// [0x0d8254..0x0d8270]
- (void)setSystemRim:(id)systemRim {
    self->_systemRim = systemRim;
    return;
}

// [0x0d8270..0x0d8274]
- (id)groupRim {
    return self->_groupRim;
}

// [0x0d8274..0x0d8290]
- (void)setGroupRim:(id)groupRim {
    self->_groupRim = groupRim;
    return;
}

// [0x0d8290..0x0d82a4]
- (id)styledPlatter {
    return self->_styledPlatter;
}

// [0x0d82a4..0x0d82a8]
- (void)setStyledPlatter:(id)styledPlatter {
    self->_styledPlatter = styledPlatter;
    return;
}

// [0x0d82a8..0x0d82ac]
- (BOOL)platterAcceptsGlassEffect {
    return self->_platterAcceptsGlassEffect;
}

// [0x0d82ac..0x0d82b0]
- (void)setPlatterAcceptsGlassEffect:(BOOL)platterAcceptsGlassEffect {
    self->_platterAcceptsGlassEffect = platterAcceptsGlassEffect;
    return;
}

// [0x0d82b0..0x0d82b4]
- (BOOL)platterMaterialCheckQueued {
    return self->_platterMaterialCheckQueued;
}

// [0x0d82b4..0x0d82b8]
- (void)setPlatterMaterialCheckQueued:(BOOL)platterMaterialCheckQueued {
    self->_platterMaterialCheckQueued = platterMaterialCheckQueued;
    return;
}

// [0x0d82b8..0x0d82d0]
- (id)platterBackgroundEffectView {
    return self->_platterBackgroundEffectView;
}

// [0x0d82d0..0x0d82dc]
- (void)setPlatterBackgroundEffectView:(id)platterBackgroundEffectView {
    self->_platterBackgroundEffectView = platterBackgroundEffectView;
    return;
}

// [0x0d82dc..0x0d82e0]
- (id)requestedPlatterEffect {
    return self->_requestedPlatterEffect;
}

// [0x0d82e0..0x0d82fc]
- (void)setRequestedPlatterEffect:(id)requestedPlatterEffect {
    self->_requestedPlatterEffect = requestedPlatterEffect;
    return;
}

// [0x0d82fc..0x0d8314]
- (id)registeredDockWindow {
    return self->_registeredDockWindow;
}

// [0x0d8314..0x0d8320]
- (void)setRegisteredDockWindow:(id)registeredDockWindow {
    self->_registeredDockWindow = registeredDockWindow;
    return;
}

// [0x0d8320..0x0d8324]
- (CGRect)systemDockTarget {
    return self->_systemDockTarget;
}

// [0x0d8324..0x0d8328]
- (void)setSystemDockTarget:(CGRect)systemDockTarget {
    self->_systemDockTarget = systemDockTarget;
    return;
}

// [0x0d8328..0x0d8334]
- (CGSize)systemDockParentSize {
    return self->_systemDockParentSize;
}

// [0x0d8334..0x0d8340]
- (void)setSystemDockParentSize:(CGSize)systemDockParentSize {
    self->_systemDockParentSize = systemDockParentSize;
    return;
}

// [0x0d8340..0x0d8344]
- (NSInteger)systemDockSpacing {
    return self->_systemDockSpacing;
}

// [0x0d8344..0x0d834c]
- (void)setSystemDockSpacing:(NSInteger)systemDockSpacing {
    self->_systemDockSpacing = systemDockSpacing;
    return;
}

// [0x0d834c..0x0d8350]
- (double)systemArtworkWidthFactor {
    return self->_systemArtworkWidthFactor;
}

// [0x0d8350..0x0d8354]
- (void)setSystemArtworkWidthFactor:(double)systemArtworkWidthFactor {
    self->_systemArtworkWidthFactor = systemArtworkWidthFactor;
    return;
}

// [0x0d8354..0x0d8358]
- (id)systemOriginalMasks {
    return self->_systemOriginalMasks;
}

// [0x0d8358..0x0d8378]
- (void)setSystemOriginalMasks:(id)systemOriginalMasks {
    *(self + 0x138) = systemOriginalMasks;
    return;
}

// [0x0d8378..0x0d837c]
- (id)systemOriginalInteraction {
    return self->_systemOriginalInteraction;
}

// [0x0d837c..0x0d839c]
- (void)setSystemOriginalInteraction:(id)systemOriginalInteraction {
    *(self + 0x140) = systemOriginalInteraction;
    return;
}

// [0x0d839c..0x0d83a0]
- (id)navigation {
    return self->_navigation;
}

// [0x0d83a0..0x0d83c0]
- (void)setNavigation:(id)navigation {
    *(self + 0x148) = navigation;
    return;
}

// [0x0d83c0..0x0d83c4]
- (id)selection {
    return self->_selection;
}

// [0x0d83c4..0x0d83e4]
- (void)setSelection:(id)selection {
    *(self + 0x150) = selection;
    return;
}

// [0x0d83e4..0x0d83e8]
- (id)publish {
    return self->_publish;
}

// [0x0d83e8..0x0d8408]
- (void)setPublish:(id)publish {
    *(self + 0x158) = publish;
    return;
}

// [0x0d8408..0x0d840c]
- (id)plusGlyph {
    return self->_plusGlyph;
}

// [0x0d840c..0x0d842c]
- (void)setPlusGlyph:(id)plusGlyph {
    *(self + 0x160) = plusGlyph;
    return;
}

// [0x0d842c..0x0d8430]
- (id)publishAvatarView {
    return self->_publishAvatarView;
}

// [0x0d8430..0x0d8450]
- (void)setPublishAvatarView:(id)publishAvatarView {
    *(self + 0x168) = publishAvatarView;
    return;
}

// [0x0d8450..0x0d8458]
- (id)publishAvatarURL {
    return self->_publishAvatarURL;
}

// [0x0d8458..0x0d8460]
- (void)setPublishAvatarURL:(id)publishAvatarURL {
    self->_publishAvatarURL = publishAvatarURL;
    return;
}

// [0x0d8460..0x0d8468]
- (id)publishControl {
    return self->_publishControl;
}

// [0x0d8468..0x0d8488]
- (void)setPublishControl:(id)publishControl {
    *(self + 0x178) = publishControl;
    return;
}

// [0x0d8488..0x0d84a0]
- (id)nativePublishButton {
    return self->_nativePublishButton;
}

// [0x0d84a0..0x0d84ac]
- (void)setNativePublishButton:(id)nativePublishButton {
    self->_nativePublishButton = nativePublishButton;
    return;
}

// [0x0d84ac..0x0d84c4]
- (id)nativeProfileButton {
    return self->_nativeProfileButton;
}

// [0x0d84c4..0x0d84d0]
- (void)setNativeProfileButton:(id)nativeProfileButton {
    self->_nativeProfileButton = nativeProfileButton;
    return;
}

// [0x0d84d0..0x0d84d4]
- (id)idleCollapseBtn {
    return self->_idleCollapseBtn;
}

// [0x0d84d4..0x0d84f4]
- (void)setIdleCollapseBtn:(id)idleCollapseBtn {
    *(self + 0x190) = idleCollapseBtn;
    return;
}

// [0x0d84f4..0x0d84f8]
- (id)idleCollapseGlass {
    return self->_idleCollapseGlass;
}

// [0x0d84f8..0x0d8518]
- (void)setIdleCollapseGlass:(id)idleCollapseGlass {
    *(self + 0x198) = idleCollapseGlass;
    return;
}

// [0x0d8518..0x0d8520]
- (id)idleCollapseIconView {
    return self->_idleCollapseIconView;
}

// [0x0d8520..0x0d8540]
- (void)setIdleCollapseIconView:(id)idleCollapseIconView {
    *(self + 0x1a0) = idleCollapseIconView;
    return;
}

// [0x0d8540..0x0d8544]
- (id)idleCollapseAvatarView {
    return self->_idleCollapseAvatarView;
}

// [0x0d8544..0x0d8564]
- (void)setIdleCollapseAvatarView:(id)idleCollapseAvatarView {
    *(self + 0x1a8) = idleCollapseAvatarView;
    return;
}

// [0x0d8564..0x0d8568]
- (id)idleShrinkTimer {
    return self->_idleShrinkTimer;
}

// [0x0d8568..0x0d8588]
- (void)setIdleShrinkTimer:(id)idleShrinkTimer {
    *(self + 0x1b0) = idleShrinkTimer;
    return;
}

// [0x0d8588..0x0d858c]
- (BOOL)idleCollapsed {
    return self->_idleCollapsed;
}

// [0x0d858c..0x0d8590]
- (void)setIdleCollapsed:(BOOL)idleCollapsed {
    self->_idleCollapsed = idleCollapsed;
    return;
}

// [0x0d8590..0x0d8594]
- (id)idleMotionManager {
    return self->_idleMotionManager;
}

// [0x0d8594..0x0d85b4]
- (void)setIdleMotionManager:(id)idleMotionManager {
    *(self + 0x1b8) = idleMotionManager;
    return;
}

// [0x0d85b4..0x0d85b8]
- (BOOL)gyroRightSide {
    return self->_gyroRightSide;
}

// [0x0d85b8..0x0d85bc]
- (void)setGyroRightSide:(BOOL)gyroRightSide {
    self->_gyroRightSide = gyroRightSide;
    return;
}

// [0x0d85bc..0x0d85c4]
- (double)lastDockFloorY {
    return self->_lastDockFloorY;
}

// [0x0d85c4..0x0d85cc]
- (void)setLastDockFloorY:(double)lastDockFloorY {
    self->_lastDockFloorY = lastDockFloorY;
    return;
}

// [0x0d85cc..0x0d85d0]
- (BOOL)lastDockLightMode {
    return self->_lastDockLightMode;
}

// [0x0d85d0..0x0d85d4]
- (void)setLastDockLightMode:(BOOL)lastDockLightMode {
    self->_lastDockLightMode = lastDockLightMode;
    return;
}

// [0x0d85d4..0x0d85dc]
- (id)avatarControl {
    return self->_avatarControl;
}

// [0x0d85dc..0x0d85fc]
- (void)setAvatarControl:(id)avatarControl {
    *(self + 0x1c8) = avatarControl;
    return;
}

// [0x0d85fc..0x0d8604]
- (id)avatarGlass {
    return self->_avatarGlass;
}

// [0x0d8604..0x0d8624]
- (void)setAvatarGlass:(id)avatarGlass {
    *(self + 0x1d0) = avatarGlass;
    return;
}

// [0x0d8624..0x0d862c]
- (id)avatarImage {
    return self->_avatarImage;
}

// [0x0d862c..0x0d864c]
- (void)setAvatarImage:(id)avatarImage {
    *(self + 0x1d8) = avatarImage;
    return;
}

// [0x0d864c..0x0d8654]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x0d8654..0x0d865c]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x0d865c..0x0d8660]
- (BOOL)avatarCollapsed {
    return self->_avatarCollapsed;
}

// [0x0d8660..0x0d8664]
- (void)setAvatarCollapsed:(BOOL)avatarCollapsed {
    self->_avatarCollapsed = avatarCollapsed;
    return;
}

// [0x0d8664..0x0d8668]
- (BOOL)avatarMoving {
    return self->_avatarMoving;
}

// [0x0d8668..0x0d866c]
- (void)setAvatarMoving:(BOOL)avatarMoving {
    self->_avatarMoving = avatarMoving;
    return;
}

// [0x0d866c..0x0d8670]
- (BOOL)avatarStandalone {
    return self->_avatarStandalone;
}

// [0x0d8670..0x0d8674]
- (void)setAvatarStandalone:(BOOL)avatarStandalone {
    self->_avatarStandalone = avatarStandalone;
    return;
}

// [0x0d8674..0x0d867c]
- (NSUInteger)avatarAnimation {
    return self->_avatarAnimation;
}

// [0x0d867c..0x0d8684]
- (void)setAvatarAnimation:(NSUInteger)avatarAnimation {
    self->_avatarAnimation = avatarAnimation;
    return;
}

// [0x0d8684..0x0d868c]
- (double)columnHandoffUntil {
    return self->_columnHandoffUntil;
}

// [0x0d868c..0x0d8694]
- (void)setColumnHandoffUntil:(double)columnHandoffUntil {
    self->_columnHandoffUntil = columnHandoffUntil;
    return;
}

// [0x0d8694..0x0d86ac]
- (id)columnDockSnapshot {
    return self->_columnDockSnapshot;
}

// [0x0d86ac..0x0d86b8]
- (void)setColumnDockSnapshot:(id)columnDockSnapshot {
    self->_columnDockSnapshot = columnDockSnapshot;
    return;
}

// [0x0d86b8..0x0d86c0]
- (id)columnSnapshotMasks {
    return self->_columnSnapshotMasks;
}

// [0x0d86c0..0x0d86e0]
- (void)setColumnSnapshotMasks:(id)columnSnapshotMasks {
    *(self + 0x200) = columnSnapshotMasks;
    return;
}

// [0x0d86e0..0x0d86e8]
- (id)nativeBarColor {
    return self->_nativeBarColor;
}

// [0x0d86e8..0x0d8708]
- (void)setNativeBarColor:(id)nativeBarColor {
    *(self + 0x208) = nativeBarColor;
    return;
}

// [0x0d8708..0x0d8710]
- (id)backgroundHidden {
    return self->_backgroundHidden;
}

// [0x0d8710..0x0d8730]
- (void)setBackgroundHidden:(id)backgroundHidden {
    *(self + 0x210) = backgroundHidden;
    return;
}

// [0x0d8730..0x0d8738]
- (id)nativeFrames {
    return self->_nativeFrames;
}

// [0x0d8738..0x0d8758]
- (void)setNativeFrames:(id)nativeFrames {
    *(self + 0x218) = nativeFrames;
    return;
}

// [0x0d8758..0x0d8760]
- (id)appliedFrames {
    return self->_appliedFrames;
}

// [0x0d8760..0x0d8780]
- (void)setAppliedFrames:(id)appliedFrames {
    *(self + 0x220) = appliedFrames;
    return;
}

// [0x0d8780..0x0d8788]
- (id)maskedTabs {
    return self->_maskedTabs;
}

// [0x0d8788..0x0d87a8]
- (void)setMaskedTabs:(id)maskedTabs {
    *(self + 0x228) = maskedTabs;
    return;
}

// [0x0d87a8..0x0d87b0]
- (id)tabIcons {
    return self->_tabIcons;
}

// [0x0d87b0..0x0d87d0]
- (void)setTabIcons:(id)tabIcons {
    *(self + 0x230) = tabIcons;
    return;
}

// [0x0d87d0..0x0d87d4]
- (BOOL)applied {
    return self->_applied;
}

// [0x0d87d4..0x0d87d8]
- (void)setApplied:(BOOL)applied {
    self->_applied = applied;
    return;
}

// [0x0d87d8..0x0d87dc]
- (BOOL)pending {
    return self->_pending;
}

// [0x0d87dc..0x0d87e0]
- (void)setPending:(BOOL)pending {
    self->_pending = pending;
    return;
}

// [0x0d87e0..0x0d87e8]
- (BOOL)applying {
    return self->_applying;
}

// [0x0d87e8..0x0d87f0]
- (void)setApplying:(BOOL)applying {
    self->_applying = applying;
    return;
}

// [0x0d87f0..0x0d87f8]
- (BOOL)ownsDockClipping {
    return self->_ownsDockClipping;
}

// [0x0d87f8..0x0d8800]
- (void)setOwnsDockClipping:(BOOL)ownsDockClipping {
    self->_ownsDockClipping = ownsDockClipping;
    return;
}

// [0x0d8800..0x0d8808]
- (id)lastReport {
    return self->_lastReport;
}

// [0x0d8808..0x0d8810]
- (void)setLastReport:(id)lastReport {
    self->_lastReport = lastReport;
    return;
}

// [0x0d8810..0x0d899c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
