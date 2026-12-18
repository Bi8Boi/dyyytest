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
    r2 = DYCallSDK(NSSelectorFromString, @"addSticker", arg1, arg2, arg3);
    r3 = hook_or_fn_0x4de1b8(arg2, r2, arg2, arg3);
    if (!r3) goto label_0x4de150;
    r4 = hook_or_fn_0x4de1b8(arg2, @selector(dk_saveCommentSticker:), arg2, arg3);
    if (!(r4 & 1)) goto label_0x4de168;

label_0x4de150: ;
    return (g_data_0x891668)(arg0, arg1, arg2);

label_0x4de15c: ;
    return arg2;
    r5 = DYMsg(arg2, @selector(mutableCopy));
    r6 = DYMsg(DYMsg(objc_getClass("UIMenuItem"), @selector(alloc)), @selector(initWithTitle:action:), @"保存表情包", @selector(dk_saveCommentSticker:));
    r7 = DYMsg(r5, @selector(addObject:), r6);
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
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4de22c;

label_0x4de1e4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4de1f4;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);
    r3 = DYMsg(objc_getClass("UIMenuItem"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r3);
    if (!(r4 & 1)) goto label_0x4de218;
    r5 = DYMsg((*DYVal(v8))[0], @selector(action));
    if (r5 == arg1) goto label_0x4de234;
    if ((0 + 1) < r1) goto label_0x4de1e8;
    r6 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4de1e4;

label_0x4de22c: ;
    goto label_0x4de238;

label_0x4de234: ;
    if (stack_chk_guard != v8) goto label_0x4de254;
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
    r1 = DYMsg(arg0, @selector(model));
    r2 = hook_or_fn_0x4e3f14(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4eb128(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x031004(arg0, arg1, arg2, arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(p_hidePreview), arg2, arg3);
    if (!(r5 & 1)) goto label_0x4de594;
    r6 = DYMsg(arg0, @selector(p_hidePreview));

label_0x4de594: ;
    if (!r3) goto label_0x4de5bc;
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    goto label_0x4de5c0;

label_0x4de5c0: ;
    r8 = hook_or_fn_0x4e972c(NSArray0__struct, @"表情预览", r4);
    if (!r3) goto label_0x4de5d8;
    if (stack_chk_guard != stack_chk_guard) goto label_0x4de5f0;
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd35, arg2, arg3);
    if (!r1) goto label_0x4de750;
    r2 = DYMsg(r1, @selector(added));
    r3 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(deactivateConstraints:), r2);
    r4 = DYMsg(r1, @selector(added));
    r5 = DYMsg(r4, @selector(removeAllObjects));
    r6 = DYMsg(r1, @selector(disabled));
    r7 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r6);
    r8 = DYMsg(r1, @selector(disabled));
    r9 = DYMsg(r8, @selector(removeAllObjects));
    r10 = DYMsg(r1, @selector(separators));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r11) goto label_0x4de6e8;

label_0x4de6bc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4de6cc;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r11) goto label_0x4de6c0;
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x4de6bc;
    r15 = DYMsg(r1, @selector(separators));
    r16 = DYMsg(r15, @selector(removeAllObjects));
    r17 = DYMsg(r1, @selector(separatorChanged));
    if (!r17) goto label_0x4de730;
    r18 = DYMsg(r1, @selector(separatorWasHidden));
    r19 = DYMsg(arg0, @selector(verticalSeparateLineView));
    r20 = DYMsg(r19, @selector(setHidden:), r18);
    r21 = DYMsg(r1, @selector(setSeparatorChanged:), 0);
    r22 = DYMsg(r1, @selector(button));
    r23 = DYMsg(r22, @selector(removeFromSuperview));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4de768;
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
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(shouldShowOptionButtons), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4de7bc;
    r4 = DYMsg(arg0, @selector(shouldShowOptionButtons));
    if (!r4) goto label_0x4df2f8;

label_0x4de7bc: ;
    r5 = DYMsg(arg0, @selector(model));
    r6 = hook_or_fn_0x4e3f14(r5);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x4df2f8;
    r8 = DYMsg(arg0, @selector(container));
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd35);
    if (r9) goto label_0x4de8a8;
    r10 = DYMsg(objc_getClass("DKPreviewRowState"), @selector(new));
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r12 = DYMsg(r10, @selector(setDisabled:), r11);
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r14 = DYMsg(r10, @selector(setAdded:), r13);
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r16 = DYMsg(r10, @selector(setSeparators:), r15);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd35, r10, 1);
    r18 = DYMsg(r10, @selector(button));
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r20 = DYMsg(@[@"checkSeriesButton", @"addToCustomButton", @"deleteFromCustomButton", @"deleteDoubleCheckButton", @"sendButton", @"gagasEditButton"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (!r20) goto label_0x4de9bc;

label_0x4de908: ;

label_0x4de90c: ;
    if ((*DYVal(v8)) == objc_getClass("DITopDropCustomizeVC")) goto label_0x4de91c;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"checkSeriesButton", @"addToCustomButton", @"deleteFromCustomButton", @"deleteDoubleCheckButton", @"sendButton", @"gagasEditButton"]);

label_0x4de91c: ;
    r22 = hook_or_fn_0x4e2fb0(arg0, v8[0]);
    r23 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23);
    if (!(r24 & 1)) goto label_0x4de99c;
    if (r22 == r18) goto label_0x4de99c;
    r25 = DYMsg(r22, @selector(isHidden));
    if ((r25 & 1)) goto label_0x4de99c;
    r26 = DYMsg(r22, @selector(alpha));
    if (d0 <= d8) goto label_0x4de99c;
    r27 = DYMsg(r22, @selector(superview));
    r28 = DYMsg(arg0, @selector(container));
    if (r27 != r28) goto label_0x4de99c;
    r29 = DYMsg(r19, @selector(addObject:), r22);
    if ((0 + 1) < r20) goto label_0x4de90c;
    r30 = DYMsg(@[@"checkSeriesButton", @"addToCustomButton", @"deleteFromCustomButton", @"deleteDoubleCheckButton", @"sendButton", @"gagasEditButton"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (r30) goto label_0x4de908;
    if (!r8) goto label_0x4df2ec;
    r31 = DYMsg(r19, @selector(count));
    if (!r31) goto label_0x4df2ec;
    r32 = DYMsg(r19, @selector(count));
    if (r32 > 2) goto label_0x4df2ec;
    r33 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1e0, 16);
    if (!r33) goto label_0x4debf8;

label_0x4dea1c: ;

label_0x4dea20: ;
    if ((*DYVal(v8)) == (*DYVal(r8))) goto label_0x4dea34;
    r34 = DYCallSDK(objc_enumerationMutation, r19);

label_0x4dea34: ;
    r35 = DYMsg(r8, @selector(constraints));
    r36 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r35);
    r37 = DYMsg(v8[0], @selector(constraints));
    r38 = DYMsg(r36, @selector(addObjectsFromArray:), r37);
    r39 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x160, 16);
    if (!r39) goto label_0x4debc8;

label_0x4deaa4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4deab4;
    r40 = DYCallSDK(objc_enumerationMutation, r36);

label_0x4deab4: ;
    r41 = DYMsg(v8[0], @selector(isActive));
    if (!r41) goto label_0x4debac;
    r42 = DYMsg(v8[0], @selector(class));
    r43 = DYCallSDK(NSStringFromClass, r42);
    r44 = DYMsg(r43, @selector(containsString:), @"ContentSize");
    if ((r44 & 1)) goto label_0x4debac;
    r45 = DYMsg(v8[0], @selector(firstItem));
    if (r45 == v8[0]) goto label_0x4deb0c;
    goto label_0x4deb20;

label_0x4deb0c: ;
    r46 = DYMsg(v8[0], @selector(firstAttribute));
    r47 = DYMsg(v8[0], @selector(secondItem));
    if (r47 == v8[0]) goto label_0x4deb4c;
    if ((((r46 > 19) ? DYVal(0 ) : DYVal(w8)) & 1)) goto label_0x4deb70;
    goto label_0x4debac;

label_0x4deb4c: ;
    r48 = DYMsg(v8[0], @selector(secondAttribute));
    if (r48 > 19) goto label_0x4deb40;
    if (r48 == 19) goto label_0x4deb40;

label_0x4deb70: ;
    r49 = DYMsg(r10, @selector(disabled));
    r50 = DYMsg(r49, @selector(containsObject:), v8[0]);
    if ((r50 & 1)) goto label_0x4debac;
    r51 = DYMsg(r10, @selector(disabled));
    r52 = DYMsg(r51, @selector(addObject:), v8[0]);
    if ((0 + 1) < r39) goto label_0x4deaa8;
    r53 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x160, 16);
    if (r53) goto label_0x4deaa4;
    if ((0 + 1) < r33) goto label_0x4dea20;
    r54 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1e0, 16);
    if (r54) goto label_0x4dea1c;

label_0x4debf8: ;
    r55 = DYMsg(r10, @selector(disabled));
    r56 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(deactivateConstraints:), r55);
    r57 = DYMsg(r19, @selector(firstObject));
    r58 = DYMsg(r10, @selector(button));
    if (r58) goto label_0x4dece0;
    r59 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r60 = DYMsg(r59, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r61 = DYMsg(r59, @selector(titleLabel));
    r62 = DYMsg(r61, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r63 = DYMsg(r59, @selector(titleLabel));
    r64 = DYMsg(r63, @selector(setMinimumScaleFactor:), 1);
    r65 = DYMsg(r59, @selector(addTarget:action:forControlEvents:), arg0, @selector(dk_previewSave:), 64);
    r66 = DYMsg(r10, @selector(setButton:), r59);
    r67 = DYMsg(r57, @selector(titleColorForState:), 0);
    if (!r67) goto label_0x4ded0c;
    goto label_0x4ded20;

label_0x4ded0c: ;
    r68 = DYMsg(v8[0xbb0], @selector(labelColor));
    r69 = DYMsg(r57, @selector(titleLabel));
    r70 = DYMsg(r69, @selector(font));
    if (r70) goto label_0x4ded68;
    r71 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);

label_0x4ded68: ;
    r72 = DYMsg(r59, @selector(titleLabel));
    r73 = DYMsg(r72, @selector(setFont:), r71);
    if (r70) goto label_0x4ded90;
    r74 = DYMsg(r59, @selector(setTitleColor:forState:), r68, 0);
    r75 = DYMsg(r68, @selector(colorWithAlphaComponent:), r68);
    r76 = DYMsg(r59, @selector(setTitleColor:forState:), r75, 1);
    r77 = DYMsg(r19, @selector(count));
    r78 = DYMsg(r59, @selector(setTitle:forState:), ((r77 == 1) ? DYVal(@"保存表情包" ) : DYVal(@"保存")), 0);
    r79 = DYMsg(r8, @selector(addSubview:), r59);
    r80 = DYMsg(r19, @selector(arrayByAddingObject:), r59);
    r81 = DYMsg(r10, @selector(added));
    r82 = DYMsg(r80, @selector(firstObject));
    r83 = DYMsg(r82, @selector(leadingAnchor));
    r84 = DYMsg(r8, @selector(leadingAnchor));
    r85 = DYMsg(r83, @selector(constraintEqualToAnchor:), r84);
    r86 = DYMsg(r81, @selector(addObject:), r85);
    r87 = DYMsg(r80, @selector(lastObject));
    r88 = DYMsg(r87, @selector(trailingAnchor));
    r89 = DYMsg(r8, @selector(trailingAnchor));
    r90 = DYMsg(r88, @selector(constraintEqualToAnchor:), r89);
    r91 = DYMsg(r81, @selector(addObject:), r90);
    r92 = DYMsg(r80, @selector(count));
    if (1 >= r92) goto label_0x4defd8;
    r93 = DYMsg(r80, @selector(objectAtIndexedSubscript:), 1);
    r94 = DYMsg(r93, @selector(leadingAnchor));
    r95 = DYMsg(r80, @selector(objectAtIndexedSubscript:), (1 - 1));
    r96 = DYMsg(r95, @selector(trailingAnchor));
    r97 = DYMsg(r94, @selector(constraintEqualToAnchor:), r96);
    r98 = DYMsg(r81, @selector(addObject:), r97);
    r99 = DYMsg(r80, @selector(objectAtIndexedSubscript:), 1);
    r100 = DYMsg(r99, @selector(widthAnchor));
    r101 = DYMsg(r80, @selector(firstObject));
    r102 = DYMsg(r101, @selector(widthAnchor));
    r103 = DYMsg(r100, @selector(constraintEqualToAnchor:), r102);
    r104 = DYMsg(r81, @selector(addObject:), r103);
    goto label_0x4deee4;

label_0x4defd8: ;
    r105 = DYMsg(r59, @selector(topAnchor));
    r106 = DYMsg(r57, @selector(topAnchor));
    r107 = DYMsg(r105, @selector(constraintEqualToAnchor:), r106);
    r108 = DYMsg(r81, @selector(addObject:), r107);
    r109 = DYMsg(r59, @selector(bottomAnchor));
    r110 = DYMsg(r57, @selector(bottomAnchor));
    r111 = DYMsg(r109, @selector(constraintEqualToAnchor:), r110);
    r112 = DYMsg(r81, @selector(addObject:), r111);
    r113 = DYMsg(arg0, @selector(verticalSeparateLineView));
    if (!r113) goto label_0x4df0b8;
    r114 = DYMsg(r10, @selector(setSeparatorChanged:), 1);
    r115 = DYMsg(r113, @selector(isHidden));
    r116 = DYMsg(r10, @selector(setSeparatorWasHidden:), r115);
    r117 = DYMsg(r80, @selector(count));
    r118 = DYMsg(r113, @selector(setHidden:), (r117 != 2));
    r119 = DYMsg(r80, @selector(count));
    if (r119 < 3) goto label_0x4df2c0;
    r120 = DYMsg(r80, @selector(count));
    if (1 >= r120) goto label_0x4df2c0;
    r121 = DYMsg(objc_getClass("UIView"), @selector(new));
    r122 = DYMsg(r121, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r123 = DYMsg(r113, @selector(backgroundColor));
    if (r123) goto label_0x4df124;
    r124 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r125 = DYMsg(r121, @selector(setBackgroundColor:), r124);
    if (r123) goto label_0x4df130;
    r126 = DYMsg(r8, @selector(addSubview:), r121);
    r127 = DYMsg(r10, @selector(separators));
    r128 = DYMsg(r127, @selector(addObject:), r121);
    r129 = DYMsg(r121, @selector(widthAnchor));
    r130 = DYMsg(r129, @selector(constraintEqualToConstant:), r121);
    r131 = DYMsg(r121, @selector(heightAnchor));
    r132 = DYMsg(r131, @selector(constraintEqualToConstant:), r121);
    r133 = DYMsg(r121, @selector(centerXAnchor));
    r134 = DYMsg(r80, @selector(objectAtIndexedSubscript:), 1);
    r135 = DYMsg(r134, @selector(leadingAnchor));
    r136 = DYMsg(r133, @selector(constraintEqualToAnchor:), r135);
    r137 = DYMsg(r121, @selector(centerYAnchor));
    r138 = DYMsg(r57, @selector(centerYAnchor));
    r139 = DYMsg(r137, @selector(constraintEqualToAnchor:), r138);
    r140 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x140, 4);
    r141 = DYMsg(r81, @selector(addObjectsFromArray:), r140);
    goto label_0x4df0d4;

label_0x4df2c0: ;
    r142 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r81);
    r143 = hook_or_fn_0x4e435c(9, r81);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4df310;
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
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4df920;
    r3 = DYMsg(arg0, @selector(count));
    if (!r3) goto label_0x4df920;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(arg0, @selector(count));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r5);
    r7 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r7) goto label_0x4df8f8;

label_0x4df5dc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4df5f0;
    r8 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x4df5f0: ;
    r9 = hook_or_fn_0x4e2fb0(v8[0], @"groupArr");
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10);
    if (!(r11 & 1)) goto label_0x4df790;
    r12 = DYMsg(r9, @selector(count));
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r12);
    r14 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xf0, 16);
    if (!r14) goto label_0x4df764;

label_0x4df65c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4df66c;
    r15 = DYCallSDK(objc_enumerationMutation, r9);

label_0x4df66c: ;
    r16 = hook_or_fn_0x4e0830(v8[0]);
    r17 = hook_or_fn_0x4e2fb0(v8[0], @"describeString");
    if ((r16 - 1) > 0x1e12) goto label_0x4df744;
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x4df744;
    r20 = DYMsg(r17, @selector(length));
    if (!r20) goto label_0x4df744;
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%llu");
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xe0, &local_0xd0, 2);
    r23 = DYMsg(r4, @selector(addObject:), r22);
    r24 = hook_or_fn_0x4d9e54(0, r21, r22, &local_0xd0);
    if (!(r24 & 1)) goto label_0x4df744;
    goto label_0x4df748;
    r25 = DYMsg(r13, @selector(addObject:), v8[0]);
    if ((0 + 1) < r14) goto label_0x4df660;
    r26 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xf0, 16);
    if (r26) goto label_0x4df65c;
    r27 = DYMsg(r13, @selector(count));
    r28 = DYMsg(r9, @selector(count));
    if (r27 != r28) goto label_0x4df79c;
    r29 = DYMsg(r6, @selector(addObject:), &local_0x50);
    goto label_0x4df8b0;

label_0x4df790: ;
    r30 = DYMsg(r6, @selector(addObject:), r13);
    goto label_0x4df8c8;
    r31 = DYMsg(r13, @selector(count));
    if (!r31) goto label_0x4df8b0;
    if (!DYCallSDK(NSClassFromString, @"AWELongPressPanelViewGroupModel")) goto label_0x4df89c;
    r32 = DYCallSDK(objc_opt_isKindOfClass, r17, DYCallSDK(NSClassFromString, @"AWELongPressPanelViewGroupModel"), r13);
    if (!(r32 & 1)) goto label_0x4df860;
    r33 = DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelViewGroupModel"), @selector(new));
    r34 = DYMsg(r17, @selector(groupType));
    r35 = DYMsg(r33, @selector(setGroupType:), r34);
    r36 = DYMsg(r17, @selector(isModern));
    r37 = DYMsg(r33, @selector(setIsModern:), r36);
    r38 = DYMsg(r17, @selector(cellHeight));
    r39 = DYMsg(r33, @selector(setCellHeight:), r38);
    r40 = DYMsg(r17, @selector(hasMore));
    r41 = DYMsg(r33, @selector(setHasMore:), r40);
    r42 = DYMsg(r17, @selector(numberOfRowsInSection));
    r43 = DYMsg(r17, @selector(groupArr));
    r44 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r43, r44, r40);
    if (!(r45 & 1)) goto label_0x4df868;
    r46 = DYMsg(r17, @selector(groupArr));
    goto label_0x4df86c;

label_0x4df860: ;
    goto label_0x4df89c;

label_0x4df868: ;
    r47 = DYMsg(0, @selector(count));
    if (r42 != r47) goto label_0x4df884;
    r48 = DYMsg(r13, @selector(count));
    r49 = DYMsg(0, @selector(setNumberOfRowsInSection:), r48);
    r50 = DYMsg(0, @selector(setGroupArr:), r13);
    if (!0) goto label_0x4df8ac;
    r51 = DYMsg(r6, @selector(addObject:), 0);
    if ((0 + 1) < r7) goto label_0x4df5e4;
    r52 = DYMsg(@selector(iconOnlyMode), @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r52) goto label_0x4df5dc;
    r53 = DYMsg(r4, @selector(count));
    if (!r53) goto label_0x4df910;
    r54 = hook_or_fn_0x4d9bfc(0, r4, &local_0x90, (v29 - 0xe0));
    goto label_0x4df928;
    if (stack_chk_guard != r6) goto label_0x4df944;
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


@end
