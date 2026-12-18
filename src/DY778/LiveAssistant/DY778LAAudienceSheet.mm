// ============================================================================
//  DY778LAAudienceSheet.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAudienceSheet : NSObject
//  Layout    : Binary Class @ 0x884c38 | Instance Size: 272 bytes
//  Members   : 47 ivars, 47 properties, 114 methods, 27 helper/hook funcs
//  Pref Keys : DY778.LiveAnalysis
//  Class Refs: BDXLynxSwiperCollectionView, BDXLynxView, DY778LAAudienceFallback, DY778LAAudiencePill, DY778LAClient, DY778LAPush, LynxListContainerView, LynxView (+28 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x280bb8..0x280bbc]
DYVal hook_or_fn_0x280bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(displayChanged:), arg2);
}

// [0x280bbc..0x280c00]
DYVal hook_or_fn_0x280bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(reloadData));
    r3 = DYMsg(arg0[0x20], @selector(table));
    r4 = DYMsg(r3, @selector(layoutIfNeeded));
    return r3;
}

// [0x285110..0x285144]
DYVal hook_or_fn_0x285110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", arg1, arg2, arg3);
    if (!r1) goto label_0x28512c;
    r2 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x285134;

label_0x28512c: ;
    return v0;

label_0x285134: ;
    return hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank");
}

// [0x285144..0x285284] // Refs: UIView, UIViewController, UIWindow
DYVal hook_or_fn_0x285144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x285188;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    goto label_0x285268;

label_0x285188: ;
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x2851b0;
    r6 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x285260;
    r8 = DYMsg(@[@"viewControllerOfContainer", @"viewController", @"containerView", @"kitView", @"view"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r8) goto label_0x285258;

label_0x2851d4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2851e4;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"viewControllerOfContainer", @"viewController", @"containerView", @"kitView", @"view"]);
    r10 = hook_or_fn_0x285f1c(arg0, (*DYVal(v8))[0]);
    r11 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x285220;
    r13 = DYMsg(r10, @selector(viewIfLoaded));

label_0x285220: ;
    r14 = DYMsg(objc_getClass("UIView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x285240;
    r16 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r13, r16);
    if (!(r17 & 1)) goto label_0x285268;
    if ((0 + 1) < r8) goto label_0x2851d8;
    r18 = DYMsg(@[@"viewControllerOfContainer", @"viewController", @"containerView", @"kitView", @"view"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r18) goto label_0x2851d4;

label_0x285258: ;
    goto label_0x285268;
    if (stack_chk_guard != v8) goto label_0x285280;
    return arg0;

label_0x285280: ;

label_0x2851b0: ;
label_0x2851d8: ;
label_0x2851e4: ;
label_0x285240: ;
label_0x285260: ;
label_0x285268: ;
    return (DYVal)DYVal();
}

// [0x285284..0x285d9c] // Refs: BDXLynxSwiperCollectionView, LynxListContainerView, NSCharacterSet, NSMutableArray
DYVal hook_or_fn_0x285284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123;
    DYVal local_0x108, local_0x188, local_0x48, local_0x70, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v2, v3, v8;
    double d0 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg1) goto label_0x2852b8;
    *arg1 = 0;

label_0x2852b8: ;
    if (!arg0) goto label_0x28566c;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x285628;
    if (!600) goto label_0x285628;
    r5 = DYMsg(r3, @selector(lastObject));
    r6 = DYMsg(r3, @selector(removeLastObject));
    r7 = DYMsg(r5, @selector(isHidden));
    if ((r7 & 1)) goto label_0x285370;
    r8 = DYMsg(r5, @selector(alpha));
    if (d0 > 0.02) goto label_0x285370;
    r9 = DYCallSDK(objc_getAssociatedObject, r5, "dy778.audience.overlay", arg0);
    if (!r9) goto label_0x28537c;

label_0x285370: ;
    goto label_0x285320;

label_0x28537c: ;
    if (!(0 & 1)) goto label_0x28538c;
    goto label_0x285460;

label_0x28538c: ;
    r10 = DYMsg(@[@"url", @"bdx_URL"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x188, 16);
    if (!r10) goto label_0x28545c;

label_0x2853bc: ;
    if ((*DYVal(v8)) == (*&local_0xc0)) goto label_0x2853d4;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"url", @"bdx_URL"]);

label_0x2853d4: ;
    r12 = hook_or_fn_0x285f1c(r5, v8[0]);
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13);
    if ((r14 & 1)) goto label_0x285420;
    r15 = hook_or_fn_0x285f1c(r12, @"absoluteString");

label_0x285420: ;
    r16 = hook_or_fn_0x286560();
    if ((r14 & 1)) goto label_0x285430;

label_0x285430: ;
    if ((0 + 1) < r10) goto label_0x2853c0;
    r17 = DYMsg(@[@"url", @"bdx_URL"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x188, 16);
    if (r17) goto label_0x2853bc;
    goto label_0x285460;

label_0x28545c: ;
    r18 = DYCallSDK(objc_opt_isKindOfClass, r5, DYCallSDK(NSClassFromString, @"BDXLynxSwiperCollectionView"));
    if (!(r18 & 1)) goto label_0x2854c8;
    r19 = hook_or_fn_0x285d9c(r5, (0 + 1));
    if (!r19) goto label_0x285370;
    r20 = DYMsg(r5, @selector(bounds));
    r21 = DYMsg((0 + 1), @selector(bounds));
    if (d8 < (d2 * d9)) goto label_0x285370;
    r22 = DYMsg(r5, @selector(bounds));
    if (d3 < 120) goto label_0x285370;
    if (!0) goto label_0x2855f8;
    goto label_0x285600;
    r23 = DYCallSDK(objc_opt_isKindOfClass, r5, DYCallSDK(NSClassFromString, @"LynxListContainerView"));
    if (!(r23 & 1)) goto label_0x2854e4;
    goto label_0x285370;

label_0x2854e4: ;
    r24 = DYMsg(r5, @selector(subviews));
    r25 = DYMsg(r14, @selector(addObjectsFromArray:), r24);
    r26 = hook_or_fn_0x2867f8(r5, r24);
    r27 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r28 = DYMsg(r26, @selector(stringByTrimmingCharactersInSet:), r27);
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x285564;
    r30 = hook_or_fn_0x285d9c(r5, (0 + 1), r27);
    if (!r30) goto label_0x285564;
    r31 = DYMsg(r2, @selector(count));
    if (r31 > 0x5f) goto label_0x285564;
    r32 = DYMsg(r2, @selector(addObject:), r5);
    r33 = DYMsg(r28, @selector(length));
    if (!r33) goto label_0x285620;
    r34 = hook_or_fn_0x285d9c(r5, (0 + 1), r5);
    if (!r34) goto label_0x285620;
    r35 = DYMsg(r28, @selector(isEqual:), @"在线观众");
    if (!(r35 & 1)) goto label_0x28559c;
    goto label_0x285620;
    r36 = hook_or_fn_0x2869d8(r28, 0, @"在线观众");
    if (!r36) goto label_0x2855ec;
    r37 = DYMsg(r1, @selector(objectForKeyedSubscript:), r36);
    if (!r37) goto label_0x2855e0;
    r38 = DYMsg(r5, @selector(bounds));
    r39 = DYMsg(r37, @selector(bounds));
    if (d8 <= d2) goto label_0x2855e8;

label_0x2855e0: ;
    r40 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r5, r36);
    goto label_0x285620;
    r41 = hook_or_fn_0x286614(r5, 0, r5, r36);
    if (!r41) goto label_0x285620;
    r42 = DYMsg(r14, @selector(addObject:), r41);
    goto label_0x285370;

label_0x285628: ;
    if (!arg1) goto label_0x28563c;
    *arg1 = 1;

label_0x28563c: ;
    if (!r5) goto label_0x285684;
    r43 = hook_or_fn_0x286614(r5, &local_0xb8);
    goto label_0x285688;

label_0x28566c: ;
    r44 = hook_or_fn_0x286544(0);
    goto label_0x2856c8;

label_0x285684: ;
    r45 = DYMsg(r14, @selector(count));
    if (r45) goto label_0x2856a0;
    if (!(1 & 1)) goto label_0x2856a0;
    if (!(1 & 1)) goto label_0x2856e8;

label_0x2856a0: ;
    r46 = hook_or_fn_0x286544(0);
    if (stack_chk_guard != v8) goto label_0x285d74;
    return 0;

label_0x2856e8: ;
    r47 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"贡献榜");
    if (!r47) goto label_0x285830;
    r48 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x108, 16);
    if (!r48) goto label_0x285950;

label_0x285734: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x285744;
    r49 = DYCallSDK(objc_enumerationMutation, r1);

label_0x285744: ;
    r50 = DYMsg(r1, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r50) goto label_0x28580c;

label_0x285768: ;
    if (0 > 2) goto label_0x28580c;
    r51 = hook_or_fn_0x2867f8(r50);
    r52 = hook_or_fn_0x2869d8(r51, &local_0x48);
    if ((0 & 1)) goto label_0x2857f4;
    r53 = DYMsg(r50, @selector(accessibilityTraits));
    if (0 != 2) goto label_0x2857f4;
    r54 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r50, r54);
    if (!(r55 & 1)) goto label_0x2857d0;
    r56 = DYMsg(r50, @selector(isSelected));
    if (r56) goto label_0x2857f4;

label_0x2857d0: ;
    r57 = DYMsg(r50, @selector(superview));
    if (r57) goto label_0x285768;
    goto label_0x28580c;

label_0x2857f4: ;
    if (!0) goto label_0x285800;
    r58 = DYMsg(0, @selector(isEqual:), v8[0]);
    if (!r58) goto label_0x285924;

label_0x28580c: ;
    if ((0 + 1) < r48) goto label_0x285738;
    r59 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x108, 16);
    if (r59) goto label_0x285734;
    goto label_0x285954;

label_0x285830: ;
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x2856a0;
    r60 = DYMsg(r1, @selector(count));
    if (r60) goto label_0x2856a0;
    if (!r57) goto label_0x2856a0;
    if (9223372036854775807) goto label_0x2856a0;
    r61 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r57);
    r62 = DYMsg(r61, @selector(count));
    if (!r62) goto label_0x2859f8;
    if (!-300) goto label_0x2859f8;
    r63 = DYMsg(r61, @selector(lastObject));
    r64 = DYMsg(r61, @selector(removeLastObject));
    r65 = hook_or_fn_0x285d9c(r63, r57, r57);
    if (!r65) goto label_0x28590c;
    r66 = DYCallSDK(objc_opt_isKindOfClass, r63, DYCallSDK(NSClassFromString, @"LynxListContainerView"), r57);
    if (!(r66 & 1)) goto label_0x2858f0;
    if (0) goto label_0x285cf0;
    r67 = DYMsg(r63, @selector(bounds));
    r68 = DYMsg(r57, @selector(bounds));
    if (d8 < (d2 * 0.9)) goto label_0x2858e8;
    r69 = DYMsg(r63, @selector(bounds));
    if (d3 >= 120) goto label_0x285918;

label_0x2858e8: ;
    goto label_0x28590c;

label_0x2858f0: ;
    r70 = DYMsg(r63, @selector(subviews));
    r71 = DYMsg(r61, @selector(addObjectsFromArray:), r70);
    goto label_0x285880;
    goto label_0x28590c;

label_0x285924: ;
    r72 = hook_or_fn_0x286544(0);
    goto label_0x285cc0;

label_0x285950: ;
    r73 = DYMsg(r1, @selector(keysSortedByValueUsingComparator:), &local_0x48);
    r74 = DYMsg(0, @selector(length));
    if (!r74) goto label_0x2859ac;
    r75 = DYMsg(0, @selector(isEqual:), @"贡献榜");
    if (!(r75 & 1)) goto label_0x285a10;

label_0x2859ac: ;
    if (!r5) goto label_0x285a98;
    r76 = DYMsg(r5, @selector(isDragging));
    if ((r76 & 1)) goto label_0x285ca4;
    r77 = DYMsg(r5, @selector(isDecelerating));
    if ((r77 & 1)) goto label_0x285ca4;
    r78 = hook_or_fn_0x285f1c(r5, @"duringCustomScroll");
    r79 = DYMsg(r78, @selector(boolValue));
    if (!r79) goto label_0x285a54;
    goto label_0x285ca0;

label_0x2859f8: ;
    if (!0) goto label_0x285a30;
    r80 = DYMsg(r73, @selector(count));
    if (!r80) goto label_0x285a38;
    goto label_0x285d10;

label_0x285a10: ;
    r81 = hook_or_fn_0x286544(0);

label_0x285a28: ;
    goto label_0x285cb8;

label_0x285a30: ;
    goto label_0x285d0c;

label_0x285a38: ;
    r82 = hook_or_fn_0x286544(r57);
    goto label_0x285d10;

label_0x285a54: ;
    r83 = DYMsg(r5, @selector(superview));
    r84 = hook_or_fn_0x285f1c(r83, @"isScrolling");
    r85 = DYMsg(r84, @selector(boolValue));
    if (r85) goto label_0x285ca4;

label_0x285a98: ;
    if (!0) goto label_0x285adc;
    r86 = DYMsg(0, @selector(length));
    if (!r86) goto label_0x285c94;
    r87 = DYMsg(0, @selector(isEqual:), @"贡献榜");
    if (!(r87 & 1)) goto label_0x285ca4;
    r88 = hook_or_fn_0x286544(0, @"贡献榜");
    goto label_0x285cb8;
    r89 = DYMsg(0, @selector(isEqual:), @"贡献榜");
    if (!(r89 & 1)) goto label_0x285ca4;
    r90 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), (0 + 1));

label_0x285b1c: ;
    r91 = DYMsg(r90, @selector(count));
    if (!r91) goto label_0x285cd0;
    if (!600) goto label_0x285cd0;
    r92 = DYMsg(r90, @selector(lastObject));
    r93 = DYMsg(r90, @selector(removeLastObject));
    r94 = DYMsg(r92, @selector(isHidden));
    if ((r94 & 1)) goto label_0x285b20;
    r95 = DYMsg(r92, @selector(alpha));
    if (d0 > d12) goto label_0x285b20;
    r96 = DYCallSDK(objc_opt_isKindOfClass, r92, DYCallSDK(NSClassFromString, @"LynxListContainerView"));
    if (!(r96 & 1)) goto label_0x285b70;
    r97 = hook_or_fn_0x285d9c(r92, DYCallSDK(NSClassFromString, @"LynxListContainerView"));
    r98 = DYCallSDK(objc_opt_isKindOfClass, r92, DYCallSDK(NSClassFromString, @"LynxListContainerView"));
    if (!(r98 & 1)) goto label_0x285c64;
    r99 = hook_or_fn_0x285d9c(r92, DYCallSDK(NSClassFromString, @"LynxListContainerView"));
    if (!r99) goto label_0x285c64;
    r100 = DYMsg(r92, @selector(bounds));
    r101 = DYMsg(r92, @selector(convertRect:toView:), v2, v3);
    r102 = DYMsg(r92, @selector(superview));
    if (!r102) goto label_0x285c18;

label_0x285bb4: ;
    r103 = DYMsg(r102, @selector(clipsToBounds));
    if (r102 == v8) goto label_0x285bd4;
    if (r103) goto label_0x285bd4;
    goto label_0x285bf4;
    r104 = DYMsg(r102, @selector(bounds));
    r105 = DYMsg(r102, @selector(convertRect:toView:), 9223372036854775807, v3);
    r106 = DYCallSDK(CGRectIntersection, r105, 9223372036854775807);

label_0x285bf4: ;
    if (r102 == 9223372036854775807) goto label_0x285c18;
    r107 = DYMsg(r102, @selector(superview));
    if (r107) goto label_0x285bb4;
    r108 = DYMsg(r107, @selector(bounds));
    if (d9 < (d2 * d13)) goto label_0x285c64;
    r109 = DYMsg(r92, @selector(bounds));
    r110 = DYMsg(r92, @selector(convertRect:toView:), r107, v3);
    r111 = DYCallSDK(CGRectGetMidX, r110, r107);
    r112 = DYMsg(r107, @selector(bounds));
    r113 = DYCallSDK(CGRectGetMidX, r112, r107);
    if (120 <= d14) goto label_0x285c84;

label_0x285c64: ;
    r114 = DYMsg(r92, @selector(subviews));
    r115 = DYMsg(r90, @selector(addObjectsFromArray:), r114);
    goto label_0x285b20;

label_0x285c84: ;
    if (0) goto label_0x285d78;
    goto label_0x285b1c;

label_0x285c94: ;
    if (!r114) goto label_0x285d24;

label_0x285ca0: ;

label_0x285ca4: ;
    r116 = hook_or_fn_0x286544(0);

label_0x285cc0: ;
    goto label_0x2856b4;
    r117 = DYMsg(r90, @selector(count));
    if (!r117) goto label_0x285d4c;
    r118 = hook_or_fn_0x286544(0);
    goto label_0x285d60;

label_0x285cf0: ;
    r119 = hook_or_fn_0x286544(0);

label_0x285d0c: ;
    if (0) goto label_0x2856a0;
    goto label_0x2856b4;

label_0x285d24: ;
    r120 = DYMsg(r73, @selector(firstObject));
    r121 = DYMsg(r120, @selector(isEqual:), @"贡献榜");
    goto label_0x285ab8;

label_0x285d4c: ;
    r122 = hook_or_fn_0x286544(r121);

label_0x285d60: ;

label_0x285d64: ;
    goto label_0x285a28;

label_0x285d74: ;

label_0x285d78: ;
    r123 = hook_or_fn_0x286544(0);
    goto label_0x285d64;

label_0x285320: ;
label_0x2853c0: ;
label_0x285460: ;
label_0x2854c8: ;
label_0x285564: ;
label_0x28559c: ;
label_0x2855e8: ;
label_0x2855ec: ;
label_0x2855f8: ;
label_0x285600: ;
label_0x285620: ;
label_0x285688: ;
label_0x2856b4: ;
label_0x2856c8: ;
label_0x285738: ;
label_0x285800: ;
label_0x285880: ;
label_0x28590c: ;
label_0x285918: ;
label_0x285954: ;
label_0x285ab8: ;
label_0x285adc: ;
label_0x285b20: ;
label_0x285b70: ;
label_0x285bd4: ;
label_0x285c18: ;
label_0x285cb8: ;
label_0x285cd0: ;
label_0x285d10: ;
    return (DYVal)DYVal();
}

// [0x285d9c..0x285f1c] // Refs: UIWindow
DYVal hook_or_fn_0x285d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x285dd8;
    goto label_0x285dec;

label_0x285dd8: ;
    r3 = DYMsg(arg1, @selector(window));

label_0x285dec: ;
    r4 = DYMsg(arg0, @selector(window));
    if (!r4) goto label_0x285e44;
    r5 = DYMsg(arg0, @selector(window));
    if (r5 != r3) goto label_0x285e38;
    r6 = DYMsg(arg0, @selector(isHidden));
    if ((r6 & 1)) goto label_0x285e38;
    r7 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.02) goto label_0x285e5c;

label_0x285e40: ;
    return 0;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYCallSDK(CGRectIsEmpty, r8);
    if ((r9 & 1)) goto label_0x285e40;
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYMsg(arg0, @selector(convertRect:toView:), arg1, v3);
    r12 = DYMsg(arg0, @selector(superview));
    if (!r12) goto label_0x285f00;
    r13 = DYMsg(r12, @selector(isHidden));
    if ((r13 & 1)) goto label_0x285e3c;
    r14 = DYMsg(r12, @selector(alpha));
    if (d0 > d12) goto label_0x285e3c;
    r15 = DYMsg(r12, @selector(clipsToBounds));
    if (r12 == arg1) goto label_0x285eb8;
    if (!r15) goto label_0x285ed0;
    r16 = DYMsg(r12, @selector(bounds));
    r17 = DYMsg(r12, @selector(convertRect:toView:), arg1, v3);
    r18 = DYCallSDK(CGRectIntersection, r17, arg1);
    r19 = DYCallSDK(CGRectIsEmpty, r18, arg1);
    if ((r19 & 1)) goto label_0x285e3c;
    if (r12 == arg1) goto label_0x285f00;
    r20 = DYMsg(r12, @selector(superview));
    if (r20) goto label_0x285e94;
    goto label_0x285e44;

label_0x285e38: ;
label_0x285e3c: ;
label_0x285e44: ;
label_0x285e5c: ;
label_0x285e94: ;
label_0x285eb8: ;
label_0x285ed0: ;
label_0x285f00: ;
    return (DYVal)DYVal();
}

// [0x285f1c..0x285f70]
DYVal hook_or_fn_0x285f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x285f58;
    r3 = hook_or_fn_0x2f751c(arg0, arg1, arg2, arg3);
    goto label_0x285f5c;

label_0x285f58: ;
    return 0;

label_0x285f5c: ;
    return (DYVal)DYVal();
}

// [0x285f70..0x2862ac] // Refs: NSMutableArray, NSNumber
DYVal hook_or_fn_0x285f70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v2, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r2) goto label_0x286284;

label_0x285fd4: ;

label_0x285fd8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x285fe8;
    r3 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x285fe8: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r5 = hook_or_fn_0x2a1c1c(r4, @"uid");
    if (!r5) goto label_0x286260;
    r6 = DYMsg(v8[0], @selector(mutableCopy));
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"hidden");
    r8 = DYMsg(r7, @selector(boolValue));
    if (!(r8 & 1)) goto label_0x286044;
    goto label_0x2860c4;
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), r5);
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"hidden");
    r11 = DYMsg(r10, @selector(boolValue));
    if (!(r11 & 1)) goto label_0x286078;
    goto label_0x2860b4;
    r12 = DYMsg(arg2, @selector(objectForKeyedSubscript:), r5);
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), 1);
    r14 = DYMsg(r13, @selector(boolValue));
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r14);
    r16 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r15, @"hidden");
    if (!(r14 & 1)) goto label_0x2860f4;
    goto label_0x286138;
    r17 = DYMsg(arg2, @selector(objectForKeyedSubscript:), r5);
    r18 = DYMsg(arg2, @selector(objectForKeyedSubscript:), r5);
    r19 = hook_or_fn_0x2862ac(0, r17, r18, @"hidden");

label_0x286138: ;
    r20 = hook_or_fn_0x2864c0(r19);
    r21 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r20, @"contribution");
    if (@"contribution" != 1) goto label_0x286198;
    r22 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"contribution");
    r23 = DYMsg(r22, @selector(length));
    goto label_0x28619c;

label_0x286198: ;

label_0x28619c: ;
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    r25 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r24, @"pending");
    if (!@"contribution") goto label_0x2861c8;

label_0x2861c8: ;
    r26 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"source");
    r27 = hook_or_fn_0x2a18cc(r26, @"source");
    r28 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r27, @"source");
    r29 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"source");
    r30 = DYMsg(r29, @selector(isEqual:), @"pk_contribution");
    r31 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), ((r30 != 0) ? DYVal(@"本场PK" ) : DYVal(@"房间贡献")), @"sourceLabel");
    r32 = DYMsg(r1, @selector(addObject:), r6);
    if ((0 + 1) < r2) goto label_0x285fd8;
    r33 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r33) goto label_0x285fd4;
    if (stack_chk_guard != r2) goto label_0x2862a8;
    return r1;

label_0x2862a8: ;

label_0x286044: ;
label_0x286078: ;
label_0x2860b4: ;
label_0x2860c4: ;
label_0x2860f4: ;
label_0x286260: ;
label_0x286284: ;
    return (DYVal)DYVal();
}

// [0x2862ac..0x2864c0] // Refs: NSArray
DYVal hook_or_fn_0x2862ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x30, local_0x70, local_0xb8;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 3);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf8), 16);
    if (!r2) goto label_0x286414;

label_0x28634c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28635c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x28635c: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"source");
    r5 = hook_or_fn_0x2a18cc(r4, @"source");
    r6 = DYMsg(r5, @selector(isEqual:), @"room_contribution");
    if (!r6) goto label_0x2863f0;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"score");
    r8 = hook_or_fn_0x2a19ac(r7, @"score");
    r9 = DYMsg(r8, @selector(length));
    if (r9) goto label_0x286488;
    goto label_0x2863f8;
    if ((0 + 1) < r2) goto label_0x286350;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf8), 16);
    if (r10) goto label_0x28634c;

label_0x286414: ;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (!r11) goto label_0x286480;

label_0x286434: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x286444;
    r12 = DYCallSDK(objc_enumerationMutation, r1);

label_0x286444: ;
    r13 = hook_or_fn_0x2864c0(v8[0]);
    r14 = DYMsg(r13, @selector(length));
    if (r14) goto label_0x286488;
    if ((0 + 1) < r11) goto label_0x286438;
    r15 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (r15) goto label_0x286434;

label_0x286480: ;
    goto label_0x28648c;

label_0x28648c: ;
    if (stack_chk_guard != v8) goto label_0x2864bc;
    return 0;

label_0x2864bc: ;

label_0x286350: ;
label_0x2863f0: ;
label_0x2863f8: ;
label_0x286438: ;
label_0x286488: ;
    return (DYVal)DYVal();
}

// [0x2864c0..0x286544]
DYVal hook_or_fn_0x2864c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"source");
    r2 = DYMsg(r1, @selector(isEqual:), @"pk_contribution");
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"score");
    if (!(r2 & 1)) goto label_0x286524;
    r4 = hook_or_fn_0x2a1ab4(r3, arg1, @"score", arg3);
    goto label_0x286530;

label_0x286524: ;
    r5 = hook_or_fn_0x2a19ac();
    return r5;

label_0x286530: ;
    return (DYVal)DYVal();
}

// [0x286544..0x286560]
DYVal hook_or_fn_0x286544(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x286560..0x286614] // Refs: NSString
DYVal hook_or_fn_0x286560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x286600;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 > 0x10000) goto label_0x286600;
    if (!4) goto label_0x286600;
    r4 = DYMsg(arg0, @selector(containsString:), @"/audience_list_opt/");
    if ((r4 & 1)) goto label_0x2865f4;
    r5 = DYMsg(arg0, @selector(containsString:), @"/audience_list_rl3/");
    if ((r5 & 1)) goto label_0x2865f4;
    r6 = DYMsg(arg0, @selector(stringByRemovingPercentEncoding));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2865fc;
    r8 = DYMsg(r6, @selector(isEqual:), arg0);
    if (r8) goto label_0x2865fc;
    if (!(4 - 1)) goto label_0x286600;
    goto label_0x2865a8;

label_0x2865f4: ;
    goto label_0x286604;

label_0x286600: ;
    return 0;

label_0x2865a8: ;
label_0x2865fc: ;
label_0x286604: ;
    return (DYVal)DYVal();
}

// [0x286614..0x2867f8] // Refs: UICollectionViewCell
DYVal hook_or_fn_0x286614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2, v3;
    double d11 = 0.0, d2 = 0.0;
    r1 = DYMsg(arg0, @selector(isDragging));
    if ((r1 & 1)) goto label_0x28663c;
    r2 = DYMsg(arg0, @selector(isDecelerating));
    if (!(r2 & 1)) goto label_0x28665c;

label_0x28663c: ;
    return 0;

label_0x28665c: ;
    r3 = hook_or_fn_0x285f1c(arg0, @"duringCustomScroll");
    r4 = DYMsg(r3, @selector(boolValue));
    if (!(r4 & 1)) goto label_0x286684;
    goto label_0x2867d8;

label_0x286684: ;
    r5 = DYMsg(arg0, @selector(superview));
    r6 = hook_or_fn_0x285f1c(r5, @"isScrolling");
    r7 = DYMsg(r6, @selector(boolValue));
    if ((r7 & 1)) goto label_0x28663c;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYCallSDK(CGRectGetMidX, r8, @"isScrolling");
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYCallSDK(CGRectGetMidY, r10, @"isScrolling");
    r12 = DYMsg(arg0, @selector(indexPathForItemAtPoint:), v2);
    if (!r12) goto label_0x286708;
    r13 = DYMsg(arg0, @selector(cellForItemAtIndexPath:), r12);
    if (!r13) goto label_0x286708;
    goto label_0x286780;

label_0x286708: ;
    r14 = DYMsg(arg0, @selector(superview));
    r15 = hook_or_fn_0x285f1c(r14, @"curIndexCell");
    r16 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x286778;
    r18 = DYMsg(r15, @selector(isDescendantOfView:), arg0);
    if (!r18) goto label_0x286778;
    r19 = DYMsg(arg0, @selector(indexPathForCell:), r15);
    goto label_0x28677c;

label_0x286778: ;

label_0x286780: ;
    if (!0) goto label_0x2867d4;
    if (!r19) goto label_0x2867d4;
    r20 = hook_or_fn_0x285d9c(0, arg0);
    if (!r20) goto label_0x2867d0;
    r21 = DYMsg(0, @selector(bounds));
    r22 = DYMsg(0, @selector(convertRect:toView:), arg0, v3);
    r23 = DYMsg(arg0, @selector(bounds));
    if (d11 > (d2 * 0.9)) goto label_0x2867d0;
    r24 = DYCallSDK(CGRectGetMidX, r23, arg0, arg0);
    if ((d2 * 0.9) <= 2) goto label_0x2867e0;

label_0x2867d0: ;
    goto label_0x286640;

label_0x2867e0: ;
    if (!arg1) goto label_0x2867ec;
    r25 = DYMsg(r19, @selector(item));
    *arg1 = r25;
    goto label_0x2867d4;

label_0x286640: ;
label_0x28677c: ;
label_0x2867d4: ;
label_0x2867d8: ;
label_0x2867ec: ;
    return (DYVal)DYVal();
}

// [0x2867f8..0x2869d8] // Refs: NSAttributedString, NSString
DYVal hook_or_fn_0x2867f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal cond;
    r1 = hook_or_fn_0x285f1c(arg0, @"text", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x286850;
    r4 = DYMsg(r1, @selector(length));
    if (!r4) goto label_0x286850;
    goto label_0x2869c4;

label_0x286850: ;
    r5 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r1, r5);
    if (!(r6 & 1)) goto label_0x286888;
    r7 = DYMsg(r1, @selector(length));
    if (!r7) goto label_0x286888;
    r8 = DYMsg(r1, @selector(string));
    goto label_0x2869c4;

label_0x286888: ;
    r9 = hook_or_fn_0x285f1c(arg0, @"textRenderer");
    r10 = hook_or_fn_0x285f1c(r9, @"attrStr");
    if (r10) goto label_0x2868e0;
    r11 = hook_or_fn_0x285f1c(r9, @"textStorage");
    if (r10) goto label_0x2868f0;
    r12 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x286920;
    r14 = DYMsg(r11, @selector(length));
    if (!r14) goto label_0x286920;
    r15 = DYMsg(r11, @selector(string));
    goto label_0x28694c;

label_0x286920: ;
    r16 = DYMsg(arg0, @selector(accessibilityLabel));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x286954;
    r18 = DYMsg(arg0, @selector(accessibilityLabel));

label_0x28694c: ;
    goto label_0x2869c0;

label_0x286954: ;
    r19 = hook_or_fn_0x285f1c(arg0, @"accessibilityValue");
    r20 = DYMsg(objc_getClass("NSString"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x28698c;
    r22 = DYMsg(r19, @selector(length));
    if (!r22) goto label_0x28698c;
    goto label_0x2869b8;

label_0x28698c: ;
    r23 = hook_or_fn_0x285f1c(arg0, @"accessibilityHint");
    r24 = DYMsg(objc_getClass("NSString"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24);
    return ((cond != 0) ? DYVal(r23 ) : DYVal(0));

label_0x2868e0: ;
label_0x2868f0: ;
label_0x2869b8: ;
label_0x2869c0: ;
label_0x2869c4: ;
    return (DYVal)DYVal();
}

// [0x2869d8..0x286bec] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x2869d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg1) goto label_0x2869fc;
    *arg1 = 0;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x286a8c;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(@[@"已选中,", @"已选中，"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r5) goto label_0x286a84;

label_0x286a4c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x286a5c;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"已选中,", @"已选中，"]);
    r7 = DYMsg(r4, @selector(hasPrefix:), (*DYVal(v8))[0]);
    if (r7) goto label_0x286a94;
    if ((0 + 1) < r5) goto label_0x286a50;
    r8 = DYMsg(@[@"已选中,", @"已选中，"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r8) goto label_0x286a4c;

label_0x286a84: ;
    goto label_0x286ae0;

label_0x286a8c: ;
    goto label_0x286bd0;
    r9 = DYMsg((*DYVal(v8))[0], @selector(length));
    r10 = DYMsg(r4, @selector(substringFromIndex:), r9);
    r11 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceCharacterSet));
    r12 = DYMsg(r10, @selector(stringByTrimmingCharactersInSet:), r11);
    if (!arg1) goto label_0x286ae0;
    *arg1 = 1;
    r13 = DYMsg(@[@"贡献榜", @"高等级", @"千钻贡献", @"星守护"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r13) goto label_0x286bb4;

label_0x286b04: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x286b14;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"贡献榜", @"高等级", @"千钻贡献", @"星守护"]);

label_0x286b14: ;
    r15 = DYMsg(r12, @selector(isEqual:), v8[0]);
    if (r15) goto label_0x286bbc;
    r16 = DYMsg(r12, @selector(hasPrefix:), v8[0]);
    if (!r16) goto label_0x286b9c;
    r17 = DYMsg(v8[0], @selector(length));
    r18 = DYMsg(r12, @selector(substringFromIndex:), r17);
    r19 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceCharacterSet));
    r20 = DYMsg(r18, @selector(stringByTrimmingCharactersInSet:), r19);
    r21 = DYMsg(r20, @selector(hasPrefix:), @"(");
    if ((r21 & 1)) goto label_0x286bc4;
    r22 = DYMsg(r20, @selector(hasPrefix:), @"（");
    if ((r22 & 1)) goto label_0x286bc4;
    if ((0 + 1) < r13) goto label_0x286b08;
    r23 = DYMsg(@[@"贡献榜", @"高等级", @"千钻贡献", @"星守护"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r23) goto label_0x286b04;

label_0x286bb4: ;
    goto label_0x286bcc;
    goto label_0x286bcc;
    if (stack_chk_guard != v8) goto label_0x286be8;
    return 0;

label_0x286be8: ;

label_0x2869fc: ;
label_0x286a50: ;
label_0x286a5c: ;
label_0x286a94: ;
label_0x286ae0: ;
label_0x286b08: ;
label_0x286b9c: ;
label_0x286bbc: ;
label_0x286bc4: ;
label_0x286bcc: ;
label_0x286bd0: ;
    return (DYVal)DYVal();
}

// [0x286bec..0x286c60]
DYVal hook_or_fn_0x286bec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(bounds));
    r2 = DYMsg(arg1, @selector(convertRect:toView:), arg0[0x20], v30);
    r3 = DYCallSDK(CGRectGetMidX, arg1, arg1, arg0[0x20], v30);
    r4 = DYMsg(arg2, @selector(bounds));
    r5 = DYMsg(arg2, @selector(convertRect:toView:), arg0[0x20], v30);
    r6 = DYCallSDK(CGRectGetMidX, arg2, arg1, arg0[0x20], v30);
    return ((d8 <= d0) ? (d8 > d0) : 0);
}

// [0x286c60..0x286c9c]
DYVal hook_or_fn_0x286c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(openProfileRow:from:), arg1, *(arg0 + 0x28));
    return *(arg0 + 0x20);
}

// [0x286c9c..0x286cfc] // Refs: NSProcessInfo
DYVal hook_or_fn_0x286c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r2 = DYMsg(r1, @selector(systemUptime));
    r3 = DYMsg(*(arg0 + 0x20), @selector(setLoadingDeadline:), arg2);
    r4 = DYMsg(*(arg0 + 0x20), @selector(refreshScores));
    return *(arg0 + 0x20);
}

// [0x286cfc..0x286d20]
DYVal hook_or_fn_0x286cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(loadMoreScores));
    return *(arg0 + 0x20);
}

// [0x286d20..0x286e0c] // Refs: NSProcessInfo
DYVal hook_or_fn_0x286d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(*(arg0 + 0x20), @selector(prefersOriginal));
    r2 = DYMsg(*(arg0 + 0x20), @selector(setPrefersOriginal:), arg2);
    r3 = DYMsg(*(arg0 + 0x20), @selector(prefersOriginal));
    if (!(r3 & 1)) goto label_0x286d68;
    goto label_0x286d70;
    r4 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", arg1, arg2, arg3);
    r5 = DYMsg(*(arg0 + 0x20), @selector(setPrefersLocal:), 0);
    r6 = DYMsg(*(arg0 + 0x20), @selector(clearRows));
    r7 = DYMsg(*(arg0 + 0x20), @selector(prefersOriginal));
    if ((r7 & 1)) goto label_0x286df4;
    r8 = DYMsg(*(arg0 + 0x20), @selector(prefersLocal));
    if ((r8 & 1)) goto label_0x286df8;
    r9 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r10 = DYMsg(r9, @selector(systemUptime));
    r11 = DYMsg(*(arg0 + 0x20), @selector(setLoadingDeadline:), 0);
    r12 = DYMsg(*(arg0 + 0x20), @selector(refreshScores));
    r13 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);

label_0x286d68: ;
label_0x286d70: ;
label_0x286df4: ;
label_0x286df8: ;
    return (DYVal)DYVal();
}

// [0x286e0c..0x286ee8] // Refs: NSProcessInfo
DYVal hook_or_fn_0x286e0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", arg1, arg2, arg3);
    if (!r1) goto label_0x286ee0;
    r2 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", arg1, arg2, arg3);
    if (!r2) goto label_0x286ee0;
    r3 = DYMsg(*(arg0 + 0x20), @selector(prefersLocal));
    r4 = DYMsg(*(arg0 + 0x20), @selector(setPrefersLocal:), arg2);
    r5 = DYMsg(*(arg0 + 0x20), @selector(setPrefersOriginal:), 0);
    r6 = DYMsg(*(arg0 + 0x20), @selector(clearRows));
    r7 = DYMsg(*(arg0 + 0x20), @selector(prefersLocal));
    if ((r7 & 1)) goto label_0x286ecc;
    r8 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r9 = DYMsg(r8, @selector(systemUptime));
    r10 = DYMsg(*(arg0 + 0x20), @selector(setLoadingDeadline:), 0);
    r11 = DYMsg(*(arg0 + 0x20), @selector(refreshScores));
    r12 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);

label_0x286ee0: ;
    return v0;

label_0x286ecc: ;
    return (DYVal)DYVal();
}

// [0x286ee8..0x286f1c]
DYVal hook_or_fn_0x286ee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(fallback));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    return *(arg0 + 0x20);
}

// [0x286f1c..0x286ffc] // Refs: UIApplication
DYVal hook_or_fn_0x286f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x38), 0x88be65, arg2, arg3);
    if (!r1) goto label_0x286f60;
    if (r1 != *(arg0 + 0x40)) goto label_0x286fe8;

label_0x286f60: ;
    if (!arg0[0x20]) goto label_0x286fe8;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (r3) goto label_0x286fe8;
    r4 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if (!r4) goto label_0x286fe8;
    r5 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues");
    if (!r5) goto label_0x286fe8;
    if (arg0[0x48] != g_data_0x88e660) goto label_0x286fe8;
    r6 = hook_or_fn_0x191df0(r5);
    r7 = DYMsg(arg0[0x28], @selector(isEqual:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    if (!r7) goto label_0x286fe8;
    r8 = hook_or_fn_0x279b04(arg0[0x20], arg0[0x30], ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    goto label_0x286fec;

label_0x286fe8: ;
    return 0;

label_0x286fec: ;
    return (DYVal)DYVal();
}

// [0x286ffc..0x287050]
DYVal hook_or_fn_0x286ffc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setOpeningProfile:), 0);
    if (!arg1) goto label_0x287030;
    r2 = DYMsg(*(arg0 + 0x20), @selector(stop));
    goto label_0x287044;
    r3 = DYMsg(*(*(arg0 + 0x20) + 0x28), @selector(showProfileMessage:), @"主页未打开，请刷新榜单后重试");

label_0x287044: ;
    return *(*(arg0 + 0x20) + 0x28);

label_0x287030: ;
    return (DYVal)DYVal();
}

// [0x287050..0x28750c] // Refs: NSDictionary, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x287050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x110, local_0x150, local_0x1d0, local_0x1d8, local_0x1e0, local_0x260, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8, v9;
    if (!arg0) goto label_0x2874b0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r4 = DYMsg(r1, @selector(count));
    if (!r4) goto label_0x287298;
    if (!120) goto label_0x287298;
    r5 = DYMsg(r1, @selector(lastObject));
    r6 = DYMsg(r1, @selector(removeLastObject));
    r7 = DYMsg(r3, @selector(containsObject:), r5);
    if ((r7 & 1)) goto label_0x28728c;
    r8 = DYMsg(r3, @selector(addObject:), r5);
    r9 = DYMsg(@[@"dataset", @"lynxProps"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x260, 16);
    if (!r9) goto label_0x287248;

label_0x287138: ;

label_0x28713c: ;
    if ((*DYVal(v8)) == v9) goto label_0x287154;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"dataset", @"lynxProps"]);

label_0x287154: ;
    r11 = hook_or_fn_0x285f1c(r5, v8[0]);
    r12 = hook_or_fn_0x2a1934(r11, v8[0]);
    r13 = DYMsg(r12, @selector(count));
    if (!r13) goto label_0x28721c;
    r14 = DYMsg(r2, @selector(addObject:), r12);
    r15 = DYMsg(@[@"rankInfo", @"rank_info", @"rankItem", @"item", @"data"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1e0, 16);
    if (!r15) goto label_0x28721c;

label_0x2871a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2871b8;
    r16 = DYCallSDK(objc_enumerationMutation, @[@"rankInfo", @"rank_info", @"rankItem", @"item", @"data"]);

label_0x2871b8: ;
    r17 = DYMsg(r12, @selector(objectForKeyedSubscript:), v8[0]);
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, v8[0]);
    if (!(r19 & 1)) goto label_0x287204;
    r20 = DYMsg(r12, @selector(objectForKeyedSubscript:), v8[0]);
    r21 = DYMsg(r2, @selector(addObject:), r20);
    if ((0 + 1) < r15) goto label_0x2871ac;
    r22 = DYMsg(@[@"rankInfo", @"rank_info", @"rankItem", @"item", @"data"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1e0, 16);
    if (r22) goto label_0x2871a8;
    if ((r22 + 1) < v8) goto label_0x28713c;
    r23 = DYMsg(@[@"dataset", @"lynxProps"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x260, 16);
    if (r23) goto label_0x287138;

label_0x287248: ;
    r24 = hook_or_fn_0x285f1c(r12, @"children");
    r25 = hook_or_fn_0x2a1970(r24, @"children");
    r26 = DYMsg((0 + 1), @selector(addObjectsFromArray:), r25);

label_0x28728c: ;
    goto label_0x2870dc;

label_0x287298: ;
    r27 = hook_or_fn_0x285f1c(@"itemKey");
    r28 = hook_or_fn_0x2a18cc(((r27 == 0) ? DYVal(v8 ) : DYVal(r27)), @"itemKey");
    r29 = DYMsg(@[@"uid:", @"user_id:", @"user-"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (!r29) goto label_0x287340;

label_0x287300: ;

label_0x287304: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x287314;
    r30 = DYCallSDK(objc_enumerationMutation, @[@"uid:", @"user_id:", @"user-"]);

label_0x287314: ;
    r31 = DYMsg(r28, @selector(hasPrefix:), v8[0]);
    if (r31) goto label_0x287348;
    if ((0 + 1) < r29) goto label_0x287304;
    r32 = DYMsg(@[@"uid:", @"user_id:", @"user-"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (r32) goto label_0x287300;

label_0x287340: ;
    goto label_0x287368;
    r33 = DYMsg(1, @selector(length));
    r34 = DYMsg(r28, @selector(substringFromIndex:), r33);

label_0x287368: ;
    r35 = hook_or_fn_0x2a1c1c(r34);
    if (!r35) goto label_0x2873c8;
    r36 = DYMsg(r35, @selector(isEqual:), r34);
    if (!r36) goto label_0x2873c8;
    r37 = DYMsg(arg2, @selector(objectForKeyedSubscript:), r35);
    if ((((r37 == 0) ? 0 : (0 + 1)) & 1)) goto label_0x2873c0;
    r38 = DYMsg(r35, @selector(length));
    goto label_0x2873cc;

label_0x2873c8: ;
    if (!0) goto label_0x28740c;
    r39 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1d8, &local_0x1d0, 1);
    r40 = DYMsg(r2, @selector(addObject:), r39);

label_0x28740c: ;
    r41 = DYMsg(r2, @selector(count));
    r42 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r41);
    r43 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r43) goto label_0x28749c;

label_0x28745c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x28746c;
    r44 = DYCallSDK(objc_enumerationMutation, r2);

label_0x28746c: ;
    r45 = DYMsg(v8[0], @selector(mutableCopy));
    r46 = DYMsg(r45, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"dy778_audience_placeholder");
    r47 = DYMsg(r42, @selector(addObject:), r45);
    if ((0 + 1) < r43) goto label_0x287460;
    r48 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r48) goto label_0x28745c;
    r49 = DYMsg((0 + 1), @selector(count));
    if (!r49) goto label_0x2874b8;
    goto label_0x2874cc;

label_0x2874b0: ;
    goto label_0x2874e4;

label_0x2874b8: ;
    r50 = hook_or_fn_0x2a4410(r42);
    if (stack_chk_guard != v8) goto label_0x287508;
    return r50;

label_0x287508: ;

label_0x2870dc: ;
label_0x2871ac: ;
label_0x287204: ;
label_0x28721c: ;
label_0x287348: ;
label_0x2873c0: ;
label_0x2873cc: ;
label_0x287460: ;
label_0x28749c: ;
label_0x2874cc: ;
label_0x2874e4: ;
    return (DYVal)DYVal();
}

// [0x28750c..0x287530]
DYVal hook_or_fn_0x28750c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x287530..0x2887d8] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x287530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177;
    DYVal r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193;
    DYVal tmp104;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x270, local_0x2b0, local_0x2f0, local_0x330, local_0x370, local_0x3b0, local_0x430;
    DYVal local_0x4b0, local_0x530, local_0x5b0, local_0x630, local_0x640, local_0x6c0, local_0x740, local_0x750, local_0x760, local_0x7e0, local_0x860, local_0xf0;
    DYVal stack_chk_guard, v10, v2, v29, v30, v8;
    if (!*(arg0 + 0x28)) goto label_0x28776c;
    r1 = DYMsg(*(arg0 + 0x28), @selector(stopped));
    if ((r1 & 1)) goto label_0x287760;
    r2 = DYMsg(*(arg0 + 0x28), @selector(opened));
    if (!r2) goto label_0x28775c;
    r3 = DYMsg(*(arg0 + 0x28), @selector(ticket));
    if (r3 != arg0[0x30]) goto label_0x287788;
    r4 = DYMsg(*(arg0 + 0x28), @selector(room));
    r5 = DYMsg(r4, @selector(isEqual:), arg0[0x20]);
    if (!r5) goto label_0x28776c;
    r6 = DYMsg(*(arg0 + 0x28), @selector(setInFlight:), 0);
    r7 = DYMsg(*(arg0 + 0x28), @selector(setRequestDeadline:), 0);
    r8 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    r9 = hook_or_fn_0x2a1934(r8, arg1, @"data", v30);
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"rank_type");
    if (r10) goto label_0x28765c;
    r11 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"dy778_rank_type");

label_0x28765c: ;
    r12 = hook_or_fn_0x2a19ac(r11);
    if (r10) goto label_0x287678;
    if (arg2) goto label_0x2877a0;
    r13 = hook_or_fn_0x2a4b8c(arg1, arg0[0x20]);
    if (!r13) goto label_0x2877a0;
    r14 = DYMsg(r12, @selector(length));
    if (!r14) goto label_0x2876b8;
    r15 = DYMsg(r12, @selector(isEqual:), @"30");
    if (!(r15 & 1)) goto label_0x2877a0;
    r16 = DYMsg(*(arg0 + 0x28), @selector(setAuthMissing:), 0);
    r17 = DYMsg(*(arg0 + 0x28), @selector(setReadFailed:), 0);
    r18 = DYMsg(*(arg0 + 0x28), @selector(setPageFailures:), 0);
    r19 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    r20 = hook_or_fn_0x2a1934(r19, arg0[0x20], @"data");
    r21 = hook_or_fn_0x2a3e50(arg1, arg0[0x20], @"data");
    r22 = DYMsg(*(arg0 + 0x28), @selector(scores));
    r23 = DYMsg(r22, @selector(mutableCopy));
    if (!r23) goto label_0x2877c4;
    goto label_0x2877d0;

label_0x287768: ;
    if (stack_chk_guard != v8) goto label_0x2887d4;
    return arg1;
    goto label_0x28776c;
    r24 = DYMsg(*(arg0 + 0x28), @selector(audiencePageFailed:), arg2);
    r25 = DYMsg(*(arg0 + 0x28), @selector(tick));

label_0x2877bc: ;
    goto label_0x287768;

label_0x2877c4: ;
    r26 = DYMsg(v8[0xcf8], @selector(new));
    r27 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x530, 16);
    if (!r27) goto label_0x2879ec;

label_0x28780c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x287824;
    r28 = DYCallSDK(objc_enumerationMutation, r21);

label_0x287824: ;
    r29 = DYMsg(r21, @selector(objectForKeyedSubscript:), v8[0]);
    r30 = DYMsg(r26, @selector(objectForKeyedSubscript:), v8[0]);
    r31 = DYMsg(r29, @selector(mutableCopy));
    r32 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"hidden");
    r33 = DYMsg(r32, @selector(boolValue));
    if ((r33 & 1)) goto label_0x2878d4;
    r34 = DYMsg(r30, @selector(objectForKeyedSubscript:), @"hidden");
    r35 = DYMsg(r34, @selector(boolValue));
    if ((r35 & 1)) goto label_0x2878d0;
    r36 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"score");
    r37 = hook_or_fn_0x2a19ac(r36, @"score");
    r38 = DYMsg(r37, @selector(length));
    if (!r38) goto label_0x287900;

label_0x2878d8: ;
    r39 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r31, v8[0]);
    if ((0 + 1) < r27) goto label_0x287810;
    goto label_0x2879d8;
    r40 = DYMsg(r30, @selector(objectForKeyedSubscript:), r26);
    r41 = hook_or_fn_0x2a19ac(r40, r26, v8[0]);
    r42 = DYMsg(r41, @selector(length));
    if (!r42) goto label_0x2878d8;
    r43 = DYMsg(@[@"score", @"source", @"sourceLabel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x4b0, 16);
    if (!r43) goto label_0x2878d8;

label_0x287968: ;

label_0x28796c: ;
    if ((*DYVal(v8)) == (*DYVal(r42))) goto label_0x28797c;
    r44 = DYCallSDK(objc_enumerationMutation, @[@"score", @"source", @"sourceLabel"]);

label_0x28797c: ;
    r45 = DYMsg(r30, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r45) goto label_0x2879b8;
    r46 = DYMsg(r30, @selector(objectForKeyedSubscript:), v8[0]);
    r47 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r46, v8[0]);
    if ((0 + 1) < r43) goto label_0x28796c;
    r48 = DYMsg(@[@"score", @"source", @"sourceLabel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x4b0, 16);
    if (r48) goto label_0x287968;
    goto label_0x2878d8;

label_0x2879d8: ;
    r49 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x530, 16);
    if (r49) goto label_0x28780c;
    r50 = DYMsg(*(arg0 + 0x28), @selector(pendingRows));
    r51 = DYMsg(r50, @selector(mutableCopy));
    if (!r51) goto label_0x287a28;
    goto label_0x287a34;

label_0x287a28: ;
    r52 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));

label_0x287a34: ;
    r53 = DYMsg(r52, @selector(valueForKey:), @"uid");
    r54 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), r53);
    r55 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r56 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r57 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    r58 = hook_or_fn_0x2a1934(r57, @"data");
    r59 = DYMsg(r58, @selector(objectForKeyedSubscript:), @"ranks");
    r60 = hook_or_fn_0x2a1970(r59, @"ranks");
    r61 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x6c0, 16);
    if (!r61) goto label_0x28837c;

label_0x287b28: ;

label_0x287b30: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x287b48;
    r62 = DYCallSDK(objc_enumerationMutation, r60);

label_0x287b48: ;
    r63 = hook_or_fn_0x2a1934(v8[v10]);
    r64 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"user");
    if (r64) goto label_0x287ba4;
    r65 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"simple_user");

label_0x287ba4: ;
    r66 = hook_or_fn_0x2a1934();
    if (r64) goto label_0x287bbc;
    r67 = hook_or_fn_0x2a1c74(r66);
    r68 = DYMsg(r67, @selector(mutableCopy));
    r69 = DYMsg(r68, @selector(objectForKeyedSubscript:), @"uid");
    r70 = hook_or_fn_0x2a1c1c(r69, @"uid");
    if (!r70) goto label_0x288334;
    r71 = DYMsg(r56, @selector(containsObject:), r70);
    if ((r71 & 1)) goto label_0x288334;
    r72 = DYMsg(r56, @selector(addObject:), r70);
    r73 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x630, 2);
    r74 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x640, 16);
    if (!r74) goto label_0x287d54;

label_0x287c70: ;

label_0x287c74: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x287c84;
    r75 = DYCallSDK(objc_enumerationMutation, r73);

label_0x287c84: ;
    r76 = DYMsg(@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x5b0, 16);
    if (!r76) goto label_0x287d30;

label_0x287cb8: ;

label_0x287cbc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x287cd4;
    r77 = DYCallSDK(objc_enumerationMutation, @[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"]);

label_0x287cd4: ;
    r78 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r79 = hook_or_fn_0x2a18cc(r78, v8[0]);
    r80 = DYMsg(r79, @selector(boolValue));
    if ((0 + 1) < r76) goto label_0x287cbc;
    r81 = DYMsg(@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x5b0, 16);
    if (r81) goto label_0x287cb8;
    if ((0 + 1) < r74) goto label_0x287c74;
    r82 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x640, 16);
    if (r82) goto label_0x287c70;
    goto label_0x287d58;

label_0x287d54: ;
    r83 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"rank");
    r84 = hook_or_fn_0x2a1c1c(r83, @"rank");
    if (r84) goto label_0x287dc0;
    r85 = DYMsg(r55, @selector(count));
    r86 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r85 + 1));
    r87 = DYMsg(r86, @selector(stringValue));

label_0x287dc0: ;
    r88 = DYMsg(r68, @selector(setObject:forKeyedSubscript:), v2, @"rank");
    if (r84) goto label_0x287ddc;
    r89 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    r90 = DYMsg(r68, @selector(setObject:forKeyedSubscript:), r89, @"hidden");
    r91 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r92 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r93 = hook_or_fn_0x2a1934(r63, r89, @"hidden");
    r94 = hook_or_fn_0x2a1934(objc_getClass("NSNumber"), r89, @"hidden");
    r95 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 2);
    r96 = DYMsg(r95, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, (v29 - 0xf0), 16);
    if (!r96) goto label_0x2881e4;

label_0x287eb4: ;

label_0x287eb8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x287ec8;
    r97 = DYCallSDK(objc_enumerationMutation, r95);

label_0x287ec8: ;
    r98 = DYMsg(@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"], @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x860, 16);
    if (!r98) goto label_0x287f78;

label_0x287f00: ;

label_0x287f04: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x287f1c;
    r99 = DYCallSDK(objc_enumerationMutation, @[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"]);

label_0x287f1c: ;
    r100 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r101 = hook_or_fn_0x2a18cc(r100, v8[0]);
    r102 = DYMsg(r101, @selector(boolValue));
    if ((0 + 1) < r98) goto label_0x287f04;
    r103 = DYMsg(@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"], @selector(countByEnumeratingWithState:objects:count:), &local_0x330, &local_0x860, 16);
    if (r103) goto label_0x287f00;

label_0x287f78: ;
    tmp104 = ((v8[0] == r66) ? DYVal(@[@"id_str", @"id", @"uid"] ) : DYVal(@[@"user_id_str", @"user_id", @"userId", @"userID", @"uid"]));
    r105 = DYMsg(tmp104, @selector(countByEnumeratingWithState:objects:count:), &local_0x2f0, &local_0x7e0, 16);
    if (!r105) goto label_0x2880c8;

label_0x287fb8: ;

label_0x287fbc: ;
    if ((*DYVal(v8)) == g_data_0x7fc590) goto label_0x287fcc;
    r106 = DYCallSDK(objc_enumerationMutation, tmp104);

label_0x287fcc: ;
    r107 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    if (!r107) goto label_0x2880a8;
    r108 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r107 == r108) goto label_0x2880a8;
    r109 = DYMsg(objc_getClass("NSString"), @selector(class));
    r110 = DYCallSDK(objc_opt_isKindOfClass, r107, r109, v8[0]);
    if ((r110 & 1)) goto label_0x288028;
    r111 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r112 = DYCallSDK(objc_opt_isKindOfClass, r107, r111, v8[0]);
    if (!(r112 & 1)) goto label_0x288070;

label_0x288028: ;
    r113 = hook_or_fn_0x2a18cc(r107);
    r114 = DYMsg(r113, @selector(length));
    if (!r114) goto label_0x288068;
    r115 = hook_or_fn_0x2a1c1c(r107);
    if (!r115) goto label_0x288078;
    r116 = DYMsg(r91, @selector(addObject:), r115);
    goto label_0x28807c;

label_0x288068: ;
    goto label_0x2880a8;
    goto label_0x2880a8;

label_0x28807c: ;
    r117 = hook_or_fn_0x2a18cc(r107);
    r118 = DYMsg(r117, @selector(isEqual:), @"111111");
    if ((0 + 1) < r105) goto label_0x287fbc;
    r119 = DYMsg(tmp104, @selector(countByEnumeratingWithState:objects:count:), &local_0x2f0, &local_0x7e0, 16);
    if (r119) goto label_0x287fb8;
    r120 = DYMsg(@[@"sec_uid", @"sec_user_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x760, 16);
    if (!r120) goto label_0x2881bc;

label_0x2880f0: ;

label_0x2880f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28810c;
    r121 = DYCallSDK(objc_enumerationMutation, @[@"sec_uid", @"sec_user_id"]);

label_0x28810c: ;
    r122 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    if (!r122) goto label_0x288194;
    r123 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r122 == r123) goto label_0x288194;
    r124 = DYMsg(objc_getClass("NSString"), @selector(class));
    r125 = DYCallSDK(objc_opt_isKindOfClass, r122, r124, v8[0]);
    if (!(r125 & 1)) goto label_0x288184;
    r126 = DYMsg(r122, @selector(length));
    if (!r126) goto label_0x288190;
    r127 = DYMsg(r122, @selector(isEqual:), @"111111");
    r128 = hook_or_fn_0x2cb9e8(r122, r124, @"111111");
    if (!r128) goto label_0x28818c;
    r129 = DYMsg(r92, @selector(addObject:), r122);
    goto label_0x288190;
    goto label_0x288194;
    if ((0 + 1) < r120) goto label_0x2880f4;
    r130 = DYMsg(@[@"sec_uid", @"sec_user_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2b0, &local_0x760, 16);
    if (r130) goto label_0x2880f0;

label_0x2881bc: ;
    if ((r123 + 1) < v8) goto label_0x287eb8;
    r131 = DYMsg(r95, @selector(countByEnumeratingWithState:objects:count:), &local_0x370, (v29 - 0xf0), 16);
    if (r131) goto label_0x287eb4;
    goto label_0x2881ec;

label_0x2881e4: ;
    r132 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    if (!(0 & 1)) goto label_0x288240;
    goto label_0x288268;
    r133 = DYMsg(r91, @selector(count));
    if (r133 != 1) goto label_0x288264;
    r134 = DYMsg(r92, @selector(count));
    goto label_0x288268;

label_0x288264: ;

label_0x288268: ;
    r135 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    r136 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x750, &local_0x740, 2);
    r137 = DYMsg(r68, @selector(addEntriesFromDictionary:), r136);
    if (!(0 & 1)) goto label_0x288310;
    r138 = DYMsg(r68, @selector(setObject:forKeyedSubscript:), @"隐身用户", @"name");
    r139 = DYMsg(r68, @selector(setObject:forKeyedSubscript:), NSArray0__struct, @"avatarURLs");
    r140 = DYMsg(r68, @selector(setObject:forKeyedSubscript:), @"", @"sec");

label_0x288310: ;
    r141 = DYMsg(r55, @selector(addObject:), r68);
    r142 = DYMsg(r55, @selector(count));
    if (r142 == 9) goto label_0x28836c;
    if ((v10 + 1) < r136) goto label_0x287b30;
    r143 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x6c0, 16);
    if (r143) goto label_0x287b28;
    goto label_0x28837c;
    r144 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x430, 16);
    if (!r144) goto label_0x28844c;

label_0x2883ac: ;

label_0x2883b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2883c0;
    r145 = DYCallSDK(objc_enumerationMutation, r55);

label_0x2883c0: ;
    r146 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r147 = DYMsg(r54, @selector(containsObject:), r146);
    if (!(r147 & 1)) goto label_0x2883f4;
    goto label_0x28842c;
    r148 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r149 = DYMsg(r54, @selector(addObject:), r148);
    r150 = DYMsg(r52, @selector(addObject:), v8[0]);
    r151 = DYMsg(r52, @selector(count));
    if (r151 > 8) goto label_0x288450;
    if ((0 + 1) < r144) goto label_0x2883b0;
    r152 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x430, 16);
    if (r152) goto label_0x2883ac;
    goto label_0x288450;

label_0x28844c: ;
    r153 = DYMsg(*(arg0 + 0x28), @selector(setPendingRows:), r52);
    r154 = DYMsg(*(arg0 + 0x28), @selector(setScores:), r26);
    r155 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"ranks");
    r156 = hook_or_fn_0x2a1970(r155, @"ranks");
    r157 = DYMsg(r156, @selector(count));
    r158 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"offset");
    if (r158) goto label_0x2884f8;
    r159 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"next_offset");

label_0x2884f8: ;
    r160 = hook_or_fn_0x2a19ac(r159);
    if (r158) goto label_0x288518;
    r161 = DYMsg(r160, @selector(UTF8String));
    r162 = DYCallSDK(strtoull, r161, 0, 10);
    r163 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"has_more");
    r164 = hook_or_fn_0x2a18cc(r163, 0, @"has_more");
    r165 = DYMsg(r164, @selector(boolValue));
    if (!r165) goto label_0x28859c;
    if (!0) goto label_0x28859c;
    if (((r162 < arg0[0x38]) ? r162 : (arg0[0x38] + r157)) > 8) goto label_0x288590;
    goto label_0x28859c;
    r166 = DYMsg(r52, @selector(count));
    r167 = DYMsg(*(arg0 + 0x28), @selector(setPageOffset:), ((r162 < arg0[0x38]) ? r162 : (arg0[0x38] + r157)));
    if (!(r166 < 9)) goto label_0x2885f0;
    r168 = DYMsg(r52, @selector(count));
    r169 = DYMsg(*(arg0 + 0x28), @selector(refreshTarget));
    if (r168 >= r169) goto label_0x2885f0;
    r170 = DYMsg(*(arg0 + 0x28), @selector(requestAudiencePage));
    r171 = DYMsg(*(arg0 + 0x28), @selector(tick));
    goto label_0x2887ac;
    r172 = DYMsg(*(arg0 + 0x28), @selector(setSnapshot:), r52);
    r173 = DYMsg(*(arg0 + 0x28), @selector(setPendingRows:), 0);
    r174 = DYMsg(*(arg0 + 0x28), @selector(setNextOffset:), *(arg0 + 0x28));
    r175 = DYMsg(*(arg0 + 0x28), @selector(setHasMore:), (r166 < 9));
    r176 = DYMsg(*(arg0 + 0x28), @selector(setLoading:), 0);
    r177 = DYMsg(*(arg0 + 0x28), @selector(setLoadingMore:), 0);
    r178 = DYMsg(*(arg0 + 0x28), @selector(setRetryAt:), 0);
    r179 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r180 = DYMsg(r179, @selector(systemUptime));
    r181 = DYMsg(*(arg0 + 0x28), @selector(setLastRequest:), 0);
    r182 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r183 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x3b0, 16);
    if (!r183) goto label_0x28877c;

label_0x2886cc: ;

label_0x2886d0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2886e0;
    r184 = DYCallSDK(objc_enumerationMutation, r52);

label_0x2886e0: ;
    r185 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r186 = DYMsg(r26, @selector(objectForKeyedSubscript:), r185);
    if (!r186) goto label_0x28875c;
    r187 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r188 = DYMsg(r26, @selector(objectForKeyedSubscript:), r187);
    r189 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r190 = DYMsg(r182, @selector(setObject:forKeyedSubscript:), r188, r189);
    if ((0 + 1) < r183) goto label_0x2886d0;
    r191 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x3b0, 16);
    if (r191) goto label_0x2886cc;
    r192 = DYMsg(*(arg0 + 0x28), @selector(setScores:), r182);
    r193 = DYMsg(*(arg0 + 0x28), @selector(tick));
    goto label_0x2877bc;

label_0x2887d4: ;

label_0x287678: ;
label_0x2876b8: ;
label_0x28775c: ;
label_0x287760: ;
label_0x28776c: ;
label_0x287788: ;
label_0x2877a0: ;
label_0x2877d0: ;
label_0x287810: ;
label_0x2878d0: ;
label_0x2878d4: ;
label_0x287900: ;
label_0x2879b8: ;
label_0x2879ec: ;
label_0x287bbc: ;
label_0x287d30: ;
label_0x287d58: ;
label_0x287ddc: ;
label_0x288070: ;
label_0x288078: ;
label_0x2880a8: ;
label_0x2880c8: ;
label_0x288184: ;
label_0x28818c: ;
label_0x288190: ;
label_0x288194: ;
label_0x2881ec: ;
label_0x288240: ;
label_0x288334: ;
label_0x28836c: ;
label_0x28837c: ;
label_0x2883f4: ;
label_0x28842c: ;
label_0x288450: ;
label_0x288518: ;
label_0x288590: ;
label_0x28859c: ;
label_0x2885f0: ;
label_0x28875c: ;
label_0x28877c: ;
label_0x2887ac: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAAudienceSheet

@implementation DY778LAAudienceSheet

// [0x280c00..0x280ca4]
- (void)clearRows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(decorated));
    r2 = DYMsg(r1, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x280c74;

label_0x280c48: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x280c58;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x28888c((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x280c4c;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x280c48;
    r7 = DYMsg(self, @selector(decorated));
    r8 = DYMsg(r7, @selector(removeAllObjects));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x280ca0;
    return;

label_0x280ca0: ;

label_0x280c4c: ;
label_0x280c58: ;
label_0x280c74: ;
    return;
}

// [0x280ca4..0x280db0]
- (void)leaveTab {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = DYMsg(self, @selector(removeFallback));
    r2 = DYMsg(self, @selector(setSnapshot:), 0);
    r3 = DYMsg(self, @selector(setPage:), 0);
    r4 = DYMsg(self, @selector(setPendingRows:), 0);
    r5 = DYMsg(self, @selector(setNextOffset:), 0);
    r6 = DYMsg(self, @selector(setPageOffset:), 0);
    r7 = DYMsg(self, @selector(setHasMore:), 0);
    r8 = DYMsg(self, @selector(setLoadingMore:), 0);
    r9 = DYMsg(self, @selector(setInFlight:), 0);
    r10 = DYMsg(self, @selector(setRetryAt:), 0);
    r11 = DYMsg(self, @selector(setRequestDeadline:), 0);
    r12 = DYMsg(self, @selector(opened));
    if ((r12 & 1)) goto label_0x280d24;
    r13 = DYMsg(self, @selector(loading));
    if ((r13 & 1)) goto label_0x280d24;
    r14 = DYMsg(self, @selector(authMissing));
    if (!r14) goto label_0x280da0;
    r15 = DYMsg(self, @selector(ticket));
    r16 = DYMsg(self, @selector(setTicket:), (r15 + 1));
    r17 = DYMsg(self, @selector(client));
    r18 = DYMsg(r17, @selector(cancel));
    r19 = DYMsg(self, @selector(push));
    r20 = DYMsg(r19, @selector(close));
    r21 = DYMsg(self, @selector(setPush:), 0);
    r22 = DYMsg(self, @selector(setScores:), 0);
    r23 = DYMsg(self, @selector(setLoading:), 0);
    r24 = DYMsg(self, @selector(setLoadingDeadline:), 0);
    r25 = DYMsg(self, @selector(setAuthMissing:), 0);
    r26 = DYMsg(self, @selector(setReadFailed:), 0);
    r27 = DYMsg(self, @selector(setRequested:), 0);
    r28 = DYMsg(self, @selector(setOpened:), 0);

label_0x280da0: ;
    DYMsg(self, @selector(clearRows));
    return;

label_0x280d24: ;
    return;
}

// [0x280db0..0x280dfc]
- (void)stop {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setStopped:), 1);
    r2 = DYMsg(self, @selector(timer));
    r3 = DYMsg(r2, @selector(invalidate));
    r4 = DYMsg(self, @selector(setTimer:), 0);
    r5 = DYMsg(self, @selector(leaveTab));
    DYMsg(g_data_0x88e608, @selector(removeObject:), self);
    return;
}

// [0x280dfc..0x280ecc]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self, @selector(removeFallback));
    r4 = DYMsg(self[0x78], @selector(invalidate));
    r5 = DYMsg(self[0x80], @selector(cancel));
    r6 = DYMsg(self[0x88], @selector(close));
    r7 = DYMsg(self[0x70], @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r8) goto label_0x280e9c;

label_0x280e70: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x280e80;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x28888c((*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x280e74;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r11) goto label_0x280e70;
    r12 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudienceSheet")), @selector(dealloc));
    if (stack_chk_guard != 0x85e000) goto label_0x280ec8;
    return;

label_0x280ec8: ;

label_0x280e74: ;
label_0x280e80: ;
label_0x280e9c: ;
    return;
}

// [0x280ecc..0x2810d8]
- (void)start {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x28;
    DYVal v2, v30, v4;
    r1 = hook_or_fn_0x191bfc(@"liveAnalysis.audienceDefault", v30);
    r2 = DYMsg(r1, @selector(isEqual:), @"original");
    r3 = DYMsg(self, @selector(setPrefersOriginal:), r2);
    r4 = DYMsg(self, @selector(prefersOriginal));
    if ((r4 & 1)) goto label_0x280f3c;
    r5 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", v30, r2);
    if (!r5) goto label_0x280f3c;
    r6 = DYMsg(r1, @selector(isEqual:), @"local");
    if (!(r6 & 1)) goto label_0x2810bc;
    goto label_0x280f40;

label_0x280f3c: ;

label_0x280f40: ;
    r7 = DYMsg(self, @selector(setPrefersLocal:), v2);
    r8 = hook_or_fn_0x191df0(r7);
    r9 = DYMsg(self, @selector(setOwner:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    r10 = DYMsg(self, @selector(setRevision:), g_data_0x88e660);
    r11 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r12 = DYMsg(r11, @selector(systemUptime));
    r13 = DYMsg(self, @selector(setCreated:), g_data_0x88e660);
    r14 = DYMsg(self, @selector(created));
    r15 = DYMsg(self, @selector(setContextDeadline:), g_data_0x88e660);
    if (g_data_0x88e608) goto label_0x280fdc;
    r16 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e608 = r16;
    r17 = DYMsg(g_data_0x88e608, @selector(addObject:), self);
    r18 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r19 = DYMsg(self, @selector(setDecorated:), r18);
    r20 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r21 = DYMsg(self, @selector(setClient:), r20);
    *&local_0x28 = /* weak */ self;
    r22 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r23 = DYMsg(self, @selector(setTimer:), r22);
    r24 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r25 = DYMsg(self, @selector(timer));
    r26 = DYMsg(r24, @selector(addTimer:forMode:), r25, DYVal(NSRunLoopCommonModes));
    r27 = DYMsg(self, @selector(tick));
    return;
    r28 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", &local_0x28, r25, DYVal(NSRunLoopCommonModes));
    goto label_0x280f40;
    goto label_0x2810cc;
    r29 = __Unwind_Resume(r28, &local_0x28, r25, DYVal(NSRunLoopCommonModes));

label_0x280fdc: ;
label_0x2810bc: ;
label_0x2810cc: ;
    return;
}

// [0x2810d8..0x2812c4]
- (void)connectPush {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x30, local_0x38;
    DYVal v0;
    r1 = DYMsg(self, @selector(room));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x281170;
    r3 = DYMsg(self, @selector(push));
    if (!r3) goto label_0x28118c;
    r4 = DYMsg(self, @selector(pushAnchor));
    r5 = DYMsg(self, @selector(anchor));
    r6 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(isEqual:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!(r6 & 1)) goto label_0x281190;
    goto label_0x28129c;

label_0x281170: ;
    return;

label_0x281190: ;
    r7 = DYMsg(self, @selector(push));
    r8 = DYMsg(r7, @selector(close));
    r9 = DYMsg(self, @selector(anchor));
    r10 = DYMsg(self, @selector(setPushAnchor:), r9);
    r11 = DYMsg(objc_getClass("DY778LAPush"), @selector(new));
    r12 = DYMsg(self, @selector(setPush:), r11);
    *&local_0x38 = /* weak */ self;
    r13 = DYMsg(self, @selector(push));
    *&local_0x30 = /* weak */ r13;
    r14 = DYMsg(self, @selector(push));
    r15 = DYMsg(r14, @selector(setChanged:), &local_0x0);
    r16 = DYMsg(self, @selector(push));
    r17 = DYMsg(self, @selector(room));
    r18 = DYMsg(self, @selector(anchor));
    r19 = DYMsg(r16, @selector(connectAudienceRoom:anchor:), r17, r18);

label_0x28129c: ;
    return;
    goto label_0x2812bc;
    goto label_0x2812b0;
    r20 = __Unwind_Resume(v0);

label_0x28118c: ;
label_0x2812b0: ;
label_0x2812bc: ;
    return;
}

// [0x2812c4..0x28138c]
- (void)loadScores:(id)loadScores {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(requested));
    if ((r1 & 1)) goto label_0x281380;
    r2 = DYMsg(loadScores, @selector(length));
    r3 = DYMsg(self, @selector(setRequested:), (r2 != 0));
    r4 = DYMsg(self, @selector(setAnchor:), loadScores);
    r5 = DYMsg(self, @selector(loadingDeadline));
    if (loadScores != 0.0) goto label_0x281330;
    r6 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r7 = DYMsg(r6, @selector(systemUptime));
    r8 = DYMsg(self, @selector(setLoadingDeadline:), loadScores);
    r9 = DYMsg(self, @selector(setLoading:), 1);
    r10 = DYMsg(self, @selector(connectPush));
    r11 = DYMsg(loadScores, @selector(length));
    if (!r11) goto label_0x281380;
    r12 = DYMsg(self, @selector(setPendingRows:), NSArray0__struct);
    r13 = DYMsg(self, @selector(setPageOffset:), 0);
    r14 = DYMsg(self, @selector(setPageFailures:), 0);
    r15 = DYMsg(self, @selector(setRetryAt:), 0);
    r16 = DYMsg(self, @selector(setRefreshTarget:), 9);
    r17 = DYMsg(self, @selector(requestAudiencePage));

label_0x281380: ;
    return;

label_0x281330: ;
    return;
}

// [0x28138c..0x281600]
- (void)requestAudiencePage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x48, local_0x50, local_0x8, local_0x88;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(inFlight));
    if ((r1 & 1)) goto label_0x2815cc;
    r2 = DYMsg(self, @selector(stopped));
    if ((r2 & 1)) goto label_0x2815cc;
    r3 = DYMsg(self, @selector(opened));
    if (!r3) goto label_0x2815cc;
    r4 = DYMsg(self, @selector(anchor));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x2815cc;
    r6 = DYMsg(self, @selector(setInFlight:), 1);
    r7 = DYMsg(self, @selector(setRetryAt:), 1);
    r8 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r9 = DYMsg(r8, @selector(systemUptime));
    r10 = DYMsg(self, @selector(setRequestDeadline:), 1);
    r11 = DYMsg(self, @selector(ticket));
    r12 = DYMsg(self, @selector(setTicket:), (r11 + 1));
    r13 = DYMsg(self, @selector(pageOffset));
    r14 = DYMsg(self, @selector(room));
    *&local_0x48 = /* weak */ self;
    r15 = DYMsg(self, @selector(client));
    r16 = DYMsg(self, @selector(anchor));
    r17 = DYMsg(self, @selector(anchorSec));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r13);
    r19 = DYMsg(r18, @selector(stringValue));
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x50, 7);
    r21 = DYMsg(r15, @selector(get:params:completion:), @"audience", r20, &local_0x8);
    if (stack_chk_guard != &hook_or_fn_0x287530) goto label_0x2815dc;
    return;

label_0x2815dc: ;
    goto label_0x2815f0;
    goto label_0x2815fc;
    r22 = __Unwind_Resume(&local_0x48);

label_0x2815cc: ;
label_0x2815f0: ;
label_0x2815fc: ;
    return;
}

// [0x281600..0x28174c] // Keys: DY778.LiveAnalysis
- (void)audiencePageFailed:(id)audiencePageFailed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v2;
    r1 = DYMsg(audiencePageFailed, @selector(code));
    if (r1 != 0x191) goto label_0x281650;
    r2 = DYMsg(audiencePageFailed, @selector(domain));
    r3 = DYMsg(r2, @selector(isEqual:), @"DY778.LiveAnalysis");
    goto label_0x281654;

label_0x281650: ;

label_0x281654: ;
    r4 = DYMsg(self, @selector(setAuthMissing:), v2);
    if (r1 != 0x191) goto label_0x281668;

label_0x281668: ;
    r5 = DYMsg(self, @selector(authMissing));
    r6 = DYMsg(self, @selector(setReadFailed:), v2);
    if (!audiencePageFailed) goto label_0x2816b0;
    r7 = DYMsg(audiencePageFailed, @selector(code));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r9 = DYMsg(@[@(0x801840), @(9007199261256542), @(0x801870), @(9007199261256542)], @selector(containsObject:), r8);
    if (!(r9 & 1)) goto label_0x2816dc;
    r10 = DYMsg(self, @selector(setLoading:), 0);
    r11 = DYMsg(self, @selector(setLoadingMore:), 0);
    r12 = DYMsg(self, @selector(setPendingRows:), 0);
    r13 = DYMsg(self, @selector(setRetryAt:), 0);

label_0x2816d0: ;
    return;

label_0x2816dc: ;
    r14 = DYMsg(self, @selector(pageFailures));
    r15 = DYMsg(self, @selector(setLoading:), 0);
    r16 = DYMsg(self, @selector(setLoadingMore:), 0);
    if (r14 > 1) goto label_0x2816c0;
    r17 = DYMsg(self, @selector(pageFailures));
    r18 = DYMsg(self, @selector(setPageFailures:), (r17 + 1));
    r19 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r20 = DYMsg(r19, @selector(systemUptime));
    r21 = DYMsg(self, @selector(pageFailures));
    r22 = DYMsg(self, @selector(setRetryAt:), (r17 + 1));
    goto label_0x2816d0;

label_0x2816b0: ;
label_0x2816c0: ;
    return;
}

// [0x28174c..0x281838]
- (void)loadMoreScores {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x281830;
    r2 = DYMsg(self, @selector(opened));
    if (!r2) goto label_0x281830;
    r3 = DYMsg(self, @selector(loading));
    if ((r3 & 1)) goto label_0x281830;
    r4 = DYMsg(self, @selector(loadingMore));
    if ((r4 & 1)) goto label_0x281830;
    r5 = DYMsg(self, @selector(inFlight));
    if ((r5 & 1)) goto label_0x281830;
    r6 = DYMsg(self, @selector(retryAt));
    if (d0 != 0.0) goto label_0x281830;
    r7 = DYMsg(self, @selector(hasMore));
    if (!r7) goto label_0x281830;
    r8 = DYMsg(self, @selector(setLoadingMore:), 1);
    r9 = DYMsg(self, @selector(setReadFailed:), 0);
    r10 = DYMsg(self, @selector(setPageFailures:), 0);
    r11 = DYMsg(self, @selector(snapshot));
    r12 = DYMsg(self, @selector(setPendingRows:), r11);
    r13 = DYMsg(self, @selector(nextOffset));
    r14 = DYMsg(self, @selector(setPageOffset:), r13);
    r15 = DYMsg(self, @selector(snapshot));
    r16 = DYMsg(r15, @selector(count));
    r17 = DYMsg(self, @selector(setRefreshTarget:), (r16 + 1));
    r18 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r19 = DYMsg(r18, @selector(systemUptime));
    r20 = DYMsg(self, @selector(setLastRequest:), (r16 + 1));
    r21 = DYMsg(self, @selector(requestAudiencePage));
    DYMsg(self, @selector(tick));
    return;

label_0x281830: ;
    return;
}

// [0x281838..0x2818e4]
- (BOOL)waitingForScore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(loading));
    if (!(r1 & 1)) goto label_0x281860;
    goto label_0x2818d8;

label_0x281860: ;
    r2 = DYMsg(1, @selector(push));
    r3 = DYMsg(r2, @selector(connecting));
    if ((r3 & 1)) goto label_0x281898;
    r4 = DYMsg(1, @selector(push));
    r5 = DYMsg(r4, @selector(receiving));
    if (!r5) goto label_0x2818cc;

label_0x281898: ;
    r6 = DYMsg(1, @selector(loadingDeadline));
    r7 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r8 = DYMsg(r7, @selector(systemUptime));
    if (!(r3 & 1)) goto label_0x2818d0;
    goto label_0x2818d4;

label_0x2818cc: ;

label_0x2818d8: ;
    return 0;

label_0x2818d0: ;
label_0x2818d4: ;
    return (BOOL)DYVal();
}

// [0x2818e4..0x281f40]
- (id)mergedPushedScores {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x100, local_0x138, local_0x170, local_0x1f0, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(self, @selector(sheet));
    r2 = DYMsg(self, @selector(room));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x281ab8;
    r4 = DYMsg(r1, @selector(window));
    if (!r4) goto label_0x281ab8;
    r5 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", v30);
    if (!r5) goto label_0x281ab8;
    r6 = DYMsg(g_data_0x88e5f8, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r7) goto label_0x281ee8;

label_0x281980: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x281994;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x281994: ;
    r9 = DYMsg(v8[0], @selector(room));
    r10 = DYMsg(r9, @selector(isEqual:), r2);
    if (!r10) goto label_0x281a50;
    r11 = DYMsg(v8[0], @selector(host));
    r12 = DYMsg(r11, @selector(viewIfLoaded));
    r13 = DYMsg(r12, @selector(window));
    r14 = DYMsg(r1, @selector(window));
    r15 = hook_or_fn_0x279dec(r13, r14, r2);
    if (!r15) goto label_0x281a58;
    r16 = DYMsg(v8[0], @selector(contextValid));
    if (!r16) goto label_0x281a90;
    if (!0) goto label_0x281a40;
    if (0 != v8[0]) goto label_0x281ed8;
    goto label_0x281a78;

label_0x281a50: ;
    goto label_0x281a7c;

label_0x281a78: ;
    if ((0 + 1) < r7) goto label_0x281988;
    goto label_0x281aa4;

label_0x281a90: ;
    goto label_0x281a84;
    r17 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r17) goto label_0x281980;
    goto label_0x281eec;

label_0x281ab8: ;
    r18 = DYMsg((0 + 1), @selector(push));
    r19 = DYMsg(r18, @selector(audienceScores));
    r20 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r21 = DYMsg(0, @selector(count));
    if (!r21) goto label_0x281b08;
    r22 = DYMsg(r20, @selector(addEntriesFromDictionary:), 0);

label_0x281b08: ;
    r23 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x1f0, 16);
    if (!r23) goto label_0x281c18;

label_0x281b30: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x281b40;
    r24 = DYCallSDK(objc_enumerationMutation, r19);

label_0x281b40: ;
    r25 = DYMsg(r19, @selector(objectForKeyedSubscript:), v8[0]);
    r26 = DYMsg(r20, @selector(objectForKeyedSubscript:), v8[0]);
    r27 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"score");
    r28 = DYMsg(r27, @selector(length));
    if (r28) goto label_0x281bac;
    r29 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"hidden");
    r30 = DYMsg(r29, @selector(boolValue));
    if (!(r30 & 1)) goto label_0x281bcc;

label_0x281bb0: ;
    r31 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r25, v8[0]);
    if ((0 + 1) < r23) goto label_0x281b34;
    goto label_0x281c04;

label_0x281bcc: ;
    r32 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"score");
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x281bb0;
    goto label_0x281bb8;

label_0x281c04: ;
    r34 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x1f0, 16);
    if (r34) goto label_0x281b30;
    r35 = DYMsg(self, @selector(sheet));
    r36 = DYMsg(self, @selector(room));
    r37 = hook_or_fn_0x279f40(r35, r36, &local_0x80, &local_0x1f0);
    if (!r37) goto label_0x281ea0;
    r38 = DYMsg(r37, @selector(roomSenderRows));
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x170, 16);
    if (!r39) goto label_0x281e98;

label_0x281ca0: ;

label_0x281ca8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x281cb8;
    r40 = DYCallSDK(objc_enumerationMutation, r38);
    r41 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"uid");
    r42 = hook_or_fn_0x2a1c1c(r41, @"uid");
    r43 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"contribution");
    r44 = hook_or_fn_0x2a19ac(r43, @"contribution");
    r45 = DYMsg(r42, @selector(length));
    if (!r45) goto label_0x281e74;
    r46 = DYMsg(r44, @selector(length));
    if (!r46) goto label_0x281e74;
    r47 = DYMsg(r6, @selector(objectForKeyedSubscript:), r42);
    r48 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"hidden");
    r49 = DYMsg(r48, @selector(boolValue));
    if ((r49 & 1)) goto label_0x281e58;
    r50 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"score");
    r51 = DYMsg(r50, @selector(length));
    if (r51) goto label_0x281e5c;
    r52 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"name");
    r53 = hook_or_fn_0x2a18cc(r52, @"name");
    r54 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"avatarURLs");
    r55 = hook_or_fn_0x2a1970(r54, @"avatarURLs");
    r56 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x138, &local_0x100, 7);
    r57 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r56, r42);
    if ((0 + 1) < r39) goto label_0x281ca8;
    r58 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x170, 16);
    if (r58) goto label_0x281ca0;
    r59 = DYMsg(r6, @selector(count));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x281f3c;
    return ((r59 == 0) ? DYVal(0 ) : DYVal(r6));

label_0x281ed8: ;
    goto label_0x281f30;

label_0x281ee8: ;

label_0x281eec: ;
    r60 = DYMsg(0, @selector(roomRankScores));
    r61 = DYMsg(r60, @selector(count));
    if (!r61) goto label_0x281f28;
    r62 = DYMsg(0, @selector(roomRankScores));
    r63 = DYMsg(r62, @selector(copy));
    goto label_0x281f2c;

label_0x281f28: ;

label_0x281f2c: ;
    goto label_0x281ac0;

label_0x281f3c: ;

label_0x281988: ;
label_0x281a40: ;
label_0x281a58: ;
label_0x281a7c: ;
label_0x281a84: ;
label_0x281aa4: ;
label_0x281ac0: ;
label_0x281b34: ;
label_0x281bac: ;
label_0x281bb8: ;
label_0x281c18: ;
label_0x281cb8: ;
label_0x281e58: ;
label_0x281e5c: ;
label_0x281e74: ;
label_0x281e98: ;
label_0x281ea0: ;
label_0x281f30: ;
    return (id)DYVal();
}

// [0x281f40..0x282d38]
- (void)bindRow:(id)bindRow component:(id)component seen:(id)seen {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156;
    DYVal local_0x110, local_0x150, local_0x158, local_0x160, local_0x1e0, local_0x78, local_0xd0;
    DYVal stack_chk_guard, v29, v3, v4, v5, v6, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(mergedPushedScores));
    r2 = DYMsg(self, @selector(scores));
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), ((r2 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r2)));
    r4 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x1e0, 16);
    if (!r4) goto label_0x282058;

label_0x281fec: ;

label_0x281ff0: ;
    if ((*DYVal(v8)) == DYVal(NSDictionary0__struct)) goto label_0x282000;
    r5 = DYCallSDK(objc_enumerationMutation, r1);

label_0x282000: ;
    r6 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    if (r6) goto label_0x28203c;
    r7 = DYMsg(r1, @selector(objectForKeyedSubscript:), v8[0]);
    r8 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r7, v8[0]);
    if ((0 + 1) < r4) goto label_0x281ff0;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x1e0, 16);
    if (r9) goto label_0x281fec;
    if (!component) goto label_0x28208c;
    r10 = hook_or_fn_0x287050(component, 0, r3, &local_0x1e0);
    goto label_0x282124;
    r11 = hook_or_fn_0x285f1c(bindRow, @"holdingUI", r3, &local_0x1e0);
    if (r11) goto label_0x2820d4;
    r12 = hook_or_fn_0x285f1c(bindRow, @"ui", r3, &local_0x1e0);

label_0x2820d4: ;
    r13 = hook_or_fn_0x285f1c(bindRow, @"itemKey");
    r14 = hook_or_fn_0x287050(r12, r13, r3);
    if (r11) goto label_0x282114;
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"uid");
    if (!r15) goto label_0x2821f4;
    r16 = DYMsg(self, @selector(snapshot));
    r17 = DYMsg(r16, @selector(valueForKey:), @"uid");
    r18 = DYMsg(r17, @selector(containsObject:), r15);
    if (!r18) goto label_0x2821f4;
    r19 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"hidden");
    r20 = DYMsg(r19, @selector(boolValue));
    if ((r20 & 1)) goto label_0x2821f0;
    r21 = DYMsg(self, @selector(scores));
    r22 = DYMsg(r21, @selector(objectForKeyedSubscript:), r15);
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"hidden");
    r24 = DYMsg(r23, @selector(boolValue));
    if (!(r24 & 1)) goto label_0x282224;
    if (stack_chk_guard != v8) goto label_0x282d34;
    return;
    r25 = DYMsg(r1, @selector(objectForKeyedSubscript:), r15);
    r26 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"hidden");
    r27 = DYMsg(r26, @selector(boolValue));
    if ((r27 & 1)) goto label_0x2821f4;
    r28 = DYMsg(r22, @selector(scores));
    r29 = DYMsg(r28, @selector(objectForKeyedSubscript:), r15);
    r30 = DYMsg(r1, @selector(objectForKeyedSubscript:), r15);
    r31 = hook_or_fn_0x2862ac(r14, r29, r30);
    r32 = hook_or_fn_0x2864c0(r31, r29, r30);
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x2822f8;
    goto label_0x282304;

label_0x2822f8: ;
    r34 = DYMsg(r22, @selector(waitingForScore));

label_0x282304: ;
    r35 = DYCallSDK(objc_getAssociatedObject, bindRow, 0x88bb51);
    if (!r35) goto label_0x282338;
    goto label_0x282344;

label_0x282338: ;
    r36 = DYMsg(v8[0x958], @selector(new));
    r37 = DYMsg(r36, @selector(uid));
    r38 = DYMsg(r37, @selector(isEqual:), r15);
    if ((r38 & 1)) goto label_0x282390;
    r39 = DYMsg(r36, @selector(setUid:), r15);
    r40 = DYMsg(r36, @selector(label));
    r41 = DYMsg(r40, @selector(setText:), 0);
    r42 = DYMsg(r32, @selector(length));
    if (!r42) goto label_0x2823cc;
    r43 = hook_or_fn_0x2b3818(r32, 0);
    r44 = DYMsg(r43, @selector(stringByAppendingString:), @" 分");
    goto label_0x2823d8;
    r45 = DYMsg(r36, @selector(label));
    r46 = DYMsg(r45, @selector(font));
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x158, &local_0x150, 1);
    r48 = DYMsg(((r34 != 0) ? DYVal(@"获取中" ) : DYVal(@"未公开")), @selector(sizeWithAttributes:), r47);
    r49 = DYMsg(bindRow, @selector(bounds));
    r50 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r51 = DYMsg(bindRow, @selector(subviews));
    r52 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r51);
    r53 = DYMsg(r52, @selector(count));
    if (!r53) goto label_0x282934;
    if (!-160) goto label_0x282934;
    r54 = DYMsg(r52, @selector(lastObject));
    r55 = DYMsg(r52, @selector(removeLastObject));
    r56 = DYMsg(r54, @selector(isHidden));
    if ((r56 & 1)) goto label_0x28285c;
    r57 = DYMsg(r54, @selector(alpha));
    if (0.7 > 0.02) goto label_0x28285c;
    r58 = DYMsg(objc_getClass("DY778LAAudiencePill"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, r54, r58, r51, &local_0x150);
    if ((r59 & 1)) goto label_0x28285c;
    r60 = DYMsg(r54, @selector(bounds));
    r61 = DYMsg(r54, @selector(convertRect:toView:), bindRow, &local_0x150);
    r62 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, r54, r62, bindRow, &local_0x150);
    if ((r63 & 1)) goto label_0x282578;
    r64 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r65 = DYCallSDK(objc_opt_isKindOfClass, r54, r64, bindRow, &local_0x150);
    if (!(r65 & 1)) goto label_0x282580;
    goto label_0x2825a4;

label_0x282580: ;
    r66 = hook_or_fn_0x285f1c(r54, @"textRenderer");

label_0x2825a4: ;
    r67 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, r54, r67);
    if (!(r68 & 1)) goto label_0x2825d0;
    r69 = DYMsg(r54, @selector(image));
    goto label_0x2825d4;

label_0x2825d0: ;

label_0x2825d4: ;
    r70 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, r54, r70);
    if (!(r71 & 1)) goto label_0x28261c;
    r72 = DYMsg(bindRow, @selector(bounds));
    if (0) goto label_0x282624;

label_0x28260c: ;
    if (((r66 != 0) & 1)) goto label_0x282668;
    goto label_0x28283c;

label_0x28261c: ;
    if (!0) goto label_0x28260c;
    r73 = DYMsg(bindRow, @selector(bounds));
    r74 = DYMsg(r54, @selector(isUserInteractionEnabled));
    if ((r74 & 1)) goto label_0x282668;
    if (d11 < (d13 * d15)) goto label_0x282668;
    if (!((d10 < (d12 * (d13 * d15))) & 1)) goto label_0x28283c;

label_0x282668: ;
    if (!(r66 != 0)) goto label_0x2826a4;
    r75 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r76 = DYCallSDK(objc_opt_isKindOfClass, r54, r75);
    if (!(r76 & 1)) goto label_0x2826b0;
    r77 = DYMsg(r54, @selector(bounds));
    r78 = DYMsg(r54, @selector(numberOfLines));
    r79 = DYMsg(r54, @selector(textRectForBounds:limitedToNumberOfLines:), r78, v3);
    goto label_0x2827f8;
    r80 = DYMsg(r54, @selector(bounds));
    goto label_0x2827fc;

label_0x2826b0: ;
    r81 = hook_or_fn_0x285f1c(r54, @"textRenderer");
    r82 = hook_or_fn_0x285f1c(r81, @"textBoundingRect");
    r83 = DYMsg(objc_getClass("NSValue"), @selector(class));
    r84 = DYCallSDK(objc_opt_isKindOfClass, r82, r83);
    if (!(r84 & 1)) goto label_0x282724;
    r85 = DYMsg(r82, @selector(objCType));
    r86 = DYCallSDK(strcmp, r85, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    if (r86) goto label_0x282724;
    r87 = DYMsg(r82, @selector(CGRectValue));
    r88 = DYCallSDK(CGRectIsEmpty, r87, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    if (!(r88 & 1)) goto label_0x2828d8;

label_0x282724: ;
    r89 = hook_or_fn_0x285f1c(r81, @"attrStr");
    if (!r89) goto label_0x282750;
    goto label_0x282770;

label_0x282750: ;
    r90 = hook_or_fn_0x285f1c(r89, @"textStorage");

label_0x282770: ;
    r91 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r92 = DYCallSDK(objc_opt_isKindOfClass, r90, r91);
    if (!(r92 & 1)) goto label_0x2827e0;
    r93 = DYMsg(r90, @selector(length));
    if (!r93) goto label_0x2827e0;
    r94 = DYMsg(r54, @selector(bounds));
    r95 = DYMsg(r90, @selector(boundingRectWithSize:options:context:), 3, 0, v4);
    r96 = DYCallSDK(CGRectIsEmpty, r95, r91, 3, 0);
    r97 = DYMsg(r54, @selector(bounds));
    if (!(r96 & 1)) goto label_0x282868;
    goto label_0x2827ec;
    r98 = DYMsg(r54, @selector(bounds));
    r99 = DYCallSDK(CGRectIsEmpty, r54, r91, 3, 0);
    if ((r99 & 1)) goto label_0x28283c;
    r100 = DYMsg(r54, @selector(convertRect:toView:), bindRow, 0);
    r101 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), bindRow);
    r102 = DYMsg(r50, @selector(addObject:), r101);

label_0x28283c: ;
    r103 = DYMsg(r54, @selector(subviews));
    r104 = DYMsg(r52, @selector(addObjectsFromArray:), r103);
    goto label_0x282500;

label_0x282868: ;
    r105 = DYMsg(r54, @selector(bounds));
    r106 = DYMsg(objc_getClass("TKKSChatBackingState"), @selector(attribute:atIndex:effectiveRange:), DYVal(NSParagraphStyleAttributeName), 0, 0);
    r107 = DYMsg(r54, @selector(bounds));
    r108 = DYCallSDK(CGRectGetMinX, r107, DYVal(NSParagraphStyleAttributeName), 0);
    r109 = DYMsg(r106, @selector(alignment));
    if (r109 != 1) goto label_0x2828f4;
    r110 = DYMsg(r54, @selector(bounds));
    goto label_0x282918;
    r111 = DYMsg(r54, @selector(bounds));
    r112 = DYCallSDK(CGRectIntersection, r111, DYVal(NSParagraphStyleAttributeName), 0);
    goto label_0x2827f0;

label_0x2828f4: ;
    r113 = DYMsg(r89, @selector(alignment));
    if (r113 != 2) goto label_0x282918;
    r114 = DYMsg(r54, @selector(bounds));
    r115 = DYMsg(r54, @selector(bounds));
    r116 = DYCallSDK(CGRectGetMidY, r115);
    goto label_0x2827ec;
    r117 = DYMsg(r52, @selector(count));
    if (!r117) goto label_0x282958;
    goto label_0x282b90;
    r118 = DYMsg(bindRow, @selector(bounds));
    r119 = DYCallSDK(CGRectGetMaxX, r50);
    r120 = DYCallSDK(CGRectGetMidX, r119);
    if ((((d2 - d10) + -10) - d8) <= ((d2 - d10) + -10)) goto label_0x2829a8;
    goto label_0x282b8c;

label_0x2829a8: ;
    r121 = DYCallSDK(CGRectGetMidY);
    r122 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + (d9 * -0.5)));
    r123 = DYCallSDK(CGRectGetMaxY, r122);
    r124 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (((d0 + (d9 * -0.5)) - d9) + -3));
    r125 = DYCallSDK(CGRectGetMinY, r124);
    r126 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), ((((d0 + (d9 * -0.5)) - d9) + -3) + 3));
    r127 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc0), 3);
    r128 = DYMsg(r127, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x1e0, 16);
    if (!r128) goto label_0x282b54;

label_0x282a88: ;

label_0x282a8c: ;
    if ((*DYVal(v8)) == (*&local_0xd0)) goto label_0x282a9c;
    r129 = DYCallSDK(objc_enumerationMutation, r127);

label_0x282a9c: ;
    r130 = DYMsg(v8[0], @selector(doubleValue));
    r131 = DYMsg(r50, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x160, 16);
    if (!r131) goto label_0x282b6c;

label_0x282adc: ;
    if ((*DYVal(v8)) == (*&local_0xd0)) goto label_0x282aec;
    r132 = DYCallSDK(objc_enumerationMutation, r50);

label_0x282aec: ;
    r133 = DYMsg(v8[0], @selector(CGRectValue));
    r134 = DYCallSDK(CGRectIntersectsRect, r133);
    if ((r134 & 1)) goto label_0x282b2c;
    if ((0 + 1) < r131) goto label_0x282ae0;
    r135 = DYMsg(r50, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x160, 16);
    if (r135) goto label_0x282adc;
    goto label_0x282b6c;

label_0x282b2c: ;
    if ((0 + 1) < r128) goto label_0x282a8c;
    r136 = DYMsg(r127, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x1e0, 16);
    if (r136) goto label_0x282a88;

label_0x282b54: ;
    goto label_0x282b7c;
    r137 = DYCallSDK(CGRectIsNull, bindRow);
    if (!(r137 & 1)) goto label_0x282bb8;
    goto label_0x2821dc;

label_0x282bb8: ;
    r138 = DYMsg(seen, @selector(addObject:), bindRow);
    r139 = DYMsg(bindRow, @selector(superview));
    if (!r139) goto label_0x282c38;
    r140 = DYMsg(bindRow, @selector(bringSubviewToFront:), bindRow);
    r141 = DYMsg(r52, @selector(objectForKeyedSubscript:), @"source");
    r142 = hook_or_fn_0x2a18cc(r141, @"source");
    r143 = DYMsg(bindRow, @selector(updateScore:source:waiting:), bindRow, r142, r34);
    r144 = DYMsg(bindRow, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x282d2c;
    r145 = DYMsg(bindRow, @selector(addSubview:), bindRow);
    r146 = DYCallSDK(objc_setAssociatedObject, bindRow, 0x88bb51, bindRow, 1);
    r147 = DYMsg(bindRow, @selector(bringSubviewToFront:), bindRow);
    r148 = DYMsg(r52, @selector(objectForKeyedSubscript:), @"source");
    r149 = hook_or_fn_0x2a18cc(r148, 0x88bb51, @"source", 1);
    r150 = DYMsg(bindRow, @selector(updateScore:source:waiting:), bindRow, r149, r34);
    r151 = DYMsg(bindRow, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r152 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r151, 0x88bb51, bindRow, r149);
    if (!(r152 & 1)) goto label_0x282cac;
    goto label_0x282d2c;
    r153 = DYMsg(bindRow, @selector(setAlpha:), 0.0);
    r154 = DYCallSDK(CGAffineTransformMakeTranslation, r153, 0x88bb51, bindRow, r149);
    r155 = DYMsg(bindRow, @selector(setTransform:), &local_0x1e0);
    r156 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x78, 0, v5, v6);

label_0x282d2c: ;
    goto label_0x2821dc;

label_0x282d34: ;

label_0x28203c: ;
label_0x282058: ;
label_0x28208c: ;
label_0x282114: ;
label_0x282124: ;
label_0x2821dc: ;
label_0x2821f0: ;
label_0x2821f4: ;
label_0x282224: ;
label_0x282344: ;
label_0x282390: ;
label_0x2823cc: ;
label_0x2823d8: ;
label_0x282500: ;
label_0x282578: ;
label_0x282624: ;
label_0x2826a4: ;
label_0x2827e0: ;
label_0x2827ec: ;
label_0x2827f0: ;
label_0x2827f8: ;
label_0x2827fc: ;
label_0x28285c: ;
label_0x2828d8: ;
label_0x282918: ;
label_0x282934: ;
label_0x282958: ;
label_0x282ae0: ;
label_0x282b6c: ;
label_0x282b7c: ;
label_0x282b8c: ;
label_0x282b90: ;
label_0x282c38: ;
label_0x282cac: ;
    return;
}

// [0x282d38..0x282ddc]
- (void)removeFallback {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(fallback));
    r2 = DYMsg(r1, @selector(removeFromSuperview));
    r3 = DYMsg(self, @selector(setFallback:), 0);
    r4 = DYMsg(self, @selector(fallbackSlot));
    if (!r4) goto label_0x282dc8;
    r5 = DYMsg(self, @selector(slotInteraction));
    r6 = DYMsg(self, @selector(fallbackSlot));
    r7 = DYMsg(r6, @selector(setUserInteractionEnabled:), r5);
    r8 = DYMsg(self, @selector(slotAccessibility));
    r9 = DYMsg(self, @selector(fallbackSlot));
    r10 = DYMsg(r9, @selector(setAccessibilityElementsHidden:), r8);
    DYMsg(self, @selector(setFallbackSlot:), 0);
    return;

label_0x282dc8: ;
    return;
}

// [0x282ddc..0x282f98]
- (void)refreshScores {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v2;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x282e24;
    r2 = DYMsg(self, @selector(prefersLocal));
    if ((r2 & 1)) goto label_0x282e24;
    r3 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues");
    if (!r3) goto label_0x282e24;
    r4 = DYMsg(self, @selector(loading));
    if ((r4 & 1)) goto label_0x282e24;
    r5 = DYMsg(self, @selector(loadingMore));
    if ((r5 & 1)) goto label_0x282e24;
    r6 = DYMsg(self, @selector(inFlight));
    if (!(r6 & 1)) goto label_0x282e2c;

label_0x282e24: ;
    return;

label_0x282e2c: ;
    r7 = DYMsg(self, @selector(contextMissing));
    if (!r7) goto label_0x282e74;
    r8 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r9 = DYMsg(r8, @selector(systemUptime));
    r10 = DYMsg(self, @selector(setContextDeadline:), v2);

label_0x282e5c: ;
    DYMsg(self, @selector(tick));
    return;
    r11 = DYMsg(self, @selector(opened));
    if (!r11) goto label_0x282e24;
    r12 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r13 = DYMsg(r12, @selector(systemUptime));
    r14 = DYMsg(self, @selector(setLastRequest:), v2);
    r15 = DYMsg(self, @selector(ticket));
    r16 = DYMsg(self, @selector(setTicket:), (r15 + 1));
    r17 = DYMsg(self, @selector(client));
    r18 = DYMsg(r17, @selector(cancel));
    r19 = DYMsg(self, @selector(setRequested:), 0);
    r20 = DYMsg(self, @selector(setRetryAt:), 0);
    r21 = DYMsg(self, @selector(setReadFailed:), 0);
    r22 = DYMsg(self, @selector(setAuthMissing:), 0);
    r23 = DYMsg(self, @selector(anchor));
    r24 = DYMsg(self, @selector(loadScores:), r23);
    r25 = DYMsg(self, @selector(push));
    if (!r25) goto label_0x282e5c;
    r26 = DYMsg(self, @selector(push));
    r27 = DYMsg(r26, @selector(receiving));
    if ((r27 & 1)) goto label_0x282f90;
    r28 = DYMsg(self, @selector(push));
    r29 = DYMsg(r28, @selector(connecting));
    if ((r29 & 1)) goto label_0x282e5c;
    r30 = DYMsg(self, @selector(push));
    r31 = DYMsg(self, @selector(room));
    r32 = DYMsg(self, @selector(anchor));
    r33 = DYMsg(r30, @selector(connectAudienceRoom:anchor:), r31, r32);
    goto label_0x282e58;

label_0x282e58: ;
label_0x282e74: ;
label_0x282f90: ;
    return;
}

// [0x282f98..0x283624]
- (void)openProfileRow:(id)openProfileRow from:(id)from {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x18, local_0x48, local_0x98, local_0xa0, local_0xa8, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x283014;
    r2 = DYMsg(self, @selector(sheet));
    r3 = DYMsg(self, @selector(stopped));
    if ((r3 & 1)) goto label_0x282ffc;
    r4 = DYMsg(self, @selector(fallback));
    if (from == r4) goto label_0x283030;

label_0x282ffc: ;
    r5 = DYMsg(from, @selector(showProfileMessage:), @"观众榜已变化，请重新打开后再试");
    r6 = hook_or_fn_0x192488(@"观众榜已变化，请重新打开后再试", @"观众榜已变化，请重新打开后再试");
    if (stack_chk_guard != v8) goto label_0x2835e4;
    return;

label_0x283030: ;
    r7 = DYMsg(from, @selector(window));
    if (!r7) goto label_0x282ffc;
    r8 = DYMsg(self, @selector(openingProfile));
    if (!(r8 & 1)) goto label_0x283064;
    goto label_0x283004;

label_0x283064: ;
    r9 = DYMsg(self, @selector(prefersOriginal));
    if ((r9 & 1)) goto label_0x28307c;
    r10 = DYMsg(self, @selector(prefersLocal));
    if (!(r10 & 1)) goto label_0x283088;

label_0x28307c: ;
    goto label_0x283004;
    r11 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if (!r11) goto label_0x28310c;
    r12 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues");
    if (!r12) goto label_0x28310c;
    r13 = DYMsg(self, @selector(revision));
    if (r13 != g_data_0x88e660) goto label_0x283118;
    r14 = DYMsg(self, @selector(owner));
    r15 = hook_or_fn_0x191df0(r14);
    r16 = DYMsg(r14, @selector(isEqual:), ((r15 == 0) ? DYVal(@"" ) : DYVal(r15)));
    if (!r16) goto label_0x283118;
    r17 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r18 = DYMsg(r17, @selector(applicationState));
    if (!r18) goto label_0x283124;
    goto label_0x283004;

label_0x28310c: ;
    goto label_0x283004;

label_0x283118: ;
    goto label_0x283004;
    r19 = hook_or_fn_0x285284(r2, 0);
    if (!r19) goto label_0x283274;
    r20 = DYMsg(self, @selector(room));
    r21 = hook_or_fn_0x279ef8(r2, r20);
    if (!r21) goto label_0x283280;
    r22 = DYMsg(openProfileRow, @selector(objectForKeyedSubscript:), @"uid");
    r23 = hook_or_fn_0x2a1c1c(r22, r20, @"uid");
    r24 = DYMsg(self, @selector(snapshot));
    r25 = DYMsg(self, @selector(scores));
    r26 = DYMsg(self, @selector(mergedPushedScores));
    r27 = hook_or_fn_0x285f70(r24, r25, r26, 0);
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0xf8, 16);
    if (!r28) goto label_0x28326c;

label_0x28320c: ;

label_0x283210: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x283220;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x283220: ;
    if (!r23) goto label_0x283254;
    r30 = DYMsg(r23[0], @selector(objectForKeyedSubscript:), @"uid");
    r31 = DYMsg(r23, @selector(isEqual:), r30);
    if (r31) goto label_0x28328c;
    if ((0 + 1) < r28) goto label_0x283210;
    r32 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0xf8, 16);
    if (r32) goto label_0x28320c;

label_0x28326c: ;
    goto label_0x283294;

label_0x283274: ;
    goto label_0x283004;

label_0x283280: ;
    goto label_0x283004;

label_0x28328c: ;
    r33 = DYMsg(0, @selector(objectForKeyedSubscript:), @"hidden");
    r34 = DYMsg(r33, @selector(boolValue));
    if (!(r34 & 1)) goto label_0x2832c4;
    if (0) goto label_0x2833b0;
    goto label_0x2833e0;

label_0x2832c4: ;
    r35 = DYMsg(0, @selector(objectForKeyedSubscript:), @"profileHidden");
    r36 = DYMsg(r35, @selector(boolValue));
    if (!(r36 & 1)) goto label_0x2832ec;
    goto label_0x283334;
    r37 = DYMsg(openProfileRow, @selector(objectForKeyedSubscript:), @"hidden");
    r38 = DYMsg(r37, @selector(boolValue));
    if (!(r38 & 1)) goto label_0x283310;
    goto label_0x283330;

label_0x283310: ;
    r39 = DYMsg(openProfileRow, @selector(objectForKeyedSubscript:), @"profileHidden");
    r40 = DYMsg(r39, @selector(boolValue));
    if (!0) goto label_0x2833e0;
    if ((r40 & 1)) goto label_0x2833b0;
    r41 = DYMsg(0, @selector(objectForKeyedSubscript:), @"sec");
    r42 = hook_or_fn_0x2a18cc(r41, @"sec");
    r43 = DYMsg(openProfileRow, @selector(objectForKeyedSubscript:), @"sec");
    r44 = hook_or_fn_0x2a18cc(r43, @"sec");
    r45 = DYMsg(r42, @selector(isEqual:), r44);
    if (!(r45 & 1)) goto label_0x2833e0;

label_0x2833b0: ;
    r46 = DYMsg(0, @selector(mutableCopy));
    r47 = DYMsg(openProfileRow, @selector(objectForKeyedSubscript:), @"hidden");
    r48 = DYMsg(r47, @selector(boolValue));
    if (!r48) goto label_0x283400;
    goto label_0x283428;

label_0x2833e0: ;
    r49 = DYMsg(from, @selector(showProfileMessage:), @"用户资料已变化，请刷新榜单后重试");
    r50 = hook_or_fn_0x192488(@"暂时无法打开该用户主页，请稍后重试", @"用户资料已变化，请刷新榜单后重试");
    goto label_0x2835d8;

label_0x283400: ;
    r51 = DYMsg(openProfileRow, @selector(objectForKeyedSubscript:), @"profileHidden");
    r52 = DYMsg(r51, @selector(boolValue));
    if (!r52) goto label_0x28343c;
    r53 = DYMsg(r46, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"profileHidden");

label_0x28343c: ;
    r54 = DYMsg(openProfileRow, @selector(objectForKeyedSubscript:), @"profileUnavailable");
    r55 = DYMsg(r54, @selector(boolValue));
    if (!r55) goto label_0x283474;
    r56 = DYMsg(r46, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"profileUnavailable");

label_0x283474: ;
    r57 = DYMsg(self, @selector(owner));
    r58 = DYMsg(self, @selector(room));
    r59 = DYMsg(self, @selector(revision));
    r60 = DYMsg(r2, @selector(window));
    *&local_0xa8 = /* weak */ self;
    r61 = DYMsg(self, @selector(fragment));
    *&local_0xa0 = /* weak */ r61;
    r62 = DYMsg(from, @selector(showProfileMessage:), @"正在打开用户主页…");
    r63 = DYMsg(self, @selector(setOpeningProfile:), 1);
    *&local_0x98 = /* weak */ from;
    r64 = hook_or_fn_0x2cbaa8(r46, r2, &local_0x48, &local_0x18);
    goto label_0x283010;

label_0x2835e4: ;
    goto label_0x283610;
    goto label_0x283614;
    goto label_0x283620;
    r65 = __Unwind_Resume(&local_0xa8);

label_0x283004: ;
label_0x283010: ;
label_0x283014: ;
label_0x283088: ;
label_0x283124: ;
label_0x283254: ;
label_0x283294: ;
label_0x2832ec: ;
label_0x283330: ;
label_0x283334: ;
label_0x283428: ;
label_0x2835d8: ;
label_0x283610: ;
label_0x283614: ;
label_0x283620: ;
    return;
}

// [0x283624..0x283e90]
- (void)showFallbackIn:(id)showFallbackIn page:(id)page {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105;
    DYVal local_0x10, local_0x38, local_0x60, local_0x88, local_0xb0;
    DYVal v0, v2, v29, v3, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!showFallbackIn) goto label_0x283864;
    r1 = hook_or_fn_0x285d9c(showFallbackIn, page, showFallbackIn, page);
    if (!(r1 & 1)) goto label_0x283864;
    r2 = DYMsg(self, @selector(sheet));
    if (!r2) goto label_0x283734;

label_0x283694: ;
    r3 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x283734;
    r5 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(NSClassFromString, @"LynxView"));
    if ((r5 & 1)) goto label_0x2836bc;
    r6 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(NSClassFromString, @"BDXLynxView"));
    if (!(r6 & 1)) goto label_0x283718;

label_0x2836bc: ;
    r7 = DYMsg(r2, @selector(superview));
    if (!r7) goto label_0x283718;
    r8 = DYMsg(r2, @selector(superview));
    r9 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if ((r10 & 1)) goto label_0x283718;
    r11 = DYMsg(r2, @selector(superview));

label_0x283718: ;
    r12 = DYMsg(r2, @selector(superview));
    if (r12) goto label_0x283694;
    if (!page) goto label_0x283828;
    if (!r11) goto label_0x283828;
    r13 = DYMsg(showFallbackIn, @selector(isDescendantOfView:), page);
    if (!r13) goto label_0x283828;
    r14 = DYMsg(page, @selector(isDescendantOfView:), r11);
    if (!r14) goto label_0x283828;
    r15 = hook_or_fn_0x285d9c(showFallbackIn, r11, r11);
    if (!(r15 & 1)) goto label_0x283828;
    r16 = DYMsg(showFallbackIn, @selector(bounds));
    r17 = DYMsg(showFallbackIn, @selector(convertRect:toView:), r11, v3);
    r18 = DYMsg(showFallbackIn, @selector(superview));
    if (!r18) goto label_0x283800;
    r19 = DYMsg(r18, @selector(clipsToBounds));
    if (r18 == r11) goto label_0x2837b8;
    if (!r19) goto label_0x2837d0;
    r20 = DYMsg(r18, @selector(bounds));
    r21 = DYMsg(r18, @selector(convertRect:toView:), r11, v3);
    r22 = DYCallSDK(CGRectIntersection, r21, r11, r11);
    r23 = DYCallSDK(CGRectIsEmpty, r22, r11, r11);
    if ((r23 & 1)) goto label_0x283e1c;
    if (r18 == r11) goto label_0x283800;
    r24 = DYMsg(r18, @selector(superview));
    if (r24) goto label_0x2837a4;
    r25 = DYMsg(page, @selector(bounds));
    if (d10 >= (d2 * 0.6)) goto label_0x283830;

label_0x283828: ;
    r26 = DYCallSDK(CGRectIsNull, showFallbackIn);
    if ((r26 & 1)) goto label_0x283854;
    r27 = DYCallSDK(CGRectIsEmpty, r26);
    if (!r27) goto label_0x283888;

label_0x283854: ;
    r28 = DYMsg(self, @selector(removeFallback));
    goto label_0x28386c;

label_0x283864: ;
    r29 = DYMsg(r24, @selector(removeFallback));
    return;

label_0x283888: ;
    r30 = DYMsg(self, @selector(fallbackSlot));
    if (r30 == showFallbackIn) goto label_0x2838a8;
    goto label_0x2838dc;

label_0x2838a8: ;
    r31 = DYMsg(self, @selector(fallback));
    r32 = DYMsg(r31, @selector(superview));
    if (r32 == r11) goto label_0x283b58;

label_0x2838dc: ;
    r33 = DYMsg(self, @selector(removeFallback));
    r34 = DYMsg(self, @selector(setFallbackSlot:), showFallbackIn);
    r35 = DYMsg(showFallbackIn, @selector(isUserInteractionEnabled));
    r36 = DYMsg(self, @selector(setSlotInteraction:), r35);
    r37 = DYMsg(showFallbackIn, @selector(accessibilityElementsHidden));
    r38 = DYMsg(self, @selector(setSlotAccessibility:), r37);
    r39 = DYMsg(DYMsg(objc_getClass("DY778LAAudienceFallback"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r40 = DYMsg(self, @selector(setFallback:), r39);
    *(v29 - 0x90) = /* weak */ self;
    r41 = DYMsg(self, @selector(fallback));
    *(v29 - 0x98) = /* weak */ r41;
    r42 = DYMsg(self, @selector(fallback));
    r43 = DYMsg(r42, @selector(setOpenProfile:), (v29 - 0xc8));
    r44 = DYMsg(self, @selector(fallback));
    r45 = DYMsg(r44, @selector(setRefresh:), &local_0xb0);
    r46 = DYMsg(self, @selector(fallback));
    r47 = DYMsg(r46, @selector(setLoadMore:), &local_0x88);
    r48 = DYMsg(self, @selector(fallback));
    r49 = DYMsg(r48, @selector(setShowOriginal:), &local_0x60);
    r50 = DYMsg(self, @selector(fallback));
    r51 = DYMsg(r50, @selector(setSwitchRank:), &local_0x38);
    r52 = DYMsg(self, @selector(fallback));
    r53 = DYMsg(r11, @selector(addSubview:), r52);
    r54 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r52, (v29 - 0x90), r52);
    if ((r54 & 1)) goto label_0x283b30;
    r55 = DYMsg(self, @selector(fallback));
    r56 = DYMsg(r55, @selector(setAlpha:), 0.0);
    r57 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x10, v3);
    r58 = DYMsg(self, @selector(prefersOriginal));
    if (!r58) goto label_0x283b70;
    r59 = DYMsg(self, @selector(slotInteraction));
    goto label_0x283b74;

label_0x283b70: ;
    r60 = DYMsg(showFallbackIn, @selector(setUserInteractionEnabled:), 0);
    r61 = DYMsg(self, @selector(prefersOriginal));
    if (!r61) goto label_0x283b90;
    r62 = DYMsg(self, @selector(slotAccessibility));
    goto label_0x283b94;

label_0x283b90: ;

label_0x283b94: ;
    r63 = DYMsg(showFallbackIn, @selector(setAccessibilityElementsHidden:), v2);
    r64 = DYMsg(self, @selector(prefersLocal));
    r65 = DYMsg(self, @selector(fallback));
    r66 = DYMsg(r65, @selector(setLocalMode:), r64);
    r67 = DYMsg(self, @selector(prefersOriginal));
    r68 = DYMsg(self, @selector(fallback));
    r69 = DYMsg(r68, @selector(setOriginalMode:), r67);
    r70 = DYMsg(self, @selector(fallback));
    r71 = DYMsg(r70, @selector(adoptHostStyle:), showFallbackIn);
    r72 = DYMsg(self, @selector(fallback));
    r73 = DYMsg(r72, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r74 = DYMsg(self, @selector(fallback));
    r75 = DYMsg(r11, @selector(bringSubviewToFront:), r74);
    r76 = DYMsg(self, @selector(prefersLocal));
    if (!r76) goto label_0x283c98;
    r77 = DYMsg(self, @selector(fallback));
    r78 = DYMsg(r77, @selector(setHasMore:), 0);
    r79 = DYMsg(self, @selector(fallback));
    r80 = DYMsg(self, @selector(sheet));
    r81 = DYMsg(self, @selector(contextMissing));
    if (!(r81 & 1)) goto label_0x283d2c;
    goto label_0x283d40;

label_0x283c98: ;
    r82 = DYMsg(r81, @selector(snapshot));
    r83 = DYMsg(r81, @selector(scores));
    r84 = DYMsg(r81, @selector(mergedPushedScores));
    r85 = DYMsg(self, @selector(waitingForScore));
    r86 = hook_or_fn_0x285f70(r82, r83, r84, r85);
    r87 = DYMsg(self, @selector(contextMissing));
    if (!r87) goto label_0x283d60;
    r88 = DYMsg(self, @selector(fallback));
    r89 = DYMsg(self, @selector(loading));
    r90 = DYMsg(r88, @selector(updateContextWaiting:), r89);
    goto label_0x283e10;

label_0x283d2c: ;
    r91 = DYMsg(v8, @selector(room));
    r92 = DYMsg(r86, @selector(updateRoomGifts:room:), r88, r91);
    if ((self & 1)) goto label_0x283d50;
    goto label_0x28385c;

label_0x283d60: ;
    r93 = DYMsg(self, @selector(hasMore));
    r94 = DYMsg(self, @selector(fallback));
    r95 = DYMsg(r94, @selector(setHasMore:), r93);
    r96 = DYMsg(self, @selector(loadingMore));
    if (!(r96 & 1)) goto label_0x283d9c;
    goto label_0x283dac;

label_0x283d9c: ;
    r97 = DYMsg(self, @selector(retryAt));

label_0x283dac: ;
    r98 = DYMsg(self, @selector(fallback));
    r99 = DYMsg(r98, @selector(setLoadingMore:), (d0 > 0.0));
    r100 = DYMsg(self, @selector(fallback));
    r101 = DYMsg(self, @selector(loading));
    r102 = DYMsg(self, @selector(readFailed));
    r103 = DYMsg(self, @selector(authMissing));
    r104 = DYMsg(r100, @selector(updateRows:loading:failed:authMissing:), r86, r101, r102, r103);
    goto label_0x28385c;

label_0x283e1c: ;
    goto label_0x283830;
    goto label_0x283e68;
    goto label_0x283e88;
    goto label_0x283e64;
    goto label_0x283e6c;
    goto label_0x283e70;
    goto label_0x283e74;
    goto label_0x283e78;

label_0x283e64: ;

label_0x283e78: ;
    r105 = __Unwind_Resume(v0);

label_0x283734: ;
label_0x2837a4: ;
label_0x2837b8: ;
label_0x2837d0: ;
label_0x283800: ;
label_0x283830: ;
label_0x28385c: ;
label_0x28386c: ;
label_0x283b30: ;
label_0x283b58: ;
label_0x283b74: ;
label_0x283d40: ;
label_0x283d50: ;
label_0x283e10: ;
label_0x283e68: ;
label_0x283e6c: ;
label_0x283e70: ;
label_0x283e74: ;
label_0x283e88: ;
    return;
}

// [0x283e90..0x283f08]
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x283ed0;
    r2 = DYMsg(self, @selector(ticking));
    if ((r2 & 1)) goto label_0x283ed0;
    r3 = DYMsg(self, @selector(setTicking:), 1);
    r4 = DYMsg(self, @selector(updateVisiblePage));
    r5 = DYMsg(self, @selector(setTicking:), 0);
    if (0) goto label_0x283ed8;

label_0x283ed0: ;
    return;

label_0x283ed8: ;
    r6 = DYCallSDK(objc_exception_rethrow);
    goto label_0x283ef0;
    if (!0) goto label_0x283ef4;

label_0x283ef0: ;
    r7 = DYCallSDK(objc_end_catch);
    r8 = __Unwind_Resume(r6);
    r9 = DYCallSDK(objc_terminate, r8);
    r10 = DYCallSDK(objc_begin_catch, r9);
    goto label_0x283ec4;

label_0x283ec4: ;
label_0x283ef4: ;
    return;
}

// [0x283f08..0x284e58]
- (void)updateVisiblePage {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222;
    DYVal local_0x100, local_0x140, local_0x1c0, local_0x240, local_0x250, local_0x260, local_0x30, local_0x70, local_0xbf, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(stopped));
    if (!(r1 & 1)) goto label_0x283f40;
    if (stack_chk_guard != stack_chk_guard) goto label_0x284e54;
    return;

label_0x283f40: ;
    r2 = DYMsg(self, @selector(fragment));
    if (!r2) goto label_0x283fec;
    r3 = hook_or_fn_0x285110(r2);
    if (!r3) goto label_0x283fec;
    r4 = DYMsg(self, @selector(revision));
    if (r4 != g_data_0x88e660) goto label_0x283fec;
    r5 = DYMsg(self, @selector(owner));
    r6 = hook_or_fn_0x191df0(r5);
    r7 = DYMsg(r5, @selector(isEqual:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    if (!(r7 & 1)) goto label_0x283ff0;
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(applicationState));
    if (!r9) goto label_0x284014;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x284e54;
    DYMsg(self, @selector(leaveTab));
    return;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x284e54;
    DYMsg(self, @selector(stop));
    return;

label_0x284014: ;
    r10 = DYMsg(self, @selector(sheet));
    r11 = DYMsg(r10, @selector(window));
    if (!r11) goto label_0x284478;

label_0x284044: ;
    r12 = DYMsg(self, @selector(sheet));
    r13 = DYMsg(r12, @selector(window));
    if (!r13) goto label_0x2844e4;
    r14 = DYMsg(self, @selector(sheet));
    r15 = hook_or_fn_0x285284(r14, &local_0xbf);
    if (!r15) goto label_0x28451c;
    r16 = DYMsg(self, @selector(prefersLocal));
    if (!r16) goto label_0x2840c0;
    r17 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", &local_0xbf);
    if ((r17 & 1)) goto label_0x2840c0;
    r18 = DYMsg(self, @selector(setPrefersLocal:), 0);
    r19 = DYMsg(self, @selector(prefersOriginal));
    if ((r19 & 1)) goto label_0x2840d8;
    r20 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", &local_0xbf, 0);
    if ((r20 & 1)) goto label_0x2840d8;
    r21 = DYMsg(self, @selector(setPrefersLocal:), 1);

label_0x2840d8: ;
    r22 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r23 = DYMsg(r22, @selector(systemUptime));
    r24 = DYMsg(self, @selector(setLastVisible:), v2);
    r25 = DYMsg(self, @selector(setPage:), r15);
    r26 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r15);
    r27 = DYMsg(r26, @selector(count));
    if (!r27) goto label_0x28422c;
    if (!-600) goto label_0x28422c;
    r28 = DYMsg(r26, @selector(lastObject));
    r29 = DYMsg(r26, @selector(removeLastObject));
    r30 = DYMsg(r28, @selector(isHidden));
    if ((r30 & 1)) goto label_0x2841e4;
    r31 = DYMsg(r28, @selector(alpha));
    if (d0 > 0.02) goto label_0x2841e4;
    r32 = DYCallSDK(objc_opt_isKindOfClass, r28, DYCallSDK(NSClassFromString, @"LynxListContainerView"), r15);
    if (!(r32 & 1)) goto label_0x2841c8;
    r33 = hook_or_fn_0x285d9c(r28, r15, r15);
    if (!r33) goto label_0x2841c8;
    r34 = DYMsg(r28, @selector(bounds));
    r35 = DYMsg(r15, @selector(bounds));
    if (d8 < (d2 * 0.6)) goto label_0x2841c8;
    r36 = DYMsg(r28, @selector(bounds));
    if (d3 >= 120) goto label_0x2841f0;

label_0x2841c8: ;
    r37 = DYMsg(r28, @selector(subviews));
    r38 = DYMsg(r26, @selector(addObjectsFromArray:), r37);
    goto label_0x284148;

label_0x2841f0: ;
    if (!0) goto label_0x284220;
    r39 = DYMsg(r28, @selector(bounds));
    r40 = DYMsg(r28, @selector(bounds));
    r41 = DYMsg(0, @selector(bounds));
    r42 = DYMsg(0, @selector(bounds));
    if ((d8 * d3) <= (d8 * d3)) goto label_0x2841e4;
    goto label_0x2841e0;
    r43 = DYMsg(self, @selector(sheet));
    r44 = DYMsg(self, @selector(room));
    r45 = hook_or_fn_0x279ef8(r43, r44);
    if (!r45) goto label_0x284598;
    r46 = DYMsg(self, @selector(setContextMissing:), 0);
    r47 = DYMsg(self, @selector(requested));
    if ((r47 & 1)) goto label_0x2842a4;
    r48 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r49 = DYMsg(r48, @selector(systemUptime));
    r50 = DYMsg(self, @selector(setLastRequest:), 0);

label_0x2842a4: ;
    r51 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"room");
    r52 = DYMsg(self, @selector(setRoom:), r51);
    r53 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"sec");
    r54 = hook_or_fn_0x2a18cc(r53, @"sec");
    r55 = DYMsg(self, @selector(setAnchorSec:), r54);
    r56 = DYMsg(self, @selector(setOpened:), 1);
    r57 = DYMsg(self, @selector(prefersLocal));
    if ((r57 & 1)) goto label_0x28456c;
    r58 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", 1);
    if (!(r58 & 1)) goto label_0x28456c;
    r59 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"uid");
    r60 = hook_or_fn_0x2a1c1c(r59, @"uid");
    r61 = DYMsg(self, @selector(loadScores:), r60);
    r62 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r63 = DYMsg(r62, @selector(systemUptime));
    r64 = DYMsg(self, @selector(inFlight));
    if (!r64) goto label_0x2843d4;
    r65 = DYMsg(self, @selector(requestDeadline));
    if (d8 < d0) goto label_0x2843d4;
    r66 = DYMsg(self, @selector(ticket));
    r67 = DYMsg(self, @selector(setTicket:), (r66 + 1));
    r68 = DYMsg(self, @selector(client));
    r69 = DYMsg(r68, @selector(cancel));
    r70 = DYMsg(self, @selector(setInFlight:), 0);
    r71 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), DYVal(NSURLErrorDomain), -1001, 0);
    r72 = DYMsg(self, @selector(audiencePageFailed:), r71);
    r73 = DYMsg(self, @selector(retryAt));
    if (d0 <= 0.0) goto label_0x284418;
    r74 = DYMsg(self, @selector(retryAt));
    if (d8 < d0) goto label_0x284418;
    r75 = DYMsg(self, @selector(pageOffset));
    r76 = DYMsg(self, @selector(setLoading:), (r75 == 0));
    r77 = DYMsg(self, @selector(loading));
    r78 = DYMsg(self, @selector(setLoadingMore:), (r75 == 0));
    r79 = DYMsg(self, @selector(requestAudiencePage));
    r80 = DYMsg(self, @selector(requested));
    if ((r80 & 1)) goto label_0x284438;
    r81 = DYMsg(self, @selector(loadingDeadline));
    if (d8 < d0) goto label_0x284438;
    r82 = DYMsg(self, @selector(setLoading:), 0);
    r83 = DYMsg(self, @selector(clearRows));
    r84 = DYMsg(self, @selector(showFallbackIn:page:), ((r28 == 0) ? DYVal(r15 ) : DYVal(r28)), r15);
    r85 = DYMsg(self, @selector(fallback));
    if (r85) goto label_0x284c94;
    r86 = DYMsg(self, @selector(prefersOriginal));
    if (!(r86 & 1)) goto label_0x2847e8;
    goto label_0x284c94;
    r87 = DYMsg(self, @selector(opened));
    if ((r87 & 1)) goto label_0x284044;
    r88 = DYMsg(self, @selector(container));
    r89 = hook_or_fn_0x285144(r88, ((r28 == 0) ? DYVal(r15 ) : DYVal(r28)), r15);
    if (r89) goto label_0x2844cc;
    r90 = hook_or_fn_0x19161c(r89, ((r28 == 0) ? DYVal(r15 ) : DYVal(r28)), r15);
    r91 = DYMsg(r90, @selector(viewIfLoaded));
    r92 = DYMsg(self, @selector(setSheet:), r91);
    if (r89) goto label_0x28403c;
    goto label_0x28403c;
    r93 = DYMsg(self, @selector(opened));
    if ((r93 & 1)) goto label_0x283ff0;
    r94 = DYMsg(DYVal(0)[0xef0], @selector(processInfo));
    r95 = DYMsg(r94, @selector(systemUptime));
    r96 = DYMsg(self, @selector(created));
    if ((d8 - d0) <= 5) goto label_0x283f2c;
    goto label_0x283ff0;

label_0x28451c: ;
    r97 = DYMsg(v0, @selector(leaveTab));
    if ((0 & 1)) goto label_0x284660;
    r98 = DYMsg(self, @selector(lastVisible));
    if (d0 == 0.0) goto label_0x284600;
    r99 = DYMsg(DYVal(0)[0xef0], @selector(processInfo));
    r100 = DYMsg(r99, @selector(systemUptime));
    r101 = DYMsg(self, @selector(lastVisible));
    if ((d9 - d0) <= 1.2) goto label_0x284600;
    goto label_0x284658;
    r102 = DYMsg(self, @selector(requested));
    if ((r102 & 1)) goto label_0x284708;
    r103 = DYMsg(self, @selector(inFlight));
    if ((r103 & 1)) goto label_0x284708;
    r104 = DYMsg(self, @selector(push));
    if (!r104) goto label_0x2846fc;
    goto label_0x284708;

label_0x284598: ;
    r105 = DYMsg(v0, @selector(opened));
    if (!r105) goto label_0x2845ac;
    r106 = DYMsg(self, @selector(leaveTab));
    r107 = DYMsg(self, @selector(setPage:), r94);
    r108 = DYMsg(self, @selector(setContextMissing:), 1);
    r109 = DYMsg(DYVal(0)[0xef0], @selector(processInfo));
    r110 = DYMsg(r109, @selector(systemUptime));
    r111 = DYMsg(self, @selector(contextDeadline));
    r112 = DYMsg(self, @selector(setLoading:), (d8 > d0));
    r113 = DYMsg(self, @selector(loading));
    r114 = DYMsg(self, @selector(setReadFailed:), (d8 > d0));
    r115 = DYMsg(self, @selector(clearRows));
    goto label_0x2847c4;
    r116 = DYMsg(self, @selector(lastVisible));
    if (d0 == 0.0) goto label_0x28461c;
    if (d8 == 0.0) goto label_0x284660;
    goto label_0x284660;

label_0x28461c: ;
    r117 = DYMsg(DYVal(0)[0xef0], @selector(processInfo));
    r118 = DYMsg(r117, @selector(systemUptime));
    r119 = DYMsg(self, @selector(created));
    if (d8 == 0.0) goto label_0x28464c;

label_0x28464c: ;
    if (d9 <= 6) goto label_0x284660;
    r120 = DYMsg(self, @selector(stop));
    goto label_0x2847e0;
    r121 = DYMsg(self, @selector(lastVisible));
    if (6 != 0.0) goto label_0x2847e0;
    r122 = DYMsg(DYVal(0)[0xef0], @selector(processInfo));
    r123 = DYMsg(r122, @selector(systemUptime));
    r124 = DYMsg(self, @selector(created));
    if ((d8 - 6) <= 5) goto label_0x2847e0;
    r125 = DYMsg(self, @selector(container));
    r126 = hook_or_fn_0x285144(r125);
    if (r126) goto label_0x2846dc;
    r127 = hook_or_fn_0x19161c(r126);
    r128 = DYMsg(r127, @selector(viewIfLoaded));
    r129 = DYMsg(self, @selector(setSheet:), r128);
    if (r126) goto label_0x2846f0;
    goto label_0x2847dc;
    r130 = DYMsg(self, @selector(retryAt));
    if (5 == 0.0) goto label_0x284780;
    r131 = DYMsg(self, @selector(ticket));
    r132 = DYMsg(self, @selector(setTicket:), (r131 + 1));
    r133 = DYMsg(self, @selector(client));
    r134 = DYMsg(r133, @selector(cancel));
    r135 = DYMsg(self, @selector(push));
    r136 = DYMsg(r135, @selector(close));
    r137 = DYMsg(self, @selector(setPush:), 0);
    r138 = DYMsg(self, @selector(setPushAnchor:), 0);
    r139 = DYMsg(self, @selector(setRequested:), 0);
    r140 = DYMsg(self, @selector(setInFlight:), 0);
    r141 = DYMsg(self, @selector(setRetryAt:), 0);
    r142 = DYMsg(self, @selector(setLoadingMore:), 0);
    r143 = DYMsg(self, @selector(setPendingRows:), 0);
    r144 = DYMsg(r127, @selector(objectForKeyedSubscript:), @"uid");
    r145 = hook_or_fn_0x2a1c1c(r144, @"uid");
    r146 = DYMsg(self, @selector(setAnchor:), r145);
    r147 = DYMsg(self, @selector(setLoading:), 0);
    r148 = DYMsg(self, @selector(clearRows));

label_0x2847c4: ;
    r149 = DYMsg(self, @selector(showFallbackIn:page:), ((r28 == 0) ? DYVal(r94 ) : DYVal(r28)), r94);

label_0x2847dc: ;
    goto label_0x283f2c;

label_0x2847e8: ;
    if (!r144) goto label_0x284c98;
    r150 = hook_or_fn_0x285f1c(r144, @"ui");
    r151 = hook_or_fn_0x285f1c(r150, @"children");
    r152 = hook_or_fn_0x2a1970(r151, @"children");
    r153 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r152);
    r154 = hook_or_fn_0x285f1c(r150, @"visibleCells", r152);
    r155 = hook_or_fn_0x2a1970(r154, @"visibleCells", r152);
    r156 = DYMsg(r155, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0x100), 16);
    if (!r156) goto label_0x284910;

label_0x2848a8: ;

label_0x2848ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2848bc;
    r157 = DYCallSDK(objc_enumerationMutation, r155);

label_0x2848bc: ;
    r158 = hook_or_fn_0x285f1c(v8[0], @"holdingUI");
    if (r158) goto label_0x2848ec;
    r159 = hook_or_fn_0x285f1c(v8[0], @"ui");
    if (!r159) goto label_0x2848f8;
    r160 = DYMsg(r153, @selector(addObject:), r159);
    if ((0 + 1) < r156) goto label_0x2848ac;
    r161 = DYMsg(r155, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0x100), 16);
    if (r161) goto label_0x2848a8;
    if (!r28) goto label_0x284950;
    r162 = DYCallSDK(objc_opt_isKindOfClass, r28, DYCallSDK(NSClassFromString, @"LynxView"), &local_0x100, (v29 - 0x100));
    if ((r162 & 1)) goto label_0x284958;
    r163 = DYMsg(r28, @selector(superview));
    if (r163) goto label_0x28492c;

label_0x284950: ;
    goto label_0x2849f4;

label_0x284958: ;
    r164 = hook_or_fn_0x285f1c(r163, @"templateRender");
    r165 = hook_or_fn_0x285f1c(r164, @"uiOwner");
    if (!r165) goto label_0x28499c;
    goto label_0x2849ec;

label_0x28499c: ;
    r166 = hook_or_fn_0x285f1c(r163, @"rendererContext");
    r167 = hook_or_fn_0x285f1c(r166, @"uiContext");
    r168 = hook_or_fn_0x285f1c(r167, @"uiOwner");
    r169 = hook_or_fn_0x285f1c(r168, @"uiHolder");
    r170 = hook_or_fn_0x2a1934(r169, @"uiHolder");
    r171 = DYMsg(r170, @selector(count));
    if (r171 > 0xfa0) goto label_0x284a58;
    r172 = DYMsg(r170, @selector(allValues));
    r173 = DYMsg(r153, @selector(addObjectsFromArray:), r172);
    r174 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r175 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r176 = DYMsg(r153, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x260, 16);
    if (!r176) goto label_0x284bd8;

label_0x284aa8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x284ab8;
    r177 = DYCallSDK(objc_enumerationMutation, r153);

label_0x284ab8: ;
    r178 = DYMsg(r175, @selector(containsObject:), v8[0]);
    if ((r178 & 1)) goto label_0x284bc0;
    r179 = DYMsg(r175, @selector(addObject:), v8[0]);
    r180 = DYCallSDK(NSSelectorFromString, @"itemKey", v8[0]);
    r181 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r180, v8[0]);
    if (!(r181 & 1)) goto label_0x284bc0;
    r182 = hook_or_fn_0x285f1c(v8[0], @"view", v8[0]);
    r183 = DYMsg(objc_getClass("UIView"), @selector(class));
    r184 = DYCallSDK(objc_opt_isKindOfClass, r182, r183, v8[0]);
    if (!(r184 & 1)) goto label_0x284bbc;
    if (r182 == r28) goto label_0x284bbc;
    r185 = DYMsg(r182, @selector(isDescendantOfView:), r28);
    if (!r185) goto label_0x284bbc;
    r186 = hook_or_fn_0x285d9c(r182, r28, r28);
    if (!r186) goto label_0x284bbc;
    r187 = DYMsg(r182, @selector(bounds));
    r188 = DYMsg(r28, @selector(bounds));
    if (d9 > (d2 * d10)) goto label_0x284bbc;
    r189 = DYMsg(r182, @selector(bounds));
    if (d3 > 36) goto label_0x284bbc;
    r190 = DYMsg(r182, @selector(bounds));
    if (d3 > d11) goto label_0x284bbc;
    r191 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x250, &local_0x240, 2);
    r192 = DYMsg(r174, @selector(addObject:), r191);
    if ((0 + 1) < r176) goto label_0x284aac;
    r193 = DYMsg(r153, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x260, 16);
    if (r193) goto label_0x284aa8;
    r194 = DYMsg(r174, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1c0, 16);
    if (!r194) goto label_0x284c94;

label_0x284c14: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x284c24;
    r195 = DYCallSDK(objc_enumerationMutation, r174);
    r196 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"view");
    r197 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"component");
    r198 = DYMsg(self, @selector(decorated));
    r199 = DYMsg(self, @selector(bindRow:component:seen:), r196, r197, r198);
    if ((0 + 1) < r194) goto label_0x284c18;
    r200 = DYMsg(r174, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1c0, 16);
    if (r200) goto label_0x284c14;

label_0x284c98: ;
    r201 = DYMsg(self, @selector(mergedPushedScores));
    r202 = DYMsg(self, @selector(snapshot));
    r203 = DYMsg(self, @selector(scores));
    r204 = hook_or_fn_0x285f70(r202, r203, r201, 0);
    r205 = DYMsg(r204, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x140, 16);
    if (!r205) goto label_0x284d8c;

label_0x284d18: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x284d28;
    r206 = DYCallSDK(objc_enumerationMutation, r204);

label_0x284d28: ;
    r207 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"hidden");
    r208 = DYMsg(r207, @selector(boolValue));
    if (!r208) goto label_0x284d50;
    goto label_0x284d70;
    r209 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"contribution");
    r210 = DYMsg(r209, @selector(length));
    if (!r210) goto label_0x284da0;
    if ((0 + 1) < r205) goto label_0x284d1c;
    r211 = DYMsg(r204, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x140, 16);
    if (r211) goto label_0x284d18;
    goto label_0x284dd4;
    r212 = DYMsg(r201, @selector(count));
    if (!r212) goto label_0x284dc8;
    r213 = DYMsg(self, @selector(waitingForScore));
    goto label_0x284dcc;

label_0x284dc8: ;

label_0x284dcc: ;
    r214 = DYMsg(self, @selector(prefersOriginal));
    if ((r214 & 1)) goto label_0x284e4c;
    r215 = DYMsg(self, @selector(fallback));
    if (!r215) goto label_0x284e48;
    r216 = DYMsg(self, @selector(loading));
    if ((r216 & 1)) goto label_0x284e48;
    r217 = DYMsg(self, @selector(loadingMore));
    if ((r217 & 1)) goto label_0x284e48;
    r218 = DYMsg(self, @selector(inFlight));
    if ((r218 & 1)) goto label_0x284e48;
    r219 = DYMsg(self, @selector(retryAt));
    if (d0 != 0.0) goto label_0x284e48;
    r220 = DYMsg(self, @selector(lastRequest));
    if (d0 <= 0.0) goto label_0x284e48;
    r221 = DYMsg(self, @selector(lastRequest));
    if ((d8 - d0) < d9) goto label_0x284e4c;
    r222 = DYMsg(self, @selector(refreshScores));
    goto label_0x284e4c;
    goto label_0x2847d4;

label_0x284e54: ;

label_0x283f2c: ;
label_0x283fec: ;
label_0x283ff0: ;
label_0x28403c: ;
label_0x2840c0: ;
label_0x284148: ;
label_0x2841e0: ;
label_0x2841e4: ;
label_0x284220: ;
label_0x28422c: ;
label_0x2843d4: ;
label_0x284418: ;
label_0x284438: ;
label_0x284478: ;
label_0x2844cc: ;
label_0x2844e4: ;
label_0x28456c: ;
label_0x2845ac: ;
label_0x284600: ;
label_0x284658: ;
label_0x284660: ;
label_0x2846dc: ;
label_0x2846f0: ;
label_0x2846fc: ;
label_0x284708: ;
label_0x284780: ;
label_0x2847d4: ;
label_0x2847e0: ;
label_0x2848ec: ;
label_0x2848f8: ;
label_0x284910: ;
label_0x28492c: ;
label_0x2849ec: ;
label_0x2849f4: ;
label_0x284a58: ;
label_0x284aac: ;
label_0x284bbc: ;
label_0x284bc0: ;
label_0x284bd8: ;
label_0x284c18: ;
label_0x284c24: ;
label_0x284c94: ;
label_0x284d1c: ;
label_0x284d50: ;
label_0x284d70: ;
label_0x284d8c: ;
label_0x284da0: ;
label_0x284dd4: ;
label_0x284e48: ;
label_0x284e4c: ;
    return;
}

// [0x284e58..0x284e6c]
- (id)sheet {
    return self->_sheet;
}

// [0x284e6c..0x284e70]
- (void)setSheet:(id)sheet {
    self->_sheet = sheet;
    return;
}

// [0x284e70..0x284e84]
- (id)page {
    return self->_page;
}

// [0x284e84..0x284e88]
- (void)setPage:(id)page {
    self->_page = page;
    return;
}

// [0x284e88..0x284e9c]
- (id)container {
    return self->_container;
}

// [0x284e9c..0x284ea0]
- (void)setContainer:(id)container {
    self->_container = container;
    return;
}

// [0x284ea0..0x284eb4]
- (id)fragment {
    return self->_fragment;
}

// [0x284eb4..0x284eb8]
- (void)setFragment:(id)fragment {
    self->_fragment = fragment;
    return;
}

// [0x284eb8..0x284ebc]
- (id)room {
    return self->_room;
}

// [0x284ebc..0x284ec0]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x284ec0..0x284ec4]
- (id)owner {
    return self->_owner;
}

// [0x284ec4..0x284ec8]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x284ec8..0x284ecc]
- (id)anchor {
    return self->_anchor;
}

// [0x284ecc..0x284ed0]
- (void)setAnchor:(id)anchor {
    self->_anchor = anchor;
    return;
}

// [0x284ed0..0x284ed4]
- (id)anchorSec {
    return self->_anchorSec;
}

// [0x284ed4..0x284ed8]
- (void)setAnchorSec:(id)anchorSec {
    self->_anchorSec = anchorSec;
    return;
}

// [0x284ed8..0x284edc]
- (id)pushAnchor {
    return self->_pushAnchor;
}

// [0x284edc..0x284ee0]
- (void)setPushAnchor:(id)pushAnchor {
    self->_pushAnchor = pushAnchor;
    return;
}

// [0x284ee0..0x284ee4]
- (NSUInteger)revision {
    return self->_revision;
}

// [0x284ee4..0x284ee8]
- (void)setRevision:(NSUInteger)revision {
    self->_revision = revision;
    return;
}

// [0x284ee8..0x284eec]
- (NSUInteger)ticket {
    return self->_ticket;
}

// [0x284eec..0x284ef0]
- (void)setTicket:(NSUInteger)ticket {
    self->_ticket = ticket;
    return;
}

// [0x284ef0..0x284ef4]
- (id)decorated {
    return self->_decorated;
}

// [0x284ef4..0x284f10]
- (void)setDecorated:(id)decorated {
    self->_decorated = decorated;
    return;
}

// [0x284f10..0x284f14]
- (id)timer {
    return self->_timer;
}

// [0x284f14..0x284f30]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x284f30..0x284f34]
- (id)client {
    return self->_client;
}

// [0x284f34..0x284f50]
- (void)setClient:(id)client {
    self->_client = client;
    return;
}

// [0x284f50..0x284f54]
- (id)push {
    return self->_push;
}

// [0x284f54..0x284f70]
- (void)setPush:(id)push {
    self->_push = push;
    return;
}

// [0x284f70..0x284f74]
- (id)scores {
    return self->_scores;
}

// [0x284f74..0x284f78]
- (void)setScores:(id)scores {
    self->_scores = scores;
    return;
}

// [0x284f78..0x284f7c]
- (id)snapshot {
    return self->_snapshot;
}

// [0x284f7c..0x284f80]
- (void)setSnapshot:(id)snapshot {
    self->_snapshot = snapshot;
    return;
}

// [0x284f80..0x284f84]
- (id)pendingRows {
    return self->_pendingRows;
}

// [0x284f84..0x284f88]
- (void)setPendingRows:(id)pendingRows {
    self->_pendingRows = pendingRows;
    return;
}

// [0x284f88..0x284f8c]
- (NSUInteger)nextOffset {
    return self->_nextOffset;
}

// [0x284f8c..0x284f90]
- (void)setNextOffset:(NSUInteger)nextOffset {
    self->_nextOffset = nextOffset;
    return;
}

// [0x284f90..0x284f94]
- (NSUInteger)pageOffset {
    return self->_pageOffset;
}

// [0x284f94..0x284f98]
- (void)setPageOffset:(NSUInteger)pageOffset {
    self->_pageOffset = pageOffset;
    return;
}

// [0x284f98..0x284f9c]
- (NSUInteger)refreshTarget {
    return self->_refreshTarget;
}

// [0x284f9c..0x284fa4]
- (void)setRefreshTarget:(NSUInteger)refreshTarget {
    self->_refreshTarget = refreshTarget;
    return;
}

// [0x284fa4..0x284fa8]
- (NSUInteger)pageFailures {
    return self->_pageFailures;
}

// [0x284fa8..0x284fac]
- (void)setPageFailures:(NSUInteger)pageFailures {
    self->_pageFailures = pageFailures;
    return;
}

// [0x284fac..0x284fb0]
- (BOOL)hasMore {
    return self->_hasMore;
}

// [0x284fb0..0x284fb4]
- (void)setHasMore:(BOOL)hasMore {
    self->_hasMore = hasMore;
    return;
}

// [0x284fb4..0x284fb8]
- (BOOL)loadingMore {
    return self->_loadingMore;
}

// [0x284fb8..0x284fbc]
- (void)setLoadingMore:(BOOL)loadingMore {
    self->_loadingMore = loadingMore;
    return;
}

// [0x284fbc..0x284fc0]
- (BOOL)inFlight {
    return self->_inFlight;
}

// [0x284fc0..0x284fc4]
- (void)setInFlight:(BOOL)inFlight {
    self->_inFlight = inFlight;
    return;
}

// [0x284fc4..0x284fcc]
- (double)retryAt {
    return self->_retryAt;
}

// [0x284fcc..0x284fd4]
- (void)setRetryAt:(double)retryAt {
    self->_retryAt = retryAt;
    return;
}

// [0x284fd4..0x284fd8]
- (double)requestDeadline {
    return self->_requestDeadline;
}

// [0x284fd8..0x284fdc]
- (void)setRequestDeadline:(double)requestDeadline {
    self->_requestDeadline = requestDeadline;
    return;
}

// [0x284fdc..0x284fe0]
- (id)fallback {
    return self->_fallback;
}

// [0x284fe0..0x284ffc]
- (void)setFallback:(id)fallback {
    self->_fallback = fallback;
    return;
}

// [0x284ffc..0x285010]
- (id)fallbackSlot {
    return self->_fallbackSlot;
}

// [0x285010..0x285014]
- (void)setFallbackSlot:(id)fallbackSlot {
    self->_fallbackSlot = fallbackSlot;
    return;
}

// [0x285014..0x285018]
- (BOOL)slotInteraction {
    return self->_slotInteraction;
}

// [0x285018..0x28501c]
- (void)setSlotInteraction:(BOOL)slotInteraction {
    self->_slotInteraction = slotInteraction;
    return;
}

// [0x28501c..0x285020]
- (BOOL)slotAccessibility {
    return self->_slotAccessibility;
}

// [0x285020..0x285024]
- (void)setSlotAccessibility:(BOOL)slotAccessibility {
    self->_slotAccessibility = slotAccessibility;
    return;
}

// [0x285024..0x285028]
- (BOOL)prefersOriginal {
    return self->_prefersOriginal;
}

// [0x285028..0x28502c]
- (void)setPrefersOriginal:(BOOL)prefersOriginal {
    self->_prefersOriginal = prefersOriginal;
    return;
}

// [0x28502c..0x285030]
- (BOOL)prefersLocal {
    return self->_prefersLocal;
}

// [0x285030..0x285034]
- (void)setPrefersLocal:(BOOL)prefersLocal {
    self->_prefersLocal = prefersLocal;
    return;
}

// [0x285034..0x285038]
- (BOOL)openingProfile {
    return self->_openingProfile;
}

// [0x285038..0x28503c]
- (void)setOpeningProfile:(BOOL)openingProfile {
    self->_openingProfile = openingProfile;
    return;
}

// [0x28503c..0x285040]
- (BOOL)opened {
    return self->_opened;
}

// [0x285040..0x285044]
- (void)setOpened:(BOOL)opened {
    self->_opened = opened;
    return;
}

// [0x285044..0x285048]
- (BOOL)requested {
    return self->_requested;
}

// [0x285048..0x28504c]
- (void)setRequested:(BOOL)requested {
    self->_requested = requested;
    return;
}

// [0x28504c..0x285050]
- (BOOL)loading {
    return self->_loading;
}

// [0x285050..0x285054]
- (void)setLoading:(BOOL)loading {
    self->_loading = loading;
    return;
}

// [0x285054..0x285058]
- (BOOL)authMissing {
    return self->_authMissing;
}

// [0x285058..0x28505c]
- (void)setAuthMissing:(BOOL)authMissing {
    self->_authMissing = authMissing;
    return;
}

// [0x28505c..0x285060]
- (BOOL)readFailed {
    return self->_readFailed;
}

// [0x285060..0x285064]
- (void)setReadFailed:(BOOL)readFailed {
    self->_readFailed = readFailed;
    return;
}

// [0x285064..0x285068]
- (BOOL)stopped {
    return self->_stopped;
}

// [0x285068..0x28506c]
- (void)setStopped:(BOOL)stopped {
    self->_stopped = stopped;
    return;
}

// [0x28506c..0x285070]
- (BOOL)contextMissing {
    return self->_contextMissing;
}

// [0x285070..0x285074]
- (void)setContextMissing:(BOOL)contextMissing {
    self->_contextMissing = contextMissing;
    return;
}

// [0x285074..0x285078]
- (BOOL)ticking {
    return self->_ticking;
}

// [0x285078..0x28507c]
- (void)setTicking:(BOOL)ticking {
    self->_ticking = ticking;
    return;
}

// [0x28507c..0x285080]
- (double)created {
    return self->_created;
}

// [0x285080..0x285084]
- (void)setCreated:(double)created {
    self->_created = created;
    return;
}

// [0x285084..0x285088]
- (double)lastVisible {
    return self->_lastVisible;
}

// [0x285088..0x28508c]
- (void)setLastVisible:(double)lastVisible {
    self->_lastVisible = lastVisible;
    return;
}

// [0x28508c..0x285090]
- (double)lastRequest {
    return self->_lastRequest;
}

// [0x285090..0x285094]
- (void)setLastRequest:(double)lastRequest {
    self->_lastRequest = lastRequest;
    return;
}

// [0x285094..0x285098]
- (double)loadingDeadline {
    return self->_loadingDeadline;
}

// [0x285098..0x28509c]
- (void)setLoadingDeadline:(double)loadingDeadline {
    self->_loadingDeadline = loadingDeadline;
    return;
}

// [0x28509c..0x2850a4]
- (double)contextDeadline {
    return self->_contextDeadline;
}

// [0x2850a4..0x2850ac]
- (void)setContextDeadline:(double)contextDeadline {
    self->_contextDeadline = contextDeadline;
    return;
}


@end
