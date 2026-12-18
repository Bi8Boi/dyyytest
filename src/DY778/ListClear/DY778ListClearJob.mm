// ============================================================================
//  DY778ListClearJob.mm
//  Subsystem : DY778 / ListClear
//  Hierarchy : DY778ListClearJob : NSObject <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x8847b0 | Instance Size: 312 bytes
//  Members   : 39 ivars, 43 properties, 103 methods, 61 helper/hook funcs
//  Pref Keys : DY778.ListClear.Receipt, DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEAwemeModel, AWEFavoriteFileVideoDataController, AWEFavoriteFileVideoResponseModel, BDTuringVerifyView, DAITheme, DY778ListClearReceipt, DY778ListNativeRequest, NSArray (+27 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x26819c..0x268270]
DYVal hook_or_fn_0x26819c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x18;
    r1 = DYMsg(*(arg0 + 0x48), @selector(dismissViewControllerAnimated:completion:), 1, &local_0x18);
    return arg0[0x20];
    r2 = __Unwind_Resume(arg0[0x20], (arg0 + 0x50), 1, &local_0x18);
    return (DYVal)DYVal();
}

// [0x268270..0x26838c] // Refs: NSCharacterSet
DYVal hook_or_fn_0x268270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v1, v11, w12;
    r1 = DYMsg(*(arg0 + 0x28), @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(UTF8String));
    if (!r6) goto label_0x268370;
    if (!(*DYVal(r6))) goto label_0x268370;

label_0x26831c: ;
    if (w12 < 48) goto label_0x268358;
    if (w12 > 57) goto label_0x268370;
    if (v1 > 0xbb8) goto label_0x268370;
    if (v1 > v11) goto label_0x268370;
    goto label_0x26831c;

label_0x268358: ;
    if (v1 != v11) goto label_0x268370;
    if (!v1) goto label_0x268370;
    return (arg0[0x20][0x10])(arg0[0x20]);
    goto label_0x26837c;

label_0x268370: ;
    r7 = hook_or_fn_0x192488(@"请输入1–30000之间的整数");
    return arg1;

label_0x26837c: ;
    return (DYVal)DYVal();
}

// [0x26838c..0x26839c]
DYVal hook_or_fn_0x26838c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], 0x7530, arg0[0x20][0x10], arg3);
}

// [0x26839c..0x2683d0]
DYVal hook_or_fn_0x26839c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), arg2, arg3);
}

// [0x2683d0..0x268400]
DYVal hook_or_fn_0x2683d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x268400..0x2684ac]
DYVal hook_or_fn_0x268400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(isEqual:), r1);
    if (!r2) goto label_0x2684a0;
    if (!(arg0[0x28][0x38] & 1)) goto label_0x26844c;
    return r1;

label_0x26844c: ;
    r3 = DYMsg(arg0[0x28], @selector(setFromSettings:), arg0[0x60]);
    r4 = DYMsg(r3, @selector(setFolder:), arg0[0x60]);
    if (arg0[0x60] != 1) goto label_0x268478;
    r5 = hook_or_fn_0x191c70(@"listClear.enabled", kCFBooleanTrue, arg0[0x60]);

label_0x268478: ;
    r6 = DYMsg(arg0[0x28], @selector(confirmKind:user:owner:merged:limit:), arg0[0x50], arg0[0x38], *(arg0 + 0x48), arg0[0x40], arg0[0x58]);

label_0x2684a0: ;
    return *(arg0 + 0x48);
}

// [0x2684ac..0x2684f0] // GlobalBlock struct @ 0x744e50
DYVal __global_block_invoke_0x2684ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setText:), @"200");
    r2 = DYMsg(arg1, @selector(setPlaceholder:), @"本次读取数量");
    r3 = DYMsg(arg1, @selector(setKeyboardType:), 4);
    r4 = DYMsg(arg1, @selector(setAccessibilityLabel:), @"本次读取数量");
    return arg1;
}

// [0x2684f0..0x2692b4] // Refs: NSArray, NSNumber, NSString, UIButton
DYVal hook_or_fn_0x2684f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143;
    DYVal local_0x68, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v0, v4, v8, v9, w1;
    if (!v4) goto label_0x268520;
    *v4 = 0;

label_0x268520: ;
    if (!arg0) goto label_0x2685f4;
    r1 = hook_or_fn_0x2692b4(arg0);
    r2 = hook_or_fn_0x191df0(r1);
    r3 = hook_or_fn_0x269374(r1, r2, &local_0x68);
    if (!r3) goto label_0x269130;
    r4 = DYMsg(arg0, @selector(superview));

label_0x2685a4: ;
    if (!r4) goto label_0x2685fc;
    if (0 > 19) goto label_0x2685fc;
    r5 = hook_or_fn_0x269500(r4, @"AWERLSegmentView");
    if ((r5 & 1)) goto label_0x2685fc;
    r6 = hook_or_fn_0x269500(r4, @"AWEProfileBaseHeaderCell");
    if ((r6 & 1)) goto label_0x2685fc;
    r7 = DYMsg(r4, @selector(superview));
    goto label_0x2685a4;

label_0x2685f4: ;
    goto label_0x26913c;
    r8 = hook_or_fn_0x269500(r7, @"AWEProfileBaseHeaderCell");
    if ((r8 & 1)) goto label_0x26862c;
    r9 = hook_or_fn_0x269500(r4, @"AWERLSegmentView");
    if (!r9) goto label_0x26877c;
    r10 = hook_or_fn_0x26953c(r4, @"AWERLSegmentView");
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r11) goto label_0x268758;

label_0x268664: ;
    if ((*DYVal(v8)) == (*DYVal(r8))) goto label_0x268674;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x268674: ;
    r13 = hook_or_fn_0x269500(v8[0], @"AWEProfileMergedTabContainerViewController");
    if (!r13) goto label_0x268740;
    if (!(r8 & 1)) goto label_0x2686fc;
    r14 = hook_or_fn_0x190d78(v8[0], @"baseVC");
    r15 = hook_or_fn_0x190d78(r14, @"headerSectionController");
    r16 = hook_or_fn_0x190d78(r15, @"currentCell");
    if ((r16 == r4)) goto label_0x268724;
    goto label_0x26873c;
    r17 = DYMsg(v8[0], @selector(isViewLoaded));
    if (!r17) goto label_0x26873c;
    r18 = DYMsg(v8[0], @selector(view));
    r19 = DYMsg(r4, @selector(isDescendantOfView:), r18);
    if (!(r19 & 1)) goto label_0x26873c;

label_0x268724: ;
    if (!0) goto label_0x268730;
    if (0 != v8[0]) goto label_0x268768;
    if ((0 + 1) < r11) goto label_0x268668;
    r20 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r20) goto label_0x268664;
    goto label_0x268774;
    goto label_0x268780;

label_0x26877c: ;
    if (!0) goto label_0x2687c0;
    r21 = hook_or_fn_0x269500(r4, @"AWERLSegmentView");
    if (!r21) goto label_0x2687ec;
    r22 = hook_or_fn_0x269500(arg0, @"AWERLSegmentItemView");
    goto label_0x2687f0;

label_0x2687c0: ;
    r23 = hook_or_fn_0x190d78(r1, @"tabListViewController");
    if (!r23) goto label_0x268958;
    goto label_0x268974;

label_0x2687ec: ;

label_0x2687f0: ;
    r24 = hook_or_fn_0x269500(r4, @"AWEProfileBaseHeaderCell");
    if (!r24) goto label_0x268818;
    r25 = hook_or_fn_0x269500(arg0, @"AWEProfileBaseHeaderSegmentCell");
    goto label_0x26881c;

label_0x268818: ;

label_0x26881c: ;
    if (!(v8 & 1)) goto label_0x2688e8;
    r26 = hook_or_fn_0x2692b4(0);
    if (!(r26 == r1)) goto label_0x2688ec;
    if (!0) goto label_0x268b68;
    r27 = hook_or_fn_0x190d78(r4, @"itemViews");
    r28 = hook_or_fn_0x190d78(r4, @"itemModels");
    r29 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r27, r29);
    if (!(r30 & 1)) goto label_0x2688cc;
    r31 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r28, r31);
    if (!(r32 & 1)) goto label_0x2688cc;
    r33 = DYMsg(r27, @selector(count));
    r34 = DYMsg(r28, @selector(count));
    if (r33 != r34) goto label_0x2688cc;
    r35 = DYMsg(r27, @selector(count));
    if (!r35) goto label_0x2688cc;
    r36 = DYMsg(r27, @selector(count));
    if (r36 <= 16) goto label_0x269158;

label_0x2688cc: ;
    if ((0 & 1)) goto label_0x268c08;
    goto label_0x268da4;

label_0x2688e8: ;
    if (!0) goto label_0x269128;
    if (!arg1) goto label_0x268918;
    *arg1 = r1;

label_0x268918: ;
    if (!arg2) goto label_0x268924;
    *arg2 = r27;

label_0x268924: ;
    if (!v8) goto label_0x26893c;
    *v9 = 0;

label_0x26893c: ;
    if (!v8) goto label_0x268950;
    *v8 = 0;

label_0x268950: ;
    goto label_0x269128;

label_0x268958: ;
    r37 = hook_or_fn_0x190d78(r1, @"tabListVC");
    r38 = hook_or_fn_0x190d78(r1, @"tabHelper");
    r39 = hook_or_fn_0x190d78(r38, @"tabArray");
    r40 = DYMsg(DYVal(0)[0xc48], @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40);
    if (!(r41 & 1)) goto label_0x269118;
    r42 = DYMsg(r39, @selector(count));
    if (!r42) goto label_0x269118;
    r43 = hook_or_fn_0x269500(r4, @"AWERLSegmentView");
    if (!r43) goto label_0x268c58;
    r44 = hook_or_fn_0x269500(arg0, @"AWERLSegmentItemView");
    if (!r44) goto label_0x269118;
    r45 = hook_or_fn_0x190d78(r37, @"segmentView");
    r46 = hook_or_fn_0x190d78(r1, @"segmentHomeComponent");
    r47 = hook_or_fn_0x190d78(r46, @"segmentView");
    r48 = hook_or_fn_0x190d78(r1, @"uiComponent");
    r49 = hook_or_fn_0x190d78(r48, @"segmentView");
    r50 = hook_or_fn_0x190d78(r4, @"itemViews");
    r51 = hook_or_fn_0x190d78(r4, @"itemModels");
    r52 = hook_or_fn_0x190d78(arg0, @"data");
    r53 = DYMsg(DYVal(0)[0xc48], @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, r50, r53);
    if (!(r54 & 1)) goto label_0x268f18;
    r55 = DYMsg(DYVal(0)[0xc48], @selector(class));
    r56 = DYCallSDK(objc_opt_isKindOfClass, r51, r55);
    if (!(r56 & 1)) goto label_0x268f18;
    r57 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r58 = DYCallSDK(objc_opt_isKindOfClass, r52, r57);
    if (!(r58 & 1)) goto label_0x268f18;
    r59 = DYMsg(r52, @selector(longLongValue));
    if (((r59 >> 63) & 1)) goto label_0x268f18;
    r60 = DYMsg(r52, @selector(unsignedIntegerValue));
    r61 = DYMsg(r50, @selector(count));
    r62 = DYMsg(r50, @selector(count));
    if (r60 >= r62) goto label_0x268b60;
    r63 = DYMsg(r51, @selector(count));
    if (r60 >= r63) goto label_0x268b60;
    r64 = DYMsg(r50, @selector(objectAtIndexedSubscript:), r60);
    if (((r64 == arg0) & 1)) goto label_0x269284;

label_0x268b60: ;
    goto label_0x268f24;

label_0x268b68: ;
    r65 = hook_or_fn_0x190d78(r4, @"collectionView");
    r66 = hook_or_fn_0x190d78(r4, @"context");
    r67 = hook_or_fn_0x190d78(r66, @"tabItemsArray");
    r68 = DYMsg(r45[0xd88], @selector(class));
    r69 = DYCallSDK(objc_opt_isKindOfClass, r65, r68);
    if (!(r69 & 1)) goto label_0x268bf4;
    r70 = DYMsg(r60[0xc48], @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, r67, r70);
    if (!(r71 & 1)) goto label_0x268bf4;
    r72 = DYMsg(r67, @selector(count));
    if (!r72) goto label_0x268bf4;
    r73 = DYMsg(r67, @selector(count));
    if (r73 <= 16) goto label_0x2690b4;

label_0x268bf4: ;
    if (!0) goto label_0x268da4;
    r74 = hook_or_fn_0x190d78(0, @"title");
    r75 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r76 = DYCallSDK(objc_opt_isKindOfClass, arg0, r75);
    if (!(r76 & 1)) goto label_0x268db8;
    r77 = DYMsg(arg0, @selector(titleForState:), 0);
    goto label_0x268dd0;

label_0x268c58: ;
    r78 = hook_or_fn_0x269500(r4, @"AWEProfileBaseHeaderCell");
    if (!r78) goto label_0x268da8;
    r79 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, arg0, r79);
    if (!(r80 & 1)) goto label_0x269118;
    r81 = hook_or_fn_0x269500(r37, @"AWEProfileTabContainerViewController");
    if (!r81) goto label_0x269118;
    r82 = hook_or_fn_0x190d78(r37, @"baseVC");
    r83 = hook_or_fn_0x190d78(r82, @"headerSectionController");
    r84 = hook_or_fn_0x190d78(r83, @"currentCell");
    r85 = hook_or_fn_0x190d78(r4, @"collectionView");
    r86 = DYMsg(r45[0xd88], @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, r85, r86);
    if (!(r87 & 1)) goto label_0x2690e8;
    r88 = DYMsg(r85, @selector(indexPathForCell:), arg0);
    r89 = hook_or_fn_0x190d78(r4, @"context", arg0);
    r90 = hook_or_fn_0x190d78(r89, @"tabItemsArray", arg0);
    if (!r88) goto label_0x2690f8;
    r91 = DYMsg(r88, @selector(section));
    if (r91) goto label_0x2690f8;
    r92 = DYMsg(DYVal(0)[0xc48], @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, r90, r92, arg0);
    if (!(r93 & 1)) goto label_0x2690f8;
    r94 = DYMsg(r88, @selector(item));
    r95 = DYMsg(r90, @selector(count));
    goto label_0x269104;

label_0x268da4: ;
    goto label_0x2690a0;

label_0x268da8: ;
    goto label_0x268f40;

label_0x268db8: ;
    r96 = hook_or_fn_0x190d78(arg0, @"titleText");

label_0x268dd0: ;
    r97 = DYMsg(objc_getClass("NSString"), @selector(class));
    r98 = DYCallSDK(objc_opt_isKindOfClass, r85, r97);
    if (!(r98 & 1)) goto label_0x268e28;
    r99 = DYMsg(objc_getClass("NSString"), @selector(class));
    r100 = DYCallSDK(objc_opt_isKindOfClass, v0, r99);
    if (!(r100 & 1)) goto label_0x268e28;
    r101 = DYMsg(r85, @selector(isEqualToString:), v0);
    if (!r101) goto label_0x268e28;
    r102 = DYMsg(r85, @selector(UTF8String));
    r103 = hook_or_fn_0x2697b0(r102, r99, v0);
    goto label_0x268e2c;

label_0x268e28: ;
    r104 = hook_or_fn_0x269800(0);
    r105 = DYMsg(r104, @selector(count));
    if (!0) goto label_0x269098;
    if ((r105 - 0x11) < -16) goto label_0x269098;
    r106 = DYCallSDK(bzero, &local_0xb0, 512);

label_0x268e78: ;
    if (r105 == 0) goto label_0x268eb4;
    r107 = DYMsg(r104, @selector(objectAtIndexedSubscript:), 0);
    r108 = hook_or_fn_0x2698fc(&local_0x70, r107, 0);
    goto label_0x268e78;
    r109 = DYMsg(0, @selector(UTF8String));
    r110 = hook_or_fn_0x2697b0(r109, r107, 0);
    if (((r110 >> 31) & 1)) goto label_0x269094;

label_0x268edc: ;
    if (r105 == 0) goto label_0x269038;
    if (!(*&local_0xb0)) goto label_0x268f0c;
    r111 = DYCallSDK(strcmp, r109, (*&local_0xb0));
    if (r111) goto label_0x268f0c;
    if (!((-1 >> 31) & 1)) goto label_0x2690a8;
    r112 = hook_or_fn_0x2698b4(&local_0xb0, (*&local_0xb0));
    if (r112 != r110) goto label_0x2690a8;

label_0x268f0c: ;
    goto label_0x268edc;

label_0x268f18: ;
    if (!(0 & 1)) goto label_0x269118;
    r113 = DYMsg(0, @selector(count));
    if ((((9223372036854775807 < 0) ? 0 : (0 + 1)) & 1)) goto label_0x26911c;
    if (9223372036854775807 >= r113) goto label_0x26911c;
    r114 = DYMsg(0, @selector(objectAtIndexedSubscript:), 9223372036854775807);
    r115 = hook_or_fn_0x190d78(r114, @"profileTabType", 9223372036854775807);
    r116 = DYMsg((&local_0xb0 + 0x20)[0xba0], @selector(class));
    r117 = DYCallSDK(objc_opt_isKindOfClass, r115, r116, 9223372036854775807);
    if (!(r117 & 1)) goto label_0x269030;
    r118 = DYCallSDK(NSSelectorFromString, @"tabTypeAtIndex:", r116, 9223372036854775807);
    r119 = hook_or_fn_0x269a40(r38, r118, 113, 3);
    if (!r119) goto label_0x269030;
    r120 = DYMsg(r38, @selector(methodSignatureForSelector:), r118);
    if (!r120) goto label_0x2692a0;
    r121 = DYMsg(r120, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r121)) != 0x71) goto label_0x2692a0;
    r122 = DYMsg(r38, r118, 9223372036854775807);
    r123 = DYMsg(r115, @selector(longLongValue));
    if (r122 != r123) goto label_0x2692a0;
    if (r122 == 2) goto label_0x269240;
    if (r122 == 33) goto label_0x26923c;
    if (r122 != 16) goto label_0x2692a0;
    goto label_0x269240;

label_0x269030: ;
    goto label_0x2692a8;

label_0x269038: ;
    if (!((0 > -1) & 1)) goto label_0x269074;
    r124 = DYMsg(r115, @selector(objectAtIndexedSubscript:), 0);
    if ((r124 == 9223372036854775807)) goto label_0x26907c;
    goto label_0x269098;

label_0x269074: ;
    if (((0 >> 31) & 1)) goto label_0x269094;

label_0x26907c: ;
    r125 = hook_or_fn_0x2698b4((&local_0xb0 + (0 << 5)));
    goto label_0x269098;

label_0x269094: ;
    goto label_0x2688ec;

label_0x2690a8: ;
    goto label_0x269098;

label_0x2690b4: ;
    r126 = DYMsg(r120, @selector(indexPathForCell:), arg0);
    if (!r126) goto label_0x2690d8;
    r127 = DYMsg(r126, @selector(section));
    if (!r127) goto label_0x2691e0;

label_0x2690d8: ;

label_0x2690dc: ;
    goto label_0x268bfc;

label_0x2690e8: ;
    goto label_0x26910c;

label_0x2690f8: ;
    if (0) goto label_0x268f40;

label_0x269118: ;
    if (stack_chk_guard != v8) goto label_0x26928c;
    return 0;

label_0x269158: ;
    r128 = DYMsg(r120, @selector(indexOfObjectIdenticalTo:), arg0);
    r129 = hook_or_fn_0x190d78(arg0, @"data", arg0);
    if (r128 == 9223372036854775807) goto label_0x2691d0;
    r130 = DYMsg(DYVal(0)[0xba0], @selector(class));
    r131 = DYCallSDK(objc_opt_isKindOfClass, r129, r130, arg0);
    if (!(r131 & 1)) goto label_0x2691d0;
    r132 = DYMsg(r129, @selector(longLongValue));
    if (((r132 >> 63) & 1)) goto label_0x2691d0;
    r133 = DYMsg(r129, @selector(unsignedIntegerValue));
    if (r133 != r128) goto label_0x2691d0;
    r134 = DYMsg(0, @selector(objectAtIndexedSubscript:), r128);
    goto label_0x2691d8;

label_0x2691d0: ;
    goto label_0x2688d4;
    r135 = DYMsg(r129, @selector(item));
    if (((r135 >> 63) & 1)) goto label_0x2690d8;
    r136 = DYMsg(r129, @selector(item));
    r137 = DYMsg(r115, @selector(count));
    if (r136 >= r137) goto label_0x2690d8;
    r138 = DYMsg(r120, @selector(cellForItemAtIndexPath:), r129);
    if (!(r138 == arg0)) goto label_0x2690dc;
    r139 = DYMsg(r129, @selector(item));
    r140 = DYMsg(r115, @selector(objectAtIndexedSubscript:), r139);
    goto label_0x2690e0;

label_0x26923c: ;

label_0x269240: ;
    if (!arg1) goto label_0x269258;
    *arg1 = r1;

label_0x269258: ;
    if (!arg2) goto label_0x269264;
    *arg2 = 0;

label_0x269264: ;
    if (!v8) goto label_0x26927c;
    *v9 = 0;

label_0x26927c: ;
    goto label_0x2692a4;

label_0x269284: ;
    goto label_0x268f24;

label_0x26928c: ;
    if (w1 != 1) goto label_0x2692b0;
    r141 = DYCallSDK(objc_begin_catch);
    r142 = DYCallSDK(objc_end_catch, r141);

label_0x2692a0: ;
    goto label_0x26911c;

label_0x2692b0: ;
    r143 = __Unwind_Resume();

label_0x2685fc: ;
label_0x26862c: ;
label_0x268668: ;
label_0x2686fc: ;
label_0x268730: ;
label_0x26873c: ;
label_0x268740: ;
label_0x268758: ;
label_0x268768: ;
label_0x268774: ;
label_0x268780: ;
label_0x2688d4: ;
label_0x2688ec: ;
label_0x268974: ;
label_0x268bfc: ;
label_0x268c08: ;
label_0x268e2c: ;
label_0x268eb4: ;
label_0x268f24: ;
label_0x268f40: ;
label_0x269098: ;
label_0x2690a0: ;
label_0x2690e0: ;
label_0x269104: ;
label_0x26910c: ;
label_0x26911c: ;
label_0x269128: ;
label_0x269130: ;
label_0x26913c: ;
label_0x2691d8: ;
label_0x2691e0: ;
label_0x2692a4: ;
label_0x2692a8: ;
    return (DYVal)DYVal();
}

// [0x2692b4..0x269374] // Refs: UIViewController
DYVal hook_or_fn_0x2692b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x191df0(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x26953c(arg0, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x269344;

label_0x2692fc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x26930c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x269330;
    r7 = hook_or_fn_0x269374((*DYVal(v8))[0], r1, 0);
    if ((r7 & 1)) goto label_0x26934c;
    if ((0 + 1) < r3) goto label_0x269300;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x2692fc;

label_0x269344: ;
    goto label_0x269350;
    if (stack_chk_guard != v8) goto label_0x269370;
    return 0;

label_0x269370: ;

label_0x269300: ;
label_0x26930c: ;
label_0x269330: ;
label_0x26934c: ;
label_0x269350: ;
    return (DYVal)DYVal();
}

// [0x269374..0x269500]
DYVal hook_or_fn_0x269374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    if (!arg0) goto label_0x2693c4;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x2693c4;
    r2 = hook_or_fn_0x269500(arg0, @"AWEUserHomeViewControllerV2", arg2, v30);
    r3 = hook_or_fn_0x269500(arg0, @"AWEUserDetailViewControllerV2", arg2, v30);
    if ((r2 & 1)) goto label_0x2693dc;
    if (r3) goto label_0x2693dc;

label_0x2693c4: ;
    return 0;

label_0x2693dc: ;
    r4 = hook_or_fn_0x190d78(arg0, @"userForTabVC");
    if (!r4) goto label_0x269408;
    goto label_0x269454;

label_0x269408: ;
    r5 = hook_or_fn_0x190d78(arg0, @"userModel");
    if (!r5) goto label_0x269434;
    goto label_0x269450;

label_0x269434: ;
    r6 = hook_or_fn_0x190d78(arg0, @"user");
    r7 = hook_or_fn_0x190d78(r6, @"userID");
    r8 = hook_or_fn_0x191d50(r7, @"userID");
    r9 = DYMsg(r8, @selector(isEqualToString:), arg1);
    r10 = hook_or_fn_0x190d78(arg0, @"isCurrentUserProfilePage", arg1);
    r11 = DYMsg(r10, @selector(boolValue));
    r12 = hook_or_fn_0x190d78(arg0, @"isCurrentUser", arg1);
    r13 = DYMsg(r12, @selector(boolValue));
    if (!r9) goto label_0x2694dc;
    goto label_0x2694e0;

label_0x2694dc: ;
    if (!arg2) goto label_0x2694f8;
    if (!0) goto label_0x2694f8;
    *arg2 = r6;
    goto label_0x2693c8;

label_0x2693c8: ;
label_0x269450: ;
label_0x269454: ;
label_0x2694e0: ;
label_0x2694f8: ;
    return (DYVal)DYVal();
}

// [0x269500..0x26953c] // Refs: arg1
DYVal hook_or_fn_0x269500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x26952c;
    if (!DYCallSDK(NSClassFromString, arg1)) goto label_0x26952c;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, arg1), arg2, arg3);
    return arg0;

label_0x26952c: ;
    return (DYVal)DYVal();
}

// [0x26953c..0x2697b0] // Refs: NSHashTable, NSMutableArray, UIView, UIViewController
DYVal hook_or_fn_0x26953c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x30, local_0x70;
    DYVal cond, stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x269adc(arg0, v30, arg2, arg3);
    if (!r2) goto label_0x269578;
    r3 = DYMsg(r1, @selector(addObject:), arg0);
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4, arg0, arg3);
    if (!((cond != 0) ? DYVal(arg0 ) : DYVal(0))) goto label_0x2695e0;

label_0x2695a4: ;
    if (0 >= 40) goto label_0x2695e0;
    r6 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, ((cond != 0) ? DYVal(arg0 ) : DYVal(0)), r6);
    if (!(r7 & 1)) goto label_0x2695c0;
    r8 = DYMsg(r1, @selector(addObject:), ((cond != 0) ? DYVal(arg0 ) : DYVal(0)));

label_0x2695c0: ;
    r9 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(0)), @selector(nextResponder));
    if (r9) goto label_0x2695a4;
    if (!((cond != 0) ? DYVal(arg0 ) : DYVal(0))) goto label_0x26965c;

label_0x2695f8: ;
    if (0 > 19) goto label_0x26965c;
    r10 = hook_or_fn_0x269500(((cond != 0) ? DYVal(arg0 ) : DYVal(0)), @"AWEProfileBaseHeaderCell");
    if (r10) goto label_0x269630;
    r11 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(0)), @selector(superview));
    if (!r11) goto label_0x26965c;
    goto label_0x2695f8;

label_0x269630: ;
    r12 = hook_or_fn_0x190d78(r11, @"delegate");
    r13 = hook_or_fn_0x269adc(r12, @"delegate");
    if (!r13) goto label_0x269658;
    r14 = DYMsg(r1, @selector(addObject:), r12);

label_0x26965c: ;
    r15 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = DYMsg(r1, @selector(count));
    if (0 >= r17) goto label_0x269780;
    if (0 >= 48) goto label_0x269780;
    r18 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r19 = DYMsg(r15, @selector(containsObject:), r18);
    if ((r19 & 1)) goto label_0x269774;
    r20 = DYMsg(r15, @selector(addObject:), r18);
    r21 = DYMsg(r16, @selector(addObject:), r18);
    r22 = DYMsg(@[@"parentViewController", @"delegate", @"dataSource", @"container", @"baseVC", @"viewController", @"providerContext"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r22) goto label_0x269774;

label_0x2696fc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x26970c;
    r23 = DYCallSDK(objc_enumerationMutation, @[@"parentViewController", @"delegate", @"dataSource", @"container", @"baseVC", @"viewController", @"providerContext"]);

label_0x26970c: ;
    r24 = hook_or_fn_0x190d78(r18, v8[0]);
    r25 = hook_or_fn_0x269adc(r24, v8[0]);
    if (!r25) goto label_0x269758;
    r26 = DYMsg(r15, @selector(containsObject:), r24);
    if ((r26 & 1)) goto label_0x269758;
    r27 = DYMsg(r1, @selector(indexOfObjectIdenticalTo:), r24);
    if (r27 != 9223372036854775807) goto label_0x269758;
    r28 = DYMsg(r1, @selector(count));
    if (r28 > 47) goto label_0x269758;
    r29 = DYMsg(r1, @selector(addObject:), r24);
    if ((0 + 1) < r22) goto label_0x269700;
    r30 = DYMsg(@[@"parentViewController", @"delegate", @"dataSource", @"container", @"baseVC", @"viewController", @"providerContext"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r30) goto label_0x2696fc;
    goto label_0x2696a4;
    if (stack_chk_guard != v8) goto label_0x2697ac;
    return r16;

label_0x2697ac: ;

label_0x269578: ;
label_0x2695e0: ;
label_0x269658: ;
label_0x2696a4: ;
label_0x269700: ;
label_0x269758: ;
label_0x269774: ;
label_0x269780: ;
    return (DYVal)DYVal();
}

// [0x2697b0..0x269800]
DYVal hook_or_fn_0x2697b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x2697ec;
    r1 = DYCallSDK(strcmp, arg0, "点赞", arg2, arg3);
    if (!r1) goto label_0x2697f4;
    r2 = DYCallSDK(strcmp, arg0, "推荐", arg2, arg3);
    goto label_0x2697f8;

label_0x2697ec: ;
    return -1;

label_0x2697f4: ;

label_0x2697f8: ;
    return v0;
}

// [0x269800..0x2698b4] // Refs: NSArray
DYVal hook_or_fn_0x269800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x190d78(arg0, @"tabItems", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x26984c;
    r4 = DYMsg(r1, @selector(count));
    if (r4) goto label_0x26986c;

label_0x26984c: ;
    r5 = hook_or_fn_0x190d78(arg0, @"modelsArray");

label_0x26986c: ;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x26989c;
    r8 = DYMsg(r5, @selector(count));
    if (!r8) goto label_0x26989c;
    r9 = DYMsg(r5, @selector(count));
    if (r9 > 16) goto label_0x26989c;
    r10 = DYMsg(r5, @selector(copy));
    goto label_0x2698a0;

label_0x26989c: ;
    return 0;

label_0x2698a0: ;
    return (DYVal)DYVal();
}

// [0x2698b4..0x2698fc]
DYVal hook_or_fn_0x2698b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x2697b0((*DYVal(arg0)), arg1, arg2, arg3);
    if (((r1 >> 31) & 1)) goto label_0x2698f0;
    if (r1 != arg0[0x18]) goto label_0x2698f0;
    if (((arg0[0x8] >> 63) & 1)) goto label_0x2698f0;
    goto label_0x2698f4;

label_0x2698f0: ;

label_0x2698f4: ;
    return v0;
}

// [0x2698fc..0x269a40] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2698fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30, w8;
    r1 = hook_or_fn_0x269500(arg1, @"AWEProfileMergedTabItemModel", v30, arg3);
    if (!r1) goto label_0x269a34;
    r2 = hook_or_fn_0x190d78(arg1, @"title", v30, arg3);
    r3 = hook_or_fn_0x190d78(arg1, @"childTabType", v30, arg3);
    r4 = hook_or_fn_0x190d78(arg1, @"provider", v30, arg3);
    r5 = hook_or_fn_0x190d78(r4, @"tabType", v30, arg3);
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r2, r6, v30, arg3);
    if (!(r7 & 1)) goto label_0x2699b8;
    r8 = DYMsg(r2, @selector(UTF8String));
    *arg0 = r8;

label_0x2699b8: ;
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r3, r9);
    if (!(r10 & 1)) goto label_0x269a24;
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r5, r11);
    if (!(r12 & 1)) goto label_0x269a24;
    r13 = DYMsg(r3, @selector(longLongValue));
    *(arg0 + 0x8) = r13;
    r14 = DYMsg(r5, @selector(longLongValue));
    *(arg0 + 0x10) = r14;
    r15 = hook_or_fn_0x269500(r4, @"AWELikeMergedTabProvider");
    if (!(r15 & 1)) goto label_0x269a08;
    goto label_0x269a20;

label_0x269a08: ;
    r16 = hook_or_fn_0x269500(r4, @"AWEFamiliarRecommendMergedTabProvider");
    if (!r16) goto label_0x269a24;

label_0x269a20: ;
    *(arg0 + 0x18) = w8;

label_0x269a34: ;
    return arg1;

label_0x269a24: ;
    return (DYVal)DYVal();
}

// [0x269a40..0x269adc] // Refs: NSMethodSignature
DYVal hook_or_fn_0x269a40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal cond;
    if (!arg0) goto label_0x269ad0;
    if (!arg1) goto label_0x269ad0;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x269ad0;
    r3 = DYCallSDK(method_getNumberOfArguments, r2, arg1, arg2, arg3);
    if (cond != 0) goto label_0x269ac0;
    r4 = DYCallSDK(method_getTypeEncoding, r2, arg1, arg2, arg3);
    r5 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r4);
    if (!r5) goto label_0x269ac8;
    r6 = DYMsg(r5, @selector(methodReturnType));
    goto label_0x269acc;

label_0x269ac0: ;
    goto label_0x269ad0;

label_0x269ac8: ;

label_0x269ad0: ;
    return 0;

label_0x269acc: ;
    return (DYVal)DYVal();
}

// [0x269adc..0x269b54] // Refs: UIViewController
DYVal hook_or_fn_0x269adc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x269b2c;
    r3 = hook_or_fn_0x269500(arg0, @"AWEUserHomeBaseComponent", arg2, arg3);
    if ((r3 & 1)) goto label_0x269b2c;
    r4 = hook_or_fn_0x269500(arg0, @"AWEUserDetailBaseComponent", arg2, arg3);
    if ((r4 & 1)) goto label_0x269b2c;
    r5 = hook_or_fn_0x269500(arg0, @"AWEProfileBaseHeaderSectionController", arg2, arg3);
    if (!(r5 & 1)) goto label_0x269b40;

label_0x269b2c: ;
    return 1;

label_0x269b40: ;
    r6 = hook_or_fn_0x269500(arg0, @"AWEProfileMergedTabProviderContext");
    goto label_0x269b30;

label_0x269b30: ;
    return (DYVal)DYVal();
}

// [0x269b54..0x269c30]
DYVal hook_or_fn_0x269b54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10;
    r1 = DYMsg(*(arg0 + 0x50), @selector(dismissViewControllerAnimated:completion:), 1, &local_0x10);
    return arg1;
    r2 = __Unwind_Resume(arg1, (arg0 + 0x58), 1, &local_0x10);
    return (DYVal)DYVal();
}

// [0x269c30..0x269c68]
DYVal hook_or_fn_0x269c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x58), (arg1 + 0x58), arg2, arg3);
}

// [0x269c68..0x269c9c]
DYVal hook_or_fn_0x269c68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x269c9c..0x269dd0]
DYVal hook_or_fn_0x269c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v8;
    r1 = hook_or_fn_0x190cc4(@"listClear.enabled", arg1, arg2, arg3);
    if (!r1) goto label_0x269db4;
    r2 = hook_or_fn_0x191df0(r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(isEqual:), r2);
    if (!r3) goto label_0x269db0;
    if (!(arg0[0x68] & 1)) goto label_0x269cf4;
    if (!(arg0[0x28][0x38] & 1)) goto label_0x269d18;
    goto label_0x269db4;
    r4 = hook_or_fn_0x269374(*(arg0 + 0x50), arg0[0x20], 0, arg3);
    if (!r4) goto label_0x269dac;
    if ((arg0[0x28][0x38] & 1)) goto label_0x269db4;

label_0x269d18: ;
    r5 = DYMsg(arg0[0x28], @selector(setFromSettings:), arg0[0x68]);
    r6 = DYMsg(r5, @selector(setFolder:), arg0[0x68]);
    r7 = DYMsg(arg0[0x28], @selector(setCollectionSelection:), 0);
    r8 = DYMsg(arg0[0x28], @selector(setFolders:), 0);
    r9 = DYMsg(arg0[0x28], @selector(setSelectedFolderIDs:), 0);
    r10 = DYMsg(r9, @selector(setCollectionScope:), ((v8 == 0) ? DYVal(0 ) : DYVal(2)));
    r11 = DYMsg(arg0[0x28], @selector(setReadLimit:), arg0[0x58]);
    r12 = DYMsg(arg0[0x38], @selector(boolValue));
    r13 = DYMsg(arg0[0x28], @selector(setReverseOrder:), r12);
    r14 = DYMsg(arg0[0x28], @selector(startKind:user:owner:mergedContainer:), arg0[0x60], arg0[0x40], *(arg0 + 0x50), arg0[0x48]);
    return *(arg0 + 0x50);

label_0x269db4: ;
    return hook_or_fn_0x192488(@"账号或任务已变化，请重新操作");

label_0x269cf4: ;
label_0x269dac: ;
label_0x269db0: ;
    return (DYVal)DYVal();
}

// [0x269dd0..0x269e00]
DYVal hook_or_fn_0x269dd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), arg2, arg3);
}

// [0x269e00..0x269e30]
DYVal hook_or_fn_0x269e00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x269e30..0x26a08c] // Refs: NSNumber, UINavigationController
DYVal hook_or_fn_0x269e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x269ec0;
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x26a050;
    r4 = DYMsg(arg0, @selector(view));
    r5 = DYMsg(r4, @selector(window));
    r6 = hook_or_fn_0x1916ec(r5, v30, arg2, arg3);
    if (r5 == r6) goto label_0x269ec8;

label_0x269ec0: ;
    goto label_0x26a070;

label_0x269ec8: ;
    r7 = hook_or_fn_0x190d78(arg0, @"isViewDidAppear");
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x269ef8;
    r10 = DYMsg(r7, @selector(boolValue));
    if (!r10) goto label_0x26a050;

label_0x269ef8: ;
    r11 = DYMsg(arg0, @selector(view));
    if (!r11) goto label_0x269f54;

label_0x269f18: ;
    if (0 > 47) goto label_0x269f54;
    r12 = DYMsg(r11, @selector(isHidden));
    if ((r12 & 1)) goto label_0x26a058;
    r13 = DYMsg(r11, @selector(alpha));
    if (d0 > d8) goto label_0x26a058;
    r14 = DYMsg(r11, @selector(superview));
    if (r14) goto label_0x269f18;

label_0x269f64: ;
    if (arg0 > 0) goto label_0x26a064;
    r15 = DYMsg(arg0, @selector(isBeingDismissed));
    if ((r15 & 1)) goto label_0x26a064;
    r16 = DYMsg(arg0, @selector(isMovingFromParentViewController));
    if ((r16 & 1)) goto label_0x26a064;
    r17 = DYMsg(arg0, @selector(presentedViewController));
    if (!r17) goto label_0x269fac;
    r18 = DYMsg(r17, @selector(isBeingDismissed));
    if (!r18) goto label_0x26a060;

label_0x269fac: ;
    r19 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, arg0, r19);
    if (!(r20 & 1)) goto label_0x26a02c;
    r21 = DYMsg(arg0, @selector(visibleViewController));
    if (!r21) goto label_0x26a028;
    if (r21 == arg0) goto label_0x26a028;
    r22 = DYMsg(arg0, @selector(view));
    r23 = DYMsg(r21, @selector(view));
    r24 = DYMsg(r22, @selector(isDescendantOfView:), r23);
    if (!(r24 & 1)) goto label_0x26a060;
    goto label_0x26a02c;
    r25 = DYMsg(arg0, @selector(parentViewController));
    goto label_0x269f64;

label_0x26a050: ;
    goto label_0x26a06c;

label_0x26a058: ;
    goto label_0x26a068;
    return 0;

label_0x269f54: ;
label_0x26a028: ;
label_0x26a02c: ;
label_0x26a060: ;
label_0x26a064: ;
label_0x26a068: ;
label_0x26a06c: ;
label_0x26a070: ;
    return (DYVal)DYVal();
}

// [0x26a08c..0x26a12c] // Refs: NSMethodSignature
DYVal hook_or_fn_0x26a08c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x269a40(arg0, arg1, 118, arg2);
    if (!r1) goto label_0x26a10c;
    r2 = DYCallSDK(object_getClass, arg0, arg1, 118, arg2);
    r3 = DYCallSDK(class_getInstanceMethod, r2, arg1, 118, arg2);
    r4 = DYCallSDK(method_getTypeEncoding, r3, arg1, 118, arg2);
    r5 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r4);
    if (!r5) goto label_0x26a104;

label_0x26a0e0: ;
    if (arg2 == 2) goto label_0x26a114;
    r6 = DYMsg(r5, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r6)) == 64) goto label_0x26a0e0;

label_0x26a104: ;
    goto label_0x26a118;

label_0x26a10c: ;
    goto label_0x26a11c;

label_0x26a114: ;
    return 1;

label_0x26a118: ;
label_0x26a11c: ;
    return (DYVal)DYVal();
}

// [0x26a12c..0x26a14c]
DYVal hook_or_fn_0x26a12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x26a14c..0x26a1dc] // Refs: NSCharacterSet
DYVal hook_or_fn_0x26a14c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x191d50(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x26a180;
    r3 = DYMsg(r1, @selector(isEqualToString:), @"0");
    if (!(r3 & 1)) goto label_0x26a188;

label_0x26a180: ;
    goto label_0x26a1cc;

label_0x26a188: ;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789");
    r5 = DYMsg(r4, @selector(invertedSet));
    r6 = DYMsg(r1, @selector(rangeOfCharacterFromSet:), r5);
    return ((r6 == 9223372036854775807) ? DYVal(r1 ) : DYVal(0));

label_0x26a1cc: ;
    return (DYVal)DYVal();
}

// [0x26a1dc..0x26a214]
DYVal hook_or_fn_0x26a1dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8;
    if (arg0[0x30] != 1) goto label_0x26a1f0;
    if (!(arg0[0x31] & 1)) goto label_0x26a1f8;

label_0x26a1f0: ;
    goto label_0x26a20c;

label_0x26a1f8: ;
    *(v0 + 0x31) = 1;
    *(v0 + 0x8) = (v0[0x8] + 1);

label_0x26a20c: ;
    return v8;
}

// [0x26a214..0x26a27c]
DYVal hook_or_fn_0x26a214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x26a268;
    if (*(arg0 + 0x20)[0x38] != 1) goto label_0x26a268;
    if (*(arg0 + 0x20)[0x39] != 1) goto label_0x26a268;
    if (*(arg0 + 0x20)[0x8] != arg0[0x28]) goto label_0x26a268;
    if (*(arg0 + 0x20)[0x10] != arg0[0x30]) goto label_0x26a268;
    r1 = DYMsg(*(arg0 + 0x20), @selector(current));
    goto label_0x26a26c;

label_0x26a268: ;
    return 0;

label_0x26a26c: ;
    return (DYVal)DYVal();
}

// [0x26a27c..0x26a2e4]
DYVal hook_or_fn_0x26a27c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x28);
}

// [0x26a2e4..0x26a56c] // Refs: NSString
DYVal hook_or_fn_0x26a2e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v0, v30, v8, v9;
    if (!*(arg0 + 0x28)) goto label_0x26a414;
    if (*(arg0 + 0x28)[0x38] != 1) goto label_0x26a414;
    if (*(arg0 + 0x28)[0x39] != 1) goto label_0x26a414;
    if (v9 != arg0[0x30]) goto label_0x26a414;
    if (*(arg0 + 0x28)[0x10] != arg0[0x38]) goto label_0x26a414;
    r1 = DYMsg(*(arg0 + 0x28), @selector(current));
    if (!r1) goto label_0x26a414;
    r2 = hook_or_fn_0x26a56c((*(arg0 + 0x28) + 8), v30, arg2, arg3);
    if (!r2) goto label_0x26a414;
    r3 = DYMsg(*(arg0 + 0x28), @selector(setPauseReason:), 0);
    r4 = DYMsg(arg0[0x20], @selector(intercepted));
    if (!r4) goto label_0x26a37c;
    r5 = DYMsg(arg0[0x20], @selector(received));
    if (!r5) goto label_0x26a37c;
    r6 = DYMsg(arg0[0x20], @selector(verified));
    goto label_0x26a380;

label_0x26a37c: ;

label_0x26a380: ;
    r7 = DYMsg(arg0[0x20], @selector(failedIDs));
    r8 = DYMsg(r7, @selector(count));
    if (*(arg0 + 0x28)[0x38] != 1) goto label_0x26a3cc;
    if (*(arg0 + 0x28)[0x38] > 1) goto label_0x26a3cc;
    if (!*(arg0 + 0x28)[0x3a]) goto label_0x26a3cc;
    if (*(arg0 + 0x28)[0x38] <= 1) goto label_0x26a42c;
    r9 = DYMsg(arg0[0x20], @selector(setCurrent:), 0);
    r10 = DYMsg(arg0[0x20], @selector(failureReason));
    r11 = DYMsg(arg0[0x20], @selector(submitted));
    r12 = DYMsg(*(arg0 + 0x28), @selector(finish:success:uncertain:), ((r10 == 0) ? DYVal(@"本批结果未能确认，已停止" ) : DYVal(r10)), 0, r11);

label_0x26a410: ;

label_0x26a414: ;
    return *(arg0 + 0x28);

label_0x26a42c: ;
    *(*(arg0 + 0x28) + 0x20) = (v9 + v8);
    if (!v0) goto label_0x26a490;
    r13 = DYMsg(arg0[0x20], @selector(setCurrent:), 0);
    r14 = DYMsg(arg0[0x20], @selector(failedIDs));
    r15 = DYMsg(r14, @selector(count));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本批 %lu 项未能取消，已停止");
    r17 = DYMsg(*(arg0 + 0x28), @selector(finish:success:uncertain:), r16, 0, 0);
    goto label_0x26a50c;
    r18 = DYMsg(r14[0x20], @selector(setCurrent:), 0);
    r19 = DYMsg(*(arg0 + 0x28), @selector(updateProgress));
    if ((v9 + v8) != ((r10 == 0) ? DYVal(@"本批结果未能确认，已停止" ) : DYVal(r10))) goto label_0x26a514;
    r20 = DYMsg(*(arg0 + 0x28), @selector(kind));
    r21 = DYMsg(@[@"推荐", @"收藏", @"喜欢"], @selector(objectAtIndexedSubscript:), r20);
    r22 = DYMsg(*(arg0 + 0x28), @selector(hasUnavailableItems));
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已取消%@ %lu 项%@");
    r24 = DYMsg(*(arg0 + 0x28), @selector(finish:success:uncertain:), r23, 1, 0);

label_0x26a50c: ;
    goto label_0x26a410;
    r25 = DYMsg(*(arg0 + 0x28), @selector(setReceipt:), 0);
    r26 = DYCallSDK(CACurrentMediaTime, r25, 0);
    r27 = DYMsg(*(arg0 + 0x28), @selector(slowed));
    r28 = DYMsg(*(arg0 + 0x28), @selector(setNextStepAt:), 0);
    goto label_0x26a414;

label_0x26a3cc: ;
label_0x26a490: ;
label_0x26a514: ;
    return (DYVal)DYVal();
}

// [0x26a56c..0x26a5a8]
DYVal hook_or_fn_0x26a56c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (arg0[0x30] != 1) goto label_0x26a5a4;
    if (arg0[0x31] != 1) goto label_0x26a5a4;
    if ((*DYVal(arg0)) != arg1) goto label_0x26a5a4;
    if (arg0[0x8] != arg2) goto label_0x26a5a4;
    *(arg0 + 0x31) = 0;
    return 1;
    return 0;

label_0x26a5a4: ;
    return (DYVal)DYVal();
}

// [0x26a5a8..0x26a638]
DYVal hook_or_fn_0x26a5a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1, v8, w9;
    if (arg0[0x30] != 1) goto label_0x26a5bc;
    if (!(arg0[0x32] & 1)) goto label_0x26a5c4;

label_0x26a5bc: ;
    return 3;

label_0x26a5c4: ;
    if (v1 hi (0x7530 - v0[0x10])) goto label_0x26a5ec;
    *(v0 + 0x20) = (v0[0x20] + 1);
    if ((v0[0x20] + 1) <= 0x9c4) goto label_0x26a5f4;

label_0x26a5ec: ;
    return 4;

label_0x26a5f4: ;
    *(v0 + 0x10) = (v8 + v1);
    if (!v1) goto label_0x26a608;
    goto label_0x26a610;

label_0x26a608: ;

label_0x26a610: ;
    *(v0 + 0x28) = v8;
    return (((v8 < 3) != 0) ? w9 : 5);
}

// [0x26a638..0x26a63c]
DYVal hook_or_fn_0x26a638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x26a63c..0x26a640]
DYVal hook_or_fn_0x26a63c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x26a640..0x26a6c8]
DYVal hook_or_fn_0x26a640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x48);
}

// [0x26a6c8..0x26a6dc]
DYVal hook_or_fn_0x26a6c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, arg1, __global_block_0x26a884, arg3);
}

// [0x26a6dc..0x26a834] // Refs: NSArray
DYVal hook_or_fn_0x26a6dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x271b04(arg1, arg1, arg2, arg3);
    *(arg0[0x28][0x8] + 0x28) = r1;
    r2 = hook_or_fn_0x190d78(arg1, @"cursor", arg2, arg3);
    r3 = hook_or_fn_0x191d50(r2, @"cursor", arg2, arg3);
    *(arg0[0x30][0x8] + 0x28) = r3;
    r4 = hook_or_fn_0x190d78(arg1, @"disabledItemIds", arg2, arg3);
    *(arg0[0x38][0x8] + 0x28) = r4;
    r5 = hook_or_fn_0x190d78(arg1, @"awemeList", arg2, arg3);
    if (!*(arg0 + 0x40)) goto label_0x26a80c;
    if (*(arg0 + 0x40)[0x38] != 1) goto label_0x26a80c;
    if (*(arg0 + 0x40)[0x39] != 1) goto label_0x26a80c;
    if (*(arg0 + 0x40)[0x8] != arg0[0x48]) goto label_0x26a80c;
    if (*(arg0 + 0x40)[0x10] != arg0[0x50]) goto label_0x26a80c;
    r6 = hook_or_fn_0x190d78(arg1, @"disabledItemIds", arg2, arg3);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x26a808;
    r9 = DYMsg(r6, @selector(count));
    if (!r9) goto label_0x26a808;
    r10 = DYMsg(*(arg0 + 0x40), @selector(setHasUnavailableItems:), 1);

label_0x26a80c: ;
    return (arg0[0x20][0x10])(arg0[0x20], r5, arg2);
    return arg1;

label_0x26a808: ;
    return (DYVal)DYVal();
}

// [0x26a834..0x26a85c]
DYVal hook_or_fn_0x26a834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    r3 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    r4 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 8, arg3);
}

// [0x26a85c..0x26a884]
DYVal hook_or_fn_0x26a85c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    r3 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x26a884..0x26a888] // GlobalBlock struct @ 0x744d10
DYVal __global_block_invoke_0x26a884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x26a888..0x26a8b0]
DYVal hook_or_fn_0x26a888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 8, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    r3 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
}

// [0x26a8b0..0x26a8d4]
DYVal hook_or_fn_0x26a8b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return __Block_object_dispose(arg0[0x20], 8, arg2, arg3);
}

// [0x26a8d4..0x26aef4] // Refs: AWEAwemeModel, NSArray, NSNumber
DYVal hook_or_fn_0x26a8d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v1, v2, v30, v8, v9;
    if (!*(arg0 + 0x48)) goto label_0x26ab70;
    if (*(arg0 + 0x48)[0x38] != 1) goto label_0x26ab70;
    if (*(arg0 + 0x48)[0x39] != 1) goto label_0x26ab70;
    if (v9 != arg0[0x50]) goto label_0x26ab70;
    if (*(arg0 + 0x48)[0x10] != arg0[0x58]) goto label_0x26ab70;
    r1 = DYMsg(*(arg0 + 0x48), @selector(current));
    if (!r1) goto label_0x26ab70;
    r2 = hook_or_fn_0x26a56c((*(arg0 + 0x48) + 8), v30, arg2, arg3);
    if (!r2) goto label_0x26ab70;
    if (arg0[0x20]) goto label_0x26aaf8;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x26aaf8;
    r5 = DYMsg(*(arg0 + 0x48), @selector(setPauseReason:), 0);
    r6 = DYMsg(*(arg0 + 0x48), @selector(setReadRetryCount:), 0);
    r7 = DYMsg(*(arg0 + 0x48), @selector(collectionSelection));
    if (!r7) goto label_0x26a984;
    r8 = DYMsg(*(arg0 + 0x48), @selector(collectionScope));
    if (r8 != 1) goto label_0x26a984;
    r9 = DYMsg(*(arg0 + 0x48), @selector(classificationReady));
    if (!(r9 & 1)) goto label_0x26ad74;

label_0x26a984: ;
    r10 = DYMsg(*(arg0 + 0x48), @selector(snapshot));
    r11 = DYMsg(r10, @selector(count));
    r12 = DYMsg(arg0[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r12) goto label_0x26aaf0;

label_0x26a9c4: ;

label_0x26a9c8: ;
    if ((*DYVal(v8)) == v9) goto label_0x26a9d8;
    r13 = DYCallSDK(objc_enumerationMutation, arg0[0x28]);
    r14 = hook_or_fn_0x190d78((*DYVal(v8))[0], @"itemID");
    r15 = hook_or_fn_0x26a14c(r14, @"itemID");
    if (!r15) goto label_0x26aa3c;
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeModel")) goto label_0x26aa3c;
    r16 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEAwemeModel"));
    if (!(r16 & 1)) goto label_0x26aa3c;
    r17 = DYMsg(*(arg0 + 0x48), @selector(classifiedIDs));
    r18 = DYMsg(r17, @selector(containsObject:), r15);
    if (!r18) goto label_0x26aa54;
    goto label_0x26aa44;
    r19 = DYMsg(*(arg0 + 0x48), @selector(setHasUnavailableItems:), 1);
    if ((0 + 1) < r12) goto label_0x26a9c8;
    goto label_0x26aae4;

label_0x26aa54: ;
    r20 = DYMsg(*(arg0 + 0x48), @selector(seenIDs));
    r21 = DYMsg(r20, @selector(containsObject:), r15);
    if ((r21 & 1)) goto label_0x26aa44;
    r22 = DYMsg(*(arg0 + 0x48), @selector(snapshot));
    r23 = DYMsg(r22, @selector(count));
    r24 = DYMsg(*(arg0 + 0x48), @selector(readLimit));
    if (r23 >= r24) goto label_0x26ab84;
    r25 = DYMsg(*(arg0 + 0x48), @selector(seenIDs));
    r26 = DYMsg(r25, @selector(addObject:), r15);
    r27 = DYMsg(*(arg0 + 0x48), @selector(snapshot));
    r28 = DYMsg(r27, @selector(addObject:), (*DYVal(v8))[0]);
    goto label_0x26aa44;
    r29 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r29) goto label_0x26a9c4;

label_0x26aaf0: ;
    goto label_0x26ab90;

label_0x26aaf8: ;
    r30 = DYMsg(*(arg0 + 0x48), @selector(readRetryCount));
    r31 = DYMsg(*(arg0 + 0x48), @selector(setReadRetryCount:), (((r30 + 1) >= 3) ? 3 : (r30 + 1)));
    r32 = DYCallSDK(CACurrentMediaTime, r31, (((r30 + 1) >= 3) ? 3 : (r30 + 1)));
    r33 = DYMsg(*(arg0 + 0x48), @selector(readRetryCount));
    r34 = DYMsg(*(arg0 + 0x48), @selector(setNextStepAt:), (((r30 + 1) >= 3) ? 3 : (r30 + 1)));
    r35 = hook_or_fn_0x26af50(r34, (((r30 + 1) >= 3) ? 3 : (r30 + 1)));
    r36 = DYMsg(*(arg0 + 0x48), @selector(setPauseReason:), ((r35 != 0) ? DYVal(@"检测到抖音验证，读取已暂停；完成验证后可继续" ) : DYVal(@"列表读取请求未成功，尚未执行取消；请检查网络后重试")));
    r37 = DYMsg(*(arg0 + 0x48), @selector(setSlowed:), 1);
    r38 = DYMsg(*(arg0 + 0x48), @selector(updateProgress));
    if (stack_chk_guard != @"列表读取请求未成功，尚未执行取消；请检查网络后重试") goto label_0x26aef0;
    return *(arg0 + 0x48);
    r39 = DYMsg(*(arg0 + 0x48), @selector(folderReader));
    if (!r39) goto label_0x26abc0;
    goto label_0x26abe4;

label_0x26abc0: ;
    r40 = DYMsg(*(arg0 + 0x48), @selector(dataController));
    r41 = hook_or_fn_0x271b04(r40);
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r41, r42);
    if (!(r43 & 1)) goto label_0x26ac24;
    r44 = DYMsg(r41, @selector(boolValue));
    r45 = DYMsg(*(arg0 + 0x48), @selector(folderReader));
    if (!r45) goto label_0x26ac54;
    goto label_0x26ac68;

label_0x26ac24: ;
    r46 = DYMsg(*(arg0 + 0x48), @selector(snapshot));
    r47 = DYMsg(r46, @selector(count));
    *(*(arg0 + 0x48) + 0x18) = r47;
    r48 = DYMsg(*(arg0 + 0x48), @selector(setPauseReason:), @"分页状态暂不可用，已保留读取结果");
    r49 = DYMsg(*(arg0 + 0x48), @selector(updateProgress));
    goto label_0x26ad6c;

label_0x26ac54: ;
    r50 = DYMsg(*(arg0 + 0x48), @selector(cursor));
    r51 = DYMsg(r50, @selector(length));
    if (!r51) goto label_0x26ac98;
    r52 = DYMsg(*(arg0 + 0x48), @selector(seenCursors));
    r53 = DYMsg(r52, @selector(containsObject:), r50);
    goto label_0x26ac9c;

label_0x26ac98: ;
    r54 = DYMsg(r50, @selector(length));
    if (!r54) goto label_0x26acc0;
    r55 = DYMsg(*(arg0 + 0x48), @selector(seenCursors));
    r56 = DYMsg(r55, @selector(addObject:), r50);
    r57 = DYMsg(*(arg0 + 0x48), @selector(collectionSelection));
    if (!r57) goto label_0x26ad00;
    r58 = DYMsg(*(arg0 + 0x48), @selector(folderReader));
    if (r58) goto label_0x26acec;
    r59 = DYMsg(*(arg0 + 0x48), @selector(collectionScope));
    if (r59 != 1) goto label_0x26ad00;

label_0x26acec: ;
    r60 = DYMsg(r46[0x28], @selector(count));
    if (!r60) goto label_0x26ad00;
    *(*(arg0 + 0x48) + 0x30) = 0;

label_0x26ad00: ;
    r61 = DYMsg(*(arg0 + 0x48), @selector(snapshot));
    r62 = DYMsg(r61, @selector(count));
    r63 = DYMsg(*(arg0 + 0x48), @selector(readLimit));
    if ((r63 + -30001) < -30000) goto label_0x26ad48;
    if ((r63 + -30001) <= -30000) goto label_0x26ada0;
    r64 = DYMsg(*(arg0 + 0x48), @selector(updateProgress));
    r65 = DYMsg(*(arg0 + 0x48), @selector(setPauseReason:), @"本页未返回新的分页位置，已保留读取结果");
    r66 = DYMsg(*(arg0 + 0x48), @selector(setSlowed:), 1);
    r67 = DYMsg(*(arg0 + 0x48), @selector(updateProgress));
    goto label_0x26ab70;

label_0x26ad74: ;
    r68 = DYMsg(*(arg0 + 0x48), @selector(readClassificationItems:disabled:more:cursor:), v2, v8[0x8][0x28], v8[0x8][0x8][0x28], v9[0x8][0x28]);
    goto label_0x26ab70;

label_0x26ada0: ;
    r69 = hook_or_fn_0x26a5a8((*(arg0 + 0x48) + 8), (((v8 + v1) >= v0) ? 0 : r44), 0);
    r70 = DYMsg(*(arg0 + 0x48), @selector(updateProgress));
    if ((r69 - 1) > 4) goto label_0x26ae30;
    return ((0x26ad50 + (DYVal(0x5c22d2)[(r69 - 1)] << 2)))(r70, (((v8 + v1) >= v0) ? 0 : r44), 0);
    r71 = DYMsg(*(arg0 + 0x48), @selector(collectionSelection));
    if (!r71) goto label_0x26ae14;
    r72 = DYMsg(*(arg0 + 0x48), @selector(snapshot));
    r73 = DYMsg(r72, @selector(count));
    r74 = DYMsg(*(arg0 + 0x48), @selector(readLimit));
    if (r73 >= r74) goto label_0x26ae88;

label_0x26ae14: ;
    r75 = DYMsg(*(arg0 + 0x48), @selector(completeReadScope));
    goto label_0x26ad68;
    r76 = DYMsg(*(arg0 + 0x48), @selector(stop:), @"已到本次读取上限，尚未执行取消，请减少读取数量");
    goto label_0x26ad68;
    r77 = DYMsg(*(arg0 + 0x48), @selector(setNextFirst:), 0);
    r78 = DYMsg(*(arg0 + 0x48), @selector(setReadCheckpoint:), 0);
    r79 = DYCallSDK(CACurrentMediaTime, r78, 0);
    r80 = DYMsg(*(arg0 + 0x48), @selector(slowed));
    r81 = DYMsg(*(arg0 + 0x48), @selector(setNextStepAt:), 0);
    goto label_0x26ad68;

label_0x26ae88: ;
    if (!(v8 & 1)) goto label_0x26ae98;
    goto label_0x26aee0;

label_0x26ae98: ;
    r82 = DYMsg(*(arg0 + 0x48), @selector(folderReader));
    if (!r82) goto label_0x26ae10;
    r83 = DYMsg(*(arg0 + 0x48), @selector(folderIndex));
    r84 = DYMsg(*(arg0 + 0x48), @selector(folders));
    r85 = DYMsg(r84, @selector(count));
    if ((r83 + 1) >= r85) goto label_0x26ae14;

label_0x26aee0: ;
    r86 = DYMsg(*(arg0 + 0x48), @selector(setPauseReason:), @"已达单次读取上限，尚未清理；可在进度中确认仅清理已读范围");
    goto label_0x26ad64;

label_0x26aef0: ;

label_0x26a9d8: ;
label_0x26aa3c: ;
label_0x26aa44: ;
label_0x26aae4: ;
label_0x26ab70: ;
label_0x26ab84: ;
label_0x26ab90: ;
label_0x26abe4: ;
label_0x26ac68: ;
label_0x26ac9c: ;
label_0x26acc0: ;
label_0x26ad48: ;
label_0x26ad64: ;
label_0x26ad68: ;
label_0x26ad6c: ;
label_0x26ae10: ;
label_0x26ae30: ;
    return (DYVal)DYVal();
}

// [0x26aef4..0x26af20]
DYVal hook_or_fn_0x26aef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    r2 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
    r3 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 8, arg3);
}

// [0x26af20..0x26af50]
DYVal hook_or_fn_0x26af20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_dispose(arg0[0x40], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    r3 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x26af50..0x26b19c] // Refs: BDTuringVerifyView, NSMutableArray, UIApplication, UIWindowScene
DYVal hook_or_fn_0x26af50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!DYCallSDK(NSClassFromString, @"BDTuringVerifyView")) goto label_0x26b174;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(connectedScenes));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (!r4) goto label_0x26b098;

label_0x26afd4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x26afe4;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x26afe4: ;
    r6 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x26b080;
    r8 = DYMsg(v8[0], @selector(activationState));
    if (r8 == 2) goto label_0x26b080;
    r9 = DYMsg(v8[0], @selector(windows));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r10) goto label_0x26b078;

label_0x26b034: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x26b044;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r12 & 1)) goto label_0x26b064;
    r13 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d8) goto label_0x26b064;
    r14 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r10) goto label_0x26b038;
    r15 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r15) goto label_0x26b034;
    if ((0 + 1) < r4) goto label_0x26afd8;
    r16 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (r16) goto label_0x26afd4;

label_0x26b098: ;
    r17 = DYMsg(r1, @selector(count));
    if (!r17) goto label_0x26b168;
    if (!-1500) goto label_0x26b168;
    r18 = DYMsg(r1, @selector(lastObject));
    r19 = DYMsg(r1, @selector(removeLastObject));
    r20 = DYMsg(r18, @selector(isHidden));
    if ((r20 & 1)) goto label_0x26b160;
    r21 = DYMsg(r18, @selector(alpha));
    if (d0 > 0.01) goto label_0x26b160;
    r22 = DYCallSDK(objc_opt_isKindOfClass, r18, DYCallSDK(NSClassFromString, @"BDTuringVerifyView"));
    if (!(r22 & 1)) goto label_0x26b144;
    r23 = DYMsg(r18, @selector(window));
    if (!r23) goto label_0x26b11c;
    r24 = DYMsg(r18, @selector(bounds));
    r25 = DYCallSDK(CGRectIsEmpty, r24, DYCallSDK(NSClassFromString, @"BDTuringVerifyView"));
    if (!r25) goto label_0x26b124;
    goto label_0x26b144;
    r26 = hook_or_fn_0x190d78(r18, @"isShow");
    r27 = DYMsg(r26, @selector(boolValue));
    if (r27) goto label_0x26b18c;

label_0x26b144: ;
    r28 = DYMsg(r18, @selector(subviews));
    r29 = DYMsg(r1, @selector(addObjectsFromArray:), r28);

label_0x26b160: ;
    goto label_0x26b0b0;

label_0x26b168: ;
    goto label_0x26b178;

label_0x26b174: ;
    if (stack_chk_guard != v8) goto label_0x26b198;
    return 0;
    goto label_0x26b16c;

label_0x26b198: ;

label_0x26afd8: ;
label_0x26b038: ;
label_0x26b044: ;
label_0x26b064: ;
label_0x26b078: ;
label_0x26b080: ;
label_0x26b0b0: ;
label_0x26b11c: ;
label_0x26b124: ;
label_0x26b16c: ;
label_0x26b178: ;
label_0x26b18c: ;
    return (DYVal)DYVal();
}

// [0x26b19c..0x26b1dc]
DYVal hook_or_fn_0x26b19c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (arg0[0x20][0x38] != 1) goto label_0x26b1d0;
    if (arg0[0x20][0x8] != arg0[0x28]) goto label_0x26b1d0;
    r1 = DYMsg(arg0[0x20], @selector(resumeReading));

label_0x26b1d0: ;
    return arg1;
}

// [0x26b1dc..0x26b240]
DYVal hook_or_fn_0x26b1dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(*(arg0 + 0x30), @selector(dismissViewControllerAnimated:completion:), 1, &local_0x8);
    return *(arg0 + 0x30);
}

// [0x26b240..0x26b288]
DYVal hook_or_fn_0x26b240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (arg0[0x20][0x38] != 1) goto label_0x26b27c;
    if (arg0[0x20][0x8] != arg0[0x28]) goto label_0x26b27c;
    r1 = DYMsg(arg0[0x20], @selector(stop:), @"已停止后续清理");

label_0x26b27c: ;
    return arg1;
}

// [0x26b288..0x26b350] // Refs: NSString
DYVal hook_or_fn_0x26b288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v20;
    r1 = DYMsg(arg0, @selector(snapshot));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(arg0[0x28], @selector(kind));
    r4 = DYMsg(@[@"推荐", @"收藏", @"喜欢"], @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"后续列表尚未读取。本次仅取消已读取的 %lu 项%@，其余作品保留。");
    r6 = hook_or_fn_0x192fe4(v20, @"清理已读取的作品？", r5, @"确认清理已读范围");
    return r1;
}

// [0x26b350..0x26b38c]
DYVal hook_or_fn_0x26b350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (arg0[0x20][0x38] != 1) goto label_0x26b384;
    if (arg0[0x20][0x8] != arg0[0x28]) goto label_0x26b384;
    if ((arg0[0x20][0x39] & 1)) goto label_0x26b384;
    if (!(arg0[0x20][0x3a] & 1)) goto label_0x26b388;

label_0x26b384: ;
    return v0;

label_0x26b388: ;
    return DYMsg(v0, @selector(beginRemoval));
}

// [0x26b38c..0x26b398]
DYVal hook_or_fn_0x26b38c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(stop:), arg2);
}

// [0x26b398..0x26b3f4]
DYVal hook_or_fn_0x26b398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x269a40(arg0, r1, 118, 2);
    if (!r2) goto label_0x26b3cc;
    r3 = DYMsg(arg0, r1, 118);
    return arg0;
    if (r1 != 1) goto label_0x26b3f0;
    r4 = DYCallSDK(objc_begin_catch, arg0, r1, 118, 2);
    r5 = DYCallSDK(objc_end_catch, r4, r1, 118, 2);
    goto label_0x26b3cc;

label_0x26b3f0: ;
    r6 = __Unwind_Resume();

label_0x26b3cc: ;
    return (DYVal)DYVal();
}

// [0x26b3f4..0x26b994] // Refs: NSArray, NSHashTable, NSMutableArray, NSNumber
DYVal hook_or_fn_0x26b3f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x138, local_0x1b8, local_0x50, local_0x90, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v21, v22, v29, v30, v8, w8;
    if (!*(arg0 + 0x30)) goto label_0x26b5e4;
    if ((*(arg0 + 0x30)[0x38] & 1)) goto label_0x26b5e4;
    if (*(arg0 + 0x30)[0x8] != arg0[0x40]) goto label_0x26b5e4;
    r1 = hook_or_fn_0x191df0(v22, v30, arg2, arg3);
    r2 = DYMsg(v22, @selector(isEqualToString:), r1);
    if (!r2) goto label_0x26b5cc;
    r3 = hook_or_fn_0x269374(*(arg0 + 0x38), v22, 0, arg3);
    if (!r3) goto label_0x26b5cc;
    r4 = hook_or_fn_0x269e30(*(arg0 + 0x38), v22, 0, arg3);
    if (!(r4 & 1)) goto label_0x26b5cc;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(applicationState));
    if (r6) goto label_0x26b5d0;
    r7 = hook_or_fn_0x269500(*(arg0 + 0x38), @"AWEUserHomeViewControllerV2", 0, arg3);
    r8 = hook_or_fn_0x26b398(*(arg0 + 0x38), ((r7 != 0) ? DYVal(@"refreshData" ) : DYVal(@"refreshUserData")), 0, arg3);
    r9 = DYCallSDK(NSSelectorFromString, @"tabVCForType:", ((r7 != 0) ? DYVal(@"refreshData" ) : DYVal(@"refreshUserData")), 0, arg3);
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = hook_or_fn_0x269500(v21, @"AWEProfileMergedTabContainerViewController", 0, arg3);
    if (!r11) goto label_0x26b540;
    r12 = hook_or_fn_0x2692b4(v21, @"AWEProfileMergedTabContainerViewController", 0, arg3);
    if (r12 != *(arg0 + 0x38)) goto label_0x26b540;
    r13 = DYMsg(r10, @selector(addObject:), v21);
    r14 = hook_or_fn_0x269a40(*(arg0 + 0x38), r9, 64, 3);
    if (!r14) goto label_0x26b6b4;
    r15 = DYMsg(*(arg0 + 0x38), @selector(methodSignatureForSelector:), r9);
    if (!r15) goto label_0x26b6b0;
    r16 = DYMsg(r15, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r16)) != 0x71) goto label_0x26b6b0;
    if (!arg0[0x48]) goto label_0x26b5fc;
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), DYVal(0x5cbc40)[arg0[0x48]]);
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 1);
    goto label_0x26b604;

label_0x26b5e4: ;
    if (stack_chk_guard != v8) goto label_0x26b98c;
    return v0;

label_0x26b5fc: ;
    r19 = DYMsg(@[@(0x801810), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe8), 16);
    if (!r19) goto label_0x26b6a8;

label_0x26b620: ;

label_0x26b624: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x26b634;
    r20 = DYCallSDK(objc_enumerationMutation, @[@(0x801810), @(9007199261256542)]);

label_0x26b634: ;
    r21 = DYMsg(v8[0], @selector(longLongValue));
    r22 = DYMsg(*(arg0 + 0x38), r9, r21);
    r23 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, r21);
    if (!(r24 & 1)) goto label_0x26b674;
    r25 = DYMsg(r10, @selector(addObject:), r22);
    if ((0 + 1) < r19) goto label_0x26b624;
    goto label_0x26b698;
    if (r23 != 1) goto label_0x26b990;
    r26 = DYCallSDK(objc_begin_catch, r22, r23, r22);
    r27 = DYCallSDK(objc_end_catch, r26, r23, r22);
    goto label_0x26b678;
    r28 = DYMsg(@[@(0x801810), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe8), 16);
    if (r28) goto label_0x26b620;

label_0x26b6b4: ;
    r29 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r30 = DYMsg(@[@"AWEFamiliarRecommendWorkViewController", @"AWEFavoriteViewController", @"AWELikeWorkViewController"], @selector(objectAtIndexedSubscript:), arg0[0x48]);
    r31 = DYMsg(r10, @selector(count));
    if (0 >= r31) goto label_0x26b97c;
    if (0 >= 32) goto label_0x26b97c;
    r32 = DYMsg(r10, @selector(objectAtIndexedSubscript:), 0);
    r33 = DYMsg(r29, @selector(containsObject:), r32);
    if ((r33 & 1)) goto label_0x26b968;
    r34 = DYMsg(r29, @selector(addObject:), r32);
    r35 = hook_or_fn_0x269500(r32, r30, r32);
    if ((@"recommendVC" & 1)) goto label_0x26b798;
    r36 = hook_or_fn_0x269500(r32, @"AWELikeWorkViewControllerV2", r32);

label_0x26b798: ;
    r37 = DYMsg(r32, @selector(isViewLoaded));
    if (w8 != 1) goto label_0x26b7b8;
    r38 = hook_or_fn_0x26b398(r32, ((arg0[0x48] == 0) ? DYVal(@"refreshDataIfNeed" ) : DYVal(@"refreshData")));

label_0x26b7b8: ;
    r39 = hook_or_fn_0x269500(r32, @"AWEProfileMergedTabContainerViewController");
    if (!r39) goto label_0x26b898;
    r40 = hook_or_fn_0x269800(r32, @"AWEProfileMergedTabContainerViewController");
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (!r41) goto label_0x26b894;

label_0x26b7f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x26b808;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x26b808: ;
    r43 = hook_or_fn_0x2698fc(&local_0x90, v8[0]);
    r44 = hook_or_fn_0x2698b4(&local_0x90, v8[0]);
    if (r44 != arg0[0x48]) goto label_0x26b87c;
    r45 = hook_or_fn_0x190d78(v8[0], @"provider");
    r46 = hook_or_fn_0x190d78(r45, ((arg0[0x48] == 2) ? DYVal(@"likeVC" ) : DYVal(@"recommendVC")));
    r47 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r46, r47);
    if (!(r48 & 1)) goto label_0x26b878;
    r49 = DYMsg(r10, @selector(count));
    if (r49 > 31) goto label_0x26b878;
    r50 = DYMsg(r10, @selector(addObject:), r46);
    if ((0 + 1) < r41) goto label_0x26b7fc;
    r51 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (r51) goto label_0x26b7f8;

label_0x26b898: ;
    r52 = hook_or_fn_0x269500(r32, @"AWEProfileTabContainerViewController");
    if (!r52) goto label_0x26b8f0;
    r53 = hook_or_fn_0x190d78(r32, @"baseVC");
    r54 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r53, r54);
    if (!(r55 & 1)) goto label_0x26b8ec;
    r56 = DYMsg(r10, @selector(count));
    if (r56 > 31) goto label_0x26b8ec;
    r57 = DYMsg(r10, @selector(addObject:), r53);
    r58 = DYMsg(r32, @selector(childViewControllers));
    r59 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x138, 16);
    if (!r59) goto label_0x26b964;

label_0x26b920: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x26b930;
    r60 = DYCallSDK(objc_enumerationMutation, r58);

label_0x26b930: ;
    r61 = DYMsg(r10, @selector(count));
    if (r61 > 31) goto label_0x26b948;
    r62 = DYMsg(r10, @selector(addObject:), v8[0]);
    if ((0 + 1) < r59) goto label_0x26b924;
    r63 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x138, 16);
    if (r63) goto label_0x26b920;
    goto label_0x26b724;
    goto label_0x26b5d0;

label_0x26b98c: ;

label_0x26b990: ;
    r64 = __Unwind_Resume();

label_0x26b540: ;
label_0x26b5cc: ;
label_0x26b5d0: ;
label_0x26b604: ;
label_0x26b674: ;
label_0x26b678: ;
label_0x26b698: ;
label_0x26b6a8: ;
label_0x26b6b0: ;
label_0x26b724: ;
label_0x26b7fc: ;
label_0x26b878: ;
label_0x26b87c: ;
label_0x26b894: ;
label_0x26b8ec: ;
label_0x26b8f0: ;
label_0x26b924: ;
label_0x26b948: ;
label_0x26b964: ;
label_0x26b968: ;
label_0x26b97c: ;
    return (DYVal)DYVal();
}

// [0x26b994..0x26b9b8]
DYVal hook_or_fn_0x26b994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), arg2, arg3);
}

// [0x26b9b8..0x26b9dc]
DYVal hook_or_fn_0x26b9b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x26b9dc..0x26ba44]
DYVal hook_or_fn_0x26b9dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x28)) goto label_0x26ba38;
    if (*(arg0 + 0x28)[0x38] != 1) goto label_0x26ba38;
    if (*(arg0 + 0x28)[0x8] != arg0[0x30]) goto label_0x26ba38;
    r1 = DYMsg(*(arg0 + 0x28), @selector(toastToken));
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    if (!r2) goto label_0x26ba38;
    r3 = DYMsg(*(arg0 + 0x28), @selector(stop:), @"已停止后续清理");

label_0x26ba38: ;
    return *(arg0 + 0x28);
}

// [0x26ba44..0x26ba4c]
DYVal hook_or_fn_0x26ba44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(settingsChanged));
}

// [0x26ba98..0x26bb24] // GlobalBlock struct @ 0x744c00 | Keys: DYInsSparkPreferencesChangedNotification | Refs: DY778ListClearJob, NSNotificationCenter
DYVal __global_block_invoke_0x26ba98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(new));
    g_data_0x88e5a8 = r1;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(addObserver:selector:name:object:), g_data_0x88e5a8, @selector(settingsChanged), @"DYInsSparkPreferencesChangedNotification", 0);
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(r4, @selector(addObserver:selector:name:object:), g_data_0x88e5a8, @selector(background), DYVal(UIApplicationDidEnterBackgroundNotification), 0);
    return r4;
}

#pragma mark - @implementation DY778ListClearJob

@implementation DY778ListClearJob

// [0x2644f0..0x2644f8]
- (BOOL)active {
    return ((DKPromptQueue *)(id)DYVal(self))->_active;
}

// [0x2644f8..0x264504]
- (void)background {
    DYMsg(self, @selector(stop:), @"已切到后台，清理已停止");
    return;
}

// [0x264504..0x264568]
- (void)settingsChanged {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x264544;
    r2 = hook_or_fn_0x190cc4(@"listClear.enabled");
    if ((r2 & 1)) goto label_0x264560;
    DYMsg(self, @selector(stop:), @"功能已关闭，清理已停止");
    return;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, @"功能已关闭，清理已停止");

label_0x264560: ;
    return;

label_0x264544: ;
    return;
}

// [0x264568..0x26468c]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v30;
    if (self[0x38] != 1) goto label_0x264654;
    r1 = hook_or_fn_0x190cc4(@"listClear.enabled", v30);
    if (!(r1 & 1)) goto label_0x264658;
    r2 = DYMsg(self, @selector(account));
    r3 = hook_or_fn_0x191df0(r2, v30);
    r4 = DYMsg(r2, @selector(isEqualToString:), r3);
    if (!r4) goto label_0x264664;
    r5 = DYMsg(self, @selector(user));
    r6 = hook_or_fn_0x190d78(r5, @"userID", r3);
    r7 = hook_or_fn_0x191d50(r6, @"userID", r3);
    r8 = DYMsg(self, @selector(account));
    r9 = DYMsg(r7, @selector(isEqualToString:), r8);
    if (!(r9 & 1)) goto label_0x26466c;
    r10 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r11 = DYMsg(r10, @selector(applicationState));
    if (r11 != 2) goto label_0x264684;
    r12 = DYMsg(self, @selector(background));
    goto label_0x264678;
    return 0;

label_0x264658: ;
    goto label_0x264674;

label_0x26466c: ;
    r13 = DYMsg(self, @selector(stop:), @"账号已变化，清理已停止");

label_0x264678: ;

label_0x26467c: ;
    return v0;

label_0x264684: ;
    goto label_0x26467c;

label_0x264654: ;
label_0x264664: ;
label_0x264674: ;
    return (BOOL)DYVal();
}

// [0x26468c..0x264694]
- (void)updateProgress {
    DYMsg(self, @selector(updateProgressBeginning:), 0);
    return;
}

// [0x264694..0x264ac0]
- (void)updateProgressBeginning:(BOOL)updateProgressBeginning {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x30;
    DYVal v0, v2, v29;
    if (self[0x38] != 1) goto label_0x264abc;
    r1 = DYMsg(self, @selector(toastToken));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x264aac;
    r3 = DYMsg(self, @selector(kind));
    r4 = DYMsg(@[@"推荐", @"收藏", @"喜欢"], @selector(objectAtIndexedSubscript:), r3);
    if (!(self[0x3a] & 1)) goto label_0x264710;
    goto label_0x264720;

label_0x264710: ;

label_0x264720: ;
    r5 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r6 = DYMsg(self, @selector(verificationVisible));
    if (!r6) goto label_0x264760;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"请完成抖音验证 · 已读取 %lu 项，进度保留");
    goto label_0x2647b4;

label_0x264760: ;
    r8 = DYMsg(self, @selector(pauseReason));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x2647bc;
    r10 = DYMsg(self, @selector(pauseReason));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@\n长按原列表或到列表清理设置查看");

label_0x2647bc: ;
    r12 = DYMsg(self, @selector(collectionSelection));
    if (!r12) goto label_0x2648a8;
    r13 = DYMsg(self, @selector(folder));
    if (!r13) goto label_0x2648a4;
    if ((self[0x3a] & 1)) goto label_0x2648a4;
    r14 = DYMsg(self, @selector(pauseReason));
    r15 = DYMsg(r14, @selector(length));
    if (r15) goto label_0x2648a0;
    r16 = DYMsg(self, @selector(verificationVisible));
    if ((r16 & 1)) goto label_0x2648a8;
    r17 = DYMsg(self, @selector(folderIndex));
    r18 = DYMsg(self, @selector(folders));
    r19 = DYMsg(r18, @selector(count));
    r20 = DYMsg(self, @selector(folder));
    r21 = hook_or_fn_0x190d78(r20, @"favoriteFolderName");
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"读取收藏夹 %lu/%lu · %@\n已读取 %lu 项作品");

label_0x2648a8: ;
    r23 = DYMsg(self, @selector(collectionSelection));
    if (!r23) goto label_0x2649f4;
    r24 = DYMsg(self, @selector(collectionScope));
    if (r24 != 1) goto label_0x2649f4;
    if ((self[0x3a] & 1)) goto label_0x2649f4;
    r25 = DYMsg(self, @selector(pauseReason));
    r26 = DYMsg(r25, @selector(length));
    if (r26) goto label_0x2649f0;
    r27 = DYMsg(self, @selector(verificationVisible));
    if ((r27 & 1)) goto label_0x2649f4;
    r28 = DYMsg(self, @selector(classificationReady));
    if (!r28) goto label_0x264944;
    r29 = DYMsg(self, @selector(snapshot));
    r30 = DYMsg(r29, @selector(count));
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"筛选未分类收藏中 · %lu 项");
    goto label_0x2649d0;

label_0x264944: ;
    r32 = DYMsg(self, @selector(folderIndex));
    r33 = DYMsg(self, @selector(folders));
    r34 = DYMsg(r33, @selector(count));
    r35 = DYMsg(self, @selector(folder));
    r36 = hook_or_fn_0x190d78(r35, @"favoriteFolderName");
    r37 = DYMsg(self, @selector(classifiedIDs));
    r38 = DYMsg(r37, @selector(count));
    r39 = DYMsg(r31, @selector(stringWithFormat:), @"核对分类归属 %lu/%lu · %@\n已核对 %lu 项，尚未执行清理");
    if ((r28 & 1)) goto label_0x2649e8;
    r40 = DYMsg(self, @selector(setProgressMessage:), r39);
    r41 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r42 = DYMsg(r41, @selector(postNotificationName:object:), @"DY778ListClearChanged", self);
    r43 = DYMsg(self, @selector(toastToken));
    *(v29 - 0x58) = /* weak */ self;
    r44 = hook_or_fn_0x192958(@"listClear", r43, r39, &local_0x30);

label_0x264aac: ;

label_0x264abc: ;
    return;

label_0x2647b4: ;
label_0x2648a0: ;
label_0x2648a4: ;
label_0x2649d0: ;
label_0x2649e8: ;
label_0x2649f0: ;
label_0x2649f4: ;
    return;
}

// [0x264ac0..0x264e70]
- (void)finish:(id)finish success:(BOOL)success uncertain:(BOOL)uncertain {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x20;
    DYVal v29;
    if (self[0x38] != 1) goto label_0x264e38;
    if (!self[0x20]) goto label_0x264afc;
    goto label_0x264b1c;

label_0x264afc: ;
    r1 = DYMsg(self, @selector(receipt));
    r2 = DYMsg(r1, @selector(submitted));

label_0x264b1c: ;
    r3 = DYMsg(self, @selector(toastToken));
    *(self + 0x38) = 0;
    *(self + 0x8) = (self[0x8] + 1);
    r4 = hook_or_fn_0x271c64(self);
    r5 = DYMsg(self, @selector(folderRequest));
    r6 = DYMsg(r5, @selector(cancel));
    r7 = DYMsg(self, @selector(setFolderRequest:), 0);
    r8 = DYMsg(self, @selector(setFolderReader:), 0);
    r9 = DYMsg(self, @selector(setFolder:), 0);
    r10 = DYMsg(self, @selector(setFolders:), 0);
    r11 = DYMsg(self, @selector(setReadModelsCheckpoint:), 0);
    r12 = DYMsg(self, @selector(setClassifiedIDs:), 0);
    r13 = DYMsg(self, @selector(monitor));
    r14 = DYMsg(r13, @selector(invalidate));
    r15 = DYMsg(self, @selector(setMonitor:), 0);
    r16 = DYMsg(self, @selector(receipt));
    r17 = DYMsg(r16, @selector(task));
    r18 = DYCallSDK(NSSelectorFromString, @"cancel", 0);
    r19 = hook_or_fn_0x269a40(r17, r18, 118, 2);
    if (!r19) goto label_0x264c04;
    r20 = hook_or_fn_0x26b398(r17, @"cancel", 118, 2);
    r21 = DYCallSDK(NSSelectorFromString, @"cancelCurrentRequest", @"cancel", 118, 2);
    r22 = DYMsg(self, @selector(dataController));
    r23 = hook_or_fn_0x269a40(r22, r21, 66, 2);
    if (!r23) goto label_0x264c58;
    r24 = DYMsg(self, @selector(dataController));
    r25 = DYMsg(r24, r21, 66);

label_0x264c58: ;
    r26 = DYMsg(self, @selector(receipt));
    r27 = DYMsg(r26, @selector(setCurrent:), 0);
    r28 = DYMsg(self, @selector(setReceipt:), 0);
    r29 = DYMsg(self, @selector(setDataController:), 0);
    r30 = DYMsg(self, @selector(setPauseReason:), 0);
    r31 = DYMsg(self, @selector(setReadCheckpoint:), 0);
    r32 = DYMsg(self, @selector(setVerificationVisible:), 0);
    r33 = DYMsg(self, @selector(setSnapshot:), 0);
    r34 = DYMsg(self, @selector(setSeenIDs:), 0);
    r35 = DYMsg(self, @selector(setSeenCursors:), 0);
    if (!success) goto label_0x264cc4;
    goto label_0x264d08;

label_0x264cc4: ;
    r36 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@\n已确认取消 %lu 项%@");
    r37 = DYMsg(self, @selector(setProgressMessage:), r36);
    r38 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r39 = DYMsg(r38, @selector(postNotificationName:object:), @"DY778ListClearChanged", self);
    r40 = hook_or_fn_0x192d90(@"listClear", r3, r36, success);
    r41 = DYMsg(self, @selector(setToastToken:), 0);
    r42 = DYMsg(self, @selector(setUser:), 0);
    if (!1) goto label_0x264e30;
    r43 = DYMsg(self, @selector(account));
    r44 = DYMsg(self, @selector(kind));
    *(v29 - 0x58) = /* weak */ self;
    r45 = DYMsg(self, @selector(owner));
    *(v29 - 0x60) = /* weak */ r45;
    r46 = DYMsg(self, @selector(mergedContainer));
    r47 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x20, 0, success);
    return;
    goto label_0x264e54;
    r48 = __Unwind_Resume((v29 - 0x60), &local_0x20, 0, success);
    if (&local_0x20 != 1) goto label_0x264e58;
    r49 = DYCallSDK(objc_begin_catch, r48, &local_0x20, 0, success);
    r50 = DYCallSDK(objc_end_catch, r49, &local_0x20, 0, success);
    goto label_0x264c58;

label_0x264c04: ;
label_0x264d08: ;
label_0x264e30: ;
label_0x264e38: ;
label_0x264e54: ;
label_0x264e58: ;
    return;
}

// [0x264e70..0x264f58]
- (void)stop:(id)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x264ee8;
    if (self[0x3a] != 1) goto label_0x264f14;
    if (self[0x39] != 1) goto label_0x264f14;
    r2 = DYMsg(self, @selector(receipt));
    r3 = DYMsg(r2, @selector(submitted));
    if (!r3) goto label_0x264f48;
    r4 = DYMsg(self, @selector(receipt));
    r5 = DYMsg(r4, @selector(received));
    goto label_0x264f20;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, stop);
    goto label_0x264f38;

label_0x264f14: ;
    r7 = DYMsg(self, @selector(finish:success:uncertain:), stop, 0, 0);
    if (!0) goto label_0x264f30;

label_0x264f30: ;
    if (!0) goto label_0x264f3c;

label_0x264f38: ;
    return;

label_0x264f48: ;
    goto label_0x264f20;

label_0x264ee8: ;
label_0x264f20: ;
label_0x264f3c: ;
    return;
}

// [0x264f58..0x265100]
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v30;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x2650d8;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    r4 = hook_or_fn_0x26af50(r2, v30);
    if ((r4 & 1)) goto label_0x264ffc;
    if (r3) goto label_0x264ffc;
    r5 = DYMsg(self, @selector(verificationVisible));
    if (!r5) goto label_0x264fd4;
    r6 = DYMsg(self, @selector(setVerificationVisible:), 0);
    r7 = DYCallSDK(CACurrentMediaTime, r6, v30, 0);
    r8 = DYMsg(self, @selector(setNextStepAt:), 0);
    r9 = DYCallSDK(CACurrentMediaTime, r8, v30, 0);
    r10 = DYMsg(self, @selector(setTimeoutAt:), 0);
    r11 = DYMsg(self, @selector(updateProgress));
    if (self[0x39] != 1) goto label_0x265070;
    r12 = DYMsg(self, @selector(pauseReason));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x265038;
    goto label_0x265070;

label_0x264ffc: ;
    if (!r12) goto label_0x265008;
    r14 = DYMsg(self, @selector(setSlowed:), 1);
    r15 = DYMsg(self, @selector(setVerificationVisible:), r12);
    r16 = DYCallSDK(CACurrentMediaTime, r15, r12);
    r17 = DYMsg(self, @selector(setTimeoutAt:), r12);
    DYMsg(self, @selector(updateProgress));
    return;

label_0x265038: ;
    r18 = DYCallSDK(CACurrentMediaTime);
    r19 = DYMsg(self, @selector(timeoutAt));
    if (d8 < d9) goto label_0x265070;
    r20 = DYMsg(self, @selector(setPauseReason:), ((self[0x3a] != 0) ? DYVal(@"本批结果尚未返回，等待官方回执；不会重复提交" ) : DYVal(@"本页尚未返回，进度已保留；完成验证后等待返回")));
    r21 = DYMsg(self, @selector(updateProgress));

label_0x265070: ;
    r22 = DYMsg(self, @selector(pauseReason));
    r23 = DYMsg(r22, @selector(length));
    r24 = DYCallSDK(CACurrentMediaTime, r23);
    r25 = DYMsg(self, @selector(nextStepAt));
    if (self[0x38] != 1) goto label_0x2650d8;
    if ((self[0x39] & 1)) goto label_0x2650d8;
    if (r23) goto label_0x2650d8;
    if (d8 < d9) goto label_0x2650d8;
    if (self[0x3a] != 1) goto label_0x2650e0;
    DYMsg(self, @selector(removeNextBatch));
    return;

label_0x2650d8: ;
    return;

label_0x2650e0: ;
    r26 = DYMsg(self, @selector(nextFirst));
    DYMsg(self, @selector(readPage:), r26);
    return;

label_0x264fd4: ;
label_0x265008: ;
    return;
}

// [0x265100..0x265514]
- (void)resumeReading {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8, w1;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x2654b4;
    r2 = DYMsg(self, @selector(pauseReason));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x265144;
    if (self[0x3a] != 1) goto label_0x265164;
    if (stack_chk_guard != self[0x3a]) goto label_0x2654f4;
    return;

label_0x265164: ;
    if ((self[0x39] & 1)) goto label_0x2654b4;
    r4 = hook_or_fn_0x26af50(r2);
    if (!r4) goto label_0x26519c;
    if (stack_chk_guard != v8) goto label_0x2654f4;
    hook_or_fn_0x192488(@"请先完成抖音验证，再继续读取", v30);
    return;

label_0x26519c: ;
    r5 = DYMsg(self, @selector(folderReader));
    if (!r5) goto label_0x265338;
    r6 = DYMsg(self, @selector(folderRequest));
    r7 = DYMsg(r6, @selector(cancel));
    r8 = DYMsg(self, @selector(setFolderRequest:), 0);
    r9 = DYMsg(self, @selector(prepareFolderReader));
    if (!r9) goto label_0x2654b4;
    r10 = DYMsg(self, @selector(folderReader));
    r11 = DYMsg(self, @selector(readCheckpoint));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r12) goto label_0x265278;

label_0x265218: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x265228;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg(self, @selector(readCheckpoint));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r16 = hook_or_fn_0x190f6c(r10, (*DYVal(v8))[0], r15);
    if (!(r16 & 1)) goto label_0x265388;
    if ((0 + 1) < r12) goto label_0x26521c;
    r17 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x265218;
    r18 = DYMsg(self, @selector(readModelsCheckpoint));
    r19 = DYMsg(r18, @selector(mutableCopy));
    if (r19) goto label_0x2652a4;
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));

label_0x2652a4: ;
    r21 = hook_or_fn_0x190f6c(r10, @"dataSource", r20);
    if (!(r19 == 0)) goto label_0x2652c8;
    if (!(r21 & 1)) goto label_0x2654c4;
    r22 = DYMsg(self, @selector(folderReader));
    if (!(r22 == 0)) goto label_0x2652fc;
    r23 = DYMsg(self, @selector(setDataController:), r10);

label_0x2652fc: ;
    r24 = DYCallSDK(CACurrentMediaTime);
    r25 = DYMsg(self, @selector(nextStepAt));
    r26 = DYMsg(self, @selector(setPauseReason:), 0);
    r27 = DYMsg(self, @selector(setSlowed:), 1);
    r28 = DYMsg(self, @selector(setNextStepAt:), 1);
    r29 = DYMsg(self, @selector(updateProgress));
    goto label_0x2654b0;

label_0x265338: ;
    r30 = DYMsg(v0, @selector(kind));
    r31 = DYMsg(@[@"AWEFamiliarRecommendWorkDataController", @"AWEFavoriteAwemeDataController", @"AWEUserLikesDataManager"], @selector(objectAtIndex:), r30);
    r32 = DYMsg(self, @selector(kind));
    if (!r32) goto label_0x26539c;
    r33 = DYMsg(self, @selector(kind));
    if (r33 != 1) goto label_0x26540c;
    if (!DYCallSDK(NSClassFromString, r31)) goto label_0x2654ec;
    r34 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, r31), @selector(alloc)), @selector(init));
    goto label_0x26544c;

label_0x265388: ;
    r35 = DYMsg(self, @selector(stop:), @"分页位置无法恢复，请重新读取");
    goto label_0x2654b0;

label_0x26539c: ;
    r36 = DYMsg(self, @selector(user));
    r37 = hook_or_fn_0x190d78(r36, @"secUserID");
    r38 = hook_or_fn_0x191d50(r37, @"secUserID");
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x265490;
    r40 = DYCallSDK(NSSelectorFromString, @"initWithSecUserID:", @"secUserID");
    r41 = DYMsg(r34, @selector(instancesRespondToSelector:), r40);
    if (!r41) goto label_0x265490;
    r42 = DYMsg(DYMsg(r34, @selector(alloc)), @selector(initWithSecUserID:), r38);
    goto label_0x265444;

label_0x26540c: ;
    if (!r34) goto label_0x26549c;
    r43 = DYCallSDK(NSSelectorFromString, @"initWithUserID:");
    r44 = DYMsg(r34, @selector(instancesRespondToSelector:), r43);
    if (!r44) goto label_0x26549c;
    r45 = DYMsg(self, @selector(account));
    r46 = DYMsg(DYMsg(r34, @selector(alloc)), @selector(initWithUserID:), r45);
    if (!r46) goto label_0x2654a4;
    r47 = DYMsg(self, @selector(kind));
    if (r47 != 1) goto label_0x2654d4;
    r48 = DYMsg(self, @selector(user));
    r49 = hook_or_fn_0x190f6c(r46, @"user", r48);
    if ((r49 & 1)) goto label_0x2651f4;
    goto label_0x2654a4;
    goto label_0x2654a0;

label_0x2654a0: ;

label_0x2654a4: ;
    r50 = DYMsg(self, @selector(stop:), @"列表无法重新初始化，请重新读取");
    if (stack_chk_guard != v8) goto label_0x2654f4;
    return;

label_0x2654c4: ;
    r51 = DYMsg(self, @selector(stop:), @"列表状态无法恢复，请重新读取");
    goto label_0x2654b0;

label_0x2654d4: ;
    r52 = hook_or_fn_0x190f6c(0, @"isCurrentUser", kCFBooleanTrue);
    if ((r52 & 1)) goto label_0x2651f4;
    goto label_0x2654a4;
    goto label_0x2654a4;

label_0x2654f4: ;
    goto label_0x2654fc;

label_0x2654fc: ;
    if (w1 != 1) goto label_0x265510;
    r53 = DYCallSDK(objc_begin_catch);
    r54 = DYCallSDK(objc_end_catch, r53);
    goto label_0x2654a0;

label_0x265510: ;
    r55 = __Unwind_Resume();

label_0x265144: ;
label_0x2651f4: ;
label_0x26521c: ;
label_0x265228: ;
label_0x265278: ;
label_0x2652c8: ;
label_0x265444: ;
label_0x26544c: ;
label_0x265490: ;
label_0x26549c: ;
label_0x2654b0: ;
label_0x2654b4: ;
label_0x2654ec: ;
    return;
}

// [0x265514..0x2658b4]
- (void)showTaskFrom:(id)showTaskFrom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x20, local_0x50, local_0x90;
    DYVal v29;
    if (!showTaskFrom) goto label_0x265894;
    if (!(self[0x38] & 1)) goto label_0x265894;
    r1 = DYMsg(showTaskFrom, @selector(presentedViewController));
    if (r1) goto label_0x265894;
    r2 = DYMsg(self, @selector(pauseReason));
    if (r2) goto label_0x265584;
    r3 = DYMsg(self, @selector(kind));
    r4 = DYMsg(@[@"推荐", @"收藏", @"喜欢"], @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@清理进度");
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@\n已读取 %lu 项，已确认取消 %lu 项。\n可在抖音内切换页面；退到后台会停止。");
    r7 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), r5, r6, 1);
    *(v29 - 0x60) = /* weak */ r7;
    r8 = DYMsg(self, @selector(pauseReason));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x2656d0;
    if ((self[0x39] & 1)) goto label_0x2656d0;
    if ((self[0x3a] & 1)) goto label_0x2656d0;
    r10 = DYMsg(self, @selector(snapshot));
    r11 = DYMsg(r10, @selector(count));
    r12 = DYMsg(self, @selector(readLimit));
    if (r11 >= r12) goto label_0x2656d4;
    r13 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"重试当前读取", 0, &local_0x90);
    r14 = DYMsg(r7, @selector(addAction:), r13);

label_0x2656d4: ;
    r15 = DYMsg(self, @selector(pauseReason));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x2657c0;
    if ((self[0x39] & 1)) goto label_0x2657c0;
    if ((self[0x3a] & 1)) goto label_0x2657c0;
    r17 = DYMsg(self, @selector(snapshot));
    r18 = DYMsg(r17, @selector(count));
    if (!r18) goto label_0x2657bc;
    r19 = DYMsg(self, @selector(collectionSelection));
    if (!r19) goto label_0x265740;
    r20 = DYMsg(self, @selector(collectionScope));
    if (r20 != 1) goto label_0x265740;
    r21 = DYMsg(self, @selector(classificationReady));
    if ((r21 & 1)) goto label_0x265748;
    goto label_0x2657c4;

label_0x265748: ;
    r22 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"仅清理已读取范围…", 2, &local_0x50);
    r23 = DYMsg(r7, @selector(addAction:), r22);
    goto label_0x2657c4;

label_0x2657c4: ;
    r24 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"停止本次任务", 2, &local_0x20);
    r25 = DYMsg(r7, @selector(addAction:), r24);
    r26 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"返回", 1, 0);
    r27 = DYMsg(r7, @selector(addAction:), r26);
    if (!r7) goto label_0x265854;
    r28 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), r7);

label_0x265854: ;
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r30 = DYMsg(r7, @selector(view));
    r31 = DYMsg(r30, @selector(setTintColor:), r29);
    r32 = DYMsg(showTaskFrom, @selector(presentViewController:animated:completion:), r7, 1, 0);
    return;
    goto label_0x2658ac;
    r33 = __Unwind_Resume((&local_0x50 + 0x30), r7, 1);

label_0x265584: ;
label_0x2656d0: ;
label_0x265740: ;
label_0x2657bc: ;
label_0x2657c0: ;
label_0x265894: ;
label_0x2658ac: ;
    return;
}

// [0x2658b4..0x265960]
- (id)cursor {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(folderReader));
    if (r1) goto label_0x2658f4;
    r2 = DYMsg(self, @selector(dataController));
    r3 = DYMsg(self, @selector(kind));
    r4 = hook_or_fn_0x190d78(r2, ((r3 == 1) ? DYVal(@"cursor" ) : DYVal(@"maxCursor")));
    if (r1) goto label_0x26592c;
    r5 = hook_or_fn_0x191d50(r4, ((r3 == 1) ? DYVal(@"cursor" ) : DYVal(@"maxCursor")));
    return ((r5 == 0) ? DYVal(@"" ) : DYVal(r5));

label_0x2658f4: ;
label_0x26592c: ;
    return (id)DYVal();
}

// [0x265960..0x265f0c]
- (void)readPage:(BOOL)readPage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x128, local_0x158, local_0x188, local_0x190, local_0x20, local_0x78, local_0xa8, local_0xf8;
    DYVal stack_chk_guard, v1, v29, v8;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x265e84;
    r2 = DYMsg(self, @selector(setNextFirst:), readPage);
    r3 = DYMsg(self, @selector(folderReader));
    if (!r3) goto label_0x2659bc;
    goto label_0x2659d0;

label_0x2659bc: ;
    r4 = DYMsg(self, @selector(dataController));
    r5 = hook_or_fn_0x190d78(r4, @"isRequestOnAir");
    r6 = DYMsg(r5, @selector(boolValue));
    if (!r6) goto label_0x265a14;
    r7 = DYMsg(self, @selector(setPauseReason:), @"列表请求仍在进行，暂不重复提交；可稍后重试");
    r8 = DYMsg(self, @selector(updateProgress));
    goto label_0x265e80;

label_0x265a14: ;
    r9 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), @[@"cursor", @"maxCursor", @"minCursor", @"maxRequestCursor", @"minRequestCursor", @"initialMinRequestCursor", @"refreshHasMore", @"loadmoreHasMore", @"refreshHasPrevious", @"loadPreviousHasPrevious", @"hasMore"]);
    r11 = DYMsg(self, @selector(folderReader));
    if (!r11) goto label_0x265a64;
    goto label_0x265a80;
    r12 = DYMsg(self, @selector(kind));
    if (r12 != 1) goto label_0x265a80;
    r13 = DYMsg(r10, @selector(addObjectsFromArray:), @[@"defaultFavoriteParams", @"classWord", @"enterFrom", @"pageSize"]);
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0xf0), 16);
    if (!r14) goto label_0x265b9c;

label_0x265ab8: ;

label_0x265abc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x265acc;
    r15 = DYCallSDK(objc_enumerationMutation, r10);

label_0x265acc: ;
    r16 = DYMsg(v8[0], @selector(isEqual:), @"hasMore");
    if (!r16) goto label_0x265af0;
    r17 = DYCallSDK(NSSelectorFromString, @"setHasMore:", @"hasMore");
    r18 = DYCallSDK(objc_opt_respondsToSelector, r4, r17, @"hasMore");
    if (!(r18 & 1)) goto label_0x265b3c;
    r19 = hook_or_fn_0x190d78(r4, v8[0], @"hasMore");
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, @"hasMore");
    if ((r21 & 1)) goto label_0x265b30;
    r22 = DYMsg(objc_getClass("NSString"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r19, r22, @"hasMore");
    if (!(r23 & 1)) goto label_0x265b48;
    r24 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r19, v8[0]);
    if ((0 + 1) < r14) goto label_0x265abc;
    goto label_0x265b88;

label_0x265b48: ;
    r25 = DYMsg(v8[0], @selector(isEqual:), @"defaultFavoriteParams");
    if (!r25) goto label_0x265b38;
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r19, r26, @"defaultFavoriteParams");
    if (!(r27 & 1)) goto label_0x265b38;
    r28 = DYMsg(r19, @selector(copy));
    r29 = DYMsg(r9, @selector(setObject:forKey:), r28, v8[0]);
    goto label_0x265b38;

label_0x265b88: ;
    r30 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0xf0), 16);
    if (r30) goto label_0x265ab8;
    r31 = DYMsg(self, @selector(setReadCheckpoint:), r9);
    r32 = hook_or_fn_0x190d78(r4, @"dataSource", r9, (v29 - 0xf0));
    r33 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, r9, (v29 - 0xf0));
    if (!(r34 & 1)) goto label_0x265bf0;
    r35 = DYMsg(r32, @selector(copy));
    goto label_0x265bf4;
    r36 = DYMsg(self, @selector(setReadModelsCheckpoint:), NSArray0__struct);
    if (!(r34 & 1)) goto label_0x265c04;

label_0x265c04: ;
    r37 = hook_or_fn_0x26a1dc((self + 8));
    if (!r37) goto label_0x265e74;
    r38 = DYCallSDK(NSSelectorFromString, ((readPage != 0) ? DYVal(@"refreshWithCompletion) : DYVal(" : @"loadMoreWithCompletion:")));
    r39 = hook_or_fn_0x26a08c(r4, r38, 3);
    if (!(r39 & 1)) goto label_0x265e0c;
    r40 = DYCallSDK(CACurrentMediaTime, r39, r38, 3);
    r41 = DYMsg(self, @selector(setRequestStartedAt:), 3);
    r42 = DYMsg(self, @selector(requestStartedAt));
    r43 = DYMsg(self, @selector(setTimeoutAt:), 3);
    *&local_0x188 = /* weak */ self;
    r44 = DYMsg(self, @selector(folderReader));
    if (!r44) goto label_0x265e20;
    r45 = DYMsg(self, @selector(account));
    r46 = DYMsg(objc_getClass("DY778ListNativeRequest"), @selector(account:target:model:invoke:completion:), r45, 0, NSClassFromString(@"AWEFavoriteFileVideoResponseModel"), &local_0x78, &local_0x20);
    r47 = DYMsg(self, @selector(setFolderRequest:), r46);
    goto label_0x265e34;

label_0x265e0c: ;
    r48 = DYMsg(self, @selector(stop:), @"当前版本的列表读取接口不可用，尚未执行取消");
    goto label_0x265e74;
    r49 = DYMsg(r4, r38, &local_0xa8);
    r50 = __Block_object_dispose(&local_0xf8, 8, &local_0xa8);
    r51 = __Block_object_dispose(&local_0x128, 8, &local_0xa8);
    r52 = __Block_object_dispose(&local_0x158, 8, &local_0xa8);
    if (stack_chk_guard != &local_0xa8) goto label_0x265e98;
    return;

label_0x265e98: ;
    goto label_0x265eac;

label_0x265eac: ;
    if (v1 != 1) goto label_0x265edc;
    r53 = DYCallSDK(objc_begin_catch, (&local_0x20 + 0x40));
    r54 = DYMsg(self, @selector(stop:), @"列表读取未能完成，尚未执行任何取消");
    r55 = DYCallSDK(objc_end_catch, r53, @"列表读取未能完成，尚未执行任何取消");
    goto label_0x265e34;
    r56 = DYCallSDK(objc_end_catch, r55, @"列表读取未能完成，尚未执行任何取消");

label_0x265edc: ;
    r57 = __Block_object_dispose(&local_0xf8, 8);
    r58 = __Block_object_dispose(&local_0x128, 8);
    r59 = __Block_object_dispose(&local_0x158, 8);
    goto label_0x265f08;
    r60 = __Unwind_Resume(&local_0x188, 8);

label_0x2659d0: ;
label_0x265a64: ;
label_0x265a80: ;
label_0x265af0: ;
label_0x265b30: ;
label_0x265b38: ;
label_0x265b3c: ;
label_0x265b9c: ;
label_0x265bf0: ;
label_0x265bf4: ;
label_0x265e20: ;
label_0x265e34: ;
label_0x265e74: ;
label_0x265e80: ;
label_0x265e84: ;
label_0x265f08: ;
    return;
}

// [0x265f0c..0x2662e0]
- (void)readClassificationItems:(id)readClassificationItems disabled:(id)disabled more:(id)more cursor:(id)cursor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, more, r1, readClassificationItems, disabled);
    if (!(r2 & 1)) goto label_0x266014;
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r4 = DYMsg(readClassificationItems, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r4) goto label_0x266040;

label_0x265f9c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x265fac;
    r5 = DYCallSDK(objc_enumerationMutation, readClassificationItems);

label_0x265fac: ;
    r6 = hook_or_fn_0x190d78(v8[0], @"itemID");
    r7 = hook_or_fn_0x26a14c(r6, @"itemID");
    if (!r7) goto label_0x26602c;
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeModel")) goto label_0x26602c;
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEAwemeModel"));
    if (!(r8 & 1)) goto label_0x26602c;
    r9 = DYMsg(r3, @selector(addObject:), r7);
    if ((0 + 1) < r4) goto label_0x265fa0;
    r10 = DYMsg(readClassificationItems, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r10) goto label_0x265f9c;
    goto label_0x266034;

label_0x266014: ;
    r11 = DYMsg(@selector(iconOnlyMode), @selector(setPauseReason:), @"分类分页状态暂不可用，未执行清理；请继续读取");
    r12 = DYMsg(@selector(iconOnlyMode), @selector(updateProgress));
    goto label_0x266164;

label_0x266034: ;
    goto label_0x266044;

label_0x266040: ;
    if (!@"itemID") goto label_0x266068;
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, @"itemID", r13);

label_0x266068: ;
    r15 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, @"itemID", r15);
    if (!(r16 & 1)) goto label_0x2660e8;
    r17 = DYMsg(@"itemID", @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r17) goto label_0x2660e0;

label_0x266094: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2660a4;
    r18 = DYCallSDK(objc_enumerationMutation, @"itemID");

label_0x2660a4: ;
    r19 = hook_or_fn_0x26a14c(v8[0]);
    if (!r19) goto label_0x266144;
    r20 = DYMsg(r3, @selector(addObject:), r19);
    if ((0 + 1) < r17) goto label_0x266098;
    r21 = DYMsg(@"itemID", @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r21) goto label_0x266094;

label_0x2660e8: ;
    if ((0 & 1)) goto label_0x26614c;
    r22 = DYMsg(self, @selector(classifiedIDs));
    r23 = DYMsg(r3, @selector(minusSet:), r22);
    r24 = DYMsg(self, @selector(classifiedIDs));
    r25 = DYMsg(r24, @selector(count));
    r26 = DYMsg(r3, @selector(count));
    if ((r26 + r25) < 0x7531) goto label_0x266188;
    goto label_0x266154;

label_0x26614c: ;
    r27 = DYMsg(self, @selector(setPauseReason:), @"部分作品的分类归属无法确认，未执行清理；请重试或选择明确的文件夹");

label_0x266158: ;
    r28 = DYMsg(self, @selector(updateProgress));
    if (stack_chk_guard != v8) goto label_0x2662dc;
    return;
    r29 = DYMsg(cursor, @selector(length));
    if (!r29) goto label_0x2661b4;
    r30 = DYMsg(self, @selector(seenCursors));
    r31 = DYMsg(r30, @selector(containsObject:), cursor);
    goto label_0x2661b8;

label_0x2661b4: ;
    r32 = DYMsg(cursor, @selector(length));
    if (!r32) goto label_0x2661dc;
    r33 = DYMsg(self, @selector(seenCursors));
    r34 = DYMsg(r33, @selector(addObject:), cursor);
    r35 = DYMsg(readClassificationItems, @selector(count));
    if (r35) goto label_0x2661ec;
    r36 = DYMsg(@"itemID", @selector(count));
    if (!r36) goto label_0x2661f0;

label_0x2661ec: ;
    *(self + 0x30) = 0;
    r37 = DYMsg(r3, @selector(count));
    r38 = DYMsg(r7, @selector(boolValue));
    r39 = hook_or_fn_0x26a5a8((self + 8), r37, r38, 0);
    if ((r39 - 3) > 1) goto label_0x266230;
    r40 = DYMsg(self, @selector(stop:), @"分类核对未能完整完成，尚未执行清理");
    goto label_0x266160;
    r41 = DYMsg(self, @selector(classifiedIDs));
    r42 = DYMsg(r41, @selector(unionSet:), r3);
    if (r40 == 1) goto label_0x266274;
    if (r40 != 5) goto label_0x266280;
    r43 = DYMsg(self, @selector(setPauseReason:), @"分类分页未正常推进，未执行清理；可继续读取");
    r44 = DYMsg(self, @selector(setSlowed:), 1);
    goto label_0x266158;

label_0x266274: ;
    r45 = DYMsg(self, @selector(completeReadScope));
    goto label_0x266160;
    r46 = DYMsg(self, @selector(setNextFirst:), 0);
    r47 = DYMsg(self, @selector(setReadCheckpoint:), 0);
    r48 = DYCallSDK(CACurrentMediaTime, r47, 0);
    r49 = DYMsg(self, @selector(slowed));
    r50 = DYMsg(self, @selector(setNextStepAt:), 0);
    goto label_0x266158;

label_0x2662dc: ;

label_0x265fa0: ;
label_0x26602c: ;
label_0x266044: ;
label_0x266098: ;
label_0x2660e0: ;
label_0x266144: ;
label_0x266154: ;
label_0x266160: ;
label_0x266164: ;
label_0x266188: ;
label_0x2661b8: ;
label_0x2661dc: ;
label_0x2661f0: ;
label_0x266230: ;
label_0x266280: ;
    return;
}

// [0x2662e0..0x266428]
- (BOOL)prepareFolderReader {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal w1;
    r1 = DYMsg(self, @selector(setFolderReader:), 0);
    r2 = DYMsg(self, @selector(folder));
    if (!r2) goto label_0x2663dc;
    r3 = hook_or_fn_0x2718f0(DYMsg(DYCallSDK(NSClassFromString, @"AWEFavoriteFileVideoDataController"), @selector(alloc)), @"initWithCollectsId:withCollectsName:", "@", "@@");
    if (!r3) goto label_0x2663e4;
    r4 = DYMsg(self, @selector(folder));
    r5 = hook_or_fn_0x190d78(r4, @"favoriteFolderID", "@", "@@");
    r6 = DYMsg(self, @selector(folder));
    r7 = hook_or_fn_0x190d78(r6, @"favoriteFolderName", "@", "@@");
    r8 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEFavoriteFileVideoDataController"), @selector(alloc)), @selector(initWithCollectsId:withCollectsName:), r5, r7);
    r9 = DYMsg(self, @selector(setFolderReader:), r8);

label_0x2663bc: ;
    r10 = DYMsg(self, @selector(folderReader));
    if (!r10) goto label_0x2663f0;
    goto label_0x266400;

label_0x2663dc: ;
    goto label_0x266404;

label_0x2663e4: ;
    goto label_0x2663f8;

label_0x2663f0: ;
    r11 = DYMsg(1, @selector(stop:), @"收藏分类准备失败");

label_0x266404: ;
    return 0;
    if (w1 != 1) goto label_0x266424;
    r12 = DYCallSDK(objc_begin_catch, 0);
    r13 = DYCallSDK(objc_end_catch, r12);
    goto label_0x2663bc;

label_0x266424: ;
    r14 = __Unwind_Resume();

label_0x2663f8: ;
label_0x266400: ;
    return (BOOL)DYVal();
}

// [0x266428..0x266604]
- (void)completeReadScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v3;
    r1 = DYMsg(self, @selector(collectionSelection));
    if (!r1) goto label_0x2664fc;
    r2 = DYMsg(self, @selector(folder));
    if (!r2) goto label_0x2664fc;
    r3 = DYMsg(self, @selector(folderIndex));
    r4 = DYMsg(self, @selector(folders));
    r5 = DYMsg(r4, @selector(count));
    if ((r3 + 1) >= r5) goto label_0x2664fc;
    r6 = DYMsg(self, @selector(folderIndex));
    r7 = DYMsg(self, @selector(setFolderIndex:), (r6 + 1));
    r8 = DYMsg(self, @selector(folders));
    r9 = DYMsg(self, @selector(folderIndex));
    r10 = DYMsg(r8, @selector(objectAtIndexedSubscript:), r9);
    r11 = DYMsg(self, @selector(setFolder:), r10);
    r12 = DYMsg(self, @selector(prepareFolderReader));
    if (!r12) goto label_0x2665fc;
    r13 = DYMsg(self, @selector(seenCursors));
    r14 = DYMsg(r13, @selector(removeAllObjects));
    goto label_0x2665c4;
    r15 = DYMsg(self, @selector(collectionSelection));
    if (!r15) goto label_0x266518;
    r16 = DYMsg(self, @selector(collectionScope));
    if (r16 != 1) goto label_0x266518;
    r17 = DYMsg(self, @selector(classificationReady));
    if (!(r17 & 1)) goto label_0x266588;

label_0x266518: ;
    r18 = DYMsg(self, @selector(snapshot));
    r19 = DYMsg(r18, @selector(count));
    if (!r19) goto label_0x26654c;
    DYMsg(self, @selector(beginRemoval));
    return;
    r20 = DYMsg(self, @selector(hasUnavailableItems));
    r21 = DYMsg(self, @selector(hasUnavailableItems));
    DYMsg(self, @selector(finish:success:uncertain:), ((r20 != 0) ? DYVal(@"部分作品无法读取，请手动核对" ) : DYVal(@"当前没有可清理的作品")), v3, 0);
    return;
    r22 = DYMsg(self, @selector(setClassificationReady:), 1);
    r23 = DYMsg(self, @selector(setFolder:), 0);
    r24 = DYMsg(self, @selector(setFolderReader:), 0);
    r25 = DYMsg(self, @selector(setFolderRequest:), 0);
    r26 = DYMsg(self, @selector(seenCursors));
    r27 = DYMsg(r26, @selector(removeAllObjects));
    *(self + 0x18) = 0;

label_0x2665c4: ;
    *(self + 0x30) = 0;
    r28 = DYMsg(self, @selector(setNextFirst:), 1);
    r29 = DYMsg(self, @selector(setReadCheckpoint:), 0);
    r30 = DYMsg(self, @selector(setReadModelsCheckpoint:), 0);
    r31 = DYCallSDK(CACurrentMediaTime, r30, 0);
    r32 = DYMsg(self, @selector(setNextStepAt:), 0);
    DYMsg(self, @selector(updateProgress));
    return;

label_0x2665fc: ;
    return;

label_0x2664fc: ;
label_0x26654c: ;
label_0x266588: ;
    return;
}

// [0x266604..0x266730]
- (void)beginRemoval {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x266718;
    if ((self[0x39] & 1)) goto label_0x266718;
    if ((self[0x3a] & 1)) goto label_0x266718;
    r2 = DYMsg(self, @selector(snapshot));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x266718;
    r4 = DYMsg(self, @selector(collectionSelection));
    if (!r4) goto label_0x266668;
    r5 = DYMsg(self, @selector(collectionScope));
    if (r5 != 1) goto label_0x266668;
    r6 = DYMsg(self, @selector(classificationReady));
    if (!(r6 & 1)) goto label_0x266720;

label_0x266668: ;
    r7 = DYMsg(self, @selector(reverseOrder));
    if (!r7) goto label_0x2666c0;
    r8 = DYMsg(self, @selector(snapshot));
    r9 = DYMsg(r8, @selector(reverseObjectEnumerator));
    r10 = DYMsg(r9, @selector(allObjects));
    r11 = DYMsg(r10, @selector(mutableCopy));
    r12 = DYMsg(self, @selector(setSnapshot:), r11);

label_0x2666c0: ;
    r13 = DYMsg(self, @selector(snapshot));
    r14 = DYMsg(r13, @selector(count));
    *(self + 0x18) = r14;
    *(self + 0x3a) = 1;
    r15 = DYMsg(self, @selector(setReadCheckpoint:), 0);
    r16 = DYMsg(self, @selector(setReadModelsCheckpoint:), 0);
    r17 = DYMsg(self, @selector(setPauseReason:), 0);
    r18 = DYCallSDK(CACurrentMediaTime, r17, 0);
    r19 = DYMsg(self, @selector(setNextStepAt:), 0);

label_0x26670c: ;
    DYMsg(self, @selector(updateProgress));
    return;

label_0x266718: ;
    return;

label_0x266720: ;
    r20 = DYMsg(self, @selector(setPauseReason:), @"分类归属尚未核对完成，不能开始清理");
    goto label_0x26670c;
    return;
}

// [0x266730..0x266bf8] // Keys: DY778.ListClear.Receipt
- (void)removeNextBatch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x58;
    DYVal v0, v29, w1;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x2668c0;
    r2 = DYMsg(self, @selector(snapshot));
    r3 = DYMsg(r2, @selector(count));
    if (self[0x20] >= r3) goto label_0x266880;
    r4 = DYMsg(self, @selector(snapshot));
    r5 = DYMsg(r4, @selector(count));
    r6 = DYMsg(self, @selector(snapshot));
    r7 = DYMsg(r6, @selector(subarrayWithRange:), self[0x20]);
    r8 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r10 = DYMsg(r7, @selector(count));
    if (0 >= r10) goto label_0x2668c8;
    r11 = DYMsg(r7, @selector(objectAtIndexedSubscript:), 0);
    r12 = hook_or_fn_0x190d78(r11, @"itemID", 0, (((r5 - self[0x20]) < 20) ? (r5 - self[0x20]) : 20));
    r13 = hook_or_fn_0x26a14c(r12, @"itemID", 0, (((r5 - self[0x20]) < 20) ? (r5 - self[0x20]) : 20));
    if (!r13) goto label_0x2668a0;
    r14 = DYMsg(r8, @selector(containsObject:), r13);
    if (r14) goto label_0x2668a0;
    r15 = DYMsg(r8, @selector(addObject:), r13);
    r16 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), 0, 0);
    r17 = DYMsg(r9, @selector(addObject:), r16);
    goto label_0x2667fc;

label_0x266880: ;
    DYMsg(self, @selector(stop:), @"列表状态已变化，请返回原列表核对");
    return;

label_0x2668a0: ;
    r18 = DYMsg(self, @selector(stop:), @"作品标识已变化，已停止后续处理");

label_0x2668b0: ;

label_0x2668c0: ;
    return;

label_0x2668c8: ;
    r19 = DYMsg(self, @selector(dataController));
    r20 = DYMsg(r7, @selector(mutableCopy));
    r21 = hook_or_fn_0x190f6c(r19, @"dataSource", r20);
    if (!(r21 & 1)) goto label_0x266a9c;
    r22 = hook_or_fn_0x26a1dc((self + 8), @"dataSource", r20);
    if (!r22) goto label_0x2668b4;
    r23 = DYMsg(objc_getClass("DY778ListClearReceipt"), @selector(new));
    r24 = DYMsg(self, @selector(kind));
    r25 = DYMsg(r23, @selector(setKind:), r24);
    r26 = DYMsg(r23, @selector(setExpectedIDs:), r8);
    r27 = DYMsg(self, @selector(setReceipt:), r23);
    *(v29 - 0x70) = /* weak */ self;
    r28 = DYMsg(r23, @selector(setCurrent:), &local_0x58);
    r29 = DYCallSDK(CACurrentMediaTime, r28, (v29 - 0x70), &local_0x58);
    r30 = DYMsg(self, @selector(setRequestStartedAt:), &local_0x58);
    r31 = DYMsg(self, @selector(requestStartedAt));
    r32 = DYMsg(self, @selector(setTimeoutAt:), &local_0x58);
    r33 = DYMsg(self, @selector(updateProgress));
    r34 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r35 = DYMsg(r34, @selector(threadDictionary));
    r36 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"DY778.ListClear.Receipt");
    r37 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), r23, @"DY778.ListClear.Receipt");
    r38 = DYMsg(self, @selector(dataController));
    r39 = DYCallSDK(NSSelectorFromString, @"removeItemsAtIndexPaths:completion:", (v29 - 0x70), r23, @"DY778.ListClear.Receipt");
    r40 = DYMsg(r38, r39, r9);

label_0x266a80: ;
    if (!r36) goto label_0x266af0;

label_0x266a88: ;
    r41 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), r36, @"DY778.ListClear.Receipt");
    goto label_0x266b00;

label_0x266a9c: ;
    r42 = DYMsg(self, @selector(stop:), @"当前版本无法准备取消操作，已停止后续处理");
    goto label_0x2668b4;
    goto label_0x266be4;
    goto label_0x266bd4;
    if (w1 != 2) goto label_0x266ae4;
    r43 = DYCallSDK(objc_begin_catch, r42, @"当前版本无法准备取消操作，已停止后续处理");
    r44 = DYMsg(self, @selector(stop:), @"取消操作未能正常完成，已停止后续处理");
    r45 = DYCallSDK(objc_end_catch, r43, @"取消操作未能正常完成，已停止后续处理");
    goto label_0x266a80;
    r46 = DYCallSDK(objc_end_catch, r45, @"取消操作未能正常完成，已停止后续处理");
    r47 = DYCallSDK(objc_begin_catch, r45, @"取消操作未能正常完成，已停止后续处理");
    if (r36) goto label_0x266a88;

label_0x266af0: ;
    r48 = DYMsg(r35, @selector(removeObjectForKey:), @"DY778.ListClear.Receipt");

label_0x266b00: ;
    if (1) goto label_0x266bb0;
    if (self[0x38] != 1) goto label_0x266b84;
    if (self[0x38] != r21) goto label_0x266b84;
    r49 = DYMsg(r23, @selector(intercepted));
    if (!(r49 & 1)) goto label_0x266b70;
    r50 = DYMsg(r23, @selector(submitted));
    if ((r50 & 1)) goto label_0x266b84;
    r51 = DYMsg(r23, @selector(failureReason));
    r52 = DYMsg(r51, @selector(length));
    if (!r52) goto label_0x266b84;
    r53 = DYMsg(r23, @selector(failureReason));
    r54 = DYMsg(self, @selector(stop:), r53);
    goto label_0x266b84;

label_0x266b70: ;
    r55 = DYMsg(self, @selector(finish:success:uncertain:), @"未捕获本批请求，已停止", 0, 1);
    goto label_0x2668b0;

label_0x266bb0: ;
    r56 = DYCallSDK(objc_exception_rethrow);
    goto label_0x266bc8;
    if (!(r52 & 1)) goto label_0x266bd8;

label_0x266bc8: ;
    r57 = DYCallSDK(objc_end_catch);
    goto label_0x266bd8;
    r58 = DYCallSDK(objc_terminate, r57);

label_0x266bd4: ;

label_0x266bd8: ;
    goto label_0x266be8;

label_0x266be4: ;

label_0x266be8: ;
    r59 = __Unwind_Resume(v0);

label_0x2667fc: ;
label_0x2668b4: ;
label_0x266ae4: ;
label_0x266b84: ;
    return;
}

// [0x266bf8..0x2671e0]
- (void)startKind:(NSUInteger)startKind user:(id)user owner:(id)owner mergedContainer:(id)mergedContainer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal local_0x10, local_0x38;
    DYVal v0, v2, v30, v4, w1;
    if ((self[0x38] & 1)) goto label_0x266ca4;
    r1 = hook_or_fn_0x271bf0(self, v30, startKind, user);
    if (!(r1 & 1)) goto label_0x266ca4;
    r2 = DYMsg(self, @selector(setKind:), startKind);
    r3 = hook_or_fn_0x191df0(r2, v30, startKind, user);
    r4 = DYMsg(self, @selector(setAccount:), r3);
    r5 = DYMsg(self, @selector(setUser:), user);
    r6 = DYMsg(self, @selector(setOwner:), owner);
    r7 = DYMsg(self, @selector(setMergedContainer:), mergedContainer);
    r8 = DYMsg(self, @selector(collectionSelection));
    if (!r8) goto label_0x266cac;
    r9 = DYMsg(self, @selector(collectionScope));
    if (r9 != 1) goto label_0x266cac;
    r10 = DYMsg(self, @selector(folders));
    r11 = DYMsg(r10, @selector(count));
    goto label_0x266cb4;
    r12 = hook_or_fn_0x192488(@"已有清理任务正在进行，请先完成或停止", v30, (r11 == 0), user);
    goto label_0x266ecc;

label_0x266cac: ;

label_0x266cb4: ;
    r13 = DYMsg(self, @selector(setClassificationReady:), v2);
    if (!0) goto label_0x266cc4;
    r14 = DYMsg(self, @selector(collectionSelection));
    if (!r14) goto label_0x266cf0;
    r15 = DYMsg(self, @selector(collectionScope));
    if (r15 != 1) goto label_0x266cf0;
    r16 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    goto label_0x266cf8;

label_0x266cf0: ;
    r17 = DYMsg(self, @selector(setClassifiedIDs:), 0);
    if (!0) goto label_0x266d08;
    r18 = DYMsg(self, @selector(setHasUnavailableItems:), 0);
    r19 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r20 = DYMsg(r19, @selector(UUIDString));
    r21 = DYMsg(self, @selector(setToastToken:), r20);
    r22 = DYMsg(self, @selector(toastToken));
    r23 = DYMsg(self, @selector(setTaskID:), r22);
    r24 = DYMsg(self, @selector(setProgressMessage:), 0);
    r25 = DYMsg(self, @selector(setPauseReason:), 0);
    r26 = DYMsg(self, @selector(setReadCheckpoint:), 0);
    r27 = DYMsg(self, @selector(setReadRetryCount:), 0);
    r28 = DYMsg(self, @selector(setSlowed:), 0);
    r29 = DYMsg(self, @selector(setVerificationVisible:), 0);
    r30 = DYMsg(self, @selector(setNextFirst:), 1);
    r31 = DYCallSDK(CACurrentMediaTime, r30, 1);
    r32 = DYMsg(self, @selector(setNextStepAt:), 1);
    r33 = DYMsg(self, @selector(readLimit));
    if (r33) goto label_0x266dc0;
    r34 = DYMsg(self, @selector(setReadLimit:), 200);

label_0x266dc0: ;
    *(self + 0x8) = (self[0x8] + 1);
    *(self + 0x30) = 0;
    *(self + 0x38) = 1;
    *(self + 0x3c) = 0;
    r35 = DYMsg(self, @selector(updateProgressBeginning:), 1);
    r36 = DYMsg(self, @selector(current));
    if (!r36) goto label_0x266ec0;
    r37 = DYMsg(self, @selector(fromSettings));
    if (!(r37 & 1)) goto label_0x266e88;
    r38 = hook_or_fn_0x190d78(user, @"userID", 1);
    r39 = hook_or_fn_0x191d50(r38, @"userID", 1);
    r40 = DYMsg(self, @selector(account));
    r41 = DYMsg(r39, @selector(isEqualToString:), r40);
    if ((r37 & 1)) goto label_0x266e54;

label_0x266e54: ;
    if (!(r41 & 1)) goto label_0x266ec0;
    if (startKind) goto label_0x266e6c;
    if (!(g_data_0x88be5f & 1)) goto label_0x266e7c;

label_0x266e6c: ;
    if (!startKind) goto label_0x266ee0;
    if ((g_data_0x88be60 & 1)) goto label_0x266ee0;

label_0x266e7c: ;
    goto label_0x266ec8;

label_0x266e88: ;
    r42 = DYMsg(self, @selector(account));
    r43 = hook_or_fn_0x269374(owner, r42, 0);
    if (!r43) goto label_0x266ebc;
    r44 = hook_or_fn_0x269e30(owner, r42, 0);
    if (!(r44 & 1)) goto label_0x266ebc;
    goto label_0x266e04;

label_0x266ec0: ;
    r45 = DYMsg(self, @selector(stop:), @"账号资料已变化，请返回自己的主页重试");
    return;

label_0x266ee0: ;
    r46 = DYMsg(@[@"AWEFamiliarRecommendWorkDataController", @"AWEFavoriteAwemeDataController", @"AWEUserLikesDataManager"], @selector(objectAtIndexedSubscript:), startKind);
    if (!startKind) goto label_0x266f4c;
    if (startKind != 2) goto label_0x266fb4;
    r47 = DYMsg(DYCallSDK(NSClassFromString, r46), @selector(instancesRespondToSelector:), @selector(initWithUserID:));
    if (!(r47 & 1)) goto label_0x267184;
    r48 = DYMsg(self, @selector(account));
    r49 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, r46), @selector(alloc)), @selector(initWithUserID:), r48);
    r50 = DYMsg(self, @selector(setDataController:), r49);
    goto label_0x266fa8;

label_0x266f4c: ;
    r51 = hook_or_fn_0x190d78(user, @"secUserID");
    r52 = hook_or_fn_0x191d50(r51, @"secUserID");
    r53 = DYMsg(r52, @selector(length));
    if (!r53) goto label_0x267170;
    r54 = DYMsg(r49, @selector(instancesRespondToSelector:), @selector(initWithSecUserID:));
    if (!(r54 & 1)) goto label_0x267170;
    r55 = DYMsg(DYMsg(r49, @selector(alloc)), @selector(initWithSecUserID:), r52);
    r56 = DYMsg(self, @selector(setDataController:), r55);
    goto label_0x266ffc;
    r57 = DYMsg(DYMsg(r55, @selector(alloc)), @selector(init));
    r58 = DYMsg(self, @selector(setDataController:), r57);
    if (r52 != 1) goto label_0x266ffc;
    r59 = DYMsg(self, @selector(dataController));
    r60 = hook_or_fn_0x190f6c(r59, @"user", user);
    if ((r60 & 1)) goto label_0x267028;
    goto label_0x267160;

label_0x266ffc: ;
    r61 = DYMsg(self, @selector(dataController));
    r62 = hook_or_fn_0x190f6c(r61, @"isCurrentUser", kCFBooleanTrue);
    if (!r62) goto label_0x267160;

label_0x267028: ;
    r63 = DYMsg(self, @selector(dataController));
    r64 = DYCallSDK(NSSelectorFromString, @"removeItemsAtIndexPaths:completion:");
    r65 = hook_or_fn_0x26a08c(r63, r64, 4);
    if (!(r65 & 1)) goto label_0x267160;
    r66 = DYMsg(self, @selector(prepareFolderReader));
    if (!r66) goto label_0x267190;
    r67 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r68 = DYMsg(self, @selector(setSnapshot:), r67);
    r69 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r70 = DYMsg(self, @selector(setSeenIDs:), r69);
    r71 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r72 = DYMsg(self, @selector(setSeenCursors:), r71);
    *&local_0x38 = /* weak */ self;
    r73 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x10, v4);
    r74 = DYMsg(self, @selector(setMonitor:), r73);
    r75 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r76 = DYMsg(self, @selector(monitor));
    r77 = DYMsg(r75, @selector(addTimer:forMode:), r76, DYVal(NSRunLoopCommonModes));
    r78 = DYMsg(self, @selector(tick));
    goto label_0x267190;

label_0x267160: ;
    r79 = DYMsg(self, @selector(stop:), @"当前版本的批量取消接口不可用，尚未执行取消");
    goto label_0x267190;

label_0x267170: ;
    r80 = DYMsg(self, @selector(stop:), @"未能读取当前账号的完整资料，尚未执行取消");
    goto label_0x267190;

label_0x267184: ;
    r81 = DYMsg(self, @selector(stop:), @"当前版本的喜欢列表接口不可用");
    goto label_0x266ecc;
    goto label_0x26719c;

label_0x26719c: ;
    r82 = __Unwind_Resume(v0);
    goto label_0x2671b0;
    if (w1 != 1) goto label_0x2671a8;
    r83 = DYCallSDK(objc_begin_catch, r82);
    r84 = DYMsg(self, @selector(stop:), @"列表准备失败，尚未执行取消");
    r85 = DYCallSDK(objc_end_catch, r83, @"列表准备失败，尚未执行取消");
    goto label_0x267190;
    r86 = DYCallSDK(objc_end_catch, r85, @"列表准备失败，尚未执行取消");
    goto label_0x2671a8;

label_0x266ca4: ;
label_0x266cc4: ;
label_0x266cf8: ;
label_0x266d08: ;
label_0x266e04: ;
label_0x266ebc: ;
label_0x266ec8: ;
label_0x266ecc: ;
label_0x266fa8: ;
label_0x266fb4: ;
label_0x267190: ;
label_0x2671a8: ;
label_0x2671b0: ;
    return;
}

// [0x2671e0..0x267234]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x190cc4(@"listClear.enabled", gestureRecognizerShouldBegin);
    if (!r1) goto label_0x267220;
    r2 = DYMsg(gestureRecognizerShouldBegin, @selector(view));
    r3 = hook_or_fn_0x2684f0(r2, 0, 0, 0);
    goto label_0x267224;

label_0x267220: ;
    return 0;

label_0x267224: ;
    return (BOOL)DYVal();
}

// [0x267234..0x267238]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    return 1;
}

// [0x267238..0x2676d0]
- (void)confirmKind:(NSUInteger)confirmKind user:(id)user owner:(id)owner merged:(id)merged limit:(NSUInteger)limit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x128, local_0x68, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    if (!owner) goto label_0x267670;
    r1 = DYMsg(owner, @selector(presentedViewController));
    if (!r1) goto label_0x267298;
    goto label_0x267670;

label_0x267298: ;
    if ((self[0x38] & 1)) goto label_0x267670;
    r2 = DYMsg(@[@"推荐", @"收藏", @"喜欢"], @selector(objectAtIndexedSubscript:), confirmKind);
    r3 = hook_or_fn_0x191df0(r2, confirmKind);
    r4 = DYMsg(self, @selector(fromSettings));
    r5 = DYMsg(self, @selector(folder));
    if (limit != 0x7530) goto label_0x267308;
    goto label_0x267328;

label_0x267308: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"列表前 %lu 项可读取作品");

label_0x267328: ;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"将读取%@，然后取消对应%@。不会删除作品，无法一键撤销。%@\n\n按抖音返回的列表顺序读取，通常为最近记录在前；倒序只改变本次已读取范围内的清理顺序，不代表全列表最旧记录。\n\n可返回首页正常浏览。遇到验证时保留进度，请完成官方验证；退到后台、切换账号或关闭功能会停止。");
    r8 = DYMsg(self, @selector(folder));
    if (!r8) goto label_0x2673e4;
    r9 = DYMsg(self, @selector(folder));
    r10 = hook_or_fn_0x190d78(r9, @"favoriteFolderName", @"将读取%@，然后取消对应%@。不会删除作品，无法一键撤销。%@\n\n按抖音返回的列表顺序读取，通常为最近记录在前；倒序只改变本次已读取范围内的清理顺序，不代表全列表最旧记录。\n\n可返回首页正常浏览。遇到验证时保留进度，请完成官方验证；退到后台、切换账号或关闭功能会停止。");
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"收藏夹：%@\n将取消该夹内选定作品的收藏，作品也会从其他收藏位置移除；收藏夹本身保留。\n\n%@");

label_0x2673e4: ;
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"确认清理%@");
    r13 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), r12, r11, 1);
    *(v29 - 0x100) = /* weak */ owner;
    *&local_0x128 = /* weak */ r13;
    r14 = DYMsg(@[], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xf8), 16);
    if (!r14) goto label_0x2675c0;

label_0x267488: ;

label_0x26748c: ;
    if ((*DYVal(v8)) == (*&local_0xe0)) goto label_0x2674a4;
    r15 = DYCallSDK(objc_enumerationMutation, @[]);

label_0x2674a4: ;
    r16 = DYMsg(v8[0], @selector(boolValue));
    r17 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), ((r16 != 0) ? DYVal(@"倒序清理已读取范围" ) : DYVal(@"按列表顺序清理")), 2, &local_0x68);
    r18 = DYMsg(r13, @selector(addAction:), r17);
    if ((0 + 1) < r14) goto label_0x26748c;
    r19 = DYMsg(@[], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xf8), 16);
    if (r19) goto label_0x267488;

label_0x2675c0: ;
    r20 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"暂不操作", 1, 0);
    r21 = DYMsg(r13, @selector(addAction:), r20);
    if (!r13) goto label_0x267608;
    r22 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), r13);

label_0x267608: ;
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r24 = DYMsg(r13, @selector(view));
    r25 = DYMsg(r24, @selector(setTintColor:), r23);
    r26 = DYMsg(owner, @selector(presentViewController:animated:completion:), r13, 1, 0);
    if (stack_chk_guard != v8) goto label_0x267690;
    return;

label_0x267690: ;
    goto label_0x2676a0;
    goto label_0x2676a0;
    goto label_0x2676a0;

label_0x2676a0: ;
    goto label_0x2676b8;

label_0x2676b8: ;
    goto label_0x2676cc;
    r27 = __Unwind_Resume((v29 - 0x100));

label_0x267670: ;
label_0x2676cc: ;
    return;
}

// [0x2676d0..0x267780]
- (void)longPress:(id)longPress {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10, local_0x18, local_0x8;
    DYVal v21, v22, v30;
    r1 = DYMsg(longPress, @selector(state));
    if (r1 != 1) goto label_0x267774;
    r2 = hook_or_fn_0x190cc4(@"listClear.enabled", v30, longPress);
    if (!r2) goto label_0x267774;
    r3 = DYMsg(longPress, @selector(view));
    r4 = hook_or_fn_0x2684f0(r3, &local_0x10, &local_0x18, &local_0x8);
    if (!r4) goto label_0x267768;
    r5 = DYMsg(self, @selector(chooseKind:user:owner:merged:settings:folder:), &local_0x18, v22, v21, 0, 0, 0);
    return;

label_0x267768: ;
label_0x267774: ;
    return;
}

// [0x267780..0x267b08]
- (void)chooseKind:(NSUInteger)chooseKind user:(id)user owner:(id)owner merged:(id)merged settings:(BOOL)settings folder:(id)folder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x18, local_0x40;
    DYVal v0, v29;
    if (self[0x38] != 1) goto label_0x2677d4;
    r1 = DYMsg(self, @selector(showTaskFrom:), owner);
    goto label_0x267ac8;

label_0x2677d4: ;
    if (!owner) goto label_0x267abc;
    r2 = DYMsg(owner, @selector(presentedViewController));
    if (!r2) goto label_0x2677f4;
    goto label_0x267abc;
    r3 = hook_or_fn_0x190d78(user, @"userID");
    r4 = hook_or_fn_0x271998(r3, @"userID");
    r5 = hook_or_fn_0x191df0(r4, @"userID");
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!(r6 & 1)) goto label_0x267abc;
    r7 = hook_or_fn_0x191df0(r3, @"userID", r5);
    r8 = DYMsg(@[@"推荐", @"收藏", @"喜欢"], @selector(objectAtIndexedSubscript:), chooseKind);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本次读取多少%@？");
    r10 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), r9, @"建议分批处理，默认200项。输入1–30000，或选择全部；先读取所选范围，再进行清理。减少单次读取量可减少连续请求，平台仍可能要求验证。", 1);
    r11 = DYMsg(r10, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x2684ac);
    *(v29 - 0x70) = /* weak */ r10;
    *(v29 - 0x78) = /* weak */ owner;
    r12 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"读取指定数量", 0, &local_0x40);
    r13 = DYMsg(r10, @selector(addAction:), r12);
    r14 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"全部", 0, &local_0x18);
    r15 = DYMsg(r10, @selector(addAction:), r14);
    r16 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r17 = DYMsg(r10, @selector(addAction:), r16);
    if (!r10) goto label_0x267a40;
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), r10);

label_0x267a40: ;
    r19 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r20 = DYMsg(r10, @selector(view));
    r21 = DYMsg(r20, @selector(setTintColor:), r19);
    r22 = DYMsg(owner, @selector(presentViewController:animated:completion:), r10, 1, 0);
    goto label_0x267ac8;

label_0x267abc: ;
    r23 = hook_or_fn_0x192488(@"请先登录当前账号并刷新账号资料");
    return;
    goto label_0x267ae4;

label_0x267ae4: ;
    r24 = __Unwind_Resume(v0);

label_0x2677f4: ;
label_0x267ac8: ;
    return;
}

// [0x267b08..0x267e58]
- (id)collectionState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x30, local_0x98;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = DYMsg(self, @selector(kind));
    if (r1 != 1) goto label_0x267e30;
    r2 = DYMsg(self, @selector(taskID));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x267e2c;
    r4 = DYMsg(self, @selector(account));
    r5 = hook_or_fn_0x191df0(r4, v30);
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!r6) goto label_0x267e30;
    r7 = DYMsg(self, @selector(active));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r7);
    r9 = DYMsg(self, @selector(taskID));
    r10 = DYMsg(self, @selector(account));
    r11 = DYMsg(self, @selector(progressMessage));
    r12 = DYMsg(self, @selector(collectionSelection));
    if (!r12) goto label_0x267c4c;
    r13 = DYMsg(self, @selector(collectionScope));
    if (r13 != 1) goto label_0x267c4c;
    r14 = DYMsg(self, @selector(classificationReady));
    if (!r14) goto label_0x267e4c;

label_0x267c4c: ;

label_0x267c50: ;
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), v2);
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLong:), self[0x20]);
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), self[0x3a]);
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), self[0x39]);
    r19 = DYMsg(self, @selector(pauseReason));
    r20 = DYMsg(r19, @selector(length));
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r20 != 0));
    r22 = DYMsg(self, @selector(folders));
    r23 = DYMsg(self, @selector(selectedFolderIDs));
    r24 = DYMsg(self, @selector(collectionScope));
    r25 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r24 == 0));
    r26 = DYMsg(self, @selector(collectionScope));
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r26 == 1));
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x98, &local_0x30, 13);
    goto label_0x267e34;

label_0x267e30: ;
    if (stack_chk_guard != v8) goto label_0x267e54;
    return 0;

label_0x267e4c: ;
    goto label_0x267c50;

label_0x267e54: ;

label_0x267e2c: ;
label_0x267e34: ;
    return (id)DYVal();
}

// [0x267e58..0x267e5c]
- (NSUInteger)kind {
    return self->_kind;
}

// [0x267e5c..0x267e60]
- (void)setKind:(NSUInteger)kind {
    self->_kind = kind;
    return;
}

// [0x267e60..0x267e64]
- (id)account {
    return self->_account;
}

// [0x267e64..0x267e68]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x267e68..0x267e6c]
- (id)user {
    return self->_user;
}

// [0x267e6c..0x267e88]
- (void)setUser:(id)user {
    self->_user = user;
    return;
}

// [0x267e88..0x267e8c]
- (id)dataController {
    return self->_dataController;
}

// [0x267e8c..0x267ea8]
- (void)setDataController:(id)dataController {
    self->_dataController = dataController;
    return;
}

// [0x267ea8..0x267eac]
- (id)snapshot {
    return self->_snapshot;
}

// [0x267eac..0x267ec8]
- (void)setSnapshot:(id)snapshot {
    self->_snapshot = snapshot;
    return;
}

// [0x267ec8..0x267ecc]
- (id)seenIDs {
    return self->_seenIDs;
}

// [0x267ecc..0x267ee8]
- (void)setSeenIDs:(id)seenIDs {
    self->_seenIDs = seenIDs;
    return;
}

// [0x267ee8..0x267eec]
- (id)seenCursors {
    return self->_seenCursors;
}

// [0x267eec..0x267f08]
- (void)setSeenCursors:(id)seenCursors {
    self->_seenCursors = seenCursors;
    return;
}

// [0x267f08..0x267f0c]
- (id)receipt {
    return self->_receipt;
}

// [0x267f0c..0x267f28]
- (void)setReceipt:(id)receipt {
    self->_receipt = receipt;
    return;
}

// [0x267f28..0x267f3c]
- (id)owner {
    return self->_owner;
}

// [0x267f3c..0x267f40]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x267f40..0x267f54]
- (id)mergedContainer {
    return self->_mergedContainer;
}

// [0x267f54..0x267f58]
- (void)setMergedContainer:(id)mergedContainer {
    self->_mergedContainer = mergedContainer;
    return;
}

// [0x267f58..0x267f5c]
- (id)toastToken {
    return self->_toastToken;
}

// [0x267f5c..0x267f60]
- (void)setToastToken:(id)toastToken {
    self->_toastToken = toastToken;
    return;
}

// [0x267f60..0x267f64]
- (id)monitor {
    return self->_monitor;
}

// [0x267f64..0x267f80]
- (void)setMonitor:(id)monitor {
    self->_monitor = monitor;
    return;
}

// [0x267f80..0x267f88]
- (BOOL)hasUnavailableItems {
    return self->_hasUnavailableItems;
}

// [0x267f88..0x267f90]
- (void)setHasUnavailableItems:(BOOL)hasUnavailableItems {
    self->_hasUnavailableItems = hasUnavailableItems;
    return;
}

// [0x267f90..0x267f94]
- (NSUInteger)readLimit {
    return self->_readLimit;
}

// [0x267f94..0x267f98]
- (void)setReadLimit:(NSUInteger)readLimit {
    self->_readLimit = readLimit;
    return;
}

// [0x267f98..0x267fa0]
- (BOOL)reverseOrder {
    return self->_reverseOrder;
}

// [0x267fa0..0x267fa8]
- (void)setReverseOrder:(BOOL)reverseOrder {
    self->_reverseOrder = reverseOrder;
    return;
}

// [0x267fa8..0x267fb0]
- (BOOL)nextFirst {
    return self->_nextFirst;
}

// [0x267fb0..0x267fb8]
- (void)setNextFirst:(BOOL)nextFirst {
    self->_nextFirst = nextFirst;
    return;
}

// [0x267fb8..0x267fc0]
- (BOOL)slowed {
    return self->_slowed;
}

// [0x267fc0..0x267fc8]
- (void)setSlowed:(BOOL)slowed {
    self->_slowed = slowed;
    return;
}

// [0x267fc8..0x267fd0]
- (BOOL)verificationVisible {
    return self->_verificationVisible;
}

// [0x267fd0..0x267fd8]
- (void)setVerificationVisible:(BOOL)verificationVisible {
    self->_verificationVisible = verificationVisible;
    return;
}

// [0x267fd8..0x267fe0]
- (double)nextStepAt {
    return self->_nextStepAt;
}

// [0x267fe0..0x267fe8]
- (void)setNextStepAt:(double)nextStepAt {
    self->_nextStepAt = nextStepAt;
    return;
}

// [0x267fe8..0x267fec]
- (double)requestStartedAt {
    return self->_requestStartedAt;
}

// [0x267fec..0x267ff0]
- (void)setRequestStartedAt:(double)requestStartedAt {
    self->_requestStartedAt = requestStartedAt;
    return;
}

// [0x267ff0..0x267ff8]
- (double)timeoutAt {
    return self->_timeoutAt;
}

// [0x267ff8..0x268000]
- (void)setTimeoutAt:(double)timeoutAt {
    self->_timeoutAt = timeoutAt;
    return;
}

// [0x268000..0x268004]
- (id)pauseReason {
    return self->_pauseReason;
}

// [0x268004..0x268008]
- (void)setPauseReason:(id)pauseReason {
    self->_pauseReason = pauseReason;
    return;
}

// [0x268008..0x26800c]
- (id)readCheckpoint {
    return self->_readCheckpoint;
}

// [0x26800c..0x268010]
- (void)setReadCheckpoint:(id)readCheckpoint {
    self->_readCheckpoint = readCheckpoint;
    return;
}

// [0x268010..0x268014]
- (id)folder {
    return self->_folder;
}

// [0x268014..0x268030]
- (void)setFolder:(id)folder {
    self->_folder = folder;
    return;
}

// [0x268030..0x268034]
- (id)folderReader {
    return self->_folderReader;
}

// [0x268034..0x268050]
- (void)setFolderReader:(id)folderReader {
    self->_folderReader = folderReader;
    return;
}

// [0x268050..0x268054]
- (id)folderRequest {
    return self->_folderRequest;
}

// [0x268054..0x268070]
- (void)setFolderRequest:(id)folderRequest {
    self->_folderRequest = folderRequest;
    return;
}

// [0x268070..0x268078]
- (BOOL)fromSettings {
    return self->_fromSettings;
}

// [0x268078..0x268080]
- (void)setFromSettings:(BOOL)fromSettings {
    self->_fromSettings = fromSettings;
    return;
}

// [0x268080..0x268088]
- (BOOL)collectionSelection {
    return self->_collectionSelection;
}

// [0x268088..0x268090]
- (void)setCollectionSelection:(BOOL)collectionSelection {
    self->_collectionSelection = collectionSelection;
    return;
}

// [0x268090..0x268098]
- (BOOL)classificationReady {
    return self->_classificationReady;
}

// [0x268098..0x2680a0]
- (void)setClassificationReady:(BOOL)classificationReady {
    self->_classificationReady = classificationReady;
    return;
}

// [0x2680a0..0x2680a4]
- (NSUInteger)collectionScope {
    return self->_collectionScope;
}

// [0x2680a4..0x2680a8]
- (void)setCollectionScope:(NSUInteger)collectionScope {
    self->_collectionScope = collectionScope;
    return;
}

// [0x2680a8..0x2680ac]
- (id)classifiedIDs {
    return self->_classifiedIDs;
}

// [0x2680ac..0x2680c8]
- (void)setClassifiedIDs:(id)classifiedIDs {
    self->_classifiedIDs = classifiedIDs;
    return;
}

// [0x2680c8..0x2680cc]
- (id)folders {
    return self->_folders;
}

// [0x2680cc..0x2680d4]
- (void)setFolders:(id)folders {
    self->_folders = folders;
    return;
}

// [0x2680d4..0x2680d8]
- (id)selectedFolderIDs {
    return self->_selectedFolderIDs;
}

// [0x2680d8..0x2680e0]
- (void)setSelectedFolderIDs:(id)selectedFolderIDs {
    self->_selectedFolderIDs = selectedFolderIDs;
    return;
}

// [0x2680e0..0x2680e4]
- (id)readModelsCheckpoint {
    return self->_readModelsCheckpoint;
}

// [0x2680e4..0x2680e8]
- (void)setReadModelsCheckpoint:(id)readModelsCheckpoint {
    self->_readModelsCheckpoint = readModelsCheckpoint;
    return;
}

// [0x2680e8..0x2680ec]
- (NSUInteger)folderIndex {
    return self->_folderIndex;
}

// [0x2680ec..0x2680f4]
- (void)setFolderIndex:(NSUInteger)folderIndex {
    self->_folderIndex = folderIndex;
    return;
}

// [0x2680f4..0x2680f8]
- (NSUInteger)readRetryCount {
    return self->_readRetryCount;
}

// [0x2680f8..0x268100]
- (void)setReadRetryCount:(NSUInteger)readRetryCount {
    self->_readRetryCount = readRetryCount;
    return;
}

// [0x268100..0x268104]
- (id)taskID {
    return self->_taskID;
}

// [0x268104..0x26810c]
- (void)setTaskID:(id)taskID {
    self->_taskID = taskID;
    return;
}

// [0x26810c..0x268110]
- (id)progressMessage {
    return self->_progressMessage;
}

// [0x268110..0x268118]
- (void)setProgressMessage:(id)progressMessage {
    self->_progressMessage = progressMessage;
    return;
}


// [0x26ba4c..0x26ba98]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88e5b0 != -1) goto label_0x26ba80;

label_0x26ba68: ;
    return g_data_0x88e5a8;

label_0x26ba80: ;
    r1 = DYCallSDK(dispatch_once, 0x88e5b0, __global_block_0x26ba98);
    goto label_0x26ba68;
    return (id)DYVal();
}

@end
