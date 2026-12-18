// ============================================================================
//  DIHomeUFIButton.mm
//  Subsystem : DI / Features
//  Hierarchy : DIHomeUFIButton : UIButton
//  Layout    : Binary Class @ 0x887bb8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 72 helper/hook funcs
//  Pref Keys : DYInsDYskinHomeRailEnabled, DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar, DYInsPlaybackAllBottomBarsMode, DYInsTopBarSearchMode, DYInsTopBarSideBarMode
//  Class Refs: AWECommentInputBackgroundView, AWEFeedVideoButton, AWERouter, AWESearchViewController, DIFeedBtnState, DIInsAuthorBarView, DIInsMoreHitView, DIInsMoreRowView (+28 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3dfac8..0x3e1428] // Refs: DIInsAuthorBarView, NSArray, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x3dfac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r273;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x270, local_0x2b8, local_0x338, local_0x3b8, local_0x438, local_0x450, local_0x4d0;
    DYVal local_0x550, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v30, v5, v8, v9, w1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bed7, v30, arg3);
    r2 = hook_or_fn_0x4509b4(r1, 0x88bed7, v30, arg3);
    if (!(r2 & 1)) goto label_0x3dfc70;
    r3 = hook_or_fn_0x3e1c6c(arg0, 0x88bed7, v30, arg3);
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(((r4 == 0) ? DYVal(@"" ) : DYVal(r4)), @selector(length));
    if (r5) goto label_0x3dfba0;
    r6 = hook_or_fn_0x3d0128(arg0, @"AWEButton", 0, arg3);
    r7 = DYMsg(r6, @selector(accessibilityLabel));

label_0x3dfba0: ;
    r8 = DYMsg(arg1, @selector(viewIfLoaded));
    r9 = hook_or_fn_0x3d0128(r8, @"AWEPlayInteractionUserProfileContainerView", 0);
    r10 = hook_or_fn_0x3d0128(r9, @"AWEPlayInteractionUserProfilePictureView", 0);
    r11 = hook_or_fn_0x3d0128(r9, @"AWEPlayInteractionFollowPromptView", 0);

label_0x3dfc20: ;
    if (!r9) goto label_0x3dfd40;
    if (r9 == r8) goto label_0x3dfd40;
    r12 = hook_or_fn_0x3cd740(r9, @"AWEBaseElementView");
    if (!r12) goto label_0x3dfc54;
    r13 = hook_or_fn_0x3cd778(r9, @"element");
    if (r13) goto label_0x3dfd3c;

label_0x3dfc54: ;
    r14 = DYMsg(r9, @selector(superview));
    goto label_0x3dfc20;

label_0x3dfc70: ;
    if (!r14) goto label_0x3dfc84;
    r15 = DYMsg(r14, @selector(removeFromSuperview));
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bed7, 0, 1);

label_0x3dfc84: ;
    r17 = DYMsg(arg0, @selector(subviews));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x450, 16);
    if (!r18) goto label_0x3e13f8;

label_0x3dfcc4: ;

label_0x3dfcc8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dfcd8;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x3dfcd8: ;
    r20 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bee0);
    if (((r20 == 0) & 1)) goto label_0x3dfd1c;
    r21 = DYMsg(v8[0], @selector(bounds));
    r22 = hook_or_fn_0x02d0ac(v8[0], 0x88bee0);
    r23 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), 1);
    r24 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bee0, 0, 1);
    if ((0 + 1) < r18) goto label_0x3dfcc8;
    r25 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x450, 16);
    if (r25) goto label_0x3dfcc4;
    goto label_0x3e13f8;

label_0x3dfd3c: ;

label_0x3dfd5c: ;
    if (!(*DYVal(v8))) goto label_0x3dfdac;
    if ((*DYVal(v8)) == r8) goto label_0x3dfdac;
    r26 = hook_or_fn_0x3cd740((*DYVal(v8)), @"AWEBaseElementView");
    if (!r26) goto label_0x3dfd90;
    r27 = hook_or_fn_0x3cd778((*DYVal(v8)), @"element");
    if (r27) goto label_0x3dfdac;

label_0x3dfd90: ;
    r28 = DYMsg((*DYVal(v8)), @selector(superview));
    goto label_0x3dfd5c;

label_0x3dfdac: ;
    r29 = hook_or_fn_0x3d0128((*DYVal(v8)), @"AWEButton", 0);
    r30 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(hasPrefix:), @"@");
    if (!r30) goto label_0x3dfe10;
    r31 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(length));
    if (r31 < 2) goto label_0x3dfe10;
    r32 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(substringFromIndex:), 1);
    r33 = hook_or_fn_0x3cd778((r20 == 0), @"model", 1);
    if (!r33) goto label_0x3dfe38;
    goto label_0x3dfe58;
    r34 = hook_or_fn_0x3cd778((r20 == 0), @"awemeModel", 1);
    if (!v0) goto label_0x3dfe84;
    r35 = hook_or_fn_0x3cd778(v0, @"model", 1);
    goto label_0x3dfe88;

label_0x3dfe84: ;

label_0x3dfe88: ;
    if (!r10) goto label_0x3dfeb4;
    r36 = DYCallSDK(objc_getAssociatedObject, r10, g_data_0x88ab98);
    goto label_0x3dfeb8;

label_0x3dfeb4: ;
    r37 = hook_or_fn_0x3cd778(0, @"author");
    if (r37) goto label_0x3dfef0;
    r38 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3dfef0: ;
    r39 = hook_or_fn_0x3cd778(r34, @"author");
    if (r39) goto label_0x3dff24;
    r40 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3dff24: ;
    if (0) goto label_0x3dff44;
    r41 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3dff44: ;
    r42 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x438, 3);
    if (!(0 == 0)) goto label_0x3dff78;

label_0x3dff78: ;
    if (r39) goto label_0x3dff80;

label_0x3dff80: ;
    if (!(r37 == 0)) goto label_0x3dff94;
    r43 = DYMsg(r32, @selector(length));
    if (!r43) goto label_0x3e0088;
    r44 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x3b8, 16);
    if (!r44) goto label_0x3e006c;

label_0x3dffd0: ;

label_0x3dffd4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dffe4;
    r45 = DYCallSDK(objc_enumerationMutation, r42);

label_0x3dffe4: ;
    r46 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((v8[0] == r46) & 1)) goto label_0x3e0050;
    r47 = hook_or_fn_0x3cd778(v8[0], @"nickname");
    r48 = DYMsg(objc_getClass("NSString"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r47, r48);
    if (!(r49 & 1)) goto label_0x3e004c;
    r50 = DYMsg(r47, @selector(isEqualToString:), r32);
    if ((r50 & 1)) goto label_0x3e0074;
    if ((0 + 1) < r44) goto label_0x3dffd4;
    r51 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x3b8, 16);
    if (r51) goto label_0x3dffd0;
    goto label_0x3e0088;
    if (v8[0]) goto label_0x3e011c;
    r52 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x338, 16);
    if (!r52) goto label_0x3e010c;

label_0x3e00ac: ;

label_0x3e00b0: ;
    if ((*DYVal(v8)) == (*v8[0])) goto label_0x3e00c0;
    r53 = DYCallSDK(objc_enumerationMutation, r42);

label_0x3e00c0: ;
    r54 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (!((v8[0] == r54) & 1)) goto label_0x3e0114;
    if ((0 + 1) < r52) goto label_0x3e00b0;
    r55 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x338, 16);
    if (r55) goto label_0x3e00ac;

label_0x3e010c: ;
    goto label_0x3e0118;

label_0x3e011c: ;
    r56 = hook_or_fn_0x3cd778(0, @"userID");
    if (!r56) goto label_0x3e0148;
    goto label_0x3e01a4;

label_0x3e0148: ;
    r57 = hook_or_fn_0x3cd778(0, @"secUid");
    if (!r57) goto label_0x3e0174;
    goto label_0x3e01a0;

label_0x3e0174: ;
    r58 = hook_or_fn_0x3cd184(arg1);
    r59 = DYMsg(objc_getClass("NSString"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, ((r58 == 0) ? DYVal(@"" ) : DYVal(r58)), r59);
    if ((r60 & 1)) goto label_0x3e01cc;

label_0x3e01cc: ;
    r61 = hook_or_fn_0x3cd778(0, @"secUid");
    r62 = DYMsg(objc_getClass("NSString"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, ((r61 == 0) ? DYVal(@"" ) : DYVal(r61)), r62);
    if ((r63 & 1)) goto label_0x3e0224;

label_0x3e0224: ;
    r64 = hook_or_fn_0x3cd778(0, @"followStatus");
    r65 = DYCallSDK(objc_opt_respondsToSelector, r64, @selector(integerValue));
    if (!(r65 & 1)) goto label_0x3e028c;
    r66 = DYMsg(r64, @selector(integerValue));
    if (r66 < 1) goto label_0x3e028c;
    r67 = DYMsg(@"", @selector(length));
    if (!r67) goto label_0x3e029c;
    r68 = hook_or_fn_0x3d3e04(r67, @selector(integerValue));
    r69 = DYMsg(r68, @selector(removeObjectForKey:), @"");
    goto label_0x3e029c;

label_0x3e028c: ;
    if (!r11) goto label_0x3e029c;
    r70 = DYMsg(r11, @selector(isHidden));
    if (!(r70 & 1)) goto label_0x3e02a4;

label_0x3e029c: ;
    goto label_0x3e02c0;

label_0x3e02a4: ;
    r71 = DYMsg(r11, @selector(alpha));
    r72 = DYMsg(arg0, @selector(subviews));
    r73 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2b8, 16);
    if (!r73) goto label_0x3e035c;

label_0x3e02fc: ;

label_0x3e0300: ;
    if ((*DYVal(v8)) == (*(d0 > 0.05))) goto label_0x3e0310;
    r74 = DYCallSDK(objc_enumerationMutation, r72);

label_0x3e0310: ;
    r75 = DYMsg(objc_getClass("DIInsAuthorBarView"), @selector(class));
    r76 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r75);
    if ((r76 & 1)) goto label_0x3e0344;
    r77 = DYMsg(v8[0], @selector(bounds));
    r78 = hook_or_fn_0x02d0ac(v8[0], r75);
    r79 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), 0);
    r80 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bee0, kCFBooleanTrue, 1);
    if ((0 + 1) < r73) goto label_0x3e0300;
    r81 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2b8, 16);
    if (r81) goto label_0x3e02fc;
    if (r1) goto label_0x3e038c;
    r82 = DYMsg(DYMsg(objc_getClass("DIInsAuthorBarView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    r83 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bed7, r82, 1);

label_0x3e038c: ;
    r84 = DYMsg(v0, @selector(superview));
    if (((r84 == arg0) & 1)) goto label_0x3e03b8;
    r85 = DYMsg(arg0, @selector(addSubview:), v0);
    r86 = DYMsg(@"", @selector(length));
    if (!r86) goto label_0x3e03ec;
    r87 = DYMsg(v0, @selector(boundAuthorID));
    r88 = DYMsg(r87, @selector(isEqualToString:), @"");
    goto label_0x3e03f0;

label_0x3e03ec: ;

label_0x3e03f0: ;
    r89 = DYMsg(v0, @selector(setNativeAvatarTarget:), ((r10 == 0) ? DYVal(r29 ) : DYVal(r10)));
    r90 = DYMsg(v0, @selector(setNativeFollowTarget:), r11);
    r91 = DYMsg(r90, @selector(setNativeAvatarElement:), r11);
    r92 = DYMsg(v0, @selector(setNativeAuthorElement:), v0);
    r93 = DYMsg(v0, @selector(setNativeAuthorButton:), r29);
    r94 = DYMsg(v0, @selector(setBoundAuthorSecUID:), @"");
    r95 = DYMsg(v0, @selector(setBoundAuthorModel:), 0);
    if (!0) goto label_0x3e06cc;
    r96 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r97 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r98 = DYMsg(@[@"avatarMedium", @"avatar168FromMedium", @"avatarLarge", @"avatarLarger", @"avatar300", @"avatarThumb", @"avatar168"], @selector(countByEnumeratingWithState:objects:count:), &local_0x270, (v29 - 0xf0), 16);
    if (!r98) goto label_0x3e06c4;

label_0x3e04bc: ;

label_0x3e04c0: ;
    if ((*DYVal(v8)) == (*DYVal(r98))) goto label_0x3e04d8;
    r99 = DYCallSDK(objc_enumerationMutation, @[@"avatarMedium", @"avatar168FromMedium", @"avatarLarge", @"avatarLarger", @"avatar300", @"avatarThumb", @"avatar168"]);

label_0x3e04d8: ;
    r100 = hook_or_fn_0x3cd778(0, v8[0]);
    if (!r100) goto label_0x3e068c;
    r101 = DYMsg(@[@"URLList", @"originURLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x550, 16);
    if (!r101) goto label_0x3e068c;

label_0x3e0530: ;

label_0x3e0534: ;
    if ((*DYVal(v8)) == (*DYVal(r101))) goto label_0x3e054c;
    r102 = DYCallSDK(objc_enumerationMutation, @[@"URLList", @"originURLList", @"urlList"]);

label_0x3e054c: ;
    r103 = hook_or_fn_0x3cd778(r100, v8[0]);
    r104 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r105 = DYCallSDK(objc_opt_isKindOfClass, r103, r104);
    if (!(r105 & 1)) goto label_0x3e0658;
    r106 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x4d0, 16);
    if (!r106) goto label_0x3e0654;

label_0x3e05a0: ;

label_0x3e05a4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3e05b4;
    r107 = DYCallSDK(objc_enumerationMutation, r103);

label_0x3e05b4: ;
    r108 = DYMsg(objc_getClass("NSString"), @selector(class));
    r109 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r108);
    if (!(r109 & 1)) goto label_0x3e05d8;
    goto label_0x3e0608;

label_0x3e05d8: ;
    r110 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r111 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r110);
    if (!(r111 & 1)) goto label_0x3e0604;
    r112 = DYMsg(v8[0], @selector(absoluteString));
    goto label_0x3e0608;

label_0x3e0604: ;
    r113 = DYMsg(0, @selector(length));
    if (!r113) goto label_0x3e0634;
    r114 = DYMsg(0, @selector(hasPrefix:), @"http");
    if (!r114) goto label_0x3e0634;
    r115 = DYMsg(r97, @selector(containsObject:), 0);
    if ((r115 & 1)) goto label_0x3e0634;
    r116 = DYMsg(r97, @selector(addObject:), 0);
    r117 = DYMsg(r96, @selector(addObject:), 0);
    if ((0 + 1) < r106) goto label_0x3e05a4;
    r118 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x4d0, 16);
    if (r118) goto label_0x3e05a0;
    if ((0 + 1) < r101) goto label_0x3e0534;
    r119 = DYMsg(@[@"URLList", @"originURLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x550, 16);
    if (r119) goto label_0x3e0530;
    if ((0 + 1) < r98) goto label_0x3e04c0;
    r120 = DYMsg(@[@"avatarMedium", @"avatar168FromMedium", @"avatarLarge", @"avatarLarger", @"avatar300", @"avatarThumb", @"avatar168"], @selector(countByEnumeratingWithState:objects:count:), &local_0x270, (v29 - 0xf0), 16);
    if (r120) goto label_0x3e04bc;
    goto label_0x3e06d4;
    r121 = NSArray0__struct.count;
    if (!r121) goto label_0x3e088c;
    r122 = DYMsg(@"", @selector(length));
    if (!r122) goto label_0x3e06f8;
    r123 = DYMsg(v0, @selector(setBoundAuthorID:), @"");
    if (!v0) goto label_0x3e0cd4;
    r124 = NSArray0__struct.count;
    if (!r124) goto label_0x3e0cd4;
    r125 = NSArray0__struct.firstObject;
    r126 = DYMsg(r125, @selector(length));
    if (!r126) goto label_0x3e0ccc;
    r127 = hook_or_fn_0x3e1d54(r126, @"", (v29 - 0xf0));
    r128 = DYMsg(r127, @selector(objectForKey:), r125);
    if (!r128) goto label_0x3e0780;
    r129 = hook_or_fn_0x3e1da0(r128, r125, (v29 - 0xf0));
    if (!r129) goto label_0x3e0780;
    r130 = hook_or_fn_0x3e1d54(r129, r125, (v29 - 0xf0));
    r131 = DYMsg(r130, @selector(removeObjectForKey:), r125);

label_0x3e0780: ;
    r132 = DYMsg(v0, @selector(requestedAvatarURL));
    r133 = DYMsg(r132, @selector(isEqualToString:), r125);
    if (!r133) goto label_0x3e0a3c;
    if (!0) goto label_0x3e0808;
    r134 = DYMsg(v0, @selector(avatarView));
    r135 = DYMsg(r134, @selector(image));
    if (!r135) goto label_0x3e0b2c;
    r136 = DYMsg(v0, @selector(avatarView));
    r137 = DYMsg(r136, @selector(image));
    r138 = hook_or_fn_0x3e1da0(r137, r125);
    if ((r138 & 1)) goto label_0x3e0b30;

label_0x3e0808: ;
    r139 = DYMsg(v0, @selector(avatarView));
    r140 = DYMsg(r139, @selector(image));
    if (!r140) goto label_0x3e0b50;
    r141 = DYMsg(v0, @selector(avatarView));
    r142 = DYMsg(r141, @selector(image));
    r143 = hook_or_fn_0x3e1da0(r142);
    if (!r143) goto label_0x3e0cc8;
    r144 = DYMsg(v0, @selector(avatarView));
    r145 = DYMsg(r144, @selector(setImage:), 0);
    goto label_0x3e0cc8;

label_0x3e088c: ;
    if (!0) goto label_0x3e08bc;
    r146 = DYMsg(v0, @selector(avatarView));
    r147 = DYMsg(r146, @selector(setImage:), 0);
    r148 = DYMsg(v0, @selector(setRequestedAvatarURL:), 0);

label_0x3e08bc: ;
    r149 = DYMsg(r10, @selector(accessibilityLabel));
    r150 = DYMsg(r32, @selector(length));
    if (!r150) goto label_0x3e0ab8;
    r151 = DYMsg(((r149 == 0) ? DYVal(@"" ) : DYVal(r149)), @selector(isEqualToString:), r32);
    if (!r151) goto label_0x3e0ab8;
    if (!r10) goto label_0x3e0a8c;
    r152 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r10);
    r153 = DYMsg(r152, @selector(count));
    if (!r153) goto label_0x3e0a78;
    r154 = DYMsg(r152, @selector(firstObject));
    r155 = DYMsg(r152, @selector(removeObjectAtIndex:), 0);
    r156 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r157 = DYCallSDK(objc_opt_isKindOfClass, r154, r156, 0);
    if (!(r157 & 1)) goto label_0x3e09c8;
    r158 = DYMsg(r154, @selector(image));
    if (!r158) goto label_0x3e09c4;
    r159 = DYMsg(r158, @selector(size));
    if (d0 < 20) goto label_0x3e09c4;
    r160 = DYMsg(r158, @selector(size));
    if (d1 < 20) goto label_0x3e09c4;
    r161 = hook_or_fn_0x3e1da0(r158, r156, 0);
    if ((r161 & 1)) goto label_0x3e09c4;
    r162 = DYMsg(r154, @selector(bounds));
    r163 = DYCallSDK(CGRectGetWidth, r162, r156, 0);
    if (d0 < 34) goto label_0x3e09b8;
    r164 = DYMsg(r154, @selector(bounds));
    r165 = DYCallSDK(CGRectGetHeight, r164, r156, 0);
    if (d0 >= 34) goto label_0x3e0c88;

label_0x3e09b8: ;
    if (0) goto label_0x3e09c4;
    r166 = DYMsg(r154, @selector(subviews));
    r167 = DYMsg(r166, @selector(countByEnumeratingWithState:objects:count:), &local_0x550, (v29 - 0xf0), 16);
    if (!r167) goto label_0x3e0a30;

label_0x3e09f8: ;

label_0x3e09fc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e0a0c;
    r168 = DYCallSDK(objc_enumerationMutation, r166);

label_0x3e0a0c: ;
    r169 = DYMsg(r152, @selector(addObject:), v8[0]);
    if ((0 + 1) < r167) goto label_0x3e09fc;
    r170 = DYMsg(r166, @selector(countByEnumeratingWithState:objects:count:), &local_0x550, (v29 - 0xf0), 16);
    if (r170) goto label_0x3e09f8;
    goto label_0x3e0920;

label_0x3e0a3c: ;
    r171 = DYMsg(v0, @selector(setRequestedAvatarURL:), ((r149 == 0) ? DYVal(@"" ) : DYVal(r149)));
    r172 = DYMsg(v0, @selector(avatarView));
    if (((@selector(iconOnlyMode) == 0) & 1)) goto label_0x3e0ac0;
    r173 = DYMsg(r172, @selector(setImage:), @selector(iconOnlyMode));
    goto label_0x3e0cc8;
    goto label_0x3e0a90;

label_0x3e0a8c: ;
    if (!0) goto label_0x3e0ab4;
    r174 = DYMsg(v0, @selector(avatarView));
    r175 = DYMsg(r174, @selector(setImage:), 0);
    goto label_0x3e0cdc;
    r176 = DYMsg(r174, @selector(setImage:), 0);
    r177 = DYCallSDK(NSSelectorFromString, @"aweme_setImageWithURLArray:placeholder:", 0);
    r178 = DYCallSDK(NSSelectorFromString, @"aweme_setImageWithURLArray:", 0);
    r179 = DYMsg(v0, @selector(avatarView));
    r180 = DYCallSDK(objc_opt_respondsToSelector, r179, r177, 0);
    if (!(r180 & 1)) goto label_0x3e0b58;
    r181 = DYMsg(v0, @selector(avatarView));
    r182 = DYMsg(r181, r177, NSArray0__struct);
    goto label_0x3e0b94;

label_0x3e0b30: ;
    r183 = DYMsg(v0, @selector(avatarView));
    r184 = DYMsg(r183, @selector(setImage:), @selector(iconOnlyMode));
    goto label_0x3e0cc8;
    goto label_0x3e0cc8;

label_0x3e0b58: ;
    r185 = DYMsg(v0, @selector(avatarView));
    r186 = DYCallSDK(objc_opt_respondsToSelector, r185, r183);
    if (!(r186 & 1)) goto label_0x3e0cb4;
    r187 = DYMsg(v0, @selector(avatarView));
    r188 = DYMsg(r187, r183, NSArray0__struct);
    *&local_0x4d0 = /* weak */ v0;
    r189 = DYMsg(((r149 == 0) ? DYVal(@"" ) : DYVal(r149)), @selector(copy));
    r190 = NSArray0__struct.copy;
    r191 = DYCallSDK(dispatch_time, 0, 0xee6b280, NSArray0__struct);
    r192 = DYCallSDK(dispatch_after, r191, dispatch_main_q, &local_0x550);
    r193 = DYCallSDK(dispatch_time, 0, 0x32a9f880, &local_0x550);
    r194 = DYCallSDK(dispatch_after, r193, dispatch_main_q, (v29 - 0xf0));
    goto label_0x3e0cc8;
    goto label_0x3e0a80;
    goto label_0x3e0ca4;
    goto label_0x3e0c98;

label_0x3e0c98: ;
    goto label_0x3e1424;
    if (w1 != 1) goto label_0x3e1424;
    r195 = DYCallSDK(objc_begin_catch, &local_0x4d0);
    r196 = DYCallSDK(objc_end_catch, r195);

label_0x3e0cb4: ;
    r197 = hook_or_fn_0x3e2108(v0, NSArray0__struct, 0, ((r149 == 0) ? DYVal(@"" ) : DYVal(r149)));

label_0x3e0cdc: ;
    r198 = hook_or_fn_0x3d0128(r9, @"AFDColorRingView", 0);
    if (!r198) goto label_0x3e0d08;
    goto label_0x3e0d58;

label_0x3e0d08: ;
    r199 = hook_or_fn_0x3d0128(r9, @"AFDColorRingAvatarView", 0);
    if (!r199) goto label_0x3e0d34;
    goto label_0x3e0d54;

label_0x3e0d34: ;
    r200 = hook_or_fn_0x3d0128(r9, @"AFDColorRingGradientView", 0);
    r201 = DYMsg(v0, @selector(setNativeRingTarget:), r200);
    r202 = hook_or_fn_0x3cd778(v0, @"isAvatarLiveMarkViewPlaying", r200);
    r203 = DYCallSDK(objc_opt_respondsToSelector, r202, @selector(boolValue), r200);
    if (!(r203 & 1)) goto label_0x3e0da8;
    r204 = DYMsg(r202, @selector(boolValue));
    if ((r204 & 1)) goto label_0x3e0e7c;

label_0x3e0da8: ;
    r205 = hook_or_fn_0x3d0128(r9, @"AWEFeedLiveMarkView", 0);
    if (!r205) goto label_0x3e0e20;
    r206 = DYMsg(r205, @selector(isHidden));
    if ((r206 & 1)) goto label_0x3e0e20;
    r207 = DYMsg(r205, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3e0e20;
    r208 = hook_or_fn_0x3cd778(r205, @"isPlaying", 0);
    if (!r208) goto label_0x3e0e18;
    r209 = DYCallSDK(objc_opt_respondsToSelector, r208, @selector(boolValue), 0);
    if (!(r209 & 1)) goto label_0x3e1070;
    r210 = DYMsg(r208, @selector(boolValue));
    if (!r210) goto label_0x3e1070;

label_0x3e0e18: ;
    goto label_0x3e1074;

label_0x3e0e20: ;

label_0x3e0e24: ;
    if (!(0 & 1)) goto label_0x3e0e40;
    if ((0 & 1)) goto label_0x3e0e7c;
    goto label_0x3e0e88;

label_0x3e0e40: ;
    r211 = hook_or_fn_0x3cd778(0, @"roomID");
    r212 = DYCallSDK(objc_opt_respondsToSelector, r211, @selector(longLongValue));
    if (!(r212 & 1)) goto label_0x3e0e84;
    r213 = DYMsg(r211, @selector(longLongValue));
    if (!((r213 > 0) & 1)) goto label_0x3e0e88;
    goto label_0x3e0f68;

label_0x3e0e88: ;
    r214 = hook_or_fn_0x3cd778(v0, @"hasAddedStory25RingView");
    r215 = DYCallSDK(objc_opt_respondsToSelector, r214, 0);
    if (!(r215 & 1)) goto label_0x3e0ebc;
    r216 = DYMsg(r214, @selector(boolValue));
    if (!(r216 & 1)) goto label_0x3e0ec4;
    goto label_0x3e0ef8;

label_0x3e0ebc: ;
    if ((0 & 1)) goto label_0x3e0ef8;

label_0x3e0ec4: ;
    if (!r200) goto label_0x3e0ef8;
    r217 = DYMsg(r200, @selector(isHidden));
    if ((r217 & 1)) goto label_0x3e0ef8;
    r218 = DYMsg(r200, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3e0ef8;
    r219 = DYMsg(r200, @selector(bounds));
    r220 = DYCallSDK(CGRectGetWidth, r219);
    if (d0 <= 10) goto label_0x3e0efc;
    goto label_0x3e0f0c;

label_0x3e0ef8: ;
    if ((0 & 1)) goto label_0x3e0f0c;

label_0x3e0efc: ;
    r221 = hook_or_fn_0x44b620(0, @"");
    if (!r221) goto label_0x3e0f5c;
    r222 = DYMsg(@"", @selector(length));
    if (!r222) goto label_0x3e0f54;
    r223 = hook_or_fn_0x44b5e4(@"", @"");
    if (!v0) goto label_0x3e0f54;
    r224 = hook_or_fn_0x3cd778(v0, @"colorRingFacade");
    if (!r224) goto label_0x3e0f54;
    r225 = hook_or_fn_0x3d41cc(r224, @"");

label_0x3e0f54: ;
    goto label_0x3e0f60;

label_0x3e0f5c: ;

label_0x3e0f68: ;
    r226 = DYMsg(v0, @selector(setBoundHasStory:), 0);
    r227 = DYMsg(v0, @selector(setBoundIsLive:), 0);
    r228 = hook_or_fn_0x45ee4c(r227, 0);
    if (!r228) goto label_0x3e0fb8;
    if ((v8 & 1)) goto label_0x3e0fbc;
    r229 = hook_or_fn_0x44b418(@"", ((0 != 0) ? DYVal(3 ) : DYVal(0)));
    goto label_0x3e0fbc;

label_0x3e0fb8: ;

label_0x3e0fbc: ;
    r230 = DYMsg(v0, @selector(applyRingMode:), v2);
    if (!((v9 == 0) ? DYVal(v8 ) : DYVal(v9))) goto label_0x3e1040;
    r231 = DYCallSDK(NSSelectorFromString, @"createTime");
    r232 = DYCallSDK(objc_opt_respondsToSelector, ((v9 == 0) ? DYVal(v8 ) : DYVal(v9)), r231);
    if (!(r232 & 1)) goto label_0x3e10ac;
    r233 = DYMsg(((v9 == 0) ? DYVal(v8 ) : DYVal(v9)), @selector(methodSignatureForSelector:), r231);
    if (!r233) goto label_0x3e1058;
    r234 = DYMsg(r233, @selector(methodReturnType));
    if (!r234) goto label_0x3e1058;
    if ((*DYVal(r234)) != 64) goto label_0x3e1060;
    r235 = DYMsg(((v9 == 0) ? DYVal(v8 ) : DYVal(v9)), r231, r231);
    r236 = DYCallSDK(objc_opt_respondsToSelector, r235, @selector(longLongValue), r231);
    if (!(r236 & 1)) goto label_0x3e107c;
    r237 = DYMsg(r235, @selector(longLongValue));
    goto label_0x3e1080;

label_0x3e1040: ;
    goto label_0x3e129c;

label_0x3e1058: ;
    goto label_0x3e1084;
    r238 = DYMsg(((v9 == 0) ? DYVal(v8 ) : DYVal(v9)), r235, v2);
    goto label_0x3e1084;

label_0x3e1070: ;
    goto label_0x3e0e24;

label_0x3e107c: ;
    goto label_0x3e10b0;
    goto label_0x3e1094;
    goto label_0x3e1094;
    if (w1 != 1) goto label_0x3e1424;
    r239 = DYCallSDK(objc_begin_catch, @"");
    r240 = DYCallSDK(objc_end_catch, r239);

label_0x3e10ac: ;
    r241 = hook_or_fn_0x3cd778(0, @"ipAttribution");
    if (!r241) goto label_0x3e10d8;
    goto label_0x3e10f4;
    r242 = hook_or_fn_0x3cd778(0, @"ipLocation");
    r243 = DYMsg(objc_getClass("NSString"), @selector(class));
    r244 = DYCallSDK(objc_opt_isKindOfClass, r242, r243);
    if (!(r244 & 1)) goto label_0x3e111c;
    r245 = DYMsg(r242, @selector(length));
    if (!r245) goto label_0x3e111c;
    goto label_0x3e1188;
    r246 = hook_or_fn_0x3cd778(0, @"author");
    r247 = hook_or_fn_0x3cd778(r246, @"ipLocation");
    if (r247) goto label_0x3e1168;
    r248 = hook_or_fn_0x3cd778(r246, @"ipAttribution");

label_0x3e1168: ;
    if (!(r247 == 0)) goto label_0x3e1180;

label_0x3e1188: ;
    r249 = DYMsg(objc_getClass("NSString"), @selector(class));
    r250 = DYCallSDK(objc_opt_isKindOfClass, r248, r249);
    if (!(r250 & 1)) goto label_0x3e11a8;
    goto label_0x3e11b0;

label_0x3e11a8: ;

label_0x3e11b0: ;
    r251 = hook_or_fn_0x3cd778(0, @"cityCode");
    if (!r251) goto label_0x3e11dc;
    goto label_0x3e11fc;

label_0x3e11dc: ;
    r252 = hook_or_fn_0x3cd778(0, @"city");
    r253 = DYMsg(objc_getClass("NSString"), @selector(class));
    r254 = DYCallSDK(objc_opt_isKindOfClass, r252, r253);
    if (!(r254 & 1)) goto label_0x3e1220;
    goto label_0x3e124c;

label_0x3e1220: ;
    r255 = DYCallSDK(objc_opt_respondsToSelector, r252, @selector(stringValue));
    if (!(r255 & 1)) goto label_0x3e1248;
    r256 = DYMsg(r252, @selector(stringValue));
    goto label_0x3e124c;

label_0x3e1248: ;

label_0x3e124c: ;
    r257 = hook_or_fn_0x3cd778(0, @"region");
    r258 = DYMsg(objc_getClass("NSString"), @selector(class));
    r259 = DYCallSDK(objc_opt_isKindOfClass, r257, r258);
    if (!(r259 & 1)) goto label_0x3e1288;
    goto label_0x3e128c;

label_0x3e1288: ;

label_0x3e129c: ;
    r260 = hook_or_fn_0x45d314(@"", 0, 0);
    r261 = DYMsg(v0, @selector(setPublishDateText:), r260);
    r262 = DYMsg(arg1, @selector(viewIfLoaded));
    if (!r262) goto label_0x3e1304;
    r263 = DYMsg(arg1, @selector(viewIfLoaded));
    r264 = DYMsg(r263, @selector(bounds));
    r265 = DYCallSDK(CGRectGetWidth, r264, @"", r260, 0);
    goto label_0x3e130c;

label_0x3e1304: ;
    r266 = DYMsg(arg0, @selector(bounds));
    r267 = DYCallSDK(CGRectGetWidth, r266);
    r268 = DYMsg(arg0, @selector(bounds));
    r269 = DYCallSDK(CGRectGetHeight, r268);
    r270 = DYMsg(v0, @selector(setTransform:), (v29 - 0xf0));
    r271 = DYMsg(v0, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 36));
    r272 = DYMsg(v0, @selector(layoutWithName:authorID:showFollow:maxWidth:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @"", (d0 > 0.05), v5);
    if (stack_chk_guard != 0x4042000000000000) goto label_0x3e141c;
    return arg0;

label_0x3e141c: ;
    r273 = __Unwind_Resume(v0);

label_0x3dfd1c: ;
label_0x3dfd40: ;
label_0x3dfe10: ;
label_0x3dfe38: ;
label_0x3dfe58: ;
label_0x3dfeb8: ;
label_0x3dff94: ;
label_0x3e004c: ;
label_0x3e0050: ;
label_0x3e006c: ;
label_0x3e0074: ;
label_0x3e0088: ;
label_0x3e0114: ;
label_0x3e0118: ;
label_0x3e01a0: ;
label_0x3e01a4: ;
label_0x3e02c0: ;
label_0x3e0344: ;
label_0x3e035c: ;
label_0x3e03b8: ;
label_0x3e0608: ;
label_0x3e0634: ;
label_0x3e0654: ;
label_0x3e0658: ;
label_0x3e068c: ;
label_0x3e06c4: ;
label_0x3e06cc: ;
label_0x3e06d4: ;
label_0x3e06f8: ;
label_0x3e0920: ;
label_0x3e09c4: ;
label_0x3e09c8: ;
label_0x3e0a30: ;
label_0x3e0a78: ;
label_0x3e0a80: ;
label_0x3e0a90: ;
label_0x3e0ab4: ;
label_0x3e0ab8: ;
label_0x3e0ac0: ;
label_0x3e0b2c: ;
label_0x3e0b50: ;
label_0x3e0b94: ;
label_0x3e0c88: ;
label_0x3e0ca4: ;
label_0x3e0cc8: ;
label_0x3e0ccc: ;
label_0x3e0cd4: ;
label_0x3e0d54: ;
label_0x3e0d58: ;
label_0x3e0e7c: ;
label_0x3e0e84: ;
label_0x3e0f0c: ;
label_0x3e0f60: ;
label_0x3e1060: ;
label_0x3e1074: ;
label_0x3e1080: ;
label_0x3e1084: ;
label_0x3e1094: ;
label_0x3e10b0: ;
label_0x3e10d8: ;
label_0x3e10f4: ;
label_0x3e111c: ;
label_0x3e1180: ;
label_0x3e11fc: ;
label_0x3e128c: ;
label_0x3e130c: ;
label_0x3e13f8: ;
label_0x3e1424: ;
    return (DYVal)DYVal();
}

// [0x3e1428..0x3e1494] // Refs: UIView
DYVal hook_or_fn_0x3e1428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6;
    if (!*(arg0 + 0x20)) goto label_0x3e1488;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6);
    return *(arg0 + 0x20);

label_0x3e1488: ;
    return (DYVal)DYVal();
}

// [0x3e1494..0x3e1764] // Keys: DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar | Refs: AWECommentInputBackgroundView
DYVal hook_or_fn_0x3e1494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r1) goto label_0x3e1738;
    if (!DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView")) goto label_0x3e1738;

label_0x3e1500: ;
    if (0 > 3) goto label_0x3e15e4;
    if (!r1) goto label_0x3e15e4;
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x3e15c0;

label_0x3e152c: ;

label_0x3e1530: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e1540;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"));
    if (!(r5 & 1)) goto label_0x3e15a8;
    r6 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r6 & 1)) goto label_0x3e15a8;
    r7 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d12) goto label_0x3e15a8;
    r8 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"));
    if (d0 <= d13) goto label_0x3e15a8;
    r10 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r11 = DYMsg((*DYVal(v8))[0], @selector(convertRect:toView:), r1, v3);
    r12 = DYCallSDK(CGRectGetMinY, r11, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"), r1);
    if (d0 <= 120) goto label_0x3e15a8;
    r13 = DYCallSDK(CGRectGetMinY, r12, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"), r1);
    if (d14 <= 0.0) goto label_0x3e15ac;
    goto label_0x3e15ac;

label_0x3e15a8: ;
    if ((0 + 1) < r3) goto label_0x3e1530;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x3e152c;
    r15 = DYMsg(r1, @selector(superview));
    goto label_0x3e1500;

label_0x3e15e4: ;
    if (d8 <= 0.0) goto label_0x3e15f4;
    goto label_0x3e1734;

label_0x3e15f4: ;
    r16 = DKPrefBool(@"DYInsDetailHideBottomComment");
    if ((r16 & 1)) goto label_0x3e1618;
    r17 = DKPrefBool(@"DYInsHideChatVideoBottomBar");
    if (!r17) goto label_0x3e1734;
    if (!arg0) goto label_0x3e1730;

label_0x3e1630: ;
    if (0 > 7) goto label_0x3e1730;
    r18 = DYMsg(arg0, @selector(class));
    r19 = DYCallSDK(NSStringFromClass, r18);
    r20 = DYMsg(r19, @selector(containsString:), @"AwemeDetailTableViewController");
    if ((r20 & 1)) goto label_0x3e167c;
    r21 = DYMsg(arg0, @selector(parentViewController));
    if (!r21) goto label_0x3e1730;
    goto label_0x3e1630;

label_0x3e167c: ;
    r22 = DYMsg(r1, @selector(window));
    if (!r22) goto label_0x3e1730;
    r23 = DYMsg(r1, @selector(window));
    r24 = DYMsg(r23, @selector(bounds));
    r25 = DYCallSDK(CGRectGetHeight, r24);
    r26 = DYMsg(r1, @selector(window));
    r27 = DYMsg(r26, @selector(safeAreaInsets));
    r28 = DYMsg(r1, @selector(window));
    r29 = DYMsg(r1, @selector(convertPoint:fromView:), r28, v3);
    if ((d9 - (d10 + 49)) <= 120) goto label_0x3e1730;
    r30 = DYMsg(r1, @selector(bounds));
    r31 = DYCallSDK(CGRectGetHeight, r30, r28);
    if ((d9 - (d10 + 49)) <= (120 + -2)) goto label_0x3e1730;
    if (stack_chk_guard != 0x405e000000000000) goto label_0x3e1760;
    return v30;

label_0x3e1760: ;

label_0x3e1540: ;
label_0x3e15ac: ;
label_0x3e15c0: ;
label_0x3e1618: ;
label_0x3e1730: ;
label_0x3e1734: ;
label_0x3e1738: ;
    return (DYVal)DYVal();
}

// [0x3e1764..0x3e1aec] // Keys: DYInsPlaybackAllBottomBarsMode | Refs: UIStackView
DYVal hook_or_fn_0x3e1764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x100, local_0x140, local_0x1c0, local_0x240, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x02c5e4(@"DYInsPlaybackAllBottomBarsMode", v30, arg2, arg3);
    if (!r1) goto label_0x3e1798;
    goto label_0x3e1aa8;

label_0x3e1798: ;
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r2) goto label_0x3e1850;
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (!r4) goto label_0x3e1aa0;

label_0x3e17ec: ;

label_0x3e17f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e1800;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x3e1800: ;
    r6 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x3e1834;
    r8 = DYMsg(v8[0], @selector(accessibilityLabel));
    r9 = DYMsg(r8, @selector(isEqualToString:), @"bottom");
    if (r9) goto label_0x3e1858;
    if ((0 + 1) < r4) goto label_0x3e17f0;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (r10) goto label_0x3e17ec;
    goto label_0x3e1a9c;

label_0x3e1850: ;
    goto label_0x3e1aa4;
    r11 = DYMsg(v8[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x3e1a98;
    r12 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= 0.05) goto label_0x3e1a98;
    r13 = hook_or_fn_0x02d268(v8[0]);
    if (d0 <= 0.05) goto label_0x3e1a98;
    r14 = DYMsg(v8[0], @selector(frame));
    r15 = DYCallSDK(CGRectGetHeight, r14);
    if (d0 <= 1) goto label_0x3e1a98;
    r16 = DYMsg(v8[0], @selector(arrangedSubviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x240, 16);
    if (!r17) goto label_0x3e1a90;

label_0x3e18c8: ;

label_0x3e18cc: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x3e18dc;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x3e18dc: ;
    r19 = DYMsg(v8[0], @selector(isHidden));
    if ((r19 & 1)) goto label_0x3e1a74;
    r20 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x3e1a74;
    r21 = hook_or_fn_0x02d268(v8[0]);
    if (d0 <= d8) goto label_0x3e1a74;
    r22 = DYMsg(v8[0], @selector(bounds));
    r23 = DYCallSDK(CGRectGetHeight, r22);
    if (d0 <= d9) goto label_0x3e1a74;
    r24 = DYMsg(v8[0], @selector(subviews));
    r25 = DYMsg(r24, @selector(count));
    if (!r25) goto label_0x3e1ad4;
    r26 = DYMsg(v8[0], @selector(subviews));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x1c0, 16);
    if (!r27) goto label_0x3e1a70;

label_0x3e1968: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e197c;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x3e197c: ;
    r29 = DYMsg(v8[0], @selector(isHidden));
    if ((r29 & 1)) goto label_0x3e1a4c;
    r30 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x3e1a4c;
    r31 = hook_or_fn_0x02d268(v8[0]);
    if (d0 <= d8) goto label_0x3e1a4c;
    r32 = DYMsg(v8[0], @selector(subviews));
    r33 = DYMsg(r32, @selector(count));
    if (!r33) goto label_0x3e1acc;
    r34 = DYMsg(v8[0], @selector(subviews));
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (!r35) goto label_0x3e1a40;

label_0x3e19ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e19fc;
    r36 = DYCallSDK(objc_enumerationMutation, r34);

label_0x3e19fc: ;
    r37 = DYMsg(v8[0], @selector(isHidden));
    if ((r37 & 1)) goto label_0x3e1a28;
    r38 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x3e1a28;
    r39 = hook_or_fn_0x02d268(v8[0]);
    if (d0 > d8) goto label_0x3e1ac4;
    if ((0 + 1) < r35) goto label_0x3e19f0;
    r40 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (r40) goto label_0x3e19ec;
    if ((0 + 1) < (0 + 1)) goto label_0x3e1970;
    r41 = DYMsg((*DYVal(v8)), @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x1c0, 16);
    if (r41) goto label_0x3e1968;
    if ((0 + 1) < r40) goto label_0x3e18cc;
    r42 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x240, 16);
    if (r42) goto label_0x3e18c8;

label_0x3e1a90: ;
    goto label_0x3e1adc;

label_0x3e1a98: ;

label_0x3e1a9c: ;
    if (stack_chk_guard != v8) goto label_0x3e1ae8;
    return 0;
    goto label_0x3e1a9c;

label_0x3e1ae8: ;

label_0x3e1834: ;
label_0x3e1858: ;
label_0x3e1970: ;
label_0x3e19f0: ;
label_0x3e1a28: ;
label_0x3e1a40: ;
label_0x3e1a4c: ;
label_0x3e1a70: ;
label_0x3e1a74: ;
label_0x3e1aa0: ;
label_0x3e1aa4: ;
label_0x3e1aa8: ;
label_0x3e1ac4: ;
label_0x3e1acc: ;
label_0x3e1ad4: ;
label_0x3e1adc: ;
    return (DYVal)DYVal();
}

// [0x3e1aec..0x3e1c64] // Refs: UIView
DYVal hook_or_fn_0x3e1aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v3, v30;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r1) goto label_0x3e1c40;
    r2 = hook_or_fn_0x3cd778(arg0, @"storyBottomContainer", arg2, arg3);
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x3e1bbc;
    r5 = DYMsg(r2, @selector(isHidden));
    if ((r5 & 1)) goto label_0x3e1bb8;
    r6 = DYMsg(r2, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3e1bb8;
    r7 = DYMsg(r2, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, r3, arg2, arg3);
    if (d0 <= 12) goto label_0x3e1bb8;
    r9 = DYMsg(r2, @selector(superview));
    if (!r9) goto label_0x3e1bb8;
    r10 = DYMsg(r2, @selector(bounds));
    r11 = DYMsg(r2, @selector(convertRect:toView:), r1, arg3);
    r12 = DYCallSDK(CGRectGetMinY, r11, r3, r1, arg3);
    if (d0 <= 120) goto label_0x3e1bb8;
    r13 = DYCallSDK(CGRectGetMinY, r12, r3, r1, arg3);

label_0x3e1bbc: ;
    r14 = hook_or_fn_0x3d0128(r1, @"AFDStoryDiverseDiggCollectionView", 0);
    if (!r14) goto label_0x3e1c34;
    r15 = DYMsg(r14, @selector(isHidden));
    if ((r15 & 1)) goto label_0x3e1c34;
    r16 = DYMsg(r14, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3e1c34;
    r17 = DYMsg(r14, @selector(bounds));
    r18 = DYCallSDK(CGRectGetHeight, r17, @"AFDStoryDiverseDiggCollectionView", 0);
    if (d0 <= 12) goto label_0x3e1c34;
    r19 = DYMsg(r14, @selector(bounds));
    r20 = DYMsg(r14, @selector(convertRect:toView:), r1, v3);
    r21 = DYCallSDK(CGRectGetMinY, r20, @"AFDStoryDiverseDiggCollectionView", r1);
    if (d0 <= 120) goto label_0x3e1c34;
    r22 = DYCallSDK(CGRectGetMinY, r21, @"AFDStoryDiverseDiggCollectionView", r1);
    goto label_0x3e1c44;

label_0x3e1c40: ;
    return v30;

label_0x3e1bb8: ;
label_0x3e1c34: ;
label_0x3e1c44: ;
    return (DYVal)DYVal();
}

// [0x3e1c64..0x3e1c6c]
DYVal hook_or_fn_0x3e1c64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3dc4e4(arg0[0x20], arg1, arg2, arg3);
}

// [0x3e1c6c..0x3e1d54] // Refs: DIInsAuthorBarView, UILabel
DYVal hook_or_fn_0x3e1c6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x3e1d24;

label_0x3e1ca8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3e1cb8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x3e1cb8: ;
    r4 = DYMsg(objc_getClass("DIInsAuthorBarView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r4);
    if ((r5 & 1)) goto label_0x3e1d10;
    r6 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x3e1cfc;
    r8 = DYMsg(v8[0], @selector(text));
    r9 = DYMsg(r8, @selector(length));
    if (r9) goto label_0x3e1d34;

label_0x3e1cfc: ;
    r10 = hook_or_fn_0x3e1c6c(v8[0]);
    if (r10) goto label_0x3e1d2c;
    if ((0 + 1) < r2) goto label_0x3e1cac;
    r11 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x3e1ca8;

label_0x3e1d24: ;
    goto label_0x3e1d38;

label_0x3e1d2c: ;
    goto label_0x3e1d38;
    if (stack_chk_guard != v8) goto label_0x3e1d50;
    return v0;

label_0x3e1d50: ;

label_0x3e1cac: ;
label_0x3e1d10: ;
label_0x3e1d34: ;
label_0x3e1d38: ;
    return (DYVal)DYVal();
}

// [0x3e1d54..0x3e1da0]
DYVal hook_or_fn_0x3e1d54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f9f8 != -1) goto label_0x3e1d88;

label_0x3e1d70: ;
    return g_data_0x88f9f0;

label_0x3e1d88: ;
    r1 = DYCallSDK(dispatch_once, 0x88f9f8, __global_block_0x3e25d0);
    goto label_0x3e1d70;
    return (DYVal)DYVal();
}

// [0x3e1da0..0x3e1fb4]
DYVal hook_or_fn_0x3e1da0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, tmp9, tmp10, tmp11, tmp12, tmp13, tmp14, tmp15, tmp16;
    DYVal local_0x8;
    DYVal stack_chk_guard, v0, v1, v2, v8, w10, w11, w12, w13, w15, w16, w17, w4, w5, w9;
    if (!arg0) goto label_0x3e1f84;
    r1 = DYMsg(arg0, @selector(CGImage));
    if (!r1) goto label_0x3e1f84;
    r2 = DYCallSDK(bzero, &local_0x8, 256, arg2, arg3);
    r3 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r2, 256, arg2, arg3);
    r4 = DYCallSDK(CGBitmapContextCreate, &local_0x8, 8, 8, 8);
    r5 = DYCallSDK(CGColorSpaceRelease, r3, 8, 8, 8);
    if (!r4) goto label_0x3e1f88;
    r6 = DYMsg(arg0, @selector(CGImage));
    r7 = DYCallSDK(CGContextDrawImage, r4, r6, 8, 8);
    r8 = DYCallSDK(CGContextRelease, r4, r6, 8, 8);

label_0x3e1e58: ;
    if (v0 == 6) goto label_0x3e1f44;
    if (!4) goto label_0x3e1f38;

label_0x3e1e6c: ;
    if ((*DYVal(v1)) < 20) goto label_0x3e1f2c;
    tmp9 = ((((w5 - (w5 - w4)) + ((w5 - w4) << 8)) < 0xff) ? ((w5 - (w5 - w4)) + ((w5 - w4) << 8)) : w15);
    tmp10 = ((w17 < ((((w5 - w4) + (w4 << 8)) < 0xff) ? ((w5 - w4) + (w4 << 8)) : w15)) ? w17 : ((((w5 - w4) + (w4 << 8)) < 0xff) ? ((w5 - w4) + (w4 << 8)) : w15));
    tmp11 = ((w12 > ((((w5 - w4) + (w4 << 8)) < 0xff) ? ((w5 - w4) + (w4 << 8)) : w15)) ? w12 : ((((w5 - w4) + (w4 << 8)) < 0xff) ? ((w5 - w4) + (w4 << 8)) : w15));
    tmp12 = ((((w5 - (w5 - w4)) + ((w5 - w4) << 8)) < (((*DYVal(v1)) < 0xff) ? (*DYVal(v1)) : w15)) ? (((*DYVal(v1)) < 0xff) ? (*DYVal(v1)) : w15) : tmp9);
    tmp13 = ((((w5 - (w5 - w4)) + ((w5 - w4) << 8)) < (((*DYVal(v1)) < 0xff) ? (*DYVal(v1)) : w15)) ? tmp9 : (((*DYVal(v1)) < 0xff) ? (*DYVal(v1)) : w15));
    tmp14 = ((((((w5 - w4) + (w4 << 8)) < 0xff) ? ((w5 - w4) + (w4 << 8)) : w15) > tmp12) ? ((((w5 - w4) + (w4 << 8)) < 0xff) ? ((w5 - w4) + (w4 << 8)) : w15) : tmp12);
    tmp15 = ((((((w5 - w4) + (w4 << 8)) < 0xff) ? ((w5 - w4) + (w4 << 8)) : w15) < tmp13) ? ((((w5 - w4) + (w4 << 8)) < 0xff) ? ((w5 - w4) + (w4 << 8)) : w15) : tmp13);

label_0x3e1f2c: ;
    if ((v2 - 1)) goto label_0x3e1e6c;

label_0x3e1f38: ;
    goto label_0x3e1e58;

label_0x3e1f44: ;
    if (!w10) goto label_0x3e1f84;
    tmp16 = (((w12 - w17) > (((w11 - w16) > (w9 - w13)) ? (w11 - w16) : (w9 - w13))) ? (w12 - w17) : (((w11 - w16) > (w9 - w13)) ? (w11 - w16) : (w9 - w13)));
    goto label_0x3e1f88;

label_0x3e1f84: ;
    if (stack_chk_guard != v8) goto label_0x3e1fb0;
    return 1;

label_0x3e1fb0: ;

label_0x3e1f88: ;
    return (DYVal)DYVal();
}

// [0x3e1fb4..0x3e2048]
DYVal hook_or_fn_0x3e1fb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!*(arg0 + 0x28)) goto label_0x3e203c;
    r1 = DYMsg(*(arg0 + 0x28), @selector(requestedAvatarURL));
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    if (!r2) goto label_0x3e203c;
    r3 = DYMsg(*(arg0 + 0x28), @selector(avatarView));
    r4 = DYMsg(r3, @selector(image));
    if (!r4) goto label_0x3e2038;
    r5 = hook_or_fn_0x3e1da0(r4, arg1, arg0[0x20], arg3);
    if ((r5 & 1)) goto label_0x3e2038;
    r6 = hook_or_fn_0x3e1d54(r5, arg1, arg0[0x20], arg3);
    r7 = DYMsg(r6, @selector(setObject:forKey:), r4, arg0[0x20]);

label_0x3e203c: ;
    return *(arg0 + 0x28);

label_0x3e2038: ;
    return (DYVal)DYVal();
}

// [0x3e2048..0x3e2108]
DYVal hook_or_fn_0x3e2048(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x30)) goto label_0x3e20fc;
    r1 = DYMsg(*(arg0 + 0x30), @selector(requestedAvatarURL));
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    if (!r2) goto label_0x3e20fc;
    r3 = DYMsg(*(arg0 + 0x30), @selector(avatarView));
    r4 = DYMsg(r3, @selector(image));
    if (!r4) goto label_0x3e20b4;
    r5 = hook_or_fn_0x3e1da0(r4, arg1, arg0[0x20], arg3);
    if (!(r5 & 1)) goto label_0x3e20e0;

label_0x3e20b4: ;
    r6 = DYMsg(*(arg0 + 0x30), @selector(avatarView));
    r7 = DYMsg(r6, @selector(setImage:), 0);
    r8 = hook_or_fn_0x3e2108(*(arg0 + 0x30), 0);
    goto label_0x3e20f8;

label_0x3e20e0: ;
    r9 = hook_or_fn_0x3e1d54();
    r10 = DYMsg(r9, @selector(setObject:forKey:), r4, arg0[0x20]);

label_0x3e20fc: ;
    return *(arg0 + 0x30);

label_0x3e20f8: ;
    return (DYVal)DYVal();
}

// [0x3e2108..0x3e236c] // Refs: NSURL, NSURLSession
DYVal hook_or_fn_0x3e2108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x48;
    DYVal v0;
    r1 = DYMsg(arg3, @selector(length));
    if (!r1) goto label_0x3e233c;
    r2 = DYMsg(arg1, @selector(count));
    if (arg2 >= r2) goto label_0x3e233c;
    r3 = DYMsg(arg0, @selector(requestedAvatarURL));
    r4 = DYMsg(r3, @selector(isEqualToString:), arg3);
    if (!r4) goto label_0x3e233c;
    r5 = DYMsg(arg0, @selector(avatarView));
    r6 = DYMsg(r5, @selector(image));
    if (!r6) goto label_0x3e2200;
    r7 = DYMsg(arg0, @selector(avatarView));
    r8 = DYMsg(r7, @selector(image));
    r9 = hook_or_fn_0x3e1da0(r8, arg1, arg3, arg3);
    if ((r9 & 1)) goto label_0x3e2204;
    r10 = hook_or_fn_0x3e1d54(r5, arg1, arg3, arg3);
    r11 = DYMsg(arg0, @selector(avatarView));
    r12 = DYMsg(r11, @selector(image));
    r13 = DYMsg(r10, @selector(setObject:forKey:), r12, arg3);
    goto label_0x3e2338;
    r14 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), r10);
    r15 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r14);
    if (!r15) goto label_0x3e2320;
    r16 = hook_or_fn_0x3e236c(r15, arg1, r14, arg3);
    r17 = DYMsg(r16, @selector(containsObject:), r14);
    if ((r17 & 1)) goto label_0x3e2330;
    r18 = hook_or_fn_0x3e236c(r16, arg1, r14, arg3);
    r19 = DYMsg(r18, @selector(addObject:), r14);
    *&local_0x48 = /* weak */ arg0;
    r20 = DYMsg(arg3, @selector(copy));
    r21 = DYMsg(arg1, @selector(copy));
    r22 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r23 = DYMsg(r22, @selector(dataTaskWithURL:completionHandler:), r15, &local_0x0);
    r24 = DYMsg(r23, @selector(resume));
    goto label_0x3e2330;

label_0x3e2320: ;
    r25 = hook_or_fn_0x3e2108(arg0, arg1, (r23 + 1), arg3);

label_0x3e2338: ;
    return arg0;
    goto label_0x3e2360;
    goto label_0x3e2364;

label_0x3e2360: ;
    r26 = __Unwind_Resume(v0);

label_0x3e2200: ;
label_0x3e2204: ;
label_0x3e2330: ;
label_0x3e233c: ;
label_0x3e2364: ;
    return (DYVal)DYVal();
}

// [0x3e236c..0x3e23b8]
DYVal hook_or_fn_0x3e236c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88fa08 != -1) goto label_0x3e23a0;

label_0x3e2388: ;
    return g_data_0x88fa00;

label_0x3e23a0: ;
    r1 = DYCallSDK(dispatch_once, 0x88fa08, __global_block_0x3e259c);
    goto label_0x3e2388;
    return (DYVal)DYVal();
}

// [0x3e23b8..0x3e24b4] // Refs: UIImage
DYVal hook_or_fn_0x3e23b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    if (arg3) goto label_0x3e2414;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3e2414;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x3e2418;
    r3 = hook_or_fn_0x3e1da0(r2, arg1, arg1, arg3);
    goto label_0x3e241c;

label_0x3e2414: ;

label_0x3e2418: ;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x3e241c: ;
    return (DYVal)DYVal();
}

// [0x3e24b4..0x3e259c]
DYVal hook_or_fn_0x3e24b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = hook_or_fn_0x3e236c(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(removeObject:), arg0[0x20]);
    if (arg0[0x50] != 1) goto label_0x3e2558;
    r3 = hook_or_fn_0x3e1d54(*(arg0 + 0x40), arg1, arg0[0x20], arg3);
    r4 = DYMsg(r3, @selector(setObject:forKey:), arg0[0x20], arg3);
    if (!*(arg0 + 0x40)) goto label_0x3e2590;
    r5 = DYMsg(*(arg0 + 0x40), @selector(requestedAvatarURL));
    r6 = DYMsg(r5, @selector(isEqualToString:), arg0[0x30]);
    if (!r6) goto label_0x3e2590;
    r7 = DYMsg(*(arg0 + 0x40), @selector(avatarView));
    r8 = DYMsg(r7, @selector(setImage:), arg0[0x28]);
    goto label_0x3e2590;

label_0x3e2558: ;
    if (!*(arg0 + 0x40)) goto label_0x3e2590;
    r9 = DYMsg(*(arg0 + 0x40), @selector(requestedAvatarURL));
    r10 = DYMsg(r9, @selector(isEqualToString:), arg0[0x28][0x30]);
    if (!r10) goto label_0x3e2590;
    r11 = hook_or_fn_0x3e2108(*(arg0 + 0x40), (arg0[0x28][0x48] + 1));

label_0x3e2590: ;
    return *(arg0 + 0x40);
}

// [0x3e259c..0x3e25d0] // GlobalBlock struct @ 0x74a9f8 | Refs: NSMutableSet
DYVal __global_block_invoke_0x3e259c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88fa00 = r1;
    return g_data_0x88fa00;
}

// [0x3e25d0..0x3e260c] // GlobalBlock struct @ 0x74a978 | Refs: NSCache
DYVal __global_block_invoke_0x3e25d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCache"), @selector(new));
    g_data_0x88f9f0 = r1;
    return DYMsg(g_data_0x88f9f0, @selector(setCountLimit:), 180);
}

// [0x3e260c..0x3e262c]
DYVal hook_or_fn_0x3e260c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0) goto label_0x3e2628;
    return DYCallSDK(objc_setAssociatedObject, arg0, 0x88bc78, kCFBooleanTrue, 1);

label_0x3e2628: ;
    return v0;
}

// [0x3e262c..0x3e2678]
DYVal hook_or_fn_0x3e262c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x3e2674;
    r1 = hook_or_fn_0x3e260c(arg0, arg1, arg2, arg3);
    g_data_0x88bed3 = 1;
    r2 = hook_or_fn_0x02cdb8(arg0, arg1, arg2, arg3);
    g_data_0x88bed3 = 0;

label_0x3e2674: ;
    return v0;
}

// [0x3e2678..0x3e26ac] // GlobalBlock struct @ 0x74a958
DYVal __global_block_invoke_0x3e2678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(NSProtocolFromString, @"AWEPlayInteractionAuthorElementProtocol", arg1, arg2, arg3);
    g_data_0x88f9e0 = r1;
    return g_data_0x88f9e0;
}

// [0x3e26ac..0x3e2718] // GlobalBlock struct @ 0x74a748 | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x3e26ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), @"DIInsRightStackLiveDidChangeNotification", 0, r2, __global_block_0x3e2718);
    return r1;
}

// [0x3e2718..0x3e2820] // GlobalBlock struct @ 0x74a768 | Keys: DYInsDYskinHomeRailEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x3e2718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4509b4(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3e275c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinHomeRailEnabled");
    if ((r3 & 1)) goto label_0x3e280c;
    r4 = DYMsg(g_data_0x88f678, @selector(allObjects));
    r5 = DYMsg(r4, @selector(copy));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x3e2808;

label_0x3e2788: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e2798;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    if (!(*DYVal(v8))[0]) goto label_0x3e27f4;
    r8 = DYMsg((*DYVal(v8))[0], @selector(window));
    if (!r8) goto label_0x3e27f4;
    r9 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r9 & 1)) goto label_0x3e27f4;
    r10 = hook_or_fn_0x3e2820((*DYVal(v8))[0]);
    if (!r10) goto label_0x3e27f4;
    r11 = hook_or_fn_0x02c6b4((*DYVal(v8))[0]);
    if (!r11) goto label_0x3e27f0;
    r12 = hook_or_fn_0x3def00((*DYVal(v8))[0], r11);
    if ((0 + 1) < r6) goto label_0x3e278c;
    r13 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x3e2788;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3e281c;
    return r5;

label_0x3e281c: ;

label_0x3e275c: ;
label_0x3e278c: ;
label_0x3e2798: ;
label_0x3e27f0: ;
label_0x3e27f4: ;
label_0x3e2808: ;
label_0x3e280c: ;
    return (DYVal)DYVal();
}

// [0x3e2820..0x3e285c]
DYVal hook_or_fn_0x3e2820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x3e2858;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bc78, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));

label_0x3e2858: ;
    return v0;
}

// [0x3e285c..0x3e28f0] // Refs: DIFeedBtnState, NSHashTable
DYVal hook_or_fn_0x3e285c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bedd, arg2, arg3);
    if (!arg1) goto label_0x3e28e0;
    if (r1) goto label_0x3e28e0;
    r2 = DYMsg(objc_getClass("DIFeedBtnState"), @selector(new));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bedd, r2, 1);
    if (g_data_0x88f670) goto label_0x3e28dc;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f670 = r4;
    r5 = DYMsg(g_data_0x88f670, @selector(addObject:), arg0);
    return r2;

label_0x3e28dc: ;
label_0x3e28e0: ;
    return (DYVal)DYVal();
}

// [0x3e28f0..0x3e2a28]
DYVal hook_or_fn_0x3e28f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(arg1, @selector(replacement));
    if (!r1) goto label_0x3e2994;
    r2 = DYMsg(arg1, @selector(imageView));
    r3 = DYMsg(r2, @selector(image));
    r4 = DYMsg(arg1, @selector(replacement));
    if (r3 != r4) goto label_0x3e2994;
    r5 = DYMsg(arg1, @selector(nativeImage));
    r6 = DYMsg(arg1, @selector(imageView));
    r7 = DYMsg(r6, @selector(setImage:), r5);
    r8 = DYMsg(arg1, @selector(setReplacement:), 0);
    r9 = hook_or_fn_0x3e2d54(arg0, arg1, 0, arg3);
    if (!r9) goto label_0x3e2a18;
    r10 = DYMsg(arg1, @selector(nativeFont));
    if (!r10) goto label_0x3e2a18;
    r11 = DYMsg(arg1, @selector(nativeFont));
    r12 = DYMsg(r9, @selector(setFont:), r11);
    r13 = DYMsg(arg1, @selector(nativeTextColor));
    if (!r13) goto label_0x3e2a18;
    r14 = DYMsg(arg1, @selector(nativeTextColor));
    r15 = DYMsg(r9, @selector(setTextColor:), r14);
    return arg1;

label_0x3e2994: ;
label_0x3e2a18: ;
    return (DYVal)DYVal();
}

// [0x3e2a28..0x3e2ad0]
DYVal hook_or_fn_0x3e2a28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    *arg1 = 0;
    r1 = hook_or_fn_0x3cd778(arg0, @"model", arg2, arg3);
    if (r1) goto label_0x3e2a70;
    r2 = hook_or_fn_0x3cd778(arg0, @"awemeModel", arg2, arg3);
    if (!r2) goto label_0x3e2ac8;

label_0x3e2a70: ;
    r3 = hook_or_fn_0x3cd778(@"userDigged");
    r4 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(boolValue));
    if (!(r4 & 1)) goto label_0x3e2aac;
    *arg1 = 1;
    r5 = DYMsg(r3, @selector(boolValue));
    goto label_0x3e2ab0;

label_0x3e2aac: ;
    return 0;

label_0x3e2ac8: ;
    goto label_0x3e2ab8;

label_0x3e2ab0: ;
label_0x3e2ab8: ;
    return (DYVal)DYVal();
}

// [0x3e2ad0..0x3e2bf0] // Refs: UILabel
DYVal hook_or_fn_0x3e2ad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x3e2bdc;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x3e2bd8;

label_0x3e2b28: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3e2b38;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(r5, @selector(containsString:), @"LOTAnimation");
    if ((r6 & 1)) goto label_0x3e2b60;
    r7 = DYMsg(r5, @selector(containsString:), @"Lottie");
    if (!r7) goto label_0x3e2b8c;
    r8 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r8 & 1)) goto label_0x3e2b6c;
    r9 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 1);
    r10 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d8) goto label_0x3e2b7c;
    r11 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r2) goto label_0x3e2b2c;
    goto label_0x3e2bcc;

label_0x3e2b8c: ;
    r12 = DYMsg((*DYVal(v8))[0], @selector(subviews));
    r13 = DYMsg(r12, @selector(count));
    if (!r13) goto label_0x3e2bc4;
    r14 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r14);
    if ((r15 & 1)) goto label_0x3e2b7c;
    r16 = hook_or_fn_0x3e2ad0((*DYVal(v8))[0], r14);
    goto label_0x3e2b7c;
    goto label_0x3e2b7c;
    r17 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r17) goto label_0x3e2b28;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3e2bec;
    return r1;

label_0x3e2bec: ;

label_0x3e2b2c: ;
label_0x3e2b38: ;
label_0x3e2b60: ;
label_0x3e2b6c: ;
label_0x3e2b7c: ;
label_0x3e2bc4: ;
label_0x3e2bcc: ;
label_0x3e2bd8: ;
label_0x3e2bdc: ;
    return (DYVal)DYVal();
}

// [0x3e2bf0..0x3e2c3c]
DYVal hook_or_fn_0x3e2bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f970 != -1) goto label_0x3e2c24;

label_0x3e2c0c: ;
    return g_data_0x88f968;

label_0x3e2c24: ;
    r1 = DYCallSDK(dispatch_once, 0x88f970, __global_block_0x3e2e60);
    goto label_0x3e2c0c;
    return (DYVal)DYVal();
}

// [0x3e2c3c..0x3e2c58]
DYVal hook_or_fn_0x3e2c3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x3e2c58..0x3e2d54] // Refs: NSNumber
DYVal hook_or_fn_0x3e2c58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!arg1) goto label_0x3e2c94;
    r1 = DYMsg(arg1, @selector(likeGradientPreset));
    if (((r1 >> 63) & 1)) goto label_0x3e2c94;
    r2 = DYMsg(arg1, @selector(likeGradientPreset));
    goto label_0x3e2d40;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x3e2cdc;
    r4 = hook_or_fn_0x3e2bf0(r3, arg1, arg2, arg3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), arg0);
    if (!r5) goto label_0x3e2ce4;
    if (!arg1) goto label_0x3e2cd0;
    r6 = DYMsg(r5, @selector(integerValue));
    r7 = DYMsg(arg1, @selector(setLikeGradientPreset:), r6);
    r8 = DYMsg(r5, @selector(integerValue));
    goto label_0x3e2d3c;

label_0x3e2cdc: ;
    goto label_0x3e2d40;

label_0x3e2ce4: ;
    r9 = DYMsg(arg0, @selector(hash));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r9 - (9 + (9 << 3))));
    r11 = hook_or_fn_0x3e2bf0(r10, (r9 - (9 + (9 << 3))));
    r12 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r10, arg0);
    if (!arg1) goto label_0x3e2d3c;
    r13 = DYMsg(arg1, @selector(setLikeGradientPreset:), (r9 - (9 + (9 << 3))));
    return (r9 - (9 + (9 << 3)));

label_0x3e2c94: ;
label_0x3e2cd0: ;
label_0x3e2d3c: ;
label_0x3e2d40: ;
    return (DYVal)DYVal();
}

// [0x3e2d54..0x3e2e60] // Refs: UILabel
DYVal hook_or_fn_0x3e2d54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x3cd778(arg0, @"label", arg2, arg3);
    if (!r1) goto label_0x3e2d98;
    goto label_0x3e2db4;

label_0x3e2d98: ;
    r2 = hook_or_fn_0x3cd778(arg0, @"buttonLabel");
    r3 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x3e2dd8;
    goto label_0x3e2e40;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x3e2e2c;

label_0x3e2df4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e2e04;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if ((r9 & 1)) goto label_0x3e2e38;
    if ((0 + 1) < r6) goto label_0x3e2df8;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x3e2df4;
    goto label_0x3e2e40;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3e2e5c;
    return 0;

label_0x3e2e5c: ;

label_0x3e2db4: ;
label_0x3e2dd8: ;
label_0x3e2df8: ;
label_0x3e2e04: ;
label_0x3e2e2c: ;
label_0x3e2e38: ;
label_0x3e2e40: ;
    return (DYVal)DYVal();
}

// [0x3e2e60..0x3e2e90] // GlobalBlock struct @ 0x74a788 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x3e2e60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88f968 = r1;
    return g_data_0x88f968;
}

// [0x3e2e90..0x3e2ea8]
DYVal hook_or_fn_0x3e2e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x3e2ea8, arg2, arg3);
}

// [0x3e2ea8..0x3e2fd4] // GlobalBlock struct @ 0x74aa38 | Refs: DIInsRepostRowView
DYVal __global_block_invoke_0x3e2ea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(g_data_0x88f6b8, @selector(length));
    if (!r1) goto label_0x3e2fbc;
    r2 = DYCallSDK(CACurrentMediaTime, r1, arg1, arg2, arg3);
    g_data_0x88f6b8 = 0;
    if ((d0 - d1) > 120) goto label_0x3e2fbc;
    r3 = hook_or_fn_0x3cdc04(g_data_0x88f6b8, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(containsObject:), g_data_0x88f6b8);
    if ((r4 & 1)) goto label_0x3e2fbc;
    r5 = hook_or_fn_0x3cdc04(r3, arg1, g_data_0x88f6b8, arg3);
    r6 = DYMsg(r5, @selector(addObject:), g_data_0x88f6b8);
    r7 = DYMsg(g_data_0x88f690, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x3e2fb8;

label_0x3e2f54: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e2f64;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg(objc_getClass("DIInsRepostRowView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r10);
    if (!(r11 & 1)) goto label_0x3e2fa4;
    r12 = DYMsg((*DYVal(v8))[0], @selector(boundItemID));
    r13 = DYMsg(r12, @selector(isEqualToString:), g_data_0x88f6b8);
    if (!r13) goto label_0x3e2fa0;
    r14 = DYMsg((*DYVal(v8))[0], @selector(markRepostedWithAnimation));
    if ((0 + 1) < r8) goto label_0x3e2f58;
    r15 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r15) goto label_0x3e2f54;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3e2fd0;
    return g_data_0x88f6b8;

label_0x3e2fd0: ;

label_0x3e2f58: ;
label_0x3e2f64: ;
label_0x3e2fa0: ;
label_0x3e2fa4: ;
label_0x3e2fb8: ;
label_0x3e2fbc: ;
    return (DYVal)DYVal();
}

// [0x3e2fd4..0x3e34f8] // Refs: NSMutableArray, UICollectionView
DYVal hook_or_fn_0x3e2fd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x10, local_0x38, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8, w1;
    if (!arg0) goto label_0x3e34d4;
    if (!g_data_0x88bed1) goto label_0x3e34d4;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r1) goto label_0x3e34d0;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = hook_or_fn_0x3d840c(r1, @"AWESharePanelFunctionCell", 0, r2);
    r4 = DYMsg(r2, @selector(count));
    if (!r4) goto label_0x3e31b8;
    if (g_data_0x88f6c0 != 1) goto label_0x3e31c0;
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r5) goto label_0x3e3328;

label_0x3e3094: ;

label_0x3e3098: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88f6c0))) goto label_0x3e30a8;
    r6 = DYCallSDK(objc_enumerationMutation, r2);

label_0x3e30a8: ;
    r7 = hook_or_fn_0x3e36c8(v8[0]);
    r8 = DYMsg(r7, @selector(lowercaseString));
    r9 = DYMsg(r7, @selector(containsString:), @"不推荐");
    if ((r9 & 1)) goto label_0x3e3194;
    r10 = DYMsg(r7, @selector(containsString:), @"不感兴趣");
    if ((r10 & 1)) goto label_0x3e3194;
    r11 = DYMsg(r7, @selector(containsString:), @"举报");
    if ((r11 & 1)) goto label_0x3e3194;
    r12 = DYMsg(r7, @selector(containsString:), @"推荐给朋友");
    if ((r12 & 1)) goto label_0x3e3334;
    r13 = DYMsg(r7, @selector(containsString:), @"取消推荐");
    if ((r13 & 1)) goto label_0x3e3334;
    r14 = DYMsg(r7, @selector(isEqualToString:), @"推荐");
    if ((r14 & 1)) goto label_0x3e3334;
    r15 = DYMsg(r7, @selector(containsString:), @"推荐");
    if (!r15) goto label_0x3e3154;
    r16 = DYMsg(r7, @selector(containsString:), @"转发");
    if (!r16) goto label_0x3e3334;

label_0x3e3154: ;
    if (0) goto label_0x3e3194;
    r17 = DYMsg(r8, @selector(containsString:), @"recommend");
    if ((r17 & 1)) goto label_0x3e3184;
    r18 = DYMsg(r8, @selector(containsString:), @"repost_to_friend");
    if (!r18) goto label_0x3e3190;
    goto label_0x3e3194;

label_0x3e3190: ;
    if ((0 + 1) < r5) goto label_0x3e3098;
    r19 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r19) goto label_0x3e3094;
    goto label_0x3e332c;

label_0x3e31b8: ;
    goto label_0x3e34cc;
    r20 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r20) goto label_0x3e3328;

label_0x3e31e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e31f4;
    r21 = DYCallSDK(objc_enumerationMutation, r2);

label_0x3e31f4: ;
    r22 = hook_or_fn_0x3e36c8(v8[0]);
    r23 = DYMsg(r22, @selector(lowercaseString));
    r24 = DYMsg(r22, @selector(containsString:), @"转发到日常");
    if ((r24 & 1)) goto label_0x3e3294;
    r25 = DYMsg(r22, @selector(containsString:), @"转到日常");
    if ((r25 & 1)) goto label_0x3e3294;
    r26 = DYMsg(r23, @selector(containsString:), @"share_to_story");
    if ((r26 & 1)) goto label_0x3e3294;
    r27 = DYMsg(r23, @selector(containsString:), @"forward_to_story");
    if ((r27 & 1)) goto label_0x3e3294;
    r28 = DYMsg(r23, @selector(containsString:), @"sharetostory");
    if ((r28 & 1)) goto label_0x3e3294;
    r29 = DYMsg(r23, @selector(containsString:), @"daily");
    if (!r29) goto label_0x3e32bc;
    if (!0) goto label_0x3e3340;
    if ((0 + 1) < r20) goto label_0x3e31e8;
    goto label_0x3e3314;

label_0x3e32bc: ;
    if (!0) goto label_0x3e32cc;

label_0x3e32c4: ;
    goto label_0x3e32a4;
    r30 = DYMsg(r22, @selector(containsString:), @"转发");
    if ((r30 & 1)) goto label_0x3e32fc;
    r31 = DYMsg(r23, @selector(containsString:), @"repost");
    if ((r31 & 1)) goto label_0x3e32fc;
    r32 = DYMsg(r23, @selector(containsString:), @"forward");
    if (!r32) goto label_0x3e330c;
    goto label_0x3e32a4;

label_0x3e330c: ;
    goto label_0x3e32c4;
    r33 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r33) goto label_0x3e31e4;
    goto label_0x3e3340;

label_0x3e3328: ;
    goto label_0x3e3348;
    if (v8[0]) goto label_0x3e3354;
    if (!0) goto label_0x3e33fc;

label_0x3e3354: ;
    r34 = DYMsg(0, @selector(superview));
    if (!r34) goto label_0x3e33a0;

label_0x3e3370: ;
    r35 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35);
    if ((r36 & 1)) goto label_0x3e33a8;
    r37 = DYMsg(r34, @selector(superview));
    if (r37) goto label_0x3e3370;

label_0x3e33a0: ;
    goto label_0x3e34c0;
    r38 = DYMsg(r37, @selector(indexPathForCell:), 0);
    if (!r38) goto label_0x3e3498;
    r39 = DYMsg(r37, @selector(delegate));
    if (!r39) goto label_0x3e3404;
    r40 = DYCallSDK(objc_opt_respondsToSelector, r39, @selector(collectionView:didSelectItemAtIndexPath:), 0);
    if (!(r40 & 1)) goto label_0x3e3404;
    g_data_0x88bed1 = 0;
    g_data_0x88f6c0 = 0;
    r41 = DYMsg(r39, @selector(collectionView:didSelectItemAtIndexPath:), r37, r38);
    goto label_0x3e344c;

label_0x3e33fc: ;
    goto label_0x3e34c4;

label_0x3e3404: ;
    r42 = hook_or_fn_0x3cd778(0, @"currentModel");
    r43 = DYCallSDK(NSSelectorFromString, @"didSelectCellWithConfiguration:completion:", @"currentModel");
    if (!r42) goto label_0x3e34b0;
    r44 = DYCallSDK(objc_opt_respondsToSelector, r42, r43);
    if (!(r44 & 1)) goto label_0x3e34b0;
    g_data_0x88bed1 = 0;
    g_data_0x88f6c0 = 0;
    r45 = DYMsg(r42, r43, 0);
    *&local_0x38 = /* weak */ arg0;
    r46 = DYCallSDK(dispatch_time, 0, 0x2cb41780, 0, 0);
    r47 = DYCallSDK(dispatch_after, r46, dispatch_main_q, &local_0x10, 0);
    goto label_0x3e34b8;

label_0x3e3498: ;
    goto label_0x3e34bc;
    if (w1 != 1) goto label_0x3e34f4;
    r48 = DYCallSDK(objc_begin_catch);
    r49 = DYCallSDK(objc_end_catch, r48);
    if (stack_chk_guard != v8) goto label_0x3e34f0;
    return 0;

label_0x3e34f0: ;

label_0x3e34f4: ;
    r50 = __Unwind_Resume();

label_0x3e3184: ;
label_0x3e3194: ;
label_0x3e31c0: ;
label_0x3e31e8: ;
label_0x3e3294: ;
label_0x3e32a4: ;
label_0x3e32cc: ;
label_0x3e32fc: ;
label_0x3e3314: ;
label_0x3e332c: ;
label_0x3e3334: ;
label_0x3e3340: ;
label_0x3e3348: ;
label_0x3e33a8: ;
label_0x3e344c: ;
label_0x3e34b0: ;
label_0x3e34b8: ;
label_0x3e34bc: ;
label_0x3e34c0: ;
label_0x3e34c4: ;
label_0x3e34cc: ;
label_0x3e34d0: ;
label_0x3e34d4: ;
    return (DYVal)DYVal();
}

// [0x3e34f8..0x3e3584]
DYVal hook_or_fn_0x3e34f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x38, local_0x8;
    DYVal v0, v30;
    if (!arg0) goto label_0x3e3580;
    if (!g_data_0x88bed1) goto label_0x3e3580;
    *&local_0x38 = /* weak */ arg0;
    r1 = DYCallSDK(dispatch_time, 0, arg0, v30, arg3);
    r2 = DYCallSDK(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);

label_0x3e3580: ;
    return v0;
}

// [0x3e3584..0x3e35d8]
DYVal hook_or_fn_0x3e3584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x3e35cc;
    if (!g_data_0x88bed1) goto label_0x3e35cc;
    r1 = hook_or_fn_0x3e2fd4(*(arg0 + 0x20), arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3e35cc;
    if (arg0[0x28] != 1) goto label_0x3e35cc;
    g_data_0x88bed1 = 0;
    r2 = hook_or_fn_0x3e35d8(*(arg0 + 0x20), 0, arg2, arg3);

label_0x3e35cc: ;
    return *(arg0 + 0x20);
}

// [0x3e35d8..0x3e36c8]
DYVal hook_or_fn_0x3e35d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v30;
    if (!arg0) goto label_0x3e363c;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWESharePanelContainerViewController");
    if (r3) goto label_0x3e367c;
    r4 = DYMsg(arg0, @selector(parentViewController));
    if (r4) goto label_0x3e3604;

label_0x3e363c: ;
    r5 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r5) goto label_0x3e36bc;
    r6 = DYMsg(arg0, @selector(viewIfLoaded));
    r7 = DYMsg(r6, @selector(setAlpha:), 1);
    goto label_0x3e36b8;

label_0x3e367c: ;
    r8 = DYMsg(v0, @selector(viewIfLoaded));
    if (!r8) goto label_0x3e36b8;
    r9 = DYMsg(r6, @selector(viewIfLoaded));
    r10 = DYMsg(r9, @selector(setAlpha:), 1);

label_0x3e36bc: ;
    return arg0;

label_0x3e3604: ;
label_0x3e36b8: ;
    return (DYVal)DYVal();
}

// [0x3e36c8..0x3e3aa8] // Refs: NSMutableString, NSString, UILabel
DYVal hook_or_fn_0x3e36c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v10, v2, v29, v8, w1;
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r2 = hook_or_fn_0x3cd778(arg0, @"currentModel", arg2, arg3);
    if (!r2) goto label_0x3e37b4;
    r3 = hook_or_fn_0x3cd778(r2, @"title", arg2, arg3);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x3e3754;
    r6 = DYMsg(r3, @selector(length));
    if (!r6) goto label_0x3e3754;
    r7 = DYMsg(r1, @selector(appendFormat:), @"%@|");

label_0x3e3754: ;
    r8 = DYCallSDK(NSSelectorFromString, @"shareType");
    r9 = DYCallSDK(objc_opt_respondsToSelector, r2, r8);
    if (!(r9 & 1)) goto label_0x3e37b0;
    r10 = DYMsg(r2, r8, v2);
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x3e37ac;
    r13 = DYMsg(r10, @selector(length));
    if (!r13) goto label_0x3e37ac;
    r14 = DYMsg(r1, @selector(appendFormat:), @"%@|");

label_0x3e37b4: ;
    r15 = hook_or_fn_0x3cd778(arg0, @"titleLabel");
    r16 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x3e387c;
    r18 = DYMsg(r15, @selector(text));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x3e381c;
    r20 = DYMsg(r15, @selector(text));
    r21 = DYMsg(r1, @selector(appendFormat:), @"%@|");

label_0x3e381c: ;
    r22 = DYMsg(r15, @selector(attributedText));
    r23 = DYMsg(r22, @selector(string));
    r24 = DYMsg(r23, @selector(length));
    if (!r24) goto label_0x3e387c;
    r25 = DYMsg(r15, @selector(attributedText));
    r26 = DYMsg(r25, @selector(string));
    r27 = DYMsg(r1, @selector(appendFormat:), @"%@|");

label_0x3e387c: ;
    r28 = DYMsg(arg0, @selector(accessibilityLabel));
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x3e38b8;
    r30 = DYMsg(arg0, @selector(accessibilityLabel));
    r31 = DYMsg(r1, @selector(appendFormat:), @"%@|");
    r32 = DYMsg(arg0, @selector(subviews));
    r33 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r33) goto label_0x3e3a64;

label_0x3e38f0: ;

label_0x3e38f4: ;
    if ((*DYVal(v8)) == (*DYVal(r33))) goto label_0x3e390c;
    r34 = DYCallSDK(objc_enumerationMutation, r32);

label_0x3e390c: ;
    r35 = DYMsg(v8[v10], @selector(subviews));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r36) goto label_0x3e3a40;

label_0x3e3944: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e3954;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x3e3954: ;
    r38 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r38);
    if (!(r39 & 1)) goto label_0x3e3a28;
    r40 = DYMsg(v8[0], @selector(text));
    r41 = DYMsg(r40, @selector(length));
    if (((r41 == 0) & 1)) goto label_0x3e39b8;
    r42 = DYMsg(v8[0], @selector(text));
    r43 = DYMsg(r1, @selector(appendFormat:), @"%@|");

label_0x3e39b8: ;
    r44 = DYMsg(v8[0], @selector(attributedText));
    r45 = DYMsg(r44, @selector(string));
    r46 = DYMsg(r45, @selector(length));
    if (((r46 == 0) & 1)) goto label_0x3e3a24;
    r47 = DYMsg(v8[0], @selector(attributedText));
    r48 = DYMsg(r47, @selector(string));
    r49 = DYMsg(r1, @selector(appendFormat:), @"%@|");
    if ((0 + 1) < r36) goto label_0x3e3948;
    r50 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r50) goto label_0x3e3944;
    if ((v10 + 1) < v8) goto label_0x3e38f4;
    r51 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r51) goto label_0x3e38f0;
    if (stack_chk_guard != r51) goto label_0x3e3a8c;
    return r1;

label_0x3e3a8c: ;
    if (w1 != 1) goto label_0x3e3aa4;
    r52 = DYCallSDK(objc_begin_catch);
    r53 = DYCallSDK(objc_end_catch, r52);
    goto label_0x3e37b0;

label_0x3e3aa4: ;
    r54 = __Unwind_Resume();

label_0x3e37ac: ;
label_0x3e37b0: ;
label_0x3e38b8: ;
label_0x3e3948: ;
label_0x3e3a24: ;
label_0x3e3a28: ;
label_0x3e3a40: ;
label_0x3e3a64: ;
    return (DYVal)DYVal();
}

// [0x3e3aa8..0x3e3b20]
DYVal hook_or_fn_0x3e3aa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x3e3b14;
    r1 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x3e3b14;
    r3 = DYCallSDK(NSSelectorFromString, @"dismissAnimated:completion:", arg1, arg2, arg3);
    r4 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x20), r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x3e3b0c;
    r5 = DYMsg(*(arg0 + 0x20), r3, 0);
    r6 = hook_or_fn_0x3e35d8(*(arg0 + 0x20), 0, 0, 0);

label_0x3e3b14: ;
    return *(arg0 + 0x20);

label_0x3e3b0c: ;
    return (DYVal)DYVal();
}

// [0x3e3b20..0x3e3b2c] // GlobalBlock struct @ 0x74aa18
DYVal __global_block_invoke_0x3e3b20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88beea = 0;
    return hook_or_fn_0x3e3b2c(arg0, arg1, arg2, arg3);
}

// [0x3e3b2c..0x3e3bbc]
DYVal hook_or_fn_0x3e3b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4590c8(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3e3b54;
    g_data_0x88bedb = 0;
    r2 = DYMsg(g_data_0x88f680, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x3e3ba4;

label_0x3e3b78: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e3b88;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x3e3bbc((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x3e3b7c;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x3e3b78;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3e3bb8;
    return r2;

label_0x3e3bb8: ;

label_0x3e3b54: ;
label_0x3e3b7c: ;
label_0x3e3b88: ;
label_0x3e3ba4: ;
    return (DYVal)DYVal();
}

// [0x3e3bbc..0x3e4880] // Keys: DYInsTopBarSearchMode, DYInsTopBarSideBarMode | Refs: DIInsTopBarOverlay, NSArray, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x3e3bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139;
    DYVal local_0x110, local_0x150, local_0x198, local_0x1c0, local_0x240, local_0x260, local_0x2e0, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x3e481c;
    if (g_data_0x88f680) goto label_0x3e3c08;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f680 = r1;
    r2 = DYMsg(g_data_0x88f680, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x3cd778(arg0, @"leftContainer", arg0, arg3);
    r4 = hook_or_fn_0x3cd778(arg0, @"leftContentView", arg0, arg3);
    r5 = hook_or_fn_0x3cd778(arg0, @"leftEntranceView", arg0, arg3);
    r6 = hook_or_fn_0x3cd778(arg0, @"middleContainer", arg0, arg3);
    r7 = hook_or_fn_0x3cd778(arg0, @"segmentControlView", arg0, arg3);
    r8 = hook_or_fn_0x3cd778(arg0, @"topRightContainer", arg0, arg3);
    r9 = hook_or_fn_0x3cd778(arg0, @"discoverEntranceView", arg0, arg3);
    r10 = hook_or_fn_0x3cd778(arg0, @"discoverEntranceContentView", arg0, arg3);
    r11 = hook_or_fn_0x3d0128(arg0, @"AWEHPSearchBubbleEntranceView", 0, arg3);
    r12 = hook_or_fn_0x3d0128(((r3 == 0) ? ((r4 == 0) ? DYVal(arg0 ) : DYVal(r4)) : r3), @"AWELeftSideBarEntranceView", 0, arg3);
    if (!r12) goto label_0x3e3d4c;
    (*DYVal(0x88f6b0)) = /* weak */ r12;

label_0x3e3d4c: ;
    if (!r8) goto label_0x3e3d64;
    (*DYVal(0x88f6a8)) = /* weak */ r8;

label_0x3e3d64: ;
    r13 = hook_or_fn_0x3d0128(@"AWEHPDiscoverFeedEntranceView", 0);
    if (!r13) goto label_0x3e3d9c;
    (*DYVal(0x88f6a0)) = /* weak */ r13;

label_0x3e3d9c: ;
    r14 = hook_or_fn_0x4590c8();
    r15 = hook_or_fn_0x4590c8(r14);
    if (r8) goto label_0x3e3dd4;
    r16 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3dd4: ;
    if (r9) goto label_0x3e3df8;
    r17 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3df8: ;
    if (r10) goto label_0x3e3e1c;
    r18 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3e1c: ;
    if (r11) goto label_0x3e3e3c;
    r19 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3e3c: ;
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x240, 4);
    if (r11) goto label_0x3e3e64;

label_0x3e3e64: ;
    if (r10) goto label_0x3e3e70;

label_0x3e3e70: ;
    if (r9) goto label_0x3e3e7c;

label_0x3e3e7c: ;
    if (r8) goto label_0x3e3e88;
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x260, 16);
    if (!r21) goto label_0x3e3f0c;

label_0x3e3eb0: ;

label_0x3e3eb4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e3ec4;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x3e3ec4: ;
    r23 = DYMsg(objc_getClass("UIView"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r23);
    if (!(r24 & 1)) goto label_0x3e3ef4;
    r25 = DYMsg(v8[0], @selector(bounds));
    r26 = hook_or_fn_0x02d0ac(v8[0], r23);
    r27 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), v2);
    if ((0 + 1) < r21) goto label_0x3e3eb4;
    r28 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x260, 16);
    if (r28) goto label_0x3e3eb0;
    if (v8) goto label_0x3e3f34;
    r29 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3f34: ;
    if (v8) goto label_0x3e3f5c;
    r30 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3f5c: ;
    if (r5) goto label_0x3e3f80;
    r31 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3f80: ;
    if (r6) goto label_0x3e3fa8;
    r32 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3fa8: ;
    if (r7) goto label_0x3e3fcc;
    r33 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x3e3fcc: ;
    r34 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x198, 5);
    if (r7) goto label_0x3e3ff4;

label_0x3e3ff4: ;
    if (r6) goto label_0x3e4000;

label_0x3e4000: ;
    if (r5) goto label_0x3e4010;

label_0x3e4010: ;
    if (v8) goto label_0x3e401c;

label_0x3e401c: ;
    if (v8) goto label_0x3e4028;

label_0x3e4028: ;
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1c0, 16);
    if (!r35) goto label_0x3e40b0;

label_0x3e4054: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e4064;
    r36 = DYCallSDK(objc_enumerationMutation, r34);

label_0x3e4064: ;
    r37 = DYMsg(objc_getClass("UIView"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r37);
    if (!(r38 & 1)) goto label_0x3e4094;
    r39 = DYMsg(v8[0], @selector(bounds));
    r40 = hook_or_fn_0x02d0ac(v8[0], r37);
    r41 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), v2);
    if ((0 + 1) < r35) goto label_0x3e4058;
    r42 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1c0, 16);
    if (r42) goto label_0x3e4054;
    r43 = hook_or_fn_0x017a9c(r34, r37, &local_0xd0, &local_0x1c0);
    r44 = DYMsg(arg0, @selector(bounds));
    r45 = DYCallSDK(CGRectGetWidth, r44, r37, &local_0xd0, &local_0x1c0);
    if (d0 > 100) goto label_0x3e4700;
    r46 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bee3, &local_0xd0, &local_0x1c0);
    r47 = hook_or_fn_0x45ecb0(r46, 0x88bee3, &local_0xd0, &local_0x1c0);
    if (!r47) goto label_0x3e4138;
    if (!0x4059000000000000) goto label_0x3e4138;
    r48 = hook_or_fn_0x3d0128(arg0, @"AWEHPSegmentControlScrollView", 0, &local_0x1c0);
    if (!r48) goto label_0x3e4154;
    goto label_0x3e4170;

label_0x3e4138: ;
    if (!r46) goto label_0x3e44c4;
    r49 = DYMsg(r46, @selector(removeFromSuperview));
    r50 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bee3, 0, 1);
    goto label_0x3e44c0;

label_0x3e4154: ;
    r51 = hook_or_fn_0x3d0128(arg0, @"AWEFeedMultiTabSegmentedControl", 0);
    if (!r51) goto label_0x3e43f4;
    r52 = hook_or_fn_0x3e4880(r51, arg0, 0);
    if (!r52) goto label_0x3e43f4;
    r53 = DYMsg(r51, @selector(bounds));
    r54 = DYMsg(r51, @selector(convertRect:toView:), arg0, v3);
    r55 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r56 = hook_or_fn_0x3d840c(r51, @"AWEHPTopTabItemView", 0, r55);
    r57 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x2e0, 16);
    if (!r57) goto label_0x3e4338;

label_0x3e421c: ;

label_0x3e4220: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3e4230;
    r58 = DYCallSDK(objc_enumerationMutation, r55);

label_0x3e4230: ;
    r59 = DYMsg(v8[0], @selector(isHidden));
    if ((r59 & 1)) goto label_0x3e42f8;
    r60 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d9) goto label_0x3e42f8;
    r61 = DYMsg(v8[0], @selector(bounds));
    r62 = DYCallSDK(CGRectGetWidth, r61);
    if (d0 <= d10) goto label_0x3e42f8;
    r63 = DYMsg(v8[0], @selector(bounds));
    r64 = DYMsg(v8[0], @selector(convertRect:toView:), arg0, v3);
    r65 = DYCallSDK(CGRectGetMaxX, r64, arg0);
    r66 = DYCallSDK(CGRectGetMinX, r65, arg0);
    if (d12 ls (d0 + 1)) goto label_0x3e42ec;
    r67 = DYCallSDK(CGRectGetMinX, r66, arg0);
    r68 = DYCallSDK(CGRectGetMaxX, r67, arg0);
    if (d12 >= ((d0 + 1) + -1)) goto label_0x3e42ec;
    r69 = DYCallSDK(CGRectGetMinX, r68, arg0);
    r70 = DYCallSDK(CGRectGetMaxX, r69, arg0);
    goto label_0x3e42f0;

label_0x3e42ec: ;

label_0x3e42f0: ;
    if ((0 + 1) < r57) goto label_0x3e4220;
    r71 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x2e0, 16);
    if (r71) goto label_0x3e421c;
    goto label_0x3e4348;

label_0x3e4338: ;
    if (!0) goto label_0x3e43ec;
    if (-1.79769e+308 <= (1.79769e+308 + 10)) goto label_0x3e43ec;
    r72 = DYCallSDK(CGRectGetMinX, r55);
    r73 = DYCallSDK(CGRectGetMaxX, r72);
    if ((((1.79769e+308 + 10) + -2) - (d2 + -6)) < 32) goto label_0x3e43ec;
    r74 = DYCallSDK(CGRectGetMidY, r73);
    r75 = DYCallSDK(CGRectGetWidth, r55);
    if (((d2 + -6) + -17) >= 32) goto label_0x3e4414;
    if (!r46) goto label_0x3e44bc;
    r76 = DYMsg(r46, @selector(setHidden:), 1);
    goto label_0x3e44b8;

label_0x3e4414: ;
    if (r46) goto label_0x3e4438;
    r77 = hook_or_fn_0x3d807c();
    r78 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bee3, r77, 1);

label_0x3e4438: ;
    r79 = DYMsg(r77, @selector(superview));
    if (r79 == arg0) goto label_0x3e4464;
    r80 = DYMsg(arg0, @selector(insertSubview:atIndex:), r77, 0);
    goto label_0x3e449c;

label_0x3e4464: ;
    r81 = DYMsg(v0, @selector(subviews));
    r82 = DYMsg(r81, @selector(firstObject));
    if (r82 == r77) goto label_0x3e449c;
    r83 = DYMsg(arg0, @selector(sendSubviewToBack:), r77);

label_0x3e449c: ;
    r84 = DYMsg(r77, @selector(setHidden:), 0);
    r85 = DYCallSDK(CGRectGetHeight, r84, 0);
    r86 = hook_or_fn_0x3d80c8(r77, 0);

label_0x3e44c4: ;
    r87 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bee4);
    r88 = hook_or_fn_0x45ecec(r87, 0x88bee4);
    if ((v8 & 1)) goto label_0x3e45a8;
    r89 = hook_or_fn_0x02c590(@"DYInsTopBarSideBarMode", 0x88bee4);
    if (r89) goto label_0x3e45a8;
    r90 = hook_or_fn_0x3e4880(r55, arg0);
    if (!r90) goto label_0x3e45a8;
    r91 = DYMsg(r55, @selector(bounds));
    r92 = DYMsg(r55, @selector(convertRect:toView:), arg0, v3);
    r93 = DYCallSDK(CGRectGetWidth, r92, arg0, arg0);
    r94 = DYCallSDK(CGRectGetHeight, r93, arg0, arg0);
    r95 = DYCallSDK(CGRectGetMidX, r94, arg0, arg0);
    r96 = DYCallSDK(CGRectGetMidY, r95, arg0, arg0);
    if (r87) goto label_0x3e4578;
    r97 = hook_or_fn_0x3d807c(r96, arg0, arg0);
    r98 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bee4, r97, 1);

label_0x3e4578: ;
    r99 = DYMsg(r97, @selector(superview));
    if (r99 == arg0) goto label_0x3e4834;
    r100 = DYMsg(arg0, @selector(insertSubview:atIndex:), r97, 0);
    goto label_0x3e4838;

label_0x3e45a8: ;
    if (!r97) goto label_0x3e45c4;
    r101 = DYMsg(r97, @selector(removeFromSuperview));
    r102 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bee4, 0, 1);

label_0x3e45c4: ;
    r103 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bee5);
    r104 = hook_or_fn_0x45ecec(r103, 0x88bee5);
    if ((v8 & 1)) goto label_0x3e46ac;
    r105 = hook_or_fn_0x02c590(@"DYInsTopBarSearchMode", 0x88bee5);
    if (r105) goto label_0x3e46ac;
    r106 = hook_or_fn_0x3e4880(r46, arg0);
    if (!r106) goto label_0x3e46ac;
    r107 = DYMsg(r46, @selector(bounds));
    r108 = DYMsg(r46, @selector(convertRect:toView:), arg0, v3);
    r109 = DYCallSDK(CGRectGetWidth, r108, arg0, arg0);
    r110 = DYCallSDK(CGRectGetHeight, r109, arg0, arg0);
    r111 = DYCallSDK(CGRectGetMidX, r110, arg0, arg0);
    r112 = DYCallSDK(CGRectGetMidY, r111, arg0, arg0);
    if (r103) goto label_0x3e467c;
    r113 = hook_or_fn_0x3d807c(r112, arg0, arg0);
    r114 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bee5, r113, 1);

label_0x3e467c: ;
    r115 = DYMsg(r113, @selector(superview));
    if (r115 == arg0) goto label_0x3e4858;
    r116 = DYMsg(arg0, @selector(insertSubview:atIndex:), r113, 0);
    goto label_0x3e485c;

label_0x3e46ac: ;
    if (!r113) goto label_0x3e46c4;
    r117 = DYMsg(r113, @selector(removeFromSuperview));
    r118 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bee5, 0, 1);

label_0x3e46c4: ;
    r119 = hook_or_fn_0x3d0128(arg0, @"AWEFeedMultiTabSelectedContainerView", 0);
    if (!r119) goto label_0x3e46fc;
    r120 = hook_or_fn_0x45ed28(r119, @"AWEFeedMultiTabSelectedContainerView", 0);
    r121 = hook_or_fn_0x02d0ac(r119, @"AWEFeedMultiTabSelectedContainerView", 0);
    r122 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bedc, 0);
    if (!(r15 & 1)) goto label_0x3e4784;
    if (r122) goto label_0x3e4754;
    r123 = DYMsg(arg0, @selector(bounds));
    r124 = DYMsg(DYMsg(objc_getClass("DIInsTopBarOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.0, d2, d3));
    r125 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bedc, r124, 1);

label_0x3e4754: ;
    r126 = DYMsg(r124, @selector(superview));
    if (r126 == arg0) goto label_0x3e47a4;
    r127 = DYMsg(arg0, @selector(addSubview:), r124);
    goto label_0x3e47e0;

label_0x3e4784: ;
    if (!r124) goto label_0x3e47ec;
    r128 = DYMsg(r124, @selector(removeFromSuperview));
    r129 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bedc, 0, 1);
    goto label_0x3e47e8;

label_0x3e47a4: ;
    r130 = DYMsg(v0, @selector(subviews));
    r131 = DYMsg(r130, @selector(lastObject));
    if (r131 == r124) goto label_0x3e47e0;
    r132 = DYMsg(arg0, @selector(bringSubviewToFront:), r124);
    r133 = DYMsg(r124, @selector(syncWithContainer:), arg0);
    if (stack_chk_guard != v8) goto label_0x3e487c;
    return arg0;

label_0x3e4834: ;
    r134 = DYMsg(v0, @selector(sendSubviewToBack:), v2);
    r135 = DYMsg(r124, @selector(setHidden:), 0);
    r136 = hook_or_fn_0x3d80c8(r124, 0);
    goto label_0x3e45c0;

label_0x3e4858: ;
    r137 = DYMsg(v0, @selector(sendSubviewToBack:), v2);
    r138 = DYMsg(r124, @selector(setHidden:), 0);
    r139 = hook_or_fn_0x3d80c8(r124, 0);
    goto label_0x3e46c0;

label_0x3e487c: ;

label_0x3e3c08: ;
label_0x3e3e88: ;
label_0x3e3ef4: ;
label_0x3e3f0c: ;
label_0x3e4058: ;
label_0x3e4094: ;
label_0x3e40b0: ;
label_0x3e4170: ;
label_0x3e42f8: ;
label_0x3e4348: ;
label_0x3e43ec: ;
label_0x3e43f4: ;
label_0x3e44b8: ;
label_0x3e44bc: ;
label_0x3e44c0: ;
label_0x3e45c0: ;
label_0x3e46c0: ;
label_0x3e46fc: ;
label_0x3e4700: ;
label_0x3e47e0: ;
label_0x3e47e8: ;
label_0x3e47ec: ;
label_0x3e481c: ;
label_0x3e4838: ;
label_0x3e485c: ;
    return (DYVal)DYVal();
}

// [0x3e4880..0x3e4944]
DYVal hook_or_fn_0x3e4880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x3e492c;
    if (!arg0) goto label_0x3e48f8;

label_0x3e48b4: ;
    if (arg0 == arg1) goto label_0x3e48f8;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x3e4920;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= d8) goto label_0x3e4920;
    r3 = hook_or_fn_0x02d268(arg0);
    if (d0 <= d8) goto label_0x3e4920;
    r4 = DYMsg(arg0, @selector(superview));
    if (r4) goto label_0x3e48b4;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5);
    if (d0 <= 4) goto label_0x3e4920;
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7);
    goto label_0x3e4924;

label_0x3e4920: ;
    goto label_0x3e4930;

label_0x3e492c: ;
    return 0;

label_0x3e48f8: ;
label_0x3e4924: ;
label_0x3e4930: ;
    return (DYVal)DYVal();
}

// [0x3e4944..0x3e4a08]
DYVal hook_or_fn_0x3e4944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!*(arg0 + 0x20)) goto label_0x3e49f0;
    r1 = hook_or_fn_0x02c6b4(*(arg0 + 0x20), v30, arg2, arg3);
    if (!r1) goto label_0x3e49ec;
    r2 = DYMsg(g_data_0x88f678, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x3e49e8;

label_0x3e49a0: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e49b0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x02c6b4((*DYVal(v8))[0]);
    if (r5 != r1) goto label_0x3e49d4;
    r6 = hook_or_fn_0x3dc4e4((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x3e49a4;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x3e49a0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3e4a04;
    return *(arg0 + 0x20);

label_0x3e4a04: ;

label_0x3e49a4: ;
label_0x3e49b0: ;
label_0x3e49d4: ;
label_0x3e49e8: ;
label_0x3e49ec: ;
label_0x3e49f0: ;
    return (DYVal)DYVal();
}

// [0x3e4a08..0x3e4a14]
DYVal hook_or_fn_0x3e4a08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88f760)(0x88f000, arg1, arg0[0x20], g_data_0x88f760);
}

// [0x3e4a14..0x3e4a20]
DYVal hook_or_fn_0x3e4a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88f758)(0x88f000, arg1, arg2, arg3);
}

// [0x3e4a20..0x3e4a58]
DYVal hook_or_fn_0x3e4a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x3e4a50;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onLikeButtonClicked:), arg0[0x20]);
    return *(arg0 + 0x28);

label_0x3e4a50: ;
    return v0;
}

// [0x3e4a58..0x3e4af4]
DYVal hook_or_fn_0x3e4a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0xe, local_0xf;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!arg0) goto label_0x3e4ae4;
    if (!r1) goto label_0x3e4ae4;
    r2 = hook_or_fn_0x3db588(arg0, &local_0xf, arg2, arg3);
    if (r2) goto label_0x3e4ae4;
    r3 = hook_or_fn_0x02c6b4(arg0, &local_0xf, arg2, arg3);
    if (!r3) goto label_0x3e4adc;
    r4 = hook_or_fn_0x3e2a28(r3, &local_0xe, arg2, arg3);
    *arg1 = r3;
    goto label_0x3e4ae0;

label_0x3e4adc: ;
    return arg0;

label_0x3e4ae0: ;
label_0x3e4ae4: ;
    return (DYVal)DYVal();
}

// [0x3e4af4..0x3e4b54]
DYVal hook_or_fn_0x3e4af4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg2) goto label_0x3e4b44;
    r1 = hook_or_fn_0x4509b4(arg1, arg1, arg2, arg3);
    if (!arg1) goto label_0x3e4b44;
    if (!arg0) goto label_0x3e4b44;
    if (!r1) goto label_0x3e4b44;
    r2 = hook_or_fn_0x3e285c(arg0, 1, arg2, arg3);
    r3 = hook_or_fn_0x3e4b54(arg0, r2, arg1, arg3);
    return arg0;

label_0x3e4b44: ;
    return (DYVal)DYVal();
}

// [0x3e4b54..0x3e50ac] // Refs: DIInsMotionHeartView, UIView
DYVal hook_or_fn_0x3e4b54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x118, local_0x140, local_0x40, local_0x70, local_0x78, local_0x80, local_0xd8;
    DYVal stack_chk_guard, v29, v3, v30, v5, v6, v7, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg1) goto label_0x3e5060;
    r1 = hook_or_fn_0x4509b4(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x3e5060;
    r2 = hook_or_fn_0x421a5c(arg2, arg1, arg2, v30);
    if ((r2 & 1)) goto label_0x3e5060;
    r3 = DYCallSDK(CACurrentMediaTime, r2, arg1, arg2, v30);
    r4 = DYMsg(arg1, @selector(lastDropAnimTS));
    if ((d8 - d0) > 0.3) goto label_0x3e5060;
    r5 = DYMsg(arg0, @selector(buttonImageView));
    if (!r5) goto label_0x3e505c;
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x3e505c;
    r7 = DYMsg(arg1, @selector(setLastDropAnimTS:), arg2);
    r8 = DYMsg(arg1, @selector(setLastLikeActive:), 1);
    r9 = DYMsg(arg1, @selector(setDeferLikeFill:), 1);
    r10 = DYMsg(r5, @selector(bounds));
    r11 = hook_or_fn_0x41b9b8(0, 0, 1, v30);
    if (!r11) goto label_0x3e4c30;
    r12 = DYMsg(arg1, @selector(setReplacement:), r11);
    r13 = DYMsg(r5, @selector(setImage:), r11);

label_0x3e4c30: ;
    r14 = hook_or_fn_0x45ed8c();
    if (!r14) goto label_0x3e4c48;
    r15 = DYMsg(r5, @selector(setHidden:), 0);
    r16 = DYMsg(r5, @selector(setAlpha:), 1);

label_0x3e4c48: ;
    *&local_0x78 = /* weak */ arg0;
    *&local_0x70 = /* weak */ r5;
    r17 = hook_or_fn_0x41b4ac(&local_0x40, &local_0x70);
    r18 = hook_or_fn_0x4509b4(r17, &local_0x70);
    if (!r18) goto label_0x3e4f3c;
    r19 = DYMsg(r5, @selector(window));
    if ((r19 == 0)) goto label_0x3e4f3c;
    r20 = DYMsg(r5, @selector(window));
    r21 = DYMsg(r5, @selector(superview));
    r22 = DYMsg(r5, @selector(center));
    r23 = DYMsg(r21, @selector(convertPoint:toView:), r20, v3);
    r24 = DYMsg(DYMsg(objc_getClass("DIInsMotionHeartView"), @selector(alloc)), @selector(initWithFrame:presetIndex:), r17, v3);
    r25 = DYCallSDK(arc4random_uniform, 2, &local_0x70, r17);
    r26 = DYCallSDK(arc4random_uniform, 8, &local_0x70, r17);
    r27 = DYMsg(r24, @selector(setCenter:), r17);
    r28 = DYMsg(r24, @selector(setAlpha:), 0.0);
    r29 = DYCallSDK(CGAffineTransformMakeScale, r28, &local_0x70, r17);
    r30 = DYCallSDK(CGAffineTransformMakeRotation, r29, &local_0x70, r17);
    r31 = DYCallSDK(CGAffineTransformConcat, &local_0x80, &local_0xd8, r17);
    r32 = DYMsg(r24, @selector(setTransform:), &local_0x80);
    r33 = DYMsg(r20, @selector(addSubview:), r24);

label_0x3e4e44: ;
    if (0 == 4) goto label_0x3e4f50;
    r34 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 5, 5));
    r35 = hook_or_fn_0x41f910((v29 - 0xc0)[0]);
    r36 = DYMsg(r34, @selector(setBackgroundColor:), r35);
    r37 = DYMsg(r34, @selector(layer));
    r38 = DYMsg(r37, @selector(setCornerRadius:), 2.5);
    r39 = DYMsg(r34, @selector(setUserInteractionEnabled:), 0);
    r40 = DYMsg(r34, @selector(setCenter:), 0);
    r41 = DYMsg(r34, @selector(setAlpha:), 0.0);
    r42 = DYMsg(r20, @selector(addSubview:), r34);
    r43 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x20000, &local_0x140, &local_0x118, v5, v6);
    goto label_0x3e4e44;

label_0x3e4f3c: ;
    r44 = (v8)(&local_0x40, r17);
    goto label_0x3e5034;
    r45 = DYMsg(r34, @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0xd8, &local_0x80, v5, v6, v7, 0x5c0000);

label_0x3e5034: ;

label_0x3e505c: ;
    if (stack_chk_guard != v8) goto label_0x3e5080;
    return arg0;

label_0x3e5080: ;
    goto label_0x3e5088;

label_0x3e5088: ;
    goto label_0x3e50a8;
    r46 = __Unwind_Resume(&local_0x78);

label_0x3e4f50: ;
label_0x3e5060: ;
label_0x3e50a8: ;
    return (DYVal)DYVal();
}

// [0x3e50ac..0x3e5114]
DYVal hook_or_fn_0x3e50ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x3e5104;
    if (!*(arg0 + 0x28)) goto label_0x3e5104;
    r1 = hook_or_fn_0x3e285c(*(arg0 + 0x20), 0, arg2, arg3);
    if (!r1) goto label_0x3e50f8;
    r2 = DYMsg(r1, @selector(setDeferLikeFill:), 0);
    r3 = hook_or_fn_0x3e5114(*(arg0 + 0x28), arg1, 0, arg3);
    return *(arg0 + 0x20);

label_0x3e50f8: ;
label_0x3e5104: ;
    return (DYVal)DYVal();
}

// [0x3e5114..0x3e53e0] // Refs: NSNumber
DYVal hook_or_fn_0x3e5114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x18, local_0x50, local_0x58, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v8, w8;
    r1 = DYMsg(g_data_0x88f670, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r2) goto label_0x3e53c4;

label_0x3e5158: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e5168;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x3e5168: ;
    r4 = DYMsg(v8[0], @selector(buttonImageView));
    if (r4 == arg0) goto label_0x3e51a8;
    if ((0 + 1) < r2) goto label_0x3e515c;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r5) goto label_0x3e5158;
    goto label_0x3e53c4;

label_0x3e51a8: ;
    r6 = hook_or_fn_0x3e285c(v8[0], 1);
    r7 = hook_or_fn_0x02c6b4(v8[0], 1);
    r8 = hook_or_fn_0x3cd184(r7, 1);
    if (!r8) goto label_0x3e51f0;
    goto label_0x3e5220;

label_0x3e51f0: ;
    r9 = DYMsg(r6, @selector(boundItemID));
    if (!((arg1 >> 63) & 1)) goto label_0x3e5238;
    r10 = hook_or_fn_0x3e2c58(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), r6);

label_0x3e5238: ;
    r11 = hook_or_fn_0x45ed8c();
    if (!r6) goto label_0x3e52ec;
    r12 = DYMsg(r6, @selector(setDeferLikeFill:), 0);
    r13 = DYMsg(r6, @selector(setLastLikeActive:), 1);
    r14 = DYMsg(r6, @selector(setLikeGradientPreset:), r10);
    r15 = DYMsg(r6, @selector(setInGradientTransition:), ((arg1 <= -1) ? DYVal(0 ) : DYVal(w8)));
    r16 = DYMsg(r6, @selector(likeFadeGen));
    r17 = DYMsg(r6, @selector(setLikeFadeGen:), (r16 + 1));
    r18 = DYMsg(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), @selector(length));
    if (!r18) goto label_0x3e52f0;
    r19 = DYMsg(r6, @selector(setBoundItemID:), ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r10);
    r21 = hook_or_fn_0x3e2bf0(r20, r10);
    r22 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), r20, ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    goto label_0x3e52f0;

label_0x3e52ec: ;

label_0x3e52f0: ;
    r23 = DYMsg(arg0, @selector(bounds));
    if (!(((arg1 <= -1) ? r11 : (0 + 1)) & 1)) goto label_0x3e5318;
    r24 = hook_or_fn_0x41b500(r10);
    goto label_0x3e5328;
    r25 = hook_or_fn_0x41b9b8(0, 1);

label_0x3e5328: ;
    if (!v0) goto label_0x3e5344;
    if (!r6) goto label_0x3e533c;
    r26 = DYMsg(r6, @selector(setReplacement:), v0);
    r27 = DYMsg(arg0, @selector(setImage:), v0);
    r28 = DYMsg(arg0, @selector(setHidden:), 0);
    r29 = DYMsg(arg0, @selector(setAlpha:), 1);
    if (!((arg1 <= -1) ? DYVal(0 ) : DYVal(w8))) goto label_0x3e53b4;
    *&local_0x58 = /* weak */ v8[0];
    *&local_0x50 = /* weak */ arg0;
    r30 = DYCallSDK(dispatch_time, 0, 0xaba9500, 0);
    r31 = DYCallSDK(dispatch_after, r30, dispatch_main_q, &local_0x18);
    if (stack_chk_guard != 0) goto label_0x3e53dc;
    return arg0;

label_0x3e53dc: ;

label_0x3e515c: ;
label_0x3e5220: ;
label_0x3e5318: ;
label_0x3e533c: ;
label_0x3e5344: ;
label_0x3e53b4: ;
label_0x3e53c4: ;
    return (DYVal)DYVal();
}

// [0x3e53e0..0x3e54ec] // Refs: UIView
DYVal hook_or_fn_0x3e53e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    DYVal v6;
    if (!*(arg0 + 0x20)) goto label_0x3e54dc;
    if (!*(arg0 + 0x28)) goto label_0x3e54dc;
    r1 = hook_or_fn_0x3e285c(*(arg0 + 0x20), 0, arg2, arg3);
    if (!r1) goto label_0x3e54d8;
    r2 = DYMsg(r1, @selector(likeFadeGen));
    if (r2 != arg0[0x30]) goto label_0x3e54d8;
    r3 = DYMsg(r1, @selector(lastLikeActive));
    if (!r3) goto label_0x3e54d8;
    r4 = hook_or_fn_0x45ed8c(r3, 0, arg2, arg3);
    if (!r4) goto label_0x3e5454;
    r5 = DYMsg(r1, @selector(setInGradientTransition:), 0);
    goto label_0x3e54d8;
    r6 = DYMsg(*(arg0 + 0x28), @selector(bounds));
    r7 = hook_or_fn_0x41b9b8(0, 1, 0, arg3);
    r8 = DYMsg(r1, @selector(setInGradientTransition:), 0);
    if (!r7) goto label_0x3e54d4;
    r9 = DYMsg(r1, @selector(setReplacement:), r7);
    r10 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), *(arg0 + 0x28), 0x500002, &local_0x0, 0, v6);
    return *(arg0 + 0x20);

label_0x3e5454: ;
label_0x3e54d4: ;
label_0x3e54d8: ;
label_0x3e54dc: ;
    return (DYVal)DYVal();
}

// [0x3e54ec..0x3e54f4]
DYVal hook_or_fn_0x3e54ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setImage:), arg2);
}

// [0x3e54f4..0x3e551c]
DYVal hook_or_fn_0x3e54f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (arg0[0x20][0x10])(arg0[0x20], 1, arg2, arg3);
    return arg0[0x20];
    r1 = DYCallSDK(objc_begin_catch, arg0[0x20], 1, arg2, arg3);
    return DYCallSDK(objc_end_catch, r1, 1, arg2, arg3);
}

// [0x3e551c..0x3e5554]
DYVal hook_or_fn_0x3e551c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x30)) goto label_0x3e554c;
    r1 = DYMsg(*(arg0 + 0x30), @selector(_onSafeTouchUpInside:withEvent:), arg2, arg3);
    return *(arg0 + 0x30);

label_0x3e554c: ;
    return v0;
}

// [0x3e5554..0x3e558c]
DYVal hook_or_fn_0x3e5554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x30)) goto label_0x3e5584;
    r1 = DYMsg(*(arg0 + 0x30), @selector(_onSafeTouchUpInside:withEvent:), arg2, arg3);
    return *(arg0 + 0x30);

label_0x3e5584: ;
    return v0;
}

// [0x3e558c..0x3e55c4]
DYVal hook_or_fn_0x3e558c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x3e55bc;
    r1 = DYMsg(*(arg0 + 0x20), @selector(_onTouchUpInside));
    return *(arg0 + 0x20);

label_0x3e55bc: ;
    return v0;
}

// [0x3e55c4..0x3e55fc]
DYVal hook_or_fn_0x3e55c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x3e55f4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(_onTouchUpInside));
    return *(arg0 + 0x20);

label_0x3e55f4: ;
    return v0;
}

// [0x3e55fc..0x3e5ab4] // Refs: AWERouter, AWESearchViewController, UIApplication, UINavigationController
DYVal hook_or_fn_0x3e55fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    g_data_0x890268 = 0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (!r3) goto label_0x3e5754;

label_0x3e5660: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3e5670;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x3e5670: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x3e573c;
    r7 = DYMsg(v8[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r8) goto label_0x3e5738;

label_0x3e56b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e56c0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x3e56c0: ;
    r10 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r10) goto label_0x3e56dc;
    r11 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 == d8) goto label_0x3e5720;

label_0x3e56dc: ;
    if (0) goto label_0x3e5704;
    r12 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x3e56f4;
    r13 = DYMsg(v8[0], @selector(isHidden));
    if (!(r13 & 1)) goto label_0x3e56fc;

label_0x3e56f4: ;
    goto label_0x3e5704;
    if ((0 + 1) < r8) goto label_0x3e56b4;
    r14 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r14) goto label_0x3e56b0;
    goto label_0x3e572c;
    if (v8[0]) goto label_0x3e5758;
    goto label_0x3e573c;
    if ((0 + 1) < r3) goto label_0x3e5664;
    r15 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (r15) goto label_0x3e5660;

label_0x3e5754: ;
    r16 = DYMsg(0, @selector(rootViewController));

label_0x3e5770: ;
    r17 = DYMsg(r16, @selector(presentedViewController));
    if (!r17) goto label_0x3e57a4;
    r18 = DYMsg(r16, @selector(presentedViewController));
    goto label_0x3e5770;

label_0x3e57a4: ;
    r19 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x3e57d0;
    r21 = DYMsg(r18, @selector(selectedViewController));

label_0x3e57d0: ;
    r22 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x3e57f0;
    goto label_0x3e5804;

label_0x3e57f0: ;
    r24 = DYMsg(r21, @selector(navigationController));
    r25 = hook_or_fn_0x3e5ab4(r24);
    if ((r25 & 1)) goto label_0x3e5a98;
    r26 = DYMsg(r24, @selector(viewControllers));
    r27 = DYMsg(r26, @selector(count));
    if ((*DYVal(0x88f6a0))) goto label_0x3e586c;
    if (!(*DYVal(0x88f6a8))) goto label_0x3e586c;
    r28 = hook_or_fn_0x3d0128((*DYVal(0x88f6a8)), @"AWEHPDiscoverFeedEntranceView", 0);
    goto label_0x3e58fc;

label_0x3e586c: ;
    if (v8) goto label_0x3e58fc;
    r29 = DYMsg(g_data_0x88f680, @selector(allObjects));
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (!r30) goto label_0x3e58ec;

label_0x3e58a8: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e58b8;
    r31 = DYCallSDK(objc_enumerationMutation, r29);

label_0x3e58b8: ;
    r32 = hook_or_fn_0x3d0128(v8[0], @"AWEHPDiscoverFeedEntranceView", 0);
    if (r32) goto label_0x3e58f4;
    if ((0 + 1) < r30) goto label_0x3e58ac;
    r33 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (r33) goto label_0x3e58a8;

label_0x3e58ec: ;
    goto label_0x3e58f8;

label_0x3e58f4: ;

label_0x3e58fc: ;
    if (!((v0 == 0) ? (*DYVal(0x88f6a8)) : v0)) goto label_0x3e5954;
    r34 = DYMsg(((v0 == 0) ? (*DYVal(0x88f6a8)) : v0), @selector(window));
    if (!r34) goto label_0x3e5954;
    r35 = hook_or_fn_0x3d3e80(((v0 == 0) ? (*DYVal(0x88f6a8)) : v0));
    r36 = hook_or_fn_0x3e5ab4(r24);
    if ((r36 & 1)) goto label_0x3e5a8c;
    r37 = DYMsg(r24, @selector(viewControllers));
    r38 = DYMsg(r37, @selector(count));
    if (r38 > r27) goto label_0x3e5a8c;

label_0x3e5954: ;
    r39 = hook_or_fn_0x3e5ab4(r24);
    if ((r39 & 1)) goto label_0x3e5a84;
    r40 = DYMsg(r24, @selector(viewControllers));
    r41 = DYMsg(r40, @selector(count));
    r42 = DYCallSDK(NSSelectorFromString, @"transferToURLString:");
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x3e5a38;
    r43 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWERouter"), r42);
    if (!(r43 & 1)) goto label_0x3e5a38;
    r44 = DYMsg(@[@"aweme://search?enter_from=homepage_hot&enter_method=click_search_icon", @"aweme://search"], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xf0), 16);
    if (!r44) goto label_0x3e5a38;

label_0x3e59bc: ;

label_0x3e59c0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3e59d8;
    r45 = DYCallSDK(objc_enumerationMutation, @[@"aweme://search?enter_from=homepage_hot&enter_method=click_search_icon", @"aweme://search"]);

label_0x3e59d8: ;
    r46 = DYMsg(DYCallSDK(NSClassFromString, @"AWERouter"), r42, v8[0]);
    r47 = hook_or_fn_0x3e5ab4(r24, r42, v8[0]);
    if ((r47 & 1)) goto label_0x3e5a84;
    r48 = DYMsg(r24, @selector(viewControllers));
    r49 = DYMsg(r48, @selector(count));
    if (r49 > r41) goto label_0x3e5a84;
    if ((0 + 1) < r44) goto label_0x3e59c0;
    r50 = DYMsg(@[@"aweme://search?enter_from=homepage_hot&enter_method=click_search_icon", @"aweme://search"], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xf0), 16);
    if (r50) goto label_0x3e59bc;
    if (!r24) goto label_0x3e5a84;
    if (!DYCallSDK(NSClassFromString, @"AWESearchViewController")) goto label_0x3e5a84;
    r51 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWESearchViewController"), @selector(alloc)), @selector(init));
    r52 = DYCallSDK(NSSelectorFromString, @"configWithRouterParamDict:", r42, &local_0x150, (v29 - 0xf0));
    r53 = DYCallSDK(objc_opt_respondsToSelector, r51, r52, &local_0x150, (v29 - 0xf0));
    if (!(r53 & 1)) goto label_0x3e5a70;
    r54 = DYMsg(r51, r52, @{@"enter_from": @"homepage_hot", @"enter_method": @"click_search_icon"});
    r55 = DYMsg(r51, @selector(setHidesBottomBarWhenPushed:), 1);
    r56 = DYMsg(r24, @selector(pushViewController:animated:), r51, 1);
    if (stack_chk_guard != r41) goto label_0x3e5ab0;
    return r24;

label_0x3e5ab0: ;

label_0x3e5664: ;
label_0x3e56b4: ;
label_0x3e56fc: ;
label_0x3e5704: ;
label_0x3e5720: ;
label_0x3e572c: ;
label_0x3e5738: ;
label_0x3e573c: ;
label_0x3e5758: ;
label_0x3e5804: ;
label_0x3e58ac: ;
label_0x3e58f8: ;
label_0x3e5a38: ;
label_0x3e5a70: ;
label_0x3e5a84: ;
label_0x3e5a8c: ;
label_0x3e5a98: ;
    return (DYVal)DYVal();
}

// [0x3e5ab4..0x3e5b24] // Refs: AWESearchViewController
DYVal hook_or_fn_0x3e5ab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!DYCallSDK(NSClassFromString, @"AWESearchViewController")) goto label_0x3e5b14;
    r1 = DYMsg(arg0, @selector(topViewController));
    if (!r1) goto label_0x3e5b0c;
    r2 = DYMsg(arg0, @selector(topViewController));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(NSClassFromString, @"AWESearchViewController"), arg2, arg3);
    goto label_0x3e5b10;

label_0x3e5b0c: ;
    return arg0;

label_0x3e5b10: ;
label_0x3e5b14: ;
    return (DYVal)DYVal();
}

// [0x3e5b24..0x3e5d78] // Refs: AWEFeedVideoButton, UIView
DYVal hook_or_fn_0x3e5b24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x30, local_0x8;
    DYVal v3, v30;
    if (!arg0) goto label_0x3e5d6c;
    if (g_data_0x88f978) goto label_0x3e5b5c;
    g_data_0x88f978 = DYCallSDK(objc_getClass, "AWEFeedVideoButton");
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), v30, arg3);
    if (!(r1 & 1)) goto label_0x3e5d6c;
    r2 = DYMsg(arg0, @selector(buttonImageView));
    if (!r2) goto label_0x3e5d64;
    r3 = DYMsg(r2, @selector(setHidden:), 0);
    r4 = DYMsg(r2, @selector(setAlpha:), 1);
    r5 = hook_or_fn_0x3e285c(arg0, 1, 0, arg3);
    if (!(arg1 & 1)) goto label_0x3e5c18;
    r6 = hook_or_fn_0x02c6b4(arg0, 1, 0, arg3);
    if (!r5) goto label_0x3e5c78;
    r7 = DYMsg(r5, @selector(deferLikeFill));
    if ((r7 & 1)) goto label_0x3e5bd8;
    r8 = hook_or_fn_0x421a5c(r6, 1, 0, arg3);
    if (!r8) goto label_0x3e5c78;
    r9 = DYMsg(r5, @selector(setDeferLikeFill:), 1);
    r10 = DYMsg(r2, @selector(bounds));
    r11 = hook_or_fn_0x41b9b8(0, 0, 1, arg3);
    if (!r11) goto label_0x3e5c10;
    r12 = DYMsg(r5, @selector(setReplacement:), r11);
    r13 = DYMsg(r2, @selector(setImage:), r11);

label_0x3e5c10: ;
    goto label_0x3e5d58;

label_0x3e5c18: ;
    if (!r5) goto label_0x3e5cd4;
    r14 = DYMsg(r5, @selector(setLastLikeActive:), 0);
    r15 = DYMsg(r5, @selector(setDeferLikeFill:), 0);
    r16 = DYMsg(r5, @selector(setInGradientTransition:), 0);
    r17 = DYMsg(r5, @selector(likeFadeGen));
    r18 = DYMsg(r5, @selector(setLikeFadeGen:), (r17 + 1));
    r19 = DYMsg(r5, @selector(setLikeGradientPreset:), -1);
    r20 = hook_or_fn_0x02c6b4(arg0, -1);
    r21 = hook_or_fn_0x3cd184(r20, -1);
    if (!r21) goto label_0x3e5c88;
    goto label_0x3e5ca8;

label_0x3e5c78: ;
    r22 = hook_or_fn_0x3e5114(r2, -1);
    goto label_0x3e5d5c;

label_0x3e5c88: ;
    r23 = DYMsg(r5, @selector(boundItemID));
    r24 = DYMsg(((r23 == 0) ? DYVal(@"" ) : DYVal(r23)), @selector(length));
    if (!r24) goto label_0x3e5ccc;
    r25 = hook_or_fn_0x3e2bf0(r24);
    r26 = DYMsg(r25, @selector(removeObjectForKey:), ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));
    r27 = DYMsg(r2, @selector(bounds));
    r28 = hook_or_fn_0x41b9b8(0, 0, ((r23 == 0) ? DYVal(@"" ) : DYVal(r23)));
    if (!r28) goto label_0x3e5d08;
    if (!r5) goto label_0x3e5d00;
    r29 = DYMsg(r5, @selector(setReplacement:), r28);
    r30 = DYMsg(r2, @selector(setImage:), r28);

label_0x3e5d08: ;
    r31 = DYCallSDK(CGAffineTransformMakeScale);
    r32 = DYMsg(r2, @selector(setTransform:), &local_0x30);
    r33 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);

label_0x3e5d58: ;
    return arg0;

label_0x3e5b5c: ;
label_0x3e5bd8: ;
label_0x3e5ca8: ;
label_0x3e5ccc: ;
label_0x3e5cd4: ;
label_0x3e5d00: ;
label_0x3e5d5c: ;
label_0x3e5d64: ;
label_0x3e5d6c: ;
    return (DYVal)DYVal();
}

// [0x3e5d78..0x3e5d94]
DYVal hook_or_fn_0x3e5d78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x3e5d94..0x3e5ed8] // Refs: AWEFeedVideoButton, UIView
DYVal hook_or_fn_0x3e5d94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x30, local_0x8;
    DYVal v30, v5, v6, v7;
    if (!arg0) goto label_0x3e5ecc;
    if (g_data_0x88f978) goto label_0x3e5dc8;
    g_data_0x88f978 = DYCallSDK(objc_getClass, "AWEFeedVideoButton");
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), v30, arg3);
    if (!(r1 & 1)) goto label_0x3e5ecc;
    r2 = DYMsg(arg0, @selector(buttonImageView));
    if (!r2) goto label_0x3e5ec4;
    r3 = hook_or_fn_0x3e2ad0(arg0, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), v30, arg3);
    r4 = DYMsg(r2, @selector(setHidden:), 0);
    r5 = DYMsg(r2, @selector(setAlpha:), 1);
    r6 = hook_or_fn_0x3e285c(arg0, 1, 0, arg3);
    r7 = DYMsg(r2, @selector(bounds));
    r8 = hook_or_fn_0x41b9b8(2, arg1, 0, arg3);
    if (!r8) goto label_0x3e5e48;
    if (!r6) goto label_0x3e5e40;
    r9 = DYMsg(r6, @selector(setReplacement:), r8);
    r10 = DYMsg(r2, @selector(setImage:), r8);

label_0x3e5e48: ;
    if (!arg1) goto label_0x3e5e58;
    goto label_0x3e5e60;

label_0x3e5e58: ;
    r11 = DYCallSDK(CGAffineTransformMakeScale);
    r12 = DYMsg(r2, @selector(setTransform:), &local_0x30);
    r13 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return arg0;

label_0x3e5dc8: ;
label_0x3e5e40: ;
label_0x3e5e60: ;
label_0x3e5ec4: ;
label_0x3e5ecc: ;
    return (DYVal)DYVal();
}

// [0x3e5ed8..0x3e5ef4]
DYVal hook_or_fn_0x3e5ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x3e5ef4..0x3e5f94] // Refs: AWEFeedVideoButton
DYVal hook_or_fn_0x3e5ef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3e5f88;
    if (g_data_0x88f978) goto label_0x3e5f28;
    g_data_0x88f978 = DYCallSDK(objc_getClass, "AWEFeedVideoButton");
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x3e5f88;
    r3 = hook_or_fn_0x02c6b4(arg0, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), arg2, arg3);
    if (!r3) goto label_0x3e5f80;
    r4 = hook_or_fn_0x421a5c(r3, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), arg2, arg3);
    if ((r4 & 1)) goto label_0x3e5f80;
    r5 = hook_or_fn_0x3e285c(arg0, 1, arg2, arg3);
    r6 = hook_or_fn_0x3e4b54(arg0, r5, r3, arg3);

label_0x3e5f88: ;
    return arg0;

label_0x3e5f28: ;
label_0x3e5f80: ;
    return (DYVal)DYVal();
}

// [0x3e5f94..0x3e60f4] // Refs: DIInsRepostRowView
DYVal hook_or_fn_0x3e5f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3e60dc;
    r2 = hook_or_fn_0x3cdc04(r1, arg1, v30, arg3);
    if (!arg1) goto label_0x3e5fd4;
    r3 = DYMsg(r2, @selector(addObject:), arg0);
    goto label_0x3e5fd8;

label_0x3e5fd4: ;
    r4 = DYMsg(v0, @selector(removeObject:), v2);
    r5 = DYMsg(g_data_0x88f690, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r6) goto label_0x3e6080;

label_0x3e600c: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e601c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x3e601c: ;
    r8 = DYMsg(objc_getClass("DIInsRepostRowView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x3e6068;
    r10 = DYMsg(v8[0], @selector(boundItemID));
    r11 = DYMsg(r10, @selector(isEqualToString:), arg0);
    if (!r11) goto label_0x3e6064;
    r12 = DYMsg(v8[0], @selector(applyRepostedState:animated:), arg1, 1);
    if ((0 + 1) < r6) goto label_0x3e6010;
    r13 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r13) goto label_0x3e600c;
    r14 = DYMsg(g_data_0x88f678, @selector(allObjects));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r15) goto label_0x3e60d8;

label_0x3e60a8: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e60b8;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = hook_or_fn_0x3dc4e4((*DYVal(v8))[0]);
    if ((0 + 1) < r15) goto label_0x3e60ac;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r18) goto label_0x3e60a8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3e60f0;
    return arg0;

label_0x3e60f0: ;

label_0x3e5fd8: ;
label_0x3e6010: ;
label_0x3e6064: ;
label_0x3e6068: ;
label_0x3e6080: ;
label_0x3e60ac: ;
label_0x3e60b8: ;
label_0x3e60d8: ;
label_0x3e60dc: ;
    return (DYVal)DYVal();
}

// [0x3e60f4..0x3e6120]
DYVal hook_or_fn_0x3e60f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    return ((d0 - 0) > 0.3);
}

// [0x3e6120..0x3e61b4]
DYVal hook_or_fn_0x3e6120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x3e61a0;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEFeedViewCell");
    if ((r3 & 1)) goto label_0x3e6198;
    r4 = DYMsg(r2, @selector(containsString:), @"FeedCell");
    if (r4) goto label_0x3e6198;
    r5 = DYMsg(arg0, @selector(superview));
    if (!r5) goto label_0x3e61a0;
    goto label_0x3e6154;
    return r5;

label_0x3e6154: ;
label_0x3e6198: ;
label_0x3e61a0: ;
    return (DYVal)DYVal();
}

// [0x3e61b4..0x3e642c] // Refs: DIInsMoreHitView, DIInsMoreRowView
DYVal hook_or_fn_0x3e61b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x3e62f0;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x3e6290;
    r2 = DYMsg(arg0, @selector(locationInView:), r1);
    if (g_data_0x88bec7 == 1) goto label_0x3e6218;
    r3 = DYMsg(g_data_0x88f360, @selector(isHidden));
    if (!(r3 & 1)) goto label_0x3e6314;

label_0x3e6218: ;
    r4 = hook_or_fn_0x3bdcf8();
    if (!r4) goto label_0x3e6290;
    r5 = DYMsg(g_data_0x88f3a0, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (!r6) goto label_0x3e628c;

label_0x3e6244: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e6254;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x3e6254: ;
    r8 = DYMsg(v8[0], @selector(isVisiblyActiveInWindow:), r1);
    if (!r8) goto label_0x3e6274;
    r9 = DYMsg(v8[0], @selector(isWindowPointInHotzone:), r1);
    if ((r9 & 1)) goto label_0x3e6330;
    if ((0 + 1) < r6) goto label_0x3e6248;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (r10) goto label_0x3e6244;

label_0x3e6298: ;
    r11 = hook_or_fn_0x4509b4();
    if (!r11) goto label_0x3e62f4;
    r12 = hook_or_fn_0x45f060(r11);
    if ((r12 & 1)) goto label_0x3e62f4;
    r13 = DYMsg(arg0, @selector(window));
    if (!r13) goto label_0x3e6344;
    r14 = DYMsg(arg0, @selector(view));
    r15 = DYMsg(objc_getClass("DIInsMoreHitView"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x3e634c;
    goto label_0x3e637c;

label_0x3e62f4: ;
    if (stack_chk_guard != v8) goto label_0x3e6428;
    return 0;

label_0x3e6314: ;
    r17 = DYMsg(r14[0x360], @selector(frame));
    r18 = DYCallSDK(CGRectContainsPoint, r17);
    if (!(r18 & 1)) goto label_0x3e6298;
    goto label_0x3e633c;

label_0x3e633c: ;
    goto label_0x3e62f8;

label_0x3e6344: ;
    goto label_0x3e6420;

label_0x3e634c: ;
    r19 = DYMsg(arg0, @selector(view));
    r20 = DYMsg(objc_getClass("DIInsMoreRowView"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x3e6384;

label_0x3e637c: ;
    goto label_0x3e6420;
    r22 = DYMsg(arg0, @selector(locationInView:), r13);
    r23 = DYMsg(g_data_0x88f688, @selector(allObjects));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r24) goto label_0x3e641c;

label_0x3e63b8: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e63c8;
    r25 = DYCallSDK(objc_enumerationMutation, r23);
    r26 = DYMsg(objc_getClass("DIInsMoreRowView"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r26);
    if (!(r27 & 1)) goto label_0x3e63fc;
    r28 = DYMsg((*DYVal(v8))[0], @selector(isVisiblyActiveInWindow:), r13);
    if (!r28) goto label_0x3e63f8;
    r29 = DYMsg((*DYVal(v8))[0], @selector(isWindowPointInHotzone:), r13);
    if ((r29 & 1)) goto label_0x3e6414;
    if ((0 + 1) < r24) goto label_0x3e63bc;
    r30 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r30) goto label_0x3e63b8;
    goto label_0x3e641c;
    goto label_0x3e62f8;

label_0x3e6428: ;

label_0x3e6248: ;
label_0x3e6274: ;
label_0x3e628c: ;
label_0x3e6290: ;
label_0x3e62f0: ;
label_0x3e62f8: ;
label_0x3e6330: ;
label_0x3e6384: ;
label_0x3e63bc: ;
label_0x3e63c8: ;
label_0x3e63f8: ;
label_0x3e63fc: ;
label_0x3e6414: ;
label_0x3e641c: ;
label_0x3e6420: ;
    return (DYVal)DYVal();
}

// [0x3e642c..0x3e651c]
DYVal hook_or_fn_0x3e642c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4590c8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x3e6458;
    r2 = hook_or_fn_0x459084(r1, v30, arg2, arg3);
    if (!r2) goto label_0x3e645c;

label_0x3e6458: ;

label_0x3e645c: ;
    g_data_0x88bedb = 0;
    r3 = DYMsg(g_data_0x88f680, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x3e6504;

label_0x3e6494: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3e64a4;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bedc);
    if (!r6) goto label_0x3e64ec;
    if ((0 & 1)) goto label_0x3e64c8;
    r7 = DYMsg(r6, @selector(setHidden:), 0);

label_0x3e64c8: ;
    if (g_data_0x88bedb != 0) goto label_0x3e64e0;
    r8 = DYMsg(r6, @selector(titlesHidden));
    if (0 == r8) goto label_0x3e64ec;
    r9 = DYMsg(r6, @selector(setTitlesHidden:animated:), 0, 1);
    if ((0 + 1) < r4) goto label_0x3e6498;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x3e6494;
    if (stack_chk_guard != v8) goto label_0x3e6518;
    return r3;

label_0x3e6518: ;

label_0x3e6498: ;
label_0x3e64a4: ;
label_0x3e64e0: ;
label_0x3e64ec: ;
label_0x3e6504: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIHomeUFIButton

@implementation DIHomeUFIButton

// [0x3e651c..0x3e6568]
- (void)setHighlighted:(BOOL)highlighted {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIHomeUFIButton")), @selector(setHighlighted:), highlighted);
    r2 = DYMsg(self, @selector(setAlpha:), 0.7);
    return;
}

@end
