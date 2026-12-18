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
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"TKKSUnifiedCardsDidChangeNotification", 0);
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(postNotificationName:object:), @"TKKSConfigDidChangeNotification", arg0[0x20]);
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(postNotificationName:object:), @"TKKSConfigPresetsDidChangeNotification", arg0[0x28]);
    return r5;
}

// [0x049e5c..0x049e94] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x049e5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"TKKSConfigPresetsDidChangeNotification", arg0[0x20]);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(arrayForKey:), @"tkks.naiwa.cards.unifiedInstances.v1");
    r4 = DYMsg(r1, @selector(customTextColorHex));
    r5 = DYMsg(r1, @selector(headerMode));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r5);
    r7 = DYMsg(r1, @selector(hideBuiltinMessageGroups));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r7);
    r9 = DYMsg(r1, @selector(profileMode));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r9);
    r11 = DYMsg(r1, @selector(userDetailStyle));
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r11);
    r13 = DYMsg(r1, @selector(userDetailSyncWithProfile));
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r13);
    r15 = DYMsg(r1, @selector(userDetailProfileMode));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r15);
    r17 = DYMsg(r1, @selector(appearanceMode));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r17);
    r19 = DYMsg(r1, @selector(liquidGlassMode));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r19);
    r21 = DYMsg(r1, @selector(backgroundBlurIntensity));
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r23 = DYMsg(r1, @selector(chatGlassEnabled));
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r23);
    r25 = DYMsg(r1, @selector(chatStyle));
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r25);
    r27 = DYMsg(r1, @selector(chatMessageStyleEnabled));
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r27);
    r29 = DYMsg(r1, @selector(commentStyle));
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r29);
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xb8, &local_0x40, 15);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x048d80;
    return r31;

label_0x048d80: ;
    return (id)DYVal();
}

// [0x048d84..0x048e80]
- (id)summaryForSnapshot:(id)summaryForSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(summaryForSnapshot, @selector(objectForKeyedSubscript:), @"unifiedInstances");
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"unifiedInstances");
    if (!(r3 & 1)) goto label_0x048ddc;
    r4 = DYMsg(summaryForSnapshot, @selector(objectForKeyedSubscript:), @"unifiedInstances");
    goto label_0x048de0;
    r5 = DYMsg(summaryForSnapshot, @selector(objectForKeyedSubscript:), @"hideBuiltinMessageGroups");
    r6 = DYMsg(r5, @selector(boolValue));
    r7 = DYMsg(summaryForSnapshot, @selector(objectForKeyedSubscript:), @"profileMode");
    r8 = DYMsg(r7, @selector(integerValue));
    r9 = NSArray0__struct.count;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 张卡片 · %@ · 主页 P%ld");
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.naiwa.config.presets.v1");
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)), @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x048f6c;

label_0x048f08: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x048f18;
    r5 = DYCallSDK(objc_enumerationMutation, ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)));
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6);
    if (!(r7 & 1)) goto label_0x048f58;
    r8 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"id");
    if (!(r10 & 1)) goto label_0x048f58;
    r11 = DYMsg(r3, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x048f0c;
    r12 = DYMsg(((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)), @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r12) goto label_0x048f08;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x048f88;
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), saveRawPresetDicts, @"tkks.naiwa.config.presets.v1");
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, saveRawPresetDicts, @"tkks.naiwa.config.presets.v1");
    return;
}

// [0x048ffc..0x0491d0]
- (id)presetFromDict:(id)presetFromDict {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSConfigPreset"), @selector(alloc)), @selector(init));
    r2 = DYMsg(presetFromDict, @selector(objectForKeyedSubscript:), @"id");
    r3 = DYMsg(r1, @selector(setPresetId:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    r4 = DYMsg(presetFromDict, @selector(objectForKeyedSubscript:), @"name");
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"name");
    if (!(r6 & 1)) goto label_0x0490a0;
    r7 = DYMsg(presetFromDict, @selector(objectForKeyedSubscript:), @"name");
    goto label_0x0490a8;

label_0x0490a0: ;
    r8 = DYMsg(r1, @selector(setName:), @"未命名方案");
    if (!(r6 & 1)) goto label_0x0490b8;
    r9 = DYMsg(presetFromDict, @selector(objectForKeyedSubscript:), @"updatedAt");
    r10 = DYCallSDK(objc_opt_respondsToSelector, r9, @selector(doubleValue), @"updatedAt");
    if (!(r10 & 1)) goto label_0x04910c;
    r11 = DYMsg(presetFromDict, @selector(objectForKeyedSubscript:), @"updatedAt");
    r12 = DYMsg(r11, @selector(doubleValue));
    goto label_0x049110;

label_0x04910c: ;

label_0x049110: ;
    r13 = DYMsg(r1, @selector(setUpdatedAt:), v2);
    if (!(r10 & 1)) goto label_0x049120;
    r14 = DYMsg(presetFromDict, @selector(objectForKeyedSubscript:), @"snapshot");
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"snapshot");
    if (!(r16 & 1)) goto label_0x049178;
    r17 = DYMsg(presetFromDict, @selector(objectForKeyedSubscript:), @"snapshot");
    goto label_0x04917c;
    r18 = DYMsg(r1, @selector(setSnapshot:), NSDictionary0__struct);
    if (!(r16 & 1)) goto label_0x04918c;
    r19 = DYMsg(r1, @selector(snapshot));
    r20 = DYMsg(self, @selector(summaryForSnapshot:), r19);
    r21 = DYMsg(r1, @selector(setSummary:), r20);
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(rawPresetDicts));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x049258;

label_0x049218: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x049228;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(self, @selector(presetFromDict:), (*DYVal(v8))[0]);
    r6 = DYMsg(r1, @selector(addObject:), r5);
    if ((0 + 1) < r3) goto label_0x04921c;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x049218;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x049270;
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.naiwa.config.activePresetId.v1");
    return r2;
}

// [0x0492b8..0x049368]
- (id)presetForId:(id)presetForId {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(presetForId, @selector(length));
    if (!r1) goto label_0x049348;
    r2 = DYMsg(self, @selector(allPresets));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x049334;

label_0x0492f4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x049304;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(presetId));
    r6 = DYMsg(r5, @selector(isEqualToString:), presetForId);
    if ((r6 & 1)) goto label_0x04933c;
    if ((0 + 1) < r3) goto label_0x0492f8;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x0492f4;

label_0x049334: ;
    goto label_0x049340;
    goto label_0x04934c;

label_0x049348: ;
    if (stack_chk_guard != v8) goto label_0x049364;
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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(saveCurrentAsNewPresetNamed, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(self, @selector(rawPresetDicts));
    r4 = DYMsg(r2, @selector(length));
    if (r4) goto label_0x0493f8;
    r5 = DYMsg(r3, @selector(count));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"方案 %lu");

label_0x0493f8: ;
    r7 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r8 = DYMsg(r7, @selector(timeIntervalSince1970));
    r9 = DYCallSDK(arc4random_uniform, 0x2710);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"preset_%llu_%u");
    r11 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r12 = DYMsg(r11, @selector(timeIntervalSince1970));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 * 1000));
    r14 = DYMsg(self, @selector(captureCurrentSnapshot));
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x18, 4);
    r16 = DYMsg(r3, @selector(addObject:), r15);
    r17 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r18 = DYMsg(r17, @selector(setObject:forKey:), r10, @"tkks.naiwa.config.activePresetId.v1");
    r19 = DYMsg(self, @selector(saveRawPresetDicts:), r3);
    r20 = DYMsg(self, @selector(presetFromDict:), r15);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x049550;
    return r20;

label_0x049550: ;
    return (id)DYVal();
}

// [0x049554..0x0496a0] // Keys: tkks.naiwa.config.activePresetId.v1
- (void)overwritePresetWithId:(id)id_1 {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v1;
    r1 = DYMsg(id_1, @selector(length));
    if (!r1) goto label_0x049694;
    r2 = DYMsg(self, @selector(rawPresetDicts));
    r3 = DYMsg(r2, @selector(count));
    if (0 >= r3) goto label_0x049690;
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"id");
    r6 = DYMsg(r5, @selector(isEqualToString:), id_1);
    if (r6) goto label_0x0495d4;
    goto label_0x049590;
    r7 = DYMsg(r2, @selector(objectAtIndexedSubscript:), (0 + 1));
    r8 = DYMsg(r7, @selector(mutableCopy));
    r9 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r10 = DYMsg(r9, @selector(timeIntervalSince1970));
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), id_1);
    r12 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r11, @"updatedAt");
    r13 = DYMsg(self, @selector(captureCurrentSnapshot));
    r14 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r13, @"snapshot");
    r15 = DYMsg(r2, @selector(setObject:atIndexedSubscript:), r8, (0 + 1));
    r16 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r17 = DYMsg(r16, @selector(setObject:forKey:), id_1, @"tkks.naiwa.config.activePresetId.v1");
    r18 = DYMsg(self, @selector(saveRawPresetDicts:), r2);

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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(toName, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(id_1, @selector(length));
    if (!r3) goto label_0x049794;
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x049794;
    r5 = DYMsg(self, @selector(rawPresetDicts));
    r6 = DYMsg(r5, @selector(count));
    if (0 >= r6) goto label_0x049790;
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"id");
    r9 = DYMsg(r8, @selector(isEqualToString:), id_1);
    if (r9) goto label_0x049754;
    goto label_0x049710;
    r10 = DYMsg(r5, @selector(objectAtIndexedSubscript:), (0 + 1));
    r11 = DYMsg(r10, @selector(mutableCopy));
    r12 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r2, @"name");
    r13 = DYMsg(r5, @selector(setObject:atIndexedSubscript:), r11, (0 + 1));
    r14 = DYMsg(self, @selector(saveRawPresetDicts:), r5);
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
    r1 = DYMsg(id_1, @selector(length));
    if (!r1) goto label_0x04987c;
    r2 = DYMsg(self, @selector(rawPresetDicts));
    r3 = DYMsg(r2, @selector(count));
    if (0 >= r3) goto label_0x049878;
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"id");
    r6 = DYMsg(r5, @selector(isEqualToString:), id_1);
    if (r6) goto label_0x049828;
    goto label_0x0497e4;
    r7 = DYMsg(r2, @selector(removeObjectAtIndex:), (0 + 1));
    r8 = DYMsg(self, @selector(activePresetId));
    r9 = DYMsg(r8, @selector(isEqualToString:), id_1);
    if (!r9) goto label_0x049870;
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(r10, @selector(removeObjectForKey:), @"tkks.naiwa.config.activePresetId.v1");
    r12 = DYMsg(self, @selector(saveRawPresetDicts:), r2);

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
    r1 = DYMsg(self, @selector(presetForId:), id_1);
    if (!r1) goto label_0x049dc4;
    r2 = DYMsg(r1, @selector(snapshot));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x049dc4;
    r4 = DYMsg(r1, @selector(snapshot));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"unifiedInstances");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"unifiedInstances");
    if (!(r8 & 1)) goto label_0x04996c;
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"unifiedInstances");
    r11 = DYMsg(r9, @selector(setObject:forKey:), r10, @"tkks.naiwa.cards.unifiedInstances.v1");

label_0x04996c: ;
    r12 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"headerMode");
    if (!r12) goto label_0x0499b4;
    r13 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"headerMode");
    r14 = DYMsg(r13, @selector(integerValue));
    r15 = DYMsg(r5, @selector(setHeaderMode:), r14);

label_0x0499b4: ;
    r16 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"hideBuiltinMessageGroups");
    if (!r16) goto label_0x0499fc;
    r17 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"hideBuiltinMessageGroups");
    r18 = DYMsg(r17, @selector(boolValue));
    r19 = DYMsg(r5, @selector(setHideBuiltinMessageGroups:), r18);

label_0x0499fc: ;
    r20 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"profileMode");
    if (!r20) goto label_0x049a44;
    r21 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"profileMode");
    r22 = DYMsg(r21, @selector(integerValue));
    r23 = DYMsg(r5, @selector(setProfileMode:), r22);

label_0x049a44: ;
    r24 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"userDetailStyle");
    if (!r24) goto label_0x049a8c;
    r25 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"userDetailStyle");
    r26 = DYMsg(r25, @selector(integerValue));
    r27 = DYMsg(r5, @selector(setUserDetailStyle:), r26);

label_0x049a8c: ;
    r28 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"userDetailSyncWithProfile");
    if (!r28) goto label_0x049ad4;
    r29 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"userDetailSyncWithProfile");
    r30 = DYMsg(r29, @selector(boolValue));
    r31 = DYMsg(r5, @selector(setUserDetailSyncWithProfile:), r30);

label_0x049ad4: ;
    r32 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"userDetailProfileMode");
    if (!r32) goto label_0x049b1c;
    r33 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"userDetailProfileMode");
    r34 = DYMsg(r33, @selector(integerValue));
    r35 = DYMsg(r5, @selector(setUserDetailProfileMode:), r34);

label_0x049b1c: ;
    r36 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"globalThemeHex");
    r37 = DYMsg(objc_getClass("NSString"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37, @"globalThemeHex");
    if (!(r38 & 1)) goto label_0x049b6c;
    r39 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"globalThemeHex");
    r40 = DYMsg(r5, @selector(setCustomTextColorHex:), r39);

label_0x049b6c: ;
    r41 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"appearanceMode");
    if (!r41) goto label_0x049bb4;
    r42 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"appearanceMode");
    r43 = DYMsg(r42, @selector(integerValue));
    r44 = DYMsg(r5, @selector(setAppearanceMode:), r43);

label_0x049bb4: ;
    r45 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"liquidGlassMode");
    if (!r45) goto label_0x049bfc;
    r46 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"liquidGlassMode");
    r47 = DYMsg(r46, @selector(integerValue));
    r48 = DYMsg(r5, @selector(setLiquidGlassMode:), r47);

label_0x049bfc: ;
    r49 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"backgroundBlurIntensity");
    if (!r49) goto label_0x049c44;
    r50 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"backgroundBlurIntensity");
    r51 = DYMsg(r50, @selector(doubleValue));
    r52 = DYMsg(r5, @selector(setBackgroundBlurIntensity:), @"backgroundBlurIntensity");

label_0x049c44: ;
    r53 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"chatGlassEnabled");
    if (!r53) goto label_0x049c8c;
    r54 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"chatGlassEnabled");
    r55 = DYMsg(r54, @selector(boolValue));
    r56 = DYMsg(r5, @selector(setChatGlassEnabled:), r55);

label_0x049c8c: ;
    r57 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"chatMessageStyleEnabled");
    if (!r57) goto label_0x049cd4;
    r58 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"chatMessageStyleEnabled");
    r59 = DYMsg(r58, @selector(boolValue));
    r60 = DYMsg(r5, @selector(setChatMessageStyleEnabled:), r59);

label_0x049cd4: ;
    r61 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"commentStyle");
    if (!r61) goto label_0x049d1c;
    r62 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"commentStyle");
    r63 = DYMsg(r62, @selector(integerValue));
    r64 = DYMsg(r5, @selector(setCommentStyle:), r63);

label_0x049d1c: ;
    r65 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"chatStyle");
    if (!r65) goto label_0x049d64;
    r66 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"chatStyle");
    r67 = DYMsg(r66, @selector(integerValue));
    r68 = DYMsg(r5, @selector(setChatStyle:), r67);

label_0x049d64: ;
    r69 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r70 = DYMsg(r69, @selector(setObject:forKey:), id_1, @"tkks.naiwa.config.activePresetId.v1");
    r71 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, id_1, @"tkks.naiwa.config.activePresetId.v1");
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
    r1 = DYCallSDK(dispatch_once, 0x88cf30, __global_block_0x04b230);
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
    r1 = DYMsg(self, @selector(shared));
    r2 = DYMsg(r1, @selector(allPresets));
    r3 = DYMsg(r1, @selector(activePresetId));
    r4 = DYMsg(r2, @selector(count));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf8), 16);
    if (!r6) goto label_0x04a0b0;

label_0x049fa4: ;

label_0x049fa8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x049fbc;
    r7 = DYCallSDK(objc_enumerationMutation, r2);

label_0x049fbc: ;
    r8 = DYMsg(v8[0], @selector(presetId));
    r9 = DYMsg(r8, @selector(isEqualToString:), r3);
    r10 = DYMsg(v8[0], @selector(name));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@");
    r12 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r11, r9, &local_0xc0);
    r13 = DYMsg(r5, @selector(addObject:), r12);
    if ((0 + 1) < r6) goto label_0x049fa8;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf8), 16);
    if (r14) goto label_0x049fa4;

label_0x04a0b0: ;
    r15 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"将当前配置存为新方案", 1, &local_0x88);
    r16 = DYMsg(r5, @selector(addObject:), r15);
    r17 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"管理全部配置方案", 1, &local_0x60);
    r18 = DYMsg(r5, @selector(addObject:), r17);
    if (!@selector(iconOnlyMode)) goto label_0x04a1c8;
    r19 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"顺序切换内置顶部形态", 1, &local_0x38);
    r20 = DYMsg(r5, @selector(addObject:), r19);

label_0x04a1c8: ;
    r21 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r22 = DYMsg(r5, @selector(addObject:), r21);
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r2, @"square.stack.3d.up", @"快速切换配置方案", ((r4 == 0) ? DYVal(@"还没有保存的配置方案" ) : DYVal(0)), r5);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x04a254;
    return;

label_0x04a254: ;

label_0x04a238: ;
    return;
}

@end
