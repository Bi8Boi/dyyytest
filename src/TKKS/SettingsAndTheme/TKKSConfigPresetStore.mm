// ============================================================================
//  TKKSConfigPresetStore.mm
//  Subsystem : TKKS / SettingsAndTheme
//  Hierarchy : TKKSConfigPresetStore : NSObject
//  Layout    : Binary Class @ 0x8822d0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 15 methods, 2 helper/hook funcs
//  Pref Keys : tkks.naiwa.cards.unifiedInstances.v1, tkks.naiwa.config.activePresetId.v1, tkks.naiwa.config.presets.v1
//  Class Refs: DAIInsDialogAction, DAITheme, NSArray, NSCharacterSet, NSDate, NSDictionary, NSMutableArray, NSNotificationCenter (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x049ddc..0x049e5c] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x049ddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"TKKSUnifiedCardsDidChangeNotification" object:0];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 postNotificationName:@"TKKSConfigDidChangeNotification" object:arg0[0x20]];
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 postNotificationName:@"TKKSConfigPresetsDidChangeNotification" object:arg0[0x28]];
    return r5;
}

// [0x049e5c..0x049e94] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x049e5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"TKKSConfigPresetsDidChangeNotification" object:arg0[0x20]];
    return r1;
}

#pragma mark - @implementation TKKSConfigPresetStore

@implementation TKKSConfigPresetStore

// [0x048a20..0x048d84] // Keys: tkks.naiwa.cards.unifiedInstances.v1
- (id)captureCurrentSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x40, local_0xb8;
    DYVal stack_chk_guard, v1;
    double d0 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 arrayForKey:@"tkks.naiwa.cards.unifiedInstances.v1"];
    r4 = [(id)r1 customTextColorHex];
    r5 = [(id)r1 headerMode];
    r6 = [NSNumber numberWithInteger:r5];
    r7 = [(id)r1 hideBuiltinMessageGroups];
    r8 = [NSNumber numberWithBool:r7];
    r9 = [(id)r1 profileMode];
    r10 = [NSNumber numberWithInteger:r9];
    r11 = [(id)r1 userDetailStyle];
    r12 = [NSNumber numberWithInteger:r11];
    r13 = [(id)r1 userDetailSyncWithProfile];
    r14 = [NSNumber numberWithBool:r13];
    r15 = [(id)r1 userDetailProfileMode];
    r16 = [NSNumber numberWithInteger:r15];
    r17 = [(id)r1 appearanceMode];
    r18 = [NSNumber numberWithInteger:r17];
    r19 = [(id)r1 liquidGlassMode];
    r20 = [NSNumber numberWithInteger:r19];
    r21 = [(id)r1 backgroundBlurIntensity];
    r22 = [NSNumber numberWithDouble:d0];
    r23 = [(id)r1 chatGlassEnabled];
    r24 = [NSNumber numberWithBool:r23];
    r25 = [(id)r1 chatStyle];
    r26 = [NSNumber numberWithInteger:r25];
    r27 = [(id)r1 chatMessageStyleEnabled];
    r28 = [NSNumber numberWithBool:r27];
    r29 = [(id)r1 commentStyle];
    r30 = [NSNumber numberWithInteger:r29];
    r31 = [NSDictionary dictionaryWithObjects:&local_0xb8 forKeys:&local_0x40 count:15];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x048d80;
    return r31;

label_0x048d80: ;
    return (id)DYVal();
}

// [0x048d84..0x048e80]
- (id)summaryForSnapshot:(id)summaryForSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [summaryForSnapshot objectForKeyedSubscript:@"unifiedInstances"];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"unifiedInstances");
    if (!(r3 & 1)) goto label_0x048ddc;
    r4 = [summaryForSnapshot objectForKeyedSubscript:@"unifiedInstances"];
    goto label_0x048de0;
    r5 = [summaryForSnapshot objectForKeyedSubscript:@"hideBuiltinMessageGroups"];
    r6 = [(id)r5 boolValue];
    r7 = [summaryForSnapshot objectForKeyedSubscript:@"profileMode"];
    r8 = [(id)r7 integerValue];
    r9 = NSArray0__struct.count;
    r10 = [NSString stringWithFormat:@"%lu 张卡片 · %@ · 主页 P%ld"];
    return r10;

label_0x048ddc: ;
label_0x048de0: ;
    return (id)DYVal();
}

// [0x048e80..0x048f8c] // Keys: tkks.naiwa.config.presets.v1
- (id)rawPresetDicts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v1, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"tkks.naiwa.config.presets.v1"];
    r3 = [NSMutableArray array];
    r4 = [((r2 == 0) ? NSArray0__struct : r2) countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x048f6c;

label_0x048f08: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x048f18;
    r5 = DY_SDK_CALL(objc_enumerationMutation, ((r2 == 0) ? NSArray0__struct : r2));
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6);
    if (!(r7 & 1)) goto label_0x048f58;
    r8 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"id");
    if (!(r10 & 1)) goto label_0x048f58;
    r11 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x048f0c;
    r12 = [((r2 == 0) ? NSArray0__struct : r2) countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r12) goto label_0x048f08;
    if ((*stack_chk_guard) != (*v8)) goto label_0x048f88;
    return r3;

label_0x048f88: ;

label_0x048f0c: ;
label_0x048f18: ;
label_0x048f58: ;
label_0x048f6c: ;
    return (id)DYVal();
}

// [0x048f8c..0x048ffc] // Keys: tkks.naiwa.config.presets.v1
- (void)saveRawPresetDicts:(id)saveRawPresetDicts {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v1;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setObject:saveRawPresetDicts forKey:@"tkks.naiwa.config.presets.v1"];
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, saveRawPresetDicts, @"tkks.naiwa.config.presets.v1");
    return;
}

// [0x048ffc..0x0491d0]
- (id)presetFromDict:(id)presetFromDict {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2;
    r1 = [[TKKSConfigPreset alloc] init];
    r2 = [presetFromDict objectForKeyedSubscript:@"id"];
    r3 = [(id)r1 setPresetId:((r2 == 0) ? @"" : r2)];
    r4 = [presetFromDict objectForKeyedSubscript:@"name"];
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"name");
    if (!(r6 & 1)) goto label_0x0490a0;
    r7 = [presetFromDict objectForKeyedSubscript:@"name"];
    goto label_0x0490a8;

label_0x0490a0: ;
    r8 = [(id)r1 setName:@"未命名方案"];
    if (!(r6 & 1)) goto label_0x0490b8;
    r9 = [presetFromDict objectForKeyedSubscript:@"updatedAt"];
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, @selector(doubleValue), @"updatedAt");
    if (!(r10 & 1)) goto label_0x04910c;
    r11 = [presetFromDict objectForKeyedSubscript:@"updatedAt"];
    r12 = [(id)r11 doubleValue];
    goto label_0x049110;

label_0x04910c: ;

label_0x049110: ;
    r13 = [(id)r1 setUpdatedAt:v2];
    if (!(r10 & 1)) goto label_0x049120;
    r14 = [presetFromDict objectForKeyedSubscript:@"snapshot"];
    r15 = [NSDictionary class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"snapshot");
    if (!(r16 & 1)) goto label_0x049178;
    r17 = [presetFromDict objectForKeyedSubscript:@"snapshot"];
    goto label_0x04917c;
    r18 = [(id)r1 setSnapshot:NSDictionary0__struct];
    if (!(r16 & 1)) goto label_0x04918c;
    r19 = [(id)r1 snapshot];
    r20 = [self summaryForSnapshot:r19];
    r21 = [(id)r1 setSummary:r20];
    return r1;

label_0x0490a8: ;
label_0x0490b8: ;
label_0x049120: ;
label_0x049178: ;
label_0x04917c: ;
label_0x04918c: ;
    return (id)DYVal();
}

// [0x0491d0..0x049274]
- (id)allPresets {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [self rawPresetDicts];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x049258;

label_0x049218: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x049228;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [self presetFromDict:(*v8)[0]];
    r6 = [(id)r1 addObject:r5];
    if ((0 + 1) < r3) goto label_0x04921c;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x049218;
    if ((*stack_chk_guard) != (*v8)) goto label_0x049270;
    return r1;

label_0x049270: ;

label_0x04921c: ;
label_0x049228: ;
label_0x049258: ;
    return (id)DYVal();
}

// [0x049274..0x0492b8] // Keys: tkks.naiwa.config.activePresetId.v1
- (id)activePresetId {
    DYVal r1, r2;
    DYVal v1;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"tkks.naiwa.config.activePresetId.v1"];
    return r2;
}

// [0x0492b8..0x049368]
- (id)presetForId:(id)presetForId {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = presetForId.length;
    if (!r1) goto label_0x049348;
    r2 = [self allPresets];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x049334;

label_0x0492f4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x049304;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] presetId];
    r6 = [(id)r5 isEqualToString:presetForId];
    if ((r6 & 1)) goto label_0x04933c;
    if ((0 + 1) < r3) goto label_0x0492f8;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0492f4;

label_0x049334: ;
    goto label_0x049340;
    goto label_0x04934c;

label_0x049348: ;
    if ((*stack_chk_guard) != v8) goto label_0x049364;
    return 0;

label_0x049364: ;

label_0x0492f8: ;
label_0x049304: ;
label_0x04933c: ;
label_0x049340: ;
label_0x04934c: ;
    return (id)DYVal();
}

// [0x049368..0x049554] // Keys: tkks.naiwa.config.activePresetId.v1
- (id)saveCurrentAsNewPresetNamed:(id)saveCurrentAsNewPresetNamed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x18, local_0x38;
    DYVal stack_chk_guard, v1;
    double d0 = 0.0;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [saveCurrentAsNewPresetNamed stringByTrimmingCharactersInSet:r1];
    r3 = [self rawPresetDicts];
    r4 = [(id)r2 length];
    if (r4) goto label_0x0493f8;
    r5 = [(id)r3 count];
    r6 = [NSString stringWithFormat:@"方案 %lu"];

label_0x0493f8: ;
    r7 = [NSDate date];
    r8 = [(id)r7 timeIntervalSince1970];
    r9 = DY_SDK_CALL(arc4random_uniform, 0x2710);
    r10 = [NSString stringWithFormat:@"preset_%llu_%u"];
    r11 = [NSDate date];
    r12 = [(id)r11 timeIntervalSince1970];
    r13 = [NSNumber numberWithDouble:(d0 * 1000)];
    r14 = [self captureCurrentSnapshot];
    r15 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x18 count:4];
    r16 = [(id)r3 addObject:r15];
    r17 = NSUserDefaults.standardUserDefaults;
    r18 = [(id)r17 setObject:r10 forKey:@"tkks.naiwa.config.activePresetId.v1"];
    r19 = [self saveRawPresetDicts:r3];
    r20 = [self presetFromDict:r15];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x049550;
    return r20;

label_0x049550: ;
    return (id)DYVal();
}

// [0x049554..0x0496a0] // Keys: tkks.naiwa.config.activePresetId.v1
- (void)overwritePresetWithId:(id)id_1 {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v1;
    r1 = id_1.length;
    if (!r1) goto label_0x049694;
    r2 = [self rawPresetDicts];
    r3 = [(id)r2 count];
    if (0 >= r3) goto label_0x049690;
    r4 = [(id)r2 objectAtIndexedSubscript:0];
    r5 = [(id)r4 objectForKeyedSubscript:@"id"];
    r6 = [(id)r5 isEqualToString:id_1];
    if (r6) goto label_0x0495d4;
    goto label_0x049590;
    r7 = [(id)r2 objectAtIndexedSubscript:(0 + 1)];
    r8 = [(id)r7 mutableCopy];
    r9 = [NSDate date];
    r10 = [(id)r9 timeIntervalSince1970];
    r11 = [NSNumber numberWithDouble:id_1];
    r12 = [(id)r8 setObject:r11 forKeyedSubscript:@"updatedAt"];
    r13 = [self captureCurrentSnapshot];
    r14 = [(id)r8 setObject:r13 forKeyedSubscript:@"snapshot"];
    r15 = [(id)r2 setObject:r8 atIndexedSubscript:(0 + 1)];
    r16 = NSUserDefaults.standardUserDefaults;
    r17 = [(id)r16 setObject:id_1 forKey:@"tkks.naiwa.config.activePresetId.v1"];
    r18 = [self saveRawPresetDicts:r2];

label_0x049694: ;
    return;

label_0x049590: ;
label_0x0495d4: ;
label_0x049690: ;
    return;
}

// [0x0496a0..0x0497a8]
- (void)renamePresetWithId:(id)id_1 toName:(id)toName {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [toName stringByTrimmingCharactersInSet:r1];
    r3 = id_1.length;
    if (!r3) goto label_0x049794;
    r4 = [(id)r2 length];
    if (!r4) goto label_0x049794;
    r5 = [self rawPresetDicts];
    r6 = [(id)r5 count];
    if (0 >= r6) goto label_0x049790;
    r7 = [(id)r5 objectAtIndexedSubscript:0];
    r8 = [(id)r7 objectForKeyedSubscript:@"id"];
    r9 = [(id)r8 isEqualToString:id_1];
    if (r9) goto label_0x049754;
    goto label_0x049710;
    r10 = [(id)r5 objectAtIndexedSubscript:(0 + 1)];
    r11 = [(id)r10 mutableCopy];
    r12 = [(id)r11 setObject:r2 forKeyedSubscript:@"name"];
    r13 = [(id)r5 setObject:r11 atIndexedSubscript:(0 + 1)];
    r14 = [self saveRawPresetDicts:r5];
    return;

label_0x049710: ;
label_0x049754: ;
label_0x049790: ;
label_0x049794: ;
    return;
}

// [0x0497a8..0x049888] // Keys: tkks.naiwa.config.activePresetId.v1
- (void)deletePresetWithId:(id)id_1 {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v1;
    r1 = id_1.length;
    if (!r1) goto label_0x04987c;
    r2 = [self rawPresetDicts];
    r3 = [(id)r2 count];
    if (0 >= r3) goto label_0x049878;
    r4 = [(id)r2 objectAtIndexedSubscript:0];
    r5 = [(id)r4 objectForKeyedSubscript:@"id"];
    r6 = [(id)r5 isEqualToString:id_1];
    if (r6) goto label_0x049828;
    goto label_0x0497e4;
    r7 = [(id)r2 removeObjectAtIndex:(0 + 1)];
    r8 = [self activePresetId];
    r9 = [(id)r8 isEqualToString:id_1];
    if (!r9) goto label_0x049870;
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [(id)r10 removeObjectForKey:@"tkks.naiwa.config.activePresetId.v1"];
    r12 = [self saveRawPresetDicts:r2];

label_0x04987c: ;
    return;

label_0x0497e4: ;
label_0x049828: ;
label_0x049870: ;
label_0x049878: ;
    return;
}

// [0x049888..0x049ddc] // Keys: tkks.naiwa.cards.unifiedInstances.v1, tkks.naiwa.config.activePresetId.v1
- (BOOL)applyPresetWithId:(id)id_1 {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal local_0x0;
    DYVal v1;
    r1 = [self presetForId:id_1];
    if (!r1) goto label_0x049dc4;
    r2 = [(id)r1 snapshot];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x049dc4;
    r4 = [(id)r1 snapshot];
    r5 = [TKKSConfig shared];
    r6 = [(id)r4 objectForKeyedSubscript:@"unifiedInstances"];
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"unifiedInstances");
    if (!(r8 & 1)) goto label_0x04996c;
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r4 objectForKeyedSubscript:@"unifiedInstances"];
    r11 = [(id)r9 setObject:r10 forKey:@"tkks.naiwa.cards.unifiedInstances.v1"];

label_0x04996c: ;
    r12 = [(id)r4 objectForKeyedSubscript:@"headerMode"];
    if (!r12) goto label_0x0499b4;
    r13 = [(id)r4 objectForKeyedSubscript:@"headerMode"];
    r14 = [(id)r13 integerValue];
    r15 = [(id)r5 setHeaderMode:r14];

label_0x0499b4: ;
    r16 = [(id)r4 objectForKeyedSubscript:@"hideBuiltinMessageGroups"];
    if (!r16) goto label_0x0499fc;
    r17 = [(id)r4 objectForKeyedSubscript:@"hideBuiltinMessageGroups"];
    r18 = [(id)r17 boolValue];
    r19 = [(id)r5 setHideBuiltinMessageGroups:r18];

label_0x0499fc: ;
    r20 = [(id)r4 objectForKeyedSubscript:@"profileMode"];
    if (!r20) goto label_0x049a44;
    r21 = [(id)r4 objectForKeyedSubscript:@"profileMode"];
    r22 = [(id)r21 integerValue];
    r23 = [(id)r5 setProfileMode:r22];

label_0x049a44: ;
    r24 = [(id)r4 objectForKeyedSubscript:@"userDetailStyle"];
    if (!r24) goto label_0x049a8c;
    r25 = [(id)r4 objectForKeyedSubscript:@"userDetailStyle"];
    r26 = [(id)r25 integerValue];
    r27 = [(id)r5 setUserDetailStyle:r26];

label_0x049a8c: ;
    r28 = [(id)r4 objectForKeyedSubscript:@"userDetailSyncWithProfile"];
    if (!r28) goto label_0x049ad4;
    r29 = [(id)r4 objectForKeyedSubscript:@"userDetailSyncWithProfile"];
    r30 = [(id)r29 boolValue];
    r31 = [(id)r5 setUserDetailSyncWithProfile:r30];

label_0x049ad4: ;
    r32 = [(id)r4 objectForKeyedSubscript:@"userDetailProfileMode"];
    if (!r32) goto label_0x049b1c;
    r33 = [(id)r4 objectForKeyedSubscript:@"userDetailProfileMode"];
    r34 = [(id)r33 integerValue];
    r35 = [(id)r5 setUserDetailProfileMode:r34];

label_0x049b1c: ;
    r36 = [(id)r4 objectForKeyedSubscript:@"globalThemeHex"];
    r37 = [NSString class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37, @"globalThemeHex");
    if (!(r38 & 1)) goto label_0x049b6c;
    r39 = [(id)r4 objectForKeyedSubscript:@"globalThemeHex"];
    r40 = [(id)r5 setCustomTextColorHex:r39];

label_0x049b6c: ;
    r41 = [(id)r4 objectForKeyedSubscript:@"appearanceMode"];
    if (!r41) goto label_0x049bb4;
    r42 = [(id)r4 objectForKeyedSubscript:@"appearanceMode"];
    r43 = [(id)r42 integerValue];
    r44 = [(id)r5 setAppearanceMode:r43];

label_0x049bb4: ;
    r45 = [(id)r4 objectForKeyedSubscript:@"liquidGlassMode"];
    if (!r45) goto label_0x049bfc;
    r46 = [(id)r4 objectForKeyedSubscript:@"liquidGlassMode"];
    r47 = [(id)r46 integerValue];
    r48 = [(id)r5 setLiquidGlassMode:r47];

label_0x049bfc: ;
    r49 = [(id)r4 objectForKeyedSubscript:@"backgroundBlurIntensity"];
    if (!r49) goto label_0x049c44;
    r50 = [(id)r4 objectForKeyedSubscript:@"backgroundBlurIntensity"];
    r51 = [(id)r50 doubleValue];
    r52 = [(id)r5 setBackgroundBlurIntensity:@"backgroundBlurIntensity"];

label_0x049c44: ;
    r53 = [(id)r4 objectForKeyedSubscript:@"chatGlassEnabled"];
    if (!r53) goto label_0x049c8c;
    r54 = [(id)r4 objectForKeyedSubscript:@"chatGlassEnabled"];
    r55 = [(id)r54 boolValue];
    r56 = [(id)r5 setChatGlassEnabled:r55];

label_0x049c8c: ;
    r57 = [(id)r4 objectForKeyedSubscript:@"chatMessageStyleEnabled"];
    if (!r57) goto label_0x049cd4;
    r58 = [(id)r4 objectForKeyedSubscript:@"chatMessageStyleEnabled"];
    r59 = [(id)r58 boolValue];
    r60 = [(id)r5 setChatMessageStyleEnabled:r59];

label_0x049cd4: ;
    r61 = [(id)r4 objectForKeyedSubscript:@"commentStyle"];
    if (!r61) goto label_0x049d1c;
    r62 = [(id)r4 objectForKeyedSubscript:@"commentStyle"];
    r63 = [(id)r62 integerValue];
    r64 = [(id)r5 setCommentStyle:r63];

label_0x049d1c: ;
    r65 = [(id)r4 objectForKeyedSubscript:@"chatStyle"];
    if (!r65) goto label_0x049d64;
    r66 = [(id)r4 objectForKeyedSubscript:@"chatStyle"];
    r67 = [(id)r66 integerValue];
    r68 = [(id)r5 setChatStyle:r67];

label_0x049d64: ;
    r69 = NSUserDefaults.standardUserDefaults;
    r70 = [(id)r69 setObject:id_1 forKey:@"tkks.naiwa.config.activePresetId.v1"];
    r71 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, id_1, @"tkks.naiwa.config.activePresetId.v1");
    goto label_0x049dc8;

label_0x049dc4: ;
    return 0;

label_0x049dc8: ;
    return (BOOL)DYVal();
}

// [0x049e94..0x049ee0]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88cf30 != -1) goto label_0x049ec8;

label_0x049eb0: ;
    return g_data_0x88cf28;

label_0x049ec8: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88cf30, __global_block_0x04b230);
    goto label_0x049eb0;
    return (id)DYVal();
}

// [0x049ee0..0x04a258]
+ (void)presentQuickSwitchMenuFromViewController:(id)presentQuickSwitchMenuFromViewController anchorView:(id)anchorView fallbackCycle:(id /* block */)fallbackCycle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x38, local_0x60, local_0x88, local_0xc0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    if (!presentQuickSwitchMenuFromViewController) goto label_0x04a238;
    r1 = [self shared];
    r2 = [(id)r1 allPresets];
    r3 = [(id)r1 activePresetId];
    r4 = [(id)r2 count];
    r5 = [NSMutableArray array];
    r6 = [(id)r2 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf8) count:16];
    if (!r6) goto label_0x04a0b0;

label_0x049fa4: ;

label_0x049fa8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x049fbc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x049fbc: ;
    r8 = [v8[0] presetId];
    r9 = [(id)r8 isEqualToString:r3];
    r10 = [v8[0] name];
    r11 = [NSString stringWithFormat:@"%@%@"];
    r12 = [DAIInsDialogAction actionWithTitle:r11 style:r9 handler:&local_0xc0];
    r13 = [(id)r5 addObject:r12];
    if ((0 + 1) < r6) goto label_0x049fa8;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf8) count:16];
    if (r14) goto label_0x049fa4;

label_0x04a0b0: ;
    r15 = [DAIInsDialogAction actionWithTitle:@"将当前配置存为新方案" style:1 handler:&local_0x88];
    r16 = [(id)r5 addObject:r15];
    r17 = [DAIInsDialogAction actionWithTitle:@"管理全部配置方案" style:1 handler:&local_0x60];
    r18 = [(id)r5 addObject:r17];
    if (!@selector(iconOnlyMode)) goto label_0x04a1c8;
    r19 = [DAIInsDialogAction actionWithTitle:@"顺序切换内置顶部形态" style:1 handler:&local_0x38];
    r20 = [(id)r5 addObject:r19];

label_0x04a1c8: ;
    r21 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r22 = [(id)r5 addObject:r21];
    r23 = [DAITheme presentInsActionsDialogFromViewController:r2 symbolName:@"square.stack.3d.up" title:@"快速切换配置方案" message:((r4 == 0) ? @"还没有保存的配置方案" : 0) actions:r5];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x04a254;
    return;

label_0x04a254: ;

label_0x04a238: ;
    return;
}

@end
