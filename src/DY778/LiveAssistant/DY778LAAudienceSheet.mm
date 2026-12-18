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
    return [(id)v8 displayChanged:arg2];
}

// [0x280bbc..0x280c00]
DYVal hook_or_fn_0x280bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 reloadData];
    r3 = [arg0[0x20] table];
    r4 = [(id)r3 layoutIfNeeded];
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
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x285188;
    r3 = [(id)arg0 viewIfLoaded];
    goto label_0x285268;

label_0x285188: ;
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x2851b0;
    r6 = [UIWindow class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x285260;
    r8 = [@[@"viewControllerOfContainer", @"viewController", @"containerView", @"kitView", @"view"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r8) goto label_0x285258;

label_0x2851d4: ;
    if ((*v8) == (*v8)) goto label_0x2851e4;
    r9 = DY_SDK_CALL(objc_enumerationMutation, @[@"viewControllerOfContainer", @"viewController", @"containerView", @"kitView", @"view"]);
    r10 = hook_or_fn_0x285f1c(arg0, (*v8)[0]);
    r11 = [UIViewController class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x285220;
    r13 = [(id)r10 viewIfLoaded];

label_0x285220: ;
    r14 = [UIView class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x285240;
    r16 = [UIWindow class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r16);
    if (!(r17 & 1)) goto label_0x285268;
    if ((0 + 1) < r8) goto label_0x2851d8;
    r18 = [@[@"viewControllerOfContainer", @"viewController", @"containerView", @"kitView", @"view"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r18) goto label_0x2851d4;

label_0x285258: ;
    goto label_0x285268;
    if ((*stack_chk_guard) != v8) goto label_0x285280;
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
    r1 = [NSMutableDictionary new];
    r2 = [NSMutableArray new];
    r3 = [NSMutableArray arrayWithObject:arg0];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x285628;
    if (!600) goto label_0x285628;
    r5 = [(id)r3 lastObject];
    r6 = [(id)r3 removeLastObject];
    r7 = [(id)r5 isHidden];
    if ((r7 & 1)) goto label_0x285370;
    r8 = [(id)r5 alpha];
    if (d0 > 0.02) goto label_0x285370;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, r5, "dy778.audience.overlay", arg0);
    if (!r9) goto label_0x28537c;

label_0x285370: ;
    goto label_0x285320;

label_0x28537c: ;
    if (!(0 & 1)) goto label_0x28538c;
    goto label_0x285460;

label_0x28538c: ;
    r10 = [@[@"url", @"bdx_URL"] countByEnumeratingWithState:&local_0xc0 objects:&local_0x188 count:16];
    if (!r10) goto label_0x28545c;

label_0x2853bc: ;
    if ((*v8) == (*&local_0xc0)) goto label_0x2853d4;
    r11 = DY_SDK_CALL(objc_enumerationMutation, @[@"url", @"bdx_URL"]);

label_0x2853d4: ;
    r12 = hook_or_fn_0x285f1c(r5, v8[0]);
    r13 = [NSString class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13);
    if ((r14 & 1)) goto label_0x285420;
    r15 = hook_or_fn_0x285f1c(r12, @"absoluteString");

label_0x285420: ;
    r16 = hook_or_fn_0x286560();
    if ((r14 & 1)) goto label_0x285430;

label_0x285430: ;
    if ((0 + 1) < r10) goto label_0x2853c0;
    r17 = [@[@"url", @"bdx_URL"] countByEnumeratingWithState:&local_0xc0 objects:&local_0x188 count:16];
    if (r17) goto label_0x2853bc;
    goto label_0x285460;

label_0x28545c: ;
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, DY_SDK_CALL(NSClassFromString, @"BDXLynxSwiperCollectionView"));
    if (!(r18 & 1)) goto label_0x2854c8;
    r19 = hook_or_fn_0x285d9c(r5, (0 + 1));
    if (!r19) goto label_0x285370;
    r20 = [(id)r5 bounds];
    r21 = [(0 + 1) bounds];
    if (d8 < (d2 * d9)) goto label_0x285370;
    r22 = [(id)r5 bounds];
    if (d3 < 120) goto label_0x285370;
    if (!0) goto label_0x2855f8;
    goto label_0x285600;
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, DY_SDK_CALL(NSClassFromString, @"LynxListContainerView"));
    if (!(r23 & 1)) goto label_0x2854e4;
    goto label_0x285370;

label_0x2854e4: ;
    r24 = [(id)r5 subviews];
    r25 = [(id)r14 addObjectsFromArray:r24];
    r26 = hook_or_fn_0x2867f8(r5, r24);
    r27 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r28 = [(id)r26 stringByTrimmingCharactersInSet:r27];
    r29 = [(id)r28 length];
    if (!r29) goto label_0x285564;
    r30 = hook_or_fn_0x285d9c(r5, (0 + 1), r27);
    if (!r30) goto label_0x285564;
    r31 = [(id)r2 count];
    if (r31 hi 0x5f) goto label_0x285564;
    r32 = [(id)r2 addObject:r5];
    r33 = [(id)r28 length];
    if (!r33) goto label_0x285620;
    r34 = hook_or_fn_0x285d9c(r5, (0 + 1), r5);
    if (!r34) goto label_0x285620;
    r35 = [(id)r28 isEqual:@"在线观众"];
    if (!(r35 & 1)) goto label_0x28559c;
    goto label_0x285620;
    r36 = hook_or_fn_0x2869d8(r28, 0, @"在线观众");
    if (!r36) goto label_0x2855ec;
    r37 = [(id)r1 objectForKeyedSubscript:r36];
    if (!r37) goto label_0x2855e0;
    r38 = [(id)r5 bounds];
    r39 = [(id)r37 bounds];
    if (d8 <= d2) goto label_0x2855e8;

label_0x2855e0: ;
    r40 = [(id)r1 setObject:r5 forKeyedSubscript:r36];
    goto label_0x285620;
    r41 = hook_or_fn_0x286614(r5, 0, r5, r36);
    if (!r41) goto label_0x285620;
    r42 = [(id)r14 addObject:r41];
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
    r45 = [(id)r14 count];
    if (r45) goto label_0x2856a0;
    if (!(1 & 1)) goto label_0x2856a0;
    if (!(1 & 1)) goto label_0x2856e8;

label_0x2856a0: ;
    r46 = hook_or_fn_0x286544(0);
    if ((*stack_chk_guard) != v8) goto label_0x285d74;
    return 0;

label_0x2856e8: ;
    r47 = [(id)r1 objectForKeyedSubscript:@"贡献榜"];
    if (!r47) goto label_0x285830;
    r48 = [(id)r1 countByEnumeratingWithState:&local_0x70 objects:&local_0x108 count:16];
    if (!r48) goto label_0x285950;

label_0x285734: ;
    if ((*v8) == (*v8)) goto label_0x285744;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x285744: ;
    r50 = [(id)r1 objectForKeyedSubscript:v8[0]];
    if (!r50) goto label_0x28580c;

label_0x285768: ;
    if (0 hi 2) goto label_0x28580c;
    r51 = hook_or_fn_0x2867f8(r50);
    r52 = hook_or_fn_0x2869d8(r51, &local_0x48);
    if ((0 & 1)) goto label_0x2857f4;
    r53 = [(id)r50 accessibilityTraits];
    if (0 != 2) goto label_0x2857f4;
    r54 = [UIControl class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r50, r54);
    if (!(r55 & 1)) goto label_0x2857d0;
    r56 = [(id)r50 isSelected];
    if (r56) goto label_0x2857f4;

label_0x2857d0: ;
    r57 = [(id)r50 superview];
    if (r57) goto label_0x285768;
    goto label_0x28580c;

label_0x2857f4: ;
    if (!0) goto label_0x285800;
    r58 = [0 isEqual:v8[0]];
    if (!r58) goto label_0x285924;

label_0x28580c: ;
    if ((0 + 1) < r48) goto label_0x285738;
    r59 = [(id)r1 countByEnumeratingWithState:&local_0x70 objects:&local_0x108 count:16];
    if (r59) goto label_0x285734;
    goto label_0x285954;

label_0x285830: ;
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x2856a0;
    r60 = [(id)r1 count];
    if (r60) goto label_0x2856a0;
    if (!r57) goto label_0x2856a0;
    if (9223372036854775807) goto label_0x2856a0;
    r61 = [NSMutableArray arrayWithObject:r57];
    r62 = [(id)r61 count];
    if (!r62) goto label_0x2859f8;
    if (!-300) goto label_0x2859f8;
    r63 = [(id)r61 lastObject];
    r64 = [(id)r61 removeLastObject];
    r65 = hook_or_fn_0x285d9c(r63, r57, r57);
    if (!r65) goto label_0x28590c;
    r66 = DY_SDK_CALL(objc_opt_isKindOfClass, r63, DY_SDK_CALL(NSClassFromString, @"LynxListContainerView"), r57);
    if (!(r66 & 1)) goto label_0x2858f0;
    if (0) goto label_0x285cf0;
    r67 = [(id)r63 bounds];
    r68 = [(id)r57 bounds];
    if (d8 < (d2 * 0.9)) goto label_0x2858e8;
    r69 = [(id)r63 bounds];
    if (d3 >= 120) goto label_0x285918;

label_0x2858e8: ;
    goto label_0x28590c;

label_0x2858f0: ;
    r70 = [(id)r63 subviews];
    r71 = [(id)r61 addObjectsFromArray:r70];
    goto label_0x285880;
    goto label_0x28590c;

label_0x285924: ;
    r72 = hook_or_fn_0x286544(0);
    goto label_0x285cc0;

label_0x285950: ;
    r73 = [(id)r1 keysSortedByValueUsingComparator:&local_0x48];
    r74 = [0 length];
    if (!r74) goto label_0x2859ac;
    r75 = [0 isEqual:@"贡献榜"];
    if (!(r75 & 1)) goto label_0x285a10;

label_0x2859ac: ;
    if (!r5) goto label_0x285a98;
    r76 = [(id)r5 isDragging];
    if ((r76 & 1)) goto label_0x285ca4;
    r77 = [(id)r5 isDecelerating];
    if ((r77 & 1)) goto label_0x285ca4;
    r78 = hook_or_fn_0x285f1c(r5, @"duringCustomScroll");
    r79 = [(id)r78 boolValue];
    if (!r79) goto label_0x285a54;
    goto label_0x285ca0;

label_0x2859f8: ;
    if (!0) goto label_0x285a30;
    r80 = [(id)r73 count];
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
    r83 = [(id)r5 superview];
    r84 = hook_or_fn_0x285f1c(r83, @"isScrolling");
    r85 = [(id)r84 boolValue];
    if (r85) goto label_0x285ca4;

label_0x285a98: ;
    if (!0) goto label_0x285adc;
    r86 = [0 length];
    if (!r86) goto label_0x285c94;
    r87 = [0 isEqual:@"贡献榜"];
    if (!(r87 & 1)) goto label_0x285ca4;
    r88 = hook_or_fn_0x286544(0, @"贡献榜");
    goto label_0x285cb8;
    r89 = [0 isEqual:@"贡献榜"];
    if (!(r89 & 1)) goto label_0x285ca4;
    r90 = [NSMutableArray arrayWithObject:(0 + 1)];

label_0x285b1c: ;
    r91 = [(id)r90 count];
    if (!r91) goto label_0x285cd0;
    if (!600) goto label_0x285cd0;
    r92 = [(id)r90 lastObject];
    r93 = [(id)r90 removeLastObject];
    r94 = [(id)r92 isHidden];
    if ((r94 & 1)) goto label_0x285b20;
    r95 = [(id)r92 alpha];
    if (d0 > d12) goto label_0x285b20;
    r96 = DY_SDK_CALL(objc_opt_isKindOfClass, r92, DY_SDK_CALL(NSClassFromString, @"LynxListContainerView"));
    if (!(r96 & 1)) goto label_0x285b70;
    r97 = hook_or_fn_0x285d9c(r92, DY_SDK_CALL(NSClassFromString, @"LynxListContainerView"));
    r98 = DY_SDK_CALL(objc_opt_isKindOfClass, r92, DY_SDK_CALL(NSClassFromString, @"LynxListContainerView"));
    if (!(r98 & 1)) goto label_0x285c64;
    r99 = hook_or_fn_0x285d9c(r92, DY_SDK_CALL(NSClassFromString, @"LynxListContainerView"));
    if (!r99) goto label_0x285c64;
    r100 = [(id)r92 bounds];
    r101 = [(id)r92 convertRect:v2 toView:v3];
    r102 = [(id)r92 superview];
    if (!r102) goto label_0x285c18;

label_0x285bb4: ;
    r103 = [(id)r102 clipsToBounds];
    if (r102 == v8) goto label_0x285bd4;
    if (r103) goto label_0x285bd4;
    goto label_0x285bf4;
    r104 = [(id)r102 bounds];
    r105 = [(id)r102 convertRect:9223372036854775807 toView:v3];
    r106 = DY_SDK_CALL(CGRectIntersection, r105, 9223372036854775807);

label_0x285bf4: ;
    if (r102 == 9223372036854775807) goto label_0x285c18;
    r107 = [(id)r102 superview];
    if (r107) goto label_0x285bb4;
    r108 = [(id)r107 bounds];
    if (d9 < (d2 * d13)) goto label_0x285c64;
    r109 = [(id)r92 bounds];
    r110 = [(id)r92 convertRect:r107 toView:v3];
    r111 = DY_SDK_CALL(CGRectGetMidX, r110, r107);
    r112 = [(id)r107 bounds];
    r113 = DY_SDK_CALL(CGRectGetMidX, r112, r107);
    if (120 ls d14) goto label_0x285c84;

label_0x285c64: ;
    r114 = [(id)r92 subviews];
    r115 = [(id)r90 addObjectsFromArray:r114];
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
    r117 = [(id)r90 count];
    if (!r117) goto label_0x285d4c;
    r118 = hook_or_fn_0x286544(0);
    goto label_0x285d60;

label_0x285cf0: ;
    r119 = hook_or_fn_0x286544(0);

label_0x285d0c: ;
    if (0) goto label_0x2856a0;
    goto label_0x2856b4;

label_0x285d24: ;
    r120 = [(id)r73 firstObject];
    r121 = [(id)r120 isEqual:@"贡献榜"];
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
    r1 = [UIWindow class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x285dd8;
    goto label_0x285dec;

label_0x285dd8: ;
    r3 = [(id)arg1 window];

label_0x285dec: ;
    r4 = [(id)arg0 window];
    if (!r4) goto label_0x285e44;
    r5 = [(id)arg0 window];
    if (r5 != r3) goto label_0x285e38;
    r6 = [(id)arg0 isHidden];
    if ((r6 & 1)) goto label_0x285e38;
    r7 = [(id)arg0 alpha];
    if (d0 <= 0.02) goto label_0x285e5c;

label_0x285e40: ;
    return 0;
    r8 = [(id)arg0 bounds];
    r9 = DY_SDK_CALL(CGRectIsEmpty, r8);
    if ((r9 & 1)) goto label_0x285e40;
    r10 = [(id)arg0 bounds];
    r11 = [(id)arg0 convertRect:arg1 toView:v3];
    r12 = [(id)arg0 superview];
    if (!r12) goto label_0x285f00;
    r13 = [(id)r12 isHidden];
    if ((r13 & 1)) goto label_0x285e3c;
    r14 = [(id)r12 alpha];
    if (d0 > d12) goto label_0x285e3c;
    r15 = [(id)r12 clipsToBounds];
    if (r12 == arg1) goto label_0x285eb8;
    if (!r15) goto label_0x285ed0;
    r16 = [(id)r12 bounds];
    r17 = [(id)r12 convertRect:arg1 toView:v3];
    r18 = DY_SDK_CALL(CGRectIntersection, r17, arg1);
    r19 = DY_SDK_CALL(CGRectIsEmpty, r18, arg1);
    if ((r19 & 1)) goto label_0x285e3c;
    if (r12 == arg1) goto label_0x285f00;
    r20 = [(id)r12 superview];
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
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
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
    r1 = [NSMutableArray new];
    r2 = [(id)arg0 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r2) goto label_0x286284;

label_0x285fd4: ;

label_0x285fd8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x285fe8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x285fe8: ;
    r4 = [v8[0] objectForKeyedSubscript:@"uid"];
    r5 = hook_or_fn_0x2a1c1c(r4, @"uid");
    if (!r5) goto label_0x286260;
    r6 = [v8[0] mutableCopy];
    r7 = [v8[0] objectForKeyedSubscript:@"hidden"];
    r8 = [(id)r7 boolValue];
    if (!(r8 & 1)) goto label_0x286044;
    goto label_0x2860c4;
    r9 = [(id)arg1 objectForKeyedSubscript:r5];
    r10 = [(id)r9 objectForKeyedSubscript:@"hidden"];
    r11 = [(id)r10 boolValue];
    if (!(r11 & 1)) goto label_0x286078;
    goto label_0x2860b4;
    r12 = [(id)arg2 objectForKeyedSubscript:r5];
    r13 = [(id)r12 objectForKeyedSubscript:1];
    r14 = [(id)r13 boolValue];
    r15 = [NSNumber numberWithBool:r14];
    r16 = [(id)r6 setObject:r15 forKeyedSubscript:@"hidden"];
    if (!(r14 & 1)) goto label_0x2860f4;
    goto label_0x286138;
    r17 = [(id)arg2 objectForKeyedSubscript:r5];
    r18 = [(id)arg2 objectForKeyedSubscript:r5];
    r19 = hook_or_fn_0x2862ac(0, r17, r18, @"hidden");

label_0x286138: ;
    r20 = hook_or_fn_0x2864c0(r19);
    r21 = [(id)r6 setObject:r20 forKeyedSubscript:@"contribution"];
    if (@"contribution" != 1) goto label_0x286198;
    r22 = [(id)r6 objectForKeyedSubscript:@"contribution"];
    r23 = [(id)r22 length];
    goto label_0x28619c;

label_0x286198: ;

label_0x28619c: ;
    r24 = [NSNumber numberWithInt:v2];
    r25 = [(id)r6 setObject:r24 forKeyedSubscript:@"pending"];
    if (!@"contribution") goto label_0x2861c8;

label_0x2861c8: ;
    r26 = [(id)r19 objectForKeyedSubscript:@"source"];
    r27 = hook_or_fn_0x2a18cc(r26, @"source");
    r28 = [(id)r6 setObject:r27 forKeyedSubscript:@"source"];
    r29 = [(id)r19 objectForKeyedSubscript:@"source"];
    r30 = [(id)r29 isEqual:@"pk_contribution"];
    r31 = [(id)r6 setObject:((r30 != 0) ? @"本场PK" : @"房间贡献") forKeyedSubscript:@"sourceLabel"];
    r32 = [(id)r1 addObject:r6];
    if ((0 + 1) < r2) goto label_0x285fd8;
    r33 = [(id)r12 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r33) goto label_0x285fd4;
    if ((*stack_chk_guard) != r2) goto label_0x2862a8;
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
    r1 = [NSArray arrayWithObjects:(v29 - 0x78) count:3];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xf8) count:16];
    if (!r2) goto label_0x286414;

label_0x28634c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28635c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x28635c: ;
    r4 = [v8[0] objectForKeyedSubscript:@"source"];
    r5 = hook_or_fn_0x2a18cc(r4, @"source");
    r6 = [(id)r5 isEqual:@"room_contribution"];
    if (!r6) goto label_0x2863f0;
    r7 = [v8[0] objectForKeyedSubscript:@"score"];
    r8 = hook_or_fn_0x2a19ac(r7, @"score");
    r9 = [(id)r8 length];
    if (r9) goto label_0x286488;
    goto label_0x2863f8;
    if ((0 + 1) < r2) goto label_0x286350;
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xf8) count:16];
    if (r10) goto label_0x28634c;

label_0x286414: ;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x30 objects:&local_0xb8 count:16];
    if (!r11) goto label_0x286480;

label_0x286434: ;
    if ((*v8) == (*v8)) goto label_0x286444;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x286444: ;
    r13 = hook_or_fn_0x2864c0(v8[0]);
    r14 = [(id)r13 length];
    if (r14) goto label_0x286488;
    if ((0 + 1) < r11) goto label_0x286438;
    r15 = [(id)r1 countByEnumeratingWithState:&local_0x30 objects:&local_0xb8 count:16];
    if (r15) goto label_0x286434;

label_0x286480: ;
    goto label_0x28648c;

label_0x28648c: ;
    if ((*stack_chk_guard) != v8) goto label_0x2864bc;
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
    r1 = [(id)arg0 objectForKeyedSubscript:@"source"];
    r2 = [(id)r1 isEqual:@"pk_contribution"];
    r3 = [(id)arg0 objectForKeyedSubscript:@"score"];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x286600;
    r3 = [(id)arg0 length];
    if (r3 hi 0x10000) goto label_0x286600;
    if (!4) goto label_0x286600;
    r4 = [(id)arg0 containsString:@"/audience_list_opt/"];
    if ((r4 & 1)) goto label_0x2865f4;
    r5 = [(id)arg0 containsString:@"/audience_list_rl3/"];
    if ((r5 & 1)) goto label_0x2865f4;
    r6 = [(id)arg0 stringByRemovingPercentEncoding];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x2865fc;
    r8 = [(id)r6 isEqual:arg0];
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
    r1 = [(id)arg0 isDragging];
    if ((r1 & 1)) goto label_0x28663c;
    r2 = [(id)arg0 isDecelerating];
    if (!(r2 & 1)) goto label_0x28665c;

label_0x28663c: ;
    return 0;

label_0x28665c: ;
    r3 = hook_or_fn_0x285f1c(arg0, @"duringCustomScroll");
    r4 = [(id)r3 boolValue];
    if (!(r4 & 1)) goto label_0x286684;
    goto label_0x2867d8;

label_0x286684: ;
    r5 = [(id)arg0 superview];
    r6 = hook_or_fn_0x285f1c(r5, @"isScrolling");
    r7 = [(id)r6 boolValue];
    if ((r7 & 1)) goto label_0x28663c;
    r8 = [(id)arg0 bounds];
    r9 = DY_SDK_CALL(CGRectGetMidX, r8, @"isScrolling");
    r10 = [(id)arg0 bounds];
    r11 = DY_SDK_CALL(CGRectGetMidY, r10, @"isScrolling");
    r12 = [(id)arg0 indexPathForItemAtPoint:v2];
    if (!r12) goto label_0x286708;
    r13 = [(id)arg0 cellForItemAtIndexPath:r12];
    if (!r13) goto label_0x286708;
    goto label_0x286780;

label_0x286708: ;
    r14 = [(id)arg0 superview];
    r15 = hook_or_fn_0x285f1c(r14, @"curIndexCell");
    r16 = [UICollectionViewCell class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x286778;
    r18 = [(id)r15 isDescendantOfView:arg0];
    if (!r18) goto label_0x286778;
    r19 = [(id)arg0 indexPathForCell:r15];
    goto label_0x28677c;

label_0x286778: ;

label_0x286780: ;
    if (!0) goto label_0x2867d4;
    if (!r19) goto label_0x2867d4;
    r20 = hook_or_fn_0x285d9c(0, arg0);
    if (!r20) goto label_0x2867d0;
    r21 = [0 bounds];
    r22 = [0 convertRect:arg0 toView:v3];
    r23 = [(id)arg0 bounds];
    if (d11 > (d2 * 0.9)) goto label_0x2867d0;
    r24 = DY_SDK_CALL(CGRectGetMidX, r23, arg0, arg0);
    if ((d2 * 0.9) <= 2) goto label_0x2867e0;

label_0x2867d0: ;
    goto label_0x286640;

label_0x2867e0: ;
    if (!arg1) goto label_0x2867ec;
    r25 = [(id)r19 item];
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
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x286850;
    r4 = [(id)r1 length];
    if (!r4) goto label_0x286850;
    goto label_0x2869c4;

label_0x286850: ;
    r5 = [NSAttributedString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r5);
    if (!(r6 & 1)) goto label_0x286888;
    r7 = [(id)r1 length];
    if (!r7) goto label_0x286888;
    r8 = [(id)r1 string];
    goto label_0x2869c4;

label_0x286888: ;
    r9 = hook_or_fn_0x285f1c(arg0, @"textRenderer");
    r10 = hook_or_fn_0x285f1c(r9, @"attrStr");
    if (r10) goto label_0x2868e0;
    r11 = hook_or_fn_0x285f1c(r9, @"textStorage");
    if (r10) goto label_0x2868f0;
    r12 = [NSAttributedString class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x286920;
    r14 = [(id)r11 length];
    if (!r14) goto label_0x286920;
    r15 = [(id)r11 string];
    goto label_0x28694c;

label_0x286920: ;
    r16 = [(id)arg0 accessibilityLabel];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x286954;
    r18 = [(id)arg0 accessibilityLabel];

label_0x28694c: ;
    goto label_0x2869c0;

label_0x286954: ;
    r19 = hook_or_fn_0x285f1c(arg0, @"accessibilityValue");
    r20 = [NSString class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x28698c;
    r22 = [(id)r19 length];
    if (!r22) goto label_0x28698c;
    goto label_0x2869b8;

label_0x28698c: ;
    r23 = hook_or_fn_0x285f1c(arg0, @"accessibilityHint");
    r24 = [NSString class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24);
    return ((cond != 0) ? r23 : 0);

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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x286a8c;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = [@[@"已选中,", @"已选中，"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x286a84;

label_0x286a4c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x286a5c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"已选中,", @"已选中，"]);
    r7 = [(id)r4 hasPrefix:(*v8)[0]];
    if (r7) goto label_0x286a94;
    if ((0 + 1) < r5) goto label_0x286a50;
    r8 = [@[@"已选中,", @"已选中，"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r8) goto label_0x286a4c;

label_0x286a84: ;
    goto label_0x286ae0;

label_0x286a8c: ;
    goto label_0x286bd0;
    r9 = [(*v8)[0] length];
    r10 = [(id)r4 substringFromIndex:r9];
    r11 = [NSCharacterSet whitespaceCharacterSet];
    r12 = [(id)r10 stringByTrimmingCharactersInSet:r11];
    if (!arg1) goto label_0x286ae0;
    *arg1 = 1;
    r13 = [@[@"贡献榜", @"高等级", @"千钻贡献", @"星守护"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r13) goto label_0x286bb4;

label_0x286b04: ;
    if ((*v8) == (*1)) goto label_0x286b14;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@"贡献榜", @"高等级", @"千钻贡献", @"星守护"]);

label_0x286b14: ;
    r15 = [(id)r12 isEqual:v8[0]];
    if (r15) goto label_0x286bbc;
    r16 = [(id)r12 hasPrefix:v8[0]];
    if (!r16) goto label_0x286b9c;
    r17 = [v8[0] length];
    r18 = [(id)r12 substringFromIndex:r17];
    r19 = [NSCharacterSet whitespaceCharacterSet];
    r20 = [(id)r18 stringByTrimmingCharactersInSet:r19];
    r21 = [(id)r20 hasPrefix:@"("];
    if ((r21 & 1)) goto label_0x286bc4;
    r22 = [(id)r20 hasPrefix:@"（"];
    if ((r22 & 1)) goto label_0x286bc4;
    if ((0 + 1) < r13) goto label_0x286b08;
    r23 = [@[@"贡献榜", @"高等级", @"千钻贡献", @"星守护"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r23) goto label_0x286b04;

label_0x286bb4: ;
    goto label_0x286bcc;
    goto label_0x286bcc;
    if ((*stack_chk_guard) != v8) goto label_0x286be8;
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
    r1 = [(id)arg1 bounds];
    r2 = [(id)arg1 convertRect:arg0[0x20] toView:v30];
    r3 = DY_SDK_CALL(CGRectGetMidX, arg1, arg1, arg0[0x20], v30);
    r4 = [(id)arg2 bounds];
    r5 = [(id)arg2 convertRect:arg0[0x20] toView:v30];
    r6 = DY_SDK_CALL(CGRectGetMidX, arg2, arg1, arg0[0x20], v30);
    return ((d8 <= d0) ? (d8 > d0) : 0);
}

// [0x286c60..0x286c9c]
DYVal hook_or_fn_0x286c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) openProfileRow:arg1 from:*(arg0 + 0x28)];
    return *(arg0 + 0x20);
}

// [0x286c9c..0x286cfc] // Refs: NSProcessInfo
DYVal hook_or_fn_0x286c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSProcessInfo processInfo];
    r2 = [(id)r1 systemUptime];
    r3 = [(id)*(arg0 + 0x20) setLoadingDeadline:arg2];
    r4 = [(id)*(arg0 + 0x20) refreshScores];
    return *(arg0 + 0x20);
}

// [0x286cfc..0x286d20]
DYVal hook_or_fn_0x286cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) loadMoreScores];
    return *(arg0 + 0x20);
}

// [0x286d20..0x286e0c] // Refs: NSProcessInfo
DYVal hook_or_fn_0x286d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [(id)*(arg0 + 0x20) prefersOriginal];
    r2 = [(id)*(arg0 + 0x20) setPrefersOriginal:arg2];
    r3 = [(id)*(arg0 + 0x20) prefersOriginal];
    if (!(r3 & 1)) goto label_0x286d68;
    goto label_0x286d70;
    r4 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", arg1, arg2, arg3);
    r5 = [(id)*(arg0 + 0x20) setPrefersLocal:0];
    r6 = [(id)*(arg0 + 0x20) clearRows];
    r7 = [(id)*(arg0 + 0x20) prefersOriginal];
    if ((r7 & 1)) goto label_0x286df4;
    r8 = [(id)*(arg0 + 0x20) prefersLocal];
    if ((r8 & 1)) goto label_0x286df8;
    r9 = [NSProcessInfo processInfo];
    r10 = [(id)r9 systemUptime];
    r11 = [(id)*(arg0 + 0x20) setLoadingDeadline:0];
    r12 = [(id)*(arg0 + 0x20) refreshScores];
    r13 = [(id)*(arg0 + 0x20) tick];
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
    r3 = [(id)*(arg0 + 0x20) prefersLocal];
    r4 = [(id)*(arg0 + 0x20) setPrefersLocal:arg2];
    r5 = [(id)*(arg0 + 0x20) setPrefersOriginal:0];
    r6 = [(id)*(arg0 + 0x20) clearRows];
    r7 = [(id)*(arg0 + 0x20) prefersLocal];
    if ((r7 & 1)) goto label_0x286ecc;
    r8 = [NSProcessInfo processInfo];
    r9 = [(id)r8 systemUptime];
    r10 = [(id)*(arg0 + 0x20) setLoadingDeadline:0];
    r11 = [(id)*(arg0 + 0x20) refreshScores];
    r12 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);

label_0x286ee0: ;
    return v0;

label_0x286ecc: ;
    return (DYVal)DYVal();
}

// [0x286ee8..0x286f1c]
DYVal hook_or_fn_0x286ee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) fallback];
    r2 = [(id)r1 setAlpha:1];
    return *(arg0 + 0x20);
}

// [0x286f1c..0x286ffc] // Refs: UIApplication
DYVal hook_or_fn_0x286f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x38), 0x88be65, arg2, arg3);
    if (!r1) goto label_0x286f60;
    if (r1 != *(arg0 + 0x40)) goto label_0x286fe8;

label_0x286f60: ;
    if (!arg0[0x20]) goto label_0x286fe8;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    if (r3) goto label_0x286fe8;
    r4 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if (!r4) goto label_0x286fe8;
    r5 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues");
    if (!r5) goto label_0x286fe8;
    if (arg0[0x48] != g_data_0x88e660) goto label_0x286fe8;
    r6 = hook_or_fn_0x191df0(r5);
    r7 = [arg0[0x28] isEqual:((r6 == 0) ? @"" : r6)];
    if (!r7) goto label_0x286fe8;
    r8 = hook_or_fn_0x279b04(arg0[0x20], arg0[0x30], ((r6 == 0) ? @"" : r6));
    goto label_0x286fec;

label_0x286fe8: ;
    return 0;

label_0x286fec: ;
    return (DYVal)DYVal();
}

// [0x286ffc..0x287050]
DYVal hook_or_fn_0x286ffc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) setOpeningProfile:0];
    if (!arg1) goto label_0x287030;
    r2 = [(id)*(arg0 + 0x20) stop];
    goto label_0x287044;
    r3 = [(id)*(*(arg0 + 0x20) + 0x28) showProfileMessage:@"主页未打开，请刷新榜单后重试"];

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
    r1 = [NSMutableArray arrayWithObject:arg0];
    r2 = [NSMutableArray new];
    r3 = [NSHashTable hashTableWithOptions:512];
    r4 = [(id)r1 count];
    if (!r4) goto label_0x287298;
    if (!120) goto label_0x287298;
    r5 = [(id)r1 lastObject];
    r6 = [(id)r1 removeLastObject];
    r7 = [(id)r3 containsObject:r5];
    if ((r7 & 1)) goto label_0x28728c;
    r8 = [(id)r3 addObject:r5];
    r9 = [@[@"dataset", @"lynxProps"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x260 count:16];
    if (!r9) goto label_0x287248;

label_0x287138: ;

label_0x28713c: ;
    if ((*v8) == v9) goto label_0x287154;
    r10 = DY_SDK_CALL(objc_enumerationMutation, @[@"dataset", @"lynxProps"]);

label_0x287154: ;
    r11 = hook_or_fn_0x285f1c(r5, v8[0]);
    r12 = hook_or_fn_0x2a1934(r11, v8[0]);
    r13 = [(id)r12 count];
    if (!r13) goto label_0x28721c;
    r14 = [(id)r2 addObject:r12];
    r15 = [@[@"rankInfo", @"rank_info", @"rankItem", @"item", @"data"] countByEnumeratingWithState:&local_0x90 objects:&local_0x1e0 count:16];
    if (!r15) goto label_0x28721c;

label_0x2871a8: ;
    if ((*v8) == (*v8)) goto label_0x2871b8;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @[@"rankInfo", @"rank_info", @"rankItem", @"item", @"data"]);

label_0x2871b8: ;
    r17 = [(id)r12 objectForKeyedSubscript:v8[0]];
    r18 = [NSDictionary class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, v8[0]);
    if (!(r19 & 1)) goto label_0x287204;
    r20 = [(id)r12 objectForKeyedSubscript:v8[0]];
    r21 = [(id)r2 addObject:r20];
    if ((0 + 1) < r15) goto label_0x2871ac;
    r22 = [@[@"rankInfo", @"rank_info", @"rankItem", @"item", @"data"] countByEnumeratingWithState:&local_0x90 objects:&local_0x1e0 count:16];
    if (r22) goto label_0x2871a8;
    if ((r22 + 1) < v8) goto label_0x28713c;
    r23 = [@[@"dataset", @"lynxProps"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x260 count:16];
    if (r23) goto label_0x287138;

label_0x287248: ;
    r24 = hook_or_fn_0x285f1c(r12, @"children");
    r25 = hook_or_fn_0x2a1970(r24, @"children");
    r26 = [(0 + 1) addObjectsFromArray:r25];

label_0x28728c: ;
    goto label_0x2870dc;

label_0x287298: ;
    r27 = hook_or_fn_0x285f1c(@"itemKey");
    r28 = hook_or_fn_0x2a18cc(((r27 == 0) ? v8 : r27), @"itemKey");
    r29 = [@[@"uid:", @"user_id:", @"user-"] countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (!r29) goto label_0x287340;

label_0x287300: ;

label_0x287304: ;
    if ((*v8) == (*v8)) goto label_0x287314;
    r30 = DY_SDK_CALL(objc_enumerationMutation, @[@"uid:", @"user_id:", @"user-"]);

label_0x287314: ;
    r31 = [(id)r28 hasPrefix:v8[0]];
    if (r31) goto label_0x287348;
    if ((0 + 1) < r29) goto label_0x287304;
    r32 = [@[@"uid:", @"user_id:", @"user-"] countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (r32) goto label_0x287300;

label_0x287340: ;
    goto label_0x287368;
    r33 = [1 length];
    r34 = [(id)r28 substringFromIndex:r33];

label_0x287368: ;
    r35 = hook_or_fn_0x2a1c1c(r34);
    if (!r35) goto label_0x2873c8;
    r36 = [(id)r35 isEqual:r34];
    if (!r36) goto label_0x2873c8;
    r37 = [(id)arg2 objectForKeyedSubscript:r35];
    if ((((r37 == 0) ? 0 : (0 + 1)) & 1)) goto label_0x2873c0;
    r38 = [(id)r35 length];
    goto label_0x2873cc;

label_0x2873c8: ;
    if (!0) goto label_0x28740c;
    r39 = [NSDictionary dictionaryWithObjects:&local_0x1d8 forKeys:&local_0x1d0 count:1];
    r40 = [(id)r2 addObject:r39];

label_0x28740c: ;
    r41 = [(id)r2 count];
    r42 = [NSMutableArray arrayWithCapacity:r41];
    r43 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r43) goto label_0x28749c;

label_0x28745c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x28746c;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x28746c: ;
    r45 = [v8[0] mutableCopy];
    r46 = [(id)r45 setObject:kCFBooleanTrue forKeyedSubscript:@"dy778_audience_placeholder"];
    r47 = [(id)r42 addObject:r45];
    if ((0 + 1) < r43) goto label_0x287460;
    r48 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r48) goto label_0x28745c;
    r49 = [(0 + 1) count];
    if (!r49) goto label_0x2874b8;
    goto label_0x2874cc;

label_0x2874b0: ;
    goto label_0x2874e4;

label_0x2874b8: ;
    r50 = hook_or_fn_0x2a4410(r42);
    if ((*stack_chk_guard) != v8) goto label_0x287508;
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
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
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
    r1 = [(id)*(arg0 + 0x28) stopped];
    if ((r1 & 1)) goto label_0x287760;
    r2 = [(id)*(arg0 + 0x28) opened];
    if (!r2) goto label_0x28775c;
    r3 = [(id)*(arg0 + 0x28) ticket];
    if (r3 != arg0[0x30]) goto label_0x287788;
    r4 = [(id)*(arg0 + 0x28) room];
    r5 = [(id)r4 isEqual:arg0[0x20]];
    if (!r5) goto label_0x28776c;
    r6 = [(id)*(arg0 + 0x28) setInFlight:0];
    r7 = [(id)*(arg0 + 0x28) setRequestDeadline:0];
    r8 = [(id)arg1 objectForKeyedSubscript:@"data"];
    r9 = hook_or_fn_0x2a1934(r8, arg1, @"data", v30);
    r10 = [(id)r9 objectForKeyedSubscript:@"rank_type"];
    if (r10) goto label_0x28765c;
    r11 = [(id)arg1 objectForKeyedSubscript:@"dy778_rank_type"];

label_0x28765c: ;
    r12 = hook_or_fn_0x2a19ac(r11);
    if (r10) goto label_0x287678;
    if (arg2) goto label_0x2877a0;
    r13 = hook_or_fn_0x2a4b8c(arg1, arg0[0x20]);
    if (!r13) goto label_0x2877a0;
    r14 = [(id)r12 length];
    if (!r14) goto label_0x2876b8;
    r15 = [(id)r12 isEqual:@"30"];
    if (!(r15 & 1)) goto label_0x2877a0;
    r16 = [(id)*(arg0 + 0x28) setAuthMissing:0];
    r17 = [(id)*(arg0 + 0x28) setReadFailed:0];
    r18 = [(id)*(arg0 + 0x28) setPageFailures:0];
    r19 = [(id)arg1 objectForKeyedSubscript:@"data"];
    r20 = hook_or_fn_0x2a1934(r19, arg0[0x20], @"data");
    r21 = hook_or_fn_0x2a3e50(arg1, arg0[0x20], @"data");
    r22 = [(id)*(arg0 + 0x28) scores];
    r23 = [(id)r22 mutableCopy];
    if (!r23) goto label_0x2877c4;
    goto label_0x2877d0;

label_0x287768: ;
    if ((*stack_chk_guard) != v8) goto label_0x2887d4;
    return arg1;
    goto label_0x28776c;
    r24 = [(id)*(arg0 + 0x28) audiencePageFailed:arg2];
    r25 = [(id)*(arg0 + 0x28) tick];

label_0x2877bc: ;
    goto label_0x287768;

label_0x2877c4: ;
    r26 = [v8[0xcf8] new];
    r27 = [(id)r21 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x530 count:16];
    if (!r27) goto label_0x2879ec;

label_0x28780c: ;
    if ((*v8) == (*v8)) goto label_0x287824;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x287824: ;
    r29 = [(id)r21 objectForKeyedSubscript:v8[0]];
    r30 = [(id)r26 objectForKeyedSubscript:v8[0]];
    r31 = [(id)r29 mutableCopy];
    r32 = [(id)r29 objectForKeyedSubscript:@"hidden"];
    r33 = [(id)r32 boolValue];
    if ((r33 & 1)) goto label_0x2878d4;
    r34 = [(id)r30 objectForKeyedSubscript:@"hidden"];
    r35 = [(id)r34 boolValue];
    if ((r35 & 1)) goto label_0x2878d0;
    r36 = [(id)r29 objectForKeyedSubscript:@"score"];
    r37 = hook_or_fn_0x2a19ac(r36, @"score");
    r38 = [(id)r37 length];
    if (!r38) goto label_0x287900;

label_0x2878d8: ;
    r39 = [(id)r26 setObject:r31 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r27) goto label_0x287810;
    goto label_0x2879d8;
    r40 = [(id)r30 objectForKeyedSubscript:r26];
    r41 = hook_or_fn_0x2a19ac(r40, r26, v8[0]);
    r42 = [(id)r41 length];
    if (!r42) goto label_0x2878d8;
    r43 = [@[@"score", @"source", @"sourceLabel"] countByEnumeratingWithState:&local_0x170 objects:&local_0x4b0 count:16];
    if (!r43) goto label_0x2878d8;

label_0x287968: ;

label_0x28796c: ;
    if ((*v8) == (*r42)) goto label_0x28797c;
    r44 = DY_SDK_CALL(objc_enumerationMutation, @[@"score", @"source", @"sourceLabel"]);

label_0x28797c: ;
    r45 = [(id)r30 objectForKeyedSubscript:v8[0]];
    if (!r45) goto label_0x2879b8;
    r46 = [(id)r30 objectForKeyedSubscript:v8[0]];
    r47 = [(id)r31 setObject:r46 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r43) goto label_0x28796c;
    r48 = [@[@"score", @"source", @"sourceLabel"] countByEnumeratingWithState:&local_0x170 objects:&local_0x4b0 count:16];
    if (r48) goto label_0x287968;
    goto label_0x2878d8;

label_0x2879d8: ;
    r49 = [(id)r21 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x530 count:16];
    if (r49) goto label_0x28780c;
    r50 = [(id)*(arg0 + 0x28) pendingRows];
    r51 = [(id)r50 mutableCopy];
    if (!r51) goto label_0x287a28;
    goto label_0x287a34;

label_0x287a28: ;
    r52 = [NSMutableArray new];

label_0x287a34: ;
    r53 = [(id)r52 valueForKey:@"uid"];
    r54 = [NSMutableSet setWithArray:r53];
    r55 = [NSMutableArray new];
    r56 = [NSMutableSet new];
    r57 = [(id)arg1 objectForKeyedSubscript:@"data"];
    r58 = hook_or_fn_0x2a1934(r57, @"data");
    r59 = [(id)r58 objectForKeyedSubscript:@"ranks"];
    r60 = hook_or_fn_0x2a1970(r59, @"ranks");
    r61 = [(id)r60 countByEnumeratingWithState:&local_0x270 objects:&local_0x6c0 count:16];
    if (!r61) goto label_0x28837c;

label_0x287b28: ;

label_0x287b30: ;
    if ((*v8) == (*v8)) goto label_0x287b48;
    r62 = DY_SDK_CALL(objc_enumerationMutation, r60);

label_0x287b48: ;
    r63 = hook_or_fn_0x2a1934(v8[v10]);
    r64 = [(id)r63 objectForKeyedSubscript:@"user"];
    if (r64) goto label_0x287ba4;
    r65 = [(id)r63 objectForKeyedSubscript:@"simple_user"];

label_0x287ba4: ;
    r66 = hook_or_fn_0x2a1934();
    if (r64) goto label_0x287bbc;
    r67 = hook_or_fn_0x2a1c74(r66);
    r68 = [(id)r67 mutableCopy];
    r69 = [(id)r68 objectForKeyedSubscript:@"uid"];
    r70 = hook_or_fn_0x2a1c1c(r69, @"uid");
    if (!r70) goto label_0x288334;
    r71 = [(id)r56 containsObject:r70];
    if ((r71 & 1)) goto label_0x288334;
    r72 = [(id)r56 addObject:r70];
    r73 = [NSArray arrayWithObjects:&local_0x630 count:2];
    r74 = [(id)r73 countByEnumeratingWithState:&local_0x230 objects:&local_0x640 count:16];
    if (!r74) goto label_0x287d54;

label_0x287c70: ;

label_0x287c74: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x287c84;
    r75 = DY_SDK_CALL(objc_enumerationMutation, r73);

label_0x287c84: ;
    r76 = [@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"] countByEnumeratingWithState:&local_0x1f0 objects:&local_0x5b0 count:16];
    if (!r76) goto label_0x287d30;

label_0x287cb8: ;

label_0x287cbc: ;
    if ((*v8) == (*v8)) goto label_0x287cd4;
    r77 = DY_SDK_CALL(objc_enumerationMutation, @[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"]);

label_0x287cd4: ;
    r78 = [v8[0] objectForKeyedSubscript:v8[0]];
    r79 = hook_or_fn_0x2a18cc(r78, v8[0]);
    r80 = [(id)r79 boolValue];
    if ((0 + 1) < r76) goto label_0x287cbc;
    r81 = [@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"] countByEnumeratingWithState:&local_0x1f0 objects:&local_0x5b0 count:16];
    if (r81) goto label_0x287cb8;
    if ((0 + 1) < r74) goto label_0x287c74;
    r82 = [(id)r73 countByEnumeratingWithState:&local_0x230 objects:&local_0x640 count:16];
    if (r82) goto label_0x287c70;
    goto label_0x287d58;

label_0x287d54: ;
    r83 = [(id)r63 objectForKeyedSubscript:@"rank"];
    r84 = hook_or_fn_0x2a1c1c(r83, @"rank");
    if (r84) goto label_0x287dc0;
    r85 = [(id)r55 count];
    r86 = [NSNumber numberWithUnsignedInteger:(r85 + 1)];
    r87 = [(id)r86 stringValue];

label_0x287dc0: ;
    r88 = [(id)r68 setObject:v2 forKeyedSubscript:@"rank"];
    if (r84) goto label_0x287ddc;
    r89 = [NSNumber numberWithBool:v2];
    r90 = [(id)r68 setObject:r89 forKeyedSubscript:@"hidden"];
    r91 = [NSMutableSet new];
    r92 = [NSMutableSet new];
    r93 = hook_or_fn_0x2a1934(r63, r89, @"hidden");
    r94 = hook_or_fn_0x2a1934(NSNumber, r89, @"hidden");
    r95 = [NSArray arrayWithObjects:(v29 - 0x100) count:2];
    r96 = [(id)r95 countByEnumeratingWithState:&local_0x370 objects:(v29 - 0xf0) count:16];
    if (!r96) goto label_0x2881e4;

label_0x287eb4: ;

label_0x287eb8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x287ec8;
    r97 = DY_SDK_CALL(objc_enumerationMutation, r95);

label_0x287ec8: ;
    r98 = [@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"] countByEnumeratingWithState:&local_0x330 objects:&local_0x860 count:16];
    if (!r98) goto label_0x287f78;

label_0x287f00: ;

label_0x287f04: ;
    if ((*v8) == (*v8)) goto label_0x287f1c;
    r99 = DY_SDK_CALL(objc_enumerationMutation, @[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"]);

label_0x287f1c: ;
    r100 = [v8[0] objectForKeyedSubscript:v8[0]];
    r101 = hook_or_fn_0x2a18cc(r100, v8[0]);
    r102 = [(id)r101 boolValue];
    if ((0 + 1) < r98) goto label_0x287f04;
    r103 = [@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"is_anonymous"] countByEnumeratingWithState:&local_0x330 objects:&local_0x860 count:16];
    if (r103) goto label_0x287f00;

label_0x287f78: ;
    tmp104 = ((v8[0] == r66) ? @[@"id_str", @"id", @"uid"] : @[@"user_id_str", @"user_id", @"userId", @"userID", @"uid"]);
    r105 = [(id)tmp104 countByEnumeratingWithState:&local_0x2f0 objects:&local_0x7e0 count:16];
    if (!r105) goto label_0x2880c8;

label_0x287fb8: ;

label_0x287fbc: ;
    if ((*v8) == g_data_0x7fc590) goto label_0x287fcc;
    r106 = DY_SDK_CALL(objc_enumerationMutation, tmp104);

label_0x287fcc: ;
    r107 = [v8[0] objectForKeyedSubscript:v8[0]];
    if (!r107) goto label_0x2880a8;
    r108 = [NSNull null];
    if (r107 == r108) goto label_0x2880a8;
    r109 = [NSString class];
    r110 = DY_SDK_CALL(objc_opt_isKindOfClass, r107, r109, v8[0]);
    if ((r110 & 1)) goto label_0x288028;
    r111 = [NSNumber class];
    r112 = DY_SDK_CALL(objc_opt_isKindOfClass, r107, r111, v8[0]);
    if (!(r112 & 1)) goto label_0x288070;

label_0x288028: ;
    r113 = hook_or_fn_0x2a18cc(r107);
    r114 = [(id)r113 length];
    if (!r114) goto label_0x288068;
    r115 = hook_or_fn_0x2a1c1c(r107);
    if (!r115) goto label_0x288078;
    r116 = [(id)r91 addObject:r115];
    goto label_0x28807c;

label_0x288068: ;
    goto label_0x2880a8;
    goto label_0x2880a8;

label_0x28807c: ;
    r117 = hook_or_fn_0x2a18cc(r107);
    r118 = [(id)r117 isEqual:@"111111"];
    if ((0 + 1) < r105) goto label_0x287fbc;
    r119 = [(id)tmp104 countByEnumeratingWithState:&local_0x2f0 objects:&local_0x7e0 count:16];
    if (r119) goto label_0x287fb8;
    r120 = [@[@"sec_uid", @"sec_user_id"] countByEnumeratingWithState:&local_0x2b0 objects:&local_0x760 count:16];
    if (!r120) goto label_0x2881bc;

label_0x2880f0: ;

label_0x2880f4: ;
    if ((*v8) == (*v8)) goto label_0x28810c;
    r121 = DY_SDK_CALL(objc_enumerationMutation, @[@"sec_uid", @"sec_user_id"]);

label_0x28810c: ;
    r122 = [v8[0] objectForKeyedSubscript:v8[0]];
    if (!r122) goto label_0x288194;
    r123 = [NSNull null];
    if (r122 == r123) goto label_0x288194;
    r124 = [NSString class];
    r125 = DY_SDK_CALL(objc_opt_isKindOfClass, r122, r124, v8[0]);
    if (!(r125 & 1)) goto label_0x288184;
    r126 = [(id)r122 length];
    if (!r126) goto label_0x288190;
    r127 = [(id)r122 isEqual:@"111111"];
    r128 = hook_or_fn_0x2cb9e8(r122, r124, @"111111");
    if (!r128) goto label_0x28818c;
    r129 = [(id)r92 addObject:r122];
    goto label_0x288190;
    goto label_0x288194;
    if ((0 + 1) < r120) goto label_0x2880f4;
    r130 = [@[@"sec_uid", @"sec_user_id"] countByEnumeratingWithState:&local_0x2b0 objects:&local_0x760 count:16];
    if (r130) goto label_0x2880f0;

label_0x2881bc: ;
    if ((r123 + 1) < v8) goto label_0x287eb8;
    r131 = [(id)r95 countByEnumeratingWithState:&local_0x370 objects:(v29 - 0xf0) count:16];
    if (r131) goto label_0x287eb4;
    goto label_0x2881ec;

label_0x2881e4: ;
    r132 = [NSNumber numberWithBool:v2];
    if (!(0 & 1)) goto label_0x288240;
    goto label_0x288268;
    r133 = [(id)r91 count];
    if (r133 != 1) goto label_0x288264;
    r134 = [(id)r92 count];
    goto label_0x288268;

label_0x288264: ;

label_0x288268: ;
    r135 = [NSNumber numberWithInt:v2];
    r136 = [NSDictionary dictionaryWithObjects:&local_0x750 forKeys:&local_0x740 count:2];
    r137 = [(id)r68 addEntriesFromDictionary:r136];
    if (!(0 & 1)) goto label_0x288310;
    r138 = [(id)r68 setObject:@"隐身用户" forKeyedSubscript:@"name"];
    r139 = [(id)r68 setObject:NSArray0__struct forKeyedSubscript:@"avatarURLs"];
    r140 = [(id)r68 setObject:@"" forKeyedSubscript:@"sec"];

label_0x288310: ;
    r141 = [(id)r55 addObject:r68];
    r142 = [(id)r55 count];
    if (r142 == 9) goto label_0x28836c;
    if ((v10 + 1) < r136) goto label_0x287b30;
    r143 = [(id)r60 countByEnumeratingWithState:&local_0x270 objects:&local_0x6c0 count:16];
    if (r143) goto label_0x287b28;
    goto label_0x28837c;
    r144 = [(id)r55 countByEnumeratingWithState:&local_0x130 objects:&local_0x430 count:16];
    if (!r144) goto label_0x28844c;

label_0x2883ac: ;

label_0x2883b0: ;
    if ((*v8) == (*v8)) goto label_0x2883c0;
    r145 = DY_SDK_CALL(objc_enumerationMutation, r55);

label_0x2883c0: ;
    r146 = [v8[0] objectForKeyedSubscript:@"uid"];
    r147 = [(id)r54 containsObject:r146];
    if (!(r147 & 1)) goto label_0x2883f4;
    goto label_0x28842c;
    r148 = [v8[0] objectForKeyedSubscript:@"uid"];
    r149 = [(id)r54 addObject:r148];
    r150 = [(id)r52 addObject:v8[0]];
    r151 = [(id)r52 count];
    if (r151 hi 8) goto label_0x288450;
    if ((0 + 1) < r144) goto label_0x2883b0;
    r152 = [(id)r55 countByEnumeratingWithState:&local_0x130 objects:&local_0x430 count:16];
    if (r152) goto label_0x2883ac;
    goto label_0x288450;

label_0x28844c: ;
    r153 = [(id)*(arg0 + 0x28) setPendingRows:r52];
    r154 = [(id)*(arg0 + 0x28) setScores:r26];
    r155 = [(id)r20 objectForKeyedSubscript:@"ranks"];
    r156 = hook_or_fn_0x2a1970(r155, @"ranks");
    r157 = [(id)r156 count];
    r158 = [(id)r20 objectForKeyedSubscript:@"offset"];
    if (r158) goto label_0x2884f8;
    r159 = [(id)r20 objectForKeyedSubscript:@"next_offset"];

label_0x2884f8: ;
    r160 = hook_or_fn_0x2a19ac(r159);
    if (r158) goto label_0x288518;
    r161 = [(id)r160 UTF8String];
    r162 = DY_SDK_CALL(strtoull, r161, 0, 10);
    r163 = [(id)r20 objectForKeyedSubscript:@"has_more"];
    r164 = hook_or_fn_0x2a18cc(r163, 0, @"has_more");
    r165 = [(id)r164 boolValue];
    if (!r165) goto label_0x28859c;
    if (!0) goto label_0x28859c;
    if (((r162 < arg0[0x38]) ? r162 : (arg0[0x38] + r157)) hi 8) goto label_0x288590;
    goto label_0x28859c;
    r166 = [(id)r52 count];
    r167 = [(id)*(arg0 + 0x28) setPageOffset:((r162 < arg0[0x38]) ? r162 : (arg0[0x38] + r157))];
    if (!(r166 < 9)) goto label_0x2885f0;
    r168 = [(id)r52 count];
    r169 = [(id)*(arg0 + 0x28) refreshTarget];
    if (r168 >= r169) goto label_0x2885f0;
    r170 = [(id)*(arg0 + 0x28) requestAudiencePage];
    r171 = [(id)*(arg0 + 0x28) tick];
    goto label_0x2887ac;
    r172 = [(id)*(arg0 + 0x28) setSnapshot:r52];
    r173 = [(id)*(arg0 + 0x28) setPendingRows:0];
    r174 = [(id)*(arg0 + 0x28) setNextOffset:*(arg0 + 0x28)];
    r175 = [(id)*(arg0 + 0x28) setHasMore:(r166 < 9)];
    r176 = [(id)*(arg0 + 0x28) setLoading:0];
    r177 = [(id)*(arg0 + 0x28) setLoadingMore:0];
    r178 = [(id)*(arg0 + 0x28) setRetryAt:0];
    r179 = [NSProcessInfo processInfo];
    r180 = [(id)r179 systemUptime];
    r181 = [(id)*(arg0 + 0x28) setLastRequest:0];
    r182 = [NSMutableDictionary new];
    r183 = [(id)r52 countByEnumeratingWithState:&local_0xf0 objects:&local_0x3b0 count:16];
    if (!r183) goto label_0x28877c;

label_0x2886cc: ;

label_0x2886d0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2886e0;
    r184 = DY_SDK_CALL(objc_enumerationMutation, r52);

label_0x2886e0: ;
    r185 = [v8[0] objectForKeyedSubscript:@"uid"];
    r186 = [(id)r26 objectForKeyedSubscript:r185];
    if (!r186) goto label_0x28875c;
    r187 = [v8[0] objectForKeyedSubscript:@"uid"];
    r188 = [(id)r26 objectForKeyedSubscript:r187];
    r189 = [v8[0] objectForKeyedSubscript:@"uid"];
    r190 = [(id)r182 setObject:r188 forKeyedSubscript:r189];
    if ((0 + 1) < r183) goto label_0x2886d0;
    r191 = [(id)r52 countByEnumeratingWithState:&local_0xf0 objects:&local_0x3b0 count:16];
    if (r191) goto label_0x2886cc;
    r192 = [(id)*(arg0 + 0x28) setScores:r182];
    r193 = [(id)*(arg0 + 0x28) tick];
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
    r1 = [self decorated];
    r2 = [(id)r1 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x280c74;

label_0x280c48: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x280c58;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x28888c((*v8)[0]);
    if ((0 + 1) < r3) goto label_0x280c4c;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x280c48;
    r7 = [self decorated];
    r8 = [(id)r7 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x280ca0;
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
    r1 = [self removeFallback];
    r2 = [self setSnapshot:0];
    r3 = [self setPage:0];
    r4 = [self setPendingRows:0];
    r5 = [self setNextOffset:0];
    r6 = [self setPageOffset:0];
    r7 = [self setHasMore:0];
    r8 = [self setLoadingMore:0];
    r9 = [self setInFlight:0];
    r10 = [self setRetryAt:0];
    r11 = [self setRequestDeadline:0];
    r12 = [self opened];
    if ((r12 & 1)) goto label_0x280d24;
    r13 = [self loading];
    if ((r13 & 1)) goto label_0x280d24;
    r14 = [self authMissing];
    if (!r14) goto label_0x280da0;
    r15 = [self ticket];
    r16 = [self setTicket:(r15 + 1)];
    r17 = [self client];
    r18 = [(id)r17 cancel];
    r19 = [self push];
    r20 = [(id)r19 close];
    r21 = [self setPush:0];
    r22 = [self setScores:0];
    r23 = [self setLoading:0];
    r24 = [self setLoadingDeadline:0];
    r25 = [self setAuthMissing:0];
    r26 = [self setReadFailed:0];
    r27 = [self setRequested:0];
    r28 = [self setOpened:0];

label_0x280da0: ;
    [self clearRows];
    return;

label_0x280d24: ;
    return;
}

// [0x280db0..0x280dfc]
- (void)stop {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setStopped:1];
    r2 = [self timer];
    r3 = [(id)r2 invalidate];
    r4 = [self setTimer:0];
    r5 = [self leaveTab];
    [(id)g_data_0x88e608 removeObject:self];
    return;
}

// [0x280dfc..0x280ecc]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self removeFallback];
    r4 = [self[0x78] invalidate];
    r5 = [self[0x80] cancel];
    r6 = [self[0x88] close];
    r7 = [self[0x70] allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r8) goto label_0x280e9c;

label_0x280e70: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x280e80;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x28888c((*v8)[0]);
    if ((0 + 1) < r8) goto label_0x280e74;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r11) goto label_0x280e70;
    r12 = [super dealloc];
    if ((*stack_chk_guard) != 0x85e000) goto label_0x280ec8;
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
    r2 = [(id)r1 isEqual:@"original"];
    r3 = [self setPrefersOriginal:r2];
    r4 = [self prefersOriginal];
    if ((r4 & 1)) goto label_0x280f3c;
    r5 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", v30, r2);
    if (!r5) goto label_0x280f3c;
    r6 = [(id)r1 isEqual:@"local"];
    if (!(r6 & 1)) goto label_0x2810bc;
    goto label_0x280f40;

label_0x280f3c: ;

label_0x280f40: ;
    r7 = [self setPrefersLocal:v2];
    r8 = hook_or_fn_0x191df0(r7);
    r9 = [self setOwner:((r8 == 0) ? @"" : r8)];
    r10 = [self setRevision:g_data_0x88e660];
    r11 = [NSProcessInfo processInfo];
    r12 = [(id)r11 systemUptime];
    r13 = [self setCreated:g_data_0x88e660];
    r14 = [self created];
    r15 = [self setContextDeadline:g_data_0x88e660];
    if (g_data_0x88e608) goto label_0x280fdc;
    r16 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e608 = r16;
    r17 = [(id)g_data_0x88e608 addObject:self];
    r18 = [NSHashTable weakObjectsHashTable];
    r19 = [self setDecorated:r18];
    r20 = [DY778LAClient new];
    r21 = [self setClient:r20];
    *&local_0x28 = /* weak */ self;
    r22 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r23 = [self setTimer:r22];
    r24 = [NSRunLoop mainRunLoop];
    r25 = [self timer];
    r26 = [(id)r24 addTimer:r25 forMode:(*NSRunLoopCommonModes)];
    r27 = [self tick];
    return;
    r28 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", &local_0x28, r25, (*NSRunLoopCommonModes));
    goto label_0x280f40;
    goto label_0x2810cc;
    r29 = __Unwind_Resume(r28, &local_0x28, r25, (*NSRunLoopCommonModes));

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
    r1 = [self room];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x281170;
    r3 = [self push];
    if (!r3) goto label_0x28118c;
    r4 = [self pushAnchor];
    r5 = [self anchor];
    r6 = [((r4 == 0) ? @"" : r4) isEqual:((r5 == 0) ? @"" : r5)];
    if (!(r6 & 1)) goto label_0x281190;
    goto label_0x28129c;

label_0x281170: ;
    return;

label_0x281190: ;
    r7 = [self push];
    r8 = [(id)r7 close];
    r9 = [self anchor];
    r10 = [self setPushAnchor:r9];
    r11 = [DY778LAPush new];
    r12 = [self setPush:r11];
    *&local_0x38 = /* weak */ self;
    r13 = [self push];
    *&local_0x30 = /* weak */ r13;
    r14 = [self push];
    r15 = [(id)r14 setChanged:&local_0x0];
    r16 = [self push];
    r17 = [self room];
    r18 = [self anchor];
    r19 = [(id)r16 connectAudienceRoom:r17 anchor:r18];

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
    r1 = [self requested];
    if ((r1 & 1)) goto label_0x281380;
    r2 = loadScores.length;
    r3 = [self setRequested:(r2 != 0)];
    r4 = [self setAnchor:loadScores];
    r5 = [self loadingDeadline];
    if (loadScores != 0.0) goto label_0x281330;
    r6 = [NSProcessInfo processInfo];
    r7 = [(id)r6 systemUptime];
    r8 = [self setLoadingDeadline:loadScores];
    r9 = [self setLoading:1];
    r10 = [self connectPush];
    r11 = loadScores.length;
    if (!r11) goto label_0x281380;
    r12 = [self setPendingRows:NSArray0__struct];
    r13 = [self setPageOffset:0];
    r14 = [self setPageFailures:0];
    r15 = [self setRetryAt:0];
    r16 = [self setRefreshTarget:9];
    r17 = [self requestAudiencePage];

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
    r1 = [self inFlight];
    if ((r1 & 1)) goto label_0x2815cc;
    r2 = [self stopped];
    if ((r2 & 1)) goto label_0x2815cc;
    r3 = [self opened];
    if (!r3) goto label_0x2815cc;
    r4 = [self anchor];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x2815cc;
    r6 = [self setInFlight:1];
    r7 = [self setRetryAt:1];
    r8 = [NSProcessInfo processInfo];
    r9 = [(id)r8 systemUptime];
    r10 = [self setRequestDeadline:1];
    r11 = [self ticket];
    r12 = [self setTicket:(r11 + 1)];
    r13 = [self pageOffset];
    r14 = [self room];
    *&local_0x48 = /* weak */ self;
    r15 = [self client];
    r16 = [self anchor];
    r17 = [self anchorSec];
    r18 = [NSNumber numberWithUnsignedInteger:r13];
    r19 = [(id)r18 stringValue];
    r20 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x50 count:7];
    r21 = [(id)r15 get:@"audience" params:r20 completion:&local_0x8];
    if ((*stack_chk_guard) != &hook_or_fn_0x287530) goto label_0x2815dc;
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
    r1 = [audiencePageFailed code];
    if (r1 != 0x191) goto label_0x281650;
    r2 = [audiencePageFailed domain];
    r3 = [(id)r2 isEqual:@"DY778.LiveAnalysis"];
    goto label_0x281654;

label_0x281650: ;

label_0x281654: ;
    r4 = [self setAuthMissing:v2];
    if (r1 != 0x191) goto label_0x281668;

label_0x281668: ;
    r5 = [self authMissing];
    r6 = [self setReadFailed:v2];
    if (!audiencePageFailed) goto label_0x2816b0;
    r7 = [audiencePageFailed code];
    r8 = [NSNumber numberWithInteger:r7];
    r9 = [@[0x801840, @(9007199261256542), 0x801870, @(9007199261256542)] containsObject:r8];
    if (!(r9 & 1)) goto label_0x2816dc;
    r10 = [self setLoading:0];
    r11 = [self setLoadingMore:0];
    r12 = [self setPendingRows:0];
    r13 = [self setRetryAt:0];

label_0x2816d0: ;
    return;

label_0x2816dc: ;
    r14 = [self pageFailures];
    r15 = [self setLoading:0];
    r16 = [self setLoadingMore:0];
    if (r14 hi 1) goto label_0x2816c0;
    r17 = [self pageFailures];
    r18 = [self setPageFailures:(r17 + 1)];
    r19 = [NSProcessInfo processInfo];
    r20 = [(id)r19 systemUptime];
    r21 = [self pageFailures];
    r22 = [self setRetryAt:(r17 + 1)];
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
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x281830;
    r2 = [self opened];
    if (!r2) goto label_0x281830;
    r3 = [self loading];
    if ((r3 & 1)) goto label_0x281830;
    r4 = [self loadingMore];
    if ((r4 & 1)) goto label_0x281830;
    r5 = [self inFlight];
    if ((r5 & 1)) goto label_0x281830;
    r6 = [self retryAt];
    if (d0 != 0.0) goto label_0x281830;
    r7 = [self hasMore];
    if (!r7) goto label_0x281830;
    r8 = [self setLoadingMore:1];
    r9 = [self setReadFailed:0];
    r10 = [self setPageFailures:0];
    r11 = [self snapshot];
    r12 = [self setPendingRows:r11];
    r13 = [self nextOffset];
    r14 = [self setPageOffset:r13];
    r15 = [self snapshot];
    r16 = [(id)r15 count];
    r17 = [self setRefreshTarget:(r16 + 1)];
    r18 = [NSProcessInfo processInfo];
    r19 = [(id)r18 systemUptime];
    r20 = [self setLastRequest:(r16 + 1)];
    r21 = [self requestAudiencePage];
    [self tick];
    return;

label_0x281830: ;
    return;
}

// [0x281838..0x2818e4]
- (BOOL)waitingForScore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self loading];
    if (!(r1 & 1)) goto label_0x281860;
    goto label_0x2818d8;

label_0x281860: ;
    r2 = [1 push];
    r3 = [(id)r2 connecting];
    if ((r3 & 1)) goto label_0x281898;
    r4 = [1 push];
    r5 = [(id)r4 receiving];
    if (!r5) goto label_0x2818cc;

label_0x281898: ;
    r6 = [1 loadingDeadline];
    r7 = [NSProcessInfo processInfo];
    r8 = [(id)r7 systemUptime];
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
    r1 = [self sheet];
    r2 = [self room];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x281ab8;
    r4 = [(id)r1 window];
    if (!r4) goto label_0x281ab8;
    r5 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", v30);
    if (!r5) goto label_0x281ab8;
    r6 = [(id)g_data_0x88e5f8 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x281ee8;

label_0x281980: ;
    if ((*v8) == g_data_0x88e000) goto label_0x281994;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x281994: ;
    r9 = [v8[0] room];
    r10 = [(id)r9 isEqual:r2];
    if (!r10) goto label_0x281a50;
    r11 = [v8[0] host];
    r12 = [(id)r11 viewIfLoaded];
    r13 = [(id)r12 window];
    r14 = [(id)r1 window];
    r15 = hook_or_fn_0x279dec(r13, r14, r2);
    if (!r15) goto label_0x281a58;
    r16 = [v8[0] contextValid];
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
    r17 = [(id)r6 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x281980;
    goto label_0x281eec;

label_0x281ab8: ;
    r18 = [(0 + 1) push];
    r19 = [(id)r18 audienceScores];
    r20 = [NSMutableDictionary new];
    r21 = [0 count];
    if (!r21) goto label_0x281b08;
    r22 = [(id)r20 addEntriesFromDictionary:0];

label_0x281b08: ;
    r23 = [(id)r19 countByEnumeratingWithState:&local_0x80 objects:&local_0x1f0 count:16];
    if (!r23) goto label_0x281c18;

label_0x281b30: ;
    if ((*v8) == (*v8)) goto label_0x281b40;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x281b40: ;
    r25 = [(id)r19 objectForKeyedSubscript:v8[0]];
    r26 = [(id)r20 objectForKeyedSubscript:v8[0]];
    r27 = [(id)r25 objectForKeyedSubscript:@"score"];
    r28 = [(id)r27 length];
    if (r28) goto label_0x281bac;
    r29 = [(id)r25 objectForKeyedSubscript:@"hidden"];
    r30 = [(id)r29 boolValue];
    if (!(r30 & 1)) goto label_0x281bcc;

label_0x281bb0: ;
    r31 = [(id)r20 setObject:r25 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r23) goto label_0x281b34;
    goto label_0x281c04;

label_0x281bcc: ;
    r32 = [(id)r26 objectForKeyedSubscript:@"score"];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x281bb0;
    goto label_0x281bb8;

label_0x281c04: ;
    r34 = [(id)r7 countByEnumeratingWithState:&local_0x80 objects:&local_0x1f0 count:16];
    if (r34) goto label_0x281b30;
    r35 = [self sheet];
    r36 = [self room];
    r37 = hook_or_fn_0x279f40(r35, r36, &local_0x80, &local_0x1f0);
    if (!r37) goto label_0x281ea0;
    r38 = [(id)r37 roomSenderRows];
    r39 = [(id)r38 countByEnumeratingWithState:&local_0x40 objects:&local_0x170 count:16];
    if (!r39) goto label_0x281e98;

label_0x281ca0: ;

label_0x281ca8: ;
    if ((*v8) == (*v8)) goto label_0x281cb8;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r38);
    r41 = [(*v8)[0] objectForKeyedSubscript:@"uid"];
    r42 = hook_or_fn_0x2a1c1c(r41, @"uid");
    r43 = [(*v8)[0] objectForKeyedSubscript:@"contribution"];
    r44 = hook_or_fn_0x2a19ac(r43, @"contribution");
    r45 = [(id)r42 length];
    if (!r45) goto label_0x281e74;
    r46 = [(id)r44 length];
    if (!r46) goto label_0x281e74;
    r47 = [(id)r6 objectForKeyedSubscript:r42];
    r48 = [(id)r47 objectForKeyedSubscript:@"hidden"];
    r49 = [(id)r48 boolValue];
    if ((r49 & 1)) goto label_0x281e58;
    r50 = [(id)r47 objectForKeyedSubscript:@"score"];
    r51 = [(id)r50 length];
    if (r51) goto label_0x281e5c;
    r52 = [(*v8)[0] objectForKeyedSubscript:@"name"];
    r53 = hook_or_fn_0x2a18cc(r52, @"name");
    r54 = [(*v8)[0] objectForKeyedSubscript:@"avatarURLs"];
    r55 = hook_or_fn_0x2a1970(r54, @"avatarURLs");
    r56 = [NSDictionary dictionaryWithObjects:&local_0x138 forKeys:&local_0x100 count:7];
    r57 = [(id)r6 setObject:r56 forKeyedSubscript:r42];
    if ((0 + 1) < r39) goto label_0x281ca8;
    r58 = [(id)r38 countByEnumeratingWithState:&local_0x40 objects:&local_0x170 count:16];
    if (r58) goto label_0x281ca0;
    r59 = [(id)r6 count];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x281f3c;
    return ((r59 == 0) ? 0 : r6);

label_0x281ed8: ;
    goto label_0x281f30;

label_0x281ee8: ;

label_0x281eec: ;
    r60 = [0 roomRankScores];
    r61 = [(id)r60 count];
    if (!r61) goto label_0x281f28;
    r62 = [0 roomRankScores];
    r63 = [(id)r62 copy];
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
    r1 = [self mergedPushedScores];
    r2 = [self scores];
    r3 = [NSMutableDictionary dictionaryWithDictionary:((r2 == 0) ? NSDictionary0__struct : r2)];
    r4 = [(id)r1 countByEnumeratingWithState:&local_0x160 objects:&local_0x1e0 count:16];
    if (!r4) goto label_0x282058;

label_0x281fec: ;

label_0x281ff0: ;
    if ((*v8) == (*NSDictionary0__struct)) goto label_0x282000;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x282000: ;
    r6 = [(id)r3 objectForKeyedSubscript:v8[0]];
    if (r6) goto label_0x28203c;
    r7 = [(id)r1 objectForKeyedSubscript:v8[0]];
    r8 = [(id)r3 setObject:r7 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r4) goto label_0x281ff0;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x160 objects:&local_0x1e0 count:16];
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
    r15 = [(id)r14 objectForKeyedSubscript:@"uid"];
    if (!r15) goto label_0x2821f4;
    r16 = [self snapshot];
    r17 = [(id)r16 valueForKey:@"uid"];
    r18 = [(id)r17 containsObject:r15];
    if (!r18) goto label_0x2821f4;
    r19 = [(id)r14 objectForKeyedSubscript:@"hidden"];
    r20 = [(id)r19 boolValue];
    if ((r20 & 1)) goto label_0x2821f0;
    r21 = [self scores];
    r22 = [(id)r21 objectForKeyedSubscript:r15];
    r23 = [(id)r22 objectForKeyedSubscript:@"hidden"];
    r24 = [(id)r23 boolValue];
    if (!(r24 & 1)) goto label_0x282224;
    if ((*stack_chk_guard) != v8) goto label_0x282d34;
    return;
    r25 = [(id)r1 objectForKeyedSubscript:r15];
    r26 = [(id)r25 objectForKeyedSubscript:@"hidden"];
    r27 = [(id)r26 boolValue];
    if ((r27 & 1)) goto label_0x2821f4;
    r28 = [(id)r22 scores];
    r29 = [(id)r28 objectForKeyedSubscript:r15];
    r30 = [(id)r1 objectForKeyedSubscript:r15];
    r31 = hook_or_fn_0x2862ac(r14, r29, r30);
    r32 = hook_or_fn_0x2864c0(r31, r29, r30);
    r33 = [(id)r32 length];
    if (!r33) goto label_0x2822f8;
    goto label_0x282304;

label_0x2822f8: ;
    r34 = [(id)r22 waitingForScore];

label_0x282304: ;
    r35 = DY_SDK_CALL(objc_getAssociatedObject, bindRow, 0x88bb51);
    if (!r35) goto label_0x282338;
    goto label_0x282344;

label_0x282338: ;
    r36 = [v8[0x958] new];
    r37 = [(id)r36 uid];
    r38 = [(id)r37 isEqual:r15];
    if ((r38 & 1)) goto label_0x282390;
    r39 = [(id)r36 setUid:r15];
    r40 = [(id)r36 label];
    r41 = [(id)r40 setText:0];
    r42 = [(id)r32 length];
    if (!r42) goto label_0x2823cc;
    r43 = hook_or_fn_0x2b3818(r32, 0);
    r44 = [(id)r43 stringByAppendingString:@" 分"];
    goto label_0x2823d8;
    r45 = [(id)r36 label];
    r46 = [(id)r45 font];
    r47 = [NSDictionary dictionaryWithObjects:&local_0x158 forKeys:&local_0x150 count:1];
    r48 = [((r34 != 0) ? @"获取中" : @"未公开") sizeWithAttributes:r47];
    r49 = bindRow.bounds;
    r50 = [NSMutableArray new];
    r51 = bindRow.subviews;
    r52 = [NSMutableArray arrayWithArray:r51];
    r53 = [(id)r52 count];
    if (!r53) goto label_0x282934;
    if (!-160) goto label_0x282934;
    r54 = [(id)r52 lastObject];
    r55 = [(id)r52 removeLastObject];
    r56 = [(id)r54 isHidden];
    if ((r56 & 1)) goto label_0x28285c;
    r57 = [(id)r54 alpha];
    if (0.7 > 0.02) goto label_0x28285c;
    r58 = [DY778LAAudiencePill class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r58, r51, &local_0x150);
    if ((r59 & 1)) goto label_0x28285c;
    r60 = [(id)r54 bounds];
    r61 = [(id)r54 convertRect:bindRow toView:&local_0x150];
    r62 = [UILabel class];
    r63 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r62, bindRow, &local_0x150);
    if ((r63 & 1)) goto label_0x282578;
    r64 = [UITextView class];
    r65 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r64, bindRow, &local_0x150);
    if (!(r65 & 1)) goto label_0x282580;
    goto label_0x2825a4;

label_0x282580: ;
    r66 = hook_or_fn_0x285f1c(r54, @"textRenderer");

label_0x2825a4: ;
    r67 = [UIImageView class];
    r68 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r67);
    if (!(r68 & 1)) goto label_0x2825d0;
    r69 = [(id)r54 image];
    goto label_0x2825d4;

label_0x2825d0: ;

label_0x2825d4: ;
    r70 = [UIControl class];
    r71 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r70);
    if (!(r71 & 1)) goto label_0x28261c;
    r72 = bindRow.bounds;
    if (0) goto label_0x282624;

label_0x28260c: ;
    if (((r66 != 0) & 1)) goto label_0x282668;
    goto label_0x28283c;

label_0x28261c: ;
    if (!0) goto label_0x28260c;
    r73 = bindRow.bounds;
    r74 = [(id)r54 isUserInteractionEnabled];
    if ((r74 & 1)) goto label_0x282668;
    if (d11 < (d13 * d15)) goto label_0x282668;
    if (!((d10 < (d12 * (d13 * d15))) & 1)) goto label_0x28283c;

label_0x282668: ;
    if (!(r66 != 0)) goto label_0x2826a4;
    r75 = [UILabel class];
    r76 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r75);
    if (!(r76 & 1)) goto label_0x2826b0;
    r77 = [(id)r54 bounds];
    r78 = [(id)r54 numberOfLines];
    r79 = [(id)r54 textRectForBounds:r78 limitedToNumberOfLines:v3];
    goto label_0x2827f8;
    r80 = [(id)r54 bounds];
    goto label_0x2827fc;

label_0x2826b0: ;
    r81 = hook_or_fn_0x285f1c(r54, @"textRenderer");
    r82 = hook_or_fn_0x285f1c(r81, @"textBoundingRect");
    r83 = [NSValue class];
    r84 = DY_SDK_CALL(objc_opt_isKindOfClass, r82, r83);
    if (!(r84 & 1)) goto label_0x282724;
    r85 = [(id)r82 objCType];
    r86 = DY_SDK_CALL(strcmp, r85, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    if (r86) goto label_0x282724;
    r87 = [(id)r82 CGRectValue];
    r88 = DY_SDK_CALL(CGRectIsEmpty, r87, "{CGRect={CGPoint=dd}{CGSize=dd}}");
    if (!(r88 & 1)) goto label_0x2828d8;

label_0x282724: ;
    r89 = hook_or_fn_0x285f1c(r81, @"attrStr");
    if (!r89) goto label_0x282750;
    goto label_0x282770;

label_0x282750: ;
    r90 = hook_or_fn_0x285f1c(r89, @"textStorage");

label_0x282770: ;
    r91 = [NSAttributedString class];
    r92 = DY_SDK_CALL(objc_opt_isKindOfClass, r90, r91);
    if (!(r92 & 1)) goto label_0x2827e0;
    r93 = [(id)r90 length];
    if (!r93) goto label_0x2827e0;
    r94 = [(id)r54 bounds];
    r95 = [(id)r90 boundingRectWithSize:3 options:0 context:v4];
    r96 = DY_SDK_CALL(CGRectIsEmpty, r95, r91, 3, 0);
    r97 = [(id)r54 bounds];
    if (!(r96 & 1)) goto label_0x282868;
    goto label_0x2827ec;
    r98 = [(id)r54 bounds];
    r99 = DY_SDK_CALL(CGRectIsEmpty, r54, r91, 3, 0);
    if ((r99 & 1)) goto label_0x28283c;
    r100 = [(id)r54 convertRect:bindRow toView:0];
    r101 = [NSValue valueWithCGRect:bindRow];
    r102 = [(id)r50 addObject:r101];

label_0x28283c: ;
    r103 = [(id)r54 subviews];
    r104 = [(id)r52 addObjectsFromArray:r103];
    goto label_0x282500;

label_0x282868: ;
    r105 = [(id)r54 bounds];
    r106 = [TKKSChatBackingState attribute:(*NSParagraphStyleAttributeName) atIndex:0 effectiveRange:0];
    r107 = [(id)r54 bounds];
    r108 = DY_SDK_CALL(CGRectGetMinX, r107, (*NSParagraphStyleAttributeName), 0);
    r109 = [(id)r106 alignment];
    if (r109 != 1) goto label_0x2828f4;
    r110 = [(id)r54 bounds];
    goto label_0x282918;
    r111 = [(id)r54 bounds];
    r112 = DY_SDK_CALL(CGRectIntersection, r111, (*NSParagraphStyleAttributeName), 0);
    goto label_0x2827f0;

label_0x2828f4: ;
    r113 = [(id)r89 alignment];
    if (r113 != 2) goto label_0x282918;
    r114 = [(id)r54 bounds];
    r115 = [(id)r54 bounds];
    r116 = DY_SDK_CALL(CGRectGetMidY, r115);
    goto label_0x2827ec;
    r117 = [(id)r52 count];
    if (!r117) goto label_0x282958;
    goto label_0x282b90;
    r118 = bindRow.bounds;
    r119 = DY_SDK_CALL(CGRectGetMaxX, r50);
    r120 = DY_SDK_CALL(CGRectGetMidX, r119);
    if ((((d2 - d10) + -10) - d8) <= ((d2 - d10) + -10)) goto label_0x2829a8;
    goto label_0x282b8c;

label_0x2829a8: ;
    r121 = DY_SDK_CALL(CGRectGetMidY);
    r122 = [NSNumber numberWithDouble:(d0 + (d9 * -0.5))];
    r123 = DY_SDK_CALL(CGRectGetMaxY, r122);
    r124 = [NSNumber numberWithDouble:(((d0 + (d9 * -0.5)) - d9) + -3)];
    r125 = DY_SDK_CALL(CGRectGetMinY, r124);
    r126 = [NSNumber numberWithDouble:((((d0 + (d9 * -0.5)) - d9) + -3) + 3)];
    r127 = [NSArray arrayWithObjects:(v29 - 0xc0) count:3];
    r128 = [(id)r127 countByEnumeratingWithState:&local_0x110 objects:&local_0x1e0 count:16];
    if (!r128) goto label_0x282b54;

label_0x282a88: ;

label_0x282a8c: ;
    if ((*v8) == (*&local_0xd0)) goto label_0x282a9c;
    r129 = DY_SDK_CALL(objc_enumerationMutation, r127);

label_0x282a9c: ;
    r130 = [v8[0] doubleValue];
    r131 = [(id)r50 countByEnumeratingWithState:&local_0xd0 objects:&local_0x160 count:16];
    if (!r131) goto label_0x282b6c;

label_0x282adc: ;
    if ((*v8) == (*&local_0xd0)) goto label_0x282aec;
    r132 = DY_SDK_CALL(objc_enumerationMutation, r50);

label_0x282aec: ;
    r133 = [v8[0] CGRectValue];
    r134 = DY_SDK_CALL(CGRectIntersectsRect, r133);
    if ((r134 & 1)) goto label_0x282b2c;
    if ((0 + 1) < r131) goto label_0x282ae0;
    r135 = [(id)r50 countByEnumeratingWithState:&local_0xd0 objects:&local_0x160 count:16];
    if (r135) goto label_0x282adc;
    goto label_0x282b6c;

label_0x282b2c: ;
    if ((0 + 1) < r128) goto label_0x282a8c;
    r136 = [(id)r127 countByEnumeratingWithState:&local_0x110 objects:&local_0x1e0 count:16];
    if (r136) goto label_0x282a88;

label_0x282b54: ;
    goto label_0x282b7c;
    r137 = DY_SDK_CALL(CGRectIsNull, bindRow);
    if (!(r137 & 1)) goto label_0x282bb8;
    goto label_0x2821dc;

label_0x282bb8: ;
    r138 = [seen addObject:bindRow];
    r139 = bindRow.superview;
    if (!r139) goto label_0x282c38;
    r140 = [bindRow bringSubviewToFront:bindRow];
    r141 = [(id)r52 objectForKeyedSubscript:@"source"];
    r142 = hook_or_fn_0x2a18cc(r141, @"source");
    r143 = [bindRow updateScore:bindRow source:r142 waiting:r34];
    r144 = [bindRow setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x282d2c;
    r145 = [bindRow addSubview:bindRow];
    r146 = DY_SDK_CALL(objc_setAssociatedObject, bindRow, 0x88bb51, bindRow, 1);
    r147 = [bindRow bringSubviewToFront:bindRow];
    r148 = [(id)r52 objectForKeyedSubscript:@"source"];
    r149 = hook_or_fn_0x2a18cc(r148, 0x88bb51, @"source", 1);
    r150 = [bindRow updateScore:bindRow source:r149 waiting:r34];
    r151 = [bindRow setFrame:CGRectMake(d0, d1, d2, d3)];
    r152 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r151, 0x88bb51, bindRow, r149);
    if (!(r152 & 1)) goto label_0x282cac;
    goto label_0x282d2c;
    r153 = [bindRow setAlpha:0.0];
    r154 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r153, 0x88bb51, bindRow, r149);
    r155 = [bindRow setTransform:&local_0x1e0];
    r156 = [UIView animateWithDuration:6 delay:&local_0x78 options:0 animations:v5 completion:v6];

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
    r1 = [self fallback];
    r2 = [(id)r1 removeFromSuperview];
    r3 = [self setFallback:0];
    r4 = [self fallbackSlot];
    if (!r4) goto label_0x282dc8;
    r5 = [self slotInteraction];
    r6 = [self fallbackSlot];
    r7 = [(id)r6 setUserInteractionEnabled:r5];
    r8 = [self slotAccessibility];
    r9 = [self fallbackSlot];
    r10 = [(id)r9 setAccessibilityElementsHidden:r8];
    [self setFallbackSlot:0];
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
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x282e24;
    r2 = [self prefersLocal];
    if ((r2 & 1)) goto label_0x282e24;
    r3 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues");
    if (!r3) goto label_0x282e24;
    r4 = [self loading];
    if ((r4 & 1)) goto label_0x282e24;
    r5 = [self loadingMore];
    if ((r5 & 1)) goto label_0x282e24;
    r6 = [self inFlight];
    if (!(r6 & 1)) goto label_0x282e2c;

label_0x282e24: ;
    return;

label_0x282e2c: ;
    r7 = [self contextMissing];
    if (!r7) goto label_0x282e74;
    r8 = [NSProcessInfo processInfo];
    r9 = [(id)r8 systemUptime];
    r10 = [self setContextDeadline:v2];

label_0x282e5c: ;
    [self tick];
    return;
    r11 = [self opened];
    if (!r11) goto label_0x282e24;
    r12 = [NSProcessInfo processInfo];
    r13 = [(id)r12 systemUptime];
    r14 = [self setLastRequest:v2];
    r15 = [self ticket];
    r16 = [self setTicket:(r15 + 1)];
    r17 = [self client];
    r18 = [(id)r17 cancel];
    r19 = [self setRequested:0];
    r20 = [self setRetryAt:0];
    r21 = [self setReadFailed:0];
    r22 = [self setAuthMissing:0];
    r23 = [self anchor];
    r24 = [self loadScores:r23];
    r25 = [self push];
    if (!r25) goto label_0x282e5c;
    r26 = [self push];
    r27 = [(id)r26 receiving];
    if ((r27 & 1)) goto label_0x282f90;
    r28 = [self push];
    r29 = [(id)r28 connecting];
    if ((r29 & 1)) goto label_0x282e5c;
    r30 = [self push];
    r31 = [self room];
    r32 = [self anchor];
    r33 = [(id)r30 connectAudienceRoom:r31 anchor:r32];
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x283014;
    r2 = [self sheet];
    r3 = [self stopped];
    if ((r3 & 1)) goto label_0x282ffc;
    r4 = [self fallback];
    if (from == r4) goto label_0x283030;

label_0x282ffc: ;
    r5 = [from showProfileMessage:@"观众榜已变化，请重新打开后再试"];
    r6 = hook_or_fn_0x192488(@"观众榜已变化，请重新打开后再试", @"观众榜已变化，请重新打开后再试");
    if ((*stack_chk_guard) != v8) goto label_0x2835e4;
    return;

label_0x283030: ;
    r7 = from.window;
    if (!r7) goto label_0x282ffc;
    r8 = [self openingProfile];
    if (!(r8 & 1)) goto label_0x283064;
    goto label_0x283004;

label_0x283064: ;
    r9 = [self prefersOriginal];
    if ((r9 & 1)) goto label_0x28307c;
    r10 = [self prefersLocal];
    if (!(r10 & 1)) goto label_0x283088;

label_0x28307c: ;
    goto label_0x283004;
    r11 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if (!r11) goto label_0x28310c;
    r12 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues");
    if (!r12) goto label_0x28310c;
    r13 = [self revision];
    if (r13 != g_data_0x88e660) goto label_0x283118;
    r14 = [self owner];
    r15 = hook_or_fn_0x191df0(r14);
    r16 = [(id)r14 isEqual:((r15 == 0) ? @"" : r15)];
    if (!r16) goto label_0x283118;
    r17 = UIApplication.sharedApplication;
    r18 = [(id)r17 applicationState];
    if (!r18) goto label_0x283124;
    goto label_0x283004;

label_0x28310c: ;
    goto label_0x283004;

label_0x283118: ;
    goto label_0x283004;
    r19 = hook_or_fn_0x285284(r2, 0);
    if (!r19) goto label_0x283274;
    r20 = [self room];
    r21 = hook_or_fn_0x279ef8(r2, r20);
    if (!r21) goto label_0x283280;
    r22 = [openProfileRow objectForKeyedSubscript:@"uid"];
    r23 = hook_or_fn_0x2a1c1c(r22, r20, @"uid");
    r24 = [self snapshot];
    r25 = [self scores];
    r26 = [self mergedPushedScores];
    r27 = hook_or_fn_0x285f70(r24, r25, r26, 0);
    r28 = [(id)r27 countByEnumeratingWithState:&local_0xb0 objects:&local_0xf8 count:16];
    if (!r28) goto label_0x28326c;

label_0x28320c: ;

label_0x283210: ;
    if ((*v8) == (*v8)) goto label_0x283220;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x283220: ;
    if (!r23) goto label_0x283254;
    r30 = [r23[0] objectForKeyedSubscript:@"uid"];
    r31 = [(id)r23 isEqual:r30];
    if (r31) goto label_0x28328c;
    if ((0 + 1) < r28) goto label_0x283210;
    r32 = [(id)r27 countByEnumeratingWithState:&local_0xb0 objects:&local_0xf8 count:16];
    if (r32) goto label_0x28320c;

label_0x28326c: ;
    goto label_0x283294;

label_0x283274: ;
    goto label_0x283004;

label_0x283280: ;
    goto label_0x283004;

label_0x28328c: ;
    r33 = [0 objectForKeyedSubscript:@"hidden"];
    r34 = [(id)r33 boolValue];
    if (!(r34 & 1)) goto label_0x2832c4;
    if (0) goto label_0x2833b0;
    goto label_0x2833e0;

label_0x2832c4: ;
    r35 = [0 objectForKeyedSubscript:@"profileHidden"];
    r36 = [(id)r35 boolValue];
    if (!(r36 & 1)) goto label_0x2832ec;
    goto label_0x283334;
    r37 = [openProfileRow objectForKeyedSubscript:@"hidden"];
    r38 = [(id)r37 boolValue];
    if (!(r38 & 1)) goto label_0x283310;
    goto label_0x283330;

label_0x283310: ;
    r39 = [openProfileRow objectForKeyedSubscript:@"profileHidden"];
    r40 = [(id)r39 boolValue];
    if (!0) goto label_0x2833e0;
    if ((r40 & 1)) goto label_0x2833b0;
    r41 = [0 objectForKeyedSubscript:@"sec"];
    r42 = hook_or_fn_0x2a18cc(r41, @"sec");
    r43 = [openProfileRow objectForKeyedSubscript:@"sec"];
    r44 = hook_or_fn_0x2a18cc(r43, @"sec");
    r45 = [(id)r42 isEqual:r44];
    if (!(r45 & 1)) goto label_0x2833e0;

label_0x2833b0: ;
    r46 = [0 mutableCopy];
    r47 = [openProfileRow objectForKeyedSubscript:@"hidden"];
    r48 = [(id)r47 boolValue];
    if (!r48) goto label_0x283400;
    goto label_0x283428;

label_0x2833e0: ;
    r49 = [from showProfileMessage:@"用户资料已变化，请刷新榜单后重试"];
    r50 = hook_or_fn_0x192488(@"暂时无法打开该用户主页，请稍后重试", @"用户资料已变化，请刷新榜单后重试");
    goto label_0x2835d8;

label_0x283400: ;
    r51 = [openProfileRow objectForKeyedSubscript:@"profileHidden"];
    r52 = [(id)r51 boolValue];
    if (!r52) goto label_0x28343c;
    r53 = [(id)r46 setObject:kCFBooleanTrue forKeyedSubscript:@"profileHidden"];

label_0x28343c: ;
    r54 = [openProfileRow objectForKeyedSubscript:@"profileUnavailable"];
    r55 = [(id)r54 boolValue];
    if (!r55) goto label_0x283474;
    r56 = [(id)r46 setObject:kCFBooleanTrue forKeyedSubscript:@"profileUnavailable"];

label_0x283474: ;
    r57 = [self owner];
    r58 = [self room];
    r59 = [self revision];
    r60 = [(id)r2 window];
    *&local_0xa8 = /* weak */ self;
    r61 = [self fragment];
    *&local_0xa0 = /* weak */ r61;
    r62 = [from showProfileMessage:@"正在打开用户主页…"];
    r63 = [self setOpeningProfile:1];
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
    r2 = [self sheet];
    if (!r2) goto label_0x283734;

label_0x283694: ;
    r3 = [UIWindow class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x283734;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(NSClassFromString, @"LynxView"));
    if ((r5 & 1)) goto label_0x2836bc;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(NSClassFromString, @"BDXLynxView"));
    if (!(r6 & 1)) goto label_0x283718;

label_0x2836bc: ;
    r7 = [(id)r2 superview];
    if (!r7) goto label_0x283718;
    r8 = [(id)r2 superview];
    r9 = [UIWindow class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9);
    if ((r10 & 1)) goto label_0x283718;
    r11 = [(id)r2 superview];

label_0x283718: ;
    r12 = [(id)r2 superview];
    if (r12) goto label_0x283694;
    if (!page) goto label_0x283828;
    if (!r11) goto label_0x283828;
    r13 = [showFallbackIn isDescendantOfView:page];
    if (!r13) goto label_0x283828;
    r14 = [page isDescendantOfView:r11];
    if (!r14) goto label_0x283828;
    r15 = hook_or_fn_0x285d9c(showFallbackIn, r11, r11);
    if (!(r15 & 1)) goto label_0x283828;
    r16 = showFallbackIn.bounds;
    r17 = [showFallbackIn convertRect:r11 toView:v3];
    r18 = showFallbackIn.superview;
    if (!r18) goto label_0x283800;
    r19 = [(id)r18 clipsToBounds];
    if (r18 == r11) goto label_0x2837b8;
    if (!r19) goto label_0x2837d0;
    r20 = [(id)r18 bounds];
    r21 = [(id)r18 convertRect:r11 toView:v3];
    r22 = DY_SDK_CALL(CGRectIntersection, r21, r11, r11);
    r23 = DY_SDK_CALL(CGRectIsEmpty, r22, r11, r11);
    if ((r23 & 1)) goto label_0x283e1c;
    if (r18 == r11) goto label_0x283800;
    r24 = [(id)r18 superview];
    if (r24) goto label_0x2837a4;
    r25 = page.bounds;
    if (d10 >= (d2 * 0.6)) goto label_0x283830;

label_0x283828: ;
    r26 = DY_SDK_CALL(CGRectIsNull, showFallbackIn);
    if ((r26 & 1)) goto label_0x283854;
    r27 = DY_SDK_CALL(CGRectIsEmpty, r26);
    if (!r27) goto label_0x283888;

label_0x283854: ;
    r28 = [self removeFallback];
    goto label_0x28386c;

label_0x283864: ;
    r29 = [(id)r24 removeFallback];
    return;

label_0x283888: ;
    r30 = [self fallbackSlot];
    if (r30 == showFallbackIn) goto label_0x2838a8;
    goto label_0x2838dc;

label_0x2838a8: ;
    r31 = [self fallback];
    r32 = [(id)r31 superview];
    if (r32 == r11) goto label_0x283b58;

label_0x2838dc: ;
    r33 = [self removeFallback];
    r34 = [self setFallbackSlot:showFallbackIn];
    r35 = [showFallbackIn isUserInteractionEnabled];
    r36 = [self setSlotInteraction:r35];
    r37 = [showFallbackIn accessibilityElementsHidden];
    r38 = [self setSlotAccessibility:r37];
    r39 = [[DY778LAAudienceFallback alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r40 = [self setFallback:r39];
    *(v29 - 0x90) = /* weak */ self;
    r41 = [self fallback];
    *(v29 - 0x98) = /* weak */ r41;
    r42 = [self fallback];
    r43 = [(id)r42 setOpenProfile:(v29 - 0xc8)];
    r44 = [self fallback];
    r45 = [(id)r44 setRefresh:&local_0xb0];
    r46 = [self fallback];
    r47 = [(id)r46 setLoadMore:&local_0x88];
    r48 = [self fallback];
    r49 = [(id)r48 setShowOriginal:&local_0x60];
    r50 = [self fallback];
    r51 = [(id)r50 setSwitchRank:&local_0x38];
    r52 = [self fallback];
    r53 = [(id)r11 addSubview:r52];
    r54 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r52, (v29 - 0x90), r52);
    if ((r54 & 1)) goto label_0x283b30;
    r55 = [self fallback];
    r56 = [(id)r55 setAlpha:0.0];
    r57 = [UIView animateWithDuration:&local_0x10 animations:v3];
    r58 = [self prefersOriginal];
    if (!r58) goto label_0x283b70;
    r59 = [self slotInteraction];
    goto label_0x283b74;

label_0x283b70: ;
    r60 = [showFallbackIn setUserInteractionEnabled:0];
    r61 = [self prefersOriginal];
    if (!r61) goto label_0x283b90;
    r62 = [self slotAccessibility];
    goto label_0x283b94;

label_0x283b90: ;

label_0x283b94: ;
    r63 = [showFallbackIn setAccessibilityElementsHidden:v2];
    r64 = [self prefersLocal];
    r65 = [self fallback];
    r66 = [(id)r65 setLocalMode:r64];
    r67 = [self prefersOriginal];
    r68 = [self fallback];
    r69 = [(id)r68 setOriginalMode:r67];
    r70 = [self fallback];
    r71 = [(id)r70 adoptHostStyle:showFallbackIn];
    r72 = [self fallback];
    r73 = [(id)r72 setFrame:CGRectMake(d0, d1, d2, d3)];
    r74 = [self fallback];
    r75 = [(id)r11 bringSubviewToFront:r74];
    r76 = [self prefersLocal];
    if (!r76) goto label_0x283c98;
    r77 = [self fallback];
    r78 = [(id)r77 setHasMore:0];
    r79 = [self fallback];
    r80 = [self sheet];
    r81 = [self contextMissing];
    if (!(r81 & 1)) goto label_0x283d2c;
    goto label_0x283d40;

label_0x283c98: ;
    r82 = [(id)r81 snapshot];
    r83 = [(id)r81 scores];
    r84 = [(id)r81 mergedPushedScores];
    r85 = [self waitingForScore];
    r86 = hook_or_fn_0x285f70(r82, r83, r84, r85);
    r87 = [self contextMissing];
    if (!r87) goto label_0x283d60;
    r88 = [self fallback];
    r89 = [self loading];
    r90 = [(id)r88 updateContextWaiting:r89];
    goto label_0x283e10;

label_0x283d2c: ;
    r91 = [(id)v8 room];
    r92 = [(id)r86 updateRoomGifts:r88 room:r91];
    if ((self & 1)) goto label_0x283d50;
    goto label_0x28385c;

label_0x283d60: ;
    r93 = [self hasMore];
    r94 = [self fallback];
    r95 = [(id)r94 setHasMore:r93];
    r96 = [self loadingMore];
    if (!(r96 & 1)) goto label_0x283d9c;
    goto label_0x283dac;

label_0x283d9c: ;
    r97 = [self retryAt];

label_0x283dac: ;
    r98 = [self fallback];
    r99 = [(id)r98 setLoadingMore:(d0 > 0.0)];
    r100 = [self fallback];
    r101 = [self loading];
    r102 = [self readFailed];
    r103 = [self authMissing];
    r104 = [(id)r100 updateRows:r86 loading:r101 failed:r102 authMissing:r103];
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
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x283ed0;
    r2 = [self ticking];
    if ((r2 & 1)) goto label_0x283ed0;
    r3 = [self setTicking:1];
    r4 = [self updateVisiblePage];
    r5 = [self setTicking:0];
    if (0) goto label_0x283ed8;

label_0x283ed0: ;
    return;

label_0x283ed8: ;
    r6 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x283ef0;
    if (!0) goto label_0x283ef4;

label_0x283ef0: ;
    r7 = DY_SDK_CALL(objc_end_catch);
    r8 = __Unwind_Resume(r6);
    r9 = DY_SDK_CALL(objc_terminate, r8);
    r10 = DY_SDK_CALL(objc_begin_catch, r9);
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
    r1 = [self stopped];
    if (!(r1 & 1)) goto label_0x283f40;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x284e54;
    return;

label_0x283f40: ;
    r2 = [self fragment];
    if (!r2) goto label_0x283fec;
    r3 = hook_or_fn_0x285110(r2);
    if (!r3) goto label_0x283fec;
    r4 = [self revision];
    if (r4 != g_data_0x88e660) goto label_0x283fec;
    r5 = [self owner];
    r6 = hook_or_fn_0x191df0(r5);
    r7 = [(id)r5 isEqual:((r6 == 0) ? @"" : r6)];
    if (!(r7 & 1)) goto label_0x283ff0;
    r8 = UIApplication.sharedApplication;
    r9 = [(id)r8 applicationState];
    if (!r9) goto label_0x284014;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x284e54;
    [self leaveTab];
    return;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x284e54;
    [self stop];
    return;

label_0x284014: ;
    r10 = [self sheet];
    r11 = [(id)r10 window];
    if (!r11) goto label_0x284478;

label_0x284044: ;
    r12 = [self sheet];
    r13 = [(id)r12 window];
    if (!r13) goto label_0x2844e4;
    r14 = [self sheet];
    r15 = hook_or_fn_0x285284(r14, &local_0xbf);
    if (!r15) goto label_0x28451c;
    r16 = [self prefersLocal];
    if (!r16) goto label_0x2840c0;
    r17 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", &local_0xbf);
    if ((r17 & 1)) goto label_0x2840c0;
    r18 = [self setPrefersLocal:0];
    r19 = [self prefersOriginal];
    if ((r19 & 1)) goto label_0x2840d8;
    r20 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", &local_0xbf, 0);
    if ((r20 & 1)) goto label_0x2840d8;
    r21 = [self setPrefersLocal:1];

label_0x2840d8: ;
    r22 = [NSProcessInfo processInfo];
    r23 = [(id)r22 systemUptime];
    r24 = [self setLastVisible:v2];
    r25 = [self setPage:r15];
    r26 = [NSMutableArray arrayWithObject:r15];
    r27 = [(id)r26 count];
    if (!r27) goto label_0x28422c;
    if (!-600) goto label_0x28422c;
    r28 = [(id)r26 lastObject];
    r29 = [(id)r26 removeLastObject];
    r30 = [(id)r28 isHidden];
    if ((r30 & 1)) goto label_0x2841e4;
    r31 = [(id)r28 alpha];
    if (d0 > 0.02) goto label_0x2841e4;
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, DY_SDK_CALL(NSClassFromString, @"LynxListContainerView"), r15);
    if (!(r32 & 1)) goto label_0x2841c8;
    r33 = hook_or_fn_0x285d9c(r28, r15, r15);
    if (!r33) goto label_0x2841c8;
    r34 = [(id)r28 bounds];
    r35 = [(id)r15 bounds];
    if (d8 < (d2 * 0.6)) goto label_0x2841c8;
    r36 = [(id)r28 bounds];
    if (d3 >= 120) goto label_0x2841f0;

label_0x2841c8: ;
    r37 = [(id)r28 subviews];
    r38 = [(id)r26 addObjectsFromArray:r37];
    goto label_0x284148;

label_0x2841f0: ;
    if (!0) goto label_0x284220;
    r39 = [(id)r28 bounds];
    r40 = [(id)r28 bounds];
    r41 = [0 bounds];
    r42 = [0 bounds];
    if ((d8 * d3) <= (d8 * d3)) goto label_0x2841e4;
    goto label_0x2841e0;
    r43 = [self sheet];
    r44 = [self room];
    r45 = hook_or_fn_0x279ef8(r43, r44);
    if (!r45) goto label_0x284598;
    r46 = [self setContextMissing:0];
    r47 = [self requested];
    if ((r47 & 1)) goto label_0x2842a4;
    r48 = [NSProcessInfo processInfo];
    r49 = [(id)r48 systemUptime];
    r50 = [self setLastRequest:0];

label_0x2842a4: ;
    r51 = [(id)r45 objectForKeyedSubscript:@"room"];
    r52 = [self setRoom:r51];
    r53 = [(id)r45 objectForKeyedSubscript:@"sec"];
    r54 = hook_or_fn_0x2a18cc(r53, @"sec");
    r55 = [self setAnchorSec:r54];
    r56 = [self setOpened:1];
    r57 = [self prefersLocal];
    if ((r57 & 1)) goto label_0x28456c;
    r58 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", 1);
    if (!(r58 & 1)) goto label_0x28456c;
    r59 = [(id)r45 objectForKeyedSubscript:@"uid"];
    r60 = hook_or_fn_0x2a1c1c(r59, @"uid");
    r61 = [self loadScores:r60];
    r62 = [NSProcessInfo processInfo];
    r63 = [(id)r62 systemUptime];
    r64 = [self inFlight];
    if (!r64) goto label_0x2843d4;
    r65 = [self requestDeadline];
    if (d8 < d0) goto label_0x2843d4;
    r66 = [self ticket];
    r67 = [self setTicket:(r66 + 1)];
    r68 = [self client];
    r69 = [(id)r68 cancel];
    r70 = [self setInFlight:0];
    r71 = [NSError errorWithDomain:(*NSURLErrorDomain) code:-1001 userInfo:0];
    r72 = [self audiencePageFailed:r71];
    r73 = [self retryAt];
    if (d0 <= 0.0) goto label_0x284418;
    r74 = [self retryAt];
    if (d8 < d0) goto label_0x284418;
    r75 = [self pageOffset];
    r76 = [self setLoading:(r75 == 0)];
    r77 = [self loading];
    r78 = [self setLoadingMore:(r75 == 0)];
    r79 = [self requestAudiencePage];
    r80 = [self requested];
    if ((r80 & 1)) goto label_0x284438;
    r81 = [self loadingDeadline];
    if (d8 < d0) goto label_0x284438;
    r82 = [self setLoading:0];
    r83 = [self clearRows];
    r84 = [self showFallbackIn:((r28 == 0) ? r15 : r28) page:r15];
    r85 = [self fallback];
    if (r85) goto label_0x284c94;
    r86 = [self prefersOriginal];
    if (!(r86 & 1)) goto label_0x2847e8;
    goto label_0x284c94;
    r87 = [self opened];
    if ((r87 & 1)) goto label_0x284044;
    r88 = [self container];
    r89 = hook_or_fn_0x285144(r88, ((r28 == 0) ? r15 : r28), r15);
    if (r89) goto label_0x2844cc;
    r90 = hook_or_fn_0x19161c(r89, ((r28 == 0) ? r15 : r28), r15);
    r91 = [(id)r90 viewIfLoaded];
    r92 = [self setSheet:r91];
    if (r89) goto label_0x28403c;
    goto label_0x28403c;
    r93 = [self opened];
    if ((r93 & 1)) goto label_0x283ff0;
    r94 = [0[0xef0] processInfo];
    r95 = [(id)r94 systemUptime];
    r96 = [self created];
    if ((d8 - d0) <= 5) goto label_0x283f2c;
    goto label_0x283ff0;

label_0x28451c: ;
    r97 = [(id)v0 leaveTab];
    if ((0 & 1)) goto label_0x284660;
    r98 = [self lastVisible];
    if (d0 == 0.0) goto label_0x284600;
    r99 = [0[0xef0] processInfo];
    r100 = [(id)r99 systemUptime];
    r101 = [self lastVisible];
    if ((d9 - d0) <= 1.2) goto label_0x284600;
    goto label_0x284658;
    r102 = [self requested];
    if ((r102 & 1)) goto label_0x284708;
    r103 = [self inFlight];
    if ((r103 & 1)) goto label_0x284708;
    r104 = [self push];
    if (!r104) goto label_0x2846fc;
    goto label_0x284708;

label_0x284598: ;
    r105 = [(id)v0 opened];
    if (!r105) goto label_0x2845ac;
    r106 = [self leaveTab];
    r107 = [self setPage:r94];
    r108 = [self setContextMissing:1];
    r109 = [0[0xef0] processInfo];
    r110 = [(id)r109 systemUptime];
    r111 = [self contextDeadline];
    r112 = [self setLoading:(d8 > d0)];
    r113 = [self loading];
    r114 = [self setReadFailed:(d8 > d0)];
    r115 = [self clearRows];
    goto label_0x2847c4;
    r116 = [self lastVisible];
    if (d0 == 0.0) goto label_0x28461c;
    if (d8 == 0.0) goto label_0x284660;
    goto label_0x284660;

label_0x28461c: ;
    r117 = [0[0xef0] processInfo];
    r118 = [(id)r117 systemUptime];
    r119 = [self created];
    if (d8 == 0.0) goto label_0x28464c;

label_0x28464c: ;
    if (d9 <= 6) goto label_0x284660;
    r120 = [self stop];
    goto label_0x2847e0;
    r121 = [self lastVisible];
    if (6 != 0.0) goto label_0x2847e0;
    r122 = [0[0xef0] processInfo];
    r123 = [(id)r122 systemUptime];
    r124 = [self created];
    if ((d8 - 6) <= 5) goto label_0x2847e0;
    r125 = [self container];
    r126 = hook_or_fn_0x285144(r125);
    if (r126) goto label_0x2846dc;
    r127 = hook_or_fn_0x19161c(r126);
    r128 = [(id)r127 viewIfLoaded];
    r129 = [self setSheet:r128];
    if (r126) goto label_0x2846f0;
    goto label_0x2847dc;
    r130 = [self retryAt];
    if (5 == 0.0) goto label_0x284780;
    r131 = [self ticket];
    r132 = [self setTicket:(r131 + 1)];
    r133 = [self client];
    r134 = [(id)r133 cancel];
    r135 = [self push];
    r136 = [(id)r135 close];
    r137 = [self setPush:0];
    r138 = [self setPushAnchor:0];
    r139 = [self setRequested:0];
    r140 = [self setInFlight:0];
    r141 = [self setRetryAt:0];
    r142 = [self setLoadingMore:0];
    r143 = [self setPendingRows:0];
    r144 = [(id)r127 objectForKeyedSubscript:@"uid"];
    r145 = hook_or_fn_0x2a1c1c(r144, @"uid");
    r146 = [self setAnchor:r145];
    r147 = [self setLoading:0];
    r148 = [self clearRows];

label_0x2847c4: ;
    r149 = [self showFallbackIn:((r28 == 0) ? r94 : r28) page:r94];

label_0x2847dc: ;
    goto label_0x283f2c;

label_0x2847e8: ;
    if (!r144) goto label_0x284c98;
    r150 = hook_or_fn_0x285f1c(r144, @"ui");
    r151 = hook_or_fn_0x285f1c(r150, @"children");
    r152 = hook_or_fn_0x2a1970(r151, @"children");
    r153 = [NSMutableArray arrayWithArray:r152];
    r154 = hook_or_fn_0x285f1c(r150, @"visibleCells", r152);
    r155 = hook_or_fn_0x2a1970(r154, @"visibleCells", r152);
    r156 = [(id)r155 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0x100) count:16];
    if (!r156) goto label_0x284910;

label_0x2848a8: ;

label_0x2848ac: ;
    if ((*v8) == (*v8)) goto label_0x2848bc;
    r157 = DY_SDK_CALL(objc_enumerationMutation, r155);

label_0x2848bc: ;
    r158 = hook_or_fn_0x285f1c(v8[0], @"holdingUI");
    if (r158) goto label_0x2848ec;
    r159 = hook_or_fn_0x285f1c(v8[0], @"ui");
    if (!r159) goto label_0x2848f8;
    r160 = [(id)r153 addObject:r159];
    if ((0 + 1) < r156) goto label_0x2848ac;
    r161 = [(id)r155 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0x100) count:16];
    if (r161) goto label_0x2848a8;
    if (!r28) goto label_0x284950;
    r162 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, DY_SDK_CALL(NSClassFromString, @"LynxView"), &local_0x100, (v29 - 0x100));
    if ((r162 & 1)) goto label_0x284958;
    r163 = [(id)r28 superview];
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
    r171 = [(id)r170 count];
    if (r171 hi 0xfa0) goto label_0x284a58;
    r172 = [(id)r170 allValues];
    r173 = [(id)r153 addObjectsFromArray:r172];
    r174 = [NSMutableArray new];
    r175 = [NSHashTable hashTableWithOptions:512];
    r176 = [(id)r153 countByEnumeratingWithState:&local_0xc0 objects:&local_0x260 count:16];
    if (!r176) goto label_0x284bd8;

label_0x284aa8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x284ab8;
    r177 = DY_SDK_CALL(objc_enumerationMutation, r153);

label_0x284ab8: ;
    r178 = [(id)r175 containsObject:v8[0]];
    if ((r178 & 1)) goto label_0x284bc0;
    r179 = [(id)r175 addObject:v8[0]];
    r180 = DY_SDK_CALL(NSSelectorFromString, @"itemKey", v8[0]);
    r181 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r180, v8[0]);
    if (!(r181 & 1)) goto label_0x284bc0;
    r182 = hook_or_fn_0x285f1c(v8[0], @"view", v8[0]);
    r183 = [UIView class];
    r184 = DY_SDK_CALL(objc_opt_isKindOfClass, r182, r183, v8[0]);
    if (!(r184 & 1)) goto label_0x284bbc;
    if (r182 == r28) goto label_0x284bbc;
    r185 = [(id)r182 isDescendantOfView:r28];
    if (!r185) goto label_0x284bbc;
    r186 = hook_or_fn_0x285d9c(r182, r28, r28);
    if (!r186) goto label_0x284bbc;
    r187 = [(id)r182 bounds];
    r188 = [(id)r28 bounds];
    if (d9 > (d2 * d10)) goto label_0x284bbc;
    r189 = [(id)r182 bounds];
    if (d3 > 36) goto label_0x284bbc;
    r190 = [(id)r182 bounds];
    if (d3 > d11) goto label_0x284bbc;
    r191 = [NSDictionary dictionaryWithObjects:&local_0x250 forKeys:&local_0x240 count:2];
    r192 = [(id)r174 addObject:r191];
    if ((0 + 1) < r176) goto label_0x284aac;
    r193 = [(id)r153 countByEnumeratingWithState:&local_0xc0 objects:&local_0x260 count:16];
    if (r193) goto label_0x284aa8;
    r194 = [(id)r174 countByEnumeratingWithState:&local_0x70 objects:&local_0x1c0 count:16];
    if (!r194) goto label_0x284c94;

label_0x284c14: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x284c24;
    r195 = DY_SDK_CALL(objc_enumerationMutation, r174);
    r196 = [(*v8)[0] objectForKeyedSubscript:@"view"];
    r197 = [(*v8)[0] objectForKeyedSubscript:@"component"];
    r198 = [self decorated];
    r199 = [self bindRow:r196 component:r197 seen:r198];
    if ((0 + 1) < r194) goto label_0x284c18;
    r200 = [(id)r174 countByEnumeratingWithState:&local_0x70 objects:&local_0x1c0 count:16];
    if (r200) goto label_0x284c14;

label_0x284c98: ;
    r201 = [self mergedPushedScores];
    r202 = [self snapshot];
    r203 = [self scores];
    r204 = hook_or_fn_0x285f70(r202, r203, r201, 0);
    r205 = [(id)r204 countByEnumeratingWithState:&local_0x30 objects:&local_0x140 count:16];
    if (!r205) goto label_0x284d8c;

label_0x284d18: ;
    if ((*v8) == (*v8)) goto label_0x284d28;
    r206 = DY_SDK_CALL(objc_enumerationMutation, r204);

label_0x284d28: ;
    r207 = [v8[0] objectForKeyedSubscript:@"hidden"];
    r208 = [(id)r207 boolValue];
    if (!r208) goto label_0x284d50;
    goto label_0x284d70;
    r209 = [v8[0] objectForKeyedSubscript:@"contribution"];
    r210 = [(id)r209 length];
    if (!r210) goto label_0x284da0;
    if ((0 + 1) < r205) goto label_0x284d1c;
    r211 = [(id)r204 countByEnumeratingWithState:&local_0x30 objects:&local_0x140 count:16];
    if (r211) goto label_0x284d18;
    goto label_0x284dd4;
    r212 = [(id)r201 count];
    if (!r212) goto label_0x284dc8;
    r213 = [self waitingForScore];
    goto label_0x284dcc;

label_0x284dc8: ;

label_0x284dcc: ;
    r214 = [self prefersOriginal];
    if ((r214 & 1)) goto label_0x284e4c;
    r215 = [self fallback];
    if (!r215) goto label_0x284e48;
    r216 = [self loading];
    if ((r216 & 1)) goto label_0x284e48;
    r217 = [self loadingMore];
    if ((r217 & 1)) goto label_0x284e48;
    r218 = [self inFlight];
    if ((r218 & 1)) goto label_0x284e48;
    r219 = [self retryAt];
    if (d0 != 0.0) goto label_0x284e48;
    r220 = [self lastRequest];
    if (d0 <= 0.0) goto label_0x284e48;
    r221 = [self lastRequest];
    if ((d8 - d0) < d9) goto label_0x284e4c;
    r222 = [self refreshScores];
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

// [0x2850ac..0x285110]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
