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
    r1 = [(id)arg0 getRed:(v29 - 0x18) green:&local_0x20 blue:&local_0x18 alpha:&local_0x10];
    if (!r1) goto label_0x3a5e6c;
    if (d0 <= 0.08) goto label_0x3a5e94;

label_0x3a5e64: ;
    goto label_0x3a5ed0;
    r2 = [(id)arg0 getWhite:&local_0x8 alpha:&local_0x10];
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
    r1 = [(id)arg0 getRed:(v29 - 0x18) green:&local_0x20 blue:&local_0x18 alpha:&local_0x10];
    if (!r1) goto label_0x3a5f2c;
    if (d0 <= 0.08) goto label_0x3a5f54;

label_0x3a5f24: ;
    goto label_0x3a5f90;
    r2 = [(id)arg0 getWhite:&local_0x8 alpha:&local_0x10];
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
    r1 = [UIColor class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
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
    r1 = [UIColor class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a606c;
    if (arg0[0x30] != 1) goto label_0x3a6054;
    r3 = hook_or_fn_0x3a5ee0(arg1, r1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3a605c;
    if ((arg0[0x30] & 1)) goto label_0x3a6068;
    r4 = hook_or_fn_0x3a5e20(arg1, r1, arg2, arg3);
    if (!r4) goto label_0x3a6068;
    r5 = [(id)r4 addAttribute:(*NSForegroundColorAttributeName) value:arg3 range:arg2];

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
    r1 = [(id)arg0 valueForKey:@"tabBarHiddenTask"];
    if (!r1) goto label_0x3a6120;
    r2 = [@[@"cancel", @"finish", @"invalidate", @"end"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x3a611c;

label_0x3a60d8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3a60e8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"cancel", @"finish", @"invalidate", @"end"]);
    r4 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r4);
    if ((r5 & 1)) goto label_0x3a6114;
    if ((0 + 1) < r2) goto label_0x3a60dc;
    r6 = [@[@"cancel", @"finish", @"invalidate", @"end"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x3a60d8;
    goto label_0x3a611c;
    r7 = objc_msgSend(r1, r4, &local_0x0);
    if ((*stack_chk_guard) != (*v8)) goto label_0x3a6134;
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
    r9 = DY_SDK_CALL(objc_begin_catch);
    r10 = DY_SDK_CALL(objc_end_catch, r9);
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
    r2 = DY_SDK_CALL(NSProtocolFromString, @"AWECommentModuleService", arg1, v30, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter")) goto label_0x3a623c;
    if (!r2) goto label_0x3a623c;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"defaultCenter", arg1, v30, arg3);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter"), r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x3a623c;
    r5 = DY_SDK_CALL(NSSelectorFromString, @"defaultCenter", r3, v30, arg3);
    r6 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"HTSServiceCenter"), r5, v30);
    r7 = DY_SDK_CALL(NSSelectorFromString, @"getService:", r5, v30, arg3);
    if (!r6) goto label_0x3a6454;
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, r7, v30, arg3);
    if (!(r8 & 1)) goto label_0x3a6454;
    r9 = objc_msgSend(r6, r7, r2);
    goto label_0x3a6458;

label_0x3a6234: ;
    goto label_0x3a6974;

label_0x3a6240: ;
    r10 = [(id)r1 rootViewController];
    if (!r10) goto label_0x3a6374;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController")) goto label_0x3a6374;
    r11 = [NSMutableArray arrayWithObject:r10];
    r12 = [(id)r11 count];
    if (!r12) goto label_0x3a637c;
    if (0 == 0x78) goto label_0x3a637c;
    r13 = [(id)r11 firstObject];
    r14 = [(id)r11 removeObjectAtIndex:0];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"), 0);
    if ((r15 & 1)) goto label_0x3a6380;
    r16 = [(id)r13 childViewControllers];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0xb0 objects:&local_0xf0 count:16];
    if (!r17) goto label_0x3a6320;

label_0x3a62e8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3a62f8;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x3a62f8: ;
    r19 = [(id)r11 addObject:v8[0]];
    if ((0 + 1) < r17) goto label_0x3a62ec;
    r20 = [(id)r16 countByEnumeratingWithState:&local_0xb0 objects:&local_0xf0 count:16];
    if (r20) goto label_0x3a62e8;
    r21 = [(id)r13 presentedViewController];
    if (((r21 == 0) & 1)) goto label_0x3a6360;
    r22 = [(id)r13 presentedViewController];
    r23 = [(id)r11 addObject:r22];
    goto label_0x3a6288;

label_0x3a636c: ;
    goto label_0x3a6970;

label_0x3a6374: ;
    goto label_0x3a6384;

label_0x3a637c: ;
    if (!0) goto label_0x3a643c;
    r24 = DY_SDK_CALL(NSSelectorFromString, @"commentVC");
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r24);
    if (!(r25 & 1)) goto label_0x3a643c;
    r26 = DY_SDK_CALL(NSSelectorFromString, @"commentVC", r24);
    r27 = objc_msgSend(0, r26, v2);
    r28 = [UIViewController class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x3a64c8;
    r30 = hook_or_fn_0x3a6a48(r27, @"model");
    r31 = hook_or_fn_0x3a6a48(r27, @"generalModel");
    goto label_0x3a64d4;

label_0x3a643c: ;

label_0x3a644c: ;
    goto label_0x3a6964;

label_0x3a6454: ;

label_0x3a6458: ;
    r32 = DY_SDK_CALL(NSSelectorFromString, @"commentListViewControllerWithData:params:config:");
    if (!0) goto label_0x3a64c0;
    r33 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r32);
    if (!(r33 & 1)) goto label_0x3a64c0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentBelongData")) goto label_0x3a64f4;
    r34 = DY_SDK_CALL(NSSelectorFromString, @"initWithAwemeModel:", r32);
    r35 = [DY_SDK_CALL(NSClassFromString, @"AWECommentBelongData") instancesRespondToSelector:r34];
    if (!r35) goto label_0x3a64fc;
    r36 = DY_SDK_CALL(NSSelectorFromString, @"initWithAwemeModel:", r32, r34);
    r37 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWECommentBelongData") alloc], r36, arg0);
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
    r38 = DY_SDK_CALL(NSSelectorFromString, @"initWithAweme:");
    r39 = [DY_SDK_CALL(NSClassFromString, @"AWECommentBelongData") instancesRespondToSelector:r38];
    if (!r39) goto label_0x3a6538;
    r40 = DY_SDK_CALL(NSSelectorFromString, @"initWithAweme:", r38);
    r41 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWECommentBelongData") alloc], r40, arg0);
    goto label_0x3a6544;

label_0x3a6538: ;
    r42 = [[DY_SDK_CALL(NSClassFromString, @"AWECommentBelongData") alloc] init];

label_0x3a6544: ;
    if (!r42) goto label_0x3a65a8;
    r43 = DY_SDK_CALL(NSSelectorFromString, @"setAwemeModel:");
    r44 = DY_SDK_CALL(objc_opt_respondsToSelector, r42, r43);
    if (!(r44 & 1)) goto label_0x3a6568;
    r45 = DY_SDK_CALL(NSSelectorFromString, @"setAwemeModel:", r43);
    r46 = objc_msgSend(r42, r45, arg0);
    r47 = DY_SDK_CALL(NSSelectorFromString, @"setModel:", r45, arg0);
    r48 = DY_SDK_CALL(objc_opt_respondsToSelector, r42, r47, arg0);
    if (!(r48 & 1)) goto label_0x3a6588;
    r49 = DY_SDK_CALL(NSSelectorFromString, @"setModel:", r47, arg0);
    r50 = objc_msgSend(r42, r49, arg0);
    r51 = DY_SDK_CALL(NSSelectorFromString, @"setGeneralModel:", r49, arg0);
    r52 = DY_SDK_CALL(objc_opt_respondsToSelector, r42, r51, arg0);
    if (!(r52 & 1)) goto label_0x3a65a8;
    r53 = DY_SDK_CALL(NSSelectorFromString, @"setGeneralModel:", r51, arg0);
    r54 = objc_msgSend(r42, r53, arg0);

label_0x3a65a8: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentPanelParams")) goto label_0x3a6600;
    r55 = [[DY_SDK_CALL(NSClassFromString, @"AWECommentPanelParams") alloc] init];
    if (!r55) goto label_0x3a6604;
    r56 = DY_SDK_CALL(NSSelectorFromString, @"setEnterFrom:");
    r57 = DY_SDK_CALL(objc_opt_respondsToSelector, r55, r56);
    if (!(r57 & 1)) goto label_0x3a65e0;
    r58 = DY_SDK_CALL(NSSelectorFromString, @"setEnterFrom:", r56);
    r59 = objc_msgSend(r55, r58, @"homepage_hot");
    r60 = DY_SDK_CALL(NSSelectorFromString, @"setReferString:", r58, @"homepage_hot");
    r61 = DY_SDK_CALL(objc_opt_respondsToSelector, r55, r60, @"homepage_hot");
    if (!(r61 & 1)) goto label_0x3a6604;
    r62 = DY_SDK_CALL(NSSelectorFromString, @"setReferString:", r60, @"homepage_hot");
    r63 = objc_msgSend(r55, r62, @"homepage_hot");
    goto label_0x3a6604;

label_0x3a6600: ;

label_0x3a6604: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentPanelConfig")) goto label_0x3a6620;
    r64 = [[DY_SDK_CALL(NSClassFromString, @"AWECommentPanelConfig") alloc] init];
    goto label_0x3a6624;

label_0x3a6620: ;
    r65 = objc_msgSend(0, 0, r42);
    r66 = [UIViewController class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, r65, r66, r42, 0);
    if (!(r67 & 1)) goto label_0x3a6664;
    goto label_0x3a6668;

label_0x3a6664: ;
    if (!0) goto label_0x3a6240;
    r68 = DY_SDK_CALL(NSSelectorFromString, @"setModel:");
    r69 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r68);
    if (!(r69 & 1)) goto label_0x3a66ac;
    r70 = objc_msgSend(0, r68, arg0);
    r71 = DY_SDK_CALL(NSSelectorFromString, @"setGeneralModel:", r68, arg0);
    r72 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r71, arg0);
    if (!(r72 & 1)) goto label_0x3a66c4;
    r73 = objc_msgSend(0, r71, arg0);
    r74 = DY_SDK_CALL(NSSelectorFromString, @"setReferString:", r71, arg0);
    r75 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r74, arg0);
    if (!(r75 & 1)) goto label_0x3a66e4;
    r76 = objc_msgSend(0, r74, @"homepage_hot");
    r77 = DY_SDK_CALL(NSSelectorFromString, @"setEnterFrom:", r74, @"homepage_hot");
    r78 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r77, @"homepage_hot");
    if (!(r78 & 1)) goto label_0x3a6704;
    r79 = objc_msgSend(0, r77, @"homepage_hot");
    r80 = DY_SDK_CALL(objc_setAssociatedObject, 0, 0x88bec6, kCFBooleanTrue, 1);
    if ((0 & 1)) goto label_0x3a672c;
    g_data_0x88f2a0 = 0;

label_0x3a672c: ;
    *&local_0xf0 = /* weak */ 0;
    r81 = DY_SDK_CALL(NSSelectorFromString, @"setDidCompleteDismissBlock:", &local_0xf0);
    r82 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r81);
    if (!(r82 & 1)) goto label_0x3a67c0;
    r83 = objc_msgSend(0, r81, &local_0x60);

label_0x3a67c0: ;
    if ((0 & 1)) goto label_0x3a6834;
    r84 = [0 parentViewController];
    if (r84) goto label_0x3a6830;
    r85 = [(id)r1 rootViewController];
    if (((r85 == 0) & 1)) goto label_0x3a6834;
    r86 = [(id)r1 rootViewController];
    r87 = [(id)r86 addChildViewController:0];
    r88 = [(id)r1 rootViewController];
    r89 = [0 didMoveToParentViewController:r88];

label_0x3a6834: ;
    r90 = DY_SDK_CALL(NSSelectorFromString, @"showOnView:animated:refresh:completion:");
    r91 = DY_SDK_CALL(NSSelectorFromString, @"showOnView:completion:");
    r92 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r90);
    if (!(r92 & 1)) goto label_0x3a6878;
    r93 = objc_msgSend(0, r90, r1);
    goto label_0x3a6890;

label_0x3a6878: ;
    r94 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r91);
    if (!(r94 & 1)) goto label_0x3a6944;
    r95 = objc_msgSend(0, r91, r1);
    r96 = (&local_0x30[0x10])(&local_0x30, r91, r1, 0);
    r97 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30, r1, 0);
    r98 = [0 class];
    r99 = DY_SDK_CALL(NSStringFromClass, r98, &local_0x30, r1, 0);
    r100 = [NSString stringWithFormat:@"native ok borrowed=%d cls=%@"];
    r101 = hook_or_fn_0x3748f8(@"comment_open", r100, @"native ok borrowed=%d cls=%@", 0);
    goto label_0x3a6948;

label_0x3a6944: ;
    if ((*stack_chk_guard) != v8) goto label_0x3a69a0;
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
    r102 = DY_SDK_CALL(objc_begin_catch, v0);
    r103 = DY_SDK_CALL(objc_end_catch, r102);
    goto label_0x3a644c;
    if (w1 != 1) goto label_0x3a6a44;
    r104 = DY_SDK_CALL(objc_begin_catch, r103);
    r105 = DY_SDK_CALL(objc_end_catch, 0);
    goto label_0x3a6440;
    if (w1 != 1) goto label_0x3a6a44;
    r106 = DY_SDK_CALL(objc_begin_catch, r105);
    r107 = DY_SDK_CALL(objc_end_catch, r106);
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3a6aa0;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3a6aa0;
    r4 = objc_msgSend(arg0, r2, arg2);
    goto label_0x3a6aa4;
    if (r2 != 1) goto label_0x3a6ab8;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r2, arg2, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2, arg2, arg3);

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
    r1 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x30), 0x88bec6, kCFBooleanFalse, 1);
    r2 = hook_or_fn_0x3a6078(*(arg0 + 0x30), 0x88bec6, kCFBooleanFalse, 1);
    if (arg0[0x48] != 1) goto label_0x3a6b40;
    if (!arg0[0x20]) goto label_0x3a6b18;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, *(arg0 + 0x30), arg0[0x38], kCFBooleanFalse, 1);
    if (!(r3 & 1)) goto label_0x3a6b18;
    r4 = objc_msgSend(*(arg0 + 0x30), arg0[0x38], arg0[0x20]);

label_0x3a6b18: ;
    if (!arg0[0x28]) goto label_0x3a6b58;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, *(arg0 + 0x30), arg0[0x40]);
    if (!(r5 & 1)) goto label_0x3a6b58;
    r6 = objc_msgSend(*(arg0 + 0x30), arg0[0x40], arg0[0x28]);
    goto label_0x3a6b58;

label_0x3a6b40: ;
    if (g_data_0x88f2a0 != *(arg0 + 0x30)) goto label_0x3a6b58;
    g_data_0x88f2a0 = 0;

label_0x3a6b58: ;
    r7 = hook_or_fn_0x468d68();
    return *(arg0 + 0x30);
    if (w1 != 1) goto label_0x3a6b7c;
    r8 = DY_SDK_CALL(objc_begin_catch, *(arg0 + 0x30));
    r9 = DY_SDK_CALL(objc_end_catch, r8);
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
    r1 = [arg0[0x20] view];
    if (!r1) goto label_0x3a6bf8;
    r2 = [(id)r1 superview];
    if (r2 == arg0[0x28]) goto label_0x3a6be0;
    r3 = [arg0[0x28] bounds];
    r4 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [arg0[0x28] addSubview:r1];
    r6 = [arg0[0x28] bringSubviewToFront:r1];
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

// [0x3a6c34..0x3a6c54]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
