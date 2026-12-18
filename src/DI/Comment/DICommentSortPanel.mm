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
    r1 = [[DICommentSortMenuRow alloc] initWithFrame:CGRectMake(0.0, arg0[0x50][0x8][0x18], d2, d3)];
    if (!arg3) goto label_0x14e930;
    goto label_0x14e944;

label_0x14e930: ;
    r2 = [v8[0xbb0] clearColor];
    r3 = [(id)r1 setNormalBg:r2];
    if (!(arg3 & 1)) goto label_0x14e958;
    goto label_0x14e960;

label_0x14e960: ;
    r4 = [(id)r1 setHighlightBg:arg0[0x28]];
    r5 = [(id)r1 normalBg];
    r6 = [(id)r1 setBackgroundColor:r5];
    r7 = [(id)r1 setOnTap:v5];
    r8 = [(id)r1 addTarget:*(arg0 + 0x58) action:@selector(handleRowTap:) forControlEvents:64];
    r9 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:@selector(handleRowTap:)];
    r10 = [[UIImageView alloc] initWithFrame:CGRectMake(14, ((arg0[0x68] + -20) * 0.5), 20, 20)];
    r11 = [(id)r10 setContentMode:4];
    r12 = [UIImage systemImageNamed:arg2 withConfiguration:r9];
    r13 = [(id)r12 imageWithRenderingMode:2];
    r14 = [(id)r10 setImage:r13];
    r15 = [(id)r10 setTintColor:arg0[((arg3 != 0) ? 48 : 56)]];
    r16 = [(id)r10 setUserInteractionEnabled:0];
    r17 = [(id)r1 addSubview:r10];
    r18 = [(id)v4 length];
    if (!r18) goto label_0x14eb90;
    r19 = [UIFont systemFontOfSize:r10 weight:r9];
    r20 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x18 count:1];
    r21 = [(id)v4 sizeWithAttributes:r20];
    r22 = [[UILabel alloc] initWithFrame:CGRectMake(((arg0[0x60] + -14) - d8), ((arg0[0x68] + -20) * 0.5), 20, 20)];
    r23 = [(id)r22 setText:v4];
    r24 = [UIFont systemFontOfSize:v4 weight:&local_0x18];
    r25 = [(id)r22 setFont:r24];
    if ((arg0[0x70] & 1)) goto label_0x14eb60;
    if (arg0[0x71] != 1) goto label_0x14ec5c;

label_0x14eb60: ;
    r26 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x14ec7c;

label_0x14eb90: ;
    if (!arg3) goto label_0x14ece4;
    r27 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:v3];
    r28 = [[0[0xca0] alloc] initWithFrame:CGRectMake((d10 + -16), ((arg0[0x68] + -16) * 0.5), 16, 16)];
    r29 = [(id)r28 setContentMode:4];
    r30 = [1[0xce8] systemImageNamed:@"checkmark" withConfiguration:r27];
    r31 = [(id)r30 imageWithRenderingMode:2];
    r32 = [(id)r28 setImage:r31];
    r33 = [(id)r28 setTintColor:arg0[0x30]];
    r34 = [(id)r28 setUserInteractionEnabled:0];
    r35 = [(id)r1 addSubview:r28];
    goto label_0x14ece4;

label_0x14ec5c: ;
    r36 = [UIColor whiteColor];
    r37 = [(id)r31 setTextColor:r36];
    if (!1) goto label_0x14ec88;

label_0x14ec88: ;
    if (!0) goto label_0x14ec90;
    r38 = [(id)r31 setTextAlignment:1];
    r39 = [(id)r31 setBackgroundColor:arg0[0x30]];
    r40 = [(id)r31 layer];
    r41 = [(id)r40 setCornerRadius:10];
    r42 = [(id)r31 setClipsToBounds:1];
    r43 = [(id)r31 setUserInteractionEnabled:0];
    r44 = [(id)r1 addSubview:r31];
    r45 = [[r30[0xbf8] alloc] initWithFrame:CGRectMake(42, 0.0, d2, arg0[0x68])];
    r46 = [(id)r45 setText:arg1];
    r47 = [UIFont systemFontOfSize:arg1 weight:v3];
    r48 = [(id)r45 setFont:r47];
    r49 = [(id)r45 setTextColor:arg0[((arg3 != 0) ? 48 : 64)]];
    r50 = [(id)r45 setUserInteractionEnabled:0];
    r51 = [(id)r1 addSubview:r45];
    r52 = [arg0[0x48] addSubview:r1];
    *(arg0[0x50][0x8] + 0x18) = (arg0[0x68] + arg0[0x50][0x8][0x18]);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x14eda8;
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
    r1 = [[UIView alloc] initWithFrame:CGRectMake(14, (arg0[0x30][0x8][0x18] + 2.5), (arg0[0x38] + -28), 0.5)];
    r2 = [(id)r1 setBackgroundColor:arg0[0x20]];
    r3 = [(id)r1 setUserInteractionEnabled:0];
    r4 = [arg0[0x28] addSubview:r1];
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
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x28] setTransform:&local_0x0];
    return r2;
}

// [0x14eec4..0x14eefc]
DYVal hook_or_fn_0x14eec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 8, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x58), (arg1 + 0x58), 8, arg3);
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
    if (arg1 hi 8) goto label_0x14fba4;
    r1 = [UICollectionView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x14fba4;
    r3 = [UITableView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x14fba4;
    r5 = [(id)arg0 isHidden];
    if ((r5 & 1)) goto label_0x14fba4;
    r6 = [(id)arg0 alpha];
    if (d0 <= 0.05) goto label_0x14fbc0;
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x14fc84;
    return arg0;

label_0x14fbc0: ;
    r7 = hook_or_fn_0x150aac(arg0);
    if (!r7) goto label_0x14fbf4;
    r8 = [(id)arg0 bounds];
    r9 = DY_SDK_CALL(CGRectGetWidth, r8);
    if (d0 < 16) goto label_0x14fba4;
    r10 = [(id)arg0 bounds];
    r11 = DY_SDK_CALL(CGRectGetHeight, r10);
    if (d0 < 16) goto label_0x14fba4;
    goto label_0x14fc24;

label_0x14fbf4: ;
    r12 = hook_or_fn_0x150b44(arg0);
    if (!r12) goto label_0x14fc2c;
    r13 = [(id)arg0 bounds];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13);
    if (d0 < 16) goto label_0x14fba4;
    r15 = [(id)arg0 bounds];
    r16 = DY_SDK_CALL(CGRectGetHeight, r15);
    if (d0 < 16) goto label_0x14fba4;
    r17 = [(id)arg3 addObject:arg0];
    goto label_0x14fba4;
    r18 = [(id)arg0 subviews];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r19) goto label_0x14fc7c;

label_0x14fc48: ;
    if ((*v8) == (*v8)) goto label_0x14fc58;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = hook_or_fn_0x14fb34((*v8)[0], (arg1 + 1), arg2, arg3);
    if ((0 + 1) < r19) goto label_0x14fc4c;
    r22 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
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
    r3 = DY_SDK_CALL(NSSelectorFromString, @"sectionViewModelsArray", @"viewModel", arg2, arg3);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x14fd60;
    r5 = hook_or_fn_0x150594(r2, 1, arg2, arg3);
    r6 = [(id)r5 setListController:r1];
    r7 = [(id)r5 workID];
    r8 = [(id)r7 length];
    if (r8) goto label_0x14fe7c;
    r9 = hook_or_fn_0x150614(r2, @"sectionViewModelsArray", r1, arg3);
    r10 = hook_or_fn_0x15064c(r9, r2, r1, arg3);
    r11 = [(id)r10 length];
    if (!r11) goto label_0x14fd50;
    r12 = [(id)r5 setWorkID:r10];
    goto label_0x14fe78;

label_0x14fd58: ;
    goto label_0x14fe84;

label_0x14fd64: ;
    r13 = hook_or_fn_0x1502d8();
    r14 = [(id)arg0 view];
    r15 = [(id)r14 window];
    r16 = [(id)g_data_0x88d318 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r16) goto label_0x14fe74;

label_0x14fdb0: ;
    if ((*v8) == g_data_0x88d000) goto label_0x14fdc0;
    r17 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88d318);

label_0x14fdc0: ;
    r18 = [v8[0] viewModel];
    if (!r18) goto label_0x14fe4c;
    r19 = [v8[0] listController];
    if (!r19) goto label_0x14fe48;
    if (!r15) goto label_0x14fe48;
    r20 = [v8[0] listController];
    r21 = [(id)r20 viewIfLoaded];
    r22 = [(id)r21 window];
    if (r22 == r15) goto label_0x14fe68;
    goto label_0x14fe4c;
    if ((0 + 1) < r16) goto label_0x14fdb4;
    r23 = [(id)g_data_0x88d318 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r23) goto label_0x14fdb0;
    goto label_0x14fe6c;

label_0x14fe6c: ;
    goto label_0x14fe78;

label_0x14fe74: ;
    if ((*stack_chk_guard) != v8) goto label_0x14fe9c;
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x14fef8;
    r2 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r2) goto label_0x14fef8;
    r3 = hook_or_fn_0x1502d8(r2, arg1, arg2, arg3);
    r4 = [(id)g_data_0x88d2f8 objectForKeyedSubscript:arg0];
    if (!r4) goto label_0x14ff00;
    r5 = [(id)r4 integerValue];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x14ff70;
    r2 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r2) goto label_0x14ff70;
    r3 = hook_or_fn_0x1502d8(r2, arg1, arg2, arg3);
    r4 = [(id)g_data_0x88d300 objectForKeyedSubscript:arg0];
    r5 = [(id)r4 length];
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
    r2 = [(id)r1 textColor];
    if (!r2) goto label_0x15008c;
    r3 = [(id)r1 textColor];
    r4 = [(id)r1 traitCollection];
    r5 = [(id)r3 resolvedColorWithTraitCollection:r4];
    r6 = [(id)r5 getRed:&local_0x28 green:&local_0x20 blue:&local_0x18 alpha:&local_0x10];
    if (!r6) goto label_0x15004c;
    if (d0 <= 0.3) goto label_0x15004c;
    goto label_0x150070;
    r7 = [(id)r5 getWhite:&local_0x8 alpha:&local_0x10];
    if (!r7) goto label_0x150088;
    if (d0 <= 0.3) goto label_0x150088;

label_0x150070: ;
    goto label_0x1500dc;

label_0x15008c: ;
    r8 = hook_or_fn_0x45bcdc();
    if (!(r8 & 1)) goto label_0x15009c;
    goto label_0x1500dc;

label_0x15009c: ;
    r9 = [(id)arg0 traitCollection];
    r10 = [(id)r9 userInterfaceStyle];
    if (!arg1) goto label_0x1500d4;
    if (r10) goto label_0x1500d4;
    r11 = [(id)arg1 traitCollection];
    r12 = [(id)r11 userInterfaceStyle];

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
    r1 = [(id)arg0 backgroundColor];
    if (!r1) goto label_0x15017c;
    r2 = [(id)arg0 backgroundColor];
    r3 = [(id)r2 getRed:0 green:0 blue:0 alpha:&local_0x8];
    if (d0 <= 0.01) goto label_0x15017c;
    r4 = [(id)arg0 backgroundColor];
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
    if (arg1 hi 4) goto label_0x150288;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x1501d4;
    r2 = [(id)arg0 alpha];
    if (d0 <= 0.05) goto label_0x1501dc;

label_0x1501d4: ;
    goto label_0x150288;
    r3 = [UILabel class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x150220;
    r5 = [(id)arg0 text];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x150218;
    r7 = [(id)arg0 frame];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r7, r3);
    if (d0 ls 56) goto label_0x1502a0;
    r9 = [(id)arg0 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x150278;

label_0x15023c: ;
    if ((*v8) == (*0x404c000000000000)) goto label_0x15024c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x15018c((*v8)[0], (arg1 + 1));
    if (r12) goto label_0x150280;
    if ((0 + 1) < r10) goto label_0x150240;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x15023c;

label_0x150278: ;
    goto label_0x150284;

label_0x150280: ;
    if ((*stack_chk_guard) != v8) goto label_0x1502d4;
    return v0;

label_0x1502a0: ;
    r14 = [(id)arg0 text];
    r15 = [(id)r14 containsString:@"评论"];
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
    r1 = [NSMutableDictionary dictionary];
    g_data_0x88d2f8 = r1;

label_0x150310: ;
    if (g_data_0x88d300) goto label_0x150338;
    r2 = [NSMutableDictionary dictionary];
    g_data_0x88d300 = r2;

label_0x150338: ;
    if (g_data_0x88d308) goto label_0x150360;
    r3 = [NSMutableArray array];
    g_data_0x88d308 = r3;

label_0x150360: ;
    if (g_data_0x88d310) goto label_0x15038c;
    r4 = [NSHashTable weakObjectsHashTable];
    g_data_0x88d310 = r4;

label_0x15038c: ;
    if (!g_data_0x88d318) goto label_0x1503a0;
    return v0;

label_0x1503a0: ;
    r5 = [NSHashTable weakObjectsHashTable];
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
    r4 = DY_SDK_CALL(NSSelectorFromString, @"sectionViewModelsArray", @"viewModel", v30, arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, v30, arg3);
    if (!(r5 & 1)) goto label_0x15045c;
    r6 = hook_or_fn_0x150a34(r3, @"CommentViewModel", v30, arg3);
    if (!r6) goto label_0x15045c;
    goto label_0x1504c4;
    r7 = [(id)arg0 childViewControllers];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x1504b4;

label_0x150478: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x150488;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x1503c4((*v8)[0], (arg1 + 1));
    if (r10) goto label_0x1504c0;
    if ((0 + 1) < r8) goto label_0x15047c;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x150478;
    goto label_0x1504c4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x1504e0;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x15056c;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x150570;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x15056c;
    r4 = [(id)arg0 class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, r2, arg2, arg3);
    if (!r5) goto label_0x15056c;
    r6 = DY_SDK_CALL(method_getReturnType, r5, &local_0x8, 16, arg3);
    if ((*stack_chk_guard) != 64) goto label_0x15056c;
    r7 = objc_msgSend(arg0, r2, 16);
    goto label_0x150570;
    if (r2 != 1) goto label_0x150590;
    r8 = DY_SDK_CALL(objc_begin_catch, r7, r2, 16, arg3);
    r9 = DY_SDK_CALL(objc_end_catch, r8, r2, 16, arg3);

label_0x15056c: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x15058c;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a610, arg2, arg3);
    if (!arg1) goto label_0x150604;
    if (r1) goto label_0x150604;
    r2 = hook_or_fn_0x1502d8(r1, g_data_0x88a610, arg2, arg3);
    r3 = [DICommentSortSession new];
    r4 = [(id)r3 setViewModel:arg0];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88a610, r3, 1);
    r6 = [(id)g_data_0x88d318 addObject:r3];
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
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? r1 : 0);
}

// [0x15064c..0x150878]
DYVal hook_or_fn_0x15064c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)arg0 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x1507c0;

label_0x1506a0: ;

label_0x1506a4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1506b4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r3 = hook_or_fn_0x150614((*v8)[0], @"modelsArray");
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r4) goto label_0x15077c;

label_0x1506ec: ;
    if ((*v8) == (*(*v8))) goto label_0x1506fc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x150878((*v8)[0]);
    if (!r6) goto label_0x150764;
    r7 = hook_or_fn_0x1509b0(r6, @"awemeID");
    r8 = [(id)r7 length];
    if (!r8) goto label_0x150738;
    goto label_0x15074c;
    r9 = hook_or_fn_0x1509b0(r6, @"itemID");
    r10 = [(id)r9 length];
    if (r10) goto label_0x150784;
    if ((0 + 1) < r4) goto label_0x1506f0;
    r11 = [(id)r3 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r11) goto label_0x1506ec;

label_0x15077c: ;
    goto label_0x150790;
    if (!0) goto label_0x1507f0;
    if ((0 + 1) < r1) goto label_0x1506a4;
    r12 = [(id)arg0 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r12) goto label_0x1506a0;
    r13 = hook_or_fn_0x1509b0(arg1, @"awemeID", &local_0x70, (v29 - 0xe0));
    r14 = [(id)r13 length];
    if (!r14) goto label_0x150820;
    goto label_0x1507fc;

label_0x1507f0: ;
    if ((*stack_chk_guard) != v8) goto label_0x150874;
    return r9;

label_0x150820: ;
    r15 = hook_or_fn_0x1504e4(arg1, @"generalModel");
    r16 = hook_or_fn_0x1509b0(r15, @"itemID");
    r17 = [(id)r16 length];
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
    g_data_0x88d320 = DY_SDK_CALL(NSClassFromString, @"AWECommentModel");
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentModel")) goto label_0x1508c0;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWECommentModel"), arg2, arg3);
    if ((r1 & 1)) goto label_0x1508d0;

label_0x1508c0: ;
    r2 = hook_or_fn_0x150a34(arg0, @"AWECommentModel");
    if (!r2) goto label_0x1508dc;
    goto label_0x150974;

label_0x1508dc: ;
    if (g_data_0x88d330 != -1) goto label_0x150994;
    r3 = [(id)g_data_0x88d328 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x15096c;

label_0x150910: ;
    if ((*v8) == g_data_0x88d000) goto label_0x150920;
    r4 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88d328);
    r5 = hook_or_fn_0x1504e4(arg0, (*v8)[0]);
    if (!r5) goto label_0x150954;
    if (!g_data_0x88d320) goto label_0x150948;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, g_data_0x88d320);
    if ((r6 & 1)) goto label_0x15098c;
    r7 = hook_or_fn_0x150a34(r5, @"AWECommentModel");
    if ((r7 & 1)) goto label_0x15098c;
    if ((0 + 1) < r3) goto label_0x150914;
    r8 = [(id)g_data_0x88d328 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x150910;

label_0x150970: ;
    if ((*stack_chk_guard) != v8) goto label_0x1509ac;
    return 0;
    goto label_0x150974;

label_0x150994: ;
    r9 = DY_SDK_CALL(dispatch_once, 0x88d330, __global_block_0x150a94);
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
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1509f4;
    r4 = [(id)r1 length];
    goto label_0x150a24;

label_0x1509f4: ;
    r5 = [NSNumber class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r5);
    if (!(r6 & 1)) goto label_0x150a20;
    r7 = [(id)r1 stringValue];
    goto label_0x150a24;

label_0x150a20: ;
    return 0;

label_0x150a24: ;
    return (DYVal)DYVal();
}

// [0x150a34..0x150a94]
DYVal hook_or_fn_0x150a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x150a7c;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(class_getName, r2, arg1, arg2, arg3);
    if (!r3) goto label_0x150a80;
    r4 = [(id)arg1 UTF8String];
    r5 = DY_SDK_CALL(strstr, r3, r4, arg2, arg3);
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
    r1 = [(id)arg0 accessibilityIdentifier];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x150af8;
    r3 = [(id)r1 isEqualToString:@"CommentPanelMagnifyButton"];
    if ((r3 & 1)) goto label_0x150b18;
    r4 = [(id)r1 isEqualToString:@"CommentPanelShrinkButton"];
    if ((r4 & 1)) goto label_0x150b18;
    r5 = [(id)arg0 class];
    r6 = DY_SDK_CALL(class_getName, r5, arg1, @"CommentPanelShrinkButton", arg3);
    if (!r6) goto label_0x150b1c;
    r7 = DY_SDK_CALL(strstr, r6, "CommentPanelMagnifyButton", @"CommentPanelShrinkButton", arg3);
    if (!r7) goto label_0x150b30;

label_0x150b18: ;
    return 1;

label_0x150b30: ;
    r8 = DY_SDK_CALL(strstr, 1, "CommentPanelShrinkButton");
    goto label_0x150b1c;

label_0x150af8: ;
label_0x150b1c: ;
    return (DYVal)DYVal();
}

// [0x150b44..0x150bc0]
DYVal hook_or_fn_0x150b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 accessibilityIdentifier];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x150b88;
    r3 = [(id)r1 isEqualToString:@"CommentPanelCloseButton"];
    if (!(r3 & 1)) goto label_0x150b88;
    goto label_0x150bac;
    r4 = [(id)arg0 class];
    r5 = DY_SDK_CALL(class_getName, r4, arg1, @"CommentPanelCloseButton", arg3);
    if (!r5) goto label_0x150ba8;
    r6 = DY_SDK_CALL(strstr, r5, "CommentPanelCloseButton", @"CommentPanelCloseButton", arg3);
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
    r1 = [(id)*(arg0 + 0x20) setLayoutScheduled:0];
    r2 = [(id)*(arg0 + 0x20) layoutNow];

label_0x150be8: ;
    return *(arg0 + 0x20);
}

// [0x150bf4..0x150ce8]
DYVal hook_or_fn_0x150bf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x28)) goto label_0x150cdc;
    r1 = [(id)*(arg0 + 0x28) containerVC];
    r2 = hook_or_fn_0x14fc88(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x150cb4;
    return (arg0[0x20][0x10])(arg0[0x20], r2, arg2, arg3);
    r3 = [(id)r2 workID];
    r4 = hook_or_fn_0x151228(r3, arg1, arg2, arg3);
    r5 = [(id)r2 workID];
    r6 = hook_or_fn_0x14ff18(r5, arg1, arg2, arg3);
    r7 = [(id)*(arg0 + 0x28) containerVC];
    r8 = hook_or_fn_0x151320(r2, arg1, r6, 1);
    goto label_0x150cd4;

label_0x150cb4: ;
    r9 = [(id)*(arg0 + 0x28) containerVC];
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
    r1 = [(id)*(arg0 + 0x28) containerVC];
    r2 = hook_or_fn_0x14fc88(r1, v30, arg2, arg3);
    if (!r2) goto label_0x150d8c;
    return (arg0[0x20][0x10])(arg0[0x20], r2, arg2, arg3);
    r3 = [(id)r2 masterSections];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x150db4;
    r5 = [(id)r2 masterSections];
    r6 = [(id)r5 copy];
    goto label_0x150de4;

label_0x150d8c: ;
    r7 = [(id)r6 containerVC];
    r8 = hook_or_fn_0x15179c(r7, @"暂无可筛选的评论", @"请等待评论列表加载完成后重试");
    goto label_0x15112c;

label_0x150db4: ;
    r9 = [(id)r2 viewModel];
    r10 = hook_or_fn_0x150614(r9, @"sectionViewModelsArray");
    r11 = [NSCountedSet set];
    r12 = [((r10 == 0) ? NSArray0__struct : r10) countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf8) count:16];
    if (!r12) goto label_0x150f20;

label_0x150e28: ;

label_0x150e2c: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x150e3c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, ((r10 == 0) ? NSArray0__struct : r10));

label_0x150e3c: ;
    r14 = hook_or_fn_0x150614(v8[0], @"modelsArray");
    r15 = [(id)r14 countByEnumeratingWithState:&local_0xb0 objects:&local_0x138 count:16];
    if (!r15) goto label_0x150f04;

label_0x150e7c: ;

label_0x150e80: ;
    if ((*v8) == (*v8)) goto label_0x150e90;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x150e90: ;
    r17 = hook_or_fn_0x150878(v8[0]);
    if (!r17) goto label_0x150ee4;
    r18 = hook_or_fn_0x1531ac(r17);
    if ((r18 & 1)) goto label_0x150ee4;
    r19 = hook_or_fn_0x152cfc(r17);
    r20 = [(id)r19 length];
    if (!r20) goto label_0x150ee0;
    r21 = [(id)r19 length];
    if (r21 hi 10) goto label_0x150ee0;
    r22 = [(id)r11 addObject:r19];
    if ((0 + 1) < r15) goto label_0x150e80;
    r23 = [(id)r14 countByEnumeratingWithState:&local_0xb0 objects:&local_0x138 count:16];
    if (r23) goto label_0x150e7c;
    if ((0 + 1) < r12) goto label_0x150e2c;
    r24 = [((r10 == 0) ? NSArray0__struct : r10) countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf8) count:16];
    if (r24) goto label_0x150e28;
    r25 = [(id)r11 allObjects];
    r26 = [(id)r25 sortedArrayUsingComparator:&local_0x88];
    r27 = [(id)r26 count];
    if (r27 ls 6) goto label_0x150fa4;
    r28 = [(id)r26 subarrayWithRange:0];
    goto label_0x150fac;
    r29 = [(id)*(arg0 + 0x28) sortButton];
    r30 = [(id)r29 window];
    if (!r30) goto label_0x150ff8;
    goto label_0x151030;

label_0x150ff8: ;
    r31 = [(id)*(arg0 + 0x28) containerVC];
    r32 = [(id)r31 view];
    r33 = [(id)r32 window];
    r34 = [(id)r29 workID];
    r35 = hook_or_fn_0x14ff18(r34);
    r36 = [DICommentRegionDialogOverlay showInWindow:r33 dark:v3 currentRegion:r35 hotRegions:r26 onSubmit:&local_0x58 onClear:&local_0x28];
    if ((*stack_chk_guard) != &local_0x58) goto label_0x15114c;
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
    r1 = [(id)*(arg0 + 0x28) containerVC];
    r2 = hook_or_fn_0x14fc88(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x151218;
    return (arg0[0x20][0x10])(arg0[0x20], r2, arg2, arg3);
    r3 = [(id)r2 workID];
    r4 = hook_or_fn_0x151228(r3, 0, arg2, arg3);
    r5 = [(id)r2 workID];
    r6 = hook_or_fn_0x151298(r5, 0, arg2, arg3);
    r7 = [(id)*(arg0 + 0x28) containerVC];
    r8 = hook_or_fn_0x151320(r2, 0, 0, 1);

label_0x15121c: ;
    return *(arg0 + 0x28);

label_0x151218: ;
    return (DYVal)DYVal();
}

// [0x151228..0x151298] // Refs: NSNumber
DYVal hook_or_fn_0x151228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x15128c;
    r2 = hook_or_fn_0x1502d8(r1, arg1, arg2, arg3);
    if (!arg1) goto label_0x151280;
    r3 = [NSNumber numberWithInteger:arg1];
    r4 = [(id)g_data_0x88d2f8 setObject:r3 forKeyedSubscript:arg0];
    r5 = hook_or_fn_0x153708(arg0, arg1, r3, arg0);
    goto label_0x15128c;

label_0x151280: ;
    r6 = [(id)g_data_0x88d2f8 removeObjectForKey:arg0];

label_0x15128c: ;
    return arg0;
}

// [0x151298..0x151320] // Refs: NSCharacterSet
DYVal hook_or_fn_0x151298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x151310;
    r2 = hook_or_fn_0x1502d8(r1, arg1, arg2, arg3);
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg1 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x151308;
    r6 = [(id)g_data_0x88d300 setObject:r4 forKeyedSubscript:arg0];
    r7 = hook_or_fn_0x153708(arg0, arg1, r4, arg0);
    goto label_0x15130c;
    r8 = [(id)r7 removeObjectForKey:arg0];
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
    r1 = [(id)arg0 viewModel];
    if (!r1) goto label_0x151740;
    r2 = [(id)arg0 applying];
    if ((r2 & 1)) goto label_0x151740;
    r3 = [(id)arg0 busy];
    if (!r3) goto label_0x151388;
    r4 = [(id)arg0 setPending:1];
    goto label_0x151740;
    r5 = hook_or_fn_0x150614(r1, @"sectionViewModelsArray", 1, arg3);
    r6 = [(id)r5 count];
    if (r6) goto label_0x1513c0;
    r7 = [(id)arg0 masterSections];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x15153c;

label_0x1513c0: ;
    r9 = [(id)arg0 setApplying:1];
    r10 = hook_or_fn_0x151830(arg0, ((r5 == 0) ? NSArray0__struct : r5), arg1, arg2);
    r11 = [(id)arg2 length];
    if (r11 == 0) goto label_0x1514cc;
    if (!r10) goto label_0x151534;

label_0x151444: ;
    if (0 == 7) goto label_0x1515ac;
    r12 = DY_SDK_CALL(sel_registerName, 0);
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r12);
    if (!(r13 & 1)) goto label_0x1514c0;
    r14 = [(id)r1 class];
    r15 = DY_SDK_CALL(class_getInstanceMethod, r14, r12);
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
    r19 = [(id)arg0 workID];
    r20 = hook_or_fn_0x151298(r19, 0);
    r21 = [NSString stringWithFormat:@"未找到「%@」的评论"];
    r22 = hook_or_fn_0x15179c(v4, r21, @"仅筛选已加载评论，可下拉加载更多后重试");
    goto label_0x151678;

label_0x151534: ;
    goto label_0x15167c;

label_0x15153c: ;
    if (!arg3) goto label_0x15173c;
    r23 = hook_or_fn_0x15179c(v4, @"暂无可排序的评论", @"请等待评论列表加载完成后重试");
    goto label_0x15173c;

label_0x15155c: ;
    r24 = DY_SDK_CALL(strstr, 0, "animated");
    r25 = objc_msgSend(r1, r21, r10);
    goto label_0x1515ac;

label_0x151588: ;
    r26 = objc_msgSend(r1, r21, r10);
    goto label_0x1515ac;

label_0x15159c: ;
    r27 = objc_msgSend(r1, r21, r10);
    if ((0 + 1) hi 6) goto label_0x151674;
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(sectionViewModelsArray), r10);
    if (!(r28 & 1)) goto label_0x151678;
    r29 = [(id)arg0 listController];
    r30 = [(id)r29 view];
    if (r30) goto label_0x151610;
    r31 = [(id)v4 view];
    r32 = hook_or_fn_0x152900(r31, 0, r10);
    if (r30) goto label_0x15162c;
    if (!r32) goto label_0x151528;
    r33 = DY_SDK_CALL(NSSelectorFromString, @"replaceBySectionViewModels:sync:", 0, r10);
    r34 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r33, r10);
    if ((r34 & 1)) goto label_0x151528;
    r35 = DY_SDK_CALL(NSSelectorFromString, @"bdv_replaceBySectionViewModels:sync:", r33, r10);
    r36 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r35, r10);
    if ((r36 & 1)) goto label_0x151528;
    r37 = [(id)r32 reloadData];
    goto label_0x151528;

label_0x151674: ;

label_0x151678: ;
    r38 = [(id)arg0 setApplying:0];
    r39 = [(id)arg0 setPending:0];
    if (0) goto label_0x151758;
    if (!(r11 != 0)) goto label_0x15173c;
    if (!arg3) goto label_0x151738;
    r40 = [(id)arg2 length];
    if (!r40) goto label_0x1516f8;
    if (!0) goto label_0x1516f8;
    r41 = [(id)arg0 listController];
    r42 = hook_or_fn_0x1529e0(r41, v4, 0);
    r43 = [NSString stringWithFormat:@"已筛选「%@」(%lu 条)"];
    r44 = hook_or_fn_0x15179c(v4, r43, 0);
    goto label_0x151720;

label_0x1516f8: ;
    if (!v8) goto label_0x151728;
    if (!(0 & 1)) goto label_0x151738;
    r45 = [(id)arg0 listController];
    r46 = hook_or_fn_0x1529e0(r45, v4);
    goto label_0x151738;

label_0x151728: ;
    r47 = hook_or_fn_0x15179c(v4, @"当前列表暂无可排序的评论", 0);

label_0x151738: ;
    r48 = hook_or_fn_0x152a94();
    return arg0;

label_0x151758: ;
    r49 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x15178c;
    goto label_0x151778;
    if (!0) goto label_0x15177c;

label_0x151778: ;
    r50 = DY_SDK_CALL(objc_end_catch);
    r51 = __Unwind_Resume(r49);
    r52 = hook_or_fn_0x53d99c(r51);
    goto label_0x15178c;

label_0x15178c: ;
    r53 = DY_SDK_CALL(objc_begin_catch);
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
    r1 = [DKPromptContent new];
    r2 = [(id)r1 setTitle:((arg1 == 0) ? @"评论排序" : arg1)];
    r3 = [(id)r1 setSubtitle:arg2];
    r4 = [(id)r1 setTone:1];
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
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x151928;
    r3 = [(id)arg0 viewModel];
    r4 = hook_or_fn_0x15064c(arg1, r3, arg2, arg3);
    r5 = [(id)r4 length];
    r6 = [(id)arg0 resetPending];
    if (!r5) goto label_0x151934;
    if ((r6 & 1)) goto label_0x151914;
    r7 = [(id)arg0 workID];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x15194c;
    r9 = [(id)arg0 workID];
    r10 = [(id)r9 isEqualToString:r4];
    if ((r10 & 1)) goto label_0x151950;

label_0x151914: ;
    r11 = [(id)arg0 resetAll];
    r12 = [(id)arg0 setResetPending:0];
    goto label_0x151950;

label_0x151928: ;
    goto label_0x152808;

label_0x151934: ;
    if (!w0) goto label_0x151958;
    r13 = [(id)arg0 resetAll];
    r14 = [(id)arg0 setResetPending:0];
    goto label_0x151958;
    r15 = [(id)arg0 setWorkID:arg3];
    r16 = [(id)arg1 count];
    r17 = [(id)arg0 masterSections];
    if (!r16) goto label_0x151c80;
    r18 = [(id)r17 count];
    if (!r18) goto label_0x151b80;
    r19 = [NSMutableArray array];
    r20 = [(id)arg0 masterSections];
    r21 = [(id)r20 count];
    r22 = [(id)arg1 count];
    r23 = [NSMutableArray arrayWithCapacity:(r22 + r21)];
    r24 = [NSMutableSet set];
    r25 = [NSMutableDictionary dictionary];
    r26 = [(id)arg1 countByEnumeratingWithState:&local_0x1e0 objects:(v29 - 0xe0) count:16];
    if (!r26) goto label_0x151af0;

label_0x151a38: ;

label_0x151a3c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x151a4c;
    r27 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x151a4c: ;
    r28 = hook_or_fn_0x152b10(v8[0], &local_0x430);
    if (!r28) goto label_0x151ad0;
    r29 = hook_or_fn_0x152bfc(r28, &local_0x430);
    r30 = [(id)arg0 sectionOrder];
    r31 = [(id)r30 orderForKey:r29];
    r32 = [(id)r25 setObject:v8[0] forKeyedSubscript:r29];
    r33 = [(id)arg0 masterByKey];
    r34 = [(id)r33 setObject:v8[0] forKeyedSubscript:r29];
    if ((0 + 1) < r26) goto label_0x151a3c;
    r35 = [(id)arg1 countByEnumeratingWithState:&local_0x1e0 objects:(v29 - 0xe0) count:16];
    if (r35) goto label_0x151a38;

label_0x151af0: ;
    r36 = [NSMutableSet set];
    r37 = [(id)arg0 masterSections];
    r38 = [(id)r37 count];

label_0x151b2c: ;
    if ((0 + 1) < r26) goto label_0x151c8c;
    r39 = [(id)arg0 masterSections];
    r40 = [(id)r39 objectAtIndexedSubscript:(r38 - 1)];
    r41 = hook_or_fn_0x152b10(r40, &local_0x430, (r38 - 1));
    if (!r41) goto label_0x151b2c;
    goto label_0x151c90;
    r42 = [(id)arg1 countByEnumeratingWithState:&local_0x430 objects:(v29 - 0xe0) count:16];
    if (!r42) goto label_0x151c68;

label_0x151ba4: ;

label_0x151ba8: ;
    if ((*v8) == (*v8)) goto label_0x151bb8;
    r43 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x151bb8: ;
    r44 = hook_or_fn_0x152b10(v8[0], &local_0x1e0);
    if (!r44) goto label_0x151c2c;
    r45 = hook_or_fn_0x152bfc(r44, &local_0x1e0);
    r46 = [@selector(iconOnlyMode) sectionOrder];
    r47 = [(id)r46 orderForKey:r45];
    r48 = [@selector(iconOnlyMode) masterByKey];
    r49 = [(id)r48 setObject:v8[0] forKeyedSubscript:r45];

label_0x151c2c: ;
    r50 = [@selector(iconOnlyMode) masterSections];
    r51 = [(id)r50 addObject:v8[0]];
    if ((0 + 1) < r42) goto label_0x151ba8;
    r52 = [(id)arg1 countByEnumeratingWithState:&local_0x430 objects:(v29 - 0xe0) count:16];
    if (r52) goto label_0x151ba4;
    r53 = [@selector(iconOnlyMode) masterSections];

label_0x151c80: ;
    r54 = [(id)v0 copy];
    goto label_0x152074;

label_0x151c8c: ;

label_0x151c90: ;

label_0x151c9c: ;
    r55 = [(id)r48 masterSections];
    r56 = [(id)r55 count];
    if (0 >= r56) goto label_0x151dd8;
    r57 = [(id)r48 masterSections];
    r58 = [(id)r57 objectAtIndexedSubscript:0];
    r59 = hook_or_fn_0x152b10(r58, &local_0x430, 0);
    if (!r59) goto label_0x151d88;
    r60 = hook_or_fn_0x152bfc(r59, &local_0x430, 0);
    r61 = [(id)r44 objectForKeyedSubscript:r60];
    r62 = [(id)r36 containsObject:r60];
    if ((r62 & 1)) goto label_0x151d74;
    r63 = [(id)r36 addObject:r60];
    r64 = [(id)r23 addObject:((r61 == 0) ? r58 : r61)];
    r65 = [NSValue valueWithNonretainedObject:((r61 == 0) ? r58 : r61)];
    r66 = [(id)r50 addObject:r65];
    goto label_0x151dc8;

label_0x151d88: ;
    if (0 <= -1) goto label_0x151da0;
    r67 = [(id)r19 addObject:r58];
    goto label_0x151dc8;

label_0x151da0: ;
    r68 = [(id)r23 addObject:r58];
    r69 = [NSValue valueWithNonretainedObject:r58];
    r70 = [(id)r50 addObject:r69];
    goto label_0x151c9c;
    r71 = [NSMutableArray array];
    r72 = [(id)arg1 count];

label_0x151df8: ;
    if (0 < -1) goto label_0x151e3c;
    r73 = [(id)arg1 objectAtIndexedSubscript:(r72 - 1)];
    r74 = hook_or_fn_0x152b10(r73, &local_0x430, (r72 - 1));
    if (!r74) goto label_0x151df8;
    goto label_0x151e40;

label_0x151e3c: ;

label_0x151e40: ;
    r75 = [(id)arg1 count];
    if (0 >= r75) goto label_0x151f5c;
    r76 = [(id)arg1 objectAtIndexedSubscript:0];
    r77 = hook_or_fn_0x152b10(r76, &local_0x430, 0);
    if (!r77) goto label_0x151ed8;
    r78 = hook_or_fn_0x152bfc(r77, &local_0x430, 0);
    r79 = [(id)r36 containsObject:r78];
    if ((r79 & 1)) goto label_0x151ecc;
    r80 = [(id)r36 addObject:r78];
    r81 = [(id)r23 addObject:r76];
    r82 = [NSValue valueWithNonretainedObject:r76];
    r83 = [(id)r50 addObject:r82];

label_0x151ecc: ;

label_0x151ed0: ;
    goto label_0x151ee8;

label_0x151ed8: ;
    if (0 <= -1) goto label_0x151ef8;
    r84 = [(id)r71 addObject:r76];
    goto label_0x151e48;

label_0x151ef8: ;
    r85 = [NSValue valueWithNonretainedObject:r76];
    r86 = [(id)r50 containsObject:r85];
    if ((r86 & 1)) goto label_0x151ee8;
    if (!((-1 >> 63) & 1)) goto label_0x151ee8;
    r87 = [(id)r23 addObject:r76];
    r88 = [NSValue valueWithNonretainedObject:r76];
    r89 = [(id)r50 addObject:r88];
    goto label_0x151ed0;

label_0x151f5c: ;
    r90 = [(id)r71 count];
    r91 = [((r90 == 0) ? r19 : r71) countByEnumeratingWithState:&local_0x1a0 objects:&local_0x430 count:16];
    if (!r91) goto label_0x152018;

label_0x151f94: ;

label_0x151f98: ;
    if ((*v8) == (*r19)) goto label_0x151fa8;
    r92 = DY_SDK_CALL(objc_enumerationMutation, ((r90 == 0) ? r19 : r71));

label_0x151fa8: ;
    r93 = [NSValue valueWithNonretainedObject:v8[0]];
    r94 = [(id)r50 containsObject:r93];
    if ((r94 & 1)) goto label_0x151ffc;
    r95 = [(id)r23 addObject:v8[0]];
    r96 = [NSValue valueWithNonretainedObject:v8[0]];
    r97 = [(id)r50 addObject:r96];
    if ((0 + 1) < r91) goto label_0x151f98;
    r98 = [((r90 == 0) ? r19 : r71) countByEnumeratingWithState:&local_0x1a0 objects:&local_0x430 count:16];
    if (r98) goto label_0x151f94;

label_0x152018: ;
    r99 = [(id)arg0 masterSections];
    r100 = [(id)r99 setArray:r23];
    r101 = [(id)arg0 masterSections];
    r102 = [(id)r101 copy];

label_0x152074: ;
    r103 = [(id)r102 count];
    if (!r103) goto label_0x15228c;
    r104 = [(id)r102 count];
    r105 = [NSMutableArray arrayWithCapacity:r104];
    r106 = [NSMutableArray array];
    r107 = [(id)arg3 length];
    r108 = [(id)r102 countByEnumeratingWithState:&local_0x160 objects:&local_0x3b0 count:16];
    if (!r108) goto label_0x152294;

label_0x1520fc: ;

label_0x152100: ;
    if ((*v8) == (*v8)) goto label_0x152110;
    r109 = DY_SDK_CALL(objc_enumerationMutation, r102);

label_0x152110: ;
    r110 = hook_or_fn_0x152b10(v8[0], (v29 - 0xe0));
    if (!r110) goto label_0x1521c0;
    r111 = hook_or_fn_0x152bfc(r110, (v29 - 0xe0));
    r112 = [(id)arg0 sectionOrder];
    r113 = [(id)r112 orderForKey:r111];
    r114 = hook_or_fn_0x152ca4(r110, (v29 - 0xe0), r111);
    if (!r107) goto label_0x15220c;
    r115 = [(id)arg3 length];
    if (!r115) goto label_0x1521f4;
    r116 = hook_or_fn_0x152cfc(r110, (v29 - 0xe0), r111);
    r117 = [(id)r116 length];
    if (!r117) goto label_0x152264;
    r118 = [(id)r116 localizedCaseInsensitiveContainsString:arg3];
    if ((r118 & 1)) goto label_0x1521fc;
    goto label_0x152250;

label_0x1521c0: ;
    if (v8 < 2) goto label_0x1521d4;
    r119 = [(id)r106 addObject:v8[0]];
    r120 = [DISortItem new];
    r121 = [(id)r120 setPayload:v8[0]];
    r122 = [(id)r120 setMovable:0];
    r123 = [(id)r105 addObject:r120];
    goto label_0x152250;

label_0x1521fc: ;
    r124 = [DISortItem new];
    r125 = [(id)r124 setPayload:v8[0]];
    r126 = [(id)r124 setRootComment:r110];
    r127 = [(id)r124 setKey:r120];
    r128 = [(id)r124 setOrigOrder:r113];
    r129 = [(id)r124 setMovable:r114];
    r130 = [(id)r129 addObject:r124];
    if ((0 + 1) < r108) goto label_0x152100;
    goto label_0x152274;
    goto label_0x15224c;

label_0x152274: ;
    r131 = [(id)r102 countByEnumeratingWithState:&local_0x160 objects:&local_0x3b0 count:16];
    if (r131) goto label_0x1520fc;
    goto label_0x15229c;

label_0x15228c: ;
    goto label_0x152800;

label_0x152294: ;
    *v8 = 0;
    r132 = [(id)r113 count];
    if (!r132) goto label_0x1526a8;
    r133 = [(id)r113 countByEnumeratingWithState:&local_0x120 objects:&local_0x330 count:16];
    if (!r133) goto label_0x1526c8;

label_0x1522ec: ;

label_0x1522f4: ;
    if ((*v8) == (*v8)) goto label_0x152308;
    r134 = DY_SDK_CALL(objc_enumerationMutation, r113);

label_0x152308: ;
    r135 = hook_or_fn_0x150614(v8[0], @"modelsArray");
    r136 = [(id)r135 count];
    if (r136 >= 2) goto label_0x15233c;
    goto label_0x152684;

label_0x15233c: ;
    r137 = [NSMutableArray array];
    r138 = [(id)arg0 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2b0 count:16];
    if (!r138) goto label_0x152500;

label_0x152380: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x152390;
    r139 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x152390: ;
    r140 = hook_or_fn_0x150878(v8[0]);
    if (!r140) goto label_0x1523bc;
    r141 = hook_or_fn_0x1531ac(r140);
    if (!(r141 & 1)) goto label_0x1523c8;

label_0x1523bc: ;
    if (!0) goto label_0x15247c;
    r142 = [0 addObject:v8[0]];
    goto label_0x1524c0;

label_0x1523c8: ;
    if (!0) goto label_0x1523e0;
    r143 = [0 copy];
    r144 = [0 setPayload:r143];
    r145 = [(id)r137 addObject:0];
    r146 = [DISortItem new];
    r147 = [(id)r146 setRootComment:r140];
    r148 = hook_or_fn_0x152bfc(r140, r140);
    r149 = [(id)r146 setKey:r148];
    r150 = [(id)arg0 rowOrder];
    r151 = [(id)r146 key];
    r152 = [(id)r150 orderForKey:r151];
    r153 = [(id)r146 setOrigOrder:r152];
    r154 = hook_or_fn_0x152ca4(r140, r152);
    r155 = [(id)r146 setMovable:r154];
    r156 = [NSMutableArray arrayWithObject:v8[0]];
    goto label_0x1524c0;
    r157 = [DISortItem new];
    r158 = [NSArray arrayWithObjects:&local_0x2a8 count:1];
    r159 = [(id)r157 setPayload:r158];
    r160 = [(id)r157 setMovable:0];
    r161 = [(id)r137 addObject:r157];
    if ((0 + 1) < r138) goto label_0x152384;
    r162 = [(id)r135 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2b0 count:16];
    if (r162) goto label_0x152380;
    if (!r146) goto label_0x1524f8;
    r163 = [(id)r156 copy];
    r164 = [(id)r146 setPayload:r163];
    r165 = [(id)r137 addObject:r146];

label_0x1524f8: ;
    goto label_0x15250c;

label_0x15250c: ;
    r166 = hook_or_fn_0x152e50(r137, arg2, 0, (v29 - 0xe0));
    if (!w4) goto label_0x152654;
    if (!r166) goto label_0x152654;
    r167 = [(id)r135 count];
    r168 = [NSMutableArray arrayWithCapacity:r167];
    r169 = [(id)r166 countByEnumeratingWithState:&local_0xa0 objects:&local_0x228 count:16];
    if (!r169) goto label_0x1525bc;

label_0x152580: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x152590;
    r170 = DY_SDK_CALL(objc_enumerationMutation, r166);

label_0x152590: ;
    r171 = [(id)r168 addObjectsFromArray:v8[0]];
    if ((0 + 1) < r169) goto label_0x152584;
    r172 = [(id)r166 countByEnumeratingWithState:&local_0xa0 objects:&local_0x228 count:16];
    if (r172) goto label_0x152580;
    if (!v8[0]) goto label_0x152648;
    if (!r168) goto label_0x152648;
    r173 = DY_SDK_CALL(NSSelectorFromString, @"replaceByModels:animated:sync:", &local_0xa0, &local_0x228);
    r174 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r173, &local_0xa0, &local_0x228);
    if (!(r174 & 1)) goto label_0x152610;
    r175 = [v8[0] class];
    r176 = DY_SDK_CALL(class_getInstanceMethod, r175, r173, &local_0xa0, &local_0x228);
    r177 = hook_or_fn_0x152830(r176, @[@"@", @"Bc", @"Bc"], &local_0xa0, &local_0x228);
    if (!r177) goto label_0x152610;
    r178 = objc_msgSend(v8[0], r173, r168);
    goto label_0x152648;

label_0x152610: ;
    r179 = DY_SDK_CALL(NSSelectorFromString, @"replaceByModels:");
    r180 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r179);
    if (!(r180 & 1)) goto label_0x152648;
    r181 = [v8[0] class];
    r182 = DY_SDK_CALL(class_getInstanceMethod, r181, r179);
    r183 = hook_or_fn_0x152830(r182, @[@"@"]);
    if (!r183) goto label_0x152648;
    r184 = objc_msgSend(v8[0], r179, r168);

label_0x152654: ;
    if ((0 + 1) < v8[0]) goto label_0x1522f4;
    r185 = [(id)r106 countByEnumeratingWithState:&local_0x120 objects:&local_0x330 count:16];
    if (r185) goto label_0x1522ec;
    goto label_0x1526d0;

label_0x1526a8: ;
    if (!v8[0]) goto label_0x15270c;
    if (r185) goto label_0x15270c;
    r186 = [(id)arg0 setLastEligibleCount:0];
    *v8[0] = 0;
    goto label_0x1527f8;

label_0x1526c8: ;
    r187 = [(id)arg0 setLastEligibleCount:((0 hi 0) ? 0 : 0)];
    r188 = [(id)arg0 lastEligibleCount];
    *0 = r188;
    *v9 = 0;
    goto label_0x1527f8;

label_0x15270c: ;
    r189 = hook_or_fn_0x152e50(r105, arg2, 1, (v29 - 0xe0));
    r190 = [(id)arg0 setLastEligibleCount:((v8[0] != 0) ? 0 : v8)];
    r191 = [(id)arg0 lastEligibleCount];
    *v8 = r191;
    if (!r189) goto label_0x1527dc;
    r192 = [(id)r189 count];
    r193 = [(id)arg1 count];
    if (r192 != r193) goto label_0x1527c8;
    r194 = [(id)r189 count];
    if (0 >= r194) goto label_0x1527e8;
    r195 = [(id)r189 objectAtIndexedSubscript:0];
    r196 = [(id)arg1 objectAtIndexedSubscript:0];
    if (r195 == r196) goto label_0x152780;
    goto label_0x1527f4;

label_0x1527dc: ;
    goto label_0x1527f4;
    if ((*stack_chk_guard) != v8) goto label_0x15282c;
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = handleSortButtonTap.superview;
    if (!r3) goto label_0x14ef88;
    goto label_0x14efac;

label_0x14ef88: ;
    r4 = [self containerVC];
    r5 = [(id)r4 view];
    r6 = [self containerVC];
    r7 = hook_or_fn_0x14ff84(r5, r6);
    r8 = [self containerVC];
    r9 = hook_or_fn_0x14fc88(r8, r6);
    if (!r9) goto label_0x14f038;
    r10 = [(id)r9 workID];
    r11 = hook_or_fn_0x14fea0(r10, r6);
    r12 = [(id)r9 workID];
    r13 = hook_or_fn_0x14ff18(r12, r6);
    goto label_0x14f040;

label_0x14f038: ;

label_0x14f040: ;
    *(v29 - 0x70) = /* weak */ self;
    r14 = [DICommentSortPopoverOverlay presentFromButton:handleSortButtonTap dark:r7 currentMode:0 currentRegion:0 onSelectMode:&local_0x80 onPickRegion:&local_0x48 onResetAll:&hook_or_fn_0x15116c];
    return;
    r15 = __Unwind_Resume(handleSortButtonTap, (v29 - 0x70), handleSortButtonTap, r7);

label_0x14efac: ;
    return;
}

// [0x14f15c..0x14f1e0]
- (id)ensureButton {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self sortButton];
    if (r1) goto label_0x14f1d0;
    r2 = [[DICommentSortButton alloc] initWithFrame:CGRectMake(0.0, 0.0, 24, 24)];
    r3 = [(id)r2 setAccessibilityIdentifier:@"DYinsCommentSortButton"];
    r4 = [(id)r2 setAccessibilityLabel:@"评论排序"];
    r5 = [(id)r2 addTarget:self action:@selector(handleSortButtonTap:) forControlEvents:64];
    r6 = [self setSortButton:r2];

label_0x14f1d0: ;
    return [self sortButton];
}

// [0x14f1e0..0x14f234]
- (void)scheduleLayout {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self layoutScheduled];
    if ((r1 & 1)) goto label_0x14f22c;
    r2 = [self setLayoutScheduled:1];
    *(v29 - 0x18) = /* weak */ self;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1);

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
    r2 = [self containerVC];
    if (!r2) goto label_0x14f424;
    r3 = [(id)r2 isViewLoaded];
    if (!r3) goto label_0x14f424;
    r4 = [(id)r2 view];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x14f420;
    r6 = [(id)r2 view];
    r7 = [(id)r6 isHidden];
    if ((r7 & 1)) goto label_0x14f424;
    r8 = [NSMutableArray array];
    r9 = [NSMutableArray array];
    r10 = [(id)r2 view];
    r11 = hook_or_fn_0x14fb34(r10, 0, r8, r9);
    r12 = [(id)r8 firstObject];
    r13 = [(id)r9 firstObject];
    if (!r12) goto label_0x14f3e0;
    r14 = [(id)r12 superview];
    if (!r14) goto label_0x14f3e0;
    r15 = [(id)r12 superview];
    r16 = [(id)r12 frame];
    r17 = DY_SDK_CALL(CGRectGetWidth, r16, 0, r8, r9);
    if (d0 > 16) goto label_0x14f384;
    r18 = DY_SDK_CALL(CGRectGetHeight, r17, 0, r8, r9);
    if (d0 <= 16) goto label_0x14f43c;

label_0x14f384: ;
    r19 = [self sortButton];
    if (!r19) goto label_0x14f3b4;

label_0x14f39c: ;
    r20 = [self sortButton];
    r21 = [(id)r20 setHidden:1];

label_0x14f3b4: ;
    goto label_0x14f410;
    if ((*stack_chk_guard) != v8) goto label_0x14fa78;
    [self detach];
    return;

label_0x14f3e0: ;
    r22 = [self sortButton];
    if (!r22) goto label_0x14f414;
    r23 = [self sortButton];
    r24 = [(id)r23 setHidden:1];

label_0x14f410: ;
    if ((*stack_chk_guard) != v8) goto label_0x14fa78;
    return;

label_0x14f43c: ;
    r25 = [(id)r15 subviews];
    r26 = [(id)r25 copy];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0xc0 objects:&local_0x200 count:16];
    if (!r27) goto label_0x14f4d8;

label_0x14f478: ;

label_0x14f47c: ;
    if ((*v8) == (*v8)) goto label_0x14f48c;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);

label_0x14f48c: ;
    r29 = [DICommentSortButton class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x14f4c0;
    r31 = [self sortButton];
    if (v8[0] == r31) goto label_0x14f4c0;
    r32 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r27) goto label_0x14f47c;
    r33 = [(id)r26 countByEnumeratingWithState:&local_0xc0 objects:&local_0x200 count:16];
    if (r33) goto label_0x14f478;
    if (!r13) goto label_0x14f558;
    r34 = [(id)r13 superview];
    if (!r34) goto label_0x14f55c;
    r35 = [(id)r13 superview];
    r36 = [(id)r13 frame];
    r37 = [(id)r35 convertRect:(0 + 1) toView:&local_0x200];
    r38 = DY_SDK_CALL(CGRectGetMinX, r35, r29, (0 + 1), &local_0x200);
    r39 = DY_SDK_CALL(CGRectGetMaxX, r38, r29, (0 + 1), &local_0x200);
    goto label_0x14f55c;

label_0x14f558: ;
    r40 = DY_SDK_CALL(CGRectGetWidth);
    r41 = DY_SDK_CALL(CGRectGetHeight, r40);
    r42 = DY_SDK_CALL(CGRectGetMinX, r41);
    r43 = DY_SDK_CALL(CGRectGetMinY, r42);

label_0x14f5c0: ;
    if (w9 == 3) goto label_0x14f714;
    r44 = [(0 + 1) subviews];
    r45 = [(id)r44 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (!r45) goto label_0x14f708;

label_0x14f600: ;
    if ((*v8) == (*v8)) goto label_0x14f610;
    r46 = DY_SDK_CALL(objc_enumerationMutation, r44);

label_0x14f610: ;
    if (v8[0] == r12) goto label_0x14f6ac;
    r47 = [self sortButton];
    if (v8[0] == r47) goto label_0x14f6ac;
    r48 = [DICommentSortButton class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r48);
    if ((r49 & 1)) goto label_0x14f6ac;
    r50 = [v8[0] isHidden];
    if ((r50 & 1)) goto label_0x14f6ac;
    r51 = [v8[0] alpha];
    if (d0 > d8) goto label_0x14f6ac;
    r52 = [UIControl class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r52);
    if (!(r53 & 1)) goto label_0x14f6ac;
    r54 = [v8[0] frame];
    r55 = DY_SDK_CALL(CGRectIntersection, r54, r52);
    r56 = DY_SDK_CALL(CGRectIsNull, r55, r52);
    if ((r56 & 1)) goto label_0x14f6ac;
    r57 = DY_SDK_CALL(CGRectGetWidth, r56, r52);
    if (d0 <= d9) goto label_0x14f6ac;
    r58 = DY_SDK_CALL(CGRectGetHeight, r57, r52);
    if (d0 > d9) goto label_0x14f6c8;
    if ((0 + 1) < r45) goto label_0x14f604;
    r59 = [(id)r44 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (r59) goto label_0x14f600;
    goto label_0x14f708;
    r60 = [v8[0] frame];
    r61 = DY_SDK_CALL(CGRectGetMinX, r60, r52, &local_0x80, &local_0x180);
    goto label_0x14f5c0;
    r62 = DY_SDK_CALL(CGRectGetMinX, r44, r52, &local_0x80, &local_0x180);
    if ((((d0 - d14) - d1) + ((d0 - d14) - d1)) <= 8) goto label_0x14f748;
    r63 = [self sortButton];
    if (r63) goto label_0x14f39c;
    goto label_0x14f3b4;

label_0x14f748: ;
    r64 = [self ensureButton];
    r65 = [(id)r64 superview];
    if (r65 == (*v8)) goto label_0x14f780;
    r66 = [(id)r64 removeFromSuperview];
    r67 = [(*v8) addSubview:r64];

label_0x14f780: ;
    r68 = [(id)r64 setFrame:CGRectMake(d0, d1, d2, d3)];
    r69 = [(id)r64 setHidden:0];
    r70 = [(id)r12 alpha];
    r71 = [(id)r64 setAlpha:d0];
    r72 = [(*v8) bringSubviewToFront:r64];
    r73 = DY_SDK_CALL(CGRectGetMinX, r72, r64);
    r74 = [(*v8) subviews];
    r75 = [(id)r74 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (!r75) goto label_0x14f950;

label_0x14f7f8: ;
    if ((*v8) == (*v8)) goto label_0x14f808;
    r76 = DY_SDK_CALL(objc_enumerationMutation, r74);

label_0x14f808: ;
    if (v8[0] == r64) goto label_0x14f938;
    r77 = [DICommentSortButton class];
    r78 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r77);
    if ((r78 & 1)) goto label_0x14f938;
    r79 = [UIControl class];
    r80 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r79);
    if ((r80 & 1)) goto label_0x14f938;
    r81 = [v8[0] isHidden];
    if ((r81 & 1)) goto label_0x14f938;
    r82 = [v8[0] alpha];
    if (d0 > d8) goto label_0x14f938;
    r83 = [v8[0] frame];
    r84 = DY_SDK_CALL(CGRectGetHeight, r83, r79);
    if (d0 ls 2) goto label_0x14f938;
    r85 = DY_SDK_CALL(CGRectGetHeight, r84, r79);
    r86 = DY_SDK_CALL(CGRectGetHeight, r85, r79);
    if (d9 > (d0 * 2)) goto label_0x14f938;
    r87 = DY_SDK_CALL(CGRectGetMaxY, r86, r79);
    r88 = DY_SDK_CALL(CGRectGetMinY, r87, r79);
    if (d9 ls ((d0 * 2) + 2)) goto label_0x14f938;
    r89 = DY_SDK_CALL(CGRectGetMinY, r88, r79);
    r90 = DY_SDK_CALL(CGRectGetMaxY, r89, r79);
    if (d9 >= (((d0 * 2) + 2) + -2)) goto label_0x14f938;
    r91 = DY_SDK_CALL(CGRectGetMinX, r90, r79);
    if ((((d0 * 2) + 2) + -2) <= -2) goto label_0x14f938;
    r92 = DY_SDK_CALL(CGRectGetMaxX, r91, r79);
    if ((((d0 * 2) + 2) + -2) <= -2) goto label_0x14f938;
    r93 = DY_SDK_CALL(CGRectGetMinX, r92, r79);
    if (d2 < 24) goto label_0x14f938;
    r94 = [v8[0] setFrame:CGRectMake(24, -2, d2, d3)];
    r95 = [UILabel class];
    r96 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r95);
    if (!(r96 & 1)) goto label_0x14f938;
    r97 = [v8[0] setLineBreakMode:4];
    if ((0 + 1) < r75) goto label_0x14f7fc;
    r98 = [(id)r74 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (r98) goto label_0x14f7f8;
    r99 = hook_or_fn_0x14fc88(r74, r95, &local_0x40, &local_0x100);
    if (!r99) goto label_0x14f98c;
    r100 = [(id)r99 workID];
    r101 = hook_or_fn_0x14fea0(r100, r95, &local_0x40, &local_0x100);
    goto label_0x14f990;

label_0x14f98c: ;

label_0x14f990: ;
    r102 = [(id)r64 setActiveMode:v2];
    if (!r99) goto label_0x14f9cc;
    r103 = [(id)r99 workID];
    r104 = hook_or_fn_0x14ff18(r103);
    goto label_0x14f9d0;

label_0x14f9cc: ;

label_0x14f9d0: ;
    r105 = [(id)r64 setActiveRegion:0];
    if (!r99) goto label_0x14f9e8;
    r106 = [(id)r64 setAnchorReference:r12];
    r107 = hook_or_fn_0x14ff84((0 + 1), r12);
    r108 = hook_or_fn_0x1500f4(r12, r12);
    if (!r108) goto label_0x14fa24;
    goto label_0x14fa38;

label_0x14fa24: ;
    r109 = hook_or_fn_0x1500f4(r13);
    r110 = [(id)r12 layer];
    r111 = [(id)r110 cornerRadius];
    r112 = [(id)r64 refreshAppearanceWithDarkStyle:r107 anchorBg:r109 cornerRadius:v4];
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
    r1 = [self sortButton];
    if (!r1) goto label_0x14fac8;
    r2 = [self sortButton];
    r3 = [(id)r2 removeFromSuperview];
    [self setSortButton:0];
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

// [0x14fb18..0x14fb34]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
