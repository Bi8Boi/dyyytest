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
    r1 = [(id)*(arg0 + 0x48) dismissViewControllerAnimated:1 completion:&local_0x18];
    return arg0[0x20];
    r2 = __Unwind_Resume(arg0[0x20], (arg0 + 0x50), 1, &local_0x18);
    return (DYVal)DYVal();
}

// [0x268270..0x26838c] // Refs: NSCharacterSet
DYVal hook_or_fn_0x268270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v1, v11, w12;
    r1 = [(id)*(arg0 + 0x28) textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [(id)r5 UTF8String];
    if (!r6) goto label_0x268370;
    if (!(*r6)) goto label_0x268370;

label_0x26831c: ;
    if (w12 < 48) goto label_0x268358;
    if (w12 hi 57) goto label_0x268370;
    if (v1 hi 0xbb8) goto label_0x268370;
    if (v1 hi v11) goto label_0x268370;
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), arg2, arg3);
}

// [0x2683d0..0x268400]
DYVal hook_or_fn_0x2683d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x268400..0x2684ac]
DYVal hook_or_fn_0x268400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] isEqual:r1];
    if (!r2) goto label_0x2684a0;
    if (!(arg0[0x28][0x38] & 1)) goto label_0x26844c;
    return r1;

label_0x26844c: ;
    r3 = [arg0[0x28] setFromSettings:arg0[0x60]];
    r4 = [(id)r3 setFolder:arg0[0x60]];
    if (arg0[0x60] != 1) goto label_0x268478;
    r5 = hook_or_fn_0x191c70(@"listClear.enabled", kCFBooleanTrue, arg0[0x60]);

label_0x268478: ;
    r6 = [arg0[0x28] confirmKind:arg0[0x50] user:arg0[0x38] owner:*(arg0 + 0x48) merged:arg0[0x40] limit:arg0[0x58]];

label_0x2684a0: ;
    return *(arg0 + 0x48);
}

// [0x2684ac..0x2684f0] // GlobalBlock struct @ 0x744e50
DYVal __global_block_invoke_0x2684ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 setText:@"200"];
    r2 = [(id)arg1 setPlaceholder:@"本次读取数量"];
    r3 = [(id)arg1 setKeyboardType:4];
    r4 = [(id)arg1 setAccessibilityLabel:@"本次读取数量"];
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
    r4 = [(id)arg0 superview];

label_0x2685a4: ;
    if (!r4) goto label_0x2685fc;
    if (0 hi 19) goto label_0x2685fc;
    r5 = hook_or_fn_0x269500(r4, @"AWERLSegmentView");
    if ((r5 & 1)) goto label_0x2685fc;
    r6 = hook_or_fn_0x269500(r4, @"AWEProfileBaseHeaderCell");
    if ((r6 & 1)) goto label_0x2685fc;
    r7 = [(id)r4 superview];
    goto label_0x2685a4;

label_0x2685f4: ;
    goto label_0x26913c;
    r8 = hook_or_fn_0x269500(r7, @"AWEProfileBaseHeaderCell");
    if ((r8 & 1)) goto label_0x26862c;
    r9 = hook_or_fn_0x269500(r4, @"AWERLSegmentView");
    if (!r9) goto label_0x26877c;
    r10 = hook_or_fn_0x26953c(r4, @"AWERLSegmentView");
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r11) goto label_0x268758;

label_0x268664: ;
    if ((*v8) == (*r8)) goto label_0x268674;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x268674: ;
    r13 = hook_or_fn_0x269500(v8[0], @"AWEProfileMergedTabContainerViewController");
    if (!r13) goto label_0x268740;
    if (!(r8 & 1)) goto label_0x2686fc;
    r14 = hook_or_fn_0x190d78(v8[0], @"baseVC");
    r15 = hook_or_fn_0x190d78(r14, @"headerSectionController");
    r16 = hook_or_fn_0x190d78(r15, @"currentCell");
    if ((r16 == r4)) goto label_0x268724;
    goto label_0x26873c;
    r17 = [v8[0] isViewLoaded];
    if (!r17) goto label_0x26873c;
    r18 = [v8[0] view];
    r19 = [(id)r4 isDescendantOfView:r18];
    if (!(r19 & 1)) goto label_0x26873c;

label_0x268724: ;
    if (!0) goto label_0x268730;
    if (0 != v8[0]) goto label_0x268768;
    if ((0 + 1) < r11) goto label_0x268668;
    r20 = [(id)r10 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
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
    r29 = [NSArray class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r29);
    if (!(r30 & 1)) goto label_0x2688cc;
    r31 = [NSArray class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r31);
    if (!(r32 & 1)) goto label_0x2688cc;
    r33 = [(id)r27 count];
    r34 = [(id)r28 count];
    if (r33 != r34) goto label_0x2688cc;
    r35 = [(id)r27 count];
    if (!r35) goto label_0x2688cc;
    r36 = [(id)r27 count];
    if (r36 ls 16) goto label_0x269158;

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
    r40 = [0[0xc48] class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40);
    if (!(r41 & 1)) goto label_0x269118;
    r42 = [(id)r39 count];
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
    r53 = [0[0xc48] class];
    r54 = DY_SDK_CALL(objc_opt_isKindOfClass, r50, r53);
    if (!(r54 & 1)) goto label_0x268f18;
    r55 = [0[0xc48] class];
    r56 = DY_SDK_CALL(objc_opt_isKindOfClass, r51, r55);
    if (!(r56 & 1)) goto label_0x268f18;
    r57 = [NSNumber class];
    r58 = DY_SDK_CALL(objc_opt_isKindOfClass, r52, r57);
    if (!(r58 & 1)) goto label_0x268f18;
    r59 = [(id)r52 longLongValue];
    if (((r59 >> 63) & 1)) goto label_0x268f18;
    r60 = [(id)r52 unsignedIntegerValue];
    r61 = [(id)r50 count];
    r62 = [(id)r50 count];
    if (r60 >= r62) goto label_0x268b60;
    r63 = [(id)r51 count];
    if (r60 >= r63) goto label_0x268b60;
    r64 = [(id)r50 objectAtIndexedSubscript:r60];
    if (((r64 == arg0) & 1)) goto label_0x269284;

label_0x268b60: ;
    goto label_0x268f24;

label_0x268b68: ;
    r65 = hook_or_fn_0x190d78(r4, @"collectionView");
    r66 = hook_or_fn_0x190d78(r4, @"context");
    r67 = hook_or_fn_0x190d78(r66, @"tabItemsArray");
    r68 = [r45[0xd88] class];
    r69 = DY_SDK_CALL(objc_opt_isKindOfClass, r65, r68);
    if (!(r69 & 1)) goto label_0x268bf4;
    r70 = [r60[0xc48] class];
    r71 = DY_SDK_CALL(objc_opt_isKindOfClass, r67, r70);
    if (!(r71 & 1)) goto label_0x268bf4;
    r72 = [(id)r67 count];
    if (!r72) goto label_0x268bf4;
    r73 = [(id)r67 count];
    if (r73 ls 16) goto label_0x2690b4;

label_0x268bf4: ;
    if (!0) goto label_0x268da4;
    r74 = hook_or_fn_0x190d78(0, @"title");
    r75 = [UIButton class];
    r76 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r75);
    if (!(r76 & 1)) goto label_0x268db8;
    r77 = [(id)arg0 titleForState:0];
    goto label_0x268dd0;

label_0x268c58: ;
    r78 = hook_or_fn_0x269500(r4, @"AWEProfileBaseHeaderCell");
    if (!r78) goto label_0x268da8;
    r79 = [UICollectionViewCell class];
    r80 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r79);
    if (!(r80 & 1)) goto label_0x269118;
    r81 = hook_or_fn_0x269500(r37, @"AWEProfileTabContainerViewController");
    if (!r81) goto label_0x269118;
    r82 = hook_or_fn_0x190d78(r37, @"baseVC");
    r83 = hook_or_fn_0x190d78(r82, @"headerSectionController");
    r84 = hook_or_fn_0x190d78(r83, @"currentCell");
    r85 = hook_or_fn_0x190d78(r4, @"collectionView");
    r86 = [r45[0xd88] class];
    r87 = DY_SDK_CALL(objc_opt_isKindOfClass, r85, r86);
    if (!(r87 & 1)) goto label_0x2690e8;
    r88 = [(id)r85 indexPathForCell:arg0];
    r89 = hook_or_fn_0x190d78(r4, @"context", arg0);
    r90 = hook_or_fn_0x190d78(r89, @"tabItemsArray", arg0);
    if (!r88) goto label_0x2690f8;
    r91 = [(id)r88 section];
    if (r91) goto label_0x2690f8;
    r92 = [0[0xc48] class];
    r93 = DY_SDK_CALL(objc_opt_isKindOfClass, r90, r92, arg0);
    if (!(r93 & 1)) goto label_0x2690f8;
    r94 = [(id)r88 item];
    r95 = [(id)r90 count];
    goto label_0x269104;

label_0x268da4: ;
    goto label_0x2690a0;

label_0x268da8: ;
    goto label_0x268f40;

label_0x268db8: ;
    r96 = hook_or_fn_0x190d78(arg0, @"titleText");

label_0x268dd0: ;
    r97 = [NSString class];
    r98 = DY_SDK_CALL(objc_opt_isKindOfClass, r85, r97);
    if (!(r98 & 1)) goto label_0x268e28;
    r99 = [NSString class];
    r100 = DY_SDK_CALL(objc_opt_isKindOfClass, v0, r99);
    if (!(r100 & 1)) goto label_0x268e28;
    r101 = [(id)r85 isEqualToString:v0];
    if (!r101) goto label_0x268e28;
    r102 = [(id)r85 UTF8String];
    r103 = hook_or_fn_0x2697b0(r102, r99, v0);
    goto label_0x268e2c;

label_0x268e28: ;
    r104 = hook_or_fn_0x269800(0);
    r105 = [(id)r104 count];
    if (!0) goto label_0x269098;
    if ((r105 - 0x11) < -16) goto label_0x269098;
    r106 = DY_SDK_CALL(bzero, &local_0xb0, 512);

label_0x268e78: ;
    if (r105 == 0) goto label_0x268eb4;
    r107 = [(id)r104 objectAtIndexedSubscript:0];
    r108 = hook_or_fn_0x2698fc(&local_0x70, r107, 0);
    goto label_0x268e78;
    r109 = [0 UTF8String];
    r110 = hook_or_fn_0x2697b0(r109, r107, 0);
    if (((r110 >> 31) & 1)) goto label_0x269094;

label_0x268edc: ;
    if (r105 == 0) goto label_0x269038;
    if (!(*&local_0xb0)) goto label_0x268f0c;
    r111 = DY_SDK_CALL(strcmp, r109, (*&local_0xb0));
    if (r111) goto label_0x268f0c;
    if (!((-1 >> 31) & 1)) goto label_0x2690a8;
    r112 = hook_or_fn_0x2698b4(&local_0xb0, (*&local_0xb0));
    if (r112 != r110) goto label_0x2690a8;

label_0x268f0c: ;
    goto label_0x268edc;

label_0x268f18: ;
    if (!(0 & 1)) goto label_0x269118;
    r113 = [0 count];
    if ((((9223372036854775807 < 0) ? 0 : (0 + 1)) & 1)) goto label_0x26911c;
    if (9223372036854775807 >= r113) goto label_0x26911c;
    r114 = [0 objectAtIndexedSubscript:9223372036854775807];
    r115 = hook_or_fn_0x190d78(r114, @"profileTabType", 9223372036854775807);
    r116 = [(&local_0xb0 + 0x20)[0xba0] class];
    r117 = DY_SDK_CALL(objc_opt_isKindOfClass, r115, r116, 9223372036854775807);
    if (!(r117 & 1)) goto label_0x269030;
    r118 = DY_SDK_CALL(NSSelectorFromString, @"tabTypeAtIndex:", r116, 9223372036854775807);
    r119 = hook_or_fn_0x269a40(r38, r118, 113, 3);
    if (!r119) goto label_0x269030;
    r120 = [(id)r38 methodSignatureForSelector:r118];
    if (!r120) goto label_0x2692a0;
    r121 = [(id)r120 getArgumentTypeAtIndex:2];
    if ((*r121) != 0x71) goto label_0x2692a0;
    r122 = objc_msgSend(r38, r118, 9223372036854775807);
    r123 = [(id)r115 longLongValue];
    if (r122 != r123) goto label_0x2692a0;
    if (r122 == 2) goto label_0x269240;
    if (r122 == 33) goto label_0x26923c;
    if (r122 != 16) goto label_0x2692a0;
    goto label_0x269240;

label_0x269030: ;
    goto label_0x2692a8;

label_0x269038: ;
    if (!((0 > -1) & 1)) goto label_0x269074;
    r124 = [(id)r115 objectAtIndexedSubscript:0];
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
    r126 = [(id)r120 indexPathForCell:arg0];
    if (!r126) goto label_0x2690d8;
    r127 = [(id)r126 section];
    if (!r127) goto label_0x2691e0;

label_0x2690d8: ;

label_0x2690dc: ;
    goto label_0x268bfc;

label_0x2690e8: ;
    goto label_0x26910c;

label_0x2690f8: ;
    if (0) goto label_0x268f40;

label_0x269118: ;
    if ((*stack_chk_guard) != v8) goto label_0x26928c;
    return 0;

label_0x269158: ;
    r128 = [(id)r120 indexOfObjectIdenticalTo:arg0];
    r129 = hook_or_fn_0x190d78(arg0, @"data", arg0);
    if (r128 == 9223372036854775807) goto label_0x2691d0;
    r130 = [0[0xba0] class];
    r131 = DY_SDK_CALL(objc_opt_isKindOfClass, r129, r130, arg0);
    if (!(r131 & 1)) goto label_0x2691d0;
    r132 = [(id)r129 longLongValue];
    if (((r132 >> 63) & 1)) goto label_0x2691d0;
    r133 = [(id)r129 unsignedIntegerValue];
    if (r133 != r128) goto label_0x2691d0;
    r134 = [0 objectAtIndexedSubscript:r128];
    goto label_0x2691d8;

label_0x2691d0: ;
    goto label_0x2688d4;
    r135 = [(id)r129 item];
    if (((r135 >> 63) & 1)) goto label_0x2690d8;
    r136 = [(id)r129 item];
    r137 = [(id)r115 count];
    if (r136 >= r137) goto label_0x2690d8;
    r138 = [(id)r120 cellForItemAtIndexPath:r129];
    if (!(r138 == arg0)) goto label_0x2690dc;
    r139 = [(id)r129 item];
    r140 = [(id)r115 objectAtIndexedSubscript:r139];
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
    r141 = DY_SDK_CALL(objc_begin_catch);
    r142 = DY_SDK_CALL(objc_end_catch, r141);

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
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x269344;

label_0x2692fc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x26930c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [UIViewController class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x269330;
    r7 = hook_or_fn_0x269374((*v8)[0], r1, 0);
    if ((r7 & 1)) goto label_0x26934c;
    if ((0 + 1) < r3) goto label_0x269300;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x2692fc;

label_0x269344: ;
    goto label_0x269350;
    if ((*stack_chk_guard) != v8) goto label_0x269370;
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
    r1 = [(id)arg1 length];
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
    r9 = [(id)r8 isEqualToString:arg1];
    r10 = hook_or_fn_0x190d78(arg0, @"isCurrentUserProfilePage", arg1);
    r11 = [(id)r10 boolValue];
    r12 = hook_or_fn_0x190d78(arg0, @"isCurrentUser", arg1);
    r13 = [(id)r12 boolValue];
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
    if (!DY_SDK_CALL(NSClassFromString, arg1)) goto label_0x26952c;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, arg1), arg2, arg3);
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
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x269adc(arg0, v30, arg2, arg3);
    if (!r2) goto label_0x269578;
    r3 = [(id)r1 addObject:arg0];
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, arg0, arg3);
    if (!((cond != 0) ? arg0 : 0)) goto label_0x2695e0;

label_0x2695a4: ;
    if (0 >= 40) goto label_0x2695e0;
    r6 = [UIViewController class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, ((cond != 0) ? arg0 : 0), r6);
    if (!(r7 & 1)) goto label_0x2695c0;
    r8 = [(id)r1 addObject:((cond != 0) ? arg0 : 0)];

label_0x2695c0: ;
    r9 = [((cond != 0) ? arg0 : 0) nextResponder];
    if (r9) goto label_0x2695a4;
    if (!((cond != 0) ? arg0 : 0)) goto label_0x26965c;

label_0x2695f8: ;
    if (0 hi 19) goto label_0x26965c;
    r10 = hook_or_fn_0x269500(((cond != 0) ? arg0 : 0), @"AWEProfileBaseHeaderCell");
    if (r10) goto label_0x269630;
    r11 = [((cond != 0) ? arg0 : 0) superview];
    if (!r11) goto label_0x26965c;
    goto label_0x2695f8;

label_0x269630: ;
    r12 = hook_or_fn_0x190d78(r11, @"delegate");
    r13 = hook_or_fn_0x269adc(r12, @"delegate");
    if (!r13) goto label_0x269658;
    r14 = [(id)r1 addObject:r12];

label_0x26965c: ;
    r15 = [NSHashTable hashTableWithOptions:512];
    r16 = [NSMutableArray array];
    r17 = [(id)r1 count];
    if (0 >= r17) goto label_0x269780;
    if (0 >= 48) goto label_0x269780;
    r18 = [(id)r1 objectAtIndexedSubscript:0];
    r19 = [(id)r15 containsObject:r18];
    if ((r19 & 1)) goto label_0x269774;
    r20 = [(id)r15 addObject:r18];
    r21 = [(id)r16 addObject:r18];
    r22 = [@[@"parentViewController", @"delegate", @"dataSource", @"container", @"baseVC", @"viewController", @"providerContext"] countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r22) goto label_0x269774;

label_0x2696fc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x26970c;
    r23 = DY_SDK_CALL(objc_enumerationMutation, @[@"parentViewController", @"delegate", @"dataSource", @"container", @"baseVC", @"viewController", @"providerContext"]);

label_0x26970c: ;
    r24 = hook_or_fn_0x190d78(r18, v8[0]);
    r25 = hook_or_fn_0x269adc(r24, v8[0]);
    if (!r25) goto label_0x269758;
    r26 = [(id)r15 containsObject:r24];
    if ((r26 & 1)) goto label_0x269758;
    r27 = [(id)r1 indexOfObjectIdenticalTo:r24];
    if (r27 != 9223372036854775807) goto label_0x269758;
    r28 = [(id)r1 count];
    if (r28 hi 47) goto label_0x269758;
    r29 = [(id)r1 addObject:r24];
    if ((0 + 1) < r22) goto label_0x269700;
    r30 = [@[@"parentViewController", @"delegate", @"dataSource", @"container", @"baseVC", @"viewController", @"providerContext"] countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r30) goto label_0x2696fc;
    goto label_0x2696a4;
    if ((*stack_chk_guard) != v8) goto label_0x2697ac;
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
    r1 = DY_SDK_CALL(strcmp, arg0, "点赞", arg2, arg3);
    if (!r1) goto label_0x2697f4;
    r2 = DY_SDK_CALL(strcmp, arg0, "推荐", arg2, arg3);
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
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x26984c;
    r4 = [(id)r1 count];
    if (r4) goto label_0x26986c;

label_0x26984c: ;
    r5 = hook_or_fn_0x190d78(arg0, @"modelsArray");

label_0x26986c: ;
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x26989c;
    r8 = [(id)r5 count];
    if (!r8) goto label_0x26989c;
    r9 = [(id)r5 count];
    if (r9 hi 16) goto label_0x26989c;
    r10 = [(id)r5 copy];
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
    r1 = hook_or_fn_0x2697b0((*arg0), arg1, arg2, arg3);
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
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r6, v30, arg3);
    if (!(r7 & 1)) goto label_0x2699b8;
    r8 = [(id)r2 UTF8String];
    *arg0 = r8;

label_0x2699b8: ;
    r9 = [NSNumber class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r9);
    if (!(r10 & 1)) goto label_0x269a24;
    r11 = [NSNumber class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r11);
    if (!(r12 & 1)) goto label_0x269a24;
    r13 = [(id)r3 longLongValue];
    *(arg0 + 0x8) = r13;
    r14 = [(id)r5 longLongValue];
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
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(class_getInstanceMethod, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x269ad0;
    r3 = DY_SDK_CALL(method_getNumberOfArguments, r2, arg1, arg2, arg3);
    if (cond != 0) goto label_0x269ac0;
    r4 = DY_SDK_CALL(method_getTypeEncoding, r2, arg1, arg2, arg3);
    r5 = [NSMethodSignature signatureWithObjCTypes:r4];
    if (!r5) goto label_0x269ac8;
    r6 = [(id)r5 methodReturnType];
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
    r1 = [UIViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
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
    r1 = [(id)*(arg0 + 0x50) dismissViewControllerAnimated:1 completion:&local_0x10];
    return arg1;
    r2 = __Unwind_Resume(arg1, (arg0 + 0x58), 1, &local_0x10);
    return (DYVal)DYVal();
}

// [0x269c30..0x269c68]
DYVal hook_or_fn_0x269c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x58), (arg1 + 0x58), arg2, arg3);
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
    r3 = [arg0[0x20] isEqual:r2];
    if (!r3) goto label_0x269db0;
    if (!(arg0[0x68] & 1)) goto label_0x269cf4;
    if (!(arg0[0x28][0x38] & 1)) goto label_0x269d18;
    goto label_0x269db4;
    r4 = hook_or_fn_0x269374(*(arg0 + 0x50), arg0[0x20], 0, arg3);
    if (!r4) goto label_0x269dac;
    if ((arg0[0x28][0x38] & 1)) goto label_0x269db4;

label_0x269d18: ;
    r5 = [arg0[0x28] setFromSettings:arg0[0x68]];
    r6 = [(id)r5 setFolder:arg0[0x68]];
    r7 = [arg0[0x28] setCollectionSelection:0];
    r8 = [arg0[0x28] setFolders:0];
    r9 = [arg0[0x28] setSelectedFolderIDs:0];
    r10 = [(id)r9 setCollectionScope:((v8 == 0) ? 0 : 2)];
    r11 = [arg0[0x28] setReadLimit:arg0[0x58]];
    r12 = [arg0[0x38] boolValue];
    r13 = [arg0[0x28] setReverseOrder:r12];
    r14 = [arg0[0x28] startKind:arg0[0x60] user:arg0[0x40] owner:*(arg0 + 0x50) mergedContainer:arg0[0x48]];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), arg2, arg3);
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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x269ec0;
    r2 = [(id)arg0 view];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x26a050;
    r4 = [(id)arg0 view];
    r5 = [(id)r4 window];
    r6 = hook_or_fn_0x1916ec(r5, v30, arg2, arg3);
    if (r5 == r6) goto label_0x269ec8;

label_0x269ec0: ;
    goto label_0x26a070;

label_0x269ec8: ;
    r7 = hook_or_fn_0x190d78(arg0, @"isViewDidAppear");
    r8 = [NSNumber class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x269ef8;
    r10 = [(id)r7 boolValue];
    if (!r10) goto label_0x26a050;

label_0x269ef8: ;
    r11 = [(id)arg0 view];
    if (!r11) goto label_0x269f54;

label_0x269f18: ;
    if (0 hi 47) goto label_0x269f54;
    r12 = [(id)r11 isHidden];
    if ((r12 & 1)) goto label_0x26a058;
    r13 = [(id)r11 alpha];
    if (d0 > d8) goto label_0x26a058;
    r14 = [(id)r11 superview];
    if (r14) goto label_0x269f18;

label_0x269f64: ;
    if (arg0 hi 0) goto label_0x26a064;
    r15 = [(id)arg0 isBeingDismissed];
    if ((r15 & 1)) goto label_0x26a064;
    r16 = [(id)arg0 isMovingFromParentViewController];
    if ((r16 & 1)) goto label_0x26a064;
    r17 = [(id)arg0 presentedViewController];
    if (!r17) goto label_0x269fac;
    r18 = [(id)r17 isBeingDismissed];
    if (!r18) goto label_0x26a060;

label_0x269fac: ;
    r19 = [UINavigationController class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r19);
    if (!(r20 & 1)) goto label_0x26a02c;
    r21 = [(id)arg0 visibleViewController];
    if (!r21) goto label_0x26a028;
    if (r21 == arg0) goto label_0x26a028;
    r22 = [(id)arg0 view];
    r23 = [(id)r21 view];
    r24 = [(id)r22 isDescendantOfView:r23];
    if (!(r24 & 1)) goto label_0x26a060;
    goto label_0x26a02c;
    r25 = [(id)arg0 parentViewController];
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
    r2 = DY_SDK_CALL(object_getClass, arg0, arg1, 118, arg2);
    r3 = DY_SDK_CALL(class_getInstanceMethod, r2, arg1, 118, arg2);
    r4 = DY_SDK_CALL(method_getTypeEncoding, r3, arg1, 118, arg2);
    r5 = [NSMethodSignature signatureWithObjCTypes:r4];
    if (!r5) goto label_0x26a104;

label_0x26a0e0: ;
    if (arg2 == 2) goto label_0x26a114;
    r6 = [(id)r5 getArgumentTypeAtIndex:2];
    if ((*r6) == 64) goto label_0x26a0e0;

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
    r1 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x26a14c..0x26a1dc] // Refs: NSCharacterSet
DYVal hook_or_fn_0x26a14c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x191d50(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x26a180;
    r3 = [(id)r1 isEqualToString:@"0"];
    if (!(r3 & 1)) goto label_0x26a188;

label_0x26a180: ;
    goto label_0x26a1cc;

label_0x26a188: ;
    r4 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789"];
    r5 = [(id)r4 invertedSet];
    r6 = [(id)r1 rangeOfCharacterFromSet:r5];
    return ((r6 == 9223372036854775807) ? r1 : 0);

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
    r1 = [(id)*(arg0 + 0x20) current];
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r1 = [(id)*(arg0 + 0x28) current];
    if (!r1) goto label_0x26a414;
    r2 = hook_or_fn_0x26a56c((*(arg0 + 0x28) + 8), v30, arg2, arg3);
    if (!r2) goto label_0x26a414;
    r3 = [(id)*(arg0 + 0x28) setPauseReason:0];
    r4 = [arg0[0x20] intercepted];
    if (!r4) goto label_0x26a37c;
    r5 = [arg0[0x20] received];
    if (!r5) goto label_0x26a37c;
    r6 = [arg0[0x20] verified];
    goto label_0x26a380;

label_0x26a37c: ;

label_0x26a380: ;
    r7 = [arg0[0x20] failedIDs];
    r8 = [(id)r7 count];
    if (*(arg0 + 0x28)[0x38] != 1) goto label_0x26a3cc;
    if (*(arg0 + 0x28)[0x38] hi 1) goto label_0x26a3cc;
    if (!*(arg0 + 0x28)[0x3a]) goto label_0x26a3cc;
    if (*(arg0 + 0x28)[0x38] ls 1) goto label_0x26a42c;
    r9 = [arg0[0x20] setCurrent:0];
    r10 = [arg0[0x20] failureReason];
    r11 = [arg0[0x20] submitted];
    r12 = [(id)*(arg0 + 0x28) finish:((r10 == 0) ? @"本批结果未能确认，已停止" : r10) success:0 uncertain:r11];

label_0x26a410: ;

label_0x26a414: ;
    return *(arg0 + 0x28);

label_0x26a42c: ;
    *(*(arg0 + 0x28) + 0x20) = (v9 + v8);
    if (!v0) goto label_0x26a490;
    r13 = [arg0[0x20] setCurrent:0];
    r14 = [arg0[0x20] failedIDs];
    r15 = [(id)r14 count];
    r16 = [NSString stringWithFormat:@"本批 %lu 项未能取消，已停止"];
    r17 = [(id)*(arg0 + 0x28) finish:r16 success:0 uncertain:0];
    goto label_0x26a50c;
    r18 = [r14[0x20] setCurrent:0];
    r19 = [(id)*(arg0 + 0x28) updateProgress];
    if ((v9 + v8) != ((r10 == 0) ? @"本批结果未能确认，已停止" : r10)) goto label_0x26a514;
    r20 = [(id)*(arg0 + 0x28) kind];
    r21 = [@[@"推荐", @"收藏", @"喜欢"] objectAtIndexedSubscript:r20];
    r22 = [(id)*(arg0 + 0x28) hasUnavailableItems];
    r23 = [NSString stringWithFormat:@"已取消%@ %lu 项%@"];
    r24 = [(id)*(arg0 + 0x28) finish:r23 success:1 uncertain:0];

label_0x26a50c: ;
    goto label_0x26a410;
    r25 = [(id)*(arg0 + 0x28) setReceipt:0];
    r26 = DY_SDK_CALL(CACurrentMediaTime, r25, 0);
    r27 = [(id)*(arg0 + 0x28) slowed];
    r28 = [(id)*(arg0 + 0x28) setNextStepAt:0];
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
    if ((*arg0) != arg1) goto label_0x26a5a4;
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
    if ((v0[0x20] + 1) ls 0x9c4) goto label_0x26a5f4;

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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x48);
}

// [0x26a6c8..0x26a6dc]
DYVal hook_or_fn_0x26a6c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return objc_msgSend(v8, arg1, __global_block_0x26a884, arg3);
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
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x26a808;
    r9 = [(id)r6 count];
    if (!r9) goto label_0x26a808;
    r10 = [(id)*(arg0 + 0x40) setHasUnavailableItems:1];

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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 8, arg3);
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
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
    r1 = [(id)*(arg0 + 0x48) current];
    if (!r1) goto label_0x26ab70;
    r2 = hook_or_fn_0x26a56c((*(arg0 + 0x48) + 8), v30, arg2, arg3);
    if (!r2) goto label_0x26ab70;
    if (arg0[0x20]) goto label_0x26aaf8;
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x26aaf8;
    r5 = [(id)*(arg0 + 0x48) setPauseReason:0];
    r6 = [(id)*(arg0 + 0x48) setReadRetryCount:0];
    r7 = [(id)*(arg0 + 0x48) collectionSelection];
    if (!r7) goto label_0x26a984;
    r8 = [(id)*(arg0 + 0x48) collectionScope];
    if (r8 != 1) goto label_0x26a984;
    r9 = [(id)*(arg0 + 0x48) classificationReady];
    if (!(r9 & 1)) goto label_0x26ad74;

label_0x26a984: ;
    r10 = [(id)*(arg0 + 0x48) snapshot];
    r11 = [(id)r10 count];
    r12 = [arg0[0x28] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r12) goto label_0x26aaf0;

label_0x26a9c4: ;

label_0x26a9c8: ;
    if ((*v8) == v9) goto label_0x26a9d8;
    r13 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x28]);
    r14 = hook_or_fn_0x190d78((*v8)[0], @"itemID");
    r15 = hook_or_fn_0x26a14c(r14, @"itemID");
    if (!r15) goto label_0x26aa3c;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel")) goto label_0x26aa3c;
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel"));
    if (!(r16 & 1)) goto label_0x26aa3c;
    r17 = [(id)*(arg0 + 0x48) classifiedIDs];
    r18 = [(id)r17 containsObject:r15];
    if (!r18) goto label_0x26aa54;
    goto label_0x26aa44;
    r19 = [(id)*(arg0 + 0x48) setHasUnavailableItems:1];
    if ((0 + 1) < r12) goto label_0x26a9c8;
    goto label_0x26aae4;

label_0x26aa54: ;
    r20 = [(id)*(arg0 + 0x48) seenIDs];
    r21 = [(id)r20 containsObject:r15];
    if ((r21 & 1)) goto label_0x26aa44;
    r22 = [(id)*(arg0 + 0x48) snapshot];
    r23 = [(id)r22 count];
    r24 = [(id)*(arg0 + 0x48) readLimit];
    if (r23 >= r24) goto label_0x26ab84;
    r25 = [(id)*(arg0 + 0x48) seenIDs];
    r26 = [(id)r25 addObject:r15];
    r27 = [(id)*(arg0 + 0x48) snapshot];
    r28 = [(id)r27 addObject:(*v8)[0]];
    goto label_0x26aa44;
    r29 = [(id)r27 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r29) goto label_0x26a9c4;

label_0x26aaf0: ;
    goto label_0x26ab90;

label_0x26aaf8: ;
    r30 = [(id)*(arg0 + 0x48) readRetryCount];
    r31 = [(id)*(arg0 + 0x48) setReadRetryCount:(((r30 + 1) >= 3) ? 3 : (r30 + 1))];
    r32 = DY_SDK_CALL(CACurrentMediaTime, r31, (((r30 + 1) >= 3) ? 3 : (r30 + 1)));
    r33 = [(id)*(arg0 + 0x48) readRetryCount];
    r34 = [(id)*(arg0 + 0x48) setNextStepAt:(((r30 + 1) >= 3) ? 3 : (r30 + 1))];
    r35 = hook_or_fn_0x26af50(r34, (((r30 + 1) >= 3) ? 3 : (r30 + 1)));
    r36 = [(id)*(arg0 + 0x48) setPauseReason:((r35 != 0) ? @"检测到抖音验证，读取已暂停；完成验证后可继续" : @"列表读取请求未成功，尚未执行取消；请检查网络后重试")];
    r37 = [(id)*(arg0 + 0x48) setSlowed:1];
    r38 = [(id)*(arg0 + 0x48) updateProgress];
    if ((*stack_chk_guard) != @"列表读取请求未成功，尚未执行取消；请检查网络后重试") goto label_0x26aef0;
    return *(arg0 + 0x48);
    r39 = [(id)*(arg0 + 0x48) folderReader];
    if (!r39) goto label_0x26abc0;
    goto label_0x26abe4;

label_0x26abc0: ;
    r40 = [(id)*(arg0 + 0x48) dataController];
    r41 = hook_or_fn_0x271b04(r40);
    r42 = [NSNumber class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r42);
    if (!(r43 & 1)) goto label_0x26ac24;
    r44 = [(id)r41 boolValue];
    r45 = [(id)*(arg0 + 0x48) folderReader];
    if (!r45) goto label_0x26ac54;
    goto label_0x26ac68;

label_0x26ac24: ;
    r46 = [(id)*(arg0 + 0x48) snapshot];
    r47 = [(id)r46 count];
    *(*(arg0 + 0x48) + 0x18) = r47;
    r48 = [(id)*(arg0 + 0x48) setPauseReason:@"分页状态暂不可用，已保留读取结果"];
    r49 = [(id)*(arg0 + 0x48) updateProgress];
    goto label_0x26ad6c;

label_0x26ac54: ;
    r50 = [(id)*(arg0 + 0x48) cursor];
    r51 = [(id)r50 length];
    if (!r51) goto label_0x26ac98;
    r52 = [(id)*(arg0 + 0x48) seenCursors];
    r53 = [(id)r52 containsObject:r50];
    goto label_0x26ac9c;

label_0x26ac98: ;
    r54 = [(id)r50 length];
    if (!r54) goto label_0x26acc0;
    r55 = [(id)*(arg0 + 0x48) seenCursors];
    r56 = [(id)r55 addObject:r50];
    r57 = [(id)*(arg0 + 0x48) collectionSelection];
    if (!r57) goto label_0x26ad00;
    r58 = [(id)*(arg0 + 0x48) folderReader];
    if (r58) goto label_0x26acec;
    r59 = [(id)*(arg0 + 0x48) collectionScope];
    if (r59 != 1) goto label_0x26ad00;

label_0x26acec: ;
    r60 = [r46[0x28] count];
    if (!r60) goto label_0x26ad00;
    *(*(arg0 + 0x48) + 0x30) = 0;

label_0x26ad00: ;
    r61 = [(id)*(arg0 + 0x48) snapshot];
    r62 = [(id)r61 count];
    r63 = [(id)*(arg0 + 0x48) readLimit];
    if ((r63 + -30001) < -30000) goto label_0x26ad48;
    if ((r63 + -30001) ls -30000) goto label_0x26ada0;
    r64 = [(id)*(arg0 + 0x48) updateProgress];
    r65 = [(id)*(arg0 + 0x48) setPauseReason:@"本页未返回新的分页位置，已保留读取结果"];
    r66 = [(id)*(arg0 + 0x48) setSlowed:1];
    r67 = [(id)*(arg0 + 0x48) updateProgress];
    goto label_0x26ab70;

label_0x26ad74: ;
    r68 = [(id)*(arg0 + 0x48) readClassificationItems:v2 disabled:v8[0x8][0x28] more:v8[0x8][0x8][0x28] cursor:v9[0x8][0x28]];
    goto label_0x26ab70;

label_0x26ada0: ;
    r69 = hook_or_fn_0x26a5a8((*(arg0 + 0x48) + 8), (((v8 + v1) >= v0) ? 0 : r44), 0);
    r70 = [(id)*(arg0 + 0x48) updateProgress];
    if ((r69 - 1) hi 4) goto label_0x26ae30;
    return ((0x26ad50 + (0x5c22d2[(r69 - 1)] << 2)))(r70, (((v8 + v1) >= v0) ? 0 : r44), 0);
    r71 = [(id)*(arg0 + 0x48) collectionSelection];
    if (!r71) goto label_0x26ae14;
    r72 = [(id)*(arg0 + 0x48) snapshot];
    r73 = [(id)r72 count];
    r74 = [(id)*(arg0 + 0x48) readLimit];
    if (r73 >= r74) goto label_0x26ae88;

label_0x26ae14: ;
    r75 = [(id)*(arg0 + 0x48) completeReadScope];
    goto label_0x26ad68;
    r76 = [(id)*(arg0 + 0x48) stop:@"已到本次读取上限，尚未执行取消，请减少读取数量"];
    goto label_0x26ad68;
    r77 = [(id)*(arg0 + 0x48) setNextFirst:0];
    r78 = [(id)*(arg0 + 0x48) setReadCheckpoint:0];
    r79 = DY_SDK_CALL(CACurrentMediaTime, r78, 0);
    r80 = [(id)*(arg0 + 0x48) slowed];
    r81 = [(id)*(arg0 + 0x48) setNextStepAt:0];
    goto label_0x26ad68;

label_0x26ae88: ;
    if (!(v8 & 1)) goto label_0x26ae98;
    goto label_0x26aee0;

label_0x26ae98: ;
    r82 = [(id)*(arg0 + 0x48) folderReader];
    if (!r82) goto label_0x26ae10;
    r83 = [(id)*(arg0 + 0x48) folderIndex];
    r84 = [(id)*(arg0 + 0x48) folders];
    r85 = [(id)r84 count];
    if ((r83 + 1) >= r85) goto label_0x26ae14;

label_0x26aee0: ;
    r86 = [(id)*(arg0 + 0x48) setPauseReason:@"已达单次读取上限，尚未清理；可在进度中确认仅清理已读范围"];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 8, arg3);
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
    if (!DY_SDK_CALL(NSClassFromString, @"BDTuringVerifyView")) goto label_0x26b174;
    r1 = [NSMutableArray new];
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 connectedScenes];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (!r4) goto label_0x26b098;

label_0x26afd4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x26afe4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x26afe4: ;
    r6 = [UIWindowScene class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x26b080;
    r8 = [v8[0] activationState];
    if (r8 == 2) goto label_0x26b080;
    r9 = [v8[0] windows];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r10) goto label_0x26b078;

label_0x26b034: ;
    if ((*v8) == (*v8)) goto label_0x26b044;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [(*v8)[0] isHidden];
    if ((r12 & 1)) goto label_0x26b064;
    r13 = [(*v8)[0] alpha];
    if (d0 <= d8) goto label_0x26b064;
    r14 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r10) goto label_0x26b038;
    r15 = [(id)r9 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r15) goto label_0x26b034;
    if ((0 + 1) < r4) goto label_0x26afd8;
    r16 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (r16) goto label_0x26afd4;

label_0x26b098: ;
    r17 = [(id)r1 count];
    if (!r17) goto label_0x26b168;
    if (!-1500) goto label_0x26b168;
    r18 = [(id)r1 lastObject];
    r19 = [(id)r1 removeLastObject];
    r20 = [(id)r18 isHidden];
    if ((r20 & 1)) goto label_0x26b160;
    r21 = [(id)r18 alpha];
    if (d0 > 0.01) goto label_0x26b160;
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, DY_SDK_CALL(NSClassFromString, @"BDTuringVerifyView"));
    if (!(r22 & 1)) goto label_0x26b144;
    r23 = [(id)r18 window];
    if (!r23) goto label_0x26b11c;
    r24 = [(id)r18 bounds];
    r25 = DY_SDK_CALL(CGRectIsEmpty, r24, DY_SDK_CALL(NSClassFromString, @"BDTuringVerifyView"));
    if (!r25) goto label_0x26b124;
    goto label_0x26b144;
    r26 = hook_or_fn_0x190d78(r18, @"isShow");
    r27 = [(id)r26 boolValue];
    if (r27) goto label_0x26b18c;

label_0x26b144: ;
    r28 = [(id)r18 subviews];
    r29 = [(id)r1 addObjectsFromArray:r28];

label_0x26b160: ;
    goto label_0x26b0b0;

label_0x26b168: ;
    goto label_0x26b178;

label_0x26b174: ;
    if ((*stack_chk_guard) != v8) goto label_0x26b198;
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
    r1 = [arg0[0x20] resumeReading];

label_0x26b1d0: ;
    return arg1;
}

// [0x26b1dc..0x26b240]
DYVal hook_or_fn_0x26b1dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = [(id)*(arg0 + 0x30) dismissViewControllerAnimated:1 completion:&local_0x8];
    return *(arg0 + 0x30);
}

// [0x26b240..0x26b288]
DYVal hook_or_fn_0x26b240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (arg0[0x20][0x38] != 1) goto label_0x26b27c;
    if (arg0[0x20][0x8] != arg0[0x28]) goto label_0x26b27c;
    r1 = [arg0[0x20] stop:@"已停止后续清理"];

label_0x26b27c: ;
    return arg1;
}

// [0x26b288..0x26b350] // Refs: NSString
DYVal hook_or_fn_0x26b288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v20;
    r1 = [(id)arg0 snapshot];
    r2 = [(id)r1 count];
    r3 = [arg0[0x28] kind];
    r4 = [@[@"推荐", @"收藏", @"喜欢"] objectAtIndexedSubscript:r3];
    r5 = [NSString stringWithFormat:@"后续列表尚未读取。本次仅取消已读取的 %lu 项%@，其余作品保留。"];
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
    return [(id)v0 beginRemoval];
}

// [0x26b38c..0x26b398]
DYVal hook_or_fn_0x26b38c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 stop:arg2];
}

// [0x26b398..0x26b3f4]
DYVal hook_or_fn_0x26b398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x269a40(arg0, r1, 118, 2);
    if (!r2) goto label_0x26b3cc;
    r3 = objc_msgSend(arg0, r1, 118);
    return arg0;
    if (r1 != 1) goto label_0x26b3f0;
    r4 = DY_SDK_CALL(objc_begin_catch, arg0, r1, 118, 2);
    r5 = DY_SDK_CALL(objc_end_catch, r4, r1, 118, 2);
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
    r2 = [(id)v22 isEqualToString:r1];
    if (!r2) goto label_0x26b5cc;
    r3 = hook_or_fn_0x269374(*(arg0 + 0x38), v22, 0, arg3);
    if (!r3) goto label_0x26b5cc;
    r4 = hook_or_fn_0x269e30(*(arg0 + 0x38), v22, 0, arg3);
    if (!(r4 & 1)) goto label_0x26b5cc;
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 applicationState];
    if (r6) goto label_0x26b5d0;
    r7 = hook_or_fn_0x269500(*(arg0 + 0x38), @"AWEUserHomeViewControllerV2", 0, arg3);
    r8 = hook_or_fn_0x26b398(*(arg0 + 0x38), ((r7 != 0) ? @"refreshData" : @"refreshUserData"), 0, arg3);
    r9 = DY_SDK_CALL(NSSelectorFromString, @"tabVCForType:", ((r7 != 0) ? @"refreshData" : @"refreshUserData"), 0, arg3);
    r10 = [NSMutableArray array];
    r11 = hook_or_fn_0x269500(v21, @"AWEProfileMergedTabContainerViewController", 0, arg3);
    if (!r11) goto label_0x26b540;
    r12 = hook_or_fn_0x2692b4(v21, @"AWEProfileMergedTabContainerViewController", 0, arg3);
    if (r12 != *(arg0 + 0x38)) goto label_0x26b540;
    r13 = [(id)r10 addObject:v21];
    r14 = hook_or_fn_0x269a40(*(arg0 + 0x38), r9, 64, 3);
    if (!r14) goto label_0x26b6b4;
    r15 = [(id)*(arg0 + 0x38) methodSignatureForSelector:r9];
    if (!r15) goto label_0x26b6b0;
    r16 = [(id)r15 getArgumentTypeAtIndex:2];
    if ((*r16) != 0x71) goto label_0x26b6b0;
    if (!arg0[0x48]) goto label_0x26b5fc;
    r17 = [NSNumber numberWithLongLong:0x5cbc40[arg0[0x48]]];
    r18 = [NSArray arrayWithObjects:(v29 - 0x68) count:1];
    goto label_0x26b604;

label_0x26b5e4: ;
    if ((*stack_chk_guard) != v8) goto label_0x26b98c;
    return v0;

label_0x26b5fc: ;
    r19 = [@[0x801810, @(9007199261256542)] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe8) count:16];
    if (!r19) goto label_0x26b6a8;

label_0x26b620: ;

label_0x26b624: ;
    if ((*v8) == (*v8)) goto label_0x26b634;
    r20 = DY_SDK_CALL(objc_enumerationMutation, @[0x801810, @(9007199261256542)]);

label_0x26b634: ;
    r21 = [v8[0] longLongValue];
    r22 = objc_msgSend(*(arg0 + 0x38), r9, r21);
    r23 = [UIViewController class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, r21);
    if (!(r24 & 1)) goto label_0x26b674;
    r25 = [(id)r10 addObject:r22];
    if ((0 + 1) < r19) goto label_0x26b624;
    goto label_0x26b698;
    if (r23 != 1) goto label_0x26b990;
    r26 = DY_SDK_CALL(objc_begin_catch, r22, r23, r22);
    r27 = DY_SDK_CALL(objc_end_catch, r26, r23, r22);
    goto label_0x26b678;
    r28 = [@[0x801810, @(9007199261256542)] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe8) count:16];
    if (r28) goto label_0x26b620;

label_0x26b6b4: ;
    r29 = [NSHashTable hashTableWithOptions:512];
    r30 = [@[@"AWEFamiliarRecommendWorkViewController", @"AWEFavoriteViewController", @"AWELikeWorkViewController"] objectAtIndexedSubscript:arg0[0x48]];
    r31 = [(id)r10 count];
    if (0 >= r31) goto label_0x26b97c;
    if (0 >= 32) goto label_0x26b97c;
    r32 = [(id)r10 objectAtIndexedSubscript:0];
    r33 = [(id)r29 containsObject:r32];
    if ((r33 & 1)) goto label_0x26b968;
    r34 = [(id)r29 addObject:r32];
    r35 = hook_or_fn_0x269500(r32, r30, r32);
    if ((@"recommendVC" & 1)) goto label_0x26b798;
    r36 = hook_or_fn_0x269500(r32, @"AWELikeWorkViewControllerV2", r32);

label_0x26b798: ;
    r37 = [(id)r32 isViewLoaded];
    if (w8 != 1) goto label_0x26b7b8;
    r38 = hook_or_fn_0x26b398(r32, ((arg0[0x48] == 0) ? @"refreshDataIfNeed" : @"refreshData"));

label_0x26b7b8: ;
    r39 = hook_or_fn_0x269500(r32, @"AWEProfileMergedTabContainerViewController");
    if (!r39) goto label_0x26b898;
    r40 = hook_or_fn_0x269800(r32, @"AWEProfileMergedTabContainerViewController");
    r41 = [(id)r40 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (!r41) goto label_0x26b894;

label_0x26b7f8: ;
    if ((*v8) == (*v8)) goto label_0x26b808;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x26b808: ;
    r43 = hook_or_fn_0x2698fc(&local_0x90, v8[0]);
    r44 = hook_or_fn_0x2698b4(&local_0x90, v8[0]);
    if (r44 != arg0[0x48]) goto label_0x26b87c;
    r45 = hook_or_fn_0x190d78(v8[0], @"provider");
    r46 = hook_or_fn_0x190d78(r45, ((arg0[0x48] == 2) ? @"likeVC" : @"recommendVC"));
    r47 = [UIViewController class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, r46, r47);
    if (!(r48 & 1)) goto label_0x26b878;
    r49 = [(id)r10 count];
    if (r49 hi 31) goto label_0x26b878;
    r50 = [(id)r10 addObject:r46];
    if ((0 + 1) < r41) goto label_0x26b7fc;
    r51 = [(id)r40 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1b8 count:16];
    if (r51) goto label_0x26b7f8;

label_0x26b898: ;
    r52 = hook_or_fn_0x269500(r32, @"AWEProfileTabContainerViewController");
    if (!r52) goto label_0x26b8f0;
    r53 = hook_or_fn_0x190d78(r32, @"baseVC");
    r54 = [UIViewController class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r53, r54);
    if (!(r55 & 1)) goto label_0x26b8ec;
    r56 = [(id)r10 count];
    if (r56 hi 31) goto label_0x26b8ec;
    r57 = [(id)r10 addObject:r53];
    r58 = [(id)r32 childViewControllers];
    r59 = [(id)r58 countByEnumeratingWithState:&local_0x50 objects:&local_0x138 count:16];
    if (!r59) goto label_0x26b964;

label_0x26b920: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x26b930;
    r60 = DY_SDK_CALL(objc_enumerationMutation, r58);

label_0x26b930: ;
    r61 = [(id)r10 count];
    if (r61 hi 31) goto label_0x26b948;
    r62 = [(id)r10 addObject:v8[0]];
    if ((0 + 1) < r59) goto label_0x26b924;
    r63 = [(id)r58 countByEnumeratingWithState:&local_0x50 objects:&local_0x138 count:16];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), arg2, arg3);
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
    r1 = [(id)*(arg0 + 0x28) toastToken];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
    if (!r2) goto label_0x26ba38;
    r3 = [(id)*(arg0 + 0x28) stop:@"已停止后续清理"];

label_0x26ba38: ;
    return *(arg0 + 0x28);
}

// [0x26ba44..0x26ba4c]
DYVal hook_or_fn_0x26ba44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] settingsChanged];
}

// [0x26ba98..0x26bb24] // GlobalBlock struct @ 0x744c00 | Keys: DYInsSparkPreferencesChangedNotification | Refs: DY778ListClearJob, NSNotificationCenter
DYVal __global_block_invoke_0x26ba98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [DY778ListClearJob new];
    g_data_0x88e5a8 = r1;
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 addObserver:g_data_0x88e5a8 selector:@selector(settingsChanged) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [(id)r4 addObserver:g_data_0x88e5a8 selector:@selector(background) name:(*UIApplicationDidEnterBackgroundNotification) object:0];
    return r4;
}

#pragma mark - @implementation DY778ListClearJob

@implementation DY778ListClearJob

// [0x2644f0..0x2644f8]
- (BOOL)active {
    return self->_active;
}

// [0x2644f8..0x264504]
- (void)background {
    [self stop:@"已切到后台，清理已停止"];
    return;
}

// [0x264504..0x264568]
- (void)settingsChanged {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x264544;
    r2 = hook_or_fn_0x190cc4(@"listClear.enabled");
    if ((r2 & 1)) goto label_0x264560;
    [self stop:@"功能已关闭，清理已停止"];
    return;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, @"功能已关闭，清理已停止");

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
    r2 = [self account];
    r3 = hook_or_fn_0x191df0(r2, v30);
    r4 = [(id)r2 isEqualToString:r3];
    if (!r4) goto label_0x264664;
    r5 = [self user];
    r6 = hook_or_fn_0x190d78(r5, @"userID", r3);
    r7 = hook_or_fn_0x191d50(r6, @"userID", r3);
    r8 = [self account];
    r9 = [(id)r7 isEqualToString:r8];
    if (!(r9 & 1)) goto label_0x26466c;
    r10 = UIApplication.sharedApplication;
    r11 = [(id)r10 applicationState];
    if (r11 != 2) goto label_0x264684;
    r12 = [self background];
    goto label_0x264678;
    return 0;

label_0x264658: ;
    goto label_0x264674;

label_0x26466c: ;
    r13 = [self stop:@"账号已变化，清理已停止"];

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
    [self updateProgressBeginning:0];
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
    r1 = [self toastToken];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x264aac;
    r3 = [self kind];
    r4 = [@[@"推荐", @"收藏", @"喜欢"] objectAtIndexedSubscript:r3];
    if (!(self[0x3a] & 1)) goto label_0x264710;
    goto label_0x264720;

label_0x264710: ;

label_0x264720: ;
    r5 = [(id)v0 stringWithFormat:v2];
    r6 = [self verificationVisible];
    if (!r6) goto label_0x264760;
    r7 = [NSString stringWithFormat:@"请完成抖音验证 · 已读取 %lu 项，进度保留"];
    goto label_0x2647b4;

label_0x264760: ;
    r8 = [self pauseReason];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x2647bc;
    r10 = [self pauseReason];
    r11 = [NSString stringWithFormat:@"%@\n长按原列表或到列表清理设置查看"];

label_0x2647bc: ;
    r12 = [self collectionSelection];
    if (!r12) goto label_0x2648a8;
    r13 = [self folder];
    if (!r13) goto label_0x2648a4;
    if ((self[0x3a] & 1)) goto label_0x2648a4;
    r14 = [self pauseReason];
    r15 = [(id)r14 length];
    if (r15) goto label_0x2648a0;
    r16 = [self verificationVisible];
    if ((r16 & 1)) goto label_0x2648a8;
    r17 = [self folderIndex];
    r18 = [self folders];
    r19 = [(id)r18 count];
    r20 = [self folder];
    r21 = hook_or_fn_0x190d78(r20, @"favoriteFolderName");
    r22 = [NSString stringWithFormat:@"读取收藏夹 %lu/%lu · %@\n已读取 %lu 项作品"];

label_0x2648a8: ;
    r23 = [self collectionSelection];
    if (!r23) goto label_0x2649f4;
    r24 = [self collectionScope];
    if (r24 != 1) goto label_0x2649f4;
    if ((self[0x3a] & 1)) goto label_0x2649f4;
    r25 = [self pauseReason];
    r26 = [(id)r25 length];
    if (r26) goto label_0x2649f0;
    r27 = [self verificationVisible];
    if ((r27 & 1)) goto label_0x2649f4;
    r28 = [self classificationReady];
    if (!r28) goto label_0x264944;
    r29 = [self snapshot];
    r30 = [(id)r29 count];
    r31 = [NSString stringWithFormat:@"筛选未分类收藏中 · %lu 项"];
    goto label_0x2649d0;

label_0x264944: ;
    r32 = [self folderIndex];
    r33 = [self folders];
    r34 = [(id)r33 count];
    r35 = [self folder];
    r36 = hook_or_fn_0x190d78(r35, @"favoriteFolderName");
    r37 = [self classifiedIDs];
    r38 = [(id)r37 count];
    r39 = [(id)r31 stringWithFormat:@"核对分类归属 %lu/%lu · %@\n已核对 %lu 项，尚未执行清理"];
    if ((r28 & 1)) goto label_0x2649e8;
    r40 = [self setProgressMessage:r39];
    r41 = NSNotificationCenter.defaultCenter;
    r42 = [(id)r41 postNotificationName:@"DY778ListClearChanged" object:self];
    r43 = [self toastToken];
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
    r1 = [self receipt];
    r2 = [(id)r1 submitted];

label_0x264b1c: ;
    r3 = [self toastToken];
    *(self + 0x38) = 0;
    *(self + 0x8) = (self[0x8] + 1);
    r4 = hook_or_fn_0x271c64(self);
    r5 = [self folderRequest];
    r6 = [(id)r5 cancel];
    r7 = [self setFolderRequest:0];
    r8 = [self setFolderReader:0];
    r9 = [self setFolder:0];
    r10 = [self setFolders:0];
    r11 = [self setReadModelsCheckpoint:0];
    r12 = [self setClassifiedIDs:0];
    r13 = [self monitor];
    r14 = [(id)r13 invalidate];
    r15 = [self setMonitor:0];
    r16 = [self receipt];
    r17 = [(id)r16 task];
    r18 = DY_SDK_CALL(NSSelectorFromString, @"cancel", 0);
    r19 = hook_or_fn_0x269a40(r17, r18, 118, 2);
    if (!r19) goto label_0x264c04;
    r20 = hook_or_fn_0x26b398(r17, @"cancel", 118, 2);
    r21 = DY_SDK_CALL(NSSelectorFromString, @"cancelCurrentRequest", @"cancel", 118, 2);
    r22 = [self dataController];
    r23 = hook_or_fn_0x269a40(r22, r21, 66, 2);
    if (!r23) goto label_0x264c58;
    r24 = [self dataController];
    r25 = objc_msgSend(r24, r21, 66);

label_0x264c58: ;
    r26 = [self receipt];
    r27 = [(id)r26 setCurrent:0];
    r28 = [self setReceipt:0];
    r29 = [self setDataController:0];
    r30 = [self setPauseReason:0];
    r31 = [self setReadCheckpoint:0];
    r32 = [self setVerificationVisible:0];
    r33 = [self setSnapshot:0];
    r34 = [self setSeenIDs:0];
    r35 = [self setSeenCursors:0];
    if (!success) goto label_0x264cc4;
    goto label_0x264d08;

label_0x264cc4: ;
    r36 = [NSString stringWithFormat:@"%@\n已确认取消 %lu 项%@"];
    r37 = [self setProgressMessage:r36];
    r38 = NSNotificationCenter.defaultCenter;
    r39 = [(id)r38 postNotificationName:@"DY778ListClearChanged" object:self];
    r40 = hook_or_fn_0x192d90(@"listClear", r3, r36, success);
    r41 = [self setToastToken:0];
    r42 = [self setUser:0];
    if (!1) goto label_0x264e30;
    r43 = [self account];
    r44 = [self kind];
    *(v29 - 0x58) = /* weak */ self;
    r45 = [self owner];
    *(v29 - 0x60) = /* weak */ r45;
    r46 = [self mergedContainer];
    r47 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x20, 0, success);
    return;
    goto label_0x264e54;
    r48 = __Unwind_Resume((v29 - 0x60), &local_0x20, 0, success);
    if (&local_0x20 != 1) goto label_0x264e58;
    r49 = DY_SDK_CALL(objc_begin_catch, r48, &local_0x20, 0, success);
    r50 = DY_SDK_CALL(objc_end_catch, r49, &local_0x20, 0, success);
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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x264ee8;
    if (self[0x3a] != 1) goto label_0x264f14;
    if (self[0x39] != 1) goto label_0x264f14;
    r2 = [self receipt];
    r3 = [(id)r2 submitted];
    if (!r3) goto label_0x264f48;
    r4 = [self receipt];
    r5 = [(id)r4 received];
    goto label_0x264f20;
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, stop);
    goto label_0x264f38;

label_0x264f14: ;
    r7 = [self finish:stop success:0 uncertain:0];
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
    r1 = [self current];
    if (!r1) goto label_0x2650d8;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    r4 = hook_or_fn_0x26af50(r2, v30);
    if ((r4 & 1)) goto label_0x264ffc;
    if (r3) goto label_0x264ffc;
    r5 = [self verificationVisible];
    if (!r5) goto label_0x264fd4;
    r6 = [self setVerificationVisible:0];
    r7 = DY_SDK_CALL(CACurrentMediaTime, r6, v30, 0);
    r8 = [self setNextStepAt:0];
    r9 = DY_SDK_CALL(CACurrentMediaTime, r8, v30, 0);
    r10 = [self setTimeoutAt:0];
    r11 = [self updateProgress];
    if (self[0x39] != 1) goto label_0x265070;
    r12 = [self pauseReason];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x265038;
    goto label_0x265070;

label_0x264ffc: ;
    if (!r12) goto label_0x265008;
    r14 = [self setSlowed:1];
    r15 = [self setVerificationVisible:r12];
    r16 = DY_SDK_CALL(CACurrentMediaTime, r15, r12);
    r17 = [self setTimeoutAt:r12];
    [self updateProgress];
    return;

label_0x265038: ;
    r18 = DY_SDK_CALL(CACurrentMediaTime);
    r19 = [self timeoutAt];
    if (d8 < d9) goto label_0x265070;
    r20 = [self setPauseReason:((self[0x3a] != 0) ? @"本批结果尚未返回，等待官方回执；不会重复提交" : @"本页尚未返回，进度已保留；完成验证后等待返回")];
    r21 = [self updateProgress];

label_0x265070: ;
    r22 = [self pauseReason];
    r23 = [(id)r22 length];
    r24 = DY_SDK_CALL(CACurrentMediaTime, r23);
    r25 = [self nextStepAt];
    if (self[0x38] != 1) goto label_0x2650d8;
    if ((self[0x39] & 1)) goto label_0x2650d8;
    if (r23) goto label_0x2650d8;
    if (d8 < d9) goto label_0x2650d8;
    if (self[0x3a] != 1) goto label_0x2650e0;
    [self removeNextBatch];
    return;

label_0x2650d8: ;
    return;

label_0x2650e0: ;
    r26 = [self nextFirst];
    [self readPage:r26];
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
    r1 = [self current];
    if (!r1) goto label_0x2654b4;
    r2 = [self pauseReason];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x265144;
    if (self[0x3a] != 1) goto label_0x265164;
    if ((*stack_chk_guard) != self[0x3a]) goto label_0x2654f4;
    return;

label_0x265164: ;
    if ((self[0x39] & 1)) goto label_0x2654b4;
    r4 = hook_or_fn_0x26af50(r2);
    if (!r4) goto label_0x26519c;
    if ((*stack_chk_guard) != v8) goto label_0x2654f4;
    hook_or_fn_0x192488(@"请先完成抖音验证，再继续读取", v30);
    return;

label_0x26519c: ;
    r5 = [self folderReader];
    if (!r5) goto label_0x265338;
    r6 = [self folderRequest];
    r7 = [(id)r6 cancel];
    r8 = [self setFolderRequest:0];
    r9 = [self prepareFolderReader];
    if (!r9) goto label_0x2654b4;
    r10 = [self folderReader];
    r11 = [self readCheckpoint];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r12) goto label_0x265278;

label_0x265218: ;
    if ((*v8) == (*v8)) goto label_0x265228;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [self readCheckpoint];
    r15 = [(id)r14 objectForKeyedSubscript:(*v8)[0]];
    r16 = hook_or_fn_0x190f6c(r10, (*v8)[0], r15);
    if (!(r16 & 1)) goto label_0x265388;
    if ((0 + 1) < r12) goto label_0x26521c;
    r17 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r17) goto label_0x265218;
    r18 = [self readModelsCheckpoint];
    r19 = [(id)r18 mutableCopy];
    if (r19) goto label_0x2652a4;
    r20 = [NSMutableArray new];

label_0x2652a4: ;
    r21 = hook_or_fn_0x190f6c(r10, @"dataSource", r20);
    if (!(r19 == 0)) goto label_0x2652c8;
    if (!(r21 & 1)) goto label_0x2654c4;
    r22 = [self folderReader];
    if (!(r22 == 0)) goto label_0x2652fc;
    r23 = [self setDataController:r10];

label_0x2652fc: ;
    r24 = DY_SDK_CALL(CACurrentMediaTime);
    r25 = [self nextStepAt];
    r26 = [self setPauseReason:0];
    r27 = [self setSlowed:1];
    r28 = [self setNextStepAt:1];
    r29 = [self updateProgress];
    goto label_0x2654b0;

label_0x265338: ;
    r30 = [(id)v0 kind];
    r31 = [@[@"AWEFamiliarRecommendWorkDataController", @"AWEFavoriteAwemeDataController", @"AWEUserLikesDataManager"] objectAtIndex:r30];
    r32 = [self kind];
    if (!r32) goto label_0x26539c;
    r33 = [self kind];
    if (r33 != 1) goto label_0x26540c;
    if (!DY_SDK_CALL(NSClassFromString, r31)) goto label_0x2654ec;
    r34 = [[DY_SDK_CALL(NSClassFromString, r31) alloc] init];
    goto label_0x26544c;

label_0x265388: ;
    r35 = [self stop:@"分页位置无法恢复，请重新读取"];
    goto label_0x2654b0;

label_0x26539c: ;
    r36 = [self user];
    r37 = hook_or_fn_0x190d78(r36, @"secUserID");
    r38 = hook_or_fn_0x191d50(r37, @"secUserID");
    r39 = [(id)r38 length];
    if (!r39) goto label_0x265490;
    r40 = DY_SDK_CALL(NSSelectorFromString, @"initWithSecUserID:", @"secUserID");
    r41 = [(id)r34 instancesRespondToSelector:r40];
    if (!r41) goto label_0x265490;
    r42 = [[(id)r34 alloc] initWithSecUserID:r38];
    goto label_0x265444;

label_0x26540c: ;
    if (!r34) goto label_0x26549c;
    r43 = DY_SDK_CALL(NSSelectorFromString, @"initWithUserID:");
    r44 = [(id)r34 instancesRespondToSelector:r43];
    if (!r44) goto label_0x26549c;
    r45 = [self account];
    r46 = [[(id)r34 alloc] initWithUserID:r45];
    if (!r46) goto label_0x2654a4;
    r47 = [self kind];
    if (r47 != 1) goto label_0x2654d4;
    r48 = [self user];
    r49 = hook_or_fn_0x190f6c(r46, @"user", r48);
    if ((r49 & 1)) goto label_0x2651f4;
    goto label_0x2654a4;
    goto label_0x2654a0;

label_0x2654a0: ;

label_0x2654a4: ;
    r50 = [self stop:@"列表无法重新初始化，请重新读取"];
    if ((*stack_chk_guard) != v8) goto label_0x2654f4;
    return;

label_0x2654c4: ;
    r51 = [self stop:@"列表状态无法恢复，请重新读取"];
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
    r53 = DY_SDK_CALL(objc_begin_catch);
    r54 = DY_SDK_CALL(objc_end_catch, r53);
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
    r1 = showTaskFrom.presentedViewController;
    if (r1) goto label_0x265894;
    r2 = [self pauseReason];
    if (r2) goto label_0x265584;
    r3 = [self kind];
    r4 = [@[@"推荐", @"收藏", @"喜欢"] objectAtIndexedSubscript:r3];
    r5 = [NSString stringWithFormat:@"%@清理进度"];
    r6 = [NSString stringWithFormat:@"%@\n已读取 %lu 项，已确认取消 %lu 项。\n可在抖音内切换页面；退到后台会停止。"];
    r7 = [UIAlertController alertControllerWithTitle:r5 message:r6 preferredStyle:1];
    *(v29 - 0x60) = /* weak */ r7;
    r8 = [self pauseReason];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x2656d0;
    if ((self[0x39] & 1)) goto label_0x2656d0;
    if ((self[0x3a] & 1)) goto label_0x2656d0;
    r10 = [self snapshot];
    r11 = [(id)r10 count];
    r12 = [self readLimit];
    if (r11 >= r12) goto label_0x2656d4;
    r13 = [UIAlertAction actionWithTitle:@"重试当前读取" style:0 handler:&local_0x90];
    r14 = [(id)r7 addAction:r13];

label_0x2656d4: ;
    r15 = [self pauseReason];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x2657c0;
    if ((self[0x39] & 1)) goto label_0x2657c0;
    if ((self[0x3a] & 1)) goto label_0x2657c0;
    r17 = [self snapshot];
    r18 = [(id)r17 count];
    if (!r18) goto label_0x2657bc;
    r19 = [self collectionSelection];
    if (!r19) goto label_0x265740;
    r20 = [self collectionScope];
    if (r20 != 1) goto label_0x265740;
    r21 = [self classificationReady];
    if ((r21 & 1)) goto label_0x265748;
    goto label_0x2657c4;

label_0x265748: ;
    r22 = [UIAlertAction actionWithTitle:@"仅清理已读取范围…" style:2 handler:&local_0x50];
    r23 = [(id)r7 addAction:r22];
    goto label_0x2657c4;

label_0x2657c4: ;
    r24 = [UIAlertAction actionWithTitle:@"停止本次任务" style:2 handler:&local_0x20];
    r25 = [(id)r7 addAction:r24];
    r26 = [UIAlertAction actionWithTitle:@"返回" style:1 handler:0];
    r27 = [(id)r7 addAction:r26];
    if (!r7) goto label_0x265854;
    r28 = [DAITheme applyAmberStyleToViewController:r7];

label_0x265854: ;
    r29 = [DAITheme monoAccentBg];
    r30 = [(id)r7 view];
    r31 = [(id)r30 setTintColor:r29];
    r32 = [showTaskFrom presentViewController:r7 animated:1 completion:0];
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
    r1 = [self folderReader];
    if (r1) goto label_0x2658f4;
    r2 = [self dataController];
    r3 = [self kind];
    r4 = hook_or_fn_0x190d78(r2, ((r3 == 1) ? @"cursor" : @"maxCursor"));
    if (r1) goto label_0x26592c;
    r5 = hook_or_fn_0x191d50(r4, ((r3 == 1) ? @"cursor" : @"maxCursor"));
    return ((r5 == 0) ? @"" : r5);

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
    r1 = [self current];
    if (!r1) goto label_0x265e84;
    r2 = [self setNextFirst:readPage];
    r3 = [self folderReader];
    if (!r3) goto label_0x2659bc;
    goto label_0x2659d0;

label_0x2659bc: ;
    r4 = [self dataController];
    r5 = hook_or_fn_0x190d78(r4, @"isRequestOnAir");
    r6 = [(id)r5 boolValue];
    if (!r6) goto label_0x265a14;
    r7 = [self setPauseReason:@"列表请求仍在进行，暂不重复提交；可稍后重试"];
    r8 = [self updateProgress];
    goto label_0x265e80;

label_0x265a14: ;
    r9 = [NSMutableDictionary new];
    r10 = [NSMutableArray arrayWithArray:@[@"cursor", @"maxCursor", @"minCursor", @"maxRequestCursor", @"minRequestCursor", @"initialMinRequestCursor", @"refreshHasMore", @"loadmoreHasMore", @"refreshHasPrevious", @"loadPreviousHasPrevious", @"hasMore"]];
    r11 = [self folderReader];
    if (!r11) goto label_0x265a64;
    goto label_0x265a80;
    r12 = [self kind];
    if (r12 != 1) goto label_0x265a80;
    r13 = [(id)r10 addObjectsFromArray:@[@"defaultFavoriteParams", @"classWord", @"enterFrom", @"pageSize"]];
    r14 = [(id)r10 countByEnumeratingWithState:&local_0x190 objects:(v29 - 0xf0) count:16];
    if (!r14) goto label_0x265b9c;

label_0x265ab8: ;

label_0x265abc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x265acc;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x265acc: ;
    r16 = [v8[0] isEqual:@"hasMore"];
    if (!r16) goto label_0x265af0;
    r17 = DY_SDK_CALL(NSSelectorFromString, @"setHasMore:", @"hasMore");
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r17, @"hasMore");
    if (!(r18 & 1)) goto label_0x265b3c;
    r19 = hook_or_fn_0x190d78(r4, v8[0], @"hasMore");
    r20 = [NSNumber class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20, @"hasMore");
    if ((r21 & 1)) goto label_0x265b30;
    r22 = [NSString class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r22, @"hasMore");
    if (!(r23 & 1)) goto label_0x265b48;
    r24 = [(id)r9 setObject:r19 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r14) goto label_0x265abc;
    goto label_0x265b88;

label_0x265b48: ;
    r25 = [v8[0] isEqual:@"defaultFavoriteParams"];
    if (!r25) goto label_0x265b38;
    r26 = [NSDictionary class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r26, @"defaultFavoriteParams");
    if (!(r27 & 1)) goto label_0x265b38;
    r28 = [(id)r19 copy];
    r29 = [(id)r9 setObject:r28 forKey:v8[0]];
    goto label_0x265b38;

label_0x265b88: ;
    r30 = [(id)r10 countByEnumeratingWithState:&local_0x190 objects:(v29 - 0xf0) count:16];
    if (r30) goto label_0x265ab8;
    r31 = [self setReadCheckpoint:r9];
    r32 = hook_or_fn_0x190d78(r4, @"dataSource", r9, (v29 - 0xf0));
    r33 = [NSArray class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r33, r9, (v29 - 0xf0));
    if (!(r34 & 1)) goto label_0x265bf0;
    r35 = [(id)r32 copy];
    goto label_0x265bf4;
    r36 = [self setReadModelsCheckpoint:NSArray0__struct];
    if (!(r34 & 1)) goto label_0x265c04;

label_0x265c04: ;
    r37 = hook_or_fn_0x26a1dc((self + 8));
    if (!r37) goto label_0x265e74;
    r38 = DY_SDK_CALL(NSSelectorFromString, ((readPage != 0) ? @"refreshWithCompletion:" : @"loadMoreWithCompletion:"));
    r39 = hook_or_fn_0x26a08c(r4, r38, 3);
    if (!(r39 & 1)) goto label_0x265e0c;
    r40 = DY_SDK_CALL(CACurrentMediaTime, r39, r38, 3);
    r41 = [self setRequestStartedAt:3];
    r42 = [self requestStartedAt];
    r43 = [self setTimeoutAt:3];
    *&local_0x188 = /* weak */ self;
    r44 = [self folderReader];
    if (!r44) goto label_0x265e20;
    r45 = [self account];
    r46 = [DY778ListNativeRequest account:r45 target:0 model:NSClassFromString(@"AWEFavoriteFileVideoResponseModel") invoke:&local_0x78 completion:&local_0x20];
    r47 = [self setFolderRequest:r46];
    goto label_0x265e34;

label_0x265e0c: ;
    r48 = [self stop:@"当前版本的列表读取接口不可用，尚未执行取消"];
    goto label_0x265e74;
    r49 = objc_msgSend(r4, r38, &local_0xa8);
    r50 = __Block_object_dispose(&local_0xf8, 8, &local_0xa8);
    r51 = __Block_object_dispose(&local_0x128, 8, &local_0xa8);
    r52 = __Block_object_dispose(&local_0x158, 8, &local_0xa8);
    if ((*stack_chk_guard) != &local_0xa8) goto label_0x265e98;
    return;

label_0x265e98: ;
    goto label_0x265eac;

label_0x265eac: ;
    if (v1 != 1) goto label_0x265edc;
    r53 = DY_SDK_CALL(objc_begin_catch, (&local_0x20 + 0x40));
    r54 = [self stop:@"列表读取未能完成，尚未执行任何取消"];
    r55 = DY_SDK_CALL(objc_end_catch, r53, @"列表读取未能完成，尚未执行任何取消");
    goto label_0x265e34;
    r56 = DY_SDK_CALL(objc_end_catch, r55, @"列表读取未能完成，尚未执行任何取消");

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
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, more, r1, readClassificationItems, disabled);
    if (!(r2 & 1)) goto label_0x266014;
    r3 = [NSMutableSet new];
    r4 = [readClassificationItems countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r4) goto label_0x266040;

label_0x265f9c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x265fac;
    r5 = DY_SDK_CALL(objc_enumerationMutation, readClassificationItems);

label_0x265fac: ;
    r6 = hook_or_fn_0x190d78(v8[0], @"itemID");
    r7 = hook_or_fn_0x26a14c(r6, @"itemID");
    if (!r7) goto label_0x26602c;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel")) goto label_0x26602c;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel"));
    if (!(r8 & 1)) goto label_0x26602c;
    r9 = [(id)r3 addObject:r7];
    if ((0 + 1) < r4) goto label_0x265fa0;
    r10 = [readClassificationItems countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r10) goto label_0x265f9c;
    goto label_0x266034;

label_0x266014: ;
    r11 = [@selector(iconOnlyMode) setPauseReason:@"分类分页状态暂不可用，未执行清理；请继续读取"];
    r12 = [@selector(iconOnlyMode) updateProgress];
    goto label_0x266164;

label_0x266034: ;
    goto label_0x266044;

label_0x266040: ;
    if (!@"itemID") goto label_0x266068;
    r13 = [NSArray class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, @"itemID", r13);

label_0x266068: ;
    r15 = [NSArray class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, @"itemID", r15);
    if (!(r16 & 1)) goto label_0x2660e8;
    r17 = [@"itemID" countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r17) goto label_0x2660e0;

label_0x266094: ;
    if ((*v8) == (*v8)) goto label_0x2660a4;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @"itemID");

label_0x2660a4: ;
    r19 = hook_or_fn_0x26a14c(v8[0]);
    if (!r19) goto label_0x266144;
    r20 = [(id)r3 addObject:r19];
    if ((0 + 1) < r17) goto label_0x266098;
    r21 = [@"itemID" countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r21) goto label_0x266094;

label_0x2660e8: ;
    if ((0 & 1)) goto label_0x26614c;
    r22 = [self classifiedIDs];
    r23 = [(id)r3 minusSet:r22];
    r24 = [self classifiedIDs];
    r25 = [(id)r24 count];
    r26 = [(id)r3 count];
    if ((r26 + r25) < 0x7531) goto label_0x266188;
    goto label_0x266154;

label_0x26614c: ;
    r27 = [self setPauseReason:@"部分作品的分类归属无法确认，未执行清理；请重试或选择明确的文件夹"];

label_0x266158: ;
    r28 = [self updateProgress];
    if ((*stack_chk_guard) != v8) goto label_0x2662dc;
    return;
    r29 = cursor.length;
    if (!r29) goto label_0x2661b4;
    r30 = [self seenCursors];
    r31 = [(id)r30 containsObject:cursor];
    goto label_0x2661b8;

label_0x2661b4: ;
    r32 = cursor.length;
    if (!r32) goto label_0x2661dc;
    r33 = [self seenCursors];
    r34 = [(id)r33 addObject:cursor];
    r35 = readClassificationItems.count;
    if (r35) goto label_0x2661ec;
    r36 = [@"itemID" count];
    if (!r36) goto label_0x2661f0;

label_0x2661ec: ;
    *(self + 0x30) = 0;
    r37 = [(id)r3 count];
    r38 = [(id)r7 boolValue];
    r39 = hook_or_fn_0x26a5a8((self + 8), r37, r38, 0);
    if ((r39 - 3) hi 1) goto label_0x266230;
    r40 = [self stop:@"分类核对未能完整完成，尚未执行清理"];
    goto label_0x266160;
    r41 = [self classifiedIDs];
    r42 = [(id)r41 unionSet:r3];
    if (r40 == 1) goto label_0x266274;
    if (r40 != 5) goto label_0x266280;
    r43 = [self setPauseReason:@"分类分页未正常推进，未执行清理；可继续读取"];
    r44 = [self setSlowed:1];
    goto label_0x266158;

label_0x266274: ;
    r45 = [self completeReadScope];
    goto label_0x266160;
    r46 = [self setNextFirst:0];
    r47 = [self setReadCheckpoint:0];
    r48 = DY_SDK_CALL(CACurrentMediaTime, r47, 0);
    r49 = [self slowed];
    r50 = [self setNextStepAt:0];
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
    r1 = [self setFolderReader:0];
    r2 = [self folder];
    if (!r2) goto label_0x2663dc;
    r3 = hook_or_fn_0x2718f0([DY_SDK_CALL(NSClassFromString, @"AWEFavoriteFileVideoDataController") alloc], @"initWithCollectsId:withCollectsName:", "@", "@@");
    if (!r3) goto label_0x2663e4;
    r4 = [self folder];
    r5 = hook_or_fn_0x190d78(r4, @"favoriteFolderID", "@", "@@");
    r6 = [self folder];
    r7 = hook_or_fn_0x190d78(r6, @"favoriteFolderName", "@", "@@");
    r8 = [[DY_SDK_CALL(NSClassFromString, @"AWEFavoriteFileVideoDataController") alloc] initWithCollectsId:r5 withCollectsName:r7];
    r9 = [self setFolderReader:r8];

label_0x2663bc: ;
    r10 = [self folderReader];
    if (!r10) goto label_0x2663f0;
    goto label_0x266400;

label_0x2663dc: ;
    goto label_0x266404;

label_0x2663e4: ;
    goto label_0x2663f8;

label_0x2663f0: ;
    r11 = [1 stop:@"收藏分类准备失败"];

label_0x266404: ;
    return 0;
    if (w1 != 1) goto label_0x266424;
    r12 = DY_SDK_CALL(objc_begin_catch, 0);
    r13 = DY_SDK_CALL(objc_end_catch, r12);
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
    r1 = [self collectionSelection];
    if (!r1) goto label_0x2664fc;
    r2 = [self folder];
    if (!r2) goto label_0x2664fc;
    r3 = [self folderIndex];
    r4 = [self folders];
    r5 = [(id)r4 count];
    if ((r3 + 1) >= r5) goto label_0x2664fc;
    r6 = [self folderIndex];
    r7 = [self setFolderIndex:(r6 + 1)];
    r8 = [self folders];
    r9 = [self folderIndex];
    r10 = [(id)r8 objectAtIndexedSubscript:r9];
    r11 = [self setFolder:r10];
    r12 = [self prepareFolderReader];
    if (!r12) goto label_0x2665fc;
    r13 = [self seenCursors];
    r14 = [(id)r13 removeAllObjects];
    goto label_0x2665c4;
    r15 = [self collectionSelection];
    if (!r15) goto label_0x266518;
    r16 = [self collectionScope];
    if (r16 != 1) goto label_0x266518;
    r17 = [self classificationReady];
    if (!(r17 & 1)) goto label_0x266588;

label_0x266518: ;
    r18 = [self snapshot];
    r19 = [(id)r18 count];
    if (!r19) goto label_0x26654c;
    [self beginRemoval];
    return;
    r20 = [self hasUnavailableItems];
    r21 = [self hasUnavailableItems];
    [self finish:((r20 != 0) ? @"部分作品无法读取，请手动核对" : @"当前没有可清理的作品") success:v3 uncertain:0];
    return;
    r22 = [self setClassificationReady:1];
    r23 = [self setFolder:0];
    r24 = [self setFolderReader:0];
    r25 = [self setFolderRequest:0];
    r26 = [self seenCursors];
    r27 = [(id)r26 removeAllObjects];
    *(self + 0x18) = 0;

label_0x2665c4: ;
    *(self + 0x30) = 0;
    r28 = [self setNextFirst:1];
    r29 = [self setReadCheckpoint:0];
    r30 = [self setReadModelsCheckpoint:0];
    r31 = DY_SDK_CALL(CACurrentMediaTime, r30, 0);
    r32 = [self setNextStepAt:0];
    [self updateProgress];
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
    r1 = [self current];
    if (!r1) goto label_0x266718;
    if ((self[0x39] & 1)) goto label_0x266718;
    if ((self[0x3a] & 1)) goto label_0x266718;
    r2 = [self snapshot];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x266718;
    r4 = [self collectionSelection];
    if (!r4) goto label_0x266668;
    r5 = [self collectionScope];
    if (r5 != 1) goto label_0x266668;
    r6 = [self classificationReady];
    if (!(r6 & 1)) goto label_0x266720;

label_0x266668: ;
    r7 = [self reverseOrder];
    if (!r7) goto label_0x2666c0;
    r8 = [self snapshot];
    r9 = [(id)r8 reverseObjectEnumerator];
    r10 = [(id)r9 allObjects];
    r11 = [(id)r10 mutableCopy];
    r12 = [self setSnapshot:r11];

label_0x2666c0: ;
    r13 = [self snapshot];
    r14 = [(id)r13 count];
    *(self + 0x18) = r14;
    *(self + 0x3a) = 1;
    r15 = [self setReadCheckpoint:0];
    r16 = [self setReadModelsCheckpoint:0];
    r17 = [self setPauseReason:0];
    r18 = DY_SDK_CALL(CACurrentMediaTime, r17, 0);
    r19 = [self setNextStepAt:0];

label_0x26670c: ;
    [self updateProgress];
    return;

label_0x266718: ;
    return;

label_0x266720: ;
    r20 = [self setPauseReason:@"分类归属尚未核对完成，不能开始清理"];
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
    r1 = [self current];
    if (!r1) goto label_0x2668c0;
    r2 = [self snapshot];
    r3 = [(id)r2 count];
    if (self[0x20] >= r3) goto label_0x266880;
    r4 = [self snapshot];
    r5 = [(id)r4 count];
    r6 = [self snapshot];
    r7 = [(id)r6 subarrayWithRange:self[0x20]];
    r8 = [NSMutableSet set];
    r9 = [NSMutableArray array];
    r10 = [(id)r7 count];
    if (0 >= r10) goto label_0x2668c8;
    r11 = [(id)r7 objectAtIndexedSubscript:0];
    r12 = hook_or_fn_0x190d78(r11, @"itemID", 0, (((r5 - self[0x20]) < 20) ? (r5 - self[0x20]) : 20));
    r13 = hook_or_fn_0x26a14c(r12, @"itemID", 0, (((r5 - self[0x20]) < 20) ? (r5 - self[0x20]) : 20));
    if (!r13) goto label_0x2668a0;
    r14 = [(id)r8 containsObject:r13];
    if (r14) goto label_0x2668a0;
    r15 = [(id)r8 addObject:r13];
    r16 = [NSIndexPath indexPathForItem:0 inSection:0];
    r17 = [(id)r9 addObject:r16];
    goto label_0x2667fc;

label_0x266880: ;
    [self stop:@"列表状态已变化，请返回原列表核对"];
    return;

label_0x2668a0: ;
    r18 = [self stop:@"作品标识已变化，已停止后续处理"];

label_0x2668b0: ;

label_0x2668c0: ;
    return;

label_0x2668c8: ;
    r19 = [self dataController];
    r20 = [(id)r7 mutableCopy];
    r21 = hook_or_fn_0x190f6c(r19, @"dataSource", r20);
    if (!(r21 & 1)) goto label_0x266a9c;
    r22 = hook_or_fn_0x26a1dc((self + 8), @"dataSource", r20);
    if (!r22) goto label_0x2668b4;
    r23 = [DY778ListClearReceipt new];
    r24 = [self kind];
    r25 = [(id)r23 setKind:r24];
    r26 = [(id)r23 setExpectedIDs:r8];
    r27 = [self setReceipt:r23];
    *(v29 - 0x70) = /* weak */ self;
    r28 = [(id)r23 setCurrent:&local_0x58];
    r29 = DY_SDK_CALL(CACurrentMediaTime, r28, (v29 - 0x70), &local_0x58);
    r30 = [self setRequestStartedAt:&local_0x58];
    r31 = [self requestStartedAt];
    r32 = [self setTimeoutAt:&local_0x58];
    r33 = [self updateProgress];
    r34 = [NSThread currentThread];
    r35 = [(id)r34 threadDictionary];
    r36 = [(id)r35 objectForKeyedSubscript:@"DY778.ListClear.Receipt"];
    r37 = [(id)r35 setObject:r23 forKeyedSubscript:@"DY778.ListClear.Receipt"];
    r38 = [self dataController];
    r39 = DY_SDK_CALL(NSSelectorFromString, @"removeItemsAtIndexPaths:completion:", (v29 - 0x70), r23, @"DY778.ListClear.Receipt");
    r40 = objc_msgSend(r38, r39, r9);

label_0x266a80: ;
    if (!r36) goto label_0x266af0;

label_0x266a88: ;
    r41 = [(id)r35 setObject:r36 forKeyedSubscript:@"DY778.ListClear.Receipt"];
    goto label_0x266b00;

label_0x266a9c: ;
    r42 = [self stop:@"当前版本无法准备取消操作，已停止后续处理"];
    goto label_0x2668b4;
    goto label_0x266be4;
    goto label_0x266bd4;
    if (w1 != 2) goto label_0x266ae4;
    r43 = DY_SDK_CALL(objc_begin_catch, r42, @"当前版本无法准备取消操作，已停止后续处理");
    r44 = [self stop:@"取消操作未能正常完成，已停止后续处理"];
    r45 = DY_SDK_CALL(objc_end_catch, r43, @"取消操作未能正常完成，已停止后续处理");
    goto label_0x266a80;
    r46 = DY_SDK_CALL(objc_end_catch, r45, @"取消操作未能正常完成，已停止后续处理");
    r47 = DY_SDK_CALL(objc_begin_catch, r45, @"取消操作未能正常完成，已停止后续处理");
    if (r36) goto label_0x266a88;

label_0x266af0: ;
    r48 = [(id)r35 removeObjectForKey:@"DY778.ListClear.Receipt"];

label_0x266b00: ;
    if (1) goto label_0x266bb0;
    if (self[0x38] != 1) goto label_0x266b84;
    if (self[0x38] != r21) goto label_0x266b84;
    r49 = [(id)r23 intercepted];
    if (!(r49 & 1)) goto label_0x266b70;
    r50 = [(id)r23 submitted];
    if ((r50 & 1)) goto label_0x266b84;
    r51 = [(id)r23 failureReason];
    r52 = [(id)r51 length];
    if (!r52) goto label_0x266b84;
    r53 = [(id)r23 failureReason];
    r54 = [self stop:r53];
    goto label_0x266b84;

label_0x266b70: ;
    r55 = [self finish:@"未捕获本批请求，已停止" success:0 uncertain:1];
    goto label_0x2668b0;

label_0x266bb0: ;
    r56 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x266bc8;
    if (!(r52 & 1)) goto label_0x266bd8;

label_0x266bc8: ;
    r57 = DY_SDK_CALL(objc_end_catch);
    goto label_0x266bd8;
    r58 = DY_SDK_CALL(objc_terminate, r57);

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
    r2 = [self setKind:startKind];
    r3 = hook_or_fn_0x191df0(r2, v30, startKind, user);
    r4 = [self setAccount:r3];
    r5 = [self setUser:user];
    r6 = [self setOwner:owner];
    r7 = [self setMergedContainer:mergedContainer];
    r8 = [self collectionSelection];
    if (!r8) goto label_0x266cac;
    r9 = [self collectionScope];
    if (r9 != 1) goto label_0x266cac;
    r10 = [self folders];
    r11 = [(id)r10 count];
    goto label_0x266cb4;
    r12 = hook_or_fn_0x192488(@"已有清理任务正在进行，请先完成或停止", v30, (r11 == 0), user);
    goto label_0x266ecc;

label_0x266cac: ;

label_0x266cb4: ;
    r13 = [self setClassificationReady:v2];
    if (!0) goto label_0x266cc4;
    r14 = [self collectionSelection];
    if (!r14) goto label_0x266cf0;
    r15 = [self collectionScope];
    if (r15 != 1) goto label_0x266cf0;
    r16 = [NSMutableSet new];
    goto label_0x266cf8;

label_0x266cf0: ;
    r17 = [self setClassifiedIDs:0];
    if (!0) goto label_0x266d08;
    r18 = [self setHasUnavailableItems:0];
    r19 = [NSUUID UUID];
    r20 = [(id)r19 UUIDString];
    r21 = [self setToastToken:r20];
    r22 = [self toastToken];
    r23 = [self setTaskID:r22];
    r24 = [self setProgressMessage:0];
    r25 = [self setPauseReason:0];
    r26 = [self setReadCheckpoint:0];
    r27 = [self setReadRetryCount:0];
    r28 = [self setSlowed:0];
    r29 = [self setVerificationVisible:0];
    r30 = [self setNextFirst:1];
    r31 = DY_SDK_CALL(CACurrentMediaTime, r30, 1);
    r32 = [self setNextStepAt:1];
    r33 = [self readLimit];
    if (r33) goto label_0x266dc0;
    r34 = [self setReadLimit:200];

label_0x266dc0: ;
    *(self + 0x8) = (self[0x8] + 1);
    *(self + 0x30) = 0;
    *(self + 0x38) = 1;
    *(self + 0x3c) = 0;
    r35 = [self updateProgressBeginning:1];
    r36 = [self current];
    if (!r36) goto label_0x266ec0;
    r37 = [self fromSettings];
    if (!(r37 & 1)) goto label_0x266e88;
    r38 = hook_or_fn_0x190d78(user, @"userID", 1);
    r39 = hook_or_fn_0x191d50(r38, @"userID", 1);
    r40 = [self account];
    r41 = [(id)r39 isEqualToString:r40];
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
    r42 = [self account];
    r43 = hook_or_fn_0x269374(owner, r42, 0);
    if (!r43) goto label_0x266ebc;
    r44 = hook_or_fn_0x269e30(owner, r42, 0);
    if (!(r44 & 1)) goto label_0x266ebc;
    goto label_0x266e04;

label_0x266ec0: ;
    r45 = [self stop:@"账号资料已变化，请返回自己的主页重试"];
    return;

label_0x266ee0: ;
    r46 = [@[@"AWEFamiliarRecommendWorkDataController", @"AWEFavoriteAwemeDataController", @"AWEUserLikesDataManager"] objectAtIndexedSubscript:startKind];
    if (!startKind) goto label_0x266f4c;
    if (startKind != 2) goto label_0x266fb4;
    r47 = [DY_SDK_CALL(NSClassFromString, r46) instancesRespondToSelector:@selector(initWithUserID:)];
    if (!(r47 & 1)) goto label_0x267184;
    r48 = [self account];
    r49 = [[DY_SDK_CALL(NSClassFromString, r46) alloc] initWithUserID:r48];
    r50 = [self setDataController:r49];
    goto label_0x266fa8;

label_0x266f4c: ;
    r51 = hook_or_fn_0x190d78(user, @"secUserID");
    r52 = hook_or_fn_0x191d50(r51, @"secUserID");
    r53 = [(id)r52 length];
    if (!r53) goto label_0x267170;
    r54 = [(id)r49 instancesRespondToSelector:@selector(initWithSecUserID:)];
    if (!(r54 & 1)) goto label_0x267170;
    r55 = [[(id)r49 alloc] initWithSecUserID:r52];
    r56 = [self setDataController:r55];
    goto label_0x266ffc;
    r57 = [[(id)r55 alloc] init];
    r58 = [self setDataController:r57];
    if (r52 != 1) goto label_0x266ffc;
    r59 = [self dataController];
    r60 = hook_or_fn_0x190f6c(r59, @"user", user);
    if ((r60 & 1)) goto label_0x267028;
    goto label_0x267160;

label_0x266ffc: ;
    r61 = [self dataController];
    r62 = hook_or_fn_0x190f6c(r61, @"isCurrentUser", kCFBooleanTrue);
    if (!r62) goto label_0x267160;

label_0x267028: ;
    r63 = [self dataController];
    r64 = DY_SDK_CALL(NSSelectorFromString, @"removeItemsAtIndexPaths:completion:");
    r65 = hook_or_fn_0x26a08c(r63, r64, 4);
    if (!(r65 & 1)) goto label_0x267160;
    r66 = [self prepareFolderReader];
    if (!r66) goto label_0x267190;
    r67 = [NSMutableArray array];
    r68 = [self setSnapshot:r67];
    r69 = [NSMutableSet set];
    r70 = [self setSeenIDs:r69];
    r71 = [NSMutableSet set];
    r72 = [self setSeenCursors:r71];
    *&local_0x38 = /* weak */ self;
    r73 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x10 block:v4];
    r74 = [self setMonitor:r73];
    r75 = [NSRunLoop mainRunLoop];
    r76 = [self monitor];
    r77 = [(id)r75 addTimer:r76 forMode:(*NSRunLoopCommonModes)];
    r78 = [self tick];
    goto label_0x267190;

label_0x267160: ;
    r79 = [self stop:@"当前版本的批量取消接口不可用，尚未执行取消"];
    goto label_0x267190;

label_0x267170: ;
    r80 = [self stop:@"未能读取当前账号的完整资料，尚未执行取消"];
    goto label_0x267190;

label_0x267184: ;
    r81 = [self stop:@"当前版本的喜欢列表接口不可用"];
    goto label_0x266ecc;
    goto label_0x26719c;

label_0x26719c: ;
    r82 = __Unwind_Resume(v0);
    goto label_0x2671b0;
    if (w1 != 1) goto label_0x2671a8;
    r83 = DY_SDK_CALL(objc_begin_catch, r82);
    r84 = [self stop:@"列表准备失败，尚未执行取消"];
    r85 = DY_SDK_CALL(objc_end_catch, r83, @"列表准备失败，尚未执行取消");
    goto label_0x267190;
    r86 = DY_SDK_CALL(objc_end_catch, r85, @"列表准备失败，尚未执行取消");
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
    r2 = gestureRecognizerShouldBegin.view;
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
    r1 = owner.presentedViewController;
    if (!r1) goto label_0x267298;
    goto label_0x267670;

label_0x267298: ;
    if ((self[0x38] & 1)) goto label_0x267670;
    r2 = [@[@"推荐", @"收藏", @"喜欢"] objectAtIndexedSubscript:confirmKind];
    r3 = hook_or_fn_0x191df0(r2, confirmKind);
    r4 = [self fromSettings];
    r5 = [self folder];
    if (limit != 0x7530) goto label_0x267308;
    goto label_0x267328;

label_0x267308: ;
    r6 = [NSString stringWithFormat:@"列表前 %lu 项可读取作品"];

label_0x267328: ;
    r7 = [NSString stringWithFormat:@"将读取%@，然后取消对应%@。不会删除作品，无法一键撤销。%@\n\n按抖音返回的列表顺序读取，通常为最近记录在前；倒序只改变本次已读取范围内的清理顺序，不代表全列表最旧记录。\n\n可返回首页正常浏览。遇到验证时保留进度，请完成官方验证；退到后台、切换账号或关闭功能会停止。"];
    r8 = [self folder];
    if (!r8) goto label_0x2673e4;
    r9 = [self folder];
    r10 = hook_or_fn_0x190d78(r9, @"favoriteFolderName", @"将读取%@，然后取消对应%@。不会删除作品，无法一键撤销。%@\n\n按抖音返回的列表顺序读取，通常为最近记录在前；倒序只改变本次已读取范围内的清理顺序，不代表全列表最旧记录。\n\n可返回首页正常浏览。遇到验证时保留进度，请完成官方验证；退到后台、切换账号或关闭功能会停止。");
    r11 = [NSString stringWithFormat:@"收藏夹：%@\n将取消该夹内选定作品的收藏，作品也会从其他收藏位置移除；收藏夹本身保留。\n\n%@"];

label_0x2673e4: ;
    r12 = [NSString stringWithFormat:@"确认清理%@"];
    r13 = [UIAlertController alertControllerWithTitle:r12 message:r11 preferredStyle:1];
    *(v29 - 0x100) = /* weak */ owner;
    *&local_0x128 = /* weak */ r13;
    r14 = [@[] countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xf8) count:16];
    if (!r14) goto label_0x2675c0;

label_0x267488: ;

label_0x26748c: ;
    if ((*v8) == (*&local_0xe0)) goto label_0x2674a4;
    r15 = DY_SDK_CALL(objc_enumerationMutation, @[]);

label_0x2674a4: ;
    r16 = [v8[0] boolValue];
    r17 = [UIAlertAction actionWithTitle:((r16 != 0) ? @"倒序清理已读取范围" : @"按列表顺序清理") style:2 handler:&local_0x68];
    r18 = [(id)r13 addAction:r17];
    if ((0 + 1) < r14) goto label_0x26748c;
    r19 = [@[] countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xf8) count:16];
    if (r19) goto label_0x267488;

label_0x2675c0: ;
    r20 = [UIAlertAction actionWithTitle:@"暂不操作" style:1 handler:0];
    r21 = [(id)r13 addAction:r20];
    if (!r13) goto label_0x267608;
    r22 = [DAITheme applyAmberStyleToViewController:r13];

label_0x267608: ;
    r23 = [DAITheme monoAccentBg];
    r24 = [(id)r13 view];
    r25 = [(id)r24 setTintColor:r23];
    r26 = [owner presentViewController:r13 animated:1 completion:0];
    if ((*stack_chk_guard) != v8) goto label_0x267690;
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
    r1 = [longPress state];
    if (r1 != 1) goto label_0x267774;
    r2 = hook_or_fn_0x190cc4(@"listClear.enabled", v30, longPress);
    if (!r2) goto label_0x267774;
    r3 = longPress.view;
    r4 = hook_or_fn_0x2684f0(r3, &local_0x10, &local_0x18, &local_0x8);
    if (!r4) goto label_0x267768;
    r5 = [self chooseKind:&local_0x18 user:v22 owner:v21 merged:0 settings:0 folder:0];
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
    r1 = [self showTaskFrom:owner];
    goto label_0x267ac8;

label_0x2677d4: ;
    if (!owner) goto label_0x267abc;
    r2 = owner.presentedViewController;
    if (!r2) goto label_0x2677f4;
    goto label_0x267abc;
    r3 = hook_or_fn_0x190d78(user, @"userID");
    r4 = hook_or_fn_0x271998(r3, @"userID");
    r5 = hook_or_fn_0x191df0(r4, @"userID");
    r6 = [(id)r4 isEqual:r5];
    if (!(r6 & 1)) goto label_0x267abc;
    r7 = hook_or_fn_0x191df0(r3, @"userID", r5);
    r8 = [@[@"推荐", @"收藏", @"喜欢"] objectAtIndexedSubscript:chooseKind];
    r9 = [NSString stringWithFormat:@"本次读取多少%@？"];
    r10 = [UIAlertController alertControllerWithTitle:r9 message:@"建议分批处理，默认200项。输入1–30000，或选择全部；先读取所选范围，再进行清理。减少单次读取量可减少连续请求，平台仍可能要求验证。" preferredStyle:1];
    r11 = [(id)r10 addTextFieldWithConfigurationHandler:__global_block_0x2684ac];
    *(v29 - 0x70) = /* weak */ r10;
    *(v29 - 0x78) = /* weak */ owner;
    r12 = [UIAlertAction actionWithTitle:@"读取指定数量" style:0 handler:&local_0x40];
    r13 = [(id)r10 addAction:r12];
    r14 = [UIAlertAction actionWithTitle:@"全部" style:0 handler:&local_0x18];
    r15 = [(id)r10 addAction:r14];
    r16 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r17 = [(id)r10 addAction:r16];
    if (!r10) goto label_0x267a40;
    r18 = [DAITheme applyAmberStyleToViewController:r10];

label_0x267a40: ;
    r19 = [DAITheme monoAccentBg];
    r20 = [(id)r10 view];
    r21 = [(id)r20 setTintColor:r19];
    r22 = [owner presentViewController:r10 animated:1 completion:0];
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
    r1 = [self kind];
    if (r1 != 1) goto label_0x267e30;
    r2 = [self taskID];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x267e2c;
    r4 = [self account];
    r5 = hook_or_fn_0x191df0(r4, v30);
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x267e30;
    r7 = [self active];
    r8 = [NSNumber numberWithBool:r7];
    r9 = [self taskID];
    r10 = [self account];
    r11 = [self progressMessage];
    r12 = [self collectionSelection];
    if (!r12) goto label_0x267c4c;
    r13 = [self collectionScope];
    if (r13 != 1) goto label_0x267c4c;
    r14 = [self classificationReady];
    if (!r14) goto label_0x267e4c;

label_0x267c4c: ;

label_0x267c50: ;
    r15 = [NSNumber numberWithUnsignedLong:v2];
    r16 = [NSNumber numberWithUnsignedLong:self[0x20]];
    r17 = [NSNumber numberWithBool:self[0x3a]];
    r18 = [NSNumber numberWithBool:self[0x39]];
    r19 = [self pauseReason];
    r20 = [(id)r19 length];
    r21 = [NSNumber numberWithInt:(r20 != 0)];
    r22 = [self folders];
    r23 = [self selectedFolderIDs];
    r24 = [self collectionScope];
    r25 = [NSNumber numberWithInt:(r24 == 0)];
    r26 = [self collectionScope];
    r27 = [NSNumber numberWithInt:(r26 == 1)];
    r28 = [NSDictionary dictionaryWithObjects:&local_0x98 forKeys:&local_0x30 count:13];
    goto label_0x267e34;

label_0x267e30: ;
    if ((*stack_chk_guard) != v8) goto label_0x267e54;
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

// [0x268118..0x26819c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x26ba4c..0x26ba98]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88e5b0 != -1) goto label_0x26ba80;

label_0x26ba68: ;
    return g_data_0x88e5a8;

label_0x26ba80: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88e5b0, __global_block_0x26ba98);
    goto label_0x26ba68;
    return (id)DYVal();
}

@end
