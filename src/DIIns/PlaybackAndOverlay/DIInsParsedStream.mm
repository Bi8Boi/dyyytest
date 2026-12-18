// ============================================================================
//  DIInsParsedStream.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsParsedStream : NSObject
//  Layout    : Binary Class @ 0x887488 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 9 helper/hook funcs
//  Class Refs: AWECommentBelongData, AWECommentPanelConfig, AWECommentPanelParams, AWEPlayInteractionViewController, HTSServiceCenter, NSMutableArray, NSString, UIColor (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3a5e20..0x3a5ee0]
DYVal hook_or_fn_0x3a5e20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x18, local_0x20, local_0x8;
    DYVal v29;
    double d0 = 0.0;
    if (!arg0) goto label_0x3a5e64;
    r1 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), (v29 - 0x18), &local_0x20, &local_0x18, &local_0x10);
    if (!r1) goto label_0x3a5e6c;
    if (d0 <= 0.08) goto label_0x3a5e94;

label_0x3a5e64: ;
    goto label_0x3a5ed0;
    r2 = DYMsg(arg0, @selector(getWhite:alpha:), &local_0x8, &local_0x10);
    if (!r2) goto label_0x3a5ed0;
    if (d0 > 0.08) goto label_0x3a5ed0;
    goto label_0x3a5ec0;

label_0x3a5e94: ;

label_0x3a5ec0: ;
    return (d0 > 0.65);

label_0x3a5e6c: ;
label_0x3a5ed0: ;
    return (DYVal)DYVal();
}

// [0x3a5ee0..0x3a5fa0]
DYVal hook_or_fn_0x3a5ee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x18, local_0x20, local_0x8;
    DYVal v29;
    double d0 = 0.0;
    if (!arg0) goto label_0x3a5f24;
    r1 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), (v29 - 0x18), &local_0x20, &local_0x18, &local_0x10);
    if (!r1) goto label_0x3a5f2c;
    if (d0 <= 0.08) goto label_0x3a5f54;

label_0x3a5f24: ;
    goto label_0x3a5f90;
    r2 = DYMsg(arg0, @selector(getWhite:alpha:), &local_0x8, &local_0x10);
    if (!r2) goto label_0x3a5f90;
    if (d0 > 0.08) goto label_0x3a5f90;
    goto label_0x3a5f80;

label_0x3a5f54: ;

label_0x3a5f80: ;
    return (d0 > 0.48);

label_0x3a5f2c: ;
label_0x3a5f90: ;
    return (DYVal)DYVal();
}

// [0x3a5fa0..0x3a600c] // Refs: UIColor
DYVal hook_or_fn_0x3a5fa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a6000;
    if (arg0[0x28] != 1) goto label_0x3a5fe8;
    r3 = hook_or_fn_0x3a5ee0(arg1, r1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3a5ff0;
    if ((arg0[0x28] & 1)) goto label_0x3a5ffc;
    r4 = hook_or_fn_0x3a5e20(arg1, r1, arg2, arg3);
    if (!r4) goto label_0x3a5ffc;

label_0x3a5ff0: ;
    *(arg0[0x20][0x8] + 0x18) = 1;
    *v4 = 1;

label_0x3a6000: ;
    return arg1;

label_0x3a5fe8: ;
label_0x3a5ffc: ;
    return (DYVal)DYVal();
}

// [0x3a600c..0x3a6078] // Refs: UIColor
DYVal hook_or_fn_0x3a600c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a606c;
    if (arg0[0x30] != 1) goto label_0x3a6054;
    r3 = hook_or_fn_0x3a5ee0(arg1, r1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3a605c;
    if ((arg0[0x30] & 1)) goto label_0x3a6068;
    r4 = hook_or_fn_0x3a5e20(arg1, r1, arg2, arg3);
    if (!r4) goto label_0x3a6068;
    r5 = DYMsg(r4, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), arg3, arg2);

label_0x3a606c: ;
    return arg1;

label_0x3a6054: ;
label_0x3a605c: ;
label_0x3a6068: ;
    return (DYVal)DYVal();
}

// [0x3a6078..0x3a6164]
DYVal hook_or_fn_0x3a6078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8, w1;
    if (!arg0) goto label_0x3a6120;
    r1 = DYMsg(arg0, @selector(valueForKey:), @"tabBarHiddenTask");
    if (!r1) goto label_0x3a6120;
    r2 = DYMsg(@[@"cancel", @"finish", @"invalidate", @"end"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x3a611c;

label_0x3a60d8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3a60e8;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"cancel", @"finish", @"invalidate", @"end"]);
    r4 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r1, r4);
    if ((r5 & 1)) goto label_0x3a6114;
    if ((0 + 1) < r2) goto label_0x3a60dc;
    r6 = DYMsg(@[@"cancel", @"finish", @"invalidate", @"end"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x3a60d8;
    goto label_0x3a611c;
    r7 = DYMsg(r1, r4, &local_0x0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3a6134;
    return arg0;

label_0x3a6134: ;
    goto label_0x3a6150;
    goto label_0x3a6150;
    goto label_0x3a6150;
    goto label_0x3a6150;

label_0x3a6148: ;
    r8 = __Unwind_Resume();
    goto label_0x3a6150;

label_0x3a6150: ;
    if (w1 != 1) goto label_0x3a6148;
    r9 = DYCallSDK(objc_begin_catch);
    r10 = DYCallSDK(objc_end_catch, r9);
    goto label_0x3a6120;

label_0x3a60dc: ;
label_0x3a60e8: ;
label_0x3a6114: ;
label_0x3a611c: ;
label_0x3a6120: ;
    return (DYVal)DYVal();
}

// [0x3a6164..0x3a6a48] // Refs: AWECommentBelongData, AWECommentPanelConfig, AWECommentPanelParams, AWEPlayInteractionViewController
DYVal hook_or_fn_0x3a6164(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108;
    DYVal local_0x30, local_0x60, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v1, v2, v30, v8, w1;
    if (!arg0) goto label_0x3a6234;
    r1 = hook_or_fn_0x3a2d8c(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x3a636c;
    r2 = DYCallSDK(NSProtocolFromString, @"AWECommentModuleService", arg1, v30, arg3);
    if (!DYCallSDK(NSClassFromString, @"HTSServiceCenter")) goto label_0x3a623c;
    if (!r2) goto label_0x3a623c;
    r3 = DYCallSDK(NSSelectorFromString, @"defaultCenter", arg1, v30, arg3);
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"HTSServiceCenter"), r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x3a623c;
    r5 = DYCallSDK(NSSelectorFromString, @"defaultCenter", r3, v30, arg3);
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"HTSServiceCenter"), r5, v30);
    r7 = DYCallSDK(NSSelectorFromString, @"getService:", r5, v30, arg3);
    if (!r6) goto label_0x3a6454;
    r8 = DYCallSDK(objc_opt_respondsToSelector, r6, r7, v30, arg3);
    if (!(r8 & 1)) goto label_0x3a6454;
    r9 = DYMsg(r6, r7, r2);
    goto label_0x3a6458;

label_0x3a6234: ;
    goto label_0x3a6974;

label_0x3a6240: ;
    r10 = DYMsg(r1, @selector(rootViewController));
    if (!r10) goto label_0x3a6374;
    if (!DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController")) goto label_0x3a6374;
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r10);
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x3a637c;
    if (0 == 0x78) goto label_0x3a637c;
    r13 = DYMsg(r11, @selector(firstObject));
    r14 = DYMsg(r11, @selector(removeObjectAtIndex:), 0);
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), 0);
    if ((r15 & 1)) goto label_0x3a6380;
    r16 = DYMsg(r13, @selector(childViewControllers));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0xf0, 16);
    if (!r17) goto label_0x3a6320;

label_0x3a62e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3a62f8;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x3a62f8: ;
    r19 = DYMsg(r11, @selector(addObject:), v8[0]);
    if ((0 + 1) < r17) goto label_0x3a62ec;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0xf0, 16);
    if (r20) goto label_0x3a62e8;
    r21 = DYMsg(r13, @selector(presentedViewController));
    if (((r21 == 0) & 1)) goto label_0x3a6360;
    r22 = DYMsg(r13, @selector(presentedViewController));
    r23 = DYMsg(r11, @selector(addObject:), r22);
    goto label_0x3a6288;

label_0x3a636c: ;
    goto label_0x3a6970;

label_0x3a6374: ;
    goto label_0x3a6384;

label_0x3a637c: ;
    if (!0) goto label_0x3a643c;
    r24 = DYCallSDK(NSSelectorFromString, @"commentVC");
    r25 = DYCallSDK(objc_opt_respondsToSelector, 0, r24);
    if (!(r25 & 1)) goto label_0x3a643c;
    r26 = DYCallSDK(NSSelectorFromString, @"commentVC", r24);
    r27 = DYMsg(0, r26, v2);
    r28 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x3a64c8;
    r30 = hook_or_fn_0x3a6a48(r27, @"model");
    r31 = hook_or_fn_0x3a6a48(r27, @"generalModel");
    goto label_0x3a64d4;

label_0x3a643c: ;

label_0x3a644c: ;
    goto label_0x3a6964;

label_0x3a6454: ;

label_0x3a6458: ;
    r32 = DYCallSDK(NSSelectorFromString, @"commentListViewControllerWithData:params:config:");
    if (!0) goto label_0x3a64c0;
    r33 = DYCallSDK(objc_opt_respondsToSelector, 0, r32);
    if (!(r33 & 1)) goto label_0x3a64c0;
    if (!DYCallSDK(NSClassFromString, @"AWECommentBelongData")) goto label_0x3a64f4;
    r34 = DYCallSDK(NSSelectorFromString, @"initWithAwemeModel:", r32);
    r35 = DYMsg(DYCallSDK(NSClassFromString, @"AWECommentBelongData"), @selector(instancesRespondToSelector:), r34);
    if (!r35) goto label_0x3a64fc;
    r36 = DYCallSDK(NSSelectorFromString, @"initWithAwemeModel:", r32, r34);
    r37 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWECommentBelongData"), @selector(alloc)), r36, arg0);
    goto label_0x3a6530;

label_0x3a64c0: ;
    goto label_0x3a6678;

label_0x3a64c8: ;
    if (!0) goto label_0x3a64e8;
    goto label_0x3a6694;

label_0x3a64e8: ;
    goto label_0x3a6964;

label_0x3a64f4: ;
    goto label_0x3a65a8;
    r38 = DYCallSDK(NSSelectorFromString, @"initWithAweme:");
    r39 = DYMsg(DYCallSDK(NSClassFromString, @"AWECommentBelongData"), @selector(instancesRespondToSelector:), r38);
    if (!r39) goto label_0x3a6538;
    r40 = DYCallSDK(NSSelectorFromString, @"initWithAweme:", r38);
    r41 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWECommentBelongData"), @selector(alloc)), r40, arg0);
    goto label_0x3a6544;

label_0x3a6538: ;
    r42 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWECommentBelongData"), @selector(alloc)), @selector(init));

label_0x3a6544: ;
    if (!r42) goto label_0x3a65a8;
    r43 = DYCallSDK(NSSelectorFromString, @"setAwemeModel:");
    r44 = DYCallSDK(objc_opt_respondsToSelector, r42, r43);
    if (!(r44 & 1)) goto label_0x3a6568;
    r45 = DYCallSDK(NSSelectorFromString, @"setAwemeModel:", r43);
    r46 = DYMsg(r42, r45, arg0);
    r47 = DYCallSDK(NSSelectorFromString, @"setModel:", r45, arg0);
    r48 = DYCallSDK(objc_opt_respondsToSelector, r42, r47, arg0);
    if (!(r48 & 1)) goto label_0x3a6588;
    r49 = DYCallSDK(NSSelectorFromString, @"setModel:", r47, arg0);
    r50 = DYMsg(r42, r49, arg0);
    r51 = DYCallSDK(NSSelectorFromString, @"setGeneralModel:", r49, arg0);
    r52 = DYCallSDK(objc_opt_respondsToSelector, r42, r51, arg0);
    if (!(r52 & 1)) goto label_0x3a65a8;
    r53 = DYCallSDK(NSSelectorFromString, @"setGeneralModel:", r51, arg0);
    r54 = DYMsg(r42, r53, arg0);

label_0x3a65a8: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelParams")) goto label_0x3a6600;
    r55 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWECommentPanelParams"), @selector(alloc)), @selector(init));
    if (!r55) goto label_0x3a6604;
    r56 = DYCallSDK(NSSelectorFromString, @"setEnterFrom:");
    r57 = DYCallSDK(objc_opt_respondsToSelector, r55, r56);
    if (!(r57 & 1)) goto label_0x3a65e0;
    r58 = DYCallSDK(NSSelectorFromString, @"setEnterFrom:", r56);
    r59 = DYMsg(r55, r58, @"homepage_hot");
    r60 = DYCallSDK(NSSelectorFromString, @"setReferString:", r58, @"homepage_hot");
    r61 = DYCallSDK(objc_opt_respondsToSelector, r55, r60, @"homepage_hot");
    if (!(r61 & 1)) goto label_0x3a6604;
    r62 = DYCallSDK(NSSelectorFromString, @"setReferString:", r60, @"homepage_hot");
    r63 = DYMsg(r55, r62, @"homepage_hot");
    goto label_0x3a6604;

label_0x3a6600: ;

label_0x3a6604: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelConfig")) goto label_0x3a6620;
    r64 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWECommentPanelConfig"), @selector(alloc)), @selector(init));
    goto label_0x3a6624;

label_0x3a6620: ;
    r65 = DYMsg(0, 0, r42);
    r66 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, r65, r66, r42, 0);
    if (!(r67 & 1)) goto label_0x3a6664;
    goto label_0x3a6668;

label_0x3a6664: ;
    if (!0) goto label_0x3a6240;
    r68 = DYCallSDK(NSSelectorFromString, @"setModel:");
    r69 = DYCallSDK(objc_opt_respondsToSelector, 0, r68);
    if (!(r69 & 1)) goto label_0x3a66ac;
    r70 = DYMsg(0, r68, arg0);
    r71 = DYCallSDK(NSSelectorFromString, @"setGeneralModel:", r68, arg0);
    r72 = DYCallSDK(objc_opt_respondsToSelector, 0, r71, arg0);
    if (!(r72 & 1)) goto label_0x3a66c4;
    r73 = DYMsg(0, r71, arg0);
    r74 = DYCallSDK(NSSelectorFromString, @"setReferString:", r71, arg0);
    r75 = DYCallSDK(objc_opt_respondsToSelector, 0, r74, arg0);
    if (!(r75 & 1)) goto label_0x3a66e4;
    r76 = DYMsg(0, r74, @"homepage_hot");
    r77 = DYCallSDK(NSSelectorFromString, @"setEnterFrom:", r74, @"homepage_hot");
    r78 = DYCallSDK(objc_opt_respondsToSelector, 0, r77, @"homepage_hot");
    if (!(r78 & 1)) goto label_0x3a6704;
    r79 = DYMsg(0, r77, @"homepage_hot");
    r80 = DYCallSDK(objc_setAssociatedObject, 0, 0x88bec6, kCFBooleanTrue, 1);
    if ((0 & 1)) goto label_0x3a672c;
    g_data_0x88f2a0 = 0;

label_0x3a672c: ;
    *&local_0xf0 = /* weak */ 0;
    r81 = DYCallSDK(NSSelectorFromString, @"setDidCompleteDismissBlock:", &local_0xf0);
    r82 = DYCallSDK(objc_opt_respondsToSelector, 0, r81);
    if (!(r82 & 1)) goto label_0x3a67c0;
    r83 = DYMsg(0, r81, &local_0x60);

label_0x3a67c0: ;
    if ((0 & 1)) goto label_0x3a6834;
    r84 = DYMsg(0, @selector(parentViewController));
    if (r84) goto label_0x3a6830;
    r85 = DYMsg(r1, @selector(rootViewController));
    if (((r85 == 0) & 1)) goto label_0x3a6834;
    r86 = DYMsg(r1, @selector(rootViewController));
    r87 = DYMsg(r86, @selector(addChildViewController:), 0);
    r88 = DYMsg(r1, @selector(rootViewController));
    r89 = DYMsg(0, @selector(didMoveToParentViewController:), r88);

label_0x3a6834: ;
    r90 = DYCallSDK(NSSelectorFromString, @"showOnView:animated:refresh:completion:");
    r91 = DYCallSDK(NSSelectorFromString, @"showOnView:completion:");
    r92 = DYCallSDK(objc_opt_respondsToSelector, 0, r90);
    if (!(r92 & 1)) goto label_0x3a6878;
    r93 = DYMsg(0, r90, r1);
    goto label_0x3a6890;

label_0x3a6878: ;
    r94 = DYCallSDK(objc_opt_respondsToSelector, 0, r91);
    if (!(r94 & 1)) goto label_0x3a6944;
    r95 = DYMsg(0, r91, r1);
    r96 = (DYVal(&local_0x30[0x10]))(&local_0x30, r91, r1, 0);
    r97 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30, r1, 0);
    r98 = DYMsg(0, @selector(class));
    r99 = DYCallSDK(NSStringFromClass, r98, &local_0x30, r1, 0);
    r100 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"native ok borrowed=%d cls=%@");
    r101 = hook_or_fn_0x3748f8(@"comment_open", r100, @"native ok borrowed=%d cls=%@", 0);
    goto label_0x3a6948;

label_0x3a6944: ;
    if (stack_chk_guard != v8) goto label_0x3a69a0;
    return 0;

label_0x3a69a0: ;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a69f4;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a6a2c;
    goto label_0x3a69e8;
    goto label_0x3a69e8;
    goto label_0x3a69e8;
    goto label_0x3a6a2c;
    goto label_0x3a69f4;
    goto label_0x3a6a00;
    goto label_0x3a69f4;

label_0x3a6a00: ;
    if (v1 != 1) goto label_0x3a6a44;
    r102 = DYCallSDK(objc_begin_catch, v0);
    r103 = DYCallSDK(objc_end_catch, r102);
    goto label_0x3a644c;
    if (w1 != 1) goto label_0x3a6a44;
    r104 = DYCallSDK(objc_begin_catch, r103);
    r105 = DYCallSDK(objc_end_catch, 0);
    goto label_0x3a6440;
    if (w1 != 1) goto label_0x3a6a44;
    r106 = DYCallSDK(objc_begin_catch, r105);
    r107 = DYCallSDK(objc_end_catch, r106);
    goto label_0x3a6240;
    r108 = __Unwind_Resume(r107);

label_0x3a623c: ;
label_0x3a6288: ;
label_0x3a62ec: ;
label_0x3a6320: ;
label_0x3a6360: ;
label_0x3a6380: ;
label_0x3a6384: ;
label_0x3a6440: ;
label_0x3a64d4: ;
label_0x3a64fc: ;
label_0x3a6530: ;
label_0x3a6568: ;
label_0x3a6588: ;
label_0x3a65e0: ;
label_0x3a6624: ;
label_0x3a6668: ;
label_0x3a6678: ;
label_0x3a6694: ;
label_0x3a66ac: ;
label_0x3a66c4: ;
label_0x3a66e4: ;
label_0x3a6704: ;
label_0x3a6830: ;
label_0x3a6890: ;
label_0x3a6948: ;
label_0x3a6964: ;
label_0x3a6970: ;
label_0x3a6974: ;
label_0x3a69e8: ;
label_0x3a69f4: ;
label_0x3a6a2c: ;
label_0x3a6a44: ;
    return (DYVal)DYVal();
}

// [0x3a6a48..0x3a6abc]
DYVal hook_or_fn_0x3a6a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x3a6aa0;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3a6aa0;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3a6aa0;
    r4 = DYMsg(arg0, r2, arg2);
    goto label_0x3a6aa4;
    if (r2 != 1) goto label_0x3a6ab8;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg2, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg2, arg3);

label_0x3a6aa0: ;
    return 0;

label_0x3a6ab8: ;
    r7 = __Unwind_Resume();

label_0x3a6aa4: ;
    return (DYVal)DYVal();
}

// [0x3a6abc..0x3a6b80]
DYVal hook_or_fn_0x3a6abc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    if (!*(arg0 + 0x30)) goto label_0x3a6b40;
    r1 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x30), 0x88bec6, kCFBooleanFalse, 1);
    r2 = hook_or_fn_0x3a6078(*(arg0 + 0x30), 0x88bec6, kCFBooleanFalse, 1);
    if (arg0[0x48] != 1) goto label_0x3a6b40;
    if (!arg0[0x20]) goto label_0x3a6b18;
    r3 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x30), arg0[0x38], kCFBooleanFalse, 1);
    if (!(r3 & 1)) goto label_0x3a6b18;
    r4 = DYMsg(*(arg0 + 0x30), arg0[0x38], arg0[0x20]);

label_0x3a6b18: ;
    if (!arg0[0x28]) goto label_0x3a6b58;
    r5 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x30), arg0[0x40]);
    if (!(r5 & 1)) goto label_0x3a6b58;
    r6 = DYMsg(*(arg0 + 0x30), arg0[0x40], arg0[0x28]);
    goto label_0x3a6b58;

label_0x3a6b40: ;
    if (g_data_0x88f2a0 != *(arg0 + 0x30)) goto label_0x3a6b58;
    g_data_0x88f2a0 = 0;

label_0x3a6b58: ;
    r7 = hook_or_fn_0x468d68();
    return *(arg0 + 0x30);
    if (w1 != 1) goto label_0x3a6b7c;
    r8 = DYCallSDK(objc_begin_catch, *(arg0 + 0x30));
    r9 = DYCallSDK(objc_end_catch, r8);
    goto label_0x3a6b58;

label_0x3a6b7c: ;
    r10 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x3a6b80..0x3a6c0c]
DYVal hook_or_fn_0x3a6b80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0[0x20]) goto label_0x3a6c04;
    r1 = DYMsg(arg0[0x20], @selector(view));
    if (!r1) goto label_0x3a6bf8;
    r2 = DYMsg(r1, @selector(superview));
    if (r2 == arg0[0x28]) goto label_0x3a6be0;
    r3 = DYMsg(arg0[0x28], @selector(bounds));
    r4 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(arg0[0x28], @selector(addSubview:), r1);
    r6 = DYMsg(arg0[0x28], @selector(bringSubviewToFront:), r1);
    r7 = hook_or_fn_0x45cbb0(r6, arg1, r1, arg3);
    if (!r7) goto label_0x3a6bf8;
    r8 = hook_or_fn_0x3a4c54(arg0[0x20], arg1, r1, arg3);

label_0x3a6bf8: ;
    return r1;

label_0x3a6c04: ;
    return v0;

label_0x3a6be0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsParsedStream

@implementation DIInsParsedStream

// [0x3a6c0c..0x3a6c10]
- (id)label {
    return self->_label;
}

// [0x3a6c10..0x3a6c14]
- (void)setLabel:(id)label {
    self->_label = label;
    return;
}

// [0x3a6c14..0x3a6c18]
- (id)detail {
    return self->_detail;
}

// [0x3a6c18..0x3a6c1c]
- (void)setDetail:(id)detail {
    self->_detail = detail;
    return;
}

// [0x3a6c1c..0x3a6c20]
- (id)urlString {
    return self->_urlString;
}

// [0x3a6c20..0x3a6c24]
- (void)setUrlString:(id)urlString {
    self->_urlString = urlString;
    return;
}

// [0x3a6c24..0x3a6c28]
- (NSInteger)kind {
    return self->_kind;
}

// [0x3a6c28..0x3a6c2c]
- (void)setKind:(NSInteger)kind {
    self->_kind = kind;
    return;
}

// [0x3a6c2c..0x3a6c30]
- (BOOL)copyOnly {
    return self->_copyOnly;
}

// [0x3a6c30..0x3a6c34]
- (void)setCopyOnly:(BOOL)copyOnly {
    self->_copyOnly = copyOnly;
    return;
}


@end
