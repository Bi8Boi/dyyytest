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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"TKKSUnifiedCardsDidChangeNotification" object:arg0[0x20]];
    return r1;
}

#pragma mark - @implementation TKKSUnifiedCardStore

@implementation TKKSUnifiedCardStore

// [0x17dce8..0x17dd40]
- (id)init {
    DYVal r1, r2, r3;
    r1 = [super init];
    if (!r1) goto label_0x17dd34;
    r2 = [(id)r1 buildBuiltinTemplates];
    *(r1 + 0x8) = r2;
    r3 = [(id)r1 migrateInitialInstancesIfNeeded];

label_0x17dd34: ;
    return r1;
}

// [0x17dd40..0x17ddec]
- (id)tpl:(id)tpl name:(id)name summary:(id)summary engine:(id)engine max:(NSUInteger)max h:(double)h {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [[TKKSCardTemplate alloc] init];
    r2 = [(id)r1 setCardId:tpl];
    r3 = [(id)r1 setName:name];
    r4 = [(id)r1 setSummary:summary];
    r5 = [(id)r1 setEngine:engine];
    r6 = [(id)r1 setCategory:@"builtin"];
    r7 = [(id)r1 setMaxInstances:max];
    r8 = [(id)r1 setDefaultHeight:max];
    r9 = [(id)r1 setGlassMode:1];
    return r1;
}

// [0x17ddec..0x17e184]
- (id)buildBuiltinTemplates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x30;
    DYVal stack_chk_guard, v7;
    r1 = [self tpl:@"builtin_daily_native" name:@"原生实景好友日常卡" summary:@"100% 原生天窗实景承载 · 全量好友与精准点击（全页限1张）" engine:@"native" max:1 h:v7];
    r2 = [self tpl:@"builtin_pieces" name:@"Pieces 拍立得画报卡" summary:@"支持无限叠加 · 每张独立标题/双行文案/照片" engine:@"native" max:0 h:v7];
    r3 = [self tpl:@"builtin_bubble_wall" name:@"物理重力气泡头像墙" summary:@"支持无限叠加 · 每张独立 9 格气泡自定义图" engine:@"native" max:0 h:v7];
    r4 = [self tpl:@"builtin_couple_board" name:@"多功能手账纪念日卡" summary:@"支持无限叠加 · 6款主题可同屏混搭、独立昵称/日期/头像" engine:@"native" max:0 h:v7];
    r5 = [self tpl:@"builtin_countdown" name:@"倒计时胶囊条" summary:@"支持无限叠加 · 可同时挂生日/旅行/纪念日多条倒计时" engine:@"native" max:0 h:v7];
    r6 = [self tpl:@"builtin_music_player" name:@"同款在线音乐播放器" summary:@"支持无限叠加 · 在线歌单 / 歌词同步 / 自动补链" engine:@"builtin_music" max:0 h:v7];
    r7 = [self tpl:@"builtin_wave_avatars" name:@"3D 环绕星环头像" summary:@"支持无限叠加 · 3D 椭圆星环动态环绕" engine:@"native" max:0 h:v7];
    r8 = [self tpl:@"builtin_bento_polaroid" name:@"Bento 拼图翻牌卡" summary:@"支持无限叠加 · 拍立得拼图 + 未读速达" engine:@"native" max:0 h:v7];
    r9 = [self tpl:@"builtin_cover_flow" name:@"3D 封面流卡片" summary:@"支持无限叠加 · 立体横滑会话封面流" engine:@"native" max:0 h:v7];
    r10 = [self tpl:@"builtin_postcard_desk" name:@"明信片桌台卡" summary:@"支持无限叠加 · 倾斜明信片叠放桌台" engine:@"native" max:0 h:v7];
    r11 = [self tpl:@"builtin_calendar_diary" name:@"玻璃日历手账本" summary:@"支持无限叠加 · 日历手账与好友互动胶囊" engine:@"native" max:0 h:v7];
    r12 = [self tpl:@"builtin_letter_groups" name:@"分组信纸手风琴卡" summary:@"每组一张波浪切口信纸 · 点开手风琴展开整组会话（全页限1张）" engine:@"native" max:1 h:v7];
    r13 = [self tpl:@"builtin_channel_groups" name:@"分组频道叠卡" summary:@"左侧竖排胶囊选组 · 倾斜彩色叠卡 · 点开整组会话列表（全页限1张）" engine:@"native" max:1 h:v7];
    r14 = [self tpl:@"builtin_rail_groups" name:@"分组侧轨" summary:@"悬浮液态玻璃单字轨选组 · 联动底栏：Duo侧边栏时轨在底部，反之侧边+陀螺仪左右倾切边 · 滑动中央预览（全页限1张）" engine:@"native" max:1 h:v7];
    r15 = [NSArray arrayWithObjects:&local_0x30 count:14];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x17e180;
    return r15;

label_0x17e180: ;
    return (id)DYVal();
}

// [0x17e184..0x17e234]
- (id)newInstanceIdForCardId:(id)newInstanceIdForCardId {
    DYVal r1, r2, r3, r4;
    r1 = [NSDate date];
    r2 = [(id)r1 timeIntervalSince1970];
    r3 = DY_SDK_CALL(arc4random_uniform, 0x186a0, newInstanceIdForCardId);
    r4 = [NSString stringWithFormat:@"uinst_%@_%llu_%u"];
    return r4;
}

// [0x17e234..0x17e440]
- (id)defaultMigratedInstanceDicts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50, local_0x88, local_0xc0;
    DYVal stack_chk_guard, v8;
    r1 = [TKKSConfig shared];
    r2 = [NSMutableArray array];
    r3 = [(id)r1 boardModuleOrder];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0xc0 count:16];
    if (!r4) goto label_0x17e420;

label_0x17e2b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x17e2c8;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] integerValue];
    if (r6 hi 4) goto label_0x17e3bc;
    return ((0x17e2e8 + (0x5c2268[r6] << 2)))(r6);
    r7 = [(id)r1 showDailySkylightCard];
    if ((r7 & 1)) goto label_0x17e314;
    goto label_0x17e3bc;
    r8 = [(id)r1 showCountdownBar];
    if (!r8) goto label_0x17e3bc;

label_0x17e314: ;
    r9 = [self newInstanceIdForCardId:@"builtin_countdown"];
    r10 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x50 count:7];
    r11 = [(id)r2 addObject:r10];
    if ((0 + 1) < r4) goto label_0x17e2bc;
    goto label_0x17e410;
    r12 = [(id)r1 showBubbleWall];
    if ((r12 & 1)) goto label_0x17e314;
    goto label_0x17e3bc;
    r13 = [(id)r1 showCoupleCard];
    if ((r13 & 1)) goto label_0x17e314;
    goto label_0x17e3bc;
    r14 = [(id)r1 showBoardPiecesCard];
    if ((r14 & 1)) goto label_0x17e314;
    goto label_0x17e3bc;
    r15 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0xc0 count:16];
    if (r15) goto label_0x17e2b8;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x17e43c;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"tkks.naiwa.cards.unifiedInstances.v1"];
    if (r2) goto label_0x17e4b0;
    r3 = [self defaultMigratedInstanceDicts];
    r4 = [(id)r1 setObject:r3 forKey:@"tkks.naiwa.cards.unifiedInstances.v1"];

label_0x17e4b0: ;
    return;
}

// [0x17e4bc..0x17e4e8]
- (void)notifyChanged {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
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
    r1 = [TKKSCardRepository shared];
    r2 = [(id)r1 allExternalCards];
    r3 = [(id)r2 count];
    r4 = [NSMutableArray arrayWithCapacity:r3];
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x17e698;

label_0x17e584: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x17e594;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x17e594: ;
    r7 = [[TKKSCardTemplate alloc] init];
    r8 = [v8[0] cardId];
    r9 = [(id)r7 setCardId:r8];
    r10 = [v8[0] name];
    r11 = [(id)r7 setName:r10];
    r12 = [v8[0] summary];
    r13 = [(id)r7 setSummary:r12];
    r14 = [(id)r7 setEngine:@"html"];
    r15 = [v8[0] category];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x17e638;
    r17 = [v8[0] category];
    goto label_0x17e640;

label_0x17e638: ;

label_0x17e640: ;
    r18 = [(id)r7 setCategory:v2];
    if (!r16) goto label_0x17e650;
    r19 = [(id)r7 setMaxInstances:0];
    r20 = [v8[0] defaultHeight];
    r21 = [(id)r7 setDefaultHeight:0];
    r22 = [v8[0] glassMode];
    r23 = [(id)r7 setGlassMode:r22];
    r24 = [(id)r4 addObject:r7];
    if ((0 + 1) < r5) goto label_0x17e588;
    r25 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r25) goto label_0x17e584;
    if ((*stack_chk_guard) != v8) goto label_0x17e6b4;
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
    r1 = [NSMutableArray arrayWithArray:self[0x8]];
    r2 = [self externalOnlyTemplates];
    r3 = [(id)r1 addObjectsFromArray:r2];
    return r1;
}

// [0x17e704..0x17e8c4]
- (id)templateForCardId:(id)templateForCardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = templateForCardId.length;
    if (!r1) goto label_0x17e854;
    r2 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x17e780;

label_0x17e73c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x17e74c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, self[0x8]);

label_0x17e74c: ;
    r4 = [v8[0] cardId];
    r5 = [(id)r4 isEqualToString:templateForCardId];
    if ((r5 & 1)) goto label_0x17e84c;
    if ((0 + 1) < r2) goto label_0x17e740;
    r6 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x17e73c;
    r7 = [TKKSCardRepository shared];
    r8 = [(id)r7 metaForCardId:templateForCardId];
    if (!r8) goto label_0x17e85c;
    r9 = [[TKKSCardTemplate alloc] init];
    r10 = [(id)r8 cardId];
    r11 = [(id)r9 setCardId:r10];
    r12 = [(id)r8 name];
    r13 = [(id)r9 setName:r12];
    r14 = [(id)r8 summary];
    r15 = [(id)r9 setSummary:r14];
    r16 = [(id)r9 setEngine:@"html"];
    r17 = [(id)r8 category];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x17e864;
    r19 = [(id)r8 category];
    goto label_0x17e86c;
    goto label_0x17e8a4;

label_0x17e854: ;
    goto label_0x17e8a8;

label_0x17e85c: ;
    goto label_0x17e8a4;

label_0x17e864: ;
    r20 = [0 setCategory:@"external"];
    if (!r18) goto label_0x17e87c;
    r21 = [0 setMaxInstances:0];
    r22 = [(id)r8 defaultHeight];
    r23 = [0 setDefaultHeight:0];
    r24 = [(id)r8 glassMode];
    r25 = [0 setGlassMode:r24];
    if ((*stack_chk_guard) != v8) goto label_0x17e8c0;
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
    r1 = isPrimaryInstanceId.length;
    if (!r1) goto label_0x17e968;
    r2 = forCardId.length;
    if (!r2) goto label_0x17e968;
    r3 = [self rawInstanceDicts];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x17e960;

label_0x17e918: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x17e928;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] objectForKeyedSubscript:@"cardId"];
    r7 = [(id)r6 isEqualToString:forCardId];
    if (r7) goto label_0x17e970;
    if ((0 + 1) < r4) goto label_0x17e91c;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r8) goto label_0x17e918;

label_0x17e960: ;
    goto label_0x17e98c;

label_0x17e968: ;
    goto label_0x17e990;
    r9 = [(*v8)[0] objectForKeyedSubscript:@"instanceId"];
    r10 = [(id)r9 isEqualToString:isPrimaryInstanceId];
    if ((*stack_chk_guard) != v8) goto label_0x17e9ac;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"tkks.naiwa.cards.unifiedInstances.v1"];
    r3 = [NSMutableArray array];
    r4 = [((r2 == 0) ? NSArray0__struct : r2) countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x17ea9c;

label_0x17ea38: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x17ea48;
    r5 = DY_SDK_CALL(objc_enumerationMutation, ((r2 == 0) ? NSArray0__struct : r2));
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6);
    if (!(r7 & 1)) goto label_0x17ea88;
    r8 = [(*v8)[0] objectForKeyedSubscript:@"cardId"];
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"cardId");
    if (!(r10 & 1)) goto label_0x17ea88;
    r11 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x17ea3c;
    r12 = [((r2 == 0) ? NSArray0__struct : r2) countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r12) goto label_0x17ea38;
    if ((*stack_chk_guard) != (*v8)) goto label_0x17eab8;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setObject:saveRawInstanceDicts forKey:@"tkks.naiwa.cards.unifiedInstances.v1"];
    [self notifyChanged];
    return;
}

// [0x17eb18..0x17edb0]
- (id)instanceFromDict:(id)instanceFromDict {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v2;
    r1 = [[TKKSCardInstance alloc] init];
    r2 = [instanceFromDict objectForKeyedSubscript:@"instanceId"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"instanceId");
    if (!(r4 & 1)) goto label_0x17eb8c;
    r5 = [instanceFromDict objectForKeyedSubscript:@"instanceId"];
    goto label_0x17ebb0;

label_0x17eb8c: ;
    r6 = [instanceFromDict objectForKeyedSubscript:@"cardId"];
    r7 = [(id)r5 newInstanceIdForCardId:r6];
    r8 = [(id)r1 setInstanceId:r7];
    if ((r4 & 1)) goto label_0x17ebc4;
    r9 = [instanceFromDict objectForKeyedSubscript:@"cardId"];
    r10 = [(id)r1 setCardId:r9];
    r11 = [instanceFromDict objectForKeyedSubscript:@"legacy"];
    r12 = [(id)r11 boolValue];
    r13 = [(id)r1 setUsesLegacyConfig:r12];
    r14 = [instanceFromDict objectForKeyedSubscript:@"h"];
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, r14, @selector(doubleValue), @"h");
    if (!(r15 & 1)) goto label_0x17ec68;
    r16 = [instanceFromDict objectForKeyedSubscript:@"h"];
    r17 = [(id)r16 doubleValue];
    goto label_0x17ec6c;

label_0x17ec68: ;

label_0x17ec6c: ;
    r18 = [(id)r1 setCustomHeight:v2];
    if (!(r15 & 1)) goto label_0x17ec7c;
    r19 = [instanceFromDict objectForKeyedSubscript:@"w"];
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, r19, @selector(doubleValue), @"w");
    if (!(r20 & 1)) goto label_0x17ecc8;
    r21 = [instanceFromDict objectForKeyedSubscript:@"w"];
    r22 = [(id)r21 doubleValue];
    goto label_0x17eccc;
    r23 = [(id)r1 setWidthPercent:@"w"];
    r24 = [instanceFromDict objectForKeyedSubscript:@"glass"];
    if (!r24) goto label_0x17ed2c;
    r25 = [instanceFromDict objectForKeyedSubscript:@"glass"];
    r26 = [(id)r25 boolValue];
    goto label_0x17ed30;

label_0x17ed2c: ;

label_0x17ed30: ;
    r27 = [(id)r1 setGlassMode:v2];
    if (!r24) goto label_0x17ed40;
    r28 = [instanceFromDict objectForKeyedSubscript:@"cfg"];
    r29 = [NSDictionary class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r29, @"cfg");
    if (!(r30 & 1)) goto label_0x17ed88;
    r31 = [instanceFromDict objectForKeyedSubscript:@"cfg"];
    goto label_0x17ed8c;
    r32 = [(id)r1 setNativeConfig:NSDictionary0__struct];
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
    r1 = [NSMutableArray array];
    r2 = [self rawInstanceDicts];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r3) goto label_0x17ee70;

label_0x17ee00: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x17ee10;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] objectForKeyedSubscript:@"cardId"];
    r6 = [self templateForCardId:r5];
    if (!r6) goto label_0x17ee5c;
    r7 = [self instanceFromDict:(*v8)[0]];
    r8 = [(id)r1 addObject:r7];
    if ((0 + 1) < r3) goto label_0x17ee04;
    r9 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x17ee00;
    if ((*stack_chk_guard) != (*v8)) goto label_0x17ee88;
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
    r1 = [self rawInstanceDicts];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x17ef10;

label_0x17eec8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x17eed8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] objectForKeyedSubscript:@"cardId"];
    r5 = [(id)r4 isEqualToString:instanceCountForCardId];
    if ((0 + 1) < r2) goto label_0x17eecc;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x17eec8;
    goto label_0x17ef14;

label_0x17ef10: ;
    if ((*stack_chk_guard) != v8) goto label_0x17ef30;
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
    r1 = [self templateForCardId:canAddMoreOfCardId];
    if (!r1) goto label_0x17ef88;
    r2 = [(id)r1 maxInstances];
    if (!r2) goto label_0x17ef90;
    r3 = [self instanceCountForCardId:canAddMoreOfCardId];
    r4 = [(id)r1 maxInstances];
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
    r1 = [defaultFreshNativeConfigForCardId isEqualToString:@"builtin_couple_board"];
    if (!r1) goto label_0x17f0d4;
    r2 = [NSNumber numberWithInteger:@"builtin_couple_board"];
    r3 = [NSString stringWithFormat:@"好友 %lu"];
    r4 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:&local_0x68 count:8];
    goto label_0x17f1c4;

label_0x17f0d4: ;
    r5 = [defaultFreshNativeConfigForCardId isEqualToString:@"builtin_countdown"];
    if (!r5) goto label_0x17f134;
    r6 = [NSString stringWithFormat:@"特别日子 #%lu"];
    goto label_0x17f1b4;

label_0x17f134: ;
    r7 = [defaultFreshNativeConfigForCardId isEqualToString:@"builtin_pieces"];
    if (!r7) goto label_0x17f1ec;
    r8 = [NSString stringWithFormat:@"Pieces #%lu"];

label_0x17f1b4: ;
    r9 = [(id)v0 dictionaryWithObjects:v2 forKeys:v3 count:v4];
    if ((*stack_chk_guard) != v8) goto label_0x17f1f4;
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
    r1 = [self canAddMoreOfCardId:addInstanceOfCardId];
    if (!r1) goto label_0x17f248;
    r2 = [self instanceCountForCardId:addInstanceOfCardId];
    if (!r2) goto label_0x17f250;
    r3 = [self defaultFreshNativeConfigForCardId:addInstanceOfCardId count:r2];
    goto label_0x17f254;

label_0x17f248: ;
    goto label_0x17f388;

label_0x17f254: ;
    r4 = [0 newInstanceIdForCardId:addInstanceOfCardId];
    r5 = [NSNumber numberWithBool:(r2 == 0)];
    r6 = [0 templateForCardId:addInstanceOfCardId];
    r7 = [(id)r6 glassMode];
    r8 = [NSNumber numberWithBool:r7];
    r9 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x8 count:7];
    r10 = [0 rawInstanceDicts];
    r11 = [(id)r10 addObject:r9];
    r12 = [0 saveRawInstanceDicts:r10];
    r13 = [0 instanceFromDict:r9];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x17f3b0;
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
    r1 = [self rawInstanceDicts];
    r2 = [(id)r1 count];
    if (duplicateInstanceAtIndex >= r2) goto label_0x17f4a0;
    r3 = [(id)r1 objectAtIndexedSubscript:duplicateInstanceAtIndex];
    r4 = [(id)r3 objectForKeyedSubscript:@"cardId"];
    r5 = [self canAddMoreOfCardId:r4];
    if (!r5) goto label_0x17f4a8;
    r6 = [(id)r1 objectAtIndexedSubscript:duplicateInstanceAtIndex];
    r7 = [(id)r6 mutableCopy];
    r8 = [self newInstanceIdForCardId:r4];
    r9 = [(id)r7 setObject:r8 forKeyedSubscript:@"instanceId"];
    r10 = [(id)r7 setObject:kCFBooleanFalse forKeyedSubscript:@"legacy"];
    r11 = [(id)r7 objectForKeyedSubscript:@"cfg"];
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"cfg", @"legacy");
    if (!(r13 & 1)) goto label_0x17f4b0;
    r14 = [(id)r7 objectForKeyedSubscript:@"cfg"];
    goto label_0x17f4b4;

label_0x17f4a0: ;
    goto label_0x17f524;

label_0x17f4a8: ;
    goto label_0x17f520;
    r15 = NSDictionary0__struct.count;
    if (r15) goto label_0x17f4f4;
    r16 = [0 instanceCountForCardId:r4];
    r17 = [0 defaultFreshNativeConfigForCardId:r4 count:r16];
    r18 = [(id)r7 setObject:r17 forKeyedSubscript:@"cfg"];

label_0x17f4f4: ;
    r19 = [(id)r1 insertObject:r7 atIndex:(duplicateInstanceAtIndex + 1)];
    r20 = [0 saveRawInstanceDicts:r1];
    r21 = [0 instanceFromDict:r7];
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
    r1 = cleanupInstanceArtifacts.length;
    if (!r1) goto label_0x17f5ec;
    r2 = [TKKSCardMediaServer shared];
    r3 = [(id)r2 cleanupMediaForInstanceId:cleanupInstanceArtifacts];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 dictionaryForKey:@"tkks.naiwa.cards.states.v2"];
    r6 = [(id)r5 objectForKeyedSubscript:cleanupInstanceArtifacts];
    if (!r6) goto label_0x17f5e8;
    r7 = [(id)r5 mutableCopy];
    r8 = [(id)r7 removeObjectForKey:cleanupInstanceArtifacts];
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 setObject:r7 forKey:@"tkks.naiwa.cards.states.v2"];

label_0x17f5ec: ;
    return;

label_0x17f5e8: ;
    return;
}

// [0x17f5f8..0x17f678]
- (void)removeInstanceAtIndex:(NSUInteger)removeInstanceAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self rawInstanceDicts];
    r2 = [(id)r1 count];
    if (removeInstanceAtIndex >= r2) goto label_0x17f66c;
    r3 = [(id)r1 objectAtIndexedSubscript:removeInstanceAtIndex];
    r4 = [(id)r3 objectForKeyedSubscript:@"instanceId"];
    r5 = [(id)r1 removeObjectAtIndex:removeInstanceAtIndex];
    r6 = [self cleanupInstanceArtifacts:r4];
    r7 = [self saveRawInstanceDicts:r1];

label_0x17f66c: ;
    return;
}

// [0x17f678..0x17f7b0]
- (void)removeAllInstancesOfCardId:(id)removeAllInstancesOfCardId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = removeAllInstancesOfCardId.length;
    if (!r1) goto label_0x17f798;
    r2 = [self rawInstanceDicts];
    r3 = [(id)r2 count];
    r4 = [NSMutableArray arrayWithCapacity:r3];
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x17f78c;

label_0x17f6f0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x17f704;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r7 = [(*v8)[0] objectForKeyedSubscript:@"cardId"];
    r8 = [(id)r7 isEqualToString:removeAllInstancesOfCardId];
    if (!r8) goto label_0x17f754;
    r9 = [(*v8)[0] objectForKeyedSubscript:@"instanceId"];
    r10 = [self cleanupInstanceArtifacts:r9];
    goto label_0x17f75c;

label_0x17f754: ;
    r11 = [(id)r4 addObject:r9];
    if ((0 + 1) < r5) goto label_0x17f6f8;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r12) goto label_0x17f6f0;
    if (!(1 & 1)) goto label_0x17f790;
    r13 = [(id)r2 saveRawInstanceDicts:&local_0x10];
    goto label_0x17f790;
    if ((*stack_chk_guard) != v8) goto label_0x17f7ac;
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
    r1 = [self rawInstanceDicts];
    r2 = [(id)r1 count];
    if (moveInstanceAtIndex >= r2) goto label_0x17f828;
    r3 = [(id)r1 count];
    if (moveInstanceAtIndex >= toIndex) goto label_0x17f828;
    r4 = [(id)r1 objectAtIndexedSubscript:moveInstanceAtIndex];
    r5 = [(id)r1 removeObjectAtIndex:moveInstanceAtIndex];
    r6 = [(id)r1 insertObject:r4 atIndex:toIndex];
    r7 = [self saveRawInstanceDicts:r1];

label_0x17f828: ;
    return;
}

// [0x17f834..0x17f864]
- (void)resetToDefaultBoardInstances {
    DYVal r1, r2;
    r1 = [self defaultMigratedInstanceDicts];
    r2 = [self saveRawInstanceDicts:r1];
    return;
}

// [0x17f864..0x17f968]
- (id)nativeConfigForInstanceId:(id)nativeConfigForInstanceId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = nativeConfigForInstanceId.length;
    if (!r1) goto label_0x17f930;
    r2 = [self rawInstanceDicts];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r3) goto label_0x17f938;

label_0x17f8b0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x17f8c0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] objectForKeyedSubscript:@"instanceId"];
    r6 = [(id)r5 isEqualToString:nativeConfigForInstanceId];
    if (r6) goto label_0x17f8f8;
    if ((0 + 1) < r3) goto label_0x17f8b4;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r7) goto label_0x17f8b0;
    goto label_0x17f948;
    r8 = [(*v8)[0] objectForKeyedSubscript:@"cfg"];
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"cfg", &local_0x40);
    if (!(r10 & 1)) goto label_0x17f940;
    r11 = [(*v8)[0] objectForKeyedSubscript:@"cfg"];
    goto label_0x17f944;
    goto label_0x17f94c;
    goto label_0x17f948;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x17f964;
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
    r1 = forInstanceId.length;
    if (!r1) goto label_0x17faac;
    r2 = updateNativeConfig.count;
    if (!r2) goto label_0x17faac;
    r3 = [self rawInstanceDicts];
    r4 = [(id)r3 count];
    if (0 >= r4) goto label_0x17faa8;
    r5 = [(id)r3 objectAtIndexedSubscript:0];
    r6 = [(id)r5 objectForKeyedSubscript:@"instanceId"];
    r7 = [(id)r6 isEqualToString:forInstanceId];
    if (r7) goto label_0x17f9f8;
    goto label_0x17f9b0;
    r8 = [(id)r3 objectAtIndexedSubscript:(0 + 1)];
    r9 = [(id)r8 mutableCopy];
    r10 = [(id)r9 objectForKeyedSubscript:@"cfg"];
    r11 = [NSDictionary class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"cfg", forInstanceId);
    if (!(r12 & 1)) goto label_0x17fa4c;
    r13 = [(id)r9 objectForKeyedSubscript:@"cfg"];
    r14 = [(id)r13 mutableCopy];
    goto label_0x17fa64;

label_0x17fa4c: ;
    r15 = [NSMutableDictionary dictionary];
    r16 = [(id)r15 addEntriesFromDictionary:updateNativeConfig];
    r17 = [(id)r9 setObject:r15 forKeyedSubscript:@"cfg"];
    r18 = [(id)r9 setObject:kCFBooleanFalse forKeyedSubscript:@"legacy"];
    r19 = [(id)r3 setObject:r9 atIndexedSubscript:(0 + 1)];
    r20 = [self saveRawInstanceDicts:r3];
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
    r1 = customHeight.length;
    if (!r1) goto label_0x17fbe0;
    r2 = [self rawInstanceDicts];
    r3 = [(id)r2 count];
    if (0 >= r3) goto label_0x17fbdc;
    r4 = [(id)r2 objectAtIndexedSubscript:0];
    r5 = [(id)r4 objectForKeyedSubscript:@"instanceId"];
    r6 = [(id)r5 isEqualToString:customHeight];
    if (r6) goto label_0x17fb3c;
    goto label_0x17faf8;
    r7 = [(id)r2 objectAtIndexedSubscript:(0 + 1)];
    r8 = [(id)r7 mutableCopy];
    if (d9 < 0.0) goto label_0x17fb88;
    r9 = [NSNumber numberWithDouble:customHeight];
    r10 = [(id)r8 setObject:r9 forKeyedSubscript:@"h"];

label_0x17fb88: ;
    if (d8 < 50) goto label_0x17fbc8;
    r11 = [NSNumber numberWithDouble:100];
    r12 = [(id)r8 setObject:r11 forKeyedSubscript:@"w"];
    r13 = [(id)r2 setObject:r8 atIndexedSubscript:(0 + 1)];
    r14 = [self saveRawInstanceDicts:r2];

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
    r1 = forInstanceId.length;
    if (!r1) goto label_0x17fcd8;
    r2 = [self rawInstanceDicts];
    r3 = [(id)r2 count];
    if (0 >= r3) goto label_0x17fcd4;
    r4 = [(id)r2 objectAtIndexedSubscript:0];
    r5 = [(id)r4 objectForKeyedSubscript:@"instanceId"];
    r6 = [(id)r5 isEqualToString:forInstanceId];
    if (r6) goto label_0x17fc78;
    goto label_0x17fc30;
    r7 = [(id)r2 objectAtIndexedSubscript:(0 + 1)];
    r8 = [(id)r7 mutableCopy];
    r9 = [NSNumber numberWithBool:glassMode];
    r10 = [(id)r8 setObject:r9 forKeyedSubscript:@"glass"];
    r11 = [(id)r2 setObject:r8 atIndexedSubscript:(0 + 1)];
    r12 = [self saveRawInstanceDicts:r2];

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
    r1 = cardStateForInstanceId.length;
    if (!r1) goto label_0x17fda0;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 dictionaryForKey:@"tkks.naiwa.cards.states.v2"];
    r4 = [(id)r3 objectForKeyedSubscript:cardStateForInstanceId];
    r5 = [NSData class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, cardStateForInstanceId);
    if (!(r6 & 1)) goto label_0x17fda8;
    r7 = [(id)r4 length];
    if (!r7) goto label_0x17fdac;
    r8 = [NSJSONSerialization JSONObjectWithData:r4 options:0 error:0];
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, r4, 0);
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
    r1 = forInstanceId.length;
    if (!r1) goto label_0x17fea8;
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, saveCardState, r2, saveCardState, forInstanceId);
    if (!(r3 & 1)) goto label_0x17fea8;
    r4 = [NSJSONSerialization dataWithJSONObject:saveCardState options:0 error:0];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x17fea4;
    r6 = [(id)r4 length];
    if (r6 hi 0x20000) goto label_0x17fea4;
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 dictionaryForKey:@"tkks.naiwa.cards.states.v2"];
    if (!r8) goto label_0x17fe5c;
    r9 = [(id)r8 mutableCopy];
    goto label_0x17fe70;

label_0x17fe5c: ;
    r10 = [NSMutableDictionary dictionary];

label_0x17fe70: ;
    r11 = [(id)v0 setObject:r4 forKeyedSubscript:forInstanceId];
    r12 = NSUserDefaults.standardUserDefaults;
    r13 = [(id)r12 setObject:v0 forKey:@"tkks.naiwa.cards.states.v2"];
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

// [0x17fed8..0x17fedc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x17ff18..0x17ff64]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d360 != -1) goto label_0x17ff4c;

label_0x17ff34: ;
    return g_data_0x88d358;

label_0x17ff4c: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d360, __global_block_0x17ff64);
    goto label_0x17ff34;
    return (id)DYVal();
}

@end
