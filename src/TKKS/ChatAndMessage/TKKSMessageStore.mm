// ============================================================================
//  TKKSMessageStore.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSMessageStore : NSObject
//  Layout    : Binary Class @ 0x882230 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 27 methods, 8 helper/hook funcs
//  Class Refs: AWEUserService, NSArray, NSData, NSDictionary, NSFileManager, NSJSONSerialization, NSMutableArray, NSMutableDictionary (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x04d058..0x04d0a4]
DYVal hook_or_fn_0x04d058(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88cf40 != -1) goto label_0x04d08c;

label_0x04d074: ;
    return g_data_0x88cf38;

label_0x04d08c: ;
    r1 = DYCallSDK(dispatch_once, 0x88cf40, __global_block_0x04d504);
    goto label_0x04d074;
    return (DYVal)DYVal();
}

// [0x04d0a4..0x04d148] // Refs: AWEUserService, TKKSRuntime
DYVal hook_or_fn_0x04d0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), NSClassFromString(@"AWEUserService"), @[@"sharedService"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"currentLoginUser"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), r2, @[@"userID", @"uid"]);
    return ((r3 == 0) ? DYVal(@"" ) : DYVal(r3));
}

// [0x04d148..0x04d194]
DYVal hook_or_fn_0x04d148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88cf50 != -1) goto label_0x04d17c;

label_0x04d164: ;
    return g_data_0x88cf48;

label_0x04d17c: ;
    r1 = DYCallSDK(dispatch_once, 0x88cf50, __global_block_0x04d4d8);
    goto label_0x04d164;
    return (DYVal)DYVal();
}

// [0x04d194..0x04d1c8] // Refs: NSFileManager
DYVal hook_or_fn_0x04d194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(r1, @selector(removeItemAtPath:error:), arg0[0x20], 0);
    return r1;
}

// [0x04d1c8..0x04d4b4] // Refs: NSArray, NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x04d1c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x20, local_0x60, local_0x70, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(mutableCopy));
    r2 = DYMsg(r1, @selector(count));
    if (r2 > 0x4f) goto label_0x04d438;
    r3 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), arg0[0x28]);
    r4 = DYMsg(r3, @selector(length));
    if (r4 < 5) goto label_0x04d434;
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r3, 0, 0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r3, 0);
    if (!(r7 & 1)) goto label_0x04d430;
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"uid");
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"uid", 0);
    if (!(r10 & 1)) goto label_0x04d28c;
    r11 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x04d294;

label_0x04d28c: ;
    r12 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"items");
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"items");
    if (!(r14 & 1)) goto label_0x04d2d8;
    r15 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"items");
    goto label_0x04d2dc;

label_0x04d2d8: ;
    r16 = DYMsg(arg0[0x30], @selector(length));
    if (!r16) goto label_0x04d300;
    r17 = DYMsg(@"", @selector(length));
    if (!r17) goto label_0x04d300;
    r18 = DYMsg(arg0[0x30], @selector(isEqualToString:), @"");
    if (!r18) goto label_0x04d424;
    r19 = DYMsg(0, @selector(count));
    r20 = DYMsg(r1, @selector(count));
    if (r19 <= r20) goto label_0x04d424;
    r21 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (!r21) goto label_0x04d418;

label_0x04d334: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x04d344;
    r22 = DYCallSDK(objc_enumerationMutation, 0);
    r23 = DYMsg(r1, @selector(count));
    if (r23 > 0x5db) goto label_0x04d418;
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r24);
    if (!(r25 & 1)) goto label_0x04d400;
    r26 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r27 = DYMsg(objc_getClass("NSString"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, @"id");
    if (!(r28 & 1)) goto label_0x04d3b4;
    r29 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r30 = DYMsg(r29, @selector(length));
    if (!r30) goto label_0x04d3cc;
    r31 = DYMsg(arg0[0x38], @selector(containsObject:), r29);
    if ((r31 & 1)) goto label_0x04d3f8;
    r32 = DYMsg((*DYVal(v8))[0], @selector(mutableCopy));
    r33 = DYMsg(r32, @selector(removeObjectForKey:), @"unr");
    r34 = DYMsg(r32, @selector(removeObjectForKey:), @"dot");
    r35 = DYMsg(r1, @selector(addObject:), r32);
    if ((0 + 1) < r21) goto label_0x04d338;
    r36 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (r36) goto label_0x04d334;

label_0x04d438: ;
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x70, &local_0x60, 2);
    r38 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r37, 0, 0);
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x04d494;
    r40 = DYMsg(r38, @selector(writeToFile:atomically:), arg0[0x28], 1);
    if (stack_chk_guard != @"uid") goto label_0x04d4b0;
    return r1;

label_0x04d4b0: ;

label_0x04d294: ;
label_0x04d2dc: ;
label_0x04d300: ;
label_0x04d338: ;
label_0x04d344: ;
label_0x04d3b4: ;
label_0x04d3cc: ;
label_0x04d3f8: ;
label_0x04d400: ;
label_0x04d418: ;
label_0x04d424: ;
label_0x04d430: ;
label_0x04d434: ;
label_0x04d494: ;
    return (DYVal)DYVal();
}

// [0x04d4b4..0x04d4d8]
DYVal hook_or_fn_0x04d4b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg1[0x38];
}

// [0x04d4d8..0x04d504] // GlobalBlock struct @ 0x73a118
DYVal __global_block_invoke_0x04d4d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(dispatch_queue_create, "com.tukikingskin.chat.snapshot.io", 0, arg2, arg3);
    g_data_0x88cf48 = r1;
    return g_data_0x88cf48;
}

// [0x04d504..0x04d5b4] // GlobalBlock struct @ 0x73a0f8 | Refs: NSFileManager
DYVal __global_block_invoke_0x04d504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x04d5a8;
    r4 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"TukiKingskin");
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(r5, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r4, 1, 0, 0);
    r7 = DYMsg(r4, @selector(stringByAppendingPathComponent:), @"chat_snapshot_v1.json");
    g_data_0x88cf38 = r7;

label_0x04d5a8: ;
    return r2;
}

#pragma mark - @implementation TKKSMessageStore

@implementation TKKSMessageStore

// [0x04b2d4..0x04b330]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSMessageStore")), @selector(init));
    if (!r1) goto label_0x04b324;
    *(r1 + 0x10) = 0;
    *(r1 + 0x20) = NSArray0__struct;
    *(r1 + 0x28) = NSArray0__struct;
    *(r1 + 0x30) = NSArray0__struct;
    *(r1 + 0x38) = NSArray0__struct;

label_0x04b324: ;
    return r1;
}

// [0x04b330..0x04b348]
- (void)setActiveFilter:(NSInteger)activeFilter {
    self->_activeFilter = activeFilter;
    return;
}

// [0x04b348..0x04b38c]
- (void)setCustomGroupSidFilter:(id)customGroupSidFilter {
    DYVal r1, r2, r3;
    if (self[0x18] == customGroupSidFilter) goto label_0x04b380;
    r1 = DYMsg(self[0x18], @selector(isEqualToSet:), customGroupSidFilter);
    if ((r1 & 1)) goto label_0x04b380;
    r2 = DYMsg(customGroupSidFilter, @selector(copy));
    *(self + 0x18) = r2;
    r3 = DYMsg(self, @selector(rebuildSections));

label_0x04b380: ;
    return;
}

// [0x04b38c..0x04b404]
- (void)updateWithChatItems:(id)chatItems {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setAllItems:), ((chatItems == 0) ? DYVal(NSArray0__struct ) : DYVal(chatItems)));
    r2 = DYMsg(self, @selector(allItems));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x04b3f0;
    r4 = DYMsg(self, @selector(allItems));
    r5 = DYMsg(r4, @selector(copy));
    g_data_0x88b928 = r5;

label_0x04b3f0: ;
    DYMsg(self, @selector(rebuildSections));
    return;
}

// [0x04b404..0x04b41c]
- (void)updateWithSkylightItems:(id)skylightItems {
    DYMsg(self, @selector(setSkylightItems:), ((skylightItems == 0) ? DYVal(NSArray0__struct ) : DYVal(skylightItems)));
    return;
}

// [0x04b41c..0x04b434]
- (void)updateWithDailySkylightItems:(id)dailySkylightItems {
    DYMsg(self, @selector(setDailySkylightItems:), ((dailySkylightItems == 0) ? DYVal(NSArray0__struct ) : DYVal(dailySkylightItems)));
    return;
}

// [0x04b434..0x04b4a8]
- (void)toggleSection:(NSInteger)toggleSection {
    DYVal r1, r2, r3, r4;
    DYVal v3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(isSectionExpanded:), toggleSection);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setSection:expanded:), toggleSection, v3);
    DYMsg(self, @selector(rebuildSections));
    return;
}

// [0x04b4a8..0x04b504]
- (void)toggleSectionById:(id)toggleSectionById {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(toggleSectionById, @selector(length));
    if (!r1) goto label_0x04b4f8;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(isSectionExpandedForId:), toggleSectionById);
    r4 = DYMsg(r2, @selector(setSectionExpanded:forId:), toggleSectionById, toggleSectionById);
    r5 = DYMsg(self, @selector(rebuildSections));

label_0x04b4f8: ;
    return;
}

// [0x04b504..0x04beec]
- (void)rebuildSections {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x258, local_0x2d8, local_0x358, local_0x3d8, local_0x458, local_0x4d8, local_0x90;
    DYVal local_0xd0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v3, v4, v5, v6, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageGroupingEnabled));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(self, @selector(customGroupSidFilter));
    if (!(r2 & 1)) goto label_0x04bdc8;
    r5 = DYMsg(self, @selector(allItems));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x4d8, 16);
    if (!r6) goto label_0x04b670;

label_0x04b5b8: ;

label_0x04b5bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04b5cc;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x04b5cc: ;
    r8 = DYMsg(r4, @selector(count));
    if (!r8) goto label_0x04b5fc;
    r9 = DYMsg(v8[0], @selector(identifier));
    r10 = DYMsg(r4, @selector(containsObject:), ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    if (!r10) goto label_0x04b640;

label_0x04b5fc: ;
    r11 = DYMsg(self, @selector(activeFilter));
    if (r11 > 3) goto label_0x04b640;
    ((0x4b61c + (DYVal(0x5c2184)[r11] << 2)))(r11);
    return;
    r12 = DYMsg(v8[0], @selector(unreadCount));
    if (r12 > 0) goto label_0x04b63c;
    r13 = DYMsg(v8[0], @selector(hasUnreadDot));
    if ((r13 & 1)) goto label_0x04b63c;
    goto label_0x04b640;
    r14 = DYMsg(v8[0], @selector(isPinned));
    if (!(r14 & 1)) goto label_0x04b640;
    r15 = DYMsg(r3, @selector(addObject:), v8[0]);
    if ((0 + 1) < r6) goto label_0x04b5bc;
    goto label_0x04b65c;
    r16 = DYMsg(v8[0], @selector(category));
    if (r16 == 1) goto label_0x04b63c;
    goto label_0x04b640;

label_0x04b65c: ;
    r17 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x4d8, 16);
    if (r17) goto label_0x04b5b8;
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r22 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x458, 16);
    if (!r22) goto label_0x04b75c;

label_0x04b6ec: ;

label_0x04b6f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x04b700;
    r23 = DYCallSDK(objc_enumerationMutation, r3);

label_0x04b700: ;
    r24 = DYMsg(v8[0], @selector(isPinned));
    if ((r24 & 1)) goto label_0x04b73c;
    r25 = DYMsg(v8[0], @selector(category));
    if (r25 == 1) goto label_0x04b73c;
    r26 = DYMsg(v8[0], @selector(category));
    r27 = DYMsg(((r26 == 2) ? DYVal(r21 ) : DYVal(r19)), @selector(addObject:), v8[0]);
    if ((0 + 1) < r22) goto label_0x04b6f0;
    r28 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x458, 16);
    if (r28) goto label_0x04b6ec;

label_0x04b75c: ;
    r29 = DYMsg(r1, @selector(specialCareMemberIDs));
    r30 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r29);
    r31 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r32 = DYMsg(r1, @selector(customMessageGroups));
    r33 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x3d8, 16);
    if (!r33) goto label_0x04b848;

label_0x04b7ec: ;

label_0x04b7f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04b800;
    r34 = DYCallSDK(objc_enumerationMutation, r32);

label_0x04b800: ;
    r35 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x04b828;
    r37 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), v8[0], r35);
    if ((0 + 1) < r33) goto label_0x04b7f0;
    r38 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x3d8, 16);
    if (r38) goto label_0x04b7ec;
    r39 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r40 = DYMsg(r1, @selector(messageSectionOrder));
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x358, 16);
    if (!r41) goto label_0x04bd94;

label_0x04b8ac: ;

label_0x04b8b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04b8d0;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x04b8d0: ;
    r43 = DYMsg(v8[v10], @selector(isEqualToString:), @"special");
    if (!r43) goto label_0x04ba18;
    r44 = DYMsg(r1, @selector(specialCareEnabled));
    if (!r44) goto label_0x04ba6c;
    r45 = DYMsg(r30, @selector(count));
    if (!r45) goto label_0x04ba6c;
    r46 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r47 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d8, 16);
    if (!r47) goto label_0x04b9b0;

label_0x04b930: ;

label_0x04b934: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04b944;
    r48 = DYCallSDK(objc_enumerationMutation, r3);

label_0x04b944: ;
    r49 = DYMsg(v8[0], @selector(identifier));
    r50 = DYMsg(r49, @selector(length));
    if (!r50) goto label_0x04b990;
    r51 = DYMsg(v8[0], @selector(identifier));
    r52 = DYMsg(r30, @selector(containsObject:), r51);
    if (!r52) goto label_0x04b994;
    r53 = DYMsg(r46, @selector(addObject:), v8[0]);
    goto label_0x04b994;
    if ((0 + 1) < r47) goto label_0x04b934;
    r54 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d8, 16);
    if (r54) goto label_0x04b930;
    r55 = DYMsg(r1, @selector(messageSectionTitleForId:), @"special");
    r56 = DYMsg(self, @selector(makeBucket:sectionId:title:symbolName:items:), 1, @"special", r55, @"heart.fill", r46);
    r57 = DYMsg(r39, @selector(addObject:), r56);
    goto label_0x04ba60;
    r58 = DYMsg(r56, @selector(isEqualToString:), @"pinned");
    if (!r58) goto label_0x04ba80;
    r59 = DYMsg(r1, @selector(messageSectionTitleForId:), @"pinned");

label_0x04ba4c: ;
    r60 = DYMsg(v0, @selector(makeBucket:sectionId:title:symbolName:items:), v2, v3, v4, v5, v6);
    r61 = DYMsg(r39, @selector(addObject:), r60);

label_0x04ba6c: ;
    if ((v10 + 1) < r41) goto label_0x04b8b4;
    goto label_0x04bd80;

label_0x04ba80: ;
    r62 = DYMsg(r56, @selector(isEqualToString:), @"friends");
    if (!r62) goto label_0x04bae8;
    r63 = DYMsg(self, @selector(activeFilter));
    if (r63 == 2) goto label_0x04ba6c;
    r64 = DYMsg(self, @selector(activeFilter));
    if (r64 == 3) goto label_0x04ba6c;
    r65 = DYMsg(r1, @selector(messageSectionTitleForId:), @"friends");
    goto label_0x04ba4c;

label_0x04bae8: ;
    r66 = DYMsg(@"friends", @selector(isEqualToString:), @"groups");
    if (!r66) goto label_0x04bb44;
    r67 = DYMsg(self, @selector(activeFilter));
    if (r67 == 2) goto label_0x04ba6c;
    r68 = DYMsg(r1, @selector(messageSectionTitleForId:), @"groups");
    goto label_0x04ba4c;

label_0x04bb44: ;
    r69 = DYMsg(@"groups", @selector(isEqualToString:), @"system");
    if (!r69) goto label_0x04bba8;
    r70 = DYMsg(self, @selector(activeFilter));
    if (!r70) goto label_0x04bb6c;
    r71 = DYMsg(self, @selector(activeFilter));
    if (r71 != 1) goto label_0x04ba6c;

label_0x04bb6c: ;
    r72 = DYMsg(r1, @selector(messageSectionTitleForId:), @"system");
    goto label_0x04ba4c;

label_0x04bba8: ;
    r73 = DYMsg(@"system", @selector(hasPrefix:), @"custom_");
    if (!r73) goto label_0x04ba6c;
    r74 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"system");
    if (!r74) goto label_0x04ba64;
    r75 = DYMsg(r74, @selector(objectForKeyedSubscript:), @"members");
    r76 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, r75, r76, @"members");
    if (!(r77 & 1)) goto label_0x04bc20;
    r78 = DYMsg(r74, @selector(objectForKeyedSubscript:), @"members");
    r79 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r78);
    r80 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r81 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x258, 16);
    if (!r81) goto label_0x04bd04;

label_0x04bc78: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04bc88;
    r82 = DYCallSDK(objc_enumerationMutation, r3);

label_0x04bc88: ;
    r83 = DYMsg(v8[0], @selector(identifier));
    r84 = DYMsg(r83, @selector(length));
    if (!r84) goto label_0x04bcdc;
    r85 = DYMsg(v8[0], @selector(identifier));
    r86 = DYMsg(r79, @selector(containsObject:), r85);
    if (!r86) goto label_0x04bce0;
    r87 = DYMsg(r80, @selector(addObject:), v8[0]);
    goto label_0x04bce0;
    if ((0 + 1) < r81) goto label_0x04bc7c;
    r88 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x258, 16);
    if (r88) goto label_0x04bc78;
    r89 = DYMsg(r1, @selector(messageSectionTitleForId:), @"system");
    r90 = DYMsg(self, @selector(makeBucket:sectionId:title:symbolName:items:), 1, @"system", r89, @"folder.fill", r80);
    r91 = DYMsg(r39, @selector(addObject:), r90);
    goto label_0x04ba60;

label_0x04bd80: ;
    r92 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x358, 16);
    if (r92) goto label_0x04b8ac;
    r93 = DYMsg(self, @selector(setVisibleSections:), r39);
    goto label_0x04bec0;

label_0x04bdc8: ;
    r94 = DYMsg(r18, @selector(allItems));
    r95 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, (v29 - 0xe0), 16);
    if (!r95) goto label_0x04be5c;

label_0x04bdfc: ;

label_0x04be00: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x04be10;
    r96 = DYCallSDK(objc_enumerationMutation, r94);

label_0x04be10: ;
    r97 = DYMsg(r4, @selector(count));
    if (!r97) goto label_0x04be40;
    r98 = DYMsg(v8[0], @selector(identifier));
    r99 = DYMsg(r4, @selector(containsObject:), ((r98 == 0) ? DYVal(r78 ) : DYVal(r98)));
    if (!r99) goto label_0x04be44;
    r100 = DYMsg(r3, @selector(addObject:), v8[0]);
    if ((0 + 1) < r95) goto label_0x04be00;
    r101 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, (v29 - 0xe0), 16);
    if (r101) goto label_0x04bdfc;
    r102 = DYMsg(self, @selector(makeBucket:sectionId:title:symbolName:items:), 1, @"flat_all", @"", @"bubble.left.and.bubble.right", r3);
    r103 = DYMsg(r102, @selector(setExpanded:), 1);
    r104 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe8), 1);
    r105 = DYMsg(self, @selector(setVisibleSections:), r104);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x04bee8;
    return;

label_0x04bee8: ;

label_0x04b63c: ;
label_0x04b640: ;
label_0x04b670: ;
label_0x04b73c: ;
label_0x04b828: ;
label_0x04b848: ;
label_0x04b990: ;
label_0x04b994: ;
label_0x04b9b0: ;
label_0x04ba18: ;
label_0x04ba60: ;
label_0x04ba64: ;
label_0x04bc20: ;
label_0x04bc7c: ;
label_0x04bcdc: ;
label_0x04bce0: ;
label_0x04bd04: ;
label_0x04bd94: ;
label_0x04be40: ;
label_0x04be44: ;
label_0x04be5c: ;
label_0x04bec0: ;
    return;
}

// [0x04beec..0x04c060]
- (id)makeBucket:(NSInteger)makeBucket sectionId:(id)sectionId title:(id)title symbolName:(id)symbolName items:(id)items {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSSectionBucket"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setType:), makeBucket);
    r3 = DYMsg(r1, @selector(setSectionId:), ((sectionId == 0) ? DYVal(@"" ) : DYVal(sectionId)));
    r4 = DYMsg(r1, @selector(setTitle:), title);
    r5 = DYMsg(r1, @selector(setSymbolName:), symbolName);
    r6 = DYMsg(r1, @selector(setItems:), items);
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r1, @selector(sectionId));
    r9 = DYMsg(r7, @selector(isSectionExpandedForId:), r8);
    r10 = DYMsg(r1, @selector(setExpanded:), r9);
    r11 = DYMsg(items, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r11) goto label_0x04c018;

label_0x04bfb4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04bfc4;
    r12 = DYCallSDK(objc_enumerationMutation, items);
    r13 = DYMsg((*DYVal(v8))[0], @selector(unreadCount));
    if (r13 < 1) goto label_0x04bfe8;
    r14 = DYMsg((*DYVal(v8))[0], @selector(isMuted));
    if (!(r14 & 1)) goto label_0x04bff8;
    goto label_0x04c000;

label_0x04bfe8: ;
    r15 = DYMsg((*DYVal(v8))[0], @selector(hasUnreadDot));
    goto label_0x04c000;
    r16 = DYMsg((*DYVal(v8))[0], @selector(unreadCount));
    if ((0 + 1) < r11) goto label_0x04bfb8;
    r17 = DYMsg(items, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x04bfb4;
    goto label_0x04c020;

label_0x04c018: ;
    r18 = DYMsg(r1, @selector(setTotalUnreadCount:), 0);
    r19 = DYMsg(r1, @selector(setHasMutedUnreadDot:), 0);
    if (stack_chk_guard != v8) goto label_0x04c05c;
    return r1;

label_0x04c05c: ;

label_0x04bfb8: ;
label_0x04bfc4: ;
label_0x04bff8: ;
label_0x04c000: ;
label_0x04c020: ;
    return (id)DYVal();
}

// [0x04c060..0x04c868]
- (BOOL)loadCachedSnapshotIfEmpty {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117;
    DYVal local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v8;
    r1 = DYMsg(self, @selector(allItems));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x04c09c;
    goto label_0x04c844;

label_0x04c09c: ;
    r3 = DYMsg(self, @selector(didAttemptSnapshotRestore));
    if (!(r3 & 1)) goto label_0x04c0b0;
    goto label_0x04c844;
    r4 = DYMsg(self, @selector(setDidAttemptSnapshotRestore:), 1);
    r5 = hook_or_fn_0x04d058(r4, 1);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x04c0f8;
    r7 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r5);
    r8 = DYMsg(r7, @selector(length));
    if (r8 >= 4) goto label_0x04c100;
    goto label_0x04c83c;

label_0x04c0f8: ;
    goto label_0x04c840;

label_0x04c100: ;
    r9 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r7, 0, 0);
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, r7, 0);
    if (!(r11 & 1)) goto label_0x04c17c;
    r12 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"uid");
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"uid", 0);
    if (!(r14 & 1)) goto label_0x04c184;
    r15 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x04c18c;

label_0x04c17c: ;
    goto label_0x04c838;

label_0x04c184: ;
    r16 = hook_or_fn_0x04d0a4(0);
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x04c1b8;
    r18 = DYMsg(@"", @selector(length));
    if (!r18) goto label_0x04c1b8;
    r19 = DYMsg(r16, @selector(isEqualToString:), @"");
    if (!r19) goto label_0x04c85c;
    r20 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"items");
    r21 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, @"items");
    if (!(r22 & 1)) goto label_0x04c1f8;
    r23 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"items");
    goto label_0x04c1fc;

label_0x04c1f8: ;
    r24 = DYMsg(0, @selector(count));
    if (!r24) goto label_0x04c824;
    r25 = DYMsg(0, @selector(count));
    r26 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r25);
    r27 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (!r27) goto label_0x04c6cc;

label_0x04c268: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04c27c;
    r28 = DYCallSDK(objc_enumerationMutation, 0);

label_0x04c27c: ;
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x04c6b4;
    r31 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r32 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, @"id");
    if (!(r34 & 1)) goto label_0x04c2e0;
    r35 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");

label_0x04c2e0: ;
    r36 = DYMsg(r31, @selector(setIdentifier:), v2);
    if (!(r34 & 1)) goto label_0x04c2f0;
    r37 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"t");
    r38 = DYMsg(objc_getClass("NSString"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r37, r38, @"t");
    if (!(r39 & 1)) goto label_0x04c33c;
    r40 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"t");

label_0x04c33c: ;
    r41 = DYMsg(r31, @selector(setTitle:), v2);
    if (!(r39 & 1)) goto label_0x04c34c;
    r42 = DYMsg(r31, @selector(title));
    r43 = DYMsg(r42, @selector(length));
    if (!r43) goto label_0x04c6a8;
    r44 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"s");
    r45 = DYMsg(objc_getClass("NSString"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45, @"s");
    if (!(r46 & 1)) goto label_0x04c3b4;
    r47 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"s");

label_0x04c3b4: ;
    r48 = DYMsg(r31, @selector(setSubtitle:), v2);
    if (!(r46 & 1)) goto label_0x04c3c4;
    r49 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"tm");
    r50 = DYMsg(objc_getClass("NSString"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, r49, r50, @"tm");
    if (!(r51 & 1)) goto label_0x04c410;
    r52 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"tm");

label_0x04c410: ;
    r53 = DYMsg(r31, @selector(setTimeText:), v2);
    if (!(r51 & 1)) goto label_0x04c420;
    r54 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"av");
    r55 = DYMsg(objc_getClass("NSString"), @selector(class));
    r56 = DYCallSDK(objc_opt_isKindOfClass, r54, r55, @"av");
    if (!(r56 & 1)) goto label_0x04c464;
    r57 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"av");
    goto label_0x04c468;

label_0x04c464: ;

label_0x04c468: ;
    r58 = DYMsg(0, @selector(length));
    r59 = DYMsg(r31, @selector(setAvatarURL:), ((r58 == 0) ? DYVal(0 ) : DYVal(0)));
    r60 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"pin");
    r61 = DYMsg(r60, @selector(boolValue));
    r62 = DYMsg(r31, @selector(setIsPinned:), r61);
    r63 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"mut");
    r64 = DYMsg(r63, @selector(boolValue));
    r65 = DYMsg(r31, @selector(setIsMuted:), r64);
    r66 = DYMsg(r31, @selector(setUnreadCount:), 0);
    r67 = DYMsg(r31, @selector(setHasUnreadDot:), 0);
    r68 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"cat");
    r69 = DYMsg(r68, @selector(integerValue));
    r70 = DYMsg(r31, @selector(setCategory:), ((r69 < 3) ? DYVal(r69 ) : DYVal(0)));
    r71 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sd");
    r72 = DYMsg(r71, @selector(integerValue));
    r73 = DYMsg(r31, @selector(setStreakDays:), r72);
    r74 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"st");
    r75 = DYMsg(objc_getClass("NSString"), @selector(class));
    r76 = DYCallSDK(objc_opt_isKindOfClass, r74, r75, @"st");
    if (!(r76 & 1)) goto label_0x04c580;
    r77 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"st");
    r78 = DYMsg(r77, @selector(length));
    r79 = DYMsg(r31, @selector(setStreakText:), ((r78 == 0) ? DYVal(0 ) : DYVal(r77)));
    r80 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"su");
    r81 = DYMsg(objc_getClass("NSString"), @selector(class));
    r82 = DYCallSDK(objc_opt_isKindOfClass, r80, r81, @"su");
    if (!(r82 & 1)) goto label_0x04c5dc;
    r83 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"su");
    r84 = DYMsg(r83, @selector(length));
    r85 = DYMsg(r31, @selector(setStreakIconURL:), ((r84 == 0) ? DYVal(0 ) : DYVal(r83)));
    r86 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sl");
    r87 = DYMsg(objc_getClass("NSString"), @selector(class));
    r88 = DYCallSDK(objc_opt_isKindOfClass, r86, r87, @"sl");
    if (!(r88 & 1)) goto label_0x04c640;
    r89 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sl");
    r90 = DYMsg(r89, @selector(length));
    r91 = DYMsg(r31, @selector(setStreakLevel:), ((r90 == 0) ? DYVal(0 ) : DYVal(r89)));
    r92 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sdim");
    r93 = DYMsg(r92, @selector(boolValue));
    r94 = DYMsg(r31, @selector(setStreakDimmed:), r93);
    r95 = DYMsg(r26, @selector(addObject:), r31);
    if ((0 + 1) < r27) goto label_0x04c270;
    r96 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (r96) goto label_0x04c268;
    r97 = DYMsg(r26, @selector(count));
    if (!r97) goto label_0x04c810;
    r98 = DYMsg(r96, @selector(updateWithChatItems:), r26);
    r99 = DYMsg(r96, @selector(skylightItems));
    r100 = DYMsg(r99, @selector(count));
    if (r100) goto label_0x04c810;
    r101 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r102 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (!r102) goto label_0x04c7f0;

label_0x04c73c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x04c74c;
    r103 = DYCallSDK(objc_enumerationMutation, r26);

label_0x04c74c: ;
    r104 = DYMsg(r101, @selector(count));
    if (r104 > 7) goto label_0x04c7f0;
    r105 = DYMsg(v8[0], @selector(category));
    if (r105 == 2) goto label_0x04c7d8;
    r106 = DYMsg(DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(alloc)), @selector(init));
    r107 = DYMsg(v8[0], @selector(identifier));
    r108 = DYMsg(r106, @selector(setIdentifier:), r107);
    r109 = DYMsg(v8[0], @selector(title));
    r110 = DYMsg(r106, @selector(setDisplayName:), r109);
    r111 = DYMsg(v8[0], @selector(avatarURL));
    r112 = DYMsg(r106, @selector(setAvatarURL:), r111);
    r113 = DYMsg(r106, @selector(setNativeModel:), v8[0]);
    r114 = DYMsg(r101, @selector(addObject:), r106);
    if ((0 + 1) < r102) goto label_0x04c740;
    r115 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (r115) goto label_0x04c73c;

label_0x04c7f0: ;
    r116 = DYMsg(r101, @selector(count));
    if (!r116) goto label_0x04c808;
    r117 = DYMsg(r96, @selector(updateWithSkylightItems:), r101);
    goto label_0x04c828;

label_0x04c824: ;
    if (stack_chk_guard != v8) goto label_0x04c864;
    return 0;

label_0x04c85c: ;
    goto label_0x04c82c;

label_0x04c864: ;

label_0x04c0b0: ;
label_0x04c18c: ;
label_0x04c1b8: ;
label_0x04c1fc: ;
label_0x04c270: ;
label_0x04c2f0: ;
label_0x04c34c: ;
label_0x04c3c4: ;
label_0x04c420: ;
label_0x04c580: ;
label_0x04c5dc: ;
label_0x04c640: ;
label_0x04c6a8: ;
label_0x04c6b4: ;
label_0x04c6cc: ;
label_0x04c740: ;
label_0x04c7d8: ;
label_0x04c808: ;
label_0x04c810: ;
label_0x04c828: ;
label_0x04c82c: ;
label_0x04c838: ;
label_0x04c83c: ;
label_0x04c840: ;
label_0x04c844: ;
    return (BOOL)DYVal();
}

// [0x04c868..0x04cd60]
- (void)saveSnapshotCacheFromItems:(id)saveSnapshotCacheFromItems {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x28, local_0x68;
    r1 = hook_or_fn_0x04d058(saveSnapshotCacheFromItems, saveSnapshotCacheFromItems);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x04cd50;
    r3 = hook_or_fn_0x04d0a4(r2, saveSnapshotCacheFromItems);
    r4 = DYMsg(saveSnapshotCacheFromItems, @selector(count));
    if (!r4) goto label_0x04cd00;
    r5 = DYMsg(saveSnapshotCacheFromItems, @selector(count));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), ((r5 < 0x5dc) ? DYVal(r5 ) : DYVal(0x5dc)));
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithCapacity:), ((r5 < 0x5dc) ? DYVal(r5 ) : DYVal(0x5dc)));

label_0x04c904: ;
    if (((r5 < 0x5dc) ? DYVal(r5 ) : DYVal(0x5dc)) == 0) goto label_0x04cc60;
    r8 = DYMsg(saveSnapshotCacheFromItems, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(r8, @selector(title));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x04cc54;
    r11 = DYMsg(r8, @selector(identifier));
    r12 = DYMsg(((r11 == 0) ? DYVal(@"" ) : DYVal(r11)), @selector(length));
    if (!r12) goto label_0x04c968;
    r13 = DYMsg(r7, @selector(addObject:), ((r11 == 0) ? DYVal(@"" ) : DYVal(r11)));

label_0x04c968: ;
    r14 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithCapacity:), 14);
    r15 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), ((r11 == 0) ? DYVal(@"" ) : DYVal(r11)), @"id");
    r16 = DYMsg(r8, @selector(title));
    r17 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), ((r16 == 0) ? DYVal(@"" ) : DYVal(r16)), @"t");
    r18 = DYMsg(r8, @selector(subtitle));
    r19 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), ((r18 == 0) ? DYVal(@"" ) : DYVal(r18)), @"s");
    r20 = DYMsg(r8, @selector(timeText));
    r21 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), ((r20 == 0) ? DYVal(@"" ) : DYVal(r20)), @"tm");
    r22 = DYMsg(r8, @selector(avatarURL));
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x04ca54;
    r24 = DYMsg(r8, @selector(avatarURL));
    r25 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r24, @"av");

label_0x04ca54: ;
    r26 = DYMsg(r8, @selector(isPinned));
    if (!r26) goto label_0x04ca74;
    r27 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"pin");

label_0x04ca74: ;
    r28 = DYMsg(r8, @selector(isMuted));
    if (!r28) goto label_0x04ca94;
    r29 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"mut");

label_0x04ca94: ;
    r30 = DYMsg(r8, @selector(unreadCount));
    if (r30 < 1) goto label_0x04cad4;
    r31 = DYMsg(r8, @selector(unreadCount));
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r31);
    r33 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r32, @"unr");

label_0x04cad4: ;
    r34 = DYMsg(r8, @selector(hasUnreadDot));
    if (!r34) goto label_0x04caf4;
    r35 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"dot");

label_0x04caf4: ;
    r36 = DYMsg(r8, @selector(category));
    r37 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r36);
    r38 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r37, @"cat");
    r39 = DYMsg(r8, @selector(streakDays));
    if (r39 < 1) goto label_0x04cb64;
    r40 = DYMsg(r8, @selector(streakDays));
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r40);
    r42 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r41, @"sd");

label_0x04cb64: ;
    r43 = DYMsg(r8, @selector(streakText));
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x04cba4;
    r45 = DYMsg(r8, @selector(streakText));
    r46 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r45, @"st");

label_0x04cba4: ;
    r47 = DYMsg(r8, @selector(streakIconURL));
    r48 = DYMsg(r47, @selector(length));
    if (!r48) goto label_0x04cbe4;
    r49 = DYMsg(r8, @selector(streakIconURL));
    r50 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r49, @"su");

label_0x04cbe4: ;
    r51 = DYMsg(r8, @selector(streakLevel));
    r52 = DYMsg(r51, @selector(length));
    if (!r52) goto label_0x04cc24;
    r53 = DYMsg(r8, @selector(streakLevel));
    r54 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r53, @"sl");

label_0x04cc24: ;
    r55 = DYMsg(r8, @selector(streakDimmed));
    if (!r55) goto label_0x04cc44;
    r56 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"sdim");

label_0x04cc44: ;
    r57 = DYMsg(r6, @selector(addObject:), r14);
    goto label_0x04c904;

label_0x04cc60: ;
    r58 = DYMsg((0 + 1), @selector(copy));
    r59 = DYMsg(r7, @selector(copy));
    r60 = hook_or_fn_0x04d148(r59);
    r61 = DYCallSDK(dispatch_async, r60, &local_0x28);
    goto label_0x04cd48;

label_0x04cd00: ;
    r62 = hook_or_fn_0x04d148();
    r63 = DYCallSDK(dispatch_async, r62, &local_0x68);
    return;

label_0x04cc54: ;
label_0x04cd48: ;
label_0x04cd50: ;
    return;
}

// [0x04cd60..0x04d000]
- (void)loadDemoPreviewDataIfEmpty {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x28;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(allItems));
    r2 = DYMsg(r1, @selector(count));
    if (r2) goto label_0x04cfec;
    r3 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r4 = DYMsg(r3, @selector(setIdentifier:), @"demo_pin_1");
    r5 = DYMsg(r3, @selector(setTitle:), @"恰逢");
    r6 = DYMsg(r3, @selector(setSubtitle:), @"哈哈");
    r7 = DYMsg(r3, @selector(setTimeText:), @"23:25");
    r8 = DYMsg(r3, @selector(setIsPinned:), 1);
    r9 = DYMsg(r3, @selector(setCategory:), 0);
    r10 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r11 = DYMsg(r10, @selector(setIdentifier:), @"demo_friend_1");
    r12 = DYMsg(r10, @selector(setTitle:), @"林夕");
    r13 = DYMsg(r10, @selector(setSubtitle:), @"[分享了一段视频]");
    r14 = DYMsg(r10, @selector(setTimeText:), @"22:18");
    r15 = DYMsg(r10, @selector(setUnreadCount:), 2);
    r16 = DYMsg(r10, @selector(setCategory:), 0);
    r17 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r18 = DYMsg(r17, @selector(setIdentifier:), @"demo_group_1");
    r19 = DYMsg(r17, @selector(setTitle:), @"周末摄影小分队");
    r20 = DYMsg(r17, @selector(setSubtitle:), @"小鱼：明天下午三点见");
    r21 = DYMsg(r17, @selector(setTimeText:), @"21:05");
    r22 = DYMsg(r17, @selector(setUnreadCount:), 5);
    r23 = DYMsg(r17, @selector(setCategory:), 1);
    r24 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r25 = DYMsg(r24, @selector(setIdentifier:), @"demo_sys_1");
    r26 = DYMsg(r24, @selector(setTitle:), @"互动消息");
    r27 = DYMsg(r24, @selector(setSubtitle:), @"有人赞了你的作品");
    r28 = DYMsg(r24, @selector(setTimeText:), @"昨天");
    r29 = DYMsg(r24, @selector(setUnreadCount:), 1);
    r30 = DYMsg(r24, @selector(setCategory:), 2);
    r31 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r32 = DYMsg(self, @selector(updateWithChatItems:), r31);
    r33 = DYMsg(self, @selector(skylightItems));
    r34 = DYMsg(r33, @selector(count));
    if (r34) goto label_0x04cfdc;
    r35 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r36 = DYMsg(@[@"恰逢", @"晚风", @"星辰", @"小满", @"清欢", @"拾光"], @selector(count));
    if (r34 >= r36) goto label_0x04cfc8;
    r37 = DYMsg(DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(alloc)), @selector(init));
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"demo_sky_%lu");
    r39 = DYMsg(r37, @selector(setIdentifier:), r38);
    r40 = DYMsg(@[@"恰逢", @"晚风", @"星辰", @"小满", @"清欢", @"拾光"], @selector(objectAtIndexedSubscript:), r34);
    r41 = DYMsg(r37, @selector(setDisplayName:), r40);
    r42 = DYMsg(r37, @selector(setIsOnline:), (r34 == r36));
    r43 = DYMsg(r35, @selector(addObject:), r37);
    goto label_0x04cf50;

label_0x04cfc8: ;
    r44 = DYMsg(self, @selector(updateWithSkylightItems:), r35);
    if (stack_chk_guard != stack_chk_guard) goto label_0x04cffc;
    return;

label_0x04cffc: ;

label_0x04cf50: ;
label_0x04cfdc: ;
label_0x04cfec: ;
    return;
}

// [0x04d000..0x04d004]
- (NSInteger)activeFilter {
    return self->_activeFilter;
}

// [0x04d004..0x04d008]
- (id)customGroupSidFilter {
    return self->_customGroupSidFilter;
}

// [0x04d008..0x04d00c]
- (id)allItems {
    return self->_allItems;
}

// [0x04d00c..0x04d010]
- (void)setAllItems:(id)allItems {
    self->_allItems = allItems;
    return;
}

// [0x04d010..0x04d014]
- (id)skylightItems {
    return self->_skylightItems;
}

// [0x04d014..0x04d018]
- (void)setSkylightItems:(id)skylightItems {
    self->_skylightItems = skylightItems;
    return;
}

// [0x04d018..0x04d01c]
- (id)dailySkylightItems {
    return self->_dailySkylightItems;
}

// [0x04d01c..0x04d020]
- (void)setDailySkylightItems:(id)dailySkylightItems {
    self->_dailySkylightItems = dailySkylightItems;
    return;
}

// [0x04d020..0x04d024]
- (id)visibleSections {
    return self->_visibleSections;
}

// [0x04d024..0x04d028]
- (void)setVisibleSections:(id)visibleSections {
    self->_visibleSections = visibleSections;
    return;
}

// [0x04d028..0x04d02c]
- (BOOL)didAttemptSnapshotRestore {
    return self->_didAttemptSnapshotRestore;
}

// [0x04d02c..0x04d030]
- (void)setDidAttemptSnapshotRestore:(BOOL)didAttemptSnapshotRestore {
    self->_didAttemptSnapshotRestore = didAttemptSnapshotRestore;
    return;
}


// [0x04d5b4..0x04d5e0]
+ (id)latestKnownChatItems {
    return ((g_data_0x88b928 == 0) ? DYVal(NSArray0__struct ) : DYVal(g_data_0x88b928));
}

@end
