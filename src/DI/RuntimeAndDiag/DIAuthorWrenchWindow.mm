// ============================================================================
//  DIAuthorWrenchWindow.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIAuthorWrenchWindow : UIWindow
//  Layout    : Binary Class @ 0x887118 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 3 methods, 106 helper/hook funcs
//  Pref Keys : DYInsAutoFollowDone_v1, DYInsChatShareReplyInputGlass, DYInsChatShareReplyInputGlassClear, DYInsCommentCopyWithoutName, DYInsCommentRemoveAllTabs, DYInsCommentRemoveAllTopTags, DYInsDanmakuInputGlass, DYInsDanmakuInputGlassClear (+28 more)
//  Class Refs: AWECommentInputViewSwiftImpl.CommentInputContainerView, AWEFeedTemplateAnchorViewV2, AWEOFGUser, AWEProfileDataManager, AWEProfileNavigationContainerView, AWEUserProfileInfoServiceIMP, AWEUserService, DIAuthorWrenchViewController (+22 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x37c30c..0x37c370]
DYVal hook_or_fn_0x37c30c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x37c34c;
    r1 = DYMsg(arg0, @selector(description));
    return ((r1 == 0) ? DYVal(@"" ) : DYVal(r1));
    r2 = DYCallSDK(objc_begin_catch, ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), arg1, arg2, arg3);
    r3 = DYCallSDK(objc_end_catch, r2, arg1, arg2, arg3);
    goto label_0x37c34c;

label_0x37c34c: ;
    return (DYVal)DYVal();
}

// [0x37c370..0x37c420]
DYVal hook_or_fn_0x37c370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    if (!arg0) goto label_0x37c3f8;
    r1 = DYMsg(arg0, @selector(isFirstResponder));
    if (!r1) goto label_0x37c3a0;
    goto label_0x37c404;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x37c3f4;

label_0x37c3bc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x37c3cc;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x37c370((*DYVal(v8))[0]);
    if (r5) goto label_0x37c400;
    if ((0 + 1) < r3) goto label_0x37c3c0;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x37c3bc;

label_0x37c3f8: ;
    goto label_0x37c404;
    if (stack_chk_guard != v8) goto label_0x37c41c;
    return v0;

label_0x37c41c: ;

label_0x37c3a0: ;
label_0x37c3c0: ;
label_0x37c3cc: ;
label_0x37c3f4: ;
label_0x37c400: ;
label_0x37c404: ;
    return (DYVal)DYVal();
}

// [0x37c420..0x37c524]
DYVal hook_or_fn_0x37c420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30, w1;
    r1 = DYMsg(arg0[0x20], @selector(appendFormat:), @"----- %@ -----\n");
    if (!arg2) goto label_0x37c470;
    r2 = (arg2[0x10])(arg2, arg1, @"----- %@ -----\n", v30);
    goto label_0x37c474;

label_0x37c470: ;

label_0x37c474: ;
    r3 = DYMsg(0, @selector(length));
    r4 = DYMsg(arg0[0x20], @selector(appendString:), ((r3 == 0) ? @"(空)\n" : 0));
    r5 = DYMsg(arg0[0x20], @selector(hasSuffix:), @"\n");
    if ((r5 & 1)) goto label_0x37c4ac;
    r6 = DYMsg(arg0[0x20], @selector(appendString:), @"\n");

label_0x37c4b0: ;
    r7 = DYMsg(arg0[0x20], @selector(appendString:), @"\n");
    return arg1;
    if (w1 != 1) goto label_0x37c520;
    r8 = DYCallSDK(objc_begin_catch, arg1, @"\n");
    r9 = DYMsg(r8, @selector(reason));
    r10 = DYMsg(arg0[0x20], @selector(appendFormat:), @"(异常: %@)\n");
    r11 = DYCallSDK(objc_end_catch, r8, @"(异常: %@)\n");
    goto label_0x37c4b0;
    r12 = DYCallSDK(objc_end_catch, r11, @"(异常: %@)\n");
    r13 = __Unwind_Resume(r11, @"(异常: %@)\n");

label_0x37c4ac: ;
label_0x37c520: ;
    return (DYVal)DYVal();
}

// [0x37c524..0x37dfbc] // GlobalBlock struct @ 0x748b18 | Keys: DYInsMessageDailyMode, DYInsMessageFriendAvatarMode, DYInsMessageInteractionMode, DYInsMessagePlusMode | Refs: AWEProfileNavigationContainerView, NSArray, NSMutableArray, NSMutableString
DYVal __global_block_invoke_0x37c524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x270, local_0x2b8, local_0x338, local_0x348, local_0x358, local_0x368, local_0x378, local_0x388;
    DYVal local_0x3b0, local_0x3c0, local_0x3d0, local_0x3e0, local_0x3f0, local_0x400, local_0x410, local_0x420, local_0x430, local_0x440, local_0x450, local_0x4a0;
    DYVal local_0x520, local_0x5a0, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v3, v8;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x388, 2);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x440, 2);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x430, 2);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x420, 2);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x410, 2);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x400, 2);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3f0, 2);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x270, 7);
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r10 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1f0, 16);
    if (!r10) goto label_0x37c7fc;

label_0x37c760: ;

label_0x37c764: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37c774;
    r11 = DYCallSDK(objc_enumerationMutation, r8);

label_0x37c774: ;
    r12 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r13 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r14 = hook_or_fn_0x02c5e4(r13, 0);
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@=%@");
    r16 = DYMsg(r9, @selector(addObject:), r15);
    if ((0 + 1) < r10) goto label_0x37c764;
    r17 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1f0, 16);
    if (r17) goto label_0x37c760;
    r18 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r19 = DYMsg(r9, @selector(componentsJoinedByString:), @" ");
    r20 = DYMsg(r18, @selector(appendFormat:), @"档位：%@\n");
    r21 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r22 = DYMsg(g_data_0x891780, @selector(allObjects));
    r23 = DYMsg(r22, @selector(count));
    r24 = DYMsg(r21, @selector(appendFormat:), @"已见导航栏组件=%lu\n");
    r25 = DYMsg(g_data_0x891780, @selector(allObjects));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x520, (v29 - 0xe0), 16);
    if (!r26) goto label_0x37c970;

label_0x37c8c4: ;

label_0x37c8d0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37c8e0;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x37c8e0: ;
    r28 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(rightFirstBtnComponents));
    if (!(r28 & 1)) goto label_0x37c958;
    r29 = DYMsg(v8[0], @selector(rightFirstBtnComponents));
    r30 = hook_or_fn_0x4ed760(r29, @selector(rightFirstBtnComponents));
    r31 = DYMsg(v8[0], @selector(rightSecondBtnComponents));
    r32 = hook_or_fn_0x4ed760(r31, @selector(rightFirstBtnComponents));
    r33 = DYMsg(r21, @selector(appendFormat:), @"  右一=[%@]\n  右二=[%@]\n");
    if ((0 + 1) < r26) goto label_0x37c8d0;
    r34 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x520, (v29 - 0xe0), 16);
    if (r34) goto label_0x37c8c4;
    r35 = DYMsg(g_data_0x891788, @selector(allObjects));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x4a0, &local_0x5a0, 16);
    if (!r36) goto label_0x37ca9c;

label_0x37c9bc: ;

label_0x37c9c0: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x37c9d0;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x37c9d0: ;
    r38 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf6f);
    r39 = DYMsg(r38, @selector(integerValue));
    if ((r39 - 1) > 3) goto label_0x37ca10;
    r40 = DYMsg(v8[0], @selector(class));
    r41 = DYCallSDK(NSStringFromClass, r40, 0x88bf6f);
    r42 = DYMsg(v8[0], @selector(window));
    r43 = DYMsg(v8[0], @selector(bounds));
    r44 = DYMsg(v8[0], @selector(convertRect:toView:), 0, v3);
    r45 = DYCallSDK(NSStringFromCGRect, r44, 0x88bf6f, 0);
    r46 = hook_or_fn_0x02d268(v8[0], 0x88bf6f, 0);
    r47 = DYMsg(r21, @selector(appendFormat:), @"  %@ %@ 在窗口=%d frame=%@ 淡出=%.2.0f\n");
    if ((0 + 1) < r36) goto label_0x37c9c0;
    r48 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x4a0, &local_0x5a0, 16);
    if (r48) goto label_0x37c9bc;
    r49 = DYMsg(r18, @selector(appendString:), r21);
    r50 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r51 = DYMsg(g_data_0x8916d8, @selector(allObjects));
    r52 = DYMsg(r51, @selector(count));
    r53 = hook_or_fn_0x4ecc58(r52, 0x88bf6f, r21, &local_0x5a0);
    r54 = DYMsg(r50, @selector(appendFormat:), @"已见头像行=%lu 整行移除=%d\n");
    r55 = DYMsg(g_data_0x8916d8, @selector(allObjects));
    r56 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x450, (v29 - 0xe0), 16);
    if (!r56) goto label_0x37cdc8;

label_0x37cb4c: ;

label_0x37cb70: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37cb80;
    r57 = DYCallSDK(objc_enumerationMutation, r55);

label_0x37cb80: ;
    r58 = DYMsg(v8[0], @selector(window));
    r59 = DYMsg(v8[0], @selector(isHidden));
    r60 = DYMsg(v8[0], @selector(bounds));
    r61 = DYMsg(v8[0], @selector(convertRect:toView:), 0, v3);
    r62 = DYCallSDK(NSStringFromCGRect, r61, 0);
    r63 = DYMsg(r50, @selector(appendFormat:), @"  头像行 在窗口=%d hidden=%d frame=%@\n");
    r64 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(skylightInterface), @"  头像行 在窗口=%d hidden=%d frame=%@\n");
    if (!(r64 & 1)) goto label_0x37cc00;
    r65 = DYMsg(v8[0], @selector(skylightInterface));

label_0x37cc00: ;
    r66 = DYCallSDK(objc_opt_respondsToSelector, r65);
    if (!(r66 & 1)) goto label_0x37cc38;
    r67 = DYMsg(r65, @selector(dataSource));
    r68 = DYMsg(r67, @selector(snapshot));
    goto label_0x37cc3c;

label_0x37cc38: ;

label_0x37cc3c: ;
    r69 = DYCallSDK(objc_opt_respondsToSelector, 0);
    if (!(r69 & 1)) goto label_0x37cda4;
    r70 = DYMsg(0, @selector(sectionIdentifiers));
    r71 = DYMsg(r70, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x5a0, 16);
    if (!r71) goto label_0x37cd8c;

label_0x37cc80: ;

label_0x37cc84: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x37cc94;
    r72 = DYCallSDK(objc_enumerationMutation, r70);

label_0x37cc94: ;
    r73 = DYMsg(0, @selector(itemIdentifiersInSectionWithIdentifier:), v8[0]);
    r74 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x520, 16);
    if (!r74) goto label_0x37cd40;

label_0x37ccdc: ;

label_0x37cce0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x37ccf0;
    r75 = DYCallSDK(objc_enumerationMutation, r73);

label_0x37ccf0: ;
    r76 = hook_or_fn_0x4ecba0(v8[0]);
    if (r76 == 2) goto label_0x37cd14;
    if (r76 != 1) goto label_0x37cd1c;
    goto label_0x37cd20;

label_0x37cd14: ;
    goto label_0x37cd20;

label_0x37cd1c: ;
    if ((0 + 1) < r74) goto label_0x37cce0;
    r77 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x520, 16);
    if (r77) goto label_0x37ccdc;
    goto label_0x37cd48;

label_0x37cd40: ;
    r78 = DYMsg(r50, @selector(appendFormat:), @"    分区 %@：业务入口=%lu 好友=%lu 其他=%lu\n");
    if ((0 + 1) < r71) goto label_0x37cc84;
    r79 = DYMsg(r70, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x5a0, 16);
    if (r79) goto label_0x37cc80;
    if ((0 + 1) < (0 + 1)) goto label_0x37cb70;
    r80 = DYMsg(r55, @selector(countByEnumeratingWithState:objects:count:), &local_0x450, (v29 - 0xe0), 16);
    if (r80) goto label_0x37cb4c;
    r81 = DYCallSDK(os_unfair_lock_lock, 0x88bfdc, &local_0x450, (v29 - 0xe0));
    r82 = DYMsg(r81, @selector(allObjects));
    r83 = DYCallSDK(os_unfair_lock_unlock, 0x88bfdc, &local_0x450, (v29 - 0xe0));
    r84 = DYMsg(r82, @selector(count));
    r85 = DYMsg(r50, @selector(appendFormat:), @"官方会话数据源=%lu 已见互动消息会话=%d\n");
    r86 = DYMsg(r82, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x4a0, 16);
    if (!r86) goto label_0x37cee8;

label_0x37ce58: ;

label_0x37ce60: ;
    if ((*DYVal(v8)) == (*((*DYVal(0x8916e8)) != 0))) goto label_0x37ce70;
    r87 = DYCallSDK(objc_enumerationMutation, r82);

label_0x37ce70: ;
    r88 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(chatWithSession:));
    if (!(r88 & 1)) goto label_0x37cea0;
    r89 = DYMsg(v8[0], @selector(chatWithSession:), @"-1003");
    goto label_0x37cea4;

label_0x37cea0: ;
    r90 = DYMsg(v8[0], @selector(class));
    r91 = DYCallSDK(NSStringFromClass, r90);
    r92 = DYMsg(r50, @selector(appendFormat:), @"  %@ 列表含互动消息=%d\n");
    if ((0 + 1) < r86) goto label_0x37ce60;
    r93 = DYMsg(r82, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x4a0, 16);
    if (r93) goto label_0x37ce58;
    r94 = DYMsg(g_data_0x8916e0, @selector(allObjects));
    r95 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2b8, 16);
    if (!r95) goto label_0x37d03c;

label_0x37cf24: ;

label_0x37cf28: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x37cf38;
    r96 = DYCallSDK(objc_enumerationMutation, r94);

label_0x37cf38: ;
    r97 = DYMsg(v8[0], @selector(window));
    if (!r97) goto label_0x37d024;
    r98 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf6e);
    r99 = DYMsg(r98, @selector(integerValue));
    if (r99 > 3) goto label_0x37cfb0;
    return ((0x37cf98 + (DYVal(0x5c236f)[r99] << 2)))(r98, 0x88bf6e);
    goto label_0x37cfb8;
    goto label_0x37cfb8;

label_0x37cfb0: ;
    r100 = DYMsg(v8[0], @selector(class));
    r101 = DYCallSDK(NSStringFromClass, r100);
    r102 = DYMsg(v8[0], @selector(bounds));
    r103 = DYMsg(v8[0], @selector(convertRect:toView:), 0, v3);
    r104 = DYCallSDK(NSStringFromCGRect, r103, 0);
    r105 = hook_or_fn_0x4ecb34(v8[0], 0);
    r106 = hook_or_fn_0x02d268(r105, 0);
    r107 = DYMsg(r50, @selector(appendFormat:), @"  %@ %@ frame=%@ 淡出=%.2.0f\n");
    if ((0 + 1) < r95) goto label_0x37cf28;
    r108 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2b8, 16);
    if (r108) goto label_0x37cf24;
    r109 = DYMsg(r18, @selector(appendString:), r50);
    r110 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x440, 2);
    r111 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x430, 2);
    r112 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x420, 2);
    r113 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x410, 2);
    r114 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x400, 2);
    r115 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3f0, 2);
    r116 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3e0, 2);
    r117 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3d0, 2);
    r118 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3c0, 2);
    r119 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3b0, 2);
    r120 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x450, 10);
    r121 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x378, 2);
    r122 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x368, 2);
    r123 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x358, 2);
    r124 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x348, 2);
    r125 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x338, 2);
    r126 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x388, 5);
    r127 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r128 = DYMsg(r120, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x2b8, 16);
    if (!r128) goto label_0x37d518;

label_0x37d474: ;

label_0x37d478: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37d488;
    r129 = DYCallSDK(objc_enumerationMutation, r120);

label_0x37d488: ;
    r130 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r131 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r132 = hook_or_fn_0x02c5e4(r131, 0);
    r133 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@=%@");
    r134 = DYMsg(r127, @selector(addObject:), r133);
    if ((0 + 1) < r128) goto label_0x37d478;
    r135 = DYMsg(r120, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x2b8, 16);
    if (r135) goto label_0x37d474;
    r136 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r137 = DYMsg(r126, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x1f0, 16);
    if (!r137) goto label_0x37d5d0;

label_0x37d560: ;

label_0x37d564: ;
    if ((*DYVal(r3)) == (*DYVal(r3))) goto label_0x37d574;
    r138 = DYCallSDK(objc_enumerationMutation, r126);

label_0x37d574: ;
    r139 = DYMsg(r2[0], @selector(objectAtIndexedSubscript:), 0);
    r140 = DKPrefBool(r139, 0);
    if (!r140) goto label_0x37d5b4;
    r141 = DYMsg(r2[0], @selector(objectAtIndexedSubscript:), 1);
    r142 = DYMsg(r136, @selector(addObject:), r141);
    if ((0 + 1) < r137) goto label_0x37d564;
    r143 = DYMsg(r126, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x1f0, 16);
    if (r143) goto label_0x37d560;
    r144 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r145 = DYMsg(r127, @selector(componentsJoinedByString:), @" ");
    r146 = DYMsg(r144, @selector(appendFormat:), @"档位：%@\n");
    r147 = DYMsg(r136, @selector(count));
    if (!r147) goto label_0x37d648;
    r148 = DYMsg(r136, @selector(componentsJoinedByString:), @"、");
    goto label_0x37d650;

label_0x37d648: ;

label_0x37d650: ;
    r149 = DYMsg(r144, @selector(appendFormat:), @"移除分页：%@\n");
    if (!r147) goto label_0x37d670;

label_0x37d670: ;
    r150 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r151 = DYMsg(g_data_0x891ec0, @selector(allObjects));
    r152 = DYMsg(r151, @selector(count));
    r153 = DYMsg(r150, @selector(appendFormat:), @"已见顶栏组件=%lu\n");
    r154 = DYMsg(g_data_0x891ec8, @selector(allObjects));
    r155 = DYMsg(r154, @selector(countByEnumeratingWithState:objects:count:), &local_0x5a0, (v29 - 0xe0), 16);
    if (!r155) goto label_0x37d83c;

label_0x37d6f0: ;

label_0x37d6f4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37d704;
    r156 = DYCallSDK(objc_enumerationMutation, r154);

label_0x37d704: ;
    r157 = hook_or_fn_0x5013a4(v8[0]);
    if (r157 > 4) goto label_0x37d75c;
    return ((0x37d738 + (DYVal(0x5c2373)[r157] << 2)))(r157);
    goto label_0x37d764;
    goto label_0x37d764;
    goto label_0x37d764;

label_0x37d75c: ;
    r158 = DYMsg(v8[0], @selector(class));
    r159 = DYCallSDK(NSStringFromClass, r158);
    r160 = DYMsg(v8[0], @selector(superview));
    if (g_data_0x891f48) goto label_0x37d7a4;
    g_data_0x891f48 = DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView");
    r161 = DYCallSDK(objc_opt_isKindOfClass, r160, DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"));
    r162 = DYMsg(v8[0], @selector(window));
    r163 = DYMsg(v8[0], @selector(bounds));
    r164 = DYMsg(v8[0], @selector(convertRect:toView:), 0, v3);
    r165 = DYCallSDK(NSStringFromCGRect, r164, DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"), 0);
    r166 = hook_or_fn_0x02d268(v8[0], DYCallSDK(objc_getClass, "AWEProfileNavigationContainerView"), 0);
    r167 = DYMsg(r150, @selector(appendFormat:), @"  %@ %@ 在顶栏=%d 在窗口=%d frame=%@ 淡出=%.2.0f\n");
    if ((0 + 1) < r155) goto label_0x37d6f4;
    r168 = DYMsg(r154, @selector(countByEnumeratingWithState:objects:count:), &local_0x5a0, (v29 - 0xe0), 16);
    if (r168) goto label_0x37d6f0;
    r169 = DYMsg(r144, @selector(appendString:), r150);
    r170 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r171 = DYMsg(g_data_0x891e00, @selector(allObjects));
    r172 = DYMsg(r171, @selector(count));
    r173 = DYMsg(r170, @selector(appendFormat:), @"已见头像分区=%lu\n");
    r174 = DYMsg(g_data_0x891e08, @selector(allObjects));
    r175 = DYMsg(r174, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, (v29 - 0xe0), 16);
    if (!r175) goto label_0x37d9c8;

label_0x37d8cc: ;

label_0x37d8e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x37d8f0;
    r176 = DYCallSDK(objc_enumerationMutation, r174);

label_0x37d8f0: ;
    r177 = hook_or_fn_0x4ffc54(v8[0]);
    r178 = hook_or_fn_0x4ffcb4(v8[0]);
    r179 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(canShow));
    if (!(r179 & 1)) goto label_0x37d92c;
    r180 = DYMsg(v8[0], @selector(canShow));
    goto label_0x37d930;

label_0x37d92c: ;
    r181 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(p_shouldAddHollowMasks));
    if (!(r181 & 1)) goto label_0x37d948;
    r182 = DYMsg(v8[0], @selector(p_shouldAddHollowMasks));
    goto label_0x37d94c;

label_0x37d948: ;

label_0x37d94c: ;
    r183 = DYMsg(r177, @selector(window));
    r184 = hook_or_fn_0x4ffee4(r177);
    r185 = hook_or_fn_0x02d268(r177);
    r186 = DYMsg(r170, @selector(appendFormat:), @"  头像加号 自己=%d canShow=%d 镂空=%d 按钮在窗口=%d frame=%@ 淡出=%.2.0f\n");
    if ((0 + 1) < r175) goto label_0x37d8e0;
    r187 = DYMsg(r174, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, (v29 - 0xe0), 16);
    if (r187) goto label_0x37d8cc;
    r188 = DYMsg(g_data_0x891e10, @selector(allObjects));
    r189 = DYMsg(r188, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x5a0, 16);
    if (!r189) goto label_0x37db3c;

label_0x37da08: ;

label_0x37da0c: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x37da20;
    r190 = DYCallSDK(objc_enumerationMutation, r188);

label_0x37da20: ;
    r191 = hook_or_fn_0x4ffa6c(v8[0]);
    r192 = DYMsg(r191, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x520, 16);
    if (!r192) goto label_0x37db18;

label_0x37da5c: ;

label_0x37da60: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x37da70;
    r193 = DYCallSDK(objc_enumerationMutation, r191);

label_0x37da70: ;
    r194 = hook_or_fn_0x4ffa18(v8[0]);
    r195 = DYMsg(v8[0], @selector(class));
    r196 = DYCallSDK(NSStringFromClass, r195);
    r197 = DYMsg(v8[0], @selector(isHidden));
    r198 = DYMsg(v8[0], @selector(window));
    r199 = hook_or_fn_0x4ffee4(v8[0]);
    r200 = hook_or_fn_0x02d268(v8[0]);
    r201 = DYMsg(r170, @selector(appendFormat:), @"  昵称行 自己=%d %@ hidden=%d 在窗口=%d frame=%@ 淡出=%.2.0f\n");
    if ((0 + 1) < r192) goto label_0x37da60;
    r202 = DYMsg(r191, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x520, 16);
    if (r202) goto label_0x37da5c;
    if ((r197 + 1) < v8) goto label_0x37da0c;
    r203 = DYMsg(r188, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x5a0, 16);
    if (r203) goto label_0x37da08;
    r204 = DYMsg(g_data_0x891e18, @selector(allObjects));
    r205 = DYMsg(r204, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x4a0, 16);
    if (!r205) goto label_0x37dc4c;

label_0x37db74: ;

label_0x37db78: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x37db88;
    r206 = DYCallSDK(objc_enumerationMutation, r204);

label_0x37db88: ;
    r207 = hook_or_fn_0x4ff8a4(v8[0]);
    r208 = hook_or_fn_0x4ff850(v8[0]);
    if (!r207) goto label_0x37dbc8;
    r209 = DYMsg(r207, @selector(class));
    r210 = DYCallSDK(NSStringFromClass, r209);
    goto label_0x37dbd0;

label_0x37dbc8: ;

label_0x37dbd0: ;
    r211 = DYMsg(r207, @selector(window));
    r212 = hook_or_fn_0x4ffee4(r207);
    r213 = hook_or_fn_0x02d268(r207);
    r214 = DYMsg(r170, @selector(appendFormat:), @"  胶囊行 自己=%d 挂载视图=%@ 在窗口=%d frame=%@ 淡出=%.2.0f\n");
    if (!r207) goto label_0x37dc2c;
    if ((0 + 1) < r205) goto label_0x37db78;
    r215 = DYMsg(r204, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x4a0, 16);
    if (r215) goto label_0x37db74;
    r216 = DYMsg(r144, @selector(appendString:), r170);
    r217 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r218 = DYMsg(g_data_0x891d60, @selector(allObjects));
    r219 = DYMsg(r218, @selector(count));
    r220 = DYMsg(r217, @selector(appendFormat:), @"已见头部 VM=%lu 最近一次分区过滤：%@\n");
    r221 = DYMsg(g_data_0x891d68, @selector(allObjects));
    r222 = DYMsg(r221, @selector(countByEnumeratingWithState:objects:count:), &local_0x5a0, (v29 - 0xe0), 16);
    if (!r222) goto label_0x37ddc8;

label_0x37dcf4: ;

label_0x37dcf8: ;
    if ((*DYVal(v8)) == (*((g_data_0x891d70 == 0) ? DYVal(@"未过滤" ) : DYVal(g_data_0x891d70)))) goto label_0x37dd08;
    r223 = DYCallSDK(objc_enumerationMutation, r221);

label_0x37dd08: ;
    r224 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf8c);
    if (!r224) goto label_0x37ddac;
    r225 = DYMsg(v8[0], @selector(class));
    r226 = DYCallSDK(NSStringFromClass, r225, 0x88bf8c);
    r227 = DYMsg(v8[0], @selector(window));
    r228 = DYMsg(v8[0], @selector(bounds));
    r229 = DYMsg(v8[0], @selector(convertRect:toView:), 0, v3);
    r230 = DYCallSDK(NSStringFromCGRect, r229, 0x88bf8c, 0);
    r231 = DYMsg(v8[0], @selector(contentView));
    r232 = hook_or_fn_0x02d268(r231, 0x88bf8c, 0);
    r233 = DYMsg(r217, @selector(appendFormat:), @"  %@ 在窗口=%d frame=%@ 淡出=%.2.0f\n");
    if ((0 + 1) < r222) goto label_0x37dcf8;
    r234 = DYMsg(r221, @selector(countByEnumeratingWithState:objects:count:), &local_0x5a0, (v29 - 0xe0), 16);
    if (r234) goto label_0x37dcf4;
    r235 = DYMsg(r144, @selector(appendString:), r217);
    r236 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r237 = DYMsg(g_data_0x891e90, @selector(allObjects));
    r238 = DYMsg(r237, @selector(count));
    r239 = DYMsg(r236, @selector(appendFormat:), @"已见分页编排=%lu 最近一次过滤：%@\n");
    r240 = DYMsg(g_data_0x891e90, @selector(allObjects));
    r241 = DYMsg(r240, @selector(countByEnumeratingWithState:objects:count:), &local_0x5a0, (v29 - 0xe0), 16);
    if (!r241) goto label_0x37df24;

label_0x37de6c: ;

label_0x37de80: ;
    if ((*DYVal(v8)) == (*((g_data_0x891e98 == 0) ? DYVal(@"未过滤" ) : DYVal(g_data_0x891e98)))) goto label_0x37de90;
    r242 = DYCallSDK(objc_enumerationMutation, r240);

label_0x37de90: ;
    r243 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(tabHelper));
    if (!(r243 & 1)) goto label_0x37deb8;
    r244 = DYMsg(v8[0], @selector(tabHelper));
    goto label_0x37debc;

label_0x37deb8: ;

label_0x37debc: ;
    r245 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(tabArray));
    if (!(r245 & 1)) goto label_0x37dee0;
    r246 = DYMsg(0, @selector(tabArray));
    goto label_0x37dee4;

label_0x37dee0: ;

label_0x37dee4: ;
    r247 = hook_or_fn_0x500cbc(0);
    r248 = DYMsg(r236, @selector(appendFormat:), @"  当前分页类型=[%@]\n");
    if ((0 + 1) < r241) goto label_0x37de80;
    r249 = DYMsg(r240, @selector(countByEnumeratingWithState:objects:count:), &local_0x5a0, (v29 - 0xe0), 16);
    if (r249) goto label_0x37de6c;

label_0x37df24: ;
    r250 = DYMsg(r144, @selector(appendString:), r236);
    r251 = DYMsg(r144, @selector(appendString:), @"");
    r252 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@\n%@");
    if (stack_chk_guard != ((r144 == 0) ? DYVal(@"" ) : DYVal(r144))) goto label_0x37dfb8;
    return r252;

label_0x37dfb8: ;

label_0x37c7fc: ;
label_0x37c958: ;
label_0x37c970: ;
label_0x37ca10: ;
label_0x37ca9c: ;
label_0x37cd20: ;
label_0x37cd48: ;
label_0x37cd8c: ;
label_0x37cda4: ;
label_0x37cdc8: ;
label_0x37cea4: ;
label_0x37cee8: ;
label_0x37cfb8: ;
label_0x37d024: ;
label_0x37d03c: ;
label_0x37d518: ;
label_0x37d5b4: ;
label_0x37d5d0: ;
label_0x37d764: ;
label_0x37d7a4: ;
label_0x37d83c: ;
label_0x37d930: ;
label_0x37d9c8: ;
label_0x37db18: ;
label_0x37db3c: ;
label_0x37dc2c: ;
label_0x37dc4c: ;
label_0x37ddac: ;
label_0x37ddc8: ;
    return (DYVal)DYVal();
}

// [0x37dfbc..0x37e4cc] // GlobalBlock struct @ 0x748af8 | Keys: DYInsEnableDanmakuColor | Refs: NSMutableString, NSThread
DYVal __global_block_invoke_0x37dfbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x130, local_0x170, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x37e12c;
    r2 = hook_or_fn_0x02a9ec(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r4 = DKPrefBool(@"DYInsEnableDanmakuColor", arg1, arg2, arg3);
    r5 = DYMsg(@[@"固定颜色", @"随机纯色", @"随机渐变", @"固定彩虹", @"自定义渐变", @"旋转彩虹"], @selector(objectAtIndexedSubscript:), r2);
    r6 = hook_or_fn_0x2ab624(r5, arg1, r2, arg3);
    r7 = hook_or_fn_0x2ab680(r6, arg1, r2, arg3);
    r8 = hook_or_fn_0x2ac460(r7, arg1, r2, arg3);
    r9 = DYMsg(r3, @selector(appendFormat:), @"开关=%d 模式=%@ 固定色=%@ 渐变=%@ 原生不透明度=%.3.0f 配色序号=%lu\n");
    r10 = hook_or_fn_0x2abf74(@[@"固定颜色", @"随机纯色", @"随机渐变", @"固定彩虹", @"自定义渐变", @"旋转彩虹"], arg1, @"开关=%d 模式=%@ 固定色=%@ 渐变=%@ 原生不透明度=%.3.0f 配色序号=%lu\n", arg3);
    r11 = DYMsg(r10, @selector(allObjects));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (!r12) goto label_0x37e13c;

label_0x37e0c8: ;

label_0x37e0cc: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88e648))) goto label_0x37e0dc;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x37e0dc: ;
    r14 = DYMsg(v8[0], @selector(contentLabel));
    r15 = hook_or_fn_0x2ab300(r14);
    r16 = DYMsg(r15, @selector(applied));
    if ((0 + 1) < r12) goto label_0x37e0cc;
    r17 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (r17) goto label_0x37e0c8;
    goto label_0x37e140;

label_0x37e12c: ;
    goto label_0x37e4b0;

label_0x37e13c: ;
    r18 = DYMsg(r11, @selector(count));
    r19 = DYMsg(@"（非主线程，未采集）\n", @selector(appendFormat:), @"已登记条目=%lu 已着色=%lu\n");
    r20 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x170, 16);
    if (!r20) goto label_0x37e4a8;

label_0x37e184: ;

label_0x37e188: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x37e198;
    r21 = DYCallSDK(objc_enumerationMutation, r11);

label_0x37e198: ;
    if (0 > 11) goto label_0x37e4a8;
    r22 = DYMsg(v8[0], @selector(contentLabel));
    r23 = hook_or_fn_0x2ab300(r22);
    r24 = DYMsg(r22, @selector(attributedText));
    r25 = DYMsg(r24, @selector(string));
    if (!r25) goto label_0x37e1fc;
    goto label_0x37e224;

label_0x37e1fc: ;
    r26 = DYMsg(r22, @selector(text));
    r27 = DYMsg(((r26 == 0) ? DYVal(@"" ) : DYVal(r26)), @selector(length));
    if (r27 < 17) goto label_0x37e27c;
    r28 = DYMsg(((r26 == 0) ? DYVal(@"" ) : DYVal(r26)), @selector(substringToIndex:), 16);
    r29 = DYMsg(r28, @selector(stringByAppendingString:), @"…");
    goto label_0x37e280;

label_0x37e27c: ;

label_0x37e280: ;
    r30 = hook_or_fn_0x2ab30c(v8[0]);
    r31 = DYMsg(r30, @selector(diggImageView));
    r32 = DYCallSDK(objc_getAssociatedObject, r31, 0x88be69);
    r33 = DYMsg(v8[0], @selector(class));
    r34 = DYCallSDK(NSStringFromClass, r33, 0x88be69);
    r35 = DYMsg(v8[0], @selector(window));
    r36 = DYMsg(v8[0], @selector(alpha));
    r37 = DYMsg(r23, @selector(applied));
    r38 = DYMsg(r23, @selector(configuration));
    r39 = DYMsg(r23, @selector(nativeStrokeWidth));
    r40 = DYMsg(r30, @selector(diggNumLabel));
    r41 = DYMsg(r40, @selector(text));
    r42 = DYMsg(r30, @selector(diggNumLabel));
    r43 = hook_or_fn_0x2ab300(r42, 0x88be69);
    r44 = DYMsg(r43, @selector(applied));
    r45 = DYMsg(r32, @selector(appliedImage));
    if (!r45) goto label_0x37e3fc;
    r46 = DYMsg(r30, @selector(diggImageView));
    r47 = DYMsg(r46, @selector(image));
    r48 = DYMsg(r32, @selector(appliedImage));
    goto label_0x37e400;

label_0x37e3fc: ;

label_0x37e400: ;
    r49 = DYMsg(@"（非主线程，未采集）\n", @selector(appendFormat:), @"  %@ window=%d alpha=%.3.0f 着色=%d 方案=%@ 原生描边=%.1.0f 文字=%@ 点赞=%@ 数字着色=%d 爱心着色=%d\n");
    if (!r45) goto label_0x37e448;
    if ((r40 + 1) < r20) goto label_0x37e188;
    r50 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x170, 16);
    if (r50) goto label_0x37e184;
    if (stack_chk_guard != r20) goto label_0x37e4c8;
    return @"（非主线程，未采集）\n";

label_0x37e4c8: ;

label_0x37e140: ;
label_0x37e224: ;
label_0x37e448: ;
label_0x37e4a8: ;
label_0x37e4b0: ;
    return (DYVal)DYVal();
}

// [0x37e4cc..0x37ef38] // GlobalBlock struct @ 0x748ad8 | Keys: DYInsPlaybackBottomBarTransparent | Refs: AWEFeedTemplateAnchorViewV2, NSMutableArray, NSMutableString, NSString
DYVal __global_block_invoke_0x37e4cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x260, local_0x2e0, local_0x90, local_0xb8, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(dictionaryRepresentation));
    r5 = DYMsg(r4, @selector(allKeys));
    r6 = DYMsg(r5, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x260, 16);
    if (!r7) goto label_0x37e684;

label_0x37e5b0: ;

label_0x37e5b4: ;
    if ((*DYVal(v8)) == @selector(cardActionDisabled)) goto label_0x37e5c4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x37e5c4: ;
    r9 = DYMsg(v8[0], @selector(hasPrefix:), @"DYKillerPlayback");
    if (!r9) goto label_0x37e668;
    r10 = DYMsg(v8[0], @selector(hasSuffix:), @"Mode");
    if (!r10) goto label_0x37e668;
    r11 = hook_or_fn_0x02c5e4(v8[0], @"Mode");
    if (!r11) goto label_0x37e668;
    r12 = hook_or_fn_0x4fbb2c(v8[0], @"Mode");
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@=%@");
    r14 = DYMsg(r2, @selector(addObject:), r13);
    if ((0 + 1) < r7) goto label_0x37e5b4;
    r15 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x260, 16);
    if (r15) goto label_0x37e5b0;
    r16 = DYMsg(objc_getClass("NSMutableString"), @selector(string));

label_0x37e6ac: ;
    if (0 == 2) goto label_0x37e964;
    r17 = hook_or_fn_0x4f82d0(0);
    r18 = hook_or_fn_0x4f810c(0);
    r19 = hook_or_fn_0x02c5e4(r18);
    r20 = DYMsg((0x891d38 + (0 << 3))[0x2d0], @selector(count));
    r21 = DYMsg(r16, @selector(appendFormat:), @"%@：统一档位=%ld 目录=%lu\n");
    r22 = hook_or_fn_0x4f8860(0, @"%@：统一档位=%ld 目录=%lu\n");
    r23 = DYMsg((0x891d38 + (0 << 3))[0x2d0], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0xf0), 16);
    if (!r23) goto label_0x37e8a0;

label_0x37e754: ;

label_0x37e758: ;
    if ((*DYVal(v8)) == g_data_0x891d38) goto label_0x37e768;
    r24 = DYCallSDK(objc_enumerationMutation, (0x891d38 + (0 << 3))[0x2d0]);

label_0x37e768: ;
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r26 = hook_or_fn_0x4f8aa8(v8[0], @"id");
    r27 = DYMsg(r22, @selector(count));
    if (r26 >= r27) goto label_0x37e7cc;
    r28 = DYMsg(r22, @selector(objectAtIndexedSubscript:), r26);
    r29 = DYMsg(r28, @selector(objectForKeyedSubscript:), @"title");
    r30 = DYMsg(objc_getClass("NSString"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r29, r30, @"title");
    if (!(r31 & 1)) goto label_0x37e7e0;
    r32 = DYMsg(r29, @selector(length));
    if (r32) goto label_0x37e7ec;
    r33 = hook_or_fn_0x4f8c50(0, v8[0], @"title");
    r34 = hook_or_fn_0x4f81fc(0, r25, @"title");
    r35 = hook_or_fn_0x02c5e4(r34, r25, @"title");
    r36 = hook_or_fn_0x4f8b9c(0, r25, @"title");
    r37 = DYMsg(r16, @selector(appendFormat:), @"  [%@] %@ %@ 档位=%ld%@\n");
    if ((0 + 1) < r23) goto label_0x37e758;
    r38 = DYMsg((0x891d38 + (0 << 3))[0x2d0], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0xf0), 16);
    if (r38) goto label_0x37e754;
    r39 = DYMsg((0x891d38 + (0 << 3))[0x2f0], @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x2e0, 16);
    if (!r39) goto label_0x37e954;

label_0x37e8d8: ;

label_0x37e8dc: ;
    if ((*DYVal(v8)) == (*(0x891d38 + (0 << 3)))) goto label_0x37e8ec;
    r40 = DYCallSDK(objc_enumerationMutation, (0x891d38 + (0 << 3))[0x2f0]);

label_0x37e8ec: ;
    r41 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r42 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"reason");
    r43 = DYMsg(r16, @selector(appendFormat:), @"  未入列 %@：%@\n");
    if ((0 + 1) < r39) goto label_0x37e8dc;
    r44 = DYMsg((0x891d38 + (0 << 3))[0x2f0], @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x2e0, 16);
    if (r44) goto label_0x37e8d8;
    goto label_0x37e6ac;

label_0x37e964: ;
    r45 = DYMsg(r1, @selector(appendString:), r16);
    r46 = DYMsg(r2, @selector(count));
    if (!r46) goto label_0x37e9a4;
    r47 = DYMsg(r2, @selector(componentsJoinedByString:), @" ");
    goto label_0x37e9ac;

label_0x37e9a4: ;

label_0x37e9ac: ;
    r48 = DYMsg(r1, @selector(appendFormat:), @"非默认存值：%@\n");
    if (!r46) goto label_0x37e9c4;
    r49 = DYMsg(g_data_0x891bc0, @selector(allObjects));
    r50 = DYMsg(r49, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, (v29 - 0xf0), 16);
    if (!r50) goto label_0x37ea6c;

label_0x37e9fc: ;

label_0x37ea00: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x37ea10;
    r51 = DYCallSDK(objc_enumerationMutation, r49);

label_0x37ea10: ;
    r52 = DYMsg(v8[0], @selector(frame));
    r53 = DYCallSDK(NSStringFromCGRect, r52);
    r54 = DYMsg(v8[0], @selector(isHidden));
    r55 = hook_or_fn_0x02d268(v8[0]);
    r56 = DYMsg(r1, @selector(appendFormat:), @"全屏观看入口 frame=%@ hidden=%d 淡出=%.2.0f\n");
    if ((0 + 1) < r50) goto label_0x37ea00;
    r57 = DYMsg(r49, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, (v29 - 0xf0), 16);
    if (r57) goto label_0x37e9fc;
    r58 = DYMsg(g_data_0x891bb8, @selector(allObjects));
    r59 = DYMsg(r58, @selector(count));
    r60 = DYMsg(r1, @selector(appendFormat:), @"已见元素栈=%lu\n");
    r61 = DYMsg(g_data_0x891bb8, @selector(allObjects));
    r62 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2e0, 16);
    if (!r62) goto label_0x37ef10;

label_0x37ead8: ;

label_0x37eadc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x37eaec;
    r63 = DYCallSDK(objc_enumerationMutation, r61);

label_0x37eaec: ;
    r64 = DYMsg(v8[0], @selector(window));
    if (!r64) goto label_0x37eef0;
    r65 = DYMsg(v8[0], @selector(frame));
    r66 = DYCallSDK(NSStringFromCGRect, r65);
    r67 = DYMsg(v8[0], @selector(accessibilityLabel));
    r68 = DYMsg(r1, @selector(appendFormat:), @"  栈 frame=%@ a11y=%@\n");
    r69 = DYMsg(v8[0], @selector(arrangedSubviews));
    r70 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e0, 16);
    if (!r70) goto label_0x37eee4;

label_0x37eb88: ;

label_0x37eb8c: ;
    if ((*DYVal(v8)) == (*((r67 == 0) ? DYVal(@"" ) : DYVal(r67)))) goto label_0x37eb9c;
    r71 = DYCallSDK(objc_enumerationMutation, r69);

label_0x37eb9c: ;
    r72 = hook_or_fn_0x4fd0c8(v8[0]);
    r73 = hook_or_fn_0x4fd4dc(v8[0]);
    if (!r73) goto label_0x37ebe4;
    r74 = hook_or_fn_0x4fbb2c(r73);
    goto label_0x37eca0;

label_0x37ebe4: ;
    r75 = hook_or_fn_0x4fdabc(v8[0]);
    if (!(r75 & 1)) goto label_0x37ec84;
    r76 = hook_or_fn_0x4fd288(v8[0], DYCallSDK(NSClassFromString, @"AWEFeedTemplateAnchorViewV2"), 4);
    r77 = hook_or_fn_0x4fd158(r76, @"templateAnchorInfo", 4);
    r78 = hook_or_fn_0x4fd350(r77, @"name", 4);
    r79 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"未登记锚点 %@");
    goto label_0x37eca0;

label_0x37ec84: ;
    r80 = hook_or_fn_0x4fd3c4(v8[0]);

label_0x37eca0: ;
    r81 = DYMsg(((r72 == 0) ? DYVal(v8[0] ) : DYVal(r72)), @selector(class));
    r82 = DYCallSDK(NSStringFromClass, r81);
    if (!((r80 != 0) ? DYVal(@"未登记底部栏目" ) : DYVal(0))) goto label_0x37ed2c;
    r83 = hook_or_fn_0x4fb824(v8[0]);
    r84 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@(%@)");
    goto label_0x37ed34;

label_0x37ed2c: ;
    r85 = DYMsg(v8[0], @selector(isHidden));
    r86 = hook_or_fn_0x4cf260(v8[0]);
    r87 = DYMsg(v8[0], @selector(bounds));
    r88 = DYCallSDK(CGRectGetHeight, r87);
    r89 = DYMsg(r1, @selector(appendFormat:), @"    %@ → %@ hidden=%d 移除=%d 高=%.1.0f\n");
    if (!((r80 != 0) ? DYVal(@"未登记底部栏目" ) : DYVal(0))) goto label_0x37ed78;
    r90 = hook_or_fn_0x4fd3c4(v8[0], @"    %@ → %@ hidden=%d 移除=%d 高=%.1.0f\n");
    if (!r90) goto label_0x37ee54;
    r91 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r92 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r93 = hook_or_fn_0x4fe6e4(v8[0], r91, r92);
    r94 = DKPrefBool(@"DYInsPlaybackBottomBarTransparent", r91, r92);
    r95 = DYMsg(r91, @selector(componentsJoinedByString:), @" ");
    r96 = DYMsg(r92, @selector(componentsJoinedByString:), @" ");
    r97 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"      背景透明=%d 已清底色=[%@] 保留底色=[%@]\n");
    r98 = DYMsg(r1, @selector(appendString:), r97);
    r99 = hook_or_fn_0x4fdb00(r72, &local_0xb8, r97);
    r100 = hook_or_fn_0x4fde50(r72, &local_0x90, r97);
    if ((0 + 1) < r70) goto label_0x37eb8c;
    r101 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e0, 16);
    if (r101) goto label_0x37eb88;

label_0x37eef0: ;
    if ((0 + 1) < r62) goto label_0x37eadc;
    r102 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2e0, 16);
    if (r102) goto label_0x37ead8;
    if (stack_chk_guard != r62) goto label_0x37ef34;
    return r1;

label_0x37ef34: ;

label_0x37e668: ;
label_0x37e684: ;
label_0x37e7cc: ;
label_0x37e7e0: ;
label_0x37e7ec: ;
label_0x37e8a0: ;
label_0x37e954: ;
label_0x37e9c4: ;
label_0x37ea6c: ;
label_0x37ed34: ;
label_0x37ed78: ;
label_0x37ee54: ;
label_0x37eee4: ;
label_0x37ef10: ;
    return (DYVal)DYVal();
}

// [0x37ef38..0x37f334] // GlobalBlock struct @ 0x748ab8 | Keys: DYInsCommentRemoveAllTabs, DYInsCommentRemoveAllTopTags | Refs: NSMutableString, NSString
DYVal __global_block_invoke_0x37ef38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithString:), @"档位：");
    r2 = DKPrefBool(@"DYInsCommentRemoveAllTopTags", arg1, @"档位：", arg3);
    r3 = DKPrefBool(@"DYInsCommentRemoveAllTabs", arg1, @"档位：", arg3);
    r4 = DYMsg(r1, @selector(appendFormat:), @" 全部顶部标签=%@ 全部业务分页=%@");
    r5 = hook_or_fn_0x22c734(r4, arg1, @" 全部顶部标签=%@ 全部业务分页=%@", arg3);
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r6) goto label_0x37f054;

label_0x37efd8: ;
    if ((*DYVal(v8)) == (*((r3 != 0) ? DYVal(@"移除" ) : DYVal(@"按单项")))) goto label_0x37efe8;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 1);
    r9 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r10 = hook_or_fn_0x02c5e4(r9, 0);
    r11 = hook_or_fn_0x22f530(r10, 0);
    r12 = DYMsg(r1, @selector(appendFormat:), @" %@=%@");
    if ((0 + 1) < r6) goto label_0x37efdc;
    r13 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r13) goto label_0x37efd8;
    r14 = DYMsg(r1, @selector(appendFormat:), @"\nHook：%@\n");
    r15 = DYMsg((*DYVal(0x88e2c0)), @selector(cell));
    if (!r15) goto label_0x37f1a4;
    r16 = DYMsg((*DYVal(0x88e2c0)), @selector(regions));
    r17 = DYMsg(r16, @selector(count));
    r18 = DYMsg(r1, @selector(appendFormat:), @"通用业务区域：接管分支=%lu\n");
    r19 = DYMsg((*DYVal(0x88e2c0)), @selector(leaf));
    r20 = DYMsg((*DYVal(0x88e2c0)), @selector(countLabel));
    if (!r19) goto label_0x37f1f8;
    r21 = DYMsg(r19, @selector(class));
    r22 = DYCallSDK(NSStringFromClass, r21, @"通用业务区域：接管分支=%lu\n", &local_0xd0);
    r23 = DYMsg((*DYVal(0x88e2c0)), @selector(key));
    r24 = hook_or_fn_0x22c734(r23, @"通用业务区域：接管分支=%lu\n", &local_0xd0);
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (!r25) goto label_0x37f194;

label_0x37f144: ;
    if ((*DYVal(v8)) == DYVal(objc_getClass("NSString"))) goto label_0x37f154;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x37f154: ;
    r27 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r28 = DYMsg(r27, @selector(isEqualToString:), r23);
    if ((r28 & 1)) goto label_0x37f1b4;
    if ((0 + 1) < r25) goto label_0x37f148;
    r29 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (r29) goto label_0x37f144;
    goto label_0x37f1c8;

label_0x37f1a4: ;
    r30 = DYMsg(r1, @selector(appendString:), @"最近顶部：(本进程未配置评论区顶部)\n");
    goto label_0x37f2f0;
    r31 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r32 = DYMsg(r23, @selector(stringWithFormat:), @"%@(%@)");
    goto label_0x37f200;

label_0x37f1f8: ;

label_0x37f200: ;
    r33 = DYMsg((*DYVal(0x88e2c0)), @selector(mode));
    r34 = hook_or_fn_0x22f530(r33);
    r35 = DYMsg((*DYVal(0x88e2c0)), @selector(collapsed));
    r36 = DYMsg((*DYVal(0x88e2c0)), @selector(retainedHeight));
    r37 = DYMsg((*DYVal(0x88e2c0)), @selector(height));
    r38 = DYMsg(r1, @selector(appendFormat:), @"最近顶部：业务=%@ 档位=%@ 收拢=%@ 单行高=%.1.0f 宿主高=%.1.0f 计数在行内=%@\n");
    if (!v8[0]) goto label_0x37f2bc;
    r39 = DYMsg(v8[0], @selector(isHidden));
    r40 = hook_or_fn_0x22eb6c(v8[0], @"最近顶部：业务=%@ 档位=%@ 收拢=%@ 单行高=%.1.0f 宿主高=%.1.0f 计数在行内=%@\n");
    r41 = DYMsg(v8[0], @selector(isUserInteractionEnabled));
    r42 = hook_or_fn_0x02d268(v8[0], @"最近顶部：业务=%@ 档位=%@ 收拢=%@ 单行高=%.1.0f 宿主高=%.1.0f 计数在行内=%@\n");
    r43 = DYMsg(r1, @selector(appendFormat:), @"业务视图：hidden=%d 宿主请求=%d 可交互=%d 淡出=%.2.0f\n");

label_0x37f2bc: ;
    if (!r20) goto label_0x37f2e8;
    r44 = DYMsg(r20, @selector(frame));
    r45 = DYCallSDK(NSStringFromCGRect, r44);
    r46 = DYMsg(r1, @selector(appendFormat:), @"计数：frame=%@\n");

label_0x37f2f0: ;
    r47 = DYMsg(r1, @selector(appendFormat:), @"守门累计：业务视图 hidden 改写=%lu 计数 frame 校正=%lu 收拢中的计数=%lu 分页过滤=%lu\n");
    if (stack_chk_guard != g_data_0x88e2e8) goto label_0x37f330;
    return r1;

label_0x37f330: ;

label_0x37efdc: ;
label_0x37efe8: ;
label_0x37f054: ;
label_0x37f148: ;
label_0x37f194: ;
label_0x37f1b4: ;
label_0x37f1c8: ;
label_0x37f2e8: ;
    return (DYVal)DYVal();
}

// [0x37f334..0x37f430] // GlobalBlock struct @ 0x748a98 | Keys: DYInsCommentCopyWithoutName | Refs: NSMutableString, NSString
DYVal __global_block_invoke_0x37f334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r2 = hook_or_fn_0x4d9fc0(r1, 0, @"作品长按菜单", arg3);
    r3 = hook_or_fn_0x4d9fc0(r1, 1, @"评论长按菜单", arg3);
    r4 = hook_or_fn_0x4d9994(r3, 1, @"评论长按菜单", arg3);
    r5 = DYMsg(r1, @selector(appendFormat:), @"作品长按菜单玻璃：%@\n");
    r6 = DKPrefBool(@"DYInsCommentCopyWithoutName", 1, @"作品长按菜单玻璃：%@\n", arg3);
    r7 = DYMsg(r1, @selector(appendFormat:), @"复制评论移除用户名：%@\n");
    r8 = hook_or_fn_0x4d9994(r7, 1, @"复制评论移除用户名：%@\n", arg3);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@\n%@");
    return r9;
}

// [0x37f430..0x37f79c] // GlobalBlock struct @ 0x748a78 | Refs: NSMutableString
DYVal __global_block_invoke_0x37f430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r2 = hook_or_fn_0x45b3a4(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x020708(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x01578c(r3, arg1, arg2, arg3);
    r5 = DYMsg(r1, @selector(appendFormat:), @"玻璃底栏=%@ 视频全屏=%@ → 底部页面沉浸=%@\n");
    r6 = DYMsg(g_data_0x88c500, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0x100), 16);
    if (!r7) goto label_0x37f634;

label_0x37f4e4: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x37f4f4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(isViewLoaded));
    if (!r9) goto label_0x37f518;
    r10 = DYMsg((*DYVal(v8))[0], @selector(view));
    goto label_0x37f51c;

label_0x37f518: ;

label_0x37f51c: ;
    r11 = DYMsg((*DYVal(v8))[0], @selector(mallMainVC));
    if (!r11) goto label_0x37f578;
    r12 = DYMsg((*DYVal(v8))[0], @selector(mallMainVC));
    r13 = DYMsg(r12, @selector(isViewLoaded));
    if (!r13) goto label_0x37f580;
    r14 = DYMsg((*DYVal(v8))[0], @selector(mallMainVC));
    r15 = DYMsg(r14, @selector(view));
    goto label_0x37f584;

label_0x37f578: ;
    goto label_0x37f588;

label_0x37f580: ;
    r16 = hook_or_fn_0x01593c(0, 0);
    r17 = DYMsg((*DYVal(v8))[0], @selector(class));
    r18 = DYCallSDK(NSStringFromClass, r17, 0);
    r19 = DYMsg(0, @selector(frame));
    r20 = DYCallSDK(CGRectGetWidth, r19, 0);
    r21 = DYMsg(0, @selector(frame));
    r22 = DYCallSDK(CGRectGetHeight, r21, 0);
    r23 = DYMsg(0, @selector(frame));
    r24 = DYCallSDK(CGRectGetWidth, r23, 0);
    r25 = DYMsg(0, @selector(frame));
    r26 = DYCallSDK(CGRectGetHeight, r25, 0);
    if (!r16) goto label_0x37f5f0;
    r27 = DYMsg(r16, @selector(constant));
    goto label_0x37f5f4;

label_0x37f5f0: ;

label_0x37f5f4: ;
    r28 = DYMsg(r1, @selector(appendFormat:), @"  商城容器 %@ host=%.0fx%.0.0f mall=%.0fx%.0.0f bottomConstant=%.1.0f\n");
    if ((0 + 1) < r7) goto label_0x37f4e8;
    r29 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0x100), 16);
    if (r29) goto label_0x37f4e4;
    r30 = DYMsg(g_data_0x88c508, @selector(allObjects));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r31) goto label_0x37f74c;

label_0x37f664: ;
    if (@selector(showingFollowedFeedback) == g_data_0x88c000) goto label_0x37f684;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x37f684: ;
    r33 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(awe_baseCollectionView));
    if (!(r33 & 1)) goto label_0x37f6ac;
    r34 = DYMsg(v8[0], @selector(awe_baseCollectionView));
    goto label_0x37f6b0;

label_0x37f6ac: ;

label_0x37f6b0: ;
    r35 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(tabContainerSectionController));
    if (!(r35 & 1)) goto label_0x37f6d4;
    r36 = DYMsg(v8[0], @selector(tabContainerSectionController));
    goto label_0x37f6d8;

label_0x37f6d4: ;

label_0x37f6d8: ;
    r37 = DYMsg(v8[0], @selector(isInUserHomePage));
    r38 = DYMsg(v8[0], @selector(isInLandingPage));
    r39 = DYMsg(v8[0], @selector(heightForSectionController:), 0);
    if (!0) goto label_0x37f70c;
    r40 = DYMsg(0, @selector(contentInset));
    goto label_0x37f710;

label_0x37f70c: ;

label_0x37f710: ;
    r41 = DYMsg(r1, @selector(appendFormat:), @"  主页分页容器 %p inHome=%d landing=%d sectionH=%.1.0f stickBottomInset=%.1.0f\n");
    if ((0 + 1) < r31) goto label_0x37f678;
    r42 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r42) goto label_0x37f664;
    r43 = DYMsg(g_data_0x88c500, @selector(count));
    if (r43) goto label_0x37f780;
    r44 = DYMsg(g_data_0x88c508, @selector(count));
    if (r44) goto label_0x37f780;
    r45 = DYMsg(r1, @selector(appendString:), @"  还没有见到商城页或主页分页容器\n");
    if (stack_chk_guard != 0x88c000) goto label_0x37f798;
    return r1;

label_0x37f798: ;

label_0x37f4e8: ;
label_0x37f4f4: ;
label_0x37f584: ;
label_0x37f588: ;
label_0x37f634: ;
label_0x37f678: ;
label_0x37f74c: ;
label_0x37f780: ;
    return (DYVal)DYVal();
}

// [0x37f79c..0x37f9a8] // GlobalBlock struct @ 0x748a58 | Refs: NSMutableString
DYVal __global_block_invoke_0x37f79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal w1;
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    if (!(*DYVal(0x88c4e8))) goto label_0x37f834;
    r2 = hook_or_fn_0x45b3a4(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x020708(r2, arg1, arg2, arg3);
    r4 = DYMsg((*DYVal(0x88c4e8)), @selector(valueForKey:), @"awe_lightModeProgress");

label_0x37f804: ;
    if (!(r2 & 1)) goto label_0x37f848;
    goto label_0x37f86c;

label_0x37f834: ;
    r5 = DYMsg(r1, @selector(appendString:), @"还没有见到抖音底栏\n");
    goto label_0x37f97c;

label_0x37f848: ;
    r6 = hook_or_fn_0x014ec8();

label_0x37f86c: ;
    r7 = DYMsg(r1, @selector(appendFormat:), @"玻璃底栏=%@ 视频全屏=%@ → 背景=%@  明暗进度=%@\n");

label_0x37f8a4: ;
    if (0 == 32) goto label_0x37f978;
    r8 = hook_or_fn_0x014eec((*DYVal(0x88c4e8)), DYVal(0x7396a8)[0]);
    if (!r8) goto label_0x37f958;
    r9 = DYMsg(r8, @selector(class));
    r10 = DYCallSDK(NSStringFromClass, r9, DYVal(0x7396a8)[0]);
    r11 = DYMsg(r8, @selector(alpha));
    r12 = DYMsg(r8, @selector(isHidden));
    r13 = hook_or_fn_0x02d268(r8, DYVal(0x7396a8)[0]);
    r14 = DYMsg(r8, @selector(backgroundColor));
    r15 = DYMsg(r1, @selector(appendFormat:), @"  %s = %@ alpha=%.2.0f hidden=%d 本模块透明=%@ 背景色=%@\n");
    goto label_0x37f96c;

label_0x37f958: ;
    r16 = DYMsg(r1, @selector(appendFormat:), @"  %s = nil\n");
    goto label_0x37f8a4;
    return r1;
    if (w1 != 1) goto label_0x37f9a4;
    r17 = DYCallSDK(objc_begin_catch, r1, @"  %s = nil\n");
    r18 = DYCallSDK(objc_end_catch, r17, @"  %s = nil\n");
    goto label_0x37f804;

label_0x37f9a4: ;
    r19 = __Unwind_Resume();

label_0x37f96c: ;
label_0x37f978: ;
label_0x37f97c: ;
    return (DYVal)DYVal();
}

// [0x37f9a8..0x37fcb8] // GlobalBlock struct @ 0x748a38 | Keys: DYInsDescriptionScale, DYInsInfoOffset, DYInsNicknameScale | Refs: NSMutableString
DYVal __global_block_invoke_0x37f9a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x100, local_0x140, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r2 = hook_or_fn_0x4d0880(0, 1, arg2, arg3);
    r3 = hook_or_fn_0x0283d4(@"DYInsNicknameScale", 1, arg2, arg3);
    r4 = hook_or_fn_0x4d0880(0, 2, arg2, arg3);
    r5 = hook_or_fn_0x0283d4(@"DYInsDescriptionScale", 2, arg2, arg3);
    r6 = hook_or_fn_0x0283d4(@"DYInsInfoOffset", 2, arg2, arg3);
    r7 = DYMsg(r1, @selector(appendFormat:), @"昵称透明度=%.0.0f%% 缩放=%ld%% · 文案透明度=%.0.0f%% 缩放=%ld%% · 发布信息透明度=接管时独立、原生时沿用文案组 · 上移=%ldpt\n");
    r8 = DYMsg(g_data_0x891268, @selector(allObjects));
    r9 = DYMsg(r8, @selector(count));
    r10 = DYMsg(r1, @selector(appendFormat:), @"可见左侧栈=%lu\n");
    r11 = DYMsg(g_data_0x891268, @selector(allObjects));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0x100), 16);
    if (!r12) goto label_0x37fc98;

label_0x37fa94: ;

label_0x37fa98: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4059000000000000)))) goto label_0x37faa8;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x37faa8: ;
    r14 = DYMsg(v8[0], @selector(class));
    r15 = DYCallSDK(NSStringFromClass, r14);
    r16 = DYMsg(v8[0], @selector(frame));
    r17 = DYCallSDK(NSStringFromCGRect, r16);
    if (!v8[0]) goto label_0x37faf0;
    r18 = DYMsg(v8[0], @selector(transform));
    goto label_0x37fb00;

label_0x37faf0: ;

label_0x37fb00: ;
    r19 = DYMsg(r1, @selector(appendFormat:), @"  %@ frame=%@ transform.ty=%.1.0f\n");
    r20 = DYMsg(v8[0], @selector(arrangedSubviews));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x140, 16);
    if (!r21) goto label_0x37fc78;

label_0x37fb58: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x37fb6c;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x37fb6c: ;
    r23 = hook_or_fn_0x4d0764(v8[0]);
    r24 = hook_or_fn_0x4cf84c(v8[0]);
    if (!v8[0]) goto label_0x37fba0;
    r25 = DYMsg(v8[0], @selector(transform));
    goto label_0x37fbac;

label_0x37fba0: ;

label_0x37fbac: ;
    if (!r24) goto label_0x37fbd8;
    r26 = DYMsg(r24, @selector(class));
    r27 = DYCallSDK(NSStringFromClass, r26);
    goto label_0x37fbdc;

label_0x37fbd8: ;
    r28 = DYMsg(v8[0], @selector(bounds));
    r29 = DYCallSDK(NSStringFromCGSize, r28);
    r30 = DYMsg(v8[0], @selector(isHidden));
    r31 = hook_or_fn_0x4d0c4c(v8[0]);
    r32 = hook_or_fn_0x02d268(v8[0]);
    r33 = DYMsg(r1, @selector(appendFormat:), @"    [%@] %@ bounds=%@ hidden=%d 内容底=%.1.0f 缩放=%.3.0f tx=%.1.0f ty=%.1.0f 淡出=%.2.0f 透明度路径=%@\n");
    if (!r24) goto label_0x37fc58;
    if ((0 + 1) < r21) goto label_0x37fb5c;
    r34 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x140, 16);
    if (r34) goto label_0x37fb58;
    if (((0 + 1) + 1) < ((r23 == 3) ? DYVal(@"文案组" ) : DYVal(@"-"))) goto label_0x37fa98;
    r35 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0x100), 16);
    if (r35) goto label_0x37fa94;
    if (stack_chk_guard != ((r23 == 3) ? DYVal(@"文案组" ) : DYVal(@"-"))) goto label_0x37fcb4;
    return r1;

label_0x37fcb4: ;

label_0x37fb5c: ;
label_0x37fbdc: ;
label_0x37fc58: ;
label_0x37fc78: ;
label_0x37fc98: ;
    return (DYVal)DYVal();
}

// [0x37fcb8..0x37fd1c] // GlobalBlock struct @ 0x7489e8
DYVal __global_block_invoke_0x37fcb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(windowLevel));
    r2 = DYMsg(arg2, @selector(windowLevel));
    if (d8 != d0) goto label_0x37fcf0;
    goto label_0x37fd08;
    r3 = DYMsg(arg1, @selector(windowLevel));
    r4 = DYMsg(arg2, @selector(windowLevel));
    return ((d8 > d0) ? -1 : (0 + 1));

label_0x37fcf0: ;
label_0x37fd08: ;
    return (DYVal)DYVal();
}

// [0x37fd1c..0x37fdac] // Refs: NSString
DYVal hook_or_fn_0x37fd1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x20, local_0x28;
    DYVal v0, v29;
    if (!arg0) goto label_0x37fd78;
    r1 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), (v29 - 0x18), (v29 - 0x20), &local_0x28, &local_0x20);
    if (!r1) goto label_0x37fd84;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"rgba(%.3.0f,%.3.0f,%.3.0f,%.3.0f)");
    goto label_0x37fd94;

label_0x37fd78: ;
    goto label_0x37fd98;

label_0x37fd84: ;
    r3 = hook_or_fn_0x37c30c(arg0);

label_0x37fd94: ;
    return v0;

label_0x37fd98: ;
    return (DYVal)DYVal();
}

// [0x37fdac..0x37fe94]
DYVal hook_or_fn_0x37fdac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!arg0) goto label_0x37fe88;

label_0x37fdf4: ;
    if (0 > 49) goto label_0x37fe88;
    r1 = hook_or_fn_0x3796b0(arg0);
    if (!r1) goto label_0x37fe88;
    r2 = DYCallSDK(NSStringFromClass, arg0);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x37fe5c;
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x37fe58;
    r5 = DYMsg(r2, @selector(hasPrefix:), @"NSKVONotifying_");
    if ((r5 & 1)) goto label_0x37fe58;
    r6 = DYMsg(r2, @selector(containsString:), @"_hmd_subfix_");
    if ((r6 & 1)) goto label_0x37fe58;
    r7 = DYMsg(r2, @selector(containsString:), @"_AWEPERF_");
    if ((r7 & 1)) goto label_0x37fe58;
    r8 = DYMsg(r2, @selector(containsString:), @"_block_invoke");
    if (!r8) goto label_0x37fe70;
    r9 = DYCallSDK(class_getSuperclass, arg0, @"_block_invoke");
    if (r9) goto label_0x37fdf4;
    goto label_0x37fe88;
    r10 = DYMsg(r2, @selector(containsString:), @"%");
    if ((r10 & 1)) goto label_0x37fe5c;
    r11 = DYMsg(arg1, @selector(addObject:), r2);
    goto label_0x37fe5c;

label_0x37fe88: ;
    return arg1;

label_0x37fe58: ;
label_0x37fe5c: ;
label_0x37fe70: ;
    return (DYVal)DYVal();
}

// [0x37fe94..0x37ff38]
DYVal hook_or_fn_0x37fe94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x379e80(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(hasPrefix:), @"DIAuthorWrench");
    if ((r2 & 1)) goto label_0x37ff10;
    r3 = DYMsg(r1, @selector(hasPrefix:), @"DKDebug");
    if ((r3 & 1)) goto label_0x37ff10;
    r4 = DYMsg(r1, @selector(hasPrefix:), @"FLEX");
    if ((r4 & 1)) goto label_0x37ff10;
    r5 = DYMsg(r1, @selector(containsString:), @"TextEffects");
    if ((r5 & 1)) goto label_0x37ff10;
    r6 = DYMsg(r1, @selector(containsString:), @"Keyboard");
    if ((r6 & 1)) goto label_0x37ff10;
    r7 = DYMsg(r1, @selector(containsString:), @"PGHostedWindow");
    if (!(r7 & 1)) goto label_0x37ff24;

label_0x37ff10: ;
    return 1;

label_0x37ff24: ;
    r8 = DYMsg(r1, @selector(containsString:), @"PictureInPicture");
    goto label_0x37ff14;

label_0x37ff14: ;
    return (DYVal)DYVal();
}

// [0x37ff38..0x37ff54]
DYVal hook_or_fn_0x37ff38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x37ff54..0x37ff58]
DYVal hook_or_fn_0x37ff54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x37ff58..0x38004c] // Refs: NSString
DYVal hook_or_fn_0x37ff58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v4;
    if (!*(arg0 + 0x30)) goto label_0x380040;
    *(arg0[0x20][0x8] + 0x18) = (arg0[0x20][0x8][0x18] - 1);
    if (arg0[0x20][0x8][0x18] < 1) goto label_0x37ffe0;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r2 = DYMsg(*(arg0 + 0x30), @selector(countdownLbl));
    r3 = DYMsg(r2, @selector(setText:), r1);
    r4 = DYCallSDK(dispatch_time, 0, 0x3b9aca00, r1, arg3);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, arg0[0x28][0x8][0x28], arg3);
    goto label_0x380040;

label_0x37ffe0: ;
    r6 = DYMsg(*(arg0 + 0x30), @selector(countdownLbl));
    r7 = DYMsg(r6, @selector(setHidden:), 1);
    r8 = DYMsg(*(arg0 + 0x30), @selector(wrenchBtn));
    r9 = DYMsg(r8, @selector(imageView));
    r10 = DYMsg(r9, @selector(setAlpha:), 1);
    r11 = DYMsg(*(arg0 + 0x30), @selector(setExportBusy:), 0);
    r12 = DYMsg(*(arg0 + 0x30), @selector(startExportSelectedView:tapPoint:tag:), 0, @"delayed", v4);

label_0x380040: ;
    return *(arg0 + 0x30);
}

// [0x38004c..0x380070]
DYVal hook_or_fn_0x38004c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 8, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), 8, arg3);
}

// [0x380070..0x380090]
DYVal hook_or_fn_0x380070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return __Block_object_dispose(arg0[0x20], 8, arg2, arg3);
}

// [0x380090..0x380100] // Keys: DYInsInternal_AuthorWrenchOn | Refs: NSUserDefaults
DYVal hook_or_fn_0x380090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x380e08(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setBool:forKey:), arg2, @"DYInsInternal_AuthorWrenchOn");
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(synchronize));
    return hook_or_fn_0x3801bc(r4, arg1, arg2, @"DYInsInternal_AuthorWrenchOn");
}

// [0x380100..0x380120]
DYVal hook_or_fn_0x380100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4;
    return DYMsg(arg0[0x20], @selector(startExportSelectedView:tapPoint:tag:), 0, @"page", v4);
}

// [0x380120..0x3801a0]
DYVal hook_or_fn_0x380120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0[0x20], @selector(setPickingElement:), 1);
    r2 = DYMsg(arg0[0x20], @selector(pickShieldView));
    r3 = DYMsg(r2, @selector(setHidden:), 0);
    r4 = DYMsg(arg0[0x20], @selector(pickHighlightBox));
    r5 = DYMsg(r4, @selector(setHidden:), 1);
    r6 = DYMsg(arg0[0x20], @selector(view));
    r7 = DYMsg(arg0[0x20], @selector(wrenchBtn));
    r8 = DYMsg(r6, @selector(bringSubviewToFront:), r7);
    return r6;
}

// [0x3801a0..0x3801ac]
DYVal hook_or_fn_0x3801a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(startDelayedCaptureSeconds:), 3);
}

// [0x3801ac..0x3801b4]
DYVal hook_or_fn_0x3801ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x37300c(arg0[0x20], arg1, arg2, arg3);
}

// [0x3801b4..0x3801bc] // GlobalBlock struct @ 0x748840
DYVal __global_block_invoke_0x3801b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x380090(0, arg1, arg2, arg3);
}

// [0x3801bc..0x3803ec] // Refs: DIAuthorWrenchViewController, DIAuthorWrenchWindow, NSThread, UIColor
DYVal hook_or_fn_0x3801bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x380244;
    r2 = hook_or_fn_0x3803ec(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x380264;
    if (!g_data_0x88ef20) goto label_0x380298;
    if (!g_data_0x88ef28) goto label_0x380298;
    r3 = hook_or_fn_0x380434(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x380388;
    r4 = DYMsg(g_data_0x88ef20, @selector(windowScene));
    if (r4 == r3) goto label_0x380388;
    r5 = DYMsg(g_data_0x88ef20, @selector(setWindowScene:), r3);
    goto label_0x380388;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x380754, v30, arg3);

label_0x380264: ;
    if (!g_data_0x88ef28) goto label_0x380274;
    r6 = DYMsg(g_data_0x88ef28, @selector(exitPickMode));

label_0x380274: ;
    if (!g_data_0x88ef20) goto label_0x3802e8;
    return DYMsg(g_data_0x88ef20, @selector(setHidden:), 1);

label_0x380298: ;
    r7 = DYMsg(objc_getClass("DIAuthorWrenchViewController"), @selector(new));
    g_data_0x88ef28 = r7;
    r8 = hook_or_fn_0x380434(g_data_0x88ef28);
    if (!r8) goto label_0x3802f0;
    r9 = DYMsg(DYMsg(objc_getClass("DIAuthorWrenchWindow"), @selector(alloc)), @selector(initWithWindowScene:), r8);
    goto label_0x380310;

label_0x3802e8: ;
    return v0;

label_0x3802f0: ;
    r10 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYMsg(r9, @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    g_data_0x88ef20 = r12;
    if (r8) goto label_0x380330;
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r14 = DYMsg(g_data_0x88ef20, @selector(setBackgroundColor:), r13);
    r15 = DYMsg(g_data_0x88ef20, @selector(setOpaque:), 0);
    r16 = DYMsg(g_data_0x88ef20, @selector(setWindowLevel:), 0);
    r17 = DYMsg(r16, @selector(setRootViewController:), 0);
    r18 = DYMsg(g_data_0x88ef20, @selector(setHidden:), 1);
    r19 = hook_or_fn_0x3768b8(r8, 1);
    if (!r19) goto label_0x3803c8;
    r20 = DYMsg(g_data_0x88ef20, @selector(frame));
    r21 = DYMsg(r19, @selector(bounds));
    r22 = DYCallSDK(CGRectEqualToRect, r21, 1);
    if ((r22 & 1)) goto label_0x3803c8;
    r23 = DYMsg(r19, @selector(bounds));
    r24 = DYMsg(g_data_0x88ef20, @selector(setFrame:), CGRectMake((DYVal(UIWindowLevelAlert) + 100000), 100000, d2, d3));

label_0x3803c8: ;
    r25 = DYMsg(g_data_0x88ef20, @selector(isHidden));
    if (!r25) goto label_0x3803e0;
    r26 = DYMsg(g_data_0x88ef20, @selector(setHidden:), 0);

label_0x3803e0: ;
    return r19;

label_0x380244: ;
label_0x380310: ;
label_0x380330: ;
label_0x380388: ;
    return (DYVal)DYVal();
}

// [0x3803ec..0x380434] // Keys: DYInsInternal_AuthorWrenchOn | Refs: NSUserDefaults
DYVal hook_or_fn_0x3803ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x380e08(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x38042c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsInternal_AuthorWrenchOn");

label_0x38042c: ;
    return v0;
}

// [0x380434..0x380534] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x380434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x3768b8(v30, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(windowScene));
    if (!r2) goto label_0x380488;
    r3 = DYMsg(r1, @selector(windowScene));
    goto label_0x380518;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(connectedScenes));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x380504;

label_0x3804c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3804d4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if (!(r9 & 1)) goto label_0x3804f0;
    r10 = DYMsg((*DYVal(v8))[0], @selector(activationState));
    if (!r10) goto label_0x380510;
    if ((0 + 1) < r6) goto label_0x3804c8;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x3804c4;
    goto label_0x380518;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x380530;
    return 0;

label_0x380530: ;

label_0x380488: ;
label_0x3804c8: ;
label_0x3804d4: ;
label_0x3804f0: ;
label_0x380504: ;
label_0x380510: ;
label_0x380518: ;
    return (DYVal)DYVal();
}

// [0x380754..0x380758] // GlobalBlock struct @ 0x7488f0
DYVal __global_block_invoke_0x380754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3801bc(arg0, arg1, arg2, arg3);
}

// [0x3807e0..0x38081c]
DYVal hook_or_fn_0x3807e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88ef38)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x37fe94(arg0, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x380814;
    r3 = hook_or_fn_0x3803ec(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x380814;
    return hook_or_fn_0x3801bc(r3, arg1, arg2, arg3);

label_0x380814: ;
    return v0;
}

// [0x38081c..0x380858]
DYVal hook_or_fn_0x38081c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88ef40)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x37fe94(arg0, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x380850;
    r3 = hook_or_fn_0x3803ec(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x380850;
    return hook_or_fn_0x3801bc(r3, arg1, arg2, arg3);

label_0x380850: ;
    return v0;
}

// [0x380858..0x380898]
DYVal hook_or_fn_0x380858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88ef48)(arg0, arg1, arg2, arg3);
    if ((arg2 & 1)) goto label_0x380890;
    r2 = hook_or_fn_0x37fe94(arg0, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x380890;
    r3 = hook_or_fn_0x3803ec(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x380890;
    return hook_or_fn_0x3801bc(r3, arg1, arg2, arg3);

label_0x380890: ;
    return v0;
}

// [0x380898..0x3809b4] // Refs: UIAlertController
DYVal hook_or_fn_0x380898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v30;
    r1 = hook_or_fn_0x3768b8(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x3809a8;
    if (arg0[0x20]) goto label_0x38091c;
    r2 = DYMsg(r1, @selector(rootViewController));

label_0x3808e4: ;
    r3 = DYMsg(r2, @selector(presentedViewController));
    if (!r3) goto label_0x380918;
    r4 = DYMsg(r2, @selector(presentedViewController));
    goto label_0x3808e4;

label_0x380918: ;
    if (!r4) goto label_0x3809a8;
    r5 = hook_or_fn_0x376960(r1, 0, @"page");
    r6 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"DYins 排障采集", @"正在生成排障 ZIP...", 1);
    r7 = DYMsg(r4, @selector(presentViewController:animated:completion:), r6, 1, &local_0x0);
    return r1;

label_0x38091c: ;
label_0x3809a8: ;
    return (DYVal)DYVal();
}

// [0x3809b4..0x380a40]
DYVal hook_or_fn_0x3809b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_get_global_queue, 25, 0, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, r1, &local_0x0, arg2, arg3);
    return arg0[0x20];
}

// [0x380a40..0x380b28]
DYVal hook_or_fn_0x380a40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x48, local_0x50, local_0x58;
    DYVal v19;
    r1 = hook_or_fn_0x377910(v19, &local_0x58, &local_0x50, &local_0x48);
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, &local_0x50, &local_0x48);
    return v19;
}

// [0x380b28..0x380b74]
DYVal hook_or_fn_0x380b28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x380b74..0x380bec]
DYVal hook_or_fn_0x380b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v20, v21;
    r1 = DYMsg(v20, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x0);
    return v21;
}

// [0x380bec..0x380d50] // Refs: NSArray, UIActivityViewController
DYVal hook_or_fn_0x380bec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x30;
    DYVal stack_chk_guard, v2;
    if (!arg0[0x20]) goto label_0x380d28;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 1);
    r2 = DYMsg(DYMsg(objc_getClass("UIActivityViewController"), @selector(alloc)), @selector(initWithActivityItems:applicationActivities:), r1, 0);
    r3 = DYMsg(r2, @selector(popoverPresentationController));
    if (!r3) goto label_0x380cd8;
    if (arg0[0x28]) goto label_0x380c68;
    r4 = DYMsg(arg0[0x30], @selector(view));

label_0x380c68: ;
    r5 = DYMsg(r2, @selector(popoverPresentationController));
    r6 = DYMsg(r5, @selector(setSourceView:), r4);
    if (arg0[0x28]) goto label_0x380c8c;

label_0x380c8c: ;
    if (arg0[0x28]) goto label_0x380cac;
    r7 = DYMsg(arg0[0x30], @selector(view));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(r2, @selector(popoverPresentationController));
    r10 = DYMsg(r9, @selector(setSourceRect:), v2);
    if (arg0[0x28]) goto label_0x380cd8;
    r11 = DYMsg(r2, @selector(setCompletionWithItemsHandler:), &local_0x0);
    r12 = DYMsg(arg0[0x30], @selector(presentViewController:animated:completion:), r2, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x380d4c;
    return r2;

label_0x380d4c: ;

label_0x380cac: ;
label_0x380cd8: ;
label_0x380d28: ;
    return (DYVal)DYVal();
}

// [0x380d50..0x380da8] // Refs: NSFileManager
DYVal hook_or_fn_0x380d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(length));
    if (!r1) goto label_0x380d84;
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(r2, @selector(removeItemAtPath:error:), arg0[0x20], 0);

label_0x380d84: ;
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(removeItemAtURL:error:), arg0[0x28], 0);
    return r4;
}

// [0x380da8..0x380db0]
DYVal hook_or_fn_0x380da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setMessage:), arg2);
}

// [0x380db0..0x380e08] // Refs: NSArray
DYVal hook_or_fn_0x380db0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x380e04;
    return r1;

label_0x380e04: ;
    return (DYVal)DYVal();
}

// [0x380e08..0x380e58]
DYVal hook_or_fn_0x380e08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x380e58(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x380e44;
    r3 = hook_or_fn_0x380db0(r2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(containsObject:), r1);
    goto label_0x380e48;

label_0x380e44: ;
    return 0;

label_0x380e48: ;
    return (DYVal)DYVal();
}

// [0x380e58..0x380f20] // Refs: AWEUserService
DYVal hook_or_fn_0x380e58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    r1 = DYCallSDK(NSSelectorFromString, @"sharedService", arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"currentLoginUser", arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"AWEUserService")) goto label_0x380ef4;
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEUserService"), r1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x380ef4;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserService"), r1, arg2);
    if (!r4) goto label_0x380ef0;
    r5 = DYCallSDK(objc_opt_respondsToSelector, r4, r2, arg2, arg3);
    if (!(r5 & 1)) goto label_0x380ef0;
    r6 = DYMsg(r4, r2, arg2);
    r7 = hook_or_fn_0x380f20(r6, r2, arg2, arg3);
    goto label_0x380efc;

label_0x380ef4: ;

label_0x380efc: ;
    return @"";
    if (w1 != 1) goto label_0x380f1c;
    r8 = DYCallSDK(objc_begin_catch, @"");
    r9 = DYCallSDK(objc_end_catch, r8);
    goto label_0x380ef4;

label_0x380f1c: ;
    r10 = __Unwind_Resume();

label_0x380ef0: ;
    return (DYVal)DYVal();
}

// [0x380f20..0x380fbc] // Refs: NSCharacterSet
DYVal hook_or_fn_0x380f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x380fbc(arg0, @[@"userID", @"uid", @"authorID"], arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x380fa4;
    r3 = DYMsg(r1, @selector(isEqualToString:), @"0");
    if ((r3 & 1)) goto label_0x380fa4;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r5 = DYMsg(r4, @selector(invertedSet));
    r6 = DYMsg(r1, @selector(rangeOfCharacterFromSet:), r5);
    if (r6 != 9223372036854775807) goto label_0x380fa4;
    goto label_0x380fac;

label_0x380fa4: ;
    return @"";

label_0x380fac: ;
    return (DYVal)DYVal();
}

// [0x380fbc..0x381094] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x380fbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x38106c;

label_0x380ff0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x381000;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x381094(arg0, (*DYVal(v8))[0]);
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x38103c;
    r6 = DYMsg(r3, @selector(stringValue));

label_0x38103c: ;
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7);
    if (!(r8 & 1)) goto label_0x381054;
    r9 = DYMsg(r6, @selector(length));
    if (r9) goto label_0x381070;
    if ((0 + 1) < r1) goto label_0x380ff4;
    r10 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x380ff0;

label_0x38106c: ;
    if (stack_chk_guard != v8) goto label_0x381090;
    return 0;

label_0x381090: ;

label_0x380ff4: ;
label_0x381000: ;
label_0x381054: ;
label_0x381070: ;
    return (DYVal)DYVal();
}

// [0x381094..0x3812a4] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x381094(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v0, v10, v2, v9, w8;
    double d0 = 0.0;
    if (!arg0) goto label_0x38117c;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x38117c;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3810e8;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    goto label_0x381180;
    r5 = DYCallSDK(NSSelectorFromString, arg1, r2, arg1, arg3);
    if (!r5) goto label_0x381180;
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5, arg1, arg3);
    if (!(r6 & 1)) goto label_0x38117c;
    r7 = DYMsg(arg0, @selector(methodSignatureForSelector:), r5);
    if (!r7) goto label_0x3811d8;
    r8 = DYMsg(r7, @selector(numberOfArguments));
    if (r8 != 2) goto label_0x3811d8;
    r9 = DYMsg(r7, @selector(methodReturnType));
    if (!r9) goto label_0x3811d8;

label_0x381134: ;
    if (((*DYVal(v0)) - 0x64) <= 14) goto label_0x381164;
    if (((*DYVal(v0)) - 0x4e) < 2) goto label_0x381174;
    if ((*DYVal(v0)) == 0x52) goto label_0x381174;
    if ((*DYVal(v0)) != 0x56) goto label_0x381194;
    goto label_0x381174;

label_0x381164: ;
    return ((0x381174 + (v9[v10] << 2)))();

label_0x381174: ;
    goto label_0x381134;

label_0x38117c: ;
    return 0;

label_0x381194: ;
    if (w8 == 35) goto label_0x3811e4;
    if (w8 == 64) goto label_0x3811e4;
    if (w8 == 0x42) goto label_0x381284;
    if (w8 == 0x49) goto label_0x381268;
    if (w8 != 0x51) goto label_0x3811d8;
    r10 = DYMsg(arg0, 0, v2);
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), r10);
    goto label_0x38129c;

label_0x3811d8: ;
    goto label_0x381180;
    r12 = DYMsg(arg0, 0, v2);
    goto label_0x38129c;
    r13 = DYMsg(arg0, 0, v2);
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r13);
    goto label_0x38129c;
    r15 = DYMsg(arg0, 0, r13);
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    goto label_0x38129c;
    r17 = DYMsg(arg0, 0, r13);
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithFloat:), d0);
    goto label_0x38129c;
    r19 = DYMsg(arg0, 0, r13);
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), r19);
    goto label_0x38129c;
    r21 = DYMsg(arg0, 0, r19);
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), r21);
    goto label_0x38129c;
    r23 = DYMsg(arg0, 0, r21);
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r23);

label_0x38129c: ;
    goto label_0x3811dc;

label_0x3810e8: ;
label_0x381180: ;
label_0x3811dc: ;
label_0x3811e4: ;
label_0x381268: ;
label_0x381284: ;
    return (DYVal)DYVal();
}

// [0x3812a4..0x3812d4]
DYVal hook_or_fn_0x3812a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x380e08(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3812bc;
    goto label_0x3812c8;

label_0x3812bc: ;
    r2 = hook_or_fn_0x3812d4();

label_0x3812c8: ;
    return v0;
}

// [0x3812d4..0x381334] // Keys: DYInsAutoFollowDone_v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x3812d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!(g_data_0x88bea9 & 1)) goto label_0x3812e4;
    return arg0;

label_0x3812e4: ;
    g_data_0x88bea9 = 1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsAutoFollowDone_v1");
    g_data_0x88bea7 = r2;
    return r1;
}

// [0x381334..0x3813b0] // Refs: NSString
DYVal hook_or_fn_0x381334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x381360;
    goto label_0x381374;

label_0x381360: ;
    r3 = hook_or_fn_0x380f20(arg0);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x381398;
    r5 = hook_or_fn_0x380db0(r4);
    r6 = DYMsg(r5, @selector(containsObject:), r3);
    goto label_0x38139c;

label_0x381398: ;
    return 0;

label_0x381374: ;
label_0x38139c: ;
    return (DYVal)DYVal();
}

// [0x3813b0..0x381520] // Refs: NSProcessInfo, NSThread, UIApplication
DYVal hook_or_fn_0x3813b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x38144c;
    if ((g_data_0x88bea8 & 1)) goto label_0x381518;
    r2 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r3 = DYMsg(r2, @selector(systemUptime));
    if (d0 > 0.0) goto label_0x381518;
    g_data_0x88ef78 = d8;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(applicationState));
    if (!r5) goto label_0x38146c;
    return hook_or_fn_0x381520(r4, arg1, arg2, arg3);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x382468, arg2, arg3);

label_0x38146c: ;
    r6 = hook_or_fn_0x380e08();
    if (!r6) goto label_0x38148c;
    return hook_or_fn_0x381578(1);

label_0x38148c: ;
    r7 = hook_or_fn_0x380e58();
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x3814d8;
    g_data_0x88bea8 = 1;
    g_data_0x88ef90 = (g_data_0x88ef90 + 1);
    goto label_0x381504;

label_0x3814d8: ;
    r9 = hook_or_fn_0x381578(0);
    g_data_0x88ef80 = (g_data_0x88ef80 + 1);
    if ((g_data_0x88ef80 + 1) > 8) goto label_0x381518;

label_0x381504: ;
    return hook_or_fn_0x381618();

label_0x381518: ;
    return v0;

label_0x38144c: ;
    return (DYVal)DYVal();
}

// [0x381520..0x381578]
DYVal hook_or_fn_0x381520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    g_data_0x88ef98 = (g_data_0x88ef98 + 1);
    r1 = hook_or_fn_0x381618(&local_0x8, arg1, arg2, arg3);
    return r1;
}

// [0x381578..0x381618] // Refs: NSThread
DYVal hook_or_fn_0x381578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0, v20, w20;
    r1 = hook_or_fn_0x3812d4(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x380e08(r1, arg1, arg2, arg3);
    if (g_data_0x88bea7 == w20) goto label_0x381610;
    g_data_0x88bea7 = w20;
    if (!g_data_0x88ef70) goto label_0x38160c;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x3815d8;
    r4 = (g_data_0x88ef70[0x10])(g_data_0x88ef70, v20, arg2, arg3);
    goto label_0x38160c;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

label_0x381610: ;
    return v0;

label_0x3815d8: ;
label_0x38160c: ;
    return (DYVal)DYVal();
}

// [0x381618..0x381668]
DYVal hook_or_fn_0x381618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v20;
    if (!arg0) goto label_0x381664;
    r1 = DYCallSDK(dispatch_time, 0, v20, arg2, arg3);
    r2 = DYCallSDK(dispatch_after, r1, dispatch_main_q, arg0, arg3);
    return arg0;

label_0x381664: ;
    return v0;
}

// [0x381668..0x38166c] // GlobalBlock struct @ 0x748c38
DYVal __global_block_invoke_0x381668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38166c(arg0, arg1, arg2, arg3);
}

// [0x38166c..0x381784]
DYVal hook_or_fn_0x38166c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    DYVal v0, v30;
    if (g_data_0x88bea8 != 1) goto label_0x38177c;
    r1 = hook_or_fn_0x380db0(v30, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(count));
    if (g_data_0x88ef88 >= r2) goto label_0x381700;
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), g_data_0x88ef88);
    r4 = hook_or_fn_0x380e58(r3, arg1, g_data_0x88ef88, arg3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x38171c;
    r6 = DYMsg(r4, @selector(isEqualToString:), r3);
    if (!r6) goto label_0x381728;
    g_data_0x88ef88 = (g_data_0x88ef88 + 1);
    r7 = hook_or_fn_0x38166c(r6, arg1, r3, arg3);
    goto label_0x381770;

label_0x381700: ;
    g_data_0x88bea8 = 0;
    g_data_0x88ef88 = 0;
    r8 = hook_or_fn_0x381784();
    r9 = hook_or_fn_0x381520(r8);
    goto label_0x381778;

label_0x38171c: ;
    g_data_0x88bea8 = 0;
    g_data_0x88ef88 = 0;
    goto label_0x381770;

label_0x381728: ;
    r10 = hook_or_fn_0x381954(r3, &local_0x0);

label_0x38177c: ;
    return v0;

label_0x381770: ;
label_0x381778: ;
    return (DYVal)DYVal();
}

// [0x381784..0x3818dc]
DYVal hook_or_fn_0x381784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30, local_0x78, local_0x98, local_0xb8;
    DYVal stack_chk_guard, v0, v30, v8;
    r1 = hook_or_fn_0x380e08(v30, arg1, arg2, arg3);
    if (!r1) goto label_0x3817d0;
    r2 = hook_or_fn_0x381578(1, arg1, arg2, arg3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3818b4;
    return hook_or_fn_0x38223c(v30, arg1, arg2, arg3);

label_0x3817d0: ;
    r3 = hook_or_fn_0x380db0();
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (!r5) goto label_0x381890;

label_0x38184c: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x38185c;
    r6 = DYCallSDK(objc_enumerationMutation, r3);

label_0x38185c: ;
    r7 = hook_or_fn_0x381954(v8[0], &local_0x0);
    if ((0 + 1) < r5) goto label_0x381850;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (r8) goto label_0x38184c;
    r9 = __Block_object_dispose(&local_0x78, 8, &local_0x30, &local_0xb8);
    r10 = __Block_object_dispose(&local_0x98, 8, &local_0x30, &local_0xb8);
    if (stack_chk_guard != v8) goto label_0x3818b4;
    return r3;

label_0x3818b4: ;
    goto label_0x3818c8;
    goto label_0x3818d8;
    goto label_0x3818c8;

label_0x3818c8: ;
    r11 = __Block_object_dispose(&local_0x78, 8);
    r12 = __Block_object_dispose(&local_0x98, 8);
    r13 = __Unwind_Resume(v0, 8);

label_0x381850: ;
label_0x381890: ;
label_0x3818d8: ;
    return (DYVal)DYVal();
}

// [0x3818dc..0x381954]
DYVal hook_or_fn_0x3818dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88bea8 != 1) goto label_0x381948;
    if (arg0[0x28] != g_data_0x88ef90) goto label_0x381948;
    if (arg2 != 1) goto label_0x38193c;
    g_data_0x88ef88 = (g_data_0x88ef88 + 1);
    r1 = hook_or_fn_0x381618(__global_block_0x382238, arg1, arg2, arg3);
    goto label_0x381948;

label_0x38193c: ;
    r2 = hook_or_fn_0x381bcc(arg0[0x20], arg1, 0);

label_0x381948: ;
    return arg1;
}

// [0x381954..0x381a5c] // Refs: AWEProfileDataManager, AWEUserProfileInfoServiceIMP
DYVal hook_or_fn_0x381954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x381a14;
    r2 = DYCallSDK(NSSelectorFromString, @"getUserProfileWithID:completion:", arg1, v30, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEProfileDataManager"), r2, v30, arg3);
    if ((r3 & 1)) goto label_0x3819b0;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEUserProfileInfoServiceIMP"), r2, v30, arg3);
    if (!(r4 & 1)) goto label_0x381a14;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserProfileInfoServiceIMP"), r2, arg0);
    goto label_0x381a1c;
    return (arg1[0x10])(arg1, 0, -1, &local_0x0);
    return arg0;
    if (0 != 1) goto label_0x381a58;
    r6 = DYCallSDK(objc_begin_catch, arg0, 0, -1, &local_0x0);
    return (arg1[0x10])(arg1, 0, -1, &local_0x0);
    r7 = DYCallSDK(objc_end_catch, r6, 0, -1, &local_0x0);
    goto label_0x381a04;
    r8 = DYCallSDK(objc_end_catch, r7, 0, -1, &local_0x0);
    r9 = __Unwind_Resume(r7, 0, -1, &local_0x0);

label_0x3819b0: ;
label_0x381a04: ;
label_0x381a14: ;
label_0x381a1c: ;
label_0x381a58: ;
    return (DYVal)DYVal();
}

// [0x381a5c..0x381ad4]
DYVal hook_or_fn_0x381a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg2;
}

// [0x381ad4..0x381bcc]
DYVal hook_or_fn_0x381ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20]) goto label_0x381b08;
    return (arg0[0x38][0x10])(arg0[0x38], 0, -1, arg0[0x38][0x10]);

label_0x381b08: ;
    r1 = hook_or_fn_0x381094(arg0[0x28], @"user");
    if (r1) goto label_0x381b30;
    r2 = hook_or_fn_0x380f20(arg0[0x28], @"user");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x381b5c;
    r4 = DYMsg(r2, @selector(isEqualToString:), arg0[0x30]);
    if (!(r4 & 1)) goto label_0x381bb0;

label_0x381b5c: ;
    r5 = hook_or_fn_0x381094(arg0[0x28], @"followStatus");
    if (!r5) goto label_0x381b98;
    r6 = DYMsg(r5, @selector(longLongValue));
    if (r6 > 4) goto label_0x381b98;
    goto label_0x381b9c;

label_0x381b98: ;

label_0x381b9c: ;
    r7 = (arg0[0x38][0x10])(arg0[0x38], arg0[0x28]);
    goto label_0x381bbc;

label_0x381bb0: ;
    return (arg0[0x38][0x10])(arg0[0x38], arg0[0x28], -1);
    return arg0[0x28];

label_0x381b30: ;
label_0x381bbc: ;
    return (DYVal)DYVal();
}

// [0x381bcc..0x381efc] // Refs: AWEOFGUser
DYVal hook_or_fn_0x381bcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x80, local_0x88, local_0x90;
    DYVal v30, w1;
    if (g_data_0x88bea8 != 1) goto label_0x381ee8;
    if (arg2 < 5) goto label_0x381c1c;
    g_data_0x88ef88 = (g_data_0x88ef88 + 1);
    r1 = hook_or_fn_0x381618(__global_block_0x382234, arg1, arg2, v30);
    goto label_0x381ee8;

label_0x381c1c: ;
    if (arg2 > 4) goto label_0x381e8c;
    return ((0x381c7c + (DYVal(0x5c2387)[arg2] << 2)))(&local_0x90);
    r2 = hook_or_fn_0x381f38(DYCallSDK(NSClassFromString, ((arg2 == 0) ? DYVal(@"AWEConcernRelationServiceImpl" ) : DYVal(@"AWEConcernRelation"))), @selector(follow:completion:));
    if (!arg1) goto label_0x381e88;
    if (!r2) goto label_0x381e88;
    r3 = DYMsg(DYCallSDK(NSClassFromString, ((arg2 == 0) ? DYVal(@"AWEConcernRelationServiceImpl" ) : DYVal(@"AWEConcernRelation"))), @selector(follow:completion:), arg1, &local_0x90);
    goto label_0x381e00;
    r4 = hook_or_fn_0x381f38(DYCallSDK(NSClassFromString, @"AWEOFGUser"), @selector(follow:completion:ofgClientKey:ofgAppID:ofgError:), arg1, &local_0x90);
    if (!arg1) goto label_0x381e8c;
    if (!r4) goto label_0x381e8c;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOFGUser"), @selector(follow:completion:ofgClientKey:ofgAppID:ofgError:), arg1, __global_block_0x382220, 0, 0, &local_0x80);
    goto label_0x381e04;
    r6 = hook_or_fn_0x381f38(DYCallSDK(NSClassFromString, @"AWEOFGUser"), @selector(commitFollowWithUid:secUid:type:ofgClientKey:completion:), arg1, __global_block_0x382220);
    if (!r6) goto label_0x381e8c;
    r7 = DYMsg(arg0, @selector(length));
    if (!r7) goto label_0x381e8c;
    r8 = hook_or_fn_0x380fbc(arg1, @[@"secUid", @"secUID", @"sec_user_id"], arg1, __global_block_0x382220);
    r9 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOFGUser"), @selector(commitFollowWithUid:secUid:type:ofgClientKey:completion:), arg0, ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), 1, 0, &local_0x90);
    goto label_0x381e00;
    r10 = hook_or_fn_0x381f38(DYCallSDK(NSClassFromString, @"AWEOFGUser"), @selector(followWithUid:secUid:completion:ofgClientKey:ofgAppID:ofgError:), arg0, ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    if (!r10) goto label_0x381e8c;
    r11 = DYMsg(arg0, @selector(length));
    if (!r11) goto label_0x381e8c;
    r12 = hook_or_fn_0x380fbc(arg1, @[@"secUid", @"secUID", @"sec_user_id"], arg0, ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    r13 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOFGUser"), @selector(followWithUid:secUid:completion:ofgClientKey:ofgAppID:ofgError:), arg0, ((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), __global_block_0x382220, 0, 0, &local_0x88);
    r14 = hook_or_fn_0x381618(&local_0x0, @selector(followWithUid:secUid:completion:ofgClientKey:ofgAppID:ofgError:), arg0, ((r12 == 0) ? DYVal(@"" ) : DYVal(r12)));
    goto label_0x381ee4;
    goto label_0x381e78;
    goto label_0x381e78;
    if (@selector(followWithUid:secUid:completion:ofgClientKey:ofgAppID:ofgError:) != 1) goto label_0x381ef8;
    r15 = DYCallSDK(objc_begin_catch, arg0, @selector(followWithUid:secUid:completion:ofgClientKey:ofgAppID:ofgError:), arg0, ((r12 == 0) ? DYVal(@"" ) : DYVal(r12)));
    r16 = DYCallSDK(objc_end_catch, r15, @selector(followWithUid:secUid:completion:ofgClientKey:ofgAppID:ofgError:), arg0, ((r12 == 0) ? DYVal(@"" ) : DYVal(r12)));
    goto label_0x381e8c;

label_0x381e78: ;
    if (w1 != 1) goto label_0x381ef8;
    r17 = DYCallSDK(objc_begin_catch);
    r18 = DYCallSDK(objc_end_catch, r17);
    r19 = hook_or_fn_0x381618(&local_0x40);

label_0x381ee4: ;
    return arg0;

label_0x381ef8: ;
    r20 = __Unwind_Resume();

label_0x381e00: ;
label_0x381e04: ;
label_0x381e88: ;
label_0x381e8c: ;
label_0x381ee8: ;
    return (DYVal)DYVal();
}

// [0x381efc..0x381f38]
DYVal hook_or_fn_0x381efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0[0x20];
}

// [0x381f38..0x381fc8] // Refs: NSString
DYVal hook_or_fn_0x381f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x381fbc;
    if (!arg1) goto label_0x381fbc;
    r1 = DYCallSDK(class_getClassMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x381fac;
    r2 = DYCallSDK(method_getTypeEncoding, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x381fac;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r2);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x381fa4;
    r5 = DYMsg(@"@?", @selector(length));
    if (!r5) goto label_0x381fb4;
    r6 = DYMsg(r3, @selector(rangeOfString:), @"@?");
    if (r6 != 9223372036854775807) goto label_0x381fb4;

label_0x381fa4: ;
    goto label_0x381fb8;

label_0x381fac: ;
    goto label_0x381fbc;

label_0x381fb4: ;

label_0x381fbc: ;
    return 1;

label_0x381fb8: ;
    return (DYVal)DYVal();
}

// [0x381fc8..0x381ff4]
DYVal hook_or_fn_0x381fc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (arg0[0x30] != g_data_0x88ef90) goto label_0x381ff0;
    return hook_or_fn_0x381bcc(arg0[0x30], arg1, (arg0[0x38] + 1), arg3);

label_0x381ff0: ;
    return v0;
}

// [0x381ff4..0x382088]
DYVal hook_or_fn_0x381ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v0;
    if (arg0[0x30] != g_data_0x88ef90) goto label_0x382084;
    r1 = hook_or_fn_0x381954(arg0[0x20], &local_0x0, arg2, arg3);

label_0x382084: ;
    return v0;
}

// [0x382088..0x382134]
DYVal hook_or_fn_0x382088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg0[0x30] != g_data_0x88ef90) goto label_0x382128;
    if (arg2 != 1) goto label_0x3820cc;
    g_data_0x88ef88 = (g_data_0x88ef88 + 1);
    r1 = hook_or_fn_0x381618(__global_block_0x38221c, arg1, arg2, arg3);
    goto label_0x382128;

label_0x3820cc: ;
    if (((arg2 >> 31) & 1)) goto label_0x3820d8;
    r2 = hook_or_fn_0x381bcc((arg0[0x38] + 1));
    goto label_0x382128;
    r3 = hook_or_fn_0x381618(&local_0x0, (arg0[0x38] + 1));
    return arg1;

label_0x3820d8: ;
label_0x382128: ;
    return (DYVal)DYVal();
}

// [0x382134..0x3821c8]
DYVal hook_or_fn_0x382134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v0;
    if (arg0[0x30] != g_data_0x88ef90) goto label_0x3821c4;
    r1 = hook_or_fn_0x381954(arg0[0x20], &local_0x0, arg2, arg3);

label_0x3821c4: ;
    return v0;
}

// [0x3821c8..0x382218]
DYVal hook_or_fn_0x3821c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (arg0[0x30] != g_data_0x88ef90) goto label_0x38220c;
    if (arg2 != 1) goto label_0x382208;
    g_data_0x88ef88 = (g_data_0x88ef88 + 1);
    r1 = hook_or_fn_0x381618(__global_block_0x382218, arg1, arg2, arg3);
    goto label_0x38220c;
    r2 = hook_or_fn_0x381bcc(r1, arg1, (arg0[0x38] + 1), arg3);

label_0x38220c: ;
    return arg1;

label_0x382208: ;
    return (DYVal)DYVal();
}

// [0x382218..0x38221c] // GlobalBlock struct @ 0x748d88
DYVal __global_block_invoke_0x382218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38166c(arg0, arg1, arg2, arg3);
}

// [0x38221c..0x382220] // GlobalBlock struct @ 0x748d68
DYVal __global_block_invoke_0x38221c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38166c(arg0, arg1, arg2, arg3);
}

// [0x382220..0x382224] // GlobalBlock struct @ 0x748e28
DYVal __global_block_invoke_0x382220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x382224..0x382234]
DYVal hook_or_fn_0x382224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x382230;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x382230: ;
    return v0;
}

// [0x382234..0x382238] // GlobalBlock struct @ 0x748d48
DYVal __global_block_invoke_0x382234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38166c(arg0, arg1, arg2, arg3);
}

// [0x382238..0x38223c] // GlobalBlock struct @ 0x748cc8
DYVal __global_block_invoke_0x382238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38166c(arg0, arg1, arg2, arg3);
}

// [0x38223c..0x3822d4]
DYVal hook_or_fn_0x38223c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88efa0, @selector(count));
    if (!r1) goto label_0x3822c0;
    r2 = DYMsg(g_data_0x88efa0, @selector(copy));
    r3 = DYMsg(g_data_0x88efa0, @selector(removeAllObjects));
    r4 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x3822b8;

label_0x38228c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x38229c;
    r5 = DYCallSDK(objc_enumerationMutation, r2);
    return ((*DYVal(v8))[0][0x10])((*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x382290;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x38228c;
    if (stack_chk_guard != (*DYVal(v8))[0][0x10]) goto label_0x3822d0;
    return r2;

label_0x3822d0: ;

label_0x382290: ;
label_0x38229c: ;
label_0x3822b8: ;
label_0x3822c0: ;
    return (DYVal)DYVal();
}

// [0x3822d4..0x3823f4] // Keys: DYInsAutoFollowDone_v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x3822d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    if (arg2 == 1) goto label_0x3822f8;
    *(arg0[0x20][0x8] + 0x18) = 0;
    *(arg0[0x28][0x8] + 0x18) = (arg0[0x28][0x8][0x18] - 1);
    if (arg2 == 1) goto label_0x382314;
    return arg0;

label_0x382314: ;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (arg0[0x20][0x8][0x18] != 1) goto label_0x382364;
    g_data_0x88bbf8 = 0;
    g_data_0x88ab88 = 0x404e000000000000;
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsAutoFollowDone_v1");
    if (!(r2 & 1)) goto label_0x3823c4;
    goto label_0x3823d8;

label_0x382364: ;
    g_data_0x88bbf8 = (g_data_0x88bbf8 + 1);
    if ((g_data_0x88bbf8 + 1) < 7) goto label_0x3823ac;
    r3 = DYCallSDK(pow);

label_0x3823ac: ;
    g_data_0x88ab88 = d0;
    r4 = DYMsg(r1, @selector(boolForKey:), @"DYInsAutoFollowDone_v1");
    if (!r4) goto label_0x3823d8;

label_0x3823c4: ;
    r5 = DYMsg(r1, @selector(setBool:forKey:), arg0[0x20][0x8][0x18], @"DYInsAutoFollowDone_v1");
    r6 = DYMsg(r1, @selector(synchronize));
    r7 = hook_or_fn_0x381578(arg0[0x20][0x8][0x18], arg0[0x20][0x8][0x18], @"DYInsAutoFollowDone_v1");
    r8 = hook_or_fn_0x38223c(r7, arg0[0x20][0x8][0x18], @"DYInsAutoFollowDone_v1");
    return r1;

label_0x3822f8: ;
label_0x3823d8: ;
    return (DYVal)DYVal();
}

// [0x3823f4..0x382414]
DYVal hook_or_fn_0x3823f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 8, arg3);
    return __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
}

// [0x382414..0x382434]
DYVal hook_or_fn_0x382414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return __Block_object_dispose(arg0[0x20], 8, arg2, arg3);
}

// [0x382434..0x382438] // GlobalBlock struct @ 0x748c18
DYVal __global_block_invoke_0x382434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3813b0(arg0, arg1, arg2, arg3);
}

// [0x382438..0x38244c]
DYVal hook_or_fn_0x382438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x28], arg0[0x20][0x10], arg3);
}

// [0x38244c..0x382468]
DYVal hook_or_fn_0x38244c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (arg0[0x20] != g_data_0x88ef98) goto label_0x382464;
    return hook_or_fn_0x3813b0(arg0, arg1, arg2, arg3);

label_0x382464: ;
    return v0;
}

// [0x382468..0x38246c] // GlobalBlock struct @ 0x748bf8
DYVal __global_block_invoke_0x382468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3813b0(arg0, arg1, arg2, arg3);
}

// [0x38246c..0x38254c] // Refs: NSMutableArray, NSThread
DYVal hook_or_fn_0x38246c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x382518;
    if (!arg0) goto label_0x3824f8;
    if (g_data_0x88efa0) goto label_0x3824c0;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88efa0 = r2;
    r3 = DYMsg(arg0, @selector(copy));
    r4 = DYMsg(g_data_0x88efa0, @selector(addObject:), r3);
    r5 = DYCallSDK(dispatch_time, 0, 0x4a817c800, r3, arg3);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, __global_block_0x382554, arg3);

label_0x3824f8: ;
    g_data_0x88ef78 = 0;
    g_data_0x88ef98 = (g_data_0x88ef98 + 1);
    r7 = hook_or_fn_0x3813b0();
    goto label_0x382540;
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return arg0;

label_0x3824c0: ;
label_0x382518: ;
label_0x382540: ;
    return (DYVal)DYVal();
}

// [0x38254c..0x382554]
DYVal hook_or_fn_0x38254c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38246c(arg0[0x20], arg1, arg2, arg3);
}

// [0x382554..0x382558] // GlobalBlock struct @ 0x748c58
DYVal __global_block_invoke_0x382554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38223c(arg0, arg1, arg2, arg3);
}

// [0x382558..0x3825c4] // Refs: NSThread
DYVal hook_or_fn_0x382558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x38257c;
    r2 = hook_or_fn_0x380e08(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x382590;
    goto label_0x3825b8;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x3825c4, arg2, arg3);

label_0x382590: ;
    r3 = hook_or_fn_0x380e58();
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x3825b4;
    return hook_or_fn_0x381784(r3);

label_0x3825b4: ;

label_0x3825b8: ;
    return hook_or_fn_0x381578();

label_0x38257c: ;
    return (DYVal)DYVal();
}

// [0x3825c4..0x3825c8] // GlobalBlock struct @ 0x748c78
DYVal __global_block_invoke_0x3825c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x382558(arg0, arg1, arg2, arg3);
}

// [0x3825c8..0x3826d0] // Keys: DYInsAutoFollowDone_v1 | Refs: NSString, NSThread, NSUserDefaults
DYVal hook_or_fn_0x3825c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x382608;
    r2 = hook_or_fn_0x380e08(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3826c4;
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x382630;
    goto label_0x382644;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    goto label_0x3826c0;

label_0x382630: ;
    r6 = hook_or_fn_0x380f20(arg0);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x3826bc;
    r8 = hook_or_fn_0x380db0(r7);
    r9 = DYMsg(r8, @selector(containsObject:), r6);
    if (!r9) goto label_0x3826bc;
    g_data_0x88bea8 = 0;
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(r10, @selector(setBool:forKey:), 0, @"DYInsAutoFollowDone_v1");
    r12 = DYMsg(r10, @selector(synchronize));
    r13 = hook_or_fn_0x381578(0, 0, @"DYInsAutoFollowDone_v1");

label_0x3826bc: ;

label_0x3826c0: ;
    return arg0;

label_0x382608: ;
label_0x382644: ;
label_0x3826c4: ;
    return (DYVal)DYVal();
}

// [0x3826d0..0x3826d8]
DYVal hook_or_fn_0x3826d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3825c8(arg0[0x20], arg1, arg2, arg3);
}

// [0x3827bc..0x3827fc]
DYVal hook_or_fn_0x3827bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x381334(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x3827e0;
    r2 = hook_or_fn_0x3825c8(arg2, arg1, arg2, arg3);

label_0x3827e0: ;
    return (g_data_0x88efb0)(arg0, arg1, arg2, arg3);
    return arg2;
}

// [0x3827fc..0x38287c]
DYVal hook_or_fn_0x3827fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0xc;
    DYVal v0;

label_0x382814: ;
    if (!v0) goto label_0x382874;
    r1 = DYCallSDK(class_copyMethodList, v0, &local_0xc);
    if (0 >= 0) goto label_0x38283c;
    r2 = DYCallSDK(method_getName, r1[0], &local_0xc);
    if (r2 != arg1) goto label_0x382824;
    goto label_0x382848;
    r3 = DYCallSDK(free, r1, &local_0xc);
    r4 = DYCallSDK(class_getSuperclass, v0, &local_0xc);
    goto label_0x382814;
    if (arg0 == v0) goto label_0x382868;
    r5 = DYCallSDK(method_getImplementation, r1[0], &local_0xc);
    *arg3 = r5;
    r6 = DYCallSDK(method_getTypeEncoding, r1[0], &local_0xc);
    DYCallSDK(class_addMethod, arg0, arg1, arg2, r6);
    goto label_0x382870;
    DYCallSDK(method_setImplementation, arg0, arg2, arg2, r6);
    *arg3 = arg0;
    r7 = DYCallSDK(free, r1, arg2, arg2, r6);

label_0x382874: ;
    return v0;

label_0x382824: ;
label_0x38283c: ;
label_0x382848: ;
label_0x382868: ;
label_0x382870: ;
    return (DYVal)DYVal();
}

// [0x38287c..0x3828bc]
DYVal hook_or_fn_0x38287c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x381334(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x3828a0;
    r2 = hook_or_fn_0x3825c8(arg2, arg1, arg2, arg3);

label_0x3828a0: ;
    return (g_data_0x88efc0)(arg0, arg1, arg2, arg3);
    return arg2;
}

// [0x3828bc..0x382928]
DYVal hook_or_fn_0x3828bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x381334(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x3828f4;
    r2 = hook_or_fn_0x3825c8(arg2, arg1, arg2, arg3);

label_0x3828f4: ;
    r3 = (g_data_0x88efd0)(arg0, arg1, arg2, arg3);
    return r3;
}

// [0x382928..0x3829a4]
DYVal hook_or_fn_0x382928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x381334(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x382968;
    r2 = hook_or_fn_0x3825c8(arg2, arg1, arg2, arg3);

label_0x382968: ;
    r3 = (g_data_0x88efd8)(arg0, arg1, arg2, arg3);
    return r3;
}

// [0x382a60..0x382a90] // Keys: DYInsChatShareReplyInputGlass
DYVal hook_or_fn_0x382a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x385aec(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x382a78;
    r2 = hook_or_fn_0x384390(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x382a84;

label_0x382a78: ;
    return 1;
    return DKPrefBool(@"DYInsChatShareReplyInputGlass");

label_0x382a84: ;
    return (DYVal)DYVal();
}

// [0x382a90..0x382ab8]
DYVal hook_or_fn_0x382a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bc08 != -1) goto label_0x382aa4;
    return arg0;

label_0x382aa4: ;
    return DYCallSDK(dispatch_once, 0x88bc08, __global_block_0x385b2c);
}

// [0x382ab8..0x382b0c] // GlobalBlock struct @ 0x748f18 | Keys: DYInsChatShareReplyInputGlass, DYInsChatShareReplyInputGlassClear
DYVal __global_block_invoke_0x382ab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsChatShareReplyInputGlass", @"DYInsChatShareReplyInputGlassClear", @"分享视频回复输入框液态", __global_block_0x382b0c);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsChatShareReplyInputGlassClear", @"分享视频回复输入框液态", __global_block_0x382b0c);
    return r1;
}

// [0x382b0c..0x382b28] // GlobalBlock struct @ 0x748f38
DYVal __global_block_invoke_0x382b0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x382a60(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x382b20;
    r2 = hook_or_fn_0x382a90(r1, arg1, arg2, arg3);

label_0x382b20: ;
    return hook_or_fn_0x382b28();
}

// [0x382b28..0x382ba4]
DYVal hook_or_fn_0x382b28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88bc00, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x382b8c;

label_0x382b60: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x382b70;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x382ba4((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x382b64;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x382b60;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x382ba0;
    return r1;

label_0x382ba0: ;

label_0x382b64: ;
label_0x382b70: ;
label_0x382b8c: ;
    return (DYVal)DYVal();
}

// [0x382ba4..0x382fc8] // Keys: DYInsChatShareReplyInputGlass, DYInsChatShareReplyInputGlassClear | Refs: NSHashTable, NSString, UIBlurEffect, UIColor
DYVal hook_or_fn_0x382ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v2, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x382fb0;
    if (g_data_0x88bc00) goto label_0x382bf0;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88bc00 = r1;
    r2 = DYMsg(g_data_0x88bc00, @selector(addObject:), arg0);
    r3 = DKPrefBool(@"DYInsChatShareReplyInputGlass", v30, arg0, arg3);
    r4 = DKPrefBool(@"DYInsChatShareReplyInputGlassClear", v30, arg0, arg3);
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r6) goto label_0x382fa8;

label_0x382c98: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88bc00))) goto label_0x382ca8;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r8 & 1)) goto label_0x382f90;
    r9 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 > d12) goto label_0x382f90;
    r10 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r11 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d3 < 32) goto label_0x382f90;
    if (!(*DYVal(v8))[0]) goto label_0x382f8c;
    r12 = DYMsg((*DYVal(v8))[0], @selector(viewWithTag:), 0x52455047);
    if (!(r3 & 1)) goto label_0x382de0;
    r13 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r14 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d11 > d13) goto label_0x382f88;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg((*DYVal(v8))[0], @selector(setBackgroundColor:), r15);
    r17 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerRadius:), 32);
    r19 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (!r12) goto label_0x382dec;
    r21 = DYMsg(r12, @selector(accessibilityLabel));
    r22 = DYMsg(r21, @selector(integerValue));
    if (r22 != ((r4 == 0) ? 1 : (1 + 1))) goto label_0x382dec;
    r23 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r24 = DYMsg(r12, @selector(setFrame:), CGRectMake(32, 56, d2, d3));
    r25 = DYMsg(r12, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerRadius:), 32);
    r27 = DYMsg((*DYVal(v8))[0], @selector(sendSubviewToBack:), r12);
    goto label_0x382f88;

label_0x382de0: ;
    if (!r12) goto label_0x382f88;
    r28 = DYMsg(r12, @selector(removeFromSuperview));
    goto label_0x382f88;
    r29 = DYMsg(r12, @selector(removeFromSuperview));
    r30 = hook_or_fn_0x038560(r29, 26, 0, 0);
    if (!r30) goto label_0x382e5c;
    r31 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x382e5c;
    r32 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r31, 0, 0);
    if (!(r32 & 1)) goto label_0x382e5c;
    r33 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r31, 0);
    if (!r33) goto label_0x382e5c;
    r34 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r31, 0, 0);
    r35 = DYCallSDK(objc_opt_respondsToSelector, r33, r34, 0, 0);
    if (!(r35 & 1)) goto label_0x382e78;
    r36 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r34, 0, 0);
    r37 = DYMsg(r33, r36, 1);
    goto label_0x382e78;

label_0x382e5c: ;
    r38 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), v2);
    r39 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r38);
    r40 = DYMsg(r39, @selector(setTag:), 0x52455047);
    r41 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r42 = DYMsg(r39, @selector(setAccessibilityLabel:), r41);
    r43 = DYMsg(r39, @selector(setUserInteractionEnabled:), 0);
    r44 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r45 = DYMsg(r39, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r46 = DYMsg(r39, @selector(setAutoresizingMask:), 18);
    r47 = DYMsg(r39, @selector(setClipsToBounds:), 1);
    r48 = DYMsg(r39, @selector(layer));
    r49 = DYMsg(r48, @selector(setCornerRadius:), d0);
    r50 = DYMsg(r39, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r52 = DYMsg(r39, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderWidth:), d0);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), v3);
    r55 = DYMsg(r54, @selector(CGColor));
    r56 = DYMsg(r39, @selector(layer));
    r57 = DYMsg(r56, @selector(setBorderColor:), r55);
    r58 = DYMsg((*DYVal(v8))[0], @selector(insertSubview:atIndex:), r39, 0);
    if ((0 + 1) < r6) goto label_0x382c9c;
    r59 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r59) goto label_0x382c98;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x382fc4;
    return arg0;

label_0x382fc4: ;

label_0x382bf0: ;
label_0x382c9c: ;
label_0x382ca8: ;
label_0x382dec: ;
label_0x382e78: ;
label_0x382f88: ;
label_0x382f8c: ;
label_0x382f90: ;
label_0x382fa8: ;
label_0x382fb0: ;
    return (DYVal)DYVal();
}

// [0x382fc8..0x383020] // GlobalBlock struct @ 0x748ed8 | Keys: DYInsDanmakuInputGlass, DYInsDanmakuInputGlassClear
DYVal __global_block_invoke_0x382fc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsDanmakuInputGlass", @"DYInsDanmakuInputGlassClear", @"发送弹幕输入框液态", __global_block_0x383020);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsDanmakuInputGlassClear", @"发送弹幕输入框液态", __global_block_0x383020);
    return r1;
}

// [0x383020..0x38303c] // GlobalBlock struct @ 0x748ef8
DYVal __global_block_invoke_0x383020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x382a60(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x383034;
    r2 = hook_or_fn_0x382a90(r1, arg1, arg2, arg3);

label_0x383034: ;
    return hook_or_fn_0x38303c();
}

// [0x38303c..0x383054]
DYVal hook_or_fn_0x38303c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x383054, arg2, arg3);
}

// [0x383054..0x3832f8] // GlobalBlock struct @ 0x748f98 | Refs: AWECommentInputViewSwiftImpl.CommentInputContainerView, NSHashTable, UIApplication, UIWindowScene
DYVal __global_block_invoke_0x383054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(g_data_0x88eff8, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (!r2) goto label_0x3830f4;

label_0x3830a4: ;

label_0x3830a8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3830b8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x3830b8: ;
    r4 = DYMsg(v8[0], @selector(window));
    if (!r4) goto label_0x3830dc;
    r5 = hook_or_fn_0x3832f8(v8[0]);
    if ((0 + 1) < r2) goto label_0x3830a8;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (r6) goto label_0x3830a4;
    if (!DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView")) goto label_0x3832e0;
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(connectedScenes));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r9) goto label_0x3832dc;

label_0x383164: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x383178;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x383178: ;
    r11 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r11);
    if (!(r12 & 1)) goto label_0x3832c4;
    r13 = DYMsg(v8[0], @selector(windows));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (!r14) goto label_0x3832b4;

label_0x3831c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3831d4;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r16 & 1)) goto label_0x38329c;
    r17 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d8) goto label_0x38329c;
    r18 = DYMsg((*DYVal(v8))[0], @selector(subviews));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (!r19) goto label_0x383294;

label_0x383218: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x383228;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x383228: ;
    r21 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"));
    if (!(r21 & 1)) goto label_0x38327c;
    r22 = hook_or_fn_0x384108(v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"));
    if (!r22) goto label_0x38327c;
    if (g_data_0x88eff8) goto label_0x383270;
    r23 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eff8 = r23;
    r24 = DYMsg(g_data_0x88eff8, @selector(addObject:), v8[0]);
    r25 = hook_or_fn_0x3832f8(v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView"), v8[0]);
    if ((0 + 1) < r19) goto label_0x38321c;
    r26 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (r26) goto label_0x383218;
    if ((0 + 1) < r14) goto label_0x3831c8;
    r27 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (r27) goto label_0x3831c4;
    if ((0 + 1) < r18) goto label_0x38316c;
    r28 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r28) goto label_0x383164;
    if (stack_chk_guard != g_data_0x88eff8) goto label_0x3832f4;
    return r8;

label_0x3832f4: ;

label_0x3830dc: ;
label_0x3830f4: ;
label_0x38316c: ;
label_0x3831c8: ;
label_0x3831d4: ;
label_0x38321c: ;
label_0x383270: ;
label_0x38327c: ;
label_0x383294: ;
label_0x38329c: ;
label_0x3832b4: ;
label_0x3832c4: ;
label_0x3832dc: ;
label_0x3832e0: ;
    return (DYVal)DYVal();
}

// [0x3832f8..0x384108] // Keys: DYInsDanmakuInputGlassClear | Refs: NSMutableArray, UIButton, UIColor, UIVisualEffectView
DYVal hook_or_fn_0x3832f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188;
    DYVal local_0x120, local_0x160, local_0x1af, local_0x1b0, local_0x1f0, local_0x270, local_0x2f0, local_0x370, local_0x3f0, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v3, v30, v8, v9;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d15 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x3840ec;
    r1 = hook_or_fn_0x384108(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x3840ec;
    r2 = hook_or_fn_0x384390(r1, v30, arg2, arg3);
    r3 = DKPrefBool(@"DYInsDanmakuInputGlassClear", v30, arg2, arg3);
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x3f0, 16);
    if (!r5) goto label_0x38348c;

label_0x383388: ;

label_0x38338c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x38339c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x38339c: ;
    r7 = DYMsg(v8[0], @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7);
    r9 = DYMsg(r8, @selector(isEqualToString:), @"UIView");
    if (!r9) goto label_0x3833dc;
    r10 = DYMsg(v8[0], @selector(subviews));
    r11 = DYMsg(r10, @selector(count));
    if (!r11) goto label_0x3833ec;
    if ((0 + 1) < r5) goto label_0x38338c;
    goto label_0x38347c;
    r12 = DYMsg(v8[0], @selector(bounds));
    r13 = DYCallSDK(CGRectGetWidth, r12, @"UIView");
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, @"UIView");
    if (d8 < (d0 * d9)) goto label_0x3833e0;
    r16 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88beab, @"UIView");
    r17 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, @"UIView");
    if (!(r18 & 1)) goto label_0x383444;
    goto label_0x383458;

label_0x383444: ;
    r19 = DYMsg(v8[0], @selector(backgroundColor));

label_0x383458: ;
    r20 = hook_or_fn_0x38439c(r19, &local_0x1af);
    if (!(v8[0] & 1)) goto label_0x3833e0;
    goto label_0x38349c;
    r21 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x3f0, 16);
    if (r21) goto label_0x383388;
    r22 = hook_or_fn_0x38444c(arg0, &local_0x1af, &local_0x1b0, &local_0x3f0);
    goto label_0x3834a8;

label_0x3834a8: ;
    if (!r2) goto label_0x3834d8;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r24 = hook_or_fn_0x3846b0(arg0, r23);
    goto label_0x3834e0;

label_0x3834d8: ;
    r25 = hook_or_fn_0x38474c(arg0);
    r26 = DYMsg(arg0, @selector(subviews));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x370, 16);
    if (!r27) goto label_0x3840e4;

label_0x3835a8: ;

label_0x3835ac: ;
    if ((*DYVal(v8)) == v9) goto label_0x3835bc;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x3835bc: ;
    r29 = DYMsg(v8[0], @selector(class));
    r30 = DYCallSDK(NSStringFromClass, r29);
    r31 = DYMsg(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)), @selector(isEqualToString:), @"UIView");
    if (!r31) goto label_0x38363c;
    r32 = DYMsg(v8[0], @selector(subviews));
    r33 = DYMsg(r32, @selector(count));
    if (!r33) goto label_0x383614;
    goto label_0x38363c;
    r34 = DYMsg(v8[0], @selector(bounds));
    r35 = DYCallSDK(CGRectGetWidth, r34, @"UIView");
    r36 = DYMsg(arg0, @selector(bounds));
    r37 = DYCallSDK(CGRectGetWidth, r36, @"UIView");
    if (d9 >= (d0 * d1)) goto label_0x383ee4;

label_0x38363c: ;
    r38 = DYMsg(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)), @selector(containsString:), @"CommentInputViewMiddleContainer");
    if (!r38) goto label_0x383674;
    if (!r2) goto label_0x383780;
    r39 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r40 = hook_or_fn_0x3846b0(v8[0], r39, @"CommentInputViewMiddleContainer");
    goto label_0x383784;

label_0x383674: ;
    r41 = DYMsg(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)), @selector(containsString:), @"InputViewKeyboardLayoutView");
    if (!r41) goto label_0x3840c4;
    r42 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), v8[0]);
    r43 = DYMsg(r42, @selector(count));
    if (!r43) goto label_0x3840bc;
    if (0 > 23) goto label_0x3840bc;
    r44 = DYMsg(r42, @selector(firstObject));
    r45 = DYMsg(r42, @selector(removeObjectAtIndex:), 0);
    r46 = DYMsg(r44, @selector(class));
    r47 = DYCallSDK(NSStringFromClass, r46, 0);
    r48 = DYMsg(r47, @selector(isEqualToString:), @"AWEIMEmoticonPanelBoxView");
    if (r48) goto label_0x383bf4;
    r49 = DYMsg(r44, @selector(subviews));
    r50 = DYMsg(r49, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1f0, 16);
    if (!r50) goto label_0x38376c;

label_0x383720: ;

label_0x383724: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x383734;
    r51 = DYCallSDK(objc_enumerationMutation, r49);

label_0x383734: ;
    r52 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r52);
    if ((r53 & 1)) goto label_0x383750;
    r54 = DYMsg(r42, @selector(addObject:), v8[0]);
    if ((0 + 1) < r50) goto label_0x383724;
    r55 = DYMsg(r49, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1f0, 16);
    if (r55) goto label_0x383720;

label_0x38376c: ;
    goto label_0x3836a0;
    r56 = hook_or_fn_0x38474c(r49);
    r57 = DYMsg(r49, @selector(bounds));
    r58 = DYCallSDK(CGRectGetWidth, r57);
    r59 = DYMsg(r49, @selector(subviews));
    r60 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2f0, 16);
    if (!r60) goto label_0x383be8;

label_0x3837d4: ;

label_0x3837dc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3837ec;
    r61 = DYCallSDK(objc_enumerationMutation, r59);

label_0x3837ec: ;
    r62 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r63 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r62);
    if ((r63 & 1)) goto label_0x383bcc;
    r64 = DYMsg(v8[0], @selector(class));
    r65 = DYCallSDK(NSStringFromClass, r64, r62);
    r66 = DYMsg(((r65 == 0) ? DYVal(r44 ) : DYVal(r65)), @selector(isEqualToString:), r42);
    if (!r66) goto label_0x3838c8;
    r67 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88beac, r42);
    r68 = DYMsg(v8[0], @selector(subviews));
    r69 = DYMsg(r68, @selector(count));
    if (!r69) goto label_0x383acc;
    r70 = DYMsg(v8[0], @selector(subviews));
    r71 = DYMsg(r70, @selector(count));
    if (r71 != 1) goto label_0x383b6c;
    r72 = DYMsg(v8[0], @selector(subviews));
    r73 = DYMsg(r72, @selector(firstObject));
    if (r73 == r67) goto label_0x383ad0;
    goto label_0x383bc0;

label_0x3838c8: ;
    r74 = DYMsg(v8[0], @selector(isEqualToString:), @"AWEElementStackView");
    if (!r74) goto label_0x383bc8;
    r75 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r67);
    r76 = DYMsg(r75, @selector(count));
    if (!r76) goto label_0x383ac0;
    if (0 > 19) goto label_0x383ac0;
    r77 = DYMsg(r75, @selector(firstObject));
    r78 = DYMsg(r75, @selector(removeObjectAtIndex:), 0);
    r79 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, r77, r79, 0);
    if (!(r80 & 1)) goto label_0x383978;
    r81 = DYMsg(r77, @selector(bounds));
    r82 = DYCallSDK(CGRectGetWidth, r81, r79, 0);
    r83 = DYMsg(r77, @selector(bounds));
    r84 = DYCallSDK(CGRectGetHeight, r83, r79, 0);
    r85 = DYMsg(r77, @selector(accessibilityLabel));
    r86 = DYMsg(r85, @selector(containsString:), @"弹幕");
    if (!(r86 & 1)) goto label_0x3839f8;
    goto label_0x383a38;
    r87 = DYMsg(r77, @selector(subviews));
    r88 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x270, 16);
    if (!r88) goto label_0x383ab0;

label_0x3839a8: ;

label_0x3839ac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3839bc;
    r89 = DYCallSDK(objc_enumerationMutation, r87);

label_0x3839bc: ;
    r90 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r91 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r90);
    if ((r91 & 1)) goto label_0x3839d4;
    r92 = DYMsg(r75, @selector(addObject:), v8[0]);
    if ((0 + 1) < r88) goto label_0x3839ac;
    r93 = DYMsg(r87, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x270, 16);
    if (r93) goto label_0x3839a8;
    goto label_0x383ab0;
    if (d9 > 32) goto label_0x383a1c;
    if (48 <= d13) goto label_0x383a24;

label_0x383a1c: ;
    goto label_0x383a38;

label_0x383a24: ;
    r94 = DYMsg(r67, @selector(frame));
    r95 = DYCallSDK(CGRectGetMinX, r94);
    if (!(d0 > 32)) goto label_0x383ab0;
    if (d9 < d12) goto label_0x383ab0;
    if (!r2) goto label_0x383a9c;
    r96 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r97 = hook_or_fn_0x3846b0(r77, r96);
    r98 = DYMsg(r77, @selector(bounds));
    r99 = hook_or_fn_0x3847cc(r77, r96, (d0 > 32));
    r100 = hook_or_fn_0x384c28(r77, r96, (d0 > 32));
    goto label_0x383aac;

label_0x383a9c: ;
    r101 = hook_or_fn_0x384c8c(r77);
    r102 = hook_or_fn_0x38474c(r77);

label_0x383aac: ;

label_0x383ab0: ;
    goto label_0x383904;
    goto label_0x383b74;

label_0x383ad0: ;
    r103 = DYMsg((d0 > 32), @selector(bounds));
    r104 = DYCallSDK(CGRectGetWidth, r103);
    r105 = DYMsg((d0 > 32), @selector(bounds));
    r106 = DYCallSDK(CGRectGetHeight, r105);
    if (d0 >= d15) goto label_0x383b7c;
    if (d9 < d0) goto label_0x383bb4;
    if (!r2) goto label_0x383ba4;
    r107 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r108 = hook_or_fn_0x3846b0((d0 > 32), r107);
    r109 = DYMsg((d0 > 32), @selector(bounds));
    r110 = hook_or_fn_0x3847cc((d0 > 32), r107, (d0 > 32));
    r111 = hook_or_fn_0x384c28((d0 > 32), r107, (d0 > 32));
    goto label_0x383bb4;

label_0x383b74: ;
    goto label_0x383bc0;

label_0x383b7c: ;
    if (!r2) goto label_0x383bac;
    r112 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r113 = hook_or_fn_0x3846b0((d0 > 32), r112);
    goto label_0x383bb4;

label_0x383ba4: ;
    r114 = hook_or_fn_0x384c8c((d0 > 32));

label_0x383bac: ;
    r115 = hook_or_fn_0x38474c((d0 > 32));

label_0x383bb4: ;
    if ((0 + 1) < r60) goto label_0x3837dc;
    r116 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2f0, 16);
    if (r116) goto label_0x3837d4;
    goto label_0x3840c4;
    if (!@"") goto label_0x3840b4;
    if (!(r2 & 1)) goto label_0x383f14;
    r117 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r118 = hook_or_fn_0x3846b0(@"", r117, &local_0x120, &local_0x2f0);
    r119 = DYMsg(@"", @selector(superview));
    if (!r119) goto label_0x383c98;
    r120 = DYMsg(r119, @selector(class));
    r121 = DYCallSDK(NSStringFromClass, r120, r117, &local_0x120, &local_0x2f0);
    r122 = DYMsg(r121, @selector(containsString:), @"InputViewKeyboardLayoutView");
    if ((r122 & 1)) goto label_0x383c98;
    r123 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r124 = hook_or_fn_0x3846b0(r119, r123, @"InputViewKeyboardLayoutView", &local_0x2f0);
    r125 = DYMsg(r119, @selector(superview));
    if (r125) goto label_0x383c40;
    r126 = DYMsg(@"", @selector(bounds));
    r127 = DYCallSDK(CGRectGetWidth, r126, r123, @"InputViewKeyboardLayoutView", &local_0x2f0);
    r128 = DYCallSDK(CGRectGetHeight, r127, r123, @"InputViewKeyboardLayoutView", &local_0x2f0);
    if (d8 < 120) goto label_0x383d08;
    r129 = hook_or_fn_0x3847cc(@"", r125, r125, &local_0x2f0);
    r130 = hook_or_fn_0x384c28(@"", r125, r125, &local_0x2f0);
    r131 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), @"");
    r132 = DYMsg(r131, @selector(count));
    if (!r132) goto label_0x3840b0;
    if (0 > 0x4f) goto label_0x3840b0;
    r133 = DYMsg(r131, @selector(firstObject));
    r134 = DYMsg(r131, @selector(removeObjectAtIndex:), 0);
    r135 = DYMsg(r133, @selector(class));
    r136 = DYCallSDK(NSStringFromClass, r135, r125, 0, &local_0x2f0);
    r137 = DYMsg(((r136 == 0) ? DYVal(@"" ) : DYVal(r136)), @selector(containsString:), @"EmoticonThemesCollectionView");
    if (!r137) goto label_0x383dc4;
    r138 = DYMsg(r133, @selector(layer));
    r139 = DYMsg(r138, @selector(setCornerRadius:), 26);
    r140 = DYMsg(r133, @selector(layer));
    r141 = DYMsg(r140, @selector(setCornerCurve:), @"EmoticonThemesCollectionView");
    r142 = DYMsg(r133, @selector(setClipsToBounds:), 1);
    goto label_0x383e20;

label_0x383dc4: ;
    r143 = DYMsg(r75[0xcc8], @selector(class));
    r144 = DYCallSDK(objc_opt_isKindOfClass, r133, r143);
    if (!(r144 & 1)) goto label_0x383e20;
    r145 = DYMsg(r133, @selector(accessibilityLabel));
    r146 = DYMsg(r145, @selector(isEqualToString:), @"删除");
    if (!r146) goto label_0x383e20;
    r147 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"删除", v3);
    r148 = hook_or_fn_0x3846b0(r133, r147, @"删除");
    r149 = DYMsg(r133, @selector(subviews));
    r150 = DYMsg(r149, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x3f0, 16);
    if (!r150) goto label_0x383ec0;

label_0x383e54: ;

label_0x383e58: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x383e68;
    r151 = DYCallSDK(objc_enumerationMutation, r149);

label_0x383e68: ;
    r152 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r153 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r152);
    if ((r153 & 1)) goto label_0x383ea8;
    r154 = DYMsg(v8[0], @selector(class));
    r155 = DYCallSDK(NSStringFromClass, r154, r152);
    r156 = DYMsg(r155, @selector(containsString:), @"EmoticonFullImageAlpha");
    if ((r156 & 1)) goto label_0x383ea8;
    r157 = DYMsg(r131, @selector(addObject:), v8[0]);
    if ((0 + 1) < r150) goto label_0x383e58;
    r158 = DYMsg(r149, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x3f0, 16);
    if (r158) goto label_0x383e54;

label_0x383ec0: ;
    goto label_0x383d20;

label_0x383ee4: ;
    if (!r2) goto label_0x383f0c;
    r159 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r160 = hook_or_fn_0x3846b0(r131, r159);
    goto label_0x3840c4;
    r161 = hook_or_fn_0x38474c(r131, r159);
    goto label_0x3840c4;

label_0x383f14: ;
    r162 = hook_or_fn_0x384c8c(@"");
    r163 = hook_or_fn_0x38474c(@"");
    r164 = DYMsg(@"", @selector(superview));
    if (!r164) goto label_0x383f7c;
    r165 = DYMsg(r164, @selector(class));
    r166 = DYCallSDK(NSStringFromClass, r165);
    r167 = DYMsg(r166, @selector(containsString:), @"InputViewKeyboardLayoutView");
    if ((r167 & 1)) goto label_0x383f7c;
    r168 = hook_or_fn_0x38474c(r164, @"InputViewKeyboardLayoutView");
    r169 = DYMsg(r164, @selector(superview));
    if (r169) goto label_0x383f3c;
    r170 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), @"");
    r171 = DYMsg(r170, @selector(count));
    if (!r171) goto label_0x3840b0;
    if (0 > 59) goto label_0x3840b0;
    r172 = DYMsg(r170, @selector(firstObject));
    r173 = DYMsg(r170, @selector(removeObjectAtIndex:), 0);
    r174 = DYCallSDK(objc_getAssociatedObject, r172, 0x88beaa, 0);
    if (!r174) goto label_0x383fe8;
    r175 = hook_or_fn_0x38474c(r172, 0x88beaa, 0);
    r176 = DYMsg(r172, @selector(class));
    r177 = DYCallSDK(NSStringFromClass, r176, 0x88beaa, 0);
    r178 = DYMsg(r177, @selector(containsString:), @"EmoticonThemesCollectionView");
    if (!r178) goto label_0x384024;
    r179 = DYMsg(r172, @selector(layer));
    r180 = DYMsg(r179, @selector(setCornerRadius:), 0.0);
    r181 = DYMsg(r172, @selector(subviews));
    r182 = DYMsg(r181, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x3f0, 16);
    if (!r182) goto label_0x384098;

label_0x384054: ;

label_0x384058: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x384068;
    r183 = DYCallSDK(objc_enumerationMutation, r181);

label_0x384068: ;
    r184 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r185 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r184);
    if ((r185 & 1)) goto label_0x384080;
    r186 = DYMsg(r170, @selector(addObject:), v8[0]);
    if ((0 + 1) < r182) goto label_0x384058;
    r187 = DYMsg(r181, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x3f0, 16);
    if (r187) goto label_0x384054;

label_0x384098: ;
    goto label_0x383f9c;
    if ((r170 + 1) < v8) goto label_0x3835ac;
    r188 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x370, 16);
    if (r188) goto label_0x3835a8;
    if (stack_chk_guard != v8) goto label_0x384104;
    return arg0;

label_0x384104: ;

label_0x3833dc: ;
label_0x3833e0: ;
label_0x3833ec: ;
label_0x38347c: ;
label_0x38348c: ;
label_0x38349c: ;
label_0x3834e0: ;
label_0x383614: ;
label_0x3836a0: ;
label_0x383750: ;
label_0x383780: ;
label_0x383784: ;
label_0x383904: ;
label_0x383978: ;
label_0x3839d4: ;
label_0x3839f8: ;
label_0x383a38: ;
label_0x383ac0: ;
label_0x383acc: ;
label_0x383b6c: ;
label_0x383bc0: ;
label_0x383bc8: ;
label_0x383bcc: ;
label_0x383be8: ;
label_0x383bf4: ;
label_0x383c40: ;
label_0x383c98: ;
label_0x383d08: ;
label_0x383d20: ;
label_0x383e20: ;
label_0x383ea8: ;
label_0x383f0c: ;
label_0x383f3c: ;
label_0x383f7c: ;
label_0x383f9c: ;
label_0x383fe8: ;
label_0x384024: ;
label_0x384080: ;
label_0x3840b0: ;
label_0x3840b4: ;
label_0x3840bc: ;
label_0x3840c4: ;
label_0x3840e4: ;
label_0x3840ec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIAuthorWrenchWindow

@implementation DIAuthorWrenchWindow

// [0x380534..0x380570]
- (BOOL)canBecomeKeyWindow {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(rootViewController));
    r2 = DYMsg(r1, @selector(presentedViewController));
    return (r2 != 0);
}

// [0x380570..0x38065c]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    r1 = DYMsg(self, @selector(rootViewController));
    r2 = DYMsg(objc_getClass("DIAuthorWrenchViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, pointInside, withEvent);
    if (!(r3 & 1)) goto label_0x3805f4;
    r4 = DYMsg(self, @selector(rootViewController));
    if (!r4) goto label_0x3805f8;
    r5 = DYMsg(r4, @selector(capturesFullScreenTouches));
    if (!r5) goto label_0x380600;
    r6 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIAuthorWrenchWindow")), @selector(pointInside:withEvent:), pointInside, withEvent);
    goto label_0x380638;

label_0x3805f8: ;
    goto label_0x38063c;

label_0x380600: ;
    r7 = DYMsg(r4, @selector(wrenchBtn));
    r8 = DYMsg(r7, @selector(convertPoint:fromView:), 0, v3);
    r9 = DYMsg(r4, @selector(wrenchBtn));
    r10 = DYMsg(r9, @selector(pointInside:withEvent:), pointInside, v3);
    return r10;

label_0x3805f4: ;
label_0x380638: ;
label_0x38063c: ;
    return (BOOL)DYVal();
}

// [0x38065c..0x380754]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v3;
    r1 = DYMsg(self, @selector(rootViewController));
    r2 = DYMsg(objc_getClass("DIAuthorWrenchViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, hitTest, withEvent);
    if (!(r3 & 1)) goto label_0x3806b0;
    r4 = DYMsg(self, @selector(rootViewController));
    goto label_0x3806b4;

label_0x3806b0: ;
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIAuthorWrenchWindow")), @selector(hitTest:withEvent:), hitTest, v3);
    r6 = DYMsg(0, @selector(capturesFullScreenTouches));
    if (!r6) goto label_0x38070c;
    if (r5) goto label_0x380738;
    r7 = DYMsg(0, @selector(view));
    goto label_0x380740;

label_0x38070c: ;
    if (!r5) goto label_0x380730;
    r8 = DYMsg(0, @selector(view));
    if (r5 != r7) goto label_0x380738;

label_0x380730: ;
    goto label_0x380740;
    return r5;

label_0x3806b4: ;
label_0x380738: ;
label_0x380740: ;
    return (id)DYVal();
}

@end
