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
    r1 = [NSMutableDictionary dictionary];
    g_data_0x8910a0 = r1;
    return g_data_0x8910a0;
}

// [0x4bf36c..0x4bf430]
DYVal hook_or_fn_0x4bf36c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [arg0[0x20] searchCardView];
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setBorderWidth:0.5];
    r4 = hook_or_fn_0x4b1798(r1, arg1, arg2, arg3);
    r5 = [(id)r4 CGColor];
    r6 = [arg0[0x20] searchCardView];
    r7 = [(id)r6 layer];
    r8 = [(id)r7 setBorderColor:r5];
    r9 = [arg0[0x20] searchCardView];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setShadowOpacity:r5];
    return r9;
}

// [0x4bf430..0x4bf510]
DYVal hook_or_fn_0x4bf430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [arg0[0x20] searchCardView];
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setBorderWidth:1];
    r4 = hook_or_fn_0x4be7f4(r1, arg1, arg2, arg3);
    r5 = [(id)r4 colorWithAlphaComponent:arg2];
    r6 = [(id)r5 CGColor];
    r7 = [arg0[0x20] searchCardView];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 setBorderColor:r6];
    r10 = [arg0[0x20] searchCardView];
    r11 = [(id)r10 layer];
    r12 = [(id)r11 setShadowOpacity:r6];
    return r10;
}

// [0x4bf510..0x4bf5ac] // Refs: AWESettingSectionModel
DYVal hook_or_fn_0x4bf510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (g_data_0x8910c8) goto label_0x4bf548;
    g_data_0x8910c8 = DY_SDK_CALL(objc_getClass, "AWESettingSectionModel");
    r1 = [[DY_SDK_CALL(objc_getClass, "AWESettingSectionModel") alloc] init];
    r2 = [(id)r1 setSectionHeaderTitle:arg0];
    r3 = [(id)arg0 length];
    r4 = [(id)r1 setSectionHeaderHeight:arg0];
    r5 = [(id)r1 setSectionFooterTitle:arg1];
    r6 = [(id)r1 setType:0];
    r7 = [(id)r1 setItemArray:arg2];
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
    r2 = [(id)arg0 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x4bfb08;

label_0x4bf62c: ;

label_0x4bf630: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4bf640;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x4bf640: ;
    r4 = [v8[0] header];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x4bf67c;
    r6 = [v8[0] header];
    goto label_0x4bf684;

label_0x4bf67c: ;
    r7 = [(id)arg1 length];
    if (!r7) goto label_0x4bf6c8;
    r8 = [@"" length];
    if (!r8) goto label_0x4bf6c8;
    r9 = [NSString stringWithFormat:@"%@ · %@"];
    goto label_0x4bf6d0;

label_0x4bf6c8: ;
    r10 = [v8[0] rows];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0xa0 objects:&local_0x120 count:16];
    if (!r11) goto label_0x4bfad4;

label_0x4bf710: ;

label_0x4bf714: ;
    if ((*v8) == (*v8)) goto label_0x4bf724;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x4bf724: ;
    r13 = [DISettingsRow class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x4bfa00;
    r15 = [v8[0] key];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x4bfab0;
    r17 = [v8[0] key];
    r18 = [(id)arg3 containsObject:r17];
    if ((r18 & 1)) goto label_0x4bfab4;
    r19 = [(id)arg2 disabled];
    if ((r19 & 1)) goto label_0x4bfab4;
    r20 = [v8[0] key];
    r21 = [(id)r20 hasPrefix:@"TukiKingDYhelperOrbit"];
    if ((r21 & 1)) goto label_0x4bfab0;
    r22 = [v8[0] key];
    r23 = [(id)r22 hasPrefix:@"DYInsOrbit"];
    if ((r23 & 1)) goto label_0x4bfaa8;
    r24 = [v8[0] key];
    r25 = [(id)r24 hasPrefix:@"TKPureOrbit"];
    if ((r25 & 1)) goto label_0x4bfab4;
    r26 = [v8[0] key];
    r27 = [(id)r1 objectForKeyedSubscript:r26];
    if (!r27) goto label_0x4bfab0;
    r28 = (r27[0x10])(r27, r13, r26);
    if (!r28) goto label_0x4bfaa8;
    r29 = [v8[0] key];
    r30 = [(id)arg3 addObject:r29];
    r31 = [v8[0] icon];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x4bf8d8;
    r33 = [v8[0] icon];
    r34 = [(id)r28 setSvgIconImageName:r33];
    r35 = [v8[0] icon];
    r36 = DY_SDK_CALL(objc_setAssociatedObject, r28, 0x88bf53, r35, 3);
    r37 = [(id)r28 setColorStyle:2];
    r38 = DY_SDK_CALL(objc_setAssociatedObject, r28, 0x88bf52, kCFBooleanTrue, 1);
    r39 = [DISearchEntry new];
    r40 = [(id)r39 setItem:r28];
    r41 = [(id)r39 setCategoryPath:v8];
    r42 = [(id)r39 setTargetPage:arg2];
    r43 = [(id)r28 detail];
    r44 = [(id)r28 title];
    r45 = [v8[0] key];
    r46 = [NSString stringWithFormat:@"%@ %@ %@ %@"];
    r47 = [(id)r46 lowercaseString];
    r48 = [(id)r39 setSearchableText:r47];
    r49 = DY_SDK_CALL(objc_setAssociatedObject, r28, 0x88bf50, r39, 1);
    r50 = [(id)v4 addObject:r39];
    goto label_0x4bfaa8;

label_0x4bfa00: ;
    r51 = [DISettingsPage class];
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r51);
    if (!(r52 & 1)) goto label_0x4bfab8;
    r53 = [v8[0] disabled];
    if ((r53 & 1)) goto label_0x4bfab4;
    r54 = [v8[0] title];
    r55 = [(id)r54 isEqualToString:@"环绕收纳"];
    if ((r55 & 1)) goto label_0x4bfab4;
    r56 = [v8[0] title];
    r57 = [(id)r56 length];
    if (!r57) goto label_0x4bfa78;
    r58 = [v8[0] title];
    goto label_0x4bfa80;

label_0x4bfa78: ;
    r59 = [v8[0] sections];
    r60 = hook_or_fn_0x4bf5ac(r59, arg1, v8[0], arg3);
    if ((0 + 1) < r11) goto label_0x4bf714;
    r61 = [(id)r10 countByEnumeratingWithState:&local_0xa0 objects:&local_0x120 count:16];
    if (r61) goto label_0x4bf710;
    if ((0 + 1) < r2) goto label_0x4bf630;
    r62 = [(id)arg0 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xe0) count:16];
    if (r62) goto label_0x4bf62c;

label_0x4bfb08: ;
    if ((*stack_chk_guard) != v8) goto label_0x4bfb3c;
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
    r1 = [arg0[0x20] disabled];
    if ((r1 & 1)) goto label_0x4bfc7c;
    r2 = [(id)*(arg0 + 0x30) navigationController];
    if (!r2) goto label_0x4bfc7c;
    r3 = [arg0[0x20] sections];
    r4 = hook_or_fn_0x4bfc90(r3, arg1, arg2, arg3);
    r5 = [arg0[0x20] title];
    r6 = [[DISettingsViewController alloc] initWithTitle:r5 sections:r4 note:0 isRoot:0];
    r7 = [(id)r6 setHighlightKey:arg0[0x28]];
    r8 = [(id)*(arg0 + 0x30) navigationController];
    r9 = [(id)r8 pushViewController:r6 animated:1];
    goto label_0x4bfc84;
    r10 = [(id)*(arg0 + 0x30) scrollToAndHighlightKey:r8[0x28]];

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
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x4bf23c(r1, v30, arg2, arg3);
    r3 = [(id)arg0 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x4c00c8;

label_0x4bfcfc: ;

label_0x4bfd00: ;
    if ((*v8) == (*r3)) goto label_0x4bfd18;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x4bfd18: ;
    r5 = [NSMutableArray array];
    r6 = [(id)r5 rows];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (!r7) goto label_0x4c0034;

label_0x4bfd60: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4bfd70;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x4bfd70: ;
    r9 = [DISettingsRow class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x4bfe44;
    r11 = [v8[0] key];
    r12 = [(id)r2 objectForKeyedSubscript:r11];
    if (!r12) goto label_0x4bff38;
    r13 = (r12[0x10])(r12, r9, r11);
    if (!r13) goto label_0x4bff3c;
    r14 = [v8[0] icon];
    r15 = [(id)r14 length];
    if (((r15 == 0) & 1)) goto label_0x4bff3c;
    r16 = [v8[0] icon];
    r17 = [(id)r13 setSvgIconImageName:r16];
    r18 = [v8[0] icon];
    r19 = DY_SDK_CALL(objc_setAssociatedObject, r13, 0x88bf53, r18, 3);
    goto label_0x4bff3c;

label_0x4bfe44: ;
    r20 = [DISettingsPage class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r20);
    if (!(r21 & 1)) goto label_0x4c001c;
    r22 = [v8[0] title];
    r23 = [v8[0] title];
    r24 = hook_or_fn_0x4c010c(r22, r23, 26, @"page");
    r25 = [v8[0] icon];
    r26 = [(id)r25 length];
    if (((r26 == 0) & 1)) goto label_0x4bff0c;
    r27 = [v8[0] icon];
    r28 = [(id)r24 setSvgIconImageName:r27];
    r29 = [v8[0] icon];
    r30 = DY_SDK_CALL(objc_setAssociatedObject, r24, 0x88bf53, r29, 3);
    r31 = [v8[0] disabled];
    if (!r31) goto label_0x4bff48;
    r32 = [v8[0] disabledDetail];
    goto label_0x4bff80;

label_0x4bff38: ;
    goto label_0x4bfff4;

label_0x4bff48: ;
    r33 = [v8[0] title];
    r34 = [(id)r33 isEqualToString:@"交流与支持"];

label_0x4bff80: ;
    r35 = [0 setDetail:v2];
    r36 = [v8[0] disabled];
    if (!r36) goto label_0x4bff9c;
    r37 = [0 setIsEnable:0];

label_0x4bff9c: ;
    *&local_0xf8 = /* weak */ 0;
    r38 = [0 setCellTappedBlock:&local_0xc8];

label_0x4bfff4: ;
    if (!0) goto label_0x4c001c;
    r39 = [0 setColorStyle:2];
    r40 = DY_SDK_CALL(objc_setAssociatedObject, 0, 0x88bf52, kCFBooleanTrue, 1);
    r41 = [(id)r5 addObject:0];
    if ((0 + 1) < r7) goto label_0x4bfd64;
    r42 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (r42) goto label_0x4bfd60;
    r43 = [(id)r5 count];
    if (!r43) goto label_0x4c00a4;
    r44 = [(id)r43 header];
    r45 = [(id)r44 footer];
    r46 = hook_or_fn_0x4bf510(r44, r45, r5, &local_0x100);
    r47 = [(id)r44 collapsible];
    if (!r47) goto label_0x4c0098;
    r48 = DY_SDK_CALL(objc_setAssociatedObject, r46, 0x88bf51, kCFBooleanTrue, 1);

label_0x4c0098: ;
    r49 = [(id)r1 addObject:r46];
    if ((v10 + 1) < v8) goto label_0x4bfd00;
    r50 = [(id)arg0 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (r50) goto label_0x4bfcfc;
    if ((*stack_chk_guard) != r50) goto label_0x4c00ec;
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
    g_data_0x8910c0 = DY_SDK_CALL(objc_getClass, "AWESettingItemModel");
    r1 = [[DY_SDK_CALL(objc_getClass, "AWESettingItemModel") alloc] init];
    r2 = [(id)r1 setIdentifier:arg0];
    r3 = [(id)r1 setTitle:arg1];
    r4 = [(id)r1 setDetail:@""];
    r5 = [(id)r1 setType:0];
    r6 = [(id)r1 setCellType:arg2];
    r7 = [(id)r1 setColorStyle:2];
    r8 = [(id)r1 setIsEnable:1];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bf52, kCFBooleanTrue, 1);
    if (!arg3) goto label_0x4c01ac;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bf54, arg3, 3);
    return r1;

label_0x4c0144: ;
label_0x4c01ac: ;
    return (DYVal)DYVal();
}

// [0x4c01c4..0x4c02a8] // Refs: DISettingsViewController
DYVal hook_or_fn_0x4c01c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [arg0[0x20] disabled];
    if (!(r1 & 1)) goto label_0x4c01ec;
    return r1;
    if (!*0x891058) goto label_0x4c029c;
    if (!*(arg0 + 0x28)) goto label_0x4c029c;
    r2 = [(id)*(arg0 + 0x28) isEnable];
    if (!r2) goto label_0x4c029c;
    r3 = [arg0[0x20] title];
    r4 = [arg0[0x20] sections];
    r5 = hook_or_fn_0x4bfc90(r4, arg1, arg2, arg3);
    r6 = [[DISettingsViewController alloc] initWithTitle:r3 sections:r5 note:0 isRoot:0];
    r7 = [*0x891058 navigationController];
    if (!r7) goto label_0x4c0298;
    r8 = [*0x891058 navigationController];
    r9 = [(id)r8 pushViewController:r6 animated:1];

label_0x4c029c: ;
    return *0x891058;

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
    r1 = [(id)*(arg0 + 0x28) tableView];
    if (!r1) goto label_0x4c0470;
    r2 = [arg0[0x20] section];
    r3 = [(id)*(arg0 + 0x28) tableView];
    r4 = [(id)r3 numberOfSections];
    if (r2 >= r4) goto label_0x4c0468;
    r5 = [arg0[0x20] row];
    r6 = [(id)*(arg0 + 0x28) tableView];
    r7 = [arg0[0x20] section];
    r8 = [(id)r6 numberOfRowsInSection:r7];
    if (r5 >= r8) goto label_0x4c0470;
    r9 = [(id)*(arg0 + 0x28) tableView];
    r10 = [(id)r9 cellForRowAtIndexPath:arg0[0x20]];
    r11 = [DISettingsRowCell class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, arg0[0x20], arg3);
    if (!(r12 & 1)) goto label_0x4c0460;
    r13 = [(id)r10 cardBg];
    r14 = [(id)r13 backgroundColor];
    r15 = hook_or_fn_0x4be7f4(r14, r11, arg0[0x20], arg3);
    r16 = [(id)r15 colorWithAlphaComponent:arg0[0x20]];
    r17 = [UIView animateWithDuration:&local_0x40 animations:&local_0x8 completion:v4];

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

// [0x4bfb90..0x4bfbb4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
