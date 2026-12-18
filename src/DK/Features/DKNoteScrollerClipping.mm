// ============================================================================
//  DKNoteScrollerClipping.mm
//  Subsystem : DK / Features
//  Hierarchy : DKNoteScrollerClipping : NSObject
//  Layout    : Binary Class @ 0x889dc8 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 87 helper/hook funcs
//  Pref Keys : DYInsChatPlayEntryMode, DYInsChatRemoveEmojiSuggestions, DYInsChatRemovePlusPhotos, DYInsMediaSaveChatSticker, DYInsMediaSaveCommentSticker, DYInsNoteDetailGlass, DYInsNoteDetailGlassClear, DYInsStyleChatHideInputEmoji (+2 more)
//  Class Refs: AWEIMChatCellViewModel, AWEIMChatModel, AWEIMMessageTabNavBarResourceSlotComponent, AWEIMMessageTabNavBarResourceSlotComponentV2, AWEIMMessageTabPlusButtonComponent, AWEIMMessageTabSearchComponent, AWEIMMessageTabSideBarButtonComponent, AWEIMOnlineContactAvatarViewModel (+21 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4eaf10..0x4eb090] // Refs: DKMediaSaveItem
DYVal hook_or_fn_0x4eaf10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0;
    r1 = [(id)arg0 objectForKeyedSubscript:@"origin"];
    r2 = hook_or_fn_0x4ea5a8(r1, arg1, @"origin", arg3);
    r3 = [(id)arg0 objectForKeyedSubscript:@"medium"];
    r4 = hook_or_fn_0x4ea5a8(r3, arg1, @"medium", arg3);
    r5 = [(id)r2 objectForKeyedSubscript:@"urls"];
    r6 = hook_or_fn_0x4e9ac0(r5, 0, @"urls", arg3);
    r7 = [(id)r6 count];
    if (r7) goto label_0x4eafe0;
    r8 = [(id)r4 objectForKeyedSubscript:@"urls"];
    r9 = hook_or_fn_0x4e9ac0(r8, 0, @"urls", arg3);
    r10 = [(id)r9 count];
    if (!r10) goto label_0x4eb050;
    r11 = [(id)arg0 objectForKeyedSubscript:@"live"];
    r12 = hook_or_fn_0x4e9eac(r11, @"live_video", @"live", arg3);
    r13 = [(id)r12 count];
    if (!r13) goto label_0x4eb058;
    r14 = [DKMediaSaveItem itemWithKind:2 primary:r9];
    r15 = [(id)r14 setPaired:r12];
    goto label_0x4eb070;

label_0x4eb050: ;
    goto label_0x4eb074;

label_0x4eb058: ;
    r16 = [(id)v0 itemWithKind:1 primary:r9];
    return r16;

label_0x4eafe0: ;
label_0x4eb070: ;
label_0x4eb074: ;
    return (DYVal)DYVal();
}

// [0x4eb090..0x4eb128]
DYVal hook_or_fn_0x4eb090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 objectForKeyedSubscript:@"images"];
    r2 = hook_or_fn_0x4e9990(r1, arg1, @"images", arg3);
    r3 = [(id)r2 count];
    if (!r3) goto label_0x4eb0d8;
    goto label_0x4eb110;

label_0x4eb0d8: ;
    r4 = [(id)arg0 objectForKeyedSubscript:@"videos"];
    r5 = hook_or_fn_0x4e9990(r4, @"videos");
    r6 = [(id)r5 count];
    return (r6 != 0);

label_0x4eb110: ;
    return (DYVal)DYVal();
}

// [0x4eb128..0x4eb2cc] // Refs: DKMediaCandidate, DKMediaSaveItem, NSArray, NSMutableArray
DYVal hook_or_fn_0x4eb128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50, local_0x98, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x4e9990(arg0, v30, arg2, arg3);
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x4eb224;

label_0x4eb180: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4eb190;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4eb190: ;
    r5 = hook_or_fn_0x4e9990(v8[0]);
    r6 = hook_or_fn_0x4e98c4(r5);
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0xa0 count:16];
    if (!r7) goto label_0x4eb208;

label_0x4eb1cc: ;
    if ((*v8) == (*v8)) goto label_0x4eb1dc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(id)r1 containsObject:(*v8)[0]];
    if ((r9 & 1)) goto label_0x4eb1f0;
    r10 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r7) goto label_0x4eb1d0;
    r11 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0xa0 count:16];
    if (r11) goto label_0x4eb1cc;
    if ((0 + 1) < r3) goto label_0x4eb184;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r12) goto label_0x4eb180;
    r13 = [(id)r1 count];
    if (!r13) goto label_0x4eb2a0;
    r14 = [DKMediaCandidate candidateWithURLs:r1 tag:@"sticker"];
    r15 = [NSArray arrayWithObjects:&local_0x98 count:1];
    r16 = [DKMediaSaveItem itemWithKind:3 primary:r15];
    goto label_0x4eb2a4;

label_0x4eb2a0: ;

label_0x4eb2a4: ;
    if ((*stack_chk_guard) != v8) goto label_0x4eb2c8;
    return 0;

label_0x4eb2c8: ;

label_0x4eb184: ;
label_0x4eb1d0: ;
label_0x4eb1dc: ;
label_0x4eb1f0: ;
label_0x4eb208: ;
label_0x4eb224: ;
    return (DYVal)DYVal();
}

// [0x4eb2cc..0x4eb428] // Refs: NSArray
DYVal hook_or_fn_0x4eb2cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = [(id)arg0 objectForKeyedSubscript:@"sticker"];
    r2 = hook_or_fn_0x4ea5a8(r1, v30, @"sticker", arg3);
    if (!r2) goto label_0x4eb408;
    r3 = [(id)r2 objectForKeyedSubscript:@"animate"];
    r4 = hook_or_fn_0x4ea5a8(r3, v30, @"animate", arg3);
    r5 = [(id)r4 objectForKeyedSubscript:@"urls"];
    r6 = hook_or_fn_0x4e98c4(r5, v30, @"urls", arg3);
    r7 = [(id)r6 count];
    if (r7) goto label_0x4eb3c0;
    r8 = [(id)r2 objectForKeyedSubscript:@"static"];
    r9 = hook_or_fn_0x4ea5a8(r8, v30, @"static", arg3);
    r10 = [(id)r9 objectForKeyedSubscript:@"urls"];

label_0x4eb3c0: ;
    r11 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r12 = hook_or_fn_0x4eb128(r11, &local_0x0, 1);
    if (r7) goto label_0x4eb400;
    goto label_0x4eb40c;

label_0x4eb408: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4eb424;
    return 0;

label_0x4eb424: ;

label_0x4eb400: ;
label_0x4eb40c: ;
    return (DYVal)DYVal();
}

// [0x4eb428..0x4eb46c]
DYVal hook_or_fn_0x4eb428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4eab40(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 kind];
    return ((r2 == 2) ? @"保存实况" : @"保存视频");
}

// [0x4eb46c..0x4eb570] // Refs: NSString
DYVal hook_or_fn_0x4eb46c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x4ea998(arg0, 0, arg2, arg3);
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 kind];
    if (r3 != 2) goto label_0x4eb4c4;
    goto label_0x4eb4f8;

label_0x4eb4c4: ;
    r4 = [(id)r1 firstObject];
    r5 = [(id)r4 kind];
    r6 = [(id)arg0 objectForKeyedSubscript:@"images"];
    r7 = hook_or_fn_0x4e9990(r6, @"images");
    r8 = [(id)r7 count];
    r9 = [NSString stringWithFormat:@"保存%@%@"];
    return r9;

label_0x4eb4f8: ;
    return (DYVal)DYVal();
}

// [0x4eb570..0x4eb658]
DYVal hook_or_fn_0x4eb570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x4ea998(arg0, 1, arg2, arg3);
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4eb614;

label_0x4eb5b0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4eb5c0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!(0 & 1)) goto label_0x4eb5dc;
    if ((0 & 1)) goto label_0x4eb5e8;
    r4 = [(*v8)[0] kind];
    goto label_0x4eb5ec;
    r5 = [(*v8)[0] kind];
    if (!((r4 == 0) & 1)) goto label_0x4eb5d0;

label_0x4eb5e8: ;
    if ((0 + 1) < r2) goto label_0x4eb5b4;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4eb5b0;
    if (!(1 & 1)) goto label_0x4eb624;
    goto label_0x4eb640;
    goto label_0x4eb63c;

label_0x4eb624: ;
    if ((*stack_chk_guard) != @"保存全部图片") goto label_0x4eb654;
    return (((r5 == 2) != 0) ? @"保存全部实况" : @"保存全部图片");

label_0x4eb654: ;

label_0x4eb5b4: ;
label_0x4eb5c0: ;
label_0x4eb5d0: ;
label_0x4eb5dc: ;
label_0x4eb5ec: ;
label_0x4eb614: ;
label_0x4eb63c: ;
label_0x4eb640: ;
    return (DYVal)DYVal();
}

// [0x4eb75c..0x4eb7a8]
DYVal hook_or_fn_0x4eb75c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x8916c8)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4eb92c(arg0, arg2, arg3, arg3);
    return arg2;
}

// [0x4eb7a8..0x4eb7ec]
DYVal hook_or_fn_0x4eb7a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4eb8b8(arg0, arg1, arg2, arg3);
    return (g_data_0x8916d0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4eb92c(arg0, 0, 0, arg3);
}

// [0x4eb7ec..0x4eb8b8] // Refs: NSArray
DYVal hook_or_fn_0x4eb7ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf6c, arg2, arg3);
    r2 = hook_or_fn_0x4e3f14(r1, 0x88bf6c, arg2, arg3);
    r3 = hook_or_fn_0x4eb128(r2, 0x88bf6c, arg2, arg3);
    if (!r3) goto label_0x4eb868;
    r4 = [NSArray arrayWithObjects:&local_0x0 count:1];
    goto label_0x4eb86c;

label_0x4eb86c: ;
    r5 = hook_or_fn_0x031004(arg0);
    r6 = hook_or_fn_0x4e972c(NSArray0__struct, @"表情页", r5);
    if (!r3) goto label_0x4eb89c;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4eb8b4;
    return r1;

label_0x4eb8b4: ;

label_0x4eb868: ;
label_0x4eb89c: ;
    return (DYVal)DYVal();
}

// [0x4eb8b8..0x4eb92c] // Refs: UIStackView
DYVal hook_or_fn_0x4eb8b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf6d, arg2, arg3);
    r2 = [(id)r1 superview];
    r3 = [UIStackView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4eb91c;
    r5 = [(id)r1 superview];
    r6 = [(id)r5 removeArrangedSubview:r1];
    r7 = [(id)r1 removeFromSuperview];
    return r1;

label_0x4eb91c: ;
    return (DYVal)DYVal();
}

// [0x4eb92c..0x4ebf18] // Keys: DYInsMediaSaveChatSticker, DYInsMediaSaveCommentSticker | Refs: UIButton, UIColor, UIFont, UIImage
DYVal hook_or_fn_0x4eb92c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal v2, v3;
    double d0 = 0.0;
    if (!arg1) goto label_0x4eb95c;
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf6c, arg1, 1);

label_0x4eb95c: ;
    r2 = [(id)arg0 buttonStackView];
    r3 = [UIStackView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x4ebb24;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf6d);
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf6c);
    r7 = DKPrefBool(@"DYInsMediaSaveCommentSticker", 0x88bf6c);
    r8 = DKPrefBool(@"DYInsMediaSaveChatSticker", 0x88bf6c);
    if ((r7 & 1)) goto label_0x4eb9e4;
    if (r8) goto label_0x4eb9e4;
    goto label_0x4ebb10;

label_0x4eb9e4: ;
    r9 = hook_or_fn_0x4e2fb0(arg2, @"scene");
    if (!r9) goto label_0x4eba18;
    goto label_0x4eba3c;

label_0x4eba18: ;
    r10 = hook_or_fn_0x4e2fb0(arg2, @"message");
    if (!r10) goto label_0x4ebb3c;

label_0x4eba3c: ;
    if (!arg2) goto label_0x4ebaa4;
    r11 = hook_or_fn_0x4e2fb0(arg2, @"message");
    if (r11) goto label_0x4eba88;
    r12 = hook_or_fn_0x4e2fb0(arg2, @"scene");
    r13 = [(id)r12 integerValue];
    if ((((r13 == 0) ? r7 : arg0) & 1)) goto label_0x4ebab0;
    goto label_0x4ebb14;

label_0x4ebab0: ;
    r14 = hook_or_fn_0x4e3f14(r6);
    r15 = [(id)r14 count];
    if (!r15) goto label_0x4ebb10;
    r16 = hook_or_fn_0x4ebf18(r2, r5);
    if (!r16) goto label_0x4ebb14;
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf6d);
    if (!r17) goto label_0x4ebb74;
    goto label_0x4ebe94;

label_0x4ebb14: ;
    r18 = hook_or_fn_0x4eb8b8(arg0);
    return arg0;

label_0x4ebb3c: ;
    r19 = hook_or_fn_0x4e522c(arg0, @"AWEIMSimilarEmojiDisplayViewController");
    r20 = hook_or_fn_0x4e2fb0(r19, @"context");
    goto label_0x4eba10;

label_0x4ebb74: ;
    r21 = [(id)arg0 buttonStackView];
    r22 = hook_or_fn_0x4ebf18(r21, 0);
    r23 = [UIButton buttonWithType:0];
    r24 = [(id)r22 titleColorForState:0];
    if (!r24) goto label_0x4ebbdc;
    goto label_0x4ebbf0;

label_0x4ebbdc: ;
    r25 = [UIColor labelColor];
    r26 = [(id)r22 titleLabel];
    r27 = [(id)r26 font];
    if (!r27) goto label_0x4ebc28;
    goto label_0x4ebc48;

label_0x4ebc28: ;
    r28 = [UIFont systemFontOfSize:v2 weight:v3];
    r29 = [(id)r22 backgroundColor];
    if (r29) goto label_0x4ebc80;
    r30 = [UIColor secondarySystemFillColor];
    r31 = [(id)r23 setBackgroundColor:r30];
    if (r29) goto label_0x4ebc90;
    if (!r22) goto label_0x4ebcb4;
    r32 = [(id)r22 layer];
    r33 = [(id)r32 cornerRadius];
    goto label_0x4ebcb8;

label_0x4ebcb4: ;

label_0x4ebcb8: ;
    r34 = [(id)r23 layer];
    r35 = [(id)r34 setCornerRadius:d0];
    if (!r22) goto label_0x4ebcd8;

label_0x4ebcd8: ;
    r36 = [(id)r22 layer];
    r37 = [(id)r36 cornerCurve];
    r38 = [(id)r23 layer];
    r39 = [(id)r38 setCornerCurve:((r37 == 0) ? (*kCACornerCurveContinuous) : r37)];
    r40 = [(id)r23 setClipsToBounds:1];
    r41 = [(id)r23 titleLabel];
    r42 = [(id)r41 setFont:r28];
    r43 = [(id)r23 titleLabel];
    r44 = [(id)r43 setAdjustsFontSizeToFitWidth:1];
    r45 = [(id)r23 titleLabel];
    r46 = [(id)r45 setMinimumScaleFactor:1];
    r47 = [(id)r23 setTintColor:r25];
    r48 = [(id)r23 setTitle:@"保存表情包" forState:0];
    r49 = [(id)r23 setTitleColor:r25 forState:0];
    r50 = [(id)r25 colorWithAlphaComponent:r25];
    r51 = [(id)r23 setTitleColor:r50 forState:1];
    r52 = [(id)r28 pointSize];
    r53 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:1];
    r54 = [UIImage systemImageNamed:@"square.and.arrow.down" withConfiguration:r53];
    r55 = [(id)r23 setImage:r54 forState:0];
    r56 = [(id)r23 setTitleEdgeInsets:r54];
    r57 = [(id)r23 setImageEdgeInsets:r54];
    r58 = [(id)r23 addTarget:arg0 action:@selector(dk_saveSticker:) forControlEvents:64];
    r59 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf6d, r23, 1);
    r60 = [(id)r23 setHidden:0];
    r61 = [(id)r23 superview];
    if (r61 == r2) goto label_0x4ebec4;
    goto label_0x4ebef8;

label_0x4ebec4: ;
    r62 = [(id)r2 arrangedSubviews];
    r63 = [(id)r62 lastObject];
    if (r63 == r23) goto label_0x4ebf10;

label_0x4ebef8: ;
    r64 = hook_or_fn_0x4eb8b8(arg0);
    r65 = [(id)r2 addArrangedSubview:r23];
    r66 = hook_or_fn_0x4e435c(7, r23);
    goto label_0x4ebb1c;

label_0x4eba10: ;
label_0x4eba88: ;
label_0x4ebaa4: ;
label_0x4ebb10: ;
label_0x4ebb1c: ;
label_0x4ebb24: ;
label_0x4ebbf0: ;
label_0x4ebc48: ;
label_0x4ebc80: ;
label_0x4ebc90: ;
label_0x4ebe94: ;
label_0x4ebf10: ;
    return (DYVal)DYVal();
}

// [0x4ebf18..0x4ebfc0] // Refs: UIButton
DYVal hook_or_fn_0x4ebf18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 arrangedSubviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4ebf94;

label_0x4ebf54: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4ebf64;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [UIButton class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r4);
    if (!(r5 & 1)) goto label_0x4ebf80;
    if ((*v8)[0] != arg1) goto label_0x4ebf9c;
    if ((0 + 1) < r2) goto label_0x4ebf58;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4ebf54;

label_0x4ebf94: ;
    goto label_0x4ebfa0;
    if ((*stack_chk_guard) != v8) goto label_0x4ebfbc;
    return 0;

label_0x4ebfbc: ;

label_0x4ebf58: ;
label_0x4ebf64: ;
label_0x4ebf80: ;
label_0x4ebf9c: ;
label_0x4ebfa0: ;
    return (DYVal)DYVal();
}

// [0x4ebfc0..0x4ec3ec] // Refs: AWEIMSkylightViewComponent, NSArray, NSNotificationCenter, NSThread
DYVal hook_or_fn_0x4ebfc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x20, local_0x60, local_0xa8;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4ec3c8;
    r2 = [(id)g_data_0x891780 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x4ec060;

label_0x4ec01c: ;
    if ((*v8) == g_data_0x891000) goto label_0x4ec030;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4ec030: ;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], @selector(reloadNaviBarButtons));
    if (!(r5 & 1)) goto label_0x4ec048;
    r6 = [v8[0] reloadNaviBarButtons];
    if ((0 + 1) < r3) goto label_0x4ec024;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r7) goto label_0x4ec01c;
    r8 = [(id)g_data_0x891788 allObjects];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x20 objects:&local_0xa8 count:16];
    if (!r9) goto label_0x4ec0c8;

label_0x4ec094: ;
    if ((*v8) == g_data_0x891000) goto label_0x4ec0a4;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x4ec0a4: ;
    r11 = hook_or_fn_0x4ed5f8(v8[0]);
    if ((0 + 1) < r9) goto label_0x4ec098;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x20 objects:&local_0xa8 count:16];
    if (r12) goto label_0x4ec094;
    r13 = [(id)g_data_0x8916d8 allObjects];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x20 objects:&local_0xa8 count:16];
    if (!r14) goto label_0x4ec25c;

label_0x4ec100: ;
    if ((*@selector(performShouldHiddenDelegate)) == g_data_0x891000) goto label_0x4ec138;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x4ec138: ;
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], @selector(skylightInterface));
    if (!(r16 & 1)) goto label_0x4ec168;
    r17 = [v8[0] skylightInterface];
    goto label_0x4ec16c;

label_0x4ec168: ;

label_0x4ec16c: ;
    if (g_data_0x891760) goto label_0x4ec180;
    g_data_0x891760 = DY_SDK_CALL(objc_getClass, "AWEIMSkylightViewComponent");
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, DY_SDK_CALL(objc_getClass, "AWEIMSkylightViewComponent"));
    if (!(r18 & 1)) goto label_0x4ec20c;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(dataSource));
    if (!(r19 & 1)) goto label_0x4ec20c;
    r20 = [0 dataSource];
    r21 = [(id)r20 snapshot];
    if (!r21) goto label_0x4ec1f0;
    r22 = [0 applySnapshot:r21 animatingDifferences:0 completion:__global_block_0x4ecc80];

label_0x4ec20c: ;
    r23 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0]);
    if (!(r23 & 1)) goto label_0x4ec224;
    r24 = [v8[0] refreshWithIgnoreFrequency:1];

label_0x4ec224: ;
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0]);
    if (!(r25 & 1)) goto label_0x4ec23c;
    r26 = [v8[0] performShouldHiddenDelegate];
    if ((0 + 1) < r14) goto label_0x4ec12c;
    r27 = [(id)r13 countByEnumeratingWithState:&local_0x20 objects:&local_0xa8 count:16];
    if (r27) goto label_0x4ec100;
    r28 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfdc, &local_0x20, &local_0xa8);
    r29 = [(id)r28 allObjects];
    r30 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfdc, &local_0x20, &local_0xa8);
    if (!*0x8916e8) goto label_0x4ec324;
    r31 = [(id)r29 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r31) goto label_0x4ec320;

label_0x4ec2b8: ;
    if (@selector(naviBarComponent) == (*v8)) goto label_0x4ec2d0;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x4ec2d0: ;
    r33 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], @selector(p_updateChatListWithUpsert:remove:));
    if (!(r33 & 1)) goto label_0x4ec308;
    r34 = [NSArray arrayWithObjects:(v29 - 0xe8) count:1];
    r35 = [v8[0] p_updateChatListWithUpsert:r34 remove:NSArray0__struct];
    if ((0 + 1) < r31) goto label_0x4ec2c4;
    r36 = [(id)r29 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r36) goto label_0x4ec2b8;
    r37 = [(id)g_data_0x8916e0 allObjects];
    r38 = [(id)r37 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r38) goto label_0x4ec38c;

label_0x4ec358: ;
    if ((*v8) == g_data_0x891000) goto label_0x4ec368;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x4ec368: ;
    r40 = hook_or_fn_0x4ecac0(v8[0]);
    if ((0 + 1) < r38) goto label_0x4ec35c;
    r41 = [(id)r37 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r41) goto label_0x4ec358;
    r42 = NSNotificationCenter.defaultCenter;
    r43 = [(id)r42 postNotificationName:@"TKKSConfigDidChangeNotification" object:0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4ec3e8;
    return r42;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4ec3e8;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4ec3ec, @"TKKSConfigDidChangeNotification", 0);

label_0x4ec3e8: ;

label_0x4ec024: ;
label_0x4ec048: ;
label_0x4ec060: ;
label_0x4ec098: ;
label_0x4ec0c8: ;
label_0x4ec12c: ;
label_0x4ec180: ;
label_0x4ec1f0: ;
label_0x4ec23c: ;
label_0x4ec25c: ;
label_0x4ec2c4: ;
label_0x4ec308: ;
label_0x4ec320: ;
label_0x4ec324: ;
label_0x4ec35c: ;
label_0x4ec38c: ;
label_0x4ec3c8: ;
    return (DYVal)DYVal();
}

// [0x4ec3ec..0x4ec3f0] // GlobalBlock struct @ 0x751430
DYVal __global_block_invoke_0x4ec3ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4ebfc0(arg0, arg1, arg2, arg3);
}

// [0x4ec534..0x4ec684] // Refs: NSMutableArray
DYVal hook_or_fn_0x4ec534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8, v9;
    r1 = hook_or_fn_0x4ec98c(1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ec98c(2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4ec580;
    if (!r2) goto label_0x4ec654;

label_0x4ec580: ;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, @selector(itemIdentifiers));
    if (!(r3 & 1)) goto label_0x4ec654;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, @selector(deleteItemsWithIdentifiers:));
    if (!(r4 & 1)) goto label_0x4ec654;
    r5 = [NSMutableArray array];
    r6 = [(id)arg2 itemIdentifiers];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r7) goto label_0x4ec634;

label_0x4ec5e4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4ec5f4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x4ec5f4: ;
    r9 = hook_or_fn_0x4ecba0(v8[0]);
    if ((v9 & 1)) goto label_0x4ec618;
    if (!(r9 == 2)) goto label_0x4ec61c;
    r10 = [(id)r5 addObject:v8[0]];
    if ((0 + 1) < r7) goto label_0x4ec5e8;
    r11 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r11) goto label_0x4ec5e4;
    r12 = [(id)r5 count];
    if (!r12) goto label_0x4ec648;
    r13 = [(id)arg2 deleteItemsWithIdentifiers:r5];
    return (g_data_0x891700)((0 + 1), @selector(iconOnlyMode), arg2, arg3);
    if ((*stack_chk_guard) != g_data_0x891700) goto label_0x4ec680;
    return arg2;

label_0x4ec680: ;

label_0x4ec5e8: ;
label_0x4ec618: ;
label_0x4ec61c: ;
label_0x4ec634: ;
label_0x4ec648: ;
label_0x4ec654: ;
    return (DYVal)DYVal();
}

// [0x4ec684..0x4ec6b0]
DYVal hook_or_fn_0x4ec684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891710)(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ec6a8;
    return 1;

label_0x4ec6a8: ;
    return hook_or_fn_0x4ecc58();
}

// [0x4ec6b0..0x4ec6dc]
DYVal hook_or_fn_0x4ec6b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x891720)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4eca34(0x8916d8, arg0, arg2, arg3);
}

// [0x4ec6dc..0x4ec710]
DYVal hook_or_fn_0x4ec6dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4eca34(0x8916d8, arg0, arg2, arg3);
    return (g_data_0x891728)(arg0, arg1, g_data_0x891728, arg3);
}

// [0x4ec710..0x4ec77c]
DYVal hook_or_fn_0x4ec710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    return (g_data_0x891738)(arg0, arg1, arg2, arg3);
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, @selector(model), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ec758;
    r2 = [(id)arg2 model];
    goto label_0x4ec75c;

label_0x4ec758: ;

label_0x4ec75c: ;
    r3 = hook_or_fn_0x4ecba0(0);
    r4 = hook_or_fn_0x4ec9c0(arg0, r3);
    return arg2;
}

// [0x4ec77c..0x4ec85c] // Refs: AWEIMChatCellViewModel
DYVal hook_or_fn_0x4ec77c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    return (g_data_0x891748)(arg0, arg1, arg2, arg3);
    if (g_data_0x891778) goto label_0x4ec7c0;
    g_data_0x891778 = DY_SDK_CALL(objc_getClass, "AWEIMChatCellViewModel");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, DY_SDK_CALL(objc_getClass, "AWEIMChatCellViewModel"), arg2, arg3);
    if ((r1 & 1)) goto label_0x4ec800;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(cellViewModel), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4ec7fc;
    r3 = [(id)arg0 cellViewModel];
    goto label_0x4ec804;

label_0x4ec7fc: ;

label_0x4ec804: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(chat));
    if (!(r4 & 1)) goto label_0x4ec82c;
    r5 = [0 chat];
    goto label_0x4ec830;

label_0x4ec82c: ;

label_0x4ec830: ;
    r6 = hook_or_fn_0x4ec914(0);
    r7 = hook_or_fn_0x4ec9c0(arg0, ((r6 != 0) ? 3 : 0));
    return arg2;

label_0x4ec7c0: ;
label_0x4ec800: ;
    return (DYVal)DYVal();
}

// [0x4ec85c..0x4ec914] // Refs: NSHashTable
DYVal hook_or_fn_0x4ec85c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x891758)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ec914(arg2, arg1, arg2, arg3);
    if (!r2) goto label_0x4ec904;
    r3 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfdc, arg1, arg2, arg3);
    if (g_data_0x8916e8) goto label_0x4ec8d0;
    r4 = [NSHashTable weakObjectsHashTable];
    g_data_0x8916e8 = r4;
    r5 = [(id)g_data_0x8916e8 addObject:arg0];
    *0x8916f0 = /* weak */ arg2;
    r6 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfdc, arg2, arg0, arg3);
    if (!r1) goto label_0x4ec904;
    r7 = hook_or_fn_0x4ec98c(3, arg2, arg0, arg3);
    return r1;

label_0x4ec8d0: ;
label_0x4ec904: ;
    return (DYVal)DYVal();
}

// [0x4ec914..0x4ec98c] // Refs: AWEIMChatModel
DYVal hook_or_fn_0x4ec914(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88bd40) goto label_0x4ec948;
    g_data_0x88bd40 = DY_SDK_CALL(objc_getClass, "AWEIMChatModel");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEIMChatModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ec978;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(type), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4ec978;
    r3 = [(id)arg0 type];
    goto label_0x4ec97c;

label_0x4ec978: ;
    return 0;

label_0x4ec948: ;
label_0x4ec97c: ;
    return (DYVal)DYVal();
}

// [0x4ec98c..0x4ec9a4]
DYVal hook_or_fn_0x4ec98c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4ec9a4(arg0, arg1, arg2, arg3);
    return (r1 == 2);
}

// [0x4ec9a4..0x4ec9c0]
DYVal hook_or_fn_0x4ec9a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((arg0 - 1) >= 3) goto label_0x4ec9bc;
    return hook_or_fn_0x02c5e4(0x751f50[(arg0 - 1)], arg1, arg2, arg3);
    return 0;

label_0x4ec9bc: ;
    return (DYVal)DYVal();
}

// [0x4ec9c0..0x4eca34] // Refs: NSNumber
DYVal hook_or_fn_0x4ec9c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg1) goto label_0x4ec9f8;
    r1 = [NSNumber numberWithInteger:arg1];
    goto label_0x4ec9fc;

label_0x4ec9f8: ;

label_0x4ec9fc: ;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf6e, 0, 1);
    if (!arg1) goto label_0x4eca20;
    r3 = hook_or_fn_0x4eca34(0x8916e0, arg0, 0, 1);

label_0x4eca20: ;
    r4 = hook_or_fn_0x4ecac0(arg0);
    return arg0;
}

// [0x4eca34..0x4ecac0] // Refs: NSHashTable, NSThread
DYVal hook_or_fn_0x4eca34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    if (!arg1) goto label_0x4ecab4;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4eca88;
    if ((*arg0)) goto label_0x4eca80;
    r2 = [NSHashTable weakObjectsHashTable];
    *arg0 = r2;
    r3 = [(*arg0) addObject:arg1];
    goto label_0x4ecab4;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x4eca80: ;
label_0x4eca88: ;
label_0x4ecab4: ;
    return (DYVal)DYVal();
}

// [0x4ecac0..0x4ecb34]
DYVal hook_or_fn_0x4ecac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf6e, arg2, arg3);
    r2 = [(id)r1 integerValue];
    r3 = hook_or_fn_0x4ecb34(arg0, 0x88bf6e, arg2, arg3);
    r4 = hook_or_fn_0x4ec9a4(r2, 0x88bf6e, arg2, arg3);
    r5 = [(id)r3 bounds];
    r6 = hook_or_fn_0x02d0ac(r3, 0x88bf6e, arg2, arg3);
    return r3;
}

// [0x4ecb34..0x4ecb94]
DYVal hook_or_fn_0x4ecb34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(contentView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ecb70;
    r2 = [(id)arg0 contentView];
    goto label_0x4ecb74;

label_0x4ecb70: ;

label_0x4ecb74: ;
    return ((0 == 0) ? arg0 : 0);
}

// [0x4ecb94..0x4ecba0]
DYVal hook_or_fn_0x4ecb94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4eca34(v8, arg1, arg2, arg3);
}

// [0x4ecba0..0x4ecc58] // Refs: AWEIMOnlineContactAvatarViewModel, AWEIMSkylightBizViewModel
DYVal hook_or_fn_0x4ecba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (g_data_0x891768) goto label_0x4ecbd4;
    g_data_0x891768 = DY_SDK_CALL(objc_getClass, "AWEIMSkylightBizViewModel");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEIMSkylightBizViewModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ecbec;
    goto label_0x4ecc48;

label_0x4ecbec: ;
    if (g_data_0x891770) goto label_0x4ecc0c;
    g_data_0x891770 = DY_SDK_CALL(objc_getClass, "AWEIMOnlineContactAvatarViewModel");
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEIMOnlineContactAvatarViewModel"));
    if (!(r2 & 1)) goto label_0x4ecc44;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(vmType));
    if (!(r3 & 1)) goto label_0x4ecc44;
    r4 = [(id)arg0 vmType];
    if (r4 != 1) goto label_0x4ecc44;
    goto label_0x4ecc48;

label_0x4ecc44: ;
    return 0;

label_0x4ecbd4: ;
label_0x4ecc0c: ;
label_0x4ecc48: ;
    return (DYVal)DYVal();
}

// [0x4ecc58..0x4ecc80]
DYVal hook_or_fn_0x4ecc58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4ec98c(1, arg1, arg2, arg3);
    if (!r1) goto label_0x4ecc78;
    return hook_or_fn_0x4ec98c(2, arg1, arg2, arg3);

label_0x4ecc78: ;
    return v0;
}

// [0x4ecc80..0x4ecc84] // GlobalBlock struct @ 0x751450
DYVal __global_block_invoke_0x4ecc80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x4ecf70..0x4ecfd8]
DYVal hook_or_fn_0x4ecf70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v19, v20;
    r1 = hook_or_fn_0x4c37e0(v19, v20, @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ecfd8, @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x4ecfd8, @[@"显示", @"隐藏", @"移除"], arg3);
    return r1;
}

// [0x4ecfd8..0x4ecfdc] // GlobalBlock struct @ 0x751470
DYVal __global_block_invoke_0x4ecfd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4ebfc0(arg0, arg1, arg2, arg3);
}

// [0x4ed148..0x4ed254]
DYVal hook_or_fn_0x4ed148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x891798)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x4ed5c4(4, arg1, v30, arg3);
    if (!r2) goto label_0x4ed23c;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(rightFirstBtnComponents), v30, arg3);
    if (!(r3 & 1)) goto label_0x4ed23c;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(setRightFirstBtnComponents:), v30, arg3);
    if (!(r4 & 1)) goto label_0x4ed23c;
    r5 = [(id)arg0 rightFirstBtnComponents];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x4ed20c;

label_0x4ed1bc: ;
    if ((*v8) == @selector(setProvider:)) goto label_0x4ed1d0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4ed654((*v8)[0]);
    if (r8 == 4) goto label_0x4ed1f8;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, (*v8)[0], @selector(canShowInNaviBar));
    if (!(r9 & 1)) goto label_0x4ed1f8;
    r10 = [(*v8)[0] canShowInNaviBar];
    if ((r10 & 1)) goto label_0x4ed238;
    if ((0 + 1) < r6) goto label_0x4ed1c4;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x4ed1bc;
    r12 = [(id)arg0 rightSecondBtnComponents];
    r13 = [(id)r12 count];
    if (!r13) goto label_0x4ed238;
    r14 = [(id)arg0 setRightFirstBtnComponents:r12];
    r15 = [(id)arg0 setRightSecondBtnComponents:NSArray0__struct];
    if ((*stack_chk_guard) != (*v8)) goto label_0x4ed250;
    return arg0;

label_0x4ed250: ;

label_0x4ed1c4: ;
label_0x4ed1d0: ;
label_0x4ed1f8: ;
label_0x4ed20c: ;
label_0x4ed238: ;
label_0x4ed23c: ;
    return (DYVal)DYVal();
}

// [0x4ed254..0x4ed310] // Refs: NSHashTable, NSNumber, UIView
DYVal hook_or_fn_0x4ed254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = (g_data_0x8917a0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ed654(arg2, arg1, arg2, arg3);
    if (!r2) goto label_0x4ed304;
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4ed304;
    r5 = [NSNumber numberWithInteger:r2];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bf6f, r5, 1);
    if (g_data_0x891788) goto label_0x4ed300;
    r7 = [NSHashTable weakObjectsHashTable];
    g_data_0x891788 = r7;
    r8 = [(id)g_data_0x891788 addObject:r1];

label_0x4ed304: ;
    return r1;

label_0x4ed300: ;
    return (DYVal)DYVal();
}

// [0x4ed310..0x4ed3d4] // Refs: NSHashTable
DYVal hook_or_fn_0x4ed310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x8917a8)(arg0, arg1, v30, arg3);
    if (g_data_0x891780) goto label_0x4ed368;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x891780 = r2;
    r3 = [(id)g_data_0x891780 addObject:arg0];
    r4 = [(id)g_data_0x891788 allObjects];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x4ed3bc;

label_0x4ed390: ;
    if ((*v8) == g_data_0x891000) goto label_0x4ed3a0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x4ed5f8((*v8)[0]);
    if ((0 + 1) < r5) goto label_0x4ed394;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x4ed390;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4ed3d0;
    return r4;

label_0x4ed3d0: ;

label_0x4ed368: ;
label_0x4ed394: ;
label_0x4ed3a0: ;
label_0x4ed3bc: ;
    return (DYVal)DYVal();
}

// [0x4ed3d4..0x4ed400]
DYVal hook_or_fn_0x4ed3d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8917b8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ed3f8;
    r2 = hook_or_fn_0x4ed5c4(1, arg1, arg2, arg3);

label_0x4ed3f8: ;
    return v0;
}

// [0x4ed400..0x4ed42c]
DYVal hook_or_fn_0x4ed400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8917c8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ed424;
    r2 = hook_or_fn_0x4ed5c4(2, arg1, arg2, arg3);

label_0x4ed424: ;
    return v0;
}

// [0x4ed42c..0x4ed458]
DYVal hook_or_fn_0x4ed42c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8917d8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ed450;
    r2 = hook_or_fn_0x4ed5c4(2, arg1, arg2, arg3);

label_0x4ed450: ;
    return v0;
}

// [0x4ed458..0x4ed484]
DYVal hook_or_fn_0x4ed458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8917e8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ed47c;
    r2 = hook_or_fn_0x4ed5c4(3, arg1, arg2, arg3);

label_0x4ed47c: ;
    return v0;
}

// [0x4ed484..0x4ed4b0]
DYVal hook_or_fn_0x4ed484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8917f8)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ed4a8;
    r2 = hook_or_fn_0x4ed5c4(4, arg1, arg2, arg3);

label_0x4ed4a8: ;
    return v0;
}

// [0x4ed4b0..0x4ed56c] // Refs: NSHashTable
DYVal hook_or_fn_0x4ed4b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = (g_data_0x891808)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x4ed5dc(1, arg1, v30, arg3);
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf6f, 0x8026b0, 1);
    if (g_data_0x891788) goto label_0x4ed524;
    r4 = [NSHashTable weakObjectsHashTable];
    g_data_0x891788 = r4;
    r5 = [(id)g_data_0x891788 addObject:arg0];
    r6 = [(id)arg0 bounds];
    r7 = [(id)arg0 bounds];
    return hook_or_fn_0x02d0ac(arg0, v30, arg0, 1);

label_0x4ed524: ;
    return (DYVal)DYVal();
}

// [0x4ed56c..0x4ed5c4]
DYVal hook_or_fn_0x4ed56c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4ed5c4(1, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ed598;
    goto label_0x4ed5b4;

label_0x4ed598: ;
    r2 = (g_data_0x891810)(arg0, 0, arg2);
    return r2;

label_0x4ed5b4: ;
    return (DYVal)DYVal();
}

// [0x4ed5c4..0x4ed5dc]
DYVal hook_or_fn_0x4ed5c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4ed5dc(arg0, arg1, arg2, arg3);
    return (r1 == 2);
}

// [0x4ed5dc..0x4ed5f8]
DYVal hook_or_fn_0x4ed5dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((arg0 - 1) >= 4) goto label_0x4ed5f4;
    return hook_or_fn_0x02c5e4(0x751f68[(arg0 - 1)], arg1, arg2, arg3);
    return 0;

label_0x4ed5f4: ;
    return (DYVal)DYVal();
}

// [0x4ed5f8..0x4ed654]
DYVal hook_or_fn_0x4ed5f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf6f, arg2, arg3);
    r2 = [(id)r1 integerValue];
    r3 = hook_or_fn_0x4ed5dc(r2, 0x88bf6f, arg2, arg3);
    r4 = [(id)arg0 bounds];
    r5 = hook_or_fn_0x02d0ac(arg0, 0x88bf6f, arg2, arg3);
    return arg0;
}

// [0x4ed654..0x4ed760] // Refs: AWEIMMessageTabNavBarResourceSlotComponent, AWEIMMessageTabNavBarResourceSlotComponentV2, AWEIMMessageTabPlusButtonComponent, AWEIMMessageTabSearchComponent
DYVal hook_or_fn_0x4ed654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (g_data_0x891818) goto label_0x4ed680;
    g_data_0x891818 = DY_SDK_CALL(objc_getClass, "AWEIMMessageTabSideBarButtonComponent");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEIMMessageTabSideBarButtonComponent"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ed698;
    goto label_0x4ed6ec;

label_0x4ed698: ;
    if (g_data_0x891820) goto label_0x4ed6b0;
    g_data_0x891820 = DY_SDK_CALL(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponentV2");
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponentV2"));
    if ((r2 & 1)) goto label_0x4ed6e8;
    if (g_data_0x891828) goto label_0x4ed6d8;
    g_data_0x891828 = DY_SDK_CALL(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponent");
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEIMMessageTabNavBarResourceSlotComponent"));
    if (!(r3 & 1)) goto label_0x4ed6fc;

label_0x4ed6e8: ;
    return 2;

label_0x4ed6fc: ;
    if (g_data_0x891830) goto label_0x4ed714;
    g_data_0x891830 = DY_SDK_CALL(objc_getClass, "AWEIMMessageTabSearchComponent");
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEIMMessageTabSearchComponent"));
    if (!(r4 & 1)) goto label_0x4ed72c;
    goto label_0x4ed6ec;

label_0x4ed72c: ;
    if (g_data_0x891838) goto label_0x4ed744;
    g_data_0x891838 = DY_SDK_CALL(objc_getClass, "AWEIMMessageTabPlusButtonComponent");
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEIMMessageTabPlusButtonComponent"));
    goto label_0x4ed6ec;

label_0x4ed680: ;
label_0x4ed6b0: ;
label_0x4ed6d8: ;
label_0x4ed6ec: ;
label_0x4ed714: ;
label_0x4ed744: ;
    return (DYVal)DYVal();
}

// [0x4ed760..0x4ed838] // Refs: NSMutableArray
DYVal hook_or_fn_0x4ed760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4ed7e4;

label_0x4ed7a0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4ed7b0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r4 = [(*v8)[0] class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4);
    r6 = [(id)r1 addObject:r5];
    if ((0 + 1) < r2) goto label_0x4ed7a4;
    r7 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x4ed7a0;
    r8 = [(id)r1 count];
    if (!r8) goto label_0x4ed810;
    r9 = [(id)r1 componentsJoinedByString:@", "];
    goto label_0x4ed818;

label_0x4ed810: ;
    if ((*stack_chk_guard) != v8) goto label_0x4ed834;
    return @"空";

label_0x4ed834: ;

label_0x4ed7a4: ;
label_0x4ed7b0: ;
label_0x4ed7e4: ;
label_0x4ed818: ;
    return (DYVal)DYVal();
}

// [0x4ed9a4..0x4eda14] // Refs: NSThread
DYVal hook_or_fn_0x4ed9a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x891888)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ed9fc;
    r2 = [NSThread isMainThread];
    if (!(r2 & 1)) goto label_0x4ed9fc;
    r3 = hook_or_fn_0x4efd18(arg0, arg1, arg2, arg3);
    goto label_0x4eda04;
    return r1;

label_0x4ed9fc: ;
label_0x4eda04: ;
    return (DYVal)DYVal();
}

// [0x4eda14..0x4eda1c] // GlobalBlock struct @ 0x751510
DYVal __global_block_invoke_0x4eda14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4eda1c(arg1, arg1, arg2, arg3);
}

// [0x4eda1c..0x4eee30] // Keys: DYInsNoteDetailGlassClear | Refs: DKChatGlassStore, DKComposeTouchRegion, DKNoteGlassHit, NSArray
DYVal hook_or_fn_0x4eda1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r121, r122, r123, r124, r125, r126, r128, r129, r130, r131;
    DYVal r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145, r146, r147;
    DYVal r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161, r162, r163;
    DYVal r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177, r178, r179;
    DYVal r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193, r194, r195;
    DYVal r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209, r210, r211;
    DYVal tmp102, tmp120;
    DYVal local_0x108, local_0x120, local_0x168, local_0x180, local_0x1c0, local_0x240, local_0x2c8, local_0x2d0, local_0x90, local_0xc0;
    double ftmp127 = 0.0;
    DYVal stack_chk_guard, v0, v1, v10, v11, v2, v3, v4, v5, v8, v9;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x4eed68;
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4eed68;
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x4edaa4;

label_0x4eda70: ;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, g_data_0x891848);
    if ((r4 & 1)) goto label_0x4edaac;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, g_data_0x891850);
    if ((r5 & 1)) goto label_0x4edaac;
    r6 = [(id)r3 superview];
    if (r6) goto label_0x4eda70;
    goto label_0x4eed68;

label_0x4edaac: ;
    r7 = [(id)g_data_0x891840 addObject:arg0];
    r8 = [(id)arg0 superview];
    if (!r8) goto label_0x4edb28;
    r9 = [(id)r8 class];
    r10 = DY_SDK_CALL(NSStringFromClass, r9, arg0);
    r11 = [(id)r10 containsString:@"UserInputView"];
    if (r11) goto label_0x4edb24;
    r12 = [(id)r8 superview];
    if (!r12) goto label_0x4edb28;
    goto label_0x4edae4;

label_0x4edb24: ;
    if (!r12) goto label_0x4eed5c;
    r13 = hook_or_fn_0x4efcdc(arg0);
    if (!(r13 & 1)) goto label_0x4edd3c;
    r14 = [DKChatGlassStore storeForOwner:r6 create:1];
    r15 = [(id)r14 syncing];
    if ((r15 & 1)) goto label_0x4eed58;
    r16 = DKPrefBool(@"DYInsNoteDetailGlassClear", r6, 1);
    r17 = [(id)r6 traitCollection];
    r18 = [(id)r17 userInterfaceStyle];
    r19 = [(id)r14 beginWithClear:r16 style:r18];
    r20 = [(id)r14 clearBackingOfView:r6];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, g_data_0x891848, r6, r18);
    if (!(r21 & 1)) goto label_0x4ede40;
    r22 = [NSMutableArray array];
    r23 = [NSMutableArray array];
    r24 = [(id)arg0 subviews];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x240 objects:&local_0x2d0 count:16];
    if (!r25) goto label_0x4edce4;

label_0x4edc44: ;

label_0x4edc48: ;
    if ((*v8) == (*r13)) goto label_0x4edc58;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x4edc58: ;
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891858);
    if (!(r27 & 1)) goto label_0x4edc7c;
    r28 = [(id)r22 addObject:v8[0]];
    goto label_0x4edccc;

label_0x4edc7c: ;
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891860);
    if (!(r29 & 1)) goto label_0x4edc94;
    r30 = [(id)r23 addObject:v8[0]];
    goto label_0x4edccc;

label_0x4edc94: ;
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891868);
    if (!(r31 & 1)) goto label_0x4edcb0;
    goto label_0x4edccc;

label_0x4edcb0: ;
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891870);
    if (!(r32 & 1)) goto label_0x4edccc;
    r33 = hook_or_fn_0x02d0ac(v8[0], g_data_0x891870);
    if ((0 + 1) < r25) goto label_0x4edc48;
    r34 = [(id)r24 countByEnumeratingWithState:&local_0x240 objects:&local_0x2d0 count:16];
    if (r34) goto label_0x4edc44;
    r35 = [(id)r22 count];
    if (r35 < 2) goto label_0x4eed30;
    r36 = [(id)r22 firstObject];
    r37 = [(id)r22 lastObject];
    r38 = [(id)r22 count];
    if (r38 < 3) goto label_0x4ee8e0;
    r39 = [(id)r22 objectAtIndexedSubscript:1];
    goto label_0x4ee8e4;

label_0x4edd3c: ;
    r40 = [(id)v0 storeForOwner:r6 create:0];
    if (!r40) goto label_0x4eed5c;
    r41 = [r37[0xd28] removeStoreForOwner:r6];
    r42 = [v8[0] subviews];
    r43 = [(id)r42 countByEnumeratingWithState:&local_0x240 objects:&local_0x2d0 count:16];
    if (!r43) goto label_0x4ede00;

label_0x4edda8: ;

label_0x4eddac: ;
    if ((*v8) == (*v8)) goto label_0x4eddbc;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r42);

label_0x4eddbc: ;
    r45 = hook_or_fn_0x02cf4c(v8[0], &local_0x1c0);
    r46 = hook_or_fn_0x02d0ac(v8[0], &local_0x1c0);
    if ((0 + 1) < r43) goto label_0x4eddac;
    r47 = [(id)r42 countByEnumeratingWithState:&local_0x240 objects:&local_0x2d0 count:16];
    if (r47) goto label_0x4edda8;
    r48 = hook_or_fn_0x02aff4(r23, 0, &local_0x240, &local_0x2d0);
    r49 = hook_or_fn_0x4efd04(r6, 0, &local_0x240, &local_0x2d0);
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r36[0x848], &local_0x240, &local_0x2d0);
    if (!(r50 & 1)) goto label_0x4ede2c;
    r51 = hook_or_fn_0x4effa4(r6, 0, &local_0x240, &local_0x2d0);
    goto label_0x4eed5c;
    r52 = [r36[0xbe0] array];
    r53 = [r36[0xbe0] array];
    r54 = CGAffineTransformIdentity.subviews;
    r55 = [(id)r54 countByEnumeratingWithState:&local_0x180 objects:&local_0x2d0 count:16];
    if (!r55) goto label_0x4edfc8;

label_0x4edeb0: ;

label_0x4edeb4: ;
    if ((*v8) == (*v8)) goto label_0x4edec4;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x4edec4: ;
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891858);
    if (!(r57 & 1)) goto label_0x4edee8;
    r58 = [(id)r52 addObject:v8[0]];
    goto label_0x4edfa8;

label_0x4edee8: ;
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891860);
    if (!(r59 & 1)) goto label_0x4edf04;
    r60 = [(id)r53 addObject:v8[0]];
    goto label_0x4edfa8;

label_0x4edf04: ;
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x891870);
    if (!(r61 & 1)) goto label_0x4edf24;
    r62 = hook_or_fn_0x02d0ac(v8[0], g_data_0x891870);
    goto label_0x4edfa8;

label_0x4edf24: ;
    r63 = [v8[0] subviews];
    r64 = [(id)r63 firstObject];
    if (!r64) goto label_0x4edfa4;
    r65 = [v8[0] subviews];
    r66 = [(id)r65 firstObject];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, r66, g_data_0x891878);
    if (!(r67 & 1)) goto label_0x4edfa8;
    goto label_0x4edfa8;
    if ((0 + 1) < r55) goto label_0x4edeb4;
    r68 = [(id)r54 countByEnumeratingWithState:&local_0x180 objects:&local_0x2d0 count:16];
    if (r68) goto label_0x4edeb0;
    goto label_0x4edfcc;

label_0x4edfc8: ;
    r69 = hook_or_fn_0x4efd04(r6, 0);
    if (!0) goto label_0x4ee8c0;
    r70 = [(id)r52 count];
    if (!r70) goto label_0x4ee8c0;
    r71 = [0 subviews];
    r72 = [(id)r71 firstObject];
    r73 = [(id)r71 clearBackingOfView:r72];
    r74 = [(id)arg0 convertPoint:r6 toView:v3];
    r75 = [(id)arg0 bounds];
    r76 = DY_SDK_CALL(CGRectGetWidth, r75, 0, r6);
    r77 = hook_or_fn_0x02cef0(0, 0, r6);
    r78 = DY_SDK_CALL(CGRectGetMidY, r77, 0, r6);
    r79 = DY_SDK_CALL(CGRectGetMaxX, r78, 0, r6);
    r80 = hook_or_fn_0x4eee30(r79, r72, r6);
    if (!r80) goto label_0x4ee100;
    r81 = [(id)r80 frame];
    r82 = [DKNoteGlassHit hitWithRect:r72 target:v3];
    r83 = [NSArray arrayWithObjects:&local_0x2c8 count:1];
    r84 = hook_or_fn_0x4efd04(r6, r83, &local_0x2c8, 1);

label_0x4ee100: ;
    r85 = DY_SDK_CALL(CGRectGetMaxX);
    r86 = DY_SDK_CALL(CGRectGetMaxX, r85);
    r87 = [(id)r52 firstObject];
    r88 = hook_or_fn_0x02cef0(r87);
    r89 = [(id)r52 lastObject];
    r90 = hook_or_fn_0x02cef0(r89);
    r91 = DY_SDK_CALL(CGRectGetMidX, r89);
    r92 = DY_SDK_CALL(CGRectGetMinX, r91);
    r93 = DY_SDK_CALL(CGRectGetMaxX, r92);
    r94 = [(id)r52 count];
    if (r94 ls (0 - 0x4047000000000000)) goto label_0x4ee264;
    if (r94 hi 0x492492492492492) goto label_0x4eeda4;
    r95 = hook_or_fn_0x4ef034(&local_0x240, r94, (&local_0x168 + 16));
    r96 = DY_SDK_CALL(memcpy, r89, r94, (56 - r94), (&local_0x168 + 16));
    r97 = hook_or_fn_0x4ef0a0(&local_0x240, r94, (56 - r94), (&local_0x168 + 16));

label_0x4ee264: ;
    r98 = [(id)r52 countByEnumeratingWithState:&local_0x120 objects:&local_0x240 count:16];
    if (!r98) goto label_0x4ee3c0;

label_0x4ee2b4: ;
    if ((*v8) == (*v8)) goto label_0x4ee2c4;
    r99 = DY_SDK_CALL(objc_enumerationMutation, r52);

label_0x4ee2c4: ;
    r100 = hook_or_fn_0x02cef0(v8[0]);
    r101 = hook_or_fn_0x4eeeb4(r100);
    if (v8 >= v9) goto label_0x4ee30c;
    *(v8 + 0x30) = (d13 + d0);
    goto label_0x4ee3a0;

label_0x4ee30c: ;
    if ((v2 + 1) hi 0x492492492492492) goto label_0x4eeda4;
    tmp102 = (((v9 - r89) < 0x249249249249249) ? ((r89 hi (v2 + 1)) ? r89 : (v2 + 1)) : 0x492492492492492);
    r103 = hook_or_fn_0x4ef034(&local_0x1c0, tmp102, (&local_0x168 + 16));
    *(((r89 hi (v2 + 1)) ? r89 : (v2 + 1)) + 0x30) = d8;
    r104 = DY_SDK_CALL(memcpy, r52, tmp102, ((v9 - r89) - tmp102), (&local_0x168 + 16));
    r105 = hook_or_fn_0x4ef0a0(&local_0x1c0, tmp102, ((v9 - r89) - tmp102), (&local_0x168 + 16));

label_0x4ee3a0: ;
    if ((0 + 1) < r98) goto label_0x4ee2b8;
    r106 = [(id)r52 countByEnumeratingWithState:&local_0x120 objects:&local_0x240 count:16];
    if (r106) goto label_0x4ee2b4;
    r107 = [(id)r53 count];
    if (r107 ls ((0 - r52) << 3)) goto label_0x4ee43c;
    if ((0 - r52)) goto label_0x4eeda8;
    r108 = hook_or_fn_0x4eefc0(r107, &local_0x120, &local_0x240);
    r109 = DY_SDK_CALL(memcpy, ((r108 + (&local_0x168 - r52)) - ((&local_0x168 - r52) - v1)), ((&local_0x168 - r52) - v1), &local_0x240);
    r110 = hook_or_fn_0x4eeff4(&local_0x1c0, ((&local_0x168 - r52) - v1), &local_0x240);
    r111 = [(id)r53 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c0 count:16];
    if (!r111) goto label_0x4ee5d0;

label_0x4ee468: ;
    if ((*v8) == (*(&local_0x168 - r52))) goto label_0x4ee478;
    r112 = DY_SDK_CALL(objc_enumerationMutation, r53);

label_0x4ee478: ;
    r113 = hook_or_fn_0x02cef0(v8[0]);
    r114 = DY_SDK_CALL(CGRectGetMidX, r113);

label_0x4ee4b0: ;
    if (v10 >= v11) goto label_0x4ee4e0;
    goto label_0x4ee4b0;

label_0x4ee4e0: ;
    r115 = DY_SDK_CALL(CGRectUnion);
    if ((((r89 hi (v2 + 1)) ? r89 : (v2 + 1)) + 0x38) >= r89) goto label_0x4ee520;
    goto label_0x4ee5b0;

label_0x4ee520: ;
    if (v11) goto label_0x4eeda8;
    if (!(((v8 - v1) < v11) ? ((v11 hi (v9 + 1)) ? v11 : (v9 + 1)) : 2305843009213693951)) goto label_0x4ee574;
    r116 = hook_or_fn_0x4eefc0((((v8 - v1) < v11) ? ((v11 hi (v9 + 1)) ? v11 : (v9 + 1)) : 2305843009213693951));
    goto label_0x4ee57c;

label_0x4ee574: ;

label_0x4ee57c: ;
    r117 = DY_SDK_CALL(memcpy, ((v0 + ((((r89 hi (v2 + 1)) ? r89 : (v2 + 1)) + 0x38) - v1)) - (v9 << 3)));
    r118 = hook_or_fn_0x4eeff4(&local_0x90);

label_0x4ee5b0: ;
    if ((0 + 1) < r111) goto label_0x4ee46c;
    r119 = [(id)r53 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c0 count:16];
    if (r119) goto label_0x4ee468;
    tmp120 = (((v0 + ((((r89 hi (v2 + 1)) ? r89 : (v2 + 1)) + 0x38) - v1)) - (v9 << 3)) - (&local_0x108 + 16));
    if (tmp120 ls 1) goto label_0x4ee6e8;
    r121 = DY_SDK_CALL(CGRectGetMinX, r53, &local_0xc0, &local_0x1c0);
    r122 = hook_or_fn_0x4eeeec(r121, &local_0xc0, &local_0x1c0);
    r123 = DY_SDK_CALL(CGRectGetMinX, r122, &local_0xc0, &local_0x1c0);
    r124 = DY_SDK_CALL(CGRectGetMaxX, r123, &local_0xc0, &local_0x1c0);
    r125 = hook_or_fn_0x4eeeec(r124, &local_0xc0, &local_0x1c0);
    r126 = DY_SDK_CALL(CGRectGetMaxX, r125, &local_0xc0, &local_0x1c0);
    ftmp127 = (((d11 - d12) - (d0 - ((*(&local_0x108 + 16)) - d14))) - ((d9 + d10) + ((*(&local_0x108 + 16)) - d14)));

label_0x4ee694: ;
    if ((0 + 1) >= (v8 - v10)) goto label_0x4eed80;
    r128 = DY_SDK_CALL(CGRectGetMaxX);
    r129 = DY_SDK_CALL(CGRectGetMinX, r128);
    if (d11 <= ((d9 - d8) + (d12 - d0))) goto label_0x4ee694;

label_0x4ee6e8: ;
    r130 = [(id)r53 count];
    if (0 >= r130) goto label_0x4ee74c;
    r131 = [(id)r53 objectAtIndexedSubscript:0];
    r132 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r131, 0);
    r133 = hook_or_fn_0x02cf4c(r131, &local_0x90, 0);
    goto label_0x4ee6f0;

label_0x4ee74c: ;
    r134 = [(id)r52 firstObject];
    r135 = hook_or_fn_0x4eee30(r89, r134, r6);
    r136 = [(id)r52 count];
    r137 = [NSMutableArray arrayWithCapacity:r136];
    r138 = DY_SDK_CALL(CGRectGetMinX, r137, r134, r136);
    r139 = [(id)r52 count];
    if (0 >= r139) goto label_0x4ee898;
    r140 = [(id)r52 objectAtIndexedSubscript:0];
    r141 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r140, r134, 0);
    r142 = hook_or_fn_0x02cf4c(r140, &local_0x90, 0);
    r143 = DY_SDK_CALL(CGRectGetMaxX, r140, &local_0x90, 0);
    r144 = [(id)r52 count];
    if ((0 + 1) >= r144) goto label_0x4ee84c;

label_0x4ee84c: ;
    r145 = [DKComposeTouchRegion regionWithRect:v2 target:v3 sourceView:v4 touchView:v5];
    r146 = [(id)r137 addObject:r145];
    goto label_0x4ee7c8;

label_0x4ee898: ;
    r147 = hook_or_fn_0x02aff4(r137);
    r148 = hook_or_fn_0x4eef70(&local_0x108, r137);
    r149 = hook_or_fn_0x4eef98(&local_0x168, r137);
    goto label_0x4eed4c;

label_0x4ee8e0: ;

label_0x4ee8e4: ;
    r150 = [2305843009213693951 firstObject];
    r151 = [(id)arg0 convertPoint:r6 toView:v3];
    r152 = [(id)arg0 bounds];
    r153 = DY_SDK_CALL(CGRectGetWidth, r152, r6);
    r154 = hook_or_fn_0x02cef0((0 + 0x38), r6);
    r155 = DY_SDK_CALL(CGRectGetMidY, r154, r6);
    r156 = [NSMutableArray array];
    r157 = hook_or_fn_0x4eee30(r156, (0 + 0x38), r6);
    r158 = hook_or_fn_0x4eeeb4(r157, (0 + 0x38), r6);
    r159 = [DKComposeTouchRegion regionWithRect:arg0 target:v3 sourceView:v4 touchView:v5];
    r160 = [(id)r156 addObject:r159];
    r161 = DY_SDK_CALL(CGRectGetMaxX, r159, (0 + 0x38), r159);
    if (!0) goto label_0x4eea80;
    r162 = hook_or_fn_0x02cef0(0, (0 + 0x38), r159);
    r163 = DY_SDK_CALL(CGRectGetMidX, r162, (0 + 0x38), r159);
    r164 = DY_SDK_CALL(CGRectGetMidX, r163, (0 + 0x38), r159);
    r165 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r164, (0 + 0x38), r159);
    r166 = hook_or_fn_0x02cf4c(0, &local_0x1c0, r159);
    r167 = hook_or_fn_0x4eee30(r166, 0, r6);
    r168 = hook_or_fn_0x4eeeb4(r167, 0, r6);
    r169 = [DKComposeTouchRegion regionWithRect:arg0 target:v3 sourceView:v4 touchView:v5];
    r170 = [(id)r156 addObject:r169];
    r171 = DY_SDK_CALL(CGRectGetMaxX, r169, 0, r169);

label_0x4eea80: ;
    r172 = hook_or_fn_0x02cef0(r89);
    r173 = DY_SDK_CALL(CGRectGetMidX, r172);
    r174 = DY_SDK_CALL(CGRectGetMidX, r173);
    r175 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r174);
    r176 = hook_or_fn_0x02cf4c(r89, &local_0x1c0);
    r177 = hook_or_fn_0x4eee30(r176, r89, r6);
    r178 = hook_or_fn_0x4eeeb4(r177, r89, r6);
    r179 = [DKComposeTouchRegion regionWithRect:arg0 target:v3 sourceView:v4 touchView:v5];
    r180 = [(id)r156 addObject:r179];
    r181 = DY_SDK_CALL(CGRectGetMinX, r179, r89, r179);
    if (!(0 + 1)) goto label_0x4eebe8;
    r182 = hook_or_fn_0x02cef0((0 + 1), r89, r179);
    r183 = hook_or_fn_0x02d0ac((0 + 1), r89, r179);
    r184 = DY_SDK_CALL(CGRectGetMinX, r183, r89, r179);
    r185 = DY_SDK_CALL(CGRectGetWidth, r184, r89, r179);
    r186 = hook_or_fn_0x4eee30(r185, (0 + 1), r6);
    r187 = hook_or_fn_0x4eeeb4(r186, (0 + 1), r6);
    r188 = [DKComposeTouchRegion regionWithRect:arg0 target:v3 sourceView:v4 touchView:v5];
    r189 = [(id)r156 addObject:r188];
    r190 = DY_SDK_CALL(CGRectGetMinX, r188, (0 + 1), r188);

label_0x4eebe8: ;
    if (!r150) goto label_0x4eed04;
    r191 = [(id)r150 bounds];
    r192 = DY_SDK_CALL(CGRectGetWidth, r191);
    if (d0 <= 0.0) goto label_0x4eed04;
    if (!(0 + 1)) goto label_0x4eec18;
    r193 = [2305843009213693951 count];
    if (r193 < 2) goto label_0x4eed04;

label_0x4eec18: ;
    r194 = hook_or_fn_0x02cef0(r150);
    r195 = DY_SDK_CALL(CGRectGetWidth, r194);
    r196 = DY_SDK_CALL(CGRectGetMinX, r195);
    r197 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r196);
    r198 = hook_or_fn_0x02cf4c(r150, &local_0x1c0);
    r199 = hook_or_fn_0x4eee30(r198, &local_0x1c0);
    if ((d0 + 24) <= ((d8 + -8) - d0)) goto label_0x4eecc0;
    r200 = [(id)r199 maskView:r150 toGlass:r199];
    r201 = hook_or_fn_0x4eeeb4(r200, &local_0x1c0, r150, r199);
    r202 = [DKComposeTouchRegion regionWithRect:arg0 target:r199 sourceView:v4 touchView:v5];
    r203 = [(id)r156 addObject:r202];

label_0x4eed04: ;
    r204 = hook_or_fn_0x02aff4(r156);
    r205 = hook_or_fn_0x4effa4(r6, 1);

label_0x4eed4c: ;
    r206 = [(id)v0 end];
    if ((*stack_chk_guard) != v8) goto label_0x4eedac;
    return arg0;

label_0x4eed80: ;

label_0x4eed88: ;
    if (v8 == v9) goto label_0x4ee6e8;
    goto label_0x4eed88;

label_0x4eeda4: ;
    r207 = hook_or_fn_0x53d9c4();

label_0x4eeda8: ;
    r208 = hook_or_fn_0x53d9b8();

label_0x4eedac: ;
    goto label_0x4eee04;
    goto label_0x4eee18;
    goto label_0x4eee18;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee18;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee04;
    goto label_0x4eee18;
    goto label_0x4eee18;
    goto label_0x4eee04;
    goto label_0x4eee04;

label_0x4eee04: ;
    r209 = hook_or_fn_0x4eef70(&local_0x108);
    goto label_0x4eee1c;
    goto label_0x4eee18;

label_0x4eee18: ;

label_0x4eee1c: ;
    r210 = hook_or_fn_0x4eef98(&local_0x168);
    goto label_0x4eee2c;
    r211 = __Unwind_Resume(r210);

label_0x4edaa4: ;
label_0x4edae4: ;
label_0x4edb28: ;
label_0x4edccc: ;
label_0x4edce4: ;
label_0x4ede00: ;
label_0x4ede2c: ;
label_0x4ede40: ;
label_0x4edfa4: ;
label_0x4edfa8: ;
label_0x4edfcc: ;
label_0x4ee2b8: ;
label_0x4ee3c0: ;
label_0x4ee43c: ;
label_0x4ee46c: ;
label_0x4ee5d0: ;
label_0x4ee6f0: ;
label_0x4ee7c8: ;
label_0x4ee8c0: ;
label_0x4eecc0: ;
label_0x4eed30: ;
label_0x4eed58: ;
label_0x4eed5c: ;
label_0x4eed68: ;
label_0x4eee2c: ;
    return (DYVal)DYVal();
}

// [0x4eee30..0x4eeeb4]
DYVal hook_or_fn_0x4eee30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v30, v7, v8;
    r1 = DY_SDK_CALL(CGRectOffset, arg0, arg1, arg2, v30);
    r2 = DY_SDK_CALL(CGRectGetHeight, r1, arg1, arg2, v30);
    r3 = [(id)arg0 placeGlassFor:arg1 in:arg2 frame:0 shape:0 radius:0 interactive:v7 tint:v8];
    return r3;
}

// [0x4eeeb4..0x4eeeec]
DYVal hook_or_fn_0x4eeeb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(CGRectGetMidX, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectGetMidY, r1, arg1, arg2, arg3);
    return r2;
}

// [0x4eeeec..0x4eef70]
DYVal hook_or_fn_0x4eeeec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    r1 = DY_SDK_CALL(CGRectGetHeight, v30, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectGetMidY, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGRectGetMinY, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetMaxY, r3, arg1, arg2, arg3);
    return r4;
}

// [0x4eef70..0x4eef98]
DYVal hook_or_fn_0x4eef70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!(*arg0)) goto label_0x4eef8c;
    *(arg0 + 0x8) = (*arg0);
    r1 = __ZdlPv((*arg0), arg1, arg2, arg3);

label_0x4eef8c: ;
    return arg0;
}

// [0x4eef98..0x4eefc0]
DYVal hook_or_fn_0x4eef98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!(*arg0)) goto label_0x4eefb4;
    *(arg0 + 0x8) = (*arg0);
    r1 = __ZdlPv((*arg0), arg1, arg2, arg3);

label_0x4eefb4: ;
    return arg0;
}

// [0x4eefc0..0x4eeff4]
DYVal hook_or_fn_0x4eefc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    if (v8) goto label_0x4eeff0;
    r1 = __Znwm(arg0, arg1, arg2, arg3);
    return r1;

label_0x4eeff0: ;
    r2 = hook_or_fn_0x53d9ac();
    return (DYVal)DYVal();
}

// [0x4eeff4..0x4ef034]
DYVal hook_or_fn_0x4eeff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v8, v9;

label_0x4ef008: ;
    if (v9 == v8) goto label_0x4ef01c;
    *(arg0 + 0x10) = (v9 - 8);
    goto label_0x4ef008;

label_0x4ef01c: ;
    if (!(*arg0)) goto label_0x4ef028;
    r1 = __ZdlPv((*arg0));

label_0x4ef028: ;
    return arg0;
}

// [0x4ef034..0x4ef0a0]
DYVal hook_or_fn_0x4ef034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg1) goto label_0x4ef078;
    if (arg1 >= 0x492492492492493) goto label_0x4ef09c;
    r1 = __Znwm((0x492492492492493 - (arg1 << 3)), arg1, arg2, arg3);
    goto label_0x4ef07c;

label_0x4ef078: ;

label_0x4ef07c: ;
    return arg0;

label_0x4ef09c: ;
    r2 = hook_or_fn_0x53d9ac();
    return (DYVal)DYVal();
}

// [0x4ef0a0..0x4ef0e0]
DYVal hook_or_fn_0x4ef0a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v8, v9;

label_0x4ef0b4: ;
    if (v9 == v8) goto label_0x4ef0c8;
    *(arg0 + 0x10) = (v9 - 0x38);
    goto label_0x4ef0b4;

label_0x4ef0c8: ;
    if (!(*arg0)) goto label_0x4ef0d4;
    r1 = __ZdlPv((*arg0));

label_0x4ef0d4: ;
    return arg0;
}

// [0x4ef0e0..0x4ef148] // GlobalBlock struct @ 0x7514b0 | Keys: DYInsNoteDetailGlass, DYInsNoteDetailGlassClear
DYVal __global_block_invoke_0x4ef0e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c4244(@"DYInsNoteDetailGlass", @"DYInsNoteDetailGlassClear", @"图片详情页液态玻璃", __global_block_0x4ef148);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsNoteDetailGlassClear", @"图片详情页液态玻璃", __global_block_0x4ef148);
    r3 = hook_or_fn_0x4c31b0(r2, @"DYInsNoteDetailGlassClear", @"图片详情页液态玻璃", __global_block_0x4ef148);
    return r1;
}

// [0x4ef148..0x4ef14c] // GlobalBlock struct @ 0x7514d0
DYVal __global_block_invoke_0x4ef148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4ef14c(arg0, arg1, arg2, arg3);
}

// [0x4ef14c..0x4ef250] // Refs: NSThread
DYVal hook_or_fn_0x4ef14c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4ef230;
    r2 = [(id)g_data_0x891840 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r3) goto label_0x4ef1c0;

label_0x4ef194: ;
    if ((*v8) == g_data_0x891000) goto label_0x4ef1a4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4eda1c((*v8)[0]);
    if ((0 + 1) < r3) goto label_0x4ef198;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r6) goto label_0x4ef194;
    r7 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r7) goto label_0x4ef220;
    r8 = [(id)g_data_0x891908 allObjects];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (!r9) goto label_0x4ef21c;

label_0x4ef1f0: ;
    if ((*v8) == g_data_0x891000) goto label_0x4ef200;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x4f0c80((*v8)[0]);
    if ((0 + 1) < r9) goto label_0x4ef1f4;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (r12) goto label_0x4ef1f0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4ef24c;
    return r8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4ef24c;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4ef250, &local_0x40, (v29 - 0xb8));

label_0x4ef24c: ;

label_0x4ef198: ;
label_0x4ef1a4: ;
label_0x4ef1c0: ;
label_0x4ef1f4: ;
label_0x4ef200: ;
label_0x4ef21c: ;
label_0x4ef220: ;
label_0x4ef230: ;
    return (DYVal)DYVal();
}

// [0x4ef250..0x4ef254] // GlobalBlock struct @ 0x751530
DYVal __global_block_invoke_0x4ef250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4ef14c(arg0, arg1, arg2, arg3);
}

// [0x4ef40c..0x4ef454]
DYVal hook_or_fn_0x4ef40c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x8918a0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ef80c(arg0, r1, 0, arg3);
    return r2;
}

// [0x4ef454..0x4ef49c]
DYVal hook_or_fn_0x4ef454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x8918b0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4ef80c(arg0, r1, 1, arg3);
    return r2;
}

// [0x4ef49c..0x4ef4d0]
DYVal hook_or_fn_0x4ef49c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8918c0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4d50(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4ef708(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x501f38(arg0, arg1, arg2, arg3);
}

// [0x4ef4d0..0x4ef504]
DYVal hook_or_fn_0x4ef4d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x8918c8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4d50(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4ef708(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x501f38(arg0, arg1, arg2, arg3);
}

// [0x4ef504..0x4ef560] // Keys: DYInsChatRemovePlusPhotos
DYVal hook_or_fn_0x4ef504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(@"DYInsChatRemovePlusPhotos", arg1, arg2, arg3);
    if (!r1) goto label_0x4ef54c;
    r2 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x4ef54c;
    return 0;

label_0x4ef54c: ;
    return (g_data_0x8918d8)(arg0, arg1, arg2, g_data_0x8918d8);
}

// [0x4ef560..0x4ef5bc] // Keys: DYInsChatRemoveEmojiSuggestions
DYVal hook_or_fn_0x4ef560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4ef69c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ef5a4;
    r2 = [(id)g_data_0x891890 addObject:arg0];
    r3 = DKPrefBool(@"DYInsChatRemoveEmojiSuggestions", arg1, arg0, arg3);
    if (!r3) goto label_0x4ef5a4;
    return [(id)arg0 p_layoutActionBarDismissAnimated:0];

label_0x4ef5a4: ;
    return (g_data_0x8918e8)(arg0, arg1, arg2, g_data_0x8918e8);
}

// [0x4ef5bc..0x4ef604] // Keys: DYInsChatRemoveEmojiSuggestions
DYVal hook_or_fn_0x4ef5bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4ef69c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ef5f0;
    r2 = [(id)g_data_0x891890 addObject:arg0];
    r3 = DKPrefBool(@"DYInsChatRemoveEmojiSuggestions", arg1, arg0, arg3);
    if (!(r3 & 1)) goto label_0x4ef5f0;
    return 0;

label_0x4ef5f0: ;
    return (g_data_0x8918f0)(arg0, arg1, g_data_0x8918f0);
}

// [0x4ef604..0x4ef650] // Keys: DYInsChatRemoveEmojiSuggestions
DYVal hook_or_fn_0x4ef604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4ef69c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ef63c;
    r2 = [(id)g_data_0x891890 addObject:arg0];
    r3 = DKPrefBool(@"DYInsChatRemoveEmojiSuggestions", arg1, arg0, arg3);
    if (!(r3 & 1)) goto label_0x4ef63c;
    return 0;

label_0x4ef63c: ;
    return (g_data_0x8918f8)(arg0, arg1, arg2, g_data_0x8918f8);
}

// [0x4ef650..0x4ef69c] // Keys: DYInsChatRemoveEmojiSuggestions
DYVal hook_or_fn_0x4ef650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4ef69c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ef688;
    r2 = [(id)g_data_0x891890 addObject:arg0];
    r3 = DKPrefBool(@"DYInsChatRemoveEmojiSuggestions", arg1, arg0, arg3);
    if (!(r3 & 1)) goto label_0x4ef688;
    return 0;

label_0x4ef688: ;
    return (g_data_0x891900)(arg0, arg1, arg2, g_data_0x891900);
}

// [0x4ef69c..0x4ef708]
DYVal hook_or_fn_0x4ef69c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ef6f0;
    r2 = [(id)arg0 barMaker];
    r3 = hook_or_fn_0x4e4978(r2, @"AWEIMInputActionBarMaker_NormalGroupOrPrivate", arg2, arg3);
    goto label_0x4ef6f4;

label_0x4ef6f0: ;
    return 0;

label_0x4ef6f4: ;
    return (DYVal)DYVal();
}

// [0x4ef708..0x4ef7b8]
DYVal hook_or_fn_0x4ef708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x4ef7b8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ef7a8;
    r2 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x4ef774;
    r3 = hook_or_fn_0x4ef800(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x4ef774;
    r4 = [(id)r1 isUserInteractionEnabled];
    if (!r4) goto label_0x4ef7a8;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bd48, kCFBooleanTrue, 1);
    r6 = [(id)r1 setUserInteractionEnabled:0];
    goto label_0x4ef7a8;

label_0x4ef774: ;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bd48);
    if (!r7) goto label_0x4ef7a8;
    r8 = [(id)r1 setUserInteractionEnabled:1];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bd48, 0, 1);
    return arg0;

label_0x4ef7a8: ;
    return (DYVal)DYVal();
}

// [0x4ef7b8..0x4ef800]
DYVal hook_or_fn_0x4ef7b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4e4ca4(arg0, @"IESIMInputPlayEntryComponent", arg2, arg3);
    r2 = hook_or_fn_0x4e49b0(r1, "_playEntryBtn", arg2, arg3);
    return r2;
}

// [0x4ef800..0x4ef80c] // Keys: DYInsChatPlayEntryMode
DYVal hook_or_fn_0x4ef800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsChatPlayEntryMode", arg1, arg2, arg3);
}

// [0x4ef80c..0x4efa9c] // Keys: DYInsStyleChatHideInputEmoji, DYInsStyleChatHideInputPlus, DYInsStyleChatHideInputVoice | Refs: NSMutableArray, UIView
DYVal hook_or_fn_0x4ef80c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x4ef884;
    r2 = [(id)arg1 count];
    if (!r2) goto label_0x4ef884;
    r3 = hook_or_fn_0x4ef800(r1, arg1, arg2, v30);
    if (!r3) goto label_0x4ef890;
    r4 = hook_or_fn_0x4ef7b8(arg0, arg1, arg2, v30);
    if (arg2) goto label_0x4ef898;

label_0x4ef874: ;
    if (!r4) goto label_0x4ef8cc;
    goto label_0x4ef8ec;
    goto label_0x4efa7c;

label_0x4ef890: ;
    if (!arg1) goto label_0x4ef874;

label_0x4ef898: ;
    r5 = hook_or_fn_0x45cbd8(@"DYInsStyleChatHideInputVoice");
    r6 = hook_or_fn_0x45cbd8(@"DYInsStyleChatHideInputEmoji");
    r7 = hook_or_fn_0x45cbd8(@"DYInsStyleChatHideInputPlus");
    if (0) goto label_0x4ef8ec;

label_0x4ef8cc: ;
    if ((r5 & 1)) goto label_0x4ef8ec;
    if ((r6 & 1)) goto label_0x4ef8ec;
    if ((r7 & 1)) goto label_0x4ef8ec;
    goto label_0x4efa78;

label_0x4ef8ec: ;
    r8 = [(id)arg1 count];
    r9 = [NSMutableArray arrayWithCapacity:r8];
    r10 = [(id)arg1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r10) goto label_0x4efa64;

label_0x4ef930: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4ef940;
    r11 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x4ef940: ;
    if (!0) goto label_0x4ef954;
    if (v8[0] == 0) goto label_0x4efa4c;

label_0x4ef954: ;
    r12 = [UIView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x4ef9a0;
    r14 = [v8[0] accessibilityLabel];

label_0x4ef9a0: ;
    if (!r5) goto label_0x4ef9cc;
    r15 = [((r14 == 0) ? @"" : r14) containsString:@"语音"];
    if ((r15 & 1)) goto label_0x4efa48;
    r16 = [((r14 == 0) ? @"" : r14) containsString:@"按住说话"];
    if ((r16 & 1)) goto label_0x4efa48;

label_0x4ef9cc: ;
    if (!r6) goto label_0x4ef9fc;
    r17 = [((r14 == 0) ? @"" : r14) containsString:@"表情"];
    if ((r17 & 1)) goto label_0x4efa48;
    r18 = [((r14 == 0) ? @"" : r14) isEqualToString:@"键盘"];
    if ((r18 & 1)) goto label_0x4efa48;

label_0x4ef9fc: ;
    if (!r7) goto label_0x4efa40;
    r19 = [((r14 == 0) ? @"" : r14) containsString:@"更多面板"];
    if ((r19 & 1)) goto label_0x4efa48;
    r20 = [((r14 == 0) ? @"" : r14) containsString:@"关闭面板"];
    if ((r20 & 1)) goto label_0x4efa48;
    r21 = [((r14 == 0) ? @"" : r14) containsString:@"更多"];
    if ((r21 & 1)) goto label_0x4efa48;

label_0x4efa40: ;
    r22 = [(id)r9 addObject:v8[0]];
    if ((0 + 1) < r10) goto label_0x4ef934;
    r23 = [(id)arg1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r23) goto label_0x4ef930;
    r24 = [(id)r9 copy];
    if ((*stack_chk_guard) != v8) goto label_0x4efa98;
    return r24;

label_0x4efa98: ;

label_0x4ef884: ;
label_0x4ef934: ;
label_0x4efa48: ;
label_0x4efa4c: ;
label_0x4efa64: ;
label_0x4efa78: ;
label_0x4efa7c: ;
    return (DYVal)DYVal();
}

// [0x4efa9c..0x4efae4] // GlobalBlock struct @ 0x7515d0 | Keys: DYInsChatPlayEntryMode
DYVal __global_block_invoke_0x4efa9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsChatPlayEntryMode", @"移除输入框左侧玩法按钮", @"移除输入框左侧的玩法入口，输入框向左延伸补满；关闭时保持原生按钮、位置与点击。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4efae4, @"移除输入框左侧的玩法入口，输入框向左延伸补满；关闭时保持原生按钮、位置与点击。", arg3);
    return r2;
}

// [0x4efae4..0x4efae8] // GlobalBlock struct @ 0x7515f0
DYVal __global_block_invoke_0x4efae4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e4ed8(arg0, arg1, arg2, arg3);
}

// [0x4efae8..0x4efb04] // GlobalBlock struct @ 0x7515b0 | Keys: DYInsChatRemovePlusPhotos
DYVal __global_block_invoke_0x4efae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsChatRemovePlusPhotos", @"点击更多面板不弹出本地照片", @"打开普通私聊和群聊的加号面板时，输入框上方不再显示最近照片；相册入口仍在加号面板里。关闭时保持原生。", arg3);
}

// [0x4efb04..0x4efb4c] // GlobalBlock struct @ 0x751570 | Keys: DYInsChatRemoveEmojiSuggestions
DYVal __global_block_invoke_0x4efb04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsChatRemoveEmojiSuggestions", @"移除表情提示", @"移除普通私聊和群聊输入框上方的表情快捷提示，并收回布局占位。最近照片等其他浮动内容保持原生。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4efb4c, @"移除普通私聊和群聊输入框上方的表情快捷提示，并收回布局占位。最近照片等其他浮动内容保持原生。", arg3);
    return r2;
}

// [0x4efb4c..0x4efb60] // GlobalBlock struct @ 0x751590
DYVal __global_block_invoke_0x4efb4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4efb60(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4e4ed8(r1, arg1, arg2, arg3);
}

// [0x4efb60..0x4efc48] // Keys: DYInsChatRemoveEmojiSuggestions | Refs: NSThread
DYVal hook_or_fn_0x4efb60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4efc14;
    r2 = [(id)g_data_0x891890 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4efc00;

label_0x4efbb0: ;
    if ((*v8) == g_data_0x891000) goto label_0x4efbc0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4ef69c((*v8)[0]);
    if (!r5) goto label_0x4efbec;
    r6 = DKPrefBool(@"DYInsChatRemoveEmojiSuggestions");
    if (!r6) goto label_0x4efbe4;
    r7 = [(*v8)[0] hideActionBarIfNeeded];
    goto label_0x4efbec;

label_0x4efbe4: ;
    r8 = [(*v8)[0] showActionBarIfPossible];
    if ((0 + 1) < r3) goto label_0x4efbb4;
    r9 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x4efbb0;
    if ((*stack_chk_guard) != v8) goto label_0x4efc44;
    return r2;
    if ((*stack_chk_guard) != v8) goto label_0x4efc44;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4efc48, &local_0x0, &local_0x48);

label_0x4efc44: ;

label_0x4efbb4: ;
label_0x4efbc0: ;
label_0x4efbec: ;
label_0x4efc00: ;
label_0x4efc14: ;
    return (DYVal)DYVal();
}

// [0x4efc48..0x4efc4c] // GlobalBlock struct @ 0x751550
DYVal __global_block_invoke_0x4efc48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4efb60(arg0, arg1, arg2, arg3);
}

#pragma mark - @implementation DKNoteScrollerClipping

@implementation DKNoteScrollerClipping

// [0x4efc4c..0x4efc60]
- (id)scroller {
    return self->_scroller;
}

// [0x4efc60..0x4efc64]
- (void)setScroller:(id)scroller {
    self->_scroller = scroller;
    return;
}

// [0x4efc64..0x4efc68]
- (BOOL)clipsToBounds {
    return self->_clipsToBounds;
}

// [0x4efc68..0x4efc6c]
- (void)setClipsToBounds:(BOOL)clipsToBounds {
    self->_clipsToBounds = clipsToBounds;
    return;
}

// [0x4efc6c..0x4efc70]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
