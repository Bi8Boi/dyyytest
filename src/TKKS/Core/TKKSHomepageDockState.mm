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
    r1 = DYMsg(*(arg0 + 0x20), @selector(setPending:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(sync));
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
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(dockIconPreset));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"innerView"]);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"viewController"]);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"tabBarItem"]);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r6, @[@"title"]);
    if (!r7) goto label_0x0d8aac;
    goto label_0x0d8b04;

label_0x0d8aac: ;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), arg0, @[@"accessibilityLabel"]);
    if (r8) goto label_0x0d8af8;
    r9 = DYMsg(objc_getClass("UIView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r4, r9, arg0, @[@"accessibilityLabel"]);
    if (!(r10 & 1)) goto label_0x0d8af8;
    r11 = hook_or_fn_0x0dbc14(r4, 5, arg0, @[@"accessibilityLabel"]);
    goto label_0x0d8b00;
    r12 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"，,。\n");
    r13 = DYMsg(r8, @selector(componentsSeparatedByCharactersInSet:), r12);
    r14 = DYMsg(r13, @selector(firstObject));
    r15 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r16 = DYMsg(r14, @selector(stringByTrimmingCharactersInSet:), r15);
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg0, @[@"type"], -1);
    if (((r17 >> 63) & 1)) goto label_0x0d8c14;
    if (g_data_0x88b9a8) goto label_0x0d8bd0;
    r18 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88b9a8 = r18;
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r17);
    r20 = DYMsg(g_data_0x88b9a8, @selector(objectForKeyedSubscript:), r19);
    if (!r20) goto label_0x0d8c1c;
    goto label_0x0d8cc4;

label_0x0d8c14: ;
    goto label_0x0d8cd0;

label_0x0d8c1c: ;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWENormalModeTabBarItemConfigsMap"), @[@"sharedMap"]);
    r22 = DYCallSDK(NSSelectorFromString, @"getTabIdWithTabBarItemType:", DYCallSDK(NSClassFromString, @"AWENormalModeTabBarItemConfigsMap"), @[@"sharedMap"]);
    r23 = DYCallSDK(objc_opt_respondsToSelector, r21, r22, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarItemConfigsMap"), @[@"sharedMap"]);
    if (!(r23 & 1)) goto label_0x0d8ca4;
    r24 = DYMsg(r21, r22, r17);
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, r17, @[@"sharedMap"]);
    if (!(r26 & 1)) goto label_0x0d8cb0;
    r27 = DYMsg(r24, @selector(length));
    if (!r27) goto label_0x0d8cb0;
    r28 = DYMsg(r16[0x9a8], @selector(setObject:forKeyedSubscript:), r24, r19);
    goto label_0x0d8cb4;

label_0x0d8ca4: ;
    goto label_0x0d8cc0;

label_0x0d8cb0: ;

label_0x0d8cd0: ;
    r29 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%llu");
    r30 = DYMsg(0, @selector(isEqualToString:), @"homepage_home");
    if ((r30 & 1)) goto label_0x0d8d48;
    r31 = DYMsg(r16, @selector(hasPrefix:), @"首页");
    if ((r31 & 1)) goto label_0x0d8d48;
    r32 = DYMsg(r16, @selector(isEqualToString:), @"返回");
    if ((r32 & 1)) goto label_0x0d8d48;
    r33 = DYMsg(r16, @selector(isEqualToString:), @"返回推荐");
    if ((r33 & 1)) goto label_0x0d8d48;
    r34 = DYMsg(r16, @selector(isEqualToString:), @"返回首页");
    if (!r34) goto label_0x0d8e00;
    r35 = hook_or_fn_0x0dbd14(@"DYInsDYskinDockTitleHome", @"首页", @"返回首页");
    r36 = hook_or_fn_0x0dbdc4(@"home", r3, @"返回首页");

label_0x0d8db0: ;
    r37 = DYMsg(v0, @selector(dictionaryWithObjects:forKeys:count:), v2, v3, 4);

label_0x0d8dc8: ;
    if (stack_chk_guard != v8) goto label_0x0d919c;
    return r37;

label_0x0d8e00: ;
    r38 = DYMsg(0, @selector(isEqualToString:), @"homepage_familiar");
    if ((r38 & 1)) goto label_0x0d8e20;
    r39 = DYMsg(r16, @selector(hasPrefix:), @"朋友");
    if (!r39) goto label_0x0d8e90;
    r40 = hook_or_fn_0x0dbd14(@"DYInsDYskinDockTitleFriends", @"朋友", @"朋友");
    r41 = hook_or_fn_0x0dbdc4(@"friends", r3, @"朋友");
    goto label_0x0d8db0;

label_0x0d8e90: ;
    r42 = DYMsg(0, @selector(isEqualToString:), @"homepage_notification");
    if ((r42 & 1)) goto label_0x0d8eb0;
    r43 = DYMsg(r16, @selector(hasPrefix:), @"消息");
    if (!r43) goto label_0x0d8f20;
    r44 = hook_or_fn_0x0dbd14(@"DYInsDYskinDockTitleMessage", @"消息", @"消息");
    r45 = hook_or_fn_0x0dbdc4(@"messages", r3, @"消息");
    goto label_0x0d8db0;

label_0x0d8f20: ;
    r46 = DYMsg(0, @selector(isEqualToString:), @"homepage_profile");
    if ((r46 & 1)) goto label_0x0d8f50;
    r47 = DYMsg(r16, @selector(hasPrefix:), @"我");
    if ((r47 & 1)) goto label_0x0d8f50;
    r48 = DYMsg(r16, @selector(hasPrefix:), @"个人主页");
    if (!r48) goto label_0x0d8fc0;
    r49 = hook_or_fn_0x0dbd14(@"DYInsDYskinDockTitleMe", @"我", @"个人主页");
    r50 = hook_or_fn_0x0dbdc4(@"profile", r3, @"个人主页");
    goto label_0x0d8db0;

label_0x0d8fc0: ;
    r51 = DYMsg(0, @selector(isEqualToString:), @"homepage_mall");
    if ((r51 & 1)) goto label_0x0d8ff0;
    r52 = DYMsg(r16, @selector(hasPrefix:), @"商城");
    if ((r52 & 1)) goto label_0x0d8ff0;
    r53 = DYMsg(r16, @selector(hasPrefix:), @"购物");
    if (!r53) goto label_0x0d9060;

label_0x0d8ff0: ;
    r54 = hook_or_fn_0x0dbdc4(@"shop", r3);
    r55 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xd0, &local_0xb0, 4);
    goto label_0x0d8dc8;

label_0x0d9060: ;
    r56 = DYMsg(r16, @selector(hasPrefix:), @"团购");
    if (!r56) goto label_0x0d90dc;
    r57 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x90, &local_0x70, 4);
    goto label_0x0d918c;

label_0x0d90dc: ;
    if (((r17 >> 63) & 1)) goto label_0x0d9100;
    r58 = DYMsg(r49[0xb88], @selector(stringWithFormat:), @"type:%ld");
    goto label_0x0d911c;
    r59 = DYMsg(@"title:", @selector(stringByAppendingString:), ((r57 == 0) ? DYVal(@"" ) : DYVal(r57)));

label_0x0d911c: ;
    r60 = DYMsg(r57, @selector(length));
    r61 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x30, 4);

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
    r1 = DYMsg(arg0[0x20], @selector(objectForKey:), arg1);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"id");
    r3 = DYMsg(arg0[0x20], @selector(objectForKey:), arg2);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"id");
    r5 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    r6 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    r7 = DYMsg(((r5 == 0) ? @(9007199261256542) : r5), @selector(compare:), ((r6 == 0) ? @(9007199261256542) : r6));
    return r7;
}

// [0x0d92b4..0x0d9364] // Refs: AWENormalModeTabBarGeneralPlusInnerButton, AWENormalModeTabBarPlusButton, TKKSRuntime
DYVal hook_or_fn_0x0d92b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"innerView"]);
    if (!DYCallSDK(NSClassFromString, @"AWENormalModeTabBarPlusButton")) goto label_0x0d931c;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarPlusButton"), arg0, @[@"innerView"]);
    if ((r2 & 1)) goto label_0x0d9330;

label_0x0d931c: ;
    if (!DYCallSDK(NSClassFromString, @"AWENormalModeTabBarGeneralPlusInnerButton")) goto label_0x0d9338;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarGeneralPlusInnerButton"));
    if ((r3 & 1)) goto label_0x0d9330;
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarGeneralPlusInnerButton"));
    if (!(r4 & 1)) goto label_0x0d9338;

label_0x0d9330: ;
    goto label_0x0d9350;

label_0x0d9338: ;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), arg0, @[@"type"], -1);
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
    r1 = DYCallSDK(CGRectGetMaxY, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0d93fc;
    r3 = DYCallSDK(CGRectGetHeight, r2, arg1, arg2, arg3);
    if (d0 >= 32) goto label_0x0d9604;

label_0x0d93fc: ;

label_0x0d940c: ;
    r4 = DYCallSDK(CGRectGetMinY);
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if ((v4 & 1)) goto label_0x0d94ac;
    r6 = DYMsg(r5, @selector(dockScale));
    r7 = DYMsg(r5, @selector(dockLengthDelta));
    r8 = DYMsg(r5, @selector(dockHeightDelta));

label_0x0d94ac: ;
    r9 = DYCallSDK(CGRectGetMinX);
    r10 = DYCallSDK(CGRectGetMaxX, r9);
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
    r12 = DYCallSDK(CGRectGetMaxY);
    if (d0 <= (d11 + 4)) goto label_0x0d940c;
    r13 = DYCallSDK(CGRectGetMaxY, r12);
    r14 = DYCallSDK(CGRectGetMaxY, r13);
    goto label_0x0d940c;

label_0x0d965c: ;
    r15 = DYCallSDK(CGRectIsEmpty);
    if (!r15) goto label_0x0d96f8;
    r16 = DYCallSDK(CGRectGetMinY, r15);
    goto label_0x0d9710;
    r17 = DYCallSDK(CGRectGetMidY, r16);
    r18 = DYCallSDK(CGRectGetMinY, r17);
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
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x778, 16);
    if (!r1) goto label_0x0d98cc;

label_0x0d9828: ;

label_0x0d982c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0d983c;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x0d983c: ;
    r3 = DYMsg(arg0[0x28], @selector(containsObject:), v8[0]);
    r4 = DYMsg(arg0[0x30], @selector(maskedTabs));
    if (!(r3 & 1)) goto label_0x0d9894;
    r5 = DYMsg(r4, @selector(containsObject:), v8[0]);
    if (!r5) goto label_0x0d98b0;
    r6 = DYMsg(arg0[0x30], @selector(maskedTabs));
    r7 = DYMsg(r6, @selector(removeObject:), v8[0]);
    goto label_0x0d98a4;

label_0x0d9894: ;
    r8 = DYMsg(v0, @selector(addObject:), v2);
    r9 = DYMsg(v8[0], @selector(isHidden));
    if ((r9 & 1)) goto label_0x0d98b0;

label_0x0d98a4: ;
    r10 = DYMsg(v8[0], @selector(setHidden:), v2);
    if ((0 + 1) < r1) goto label_0x0d982c;
    r11 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x778, 16);
    if (r11) goto label_0x0d9828;
    r12 = DYMsg(arg0[0x30], @selector(applied));
    if (!r12) goto label_0x0d9914;
    r13 = DYMsg(arg0[0x38], @selector(backgroundColor));
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(r13, @selector(isEqual:), r14);
    if ((r15 & 1)) goto label_0x0d9934;

label_0x0d9914: ;
    r16 = DYMsg(arg0[0x38], @selector(backgroundColor));
    r17 = DYMsg(arg0[0x30], @selector(setNativeBarColor:), r16);

label_0x0d9934: ;
    r18 = DYMsg(arg0[0x30], @selector(setApplied:), 1);
    r19 = DYCallSDK(CGRectGetMinY, r18, 1);
    r20 = DYMsg(arg0[0x38], @selector(bounds));
    r21 = DYCallSDK(CGRectGetMinY, r20, 1);
    if (d8 <= d0) goto label_0x0d9974;
    r22 = DYMsg(arg0[0x38], @selector(clipsToBounds));
    if (!(r22 & 1)) goto label_0x0d9974;
    goto label_0x0d99a4;

label_0x0d9974: ;
    r23 = DYMsg(arg0[0x30], @selector(ownsDockClipping));
    if (!r23) goto label_0x0d99b8;
    r24 = DYCallSDK(CGRectGetMinY, r23);
    r25 = DYMsg(arg0[0x38], @selector(bounds));
    r26 = DYCallSDK(CGRectGetMinY, r25);
    if (d8 < d0) goto label_0x0d99b8;

label_0x0d99a4: ;
    r27 = DYMsg(arg0[0x38], @selector(setClipsToBounds:), v2);
    r28 = DYMsg(arg0[0x30], @selector(setOwnsDockClipping:), 0);

label_0x0d99b8: ;
    r29 = DYMsg(arg0[0x38], @selector(backgroundColor));
    r30 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r31 = DYMsg(r29, @selector(isEqual:), r30);
    if ((r31 & 1)) goto label_0x0d9a0c;
    r32 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r33 = DYMsg(arg0[0x38], @selector(setBackgroundColor:), r32);

label_0x0d9a0c: ;
    r34 = DYCallSDK(objc_getAssociatedObject, arg0[0x38], g_data_0x88b380);
    r35 = DYMsg(r34, @selector(setHidden:), 1);
    r36 = DYMsg(@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x6f8, 16);
    if (!r36) goto label_0x0d9b90;

label_0x0d9a68: ;

label_0x0d9a6c: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x0d9a7c;
    r37 = DYCallSDK(objc_enumerationMutation, @[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]);

label_0x0d9a7c: ;
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x6f0, 1);
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0[0x38], r38);
    r40 = DYMsg(objc_getClass("UIView"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40, arg0[0x38], r38);
    if (!(r41 & 1)) goto label_0x0d9b70;
    r42 = DYMsg(r39, @selector(isDescendantOfView:), arg0[0x38]);
    if (!r42) goto label_0x0d9b70;
    r43 = DYMsg(arg0[0x30], @selector(backgroundHidden));
    r44 = DYMsg(r43, @selector(objectForKey:), r39);
    if (!r44) goto label_0x0d9b1c;
    r45 = DYMsg(r39, @selector(isHidden));
    if (!(r45 & 1)) goto label_0x0d9b20;
    goto label_0x0d9b60;

label_0x0d9b20: ;
    r46 = DYMsg(arg0[0x30], @selector(backgroundHidden));
    r47 = DYMsg(r39, @selector(isHidden));
    r48 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r47);
    r49 = DYMsg(r46, @selector(setObject:forKey:), r48, r39);
    r50 = DYMsg(r39, @selector(isHidden));
    if ((r50 & 1)) goto label_0x0d9b70;
    r51 = DYMsg(r39, @selector(setHidden:), 1);
    if ((0 + 1) < r36) goto label_0x0d9a6c;
    r52 = DYMsg(@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x6f8, 16);
    if (r52) goto label_0x0d9a68;

label_0x0d9b90: ;
    if (!DYCallSDK(NSClassFromString, @"AWETabBarSkinView")) goto label_0x0d9d90;
    r53 = DYMsg(arg0[0x38], @selector(subviews));
    r54 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r53);
    r55 = DYMsg(r54, @selector(count));
    if (!r55) goto label_0x0d9d8c;
    if (0 > 63) goto label_0x0d9d8c;
    r56 = DYMsg(r54, @selector(firstObject));
    r57 = DYMsg(r54, @selector(removeObjectAtIndex:), 0);
    r58 = DYMsg(arg0[0x30], @selector(dockPresentation));
    if (r56 == r58) goto label_0x0d9d18;
    r59 = DYMsg(arg0[0x30], @selector(systemDock));
    if (r56 == r59) goto label_0x0d9c9c;
    r60 = DYMsg(arg0[0x30], @selector(navigation));
    if (r56 == r60) goto label_0x0d9d1c;
    r61 = DYCallSDK(objc_opt_isKindOfClass, r56, DYCallSDK(NSClassFromString, @"AWETabBarSkinView"), 0);
    if (!(r61 & 1)) goto label_0x0d9ca4;
    r62 = DYMsg(arg0[0x30], @selector(backgroundHidden));
    r63 = DYMsg(r62, @selector(objectForKey:), r56);
    if (!r63) goto label_0x0d9d28;
    r64 = DYMsg(r56, @selector(isHidden));
    if (!(r64 & 1)) goto label_0x0d9d2c;
    goto label_0x0d9d6c;
    goto label_0x0d9d18;

label_0x0d9ca4: ;
    r65 = DYMsg(r56, @selector(subviews));
    r66 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x670, 16);
    if (!r66) goto label_0x0d9d18;

label_0x0d9ce0: ;

label_0x0d9ce4: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x0d9cf4;
    r67 = DYCallSDK(objc_enumerationMutation, r65);

label_0x0d9cf4: ;
    r68 = DYMsg(r54, @selector(addObject:), v8[0]);
    if ((0 + 1) < r66) goto label_0x0d9ce4;
    r69 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x670, 16);
    if (r69) goto label_0x0d9ce0;

label_0x0d9d1c: ;
    goto label_0x0d9bdc;

label_0x0d9d2c: ;
    r70 = DYMsg(arg0[0x30], @selector(backgroundHidden));
    r71 = DYMsg(r56, @selector(isHidden));
    r72 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r71);
    r73 = DYMsg(r70, @selector(setObject:forKey:), r72, r56);
    r74 = DYMsg(r56, @selector(isHidden));
    if ((r74 & 1)) goto label_0x0d9d78;
    r75 = DYMsg(r56, @selector(setHidden:), 1);
    r76 = DYMsg(r56, @selector(alpha));
    if (d0 <= d8) goto label_0x0d9d1c;
    r77 = DYMsg(r56, @selector(setAlpha:), 0.0);
    goto label_0x0d9d1c;

label_0x0d9d90: ;
    r78 = DYMsg(v0, @selector(preparePlatesInBar:), v2);
    r79 = DYMsg(arg0[0x30], @selector(setLastDockFloorY:), v2);
    r80 = DYMsg(arg0[0x40], @selector(boolValue));
    r81 = DYMsg(arg0[0x30], @selector(setLastDockLightMode:), r80);
    r82 = DYMsg(arg0[0x30], @selector(setNativeProfileButton:), 0);
    r83 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x5f0, 16);
    if (!r83) goto label_0x0d9e74;

label_0x0d9df0: ;

label_0x0d9df4: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x0d9e04;
    r84 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x0d9e04: ;
    r85 = DYMsg(arg0[0x48], @selector(objectForKey:), v8[0]);
    r86 = DYMsg(r85, @selector(objectForKeyedSubscript:), @"id");
    r87 = DYMsg(r86, @selector(isEqualToString:), @"profile");
    if (r87) goto label_0x0d9e64;
    if ((0 + 1) < r83) goto label_0x0d9df4;
    r88 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x5f0, 16);
    if (r88) goto label_0x0d9df0;
    goto label_0x0d9e74;

label_0x0d9e64: ;
    r89 = DYMsg(arg0[0x30], @selector(setNativeProfileButton:), v8[0]);
    r90 = DYMsg(arg0[0x50], @selector(dockFabSide));
    r91 = DYMsg(arg0[0x50], @selector(dockFabMode));
    if (arg0[0xf0] != 1) goto label_0x0d9f50;
    if ((arg0[0xf1] & 1)) goto label_0x0d9f10;
    if (r91 == 3) goto label_0x0d9f10;
    r92 = DYCallSDK(CGRectGetHeight, r91, v8[0]);
    r93 = DYCallSDK(CGRectGetWidth, r92, v8[0]);
    r94 = DYMsg(arg0[0x38], @selector(bounds));
    r95 = DYCallSDK(CGRectGetWidth, r94, v8[0]);
    if (r90 != 1) goto label_0x0d9f58;
    *(arg0[0x70][0x8] + 0x20) = ((d8 + (((d0 + 10) - (d8 + (d0 + 10))) * 0.5)) + 10);
    goto label_0x0d9f78;

label_0x0d9f10: ;
    if (r91 != 3) goto label_0x0d9f50;
    r96 = DYMsg(arg0[0x38], @selector(bounds));
    r97 = DYCallSDK(CGRectGetWidth, r96);
    r98 = DYCallSDK(CGRectGetWidth, r97);
    *(arg0[0x70][0x8] + 0x20) = ((d8 - d0) * 0.5);
    goto label_0x0d9f7c;

label_0x0d9f50: ;
    goto label_0x0d9f7c;
    *(arg0[0x70][0x8] + 0x20) = d0;
    r99 = DYMsg(arg0[0x40], @selector(boolValue));
    r100 = hook_or_fn_0x0db78c(r99);
    r101 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x1b8);
    r102 = DYMsg(arg0[0x30], @selector(navigation));
    r103 = DYMsg(r102, @selector(frame));
    r104 = DYCallSDK(CGRectEqualToRect, r103, &local_0x1b8);
    if ((r104 & 1)) goto label_0x0da014;
    r105 = DYMsg(arg0[0x30], @selector(navigation));
    r106 = DYMsg(r105, @selector(setFrame:), CGRectMake(((d9 + d0) + d10), 1.60807e-314, d2, d3));

label_0x0da014: ;
    r107 = DYCallSDK(CGRectGetHeight);
    r108 = DYMsg(arg0[0x30], @selector(navigation));
    r109 = DYMsg(r108, @selector(setCornerRadius:), d0);
    if (!1) goto label_0x0da048;
    goto label_0x0da04c;

label_0x0da048: ;

label_0x0da04c: ;
    r110 = DYMsg(arg0[0x30], @selector(setNativePublishButton:), v2);
    r111 = DYMsg(arg0[0x30], @selector(useFallbackForPresentation));
    if ((r111 & 1)) goto label_0x0da0dc;
    if ((arg0[0xf1] & 1)) goto label_0x0da0dc;
    if (!arg0[0x58]) goto label_0x0da07c;
    if (arg0[0xf0] != 1) goto label_0x0da0dc;

label_0x0da07c: ;
    r112 = DYMsg(v0, @selector(boolValue));
    r113 = DYMsg(arg0[0x50], @selector(dockShowsTitles));
    r114 = DYMsg(arg0[0x30], @selector(prepareSystemDock:choices:frame:compactFrame:spacing:light:showsTitles:hasAvatar:), arg0[0x60], r85, arg0[0xb8], r112, r113, arg0[0xf2], arg0[0x70], v9);
    goto label_0x0da0e0;

label_0x0da0dc: ;

label_0x0da0e0: ;
    *(arg0[0x80][0x8] + 0x18) = w0;
    if ((arg0[0x80][0x8][0x18] & 1)) goto label_0x0da1ac;
    r115 = DYMsg(arg0[0x30], @selector(useFallbackForPresentation));
    if ((r115 & 1)) goto label_0x0da1ac;
    if ((arg0[0xf1] & 1)) goto label_0x0da1ac;
    r116 = DYMsg(arg0[0x30], @selector(chatCover));
    if (r116) goto label_0x0da148;
    r117 = DYMsg(arg0[0x30], @selector(sidebarCover));
    if (r117) goto label_0x0da148;
    r118 = DYMsg(arg0[0x30], @selector(presentationAwaitingFrame));
    if (!r118) goto label_0x0da1ac;

label_0x0da148: ;
    r119 = DYMsg(arg0[0x30], @selector(systemDock));
    r120 = DYMsg(r119, @selector(activePlatter));
    r121 = DYMsg(arg0[0x30], @selector(systemDock));
    r122 = DYMsg(r120, @selector(isDescendantOfView:), r121);
    if (!r116) goto label_0x0db68c;
    if (!r122) goto label_0x0da1ac;

label_0x0da1a4: ;
    *(arg0[0x80][0x8] + 0x18) = 1;
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0da1bc;
    goto label_0x0da1c8;

label_0x0da1bc: ;
    r123 = DYMsg(arg0[0x30], @selector(deactivateSystemDock));

label_0x0da1c8: ;
    if (1 != 1) goto label_0x0da384;
    r124 = DYMsg(arg0[0x30], @selector(systemDock));
    r125 = DYMsg(r124, @selector(activePlatter));
    if (!r125) goto label_0x0da380;
    r126 = DYMsg(arg0[0x30], @selector(systemDock));
    r127 = DYMsg(r126, @selector(activePlatter));
    r128 = DYMsg(arg0[0x30], @selector(systemDock));
    r129 = DYMsg(r128, @selector(activePlatter));
    r130 = DYMsg(r129, @selector(bounds));
    r131 = DYMsg(r127, @selector(convertRect:toView:), arg0[0x38], v3);
    r132 = DYCallSDK(CGRectGetWidth, r126, arg0[0x38]);
    r133 = DYCallSDK(CGRectGetHeight, r132, arg0[0x38]);
    if (d12 <= 80) goto label_0x0da480;
    r134 = DYCallSDK(CGRectGetHeight, r133, arg0[0x38]);
    r135 = DYMsg(arg0[0x38], @selector(bounds));
    r136 = DYCallSDK(CGRectGetWidth, r135, arg0[0x38]);
    r137 = DYCallSDK(CGRectGetMidX, r136, arg0[0x38]);
    if (((d15 + d14) + 10) <= 0.5) goto label_0x0da348;
    r138 = DYMsg(arg0[0x30], @selector(systemDock));
    r139 = DYMsg(r138, @selector(center));
    r140 = DYMsg(arg0[0x30], @selector(systemDock));
    r141 = DYMsg(r140, @selector(setCenter:), arg0[0x38]);

label_0x0da348: ;
    r142 = DYCallSDK(CGRectGetMidY);
    goto label_0x0da480;

label_0x0da384: ;
    if (!(v8 & 1)) goto label_0x0da480;
    if (r91 != 3) goto label_0x0da480;
    r143 = DYMsg(arg0[0x30], @selector(systemDock));
    r144 = DYMsg(r143, @selector(activePlatter));
    if (!r144) goto label_0x0da480;
    r145 = DYMsg(arg0[0x30], @selector(systemDock));
    r146 = DYMsg(r145, @selector(activePlatter));
    r147 = DYMsg(arg0[0x30], @selector(systemDock));
    r148 = DYMsg(r147, @selector(activePlatter));
    r149 = DYMsg(r148, @selector(bounds));
    r150 = DYMsg(r146, @selector(convertRect:toView:), arg0[0x38], v3);
    r151 = DYMsg(arg0[0x38], @selector(bounds));
    r152 = DYCallSDK(CGRectGetMidX, r151, arg0[0x38]);
    r153 = DYCallSDK(CGRectGetMidX, r152, arg0[0x38]);
    if (d1 <= 0.5) goto label_0x0da480;
    r154 = DYMsg(arg0[0x30], @selector(systemDock));
    r155 = DYMsg(r154, @selector(center));
    r156 = DYMsg(arg0[0x30], @selector(systemDock));
    r157 = DYMsg(r156, @selector(setCenter:), arg0[0x38]);

label_0x0da480: ;
    if (!1) goto label_0x0da4f8;
    r158 = DYMsg(arg0[0x30], @selector(publish));
    r159 = DYMsg(r158, @selector(frame));
    r160 = DYCallSDK(CGRectEqualToRect, r159);
    if ((r160 & 1)) goto label_0x0da4d4;
    r161 = DYMsg(arg0[0x30], @selector(publish));
    r162 = DYMsg(r161, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0da4d4: ;
    r163 = DYCallSDK(CGRectGetHeight);
    r164 = DYMsg(arg0[0x30], @selector(publish));
    r165 = DYMsg(r164, @selector(setCornerRadius:), d0);
    r166 = DYMsg(arg0[0x30], @selector(tabIcons));
    r167 = DYMsg(r166, @selector(objectEnumerator));
    r168 = DYMsg(r167, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x570, 16);
    if (!r168) goto label_0x0da578;

label_0x0da53c: ;

label_0x0da540: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x0da550;
    r169 = DYCallSDK(objc_enumerationMutation, r167);

label_0x0da550: ;
    r170 = DYMsg(v8[0], @selector(restoreIcon));
    if ((0 + 1) < r168) goto label_0x0da540;
    r171 = DYMsg(r167, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x570, 16);
    if (r171) goto label_0x0da53c;
    r172 = DYMsg(arg0[0x30], @selector(tabIcons));
    r173 = DYMsg(r172, @selector(removeAllObjects));
    r174 = DYMsg(arg0[0x30], @selector(systemOriginalMasks));
    r175 = DYMsg(r174, @selector(keyEnumerator));
    r176 = DYMsg(r175, @selector(allObjects));
    r177 = DYMsg(r176, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x4f0, 16);
    if (!r177) goto label_0x0da690;

label_0x0da5fc: ;

label_0x0da600: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x0da610;
    r178 = DYCallSDK(objc_enumerationMutation, r176);

label_0x0da610: ;
    if (arg0[0xf1] != 1) goto label_0x0da62c;
    goto label_0x0da644;
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0da640;
    goto label_0x0da644;

label_0x0da640: ;
    r179 = DYMsg(arg0[0x68], @selector(containsObject:), v8[0]);
    if ((r179 & 1)) goto label_0x0da668;
    if (!((r91 != 3) ? 1 : (0 + 1))) goto label_0x0da65c;
    if (v8[0] == arg0[0x58]) goto label_0x0da668;

label_0x0da65c: ;
    r180 = DYMsg(arg0[0x30], @selector(restoreSystemTabMaskForButton:), v8[0]);
    if ((0 + 1) < r177) goto label_0x0da600;
    r181 = DYMsg(r176, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x4f0, 16);
    if (r181) goto label_0x0da5fc;
    if (((r91 != 3) ? 1 : (0 + 1))) goto label_0x0da6a4;
    goto label_0x0da6b4;

label_0x0da690: ;
    if (!(((v8[0] != 3) ? 1 : (0 + 1)) & 1)) goto label_0x0da6b4;

label_0x0da6a4: ;
    if (!arg0[0x58]) goto label_0x0da6b4;
    r182 = DYMsg(arg0[0x30], @selector(maskNativeDockButton:), arg0[0x58]);

label_0x0da6b4: ;
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0da6e0;
    goto label_0x0da6e8;

label_0x0da6e0: ;
    if (!w8) goto label_0x0da778;

label_0x0da6e8: ;
    r183 = DYMsg(arg0[v8], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x470, 16);
    if (!r183) goto label_0x0da7dc;

label_0x0da718: ;

label_0x0da71c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0da72c;
    r184 = DYCallSDK(objc_enumerationMutation, arg0[v8]);

label_0x0da72c: ;
    r185 = DYMsg(arg0[0x30], @selector(maskNativeDockButton:), v8[0]);
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0da758;
    r186 = DYMsg(arg0[0x30], @selector(syncSystemBadgeForButton:), v8[0]);
    if ((0 + 1) < r183) goto label_0x0da71c;
    r187 = DYMsg(arg0[v8], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x470, 16);
    if (r187) goto label_0x0da718;
    goto label_0x0da7dc;
    r188 = DYMsg(arg0[0x68], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x3f0, 16);
    if (!r188) goto label_0x0da7dc;

label_0x0da7a0: ;
    if ((*DYVal(v8)) == (*&local_0xb0)) goto label_0x0da7b0;
    r189 = DYCallSDK(objc_enumerationMutation, arg0[0x68]);

label_0x0da7b0: ;
    r190 = DYMsg(arg0[0x30], @selector(maskNativeDockButton:), v8[0]);
    if ((0 + 1) < r188) goto label_0x0da7a4;
    r191 = DYMsg(arg0[0x68], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x3f0, 16);
    if (r191) goto label_0x0da7a0;
    r192 = DYMsg(arg0[0x30], @selector(appliedFrames));
    r193 = DYMsg(r192, @selector(keyEnumerator));
    r194 = DYMsg(r193, @selector(allObjects));
    r195 = DYMsg(r194, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x370, 16);
    if (!r195) goto label_0x0da870;

label_0x0da834: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0da844;
    r196 = DYCallSDK(objc_enumerationMutation, r194);

label_0x0da844: ;
    r197 = DYMsg(arg0[0x30], @selector(restoreNativeDockFrameForButton:), v8[0]);
    if ((0 + 1) < r195) goto label_0x0da838;
    r198 = DYMsg(r194, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x370, 16);
    if (r198) goto label_0x0da834;
    r199 = DYMsg(arg0[0x30], @selector(idleCollapsed));
    if ((arg0[0x80][0x8][0x18] & 1)) goto label_0x0da894;
    if (!(arg0[0xf1] & 1)) goto label_0x0da8e8;

label_0x0da894: ;
    r200 = DYMsg(v0, @selector(dockShowsTitles));
    r201 = DYMsg(arg0[0x40], @selector(boolValue));
    r202 = DYMsg(arg0[0x30], @selector(updateFallbackProxyTabs:choices:navigationFrame:layoutCount:slotOffset:selectedIdx:showsTitles:light:hidden:), r198, (0 + 1), (0 + 1), (0 + 1), 9223372036854775807, r200, 1, v9, v10);
    goto label_0x0dab4c;

label_0x0da8e8: ;
    r203 = DYMsg(arg0[0x68], @selector(count));
    r204 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r203);
    r205 = DYMsg(arg0[0x68], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x2f0, 16);
    if (!r205) goto label_0x0da984;

label_0x0da930: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0da940;
    r206 = DYCallSDK(objc_enumerationMutation, arg0[0x68]);

label_0x0da940: ;
    r207 = DYMsg(arg0[0x48], @selector(objectForKey:), v8[0]);
    r208 = DYMsg(r204, @selector(addObject:), ((r207 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r207)));
    if ((0 + 1) < r205) goto label_0x0da934;
    r209 = DYMsg(arg0[0x68], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x2f0, 16);
    if (r209) goto label_0x0da930;
    r210 = DYMsg(arg0[0x30], @selector(lastFallbackTapButton));
    if (!r210) goto label_0x0daa10;
    r211 = DYCallSDK(CACurrentMediaTime, r210, &local_0x30, &local_0x2f0);
    r212 = DYMsg(arg0[0x30], @selector(lastFallbackTapTime));
    if ((d8 - d0) <= 0.85) goto label_0x0daa10;
    r213 = DYMsg(arg0[0x30], @selector(lastFallbackTapButton));
    r214 = DYMsg(arg0[0x68], @selector(containsObject:), r213);
    if (!(r214 & 1)) goto label_0x0daa14;
    r215 = DYMsg(arg0[0x30], @selector(lastFallbackTapButton));
    r216 = DYMsg(arg0[0x68], @selector(indexOfObjectIdenticalTo:), r215);
    goto label_0x0daa6c;

label_0x0daa14: ;
    r217 = DYMsg(arg0[0x30], @selector(tabController));
    r218 = DYMsg(arg0[0x30], @selector(selectedNativeButton));
    r219 = DYMsg(arg0[0x30], @selector(lastSyncedChoiceID));
    r220 = hook_or_fn_0x0db9ac(arg0[0x68], r204, r217, r218);
    if (r220 == 9223372036854775807) goto label_0x0daaf4;
    r221 = DYMsg(r204, @selector(count));
    if (r220 >= r221) goto label_0x0daaf4;
    r222 = DYMsg(r204, @selector(objectAtIndexedSubscript:), r220);
    r223 = DYMsg(r222, @selector(objectForKeyedSubscript:), @"id");
    r224 = DYMsg(r223, @selector(length));
    if (!r224) goto label_0x0daaf4;
    r225 = DYMsg(r204, @selector(objectAtIndexedSubscript:), r220);
    r226 = DYMsg(r225, @selector(objectForKeyedSubscript:), @"id");
    r227 = DYMsg(arg0[0x30], @selector(setLastSyncedChoiceID:), r226);

label_0x0daaf4: ;
    r228 = DYMsg(v0, @selector(dockShowsTitles));
    r229 = DYMsg(arg0[0x40], @selector(boolValue));
    r230 = DYMsg(arg0[0x30], @selector(updateFallbackProxyTabs:choices:navigationFrame:layoutCount:slotOffset:selectedIdx:showsTitles:light:hidden:), r226, r121, r224, CGRectNull, r220, r228, v8, v9, v10);

label_0x0dab4c: ;
    r231 = DYMsg(arg0[0x30], @selector(publish));
    r232 = DYMsg(r231, @selector(setHidden:), v2);
    r233 = DYMsg(arg0[0x30], @selector(publishControl));
    r234 = DYMsg(r233, @selector(setHidden:), v2);
    if ((v8[0x8] & 1)) goto label_0x0db1a0;
    r235 = DYCallSDK(CGRectGetWidth, r233);
    r236 = DYCallSDK(CGRectGetHeight, r235);
    r237 = DYMsg(arg0[0x30], @selector(publish));
    r238 = DYMsg(r237, @selector(setCornerRadius:), d0);
    r239 = DYMsg(arg0[0x30], @selector(publish));
    r240 = DYMsg(r239, @selector(contentView));
    r241 = DYMsg(r240, @selector(bounds));
    r242 = DYMsg(arg0[0x30], @selector(publishControl));
    r243 = DYMsg(r242, @selector(setFrame:), CGRectMake(d0, 0.5, d2, d3));
    r244 = DYMsg(arg0[0x30], @selector(publishControl));
    r245 = DYMsg(r244, @selector(gestureRecognizers));
    r246 = DYMsg(r245, @selector(firstObject));
    r247 = DYMsg(arg0[0x50], @selector(dockFabMode));
    if (!r247) goto label_0x0dac68;
    goto label_0x0dac80;

label_0x0dac68: ;
    r248 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg0[0x58], @[@"canHandleLongPress"], 0);
    r249 = DYMsg(r246, @selector(setEnabled:), r248);
    r250 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r251 = DYMsg(r250, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    if (!r251) goto label_0x0dadc4;
    r252 = hook_or_fn_0x492c50(@"dock_fab", @"DYInsDockCustomIconsEnabled", @[@"canHandleLongPress"]);
    if (!r252) goto label_0x0dadc4;
    r253 = DYMsg(arg0[0x30], @selector(publishAvatarView));
    r254 = DYMsg(r253, @selector(setHidden:), 1);
    r255 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r256 = DYMsg(r255, @selector(setHidden:), 0);
    r257 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r258 = DYMsg(r257, @selector(setContentMode:), 1);
    r259 = DYMsg(r252, @selector(imageWithRenderingMode:), 1);
    r260 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r261 = DYMsg(r260, @selector(setImage:), r259);
    r262 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r263 = DYMsg(r262, @selector(setAccessibilityIdentifier:), @"__custom_fab__");
    r264 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r265 = DYMsg(r264, @selector(setFrame:), CGRectMake((d1 - d8), d1, 0.5, 28));
    goto label_0x0db0d8;
    r266 = DYMsg(arg0[0x50], @selector(dockFabMode));
    if (r266 != 1) goto label_0x0dae94;
    r267 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r268 = DYMsg(r267, @selector(setHidden:), 1);
    r269 = DYMsg(arg0[0x30], @selector(publishAvatarView));
    r270 = DYMsg(r269, @selector(setHidden:), 0);
    r271 = DYCallSDK(CGRectInset, r269, 0, @[@"canHandleLongPress"]);
    r272 = DYMsg(arg0[0x30], @selector(publishAvatarView));
    r273 = DYMsg(r272, @selector(setFrame:), CGRectMake((d1 - d8), d1, 0.5, 28));
    r274 = DYCallSDK(CGRectGetWidth, r272, 0, @[@"canHandleLongPress"]);
    r275 = DYMsg(arg0[0x30], @selector(publishAvatarView));
    r276 = DYMsg(r275, @selector(layer));
    r277 = DYMsg(r276, @selector(setCornerRadius:), (d1 - d8));
    r278 = DYMsg(arg0[0x40], @selector(boolValue));
    if (!r278) goto label_0x0db038;
    goto label_0x0db044;

label_0x0dae94: ;
    r279 = DYMsg(v0, @selector(publishAvatarView));
    r280 = DYMsg(r279, @selector(setHidden:), 1);
    r281 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r282 = DYMsg(r281, @selector(setHidden:), 0);
    r283 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r284 = DYMsg(r283, @selector(setContentMode:), 4);
    r285 = DYMsg(arg0[0x50], @selector(dockFabMode));
    r286 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r287 = DYMsg(r286, @selector(accessibilityIdentifier));
    r288 = DYMsg(r287, @selector(isEqualToString:), ((r285 == 2) ? DYVal(@"magnifyingglass" ) : DYVal(@"plus")));
    if ((r288 & 1)) goto label_0x0dafdc;
    r289 = DYMsg(arg0[0x50], @selector(dockFabMode));
    r290 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r291 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r285 == 2) ? DYVal(@"magnifyingglass" ) : DYVal(@"plus")), r290);
    r292 = DYMsg(r291, @selector(imageWithRenderingMode:), 2);
    r293 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r294 = DYMsg(r293, @selector(setImage:), r292);
    r295 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r296 = DYMsg(r295, @selector(setAccessibilityIdentifier:), ((r285 == 2) ? DYVal(@"magnifyingglass" ) : DYVal(@"plus")));

label_0x0dafdc: ;
    r297 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r298 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r299 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r300 = DYMsg(r299, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r301 = DYMsg(arg0[0x40], @selector(boolValue));
    if (!r301) goto label_0x0db0e0;
    r302 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x0db0ec;

label_0x0db038: ;

label_0x0db044: ;
    r303 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r304 = DYMsg(r303, @selector(CGColor));
    r305 = DYMsg(arg0[0x30], @selector(publishAvatarView));
    r306 = DYMsg(r305, @selector(layer));
    r307 = DYMsg(r306, @selector(setBorderColor:), r304);
    r308 = DYMsg(arg0[0x30], @selector(publishAvatarURL));
    r309 = DYMsg(arg0[0x30], @selector(publishAvatarView));
    r310 = DYMsg(arg0[0x30], @selector(loadLoginAvatarIntoImageView:urlCache:), r309, &local_0x28);
    r311 = DYMsg(arg0[0x30], @selector(setPublishAvatarURL:), r308);

label_0x0db0d8: ;
    goto label_0x0db124;

label_0x0db0e0: ;
    r312 = DYMsg(v0, @selector(whiteColor));

label_0x0db0ec: ;
    r313 = DYMsg(arg0[0x30], @selector(plusGlyph));
    r314 = DYMsg(r313, @selector(setTintColor:), v0);
    r315 = DYMsg(objc_getClass("CATransaction"), @selector(commit));

label_0x0db124: ;
    r316 = DYMsg(arg0[0x30], @selector(publish));
    r317 = DYMsg(r316, @selector(contentView));
    r318 = DYMsg(arg0[0x30], @selector(publishControl));
    r319 = DYMsg(r317, @selector(bringSubviewToFront:), r318);
    r320 = DYMsg(arg0[0x30], @selector(dockPresentation));
    r321 = DYMsg(arg0[0x30], @selector(publish));
    r322 = DYMsg(r320, @selector(bringSubviewToFront:), r321);
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0db1b0;
    goto label_0x0db1b8;

label_0x0db1b0: ;

label_0x0db1b8: ;
    r323 = DYMsg(arg0[0x30], @selector(navigation));
    r324 = DYMsg(r323, @selector(setHidden:), v2);
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0db1fc;
    r325 = DYMsg(arg0[0x30], @selector(systemDock));
    r326 = DYMsg(r325, @selector(setHidden:), r199);

label_0x0db1fc: ;
    r327 = DYMsg(arg0[0x30], @selector(idleCollapseBtn));
    if (!r327) goto label_0x0db29c;
    r328 = DYMsg(arg0[0x30], @selector(idleCollapseBtn));
    r329 = DYMsg(r328, @selector(setHidden:), r327);
    if ((r327 & 1)) goto label_0x0db29c;
    r330 = DYMsg(r328, @selector(idleCollapsePillFrameInBar:), r327);
    r331 = DYMsg(arg0[0x30], @selector(idleCollapseBtn));
    r332 = DYMsg(r331, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r333 = DYMsg(arg0[0x40], @selector(boolValue));
    r334 = DYMsg(arg0[0x30], @selector(updateIdleCollapsePillAppearance:), r333);
    r335 = DYMsg(arg0[0x30], @selector(dockPresentation));
    r336 = DYMsg(arg0[0x30], @selector(idleCollapseBtn));
    r337 = DYMsg(r335, @selector(bringSubviewToFront:), r336);

label_0x0db29c: ;
    r338 = DYMsg(arg0[0x30], @selector(syncIdleGyroMonitoring));
    r339 = DYMsg(arg0[0x50], @selector(dockAutoCollapseSeconds));
    if (r339 < 1) goto label_0x0db2e0;
    r340 = DYMsg(arg0[0x30], @selector(idleCollapsed));
    if ((r340 & 1)) goto label_0x0db2e0;
    r341 = DYMsg(arg0[0x30], @selector(idleShrinkTimer));
    if (r341) goto label_0x0db2e0;
    r342 = DYMsg(arg0[0x30], @selector(resetIdleShrinkTimer));
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0db354;
    r343 = DYMsg(arg0[0x30], @selector(systemDock));
    r344 = DYMsg(r343, @selector(activePlatter));
    r345 = DYMsg(arg0[0x30], @selector(systemDock));
    r346 = DYMsg(r345, @selector(activePlatter));
    r347 = DYMsg(r346, @selector(bounds));
    r348 = DYMsg(r344, @selector(convertRect:toView:), arg0[0x38], v3);
    goto label_0x0db360;

label_0x0db360: ;
    r349 = DYMsg(arg0[0x30], @selector(avatarControl));
    r350 = DYMsg(r349, @selector(setHidden:), v2);
    r351 = DYMsg(arg0[0x30], @selector(avatarControl));
    r352 = DYMsg(r351, @selector(isHidden));
    if (!r352) goto label_0x0db3b4;
    r353 = DYMsg(arg0[0x30], @selector(avatarGlass));
    r354 = DYMsg(r353, @selector(setHidden:), 1);
    goto label_0x0db468;
    if (arg0[0xf3] != 1) goto label_0x0db3e0;
    if ((arg0[0xf1] & 1)) goto label_0x0db450;
    goto label_0x0db450;

label_0x0db3e0: ;
    if ((v8 & 1)) goto label_0x0db450;
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0db41c;
    r355 = DYMsg(arg0[0x30], @selector(systemDock));
    r356 = DYMsg(r355, @selector(items));
    r357 = DYMsg(r356, @selector(count));
    goto label_0x0db420;

label_0x0db41c: ;
    r358 = DYCallSDK(CGRectGetWidth);
    r359 = DYCallSDK(CGRectGetMinX, r358);
    r360 = DYCallSDK(CGRectGetMinY, r359);
    r361 = DYCallSDK(CGRectGetHeight, r360);

label_0x0db450: ;
    r362 = DYMsg(arg0[0x40], @selector(boolValue));
    r363 = DYMsg(arg0[0x30], @selector(updateDockAvatarInFrame:light:), r362, v3);

label_0x0db468: ;
    r364 = DYMsg(arg0[0x50], @selector(homeDockGlowEnabled));
    r365 = DYMsg(arg0[0x30], @selector(dockPresentation));
    r366 = DYMsg(arg0[0x40], @selector(boolValue));
    r367 = DYMsg(arg0[0x30], @selector(syncGroupRimInBar:frame:light:), r365, r366, v4);
    if (!r364) goto label_0x0db4c0;
    if (arg0[0x80][0x8][0x18] != 1) goto label_0x0db4c0;
    goto label_0x0db4c4;

label_0x0db4c0: ;

label_0x0db4c4: ;
    r368 = DYMsg(arg0[0x30], @selector(systemRim));
    r369 = DYMsg(r368, @selector(glowEnabled));
    if (!(0 & 1)) goto label_0x0db520;
    if (!r369) goto label_0x0db520;
    r370 = DYMsg(arg0[0x30], @selector(systemRim));
    r371 = DYMsg(r370, @selector(lightBackdrop));
    r372 = DYMsg(arg0[0x40], @selector(boolValue));
    if (r371 != r372) goto label_0x0db530;
    goto label_0x0db564;

label_0x0db520: ;
    if (r370 == r371) goto label_0x0db564;

label_0x0db530: ;
    r373 = DYMsg(arg0[0x30], @selector(systemRim));
    r374 = DYMsg(arg0[0x40], @selector(boolValue));
    r375 = DYMsg(r373, @selector(syncWithEnabled:speed:lightBackdrop:), v2, r374, v4);

label_0x0db564: ;
    if (!r364) goto label_0x0db570;
    if (!(arg0[0x80][0x8][0x18] & 1)) goto label_0x0db578;

label_0x0db570: ;
    goto label_0x0db57c;

label_0x0db57c: ;
    r376 = DYMsg(arg0[0x30], @selector(navigation));
    r377 = DYMsg(r376, @selector(setOrbitalRimEnabled:), v2);
    if (1 != 1) goto label_0x0db5a8;
    goto label_0x0db5ac;

label_0x0db5a8: ;

label_0x0db5ac: ;
    r378 = DYMsg(arg0[0x30], @selector(publish));
    r379 = DYMsg(r378, @selector(setOrbitalRimEnabled:), v2);
    r380 = DYMsg(arg0[0x30], @selector(avatarControl));
    r381 = DYMsg(r380, @selector(isHidden));
    if ((r381 & 1)) goto label_0x0db610;
    r382 = DYMsg(arg0[0x30], @selector(dockPresentation));
    r383 = DYMsg(arg0[0x30], @selector(avatarControl));
    r384 = DYMsg(r382, @selector(bringSubviewToFront:), r383);

label_0x0db610: ;
    r385 = DYMsg(arg0[0x38], @selector(subviews));
    r386 = DYMsg(r385, @selector(lastObject));
    r387 = DYMsg(arg0[0x30], @selector(dockPresentation));
    if (r386 == r387) goto label_0x0db674;
    r388 = DYMsg(r385, @selector(dockPresentation));
    r389 = DYMsg(r385, @selector(bringSubviewToFront:), r388);
    if (stack_chk_guard != v8) goto label_0x0db69c;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSHomepageDockState")), @selector(init));
    if (!r1) goto label_0x0ce8a4;
    r2 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x210) = r2;
    r3 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x218) = r3;
    r4 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x220) = r4;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0x228) = r5;
    r6 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x230) = r6;
    r7 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x138) = r7;
    r8 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x140) = r8;
    r9 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x200) = r9;
    r10 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0xd8) = r10;
    *(r1 + 0x58) = 9223372036854775807;
    r11 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r12 = DYMsg(r11, @selector(addObserver:selector:name:object:), r1, @selector(homeDockSettingsChanged:), @"TKKSConfigDidChangeNotification", 0);
    return r1;

label_0x0ce8a4: ;
    return (id)DYVal();
}

// [0x0ce8b4..0x0ce938]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(idleShrinkTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);
    r4 = DYMsg(self, @selector(idleMotionManager));
    r5 = DYMsg(r4, @selector(stopDeviceMotionUpdates));
    r6 = DYMsg(self, @selector(setIdleMotionManager:), 0);
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(removeObserver:), self);
    r9 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSHomepageDockState")), @selector(dealloc));
    return;
}

// [0x0ce938..0x0ce9a4]
- (void)homeDockSettingsChanged:(id)homeDockSettingsChanged {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(dockAutoCollapseSeconds));
    if (r2 <= 0) goto label_0x0ce974;
    goto label_0x0ce988;
    r3 = DYMsg(self, @selector(idleCollapsed));
    if (!r3) goto label_0x0ce988;
    r4 = DYMsg(self, @selector(setIdleDockCollapsed:animated:), 0, 1);

label_0x0ce988: ;
    r5 = DYMsg(self, @selector(syncIdleGyroMonitoring));
    DYMsg(self, @selector(scheduleDock));
    return;

label_0x0ce974: ;
    return;
}

// [0x0ce9a4..0x0cea84]
- (void)restoreNativeDockFrameForButton:(id)restoreNativeDockFrameForButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(nativeFrames));
    r2 = DYMsg(r1, @selector(objectForKey:), restoreNativeDockFrameForButton);
    r3 = DYMsg(self, @selector(appliedFrames));
    r4 = DYMsg(r3, @selector(objectForKey:), restoreNativeDockFrameForButton);
    if (!r2) goto label_0x0cea40;
    if (!r4) goto label_0x0cea40;
    r5 = DYMsg(restoreNativeDockFrameForButton, @selector(frame));
    r6 = DYMsg(r4, @selector(CGRectValue));
    r7 = DYCallSDK(CGRectEqualToRect, r6, v30, restoreNativeDockFrameForButton);
    if (!r7) goto label_0x0cea40;
    r8 = DYMsg(restoreNativeDockFrameForButton, @selector(frame));
    r9 = DYMsg(r2, @selector(CGRectValue));
    r10 = DYCallSDK(CGRectEqualToRect, r9, v30, restoreNativeDockFrameForButton);
    if ((r10 & 1)) goto label_0x0cea40;
    r11 = DYMsg(r2, @selector(CGRectValue));
    r12 = DYMsg(restoreNativeDockFrameForButton, @selector(setFrame:), CGRectMake(restoreNativeDockFrameForButton, d1, d2, d3));

label_0x0cea40: ;
    r13 = DYMsg(self, @selector(nativeFrames));
    r14 = DYMsg(r13, @selector(removeObjectForKey:), restoreNativeDockFrameForButton);
    r15 = DYMsg(self, @selector(appliedFrames));
    r16 = DYMsg(r15, @selector(removeObjectForKey:), restoreNativeDockFrameForButton);
    return;
}

// [0x0cea84..0x0cec50]
- (void)loadLoginAvatarIntoImageView:(id)loadLoginAvatarIntoImageView urlCache:(id *)urlCache {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal cond;
    if (!loadLoginAvatarIntoImageView) goto label_0x0cec44;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEUserService"), @[@"sharedService"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"currentLoginUser"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarLarger"]);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r3, @[@"originURLList", @"urlList", @"URLList"]);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r3, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r6 & 1)) goto label_0x0ceb50;
    r7 = DYMsg(r4, @selector(firstObject));
    goto label_0x0ceb58;
    r8 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r3, r8, r3, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r9 & 1)) goto label_0x0ceb7c;
    r10 = DYMsg(r3, @selector(absoluteString));
    goto label_0x0ceb90;
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r3, r11, r3, @[@"originURLList", @"urlList", @"URLList"]);

label_0x0ceb90: ;
    if (!urlCache) goto label_0x0cebdc;
    r13 = DYMsg(((DYVal(urlCache) == 0) ? @"" : DYVal(urlCache)), @selector(isEqualToString:), ((((cond != 0) ? DYVal(r3 ) : DYVal(0)) == 0) ? @"" : ((cond != 0) ? DYVal(r3 ) : DYVal(0))));
    if (!r13) goto label_0x0cebd4;
    r14 = DYMsg(loadLoginAvatarIntoImageView, @selector(image));
    if (r14) goto label_0x0cec28;
    *urlCache = ((((cond != 0) ? DYVal(r3 ) : DYVal(0)) == 0) ? @"" : ((cond != 0) ? DYVal(r3 ) : DYVal(0)));

label_0x0cebdc: ;
    r15 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r16 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.fill");
    r17 = DYMsg(r15, @selector(loadURL:placeholder:title:intoImageView:), ((cond != 0) ? DYVal(r3 ) : DYVal(0)), r16, 0, loadLoginAvatarIntoImageView);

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
    r1 = DYMsg(self, @selector(tabController));
    if (!r1) goto label_0x0ced0c;
    r2 = DYCallSDK(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", triggerNativeTabButton);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), triggerNativeTabButton, @[@"singleTapGes"]);
    r4 = DYMsg(self, @selector(tabController));
    r5 = DYCallSDK(objc_opt_respondsToSelector, r4, r2, triggerNativeTabButton, @[@"singleTapGes"]);
    if (!(r5 & 1)) goto label_0x0cecf0;
    r6 = DYMsg(self, @selector(tabController));
    r7 = DYMsg(r6, r2, triggerNativeTabButton);
    goto label_0x0ced08;

label_0x0cecf0: ;
    r8 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, triggerNativeTabButton, r8);
    if (!(r9 & 1)) goto label_0x0ced08;
    r10 = DYMsg(triggerNativeTabButton, @selector(sendActionsForControlEvents:), 64);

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
    r1 = DYMsg(self, @selector(resetIdleShrinkTimer));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(dockFabMode));
    if (r3 != 2) goto label_0x0ced5c;
    r4 = hook_or_fn_0x3e55fc(r3, v30);
    goto label_0x0ceedc;

label_0x0ced5c: ;
    r5 = DYMsg(r2, @selector(dockFabMode));
    if (r5 != 1) goto label_0x0ceda0;
    r6 = DYMsg(r2, @selector(dockFabAction));
    if ((r6 - 1) > 4) goto label_0x0cee70;
    ((0xced54 + (DYVal(0x5c21ae)[(r6 - 1)] << 2)))(r6);
    return;
    r7 = hook_or_fn_0x48e48c(r6);
    goto label_0x0ceedc;

label_0x0ceda0: ;
    r8 = DYMsg(self, @selector(nativePublishButton));
    r9 = DYMsg(self, @selector(tabController));
    if (!r8) goto label_0x0ceed4;
    r10 = DYMsg(r8, @selector(isHidden));
    if ((r10 & 1)) goto label_0x0ceed4;
    r11 = DYMsg(r8, @selector(window));
    if (!r11) goto label_0x0ceed4;
    r12 = DYMsg(r8, @selector(window));
    r13 = DYMsg(self, @selector(bar));
    r14 = DYMsg(r13, @selector(window));
    if (r12 != r14) goto label_0x0ceed4;
    r15 = DYCallSDK(NSSelectorFromString, @"plusTabBarButtonDidClick:");
    r16 = DYCallSDK(objc_opt_respondsToSelector, r9, r15);
    if (!(r16 & 1)) goto label_0x0cee94;
    r17 = DYMsg(r9, r15, r8);
    goto label_0x0ceed4;
    goto label_0x0cee68;
    r18 = hook_or_fn_0x48e474(@"custom_parse", r15, r8);
    goto label_0x0ceedc;

label_0x0cee68: ;
    r19 = hook_or_fn_0x3cc5e0();
    goto label_0x0ceedc;

label_0x0cee70: ;
    r20 = DYMsg(r15, @selector(nativeProfileButton));
    if (!r20) goto label_0x0ceed8;
    r21 = DYMsg(r15, @selector(triggerNativeTabButton:), r20);
    goto label_0x0ceed8;
    r22 = DYCallSDK(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", r20);
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r20, @[@"singleTapGes"]);
    r24 = DYCallSDK(objc_opt_respondsToSelector, r9, r22, r20, @[@"singleTapGes"]);
    if (!(r24 & 1)) goto label_0x0ceed0;
    r25 = DYMsg(r9, r22, r20);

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
    r1 = DYMsg(self, @selector(resetIdleShrinkTimer));
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x0cef3c;
    r2 = DYMsg(self, @selector(publishAvatarView));
    r3 = DYMsg(r2, @selector(isHidden));
    if (!(r3 & 1)) goto label_0x0cef54;
    r4 = DYMsg(self, @selector(plusGlyph));
    goto label_0x0cef64;

label_0x0cef3c: ;
    r5 = DYMsg(self, @selector(publish));
    goto label_0x0cef68;

label_0x0cef54: ;
    r6 = DYMsg(r5, @selector(publishAvatarView));

label_0x0cef68: ;
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x0, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x0cef64: ;
    return;
}

// [0x0cefdc..0x0cf0c8]
- (void)handlePublishTouchUp {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x0cf02c;
    r1 = DYMsg(self, @selector(publishAvatarView));
    r2 = DYMsg(r1, @selector(isHidden));
    if (!(r2 & 1)) goto label_0x0cf044;
    r3 = DYMsg(self, @selector(plusGlyph));
    goto label_0x0cf054;

label_0x0cf02c: ;
    r4 = DYMsg(self, @selector(publish));
    goto label_0x0cf058;

label_0x0cf044: ;
    r5 = DYMsg(self, @selector(publishAvatarView));

label_0x0cf058: ;
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;

label_0x0cf054: ;
    return;
}

// [0x0cf0c8..0x0cf1ec]
- (void)pressDockPublish:(id)pressDockPublish {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = DYMsg(pressDockPublish, @selector(state));
    if (r1 != 3) goto label_0x0cf1e0;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(dockFabMode));
    if (r3) goto label_0x0cf1e0;
    r4 = DYMsg(self, @selector(nativePublishButton));
    r5 = DYCallSDK(NSSelectorFromString, @"tabBarButtonHandleLongPress:gestureRecognizer:", v30, pressDockPublish);
    r6 = DYMsg(r4, @selector(isHidden));
    if ((r6 & 1)) goto label_0x0cf1dc;
    r7 = DYMsg(r4, @selector(window));
    if (!r7) goto label_0x0cf1dc;
    r8 = DYMsg(r4, @selector(window));
    r9 = DYMsg(self, @selector(bar));
    r10 = DYMsg(r9, @selector(window));
    if (r8 == r10) goto label_0x0cf18c;
    goto label_0x0cf1d8;

label_0x0cf18c: ;
    r11 = DYMsg(self, @selector(tabController));
    r12 = DYCallSDK(objc_opt_respondsToSelector, r11, r5);
    if (!(r12 & 1)) goto label_0x0cf1dc;
    r13 = DYMsg(self, @selector(tabController));
    r14 = DYMsg(r13, r5, r4);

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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(dockCollapseSide));
    if (r2 == 1) goto label_0x0cf258;
    if (r2 == 4) goto label_0x0cf248;
    if (r2 != 3) goto label_0x0cf260;
    return DYMsg(self, @selector(gyroRightSide));

label_0x0cf248: ;
    r3 = DYMsg(self, @selector(gyroRightSide));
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(dockCollapseSide));
    if (r2 != 2) goto label_0x0cf2c4;
    r3 = DYMsg(idleCollapsePillFrameInBar, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, idleCollapsePillFrameInBar);
    goto label_0x0cf2ec;

label_0x0cf2c4: ;
    r5 = DYMsg(self, @selector(resolvedIdleCollapseOnRight));
    if (!r5) goto label_0x0cf2ec;
    r6 = DYMsg(idleCollapsePillFrameInBar, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6);

label_0x0cf2ec: ;
    r8 = DYMsg(self, @selector(lastDockFloorY));
    return CGRectMake((d0 + -54), -54, 54, d3);
}

// [0x0cf324..0x0cf4f0]
- (void)syncIdleGyroMonitoring {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeDockEnabled));
    if (!r2) goto label_0x0cf48c;
    r3 = DYMsg(r1, @selector(dockAutoCollapseSeconds));
    if (r3 < 1) goto label_0x0cf48c;
    r4 = DYMsg(r1, @selector(dockCollapseSide));
    if (r4 == 3) goto label_0x0cf380;
    r5 = DYMsg(r1, @selector(dockCollapseSide));
    if (r5 != 4) goto label_0x0cf48c;

label_0x0cf380: ;
    r6 = DYMsg(self, @selector(idleMotionManager));
    if (r6) goto label_0x0cf3dc;
    r7 = DYMsg(DYMsg(objc_getClass("CMMotionManager"), @selector(alloc)), @selector(init));
    r8 = DYMsg(self, @selector(setIdleMotionManager:), r7);
    r9 = DYMsg(self, @selector(idleMotionManager));
    r10 = DYMsg(r9, @selector(setDeviceMotionUpdateInterval:), r7);
    r11 = DYMsg(self, @selector(setGyroRightSide:), 1);

label_0x0cf3dc: ;
    r12 = DYMsg(self, @selector(idleMotionManager));
    r13 = DYMsg(r12, @selector(isDeviceMotionAvailable));
    if (!(r13 & 1)) goto label_0x0cf4c8;
    r14 = DYMsg(self, @selector(idleMotionManager));
    r15 = DYMsg(r14, @selector(isDeviceMotionActive));
    if ((r15 & 1)) goto label_0x0cf4d0;
    *&local_0x28 = /* weak */ self;
    r16 = DYMsg(self, @selector(idleMotionManager));
    r17 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r18 = DYMsg(r16, @selector(startDeviceMotionUpdatesToQueue:withHandler:), r17, &local_0x0);
    goto label_0x0cf4d0;

label_0x0cf48c: ;
    r19 = DYMsg(r16, @selector(idleMotionManager));
    r20 = DYMsg(r19, @selector(isDeviceMotionActive));
    if (!r20) goto label_0x0cf4d0;
    r21 = DYMsg(r16, @selector(idleMotionManager));
    r22 = DYMsg(r21, @selector(stopDeviceMotionUpdates));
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
    r1 = DYMsg(self, @selector(idleCollapseBtn));
    if (!r1) goto label_0x0cfb14;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(self, @selector(idleCollapseGlass));
    r4 = DYMsg(r3, @selector(overrideUserInterfaceStyle));
    if (r4 == ((updateIdleCollapsePillAppearance != 0) ? 1 : (1 + 1))) goto label_0x0cf588;
    r5 = DYMsg(self, @selector(idleCollapseGlass));
    r6 = DYMsg(r5, @selector(setOverrideUserInterfaceStyle:), ((updateIdleCollapsePillAppearance != 0) ? 1 : (1 + 1)));

label_0x0cf588: ;
    r7 = DYMsg(self, @selector(idleCollapseBtn));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8);
    r10 = DYMsg(self, @selector(idleCollapseGlass));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r12 = DYMsg(self, @selector(idleCollapseGlass));
    r13 = DYMsg(r12, @selector(setCornerRadius:), 0.0);
    r14 = DYMsg(r2, @selector(dockCollapseIcon));
    if (!r14) goto label_0x0cf650;
    r15 = DYMsg(self, @selector(idleCollapseAvatarView));
    r16 = DYMsg(r15, @selector(setHidden:), 1);
    r17 = DYMsg(self, @selector(idleCollapseIconView));
    r18 = DYMsg(r17, @selector(setHidden:), 0);
    if ((r14 - 2) > 3) goto label_0x0cf734;
    goto label_0x0cf73c;

label_0x0cf650: ;
    r19 = DYMsg(self, @selector(idleCollapseIconView));
    r20 = DYMsg(r19, @selector(setHidden:), 1);
    r21 = DYMsg(self, @selector(idleCollapseAvatarView));
    r22 = DYMsg(r21, @selector(setHidden:), 0);
    r23 = DYCallSDK(CGRectInset, r21, 0);
    r24 = DYMsg(self, @selector(idleCollapseAvatarView));
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r26 = DYCallSDK(CGRectGetWidth, r24, 0);
    r27 = DYMsg(self, @selector(idleCollapseAvatarView));
    r28 = DYMsg(r27, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerRadius:), 0.0);
    r30 = DYMsg(self, @selector(publishAvatarURL));
    r31 = DYMsg(self, @selector(idleCollapseAvatarView));
    r32 = DYMsg(self, @selector(loadLoginAvatarIntoImageView:urlCache:), r31, &local_0x68);
    r33 = DYMsg(self, @selector(setPublishAvatarURL:), r30);
    goto label_0x0cf808;

label_0x0cf734: ;
    r34 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r35 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"house.fill", r34);
    r36 = DYMsg(r35, @selector(imageWithRenderingMode:), 2);
    r37 = DYMsg(self, @selector(idleCollapseIconView));
    r38 = DYMsg(r37, @selector(setImage:), r36);
    if (!r31) goto label_0x0cf7b8;
    r39 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x0cf7c4;

label_0x0cf7b8: ;
    r40 = DYMsg(v0, @selector(whiteColor));
    r41 = DYMsg(self, @selector(idleCollapseIconView));
    r42 = DYMsg(r41, @selector(setTintColor:), r40);
    r43 = DYMsg(self, @selector(idleCollapseIconView));
    r44 = DYMsg(r43, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));

label_0x0cf808: ;
    r45 = DYMsg(self, @selector(idleCollapseBtn));
    r46 = DYMsg(r45, @selector(setClipsToBounds:), 0);
    r47 = DYMsg(self, @selector(idleCollapseBtn));
    r48 = DYMsg(r47, @selector(viewWithTag:), 0x18454);
    if (r48) goto label_0x0cf8f8;
    r49 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r50 = DYMsg(r49, @selector(setTag:), 0x18454);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0x18454, v3, v4, v5);
    r52 = DYMsg(r49, @selector(setBackgroundColor:), r51);
    r53 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r54 = DYMsg(r49, @selector(setTextColor:), r53);
    r55 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r53, v3);
    r56 = DYMsg(r49, @selector(setFont:), r55);
    r57 = DYMsg(r49, @selector(setTextAlignment:), 1);
    r58 = DYMsg(r49, @selector(setClipsToBounds:), 1);
    r59 = DYMsg(r49, @selector(setUserInteractionEnabled:), 0);
    r60 = DYMsg(self, @selector(idleCollapseBtn));
    r61 = DYMsg(r60, @selector(addSubview:), r49);
    r62 = DYMsg(r2, @selector(dockHidesUnreadBadges));
    if (!(r62 & 1)) goto label_0x0cf908;
    goto label_0x0cf9f4;
    r63 = DYMsg(self, @selector(systemTabButtons));
    r64 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (!r64) goto label_0x0cf9d0;

label_0x0cf948: ;
    if ((*DYVal(v8)) == DYVal(UIFontWeightBold)) goto label_0x0cf958;
    r65 = DYCallSDK(objc_enumerationMutation, r63);

label_0x0cf958: ;
    r66 = hook_or_fn_0x0d89c4(v8[0]);
    r67 = DYMsg(r66, @selector(objectForKeyedSubscript:), @"id");
    r68 = DYMsg(r67, @selector(isEqualToString:), @"messages");
    if (r68) goto label_0x0cf9b0;
    if ((0 + 1) < r64) goto label_0x0cf94c;
    r69 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (r69) goto label_0x0cf948;
    goto label_0x0cf9c4;

label_0x0cf9b0: ;
    r70 = hook_or_fn_0x0dd12c(v8[0]);

label_0x0cf9c4: ;
    goto label_0x0cf9d4;

label_0x0cf9d0: ;
    r71 = DYMsg(0, @selector(length));
    if (r71) goto label_0x0cf9f4;
    r72 = hook_or_fn_0x464340(r71);
    r73 = DYMsg(DYVal(UIFontWeightBold), @selector(dockHidesUnreadBadges));
    if ((r73 & 1)) goto label_0x0cfa5c;
    if (!r72) goto label_0x0cfa5c;
    r74 = DYMsg((0 + 1), @selector(setHidden:), 0);
    r75 = DYMsg(r72, @selector(length));
    if (!r75) goto label_0x0cfa1c;
    r76 = DYMsg(r72, @selector(isEqualToString:), @"•");
    if (!(r76 & 1)) goto label_0x0cfa64;

label_0x0cfa1c: ;
    r77 = DYMsg((0 + 1), @selector(setText:), @"");
    r78 = DYMsg((0 + 1), @selector(layer));
    r79 = DYMsg(r78, @selector(setCornerRadius:), 5);
    goto label_0x0cfae4;
    r80 = DYMsg((0 + 1), @selector(setHidden:), 1);
    goto label_0x0cfb08;
    r81 = DYMsg((0 + 1), @selector(setText:), r72);
    r82 = DYMsg((0 + 1), @selector(font));
    r83 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x78, &local_0x70, 1);
    r84 = DYMsg(r72, @selector(sizeWithAttributes:), r83);
    r85 = DYMsg((0 + 1), @selector(layer));
    r86 = DYMsg(r85, @selector(setCornerRadius:), 9);

label_0x0cfae4: ;
    r87 = DYMsg((0 + 1), @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r88 = DYMsg(r66, @selector(idleCollapseBtn));
    r89 = DYMsg(r88, @selector(bringSubviewToFront:), (0 + 1));
    if (stack_chk_guard != v8) goto label_0x0cfb34;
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
    r1 = DYMsg(self, @selector(idleShrinkTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(dockAutoCollapseSeconds));
    if (r5 < 1) goto label_0x0cfbf0;
    r6 = DYMsg(self, @selector(idleCollapsed));
    if ((r6 & 1)) goto label_0x0cfbf0;
    r7 = DYMsg(self, @selector(applied));
    if (!r7) goto label_0x0cfbf0;
    *&local_0x28 = /* weak */ self;
    r8 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 0, &local_0x0, v4);
    r9 = DYMsg(self, @selector(setIdleShrinkTimer:), r8);

label_0x0cfbf0: ;
    return;
    r10 = __Unwind_Resume(v0);
    return;
}

// [0x0cfc04..0x0cfc2c]
- (void)handleIdleCollapsePillTap {
    DYVal r1;
    r1 = DYMsg(self, @selector(setIdleDockCollapsed:animated:), 0, 1);
    DYMsg(self, @selector(resetIdleShrinkTimer));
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
    r1 = DYMsg(self, @selector(idleCollapsed));
    if (idleDockCollapsed == r1) goto label_0x0d012c;
    r2 = DYMsg(self, @selector(setIdleCollapsed:), idleDockCollapsed);
    r3 = DYMsg(self, @selector(bar));
    if (!r3) goto label_0x0d0128;
    r4 = DYMsg(self, @selector(idleCollapseBtn));
    if (!r4) goto label_0x0d0128;
    r5 = DYMsg(self, @selector(idleCollapsePillFrameInBar:), r3);
    r6 = DYMsg(self, @selector(idleCollapseBtn));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(idleDockCollapsed, animated, d2, d3));
    r8 = DYMsg(self, @selector(lastDockLightMode));
    r9 = DYMsg(self, @selector(updateIdleCollapsePillAppearance:), r8);
    r10 = DYMsg(self, @selector(expandedDockViews));
    r11 = DYCallSDK(CGRectGetMidX, r10, v30, r8, animated);
    r12 = DYCallSDK(CGRectGetMidY, r11, v30, r8, animated);
    if (!idleDockCollapsed) goto label_0x0cfe78;
    r13 = DYMsg(self, @selector(idleShrinkTimer));
    r14 = DYMsg(r13, @selector(invalidate));
    r15 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);
    r16 = DYMsg(self, @selector(idleCollapseBtn));
    r17 = DYMsg(r16, @selector(setHidden:), 0);
    r18 = DYMsg(self, @selector(dockPresentation));
    r19 = DYMsg(self, @selector(idleCollapseBtn));
    r20 = DYMsg(r18, @selector(bringSubviewToFront:), r19);
    r21 = DYMsg(self, @selector(publishControl));
    r22 = DYMsg(r21, @selector(setUserInteractionEnabled:), 0);
    r23 = DYMsg(self, @selector(systemDock));
    r24 = DYMsg(r23, @selector(setUserInteractionEnabled:), 0);
    if (!animated) goto label_0x0cff94;
    r25 = DYMsg(self, @selector(idleCollapseBtn));
    r26 = DYMsg(r25, @selector(setAlpha:), 0.0);
    r27 = DYCallSDK(CGAffineTransformMakeScale, r25, v30, 0, animated);
    r28 = DYMsg(self, @selector(idleCollapseBtn));
    r29 = DYMsg(r28, @selector(setTransform:), &local_0x190);
    r30 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x150, &local_0x120, v5, v6, v7, 0x5c0000);
    goto label_0x0d0038;
    r31 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x278, 16);
    if (!r31) goto label_0x0cfed0;

label_0x0cfe98: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x0cfea8;
    r32 = DYCallSDK(objc_enumerationMutation, r10);

label_0x0cfea8: ;
    r33 = DYMsg(v8[0], @selector(setHidden:), 0);
    if ((0 + 1) < r31) goto label_0x0cfe9c;
    r34 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x278, 16);
    if (r34) goto label_0x0cfe98;
    r35 = DYMsg(self, @selector(publishControl));
    r36 = DYMsg(r35, @selector(setUserInteractionEnabled:), 1);
    r37 = DYMsg(self, @selector(systemDock));
    r38 = DYMsg(r37, @selector(setUserInteractionEnabled:), 1);
    if (!objc_getClass("UIView")) goto label_0x0d0040;
    r39 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x70, &local_0x48, v5, v6, v7, 0x5c0000);
    goto label_0x0d0038;
    r40 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2f8, 16);
    if (!r40) goto label_0x0cfff0;

label_0x0cffb4: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x0cffc4;
    r41 = DYCallSDK(objc_enumerationMutation, r10);

label_0x0cffc4: ;
    r42 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    r43 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r40) goto label_0x0cffb8;
    r44 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2f8, 16);
    if (r44) goto label_0x0cffb4;
    r45 = DYMsg(self, @selector(idleCollapseBtn));
    r46 = DYMsg(r45, @selector(setAlpha:), 1);
    r47 = DYMsg(self, @selector(idleCollapseBtn));
    r48 = DYMsg(r47, @selector(setTransform:), &local_0x190);

label_0x0d0038: ;
    goto label_0x0d0124;
    r49 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x1f8, 16);
    if (!r49) goto label_0x0d00c4;

label_0x0d005c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d006c;
    r50 = DYCallSDK(objc_enumerationMutation, r10);
    r51 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 1);
    r52 = DYMsg(r47, @selector(systemDock));
    if ((*DYVal(v8))[0] == r52) goto label_0x0d00a8;
    r53 = DYMsg((*DYVal(v8))[0], @selector(setTransform:), &local_0x190);
    if ((0 + 1) < r49) goto label_0x0d0060;
    r54 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x1f8, 16);
    if (r54) goto label_0x0d005c;
    r55 = DYMsg(r47, @selector(idleCollapseBtn));
    r56 = DYMsg(r55, @selector(setHidden:), 1);
    r57 = DYMsg(r47, @selector(idleCollapseBtn));
    r58 = DYMsg(r57, @selector(setAlpha:), 0.0);
    r59 = DYMsg(r47, @selector(idleCollapseBtn));
    r60 = DYMsg(r59, @selector(setTransform:), &local_0x190);
    r61 = DYMsg(r47, @selector(scheduleDock));

label_0x0d012c: ;
    if (stack_chk_guard != v8) goto label_0x0d0144;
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(systemDock));
    r3 = DYMsg(r2, @selector(superview));
    r4 = DYMsg(self, @selector(dockPresentation));
    if (r3 == r4) goto label_0x0d02f4;

label_0x0d01b4: ;
    r5 = DYMsg(self, @selector(navigation));
    r6 = DYMsg(r5, @selector(superview));
    if (!r6) goto label_0x0d0210;
    r7 = DYMsg(self, @selector(navigation));
    r8 = DYMsg(r7, @selector(isHidden));
    if ((r8 & 1)) goto label_0x0d0214;
    r9 = DYMsg(self, @selector(navigation));
    r10 = DYMsg(r1, @selector(addObject:), r9);

label_0x0d0214: ;
    r11 = DYMsg(self, @selector(selection));
    r12 = DYMsg(r11, @selector(superview));
    if (!r12) goto label_0x0d0270;
    r13 = DYMsg(self, @selector(selection));
    r14 = DYMsg(r13, @selector(isHidden));
    if ((r14 & 1)) goto label_0x0d0274;
    r15 = DYMsg(self, @selector(selection));
    r16 = DYMsg(r1, @selector(addObject:), r15);
    r17 = DYMsg(self, @selector(appliedFrames));
    r18 = DYMsg(r17, @selector(keyEnumerator));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r19) goto label_0x0d0340;

label_0x0d02a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d02b4;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = DYMsg((*DYVal(v8))[0], @selector(superview));
    if (!r21) goto label_0x0d02dc;
    r22 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r22 & 1)) goto label_0x0d02dc;
    r23 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r19) goto label_0x0d02a8;
    r24 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r24) goto label_0x0d02a4;
    goto label_0x0d0340;

label_0x0d02f4: ;
    r25 = DYMsg(self, @selector(systemDock));
    r26 = DYMsg(r25, @selector(activePlatter));
    if (!r26) goto label_0x0d01b4;
    r27 = DYMsg(self, @selector(systemDock));
    r28 = DYMsg(r1, @selector(addObject:), r27);
    r29 = DYMsg(self, @selector(publish));
    r30 = DYMsg(r29, @selector(superview));
    if (!r30) goto label_0x0d03a0;
    r31 = DYMsg(self, @selector(publish));
    r32 = DYMsg(r31, @selector(isHidden));
    if ((r32 & 1)) goto label_0x0d03a4;
    r33 = DYMsg(self, @selector(publish));
    r34 = DYMsg(r1, @selector(addObject:), r33);

label_0x0d03a4: ;
    r35 = DYMsg(self, @selector(groupRim));
    r36 = DYMsg(r35, @selector(superview));
    if (!r36) goto label_0x0d042c;
    r37 = DYMsg(self, @selector(groupRim));
    r38 = DYMsg(r37, @selector(isHidden));
    if (!(r38 & 1)) goto label_0x0d03ec;
    goto label_0x0d042c;

label_0x0d03ec: ;
    r39 = DYMsg(self, @selector(groupRim));
    r40 = DYMsg(r39, @selector(glowEnabled));
    if (!r40) goto label_0x0d0430;
    r41 = DYMsg(self, @selector(groupRim));
    r42 = DYMsg(r1, @selector(addObject:), r41);
    if (stack_chk_guard != v8) goto label_0x0d0444;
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
    r1 = DYMsg(self, @selector(expandedDockViews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x240, 16);
    if (!r2) goto label_0x0d0568;

label_0x0d04a8: ;

label_0x0d04ac: ;
    if ((*DYVal(v8)) == DYVal(CGRectNull)) goto label_0x0d04bc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x0d04bc: ;
    r4 = DYMsg(self, @selector(systemDock));
    if (v8[0] == r4) goto label_0x0d04e4;
    goto label_0x0d0508;

label_0x0d04e4: ;
    r5 = DYMsg(self, @selector(systemDock));
    r6 = DYMsg(r5, @selector(activePlatter));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYMsg(self, @selector(dockPresentation));
    r9 = DYMsg(r6, @selector(convertRect:toView:), r8, v3);
    r10 = DYCallSDK(CGRectUnion, r9, r8);
    if ((0 + 1) < r2) goto label_0x0d04ac;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x240, 16);
    if (r11) goto label_0x0d04a8;
    r12 = DYCallSDK(CGRectIsEmpty, r11, &local_0x170, &local_0x240);
    if ((r12 & 1)) goto label_0x0d08c4;
    r13 = DYMsg(self, @selector(avatarGlass));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYCallSDK(CGRectGetHeight, r14, &local_0x170, &local_0x240);
    if (d11 <= 0.0) goto label_0x0d08c4;
    r16 = DYCallSDK(CGRectGetWidth, r13, &local_0x170, &local_0x240);
    r17 = DYCallSDK(CGRectGetHeight, r16, &local_0x170, &local_0x240);
    r18 = DYCallSDK(CACurrentMediaTime, r17, &local_0x170, &local_0x240);
    r19 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x1c0, 16);
    if (!r19) goto label_0x0d08c0;

label_0x0d0628: ;

label_0x0d062c: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x0d063c;
    r20 = DYCallSDK(objc_enumerationMutation, r1);

label_0x0d063c: ;
    r21 = DYMsg(v8[0], @selector(layer));
    r22 = DYMsg(self, @selector(dockPresentation));
    r23 = DYMsg(v8[0], @selector(superview));
    r24 = DYMsg(r22, @selector(convertPoint:toView:), r23, v3);
    r25 = DYMsg(r21, @selector(position));
    r26 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"position");
    r27 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), @"position");
    r28 = DYMsg(r26, @selector(setFromValue:), r27);
    r29 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), r27);
    r30 = DYMsg(r26, @selector(setToValue:), r29);
    r31 = DYMsg(r26, @selector(setDuration:), r29);
    r32 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform");
    r33 = DYMsg(self, @selector(publish));
    if (!r21) goto label_0x0d0764;
    r34 = DYMsg(r21, @selector(transform));
    goto label_0x0d0770;

label_0x0d0770: ;
    r35 = DYCallSDK(CATransform3DScale, &local_0x30);
    r36 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCATransform3D:), &local_0xb0);
    r37 = DYMsg(r32, @selector(setFromValue:), r36);
    if (!r21) goto label_0x0d07bc;
    r38 = DYMsg(r21, @selector(transform));
    goto label_0x0d07c8;

label_0x0d07c8: ;
    r39 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCATransform3D:), &local_0xb0);
    r40 = DYMsg(r32, @selector(setToValue:), r39);
    r41 = DYMsg(r32, @selector(setDuration:), r39);
    r42 = DYMsg(objc_getClass("CAAnimationGroup"), @selector(animation));
    r43 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1b0, 2);
    r44 = DYMsg(r42, @selector(setAnimations:), r43);
    r45 = DYMsg(r42, @selector(setDuration:), r43);
    r46 = DYMsg(r21, @selector(convertTime:fromLayer:), 0, 2);
    r47 = DYMsg(r42, @selector(setBeginTime:), 0);
    r48 = DYMsg(r42, @selector(setFillMode:), DYVal(kCAFillModeBackwards));
    r49 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r50 = DYMsg(r42, @selector(setTimingFunction:), r49);
    r51 = DYMsg(r21, @selector(addAnimation:forKey:), r42, @"TKKSDockExpansion");
    if ((0 + 1) < r19) goto label_0x0d062c;
    r52 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x1c0, 16);
    if (r52) goto label_0x0d0628;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0d08dc;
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
    r1 = DYMsg(self, @selector(avatarControl));
    r2 = DYMsg(r1, @selector(isHidden));
    if ((r2 & 1)) goto label_0x0d0bf0;
    r3 = DYMsg(self, @selector(avatarControl));
    r4 = DYMsg(r3, @selector(layer));
    r5 = DYMsg(r4, @selector(presentationLayer));
    if (!r5) goto label_0x0d0958;
    goto label_0x0d097c;

label_0x0d0958: ;
    r6 = DYMsg(self, @selector(avatarControl));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(position));
    r9 = DYMsg(self, @selector(avatarImage));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(presentationLayer));
    if (!r11) goto label_0x0d09d4;
    goto label_0x0d09f8;

label_0x0d09d4: ;
    r12 = DYMsg(self, @selector(avatarImage));
    r13 = DYMsg(r12, @selector(layer));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYMsg(self, @selector(avatarAnimation));
    r16 = DYMsg(self, @selector(setAvatarAnimation:), (r15 + 1));
    r17 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r16, (r15 + 1));
    r18 = DYMsg(self, @selector(setAvatarMoving:), (r15 + 1));
    r19 = DYMsg(self, @selector(avatarCollapsed));
    if ((r19 & 1)) goto label_0x0d0ac4;
    r20 = DYMsg(self, @selector(expandedDockViews));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x160, 16);
    if (!r21) goto label_0x0d0abc;

label_0x0d0a6c: ;

label_0x0d0a70: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d0a80;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x0d0a80: ;
    r23 = DYMsg(v8[0], @selector(layer));
    r24 = DYMsg(r23, @selector(removeAnimationForKey:), @"TKKSDockExpansion");
    if ((0 + 1) < r21) goto label_0x0d0a70;
    r25 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x160, 16);
    if (r25) goto label_0x0d0a6c;

label_0x0d0ac4: ;
    r26 = DYMsg(self, @selector(setAvatarCollapsed:), v2);
    r27 = DYMsg(self, @selector(sync));
    if (!r27) goto label_0x0d0be8;
    r28 = DYMsg(self, @selector(avatarMoving));
    if (!r28) goto label_0x0d0be8;
    r29 = DYMsg(self, @selector(avatarControl));
    r30 = DYMsg(r29, @selector(center));
    r31 = DYMsg(self, @selector(avatarImage));
    r32 = DYMsg(r31, @selector(bounds));
    r33 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0xc8);
    r34 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x50, &local_0x20, v5, v6);
    if (stack_chk_guard != &hook_or_fn_0x0dd558) goto label_0x0d0c04;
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
    r1 = DYMsg(self, @selector(avatarControl));
    r2 = DYMsg(r1, @selector(frame));
    r3 = DYCallSDK(CGRectEqualToRect, r2, v30, updateDockAvatarInFrame, light);
    if ((r3 & 1)) goto label_0x0d0c58;
    r4 = DYMsg(r1, @selector(setFrame:), CGRectMake(updateDockAvatarInFrame, light, d2, d3));
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, updateDockAvatarInFrame, light);
    r7 = DYCallSDK(CGRectGetHeight, r6, v30, updateDockAvatarInFrame, light);
    r8 = DYCallSDK(CGRectGetMidX, r7, v30, updateDockAvatarInFrame, light);
    r9 = DYCallSDK(CGRectGetMidY, r8, v30, updateDockAvatarInFrame, light);
    r10 = DYMsg(self, @selector(avatarGlass));
    r11 = DYMsg(r10, @selector(frame));
    r12 = DYCallSDK(CGRectEqualToRect, r11, v30, updateDockAvatarInFrame, light);
    if ((r12 & 1)) goto label_0x0d0ce0;
    r13 = DYMsg(self, @selector(avatarGlass));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(updateDockAvatarInFrame, 0.5, d2, d3));

label_0x0d0ce0: ;
    r15 = DYMsg(self, @selector(avatarGlass));
    r16 = DYMsg(r15, @selector(cornerRadius));
    if (d13 == d12) goto label_0x0d0d20;
    r17 = DYMsg(self, @selector(avatarGlass));
    r18 = DYMsg(r17, @selector(setCornerRadius:), d0);

label_0x0d0d20: ;
    r19 = DYMsg(self, @selector(avatarGlass));
    r20 = DYMsg(r19, @selector(overrideUserInterfaceStyle));
    if (r20 == ((updateDockAvatarInFrame != 0) ? 1 : (1 + 1))) goto label_0x0d0d68;
    r21 = DYMsg(self, @selector(avatarGlass));
    r22 = DYMsg(r21, @selector(setOverrideUserInterfaceStyle:), ((updateDockAvatarInFrame != 0) ? 1 : (1 + 1)));

label_0x0d0d68: ;
    r23 = DYMsg(self, @selector(avatarStandalone));
    if (!r23) goto label_0x0d0d80;
    r24 = DYMsg(self, @selector(avatarCollapsed));
    goto label_0x0d0d84;

label_0x0d0d80: ;
    r25 = DYMsg(self, @selector(avatarCollapsed));
    if (!(r25 & 1)) goto label_0x0d0d94;
    goto label_0x0d0da4;

label_0x0d0d94: ;
    r26 = DYMsg(self, @selector(avatarMoving));

label_0x0d0da4: ;
    r27 = DYMsg(self, @selector(avatarGlass));
    r28 = DYMsg(r27, @selector(setHidden:), v2);
    r29 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r30 = DYMsg(r29, @selector(homeDockGlowEnabled));
    r31 = DYMsg(self, @selector(avatarGlass));
    r32 = DYMsg(r31, @selector(setOrbitalRimEnabled:), r30);
    if (!0) goto label_0x0d0e20;
    r33 = DYCallSDK(CGRectInset, r29, r30);
    goto label_0x0d0e8c;
    r34 = DYMsg(self, @selector(avatarCollapsed));
    r35 = DYCallSDK(CGRectGetWidth, r34, r30);
    r36 = DYCallSDK(CGRectGetHeight, r35, r30);
    r37 = DYCallSDK(CGRectGetMidX, r36, r30);
    r38 = DYCallSDK(CGRectGetMidY, r37, r30);

label_0x0d0e8c: ;
    r39 = DYMsg(self, @selector(avatarImage));
    r40 = DYMsg(r39, @selector(frame));
    r41 = DYCallSDK(CGRectEqualToRect, r40);
    if ((r41 & 1)) goto label_0x0d0edc;
    r42 = DYMsg(self, @selector(avatarImage));
    r43 = DYMsg(r42, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0d0edc: ;
    r44 = DYCallSDK(CGRectGetWidth);
    r45 = DYMsg(self, @selector(avatarImage));
    r46 = DYMsg(r45, @selector(layer));
    r47 = DYMsg(r46, @selector(cornerRadius));
    if (d9 == (d0 * 0.5)) goto label_0x0d0f4c;
    r48 = DYMsg(self, @selector(avatarImage));
    r49 = DYMsg(r48, @selector(layer));
    r50 = DYMsg(r49, @selector(setCornerRadius:), d0);
    if (!updateDockAvatarInFrame) goto label_0x0d0f64;
    r51 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    goto label_0x0d0f70;

label_0x0d0f64: ;
    r52 = DYMsg(v0, @selector(whiteColor));
    r53 = DYMsg(self, @selector(avatarImage));
    r54 = DYMsg(r53, @selector(setTintColor:), r52);
    r55 = DYMsg(self, @selector(avatarCollapsed));
    r56 = DYMsg(r1, @selector(setAccessibilityLabel:), ((r55 != 0) ? DYVal(@"展开底栏" ) : DYVal(@"收起底栏")));
    r57 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEUserService"), @[@"sharedService"]);
    r58 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r57, @[@"currentLoginUser"]);
    r59 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r58, @[@"avatarThumb", @"avatarMedium", @"avatarURLModel", @"avatarLarger"]);
    r60 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r59, @[@"originURLList", @"urlList", @"URLList"]);
    r61 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r62 = DYCallSDK(objc_opt_isKindOfClass, r60, r61, r59, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r62 & 1)) goto label_0x0d1058;
    r63 = DYMsg(r60, @selector(firstObject));
    goto label_0x0d1060;
    r64 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r65 = DYCallSDK(objc_opt_isKindOfClass, r59, r64, r59, @[@"originURLList", @"urlList", @"URLList"]);
    if (!(r65 & 1)) goto label_0x0d1084;
    r66 = DYMsg(r59, @selector(absoluteString));
    goto label_0x0d1098;
    r67 = DYMsg(objc_getClass("NSString"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, r59, r67, r59, @[@"originURLList", @"urlList", @"URLList"]);

label_0x0d1098: ;
    r69 = DYMsg(self, @selector(avatarURL));
    r70 = DYMsg(r69, @selector(isEqualToString:), ((((r55 != 0) ? DYVal(r59 ) : DYVal(0)) == 0) ? @"" : ((r55 != 0) ? DYVal(r59 ) : DYVal(0))));
    if ((r70 & 1)) goto label_0x0d1148;
    r71 = DYMsg(self, @selector(setAvatarURL:), ((((r55 != 0) ? DYVal(r59 ) : DYVal(0)) == 0) ? @"" : ((r55 != 0) ? DYVal(r59 ) : DYVal(0))));
    r72 = DYMsg(self, @selector(avatarImage));
    r73 = DYMsg(r72, @selector(setImage:), 0);
    r74 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r75 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.fill");
    r76 = DYMsg(self, @selector(avatarImage));
    r77 = DYMsg(r74, @selector(loadURL:placeholder:title:intoImageView:), ((r55 != 0) ? DYVal(r59 ) : DYVal(0)), r75, 0, r76);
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
    r1 = DYMsg(self, @selector(groupRim));
    r2 = DYCallSDK(CGRectIsEmpty, r1, v30, syncGroupRimInBar, frame);
    if (!r1) goto label_0x0d11ec;
    if (!r2) goto label_0x0d121c;
    r3 = DYMsg(r1, @selector(glowEnabled));
    if (!r3) goto label_0x0d12a0;
    r4 = DYMsg(r1, @selector(syncWithEnabled:speed:lightBackdrop:), 0, frame, light);
    goto label_0x0d12a0;

label_0x0d11ec: ;
    if (!(v0 & 1)) goto label_0x0d11f8;
    goto label_0x0d12a0;
    r5 = DYMsg(DYMsg(objc_getClass("TKKSOrbitalRimGlowView"), @selector(alloc)), @selector(initWithCornerRadius:), v2);
    r6 = DYMsg(r5, @selector(setUserInteractionEnabled:), 0);
    r7 = DYMsg(r5, @selector(setAccessibilityElementsHidden:), 1);
    r8 = DYMsg(r5, @selector(setHidden:), 1);
    r9 = DYMsg(self, @selector(setGroupRim:), r5);

label_0x0d121c: ;
    r10 = DYMsg(r5, @selector(superview));
    if (r10 == syncGroupRimInBar) goto label_0x0d123c;
    r11 = DYMsg(syncGroupRimInBar, @selector(addSubview:), r5);
    r12 = DYMsg(r5, @selector(frame));
    r13 = DYCallSDK(CGRectEqualToRect, r12, r5);
    if ((r13 & 1)) goto label_0x0d1250;
    r14 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r15 = DYCallSDK(CGRectGetHeight, r14, r5);
    r16 = DYMsg(r5, @selector(setCornerRadius:), (d0 * 0.5));
    r17 = DYMsg(r5, @selector(isHidden));
    if ((r17 & 1)) goto label_0x0d1288;
    r18 = DYMsg(r5, @selector(glowEnabled));
    if (!r18) goto label_0x0d1288;
    r19 = DYMsg(r5, @selector(lightBackdrop));
    if (frame == r19) goto label_0x0d129c;

label_0x0d1288: ;
    r20 = DYMsg(r5, @selector(syncWithEnabled:speed:lightBackdrop:), 1, frame, v4);
    r21 = DYMsg(syncGroupRimInBar, @selector(bringSubviewToFront:), r5);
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
    r1 = DYMsg(self, @selector(chatCover));
    if (r1) goto label_0x0d12ec;
    r2 = DYMsg(self, @selector(sidebarCover));
    if (!r2) goto label_0x0d1408;

label_0x0d12ec: ;

label_0x0d12f0: ;
    r3 = DYMsg(self, @selector(dockRevealMask));
    if (r3) goto label_0x0d1324;
    r4 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r5 = DYMsg(self, @selector(setDockRevealMask:), r4);

label_0x0d1324: ;
    r6 = DYMsg(self, @selector(dockRevealMask));

label_0x0d133c: ;
    r7 = DYMsg(self, @selector(dockPresentation));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(mask));
    if (r9 == r6) goto label_0x0d13fc;
    r10 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r11 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r12 = DYMsg(self, @selector(dockPresentation));
    r13 = DYMsg(r12, @selector(layer));
    r14 = DYMsg(r13, @selector(setMask:), r6);
    r15 = DYMsg(self, @selector(dockPresentation));
    r16 = DYMsg(r15, @selector(setUserInteractionEnabled:), r6);
    r17 = DYMsg(self, @selector(dockPresentation));
    r18 = DYMsg(r17, @selector(setAccessibilityElementsHidden:), 1);
    r19 = DYMsg(objc_getClass("CATransaction"), @selector(commit));

label_0x0d13fc: ;
    return;
    r20 = DYMsg(r17, @selector(presentationAwaitingFrame));
    if ((r20 & 1)) goto label_0x0d12f0;
    goto label_0x0d133c;

label_0x0d1408: ;
    return;
}

// [0x0d141c..0x0d1460]
- (void)stopDockPresentationFrames {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(presentationDisplayLink));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setPresentationDisplayLink:), 0);
    r4 = DYMsg(self, @selector(setPresentationReadyFrames:), 0);
    DYMsg(self, @selector(setPresentationFrameAttempts:), 0);
    return;
}

// [0x0d1460..0x0d1550]
- (void)coverDockForChat:(id)coverDockForChat {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(chatCover));
    if (r1 == coverDockForChat) goto label_0x0d1544;
    r2 = DYMsg(self, @selector(applied));
    if (!r2) goto label_0x0d1544;
    r3 = DYMsg(self, @selector(dockPresentation));
    r4 = DYMsg(self, @selector(bar));
    r5 = DYMsg(r3, @selector(isDescendantOfView:), r4);
    if (!r5) goto label_0x0d153c;
    r6 = DYMsg(self, @selector(systemDock));
    r7 = DYMsg(r6, @selector(activePlatter));
    r8 = DYMsg(self, @selector(systemDock));
    r9 = DYMsg(r7, @selector(isDescendantOfView:), r8);
    if (!r9) goto label_0x0d1544;
    r10 = DYMsg(self, @selector(stopDockPresentationFrames));
    r11 = DYMsg(self, @selector(setPresentationAwaitingFrame:), 0);
    r12 = DYMsg(self, @selector(setChatCover:), coverDockForChat);
    r13 = DYMsg(self, @selector(updateDockPresentationMask));
    goto label_0x0d1544;

label_0x0d1544: ;
    return;

label_0x0d153c: ;
    return;
}

// [0x0d1550..0x0d15a4]
- (void)resumeDockAfterChat {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(chatCover));
    if (!r1) goto label_0x0d159c;
    r2 = DYMsg(self, @selector(setPresentationAwaitingFrame:), 1);
    r3 = DYMsg(self, @selector(setSidebarReturnPresentation:), 0);
    r4 = DYMsg(self, @selector(setChatCover:), 0);
    DYMsg(self, @selector(sync));
    return;

label_0x0d159c: ;
    return;
}

// [0x0d15a4..0x0d1600]
- (void)coverDockForSidebar:(id)coverDockForSidebar {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(sidebarCover));
    if (!r1) goto label_0x0d15cc;
    goto label_0x0d15d8;

label_0x0d15cc: ;
    r2 = DYMsg(self, @selector(sidebarReturnPresentation));
    if (!(r2 & 1)) goto label_0x0d15f8;
    r3 = DYMsg(self, @selector(setSidebarCover:), 0);
    r4 = DYMsg(self, @selector(setSidebarReturnPresentation:), 0);
    DYMsg(self, @selector(updateDockPresentationMask));
    return;

label_0x0d15f8: ;
    return;

label_0x0d15d8: ;
    return;
}

// [0x0d1600..0x0d165c]
- (void)resumeDockAfterSidebar:(id)resumeDockAfterSidebar {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(sidebarCover));
    if (!r1) goto label_0x0d1628;
    goto label_0x0d1634;

label_0x0d1628: ;
    r2 = DYMsg(self, @selector(sidebarReturnPresentation));
    if (!(r2 & 1)) goto label_0x0d1654;
    r3 = DYMsg(self, @selector(setSidebarCover:), 0);
    r4 = DYMsg(self, @selector(setSidebarReturnPresentation:), 0);
    DYMsg(self, @selector(updateDockPresentationMask));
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
    r1 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, maskSidebarDockSnapshot, r1, maskSidebarDockSnapshot, cutout);
    if (!(r2 & 1)) goto label_0x0d1870;
    r3 = DYCallSDK(objc_getAssociatedObject, maskSidebarDockSnapshot, g_data_0x88b348, maskSidebarDockSnapshot, cutout);
    if (r3) goto label_0x0d16f8;
    r4 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r5 = DYCallSDK(objc_setAssociatedObject, maskSidebarDockSnapshot, g_data_0x88b348, r4, 1);
    r6 = DYCallSDK(CGRectIsNull, r5, g_data_0x88b348, r4, 1);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[HomeDock] sidebar snapshot excluded %@");

label_0x0d16f8: ;
    r8 = DYMsg(maskSidebarDockSnapshot, @selector(layer));
    r9 = DYMsg(r8, @selector(mask));
    if (r9 == r4) goto label_0x0d1790;
    r10 = DYMsg(self, @selector(sidebarSnapshotMasks));
    r11 = DYMsg(maskSidebarDockSnapshot, @selector(layer));
    r12 = DYMsg(r11, @selector(mask));
    if (r12) goto label_0x0d1774;
    r13 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r14 = DYMsg(r10, @selector(setObject:forKey:), r13, maskSidebarDockSnapshot);
    if (r12) goto label_0x0d1784;

label_0x0d1790: ;
    r15 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r16 = DYCallSDK(CGRectIsNull, r15);
    if ((r16 & 1)) goto label_0x0d17f8;
    r17 = DYMsg(maskSidebarDockSnapshot, @selector(bounds));
    r18 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRect:), v2);
    r19 = DYMsg(r15, @selector(appendPath:), r18);
    r20 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRect:), r18);
    r21 = DYMsg(r15, @selector(appendPath:), r20);

label_0x0d17f8: ;
    r22 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r23 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r24 = DYMsg(maskSidebarDockSnapshot, @selector(bounds));
    r25 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r26 = DYMsg(maskSidebarDockSnapshot, @selector(bounds));
    r27 = DYMsg(r4, @selector(setBounds:), 1);
    r28 = DYMsg(r4, @selector(setFillRule:), DYVal(kCAFillRuleEvenOdd));
    r29 = DYMsg(r15, @selector(CGPath));
    r30 = DYMsg(r4, @selector(setPath:), r29);
    r31 = DYMsg(maskSidebarDockSnapshot, @selector(layer));
    r32 = DYMsg(r31, @selector(setMask:), r4);
    r33 = DYMsg(objc_getClass("CATransaction"), @selector(commit));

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
    r1 = DYMsg(self, @selector(tabController));
    r2 = DYMsg(r1, @selector(viewIfLoaded));
    r3 = DYMsg(self, @selector(bar));
    r4 = DYMsg(excludeDockFromSidebarHomeSnapshot, @selector(image));
    if (!r4) goto label_0x0d1bb0;
    r5 = DYMsg(r3, @selector(isDescendantOfView:), r2);
    if (!r5) goto label_0x0d1bb0;
    r6 = DYMsg(self, @selector(systemDock));
    r7 = DYMsg(r6, @selector(activePlatter));
    if (r7) goto label_0x0d1950;
    r8 = DYMsg(self, @selector(navigation));

label_0x0d1950: ;
    r9 = DYMsg(self, @selector(avatarControl));
    r10 = DYMsg(self, @selector(publish));
    r11 = DYMsg(self, @selector(groupRim));
    if (r11) goto label_0x0d19b4;
    r12 = DYMsg(self, @selector(selection));

label_0x0d19b4: ;
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa0, 4);
    if (r11) goto label_0x0d19d8;
    if (r7) goto label_0x0d19ec;
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xc0, 16);
    if (!r14) goto label_0x0d1a88;

label_0x0d1a1c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0d1a2c;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x0d1a2c: ;
    r16 = DYMsg(v8[0], @selector(isHidden));
    if ((r16 & 1)) goto label_0x0d1a6c;
    r17 = DYMsg(v8[0], @selector(isDescendantOfView:), r3);
    if (!r17) goto label_0x0d1a6c;
    r18 = DYMsg(v8[0], @selector(bounds));
    r19 = DYCallSDK(CGRectIsEmpty, r18, r3);
    if ((r19 & 1)) goto label_0x0d1a6c;
    r20 = DYMsg(v8[0], @selector(bounds));
    r21 = DYMsg(v8[0], @selector(convertRect:toView:), r2, v3);
    r22 = DYCallSDK(CGRectUnion, r21, r2);
    if ((0 + 1) < r14) goto label_0x0d1a20;
    r23 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xc0, 16);
    if (r23) goto label_0x0d1a1c;

label_0x0d1a88: ;
    r24 = DYMsg(r2, @selector(bounds));
    r25 = DYMsg(excludeDockFromSidebarHomeSnapshot, @selector(bounds));
    r26 = DYCallSDK(CGRectIsEmpty, r25);
    if ((r26 & 1)) goto label_0x0d1b90;
    r27 = DYCallSDK(CGRectIsEmpty, r26);
    if ((r27 & 1)) goto label_0x0d1b90;
    r28 = DYCallSDK(CGRectIsEmpty, r27);
    if ((r28 & 1)) goto label_0x0d1b90;
    r29 = DYCallSDK(CGRectGetMinY, r28);
    r30 = DYCallSDK(CGRectGetMinY, r29);
    r31 = DYCallSDK(CGRectGetMaxY, r30);
    r32 = DYCallSDK(CGRectGetMaxY, r31);
    if (((d0 + -2) + 2) <= 2) goto label_0x0d1b90;
    r33 = DYCallSDK(CGRectGetHeight, r32);
    r34 = DYCallSDK(CGRectGetHeight, r33);
    r35 = DYCallSDK(CGRectGetMinX, r34);
    r36 = DYCallSDK(CGRectGetMinY, r35);
    r37 = DYCallSDK(CGRectGetMinY, r36);
    r38 = DYCallSDK(CGRectGetWidth, r37);

label_0x0d1b90: ;
    r39 = DYCallSDK(CGRectIsNull);
    if ((r39 & 1)) goto label_0x0d1bb0;
    r40 = DYMsg(self, @selector(maskSidebarDockSnapshot:cutout:), excludeDockFromSidebarHomeSnapshot, v3);
    if (stack_chk_guard != v8) goto label_0x0d1bcc;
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
    r1 = DYMsg(self, @selector(presentationDisplayLink));
    if (presentDockOnDisplayFrame == r1) goto label_0x0d1c10;
    return;

label_0x0d1c10: ;
    r2 = DYMsg(self, @selector(bar));
    r3 = DYMsg(self, @selector(chatCover));
    if (r3) goto label_0x0d1c48;
    r4 = DYMsg(self, @selector(sidebarCover));
    if (!r4) goto label_0x0d1c60;

label_0x0d1c48: ;
    r5 = DYMsg(self, @selector(stopDockPresentationFrames));

label_0x0d1c54: ;
    return;
    r6 = DYMsg(self, @selector(presentationAwaitingFrame));
    if (!r6) goto label_0x0d1cf8;
    r7 = DYMsg(r2, @selector(window));
    if (!r7) goto label_0x0d1c4c;
    r8 = DYMsg(r2, @selector(isHidden));
    if ((r8 & 1)) goto label_0x0d1c4c;
    r9 = DYMsg(r2, @selector(alpha));
    if (d8 > 0.05) goto label_0x0d1c50;
    r10 = DYMsg(self, @selector(systemDock));
    r11 = DYMsg(r10, @selector(activePlatter));
    r12 = DYMsg(r11, @selector(layer));
    r13 = DYMsg(r12, @selector(presentationLayer));
    if (!r13) goto label_0x0d1d00;
    goto label_0x0d1d14;

label_0x0d1cf8: ;
    goto label_0x0d1c4c;

label_0x0d1d00: ;
    r14 = DYMsg(0, @selector(layer));
    r15 = DYMsg(self, @selector(systemDock));
    r16 = DYMsg(r15, @selector(superview));
    if (!r16) goto label_0x0d1dc4;
    r17 = DYMsg(0, @selector(window));
    r18 = DYMsg(r2, @selector(window));
    if (r17 != r18) goto label_0x0d1ddc;
    r19 = DYMsg(self, @selector(systemDock));
    r20 = DYMsg(0, @selector(isDescendantOfView:), r19);
    if (!r20) goto label_0x0d1dd8;
    r21 = DYMsg(0, @selector(isHidden));
    if ((r21 & 1)) goto label_0x0d1dd8;
    r22 = DYMsg(r14, @selector(opacity));
    if (d0 <= d9) goto label_0x0d1dd8;
    r23 = DYMsg(r14, @selector(bounds));
    r24 = DYCallSDK(CGRectIsEmpty, r23, r19);
    if (!(r24 & 1)) goto label_0x0d1dc8;
    goto label_0x0d1dec;

label_0x0d1dc8: ;
    r25 = DYMsg(self, @selector(presentationReadyFrames));
    goto label_0x0d1df0;

label_0x0d1dec: ;

label_0x0d1df0: ;
    r26 = DYMsg(self, @selector(setPresentationReadyFrames:), v2);
    r27 = DYMsg(self, @selector(presentationReadyFrames));
    if (r27 < 2) goto label_0x0d1e40;
    r28 = DYMsg(self, @selector(setPresentationAwaitingFrame:), 0);
    r29 = DYMsg(self, @selector(stopDockPresentationFrames));
    r30 = DYMsg(self, @selector(updateDockPresentationMask));
    r31 = DYMsg(self, @selector(sidebarReturnPresentation));
    goto label_0x0d1ec4;

label_0x0d1e40: ;
    r32 = DYMsg(self, @selector(presentationFrameAttempts));
    r33 = DYMsg(self, @selector(setPresentationFrameAttempts:), (r32 + 1));
    if ((r32 + 1) < 4) goto label_0x0d1ed0;
    r34 = DYMsg(self, @selector(setPresentationAwaitingFrame:), 0);
    r35 = DYMsg(self, @selector(stopDockPresentationFrames));
    r36 = DYMsg(self, @selector(setUseFallbackForPresentation:), 1);
    r37 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    r38 = DYMsg(self, @selector(setUseFallbackForPresentation:), 0);
    r39 = DYMsg(self, @selector(sidebarReturnPresentation));
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[HomeDock] %@ return used ready glass fallback");
    r41 = DYMsg(self, @selector(setSidebarReturnPresentation:), 0);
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
    r1 = DYMsg(self, @selector(chatCover));
    if (r1) goto label_0x0d1f18;
    r2 = DYMsg(self, @selector(sidebarCover));
    if (!r2) goto label_0x0d1f58;

label_0x0d1f18: ;
    r3 = DYMsg(self, @selector(updateDockPresentationMask));
    r4 = DYMsg(self, @selector(chatCover));
    if (r4) goto label_0x0d1f48;
    r5 = DYMsg(self, @selector(sidebarCover));
    if (!r5) goto label_0x0d1fd4;

label_0x0d1f48: ;

label_0x0d1f4c: ;
    return;

label_0x0d1f58: ;
    r6 = DYMsg(self, @selector(dockRevealMask));
    if (!r6) goto label_0x0d1f1c;
    r7 = DYMsg(self, @selector(dockPresentation));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(mask));
    r10 = DYMsg(self, @selector(dockRevealMask));
    if (r9 != r10) goto label_0x0d1f1c;
    r11 = DYMsg(self, @selector(setPresentationAwaitingFrame:), 1);
    goto label_0x0d1f1c;
    r12 = DYMsg(self, @selector(presentationAwaitingFrame));
    if (!r12) goto label_0x0d2088;
    r13 = DYMsg(self, @selector(presentationDisplayLink));
    if (r13) goto label_0x0d1f48;
    r14 = DYMsg(self, @selector(dockPresentation));
    r15 = DYMsg(r14, @selector(window));
    if (!r15) goto label_0x0d2090;
    r16 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), self, @selector(presentDockOnDisplayFrame:));
    r17 = DYMsg(self, @selector(setPresentationDisplayLink:), r16);
    r18 = DYMsg(self, @selector(presentationDisplayLink));
    r19 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r20 = DYMsg(r18, @selector(addToRunLoop:forMode:), r19, DYVal(NSRunLoopCommonModes));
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
    r1 = DYMsg(self, @selector(applied));
    if (!r1) goto label_0x0d2984;
    r2 = DYMsg(self, @selector(expandedDockViews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0x100), 16);
    if (!r3) goto label_0x0d2144;

label_0x0d20f8: ;

label_0x0d20fc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0d210c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x0d210c: ;
    r5 = DYMsg(v8[0], @selector(layer));
    r6 = DYMsg(r5, @selector(removeAnimationForKey:), @"TKKSDockExpansion");
    if ((0 + 1) < r3) goto label_0x0d20fc;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0x100), 16);
    if (r7) goto label_0x0d20f8;
    r8 = DYMsg(self, @selector(setApplied:), 0);
    r9 = DYMsg(self, @selector(stopDockPresentationFrames));
    r10 = DYMsg(self, @selector(setChatCover:), 0);
    r11 = DYMsg(self, @selector(setSidebarCover:), 0);
    r12 = DYMsg(self, @selector(setSidebarReturnPresentation:), 0);
    r13 = DYMsg(self, @selector(setPresentationAwaitingFrame:), 0);
    r14 = DYMsg(self, @selector(updateDockPresentationMask));
    r15 = DYMsg(self, @selector(sidebarSnapshotMasks));
    r16 = DYMsg(r15, @selector(keyEnumerator));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x510, 16);
    if (!r17) goto label_0x0d22a8;

label_0x0d21c4: ;

label_0x0d21c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d21d8;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x0d21d8: ;
    r19 = DYMsg(v8[0], @selector(layer));
    r20 = DYMsg(r19, @selector(mask));
    r21 = DYCallSDK(objc_getAssociatedObject, v8[0], g_data_0x88b348);
    if (r20 != r21) goto label_0x0d2280;
    r22 = DYMsg(self, @selector(sidebarSnapshotMasks));
    r23 = DYMsg(r22, @selector(objectForKey:), v8[0]);
    r24 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r25 = DYMsg(v8[0], @selector(layer));
    r26 = DYMsg(r25, @selector(setMask:), ((r23 == r24) ? DYVal(0 ) : DYVal(r23)));

label_0x0d2280: ;
    r27 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b348, 0, 1);
    if ((0 + 1) < r17) goto label_0x0d21c8;
    r28 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x510, 16);
    if (r28) goto label_0x0d21c4;
    r29 = DYMsg(self, @selector(sidebarSnapshotMasks));
    r30 = DYMsg(r29, @selector(removeAllObjects));
    r31 = DYMsg(self, @selector(deactivateSystemDock));
    r32 = DYMsg(self, @selector(ownsDockClipping));
    if (!r32) goto label_0x0d22f4;
    r33 = DYMsg(self, @selector(bar));
    r34 = DYMsg(r33, @selector(setClipsToBounds:), 1);
    r35 = DYMsg(self, @selector(setOwnsDockClipping:), 0);
    r36 = DYMsg(self, @selector(navigation));
    r37 = DYMsg(r36, @selector(setHidden:), 1);
    r38 = DYMsg(self, @selector(selection));
    r39 = DYMsg(r38, @selector(setHidden:), 1);
    r40 = DYMsg(self, @selector(fallbackTabButtons));
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x490, 16);
    if (!r41) goto label_0x0d2390;

label_0x0d2358: ;

label_0x0d235c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d236c;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x0d236c: ;
    r43 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r41) goto label_0x0d235c;
    r44 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x490, 16);
    if (r44) goto label_0x0d2358;
    r45 = DYMsg(self, @selector(fallbackTabButtons));
    r46 = DYMsg(r45, @selector(removeAllObjects));
    r47 = DYMsg(self, @selector(setFallbackNativeButtons:), 0);
    r48 = DYMsg(self, @selector(setFallbackChoices:), 0);
    r49 = DYMsg(self, @selector(idleShrinkTimer));
    r50 = DYMsg(r49, @selector(invalidate));
    r51 = DYMsg(self, @selector(setIdleShrinkTimer:), 0);
    r52 = DYMsg(self, @selector(idleMotionManager));
    r53 = DYMsg(r52, @selector(stopDeviceMotionUpdates));
    r54 = DYMsg(self, @selector(setIdleCollapsed:), 0);
    r55 = DYMsg(self, @selector(idleCollapseBtn));
    r56 = DYMsg(r55, @selector(setHidden:), 1);
    r57 = DYMsg(self, @selector(publish));
    r58 = DYMsg(r57, @selector(setHidden:), 1);
    r59 = DYMsg(self, @selector(publishControl));
    r60 = DYMsg(r59, @selector(setHidden:), 1);
    r61 = DYMsg(self, @selector(avatarControl));
    r62 = DYMsg(r61, @selector(setHidden:), 1);
    r63 = DYMsg(self, @selector(avatarGlass));
    r64 = DYMsg(r63, @selector(setHidden:), 1);
    r65 = DYMsg(self, @selector(setAvatarCollapsed:), 0);
    r66 = DYMsg(self, @selector(setAvatarMoving:), 0);
    r67 = DYMsg(self, @selector(setAvatarStandalone:), 0);
    r68 = DYMsg(self, @selector(groupRim));
    r69 = DYMsg(r68, @selector(setHidden:), 1);
    r70 = DYMsg(self, @selector(avatarAnimation));
    r71 = DYMsg(self, @selector(setAvatarAnimation:), (r70 + 1));
    r72 = DYMsg(self, @selector(setColumnHandoffUntil:), (r70 + 1));
    r73 = DYMsg(self, @selector(columnSnapshotMasks));
    r74 = DYMsg(r73, @selector(keyEnumerator));
    r75 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x410, 16);
    if (!r75) goto label_0x0d25e4;

label_0x0d2500: ;

label_0x0d2504: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d2514;
    r76 = DYCallSDK(objc_enumerationMutation, r74);

label_0x0d2514: ;
    r77 = DYMsg(v8[0], @selector(layer));
    r78 = DYMsg(r77, @selector(mask));
    r79 = DYCallSDK(objc_getAssociatedObject, v8[0], g_data_0x88b350);
    if (r78 != r79) goto label_0x0d25bc;
    r80 = DYMsg(self, @selector(columnSnapshotMasks));
    r81 = DYMsg(r80, @selector(objectForKey:), v8[0]);
    r82 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r83 = DYMsg(v8[0], @selector(layer));
    r84 = DYMsg(r83, @selector(setMask:), ((r81 == r82) ? DYVal(0 ) : DYVal(r81)));

label_0x0d25bc: ;
    r85 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b350, 0, 1);
    if ((0 + 1) < r75) goto label_0x0d2504;
    r86 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x410, 16);
    if (r86) goto label_0x0d2500;
    r87 = DYMsg(self, @selector(columnSnapshotMasks));
    r88 = DYMsg(r87, @selector(removeAllObjects));
    r89 = DYMsg(self, @selector(setColumnDockSnapshot:), 0);
    r90 = DYMsg(self, @selector(setNativePublishButton:), 0);
    r91 = DYMsg(self, @selector(restoreSystemTabMasks));
    r92 = DYMsg(self, @selector(maskedTabs));
    r93 = DYMsg(r92, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x390, 16);
    if (!r93) goto label_0x0d2680;

label_0x0d264c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d265c;
    r94 = DYCallSDK(objc_enumerationMutation, r92);
    r95 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 0);
    if ((0 + 1) < r93) goto label_0x0d2650;
    r96 = DYMsg(r92, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x390, 16);
    if (r96) goto label_0x0d264c;
    r97 = DYMsg(self, @selector(maskedTabs));
    r98 = DYMsg(r97, @selector(removeAllObjects));
    r99 = DYMsg(self, @selector(tabIcons));
    r100 = DYMsg(r99, @selector(objectEnumerator));
    r101 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x310, 16);
    if (!r101) goto label_0x0d2714;

label_0x0d26dc: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x0d26ec;
    r102 = DYCallSDK(objc_enumerationMutation, r100);

label_0x0d26ec: ;
    r103 = DYMsg(v8[0], @selector(restoreIcon));
    if ((0 + 1) < r101) goto label_0x0d26e0;
    r104 = DYMsg(r100, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x310, 16);
    if (r104) goto label_0x0d26dc;
    r105 = DYMsg(self, @selector(tabIcons));
    r106 = DYMsg(r105, @selector(removeAllObjects));
    r107 = DYMsg(self, @selector(nativeFrames));
    r108 = DYMsg(r107, @selector(keyEnumerator));
    r109 = DYMsg(r108, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x290, 16);
    if (!r109) goto label_0x0d2814;

label_0x0d2770: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d2780;
    r110 = DYCallSDK(objc_enumerationMutation, r108);
    r111 = DYMsg(self, @selector(appliedFrames));
    r112 = DYMsg(r111, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (!r112) goto label_0x0d27f4;
    r113 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r114 = DYMsg(r112, @selector(CGRectValue));
    r115 = DYCallSDK(CGRectEqualToRect, r114, (*DYVal(v8))[0]);
    if (!r115) goto label_0x0d27f4;
    r116 = DYMsg(self, @selector(nativeFrames));
    r117 = DYMsg(r116, @selector(objectForKey:), (*DYVal(v8))[0]);
    r118 = DYMsg(r117, @selector(CGRectValue));
    r119 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((0 + 1) < r109) goto label_0x0d2774;
    r120 = DYMsg(r108, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x290, 16);
    if (r120) goto label_0x0d2770;
    r121 = DYMsg(self, @selector(backgroundHidden));
    r122 = DYMsg(r121, @selector(keyEnumerator));
    r123 = DYMsg(r122, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x210, 16);
    if (!r123) goto label_0x0d28c4;

label_0x0d2858: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x0d2868;
    r124 = DYCallSDK(objc_enumerationMutation, r122);
    r125 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if (!r125) goto label_0x0d28a8;
    r126 = DYMsg(self, @selector(backgroundHidden));
    r127 = DYMsg(r126, @selector(objectForKey:), (*DYVal(v8))[0]);
    r128 = DYMsg(r127, @selector(boolValue));
    r129 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), r128);
    if ((0 + 1) < r123) goto label_0x0d285c;
    r130 = DYMsg(r122, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x210, 16);
    if (r130) goto label_0x0d2858;
    r131 = DYMsg(self, @selector(bar));
    r132 = DYMsg(r131, @selector(backgroundColor));
    r133 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r134 = DYMsg(r132, @selector(isEqual:), r133);
    if (!r134) goto label_0x0d293c;
    r135 = DYMsg(self, @selector(nativeBarColor));
    r136 = DYMsg(self, @selector(bar));
    r137 = DYMsg(r136, @selector(setBackgroundColor:), r135);

label_0x0d293c: ;
    r138 = DYMsg(self, @selector(nativeFrames));
    r139 = DYMsg(r138, @selector(removeAllObjects));
    r140 = DYMsg(self, @selector(appliedFrames));
    r141 = DYMsg(r140, @selector(removeAllObjects));
    r142 = DYMsg(self, @selector(backgroundHidden));
    r143 = DYMsg(r142, @selector(removeAllObjects));
    if (stack_chk_guard != v8) goto label_0x0d2998;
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
    r1 = DYMsg(self, @selector(bar));
    r2 = DYMsg(placeHomeButton, @selector(superview));
    r3 = DYMsg(r1, @selector(convertRect:toView:), r2, frame);
    r4 = DYMsg(placeHomeButton, @selector(frame));
    r5 = DYMsg(self, @selector(appliedFrames));
    r6 = DYMsg(r5, @selector(objectForKey:), placeHomeButton);
    if (!r6) goto label_0x0d2a38;
    r7 = DYMsg(r6, @selector(CGRectValue));
    r8 = DYCallSDK(CGRectEqualToRect, r7, v30, placeHomeButton, frame);
    if ((r8 & 1)) goto label_0x0d2a70;

label_0x0d2a38: ;
    r9 = DYMsg(self, @selector(nativeFrames));
    r10 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r11 = DYMsg(r9, @selector(setObject:forKey:), r10, placeHomeButton);
    r12 = DYCallSDK(CGRectEqualToRect, r9, r10, placeHomeButton);
    if ((r12 & 1)) goto label_0x0d2a88;
    r13 = DYMsg(placeHomeButton, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0d2a88: ;
    r14 = DYMsg(self, @selector(appliedFrames));
    r15 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r16 = DYMsg(r14, @selector(setObject:forKey:), r15, placeHomeButton);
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
    r1 = DYMsg(self, @selector(navigation));
    if (r1) goto label_0x0d34e8;
    r2 = DYMsg(preparePlatesInBar, @selector(bounds));
    r3 = DYMsg(DYMsg(objc_getClass("TKKSDockPresentationView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(preparePlatesInBar, d1, d2, d3));
    r4 = DYMsg(self, @selector(setDockPresentation:), r3);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(self, @selector(dockPresentation));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(self, @selector(dockPresentation));
    r9 = DYMsg(r8, @selector(setClipsToBounds:), 0);
    r10 = hook_or_fn_0x0dd384(r8, v30, 0);
    r11 = DYMsg(self, @selector(setNavigation:), r10);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(self, @selector(navigation));
    r14 = DYMsg(r13, @selector(setGlassTintColor:), r12);
    r15 = hook_or_fn_0x0dd384(r12, v30, r12);
    r16 = DYMsg(self, @selector(setSelection:), r15);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r15, v3);
    r18 = DYMsg(self, @selector(selection));
    r19 = DYMsg(r18, @selector(setGlassTintColor:), r17);
    r20 = hook_or_fn_0x0dd384(r17, v30, r17);
    r21 = DYMsg(self, @selector(setPublish:), r20);
    r22 = DYMsg(self, @selector(publish));
    r23 = DYMsg(r22, @selector(setInteractiveGlass:), 1);
    r24 = DYMsg(self, @selector(publish));
    r25 = DYMsg(r24, @selector(setUserInteractionEnabled:), 1);
    r26 = DYMsg(self, @selector(publish));
    r27 = DYMsg(r26, @selector(setAccessibilityElementsHidden:), 0);
    r28 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r29 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"plus", r28);
    r30 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r29);
    r31 = DYMsg(self, @selector(setPlusGlyph:), r30);
    r32 = DYMsg(self, @selector(plusGlyph));
    r33 = DYMsg(r32, @selector(setContentMode:), 4);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r35 = DYMsg(self, @selector(plusGlyph));
    r36 = DYMsg(r35, @selector(setTintColor:), r34);
    r37 = DYMsg(self, @selector(plusGlyph));
    r38 = DYMsg(r37, @selector(setUserInteractionEnabled:), 0);
    r39 = DYMsg(self, @selector(publish));
    r40 = DYMsg(r39, @selector(contentView));
    r41 = DYMsg(self, @selector(plusGlyph));
    r42 = DYMsg(r40, @selector(addSubview:), r41);
    r43 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(22, 0.11, d2, d3));
    r44 = DYMsg(self, @selector(setPublishAvatarView:), r43);
    r45 = DYMsg(self, @selector(publishAvatarView));
    r46 = DYMsg(r45, @selector(setContentMode:), 2);
    r47 = DYMsg(self, @selector(publishAvatarView));
    r48 = DYMsg(r47, @selector(setClipsToBounds:), 1);
    r49 = DYMsg(self, @selector(publishAvatarView));
    r50 = DYMsg(r49, @selector(setUserInteractionEnabled:), 0);
    r51 = DYMsg(self, @selector(publishAvatarView));
    r52 = DYMsg(r51, @selector(setHidden:), 1);
    r53 = DYMsg(self, @selector(publishAvatarView));
    r54 = DYMsg(r53, @selector(layer));
    r55 = DYMsg(r54, @selector(setBorderWidth:), 1);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, r28);
    r57 = DYMsg(r56, @selector(CGColor));
    r58 = DYMsg(self, @selector(publishAvatarView));
    r59 = DYMsg(r58, @selector(layer));
    r60 = DYMsg(r59, @selector(setBorderColor:), r57);
    r61 = DYMsg(self, @selector(publish));
    r62 = DYMsg(r61, @selector(contentView));
    r63 = DYMsg(self, @selector(publishAvatarView));
    r64 = DYMsg(r62, @selector(addSubview:), r63);
    r65 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r66 = DYMsg(self, @selector(setPublishControl:), r65);
    r67 = DYMsg(self, @selector(publishControl));
    r68 = DYMsg(r67, @selector(setAccessibilityLabel:), @"发布");
    r69 = DYMsg(self, @selector(publish));
    r70 = DYMsg(r69, @selector(contentView));
    r71 = DYMsg(r70, @selector(bounds));
    r72 = DYMsg(self, @selector(publishControl));
    r73 = DYMsg(r72, @selector(setFrame:), CGRectMake(1, 0.35, d2, d3));
    r74 = DYMsg(self, @selector(publishControl));
    r75 = DYMsg(r74, @selector(setAutoresizingMask:), 18);
    r76 = DYMsg(self, @selector(publishControl));
    r77 = DYCallSDK(objc_setAssociatedObject, r76, g_data_0x88b358, kCFBooleanTrue, 1);
    r78 = DYMsg(self, @selector(publishControl));
    r79 = DYMsg(r78, @selector(addTarget:action:forControlEvents:), self, @selector(handlePublishTouchDown), 1);
    r80 = DYMsg(self, @selector(publishControl));
    r81 = DYMsg(r80, @selector(addTarget:action:forControlEvents:), self, @selector(handlePublishTouchUp), 480);
    r82 = DYMsg(self, @selector(publishControl));
    r83 = DYMsg(r82, @selector(addTarget:action:forControlEvents:), self, @selector(publishFromDock), 64);
    r84 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(pressDockPublish:));
    r85 = DYMsg(self, @selector(publishControl));
    r86 = DYMsg(r85, @selector(addGestureRecognizer:), r84);
    r87 = DYMsg(self, @selector(publish));
    r88 = DYMsg(r87, @selector(contentView));
    r89 = DYMsg(self, @selector(publishControl));
    r90 = DYMsg(r88, @selector(addSubview:), r89);
    r91 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r92 = DYMsg(self, @selector(setIdleCollapseBtn:), r91);
    r93 = DYMsg(self, @selector(idleCollapseBtn));
    r94 = DYMsg(r93, @selector(setAccessibilityLabel:), @"展开底栏");
    r95 = DYMsg(self, @selector(idleCollapseBtn));
    r96 = DYMsg(r95, @selector(setHidden:), 1);
    r97 = DYMsg(self, @selector(idleCollapseBtn));
    r98 = DYCallSDK(objc_setAssociatedObject, r97, g_data_0x88b358, kCFBooleanTrue, 1);
    r99 = DYMsg(self, @selector(idleCollapseBtn));
    r100 = DYMsg(r99, @selector(addTarget:action:forControlEvents:), self, @selector(handleIdleCollapsePillTap), 64);
    r101 = hook_or_fn_0x0dd384(r99, g_data_0x88b358, self, @selector(handleIdleCollapsePillTap));
    r102 = DYMsg(self, @selector(setIdleCollapseGlass:), r101);
    r103 = DYMsg(self, @selector(idleCollapseGlass));
    r104 = DYMsg(r103, @selector(setInteractiveGlass:), 1);
    r105 = DYMsg(self, @selector(idleCollapseBtn));
    r106 = DYMsg(self, @selector(idleCollapseGlass));
    r107 = DYMsg(r105, @selector(addSubview:), r106);
    r108 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.35, d2, d3));
    r109 = DYMsg(self, @selector(setIdleCollapseIconView:), r108);
    r110 = DYMsg(self, @selector(idleCollapseIconView));
    r111 = DYMsg(r110, @selector(setContentMode:), 4);
    r112 = DYMsg(self, @selector(idleCollapseIconView));
    r113 = DYMsg(r112, @selector(setUserInteractionEnabled:), 0);
    r114 = DYMsg(self, @selector(idleCollapseGlass));
    r115 = DYMsg(r114, @selector(contentView));
    r116 = DYMsg(self, @selector(idleCollapseIconView));
    r117 = DYMsg(r115, @selector(addSubview:), r116);
    r118 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.35, d2, d3));
    r119 = DYMsg(self, @selector(setIdleCollapseAvatarView:), r118);
    r120 = DYMsg(self, @selector(idleCollapseAvatarView));
    r121 = DYMsg(r120, @selector(setContentMode:), 2);
    r122 = DYMsg(self, @selector(idleCollapseAvatarView));
    r123 = DYMsg(r122, @selector(setClipsToBounds:), 1);
    r124 = DYMsg(self, @selector(idleCollapseAvatarView));
    r125 = DYMsg(r124, @selector(setUserInteractionEnabled:), 0);
    r126 = DYMsg(self, @selector(idleCollapseAvatarView));
    r127 = DYMsg(r126, @selector(setHidden:), 1);
    r128 = DYMsg(self, @selector(idleCollapseAvatarView));
    r129 = DYMsg(r128, @selector(layer));
    r130 = DYMsg(r129, @selector(setBorderWidth:), 1);
    r131 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleIdleCollapsePillTap));
    r132 = DYMsg(r131, @selector(CGColor));
    r133 = DYMsg(self, @selector(idleCollapseAvatarView));
    r134 = DYMsg(r133, @selector(layer));
    r135 = DYMsg(r134, @selector(setBorderColor:), r132);
    r136 = DYMsg(self, @selector(idleCollapseGlass));
    r137 = DYMsg(r136, @selector(contentView));
    r138 = DYMsg(self, @selector(idleCollapseAvatarView));
    r139 = DYMsg(r137, @selector(addSubview:), r138);
    r140 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r141 = DYMsg(self, @selector(setAvatarControl:), r140);
    r142 = DYMsg(self, @selector(avatarControl));
    r143 = DYCallSDK(objc_setAssociatedObject, r142, g_data_0x88b358, kCFBooleanTrue, 1);
    r144 = DYMsg(self, @selector(avatarControl));
    r145 = DYMsg(r144, @selector(addTarget:action:forControlEvents:), self, @selector(toggleDockAvatar), 64);
    r146 = hook_or_fn_0x0dd384(r144, g_data_0x88b358, self, @selector(toggleDockAvatar));
    r147 = DYMsg(self, @selector(setAvatarGlass:), r146);
    r148 = DYMsg(self, @selector(avatarGlass));
    r149 = DYMsg(r148, @selector(setHidden:), 1);
    r150 = DYMsg(self, @selector(avatarControl));
    r151 = DYMsg(self, @selector(avatarGlass));
    r152 = DYMsg(r150, @selector(addSubview:), r151);
    r153 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.35, d2, d3));
    r154 = DYMsg(self, @selector(setAvatarImage:), r153);
    r155 = DYMsg(self, @selector(avatarImage));
    r156 = DYMsg(r155, @selector(setContentMode:), 2);
    r157 = DYMsg(self, @selector(avatarImage));
    r158 = DYMsg(r157, @selector(setClipsToBounds:), 1);
    r159 = DYMsg(self, @selector(avatarImage));
    r160 = DYMsg(r159, @selector(setUserInteractionEnabled:), 0);
    r161 = DYMsg(self, @selector(avatarControl));
    r162 = DYMsg(self, @selector(avatarImage));
    r163 = DYMsg(r161, @selector(addSubview:), r162);

label_0x0d34e8: ;
    r164 = DYMsg(self, @selector(navigation));
    r165 = DYMsg(r164, @selector(superview));
    if (r165 == preparePlatesInBar) goto label_0x0d360c;
    r166 = DYMsg(self, @selector(navigation));
    r167 = DYMsg(preparePlatesInBar, @selector(insertSubview:atIndex:), r166, 0);
    r168 = DYMsg(self, @selector(selection));
    r169 = DYMsg(self, @selector(navigation));
    r170 = DYMsg(preparePlatesInBar, @selector(insertSubview:aboveSubview:), r168, r169);
    r171 = DYMsg(self, @selector(dockPresentation));
    r172 = DYMsg(preparePlatesInBar, @selector(addSubview:), r171);
    r173 = DYMsg(self, @selector(dockPresentation));
    r174 = DYMsg(self, @selector(publish));
    r175 = DYMsg(r173, @selector(addSubview:), r174);
    r176 = DYMsg(self, @selector(dockPresentation));
    r177 = DYMsg(self, @selector(avatarControl));
    r178 = DYMsg(r176, @selector(addSubview:), r177);
    r179 = DYMsg(self, @selector(dockPresentation));
    r180 = DYMsg(self, @selector(idleCollapseBtn));
    r181 = DYMsg(r179, @selector(addSubview:), r180);
    r182 = hook_or_fn_0x0dc518(r179, r180, r169);

label_0x0d360c: ;
    r183 = DYMsg(self, @selector(dockPresentation));
    r184 = DYMsg(r183, @selector(frame));
    r185 = DYMsg(preparePlatesInBar, @selector(bounds));
    r186 = DYCallSDK(CGRectEqualToRect, r185);
    if ((r186 & 1)) goto label_0x0d3654;
    r187 = DYMsg(preparePlatesInBar, @selector(bounds));
    r188 = DYMsg(self, @selector(dockPresentation));
    r189 = DYMsg(r188, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0d3654: ;
    r190 = DYMsg(self, @selector(dockPresentation));
    r191 = DYMsg(r190, @selector(bounds));
    r192 = DYMsg(preparePlatesInBar, @selector(bounds));
    r193 = DYCallSDK(CGRectEqualToRect, r192);
    if ((r193 & 1)) goto label_0x0d369c;
    r194 = DYMsg(preparePlatesInBar, @selector(bounds));
    r195 = DYMsg(self, @selector(dockPresentation));
    r196 = DYMsg(r195, @selector(setBounds:), v2);

label_0x0d369c: ;
    return;
}

// [0x0d36c0..0x0d3820]
- (void)restoreSystemTabMaskForButton:(id)restoreSystemTabMaskForButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYCallSDK(objc_getAssociatedObject, restoreSystemTabMaskForButton, g_data_0x88b360, restoreSystemTabMaskForButton);
    if (!r1) goto label_0x0d378c;
    r2 = DYMsg(restoreSystemTabMaskForButton, @selector(layer));
    r3 = DYMsg(r2, @selector(mask));
    if (r3 != r1) goto label_0x0d378c;
    r4 = DYMsg(self, @selector(systemOriginalMasks));
    r5 = DYMsg(r4, @selector(objectForKey:), restoreSystemTabMaskForButton);
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r7 = DYMsg(restoreSystemTabMaskForButton, @selector(layer));
    r8 = DYMsg(r7, @selector(setMask:), ((r5 == r6) ? DYVal(0 ) : DYVal(r5)));

label_0x0d378c: ;
    r9 = DYCallSDK(objc_setAssociatedObject, restoreSystemTabMaskForButton, g_data_0x88b360, 0, 1);
    r10 = DYMsg(self, @selector(systemOriginalMasks));
    r11 = DYMsg(r10, @selector(removeObjectForKey:), restoreSystemTabMaskForButton);
    r12 = DYMsg(self, @selector(systemOriginalInteraction));
    r13 = DYMsg(r12, @selector(objectForKey:), restoreSystemTabMaskForButton);
    if (!r13) goto label_0x0d380c;
    r14 = DYMsg(r13, @selector(unsignedIntegerValue));
    r15 = DYMsg(restoreSystemTabMaskForButton, @selector(setUserInteractionEnabled:), restoreSystemTabMaskForButton);
    r16 = DYMsg(r13, @selector(unsignedIntegerValue));
    r17 = DYMsg(restoreSystemTabMaskForButton, @selector(setAccessibilityElementsHidden:), restoreSystemTabMaskForButton);
    r18 = DYMsg(self, @selector(systemOriginalInteraction));
    r19 = DYMsg(r18, @selector(removeObjectForKey:), restoreSystemTabMaskForButton);
    return;

label_0x0d380c: ;
    return;
}

// [0x0d3820..0x0d38c0]
- (void)restoreSystemTabMasks {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(systemOriginalMasks));
    r2 = DYMsg(r1, @selector(keyEnumerator));
    r3 = DYMsg(r2, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x0d38a8;

label_0x0d387c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0d388c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(self, @selector(restoreSystemTabMaskForButton:), (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x0d3880;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x0d387c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0d38bc;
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
    r1 = DYMsg(self, @selector(restoreNativeDockFrameForButton:), maskNativeDockButton);
    r2 = DYCallSDK(objc_getAssociatedObject, maskNativeDockButton, g_data_0x88b360, maskNativeDockButton);
    if (r2) goto label_0x0d391c;
    r3 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r4 = DYCallSDK(objc_setAssociatedObject, maskNativeDockButton, g_data_0x88b360, r3, 1);

label_0x0d391c: ;
    r5 = DYMsg(maskNativeDockButton, @selector(layer));
    r6 = DYMsg(r5, @selector(mask));
    if (r6 == r3) goto label_0x0d39d0;
    r7 = DYMsg(self, @selector(systemOriginalMasks));
    r8 = DYMsg(maskNativeDockButton, @selector(layer));
    r9 = DYMsg(r8, @selector(mask));
    if (r9) goto label_0x0d3998;
    r10 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r11 = DYMsg(r7, @selector(setObject:forKey:), r10, maskNativeDockButton);
    if (r9) goto label_0x0d39a8;
    r12 = DYMsg(maskNativeDockButton, @selector(layer));
    r13 = DYMsg(r12, @selector(setMask:), r3);

label_0x0d39d0: ;
    r14 = DYMsg(self, @selector(systemOriginalInteraction));
    r15 = DYMsg(r14, @selector(objectForKey:), maskNativeDockButton);
    if (r15) goto label_0x0d3a48;
    r16 = DYMsg(maskNativeDockButton, @selector(isUserInteractionEnabled));
    r17 = DYMsg(maskNativeDockButton, @selector(accessibilityElementsHidden));
    r18 = DYMsg(self, @selector(systemOriginalInteraction));
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), maskNativeDockButton);
    r20 = DYMsg(r18, @selector(setObject:forKey:), r19, maskNativeDockButton);
    r21 = DYMsg(maskNativeDockButton, @selector(isUserInteractionEnabled));
    if (!r21) goto label_0x0d3a54;
    r22 = DYMsg(maskNativeDockButton, @selector(setUserInteractionEnabled:), 0);
    r23 = DYMsg(maskNativeDockButton, @selector(accessibilityElementsHidden));
    if ((r23 & 1)) goto label_0x0d3a60;
    r24 = DYMsg(maskNativeDockButton, @selector(setAccessibilityElementsHidden:), 1);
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
    r1 = DYMsg(self, @selector(registeredDockWindow));
    r2 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88b368);
    r3 = DYMsg(self, @selector(systemDock));
    if (!r3) goto label_0x0d3ae0;
    r4 = DYMsg(self, @selector(systemDock));
    r5 = DYMsg(r2, @selector(removeObject:), r4);
    r6 = DYMsg(self, @selector(setRegisteredDockWindow:), 0);
    r7 = DYMsg(self, @selector(systemDock));
    r8 = DYMsg(r7, @selector(setActivePlatter:), 0);
    r9 = DYMsg(self, @selector(setLastSystemTapButton:), 0);
    r10 = DYMsg(self, @selector(setPressedSystemTab:), 0);
    r11 = DYMsg(self, @selector(systemDock));
    r12 = DYMsg(r11, @selector(removeFromSuperview));
    r13 = DYMsg(self, @selector(systemRim));
    r14 = DYMsg(r13, @selector(removeFromSuperview));
    r15 = DYMsg(self, @selector(setSystemDockTarget:), 0);
    return;

label_0x0d3ae0: ;
    return;
}

// [0x0d3b5c..0x0d3cf0]
- (void)syncSystemBadgeForButton:(id)syncSystemBadgeForButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(self, @selector(systemDock));
    r2 = DYMsg(r1, @selector(activePlatter));
    if (!r2) goto label_0x0d3ce4;
    r3 = DYMsg(self, @selector(systemTabButtons));
    r4 = DYMsg(r3, @selector(indexOfObjectIdenticalTo:), syncSystemBadgeForButton);
    if (r4 == 9223372036854775807) goto label_0x0d3ce4;
    r5 = DYMsg(self, @selector(systemHasAvatar));
    r6 = DYMsg(self, @selector(systemDock));
    r7 = DYMsg(r6, @selector(items));
    r8 = DYMsg(r7, @selector(count));
    if (r4 >= r8) goto label_0x0d3ce4;
    r9 = DYMsg(self, @selector(systemDock));
    r10 = DYMsg(r9, @selector(items));
    r11 = DYMsg(r10, @selector(objectAtIndexedSubscript:), r4);
    r12 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r13 = DYMsg(r12, @selector(dockHidesUnreadBadges));
    if (!(r13 & 1)) goto label_0x0d3c60;
    goto label_0x0d3c74;

label_0x0d3c60: ;
    r14 = hook_or_fn_0x0dd12c(syncSystemBadgeForButton);
    r15 = DYMsg(r11, @selector(badgeValue));
    if (r15 == r14) goto label_0x0d3cc0;
    r16 = DYMsg(r11, @selector(badgeValue));
    r17 = DYMsg(r16, @selector(isEqualToString:), r14);
    if ((r17 & 1)) goto label_0x0d3cc4;
    r18 = DYMsg(r11, @selector(setBadgeValue:), r14);
    goto label_0x0d3cc4;
    r19 = DYMsg(self, @selector(idleCollapsed));
    if (!r19) goto label_0x0d3cdc;
    r20 = DYMsg(self, @selector(lastDockLightMode));
    r21 = DYMsg(self, @selector(updateIdleCollapsePillAppearance:), r20);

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
    r1 = DYMsg(self, @selector(systemDock));
    r2 = DYMsg(r1, @selector(activePlatter));
    r3 = DYMsg(self, @selector(systemDock));
    r4 = DYMsg(r3, @selector(items));
    r5 = DYMsg(r4, @selector(count));
    if (!r2) goto label_0x0d3df0;
    if (!r5) goto label_0x0d3df0;
    r6 = DYMsg(r2, @selector(bounds));
    r7 = DYMsg(systemTabAtGesture, @selector(locationInView:), r2);
    r8 = DYCallSDK(CGRectContainsPoint, r7, v30, r2);
    if (!r8) goto label_0x0d3dec;
    r9 = DYCallSDK(CGRectGetMinX, r8, v30, r2);
    r10 = DYCallSDK(CGRectGetWidth, r9, v30, r2);
    r11 = DYMsg(self, @selector(systemDock));
    r12 = DYMsg(r11, @selector(effectiveUserInterfaceLayoutDirection));
    if (((r12 == 1) ? (r5 + v8) : v25) >= r5) goto label_0x0d3dec;
    r13 = DYMsg(self, @selector(systemHasAvatar));
    if (((r12 == 1) ? (r5 + v8) : v25)) goto label_0x0d3e04;
    if (!(r13 & 1)) goto label_0x0d3e04;

label_0x0d3dec: ;
    return 0;
    r14 = DYMsg(self, @selector(systemHasAvatar));
    r15 = DYMsg(self, @selector(systemTabButtons));
    r16 = DYMsg(r15, @selector(count));
    if (0 >= r16) goto label_0x0d3e50;
    r17 = DYMsg(self, @selector(systemTabButtons));
    r18 = DYMsg(r17, @selector(objectAtIndexedSubscript:), 0);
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
    r1 = DYMsg(self, @selector(systemTabAtGesture:), gestureRecognizerShouldBegin);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r1, @[@"canHandleLongPress"], 0);
    return r2;
}

// [0x0d3e98..0x0d3f68]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(gestureRecognizer, @selector(view));
    r2 = DYMsg(self, @selector(systemDock));
    if (r1 == r2) goto label_0x0d3ee4;
    goto label_0x0d3f50;

label_0x0d3ee4: ;
    r3 = DYMsg(shouldRecognizeSimultaneouslyWithGestureRecognizer, @selector(view));
    r4 = DYMsg(0, @selector(systemDock));
    if (r3 == r4) goto label_0x0d3f44;
    r5 = DYMsg(shouldRecognizeSimultaneouslyWithGestureRecognizer, @selector(view));
    r6 = DYMsg(0, @selector(systemDock));
    r7 = DYMsg(r5, @selector(isDescendantOfView:), r6);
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
    r1 = DYMsg(self, @selector(systemDock));
    r2 = DYMsg(forwardStationarySystemPress, @selector(locationInView:), r1);
    r3 = DYMsg(forwardStationarySystemPress, @selector(state));
    if (r3 != 1) goto label_0x0d3fd4;
    r4 = DYMsg(self, @selector(setSystemPressOrigin:), r1);
    r5 = DYMsg(self, @selector(systemTabAtGesture:), forwardStationarySystemPress);
    r6 = DYMsg(self, @selector(setPressedSystemTab:), r5);
    goto label_0x0d4010;
    r7 = DYMsg(forwardStationarySystemPress, @selector(state));
    if (r7 != 2) goto label_0x0d401c;
    r8 = DYMsg(self, @selector(systemPressOrigin));
    r9 = DYMsg(self, @selector(systemPressOrigin));
    r10 = DYCallSDK(hypot, r9, v30, r5);
    if (forwardStationarySystemPress <= 6) goto label_0x0d4010;
    r11 = DYMsg(self, @selector(setPressedSystemTab:), 0);

label_0x0d4010: ;
    return;
    r12 = DYMsg(forwardStationarySystemPress, @selector(state));
    if (r12 != 3) goto label_0x0d40ac;
    r13 = DYMsg(self, @selector(pressedSystemTab));
    r14 = DYMsg(self, @selector(setPressedSystemTab:), 0);
    r15 = DYCallSDK(NSSelectorFromString, @"tabBarButtonHandleLongPress:gestureRecognizer:", 0);
    if (!r13) goto label_0x0d3fcc;
    r16 = DYMsg(self, @selector(systemTabAtGesture:), forwardStationarySystemPress);
    if (r16 != r13) goto label_0x0d40a4;
    r17 = DYMsg(self, @selector(tabController));
    r18 = DYCallSDK(objc_opt_respondsToSelector, r17, r15, forwardStationarySystemPress);
    if (!(r18 & 1)) goto label_0x0d3fcc;
    r19 = DYMsg(self, @selector(tabController));
    r20 = DYMsg(r19, r15, r13);
    goto label_0x0d3fcc;
    r21 = DYMsg(forwardStationarySystemPress, @selector(state));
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
    r1 = DYCallSDK(CACurrentMediaTime, self);
    r2 = DYMsg(self, @selector(setColumnHandoffUntil:), v2);
    *(v29 - 0x28) = /* weak */ self;
    r3 = DYCallSDK(dispatch_time, 0, 0x26be3680);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, &local_0x8);
    return;
}

// [0x0d413c..0x0d41e4]
- (BOOL)keepsDockDuringColumnHandoff {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(systemDock));
    r2 = DYMsg(r1, @selector(activePlatter));
    if (!r2) goto label_0x0d4184;
    r3 = DYMsg(self, @selector(avatarCollapsed));
    if (!(r3 & 1)) goto label_0x0d419c;

label_0x0d4184: ;
    return 0;

label_0x0d419c: ;
    r4 = DYMsg(0, @selector(columnHandoffUntil));
    r5 = DYCallSDK(CACurrentMediaTime, r4);
    if (d8 <= d0) goto label_0x0d41b8;
    goto label_0x0d4188;

label_0x0d41b8: ;
    r6 = DYMsg(1, @selector(columnDockSnapshot));
    r7 = DYMsg(r6, @selector(window));
    goto label_0x0d4188;

label_0x0d4188: ;
    return (BOOL)DYVal();
}

// [0x0d41e4..0x0d42c8]
- (void)maskReplacedDockButtonIfNeeded:(id)maskReplacedDockButtonIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(homeDockEnabled));
    if (!r2) goto label_0x0d42b8;
    r3 = DYMsg(self, @selector(applied));
    if (!r3) goto label_0x0d42b8;
    r4 = DYMsg(self, @selector(systemDock));
    r5 = DYMsg(r4, @selector(activePlatter));
    r6 = DYMsg(self, @selector(systemDock));
    r7 = DYMsg(r5, @selector(isDescendantOfView:), r6);
    if (!(r7 & 1)) goto label_0x0d4268;
    goto label_0x0d427c;
    r8 = DYMsg(self, @selector(avatarCollapsed));
    if (!(r8 & 1)) goto label_0x0d42b8;

label_0x0d427c: ;
    r9 = DYCallSDK(objc_opt_isKindOfClass, maskReplacedDockButtonIfNeeded, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarButton"));
    if (!(r9 & 1)) goto label_0x0d42b8;
    r10 = DYMsg(self, @selector(bar));
    r11 = DYMsg(maskReplacedDockButtonIfNeeded, @selector(isDescendantOfView:), r10);
    if (!r11) goto label_0x0d42b8;
    r12 = DYMsg(self, @selector(maskNativeDockButton:), maskReplacedDockButtonIfNeeded);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(bar));
    r3 = DYMsg(r1, @selector(homeDockEnabled));
    if (!r3) goto label_0x0d435c;
    r4 = DYMsg(self, @selector(applied));
    if (!r4) goto label_0x0d435c;
    r5 = DYMsg(r2, @selector(window));
    if (!r5) goto label_0x0d4358;
    r6 = DYMsg(r2, @selector(isHidden));
    if ((r6 & 1)) goto label_0x0d4358;
    r7 = DYMsg(r2, @selector(alpha));
    if (hideColumnDockSnapshot > 0.05) goto label_0x0d4358;
    r8 = DYMsg(hideColumnDockSnapshot, @selector(bounds));
    r9 = DYCallSDK(CGRectIsEmpty, r8, v30, hideColumnDockSnapshot);
    if (!(r9 & 1)) goto label_0x0d4370;
    return;
    r10 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, hideColumnDockSnapshot, r10, hideColumnDockSnapshot);
    if (!(r11 & 1)) goto label_0x0d4358;
    if (hideColumnDockSnapshot == r2) goto label_0x0d4358;
    r12 = DYMsg(r2, @selector(isDescendantOfView:), hideColumnDockSnapshot);
    if ((r12 & 1)) goto label_0x0d4358;
    r13 = DYMsg(hideColumnDockSnapshot, @selector(isDescendantOfView:), r2);
    if ((r13 & 1)) goto label_0x0d435c;
    r14 = DYMsg(self, @selector(systemDock));
    r15 = DYMsg(r14, @selector(activePlatter));
    if (r15) goto label_0x0d43d0;
    r16 = DYMsg(self, @selector(avatarCollapsed));
    if (!r16) goto label_0x0d4358;

label_0x0d43d0: ;
    r17 = DYMsg(self, @selector(columnDockSnapshot));
    if (r17 == hideColumnDockSnapshot) goto label_0x0d435c;
    r18 = DYMsg(self, @selector(beginColumnDockHandoff));
    r19 = DYMsg(self, @selector(setColumnDockSnapshot:), hideColumnDockSnapshot);
    r20 = DYCallSDK(objc_getAssociatedObject, hideColumnDockSnapshot, g_data_0x88b350, hideColumnDockSnapshot);
    if (!r20) goto label_0x0d4454;
    r21 = DYMsg(hideColumnDockSnapshot, @selector(layer));
    r22 = DYMsg(r21, @selector(mask));
    if (r22 == r20) goto label_0x0d4358;

label_0x0d4454: ;
    r23 = DYMsg(self, @selector(columnSnapshotMasks));
    r24 = DYMsg(hideColumnDockSnapshot, @selector(layer));
    r25 = DYMsg(r24, @selector(mask));
    if (r25) goto label_0x0d44a0;
    r26 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r27 = DYMsg(r23, @selector(setObject:forKey:), r26, hideColumnDockSnapshot);
    if (r25) goto label_0x0d44b0;
    r28 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r29 = DYCallSDK(objc_setAssociatedObject, hideColumnDockSnapshot, g_data_0x88b350, r28, 1);
    r30 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r31 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r32 = DYMsg(hideColumnDockSnapshot, @selector(layer));
    r33 = DYMsg(r32, @selector(setMask:), r28);
    r34 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[HomeDock] column transition snapshot suppressed");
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
    r1 = DYMsg(self, @selector(resetIdleShrinkTimer));
    r2 = DYMsg(tabBar, @selector(items));
    r3 = DYMsg(r2, @selector(indexOfObjectIdenticalTo:), didSelectItem);
    r4 = DYMsg(self, @selector(systemDock));
    if (tabBar == r4) goto label_0x0d4588;
    r5 = DYMsg(self, @selector(systemHasAvatar));
    if (r3) goto label_0x0d459c;
    if (!(r5 & 1)) goto label_0x0d459c;
    return;

label_0x0d459c: ;
    r6 = DYMsg(self, @selector(systemDock));
    r7 = DYMsg(r6, @selector(activePlatter));
    if (!r7) goto label_0x0d458c;
    r8 = DYMsg(self, @selector(systemHasAvatar));
    r9 = DYMsg(self, @selector(systemTabButtons));
    r10 = DYMsg(r9, @selector(count));
    if (r3 >= r10) goto label_0x0d458c;
    r11 = DYMsg(self, @selector(systemTabButtons));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), r3);
    r13 = DYMsg(r12, @selector(isHidden));
    if ((r13 & 1)) goto label_0x0d4588;
    r14 = DYMsg(r12, @selector(window));
    r15 = DYMsg(self, @selector(bar));
    r16 = DYMsg(r15, @selector(window));
    if (r14 != r16) goto label_0x0d4588;
    r17 = DYMsg(self, @selector(tabController));
    r18 = DYCallSDK(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", r3);
    r19 = DYCallSDK(objc_opt_respondsToSelector, r17, r18, r3);
    if (!(r19 & 1)) goto label_0x0d4814;
    r20 = DYCallSDK(CACurrentMediaTime, r19, r18, r3);
    r21 = DYMsg(self, @selector(lastSystemTapButton));
    if (r21 != r12) goto label_0x0d46c0;
    r22 = DYMsg(self, @selector(lastSystemTapTime));
    if ((d8 - d0) <= 0.25) goto label_0x0d481c;

label_0x0d46c0: ;
    r23 = DYMsg(self, @selector(setLastSystemTapButton:), r12);
    r24 = DYMsg(self, @selector(setLastSystemTapTime:), r12);
    r25 = DYMsg(tabBar, @selector(selectedItem));
    if (r25 == didSelectItem) goto label_0x0d46fc;
    r26 = DYMsg(tabBar, @selector(setSelectedItem:), didSelectItem);

label_0x0d46fc: ;
    if (!0) goto label_0x0d4720;
    r27 = DYMsg(self, @selector(setLastSystemTapButton:), 0);
    r28 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r12, @"handleDoubleClick");
    goto label_0x0d4814;
    r29 = DYMsg(self, @selector(setLastSystemTapButton:), r12);
    r30 = DYMsg(self, @selector(setLastSystemTapTime:), r12);
    r31 = DYMsg(self, @selector(systemHasAvatar));
    r32 = DYMsg(self, @selector(systemTabChoices));
    r33 = DYMsg(r32, @selector(count));
    if (r25 >= r33) goto label_0x0d47bc;
    r34 = DYMsg(self, @selector(systemTabChoices));
    r35 = DYMsg(r34, @selector(objectAtIndexedSubscript:), r25);
    r36 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"id");
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x0d47a4;
    r38 = DYMsg(self, @selector(setLastSyncedChoiceID:), r36);
    r39 = DYMsg(r36, @selector(isEqualToString:), @"home");
    if (!r39) goto label_0x0d47b8;
    r40 = DYMsg(self, @selector(beginColumnDockHandoff));

label_0x0d47bc: ;
    r41 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r12, @[@"singleTapGes"]);
    r42 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[HomeDock] UIKit selected tab %lu");
    r43 = DYMsg(r17, r18, r12);
    r44 = DYMsg(self, @selector(setSystemTabNeedsSelection:), 1);
    r45 = DYMsg(self, @selector(scheduleDock));
    goto label_0x0d4588;

label_0x0d481c: ;
    r46 = DYMsg(r35[0xf60], @selector(safeBoolFrom:selectors:defaultValue:), r12, @[@"canHandleDoubleClick"], 0);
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
    r1 = DYMsg(self, @selector(resetIdleShrinkTimer));
    r2 = DYMsg(handleFallbackTabTap, @selector(tag));
    r3 = DYMsg(self, @selector(fallbackNativeButtons));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x0d4a8c;
    r5 = DYMsg(self, @selector(fallbackNativeButtons));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r2);
    if (!r6) goto label_0x0d4a88;
    r7 = DYMsg(r6, @selector(isHidden));
    if ((r7 & 1)) goto label_0x0d4a88;
    r8 = DYMsg(r6, @selector(window));
    r9 = DYMsg(self, @selector(bar));
    r10 = DYMsg(r9, @selector(window));
    if (r8 != r10) goto label_0x0d4a88;
    r11 = DYMsg(self, @selector(tabController));
    if (r11) goto label_0x0d4958;
    r12 = DYMsg(self, @selector(bar));

label_0x0d491c: ;
    r13 = DYMsg(r12, @selector(nextResponder));
    if (!r13) goto label_0x0d4954;
    r14 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x0d491c;
    r16 = DYMsg(self, @selector(setTabController:), r13);
    r17 = DYCallSDK(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:", r14, r13);
    r18 = DYCallSDK(objc_opt_respondsToSelector, r13, r17, r13);
    if (!(r18 & 1)) goto label_0x0d4a84;
    r19 = DYCallSDK(CACurrentMediaTime, r18, r17, r13);
    r20 = DYMsg(self, @selector(lastFallbackTapButton));
    if (r20 != r6) goto label_0x0d499c;
    r21 = DYMsg(self, @selector(lastFallbackTapTime));
    if ((d8 - d0) <= 0.25) goto label_0x0d4a98;

label_0x0d499c: ;
    r22 = DYMsg(self, @selector(setLastFallbackTapButton:), r6);
    r23 = DYMsg(self, @selector(setLastFallbackTapTime:), r6);
    r24 = DYMsg(self, @selector(setSelectedNativeButton:), r6);
    r25 = DYMsg(self, @selector(fallbackChoices));
    r26 = DYMsg(r25, @selector(count));
    if (r2 >= r26) goto label_0x0d4a2c;
    r27 = DYMsg(self, @selector(fallbackChoices));
    r28 = DYMsg(r27, @selector(objectAtIndexedSubscript:), r2);
    r29 = DYMsg(r28, @selector(objectForKeyedSubscript:), @"id");
    r30 = DYMsg(r29, @selector(length));
    if (!r30) goto label_0x0d4a28;
    r31 = DYMsg(self, @selector(setLastSyncedChoiceID:), r29);

label_0x0d4a2c: ;
    if (!0) goto label_0x0d4a4c;
    r32 = DYMsg(self, @selector(setLastFallbackTapButton:), 0);
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), r6, @"handleDoubleClick");
    goto label_0x0d4a84;

label_0x0d4a4c: ;
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"singleTapGes"]);
    r35 = DYMsg(r13, r17, r6);
    r36 = DYMsg(self, @selector(scheduleDock));

label_0x0d4a8c: ;
    return;

label_0x0d4a98: ;
    r37 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r6, @[@"canHandleDoubleClick"], 0);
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
    r1 = DYMsg(handleFallbackTabLongPress, @selector(state));
    if (r1 != 1) goto label_0x0d4b8c;
    r2 = DYMsg(handleFallbackTabLongPress, @selector(view));
    r3 = DYMsg(r2, @selector(tag));
    r4 = DYMsg(self, @selector(fallbackNativeButtons));
    r5 = DYMsg(r4, @selector(count));
    if (r3 >= r5) goto label_0x0d4b88;
    r6 = DYMsg(self, @selector(fallbackNativeButtons));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r3);
    r8 = DYCallSDK(NSSelectorFromString, @"tabBarButtonHandleLongPress:gestureRecognizer:", v30, r3);
    if (!r7) goto label_0x0d4b84;
    r9 = DYMsg(r7, @selector(isHidden));
    if ((r9 & 1)) goto label_0x0d4b84;
    r10 = DYMsg(self, @selector(tabController));
    r11 = DYCallSDK(objc_opt_respondsToSelector, r10, r8, r3);
    if (!(r11 & 1)) goto label_0x0d4b84;
    r12 = DYMsg(self, @selector(tabController));
    r13 = DYMsg(r12, r8, r7);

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
    r1 = DYMsg(self, @selector(fallbackTabButtons));
    if (!r1) goto label_0x0d4c04;
    if (!(v29[0x11] & 1)) goto label_0x0d4c24;
    goto label_0x0d4f2c;

label_0x0d4c04: ;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(setFallbackTabButtons:), r2);
    if ((v29[0x11] & 1)) goto label_0x0d4f2c;
    r4 = DYMsg(updateFallbackProxyTabs, @selector(count));
    if (!navigationFrame) goto label_0x0d4f2c;
    if (!r4) goto label_0x0d4f2c;
    r5 = DYMsg(self, @selector(setFallbackNativeButtons:), updateFallbackProxyTabs);
    r6 = DYMsg(updateFallbackProxyTabs, @selector(count));
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r6);
    r8 = DYMsg(updateFallbackProxyTabs, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x150, 16);
    if (!r8) goto label_0x0d4ce4;

label_0x0d4c8c: ;

label_0x0d4c90: ;
    if ((*DYVal(v8)) == (*v29[0x10])) goto label_0x0d4ca0;
    r9 = DYCallSDK(objc_enumerationMutation, updateFallbackProxyTabs);

label_0x0d4ca0: ;
    r10 = DYMsg(choices, @selector(objectForKey:), v8[0]);
    r11 = DYMsg(r7, @selector(addObject:), ((r10 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r10)));
    if ((0 + 1) < r8) goto label_0x0d4c90;
    r12 = DYMsg(updateFallbackProxyTabs, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x150, 16);
    if (r12) goto label_0x0d4c8c;

label_0x0d4ce4: ;
    r13 = DYMsg(self, @selector(setFallbackChoices:), r7);

label_0x0d4d34: ;
    r14 = DYMsg(self, @selector(fallbackTabButtons));
    r15 = DYMsg(r14, @selector(count));
    r16 = DYMsg(updateFallbackProxyTabs, @selector(count));
    if (r15 >= r16) goto label_0x0d4fb0;
    r17 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r19 = DYMsg(r17, @selector(setBackgroundColor:), r18);
    r20 = DYMsg(r17, @selector(setClipsToBounds:), 0);
    r21 = DYCallSDK(objc_setAssociatedObject, r17, g_data_0x88b358, kCFBooleanTrue, 1);
    r22 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, 1, 64);
    r23 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, 1);
    r24 = DYMsg(r23, @selector(setMinimumPressDuration:), self);
    r25 = DYMsg(r17, @selector(addGestureRecognizer:), r23);
    r26 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r27 = DYMsg(r26, @selector(setTag:), 0x238d);
    r28 = DYMsg(r26, @selector(setContentMode:), 1);
    r29 = DYMsg(r26, @selector(setUserInteractionEnabled:), 0);
    r30 = DYMsg(r17, @selector(addSubview:), r26);
    r31 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r32 = DYMsg(r31, @selector(setTag:), 0x238e);
    r33 = DYMsg(r31, @selector(setTextAlignment:), 1);
    r34 = DYMsg(r31, @selector(setLineBreakMode:), 4);
    r35 = DYMsg(r31, @selector(setUserInteractionEnabled:), 0);
    r36 = DYMsg(r17, @selector(addSubview:), r31);
    r37 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r38 = DYMsg(r37, @selector(setTag:), 0x238f);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0x238f, 1, 64, v5);
    r40 = DYMsg(r37, @selector(setBackgroundColor:), r39);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r42 = DYMsg(r37, @selector(setTextColor:), r41);
    r43 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r41, 1);
    r44 = DYMsg(r37, @selector(setFont:), r43);
    r45 = DYMsg(r37, @selector(setTextAlignment:), 1);
    r46 = DYMsg(r37, @selector(setClipsToBounds:), 1);
    r47 = DYMsg(r37, @selector(setHidden:), 1);
    r48 = DYMsg(r37, @selector(setUserInteractionEnabled:), 0);
    r49 = DYMsg(r17, @selector(addSubview:), r37);
    r50 = DYMsg(self, @selector(dockPresentation));
    r51 = DYMsg(r50, @selector(addSubview:), r17);
    r52 = DYMsg(self, @selector(fallbackTabButtons));
    r53 = DYMsg(r52, @selector(addObject:), r17);
    goto label_0x0d4d34;
    r54 = DYMsg(@selector(iconOnlyMode), @selector(fallbackTabButtons));
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x1d0, 16);
    if (!r55) goto label_0x0d4f94;

label_0x0d4f58: ;

label_0x0d4f5c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0d4f6c;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x0d4f6c: ;
    r57 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r55) goto label_0x0d4f5c;
    r58 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x1d0, 16);
    if (r58) goto label_0x0d4f58;
    r59 = DYMsg(@selector(iconOnlyMode), @selector(selection));
    r60 = DYMsg(r59, @selector(setHidden:), 1);
    goto label_0x0d57a0;
    r61 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r62 = DYMsg(r61, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    r63 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r64 = DYMsg(r63, @selector(dockHidesUnreadBadges));
    r65 = DYCallSDK(CGRectGetMinX, r63, @"DYInsDockCustomIconsEnabled", &local_0x1d0);
    r66 = DYCallSDK(CGRectGetWidth, r65, @"DYInsDockCustomIconsEnabled", &local_0x1d0);
    r67 = DYCallSDK(CGRectGetHeight, r66, @"DYInsDockCustomIconsEnabled", &local_0x1d0);

label_0x0d50bc: ;
    r68 = DYMsg(self, @selector(fallbackTabButtons));
    r69 = DYMsg(r68, @selector(count));
    if (0 >= r69) goto label_0x0d56b8;
    r70 = DYMsg(self, @selector(fallbackTabButtons));
    r71 = DYMsg(r70, @selector(objectAtIndexedSubscript:), 0);
    r72 = DYMsg(updateFallbackProxyTabs, @selector(count));
    if (0 >= r72) goto label_0x0d5250;
    r73 = DYMsg(r71, @selector(setHidden:), 0);
    r74 = DYMsg(r71, @selector(setTag:), 0);
    r75 = DYMsg(r71, @selector(superview));
    r76 = DYMsg(self, @selector(dockPresentation));
    if (r75 == r76) goto label_0x0d5164;
    r77 = DYMsg(self, @selector(dockPresentation));
    r78 = DYMsg(r77, @selector(addSubview:), r71);

label_0x0d5164: ;
    r79 = DYCallSDK(CGRectGetMinY);
    r80 = DYMsg(r71, @selector(frame));
    r81 = DYCallSDK(CGRectEqualToRect, r80);
    if ((r81 & 1)) goto label_0x0d51ac;
    r82 = DYMsg(r71, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0d51ac: ;
    if (slotOffset != 0) goto label_0x0d51cc;
    r83 = DYCallSDK(CGRectInset);
    r84 = DYMsg(r59, @selector(objectAtIndexedSubscript:), 0);
    r85 = DYMsg(r84, @selector(objectForKeyedSubscript:), @"id");
    if (!r62) goto label_0x0d5258;
    r86 = DYMsg(((r85 == 0) ? DYVal(@"" ) : DYVal(r85)), @selector(length));
    if (!r86) goto label_0x0d5264;
    r87 = DYMsg(@"dock_", @selector(stringByAppendingString:), ((r85 == 0) ? DYVal(@"" ) : DYVal(r85)));
    r88 = hook_or_fn_0x492c50(r87, ((r85 == 0) ? DYVal(@"" ) : DYVal(r85)));
    goto label_0x0d5268;
    r89 = DYMsg(r71, @selector(setHidden:), 1);
    goto label_0x0d56ac;

label_0x0d5258: ;
    goto label_0x0d5268;

label_0x0d5264: ;

label_0x0d5268: ;
    r90 = DYMsg(r71, @selector(viewWithTag:), 0x238d);
    r91 = DYMsg(r71, @selector(viewWithTag:), 0x238e);
    r92 = DYMsg(r71, @selector(viewWithTag:), 0x238f);
    r93 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0x238f, v3);
    if (!0) goto label_0x0d5310;
    r94 = DYMsg(0, @selector(imageWithRenderingMode:), 1);
    r95 = DYMsg(r90, @selector(setImage:), r94);
    r96 = DYMsg(r90, @selector(setAlpha:), 0.8);
    r97 = DYMsg(r90, @selector(setContentMode:), 1);
    goto label_0x0d5450;

label_0x0d5310: ;
    r98 = DYMsg(r84, @selector(objectForKeyedSubscript:), @"symbol");
    if (slotOffset != 0) goto label_0x0d537c;
    r99 = DYMsg(((r98 == 0) ? DYVal(@"circle" ) : DYVal(r98)), @selector(isEqualToString:), @"plus");
    if ((r99 & 1)) goto label_0x0d537c;
    r100 = DYMsg(((r98 == 0) ? DYVal(@"circle" ) : DYVal(r98)), @selector(stringByAppendingString:), @".fill");

label_0x0d537c: ;
    r101 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r102 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r100, r101);
    if (!r102) goto label_0x0d53c8;
    goto label_0x0d5408;

label_0x0d53c8: ;
    r103 = DYMsg(r84, @selector(objectForKeyedSubscript:), @"symbol");
    r104 = DYMsg(r102[0xce8], @selector(systemImageNamed:withConfiguration:), ((r103 == 0) ? DYVal(@"circle" ) : DYVal(r103)), r101);
    r105 = DYMsg(r104, @selector(imageWithRenderingMode:), 2);
    r106 = DYMsg(r90, @selector(setImage:), r105);
    r107 = DYMsg(r90, @selector(setTintColor:), r93);
    r108 = DYMsg(r90, @selector(setAlpha:), 1);
    r109 = DYMsg(r90, @selector(setContentMode:), 4);
    r110 = DYMsg(r71, @selector(bounds));
    r111 = DYCallSDK(CGRectGetWidth, r110, 4, r101);
    r112 = DYMsg(r71, @selector(bounds));
    r113 = DYCallSDK(CGRectGetHeight, r112, 4, r101);
    if (!selectedIdx) goto label_0x0d5560;
    r114 = DYMsg(r84, @selector(objectForKeyedSubscript:), @"title");
    r115 = DYMsg(r114, @selector(length));
    if (!r115) goto label_0x0d5560;
    r116 = DYMsg(r91, @selector(setHidden:), 0);
    r117 = DYMsg(r84, @selector(objectForKeyedSubscript:), @"title");
    r118 = DYMsg(r91, @selector(setText:), r117);
    r119 = DYMsg(r91, @selector(setTextColor:), r93);
    r120 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r93, r101);
    r121 = DYMsg(r91, @selector(setFont:), r120);
    r122 = DYMsg(r90, @selector(setFrame:), CGRectMake(((d8 + -24) * d14), 13, 24, d3));
    goto label_0x0d5598;

label_0x0d5560: ;
    r123 = DYMsg(r91, @selector(setHidden:), 1);

label_0x0d5598: ;
    r124 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (!(r64 & 1)) goto label_0x0d55ac;
    goto label_0x0d55d0;
    r125 = DYMsg(updateFallbackProxyTabs, @selector(objectAtIndexedSubscript:), 0);
    r126 = hook_or_fn_0x0dd12c(r125, 0);

label_0x0d55d0: ;
    r127 = DYMsg(r126, @selector(length));
    if (!r127) goto label_0x0d5668;
    r128 = DYMsg(r92, @selector(setHidden:), 0);
    r129 = DYMsg(r92, @selector(setText:), r126);
    r130 = DYMsg(r92, @selector(sizeThatFits:), r126);
    r131 = DYMsg(r92, @selector(layer));
    r132 = DYMsg(r131, @selector(setCornerRadius:), 7.5);
    r133 = DYMsg(r90, @selector(frame));
    r134 = DYCallSDK(CGRectGetMaxX, r133, r126);
    r135 = DYMsg(r90, @selector(frame));
    r136 = DYCallSDK(CGRectGetMinY, r135, r126);
    r137 = DYMsg(r92, @selector(setFrame:), CGRectMake((((d8 - d9) + -4) + -3), -3, d2, 15));
    goto label_0x0d5670;

label_0x0d5668: ;
    r138 = DYMsg(r92, @selector(setHidden:), 1);

label_0x0d5670: ;
    r139 = DYMsg(self, @selector(dockPresentation));
    r140 = DYMsg(r139, @selector(bringSubviewToFront:), r71);
    goto label_0x0d50bc;

label_0x0d56b8: ;
    r141 = DYCallSDK(CGRectIsNull);
    if ((r141 & 1)) goto label_0x0d5784;
    if (!v29[0x10]) goto label_0x0d56ec;
    goto label_0x0d56f8;

label_0x0d56ec: ;

label_0x0d56f8: ;
    r142 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r143 = DYMsg(self, @selector(selection));
    r144 = DYMsg(r143, @selector(setGlassTintColor:), r142);
    r145 = DYMsg(self, @selector(selection));
    r146 = DYMsg(r145, @selector(frame));
    r147 = DYCallSDK(CGRectEqualToRect, r146, r142);
    if ((r147 & 1)) goto label_0x0d5764;
    r148 = DYMsg(self, @selector(selection));
    r149 = DYMsg(r148, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r150 = DYCallSDK(CGRectGetHeight, r148, r142);
    r151 = DYMsg(self, @selector(selection));
    r152 = DYMsg(r151, @selector(setCornerRadius:), d0);

label_0x0d5784: ;
    r153 = DYMsg(self, @selector(selection));
    r154 = DYMsg(r153, @selector(setHidden:), r141);
    if (stack_chk_guard != v8) goto label_0x0d57c0;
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
    r1 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), 1);
    r2 = DYMsg(r1, @selector(setInteractive:), 1);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r1, @[@"style"], -1);
    r4 = DYMsg(self, @selector(platterAcceptsGlassEffect));
    if (!r4) goto label_0x0d58e4;
    r5 = DYMsg(installClearEffectOnPlatter, @selector(valueForKey:), @"glassEffect");
    r6 = DYMsg(objc_getClass("UIGlassEffect"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"glassEffect", @[@"style"]);
    if (!(r7 & 1)) goto label_0x0d5858;
    r8 = DYMsg(r5, @selector(isInteractive));
    r9 = DYMsg(r1, @selector(setInteractive:), r8);

label_0x0d5858: ;
    if (!r5) goto label_0x0d5870;
    r10 = DYMsg(objc_getClass("UIGlassEffect"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r5, r10);
    if (!(r11 & 1)) goto label_0x0d58b8;
    r12 = hook_or_fn_0x0dce88(r5, r1, r3);
    if ((r12 & 1)) goto label_0x0d5898;
    r13 = DYMsg(installClearEffectOnPlatter, @selector(setValue:forKey:), r1, @"glassEffect");
    r14 = DYMsg(installClearEffectOnPlatter, @selector(setNeedsLayout));
    r15 = DYMsg(installClearEffectOnPlatter, @selector(layoutIfNeeded));

label_0x0d5898: ;
    r16 = DYMsg(installClearEffectOnPlatter, @selector(valueForKey:), @"glassEffect");
    goto label_0x0d58bc;

label_0x0d58b8: ;
    goto label_0x0d58e8;
    if (w1 != 1) goto label_0x0d598c;
    r17 = DYCallSDK(objc_begin_catch, r5);
    r18 = DYMsg(self, @selector(setPlatterAcceptsGlassEffect:), 0);
    r19 = DYCallSDK(objc_end_catch, r17, 0);

label_0x0d58e4: ;
    r20 = DYMsg(self, @selector(setRequestedPlatterEffect:), r1);
    r21 = hook_or_fn_0x0dce88(0, r1, r3);
    if ((r21 & 1)) goto label_0x0d5974;
    r22 = DYMsg(self, @selector(platterBackgroundEffectView));
    r23 = DYMsg(r22, @selector(isDescendantOfView:), installClearEffectOnPlatter);
    if ((r23 & 1)) goto label_0x0d5938;
    r24 = hook_or_fn_0x0dcf44(installClearEffectOnPlatter, installClearEffectOnPlatter, 5);
    r25 = DYMsg(self, @selector(setPlatterBackgroundEffectView:), r24);
    if (!r24) goto label_0x0d5970;
    r26 = DYMsg(r24, @selector(effect));
    r27 = hook_or_fn_0x0dce88(r26, r1, r3);
    if ((r27 & 1)) goto label_0x0d5970;
    r28 = DYMsg(r24, @selector(setEffect:), r1);
    return;
    r29 = DYCallSDK(objc_end_catch, installClearEffectOnPlatter, r1, r1);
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
    r2 = DYMsg(applyHomeCapsuleMaterial, @selector(overrideUserInterfaceStyle));
    if (!r2) goto label_0x0d59c4;
    r3 = DYMsg(applyHomeCapsuleMaterial, @selector(setOverrideUserInterfaceStyle:), 0);

label_0x0d59c4: ;
    r4 = DYMsg(self, @selector(styledPlatter));
    if (r4 == applyHomeCapsuleMaterial) goto label_0x0d59fc;
    r5 = DYMsg(self, @selector(setStyledPlatter:), applyHomeCapsuleMaterial);
    r6 = DYMsg(self, @selector(setPlatterAcceptsGlassEffect:), 1);
    r7 = DYMsg(self, @selector(setPlatterBackgroundEffectView:), 0);
    goto label_0x0d5a00;

label_0x0d59fc: ;
    if (!refresh) goto label_0x0d5a98;

label_0x0d5a00: ;
    r8 = DYMsg(applyHomeCapsuleMaterial, @selector(window));
    if (!r8) goto label_0x0d5a6c;
    r9 = DYMsg(self, @selector(systemDock));
    r10 = DYMsg(applyHomeCapsuleMaterial, @selector(isDescendantOfView:), r9);
    if (!r10) goto label_0x0d5a6c;
    r11 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x30);

label_0x0d5a6c: ;
    r12 = DYMsg(self, @selector(platterMaterialCheckQueued));
    if ((r12 & 1)) goto label_0x0d5a98;
    r13 = DYMsg(self, @selector(setPlatterMaterialCheckQueued:), 1);
    r14 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, 1);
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
    r2 = DYMsg(self, @selector(keepsDockDuringColumnHandoff));
    r3 = DYMsg(self, @selector(tabController));
    if (r3) goto label_0x0d5b70;
    r4 = DYMsg(self, @selector(bar));

label_0x0d5b38: ;
    r5 = DYMsg(r4, @selector(nextResponder));
    if (!r5) goto label_0x0d5b6c;
    r6 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x0d5b38;
    r8 = DYMsg(self, @selector(setTabController:), r5);

label_0x0d5b70: ;
    r9 = DYMsg(self, @selector(tabController));
    r10 = DYCallSDK(NSSelectorFromString, @"tabBarButtonDidTouchUpInside:gestureRecognizer:");
    r11 = DYCallSDK(objc_opt_respondsToSelector, r9, r10);
    if (!(r11 & 1)) goto label_0x0d5e04;
    r12 = DYMsg(prepareSystemDock, @selector(count));
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), v2);
    r14 = DYMsg(prepareSystemDock, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x358, 16);
    if (!r14) goto label_0x0d5cd0;

label_0x0d5c0c: ;

label_0x0d5c10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d5c20;
    r15 = DYCallSDK(objc_enumerationMutation, prepareSystemDock);

label_0x0d5c20: ;
    r16 = DYMsg(choices, @selector(objectForKey:), v8[0]);
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"id");
    r18 = DYMsg(r17, @selector(isEqualToString:), @"home");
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
    r22 = DYMsg(r13, @selector(addObject:), r16);
    if ((0 + 1) < r14) goto label_0x0d5c10;
    r23 = DYMsg(prepareSystemDock, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x358, 16);
    if (r23) goto label_0x0d5c0c;
    r24 = DYMsg(r16, @selector(systemDock));
    if (r24) goto label_0x0d5de0;
    r25 = DYMsg(DYMsg(objc_getClass("TKKSSystemDockBar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r26 = DYMsg(r25, @selector(setDelegate:), r16);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(r25, @selector(setBackgroundColor:), r27);
    r29 = DYMsg(DYMsg(objc_getClass("TKKSSystemDockPress"), @selector(alloc)), @selector(initWithTarget:action:), r16, @selector(forwardStationarySystemPress:));
    r30 = DYMsg(r29, @selector(setMinimumPressDuration:), r16);
    r31 = DYMsg(r29, @selector(setCancelsTouchesInView:), 0);
    r32 = DYMsg(r29, @selector(setDelaysTouchesEnded:), 0);
    r33 = DYMsg(r29, @selector(setDelegate:), r16);
    r34 = DYMsg(r25, @selector(addGestureRecognizer:), r29);
    r35 = DYMsg(r16, @selector(setSystemDock:), r25);
    r36 = DYMsg(DYMsg(objc_getClass("TKKSOrbitalRimGlowView"), @selector(alloc)), @selector(initWithCornerRadius:), r25);
    r37 = DYMsg(r16, @selector(setSystemRim:), r36);
    r38 = DYMsg(r16, @selector(systemRim));
    r39 = DYMsg(r38, @selector(setGlowEnabled:), 0);
    r40 = DYMsg(r16, @selector(systemRim));
    r41 = DYMsg(r40, @selector(setUserInteractionEnabled:), 0);
    r42 = DYMsg(r16, @selector(systemRim));
    r43 = DYMsg(r42, @selector(setAccessibilityElementsHidden:), 1);

label_0x0d5de0: ;
    if (g_data_0x88b998) goto label_0x0d5e30;
    if (!DYCallSDK(NSClassFromString, @"UIKit._UITabBarPlatterView")) goto label_0x0d5e1c;
    g_data_0x88b998 = DYCallSDK(NSClassFromString, @"UIKit._UITabBarPlatterView");
    goto label_0x0d5e30;

label_0x0d5e04: ;
    goto label_0x0d6d24;

label_0x0d5e0c: ;
    goto label_0x0d6d18;

label_0x0d5e1c: ;
    *(0 + 0x998) = DYCallSDK(NSClassFromString, @"_UITabBarPlatterView");
    if (!DYCallSDK(NSClassFromString, @"_UITabBarPlatterView")) goto label_0x0d6b04;

label_0x0d5e30: ;
    r44 = DYMsg(prepareSystemDock, @selector(overrideUserInterfaceStyle));
    if (r44 == ((compactFrame != 0) ? 1 : (1 + 1))) goto label_0x0d5ea8;
    r45 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x258);

label_0x0d5ea8: ;
    r46 = DYMsg(r16, @selector(systemTabChoices));
    r47 = DYMsg(r46, @selector(isEqualToArray:), r13);
    if (!(r47 & 1)) goto label_0x0d5ef8;
    r48 = DYMsg(r16, @selector(systemTabShowsTitles));
    if (r44 != ((compactFrame != 0) ? 1 : (1 + 1))) goto label_0x0d5efc;
    if (spacing) goto label_0x0d5efc;
    goto label_0x0d5f20;
    r49 = DYMsg(r13, @selector(valueForKey:), @"id");

label_0x0d5f20: ;
    r50 = DYMsg(prepareSystemDock, @selector(items));
    r51 = DYMsg(r50, @selector(count));
    r52 = DYMsg(r13, @selector(count));
    if (r51 != r52) goto label_0x0d5f88;
    r53 = DYMsg(r52, @selector(systemTabChoices));
    r54 = DYMsg(r53, @selector(valueForKey:), @"id");
    r55 = DYMsg(r49, @selector(isEqualToArray:), r54);
    goto label_0x0d5f8c;

label_0x0d5f88: ;
    if (r2 != 1) goto label_0x0d5fd0;
    if ((0 & 1)) goto label_0x0d5fd0;
    r56 = DYMsg(prepareSystemDock, @selector(activePlatter));
    r57 = DYMsg(r56, @selector(isDescendantOfView:), prepareSystemDock);
    if (!(r57 & 1)) goto label_0x0d5fd0;
    goto label_0x0d6d18;

label_0x0d5fd0: ;
    r58 = DYMsg(1, @selector(setSystemTabButtons:), v2);
    r59 = DYMsg(1, @selector(setSystemHasAvatar:), 0);
    r60 = DYMsg(prepareSystemDock, @selector(semanticContentAttribute));
    if (r60 == 3) goto label_0x0d6004;
    r61 = DYMsg(prepareSystemDock, @selector(setSemanticContentAttribute:), 3);

label_0x0d6004: ;
    r62 = DYMsg(v0, @selector(systemArtworkWidthFactor));
    if (!1) goto label_0x0d60a0;
    if (!0) goto label_0x0d60ac;
    r63 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x210);
    goto label_0x0d62f0;

label_0x0d60a0: ;
    goto label_0x0d632c;

label_0x0d60ac: ;
    r64 = DYMsg(r13, @selector(count));
    r65 = DYMsg(r13[0xbe0], @selector(arrayWithCapacity:), r64);
    r66 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x2d8, 16);
    if (!r66) goto label_0x0d6204;

label_0x0d6100: ;

label_0x0d6104: ;
    if ((*DYVal(v8)) == (*&local_0x170)) goto label_0x0d6114;
    r67 = DYCallSDK(objc_enumerationMutation, r13);

label_0x0d6114: ;
    r68 = hook_or_fn_0x0dc01c(v8[0], spacing, 0, compactFrame);
    r69 = hook_or_fn_0x0dc01c(v8[0], spacing, 1, compactFrame);
    r70 = DYMsg(DYMsg(objc_getClass("UITabBarItem"), @selector(alloc)), @selector(initWithTitle:image:selectedImage:), 0, r68, r69);
    r71 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r72 = DYMsg(r71, @selector(isEqualToString:), @"dockAvatar");
    if (!r72) goto label_0x0d61bc;
    r73 = DYMsg(r70, @selector(setEnabled:), 0);
    r74 = DYMsg(r70, @selector(setIsAccessibilityElement:), 0);
    goto label_0x0d61dc;

label_0x0d61bc: ;
    r75 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    r76 = DYMsg(r70, @selector(setAccessibilityLabel:), r75);

label_0x0d61dc: ;
    r77 = DYMsg(r65, @selector(addObject:), r70);
    if ((0 + 1) < r66) goto label_0x0d6104;
    r78 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x2d8, 16);
    if (r78) goto label_0x0d6100;

label_0x0d6204: ;
    r79 = DYMsg(prepareSystemDock, @selector(setItems:animated:), r65, 0);
    r80 = DYMsg((0 + 1), @selector(tabController));
    r81 = DYMsg((0 + 1), @selector(selectedNativeButton));
    r82 = DYMsg((0 + 1), @selector(lastSyncedChoiceID));
    r83 = hook_or_fn_0x0db9ac(prepareSystemDock, r13, r80, r81);
    if (r83 != 9223372036854775807) goto label_0x0d6284;
    goto label_0x0d62ec;

label_0x0d6284: ;
    r84 = DYMsg(prepareSystemDock, @selector(items));
    r85 = DYMsg(r84, @selector(count));
    if (r83 >= r85) goto label_0x0d62e4;
    r86 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x1a0);

label_0x0d62e4: ;

label_0x0d62ec: ;
    r87 = DYMsg((0 + 1), @selector(setSystemTabChoices:), r13);
    r88 = DYMsg((0 + 1), @selector(setSystemTabShowsTitles:), spacing);
    if ((0 & 1)) goto label_0x0d6324;
    r89 = DYMsg((0 + 1), @selector(setLastSystemTapButton:), 0);
    r90 = DYMsg((0 + 1), @selector(setPressedSystemTab:), 0);
    r91 = DYMsg((0 + 1), @selector(setSystemTabNeedsSelection:), 1);

label_0x0d632c: ;
    r92 = DYMsg((0 + 1), @selector(bar));
    r93 = DYMsg((0 + 1), @selector(dockPresentation));
    r94 = DYMsg(prepareSystemDock, @selector(superview));
    if (r94 == r93) goto label_0x0d638c;
    r95 = DYMsg((0 + 1), @selector(publish));
    r96 = DYMsg(r93, @selector(insertSubview:aboveSubview:), prepareSystemDock, r95);
    r97 = DYMsg(r92, @selector(bounds));
    r98 = DYMsg(prepareSystemDock, @selector(activePlatter));
    r99 = DYMsg(r98, @selector(isDescendantOfView:), prepareSystemDock);
    if ((1 & 1)) goto label_0x0d63c4;
    if (r2) goto label_0x0d678c;

label_0x0d63c4: ;
    if (w8 != 1) goto label_0x0d6414;
    r100 = DYMsg((0 + 1), @selector(systemDockSpacing));
    if (r100 != v8) goto label_0x0d6414;
    r101 = DYMsg((0 + 1), @selector(systemDockTarget));
    r102 = DYCallSDK(CGRectEqualToRect, r101);
    if (!r102) goto label_0x0d6414;
    r103 = DYMsg((0 + 1), @selector(systemDockParentSize));
    if (d14 == d0) goto label_0x0d678c;

label_0x0d6414: ;
    r104 = DYCallSDK(CGRectGetWidth);
    r105 = DYCallSDK(CGRectGetHeight, r104);
    r106 = DYMsg(prepareSystemDock, @selector(setTransform:), &local_0x170);
    r107 = DYMsg(prepareSystemDock, @selector(setBounds:), &local_0x170);
    r108 = DYMsg(prepareSystemDock, @selector(setNeedsLayout));
    r109 = DYMsg(prepareSystemDock, @selector(layoutIfNeeded));
    r110 = hook_or_fn_0x0dc370(prepareSystemDock, g_data_0x88b998, 8);
    if (!r110) goto label_0x0d6aec;
    r111 = DYMsg(r110, @selector(bounds));
    r112 = DYMsg(r110, @selector(convertRect:toView:), prepareSystemDock, v3);
    r113 = DYCallSDK(CGRectGetWidth, r112, g_data_0x88b998, prepareSystemDock);
    r114 = DYCallSDK(CGRectGetHeight, r113, g_data_0x88b998, prepareSystemDock);
    if (d15 > 1) goto label_0x0d6924;
    if (1 <= 6) goto label_0x0d660c;
    if ((d3 / d13) <= 110) goto label_0x0d660c;
    r115 = DYMsg(prepareSystemDock, @selector(setBounds:), prepareSystemDock);
    r116 = DYMsg(prepareSystemDock, @selector(setNeedsLayout));
    r117 = DYMsg(prepareSystemDock, @selector(layoutIfNeeded));
    r118 = hook_or_fn_0x0dc370(prepareSystemDock, g_data_0x88b998, 8);
    r119 = DYMsg(((r118 == 0) ? DYVal(r110 ) : DYVal(r118)), @selector(bounds));
    r120 = DYMsg(((r118 == 0) ? DYVal(r110 ) : DYVal(r118)), @selector(convertRect:toView:), prepareSystemDock, v3);
    r121 = DYCallSDK(CGRectGetWidth, r120, g_data_0x88b998, prepareSystemDock);
    r122 = DYCallSDK(CGRectGetHeight, r121, g_data_0x88b998, prepareSystemDock);

label_0x0d660c: ;
    if (1 <= 0.001) goto label_0x0d6698;
    r123 = DYMsg(prepareSystemDock, @selector(items));
    r124 = DYMsg(r123, @selector(enumerateObjectsUsingBlock:), &local_0x138);

label_0x0d6698: ;
    r125 = DYMsg((0 + 1), @selector(setSystemArtworkWidthFactor:), v2);
    r126 = DYMsg(prepareSystemDock, @selector(bounds));
    r127 = DYCallSDK(CGRectGetWidth, r126);
    r128 = DYCallSDK(CGAffineTransformMakeScale, r127);
    r129 = DYMsg(prepareSystemDock, @selector(setTransform:), &local_0x170);
    r130 = DYCallSDK(CGRectGetMidX, r129, &local_0x170);
    r131 = DYCallSDK(CGRectGetMidX, r130, &local_0x170);
    r132 = DYCallSDK(CGRectGetMidY, r131, &local_0x170);
    r133 = DYCallSDK(CGRectGetMidY, r132, &local_0x170);
    r134 = DYMsg(prepareSystemDock, @selector(setCenter:), &local_0x170);
    r135 = DYMsg(prepareSystemDock, @selector(setActivePlatter:), ((r118 == 0) ? DYVal(r110 ) : DYVal(r118)));
    r136 = DYMsg((0 + 1), @selector(setSystemDockTarget:), ((r118 == 0) ? DYVal(r110 ) : DYVal(r118)));
    r137 = DYMsg((0 + 1), @selector(setSystemDockParentSize:), ((r118 == 0) ? DYVal(r110 ) : DYVal(r118)));
    r138 = DYMsg((0 + 1), @selector(setSystemDockSpacing:), ((r118 == 0) ? DYVal(r110 ) : DYVal(r118)));

label_0x0d678c: ;
    r139 = DYMsg(prepareSystemDock, @selector(activePlatter));
    if (!r139) goto label_0x0d6924;
    r140 = DYMsg((0 + 1), @selector(systemRim));
    r141 = DYMsg(r140, @selector(superview));
    if (r141 == r139) goto label_0x0d67f0;
    r142 = DYMsg((0 + 1), @selector(systemRim));
    r143 = DYMsg(r139, @selector(addSubview:), r142);

label_0x0d67f0: ;
    r144 = DYMsg((0 + 1), @selector(systemRim));
    r145 = DYMsg(r144, @selector(frame));
    r146 = DYMsg(r139, @selector(bounds));
    r147 = DYCallSDK(CGRectEqualToRect, r146);
    if ((r147 & 1)) goto label_0x0d6840;
    r148 = DYMsg(r139, @selector(bounds));
    r149 = DYMsg((0 + 1), @selector(systemRim));
    r150 = DYMsg(r149, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r151 = DYMsg(r139, @selector(bounds));
    r152 = DYCallSDK(CGRectGetHeight, r151);
    r153 = DYMsg((0 + 1), @selector(systemRim));
    r154 = DYMsg(r153, @selector(setCornerRadius:), d0);
    r155 = DYMsg((0 + 1), @selector(systemRim));
    r156 = DYMsg(r139, @selector(bringSubviewToFront:), r155);
    r157 = DYMsg((0 + 1), @selector(tabController));
    r158 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r157, @[@"selectedIndex"], -1);
    r159 = DYMsg((0 + 1), @selector(selectedNativeButton));
    r160 = DYMsg((0 + 1), @selector(lastSystemTapButton));
    if (!r160) goto label_0x0d692c;
    r161 = DYCallSDK(CACurrentMediaTime, r160, r157, @[@"selectedIndex"]);
    r162 = DYMsg((0 + 1), @selector(lastSystemTapTime));
    if (((d0 * 0.5) - d0) <= 0.85) goto label_0x0d692c;
    r163 = DYMsg((0 + 1), @selector(lastSystemTapButton));
    r164 = DYMsg(prepareSystemDock, @selector(containsObject:), r163);
    goto label_0x0d6930;

label_0x0d6924: ;
    goto label_0x0d6d04;

label_0x0d692c: ;
    r165 = DYMsg((0 + 1), @selector(systemTabNeedsSelection));
    if ((r165 & 1)) goto label_0x0d6978;
    r166 = DYMsg((0 + 1), @selector(syncedDouyinIndex));
    if (r158 != r166) goto label_0x0d6978;
    r167 = DYMsg((0 + 1), @selector(syncedDouyinButton));
    if (!(0 & 1)) goto label_0x0d6b0c;

label_0x0d6978: ;
    if (!0) goto label_0x0d69a4;
    r168 = DYMsg((0 + 1), @selector(lastSystemTapButton));
    r169 = DYMsg(prepareSystemDock, @selector(indexOfObjectIdenticalTo:), r168);
    goto label_0x0d69d8;

label_0x0d69a4: ;
    r170 = DYMsg(v0, @selector(tabController));
    r171 = DYMsg((0 + 1), @selector(lastSyncedChoiceID));
    r172 = hook_or_fn_0x0db9ac(prepareSystemDock, r13, r170, r159);
    if (r172 != 9223372036854775807) goto label_0x0d69ec;
    goto label_0x0d6b6c;

label_0x0d69ec: ;
    r173 = DYMsg(prepareSystemDock, @selector(items));
    r174 = DYMsg(r173, @selector(count));
    if (r172 >= r174) goto label_0x0d6af4;
    r175 = DYMsg(prepareSystemDock, @selector(items));
    r176 = DYMsg(r175, @selector(objectAtIndexedSubscript:), r172);
    r177 = DYMsg(r13, @selector(count));
    if (r172 >= r177) goto label_0x0d6ab4;
    r178 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r172);
    r179 = DYMsg(r178, @selector(objectForKeyedSubscript:), @"id");
    r180 = DYMsg(r179, @selector(length));
    if (!r180) goto label_0x0d6ab4;
    r181 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r172);
    r182 = DYMsg(r181, @selector(objectForKeyedSubscript:), @"id");
    r183 = DYMsg(r182, @selector(setLastSyncedChoiceID:), r182);

label_0x0d6ab4: ;
    if (!r176) goto label_0x0d6b14;
    r184 = DYMsg(prepareSystemDock, @selector(selectedItem));
    if (r184 == r176) goto label_0x0d6b6c;
    if (!0) goto label_0x0d6b1c;
    r185 = DYMsg(prepareSystemDock, @selector(setSelectedItem:), r176);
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
    r186 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0xd8);
    r187 = DYMsg(r13, @selector(setSyncedDouyinIndex:), r158);
    r188 = DYMsg(r13, @selector(setSyncedDouyinButton:), r159);
    r189 = DYMsg(r13, @selector(setSystemTabNeedsSelection:), 0);

label_0x0d6b8c: ;
    r190 = DYMsg(r13, @selector(applyHomeCapsuleMaterial:refresh:), r139, v3);
    r191 = DYMsg(prepareSystemDock, @selector(window));
    r192 = DYMsg(r13, @selector(registeredDockWindow));
    if (r191 == r192) goto label_0x0d6cfc;
    r193 = DYMsg(r13, @selector(registeredDockWindow));
    r194 = DYCallSDK(objc_getAssociatedObject, r193, g_data_0x88b368, r139);
    r195 = DYMsg(r194, @selector(removeObject:), prepareSystemDock);
    r196 = DYMsg(prepareSystemDock, @selector(window));
    r197 = DYMsg(r13, @selector(setRegisteredDockWindow:), r196);
    r198 = DYMsg(prepareSystemDock, @selector(window));
    r199 = DYCallSDK(objc_getAssociatedObject, r198, g_data_0x88b368, r196);
    if (r199) goto label_0x0d6c90;
    r200 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r201 = DYMsg(prepareSystemDock, @selector(window));
    r202 = DYCallSDK(objc_setAssociatedObject, r201, g_data_0x88b368, r200, 1);
    r203 = DYMsg(r200, @selector(addObject:), prepareSystemDock);
    r204 = hook_or_fn_0x0dc518(r203, g_data_0x88b368, prepareSystemDock, 1);
    r205 = DYMsg(prepareSystemDock, @selector(count));
    r206 = DYMsg(r139, @selector(bounds));
    r207 = DYMsg(prepareSystemDock, @selector(window));
    r208 = DYMsg(r139, @selector(convertRect:toView:), r207, 1);
    r209 = DYCallSDK(NSStringFromCGRect, r208, g_data_0x88b368, r207, 1);
    r210 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[HomeDock] UIKit drag ready (%lu tabs) capsule=%@");

label_0x0d6d08: ;
    if (stack_chk_guard != v8) goto label_0x0d6d44;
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
    r1 = DYMsg(self, @selector(lastReport));
    r2 = DYMsg(r1, @selector(isEqualToString:), reportDock);
    if ((r2 & 1)) goto label_0x0d6d98;
    r3 = DYMsg(self, @selector(setLastReport:), reportDock);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[HomeDock] %@");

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
    r1 = DYMsg(self, @selector(tabController));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r1, @[@"selectedIndex"], -1);
    r3 = DYMsg(self, @selector(selectedNativeButton));
    if (((r2 >> 63) & 1)) goto label_0x0d6ea0;
    if (!r3) goto label_0x0d6e2c;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r3, @[@"validIndex"], -1);
    if (r4 == r2) goto label_0x0d6ea4;
    r5 = DYMsg(dockBackdropLightForButtons, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r5) goto label_0x0d6e90;

label_0x0d6e50: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0d6e60;
    r6 = DYCallSDK(objc_enumerationMutation, dockBackdropLightForButtons);

label_0x0d6e60: ;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), v8[0], @[@"validIndex"], -1);
    if (r7 == r2) goto label_0x0d6e98;
    if ((0 + 1) < r5) goto label_0x0d6e54;
    r8 = DYMsg(dockBackdropLightForButtons, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r8) goto label_0x0d6e50;

label_0x0d6e90: ;
    goto label_0x0d6e9c;

label_0x0d6ea0: ;
    if (!0) goto label_0x0d6ef8;
    r9 = DYMsg(choices, @selector(objectForKey:), 0);
    if (r9) goto label_0x0d6ed0;
    r10 = hook_or_fn_0x0d89c4(0, 0);
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"id");
    if (r9) goto label_0x0d6ef0;
    goto label_0x0d6efc;

label_0x0d6ef8: ;
    r12 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r13 = DYMsg(0, @selector(isEqualToString:), @"messages");
    if (!r13) goto label_0x0d6f34;

label_0x0d6f28: ;
    goto label_0x0d7020;

label_0x0d6f34: ;
    r14 = DYMsg(0, @selector(isEqualToString:), @"profile");
    if (!r14) goto label_0x0d6f5c;
    r15 = DYMsg(r12, @selector(profileGlassEnabled));
    if (!r15) goto label_0x0d6f5c;
    goto label_0x0d6f28;

label_0x0d6f5c: ;
    if (!0) goto label_0x0d6f68;
    goto label_0x0d7020;

label_0x0d6f68: ;
    r16 = DYMsg(self, @selector(tabController));
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r16, @[@"selectedViewController"]);
    r18 = DYMsg(r17, @selector(viewIfLoaded));
    if (!r18) goto label_0x0d6fe0;
    r19 = DYMsg((*DYVal(0x88d128)), @selector(isDescendantOfView:), r18);
    if (!(r19 & 1)) goto label_0x0d6fe8;
    goto label_0x0d7014;

label_0x0d6fe0: ;
    goto label_0x0d7018;

label_0x0d6fe8: ;
    r20 = DYMsg(r12, @selector(profileGlassEnabled));
    if (!r20) goto label_0x0d7010;
    r21 = DYMsg((*DYVal(0x88d130)), @selector(isDescendantOfView:), r18);
    if (r21) goto label_0x0d6fd4;

label_0x0d7010: ;

label_0x0d7014: ;

label_0x0d7020: ;
    r22 = DYMsg(self, @selector(bar));
    r23 = DYMsg(r22, @selector(window));
    if (!r23) goto label_0x0d70d8;
    r24 = DYMsg(0, @selector(window));
    if (r24 != r23) goto label_0x0d70d8;
    if (!0) goto label_0x0d70b0;

label_0x0d7078: ;
    if (0 == r23) goto label_0x0d70b0;
    r25 = DYMsg(0, @selector(isHidden));
    if ((r25 & 1)) goto label_0x0d70d4;
    r26 = DYMsg(0, @selector(alpha));
    if (d0 > d8) goto label_0x0d70d4;
    r27 = DYMsg(0, @selector(superview));
    if (r27) goto label_0x0d7078;
    r28 = DYCallSDK(objc_getAssociatedObject, 0, g_data_0x88b370);
    goto label_0x0d70dc;

label_0x0d70d8: ;
    if (stack_chk_guard != v8) goto label_0x0d710c;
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
    r1 = DYMsg(self, @selector(applying));
    if (!r1) goto label_0x0d715c;
    if (stack_chk_guard != stack_chk_guard) goto label_0x0d7efc;
    return DYMsg(self, @selector(applied));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(homeDockEnabled));
    if (!(r3 & 1)) goto label_0x0d7268;
    r4 = DYMsg(self, @selector(bar));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x0d71b0;
    r6 = DYMsg(r4, @selector(isHidden));
    if (!(r6 & 1)) goto label_0x0d7290;

label_0x0d71b4: ;
    r7 = DYMsg(self, @selector(stopDockPresentationFrames));
    r8 = DYMsg(self, @selector(maskedTabs));
    r9 = DYMsg(r8, @selector(allObjects));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, &local_0x4b8, 16);
    if (!r10) goto label_0x0d7250;

label_0x0d720c: ;

label_0x0d7210: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0d7220;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x0d7220: ;
    r12 = DYMsg(v8[0], @selector(isHidden));
    if ((r12 & 1)) goto label_0x0d7234;
    r13 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r10) goto label_0x0d7210;
    r14 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, &local_0x4b8, 16);
    if (r14) goto label_0x0d720c;
    r15 = DYMsg(self, @selector(applied));
    goto label_0x0d7274;

label_0x0d7268: ;
    r16 = DYMsg((0 + 1), @selector(restoreDock));
    if (stack_chk_guard != v8) goto label_0x0d7efc;
    return 0;
    r17 = DYMsg((*DYVal(v8)), @selector(alpha));
    if (d8 > 0.05) goto label_0x0d71b4;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), (*DYVal(v8)), @[@"tabBarButtons"]);
    r19 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, (*DYVal(v8)), @[@"tabBarButtons"]);
    if (!(r20 & 1)) goto label_0x0d75f4;
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r22 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r23 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r24 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r25 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    r26 = DYMsg(r2, @selector(hiddenDockTabs));
    r27 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x438, 16);
    if (!r27) goto label_0x0d7610;

label_0x0d73b0: ;
    if ((*DYVal(v8)) == DYVal(CGRectNull)) goto label_0x0d73c4;
    r28 = DYCallSDK(objc_enumerationMutation, r18);

label_0x0d73c4: ;
    r29 = DYMsg(objc_getClass("UIView"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x0d75d4;
    r31 = DYMsg(v8[0], @selector(isHidden));
    if (!r31) goto label_0x0d7420;
    r32 = DYMsg((0 + 1), @selector(maskedTabs));
    r33 = DYMsg(r32, @selector(containsObject:), v8[0]);
    if ((((v8[0] == r4) ? DYVal(0 ) : DYVal(r33)) & 1)) goto label_0x0d742c;
    goto label_0x0d75cc;

label_0x0d7420: ;
    if (v8[0] == r4) goto label_0x0d75d0;

label_0x0d742c: ;
    r34 = DYMsg(v8[0], @selector(isDescendantOfView:), v2);
    if (!r31) goto label_0x0d7448;
    if ((r34 & 1)) goto label_0x0d744c;
    goto label_0x0d75d0;

label_0x0d7448: ;
    if (!r34) goto label_0x0d75d0;

label_0x0d744c: ;
    r35 = hook_or_fn_0x0d89c4(v8[0]);
    r36 = DYMsg(r23, @selector(addObject:), v8[0]);
    r37 = DYMsg(r24, @selector(addObject:), r35);
    r38 = DYMsg(r25, @selector(setObject:forKey:), r35, v8[0]);
    r39 = DYMsg((0 + 1), @selector(nativeFrames));
    r40 = DYMsg(r39, @selector(objectForKey:), v8[0]);
    r41 = DYMsg((0 + 1), @selector(appliedFrames));
    r42 = DYMsg(r41, @selector(objectForKey:), v8[0]);
    if (!r40) goto label_0x0d74e8;
    if (!r42) goto label_0x0d74e8;
    r43 = DYMsg(v8[0], @selector(frame));
    r44 = DYMsg(r42, @selector(CGRectValue));
    r45 = DYCallSDK(CGRectEqualToRect, r44, v8[0], v8[0]);
    if (!r45) goto label_0x0d74e8;
    r46 = DYMsg(r40, @selector(CGRectValue));
    goto label_0x0d74ec;
    r47 = DYMsg(v8[0], @selector(frame));
    r48 = DYMsg(v8[0], @selector(superview));
    r49 = DYMsg(r48, @selector(convertRect:toView:), r4, v8[0]);
    r50 = DYCallSDK(CGRectIsEmpty, r48, r4, v8[0]);
    if ((r50 & 1)) goto label_0x0d7534;
    r51 = DYCallSDK(CGRectUnion, r50, r4, v8[0]);

label_0x0d7534: ;
    r52 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"id");
    r53 = DYMsg(r52, @selector(isEqualToString:), @"publish");
    r54 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"id");
    r55 = DYMsg(r26, @selector(containsObject:), r54);
    if (!(r55 & 1)) goto label_0x0d7590;
    goto label_0x0d75b4;

label_0x0d7590: ;
    r56 = DYMsg(r22, @selector(addObject:), v8[0]);
    if (!r53) goto label_0x0d75ac;
    goto label_0x0d75b4;

label_0x0d75ac: ;
    r57 = DYMsg(r21, @selector(addObject:), v8[0]);
    if ((0 + 1) < r27) goto label_0x0d73b4;
    r58 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x438, 16);
    if (r58) goto label_0x0d73b0;
    goto label_0x0d7624;

label_0x0d75f4: ;
    r59 = DYMsg(r55, @selector(reportDock:), @"waiting for native tab items");
    r60 = DYMsg(r55, @selector(applied));
    goto label_0x0d7ef4;

label_0x0d7610: ;
    r61 = DYMsg(r2, @selector(recordDockTabChoices:), r24);
    r62 = DYMsg(r21, @selector(count));
    if (r62 < 2) goto label_0x0d7734;
    r63 = hook_or_fn_0x493138(@"DYInsDYskinDockOrder", @[@"home", @"friends", @"messages", @"profile"], r24);
    r64 = DYMsg(r63, @selector(count));
    r65 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), r64);
    r66 = DYMsg(r63, @selector(count));
    if (0 >= r66) goto label_0x0d76d8;
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), 0);
    r68 = DYMsg(r63, @selector(objectAtIndexedSubscript:), 0);
    r69 = DYMsg(r65, @selector(setObject:forKeyedSubscript:), r67, r68);
    goto label_0x0d768c;

label_0x0d76d8: ;
    r70 = DYMsg(r21, @selector(sortUsingComparator:), &local_0x300);
    r71 = DYMsg(r21, @selector(count));
    if (r71) goto label_0x0d77d0;
    r72 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, &local_0x3b8, 16);
    if (!r72) goto label_0x0d77cc;

label_0x0d7770: ;

label_0x0d7774: ;
    if ((*DYVal(v8)) == (*&local_0x1e0)) goto label_0x0d7784;
    r73 = DYCallSDK(objc_enumerationMutation, r23);

label_0x0d7784: ;
    r74 = hook_or_fn_0x0d92b4(v8[0]);
    if (!(r74 & 1)) goto label_0x0d77b8;
    if ((0 + 1) < r72) goto label_0x0d7774;
    r75 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, &local_0x3b8, 16);
    if (r75) goto label_0x0d7770;
    goto label_0x0d77cc;

label_0x0d77b8: ;
    r76 = DYMsg(r21, @selector(addObject:), v8[0]);
    r77 = DYMsg(r22, @selector(insertObject:atIndex:), v8[0], 0);

label_0x0d77d0: ;
    if (!(0 & 1)) goto label_0x0d77ec;

label_0x0d77d8: ;
    r78 = DYMsg((0 + 1), @selector(avatarCollapsed));
    goto label_0x0d7848;
    r79 = DYMsg(r26, @selector(count));
    if (!r79) goto label_0x0d780c;
    r80 = DYMsg((0 + 1), @selector(keepsDockDuringColumnHandoff));
    if (!r80) goto label_0x0d780c;
    r81 = DYMsg((0 + 1), @selector(systemHasAvatar));
    if ((r81 & 1)) goto label_0x0d77d8;

label_0x0d780c: ;
    r82 = DYMsg((0 + 1), @selector(setAvatarCollapsed:), 0);
    r83 = DYMsg((0 + 1), @selector(avatarMoving));
    if (!r83) goto label_0x0d7840;
    r84 = DYMsg((0 + 1), @selector(setAvatarMoving:), 0);
    r85 = DYMsg((0 + 1), @selector(avatarAnimation));
    r86 = DYMsg((0 + 1), @selector(setAvatarAnimation:), (r85 + 1));

label_0x0d7840: ;

label_0x0d7848: ;
    r87 = DYMsg(r2, @selector(dockTabSpacing));
    if (!0) goto label_0x0d7928;
    r88 = DYMsg(r4, @selector(bounds));
    r89 = DYMsg(r4, @selector(safeAreaInsets));
    r90 = DYMsg(r21, @selector(count));
    r91 = hook_or_fn_0x0d9364(r90, 0, 1, r87);
    if (!(r91 & 1)) goto label_0x0d7928;
    goto label_0x0d7994;
    r92 = DYMsg(r4, @selector(bounds));
    r93 = DYMsg(r4, @selector(safeAreaInsets));
    r94 = DYMsg(r22, @selector(count));
    r95 = DYMsg(r23, @selector(count));
    r96 = hook_or_fn_0x0d9364(r95, r95, 0, r87);
    if (!(r96 & 1)) goto label_0x0d7c70;

label_0x0d7994: ;
    if (!0) goto label_0x0d7ac4;
    r97 = DYCallSDK(CGRectGetHeight, r22);
    r98 = DYMsg(r22, @selector(count));
    r99 = DYMsg(r4, @selector(bounds));
    r100 = DYMsg(r4, @selector(safeAreaInsets));
    if ((0 & 1)) goto label_0x0d79f8;
    r101 = DYMsg(r23, @selector(count));
    r102 = hook_or_fn_0x0d9364(r98, r101, 0, r87);
    if (((r98 == 0) ? DYVal(0 ) : DYVal(r102)) != 1) goto label_0x0d7ac4;
    r103 = DYCallSDK(CGRectGetWidth, r102, r101, 0, r87);
    if ((44 + 8) < (8 * 44)) goto label_0x0d7ac4;
    if (!0) goto label_0x0d7ab4;
    r104 = DYCallSDK(CGRectIsNull, r103, r101, 0, r87);
    if ((r104 & 1)) goto label_0x0d7ab4;

label_0x0d7ab4: ;
    r105 = DYCallSDK(CGRectIsNull);
    r106 = DYMsg((0 + 1), @selector(setAvatarStandalone:), CGRectNull);
    r107 = DYMsg(r22, @selector(count));
    r108 = DYMsg(r22, @selector(count));
    r109 = DYMsg(r4, @selector(bounds));
    r110 = DYMsg(r4, @selector(safeAreaInsets));
    if ((0 & 1)) goto label_0x0d7b24;
    r111 = DYMsg(r23, @selector(count));

label_0x0d7b24: ;
    r112 = hook_or_fn_0x0d9364((r107 + v8), r111, 0, -1);
    r113 = DYMsg(r4, @selector(window));
    r114 = DYMsg(r113, @selector(safeAreaInsets));
    r115 = DYMsg(r113, @selector(bounds));
    r116 = DYCallSDK(CGRectGetMidX, r115, r111, 0, -1);
    r117 = DYMsg(r113, @selector(bounds));
    r118 = DYCallSDK(CGRectGetMaxY, r117, r111, 0, -1);
    r119 = DYMsg(r4, @selector(convertPoint:fromView:), r113, -1);
    r120 = DYCallSDK(CGRectGetHeight, r119, r111, r113, -1);
    r121 = DYCallSDK(CGRectGetMinY, r120, r111, r113, -1);
    *(&local_0x280 + 0x28) = d9;
    if (!0) goto label_0x0d7c08;
    r122 = DYCallSDK(CGRectOffset, r121, r111, r113, -1);

label_0x0d7c08: ;
    if ((r105 & 1)) goto label_0x0d7c20;
    r123 = DYCallSDK(CGRectOffset);

label_0x0d7c20: ;
    if (!(0 & 1)) goto label_0x0d7c8c;
    r124 = DYCallSDK(CGRectGetHeight);
    r125 = DYMsg(r4, @selector(bounds));
    r126 = DYCallSDK(CGRectGetMidX, r125);
    goto label_0x0d7c94;

label_0x0d7c70: ;
    r127 = DYMsg((0 + 1), @selector(reportDock:), @"waiting for a laid-out tab row");
    r128 = DYMsg((0 + 1), @selector(applied));
    goto label_0x0d7ec4;

label_0x0d7c8c: ;
    r129 = DYCallSDK(CGRectGetMinX);
    r130 = DYCallSDK(CGRectGetWidth, r129);
    r131 = DYMsg((0 + 1), @selector(dockBackdropLightForButtons:choices:), v2, v3);
    if (!r131) goto label_0x0d7ccc;
    goto label_0x0d7ce8;

label_0x0d7ccc: ;
    r132 = DYCallSDK(objc_getAssociatedObject, r4, g_data_0x88b378);

label_0x0d7ce8: ;
    r133 = DYMsg((0 + 1), @selector(setApplying:), 1);
    r134 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0xe8);
    r135 = DYMsg((0 + 1), @selector(setApplying:), 0);
    r136 = DYMsg((0 + 1), @selector(queueDockPresentationFrames));
    if (!(0 & 1)) goto label_0x0d7e38;
    goto label_0x0d7e58;

label_0x0d7e38: ;
    tmp137 = ((v8[0x18] != 0) ? DYVal(@"UIKit floating tab bar visible" ) : DYVal(@"glass dock using native Douyin buttons"));

label_0x0d7e58: ;
    r138 = DYMsg((0 + 1), @selector(reportDock:), v2);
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
    r1 = DYMsg(self, @selector(pending));
    if ((r1 & 1)) goto label_0x0d7fd0;
    r2 = DYMsg(self, @selector(setPending:), 1);
    *(v29 - 0x18) = /* weak */ self;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);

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


@end
