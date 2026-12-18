// ============================================================================
//  DKPreviewRowState.mm
//  Subsystem : DK / Features
//  Hierarchy : DKPreviewRowState : NSObject
//  Layout    : Binary Class @ 0x889b48 | Instance Size: 48 bytes
//  Members   : 6 ivars, 6 properties, 13 methods, 12 helper/hook funcs
//  Pref Keys : DYInsMediaSaveChatSticker, DYInsMediaSaveCommentSticker
//  Class Refs: AWELongPressPanelViewGroupModel, DITopDropCustomizeVC, NSArray, NSDictionary, NSLayoutConstraint, NSMutableArray, NSString, UIButton (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4de0fc..0x4de1b8] // Keys: DYInsMediaSaveCommentSticker | Refs: UIMenuItem
DYVal hook_or_fn_0x4de0fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DKPrefBool(@"DYInsMediaSaveCommentSticker", arg1, arg2, arg3);
    if (!r1) goto label_0x4de150;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"addSticker", arg1, arg2, arg3);
    r3 = hook_or_fn_0x4de1b8(arg2, r2, arg2, arg3);
    if (!r3) goto label_0x4de150;
    r4 = hook_or_fn_0x4de1b8(arg2, @selector(dk_saveCommentSticker:), arg2, arg3);
    if (!(r4 & 1)) goto label_0x4de168;

label_0x4de150: ;
    return (g_data_0x891668)(arg0, arg1, arg2);

label_0x4de15c: ;
    return arg2;
    r5 = [(id)arg2 mutableCopy];
    r6 = [[UIMenuItem alloc] initWithTitle:@"保存表情包" action:@selector(dk_saveCommentSticker:)];
    r7 = [(id)r5 addObject:r6];
    r8 = hook_or_fn_0x4e435c(5, r6, @selector(dk_saveCommentSticker:));
    return (g_data_0x891668)(arg0, arg1, r5, @selector(dk_saveCommentSticker:));
    goto label_0x4de15c;

label_0x4de168: ;
    return (DYVal)DYVal();
}

// [0x4de1b8..0x4de258] // Refs: UIMenuItem
DYVal hook_or_fn_0x4de1b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x4de22c;

label_0x4de1e4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4de1f4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r3 = [UIMenuItem class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r3);
    if (!(r4 & 1)) goto label_0x4de218;
    r5 = [(*v8)[0] action];
    if (r5 == arg1) goto label_0x4de234;
    if ((0 + 1) < r1) goto label_0x4de1e8;
    r6 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4de1e4;

label_0x4de22c: ;
    goto label_0x4de238;

label_0x4de234: ;
    if ((*stack_chk_guard) != v8) goto label_0x4de254;
    return 1;

label_0x4de254: ;

label_0x4de1e8: ;
label_0x4de1f4: ;
label_0x4de218: ;
label_0x4de238: ;
    return (DYVal)DYVal();
}

// [0x4de258..0x4de274] // GlobalBlock struct @ 0x7509f8 | Keys: DYInsMediaSaveCommentSticker
DYVal __global_block_invoke_0x4de258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsMediaSaveCommentSticker", @"下载评论区表情包", @"长按评论表情的菜单、单击评论表情后的表情页里增加「下载表情包」；也可长按评论直接下载。动图存为 GIF。", arg3);
}

// [0x4de480..0x4de4b4]
DYVal hook_or_fn_0x4de480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4de5f4(arg0, arg1, arg2, arg3);
    return (g_data_0x891678)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4de76c(arg0, arg1, arg2, arg3);
}

// [0x4de4b4..0x4de4e4]
DYVal hook_or_fn_0x4de4b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4de5f4(arg0, arg1, arg2, arg3);
    return (g_data_0x891680)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4de76c(arg0, arg1, arg2, arg3);
}

// [0x4de4e4..0x4de518]
DYVal hook_or_fn_0x4de4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4de5f4(arg0, arg1, arg2, arg3);
    return (g_data_0x891688)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4de76c(arg0, arg1, arg2, arg3);
}

// [0x4de518..0x4de5f4] // Refs: NSArray
DYVal hook_or_fn_0x4de518(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [(id)arg0 model];
    r2 = hook_or_fn_0x4e3f14(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4eb128(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x031004(arg0, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(p_hidePreview), arg2, arg3);
    if (!(r5 & 1)) goto label_0x4de594;
    r6 = [(id)arg0 p_hidePreview];

label_0x4de594: ;
    if (!r3) goto label_0x4de5bc;
    r7 = [NSArray arrayWithObjects:&local_0x0 count:1];
    goto label_0x4de5c0;

label_0x4de5c0: ;
    r8 = hook_or_fn_0x4e972c(NSArray0__struct, @"表情预览", r4);
    if (!r3) goto label_0x4de5d8;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4de5f0;
    return r3;

label_0x4de5f0: ;

label_0x4de5bc: ;
label_0x4de5d8: ;
    return (DYVal)DYVal();
}

// [0x4de5f4..0x4de76c] // Refs: NSLayoutConstraint
DYVal hook_or_fn_0x4de5f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd35, arg2, arg3);
    if (!r1) goto label_0x4de750;
    r2 = [(id)r1 added];
    r3 = [NSLayoutConstraint deactivateConstraints:r2];
    r4 = [(id)r1 added];
    r5 = [(id)r4 removeAllObjects];
    r6 = [(id)r1 disabled];
    r7 = [NSLayoutConstraint activateConstraints:r6];
    r8 = [(id)r1 disabled];
    r9 = [(id)r8 removeAllObjects];
    r10 = [(id)r1 separators];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r11) goto label_0x4de6e8;

label_0x4de6bc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4de6cc;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r11) goto label_0x4de6c0;
    r14 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r14) goto label_0x4de6bc;
    r15 = [(id)r1 separators];
    r16 = [(id)r15 removeAllObjects];
    r17 = [(id)r1 separatorChanged];
    if (!r17) goto label_0x4de730;
    r18 = [(id)r1 separatorWasHidden];
    r19 = [(id)arg0 verticalSeparateLineView];
    r20 = [(id)r19 setHidden:r18];
    r21 = [(id)r1 setSeparatorChanged:0];
    r22 = [(id)r1 button];
    r23 = [(id)r22 removeFromSuperview];
    if ((*stack_chk_guard) != (*v8)) goto label_0x4de768;
    return arg0;

label_0x4de768: ;

label_0x4de6c0: ;
label_0x4de6cc: ;
label_0x4de6e8: ;
label_0x4de730: ;
label_0x4de750: ;
    return (DYVal)DYVal();
}

// [0x4de76c..0x4df314] // Keys: DYInsMediaSaveChatSticker | Refs: DITopDropCustomizeVC, DKPreviewRowState, NSArray, NSLayoutConstraint
DYVal hook_or_fn_0x4de76c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143;
    DYVal local_0x100, local_0x140, local_0x160, local_0x1e0, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8, w8;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x4de5f4(arg0, v30, arg2, arg3);
    r2 = DKPrefBool(@"DYInsMediaSaveChatSticker", v30, arg2, arg3);
    if (!r2) goto label_0x4df2f8;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(shouldShowOptionButtons), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4de7bc;
    r4 = [(id)arg0 shouldShowOptionButtons];
    if (!r4) goto label_0x4df2f8;

label_0x4de7bc: ;
    r5 = [(id)arg0 model];
    r6 = hook_or_fn_0x4e3f14(r5);
    r7 = [(id)r6 count];
    if (!r7) goto label_0x4df2f8;
    r8 = [(id)arg0 container];
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd35);
    if (r9) goto label_0x4de8a8;
    r10 = [DKPreviewRowState new];
    r11 = [NSMutableArray array];
    r12 = [(id)r10 setDisabled:r11];
    r13 = [NSMutableArray array];
    r14 = [(id)r10 setAdded:r13];
    r15 = [NSMutableArray array];
    r16 = [(id)r10 setSeparators:r15];
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd35, r10, 1);
    r18 = [(id)r10 button];
    r19 = [NSMutableArray array];
    r20 = [@[@"checkSeriesButton", @"addToCustomButton", @"deleteFromCustomButton", @"deleteDoubleCheckButton", @"sendButton", @"gagasEditButton"] countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xf0) count:16];
    if (!r20) goto label_0x4de9bc;

label_0x4de908: ;

label_0x4de90c: ;
    if ((*v8) == DITopDropCustomizeVC) goto label_0x4de91c;
    r21 = DY_SDK_CALL(objc_enumerationMutation, @[@"checkSeriesButton", @"addToCustomButton", @"deleteFromCustomButton", @"deleteDoubleCheckButton", @"sendButton", @"gagasEditButton"]);

label_0x4de91c: ;
    r22 = hook_or_fn_0x4e2fb0(arg0, v8[0]);
    r23 = [UIButton class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23);
    if (!(r24 & 1)) goto label_0x4de99c;
    if (r22 == r18) goto label_0x4de99c;
    r25 = [(id)r22 isHidden];
    if ((r25 & 1)) goto label_0x4de99c;
    r26 = [(id)r22 alpha];
    if (d0 <= d8) goto label_0x4de99c;
    r27 = [(id)r22 superview];
    r28 = [(id)arg0 container];
    if (r27 != r28) goto label_0x4de99c;
    r29 = [(id)r19 addObject:r22];
    if ((0 + 1) < r20) goto label_0x4de90c;
    r30 = [@[@"checkSeriesButton", @"addToCustomButton", @"deleteFromCustomButton", @"deleteDoubleCheckButton", @"sendButton", @"gagasEditButton"] countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xf0) count:16];
    if (r30) goto label_0x4de908;
    if (!r8) goto label_0x4df2ec;
    r31 = [(id)r19 count];
    if (!r31) goto label_0x4df2ec;
    r32 = [(id)r19 count];
    if (r32 hi 2) goto label_0x4df2ec;
    r33 = [(id)r19 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1e0 count:16];
    if (!r33) goto label_0x4debf8;

label_0x4dea1c: ;

label_0x4dea20: ;
    if ((*v8) == (*r8)) goto label_0x4dea34;
    r34 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x4dea34: ;
    r35 = [(id)r8 constraints];
    r36 = [NSMutableArray arrayWithArray:r35];
    r37 = [v8[0] constraints];
    r38 = [(id)r36 addObjectsFromArray:r37];
    r39 = [(id)r36 countByEnumeratingWithState:&local_0x80 objects:&local_0x160 count:16];
    if (!r39) goto label_0x4debc8;

label_0x4deaa4: ;
    if ((*v8) == (*v8)) goto label_0x4deab4;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r36);

label_0x4deab4: ;
    r41 = [v8[0] isActive];
    if (!r41) goto label_0x4debac;
    r42 = [v8[0] class];
    r43 = DY_SDK_CALL(NSStringFromClass, r42);
    r44 = [(id)r43 containsString:@"ContentSize"];
    if ((r44 & 1)) goto label_0x4debac;
    r45 = [v8[0] firstItem];
    if (r45 == v8[0]) goto label_0x4deb0c;
    goto label_0x4deb20;

label_0x4deb0c: ;
    r46 = [v8[0] firstAttribute];
    r47 = [v8[0] secondItem];
    if (r47 == v8[0]) goto label_0x4deb4c;
    if ((((r46 hi 19) ? 0 : w8) & 1)) goto label_0x4deb70;
    goto label_0x4debac;

label_0x4deb4c: ;
    r48 = [v8[0] secondAttribute];
    if (r48 hi 19) goto label_0x4deb40;
    if (r48 == 19) goto label_0x4deb40;

label_0x4deb70: ;
    r49 = [(id)r10 disabled];
    r50 = [(id)r49 containsObject:v8[0]];
    if ((r50 & 1)) goto label_0x4debac;
    r51 = [(id)r10 disabled];
    r52 = [(id)r51 addObject:v8[0]];
    if ((0 + 1) < r39) goto label_0x4deaa8;
    r53 = [(id)r36 countByEnumeratingWithState:&local_0x80 objects:&local_0x160 count:16];
    if (r53) goto label_0x4deaa4;
    if ((0 + 1) < r33) goto label_0x4dea20;
    r54 = [(id)r19 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1e0 count:16];
    if (r54) goto label_0x4dea1c;

label_0x4debf8: ;
    r55 = [(id)r10 disabled];
    r56 = [NSLayoutConstraint deactivateConstraints:r55];
    r57 = [(id)r19 firstObject];
    r58 = [(id)r10 button];
    if (r58) goto label_0x4dece0;
    r59 = [UIButton buttonWithType:0];
    r60 = [(id)r59 setTranslatesAutoresizingMaskIntoConstraints:0];
    r61 = [(id)r59 titleLabel];
    r62 = [(id)r61 setAdjustsFontSizeToFitWidth:1];
    r63 = [(id)r59 titleLabel];
    r64 = [(id)r63 setMinimumScaleFactor:1];
    r65 = [(id)r59 addTarget:arg0 action:@selector(dk_previewSave:) forControlEvents:64];
    r66 = [(id)r10 setButton:r59];
    r67 = [(id)r57 titleColorForState:0];
    if (!r67) goto label_0x4ded0c;
    goto label_0x4ded20;

label_0x4ded0c: ;
    r68 = [v8[0xbb0] labelColor];
    r69 = [(id)r57 titleLabel];
    r70 = [(id)r69 font];
    if (r70) goto label_0x4ded68;
    r71 = [UIFont systemFontOfSize:14];

label_0x4ded68: ;
    r72 = [(id)r59 titleLabel];
    r73 = [(id)r72 setFont:r71];
    if (r70) goto label_0x4ded90;
    r74 = [(id)r59 setTitleColor:r68 forState:0];
    r75 = [(id)r68 colorWithAlphaComponent:r68];
    r76 = [(id)r59 setTitleColor:r75 forState:1];
    r77 = [(id)r19 count];
    r78 = [(id)r59 setTitle:((r77 == 1) ? @"保存表情包" : @"保存") forState:0];
    r79 = [(id)r8 addSubview:r59];
    r80 = [(id)r19 arrayByAddingObject:r59];
    r81 = [(id)r10 added];
    r82 = [(id)r80 firstObject];
    r83 = [(id)r82 leadingAnchor];
    r84 = [(id)r8 leadingAnchor];
    r85 = [(id)r83 constraintEqualToAnchor:r84];
    r86 = [(id)r81 addObject:r85];
    r87 = [(id)r80 lastObject];
    r88 = [(id)r87 trailingAnchor];
    r89 = [(id)r8 trailingAnchor];
    r90 = [(id)r88 constraintEqualToAnchor:r89];
    r91 = [(id)r81 addObject:r90];
    r92 = [(id)r80 count];
    if (1 >= r92) goto label_0x4defd8;
    r93 = [(id)r80 objectAtIndexedSubscript:1];
    r94 = [(id)r93 leadingAnchor];
    r95 = [(id)r80 objectAtIndexedSubscript:(1 - 1)];
    r96 = [(id)r95 trailingAnchor];
    r97 = [(id)r94 constraintEqualToAnchor:r96];
    r98 = [(id)r81 addObject:r97];
    r99 = [(id)r80 objectAtIndexedSubscript:1];
    r100 = [(id)r99 widthAnchor];
    r101 = [(id)r80 firstObject];
    r102 = [(id)r101 widthAnchor];
    r103 = [(id)r100 constraintEqualToAnchor:r102];
    r104 = [(id)r81 addObject:r103];
    goto label_0x4deee4;

label_0x4defd8: ;
    r105 = [(id)r59 topAnchor];
    r106 = [(id)r57 topAnchor];
    r107 = [(id)r105 constraintEqualToAnchor:r106];
    r108 = [(id)r81 addObject:r107];
    r109 = [(id)r59 bottomAnchor];
    r110 = [(id)r57 bottomAnchor];
    r111 = [(id)r109 constraintEqualToAnchor:r110];
    r112 = [(id)r81 addObject:r111];
    r113 = [(id)arg0 verticalSeparateLineView];
    if (!r113) goto label_0x4df0b8;
    r114 = [(id)r10 setSeparatorChanged:1];
    r115 = [(id)r113 isHidden];
    r116 = [(id)r10 setSeparatorWasHidden:r115];
    r117 = [(id)r80 count];
    r118 = [(id)r113 setHidden:(r117 != 2)];
    r119 = [(id)r80 count];
    if (r119 < 3) goto label_0x4df2c0;
    r120 = [(id)r80 count];
    if (1 >= r120) goto label_0x4df2c0;
    r121 = [UIView new];
    r122 = [(id)r121 setTranslatesAutoresizingMaskIntoConstraints:0];
    r123 = [(id)r113 backgroundColor];
    if (r123) goto label_0x4df124;
    r124 = [UIColor separatorColor];
    r125 = [(id)r121 setBackgroundColor:r124];
    if (r123) goto label_0x4df130;
    r126 = [(id)r8 addSubview:r121];
    r127 = [(id)r10 separators];
    r128 = [(id)r127 addObject:r121];
    r129 = [(id)r121 widthAnchor];
    r130 = [(id)r129 constraintEqualToConstant:r121];
    r131 = [(id)r121 heightAnchor];
    r132 = [(id)r131 constraintEqualToConstant:r121];
    r133 = [(id)r121 centerXAnchor];
    r134 = [(id)r80 objectAtIndexedSubscript:1];
    r135 = [(id)r134 leadingAnchor];
    r136 = [(id)r133 constraintEqualToAnchor:r135];
    r137 = [(id)r121 centerYAnchor];
    r138 = [(id)r57 centerYAnchor];
    r139 = [(id)r137 constraintEqualToAnchor:r138];
    r140 = [NSArray arrayWithObjects:&local_0x140 count:4];
    r141 = [(id)r81 addObjectsFromArray:r140];
    goto label_0x4df0d4;

label_0x4df2c0: ;
    r142 = [NSLayoutConstraint activateConstraints:r81];
    r143 = hook_or_fn_0x4e435c(9, r81);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4df310;
    return arg0;

label_0x4df310: ;

label_0x4de8a8: ;
label_0x4de99c: ;
label_0x4de9bc: ;
label_0x4deaa8: ;
label_0x4deb20: ;
label_0x4deb40: ;
label_0x4debac: ;
label_0x4debc8: ;
label_0x4dece0: ;
label_0x4ded20: ;
label_0x4ded90: ;
label_0x4deee4: ;
label_0x4df0b8: ;
label_0x4df0d4: ;
label_0x4df124: ;
label_0x4df130: ;
label_0x4df2ec: ;
label_0x4df2f8: ;
    return (DYVal)DYVal();
}

// [0x4df46c..0x4df4cc]
DYVal hook_or_fn_0x4df46c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891698)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4df52c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4df948(arg0, r2, 0, arg3);
    return r3;
}

// [0x4df4cc..0x4df52c]
DYVal hook_or_fn_0x4df4cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8916a8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4df52c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4df948(arg0, r2, 1, arg3);
    return r3;
}

// [0x4df52c..0x4df948] // Refs: AWELongPressPanelViewGroupModel, NSArray, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x4df52c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x50, local_0x90, local_0xd0, local_0xe0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4df920;
    r3 = [(id)arg0 count];
    if (!r3) goto label_0x4df920;
    r4 = [NSMutableArray array];
    r5 = [(id)arg0 count];
    r6 = [NSMutableArray arrayWithCapacity:r5];
    r7 = [(id)arg0 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x4df8f8;

label_0x4df5dc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4df5f0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x4df5f0: ;
    r9 = hook_or_fn_0x4e2fb0(v8[0], @"groupArr");
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10);
    if (!(r11 & 1)) goto label_0x4df790;
    r12 = [(id)r9 count];
    r13 = [NSMutableArray arrayWithCapacity:r12];
    r14 = [(id)r9 countByEnumeratingWithState:&local_0x50 objects:&local_0xf0 count:16];
    if (!r14) goto label_0x4df764;

label_0x4df65c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4df66c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x4df66c: ;
    r16 = hook_or_fn_0x4e0830(v8[0]);
    r17 = hook_or_fn_0x4e2fb0(v8[0], @"describeString");
    if ((r16 - 1) hi 0x1e12) goto label_0x4df744;
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x4df744;
    r20 = [(id)r17 length];
    if (!r20) goto label_0x4df744;
    r21 = [NSString stringWithFormat:@"%llu"];
    r22 = [NSDictionary dictionaryWithObjects:&local_0xe0 forKeys:&local_0xd0 count:2];
    r23 = [(id)r4 addObject:r22];
    r24 = hook_or_fn_0x4d9e54(0, r21, r22, &local_0xd0);
    if (!(r24 & 1)) goto label_0x4df744;
    goto label_0x4df748;
    r25 = [(id)r13 addObject:v8[0]];
    if ((0 + 1) < r14) goto label_0x4df660;
    r26 = [(id)r9 countByEnumeratingWithState:&local_0x50 objects:&local_0xf0 count:16];
    if (r26) goto label_0x4df65c;
    r27 = [(id)r13 count];
    r28 = [(id)r9 count];
    if (r27 != r28) goto label_0x4df79c;
    r29 = [(id)r6 addObject:&local_0x50];
    goto label_0x4df8b0;

label_0x4df790: ;
    r30 = [(id)r6 addObject:r13];
    goto label_0x4df8c8;
    r31 = [(id)r13 count];
    if (!r31) goto label_0x4df8b0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelViewGroupModel")) goto label_0x4df89c;
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelViewGroupModel"), r13);
    if (!(r32 & 1)) goto label_0x4df860;
    r33 = [DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelViewGroupModel") new];
    r34 = [(id)r17 groupType];
    r35 = [(id)r33 setGroupType:r34];
    r36 = [(id)r17 isModern];
    r37 = [(id)r33 setIsModern:r36];
    r38 = [(id)r17 cellHeight];
    r39 = [(id)r33 setCellHeight:r38];
    r40 = [(id)r17 hasMore];
    r41 = [(id)r33 setHasMore:r40];
    r42 = [(id)r17 numberOfRowsInSection];
    r43 = [(id)r17 groupArr];
    r44 = [NSArray class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r43, r44, r40);
    if (!(r45 & 1)) goto label_0x4df868;
    r46 = [(id)r17 groupArr];
    goto label_0x4df86c;

label_0x4df860: ;
    goto label_0x4df89c;

label_0x4df868: ;
    r47 = [0 count];
    if (r42 != r47) goto label_0x4df884;
    r48 = [(id)r13 count];
    r49 = [0 setNumberOfRowsInSection:r48];
    r50 = [0 setGroupArr:r13];
    if (!0) goto label_0x4df8ac;
    r51 = [(id)r6 addObject:0];
    if ((0 + 1) < r7) goto label_0x4df5e4;
    r52 = [@selector(iconOnlyMode) countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r52) goto label_0x4df5dc;
    r53 = [(id)r4 count];
    if (!r53) goto label_0x4df910;
    r54 = hook_or_fn_0x4d9bfc(0, r4, &local_0x90, (v29 - 0xe0));
    goto label_0x4df928;
    if ((*stack_chk_guard) != r6) goto label_0x4df944;
    return @selector(iconOnlyMode);

label_0x4df944: ;

label_0x4df5e4: ;
label_0x4df660: ;
label_0x4df744: ;
label_0x4df748: ;
label_0x4df764: ;
label_0x4df79c: ;
label_0x4df86c: ;
label_0x4df884: ;
label_0x4df89c: ;
label_0x4df8ac: ;
label_0x4df8b0: ;
label_0x4df8c8: ;
label_0x4df8f8: ;
label_0x4df910: ;
label_0x4df920: ;
label_0x4df928: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKPreviewRowState

@implementation DKPreviewRowState

// [0x4de274..0x4de278]
- (id)button {
    return self->_button;
}

// [0x4de278..0x4de294]
- (void)setButton:(id)button {
    self->_button = button;
    return;
}

// [0x4de294..0x4de298]
- (id)disabled {
    return self->_disabled;
}

// [0x4de298..0x4de2b4]
- (void)setDisabled:(id)disabled {
    self->_disabled = disabled;
    return;
}

// [0x4de2b4..0x4de2b8]
- (id)added {
    return self->_added;
}

// [0x4de2b8..0x4de2d4]
- (void)setAdded:(id)added {
    self->_added = added;
    return;
}

// [0x4de2d4..0x4de2d8]
- (id)separators {
    return self->_separators;
}

// [0x4de2d8..0x4de2f4]
- (void)setSeparators:(id)separators {
    self->_separators = separators;
    return;
}

// [0x4de2f4..0x4de2f8]
- (BOOL)separatorChanged {
    return self->_separatorChanged;
}

// [0x4de2f8..0x4de2fc]
- (void)setSeparatorChanged:(BOOL)separatorChanged {
    self->_separatorChanged = separatorChanged;
    return;
}

// [0x4de2fc..0x4de300]
- (BOOL)separatorWasHidden {
    return self->_separatorWasHidden;
}

// [0x4de300..0x4de304]
- (void)setSeparatorWasHidden:(BOOL)separatorWasHidden {
    self->_separatorWasHidden = separatorWasHidden;
    return;
}

// [0x4de304..0x4de328]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
