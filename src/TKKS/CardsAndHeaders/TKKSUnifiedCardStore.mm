// ============================================================================
//  TKKSUnifiedCardStore.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSUnifiedCardStore : NSObject
//  Layout    : Binary Class @ 0x882c08 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 36 methods, 1 helper/hook funcs
//  Pref Keys : tkks.naiwa.cards.states.v2, tkks.naiwa.cards.unifiedInstances.v1
//  Class Refs: NSArray, NSData, NSDate, NSDictionary, NSJSONSerialization, NSMutableArray, NSMutableDictionary, NSNotificationCenter (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x17fedc..0x17ff18] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x17fedc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"TKKSUnifiedCardsDidChangeNotification", arg0[0x20]);
    return r1;
}

#pragma mark - @implementation TKKSUnifiedCardStore

@implementation TKKSUnifiedCardStore

// [0x17dce8..0x17dd40]
- (id)init {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUnifiedCardStore")), @selector(init));
    if (!r1) goto label_0x17dd34;
    r2 = DYMsg(r1, @selector(buildBuiltinTemplates));
    *(r1 + 0x8) = r2;
    r3 = DYMsg(r1, @selector(migrateInitialInstancesIfNeeded));

label_0x17dd34: ;
    return r1;
}

// [0x17dd40..0x17ddec]
- (id)tpl:(id)tpl name:(id)name summary:(id)summary engine:(id)engine max:(NSUInteger)max h:(double)h {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSCardTemplate"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setCardId:), tpl);
    r3 = DYMsg(r1, @selector(setName:), name);
    r4 = DYMsg(r1, @selector(setSummary:), summary);
    r5 = DYMsg(r1, @selector(setEngine:), engine);
    r6 = DYMsg(r1, @selector(setCategory:), @"builtin");
    r7 = DYMsg(r1, @selector(setMaxInstances:), max);
    r8 = DYMsg(r1, @selector(setDefaultHeight:), max);
    r9 = DYMsg(r1, @selector(setGlassMode:), 1);
    return r1;
}

// [0x17ddec..0x17e184]
- (id)buildBuiltinTemplates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x30;
    DYVal stack_chk_guard, v7;
    r1 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_daily_native", @"原生实景好友日常卡", @"100% 原生天窗实景承载 · 全量好友与精准点击（全页限1张）", @"native", 1, v7);
    r2 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_pieces", @"Pieces 拍立得画报卡", @"支持无限叠加 · 每张独立标题/双行文案/照片", @"native", 0, v7);
    r3 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_bubble_wall", @"物理重力气泡头像墙", @"支持无限叠加 · 每张独立 9 格气泡自定义图", @"native", 0, v7);
    r4 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_couple_board", @"多功能手账纪念日卡", @"支持无限叠加 · 6款主题可同屏混搭、独立昵称/日期/头像", @"native", 0, v7);
    r5 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_countdown", @"倒计时胶囊条", @"支持无限叠加 · 可同时挂生日/旅行/纪念日多条倒计时", @"native", 0, v7);
    r6 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_music_player", @"同款在线音乐播放器", @"支持无限叠加 · 在线歌单 / 歌词同步 / 自动补链", @"builtin_music", 0, v7);
    r7 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_wave_avatars", @"3D 环绕星环头像", @"支持无限叠加 · 3D 椭圆星环动态环绕", @"native", 0, v7);
    r8 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_bento_polaroid", @"Bento 拼图翻牌卡", @"支持无限叠加 · 拍立得拼图 + 未读速达", @"native", 0, v7);
    r9 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_cover_flow", @"3D 封面流卡片", @"支持无限叠加 · 立体横滑会话封面流", @"native", 0, v7);
    r10 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_postcard_desk", @"明信片桌台卡", @"支持无限叠加 · 倾斜明信片叠放桌台", @"native", 0, v7);
    r11 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_calendar_diary", @"玻璃日历手账本", @"支持无限叠加 · 日历手账与好友互动胶囊", @"native", 0, v7);
    r12 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_letter_groups", @"分组信纸手风琴卡", @"每组一张波浪切口信纸 · 点开手风琴展开整组会话（全页限1张）", @"native", 1, v7);
    r13 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_channel_groups", @"分组频道叠卡", @"左侧竖排胶囊选组 · 倾斜彩色叠卡 · 点开整组会话列表（全页限1张）", @"native", 1, v7);
    r14 = DYMsg(self, @selector(tpl:name:summary:engine:max:h:), @"builtin_rail_groups", @"分组侧轨", @"悬浮液态玻璃单字轨选组 · 联动底栏：Duo侧边栏时轨在底部，反之侧边+陀螺仪左右倾切边 · 滑动中央预览（全页限1张）", @"native", 1, v7);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 14);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x17e180;
    return r15;

label_0x17e180: ;
    return (id)DYVal();
}

// [0x17e184..0x17e234]
- (id)newInstanceIdForCardId:(id)newInstanceIdForCardId {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
    r3 = DYCallSDK(arc4random_uniform, 0x186a0, newInstanceIdForCardId);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"uinst_%@_%llu_%u");
    return r4;
}

// [0x17e234..0x17e440]
- (id)defaultMigratedInstanceDicts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50, local_0x88, local_0xc0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(r1, @selector(boardModuleOrder));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc0, 16);
    if (!r4) goto label_0x17e420;

label_0x17e2b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x17e2c8;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(integerValue));
    if (r6 > 4) goto label_0x17e3bc;
    return ((0x17e2e8 + (DYVal(0x5c2268)[r6] << 2)))(r6);
    r7 = DYMsg(r1, @selector(showDailySkylightCard));
    if ((r7 & 1)) goto label_0x17e314;
    goto label_0x17e3bc;
    r8 = DYMsg(r1, @selector(showCountdownBar));
    if (!r8) goto label_0x17e3bc;

label_0x17e314: ;
    r9 = DYMsg(self, @selector(newInstanceIdForCardId:), @"builtin_countdown");
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x50, 7);
    r11 = DYMsg(r2, @selector(addObject:), r10);
    if ((0 + 1) < r4) goto label_0x17e2bc;
    goto label_0x17e410;
    r12 = DYMsg(r1, @selector(showBubbleWall));
    if ((r12 & 1)) goto label_0x17e314;
    goto label_0x17e3bc;
    r13 = DYMsg(r1, @selector(showCoupleCard));
    if ((r13 & 1)) goto label_0x17e314;
    goto label_0x17e3bc;
    r14 = DYMsg(r1, @selector(showBoardPiecesCard));
    if ((r14 & 1)) goto label_0x17e314;
    goto label_0x17e3bc;
    r15 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc0, 16);
    if (r15) goto label_0x17e2b8;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x17e43c;
    return r2;

label_0x17e43c: ;

label_0x17e2bc: ;
label_0x17e2c8: ;
label_0x17e3bc: ;
label_0x17e410: ;
label_0x17e420: ;
    return (id)DYVal();
}

// [0x17e440..0x17e4bc] // Keys: tkks.naiwa.cards.unifiedInstances.v1
- (void)migrateInitialInstancesIfNeeded {
    DYVal r1, r2, r3, r4;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.naiwa.cards.unifiedInstances.v1");
    if (r2) goto label_0x17e4b0;
    r3 = DYMsg(self, @selector(defaultMigratedInstanceDicts));
    r4 = DYMsg(r1, @selector(setObject:forKey:), r3, @"tkks.naiwa.cards.unifiedInstances.v1");

label_0x17e4b0: ;
    return;
}

// [0x17e4bc..0x17e4e8]
- (void)notifyChanged {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x17e4e8..0x17e508]
- (id)builtinOnlyTemplates {
    return self[0x8];
}

// [0x17e508..0x17e6b8]
- (id)externalOnlyTemplates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v2, v8;
    r1 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r2 = DYMsg(r1, @selector(allExternalCards));
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r3);
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x17e698;

label_0x17e584: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x17e594;
    r6 = DYCallSDK(objc_enumerationMutation, r2);

label_0x17e594: ;
    r7 = DYMsg(DYMsg(objc_getClass("TKKSCardTemplate"), @selector(alloc)), @selector(init));
    r8 = DYMsg(v8[0], @selector(cardId));
    r9 = DYMsg(r7, @selector(setCardId:), r8);
    r10 = DYMsg(v8[0], @selector(name));
    r11 = DYMsg(r7, @selector(setName:), r10);
    r12 = DYMsg(v8[0], @selector(summary));
    r13 = DYMsg(r7, @selector(setSummary:), r12);
    r14 = DYMsg(r7, @selector(setEngine:), @"html");
    r15 = DYMsg(v8[0], @selector(category));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x17e638;
    r17 = DYMsg(v8[0], @selector(category));
    goto label_0x17e640;

label_0x17e638: ;

label_0x17e640: ;
    r18 = DYMsg(r7, @selector(setCategory:), v2);
    if (!r16) goto label_0x17e650;
    r19 = DYMsg(r7, @selector(setMaxInstances:), 0);
    r20 = DYMsg(v8[0], @selector(defaultHeight));
    r21 = DYMsg(r7, @selector(setDefaultHeight:), 0);
    r22 = DYMsg(v8[0], @selector(glassMode));
    r23 = DYMsg(r7, @selector(setGlassMode:), r22);
    r24 = DYMsg(r4, @selector(addObject:), r7);
    if ((0 + 1) < r5) goto label_0x17e588;
    r25 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r25) goto label_0x17e584;
    if (stack_chk_guard != v8) goto label_0x17e6b4;
    return r4;

label_0x17e6b4: ;

label_0x17e588: ;
label_0x17e650: ;
label_0x17e698: ;
    return (id)DYVal();
}

// [0x17e6b8..0x17e704]
- (id)allTemplates {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), self[0x8]);
    r2 = DYMsg(self, @selector(externalOnlyTemplates));
    r3 = DYMsg(r1, @selector(addObjectsFromArray:), r2);
    return r1;
}

// [0x17e704..0x17e8c4]
- (id)templateForCardId:(id)templateForCardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(templateForCardId, @selector(length));
    if (!r1) goto label_0x17e854;
    r2 = DYMsg(self[0x8], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x17e780;

label_0x17e73c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x17e74c;
    r3 = DYCallSDK(objc_enumerationMutation, self[0x8]);

label_0x17e74c: ;
    r4 = DYMsg(v8[0], @selector(cardId));
    r5 = DYMsg(r4, @selector(isEqualToString:), templateForCardId);
    if ((r5 & 1)) goto label_0x17e84c;
    if ((0 + 1) < r2) goto label_0x17e740;
    r6 = DYMsg(self[0x8], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x17e73c;
    r7 = DYMsg(objc_getClass("TKKSCardRepository"), @selector(shared));
    r8 = DYMsg(r7, @selector(metaForCardId:), templateForCardId);
    if (!r8) goto label_0x17e85c;
    r9 = DYMsg(DYMsg(objc_getClass("TKKSCardTemplate"), @selector(alloc)), @selector(init));
    r10 = DYMsg(r8, @selector(cardId));
    r11 = DYMsg(r9, @selector(setCardId:), r10);
    r12 = DYMsg(r8, @selector(name));
    r13 = DYMsg(r9, @selector(setName:), r12);
    r14 = DYMsg(r8, @selector(summary));
    r15 = DYMsg(r9, @selector(setSummary:), r14);
    r16 = DYMsg(r9, @selector(setEngine:), @"html");
    r17 = DYMsg(r8, @selector(category));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x17e864;
    r19 = DYMsg(r8, @selector(category));
    goto label_0x17e86c;
    goto label_0x17e8a4;

label_0x17e854: ;
    goto label_0x17e8a8;

label_0x17e85c: ;
    goto label_0x17e8a4;

label_0x17e864: ;
    r20 = DYMsg(0, @selector(setCategory:), @"external");
    if (!r18) goto label_0x17e87c;
    r21 = DYMsg(0, @selector(setMaxInstances:), 0);
    r22 = DYMsg(r8, @selector(defaultHeight));
    r23 = DYMsg(0, @selector(setDefaultHeight:), 0);
    r24 = DYMsg(r8, @selector(glassMode));
    r25 = DYMsg(0, @selector(setGlassMode:), r24);
    if (stack_chk_guard != v8) goto label_0x17e8c0;
    return 0;

label_0x17e8c0: ;

label_0x17e740: ;
label_0x17e780: ;
label_0x17e84c: ;
label_0x17e86c: ;
label_0x17e87c: ;
label_0x17e8a4: ;
label_0x17e8a8: ;
    return (id)DYVal();
}

// [0x17e8c4..0x17e9b0]
- (BOOL)isPrimaryInstanceId:(id)isPrimaryInstanceId forCardId:(id)forCardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(isPrimaryInstanceId, @selector(length));
    if (!r1) goto label_0x17e968;
    r2 = DYMsg(forCardId, @selector(length));
    if (!r2) goto label_0x17e968;
    r3 = DYMsg(self, @selector(rawInstanceDicts));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x17e960;

label_0x17e918: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x17e928;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"cardId");
    r7 = DYMsg(r6, @selector(isEqualToString:), forCardId);
    if (r7) goto label_0x17e970;
    if ((0 + 1) < r4) goto label_0x17e91c;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r8) goto label_0x17e918;

label_0x17e960: ;
    goto label_0x17e98c;

label_0x17e968: ;
    goto label_0x17e990;
    r9 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"instanceId");
    r10 = DYMsg(r9, @selector(isEqualToString:), isPrimaryInstanceId);
    if (stack_chk_guard != v8) goto label_0x17e9ac;
    return r10;

label_0x17e9ac: ;

label_0x17e91c: ;
label_0x17e928: ;
label_0x17e970: ;
label_0x17e98c: ;
label_0x17e990: ;
    return (BOOL)DYVal();
}

// [0x17e9b0..0x17eabc] // Keys: tkks.naiwa.cards.unifiedInstances.v1
- (id)rawInstanceDicts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v1, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.naiwa.cards.unifiedInstances.v1");
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)), @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x17ea9c;

label_0x17ea38: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x17ea48;
    r5 = DYCallSDK(objc_enumerationMutation, ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)));
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6);
    if (!(r7 & 1)) goto label_0x17ea88;
    r8 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"cardId");
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"cardId");
    if (!(r10 & 1)) goto label_0x17ea88;
    r11 = DYMsg(r3, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x17ea3c;
    r12 = DYMsg(((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)), @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r12) goto label_0x17ea38;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x17eab8;
    return r3;

label_0x17eab8: ;

label_0x17ea3c: ;
label_0x17ea48: ;
label_0x17ea88: ;
label_0x17ea9c: ;
    return (id)DYVal();
}

// [0x17eabc..0x17eb18] // Keys: tkks.naiwa.cards.unifiedInstances.v1
- (void)saveRawInstanceDicts:(id)saveRawInstanceDicts {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), saveRawInstanceDicts, @"tkks.naiwa.cards.unifiedInstances.v1");
    DYMsg(self, @selector(notifyChanged));
    return;
}

// [0x17eb18..0x17edb0]
- (id)instanceFromDict:(id)instanceFromDict {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v2;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSCardInstance"), @selector(alloc)), @selector(init));
    r2 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"instanceId");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"instanceId");
    if (!(r4 & 1)) goto label_0x17eb8c;
    r5 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"instanceId");
    goto label_0x17ebb0;

label_0x17eb8c: ;
    r6 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"cardId");
    r7 = DYMsg(r5, @selector(newInstanceIdForCardId:), r6);
    r8 = DYMsg(r1, @selector(setInstanceId:), r7);
    if ((r4 & 1)) goto label_0x17ebc4;
    r9 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"cardId");
    r10 = DYMsg(r1, @selector(setCardId:), r9);
    r11 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"legacy");
    r12 = DYMsg(r11, @selector(boolValue));
    r13 = DYMsg(r1, @selector(setUsesLegacyConfig:), r12);
    r14 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"h");
    r15 = DYCallSDK(objc_opt_respondsToSelector, r14, @selector(doubleValue), @"h");
    if (!(r15 & 1)) goto label_0x17ec68;
    r16 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"h");
    r17 = DYMsg(r16, @selector(doubleValue));
    goto label_0x17ec6c;

label_0x17ec68: ;

label_0x17ec6c: ;
    r18 = DYMsg(r1, @selector(setCustomHeight:), v2);
    if (!(r15 & 1)) goto label_0x17ec7c;
    r19 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"w");
    r20 = DYCallSDK(objc_opt_respondsToSelector, r19, @selector(doubleValue), @"w");
    if (!(r20 & 1)) goto label_0x17ecc8;
    r21 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"w");
    r22 = DYMsg(r21, @selector(doubleValue));
    goto label_0x17eccc;
    r23 = DYMsg(r1, @selector(setWidthPercent:), @"w");
    r24 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"glass");
    if (!r24) goto label_0x17ed2c;
    r25 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"glass");
    r26 = DYMsg(r25, @selector(boolValue));
    goto label_0x17ed30;

label_0x17ed2c: ;

label_0x17ed30: ;
    r27 = DYMsg(r1, @selector(setGlassMode:), v2);
    if (!r24) goto label_0x17ed40;
    r28 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"cfg");
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r28, r29, @"cfg");
    if (!(r30 & 1)) goto label_0x17ed88;
    r31 = DYMsg(instanceFromDict, @selector(objectForKeyedSubscript:), @"cfg");
    goto label_0x17ed8c;
    r32 = DYMsg(r1, @selector(setNativeConfig:), NSDictionary0__struct);
    if (!(r30 & 1)) goto label_0x17ed9c;
    return r1;

label_0x17ebb0: ;
label_0x17ebc4: ;
label_0x17ec7c: ;
label_0x17ecc8: ;
label_0x17eccc: ;
label_0x17ed40: ;
label_0x17ed88: ;
label_0x17ed8c: ;
label_0x17ed9c: ;
    return (id)DYVal();
}

// [0x17edb0..0x17ee8c]
- (id)activeInstances {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(rawInstanceDicts));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x17ee70;

label_0x17ee00: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x17ee10;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"cardId");
    r6 = DYMsg(self, @selector(templateForCardId:), r5);
    if (!r6) goto label_0x17ee5c;
    r7 = DYMsg(self, @selector(instanceFromDict:), (*DYVal(v8))[0]);
    r8 = DYMsg(r1, @selector(addObject:), r7);
    if ((0 + 1) < r3) goto label_0x17ee04;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x17ee00;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x17ee88;
    return r1;

label_0x17ee88: ;

label_0x17ee04: ;
label_0x17ee10: ;
label_0x17ee5c: ;
label_0x17ee70: ;
    return (id)DYVal();
}

// [0x17ee8c..0x17ef34]
- (NSUInteger)instanceCountForCardId:(id)instanceCountForCardId {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(rawInstanceDicts));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x17ef10;

label_0x17eec8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x17eed8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"cardId");
    r5 = DYMsg(r4, @selector(isEqualToString:), instanceCountForCardId);
    if ((0 + 1) < r2) goto label_0x17eecc;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x17eec8;
    goto label_0x17ef14;

label_0x17ef10: ;
    if (stack_chk_guard != v8) goto label_0x17ef30;
    return 0;

label_0x17ef30: ;

label_0x17eecc: ;
label_0x17eed8: ;
label_0x17ef14: ;
    return (NSUInteger)DYVal();
}

// [0x17ef34..0x17efa8]
- (BOOL)canAddMoreOfCardId:(id)canAddMoreOfCardId {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(templateForCardId:), canAddMoreOfCardId);
    if (!r1) goto label_0x17ef88;
    r2 = DYMsg(r1, @selector(maxInstances));
    if (!r2) goto label_0x17ef90;
    r3 = DYMsg(self, @selector(instanceCountForCardId:), canAddMoreOfCardId);
    r4 = DYMsg(r1, @selector(maxInstances));
    goto label_0x17ef94;

label_0x17ef88: ;
    goto label_0x17ef94;

label_0x17ef90: ;
    return 1;

label_0x17ef94: ;
    return (BOOL)DYVal();
}

// [0x17efa8..0x17f1f8]
- (id)defaultFreshNativeConfigForCardId:(id)defaultFreshNativeConfigForCardId count:(NSUInteger)count {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x68;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v8;
    r1 = DYMsg(defaultFreshNativeConfigForCardId, @selector(isEqualToString:), @"builtin_couple_board");
    if (!r1) goto label_0x17f0d4;
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), @"builtin_couple_board");
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"好友 %lu");
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), &local_0x68, 8);
    goto label_0x17f1c4;

label_0x17f0d4: ;
    r5 = DYMsg(defaultFreshNativeConfigForCardId, @selector(isEqualToString:), @"builtin_countdown");
    if (!r5) goto label_0x17f134;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"特别日子 #%lu");
    goto label_0x17f1b4;

label_0x17f134: ;
    r7 = DYMsg(defaultFreshNativeConfigForCardId, @selector(isEqualToString:), @"builtin_pieces");
    if (!r7) goto label_0x17f1ec;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"Pieces #%lu");

label_0x17f1b4: ;
    r9 = DYMsg(v0, @selector(dictionaryWithObjects:forKeys:count:), v2, v3, v4);
    if (stack_chk_guard != v8) goto label_0x17f1f4;
    return r9;
    goto label_0x17f1c8;

label_0x17f1f4: ;

label_0x17f1c4: ;
label_0x17f1c8: ;
label_0x17f1ec: ;
    return (id)DYVal();
}

// [0x17f1f8..0x17f3b4]
- (id)addInstanceOfCardId:(id)addInstanceOfCardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x40, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(canAddMoreOfCardId:), addInstanceOfCardId);
    if (!r1) goto label_0x17f248;
    r2 = DYMsg(self, @selector(instanceCountForCardId:), addInstanceOfCardId);
    if (!r2) goto label_0x17f250;
    r3 = DYMsg(self, @selector(defaultFreshNativeConfigForCardId:count:), addInstanceOfCardId, r2);
    goto label_0x17f254;

label_0x17f248: ;
    goto label_0x17f388;

label_0x17f254: ;
    r4 = DYMsg(0, @selector(newInstanceIdForCardId:), addInstanceOfCardId);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), (r2 == 0));
    r6 = DYMsg(0, @selector(templateForCardId:), addInstanceOfCardId);
    r7 = DYMsg(r6, @selector(glassMode));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r7);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x8, 7);
    r10 = DYMsg(0, @selector(rawInstanceDicts));
    r11 = DYMsg(r10, @selector(addObject:), r9);
    r12 = DYMsg(0, @selector(saveRawInstanceDicts:), r10);
    r13 = DYMsg(0, @selector(instanceFromDict:), r9);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x17f3b0;
    return r13;

label_0x17f3b0: ;

label_0x17f250: ;
label_0x17f388: ;
    return (id)DYVal();
}

// [0x17f3b4..0x17f534]
- (id)duplicateInstanceAtIndex:(NSUInteger)duplicateInstanceAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(self, @selector(rawInstanceDicts));
    r2 = DYMsg(r1, @selector(count));
    if (duplicateInstanceAtIndex >= r2) goto label_0x17f4a0;
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), duplicateInstanceAtIndex);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"cardId");
    r5 = DYMsg(self, @selector(canAddMoreOfCardId:), r4);
    if (!r5) goto label_0x17f4a8;
    r6 = DYMsg(r1, @selector(objectAtIndexedSubscript:), duplicateInstanceAtIndex);
    r7 = DYMsg(r6, @selector(mutableCopy));
    r8 = DYMsg(self, @selector(newInstanceIdForCardId:), r4);
    r9 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r8, @"instanceId");
    r10 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"legacy");
    r11 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"cfg");
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"cfg", @"legacy");
    if (!(r13 & 1)) goto label_0x17f4b0;
    r14 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"cfg");
    goto label_0x17f4b4;

label_0x17f4a0: ;
    goto label_0x17f524;

label_0x17f4a8: ;
    goto label_0x17f520;
    r15 = NSDictionary0__struct.count;
    if (r15) goto label_0x17f4f4;
    r16 = DYMsg(0, @selector(instanceCountForCardId:), r4);
    r17 = DYMsg(0, @selector(defaultFreshNativeConfigForCardId:count:), r4, r16);
    r18 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r17, @"cfg");

label_0x17f4f4: ;
    r19 = DYMsg(r1, @selector(insertObject:atIndex:), r7, (duplicateInstanceAtIndex + 1));
    r20 = DYMsg(0, @selector(saveRawInstanceDicts:), r1);
    r21 = DYMsg(0, @selector(instanceFromDict:), r7);
    return r21;

label_0x17f4b0: ;
label_0x17f4b4: ;
label_0x17f520: ;
label_0x17f524: ;
    return (id)DYVal();
}

// [0x17f534..0x17f5f8] // Keys: tkks.naiwa.cards.states.v2
- (void)cleanupInstanceArtifacts:(id)cleanupInstanceArtifacts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2;
    r1 = DYMsg(cleanupInstanceArtifacts, @selector(length));
    if (!r1) goto label_0x17f5ec;
    r2 = DYMsg(objc_getClass("TKKSCardMediaServer"), @selector(shared));
    r3 = DYMsg(r2, @selector(cleanupMediaForInstanceId:), cleanupInstanceArtifacts);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(dictionaryForKey:), @"tkks.naiwa.cards.states.v2");
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), cleanupInstanceArtifacts);
    if (!r6) goto label_0x17f5e8;
    r7 = DYMsg(r5, @selector(mutableCopy));
    r8 = DYMsg(r7, @selector(removeObjectForKey:), cleanupInstanceArtifacts);
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(setObject:forKey:), r7, @"tkks.naiwa.cards.states.v2");

label_0x17f5ec: ;
    return;

label_0x17f5e8: ;
    return;
}

// [0x17f5f8..0x17f678]
- (void)removeInstanceAtIndex:(NSUInteger)removeInstanceAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(rawInstanceDicts));
    r2 = DYMsg(r1, @selector(count));
    if (removeInstanceAtIndex >= r2) goto label_0x17f66c;
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), removeInstanceAtIndex);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"instanceId");
    r5 = DYMsg(r1, @selector(removeObjectAtIndex:), removeInstanceAtIndex);
    r6 = DYMsg(self, @selector(cleanupInstanceArtifacts:), r4);
    r7 = DYMsg(self, @selector(saveRawInstanceDicts:), r1);

label_0x17f66c: ;
    return;
}

// [0x17f678..0x17f7b0]
- (void)removeAllInstancesOfCardId:(id)removeAllInstancesOfCardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(removeAllInstancesOfCardId, @selector(length));
    if (!r1) goto label_0x17f798;
    r2 = DYMsg(self, @selector(rawInstanceDicts));
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r3);
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r5) goto label_0x17f78c;

label_0x17f6f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x17f704;
    r6 = DYCallSDK(objc_enumerationMutation, r2);
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"cardId");
    r8 = DYMsg(r7, @selector(isEqualToString:), removeAllInstancesOfCardId);
    if (!r8) goto label_0x17f754;
    r9 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"instanceId");
    r10 = DYMsg(self, @selector(cleanupInstanceArtifacts:), r9);
    goto label_0x17f75c;

label_0x17f754: ;
    r11 = DYMsg(r4, @selector(addObject:), r9);
    if ((0 + 1) < r5) goto label_0x17f6f8;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r12) goto label_0x17f6f0;
    if (!(1 & 1)) goto label_0x17f790;
    r13 = DYMsg(r2, @selector(saveRawInstanceDicts:), &local_0x10);
    goto label_0x17f790;
    if (stack_chk_guard != v8) goto label_0x17f7ac;
    return;

label_0x17f7ac: ;

label_0x17f6f8: ;
label_0x17f704: ;
label_0x17f75c: ;
label_0x17f78c: ;
label_0x17f790: ;
label_0x17f798: ;
    return;
}

// [0x17f7b0..0x17f834]
- (void)moveInstanceAtIndex:(NSUInteger)moveInstanceAtIndex toIndex:(NSUInteger)toIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(rawInstanceDicts));
    r2 = DYMsg(r1, @selector(count));
    if (moveInstanceAtIndex >= r2) goto label_0x17f828;
    r3 = DYMsg(r1, @selector(count));
    if (moveInstanceAtIndex >= toIndex) goto label_0x17f828;
    r4 = DYMsg(r1, @selector(objectAtIndexedSubscript:), moveInstanceAtIndex);
    r5 = DYMsg(r1, @selector(removeObjectAtIndex:), moveInstanceAtIndex);
    r6 = DYMsg(r1, @selector(insertObject:atIndex:), r4, toIndex);
    r7 = DYMsg(self, @selector(saveRawInstanceDicts:), r1);

label_0x17f828: ;
    return;
}

// [0x17f834..0x17f864]
- (void)resetToDefaultBoardInstances {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaultMigratedInstanceDicts));
    r2 = DYMsg(self, @selector(saveRawInstanceDicts:), r1);
    return;
}

// [0x17f864..0x17f968]
- (id)nativeConfigForInstanceId:(id)nativeConfigForInstanceId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(nativeConfigForInstanceId, @selector(length));
    if (!r1) goto label_0x17f930;
    r2 = DYMsg(self, @selector(rawInstanceDicts));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x17f938;

label_0x17f8b0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x17f8c0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"instanceId");
    r6 = DYMsg(r5, @selector(isEqualToString:), nativeConfigForInstanceId);
    if (r6) goto label_0x17f8f8;
    if ((0 + 1) < r3) goto label_0x17f8b4;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r7) goto label_0x17f8b0;
    goto label_0x17f948;
    r8 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"cfg");
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"cfg", &local_0x40);
    if (!(r10 & 1)) goto label_0x17f940;
    r11 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"cfg");
    goto label_0x17f944;
    goto label_0x17f94c;
    goto label_0x17f948;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x17f964;
    return NSDictionary0__struct;

label_0x17f964: ;

label_0x17f8b4: ;
label_0x17f8c0: ;
label_0x17f8f8: ;
label_0x17f930: ;
label_0x17f938: ;
label_0x17f940: ;
label_0x17f944: ;
label_0x17f948: ;
label_0x17f94c: ;
    return (id)DYVal();
}

// [0x17f968..0x17fabc]
- (void)updateNativeConfig:(id)updateNativeConfig forInstanceId:(id)forInstanceId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(forInstanceId, @selector(length));
    if (!r1) goto label_0x17faac;
    r2 = DYMsg(updateNativeConfig, @selector(count));
    if (!r2) goto label_0x17faac;
    r3 = DYMsg(self, @selector(rawInstanceDicts));
    r4 = DYMsg(r3, @selector(count));
    if (0 >= r4) goto label_0x17faa8;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"instanceId");
    r7 = DYMsg(r6, @selector(isEqualToString:), forInstanceId);
    if (r7) goto label_0x17f9f8;
    goto label_0x17f9b0;
    r8 = DYMsg(r3, @selector(objectAtIndexedSubscript:), (0 + 1));
    r9 = DYMsg(r8, @selector(mutableCopy));
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"cfg");
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"cfg", forInstanceId);
    if (!(r12 & 1)) goto label_0x17fa4c;
    r13 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"cfg");
    r14 = DYMsg(r13, @selector(mutableCopy));
    goto label_0x17fa64;

label_0x17fa4c: ;
    r15 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r16 = DYMsg(r15, @selector(addEntriesFromDictionary:), updateNativeConfig);
    r17 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r15, @"cfg");
    r18 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"legacy");
    r19 = DYMsg(r3, @selector(setObject:atIndexedSubscript:), r9, (0 + 1));
    r20 = DYMsg(self, @selector(saveRawInstanceDicts:), r3);
    return;

label_0x17f9b0: ;
label_0x17f9f8: ;
label_0x17fa64: ;
label_0x17faa8: ;
label_0x17faac: ;
    return;
}

// [0x17fabc..0x17fbec]
- (void)setCustomHeight:(double)customHeight widthPercent:(double)widthPercent forInstanceId:(id)forInstanceId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(customHeight, @selector(length));
    if (!r1) goto label_0x17fbe0;
    r2 = DYMsg(self, @selector(rawInstanceDicts));
    r3 = DYMsg(r2, @selector(count));
    if (0 >= r3) goto label_0x17fbdc;
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"instanceId");
    r6 = DYMsg(r5, @selector(isEqualToString:), customHeight);
    if (r6) goto label_0x17fb3c;
    goto label_0x17faf8;
    r7 = DYMsg(r2, @selector(objectAtIndexedSubscript:), (0 + 1));
    r8 = DYMsg(r7, @selector(mutableCopy));
    if (d9 < 0.0) goto label_0x17fb88;
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), customHeight);
    r10 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r9, @"h");

label_0x17fb88: ;
    if (d8 < 50) goto label_0x17fbc8;
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 100);
    r12 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r11, @"w");
    r13 = DYMsg(r2, @selector(setObject:atIndexedSubscript:), r8, (0 + 1));
    r14 = DYMsg(self, @selector(saveRawInstanceDicts:), r2);

label_0x17fbe0: ;
    return;

label_0x17faf8: ;
label_0x17fb3c: ;
label_0x17fbc8: ;
label_0x17fbdc: ;
    return;
}

// [0x17fbec..0x17fce4]
- (void)setGlassMode:(BOOL)glassMode forInstanceId:(id)forInstanceId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(forInstanceId, @selector(length));
    if (!r1) goto label_0x17fcd8;
    r2 = DYMsg(self, @selector(rawInstanceDicts));
    r3 = DYMsg(r2, @selector(count));
    if (0 >= r3) goto label_0x17fcd4;
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"instanceId");
    r6 = DYMsg(r5, @selector(isEqualToString:), forInstanceId);
    if (r6) goto label_0x17fc78;
    goto label_0x17fc30;
    r7 = DYMsg(r2, @selector(objectAtIndexedSubscript:), (0 + 1));
    r8 = DYMsg(r7, @selector(mutableCopy));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), glassMode);
    r10 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r9, @"glass");
    r11 = DYMsg(r2, @selector(setObject:atIndexedSubscript:), r8, (0 + 1));
    r12 = DYMsg(self, @selector(saveRawInstanceDicts:), r2);

label_0x17fcd8: ;
    return;

label_0x17fc30: ;
label_0x17fc78: ;
label_0x17fcd4: ;
    return;
}

// [0x17fce4..0x17fdc4] // Keys: tkks.naiwa.cards.states.v2
- (id)cardStateForInstanceId:(id)cardStateForInstanceId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2;
    r1 = DYMsg(cardStateForInstanceId, @selector(length));
    if (!r1) goto label_0x17fda0;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(dictionaryForKey:), @"tkks.naiwa.cards.states.v2");
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), cardStateForInstanceId);
    r5 = DYMsg(objc_getClass("NSData"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, cardStateForInstanceId);
    if (!(r6 & 1)) goto label_0x17fda8;
    r7 = DYMsg(r4, @selector(length));
    if (!r7) goto label_0x17fdac;
    r8 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r4, 0, 0);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, r4, 0);
    goto label_0x17fdac;
    goto label_0x17fdb4;
    return NSDictionary0__struct;

label_0x17fda0: ;
label_0x17fda8: ;
label_0x17fdac: ;
label_0x17fdb4: ;
    return (id)DYVal();
}

// [0x17fdc4..0x17feb8] // Keys: tkks.naiwa.cards.states.v2
- (void)saveCardState:(id)saveCardState forInstanceId:(id)forInstanceId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v2;
    r1 = DYMsg(forInstanceId, @selector(length));
    if (!r1) goto label_0x17fea8;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, saveCardState, r2, saveCardState, forInstanceId);
    if (!(r3 & 1)) goto label_0x17fea8;
    r4 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), saveCardState, 0, 0);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x17fea4;
    r6 = DYMsg(r4, @selector(length));
    if (r6 > 0x20000) goto label_0x17fea4;
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(dictionaryForKey:), @"tkks.naiwa.cards.states.v2");
    if (!r8) goto label_0x17fe5c;
    r9 = DYMsg(r8, @selector(mutableCopy));
    goto label_0x17fe70;

label_0x17fe5c: ;
    r10 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x17fe70: ;
    r11 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), r4, forInstanceId);
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r12, @selector(setObject:forKey:), v0, @"tkks.naiwa.cards.states.v2");
    return;

label_0x17fea4: ;
label_0x17fea8: ;
    return;
}

// [0x17feb8..0x17febc]
- (id)builtinTemplates {
    return self->_builtinTemplates;
}

// [0x17febc..0x17fed8]
- (void)setBuiltinTemplates:(id)builtinTemplates {
    self->_builtinTemplates = builtinTemplates;
    return;
}


// [0x17ff18..0x17ff64]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d360 != -1) goto label_0x17ff4c;

label_0x17ff34: ;
    return g_data_0x88d358;

label_0x17ff4c: ;
    r1 = DYCallSDK(dispatch_once, 0x88d360, __global_block_0x17ff64);
    goto label_0x17ff34;
    return (id)DYVal();
}

@end
