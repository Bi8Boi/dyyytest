// ============================================================================
//  DISearchEntry.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISearchEntry : NSObject
//  Layout    : Binary Class @ 0x889558 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 10 helper/hook funcs
//  Pref Keys : DYInsOrbit
//  Class Refs: AWESettingItemModel, AWESettingSectionModel, DISettingsPage, DISettingsRow, DISettingsRowCell, DISettingsViewController, NSMutableArray, NSMutableDictionary (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4bf338..0x4bf36c] // GlobalBlock struct @ 0x7502c8 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x4bf338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x8910a0 = r1;
    return g_data_0x8910a0;
}

// [0x4bf36c..0x4bf430]
DYVal hook_or_fn_0x4bf36c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg0[0x20], @selector(searchCardView));
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setBorderWidth:), 0.5);
    r4 = hook_or_fn_0x4b1798(r1, arg1, arg2, arg3);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(arg0[0x20], @selector(searchCardView));
    r7 = DYMsg(r6, @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderColor:), r5);
    r9 = DYMsg(arg0[0x20], @selector(searchCardView));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setShadowOpacity:), r5);
    return r9;
}

// [0x4bf430..0x4bf510]
DYVal hook_or_fn_0x4bf430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(arg0[0x20], @selector(searchCardView));
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setBorderWidth:), 1);
    r4 = hook_or_fn_0x4be7f4(r1, arg1, arg2, arg3);
    r5 = DYMsg(r4, @selector(colorWithAlphaComponent:), arg2);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(arg0[0x20], @selector(searchCardView));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(setBorderColor:), r6);
    r10 = DYMsg(arg0[0x20], @selector(searchCardView));
    r11 = DYMsg(r10, @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowOpacity:), r6);
    return r10;
}

// [0x4bf510..0x4bf5ac] // Refs: AWESettingSectionModel
DYVal hook_or_fn_0x4bf510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (g_data_0x8910c8) goto label_0x4bf548;
    g_data_0x8910c8 = DYCallSDK(objc_getClass, "AWESettingSectionModel");
    r1 = DYMsg(DYMsg(DYCallSDK(objc_getClass, "AWESettingSectionModel"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setSectionHeaderTitle:), arg0);
    r3 = DYMsg(arg0, @selector(length));
    r4 = DYMsg(r1, @selector(setSectionHeaderHeight:), arg0);
    r5 = DYMsg(r1, @selector(setSectionFooterTitle:), arg1);
    r6 = DYMsg(r1, @selector(setType:), 0);
    r7 = DYMsg(r1, @selector(setItemArray:), arg2);
    return r1;

label_0x4bf548: ;
    return (DYVal)DYVal();
}

// [0x4bf5ac..0x4bfb40] // Keys: DYInsOrbit | Refs: DISearchEntry, DISettingsPage, DISettingsRow, NSString
DYVal hook_or_fn_0x4bf5ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x120, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v4, v8;
    r1 = hook_or_fn_0x4bf23c(v4, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r2) goto label_0x4bfb08;

label_0x4bf62c: ;

label_0x4bf630: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4bf640;
    r3 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x4bf640: ;
    r4 = DYMsg(v8[0], @selector(header));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x4bf67c;
    r6 = DYMsg(v8[0], @selector(header));
    goto label_0x4bf684;

label_0x4bf67c: ;
    r7 = DYMsg(arg1, @selector(length));
    if (!r7) goto label_0x4bf6c8;
    r8 = DYMsg(@"", @selector(length));
    if (!r8) goto label_0x4bf6c8;
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    goto label_0x4bf6d0;

label_0x4bf6c8: ;
    r10 = DYMsg(v8[0], @selector(rows));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x120, 16);
    if (!r11) goto label_0x4bfad4;

label_0x4bf710: ;

label_0x4bf714: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4bf724;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x4bf724: ;
    r13 = DYMsg(objc_getClass("DISettingsRow"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x4bfa00;
    r15 = DYMsg(v8[0], @selector(key));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x4bfab0;
    r17 = DYMsg(v8[0], @selector(key));
    r18 = DYMsg(arg3, @selector(containsObject:), r17);
    if ((r18 & 1)) goto label_0x4bfab4;
    r19 = DYMsg(arg2, @selector(disabled));
    if ((r19 & 1)) goto label_0x4bfab4;
    r20 = DYMsg(v8[0], @selector(key));
    r21 = DYMsg(r20, @selector(hasPrefix:), @"TukiKingDYhelperOrbit");
    if ((r21 & 1)) goto label_0x4bfab0;
    r22 = DYMsg(v8[0], @selector(key));
    r23 = DYMsg(r22, @selector(hasPrefix:), @"DYInsOrbit");
    if ((r23 & 1)) goto label_0x4bfaa8;
    r24 = DYMsg(v8[0], @selector(key));
    r25 = DYMsg(r24, @selector(hasPrefix:), @"TKPureOrbit");
    if ((r25 & 1)) goto label_0x4bfab4;
    r26 = DYMsg(v8[0], @selector(key));
    r27 = DYMsg(r1, @selector(objectForKeyedSubscript:), r26);
    if (!r27) goto label_0x4bfab0;
    r28 = (r27[0x10])(r27, r13, r26);
    if (!r28) goto label_0x4bfaa8;
    r29 = DYMsg(v8[0], @selector(key));
    r30 = DYMsg(arg3, @selector(addObject:), r29);
    r31 = DYMsg(v8[0], @selector(icon));
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x4bf8d8;
    r33 = DYMsg(v8[0], @selector(icon));
    r34 = DYMsg(r28, @selector(setSvgIconImageName:), r33);
    r35 = DYMsg(v8[0], @selector(icon));
    r36 = DYCallSDK(objc_setAssociatedObject, r28, 0x88bf53, r35, 3);
    r37 = DYMsg(r28, @selector(setColorStyle:), 2);
    r38 = DYCallSDK(objc_setAssociatedObject, r28, 0x88bf52, kCFBooleanTrue, 1);
    r39 = DYMsg(objc_getClass("DISearchEntry"), @selector(new));
    r40 = DYMsg(r39, @selector(setItem:), r28);
    r41 = DYMsg(r39, @selector(setCategoryPath:), v8);
    r42 = DYMsg(r39, @selector(setTargetPage:), arg2);
    r43 = DYMsg(r28, @selector(detail));
    r44 = DYMsg(r28, @selector(title));
    r45 = DYMsg(v8[0], @selector(key));
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@ %@ %@");
    r47 = DYMsg(r46, @selector(lowercaseString));
    r48 = DYMsg(r39, @selector(setSearchableText:), r47);
    r49 = DYCallSDK(objc_setAssociatedObject, r28, 0x88bf50, r39, 1);
    r50 = DYMsg(v4, @selector(addObject:), r39);
    goto label_0x4bfaa8;

label_0x4bfa00: ;
    r51 = DYMsg(objc_getClass("DISettingsPage"), @selector(class));
    r52 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r51);
    if (!(r52 & 1)) goto label_0x4bfab8;
    r53 = DYMsg(v8[0], @selector(disabled));
    if ((r53 & 1)) goto label_0x4bfab4;
    r54 = DYMsg(v8[0], @selector(title));
    r55 = DYMsg(r54, @selector(isEqualToString:), @"环绕收纳");
    if ((r55 & 1)) goto label_0x4bfab4;
    r56 = DYMsg(v8[0], @selector(title));
    r57 = DYMsg(r56, @selector(length));
    if (!r57) goto label_0x4bfa78;
    r58 = DYMsg(v8[0], @selector(title));
    goto label_0x4bfa80;

label_0x4bfa78: ;
    r59 = DYMsg(v8[0], @selector(sections));
    r60 = hook_or_fn_0x4bf5ac(r59, arg1, v8[0], arg3);
    if ((0 + 1) < r11) goto label_0x4bf714;
    r61 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x120, 16);
    if (r61) goto label_0x4bf710;
    if ((0 + 1) < r2) goto label_0x4bf630;
    r62 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r62) goto label_0x4bf62c;

label_0x4bfb08: ;
    if (stack_chk_guard != v8) goto label_0x4bfb3c;
    return arg0;

label_0x4bfb3c: ;

label_0x4bf684: ;
label_0x4bf6d0: ;
label_0x4bf8d8: ;
label_0x4bfa80: ;
label_0x4bfaa8: ;
label_0x4bfab0: ;
label_0x4bfab4: ;
label_0x4bfab8: ;
label_0x4bfad4: ;
    return (DYVal)DYVal();
}

// [0x4bfbb4..0x4bfc90] // Refs: DISettingsViewController
DYVal hook_or_fn_0x4bfbb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x30)) goto label_0x4bfc84;
    if (!arg0[0x20]) goto label_0x4bfc7c;
    r1 = DYMsg(arg0[0x20], @selector(disabled));
    if ((r1 & 1)) goto label_0x4bfc7c;
    r2 = DYMsg(*(arg0 + 0x30), @selector(navigationController));
    if (!r2) goto label_0x4bfc7c;
    r3 = DYMsg(arg0[0x20], @selector(sections));
    r4 = hook_or_fn_0x4bfc90(r3, arg1, arg2, arg3);
    r5 = DYMsg(arg0[0x20], @selector(title));
    r6 = DYMsg(DYMsg(objc_getClass("DISettingsViewController"), @selector(alloc)), @selector(initWithTitle:sections:note:isRoot:), r5, r4, 0, 0);
    r7 = DYMsg(r6, @selector(setHighlightKey:), arg0[0x28]);
    r8 = DYMsg(*(arg0 + 0x30), @selector(navigationController));
    r9 = DYMsg(r8, @selector(pushViewController:animated:), r6, 1);
    goto label_0x4bfc84;
    r10 = DYMsg(*(arg0 + 0x30), @selector(scrollToAndHighlightKey:), r8[0x28]);

label_0x4bfc84: ;
    return *(arg0 + 0x30);

label_0x4bfc7c: ;
    return (DYVal)DYVal();
}

// [0x4bfc90..0x4c010c] // Refs: DISettingsPage, DISettingsRow, NSMutableArray
DYVal hook_or_fn_0x4bfc90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x100, local_0x40, local_0x80, local_0xc8, local_0xf8;
    DYVal stack_chk_guard, v10, v2, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x4bf23c(r1, v30, arg2, arg3);
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (!r3) goto label_0x4c00c8;

label_0x4bfcfc: ;

label_0x4bfd00: ;
    if ((*DYVal(v8)) == (*DYVal(r3))) goto label_0x4bfd18;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x4bfd18: ;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(r5, @selector(rows));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r7) goto label_0x4c0034;

label_0x4bfd60: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4bfd70;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x4bfd70: ;
    r9 = DYMsg(objc_getClass("DISettingsRow"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x4bfe44;
    r11 = DYMsg(v8[0], @selector(key));
    r12 = DYMsg(r2, @selector(objectForKeyedSubscript:), r11);
    if (!r12) goto label_0x4bff38;
    r13 = (r12[0x10])(r12, r9, r11);
    if (!r13) goto label_0x4bff3c;
    r14 = DYMsg(v8[0], @selector(icon));
    r15 = DYMsg(r14, @selector(length));
    if (((r15 == 0) & 1)) goto label_0x4bff3c;
    r16 = DYMsg(v8[0], @selector(icon));
    r17 = DYMsg(r13, @selector(setSvgIconImageName:), r16);
    r18 = DYMsg(v8[0], @selector(icon));
    r19 = DYCallSDK(objc_setAssociatedObject, r13, 0x88bf53, r18, 3);
    goto label_0x4bff3c;

label_0x4bfe44: ;
    r20 = DYMsg(objc_getClass("DISettingsPage"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r20);
    if (!(r21 & 1)) goto label_0x4c001c;
    r22 = DYMsg(v8[0], @selector(title));
    r23 = DYMsg(v8[0], @selector(title));
    r24 = hook_or_fn_0x4c010c(r22, r23, 26, @"page");
    r25 = DYMsg(v8[0], @selector(icon));
    r26 = DYMsg(r25, @selector(length));
    if (((r26 == 0) & 1)) goto label_0x4bff0c;
    r27 = DYMsg(v8[0], @selector(icon));
    r28 = DYMsg(r24, @selector(setSvgIconImageName:), r27);
    r29 = DYMsg(v8[0], @selector(icon));
    r30 = DYCallSDK(objc_setAssociatedObject, r24, 0x88bf53, r29, 3);
    r31 = DYMsg(v8[0], @selector(disabled));
    if (!r31) goto label_0x4bff48;
    r32 = DYMsg(v8[0], @selector(disabledDetail));
    goto label_0x4bff80;

label_0x4bff38: ;
    goto label_0x4bfff4;

label_0x4bff48: ;
    r33 = DYMsg(v8[0], @selector(title));
    r34 = DYMsg(r33, @selector(isEqualToString:), @"交流与支持");

label_0x4bff80: ;
    r35 = DYMsg(0, @selector(setDetail:), v2);
    r36 = DYMsg(v8[0], @selector(disabled));
    if (!r36) goto label_0x4bff9c;
    r37 = DYMsg(0, @selector(setIsEnable:), 0);

label_0x4bff9c: ;
    *&local_0xf8 = /* weak */ 0;
    r38 = DYMsg(0, @selector(setCellTappedBlock:), &local_0xc8);

label_0x4bfff4: ;
    if (!0) goto label_0x4c001c;
    r39 = DYMsg(0, @selector(setColorStyle:), 2);
    r40 = DYCallSDK(objc_setAssociatedObject, 0, 0x88bf52, kCFBooleanTrue, 1);
    r41 = DYMsg(r5, @selector(addObject:), 0);
    if ((0 + 1) < r7) goto label_0x4bfd64;
    r42 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r42) goto label_0x4bfd60;
    r43 = DYMsg(r5, @selector(count));
    if (!r43) goto label_0x4c00a4;
    r44 = DYMsg(r43, @selector(header));
    r45 = DYMsg(r44, @selector(footer));
    r46 = hook_or_fn_0x4bf510(r44, r45, r5, &local_0x100);
    r47 = DYMsg(r44, @selector(collapsible));
    if (!r47) goto label_0x4c0098;
    r48 = DYCallSDK(objc_setAssociatedObject, r46, 0x88bf51, kCFBooleanTrue, 1);

label_0x4c0098: ;
    r49 = DYMsg(r1, @selector(addObject:), r46);
    if ((v10 + 1) < v8) goto label_0x4bfd00;
    r50 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (r50) goto label_0x4bfcfc;
    if (stack_chk_guard != r50) goto label_0x4c00ec;
    return r1;

label_0x4c00ec: ;
    goto label_0x4c0108;
    r51 = __Unwind_Resume(&local_0xf8);

label_0x4bfd64: ;
label_0x4bff0c: ;
label_0x4bff3c: ;
label_0x4c001c: ;
label_0x4c0034: ;
label_0x4c00a4: ;
label_0x4c00c8: ;
label_0x4c0108: ;
    return (DYVal)DYVal();
}

// [0x4c010c..0x4c01c4] // Refs: AWESettingItemModel
DYVal hook_or_fn_0x4c010c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (g_data_0x8910c0) goto label_0x4c0144;
    g_data_0x8910c0 = DYCallSDK(objc_getClass, "AWESettingItemModel");
    r1 = DYMsg(DYMsg(DYCallSDK(objc_getClass, "AWESettingItemModel"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setIdentifier:), arg0);
    r3 = DYMsg(r1, @selector(setTitle:), arg1);
    r4 = DYMsg(r1, @selector(setDetail:), @"");
    r5 = DYMsg(r1, @selector(setType:), 0);
    r6 = DYMsg(r1, @selector(setCellType:), arg2);
    r7 = DYMsg(r1, @selector(setColorStyle:), 2);
    r8 = DYMsg(r1, @selector(setIsEnable:), 1);
    r9 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bf52, kCFBooleanTrue, 1);
    if (!arg3) goto label_0x4c01ac;
    r10 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bf54, arg3, 3);
    return r1;

label_0x4c0144: ;
label_0x4c01ac: ;
    return (DYVal)DYVal();
}

// [0x4c01c4..0x4c02a8] // Refs: DISettingsViewController
DYVal hook_or_fn_0x4c01c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0[0x20], @selector(disabled));
    if (!(r1 & 1)) goto label_0x4c01ec;
    return r1;
    if (!(*DYVal(0x891058))) goto label_0x4c029c;
    if (!*(arg0 + 0x28)) goto label_0x4c029c;
    r2 = DYMsg(*(arg0 + 0x28), @selector(isEnable));
    if (!r2) goto label_0x4c029c;
    r3 = DYMsg(arg0[0x20], @selector(title));
    r4 = DYMsg(arg0[0x20], @selector(sections));
    r5 = hook_or_fn_0x4bfc90(r4, arg1, arg2, arg3);
    r6 = DYMsg(DYMsg(objc_getClass("DISettingsViewController"), @selector(alloc)), @selector(initWithTitle:sections:note:isRoot:), r3, r5, 0, 0);
    r7 = DYMsg((*DYVal(0x891058)), @selector(navigationController));
    if (!r7) goto label_0x4c0298;
    r8 = DYMsg((*DYVal(0x891058)), @selector(navigationController));
    r9 = DYMsg(r8, @selector(pushViewController:animated:), r6, 1);

label_0x4c029c: ;
    return (*DYVal(0x891058));

label_0x4c01ec: ;
label_0x4c0298: ;
    return (DYVal)DYVal();
}

// [0x4c02a8..0x4c047c] // Refs: DISettingsRowCell, UIView
DYVal hook_or_fn_0x4c02a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x40, local_0x8;
    DYVal v4;
    if (!*(arg0 + 0x28)) goto label_0x4c0470;
    r1 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    if (!r1) goto label_0x4c0470;
    r2 = DYMsg(arg0[0x20], @selector(section));
    r3 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r4 = DYMsg(r3, @selector(numberOfSections));
    if (r2 >= r4) goto label_0x4c0468;
    r5 = DYMsg(arg0[0x20], @selector(row));
    r6 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r7 = DYMsg(arg0[0x20], @selector(section));
    r8 = DYMsg(r6, @selector(numberOfRowsInSection:), r7);
    if (r5 >= r8) goto label_0x4c0470;
    r9 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r10 = DYMsg(r9, @selector(cellForRowAtIndexPath:), arg0[0x20]);
    r11 = DYMsg(objc_getClass("DISettingsRowCell"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, arg0[0x20], arg3);
    if (!(r12 & 1)) goto label_0x4c0460;
    r13 = DYMsg(r10, @selector(cardBg));
    r14 = DYMsg(r13, @selector(backgroundColor));
    r15 = hook_or_fn_0x4be7f4(r14, r11, arg0[0x20], arg3);
    r16 = DYMsg(r15, @selector(colorWithAlphaComponent:), arg0[0x20]);
    r17 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x40, &local_0x8, v4);

label_0x4c0460: ;
    goto label_0x4c046c;

label_0x4c0468: ;

label_0x4c046c: ;
    return *(arg0 + 0x28);

label_0x4c0470: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DISearchEntry

@implementation DISearchEntry

// [0x4bfb40..0x4bfb44]
- (id)item {
    return self->_item;
}

// [0x4bfb44..0x4bfb60]
- (void)setItem:(id)item {
    self->_item = item;
    return;
}

// [0x4bfb60..0x4bfb64]
- (id)searchableText {
    return self->_searchableText;
}

// [0x4bfb64..0x4bfb68]
- (void)setSearchableText:(id)searchableText {
    self->_searchableText = searchableText;
    return;
}

// [0x4bfb68..0x4bfb6c]
- (id)categoryPath {
    return self->_categoryPath;
}

// [0x4bfb6c..0x4bfb70]
- (void)setCategoryPath:(id)categoryPath {
    self->_categoryPath = categoryPath;
    return;
}

// [0x4bfb70..0x4bfb74]
- (id)targetPage {
    return self->_targetPage;
}

// [0x4bfb74..0x4bfb90]
- (void)setTargetPage:(id)targetPage {
    self->_targetPage = targetPage;
    return;
}


@end
