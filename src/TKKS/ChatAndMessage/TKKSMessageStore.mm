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
    r1 = DY_SDK_CALL(dispatch_once, 0x88cf40, __global_block_0x04d504);
    goto label_0x04d074;
    return (DYVal)DYVal();
}

// [0x04d0a4..0x04d148] // Refs: AWEUserService, TKKSRuntime
DYVal hook_or_fn_0x04d0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSRuntime safeObjectFrom:NSClassFromString(@"AWEUserService") selectors:@[@"sharedService"]];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"currentLoginUser"]];
    r3 = [TKKSRuntime safeStringFrom:r2 selectors:@[@"userID", @"uid"]];
    return ((r3 == 0) ? @"" : r3);
}

// [0x04d148..0x04d194]
DYVal hook_or_fn_0x04d148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88cf50 != -1) goto label_0x04d17c;

label_0x04d164: ;
    return g_data_0x88cf48;

label_0x04d17c: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88cf50, __global_block_0x04d4d8);
    goto label_0x04d164;
    return (DYVal)DYVal();
}

// [0x04d194..0x04d1c8] // Refs: NSFileManager
DYVal hook_or_fn_0x04d194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSFileManager defaultManager];
    r2 = [(id)r1 removeItemAtPath:arg0[0x20] error:0];
    return r1;
}

// [0x04d1c8..0x04d4b4] // Refs: NSArray, NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x04d1c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x20, local_0x60, local_0x70, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] mutableCopy];
    r2 = [(id)r1 count];
    if (r2 hi 0x4f) goto label_0x04d438;
    r3 = [NSData dataWithContentsOfFile:arg0[0x28]];
    r4 = [(id)r3 length];
    if (r4 < 5) goto label_0x04d434;
    r5 = [NSJSONSerialization JSONObjectWithData:r3 options:0 error:0];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, r3, 0);
    if (!(r7 & 1)) goto label_0x04d430;
    r8 = [(id)r5 objectForKeyedSubscript:@"uid"];
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"uid", 0);
    if (!(r10 & 1)) goto label_0x04d28c;
    r11 = [(id)r5 objectForKeyedSubscript:@"uid"];
    goto label_0x04d294;

label_0x04d28c: ;
    r12 = [(id)r5 objectForKeyedSubscript:@"items"];
    r13 = [NSArray class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"items");
    if (!(r14 & 1)) goto label_0x04d2d8;
    r15 = [(id)r5 objectForKeyedSubscript:@"items"];
    goto label_0x04d2dc;

label_0x04d2d8: ;
    r16 = [arg0[0x30] length];
    if (!r16) goto label_0x04d300;
    r17 = [@"" length];
    if (!r17) goto label_0x04d300;
    r18 = [arg0[0x30] isEqualToString:@""];
    if (!r18) goto label_0x04d424;
    r19 = [0 count];
    r20 = [(id)r1 count];
    if (r19 ls r20) goto label_0x04d424;
    r21 = [0 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (!r21) goto label_0x04d418;

label_0x04d334: ;
    if ((*v8) == (*v8)) goto label_0x04d344;
    r22 = DY_SDK_CALL(objc_enumerationMutation, 0);
    r23 = [(id)r1 count];
    if (r23 hi 0x5db) goto label_0x04d418;
    r24 = [NSDictionary class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r24);
    if (!(r25 & 1)) goto label_0x04d400;
    r26 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r27 = [NSString class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, r26, r27, @"id");
    if (!(r28 & 1)) goto label_0x04d3b4;
    r29 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r30 = [(id)r29 length];
    if (!r30) goto label_0x04d3cc;
    r31 = [arg0[0x38] containsObject:r29];
    if ((r31 & 1)) goto label_0x04d3f8;
    r32 = [(*v8)[0] mutableCopy];
    r33 = [(id)r32 removeObjectForKey:@"unr"];
    r34 = [(id)r32 removeObjectForKey:@"dot"];
    r35 = [(id)r1 addObject:r32];
    if ((0 + 1) < r21) goto label_0x04d338;
    r36 = [0 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (r36) goto label_0x04d334;

label_0x04d438: ;
    r37 = [NSDictionary dictionaryWithObjects:&local_0x70 forKeys:&local_0x60 count:2];
    r38 = [NSJSONSerialization dataWithJSONObject:r37 options:0 error:0];
    r39 = [(id)r38 length];
    if (!r39) goto label_0x04d494;
    r40 = [(id)r38 writeToFile:arg0[0x28] atomically:1];
    if ((*stack_chk_guard) != @"uid") goto label_0x04d4b0;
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
    r1 = DY_SDK_CALL(dispatch_queue_create, "com.tukikingskin.chat.snapshot.io", 0, arg2, arg3);
    g_data_0x88cf48 = r1;
    return g_data_0x88cf48;
}

// [0x04d504..0x04d5b4] // GlobalBlock struct @ 0x73a0f8 | Refs: NSFileManager
DYVal __global_block_invoke_0x04d504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x04d5a8;
    r4 = [(id)r2 stringByAppendingPathComponent:@"TukiKingskin"];
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r5 createDirectoryAtPath:r4 withIntermediateDirectories:1 attributes:0 error:0];
    r7 = [(id)r4 stringByAppendingPathComponent:@"chat_snapshot_v1.json"];
    g_data_0x88cf38 = r7;

label_0x04d5a8: ;
    return r2;
}

#pragma mark - @implementation TKKSMessageStore

@implementation TKKSMessageStore

// [0x04b2d4..0x04b330]
- (id)init {
    DYVal r1;
    r1 = [super init];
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
    r1 = [self[0x18] isEqualToSet:customGroupSidFilter];
    if ((r1 & 1)) goto label_0x04b380;
    r2 = customGroupSidFilter.copy;
    *(self + 0x18) = r2;
    r3 = [self rebuildSections];

label_0x04b380: ;
    return;
}

// [0x04b38c..0x04b404]
- (void)updateWithChatItems:(id)chatItems {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setAllItems:((chatItems == 0) ? NSArray0__struct : chatItems)];
    r2 = [self allItems];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x04b3f0;
    r4 = [self allItems];
    r5 = [(id)r4 copy];
    g_data_0x88b928 = r5;

label_0x04b3f0: ;
    [self rebuildSections];
    return;
}

// [0x04b404..0x04b41c]
- (void)updateWithSkylightItems:(id)skylightItems {
    [self setSkylightItems:((skylightItems == 0) ? NSArray0__struct : skylightItems)];
    return;
}

// [0x04b41c..0x04b434]
- (void)updateWithDailySkylightItems:(id)dailySkylightItems {
    [self setDailySkylightItems:((dailySkylightItems == 0) ? NSArray0__struct : dailySkylightItems)];
    return;
}

// [0x04b434..0x04b4a8]
- (void)toggleSection:(NSInteger)toggleSection {
    DYVal r1, r2, r3, r4;
    DYVal v3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 isSectionExpanded:toggleSection];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 setSection:toggleSection expanded:v3];
    [self rebuildSections];
    return;
}

// [0x04b4a8..0x04b504]
- (void)toggleSectionById:(id)toggleSectionById {
    DYVal r1, r2, r3, r4, r5;
    r1 = toggleSectionById.length;
    if (!r1) goto label_0x04b4f8;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 isSectionExpandedForId:toggleSectionById];
    r4 = [(id)r2 setSectionExpanded:toggleSectionById forId:toggleSectionById];
    r5 = [self rebuildSections];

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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 messageGroupingEnabled];
    r3 = [NSMutableArray array];
    r4 = [self customGroupSidFilter];
    if (!(r2 & 1)) goto label_0x04bdc8;
    r5 = [self allItems];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x4d8 count:16];
    if (!r6) goto label_0x04b670;

label_0x04b5b8: ;

label_0x04b5bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x04b5cc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x04b5cc: ;
    r8 = [(id)r4 count];
    if (!r8) goto label_0x04b5fc;
    r9 = [v8[0] identifier];
    r10 = [(id)r4 containsObject:((r9 == 0) ? @"" : r9)];
    if (!r10) goto label_0x04b640;

label_0x04b5fc: ;
    r11 = [self activeFilter];
    if (r11 hi 3) goto label_0x04b640;
    ((0x4b61c + (0x5c2184[r11] << 2)))(r11);
    return;
    r12 = [v8[0] unreadCount];
    if (r12 > 0) goto label_0x04b63c;
    r13 = [v8[0] hasUnreadDot];
    if ((r13 & 1)) goto label_0x04b63c;
    goto label_0x04b640;
    r14 = [v8[0] isPinned];
    if (!(r14 & 1)) goto label_0x04b640;
    r15 = [(id)r3 addObject:v8[0]];
    if ((0 + 1) < r6) goto label_0x04b5bc;
    goto label_0x04b65c;
    r16 = [v8[0] category];
    if (r16 == 1) goto label_0x04b63c;
    goto label_0x04b640;

label_0x04b65c: ;
    r17 = [(id)r5 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x4d8 count:16];
    if (r17) goto label_0x04b5b8;
    r18 = [NSMutableArray array];
    r19 = [NSMutableArray array];
    r20 = [NSMutableArray array];
    r21 = [NSMutableArray array];
    r22 = [(id)r3 countByEnumeratingWithState:&local_0x190 objects:&local_0x458 count:16];
    if (!r22) goto label_0x04b75c;

label_0x04b6ec: ;

label_0x04b6f0: ;
    if ((*v8) == (*v8)) goto label_0x04b700;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x04b700: ;
    r24 = [v8[0] isPinned];
    if ((r24 & 1)) goto label_0x04b73c;
    r25 = [v8[0] category];
    if (r25 == 1) goto label_0x04b73c;
    r26 = [v8[0] category];
    r27 = [((r26 == 2) ? r21 : r19) addObject:v8[0]];
    if ((0 + 1) < r22) goto label_0x04b6f0;
    r28 = [(id)r3 countByEnumeratingWithState:&local_0x190 objects:&local_0x458 count:16];
    if (r28) goto label_0x04b6ec;

label_0x04b75c: ;
    r29 = [(id)r1 specialCareMemberIDs];
    r30 = [NSSet setWithArray:r29];
    r31 = [NSMutableDictionary dictionary];
    r32 = [(id)r1 customMessageGroups];
    r33 = [(id)r32 countByEnumeratingWithState:&local_0x150 objects:&local_0x3d8 count:16];
    if (!r33) goto label_0x04b848;

label_0x04b7ec: ;

label_0x04b7f0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x04b800;
    r34 = DY_SDK_CALL(objc_enumerationMutation, r32);

label_0x04b800: ;
    r35 = [v8[0] objectForKeyedSubscript:@"id"];
    r36 = [(id)r35 length];
    if (!r36) goto label_0x04b828;
    r37 = [(id)r31 setObject:v8[0] forKeyedSubscript:r35];
    if ((0 + 1) < r33) goto label_0x04b7f0;
    r38 = [(id)r32 countByEnumeratingWithState:&local_0x150 objects:&local_0x3d8 count:16];
    if (r38) goto label_0x04b7ec;
    r39 = [NSMutableArray array];
    r40 = [(id)r1 messageSectionOrder];
    r41 = [(id)r40 countByEnumeratingWithState:&local_0x110 objects:&local_0x358 count:16];
    if (!r41) goto label_0x04bd94;

label_0x04b8ac: ;

label_0x04b8b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x04b8d0;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x04b8d0: ;
    r43 = [v8[v10] isEqualToString:@"special"];
    if (!r43) goto label_0x04ba18;
    r44 = [(id)r1 specialCareEnabled];
    if (!r44) goto label_0x04ba6c;
    r45 = [(id)r30 count];
    if (!r45) goto label_0x04ba6c;
    r46 = [NSMutableArray array];
    r47 = [(id)r3 countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d8 count:16];
    if (!r47) goto label_0x04b9b0;

label_0x04b930: ;

label_0x04b934: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x04b944;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x04b944: ;
    r49 = [v8[0] identifier];
    r50 = [(id)r49 length];
    if (!r50) goto label_0x04b990;
    r51 = [v8[0] identifier];
    r52 = [(id)r30 containsObject:r51];
    if (!r52) goto label_0x04b994;
    r53 = [(id)r46 addObject:v8[0]];
    goto label_0x04b994;
    if ((0 + 1) < r47) goto label_0x04b934;
    r54 = [(id)r3 countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d8 count:16];
    if (r54) goto label_0x04b930;
    r55 = [(id)r1 messageSectionTitleForId:@"special"];
    r56 = [self makeBucket:1 sectionId:@"special" title:r55 symbolName:@"heart.fill" items:r46];
    r57 = [(id)r39 addObject:r56];
    goto label_0x04ba60;
    r58 = [(id)r56 isEqualToString:@"pinned"];
    if (!r58) goto label_0x04ba80;
    r59 = [(id)r1 messageSectionTitleForId:@"pinned"];

label_0x04ba4c: ;
    r60 = [(id)v0 makeBucket:v2 sectionId:v3 title:v4 symbolName:v5 items:v6];
    r61 = [(id)r39 addObject:r60];

label_0x04ba6c: ;
    if ((v10 + 1) < r41) goto label_0x04b8b4;
    goto label_0x04bd80;

label_0x04ba80: ;
    r62 = [(id)r56 isEqualToString:@"friends"];
    if (!r62) goto label_0x04bae8;
    r63 = [self activeFilter];
    if (r63 == 2) goto label_0x04ba6c;
    r64 = [self activeFilter];
    if (r64 == 3) goto label_0x04ba6c;
    r65 = [(id)r1 messageSectionTitleForId:@"friends"];
    goto label_0x04ba4c;

label_0x04bae8: ;
    r66 = [@"friends" isEqualToString:@"groups"];
    if (!r66) goto label_0x04bb44;
    r67 = [self activeFilter];
    if (r67 == 2) goto label_0x04ba6c;
    r68 = [(id)r1 messageSectionTitleForId:@"groups"];
    goto label_0x04ba4c;

label_0x04bb44: ;
    r69 = [@"groups" isEqualToString:@"system"];
    if (!r69) goto label_0x04bba8;
    r70 = [self activeFilter];
    if (!r70) goto label_0x04bb6c;
    r71 = [self activeFilter];
    if (r71 != 1) goto label_0x04ba6c;

label_0x04bb6c: ;
    r72 = [(id)r1 messageSectionTitleForId:@"system"];
    goto label_0x04ba4c;

label_0x04bba8: ;
    r73 = [@"system" hasPrefix:@"custom_"];
    if (!r73) goto label_0x04ba6c;
    r74 = [(id)r31 objectForKeyedSubscript:@"system"];
    if (!r74) goto label_0x04ba64;
    r75 = [(id)r74 objectForKeyedSubscript:@"members"];
    r76 = [NSArray class];
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, r75, r76, @"members");
    if (!(r77 & 1)) goto label_0x04bc20;
    r78 = [(id)r74 objectForKeyedSubscript:@"members"];
    r79 = [NSSet setWithArray:r78];
    r80 = [NSMutableArray array];
    r81 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:&local_0x258 count:16];
    if (!r81) goto label_0x04bd04;

label_0x04bc78: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x04bc88;
    r82 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x04bc88: ;
    r83 = [v8[0] identifier];
    r84 = [(id)r83 length];
    if (!r84) goto label_0x04bcdc;
    r85 = [v8[0] identifier];
    r86 = [(id)r79 containsObject:r85];
    if (!r86) goto label_0x04bce0;
    r87 = [(id)r80 addObject:v8[0]];
    goto label_0x04bce0;
    if ((0 + 1) < r81) goto label_0x04bc7c;
    r88 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:&local_0x258 count:16];
    if (r88) goto label_0x04bc78;
    r89 = [(id)r1 messageSectionTitleForId:@"system"];
    r90 = [self makeBucket:1 sectionId:@"system" title:r89 symbolName:@"folder.fill" items:r80];
    r91 = [(id)r39 addObject:r90];
    goto label_0x04ba60;

label_0x04bd80: ;
    r92 = [(id)r40 countByEnumeratingWithState:&local_0x110 objects:&local_0x358 count:16];
    if (r92) goto label_0x04b8ac;
    r93 = [self setVisibleSections:r39];
    goto label_0x04bec0;

label_0x04bdc8: ;
    r94 = [(id)r18 allItems];
    r95 = [(id)r94 countByEnumeratingWithState:&local_0x210 objects:(v29 - 0xe0) count:16];
    if (!r95) goto label_0x04be5c;

label_0x04bdfc: ;

label_0x04be00: ;
    if ((*v8) == (*v8)) goto label_0x04be10;
    r96 = DY_SDK_CALL(objc_enumerationMutation, r94);

label_0x04be10: ;
    r97 = [(id)r4 count];
    if (!r97) goto label_0x04be40;
    r98 = [v8[0] identifier];
    r99 = [(id)r4 containsObject:((r98 == 0) ? r78 : r98)];
    if (!r99) goto label_0x04be44;
    r100 = [(id)r3 addObject:v8[0]];
    if ((0 + 1) < r95) goto label_0x04be00;
    r101 = [(id)r94 countByEnumeratingWithState:&local_0x210 objects:(v29 - 0xe0) count:16];
    if (r101) goto label_0x04bdfc;
    r102 = [self makeBucket:1 sectionId:@"flat_all" title:@"" symbolName:@"bubble.left.and.bubble.right" items:r3];
    r103 = [(id)r102 setExpanded:1];
    r104 = [NSArray arrayWithObjects:(v29 - 0xe8) count:1];
    r105 = [self setVisibleSections:r104];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x04bee8;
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
    r1 = [[TKKSSectionBucket alloc] init];
    r2 = [(id)r1 setType:makeBucket];
    r3 = [(id)r1 setSectionId:((sectionId == 0) ? @"" : sectionId)];
    r4 = [(id)r1 setTitle:title];
    r5 = [(id)r1 setSymbolName:symbolName];
    r6 = [(id)r1 setItems:items];
    r7 = [TKKSConfig shared];
    r8 = [(id)r1 sectionId];
    r9 = [(id)r7 isSectionExpandedForId:r8];
    r10 = [(id)r1 setExpanded:r9];
    r11 = [items countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r11) goto label_0x04c018;

label_0x04bfb4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x04bfc4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, items);
    r13 = [(*v8)[0] unreadCount];
    if (r13 < 1) goto label_0x04bfe8;
    r14 = [(*v8)[0] isMuted];
    if (!(r14 & 1)) goto label_0x04bff8;
    goto label_0x04c000;

label_0x04bfe8: ;
    r15 = [(*v8)[0] hasUnreadDot];
    goto label_0x04c000;
    r16 = [(*v8)[0] unreadCount];
    if ((0 + 1) < r11) goto label_0x04bfb8;
    r17 = [items countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r17) goto label_0x04bfb4;
    goto label_0x04c020;

label_0x04c018: ;
    r18 = [(id)r1 setTotalUnreadCount:0];
    r19 = [(id)r1 setHasMutedUnreadDot:0];
    if ((*stack_chk_guard) != v8) goto label_0x04c05c;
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
    r1 = [self allItems];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x04c09c;
    goto label_0x04c844;

label_0x04c09c: ;
    r3 = [self didAttemptSnapshotRestore];
    if (!(r3 & 1)) goto label_0x04c0b0;
    goto label_0x04c844;
    r4 = [self setDidAttemptSnapshotRestore:1];
    r5 = hook_or_fn_0x04d058(r4, 1);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x04c0f8;
    r7 = [NSData dataWithContentsOfFile:r5];
    r8 = [(id)r7 length];
    if (r8 >= 4) goto label_0x04c100;
    goto label_0x04c83c;

label_0x04c0f8: ;
    goto label_0x04c840;

label_0x04c100: ;
    r9 = [NSJSONSerialization JSONObjectWithData:r7 options:0 error:0];
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, r7, 0);
    if (!(r11 & 1)) goto label_0x04c17c;
    r12 = [(id)r9 objectForKeyedSubscript:@"uid"];
    r13 = [NSString class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"uid", 0);
    if (!(r14 & 1)) goto label_0x04c184;
    r15 = [(id)r9 objectForKeyedSubscript:@"uid"];
    goto label_0x04c18c;

label_0x04c17c: ;
    goto label_0x04c838;

label_0x04c184: ;
    r16 = hook_or_fn_0x04d0a4(0);
    r17 = [(id)r16 length];
    if (!r17) goto label_0x04c1b8;
    r18 = [@"" length];
    if (!r18) goto label_0x04c1b8;
    r19 = [(id)r16 isEqualToString:@""];
    if (!r19) goto label_0x04c85c;
    r20 = [(id)r9 objectForKeyedSubscript:@"items"];
    r21 = [NSArray class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"items");
    if (!(r22 & 1)) goto label_0x04c1f8;
    r23 = [(id)r9 objectForKeyedSubscript:@"items"];
    goto label_0x04c1fc;

label_0x04c1f8: ;
    r24 = [0 count];
    if (!r24) goto label_0x04c824;
    r25 = [0 count];
    r26 = [NSMutableArray arrayWithCapacity:r25];
    r27 = [0 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (!r27) goto label_0x04c6cc;

label_0x04c268: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x04c27c;
    r28 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x04c27c: ;
    r29 = [NSDictionary class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x04c6b4;
    r31 = [[TKKSChatItem alloc] init];
    r32 = [v8[0] objectForKeyedSubscript:@"id"];
    r33 = [NSString class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r33, @"id");
    if (!(r34 & 1)) goto label_0x04c2e0;
    r35 = [v8[0] objectForKeyedSubscript:@"id"];

label_0x04c2e0: ;
    r36 = [(id)r31 setIdentifier:v2];
    if (!(r34 & 1)) goto label_0x04c2f0;
    r37 = [v8[0] objectForKeyedSubscript:@"t"];
    r38 = [NSString class];
    r39 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r38, @"t");
    if (!(r39 & 1)) goto label_0x04c33c;
    r40 = [v8[0] objectForKeyedSubscript:@"t"];

label_0x04c33c: ;
    r41 = [(id)r31 setTitle:v2];
    if (!(r39 & 1)) goto label_0x04c34c;
    r42 = [(id)r31 title];
    r43 = [(id)r42 length];
    if (!r43) goto label_0x04c6a8;
    r44 = [v8[0] objectForKeyedSubscript:@"s"];
    r45 = [NSString class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45, @"s");
    if (!(r46 & 1)) goto label_0x04c3b4;
    r47 = [v8[0] objectForKeyedSubscript:@"s"];

label_0x04c3b4: ;
    r48 = [(id)r31 setSubtitle:v2];
    if (!(r46 & 1)) goto label_0x04c3c4;
    r49 = [v8[0] objectForKeyedSubscript:@"tm"];
    r50 = [NSString class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, r49, r50, @"tm");
    if (!(r51 & 1)) goto label_0x04c410;
    r52 = [v8[0] objectForKeyedSubscript:@"tm"];

label_0x04c410: ;
    r53 = [(id)r31 setTimeText:v2];
    if (!(r51 & 1)) goto label_0x04c420;
    r54 = [v8[0] objectForKeyedSubscript:@"av"];
    r55 = [NSString class];
    r56 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r55, @"av");
    if (!(r56 & 1)) goto label_0x04c464;
    r57 = [v8[0] objectForKeyedSubscript:@"av"];
    goto label_0x04c468;

label_0x04c464: ;

label_0x04c468: ;
    r58 = [0 length];
    r59 = [(id)r31 setAvatarURL:((r58 == 0) ? 0 : 0)];
    r60 = [v8[0] objectForKeyedSubscript:@"pin"];
    r61 = [(id)r60 boolValue];
    r62 = [(id)r31 setIsPinned:r61];
    r63 = [v8[0] objectForKeyedSubscript:@"mut"];
    r64 = [(id)r63 boolValue];
    r65 = [(id)r31 setIsMuted:r64];
    r66 = [(id)r31 setUnreadCount:0];
    r67 = [(id)r31 setHasUnreadDot:0];
    r68 = [v8[0] objectForKeyedSubscript:@"cat"];
    r69 = [(id)r68 integerValue];
    r70 = [(id)r31 setCategory:((r69 < 3) ? r69 : 0)];
    r71 = [v8[0] objectForKeyedSubscript:@"sd"];
    r72 = [(id)r71 integerValue];
    r73 = [(id)r31 setStreakDays:r72];
    r74 = [v8[0] objectForKeyedSubscript:@"st"];
    r75 = [NSString class];
    r76 = DY_SDK_CALL(objc_opt_isKindOfClass, r74, r75, @"st");
    if (!(r76 & 1)) goto label_0x04c580;
    r77 = [v8[0] objectForKeyedSubscript:@"st"];
    r78 = [(id)r77 length];
    r79 = [(id)r31 setStreakText:((r78 == 0) ? 0 : r77)];
    r80 = [v8[0] objectForKeyedSubscript:@"su"];
    r81 = [NSString class];
    r82 = DY_SDK_CALL(objc_opt_isKindOfClass, r80, r81, @"su");
    if (!(r82 & 1)) goto label_0x04c5dc;
    r83 = [v8[0] objectForKeyedSubscript:@"su"];
    r84 = [(id)r83 length];
    r85 = [(id)r31 setStreakIconURL:((r84 == 0) ? 0 : r83)];
    r86 = [v8[0] objectForKeyedSubscript:@"sl"];
    r87 = [NSString class];
    r88 = DY_SDK_CALL(objc_opt_isKindOfClass, r86, r87, @"sl");
    if (!(r88 & 1)) goto label_0x04c640;
    r89 = [v8[0] objectForKeyedSubscript:@"sl"];
    r90 = [(id)r89 length];
    r91 = [(id)r31 setStreakLevel:((r90 == 0) ? 0 : r89)];
    r92 = [v8[0] objectForKeyedSubscript:@"sdim"];
    r93 = [(id)r92 boolValue];
    r94 = [(id)r31 setStreakDimmed:r93];
    r95 = [(id)r26 addObject:r31];
    if ((0 + 1) < r27) goto label_0x04c270;
    r96 = [0 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (r96) goto label_0x04c268;
    r97 = [(id)r26 count];
    if (!r97) goto label_0x04c810;
    r98 = [(id)r96 updateWithChatItems:r26];
    r99 = [(id)r96 skylightItems];
    r100 = [(id)r99 count];
    if (r100) goto label_0x04c810;
    r101 = [NSMutableArray array];
    r102 = [(id)r26 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (!r102) goto label_0x04c7f0;

label_0x04c73c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x04c74c;
    r103 = DY_SDK_CALL(objc_enumerationMutation, r26);

label_0x04c74c: ;
    r104 = [(id)r101 count];
    if (r104 hi 7) goto label_0x04c7f0;
    r105 = [v8[0] category];
    if (r105 == 2) goto label_0x04c7d8;
    r106 = [[TKKSSkylightAvatarItem alloc] init];
    r107 = [v8[0] identifier];
    r108 = [(id)r106 setIdentifier:r107];
    r109 = [v8[0] title];
    r110 = [(id)r106 setDisplayName:r109];
    r111 = [v8[0] avatarURL];
    r112 = [(id)r106 setAvatarURL:r111];
    r113 = [(id)r106 setNativeModel:v8[0]];
    r114 = [(id)r101 addObject:r106];
    if ((0 + 1) < r102) goto label_0x04c740;
    r115 = [(id)r26 countByEnumeratingWithState:&local_0x70 objects:&local_0xf0 count:16];
    if (r115) goto label_0x04c73c;

label_0x04c7f0: ;
    r116 = [(id)r101 count];
    if (!r116) goto label_0x04c808;
    r117 = [(id)r96 updateWithSkylightItems:r101];
    goto label_0x04c828;

label_0x04c824: ;
    if ((*stack_chk_guard) != v8) goto label_0x04c864;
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
    r2 = [(id)r1 length];
    if (!r2) goto label_0x04cd50;
    r3 = hook_or_fn_0x04d0a4(r2, saveSnapshotCacheFromItems);
    r4 = saveSnapshotCacheFromItems.count;
    if (!r4) goto label_0x04cd00;
    r5 = saveSnapshotCacheFromItems.count;
    r6 = [NSMutableArray arrayWithCapacity:((r5 < 0x5dc) ? r5 : 0x5dc)];
    r7 = [NSMutableSet setWithCapacity:((r5 < 0x5dc) ? r5 : 0x5dc)];

label_0x04c904: ;
    if (((r5 < 0x5dc) ? r5 : 0x5dc) == 0) goto label_0x04cc60;
    r8 = [saveSnapshotCacheFromItems objectAtIndexedSubscript:0];
    r9 = [(id)r8 title];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x04cc54;
    r11 = [(id)r8 identifier];
    r12 = [((r11 == 0) ? @"" : r11) length];
    if (!r12) goto label_0x04c968;
    r13 = [(id)r7 addObject:((r11 == 0) ? @"" : r11)];

label_0x04c968: ;
    r14 = [NSMutableDictionary dictionaryWithCapacity:14];
    r15 = [(id)r14 setObject:((r11 == 0) ? @"" : r11) forKeyedSubscript:@"id"];
    r16 = [(id)r8 title];
    r17 = [(id)r14 setObject:((r16 == 0) ? @"" : r16) forKeyedSubscript:@"t"];
    r18 = [(id)r8 subtitle];
    r19 = [(id)r14 setObject:((r18 == 0) ? @"" : r18) forKeyedSubscript:@"s"];
    r20 = [(id)r8 timeText];
    r21 = [(id)r14 setObject:((r20 == 0) ? @"" : r20) forKeyedSubscript:@"tm"];
    r22 = [(id)r8 avatarURL];
    r23 = [(id)r22 length];
    if (!r23) goto label_0x04ca54;
    r24 = [(id)r8 avatarURL];
    r25 = [(id)r14 setObject:r24 forKeyedSubscript:@"av"];

label_0x04ca54: ;
    r26 = [(id)r8 isPinned];
    if (!r26) goto label_0x04ca74;
    r27 = [(id)r14 setObject:kCFBooleanTrue forKeyedSubscript:@"pin"];

label_0x04ca74: ;
    r28 = [(id)r8 isMuted];
    if (!r28) goto label_0x04ca94;
    r29 = [(id)r14 setObject:kCFBooleanTrue forKeyedSubscript:@"mut"];

label_0x04ca94: ;
    r30 = [(id)r8 unreadCount];
    if (r30 < 1) goto label_0x04cad4;
    r31 = [(id)r8 unreadCount];
    r32 = [NSNumber numberWithInteger:r31];
    r33 = [(id)r14 setObject:r32 forKeyedSubscript:@"unr"];

label_0x04cad4: ;
    r34 = [(id)r8 hasUnreadDot];
    if (!r34) goto label_0x04caf4;
    r35 = [(id)r14 setObject:kCFBooleanTrue forKeyedSubscript:@"dot"];

label_0x04caf4: ;
    r36 = [(id)r8 category];
    r37 = [NSNumber numberWithInteger:r36];
    r38 = [(id)r14 setObject:r37 forKeyedSubscript:@"cat"];
    r39 = [(id)r8 streakDays];
    if (r39 < 1) goto label_0x04cb64;
    r40 = [(id)r8 streakDays];
    r41 = [NSNumber numberWithInteger:r40];
    r42 = [(id)r14 setObject:r41 forKeyedSubscript:@"sd"];

label_0x04cb64: ;
    r43 = [(id)r8 streakText];
    r44 = [(id)r43 length];
    if (!r44) goto label_0x04cba4;
    r45 = [(id)r8 streakText];
    r46 = [(id)r14 setObject:r45 forKeyedSubscript:@"st"];

label_0x04cba4: ;
    r47 = [(id)r8 streakIconURL];
    r48 = [(id)r47 length];
    if (!r48) goto label_0x04cbe4;
    r49 = [(id)r8 streakIconURL];
    r50 = [(id)r14 setObject:r49 forKeyedSubscript:@"su"];

label_0x04cbe4: ;
    r51 = [(id)r8 streakLevel];
    r52 = [(id)r51 length];
    if (!r52) goto label_0x04cc24;
    r53 = [(id)r8 streakLevel];
    r54 = [(id)r14 setObject:r53 forKeyedSubscript:@"sl"];

label_0x04cc24: ;
    r55 = [(id)r8 streakDimmed];
    if (!r55) goto label_0x04cc44;
    r56 = [(id)r14 setObject:kCFBooleanTrue forKeyedSubscript:@"sdim"];

label_0x04cc44: ;
    r57 = [(id)r6 addObject:r14];
    goto label_0x04c904;

label_0x04cc60: ;
    r58 = [(0 + 1) copy];
    r59 = [(id)r7 copy];
    r60 = hook_or_fn_0x04d148(r59);
    r61 = DY_SDK_CALL(dispatch_async, r60, &local_0x28);
    goto label_0x04cd48;

label_0x04cd00: ;
    r62 = hook_or_fn_0x04d148();
    r63 = DY_SDK_CALL(dispatch_async, r62, &local_0x68);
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
    r1 = [self allItems];
    r2 = [(id)r1 count];
    if (r2) goto label_0x04cfec;
    r3 = [[TKKSChatItem alloc] init];
    r4 = [(id)r3 setIdentifier:@"demo_pin_1"];
    r5 = [(id)r3 setTitle:@"恰逢"];
    r6 = [(id)r3 setSubtitle:@"哈哈"];
    r7 = [(id)r3 setTimeText:@"23:25"];
    r8 = [(id)r3 setIsPinned:1];
    r9 = [(id)r3 setCategory:0];
    r10 = [[TKKSChatItem alloc] init];
    r11 = [(id)r10 setIdentifier:@"demo_friend_1"];
    r12 = [(id)r10 setTitle:@"林夕"];
    r13 = [(id)r10 setSubtitle:@"[分享了一段视频]"];
    r14 = [(id)r10 setTimeText:@"22:18"];
    r15 = [(id)r10 setUnreadCount:2];
    r16 = [(id)r10 setCategory:0];
    r17 = [[TKKSChatItem alloc] init];
    r18 = [(id)r17 setIdentifier:@"demo_group_1"];
    r19 = [(id)r17 setTitle:@"周末摄影小分队"];
    r20 = [(id)r17 setSubtitle:@"小鱼：明天下午三点见"];
    r21 = [(id)r17 setTimeText:@"21:05"];
    r22 = [(id)r17 setUnreadCount:5];
    r23 = [(id)r17 setCategory:1];
    r24 = [[TKKSChatItem alloc] init];
    r25 = [(id)r24 setIdentifier:@"demo_sys_1"];
    r26 = [(id)r24 setTitle:@"互动消息"];
    r27 = [(id)r24 setSubtitle:@"有人赞了你的作品"];
    r28 = [(id)r24 setTimeText:@"昨天"];
    r29 = [(id)r24 setUnreadCount:1];
    r30 = [(id)r24 setCategory:2];
    r31 = [NSArray arrayWithObjects:&local_0x28 count:4];
    r32 = [self updateWithChatItems:r31];
    r33 = [self skylightItems];
    r34 = [(id)r33 count];
    if (r34) goto label_0x04cfdc;
    r35 = [NSMutableArray array];
    r36 = [@[@"恰逢", @"晚风", @"星辰", @"小满", @"清欢", @"拾光"] count];
    if (r34 >= r36) goto label_0x04cfc8;
    r37 = [[TKKSSkylightAvatarItem alloc] init];
    r38 = [NSString stringWithFormat:@"demo_sky_%lu"];
    r39 = [(id)r37 setIdentifier:r38];
    r40 = [@[@"恰逢", @"晚风", @"星辰", @"小满", @"清欢", @"拾光"] objectAtIndexedSubscript:r34];
    r41 = [(id)r37 setDisplayName:r40];
    r42 = [(id)r37 setIsOnline:(r34 == r36)];
    r43 = [(id)r35 addObject:r37];
    goto label_0x04cf50;

label_0x04cfc8: ;
    r44 = [self updateWithSkylightItems:r35];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x04cffc;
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

// [0x04d030..0x04d058]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x04d5b4..0x04d5e0]
+ (id)latestKnownChatItems {
    return ((g_data_0x88b928 == 0) ? NSArray0__struct : g_data_0x88b928);
}

@end
