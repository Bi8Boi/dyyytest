// ============================================================================
//  DICommentSortPanel.mm
//  Subsystem : DI / Comment
//  Hierarchy : DICommentSortPanel : NSObject
//  Layout    : Binary Class @ 0x8820f0 | Instance Size: 32 bytes
//  Members   : 4 ivars, 4 properties, 14 methods, 39 helper/hook funcs
//  Pref Keys : DYInsCommentSortEnabled
//  Class Refs: AWECommentModel, DICommentRegionDialogOverlay, DICommentSortButton, DICommentSortMenuRow, DICommentSortPopoverOverlay, DICommentSortSession, DISortItem, DKPromptContent (+24 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14e8b4..0x14edac] // Refs: DICommentSortMenuRow, NSDictionary, UIColor, UIFont
DYVal hook_or_fn_0x14e8b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x18, local_0x20;
    DYVal stack_chk_guard, v2, v3, v4, v5, v8;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("DICommentSortMenuRow"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, arg0[0x50][0x8][0x18], d2, d3));
    if (!arg3) goto label_0x14e930;
    goto label_0x14e944;

label_0x14e930: ;
    r2 = DYMsg(v8[0xbb0], @selector(clearColor));
    r3 = DYMsg(r1, @selector(setNormalBg:), r2);
    if (!(arg3 & 1)) goto label_0x14e958;
    goto label_0x14e960;

label_0x14e960: ;
    r4 = DYMsg(r1, @selector(setHighlightBg:), arg0[0x28]);
    r5 = DYMsg(r1, @selector(normalBg));
    r6 = DYMsg(r1, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(r1, @selector(setOnTap:), v5);
    r8 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), *(arg0 + 0x58), @selector(handleRowTap:), 64);
    r9 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, @selector(handleRowTap:));
    r10 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, ((arg0[0x68] + -20) * 0.5), 20, 20));
    r11 = DYMsg(r10, @selector(setContentMode:), 4);
    r12 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg2, r9);
    r13 = DYMsg(r12, @selector(imageWithRenderingMode:), 2);
    r14 = DYMsg(r10, @selector(setImage:), r13);
    r15 = DYMsg(r10, @selector(setTintColor:), arg0[((arg3 != 0) ? DYVal(48 ) : DYVal(56))]);
    r16 = DYMsg(r10, @selector(setUserInteractionEnabled:), 0);
    r17 = DYMsg(r1, @selector(addSubview:), r10);
    r18 = DYMsg(v4, @selector(length));
    if (!r18) goto label_0x14eb90;
    r19 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r10, r9);
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x18, 1);
    r21 = DYMsg(v4, @selector(sizeWithAttributes:), r20);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((arg0[0x60] + -14) - d8), ((arg0[0x68] + -20) * 0.5), 20, 20));
    r23 = DYMsg(r22, @selector(setText:), v4);
    r24 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v4, &local_0x18);
    r25 = DYMsg(r22, @selector(setFont:), r24);
    if ((arg0[0x70] & 1)) goto label_0x14eb60;
    if (arg0[0x71] != 1) goto label_0x14ec5c;

label_0x14eb60: ;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x14ec7c;

label_0x14eb90: ;
    if (!arg3) goto label_0x14ece4;
    r27 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, v3);
    r28 = DYMsg(DYMsg(DYVal(0)[0xca0], @selector(alloc)), @selector(initWithFrame:), CGRectMake((d10 + -16), ((arg0[0x68] + -16) * 0.5), 16, 16));
    r29 = DYMsg(r28, @selector(setContentMode:), 4);
    r30 = DYMsg(DYVal(1)[0xce8], @selector(systemImageNamed:withConfiguration:), @"checkmark", r27);
    r31 = DYMsg(r30, @selector(imageWithRenderingMode:), 2);
    r32 = DYMsg(r28, @selector(setImage:), r31);
    r33 = DYMsg(r28, @selector(setTintColor:), arg0[0x30]);
    r34 = DYMsg(r28, @selector(setUserInteractionEnabled:), 0);
    r35 = DYMsg(r1, @selector(addSubview:), r28);
    goto label_0x14ece4;

label_0x14ec5c: ;
    r36 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r37 = DYMsg(r31, @selector(setTextColor:), r36);
    if (!1) goto label_0x14ec88;

label_0x14ec88: ;
    if (!0) goto label_0x14ec90;
    r38 = DYMsg(r31, @selector(setTextAlignment:), 1);
    r39 = DYMsg(r31, @selector(setBackgroundColor:), arg0[0x30]);
    r40 = DYMsg(r31, @selector(layer));
    r41 = DYMsg(r40, @selector(setCornerRadius:), 10);
    r42 = DYMsg(r31, @selector(setClipsToBounds:), 1);
    r43 = DYMsg(r31, @selector(setUserInteractionEnabled:), 0);
    r44 = DYMsg(r1, @selector(addSubview:), r31);
    r45 = DYMsg(DYMsg(r30[0xbf8], @selector(alloc)), @selector(initWithFrame:), CGRectMake(42, 0.0, d2, arg0[0x68]));
    r46 = DYMsg(r45, @selector(setText:), arg1);
    r47 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg1, v3);
    r48 = DYMsg(r45, @selector(setFont:), r47);
    r49 = DYMsg(r45, @selector(setTextColor:), arg0[((arg3 != 0) ? DYVal(48 ) : DYVal(64))]);
    r50 = DYMsg(r45, @selector(setUserInteractionEnabled:), 0);
    r51 = DYMsg(r1, @selector(addSubview:), r45);
    r52 = DYMsg(arg0[0x48], @selector(addSubview:), r1);
    *(arg0[0x50][0x8] + 0x18) = (arg0[0x68] + arg0[0x50][0x8][0x18]);
    if (stack_chk_guard != stack_chk_guard) goto label_0x14eda8;
    return v4;

label_0x14eda8: ;

label_0x14e944: ;
label_0x14e958: ;
label_0x14ec7c: ;
label_0x14ec90: ;
label_0x14ece4: ;
    return (DYVal)DYVal();
}

// [0x14edac..0x14ee1c] // Refs: UIView
DYVal hook_or_fn_0x14edac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, (arg0[0x30][0x8][0x18] + 2.5), (arg0[0x38] + -28), 0.5));
    r2 = DYMsg(r1, @selector(setBackgroundColor:), arg0[0x20]);
    r3 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r4 = DYMsg(arg0[0x28], @selector(addSubview:), r1);
    *(arg0[0x30][0x8] + 0x18) = (arg0[0x30][0x8][0x18] + 5.5);
    return r1;
}

// [0x14ee1c..0x14ee34]
DYVal hook_or_fn_0x14ee1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x14ee30;
    return (arg0[0x20][0x10])(arg0[0x20], 1, arg0[0x20][0x10], arg3);

label_0x14ee30: ;
    return v0;
}

// [0x14ee34..0x14ee4c]
DYVal hook_or_fn_0x14ee34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x14ee48;
    return (arg0[0x20][0x10])(arg0[0x20], 2, arg0[0x20][0x10], arg3);

label_0x14ee48: ;
    return v0;
}

// [0x14ee4c..0x14ee64]
DYVal hook_or_fn_0x14ee4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x14ee60;
    return (arg0[0x20][0x10])(arg0[0x20], 3, arg0[0x20][0x10], arg3);

label_0x14ee60: ;
    return v0;
}

// [0x14ee64..0x14ee7c]
DYVal hook_or_fn_0x14ee64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x14ee78;
    return (arg0[0x20][0x10])(arg0[0x20], 4, arg0[0x20][0x10], arg3);

label_0x14ee78: ;
    return v0;
}

// [0x14ee7c..0x14ee8c]
DYVal hook_or_fn_0x14ee7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x14ee88;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x14ee88: ;
    return v0;
}

// [0x14ee8c..0x14ee9c]
DYVal hook_or_fn_0x14ee8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x14ee98;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x14ee98: ;
    return v0;
}

// [0x14ee9c..0x14eec4]
DYVal hook_or_fn_0x14ee9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x28], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x14eec4..0x14eefc]
DYVal hook_or_fn_0x14eec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x58), (arg1 + 0x58), 8, arg3);
}

// [0x14eefc..0x14ef34]
DYVal hook_or_fn_0x14eefc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x50], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x14fb34..0x14fc88] // Refs: UICollectionView, UITableView
DYVal hook_or_fn_0x14fb34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x14fba4;
    if (arg1 > 8) goto label_0x14fba4;
    r1 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x14fba4;
    r3 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x14fba4;
    r5 = DYMsg(arg0, @selector(isHidden));
    if ((r5 & 1)) goto label_0x14fba4;
    r6 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x14fbc0;
    if (stack_chk_guard != 0x5c0000) goto label_0x14fc84;
    return arg0;

label_0x14fbc0: ;
    r7 = hook_or_fn_0x150aac(arg0);
    if (!r7) goto label_0x14fbf4;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYCallSDK(CGRectGetWidth, r8);
    if (d0 < 16) goto label_0x14fba4;
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10);
    if (d0 < 16) goto label_0x14fba4;
    goto label_0x14fc24;

label_0x14fbf4: ;
    r12 = hook_or_fn_0x150b44(arg0);
    if (!r12) goto label_0x14fc2c;
    r13 = DYMsg(arg0, @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13);
    if (d0 < 16) goto label_0x14fba4;
    r15 = DYMsg(arg0, @selector(bounds));
    r16 = DYCallSDK(CGRectGetHeight, r15);
    if (d0 < 16) goto label_0x14fba4;
    r17 = DYMsg(arg3, @selector(addObject:), arg0);
    goto label_0x14fba4;
    r18 = DYMsg(arg0, @selector(subviews));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r19) goto label_0x14fc7c;

label_0x14fc48: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x14fc58;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = hook_or_fn_0x14fb34((*DYVal(v8))[0], (arg1 + 1), arg2, arg3);
    if ((0 + 1) < r19) goto label_0x14fc4c;
    r22 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r22) goto label_0x14fc48;
    goto label_0x14fba4;

label_0x14fc84: ;

label_0x14fba4: ;
label_0x14fc24: ;
label_0x14fc2c: ;
label_0x14fc4c: ;
label_0x14fc58: ;
label_0x14fc7c: ;
    return (DYVal)DYVal();
}

// [0x14fc88..0x14fea0]
DYVal hook_or_fn_0x14fc88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x14fd58;
    r1 = hook_or_fn_0x1503c4(arg0, 0, arg2, arg3);
    if (!r1) goto label_0x14fd64;
    r2 = hook_or_fn_0x1504e4(r1, @"viewModel", arg2, arg3);
    if (!r2) goto label_0x14fd60;
    r3 = DYCallSDK(NSSelectorFromString, @"sectionViewModelsArray", @"viewModel", arg2, arg3);
    r4 = DYCallSDK(objc_opt_respondsToSelector, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x14fd60;
    r5 = hook_or_fn_0x150594(r2, 1, arg2, arg3);
    r6 = DYMsg(r5, @selector(setListController:), r1);
    r7 = DYMsg(r5, @selector(workID));
    r8 = DYMsg(r7, @selector(length));
    if (r8) goto label_0x14fe7c;
    r9 = hook_or_fn_0x150614(r2, @"sectionViewModelsArray", r1, arg3);
    r10 = hook_or_fn_0x15064c(r9, r2, r1, arg3);
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x14fd50;
    r12 = DYMsg(r5, @selector(setWorkID:), r10);
    goto label_0x14fe78;

label_0x14fd58: ;
    goto label_0x14fe84;

label_0x14fd64: ;
    r13 = hook_or_fn_0x1502d8();
    r14 = DYMsg(arg0, @selector(view));
    r15 = DYMsg(r14, @selector(window));
    r16 = DYMsg(g_data_0x88d318, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r16) goto label_0x14fe74;

label_0x14fdb0: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x14fdc0;
    r17 = DYCallSDK(objc_enumerationMutation, g_data_0x88d318);

label_0x14fdc0: ;
    r18 = DYMsg(v8[0], @selector(viewModel));
    if (!r18) goto label_0x14fe4c;
    r19 = DYMsg(v8[0], @selector(listController));
    if (!r19) goto label_0x14fe48;
    if (!r15) goto label_0x14fe48;
    r20 = DYMsg(v8[0], @selector(listController));
    r21 = DYMsg(r20, @selector(viewIfLoaded));
    r22 = DYMsg(r21, @selector(window));
    if (r22 == r15) goto label_0x14fe68;
    goto label_0x14fe4c;
    if ((0 + 1) < r16) goto label_0x14fdb4;
    r23 = DYMsg(g_data_0x88d318, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r23) goto label_0x14fdb0;
    goto label_0x14fe6c;

label_0x14fe6c: ;
    goto label_0x14fe78;

label_0x14fe74: ;
    if (stack_chk_guard != v8) goto label_0x14fe9c;
    return 0;

label_0x14fe9c: ;

label_0x14fd50: ;
label_0x14fd60: ;
label_0x14fdb4: ;
label_0x14fe48: ;
label_0x14fe4c: ;
label_0x14fe68: ;
label_0x14fe78: ;
label_0x14fe7c: ;
label_0x14fe84: ;
    return (DYVal)DYVal();
}

// [0x14fea0..0x14ff18] // Keys: DYInsCommentSortEnabled
DYVal hook_or_fn_0x14fea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x14fef8;
    r2 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r2) goto label_0x14fef8;
    r3 = hook_or_fn_0x1502d8(r2, arg1, arg2, arg3);
    r4 = DYMsg(g_data_0x88d2f8, @selector(objectForKeyedSubscript:), arg0);
    if (!r4) goto label_0x14ff00;
    r5 = DYMsg(r4, @selector(integerValue));
    goto label_0x14ff04;

label_0x14fef8: ;
    goto label_0x14ff08;

label_0x14ff00: ;
    return 0;

label_0x14ff04: ;
label_0x14ff08: ;
    return (DYVal)DYVal();
}

// [0x14ff18..0x14ff84] // Keys: DYInsCommentSortEnabled
DYVal hook_or_fn_0x14ff18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x14ff70;
    r2 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r2) goto label_0x14ff70;
    r3 = hook_or_fn_0x1502d8(r2, arg1, arg2, arg3);
    r4 = DYMsg(g_data_0x88d300, @selector(objectForKeyedSubscript:), arg0);
    r5 = DYMsg(r4, @selector(length));
    goto label_0x14ff74;

label_0x14ff70: ;
    return 0;

label_0x14ff74: ;
    return (DYVal)DYVal();
}

// [0x14ff84..0x1500f4]
DYVal hook_or_fn_0x14ff84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    DYVal v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x15018c(arg0, 0, v30, arg3);
    r2 = DYMsg(r1, @selector(textColor));
    if (!r2) goto label_0x15008c;
    r3 = DYMsg(r1, @selector(textColor));
    r4 = DYMsg(r1, @selector(traitCollection));
    r5 = DYMsg(r3, @selector(resolvedColorWithTraitCollection:), r4);
    r6 = DYMsg(r5, @selector(getRed:green:blue:alpha:), &local_0x28, &local_0x20, &local_0x18, &local_0x10);
    if (!r6) goto label_0x15004c;
    if (d0 <= 0.3) goto label_0x15004c;
    goto label_0x150070;
    r7 = DYMsg(r5, @selector(getWhite:alpha:), &local_0x8, &local_0x10);
    if (!r7) goto label_0x150088;
    if (d0 <= 0.3) goto label_0x150088;

label_0x150070: ;
    goto label_0x1500dc;

label_0x15008c: ;
    r8 = hook_or_fn_0x45bcdc();
    if (!(r8 & 1)) goto label_0x15009c;
    goto label_0x1500dc;

label_0x15009c: ;
    r9 = DYMsg(arg0, @selector(traitCollection));
    r10 = DYMsg(r9, @selector(userInterfaceStyle));
    if (!arg1) goto label_0x1500d4;
    if (r10) goto label_0x1500d4;
    r11 = DYMsg(arg1, @selector(traitCollection));
    r12 = DYMsg(r11, @selector(userInterfaceStyle));

label_0x1500d4: ;
    return (r12 == 2);

label_0x15004c: ;
label_0x150088: ;
label_0x1500dc: ;
    return (DYVal)DYVal();
}

// [0x1500f4..0x15018c]
DYVal hook_or_fn_0x1500f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    double d0 = 0.0;
    if (!arg0) goto label_0x150178;
    r1 = DYMsg(arg0, @selector(backgroundColor));
    if (!r1) goto label_0x15017c;
    r2 = DYMsg(arg0, @selector(backgroundColor));
    r3 = DYMsg(r2, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x8);
    if (d0 <= 0.01) goto label_0x15017c;
    r4 = DYMsg(arg0, @selector(backgroundColor));
    goto label_0x15017c;

label_0x150178: ;
    return 0;

label_0x15017c: ;
    return (DYVal)DYVal();
}

// [0x15018c..0x1502d8] // Refs: UILabel
DYVal hook_or_fn_0x15018c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x150288;
    if (arg1 > 4) goto label_0x150288;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x1501d4;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x1501dc;

label_0x1501d4: ;
    goto label_0x150288;
    r3 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x150220;
    r5 = DYMsg(arg0, @selector(text));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x150218;
    r7 = DYMsg(arg0, @selector(frame));
    r8 = DYCallSDK(CGRectGetMaxY, r7, r3);
    if (d0 <= 56) goto label_0x1502a0;
    r9 = DYMsg(arg0, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x150278;

label_0x15023c: ;
    if ((*DYVal(v8)) == ((*DYVal(0x404c000000000000)))) goto label_0x15024c;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x15018c((*DYVal(v8))[0], (arg1 + 1));
    if (r12) goto label_0x150280;
    if ((0 + 1) < r10) goto label_0x150240;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x15023c;

label_0x150278: ;
    goto label_0x150284;

label_0x150280: ;
    if (stack_chk_guard != v8) goto label_0x1502d4;
    return v0;

label_0x1502a0: ;
    r14 = DYMsg(arg0, @selector(text));
    r15 = DYMsg(r14, @selector(containsString:), @"评论");
    if (!(r15 & 1)) goto label_0x15021c;
    goto label_0x150288;

label_0x1502d4: ;

label_0x1501dc: ;
label_0x150218: ;
label_0x15021c: ;
label_0x150220: ;
label_0x150240: ;
label_0x15024c: ;
label_0x150284: ;
label_0x150288: ;
    return (DYVal)DYVal();
}

// [0x1502d8..0x1503c4] // Refs: NSHashTable, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x1502d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (g_data_0x88d2f8) goto label_0x150310;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d2f8 = r1;

label_0x150310: ;
    if (g_data_0x88d300) goto label_0x150338;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d300 = r2;

label_0x150338: ;
    if (g_data_0x88d308) goto label_0x150360;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88d308 = r3;

label_0x150360: ;
    if (g_data_0x88d310) goto label_0x15038c;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d310 = r4;

label_0x15038c: ;
    if (!g_data_0x88d318) goto label_0x1503a0;
    return v0;

label_0x1503a0: ;
    r5 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d318 = r5;
    return g_data_0x88d318;
}

// [0x1503c4..0x1504e4]
DYVal hook_or_fn_0x1503c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x1504c8;
    if (arg1 > 10) goto label_0x1504c8;
    r1 = hook_or_fn_0x150a34(arg0, @"CommentViewController", v30, arg3);
    if (!r1) goto label_0x150418;
    r2 = hook_or_fn_0x150a34(arg0, @"AWECommentPanelList", v30, arg3);
    if (!r2) goto label_0x150418;
    goto label_0x1504c8;
    r3 = hook_or_fn_0x1504e4(arg0, @"viewModel", v30, arg3);
    if (!r3) goto label_0x15045c;
    r4 = DYCallSDK(NSSelectorFromString, @"sectionViewModelsArray", @"viewModel", v30, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, v30, arg3);
    if (!(r5 & 1)) goto label_0x15045c;
    r6 = hook_or_fn_0x150a34(r3, @"CommentViewModel", v30, arg3);
    if (!r6) goto label_0x15045c;
    goto label_0x1504c4;
    r7 = DYMsg(arg0, @selector(childViewControllers));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x1504b4;

label_0x150478: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x150488;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x1503c4((*DYVal(v8))[0], (arg1 + 1));
    if (r10) goto label_0x1504c0;
    if ((0 + 1) < r8) goto label_0x15047c;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x150478;
    goto label_0x1504c4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1504e0;
    return r7;

label_0x1504e0: ;

label_0x150418: ;
label_0x15045c: ;
label_0x15047c: ;
label_0x150488: ;
label_0x1504b4: ;
label_0x1504c0: ;
label_0x1504c4: ;
label_0x1504c8: ;
    return (DYVal)DYVal();
}

// [0x1504e4..0x150594]
DYVal hook_or_fn_0x1504e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    if (!arg0) goto label_0x15056c;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x15056c;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x150570;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x15056c;
    r4 = DYMsg(arg0, @selector(class));
    r5 = DYCallSDK(class_getInstanceMethod, r4, r2, arg2, arg3);
    if (!r5) goto label_0x15056c;
    r6 = DYCallSDK(method_getReturnType, r5, &local_0x8, 16, arg3);
    if (stack_chk_guard != 64) goto label_0x15056c;
    r7 = DYMsg(arg0, r2, 16);
    goto label_0x150570;
    if (r2 != 1) goto label_0x150590;
    r8 = DYCallSDK(objc_begin_catch, r7, r2, 16, arg3);
    r9 = DYCallSDK(objc_end_catch, r8, r2, 16, arg3);

label_0x15056c: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x15058c;
    return 0;

label_0x15058c: ;

label_0x150590: ;
    r10 = __Unwind_Resume();

label_0x150570: ;
    return (DYVal)DYVal();
}

// [0x150594..0x150614] // Refs: DICommentSortSession
DYVal hook_or_fn_0x150594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x150600;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a610, arg2, arg3);
    if (!arg1) goto label_0x150604;
    if (r1) goto label_0x150604;
    r2 = hook_or_fn_0x1502d8(r1, g_data_0x88a610, arg2, arg3);
    r3 = DYMsg(objc_getClass("DICommentSortSession"), @selector(new));
    r4 = DYMsg(r3, @selector(setViewModel:), arg0);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88a610, r3, 1);
    r6 = DYMsg(g_data_0x88d318, @selector(addObject:), r3);
    goto label_0x150604;

label_0x150600: ;
    return 0;

label_0x150604: ;
    return (DYVal)DYVal();
}

// [0x150614..0x15064c] // Refs: NSArray
DYVal hook_or_fn_0x150614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = hook_or_fn_0x1504e4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? DYVal(r1 ) : DYVal(0));
}

// [0x15064c..0x150878]
DYVal hook_or_fn_0x15064c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r1) goto label_0x1507c0;

label_0x1506a0: ;

label_0x1506a4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1506b4;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);
    r3 = hook_or_fn_0x150614((*DYVal(v8))[0], @"modelsArray");
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r4) goto label_0x15077c;

label_0x1506ec: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x1506fc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x150878((*DYVal(v8))[0]);
    if (!r6) goto label_0x150764;
    r7 = hook_or_fn_0x1509b0(r6, @"awemeID");
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x150738;
    goto label_0x15074c;
    r9 = hook_or_fn_0x1509b0(r6, @"itemID");
    r10 = DYMsg(r9, @selector(length));
    if (r10) goto label_0x150784;
    if ((0 + 1) < r4) goto label_0x1506f0;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r11) goto label_0x1506ec;

label_0x15077c: ;
    goto label_0x150790;
    if (!0) goto label_0x1507f0;
    if ((0 + 1) < r1) goto label_0x1506a4;
    r12 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r12) goto label_0x1506a0;
    r13 = hook_or_fn_0x1509b0(arg1, @"awemeID", &local_0x70, (v29 - 0xe0));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x150820;
    goto label_0x1507fc;

label_0x1507f0: ;
    if (stack_chk_guard != v8) goto label_0x150874;
    return r9;

label_0x150820: ;
    r15 = hook_or_fn_0x1504e4(arg1, @"generalModel");
    r16 = hook_or_fn_0x1509b0(r15, @"itemID");
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x150864;
    goto label_0x150868;

label_0x150864: ;
    goto label_0x1507fc;

label_0x150874: ;

label_0x1506b4: ;
label_0x1506f0: ;
label_0x1506fc: ;
label_0x150738: ;
label_0x15074c: ;
label_0x150764: ;
label_0x150784: ;
label_0x150790: ;
label_0x1507c0: ;
label_0x1507fc: ;
label_0x150868: ;
    return (DYVal)DYVal();
}

// [0x150878..0x1509b0] // Refs: AWECommentModel
DYVal hook_or_fn_0x150878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x150970;
    if (g_data_0x88d320) goto label_0x1508b8;
    g_data_0x88d320 = DYCallSDK(NSClassFromString, @"AWECommentModel");
    if (!DYCallSDK(NSClassFromString, @"AWECommentModel")) goto label_0x1508c0;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWECommentModel"), arg2, arg3);
    if ((r1 & 1)) goto label_0x1508d0;

label_0x1508c0: ;
    r2 = hook_or_fn_0x150a34(arg0, @"AWECommentModel");
    if (!r2) goto label_0x1508dc;
    goto label_0x150974;

label_0x1508dc: ;
    if (g_data_0x88d330 != -1) goto label_0x150994;
    r3 = DYMsg(g_data_0x88d328, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x15096c;

label_0x150910: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x150920;
    r4 = DYCallSDK(objc_enumerationMutation, g_data_0x88d328);
    r5 = hook_or_fn_0x1504e4(arg0, (*DYVal(v8))[0]);
    if (!r5) goto label_0x150954;
    if (!g_data_0x88d320) goto label_0x150948;
    r6 = DYCallSDK(objc_opt_isKindOfClass, r5, g_data_0x88d320);
    if ((r6 & 1)) goto label_0x15098c;
    r7 = hook_or_fn_0x150a34(r5, @"AWECommentModel");
    if ((r7 & 1)) goto label_0x15098c;
    if ((0 + 1) < r3) goto label_0x150914;
    r8 = DYMsg(g_data_0x88d328, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x150910;

label_0x150970: ;
    if (stack_chk_guard != v8) goto label_0x1509ac;
    return 0;
    goto label_0x150974;

label_0x150994: ;
    r9 = DYCallSDK(dispatch_once, 0x88d330, __global_block_0x150a94);
    goto label_0x1508ec;

label_0x1509ac: ;

label_0x1508b8: ;
label_0x1508d0: ;
label_0x1508ec: ;
label_0x150914: ;
label_0x150920: ;
label_0x150948: ;
label_0x150954: ;
label_0x15096c: ;
label_0x150974: ;
label_0x15098c: ;
    return (DYVal)DYVal();
}

// [0x1509b0..0x150a34] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1509b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x1504e4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1509f4;
    r4 = DYMsg(r1, @selector(length));
    goto label_0x150a24;

label_0x1509f4: ;
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r1, r5);
    if (!(r6 & 1)) goto label_0x150a20;
    r7 = DYMsg(r1, @selector(stringValue));
    goto label_0x150a24;

label_0x150a20: ;
    return 0;

label_0x150a24: ;
    return (DYVal)DYVal();
}

// [0x150a34..0x150a94]
DYVal hook_or_fn_0x150a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x150a7c;
    r2 = DYMsg(arg0, @selector(class));
    r3 = DYCallSDK(class_getName, r2, arg1, arg2, arg3);
    if (!r3) goto label_0x150a80;
    r4 = DYMsg(arg1, @selector(UTF8String));
    r5 = DYCallSDK(strstr, r3, r4, arg2, arg3);
    goto label_0x150a80;

label_0x150a7c: ;
    return 0;

label_0x150a80: ;
    return (DYVal)DYVal();
}

// [0x150a94..0x150aac] // GlobalBlock struct @ 0x73e7c0
DYVal __global_block_invoke_0x150a94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88d328 = @[@"commentModel", @"model", @"data"];
    return g_data_0x88d328;
}

// [0x150aac..0x150b44]
DYVal hook_or_fn_0x150aac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(accessibilityIdentifier));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x150af8;
    r3 = DYMsg(r1, @selector(isEqualToString:), @"CommentPanelMagnifyButton");
    if ((r3 & 1)) goto label_0x150b18;
    r4 = DYMsg(r1, @selector(isEqualToString:), @"CommentPanelShrinkButton");
    if ((r4 & 1)) goto label_0x150b18;
    r5 = DYMsg(arg0, @selector(class));
    r6 = DYCallSDK(class_getName, r5, arg1, @"CommentPanelShrinkButton", arg3);
    if (!r6) goto label_0x150b1c;
    r7 = DYCallSDK(strstr, r6, "CommentPanelMagnifyButton", @"CommentPanelShrinkButton", arg3);
    if (!r7) goto label_0x150b30;

label_0x150b18: ;
    return 1;

label_0x150b30: ;
    r8 = DYCallSDK(strstr, 1, "CommentPanelShrinkButton");
    goto label_0x150b1c;

label_0x150af8: ;
label_0x150b1c: ;
    return (DYVal)DYVal();
}

// [0x150b44..0x150bc0]
DYVal hook_or_fn_0x150b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(accessibilityIdentifier));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x150b88;
    r3 = DYMsg(r1, @selector(isEqualToString:), @"CommentPanelCloseButton");
    if (!(r3 & 1)) goto label_0x150b88;
    goto label_0x150bac;
    r4 = DYMsg(arg0, @selector(class));
    r5 = DYCallSDK(class_getName, r4, arg1, @"CommentPanelCloseButton", arg3);
    if (!r5) goto label_0x150ba8;
    r6 = DYCallSDK(strstr, r5, "CommentPanelCloseButton", @"CommentPanelCloseButton", arg3);
    goto label_0x150bac;

label_0x150ba8: ;
    return 0;

label_0x150b88: ;
label_0x150bac: ;
    return (DYVal)DYVal();
}

// [0x150bc0..0x150bf4]
DYVal hook_or_fn_0x150bc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x150be8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setLayoutScheduled:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(layoutNow));

label_0x150be8: ;
    return *(arg0 + 0x20);
}

// [0x150bf4..0x150ce8]
DYVal hook_or_fn_0x150bf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x28)) goto label_0x150cdc;
    r1 = DYMsg(*(arg0 + 0x28), @selector(containerVC));
    r2 = hook_or_fn_0x14fc88(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x150cb4;
    return (arg0[0x20][0x10])(arg0[0x20], r2, arg2, arg3);
    r3 = DYMsg(r2, @selector(workID));
    r4 = hook_or_fn_0x151228(r3, arg1, arg2, arg3);
    r5 = DYMsg(r2, @selector(workID));
    r6 = hook_or_fn_0x14ff18(r5, arg1, arg2, arg3);
    r7 = DYMsg(*(arg0 + 0x28), @selector(containerVC));
    r8 = hook_or_fn_0x151320(r2, arg1, r6, 1);
    goto label_0x150cd4;

label_0x150cb4: ;
    r9 = DYMsg(*(arg0 + 0x28), @selector(containerVC));
    r10 = hook_or_fn_0x15179c(r9, @"暂无可排序的评论", @"请等待评论列表加载完成后重试");

label_0x150cdc: ;
    return *(arg0 + 0x28);

label_0x150cd4: ;
    return (DYVal)DYVal();
}

// [0x150ce8..0x15116c] // Refs: DICommentRegionDialogOverlay, NSCountedSet, TKKSChatBackingState, TKKSFeatherMistView
DYVal hook_or_fn_0x150ce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x138, local_0x28, local_0x58, local_0x88, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v3, v30, v8;
    if (!*(arg0 + 0x28)) goto label_0x151134;
    r1 = DYMsg(*(arg0 + 0x28), @selector(containerVC));
    r2 = hook_or_fn_0x14fc88(r1, v30, arg2, arg3);
    if (!r2) goto label_0x150d8c;
    return (arg0[0x20][0x10])(arg0[0x20], r2, arg2, arg3);
    r3 = DYMsg(r2, @selector(masterSections));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x150db4;
    r5 = DYMsg(r2, @selector(masterSections));
    r6 = DYMsg(r5, @selector(copy));
    goto label_0x150de4;

label_0x150d8c: ;
    r7 = DYMsg(r6, @selector(containerVC));
    r8 = hook_or_fn_0x15179c(r7, @"暂无可筛选的评论", @"请等待评论列表加载完成后重试");
    goto label_0x15112c;

label_0x150db4: ;
    r9 = DYMsg(r2, @selector(viewModel));
    r10 = hook_or_fn_0x150614(r9, @"sectionViewModelsArray");
    r11 = DYMsg(objc_getClass("NSCountedSet"), @selector(set));
    r12 = DYMsg(((r10 == 0) ? DYVal(NSArray0__struct ) : DYVal(r10)), @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf8), 16);
    if (!r12) goto label_0x150f20;

label_0x150e28: ;

label_0x150e2c: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x150e3c;
    r13 = DYCallSDK(objc_enumerationMutation, ((r10 == 0) ? DYVal(NSArray0__struct ) : DYVal(r10)));

label_0x150e3c: ;
    r14 = hook_or_fn_0x150614(v8[0], @"modelsArray");
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x138, 16);
    if (!r15) goto label_0x150f04;

label_0x150e7c: ;

label_0x150e80: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x150e90;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x150e90: ;
    r17 = hook_or_fn_0x150878(v8[0]);
    if (!r17) goto label_0x150ee4;
    r18 = hook_or_fn_0x1531ac(r17);
    if ((r18 & 1)) goto label_0x150ee4;
    r19 = hook_or_fn_0x152cfc(r17);
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x150ee0;
    r21 = DYMsg(r19, @selector(length));
    if (r21 > 10) goto label_0x150ee0;
    r22 = DYMsg(r11, @selector(addObject:), r19);
    if ((0 + 1) < r15) goto label_0x150e80;
    r23 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x138, 16);
    if (r23) goto label_0x150e7c;
    if ((0 + 1) < r12) goto label_0x150e2c;
    r24 = DYMsg(((r10 == 0) ? DYVal(NSArray0__struct ) : DYVal(r10)), @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf8), 16);
    if (r24) goto label_0x150e28;
    r25 = DYMsg(r11, @selector(allObjects));
    r26 = DYMsg(r25, @selector(sortedArrayUsingComparator:), &local_0x88);
    r27 = DYMsg(r26, @selector(count));
    if (r27 <= 6) goto label_0x150fa4;
    r28 = DYMsg(r26, @selector(subarrayWithRange:), 0);
    goto label_0x150fac;
    r29 = DYMsg(*(arg0 + 0x28), @selector(sortButton));
    r30 = DYMsg(r29, @selector(window));
    if (!r30) goto label_0x150ff8;
    goto label_0x151030;

label_0x150ff8: ;
    r31 = DYMsg(*(arg0 + 0x28), @selector(containerVC));
    r32 = DYMsg(r31, @selector(view));
    r33 = DYMsg(r32, @selector(window));
    r34 = DYMsg(r29, @selector(workID));
    r35 = hook_or_fn_0x14ff18(r34);
    r36 = DYMsg(objc_getClass("DICommentRegionDialogOverlay"), @selector(showInWindow:dark:currentRegion:hotRegions:onSubmit:onClear:), r33, v3, r35, r26, &local_0x58, &local_0x28);
    if (stack_chk_guard != &local_0x58) goto label_0x15114c;
    return *(arg0 + 0x28);

label_0x15114c: ;
    goto label_0x151168;
    r37 = __Unwind_Resume((&local_0x58 + 0x28));

label_0x150de4: ;
label_0x150ee0: ;
label_0x150ee4: ;
label_0x150f04: ;
label_0x150f20: ;
label_0x150fa4: ;
label_0x150fac: ;
label_0x151030: ;
label_0x15112c: ;
label_0x151134: ;
label_0x151168: ;
    return (DYVal)DYVal();
}

// [0x15116c..0x151228]
DYVal hook_or_fn_0x15116c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x28)) goto label_0x15121c;
    r1 = DYMsg(*(arg0 + 0x28), @selector(containerVC));
    r2 = hook_or_fn_0x14fc88(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x151218;
    return (arg0[0x20][0x10])(arg0[0x20], r2, arg2, arg3);
    r3 = DYMsg(r2, @selector(workID));
    r4 = hook_or_fn_0x151228(r3, 0, arg2, arg3);
    r5 = DYMsg(r2, @selector(workID));
    r6 = hook_or_fn_0x151298(r5, 0, arg2, arg3);
    r7 = DYMsg(*(arg0 + 0x28), @selector(containerVC));
    r8 = hook_or_fn_0x151320(r2, 0, 0, 1);

label_0x15121c: ;
    return *(arg0 + 0x28);

label_0x151218: ;
    return (DYVal)DYVal();
}

// [0x151228..0x151298] // Refs: NSNumber
DYVal hook_or_fn_0x151228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x15128c;
    r2 = hook_or_fn_0x1502d8(r1, arg1, arg2, arg3);
    if (!arg1) goto label_0x151280;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg1);
    r4 = DYMsg(g_data_0x88d2f8, @selector(setObject:forKeyedSubscript:), r3, arg0);
    r5 = hook_or_fn_0x153708(arg0, arg1, r3, arg0);
    goto label_0x15128c;

label_0x151280: ;
    r6 = DYMsg(g_data_0x88d2f8, @selector(removeObjectForKey:), arg0);

label_0x15128c: ;
    return arg0;
}

// [0x151298..0x151320] // Refs: NSCharacterSet
DYVal hook_or_fn_0x151298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x151310;
    r2 = hook_or_fn_0x1502d8(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x151308;
    r6 = DYMsg(g_data_0x88d300, @selector(setObject:forKeyedSubscript:), r4, arg0);
    r7 = hook_or_fn_0x153708(arg0, arg1, r4, arg0);
    goto label_0x15130c;
    r8 = DYMsg(r7, @selector(removeObjectForKey:), arg0);
    return arg0;

label_0x151308: ;
label_0x15130c: ;
label_0x151310: ;
    return (DYVal)DYVal();
}

// [0x151320..0x15179c] // Refs: NSString
DYVal hook_or_fn_0x151320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal v4, v8;
    if (!arg0) goto label_0x151744;
    r1 = DYMsg(arg0, @selector(viewModel));
    if (!r1) goto label_0x151740;
    r2 = DYMsg(arg0, @selector(applying));
    if ((r2 & 1)) goto label_0x151740;
    r3 = DYMsg(arg0, @selector(busy));
    if (!r3) goto label_0x151388;
    r4 = DYMsg(arg0, @selector(setPending:), 1);
    goto label_0x151740;
    r5 = hook_or_fn_0x150614(r1, @"sectionViewModelsArray", 1, arg3);
    r6 = DYMsg(r5, @selector(count));
    if (r6) goto label_0x1513c0;
    r7 = DYMsg(arg0, @selector(masterSections));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x15153c;

label_0x1513c0: ;
    r9 = DYMsg(arg0, @selector(setApplying:), 1);
    r10 = hook_or_fn_0x151830(arg0, ((r5 == 0) ? DYVal(NSArray0__struct ) : DYVal(r5)), arg1, arg2);
    r11 = DYMsg(arg2, @selector(length));
    if (r11 == 0) goto label_0x1514cc;
    if (!r10) goto label_0x151534;

label_0x151444: ;
    if (0 == 7) goto label_0x1515ac;
    r12 = DYCallSDK(sel_registerName, 0);
    r13 = DYCallSDK(objc_opt_respondsToSelector, r1, r12);
    if (!(r13 & 1)) goto label_0x1514c0;
    r14 = DYMsg(r1, @selector(class));
    r15 = DYCallSDK(class_getInstanceMethod, r14, r12);
    if (!r15) goto label_0x1514c0;
    if (g_data_0x73e808 == 2) goto label_0x1514b0;
    if (g_data_0x73e808 == 1) goto label_0x15149c;
    if (g_data_0x73e808) goto label_0x1514c0;
    r16 = hook_or_fn_0x152830(r15, @[@"@"]);
    if (r16) goto label_0x15159c;
    goto label_0x1514c0;

label_0x15149c: ;
    r17 = hook_or_fn_0x152830(@[@"@", @"Bc"]);
    if (r17) goto label_0x15155c;
    goto label_0x1514c0;

label_0x1514b0: ;
    r18 = hook_or_fn_0x152830(@[@"@", @"Bc", @"Bc"]);
    if (r18) goto label_0x151588;

label_0x1514c0: ;
    goto label_0x151444;

label_0x1514cc: ;
    if (!arg3) goto label_0x151674;
    r19 = DYMsg(arg0, @selector(workID));
    r20 = hook_or_fn_0x151298(r19, 0);
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"未找到「%@」的评论");
    r22 = hook_or_fn_0x15179c(v4, r21, @"仅筛选已加载评论，可下拉加载更多后重试");
    goto label_0x151678;

label_0x151534: ;
    goto label_0x15167c;

label_0x15153c: ;
    if (!arg3) goto label_0x15173c;
    r23 = hook_or_fn_0x15179c(v4, @"暂无可排序的评论", @"请等待评论列表加载完成后重试");
    goto label_0x15173c;

label_0x15155c: ;
    r24 = DYCallSDK(strstr, 0, "animated");
    r25 = DYMsg(r1, r21, r10);
    goto label_0x1515ac;

label_0x151588: ;
    r26 = DYMsg(r1, r21, r10);
    goto label_0x1515ac;

label_0x15159c: ;
    r27 = DYMsg(r1, r21, r10);
    if ((0 + 1) > 6) goto label_0x151674;
    r28 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(sectionViewModelsArray), r10);
    if (!(r28 & 1)) goto label_0x151678;
    r29 = DYMsg(arg0, @selector(listController));
    r30 = DYMsg(r29, @selector(view));
    if (r30) goto label_0x151610;
    r31 = DYMsg(v4, @selector(view));
    r32 = hook_or_fn_0x152900(r31, 0, r10);
    if (r30) goto label_0x15162c;
    if (!r32) goto label_0x151528;
    r33 = DYCallSDK(NSSelectorFromString, @"replaceBySectionViewModels:sync:", 0, r10);
    r34 = DYCallSDK(objc_opt_respondsToSelector, r1, r33, r10);
    if ((r34 & 1)) goto label_0x151528;
    r35 = DYCallSDK(NSSelectorFromString, @"bdv_replaceBySectionViewModels:sync:", r33, r10);
    r36 = DYCallSDK(objc_opt_respondsToSelector, r1, r35, r10);
    if ((r36 & 1)) goto label_0x151528;
    r37 = DYMsg(r32, @selector(reloadData));
    goto label_0x151528;

label_0x151674: ;

label_0x151678: ;
    r38 = DYMsg(arg0, @selector(setApplying:), 0);
    r39 = DYMsg(arg0, @selector(setPending:), 0);
    if (0) goto label_0x151758;
    if (!(r11 != 0)) goto label_0x15173c;
    if (!arg3) goto label_0x151738;
    r40 = DYMsg(arg2, @selector(length));
    if (!r40) goto label_0x1516f8;
    if (!0) goto label_0x1516f8;
    r41 = DYMsg(arg0, @selector(listController));
    r42 = hook_or_fn_0x1529e0(r41, v4, 0);
    r43 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已筛选「%@」(%lu 条)");
    r44 = hook_or_fn_0x15179c(v4, r43, 0);
    goto label_0x151720;

label_0x1516f8: ;
    if (!v8) goto label_0x151728;
    if (!(0 & 1)) goto label_0x151738;
    r45 = DYMsg(arg0, @selector(listController));
    r46 = hook_or_fn_0x1529e0(r45, v4);
    goto label_0x151738;

label_0x151728: ;
    r47 = hook_or_fn_0x15179c(v4, @"当前列表暂无可排序的评论", 0);

label_0x151738: ;
    r48 = hook_or_fn_0x152a94();
    return arg0;

label_0x151758: ;
    r49 = DYCallSDK(objc_exception_rethrow);
    goto label_0x15178c;
    goto label_0x151778;
    if (!0) goto label_0x15177c;

label_0x151778: ;
    r50 = DYCallSDK(objc_end_catch);
    r51 = __Unwind_Resume(r49);
    r52 = hook_or_fn_0x53d99c(r51);
    goto label_0x15178c;

label_0x15178c: ;
    r53 = DYCallSDK(objc_begin_catch);
    goto label_0x151684;

label_0x151388: ;
label_0x151528: ;
label_0x1515ac: ;
label_0x151610: ;
label_0x15162c: ;
label_0x15167c: ;
label_0x151684: ;
label_0x151720: ;
label_0x15173c: ;
label_0x151740: ;
label_0x151744: ;
label_0x15177c: ;
    return (DYVal)DYVal();
}

// [0x15179c..0x151830] // Refs: DKPromptContent
DYVal hook_or_fn_0x15179c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r2 = DYMsg(r1, @selector(setTitle:), ((arg1 == 0) ? DYVal(@"评论排序" ) : DYVal(arg1)));
    r3 = DYMsg(r1, @selector(setSubtitle:), arg2);
    r4 = DYMsg(r1, @selector(setTone:), 1);
    r5 = hook_or_fn_0x031004(arg0, arg1, 1, arg3);
    r6 = hook_or_fn_0x02e570(r1, r5, @"DYins.CommentSort", arg3);
    return r1;
}

// [0x151830..0x152830] // Refs: DISortItem, NSArray, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x151830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x228, local_0x2a8, local_0x2b0, local_0x330, local_0x3b0, local_0x430, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v5, v6, v7, v8, v9, w0, w4;
    *v5 = 0;
    *v6 = 0;
    *v7 = 0;
    if (!arg0) goto label_0x151928;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x151928;
    r3 = DYMsg(arg0, @selector(viewModel));
    r4 = hook_or_fn_0x15064c(arg1, r3, arg2, arg3);
    r5 = DYMsg(r4, @selector(length));
    r6 = DYMsg(arg0, @selector(resetPending));
    if (!r5) goto label_0x151934;
    if ((r6 & 1)) goto label_0x151914;
    r7 = DYMsg(arg0, @selector(workID));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x15194c;
    r9 = DYMsg(arg0, @selector(workID));
    r10 = DYMsg(r9, @selector(isEqualToString:), r4);
    if ((r10 & 1)) goto label_0x151950;

label_0x151914: ;
    r11 = DYMsg(arg0, @selector(resetAll));
    r12 = DYMsg(arg0, @selector(setResetPending:), 0);
    goto label_0x151950;

label_0x151928: ;
    goto label_0x152808;

label_0x151934: ;
    if (!w0) goto label_0x151958;
    r13 = DYMsg(arg0, @selector(resetAll));
    r14 = DYMsg(arg0, @selector(setResetPending:), 0);
    goto label_0x151958;
    r15 = DYMsg(arg0, @selector(setWorkID:), arg3);
    r16 = DYMsg(arg1, @selector(count));
    r17 = DYMsg(arg0, @selector(masterSections));
    if (!r16) goto label_0x151c80;
    r18 = DYMsg(r17, @selector(count));
    if (!r18) goto label_0x151b80;
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r20 = DYMsg(arg0, @selector(masterSections));
    r21 = DYMsg(r20, @selector(count));
    r22 = DYMsg(arg1, @selector(count));
    r23 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), (r22 + r21));
    r24 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r25 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r26 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0xe0), 16);
    if (!r26) goto label_0x151af0;

label_0x151a38: ;

label_0x151a3c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x151a4c;
    r27 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x151a4c: ;
    r28 = hook_or_fn_0x152b10(v8[0], &local_0x430);
    if (!r28) goto label_0x151ad0;
    r29 = hook_or_fn_0x152bfc(r28, &local_0x430);
    r30 = DYMsg(arg0, @selector(sectionOrder));
    r31 = DYMsg(r30, @selector(orderForKey:), r29);
    r32 = DYMsg(r25, @selector(setObject:forKeyedSubscript:), v8[0], r29);
    r33 = DYMsg(arg0, @selector(masterByKey));
    r34 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), v8[0], r29);
    if ((0 + 1) < r26) goto label_0x151a3c;
    r35 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0xe0), 16);
    if (r35) goto label_0x151a38;

label_0x151af0: ;
    r36 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r37 = DYMsg(arg0, @selector(masterSections));
    r38 = DYMsg(r37, @selector(count));

label_0x151b2c: ;
    if ((0 + 1) < r26) goto label_0x151c8c;
    r39 = DYMsg(arg0, @selector(masterSections));
    r40 = DYMsg(r39, @selector(objectAtIndexedSubscript:), (r38 - 1));
    r41 = hook_or_fn_0x152b10(r40, &local_0x430, (r38 - 1));
    if (!r41) goto label_0x151b2c;
    goto label_0x151c90;
    r42 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x430, (v29 - 0xe0), 16);
    if (!r42) goto label_0x151c68;

label_0x151ba4: ;

label_0x151ba8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x151bb8;
    r43 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x151bb8: ;
    r44 = hook_or_fn_0x152b10(v8[0], &local_0x1e0);
    if (!r44) goto label_0x151c2c;
    r45 = hook_or_fn_0x152bfc(r44, &local_0x1e0);
    r46 = DYMsg(@selector(iconOnlyMode), @selector(sectionOrder));
    r47 = DYMsg(r46, @selector(orderForKey:), r45);
    r48 = DYMsg(@selector(iconOnlyMode), @selector(masterByKey));
    r49 = DYMsg(r48, @selector(setObject:forKeyedSubscript:), v8[0], r45);

label_0x151c2c: ;
    r50 = DYMsg(@selector(iconOnlyMode), @selector(masterSections));
    r51 = DYMsg(r50, @selector(addObject:), v8[0]);
    if ((0 + 1) < r42) goto label_0x151ba8;
    r52 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x430, (v29 - 0xe0), 16);
    if (r52) goto label_0x151ba4;
    r53 = DYMsg(@selector(iconOnlyMode), @selector(masterSections));

label_0x151c80: ;
    r54 = DYMsg(v0, @selector(copy));
    goto label_0x152074;

label_0x151c8c: ;

label_0x151c90: ;

label_0x151c9c: ;
    r55 = DYMsg(r48, @selector(masterSections));
    r56 = DYMsg(r55, @selector(count));
    if (0 >= r56) goto label_0x151dd8;
    r57 = DYMsg(r48, @selector(masterSections));
    r58 = DYMsg(r57, @selector(objectAtIndexedSubscript:), 0);
    r59 = hook_or_fn_0x152b10(r58, &local_0x430, 0);
    if (!r59) goto label_0x151d88;
    r60 = hook_or_fn_0x152bfc(r59, &local_0x430, 0);
    r61 = DYMsg(r44, @selector(objectForKeyedSubscript:), r60);
    r62 = DYMsg(r36, @selector(containsObject:), r60);
    if ((r62 & 1)) goto label_0x151d74;
    r63 = DYMsg(r36, @selector(addObject:), r60);
    r64 = DYMsg(r23, @selector(addObject:), ((r61 == 0) ? DYVal(r58 ) : DYVal(r61)));
    r65 = DYMsg(objc_getClass("NSValue"), @selector(valueWithNonretainedObject:), ((r61 == 0) ? DYVal(r58 ) : DYVal(r61)));
    r66 = DYMsg(r50, @selector(addObject:), r65);
    goto label_0x151dc8;

label_0x151d88: ;
    if (0 <= -1) goto label_0x151da0;
    r67 = DYMsg(r19, @selector(addObject:), r58);
    goto label_0x151dc8;

label_0x151da0: ;
    r68 = DYMsg(r23, @selector(addObject:), r58);
    r69 = DYMsg(objc_getClass("NSValue"), @selector(valueWithNonretainedObject:), r58);
    r70 = DYMsg(r50, @selector(addObject:), r69);
    goto label_0x151c9c;
    r71 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r72 = DYMsg(arg1, @selector(count));

label_0x151df8: ;
    if (0 < -1) goto label_0x151e3c;
    r73 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), (r72 - 1));
    r74 = hook_or_fn_0x152b10(r73, &local_0x430, (r72 - 1));
    if (!r74) goto label_0x151df8;
    goto label_0x151e40;

label_0x151e3c: ;

label_0x151e40: ;
    r75 = DYMsg(arg1, @selector(count));
    if (0 >= r75) goto label_0x151f5c;
    r76 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), 0);
    r77 = hook_or_fn_0x152b10(r76, &local_0x430, 0);
    if (!r77) goto label_0x151ed8;
    r78 = hook_or_fn_0x152bfc(r77, &local_0x430, 0);
    r79 = DYMsg(r36, @selector(containsObject:), r78);
    if ((r79 & 1)) goto label_0x151ecc;
    r80 = DYMsg(r36, @selector(addObject:), r78);
    r81 = DYMsg(r23, @selector(addObject:), r76);
    r82 = DYMsg(objc_getClass("NSValue"), @selector(valueWithNonretainedObject:), r76);
    r83 = DYMsg(r50, @selector(addObject:), r82);

label_0x151ecc: ;

label_0x151ed0: ;
    goto label_0x151ee8;

label_0x151ed8: ;
    if (0 <= -1) goto label_0x151ef8;
    r84 = DYMsg(r71, @selector(addObject:), r76);
    goto label_0x151e48;

label_0x151ef8: ;
    r85 = DYMsg(objc_getClass("NSValue"), @selector(valueWithNonretainedObject:), r76);
    r86 = DYMsg(r50, @selector(containsObject:), r85);
    if ((r86 & 1)) goto label_0x151ee8;
    if (!((-1 >> 63) & 1)) goto label_0x151ee8;
    r87 = DYMsg(r23, @selector(addObject:), r76);
    r88 = DYMsg(objc_getClass("NSValue"), @selector(valueWithNonretainedObject:), r76);
    r89 = DYMsg(r50, @selector(addObject:), r88);
    goto label_0x151ed0;

label_0x151f5c: ;
    r90 = DYMsg(r71, @selector(count));
    r91 = DYMsg(((r90 == 0) ? DYVal(r19 ) : DYVal(r71)), @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x430, 16);
    if (!r91) goto label_0x152018;

label_0x151f94: ;

label_0x151f98: ;
    if ((*DYVal(v8)) == (*DYVal(r19))) goto label_0x151fa8;
    r92 = DYCallSDK(objc_enumerationMutation, ((r90 == 0) ? DYVal(r19 ) : DYVal(r71)));

label_0x151fa8: ;
    r93 = DYMsg(objc_getClass("NSValue"), @selector(valueWithNonretainedObject:), v8[0]);
    r94 = DYMsg(r50, @selector(containsObject:), r93);
    if ((r94 & 1)) goto label_0x151ffc;
    r95 = DYMsg(r23, @selector(addObject:), v8[0]);
    r96 = DYMsg(objc_getClass("NSValue"), @selector(valueWithNonretainedObject:), v8[0]);
    r97 = DYMsg(r50, @selector(addObject:), r96);
    if ((0 + 1) < r91) goto label_0x151f98;
    r98 = DYMsg(((r90 == 0) ? DYVal(r19 ) : DYVal(r71)), @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x430, 16);
    if (r98) goto label_0x151f94;

label_0x152018: ;
    r99 = DYMsg(arg0, @selector(masterSections));
    r100 = DYMsg(r99, @selector(setArray:), r23);
    r101 = DYMsg(arg0, @selector(masterSections));
    r102 = DYMsg(r101, @selector(copy));

label_0x152074: ;
    r103 = DYMsg(r102, @selector(count));
    if (!r103) goto label_0x15228c;
    r104 = DYMsg(r102, @selector(count));
    r105 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r104);
    r106 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r107 = DYMsg(arg3, @selector(length));
    r108 = DYMsg(r102, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x3b0, 16);
    if (!r108) goto label_0x152294;

label_0x1520fc: ;

label_0x152100: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x152110;
    r109 = DYCallSDK(objc_enumerationMutation, r102);

label_0x152110: ;
    r110 = hook_or_fn_0x152b10(v8[0], (v29 - 0xe0));
    if (!r110) goto label_0x1521c0;
    r111 = hook_or_fn_0x152bfc(r110, (v29 - 0xe0));
    r112 = DYMsg(arg0, @selector(sectionOrder));
    r113 = DYMsg(r112, @selector(orderForKey:), r111);
    r114 = hook_or_fn_0x152ca4(r110, (v29 - 0xe0), r111);
    if (!r107) goto label_0x15220c;
    r115 = DYMsg(arg3, @selector(length));
    if (!r115) goto label_0x1521f4;
    r116 = hook_or_fn_0x152cfc(r110, (v29 - 0xe0), r111);
    r117 = DYMsg(r116, @selector(length));
    if (!r117) goto label_0x152264;
    r118 = DYMsg(r116, @selector(localizedCaseInsensitiveContainsString:), arg3);
    if ((r118 & 1)) goto label_0x1521fc;
    goto label_0x152250;

label_0x1521c0: ;
    if (v8 < 2) goto label_0x1521d4;
    r119 = DYMsg(r106, @selector(addObject:), v8[0]);
    r120 = DYMsg(objc_getClass("DISortItem"), @selector(new));
    r121 = DYMsg(r120, @selector(setPayload:), v8[0]);
    r122 = DYMsg(r120, @selector(setMovable:), 0);
    r123 = DYMsg(r105, @selector(addObject:), r120);
    goto label_0x152250;

label_0x1521fc: ;
    r124 = DYMsg(objc_getClass("DISortItem"), @selector(new));
    r125 = DYMsg(r124, @selector(setPayload:), v8[0]);
    r126 = DYMsg(r124, @selector(setRootComment:), r110);
    r127 = DYMsg(r124, @selector(setKey:), r120);
    r128 = DYMsg(r124, @selector(setOrigOrder:), r113);
    r129 = DYMsg(r124, @selector(setMovable:), r114);
    r130 = DYMsg(r129, @selector(addObject:), r124);
    if ((0 + 1) < r108) goto label_0x152100;
    goto label_0x152274;
    goto label_0x15224c;

label_0x152274: ;
    r131 = DYMsg(r102, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x3b0, 16);
    if (r131) goto label_0x1520fc;
    goto label_0x15229c;

label_0x15228c: ;
    goto label_0x152800;

label_0x152294: ;
    *v8 = 0;
    r132 = DYMsg(r113, @selector(count));
    if (!r132) goto label_0x1526a8;
    r133 = DYMsg(r113, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x330, 16);
    if (!r133) goto label_0x1526c8;

label_0x1522ec: ;

label_0x1522f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x152308;
    r134 = DYCallSDK(objc_enumerationMutation, r113);

label_0x152308: ;
    r135 = hook_or_fn_0x150614(v8[0], @"modelsArray");
    r136 = DYMsg(r135, @selector(count));
    if (r136 >= 2) goto label_0x15233c;
    goto label_0x152684;

label_0x15233c: ;
    r137 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r138 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2b0, 16);
    if (!r138) goto label_0x152500;

label_0x152380: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x152390;
    r139 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x152390: ;
    r140 = hook_or_fn_0x150878(v8[0]);
    if (!r140) goto label_0x1523bc;
    r141 = hook_or_fn_0x1531ac(r140);
    if (!(r141 & 1)) goto label_0x1523c8;

label_0x1523bc: ;
    if (!0) goto label_0x15247c;
    r142 = DYMsg(0, @selector(addObject:), v8[0]);
    goto label_0x1524c0;

label_0x1523c8: ;
    if (!0) goto label_0x1523e0;
    r143 = DYMsg(0, @selector(copy));
    r144 = DYMsg(0, @selector(setPayload:), r143);
    r145 = DYMsg(r137, @selector(addObject:), 0);
    r146 = DYMsg(objc_getClass("DISortItem"), @selector(new));
    r147 = DYMsg(r146, @selector(setRootComment:), r140);
    r148 = hook_or_fn_0x152bfc(r140, r140);
    r149 = DYMsg(r146, @selector(setKey:), r148);
    r150 = DYMsg(arg0, @selector(rowOrder));
    r151 = DYMsg(r146, @selector(key));
    r152 = DYMsg(r150, @selector(orderForKey:), r151);
    r153 = DYMsg(r146, @selector(setOrigOrder:), r152);
    r154 = hook_or_fn_0x152ca4(r140, r152);
    r155 = DYMsg(r146, @selector(setMovable:), r154);
    r156 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), v8[0]);
    goto label_0x1524c0;
    r157 = DYMsg(objc_getClass("DISortItem"), @selector(new));
    r158 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2a8, 1);
    r159 = DYMsg(r157, @selector(setPayload:), r158);
    r160 = DYMsg(r157, @selector(setMovable:), 0);
    r161 = DYMsg(r137, @selector(addObject:), r157);
    if ((0 + 1) < r138) goto label_0x152384;
    r162 = DYMsg(r135, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2b0, 16);
    if (r162) goto label_0x152380;
    if (!r146) goto label_0x1524f8;
    r163 = DYMsg(r156, @selector(copy));
    r164 = DYMsg(r146, @selector(setPayload:), r163);
    r165 = DYMsg(r137, @selector(addObject:), r146);

label_0x1524f8: ;
    goto label_0x15250c;

label_0x15250c: ;
    r166 = hook_or_fn_0x152e50(r137, arg2, 0, (v29 - 0xe0));
    if (!w4) goto label_0x152654;
    if (!r166) goto label_0x152654;
    r167 = DYMsg(r135, @selector(count));
    r168 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r167);
    r169 = DYMsg(r166, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x228, 16);
    if (!r169) goto label_0x1525bc;

label_0x152580: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x152590;
    r170 = DYCallSDK(objc_enumerationMutation, r166);

label_0x152590: ;
    r171 = DYMsg(r168, @selector(addObjectsFromArray:), v8[0]);
    if ((0 + 1) < r169) goto label_0x152584;
    r172 = DYMsg(r166, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x228, 16);
    if (r172) goto label_0x152580;
    if (!v8[0]) goto label_0x152648;
    if (!r168) goto label_0x152648;
    r173 = DYCallSDK(NSSelectorFromString, @"replaceByModels:animated:sync:", &local_0xa0, &local_0x228);
    r174 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r173, &local_0xa0, &local_0x228);
    if (!(r174 & 1)) goto label_0x152610;
    r175 = DYMsg(v8[0], @selector(class));
    r176 = DYCallSDK(class_getInstanceMethod, r175, r173, &local_0xa0, &local_0x228);
    r177 = hook_or_fn_0x152830(r176, @[@"@", @"Bc", @"Bc"], &local_0xa0, &local_0x228);
    if (!r177) goto label_0x152610;
    r178 = DYMsg(v8[0], r173, r168);
    goto label_0x152648;

label_0x152610: ;
    r179 = DYCallSDK(NSSelectorFromString, @"replaceByModels:");
    r180 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r179);
    if (!(r180 & 1)) goto label_0x152648;
    r181 = DYMsg(v8[0], @selector(class));
    r182 = DYCallSDK(class_getInstanceMethod, r181, r179);
    r183 = hook_or_fn_0x152830(r182, @[@"@"]);
    if (!r183) goto label_0x152648;
    r184 = DYMsg(v8[0], r179, r168);

label_0x152654: ;
    if ((0 + 1) < v8[0]) goto label_0x1522f4;
    r185 = DYMsg(r106, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x330, 16);
    if (r185) goto label_0x1522ec;
    goto label_0x1526d0;

label_0x1526a8: ;
    if (!v8[0]) goto label_0x15270c;
    if (r185) goto label_0x15270c;
    r186 = DYMsg(arg0, @selector(setLastEligibleCount:), 0);
    *v8[0] = 0;
    goto label_0x1527f8;

label_0x1526c8: ;
    r187 = DYMsg(arg0, @selector(setLastEligibleCount:), ((0 > 0) ? DYVal(0 ) : DYVal(0)));
    r188 = DYMsg(arg0, @selector(lastEligibleCount));
    *0 = r188;
    *v9 = 0;
    goto label_0x1527f8;

label_0x15270c: ;
    r189 = hook_or_fn_0x152e50(r105, arg2, 1, (v29 - 0xe0));
    r190 = DYMsg(arg0, @selector(setLastEligibleCount:), ((v8[0] != 0) ? DYVal(0 ) : DYVal(v8)));
    r191 = DYMsg(arg0, @selector(lastEligibleCount));
    *v8 = r191;
    if (!r189) goto label_0x1527dc;
    r192 = DYMsg(r189, @selector(count));
    r193 = DYMsg(arg1, @selector(count));
    if (r192 != r193) goto label_0x1527c8;
    r194 = DYMsg(r189, @selector(count));
    if (0 >= r194) goto label_0x1527e8;
    r195 = DYMsg(r189, @selector(objectAtIndexedSubscript:), 0);
    r196 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), 0);
    if (r195 == r196) goto label_0x152780;
    goto label_0x1527f4;

label_0x1527dc: ;
    goto label_0x1527f4;
    if (stack_chk_guard != v8) goto label_0x15282c;
    return 0;

label_0x15282c: ;

label_0x15194c: ;
label_0x151950: ;
label_0x151958: ;
label_0x151ad0: ;
label_0x151b80: ;
label_0x151c68: ;
label_0x151d74: ;
label_0x151dc8: ;
label_0x151dd8: ;
label_0x151e48: ;
label_0x151ee8: ;
label_0x151ffc: ;
label_0x1521d4: ;
label_0x1521f4: ;
label_0x15220c: ;
label_0x15224c: ;
label_0x152250: ;
label_0x152264: ;
label_0x15229c: ;
label_0x152384: ;
label_0x1523e0: ;
label_0x15247c: ;
label_0x1524c0: ;
label_0x152500: ;
label_0x152584: ;
label_0x1525bc: ;
label_0x152648: ;
label_0x152684: ;
label_0x1526d0: ;
label_0x152780: ;
label_0x1527c8: ;
label_0x1527e8: ;
label_0x1527f4: ;
label_0x1527f8: ;
label_0x152800: ;
label_0x152808: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DICommentSortPanel

@implementation DICommentSortPanel

// [0x14ef34..0x14f15c]
- (void)handleSortButtonTap:(id)handleSortButtonTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x48, local_0x80;
    DYVal v29;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(handleSortButtonTap, @selector(superview));
    if (!r3) goto label_0x14ef88;
    goto label_0x14efac;

label_0x14ef88: ;
    r4 = DYMsg(self, @selector(containerVC));
    r5 = DYMsg(r4, @selector(view));
    r6 = DYMsg(self, @selector(containerVC));
    r7 = hook_or_fn_0x14ff84(r5, r6);
    r8 = DYMsg(self, @selector(containerVC));
    r9 = hook_or_fn_0x14fc88(r8, r6);
    if (!r9) goto label_0x14f038;
    r10 = DYMsg(r9, @selector(workID));
    r11 = hook_or_fn_0x14fea0(r10, r6);
    r12 = DYMsg(r9, @selector(workID));
    r13 = hook_or_fn_0x14ff18(r12, r6);
    goto label_0x14f040;

label_0x14f038: ;

label_0x14f040: ;
    *(v29 - 0x70) = /* weak */ self;
    r14 = DYMsg(objc_getClass("DICommentSortPopoverOverlay"), @selector(presentFromButton:dark:currentMode:currentRegion:onSelectMode:onPickRegion:onResetAll:), handleSortButtonTap, r7, 0, 0, &local_0x80, &local_0x48, &hook_or_fn_0x15116c);
    return;
    r15 = __Unwind_Resume(handleSortButtonTap, (v29 - 0x70), handleSortButtonTap, r7);

label_0x14efac: ;
    return;
}

// [0x14f15c..0x14f1e0]
- (id)ensureButton {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(sortButton));
    if (r1) goto label_0x14f1d0;
    r2 = DYMsg(DYMsg(objc_getClass("DICommentSortButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 24, 24));
    r3 = DYMsg(r2, @selector(setAccessibilityIdentifier:), @"DYinsCommentSortButton");
    r4 = DYMsg(r2, @selector(setAccessibilityLabel:), @"评论排序");
    r5 = DYMsg(r2, @selector(addTarget:action:forControlEvents:), self, @selector(handleSortButtonTap:), 64);
    r6 = DYMsg(self, @selector(setSortButton:), r2);

label_0x14f1d0: ;
    return DYMsg(self, @selector(sortButton));
}

// [0x14f1e0..0x14f234]
- (void)scheduleLayout {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(layoutScheduled));
    if ((r1 & 1)) goto label_0x14f22c;
    r2 = DYMsg(self, @selector(setLayoutScheduled:), 1);
    *(v29 - 0x18) = /* weak */ self;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x14f22c: ;
    return;
}

// [0x14f234..0x14fa7c] // Keys: DYInsCommentSortEnabled
- (void)layoutNow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal local_0x100, local_0x180, local_0x200, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v30, v4, v8, w9;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DKPrefBool(@"DYInsCommentSortEnabled", v30);
    if (!(r1 & 1)) goto label_0x14f3bc;
    r2 = DYMsg(self, @selector(containerVC));
    if (!r2) goto label_0x14f424;
    r3 = DYMsg(r2, @selector(isViewLoaded));
    if (!r3) goto label_0x14f424;
    r4 = DYMsg(r2, @selector(view));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x14f420;
    r6 = DYMsg(r2, @selector(view));
    r7 = DYMsg(r6, @selector(isHidden));
    if ((r7 & 1)) goto label_0x14f424;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r10 = DYMsg(r2, @selector(view));
    r11 = hook_or_fn_0x14fb34(r10, 0, r8, r9);
    r12 = DYMsg(r8, @selector(firstObject));
    r13 = DYMsg(r9, @selector(firstObject));
    if (!r12) goto label_0x14f3e0;
    r14 = DYMsg(r12, @selector(superview));
    if (!r14) goto label_0x14f3e0;
    r15 = DYMsg(r12, @selector(superview));
    r16 = DYMsg(r12, @selector(frame));
    r17 = DYCallSDK(CGRectGetWidth, r16, 0, r8, r9);
    if (d0 > 16) goto label_0x14f384;
    r18 = DYCallSDK(CGRectGetHeight, r17, 0, r8, r9);
    if (d0 <= 16) goto label_0x14f43c;

label_0x14f384: ;
    r19 = DYMsg(self, @selector(sortButton));
    if (!r19) goto label_0x14f3b4;

label_0x14f39c: ;
    r20 = DYMsg(self, @selector(sortButton));
    r21 = DYMsg(r20, @selector(setHidden:), 1);

label_0x14f3b4: ;
    goto label_0x14f410;
    if (stack_chk_guard != v8) goto label_0x14fa78;
    DYMsg(self, @selector(detach));
    return;

label_0x14f3e0: ;
    r22 = DYMsg(self, @selector(sortButton));
    if (!r22) goto label_0x14f414;
    r23 = DYMsg(self, @selector(sortButton));
    r24 = DYMsg(r23, @selector(setHidden:), 1);

label_0x14f410: ;
    if (stack_chk_guard != v8) goto label_0x14fa78;
    return;

label_0x14f43c: ;
    r25 = DYMsg(r15, @selector(subviews));
    r26 = DYMsg(r25, @selector(copy));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x200, 16);
    if (!r27) goto label_0x14f4d8;

label_0x14f478: ;

label_0x14f47c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x14f48c;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x14f48c: ;
    r29 = DYMsg(objc_getClass("DICommentSortButton"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x14f4c0;
    r31 = DYMsg(self, @selector(sortButton));
    if (v8[0] == r31) goto label_0x14f4c0;
    r32 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r27) goto label_0x14f47c;
    r33 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x200, 16);
    if (r33) goto label_0x14f478;
    if (!r13) goto label_0x14f558;
    r34 = DYMsg(r13, @selector(superview));
    if (!r34) goto label_0x14f55c;
    r35 = DYMsg(r13, @selector(superview));
    r36 = DYMsg(r13, @selector(frame));
    r37 = DYMsg(r35, @selector(convertRect:toView:), (0 + 1), &local_0x200);
    r38 = DYCallSDK(CGRectGetMinX, r35, r29, (0 + 1), &local_0x200);
    r39 = DYCallSDK(CGRectGetMaxX, r38, r29, (0 + 1), &local_0x200);
    goto label_0x14f55c;

label_0x14f558: ;
    r40 = DYCallSDK(CGRectGetWidth);
    r41 = DYCallSDK(CGRectGetHeight, r40);
    r42 = DYCallSDK(CGRectGetMinX, r41);
    r43 = DYCallSDK(CGRectGetMinY, r42);

label_0x14f5c0: ;
    if (w9 == 3) goto label_0x14f714;
    r44 = DYMsg((0 + 1), @selector(subviews));
    r45 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r45) goto label_0x14f708;

label_0x14f600: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x14f610;
    r46 = DYCallSDK(objc_enumerationMutation, r44);

label_0x14f610: ;
    if (v8[0] == r12) goto label_0x14f6ac;
    r47 = DYMsg(self, @selector(sortButton));
    if (v8[0] == r47) goto label_0x14f6ac;
    r48 = DYMsg(objc_getClass("DICommentSortButton"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r48);
    if ((r49 & 1)) goto label_0x14f6ac;
    r50 = DYMsg(v8[0], @selector(isHidden));
    if ((r50 & 1)) goto label_0x14f6ac;
    r51 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x14f6ac;
    r52 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r52);
    if (!(r53 & 1)) goto label_0x14f6ac;
    r54 = DYMsg(v8[0], @selector(frame));
    r55 = DYCallSDK(CGRectIntersection, r54, r52);
    r56 = DYCallSDK(CGRectIsNull, r55, r52);
    if ((r56 & 1)) goto label_0x14f6ac;
    r57 = DYCallSDK(CGRectGetWidth, r56, r52);
    if (d0 <= d9) goto label_0x14f6ac;
    r58 = DYCallSDK(CGRectGetHeight, r57, r52);
    if (d0 > d9) goto label_0x14f6c8;
    if ((0 + 1) < r45) goto label_0x14f604;
    r59 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r59) goto label_0x14f600;
    goto label_0x14f708;
    r60 = DYMsg(v8[0], @selector(frame));
    r61 = DYCallSDK(CGRectGetMinX, r60, r52, &local_0x80, &local_0x180);
    goto label_0x14f5c0;
    r62 = DYCallSDK(CGRectGetMinX, r44, r52, &local_0x80, &local_0x180);
    if ((((d0 - d14) - d1) + ((d0 - d14) - d1)) <= 8) goto label_0x14f748;
    r63 = DYMsg(self, @selector(sortButton));
    if (r63) goto label_0x14f39c;
    goto label_0x14f3b4;

label_0x14f748: ;
    r64 = DYMsg(self, @selector(ensureButton));
    r65 = DYMsg(r64, @selector(superview));
    if (r65 == (*DYVal(v8))) goto label_0x14f780;
    r66 = DYMsg(r64, @selector(removeFromSuperview));
    r67 = DYMsg((*DYVal(v8)), @selector(addSubview:), r64);

label_0x14f780: ;
    r68 = DYMsg(r64, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r69 = DYMsg(r64, @selector(setHidden:), 0);
    r70 = DYMsg(r12, @selector(alpha));
    r71 = DYMsg(r64, @selector(setAlpha:), d0);
    r72 = DYMsg((*DYVal(v8)), @selector(bringSubviewToFront:), r64);
    r73 = DYCallSDK(CGRectGetMinX, r72, r64);
    r74 = DYMsg((*DYVal(v8)), @selector(subviews));
    r75 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r75) goto label_0x14f950;

label_0x14f7f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x14f808;
    r76 = DYCallSDK(objc_enumerationMutation, r74);

label_0x14f808: ;
    if (v8[0] == r64) goto label_0x14f938;
    r77 = DYMsg(objc_getClass("DICommentSortButton"), @selector(class));
    r78 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r77);
    if ((r78 & 1)) goto label_0x14f938;
    r79 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r79);
    if ((r80 & 1)) goto label_0x14f938;
    r81 = DYMsg(v8[0], @selector(isHidden));
    if ((r81 & 1)) goto label_0x14f938;
    r82 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x14f938;
    r83 = DYMsg(v8[0], @selector(frame));
    r84 = DYCallSDK(CGRectGetHeight, r83, r79);
    if (d0 <= 2) goto label_0x14f938;
    r85 = DYCallSDK(CGRectGetHeight, r84, r79);
    r86 = DYCallSDK(CGRectGetHeight, r85, r79);
    if (d9 > (d0 * 2)) goto label_0x14f938;
    r87 = DYCallSDK(CGRectGetMaxY, r86, r79);
    r88 = DYCallSDK(CGRectGetMinY, r87, r79);
    if (d9 ls ((d0 * 2) + 2)) goto label_0x14f938;
    r89 = DYCallSDK(CGRectGetMinY, r88, r79);
    r90 = DYCallSDK(CGRectGetMaxY, r89, r79);
    if (d9 >= (((d0 * 2) + 2) + -2)) goto label_0x14f938;
    r91 = DYCallSDK(CGRectGetMinX, r90, r79);
    if ((((d0 * 2) + 2) + -2) <= -2) goto label_0x14f938;
    r92 = DYCallSDK(CGRectGetMaxX, r91, r79);
    if ((((d0 * 2) + 2) + -2) <= -2) goto label_0x14f938;
    r93 = DYCallSDK(CGRectGetMinX, r92, r79);
    if (d2 < 24) goto label_0x14f938;
    r94 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(24, -2, d2, d3));
    r95 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r96 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r95);
    if (!(r96 & 1)) goto label_0x14f938;
    r97 = DYMsg(v8[0], @selector(setLineBreakMode:), 4);
    if ((0 + 1) < r75) goto label_0x14f7fc;
    r98 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r98) goto label_0x14f7f8;
    r99 = hook_or_fn_0x14fc88(r74, r95, &local_0x40, &local_0x100);
    if (!r99) goto label_0x14f98c;
    r100 = DYMsg(r99, @selector(workID));
    r101 = hook_or_fn_0x14fea0(r100, r95, &local_0x40, &local_0x100);
    goto label_0x14f990;

label_0x14f98c: ;

label_0x14f990: ;
    r102 = DYMsg(r64, @selector(setActiveMode:), v2);
    if (!r99) goto label_0x14f9cc;
    r103 = DYMsg(r99, @selector(workID));
    r104 = hook_or_fn_0x14ff18(r103);
    goto label_0x14f9d0;

label_0x14f9cc: ;

label_0x14f9d0: ;
    r105 = DYMsg(r64, @selector(setActiveRegion:), 0);
    if (!r99) goto label_0x14f9e8;
    r106 = DYMsg(r64, @selector(setAnchorReference:), r12);
    r107 = hook_or_fn_0x14ff84((0 + 1), r12);
    r108 = hook_or_fn_0x1500f4(r12, r12);
    if (!r108) goto label_0x14fa24;
    goto label_0x14fa38;

label_0x14fa24: ;
    r109 = hook_or_fn_0x1500f4(r13);
    r110 = DYMsg(r12, @selector(layer));
    r111 = DYMsg(r110, @selector(cornerRadius));
    r112 = DYMsg(r64, @selector(refreshAppearanceWithDarkStyle:anchorBg:cornerRadius:), r107, r109, v4);
    goto label_0x14f3b4;

label_0x14fa78: ;

label_0x14f3bc: ;
label_0x14f414: ;
label_0x14f420: ;
label_0x14f424: ;
label_0x14f4c0: ;
label_0x14f4d8: ;
label_0x14f55c: ;
label_0x14f604: ;
label_0x14f6ac: ;
label_0x14f6c8: ;
label_0x14f708: ;
label_0x14f714: ;
label_0x14f7fc: ;
label_0x14f938: ;
label_0x14f950: ;
label_0x14f9e8: ;
label_0x14fa38: ;
    return;
}

// [0x14fa7c..0x14fad0]
- (void)detach {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(sortButton));
    if (!r1) goto label_0x14fac8;
    r2 = DYMsg(self, @selector(sortButton));
    r3 = DYMsg(r2, @selector(removeFromSuperview));
    DYMsg(self, @selector(setSortButton:), 0);
    return;

label_0x14fac8: ;
    return;
}

// [0x14fad0..0x14fae4]
- (id)containerVC {
    return self->_containerVC;
}

// [0x14fae4..0x14fae8]
- (void)setContainerVC:(id)containerVC {
    self->_containerVC = containerVC;
    return;
}

// [0x14fae8..0x14faec]
- (id)sortButton {
    return self->_sortButton;
}

// [0x14faec..0x14fb08]
- (void)setSortButton:(id)sortButton {
    self->_sortButton = sortButton;
    return;
}

// [0x14fb08..0x14fb0c]
- (BOOL)layoutScheduled {
    return self->_layoutScheduled;
}

// [0x14fb0c..0x14fb10]
- (void)setLayoutScheduled:(BOOL)layoutScheduled {
    self->_layoutScheduled = layoutScheduled;
    return;
}

// [0x14fb10..0x14fb14]
- (BOOL)visible {
    return self->_visible;
}

// [0x14fb14..0x14fb18]
- (void)setVisible:(BOOL)visible {
    self->_visible = visible;
    return;
}


@end
