// ============================================================================
//  DKChatGlassBacking.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatGlassBacking : NSObject
//  Layout    : Binary Class @ 0x889918 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 35 helper/hook funcs
//  Pref Keys : DYInsCommentImageNoWatermark, DYInsCommentLivePhotoNoWatermark, DYInsCommentMenuCatalog, DYInsCommentMenuColumns, DYInsFeedMenuCatalog, DYInsFeedMenuColumns, DYInsFeedMenuGlass, DYInsFeedMenuGlassClear (+5 more)
//  Class Refs: AWECommentMediaFeedSwfitImpl.CommentMediaFeedCellViewController, AWECommentModel, AWEIMCustomMenuModel, AWEIMGiphyMessage, NSArray, NSDictionary, NSFileManager, NSMutableArray (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4d98d8..0x4d9930]
DYVal hook_or_fn_0x4d98d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(awe_cancelPreferredTheme), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4d991c;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(awe_hasPreferredTheme), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4d991c;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(awe_preferDarkTheme), arg2, arg3);
    goto label_0x4d9920;

label_0x4d991c: ;
    return arg0;

label_0x4d9920: ;
    return (DYVal)DYVal();
}

// [0x4d9930..0x4d9994] // GlobalBlock struct @ 0x750848 | Keys: DYInsFeedMenuGlass, DYInsFeedMenuGlassClear
DYVal __global_block_invoke_0x4d9930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c4244(@"DYInsFeedMenuGlass", @"DYInsFeedMenuGlassClear", @"视频长按菜单液态", 0);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsFeedMenuGlassClear", @"视频长按菜单液态", 0);
    r3 = hook_or_fn_0x4c31b0(r2, @"DYInsFeedMenuGlassClear", @"视频长按菜单液态", 0);
    return r1;
}

// [0x4d9994..0x4d9a58] // Keys: DYInsFeedMenuGlass, DYInsFeedMenuGlassClear | Refs: NSString
DYVal hook_or_fn_0x4d9994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d99e0;
    r2 = DKPrefBool(@"DYInsFeedMenuGlass", arg1, arg2, arg3);
    if (!r2) goto label_0x4d99ec;
    r3 = DKPrefBool(@"DYInsFeedMenuGlassClear", arg1, arg2, arg3);
    goto label_0x4d99f4;

label_0x4d99e0: ;
    goto label_0x4d9a4c;

label_0x4d99ec: ;

label_0x4d99f4: ;
    r4 = DYMsg(g_data_0x891518, @selector(allObjects));
    r5 = DYMsg(r4, @selector(count));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"设置 %@  在场外壳 %lu  %@");

label_0x4d9a4c: ;
    return r6;
}

// [0x4d9a58..0x4d9b48] // Refs: NSArray, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x4d9a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = hook_or_fn_0x4d9b48(arg0, v30, arg2, arg3);
    r3 = DYMsg(r1, @selector(objectForKey:), r2);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r2, arg3);
    if (!(r5 & 1)) goto label_0x4d9b28;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x4d9b20;

label_0x4d9ae0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4d9af0;
    r8 = DYCallSDK(objc_enumerationMutation, r3);
    r9 = hook_or_fn_0x4d9b78((*DYVal(v8))[0]);
    if (!r9) goto label_0x4d9b0c;
    r10 = DYMsg(r6, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r7) goto label_0x4d9ae4;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x4d9ae0;
    goto label_0x4d9b2c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4d9b44;
    return NSArray0__struct;

label_0x4d9b44: ;

label_0x4d9ae4: ;
label_0x4d9af0: ;
label_0x4d9b0c: ;
label_0x4d9b20: ;
label_0x4d9b28: ;
label_0x4d9b2c: ;
    return (DYVal)DYVal();
}

// [0x4d9b48..0x4d9b78] // Keys: DYInsCommentMenuCatalog, DYInsFeedMenuCatalog
DYVal hook_or_fn_0x4d9b48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((arg0 == 0) ? DYVal(@"DYInsFeedMenuCatalog" ) : DYVal(@"DYInsCommentMenuCatalog"));
}

// [0x4d9b78..0x4d9bfc] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x4d9b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4d9bd8;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"id");
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"id", arg3);
    if (!(r5 & 1)) goto label_0x4d9be0;
    r6 = DYMsg(r3, @selector(length));
    goto label_0x4d9be4;

label_0x4d9bd8: ;
    goto label_0x4d9bec;

label_0x4d9be0: ;
    return 0;

label_0x4d9be4: ;
label_0x4d9bec: ;
    return (DYVal)DYVal();
}

// [0x4d9bfc..0x4d9e24] // Refs: NSDictionary, NSMutableSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x4d9bfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x50, local_0x90, local_0xa0, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(arg1, @selector(count));
    if (!r1) goto label_0x4d9e08;
    r2 = hook_or_fn_0x4d9a58(arg0, arg1, v30, arg3);
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r4 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r4) goto label_0x4d9cb4;

label_0x4d9c70: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4d9c80;
    r5 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4d9c80: ;
    r6 = hook_or_fn_0x4d9b78(v8[0]);
    r7 = DYMsg(r3, @selector(addObject:), r6);
    if ((0 + 1) < r4) goto label_0x4d9c74;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r8) goto label_0x4d9c70;
    r9 = DYMsg(r2, @selector(mutableCopy));
    r10 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xb0, 16);
    if (!r10) goto label_0x4d9da8;

label_0x4d9ce4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d9cf4;
    r11 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x4d9cf4: ;
    r12 = hook_or_fn_0x4d9b78(v8[0]);
    if (!r12) goto label_0x4d9d8c;
    r13 = DYMsg(r3, @selector(containsObject:), r12);
    if ((r13 & 1)) goto label_0x4d9d8c;
    r14 = DYMsg(r3, @selector(addObject:), r12);
    r15 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"title");
    if (!(r17 & 1)) goto label_0x4d9d5c;
    r18 = DYMsg(r15, @selector(length));
    if (r18) goto label_0x4d9d60;

label_0x4d9d5c: ;

label_0x4d9d60: ;
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa0, &local_0x90, 2);
    r20 = DYMsg(r9, @selector(addObject:), r19);
    if ((0 + 1) < r10) goto label_0x4d9ce8;
    r21 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xb0, 16);
    if (r21) goto label_0x4d9ce4;
    r22 = DYMsg(r9, @selector(count));
    r23 = DYMsg(r2, @selector(count));
    if (r22 == r23) goto label_0x4d9dfc;
    r24 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r25 = hook_or_fn_0x4d9b48(arg0, &local_0x10, &local_0xb0);
    r26 = DYMsg(r24, @selector(setObject:forKey:), r9, r25);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4d9e20;
    return arg1;

label_0x4d9e20: ;

label_0x4d9c74: ;
label_0x4d9cb4: ;
label_0x4d9ce8: ;
label_0x4d9d8c: ;
label_0x4d9da8: ;
label_0x4d9dfc: ;
label_0x4d9e08: ;
    return (DYVal)DYVal();
}

// [0x4d9e24..0x4d9e54] // Keys: DYInsHideCommentMenu., DYInsHideFeedMenu.
DYVal hook_or_fn_0x4d9e24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(((arg0 == 0) ? DYVal(@"DYInsHideFeedMenu." ) : DYVal(@"DYInsHideCommentMenu.")), @selector(stringByAppendingString:), ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)));
}

// [0x4d9e54..0x4d9ea0]
DYVal hook_or_fn_0x4d9e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x4d9e8c;
    r2 = hook_or_fn_0x4d9e24(arg0, arg1, arg2, arg3);
    r3 = DKPrefBool(r2, arg1, arg2, arg3);
    goto label_0x4d9e90;

label_0x4d9e8c: ;
    return 0;

label_0x4d9e90: ;
    return (DYVal)DYVal();
}

// [0x4d9ea0..0x4d9f40]
DYVal hook_or_fn_0x4d9ea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4d9a58(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x4d9f20;

label_0x4d9ed8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4d9ee8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x4d9b78((*DYVal(v8))[0]);
    r5 = hook_or_fn_0x4d9e54(arg0, r4);
    if ((0 + 1) < r2) goto label_0x4d9edc;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4d9ed8;
    goto label_0x4d9f24;

label_0x4d9f20: ;
    if (stack_chk_guard != v8) goto label_0x4d9f3c;
    return 0;

label_0x4d9f3c: ;

label_0x4d9edc: ;
label_0x4d9ee8: ;
label_0x4d9f24: ;
    return (DYVal)DYVal();
}

// [0x4d9f40..0x4d9f8c]
DYVal hook_or_fn_0x4d9f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x8915d8 != -1) goto label_0x4d9f74;

label_0x4d9f5c: ;
    return g_data_0x8915d0;

label_0x4d9f74: ;
    r1 = DYCallSDK(dispatch_once, 0x8915d8, __global_block_0x4d9f8c);
    goto label_0x4d9f5c;
    return (DYVal)DYVal();
}

// [0x4d9f8c..0x4d9fc0] // GlobalBlock struct @ 0x750868 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x4d9f8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x8915d0 = r1;
    return g_data_0x8915d0;
}

// [0x4d9fc0..0x4da1cc] // Keys: DYInsCommentMenuColumns, DYInsFeedMenuColumns | Refs: NSNumber
DYVal hook_or_fn_0x4d9fc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4d9a58(arg1, arg1, arg2, v30);
    r2 = hook_or_fn_0x02c590(((arg1 == 0) ? DYVal(@"DYInsFeedMenuColumns" ) : DYVal(@"DYInsCommentMenuColumns")), arg1, arg2, v30);
    r3 = DYMsg(r1, @selector(count));
    r4 = hook_or_fn_0x4d9ea0(arg1, arg1, arg2, v30);
    r5 = DYMsg(arg0, @selector(appendFormat:), @"%@：每行 %ld 个  目录 %lu 项  已移除 %ld 项\n");
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r6) goto label_0x4da110;

label_0x4da088: ;
    if ((*DYVal(v8)) == (*((@"DYInsCommentMenuColumns" < 3) ? DYVal(@"DYInsCommentMenuColumns" ) : DYVal(3)))) goto label_0x4da098;
    r7 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4da098: ;
    r8 = hook_or_fn_0x4d9b78(v8[0]);
    r9 = hook_or_fn_0x4d9e54(arg1, r8);
    r10 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    r11 = DYMsg(arg0, @selector(appendFormat:), @"  %@ %@  %@\n");
    if ((0 + 1) < r6) goto label_0x4da08c;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r12) goto label_0x4da088;
    r13 = hook_or_fn_0x4d9f40(r1, r8, &local_0x40, &local_0x80);
    r14 = DYCallSDK(objc_sync_enter, r13, r8, &local_0x40, &local_0x80);
    r15 = hook_or_fn_0x4d9f40(r14, r8, &local_0x40, &local_0x80);
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg1);
    r17 = DYMsg(r15, @selector(objectForKeyedSubscript:), r16);
    r18 = DYCallSDK(objc_sync_exit, r13, r8, r16, &local_0x80);
    r19 = DYMsg(arg0, @selector(appendFormat:), @"  最近一次：%@\n");
    if (stack_chk_guard != ((r17 == 0) ? DYVal(@"本次启动尚未打开" ) : DYVal(r17))) goto label_0x4da1b4;
    return arg0;

label_0x4da1b4: ;
    r20 = DYCallSDK(objc_sync_exit, r13);
    goto label_0x4da1c8;
    r21 = __Unwind_Resume(r20);

label_0x4da08c: ;
label_0x4da110: ;
label_0x4da1c8: ;
    return (DYVal)DYVal();
}

// [0x4da320..0x4da3a4] // Keys: DYInsMediaSaveChatSticker
DYVal hook_or_fn_0x4da320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DKPrefBool(@"DYInsMediaSaveChatSticker", arg1, arg2, arg3);
    if (!r1) goto label_0x4da38c;
    r2 = DYMsg(arg2, @selector(menuItemList));
    r3 = DYMsg(arg2, @selector(cell));
    r4 = hook_or_fn_0x4da504(arg0, r2, r3, arg3);
    if (!r4) goto label_0x4da388;
    r5 = DYMsg(arg2, @selector(setMenuItemList:), r4);

label_0x4da38c: ;
    return (g_data_0x8915e8)(arg0, arg1, arg2);
    return arg2;

label_0x4da388: ;
    return (DYVal)DYVal();
}

// [0x4da3a4..0x4da44c] // Keys: DYInsMediaSaveChatSticker
DYVal hook_or_fn_0x4da3a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v5;
    r1 = DKPrefBool(@"DYInsMediaSaveChatSticker", arg1, arg2, arg3);
    if (!r1) goto label_0x4da400;
    r2 = hook_or_fn_0x4da504(arg0, arg2, v5, arg3);
    goto label_0x4da404;

label_0x4da400: ;

label_0x4da404: ;
    r3 = (g_data_0x8915f8)(arg0, arg1, ((0 == 0) ? DYVal(arg2 ) : DYVal(0)), arg3);
    return arg2;
}

// [0x4da44c..0x4da504] // Keys: DYInsMediaSaveChatSticker
DYVal hook_or_fn_0x4da44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v5;
    r1 = DKPrefBool(@"DYInsMediaSaveChatSticker", arg1, arg2, arg3);
    if (!r1) goto label_0x4da4b0;
    r2 = hook_or_fn_0x4da504(arg0, arg3, v5, arg3);
    goto label_0x4da4b4;

label_0x4da4b0: ;

label_0x4da4b4: ;
    r3 = (g_data_0x891600)(arg0, arg1, arg2, ((0 == 0) ? DYVal(arg3 ) : DYVal(0)));
    return arg3;
}

// [0x4da504..0x4da890] // Refs: AWEIMCustomMenuModel, AWEIMGiphyMessage, NSArray, UIResponder
DYVal hook_or_fn_0x4da504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r34;
    DYVal r35, r36, r37, r38, r39, tmp18, tmp33;
    DYVal local_0x10, local_0x48, local_0x50, local_0x58;
    DYVal v0, v30;
    r1 = hook_or_fn_0x4e2fb0(arg2, @"currentContext", arg2, v30);
    r2 = hook_or_fn_0x4e2fb0(r1, @"message", arg2, v30);
    if (!DYCallSDK(NSClassFromString, @"AWEIMGiphyMessage")) goto label_0x4da6a8;
    if (!DYCallSDK(NSClassFromString, @"AWEIMCustomMenuModel")) goto label_0x4da6a8;
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(NSClassFromString, @"AWEIMGiphyMessage"), arg2, v30);
    if (!(r3 & 1)) goto label_0x4da6a4;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg1, r4, arg2, v30);
    if (!(r5 & 1)) goto label_0x4da6a4;
    r6 = hook_or_fn_0x4e3f14(r2, r4, arg2, v30);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x4da6a4;
    r8 = DYMsg(arg1, @selector(count));
    r9 = DYMsg(arg1, @selector(count));
    if (0 >= r9) goto label_0x4da6c4;
    r10 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), 0);
    r11 = hook_or_fn_0x4e2fb0(r10, @"trackerName", 0, v30);
    r12 = DYMsg(r11, @selector(isEqual:), @"dk_save_sticker");
    if ((r12 & 1)) goto label_0x4da6e4;
    r13 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), 0);
    r14 = hook_or_fn_0x4e2fb0(r13, @"type", 0, v30);
    r15 = DYCallSDK(objc_opt_respondsToSelector, r14, @selector(unsignedLongLongValue), 0, v30);
    if (!(r15 & 1)) goto label_0x4da670;
    r16 = DYMsg(r14, @selector(unsignedLongLongValue));
    goto label_0x4da674;

label_0x4da670: ;
    if (0 != 3) goto label_0x4da69c;
    r17 = DYMsg(arg1, @selector(count));

label_0x4da69c: ;
    goto label_0x4da5dc;

label_0x4da6a4: ;
    return 0;
    tmp18 = ((((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807)) == 9223372036854775807) ? ((r8 == r17) ? DYVal(0 ) : DYVal(r8)) : (((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807)) + 1));
    if (((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807)) != 9223372036854775807) goto label_0x4da6f0;
    r19 = DYMsg(arg1, @selector(firstObject));
    goto label_0x4da700;

label_0x4da6e4: ;
    goto label_0x4da858;

label_0x4da6f0: ;
    r20 = DYMsg(v0, @selector(objectAtIndexedSubscript:), ((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807)));
    r21 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMCustomMenuModel"), @selector(new));
    r22 = DYMsg(r21, @selector(setTitle:), @"保存表情包");
    r23 = DYMsg(r21, @selector(setTrackerName:), @"dk_save_sticker");
    r24 = DYMsg(r21, @selector(setType:), 0x1e6e);
    r25 = hook_or_fn_0x4e2fb0(r20, @"imageName", 0x1e6e);
    r26 = DYMsg(r21, @selector(setImageName:), r25);
    r27 = hook_or_fn_0x4da890(0, @"imageName", r25);
    r28 = DYMsg(r21, @selector(setLightImageURL:), r27);
    r29 = hook_or_fn_0x4da890(1, @"imageName", r27);
    r30 = DYMsg(r21, @selector(setDarkImageURL:), r29);
    *&local_0x58 = /* weak */ ((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807));
    *&local_0x50 = /* weak */ ((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807));
    r31 = DYMsg(objc_getClass("UIResponder"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, arg2, r31, r29);
    tmp33 = ((((9223372036854775807 == 9223372036854775807) ? DYVal(0 ) : DYVal(9223372036854775807)) != 9223372036854775807) ? arg2 : 0);
    *&local_0x48 = /* weak */ tmp33;
    r34 = DYMsg(r21, @selector(setWillPerformMenuActionSelectorBlock:), &local_0x10);
    r35 = DYMsg(arg1, @selector(mutableCopy));
    r36 = DYMsg(r35, @selector(count));
    r37 = DYMsg(r35, @selector(insertObject:atIndex:), r21, ((tmp18 < r36) ? DYVal(tmp18 ) : DYVal(r36)));
    r38 = hook_or_fn_0x4e435c(8, &local_0x50, r21, ((tmp18 < r36) ? DYVal(tmp18 ) : DYVal(r36)));

label_0x4da858: ;
    goto label_0x4da6a8;
    goto label_0x4da868;
    goto label_0x4da868;

label_0x4da868: ;
    goto label_0x4da884;
    r39 = __Unwind_Resume(&local_0x48);

label_0x4da5dc: ;
label_0x4da674: ;
label_0x4da6a8: ;
label_0x4da6c4: ;
label_0x4da700: ;
label_0x4da884: ;
    return (DYVal)DYVal();
}

// [0x4da890..0x4daac4] // Refs: NSFileManager, NSURL, UIColor, UIGraphicsImageRenderer
DYVal hook_or_fn_0x4da890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x8;
    DYVal v0;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYinsMediaDownload");
    r4 = DYMsg(r3, @selector(stringByAppendingPathComponent:), ((arg0 != 0) ? DYVal(@"menu-save-dark.png" ) : DYVal(@"menu-save-light.png")));
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(r5, @selector(fileExistsAtPath:), r4);
    if ((r6 & 1)) goto label_0x4daa84;
    r7 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r8 = DYMsg(r7, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r3, 1, 0, 0);
    r9 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 4, 1);
    r10 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"square.and.arrow.down", r9);
    if (!arg0) goto label_0x4da9b4;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x4da9c0;

label_0x4da9b4: ;
    r12 = DYMsg(v0, @selector(blackColor));
    r13 = DYMsg(r10, @selector(imageWithTintColor:renderingMode:), r12, 1);
    r14 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r15 = DYMsg(r14, @selector(setScale:), r12);
    r16 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r14, 1);
    r17 = DYMsg(r16, @selector(imageWithActions:), &local_0x8);
    r18 = DYCallSDK(UIImagePNGRepresentation, r17, &local_0x8, 1);
    r19 = DYMsg(r18, @selector(writeToFile:atomically:), r4, 1);

label_0x4daa84: ;
    r20 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r4);
    r21 = DYMsg(r20, @selector(absoluteString));
    return r21;

label_0x4da9c0: ;
    return (DYVal)DYVal();
}

// [0x4daac4..0x4daba8] // Refs: NSArray
DYVal hook_or_fn_0x4daac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x031004(*(arg0 + 0x20), v30, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x28), @selector(msg_dismissMenu), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4dab18;
    r3 = DYMsg(*(arg0 + 0x28), @selector(msg_dismissMenu));
    r4 = hook_or_fn_0x4e3f14(*(arg0 + 0x30), @selector(msg_dismissMenu), arg2, arg3);
    r5 = hook_or_fn_0x4eb128(r4, @selector(msg_dismissMenu), arg2, arg3);
    if (!r5) goto label_0x4dab6c;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    goto label_0x4dab70;

label_0x4dab70: ;
    r7 = hook_or_fn_0x4e972c(NSArray0__struct, @"私信表情菜单", r1);
    if (!r5) goto label_0x4dab88;
    if (stack_chk_guard != stack_chk_guard) goto label_0x4daba4;
    return r1;

label_0x4daba4: ;

label_0x4dab18: ;
label_0x4dab6c: ;
label_0x4dab88: ;
    return (DYVal)DYVal();
}

// [0x4daba8..0x4dabdc]
DYVal hook_or_fn_0x4daba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(size));
    return DYMsg(arg0[0x20], @selector(drawInRect:), arg2);
}

// [0x4dabdc..0x4dabf8] // GlobalBlock struct @ 0x750888 | Keys: DYInsMediaSaveChatSticker
DYVal __global_block_invoke_0x4dabdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsMediaSaveChatSticker", @"下载聊天与表情面板表情包", @"私信表情消息的长按菜单、单击表情消息后的表情页、表情面板长按预览里增加「下载表情包」。动图存为 GIF。", arg3);
}

// [0x4dae30..0x4daee8] // Keys: DYInsMediaSaveComment, DYInsMediaSaveCommentSticker
DYVal hook_or_fn_0x4dae30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v8;
    r1 = (g_data_0x891610)(arg0, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsMediaSaveComment", arg1, arg2, arg3);
    r3 = DKPrefBool(@"DYInsMediaSaveCommentSticker", arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4dae70;
    if (!r3) goto label_0x4daedc;

label_0x4dae70: ;
    r4 = hook_or_fn_0x4db9e0(arg0);
    if (!r4) goto label_0x4daed8;
    r5 = hook_or_fn_0x4e3af8(r4);
    r6 = hook_or_fn_0x4eb090(r5);
    if (!(v8 & 1)) goto label_0x4daeb0;
    goto label_0x4daed4;

label_0x4daeb0: ;
    if ((v8 & 1)) goto label_0x4daed4;
    r7 = hook_or_fn_0x4eb2cc(r5);

label_0x4daedc: ;
    return v0;

label_0x4daed4: ;
label_0x4daed8: ;
    return (DYVal)DYVal();
}

// [0x4daee8..0x4db8b8] // Keys: DYInsMediaSaveComment, DYInsMediaSaveCommentSticker | Refs: AWECommentMediaFeedSwfitImpl.CommentMediaFeedCellViewController, NSArray, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x4daee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93;
    DYVal local_0x118, local_0x120, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v19, v29, v3, v30, v8;
    double d2 = 0.0;
    r1 = DKPrefBool(@"DYInsMediaSaveComment", arg1, v30, arg3);
    r2 = DKPrefBool(@"DYInsMediaSaveCommentSticker", arg1, v30, arg3);
    if (!(v19 & 1)) goto label_0x4daf4c;
    r3 = hook_or_fn_0x4db9e0(arg0, arg1, v30, arg3);
    if (!r3) goto label_0x4daf50;
    r4 = hook_or_fn_0x4e3af8(r3, arg1, v30, arg3);
    goto label_0x4daf54;

label_0x4daf4c: ;

label_0x4daf50: ;

label_0x4daf54: ;
    r5 = hook_or_fn_0x4eb090();
    if (!(v19 & 1)) goto label_0x4db2c4;
    r6 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r7 = DYMsg(r6, @selector(connectedScenes));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf8), 16);
    if (!r8) goto label_0x4db19c;

label_0x4dafd8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4dafe8;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x4dafe8: ;
    r10 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x4db154;
    r12 = DYMsg(v8[0], @selector(activationState));
    if (r12) goto label_0x4db154;
    r13 = hook_or_fn_0x02fa7c(v8[0], r10);
    if (((r13 == 0) & 1)) goto label_0x4db150;
    r14 = hook_or_fn_0x4e52b0(@"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelCollectionViewController", v8[0]);
    r15 = hook_or_fn_0x4e2fb0(r14, @"viewModel");
    r16 = hook_or_fn_0x4e2fb0(r15, @"sectionViewModelsArray");
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17);
    if (!(r18 & 1)) goto label_0x4db138;
    r19 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x120, 16);
    if (!r19) goto label_0x4db134;

label_0x4db0c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4db0d4;
    r20 = DYCallSDK(objc_enumerationMutation, r16);

label_0x4db0d4: ;
    r21 = hook_or_fn_0x4e2fb0(v8[0], @"modelsArray");
    r22 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x4db118;
    r24 = DYMsg(r21, @selector(indexOfObjectIdenticalTo:), arg0);
    if (r24 != 9223372036854775807) goto label_0x4db180;
    if ((0 + 1) < r19) goto label_0x4db0c8;
    r25 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x120, 16);
    if (r25) goto label_0x4db0c4;
    if ((0 + 1) < r8) goto label_0x4dafdc;
    r26 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf8), 16);
    if (r26) goto label_0x4dafd8;
    goto label_0x4db1a8;
    goto label_0x4db1b0;
    if (!0) goto label_0x4db2c4;
    if (r1 != 1) goto label_0x4db2f0;
    r27 = hook_or_fn_0x4dba38(arg0, r22, &local_0xd0, (v29 - 0xf8));
    r28 = hook_or_fn_0x4e2fb0(r27, @"extraParams", &local_0xd0, (v29 - 0xf8));
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r28, r29, &local_0xd0, (v29 - 0xf8));
    if (!(r30 & 1)) goto label_0x4db348;
    r31 = DYMsg(r28, @selector(objectForKeyedSubscript:), @"is_pic_inflow");
    r32 = DYMsg(r31, @selector(integerValue));
    if (!(r32 == 1)) goto label_0x4db350;
    r33 = DYMsg(v0, @selector(objectForKeyedSubscript:), @"images");
    r34 = DYMsg(r33, @selector(count));
    r35 = hook_or_fn_0x4e52b0(@"AWECommentMediaFeedViewController", 0, @"images", (v29 - 0xf8));
    if (!DYCallSDK(NSClassFromString, @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedCellViewController")) goto label_0x4db368;
    r36 = DYCallSDK(class_getInstanceVariable, DYCallSDK(NSClassFromString, @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedCellViewController"), "currentIndexInMultiImageList", @"images", (v29 - 0xf8));
    goto label_0x4db36c;

label_0x4db2c4: ;
    r37 = (g_data_0x891618)(arg0, DYCallSDK(NSClassFromString, @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedCellViewController"));
    if (stack_chk_guard != g_data_0x891618) goto label_0x4db89c;
    return 0;

label_0x4db2f0: ;
    if (!(v8 & 1)) goto label_0x4db300;
    goto label_0x4db818;

label_0x4db300: ;
    r38 = hook_or_fn_0x4eb2cc(v0);
    if (!r38) goto label_0x4db35c;
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x118, 1);
    goto label_0x4db710;

label_0x4db348: ;
    goto label_0x4db4d8;
    goto label_0x4db4e8;

label_0x4db35c: ;
    goto label_0x4db710;

label_0x4db368: ;

label_0x4db36c: ;
    r40 = DYMsg(r35, @selector(viewIfLoaded));
    r41 = DYMsg(r40, @selector(window));
    if (!0) goto label_0x4db4d0;
    if (!r41) goto label_0x4db4d0;
    r42 = DYMsg(r41, @selector(bounds));
    r43 = DYCallSDK(CGRectGetMidX, r42);
    r44 = DYMsg(r41, @selector(bounds));
    r45 = DYCallSDK(CGRectGetMidY, r44);
    r46 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r47 = hook_or_fn_0x4dba80(r35, r38, r46, 0);
    r48 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xf8), 16);
    if (!r48) goto label_0x4db4c8;

label_0x4db404: ;
    if ((*DYVal(v8)) == (*&local_0xd0)) goto label_0x4db414;
    r49 = DYCallSDK(objc_enumerationMutation, r46);

label_0x4db414: ;
    r50 = DYMsg(v8[0], @selector(viewIfLoaded));
    r51 = DYMsg(r50, @selector(window));
    if (r51 == r41) goto label_0x4db44c;
    goto label_0x4db47c;
    r52 = DYMsg(r50, @selector(bounds));
    r53 = DYMsg(r50, @selector(convertRect:toView:), 0, v3);
    if (((d2 == 0.0) & 1)) goto label_0x4db47c;
    r54 = DYMsg(r50, @selector(bounds));
    r55 = DYMsg(r50, @selector(convertRect:toView:), 0, v3);
    r56 = DYCallSDK(CGRectContainsPoint, r55, 0);
    if ((r56 & 1)) goto label_0x4db4a4;
    if ((0 + 1) < r48) goto label_0x4db408;
    r57 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xf8), 16);
    if (r57) goto label_0x4db404;
    goto label_0x4db4c8;

label_0x4db4a4: ;
    r58 = DYCallSDK(ivar_getOffset, 0);
    r59 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r60 = DYMsg(v0, @selector(objectForKeyedSubscript:), @"images");
    r61 = hook_or_fn_0x4e9990(r60, @"images");
    if (((((-DYVal(1)[r58] < r34) ? ((-DYVal(1)[r58] > -1) ? -DYVal(1)[r58] : 0) : 0) >> 63) & 1)) goto label_0x4db580;
    r62 = DYMsg(r61, @selector(count));
    if (((-DYVal(1)[r58] < r34) ? ((-DYVal(1)[r58] > -1) ? -DYVal(1)[r58] : 0) : 0) >= r62) goto label_0x4db580;
    r63 = DYMsg(r61, @selector(objectAtIndexedSubscript:), ((-DYVal(1)[r58] < r34) ? ((-DYVal(1)[r58] > -1) ? -DYVal(1)[r58] : 0) : 0));
    r64 = hook_or_fn_0x4ea5a8(r63, ((-DYVal(1)[r58] < r34) ? ((-DYVal(1)[r58] > -1) ? -DYVal(1)[r58] : 0) : 0));
    r65 = hook_or_fn_0x4eaf10(r64, ((-DYVal(1)[r58] < r34) ? ((-DYVal(1)[r58] > -1) ? -DYVal(1)[r58] : 0) : 0));
    if (!r65) goto label_0x4db6a8;
    r66 = DYMsg(r59, @selector(addObject:), r65);
    goto label_0x4db6a8;
    r67 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf8), 16);
    if (!r67) goto label_0x4db604;

label_0x4db5a8: ;
    if ((*DYVal(v8)) == (*&local_0xd0)) goto label_0x4db5b8;
    r68 = DYCallSDK(objc_enumerationMutation, r61);

label_0x4db5b8: ;
    r69 = hook_or_fn_0x4ea5a8(v8[0]);
    r70 = hook_or_fn_0x4eaf10(r69);
    if (!r70) goto label_0x4db5e8;
    r71 = DYMsg(r59, @selector(addObject:), r70);
    if ((0 + 1) < r67) goto label_0x4db5ac;
    r72 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xf8), 16);
    if (r72) goto label_0x4db5a8;
    r73 = DYMsg(v0, @selector(objectForKeyedSubscript:), @"videos");
    r74 = hook_or_fn_0x4e9990(r73, @"videos", (v29 - 0xf8));
    r75 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x120, 16);
    if (!r75) goto label_0x4db6a8;

label_0x4db64c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4db65c;
    r76 = DYCallSDK(objc_enumerationMutation, r74);

label_0x4db65c: ;
    r77 = hook_or_fn_0x4ea5a8(v8[0]);
    r78 = hook_or_fn_0x4eab40(r77);
    if (!r78) goto label_0x4db68c;
    r79 = DYMsg(r59, @selector(addObject:), r78);
    if ((0 + 1) < r75) goto label_0x4db650;
    r80 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x120, 16);
    if (r80) goto label_0x4db64c;
    if (!(v8 & 1)) goto label_0x4db6e4;
    goto label_0x4db714;

label_0x4db6e4: ;
    r81 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"评论大图页·第%ld张");

label_0x4db714: ;
    if (!r59) goto label_0x4db814;
    r82 = hook_or_fn_0x4e435c(2);
    r83 = hook_or_fn_0x4e52b0(@"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSheet", 0);
    if (!r83) goto label_0x4db840;
    r84 = DYCallSDK(object_getClass, r83, 0);
    r85 = hook_or_fn_0x4e50c4(r84, @selector(dismiss:withAnimated:), "v@B");
    if (!r85) goto label_0x4db834;
    r86 = DYMsg(r83, @selector(dismiss:withAnimated:), 0, 1);
    goto label_0x4db840;

label_0x4db814: ;

label_0x4db818: ;
    r87 = (g_data_0x891618)(arg0, r83);
    goto label_0x4db2d4;
    r88 = DYMsg(r83, @selector(dismissViewControllerAnimated:completion:), 1, arg0);
    r89 = DYCallSDK(dispatch_time, 0, 0x1ad27480, 1, arg0);
    r90 = DYCallSDK(dispatch_after, r89, dispatch_main_q, arg0, arg0);
    r91 = __Block_object_dispose(&local_0x120, 8, arg0, arg0);
    goto label_0x4db2d4;

label_0x4db89c: ;
    r92 = __Block_object_dispose(&local_0x120, 8);
    goto label_0x4db8b4;
    r93 = __Unwind_Resume(r92, 8);

label_0x4dafdc: ;
label_0x4db0c8: ;
label_0x4db118: ;
label_0x4db134: ;
label_0x4db138: ;
label_0x4db150: ;
label_0x4db154: ;
label_0x4db180: ;
label_0x4db19c: ;
label_0x4db1a8: ;
label_0x4db1b0: ;
label_0x4db2d4: ;
label_0x4db350: ;
label_0x4db408: ;
label_0x4db44c: ;
label_0x4db47c: ;
label_0x4db4c8: ;
label_0x4db4d0: ;
label_0x4db4d8: ;
label_0x4db4e8: ;
label_0x4db580: ;
label_0x4db5ac: ;
label_0x4db5e8: ;
label_0x4db604: ;
label_0x4db650: ;
label_0x4db68c: ;
label_0x4db6a8: ;
label_0x4db710: ;
label_0x4db834: ;
label_0x4db840: ;
label_0x4db8b4: ;
    return (DYVal)DYVal();
}

// [0x4db8b8..0x4db928] // Keys: DYInsCommentImageNoWatermark
DYVal hook_or_fn_0x4db8b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DKPrefBool(@"DYInsCommentImageNoWatermark", arg1, arg2, arg3);
    if (!r1) goto label_0x4db900;
    r2 = DYMsg(arg0, @selector(originUrl));
    if (!r2) goto label_0x4db900;
    r3 = hook_or_fn_0x4e435c(3, arg1, arg2, arg3);
    goto label_0x4db91c;

label_0x4db900: ;
    r4 = (g_data_0x891628)(arg0, arg1);

label_0x4db91c: ;
    return r4;
}

// [0x4db928..0x4db968] // Keys: DYInsCommentLivePhotoNoWatermark
DYVal hook_or_fn_0x4db928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(@"DYInsCommentLivePhotoNoWatermark", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4db954;
    r2 = hook_or_fn_0x4e435c(4, arg1, arg2, arg3);
    return 0;

label_0x4db954: ;
    return (g_data_0x891638)(arg0, arg1, g_data_0x891638);
}

// [0x4db968..0x4db9a0] // Keys: DYInsCommentLivePhotoNoWatermark
DYVal hook_or_fn_0x4db968(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsCommentLivePhotoNoWatermark", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4db98c;
    return 0;

label_0x4db98c: ;
    return (g_data_0x891640)(arg0, arg1, g_data_0x891640);
}

// [0x4db9a0..0x4db9e0] // Keys: DYInsCommentLivePhotoNoWatermark
DYVal hook_or_fn_0x4db9a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DKPrefBool(@"DYInsCommentLivePhotoNoWatermark", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4db9c0;
    goto label_0x4db9d8;

label_0x4db9c0: ;
    r2 = (g_data_0x891648)(arg0, arg1);

label_0x4db9d8: ;
    return v0;
}

// [0x4db9e0..0x4dba38] // Refs: AWECommentModel
DYVal hook_or_fn_0x4db9e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = hook_or_fn_0x4dba38(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e2fb0(r1, @"selectdComment", arg2, arg3);
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(NSClassFromString, @"AWECommentModel"), arg2, arg3);
    return ((cond != 0) ? DYVal(r2 ) : DYVal(0));
}

// [0x4dba38..0x4dba80]
DYVal hook_or_fn_0x4dba38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4e2fb0(arg0, @"commentPageContext", arg2, arg3);
    r2 = hook_or_fn_0x4e2fb0(r1, @"params", arg2, arg3);
    return r2;
}

// [0x4dba80..0x4dbb2c]
DYVal hook_or_fn_0x4dba80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x4dbb10;
    if (arg3 > 8) goto label_0x4dbb10;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4dbabc;
    r2 = DYMsg(arg2, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(childViewControllers));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x4dbb0c;

label_0x4dbad8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4dbae8;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x4dba80((*DYVal(v8))[0], arg1, arg2, (arg3 + 1));
    if ((0 + 1) < r4) goto label_0x4dbadc;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x4dbad8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4dbb28;
    return arg0;

label_0x4dbb28: ;

label_0x4dbabc: ;
label_0x4dbadc: ;
label_0x4dbae8: ;
label_0x4dbb0c: ;
label_0x4dbb10: ;
    return (DYVal)DYVal();
}

// [0x4dbb2c..0x4dbb30]
DYVal hook_or_fn_0x4dbb2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4e972c(v8, arg1, arg0[0x30], arg3);
}

// [0x4dbb30..0x4dbb54]
DYVal hook_or_fn_0x4dbb30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x4dbb44;
    return arg0;

label_0x4dbb44: ;
    *(v8 + 0x18) = 1;
    return (v0[0x20][0x10])(v0[0x20], v0[0x20][0x10]);
}

// [0x4dbb54..0x4dbb68] // GlobalBlock struct @ 0x750948 | Keys: DYInsCommentLivePhotoNoWatermark
DYVal __global_block_invoke_0x4dbb54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsCommentLivePhotoNoWatermark", @"下载评论区实况", 0, arg3);
}

// [0x4dbb68..0x4dbb7c] // GlobalBlock struct @ 0x750928 | Keys: DYInsCommentImageNoWatermark
DYVal __global_block_invoke_0x4dbb68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsCommentImageNoWatermark", @"下载评论区图片", 0, arg3);
}

// [0x4dbb7c..0x4dbb98] // GlobalBlock struct @ 0x750908 | Keys: DYInsMediaSaveComment
DYVal __global_block_invoke_0x4dbb7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsMediaSaveComment", @"下载评论区图片与视频", @"长按评论里的「保存到相册」改为无水印下载：评论列表里长按下载这条评论的全部图片、实况与视频，大图页长按下载当前这张。作者禁止下载的评论同样可下载。", arg3);
}

#pragma mark - @implementation DKChatGlassBacking

@implementation DKChatGlassBacking

// [0x4dbb98..0x4dbbac]
- (id)view {
    return self->_view;
}

// [0x4dbbac..0x4dbbb0]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x4dbbb0..0x4dbbb4]
- (id)color {
    return self->_color;
}

// [0x4dbbb4..0x4dbbd0]
- (void)setColor:(id)color {
    self->_color = color;
    return;
}

// [0x4dbbd0..0x4dbbd4]
- (id)effect {
    return self->_effect;
}

// [0x4dbbd4..0x4dbbf0]
- (void)setEffect:(id)effect {
    self->_effect = effect;
    return;
}

// [0x4dbbf0..0x4dbbf4]
- (BOOL)opaque {
    return self->_opaque;
}

// [0x4dbbf4..0x4dbbf8]
- (void)setOpaque:(BOOL)opaque {
    self->_opaque = opaque;
    return;
}


@end
