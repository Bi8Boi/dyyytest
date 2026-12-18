// ============================================================================
//  TKKSConfig.mm
//  Subsystem : TKKS / SettingsAndTheme
//  Hierarchy : TKKSConfig : NSObject
//  Layout    : Binary Class @ 0x88a0e8 | Instance Size: 200 bytes
//  Members   : 18 ivars, 198 properties, 526 methods, 18 helper/hook funcs
//  Pref Keys : DYInsDYskinChannelCardFrostBlur, DYInsDYskinChannelCardFrostTone, DYInsDYskinChannelCardGlassStyle, DYInsDYskinChannelPillFrostBlur, DYInsDYskinChannelPillFrostTone, DYInsDYskinChannelPillGlassStyle, DYInsDYskinChannelTitle, DYInsDYskinChatQuickActionGlass (+159 more)
//  Class Refs: NSArray, NSCache, NSCalendar, NSCharacterSet, NSData, NSDate, NSDateFormatter, NSDictionary (+24 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0386b0..0x03873c]
DYVal hook_or_fn_0x0386b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1, v8, w10;
    *arg1 = 0;
    *(arg1 + 0x8) = 0;

label_0x0386c0: ;
    if (v8 == 3) goto label_0x038738;

label_0x0386d4: ;
    if (((*DYVal(v0)) - 0x30) > 9) goto label_0x0386fc;
    if (((*DYVal(v0)) - 0x30) != 9) goto label_0x0386d4;

label_0x0386fc: ;
    v1[v8] = w10;

label_0x038700: ;
    if ((*DYVal(v0)) == 32) goto label_0x03871c;
    if ((*DYVal(v0)) == 45) goto label_0x03871c;
    if ((*DYVal(v0)) != 0x5f) goto label_0x038724;

label_0x03871c: ;
    goto label_0x038700;

label_0x038724: ;
    if (w10 != 46) goto label_0x038738;
    goto label_0x0386c0;

label_0x038738: ;
    return v0;
}

// [0x048264..0x0482a0] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x048264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"TKKSConfigDidChangeNotification", arg0[0x20]);
    return r1;
}

// [0x0482a0..0x0482dc]
DYVal hook_or_fn_0x0482a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1, v8;

label_0x0482a8: ;
    if (v1 == v8) goto label_0x0482d4;
    goto label_0x0482a8;

label_0x0482d4: ;
    return v0;
}

// [0x0482dc..0x048358]
DYVal hook_or_fn_0x0482dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10;
    r1 = DYCallSDK(UIImageJPEGRepresentation, arg0[0x20], arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x048314;
    r3 = DYMsg(r1, @selector(writeToFile:atomically:), arg0[0x28], 1);
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, arg0[0x28], 1);
    return r1;

label_0x048314: ;
    return (DYVal)DYVal();
}

// [0x048358..0x048388]
DYVal hook_or_fn_0x048358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(notifyChange));
    if (!arg0[0x28]) goto label_0x048380;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x048380: ;
    return v0;
}

// [0x048388..0x04838c]
DYVal hook_or_fn_0x048388(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(drawInRect:), arg2);
}

// [0x04838c..0x048390]
DYVal hook_or_fn_0x04838c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(drawInRect:), arg2);
}

// [0x048390..0x0483ac]
DYVal hook_or_fn_0x048390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(drawInRect:), arg2);
}

// [0x0483ac..0x048414] // GlobalBlock struct @ 0x739fc8 | Refs: NSDateFormatter, NSLocale
DYVal __global_block_invoke_0x0483ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    g_data_0x88cf18 = r1;
    r2 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"en_US_POSIX");
    r3 = DYMsg(g_data_0x88cf18, @selector(setLocale:), r2);
    return DYMsg(g_data_0x88cf18, @selector(setDateFormat:), @"yyyy-MM-dd");
}

// [0x048414..0x048420]
DYVal hook_or_fn_0x048414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x048420(arg0, arg1, arg2, arg3);
}

// [0x048420..0x048484]
DYVal hook_or_fn_0x048420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(objectForKey:), arg1);
    if (!r1) goto label_0x048470;
    r2 = DYMsg(arg0, @selector(doubleForKey:), arg1);
    return arg0;

label_0x048470: ;
    return (DYVal)DYVal();
}

// [0x048484..0x0484f0]
DYVal hook_or_fn_0x048484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(objectForKey:), arg1);
    if (!r1) goto label_0x0484d4;
    r2 = DYMsg(arg0, @selector(doubleForKey:), arg1);
    goto label_0x0484dc;

label_0x0484d4: ;
    return arg0;

label_0x0484dc: ;
    return (DYVal)DYVal();
}

// [0x0484f0..0x04855c]
DYVal hook_or_fn_0x0484f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DYMsg(arg0, @selector(valueForKey:), @"hasUnreadDot");
    r2 = DYMsg(r1, @selector(boolValue));
    r3 = DYMsg(arg0, @selector(valueForKey:), @"unreadCount");
    r4 = DYMsg(r3, @selector(integerValue));
    return ((cond > 0) ? DYVal(r4 ) : DYVal(r2));
}

// [0x04855c..0x0485a8] // Refs: NSString
DYVal hook_or_fn_0x04855c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (arg0 > 3) goto label_0x04859c;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"_s%ld");
    return r1;

label_0x04859c: ;
    return @"";
}

// [0x0485a8..0x0486ac] // Refs: NSCharacterSet, NSFileManager
DYVal hook_or_fn_0x0485a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(stringByAppendingPathComponent:), @"DYinsRailIcons");
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r3, 1, 0, 0);
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"/\\:?%*|\"<>");
    r7 = DYMsg(arg0, @selector(componentsSeparatedByCharactersInSet:), r6);
    r8 = DYMsg(r7, @selector(componentsJoinedByString:), @"_");
    r9 = DYMsg(r8, @selector(stringByAppendingPathExtension:), @"png");
    r10 = DYMsg(r3, @selector(stringByAppendingPathComponent:), r9);
    return r10;
}

// [0x0486ac..0x048764] // Refs: NSScanner, UIColor
DYVal hook_or_fn_0x0486ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0xc;
    DYVal v4, v5;
    r1 = DYMsg(arg0, @selector(hasPrefix:), @"#");
    if (!(r1 & 1)) goto label_0x0486e8;
    r2 = DYMsg(arg0, @selector(substringFromIndex:), 1);
    goto label_0x0486f0;
    r3 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)));
    r4 = DYMsg(arg0, @selector(length));
    if (r4 != 6) goto label_0x048748;
    r5 = DYMsg(r3, @selector(scanHexInt:), &local_0xc);
    if (!r5) goto label_0x048748;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, arg3, v4, v5);
    goto label_0x04874c;

label_0x048748: ;
    return 0;

label_0x0486e8: ;
label_0x0486f0: ;
label_0x04874c: ;
    return (DYVal)DYVal();
}

// [0x048820..0x048848] // GlobalBlock struct @ 0x739fa8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x048820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSConfig"), @selector(alloc)), @selector(init));
    g_data_0x88cf08 = r1;
    return g_data_0x88cf08;
}

// [0x048848..0x0489d4]
DYVal hook_or_fn_0x048848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v8;
    double d9 = 0.0;
    if (!arg1) goto label_0x04899c;
    if (!arg1) goto label_0x04889c;

label_0x048880: ;
    if ((v8 - 1)) goto label_0x048880;

label_0x04889c: ;
    r1 = DYCallSDK(CGRectGetHeight);
    r2 = DYCallSDK(CGRectGetMinY, r1);
    r3 = DYCallSDK(CGRectGetHeight, r2);
    r4 = DYCallSDK(CGRectGetMidY, r3);
    if (!arg1) goto label_0x0489a8;

label_0x04895c: ;
    *((*DYVal(arg0)) + 0x28) = d9;
    r5 = DYCallSDK(CGRectGetMidX);
    if (!(arg1 - 1)) goto label_0x0489a8;
    goto label_0x04895c;
    return r5;

label_0x04899c: ;
label_0x0489a8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSConfig

@implementation TKKSConfig

// [0x03873c..0x0388c4] // Keys: tkks.chat.style.v1, tkks.profile.mode
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSConfig")), @selector(init));
    if (!r1) goto label_0x0388b8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    *(r1 + 0x78) = r2;
    r3 = DYMsg(DYMsg(objc_getClass("NSCache"), @selector(alloc)), @selector(init));
    *(r1 + 0x88) = r3;
    r4 = DYMsg(r1[0x88], @selector(setCountLimit:), 40);
    r5 = DYMsg(DYMsg(objc_getClass("NSCache"), @selector(alloc)), @selector(init));
    *(r1 + 0x90) = r5;
    r6 = DYMsg(r1[0x90], @selector(setCountLimit:), 8);
    r7 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0xb8) = r7;
    *(r1 + 0x58) = 1;
    r8 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1);
    r9 = DYMsg(r8, @selector(firstObject));
    r10 = DYMsg(r9, @selector(stringByAppendingPathComponent:), @"TukiKingskinAssets");
    *(r1 + 0x80) = r10;
    r11 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r12 = DYMsg(r11, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r1[0x80], 1, 0, 0);
    r13 = DYMsg(r1, @selector(registerDefaultsIfNeeded));
    r14 = DYMsg(r1[0x78], @selector(integerForKey:), @"tkks.chat.style.v1");
    if (r14 == (((r14 - 3) != 3) ? ((r14 == 2) ? DYVal(r14 ) : DYVal(0)) : (0 + 1))) goto label_0x03888c;
    r15 = DYMsg(r1[0x78], @selector(setInteger:forKey:), (((r14 - 3) != 3) ? ((r14 == 2) ? DYVal(r14 ) : DYVal(0)) : (0 + 1)), @"tkks.chat.style.v1");

label_0x03888c: ;
    r16 = DYMsg(r1[0x78], @selector(integerForKey:), @"tkks.profile.mode");
    if (r16 != 2) goto label_0x0388ac;
    r17 = DYMsg(r1[0x78], @selector(setInteger:forKey:), 1, @"tkks.profile.mode");

label_0x0388ac: ;
    r18 = DYMsg(r1, @selector(loadPersistedCustomFontIfNeeded));

label_0x0388b8: ;
    return r1;
}

// [0x0388c4..0x038e1c] // Keys: tkks.bento.unreadAccentColorHex.v1, tkks.typography.fontDisplay.v1, tkks.typography.fontFile.v1, tkks.typography.fontPSName.v1
- (void)registerDefaultsIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x240, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(sectionKey:), 0);
    r2 = DYMsg(self, @selector(sectionKey:), 1);
    r3 = DYMsg(self, @selector(sectionKey:), 2);
    r4 = DYMsg(self, @selector(sectionKey:), 3);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x240, &local_0x8, 71);
    r6 = DYMsg(self[0x78], @selector(registerDefaults:), r5);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x038e18;
    return;

label_0x038e18: ;
    return;
}

// [0x038e1c..0x038e40]
- (id)sectionKey:(NSInteger)sectionKey {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%ld");
    return r1;
}

// [0x038e40..0x038e84] // Keys: tkks.enabled
- (BOOL)enabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x038e7c;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"tkks.enabled");

label_0x038e7c: ;
    return v0;
}

// [0x038e84..0x038ec4] // Keys: tkks.enabled
- (void)setEnabled:(BOOL)enabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), enabled, @"tkks.enabled");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x038ec4..0x038efc] // Keys: tkks.msg.hideBuiltinGroups.v1
- (BOOL)hideBuiltinMessageGroups {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.msg.hideBuiltinGroups.v1");
    return r2;
}

// [0x038efc..0x038f54] // Keys: tkks.msg.hideBuiltinGroups.v1
- (void)setHideBuiltinMessageGroups:(BOOL)hideBuiltinMessageGroups {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = DYMsg(self, @selector(hideBuiltinMessageGroups));
    if (hideBuiltinMessageGroups == r1) goto label_0x038f4c;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setBool:forKey:), hideBuiltinMessageGroups, @"tkks.msg.hideBuiltinGroups.v1");
    DYMsg(self, @selector(notifyChange));
    return;

label_0x038f4c: ;
    return;
}

// [0x038f54..0x038fd0]
- (BOOL)messageGroupingEnabled {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks_message_grouping_enabled_v1");
    if (!r2) goto label_0x038fc4;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"tkks_message_grouping_enabled_v1");
    goto label_0x038fc8;

label_0x038fc4: ;

label_0x038fc8: ;
    return v0;
}

// [0x038fd0..0x039028]
- (void)setMessageGroupingEnabled:(BOOL)messageGroupingEnabled {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(messageGroupingEnabled));
    if (messageGroupingEnabled == r1) goto label_0x039020;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setBool:forKey:), messageGroupingEnabled, @"tkks_message_grouping_enabled_v1");
    DYMsg(self, @selector(notifyChange));
    return;

label_0x039020: ;
    return;
}

// [0x039028..0x0391cc]
- (id)messageFilterOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks_message_filter_order_v1");
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x03914c;

label_0x0390a4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0390b4;
    r6 = DYCallSDK(objc_enumerationMutation, r2);
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r7);
    if (!(r8 & 1)) goto label_0x039138;
    r9 = DYMsg((*DYVal(v8))[0], @selector(integerValue));
    if (r9 > 3) goto label_0x039138;
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r9);
    r11 = DYMsg(r4, @selector(containsObject:), r10);
    if ((r11 & 1)) goto label_0x039138;
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r9);
    r13 = DYMsg(r4, @selector(addObject:), r12);
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r9);
    r15 = DYMsg(r3, @selector(addObject:), r14);
    if ((0 + 1) < r5) goto label_0x0390a8;
    r16 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r16) goto label_0x0390a4;

label_0x039154: ;
    if (0 == 4) goto label_0x0391a4;
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r18 = DYMsg(r4, @selector(containsObject:), r17);
    if ((r18 & 1)) goto label_0x03919c;
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r20 = DYMsg(r3, @selector(addObject:), r19);

label_0x03919c: ;
    goto label_0x039154;
    r21 = DYMsg(r3, @selector(copy));
    if (stack_chk_guard != v8) goto label_0x0391c8;
    return r21;

label_0x0391c8: ;

label_0x0390a8: ;
label_0x0390b4: ;
label_0x039138: ;
label_0x03914c: ;
label_0x0391a4: ;
    return (id)DYVal();
}

// [0x0391cc..0x039374]
- (void)setMessageFilterOrder:(id)messageFilterOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(messageFilterOrder, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r3) goto label_0x0392d0;

label_0x039228: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x039238;
    r4 = DYCallSDK(objc_enumerationMutation, messageFilterOrder);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x0392bc;
    r7 = DYMsg((*DYVal(v8))[0], @selector(integerValue));
    if (r7 > 3) goto label_0x0392bc;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r9 = DYMsg(r2, @selector(containsObject:), r8);
    if ((r9 & 1)) goto label_0x0392bc;
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r11 = DYMsg(r2, @selector(addObject:), r10);
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r13 = DYMsg(r1, @selector(addObject:), r12);
    if ((0 + 1) < r3) goto label_0x03922c;
    r14 = DYMsg(messageFilterOrder, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x039228;

label_0x0392d8: ;
    if (0 == 4) goto label_0x03932c;
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r16 = DYMsg(r2, @selector(containsObject:), r15);
    if ((r16 & 1)) goto label_0x039324;
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r18 = DYMsg(r1, @selector(addObject:), r17);

label_0x039324: ;
    goto label_0x0392d8;
    r19 = DYMsg(self, @selector(defaults));
    r20 = DYMsg(r19, @selector(setObject:forKey:), r1, @"tkks_message_filter_order_v1");
    r21 = DYMsg(self, @selector(notifyChange));
    if (stack_chk_guard != v8) goto label_0x039370;
    return;

label_0x039370: ;

label_0x03922c: ;
label_0x039238: ;
label_0x0392bc: ;
label_0x0392d0: ;
label_0x03932c: ;
    return;
}

// [0x039374..0x039468]
- (id)messageFilterTitleForTab:(NSInteger)messageFilterTitleForTab {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (((messageFilterTitleForTab >> 63) & 1)) goto label_0x03942c;
    r1 = DYMsg(@[@"全部", @"未读", @"置顶", @"群聊"], @selector(count));
    if (messageFilterTitleForTab >= r1) goto label_0x03942c;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%ld");
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(stringForKey:), r2);
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x039438;
    goto label_0x039454;

label_0x03942c: ;
    goto label_0x03945c;

label_0x039438: ;
    r8 = DYMsg(@[@"全部", @"未读", @"置顶", @"群聊"], @selector(objectAtIndexedSubscript:), @"");

label_0x03945c: ;
    return r8;

label_0x039454: ;
    return (id)DYVal();
}

// [0x039468..0x039530]
- (void)setMessageFilterTitle:(id)messageFilterTitle forTab:(NSInteger)forTab {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2;
    if (forTab <= 3) goto label_0x039474;
    return;

label_0x039474: ;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%ld");
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r3 = DYMsg(v2, @selector(stringByTrimmingCharactersInSet:), r2);
    r4 = DYMsg(r3, @selector(length));
    r5 = DYMsg(v0, @selector(defaults));
    if (!r4) goto label_0x039514;
    r6 = DYMsg(r5, @selector(setObject:forKey:), r3, r1);
    goto label_0x039518;
    r7 = DYMsg(r6, @selector(removeObjectForKey:), r1);
    r8 = DYMsg(v0, @selector(notifyChange));
    return;

label_0x039514: ;
label_0x039518: ;
    return;
}

// [0x039530..0x039644]
- (id)customMessageGroups {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks_custom_message_groups_v1");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"tkks_custom_message_groups_v1");
    if (!(r4 & 1)) goto label_0x039624;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r6) goto label_0x039610;

label_0x0395b0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0395c0;
    r7 = DYCallSDK(objc_enumerationMutation, r2);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if (!(r9 & 1)) goto label_0x0395fc;
    r10 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"id");
    if (!(r12 & 1)) goto label_0x0395fc;
    r13 = DYMsg(r5, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x0395b4;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x0395b0;
    r15 = DYMsg(r5, @selector(copy));
    goto label_0x039628;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x039640;
    return NSArray0__struct;

label_0x039640: ;

label_0x0395b4: ;
label_0x0395c0: ;
label_0x0395fc: ;
label_0x039610: ;
label_0x039624: ;
label_0x039628: ;
    return (id)DYVal();
}

// [0x039644..0x039688]
- (void)setCustomMessageGroups:(id)customMessageGroups {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((customMessageGroups == 0) ? DYVal(NSArray0__struct ) : DYVal(customMessageGroups)), @"tkks_custom_message_groups_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x039688..0x039938]
- (id)messageSectionOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x0, local_0x100, local_0x180, local_0x200, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), @[@"special", @"pinned", @"friends", @"groups", @"system"]);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(customMessageGroups));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r4) goto label_0x039768;

label_0x03970c: ;

label_0x039710: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x039720;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x039720: ;
    r6 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x03974c;
    r8 = DYMsg(r1, @selector(addObject:), r6);
    r9 = DYMsg(r2, @selector(addObject:), r6);
    if ((0 + 1) < r4) goto label_0x039710;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r10) goto label_0x03970c;
    r11 = DYMsg(self, @selector(defaults));
    r12 = DYMsg(r11, @selector(arrayForKey:), @"tkks_message_section_order_v1");
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r14 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r15 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x200, 16);
    if (!r15) goto label_0x039840;

label_0x0397e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0397f0;
    r16 = DYCallSDK(objc_enumerationMutation, r12);
    r17 = DYMsg(objc_getClass("NSString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r17);
    if (!(r18 & 1)) goto label_0x039828;
    r19 = DYMsg(r1, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r19) goto label_0x039824;
    r20 = DYMsg(r14, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r20 & 1)) goto label_0x039824;
    r21 = DYMsg(r14, @selector(addObject:), (*DYVal(v8))[0]);
    r22 = DYMsg(r13, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r15) goto label_0x0397e4;
    r23 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x200, 16);
    if (r23) goto label_0x0397e0;
    r24 = DYMsg(@[@"special", @"pinned", @"friends", @"groups", @"system"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x180, 16);
    if (!r24) goto label_0x0398b0;

label_0x03986c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x03987c;
    r25 = DYCallSDK(objc_enumerationMutation, @[@"special", @"pinned", @"friends", @"groups", @"system"]);

label_0x03987c: ;
    r26 = DYMsg(r14, @selector(containsObject:), v8[0]);
    if ((r26 & 1)) goto label_0x039898;
    r27 = DYMsg(r14, @selector(addObject:), v8[0]);
    r28 = DYMsg(r13, @selector(addObject:), v8[0]);
    if ((0 + 1) < r24) goto label_0x039870;
    r29 = DYMsg(@[@"special", @"pinned", @"friends", @"groups", @"system"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x180, 16);
    if (r29) goto label_0x03986c;
    r30 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x100, 16);
    if (!r30) goto label_0x039900;

label_0x0398c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0398d4;
    r31 = DYCallSDK(objc_enumerationMutation, r2);
    r32 = DYMsg(r14, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r32 & 1)) goto label_0x0398e8;
    r33 = DYMsg(r14, @selector(addObject:), (*DYVal(v8))[0]);
    r34 = DYMsg(r13, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r30) goto label_0x0398c8;
    r35 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x100, 16);
    if (r35) goto label_0x0398c4;
    r36 = DYMsg(r13, @selector(copy));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x039934;
    return r36;

label_0x039934: ;

label_0x03974c: ;
label_0x039768: ;
label_0x0397e4: ;
label_0x0397f0: ;
label_0x039824: ;
label_0x039828: ;
label_0x039840: ;
label_0x039870: ;
label_0x039898: ;
label_0x0398b0: ;
label_0x0398c8: ;
label_0x0398d4: ;
label_0x0398e8: ;
label_0x039900: ;
    return (id)DYVal();
}

// [0x039938..0x039a28]
- (void)setMessageSectionOrder:(id)messageSectionOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(messageSectionOrder, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x0399dc;

label_0x03998c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03999c;
    r4 = DYCallSDK(objc_enumerationMutation, messageSectionOrder);
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x0399c8;
    r7 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (!r7) goto label_0x0399c8;
    r8 = DYMsg(r2, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r8 & 1)) goto label_0x0399c8;
    r9 = DYMsg(r2, @selector(addObject:), (*DYVal(v8))[0]);
    r10 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x039990;
    r11 = DYMsg(messageSectionOrder, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x03998c;
    r12 = DYMsg(self, @selector(defaults));
    r13 = DYMsg(r12, @selector(setObject:forKey:), r1, @"tkks_message_section_order_v1");
    r14 = DYMsg(self, @selector(notifyChange));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x039a24;
    return;

label_0x039a24: ;

label_0x039990: ;
label_0x03999c: ;
label_0x0399c8: ;
label_0x0399dc: ;
    return;
}

// [0x039a28..0x039c30]
- (id)messageSectionTitleForId:(id)messageSectionTitleForId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(messageSectionTitleForId, @selector(length));
    if (!r1) goto label_0x039ac4;
    r2 = DYMsg(messageSectionTitleForId, @selector(hasPrefix:), @"custom_");
    if (!r2) goto label_0x039acc;
    r3 = DYMsg(self, @selector(customMessageGroups));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x039ab8;

label_0x039a74: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x039a84;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(isEqualToString:), messageSectionTitleForId);
    if (r7) goto label_0x039b44;
    if ((0 + 1) < r4) goto label_0x039a78;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x039a74;
    goto label_0x039c14;
    goto label_0x039c14;
    r9 = DYMsg(@"tkks_message_section_name_v1_", @selector(stringByAppendingString:), messageSectionTitleForId);
    r10 = DYMsg(@"id", @selector(defaults));
    r11 = DYMsg(r10, @selector(stringForKey:), r9);
    r12 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r13 = DYMsg(r11, @selector(stringByTrimmingCharactersInSet:), r12);
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x039b9c;
    goto label_0x039c08;
    r15 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"name");
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, @"name", &local_0x48);
    if (!(r17 & 1)) goto label_0x039b80;
    r18 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"name");
    r19 = DYMsg(r18, @selector(length));
    goto label_0x039c0c;

label_0x039b9c: ;
    r20 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"special");
    if (!(r20 & 1)) goto label_0x039bb8;
    goto label_0x039c08;
    r21 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"pinned");
    if (!(r21 & 1)) goto label_0x039bcc;
    goto label_0x039c08;
    r22 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"friends");
    if (!(r22 & 1)) goto label_0x039be0;
    goto label_0x039c08;
    r23 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"groups");
    if (!(r23 & 1)) goto label_0x039bf4;
    goto label_0x039c08;
    r24 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"system");
    if (!(r24 & 1)) goto label_0x039b3c;

label_0x039c08: ;

label_0x039c0c: ;
    if (stack_chk_guard != v8) goto label_0x039c2c;
    return @"系统通知";

label_0x039c2c: ;

label_0x039a78: ;
label_0x039a84: ;
label_0x039ab8: ;
label_0x039ac4: ;
label_0x039acc: ;
label_0x039b3c: ;
label_0x039b44: ;
label_0x039b80: ;
label_0x039bb8: ;
label_0x039bcc: ;
label_0x039be0: ;
label_0x039bf4: ;
label_0x039c14: ;
    return (id)DYVal();
}

// [0x039c30..0x039d00]
- (void)setMessageSectionTitle:(id)messageSectionTitle forId:(id)forId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(forId, @selector(length));
    if (!r1) goto label_0x039cf0;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r3 = DYMsg(messageSectionTitle, @selector(stringByTrimmingCharactersInSet:), r2);
    r4 = DYMsg(forId, @selector(hasPrefix:), @"custom_");
    if (!r4) goto label_0x039ca0;
    r5 = DYMsg(r3, @selector(length));
    r6 = DYMsg(self, @selector(updateCustomMessageGroupId:name:members:), forId, ((r5 == 0) ? DYVal(@"自定义分组" ) : DYVal(r3)), 0);
    goto label_0x039cec;
    r7 = DYMsg(@"tkks_message_section_name_v1_", @selector(stringByAppendingString:), forId);
    r8 = DYMsg(r3, @selector(length));
    r9 = DYMsg(self, @selector(defaults));
    if (!r8) goto label_0x039cdc;
    r10 = DYMsg(r9, @selector(setObject:forKey:), r3, r7);
    goto label_0x039ce0;
    r11 = DYMsg(r10, @selector(removeObjectForKey:), r7);
    r12 = DYMsg(self, @selector(notifyChange));
    return;

label_0x039ca0: ;
label_0x039cdc: ;
label_0x039ce0: ;
label_0x039cec: ;
label_0x039cf0: ;
    return;
}

// [0x039d00..0x039dec]
- (BOOL)isSectionExpandedForId:(id)isSectionExpandedForId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v2;
    r1 = DYMsg(isSectionExpandedForId, @selector(length));
    if (!r1) goto label_0x039d30;
    r2 = DYMsg(isSectionExpandedForId, @selector(isEqualToString:), @"pinned");
    if (!r2) goto label_0x039d38;
    goto label_0x039d64;

label_0x039d30: ;
    goto label_0x039d6c;
    r3 = DYMsg(isSectionExpandedForId, @selector(isEqualToString:), @"friends");
    if (!r3) goto label_0x039d48;
    goto label_0x039d64;
    r4 = DYMsg(isSectionExpandedForId, @selector(isEqualToString:), @"groups");
    if (!r4) goto label_0x039d58;
    goto label_0x039d64;
    r5 = DYMsg(isSectionExpandedForId, @selector(isEqualToString:), @"system");
    if (!r5) goto label_0x039d7c;

label_0x039d64: ;
    r6 = DYMsg(v0, @selector(isSectionExpanded:), v2);
    return r6;

label_0x039d7c: ;
    r7 = DYMsg(@"tkks_message_section_exp_v1_", @selector(stringByAppendingString:), isSectionExpandedForId);
    r8 = DYMsg(r6, @selector(defaults));
    r9 = DYMsg(r8, @selector(objectForKey:), r7);
    if (!r9) goto label_0x039de0;
    r10 = DYMsg(r6, @selector(defaults));
    r11 = DYMsg(r10, @selector(boolForKey:), r7);
    goto label_0x039de4;

label_0x039de0: ;
    goto label_0x039d6c;

label_0x039d38: ;
label_0x039d48: ;
label_0x039d58: ;
label_0x039d6c: ;
label_0x039de4: ;
    return (BOOL)DYVal();
}

// [0x039dec..0x039ea4]
- (void)setSectionExpanded:(BOOL)sectionExpanded forId:(id)forId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v2;
    r1 = DYMsg(forId, @selector(length));
    if (!r1) goto label_0x039e54;
    r2 = DYMsg(forId, @selector(isEqualToString:), @"pinned");
    if (!r2) goto label_0x039e20;
    goto label_0x039e4c;
    r3 = DYMsg(forId, @selector(isEqualToString:), @"friends");
    if (!r3) goto label_0x039e30;
    goto label_0x039e4c;
    r4 = DYMsg(forId, @selector(isEqualToString:), @"groups");
    if (!r4) goto label_0x039e40;
    goto label_0x039e4c;
    r5 = DYMsg(forId, @selector(isEqualToString:), @"system");
    if (!r5) goto label_0x039e60;

label_0x039e4c: ;
    r6 = DYMsg(v0, @selector(setSection:expanded:), v2, sectionExpanded);

label_0x039e54: ;
    return;

label_0x039e60: ;
    r7 = DYMsg(@"tkks_message_section_exp_v1_", @selector(stringByAppendingString:), forId);
    r8 = DYMsg(self, @selector(defaults));
    r9 = DYMsg(r8, @selector(setBool:forKey:), sectionExpanded, r7);
    r10 = DYMsg(self, @selector(notifyChange));
    goto label_0x039e54;

label_0x039e20: ;
label_0x039e30: ;
label_0x039e40: ;
    return;
}

// [0x039ea4..0x039edc]
- (BOOL)specialCareEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks_special_care_enabled_v1");
    return r2;
}

// [0x039edc..0x039f1c]
- (void)setSpecialCareEnabled:(BOOL)specialCareEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), specialCareEnabled, @"tkks_special_care_enabled_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x039f1c..0x03a004]
- (id)specialCareMemberIDs {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks_special_care_members_v1");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"tkks_special_care_members_v1");
    if (!(r4 & 1)) goto label_0x039fe4;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x039fd4;

label_0x039f90: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x039fa0;
    r7 = DYCallSDK(objc_enumerationMutation, r2);
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if (!(r9 & 1)) goto label_0x039fc0;
    r10 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (!r10) goto label_0x039fc0;
    r11 = DYMsg(r5, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x039f94;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x039f90;
    r13 = DYMsg(r5, @selector(copy));
    goto label_0x039fe8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x03a000;
    return NSArray0__struct;

label_0x03a000: ;

label_0x039f94: ;
label_0x039fa0: ;
label_0x039fc0: ;
label_0x039fd4: ;
label_0x039fe4: ;
label_0x039fe8: ;
    return (id)DYVal();
}

// [0x03a004..0x03a094]
- (void)setSpecialCareMemberIDs:(id)specialCareMemberIDs {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((specialCareMemberIDs == 0) ? DYVal(NSArray0__struct ) : DYVal(specialCareMemberIDs)), @"tkks_special_care_members_v1");
    r3 = DYMsg(((specialCareMemberIDs == 0) ? DYVal(NSArray0__struct ) : DYVal(specialCareMemberIDs)), @selector(count));
    if (!r3) goto label_0x03a084;
    r4 = DYMsg(self, @selector(specialCareEnabled));
    if ((r4 & 1)) goto label_0x03a084;
    r5 = DYMsg(self, @selector(defaults));
    r6 = DYMsg(r5, @selector(setBool:forKey:), 1, @"tkks_special_care_enabled_v1");
    r7 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03a084: ;
    return;
}

// [0x03a094..0x03a254]
- (id)createCustomMessageGroupWithName:(id)name members:(id)members {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r2 = DYMsg(r1, @selector(UUIDString));
    r3 = DYMsg(r2, @selector(substringToIndex:), 8);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"custom_%@");
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(name, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
    if (r7) goto label_0x03a160;

label_0x03a160: ;
    r8 = DYMsg(self, @selector(customMessageGroups));
    r9 = DYMsg(r8, @selector(mutableCopy));
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r11 = DYMsg(r9, @selector(addObject:), r10);
    r12 = DYMsg(self, @selector(defaults));
    r13 = DYMsg(r12, @selector(setObject:forKey:), r9, @"tkks_custom_message_groups_v1");
    r14 = DYMsg(self, @selector(messageSectionOrder));
    r15 = DYMsg(r14, @selector(mutableCopy));
    r16 = DYMsg(r15, @selector(containsObject:), r4);
    if ((r16 & 1)) goto label_0x03a200;
    r17 = DYMsg(r15, @selector(addObject:), r4);

label_0x03a200: ;
    r18 = DYMsg(self, @selector(defaults));
    r19 = DYMsg(r18, @selector(setObject:forKey:), r15, @"tkks_message_section_order_v1");
    r20 = DYMsg(self, @selector(notifyChange));
    if (stack_chk_guard != stack_chk_guard) goto label_0x03a250;
    return r4;

label_0x03a250: ;
    return (id)DYVal();
}

// [0x03a254..0x03a3a8]
- (void)updateCustomMessageGroupId:(id)updateCustomMessageGroupId name:(id)name members:(id)members {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(updateCustomMessageGroupId, @selector(length));
    if (!r1) goto label_0x03a394;
    r2 = DYMsg(self, @selector(customMessageGroups));
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r3, @selector(count));
    if (0 >= r4) goto label_0x03a36c;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(isEqualToString:), updateCustomMessageGroupId);
    if (r7) goto label_0x03a2e8;
    goto label_0x03a2a4;
    r8 = DYMsg(r3, @selector(objectAtIndexedSubscript:), (0 + 1));
    r9 = DYMsg(r8, @selector(mutableCopy));
    if (!name) goto label_0x03a344;
    r10 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r11 = DYMsg(name, @selector(stringByTrimmingCharactersInSet:), r10);
    r12 = DYMsg(r11, @selector(length));
    r13 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), ((r12 == 0) ? DYVal(@"自定义分组" ) : DYVal(r11)), @"name");

label_0x03a344: ;
    if (!members) goto label_0x03a358;
    r14 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), members, @"members");
    r15 = DYMsg(r9, @selector(copy));
    r16 = DYMsg(r3, @selector(setObject:atIndexedSubscript:), r15, (0 + 1));

label_0x03a36c: ;
    r17 = DYMsg(self, @selector(defaults));
    r18 = DYMsg(r17, @selector(setObject:forKey:), r3, @"tkks_custom_message_groups_v1");
    r19 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03a2a4: ;
label_0x03a2e8: ;
label_0x03a358: ;
label_0x03a394: ;
    return;
}

// [0x03a3a8..0x03a4b4]
- (void)deleteCustomMessageGroupId:(id)deleteCustomMessageGroupId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(deleteCustomMessageGroupId, @selector(length));
    if (!r1) goto label_0x03a4a8;
    r2 = DYMsg(self, @selector(customMessageGroups));
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r3, @selector(count));

label_0x03a3f0: ;
    if (r4 <= 0) goto label_0x03a438;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), (r4 - 1));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(isEqualToString:), deleteCustomMessageGroupId);
    if (!r7) goto label_0x03a3f0;
    r8 = DYMsg(r3, @selector(removeObjectAtIndex:), (r4 - 1));
    goto label_0x03a3f0;

label_0x03a438: ;
    r9 = DYMsg(self, @selector(defaults));
    r10 = DYMsg(r9, @selector(setObject:forKey:), r3, @"tkks_custom_message_groups_v1");
    r11 = DYMsg(self, @selector(messageSectionOrder));
    r12 = DYMsg(r11, @selector(mutableCopy));
    r13 = DYMsg(r12, @selector(removeObject:), deleteCustomMessageGroupId);
    r14 = DYMsg(self, @selector(defaults));
    r15 = DYMsg(r14, @selector(setObject:forKey:), r12, @"tkks_message_section_order_v1");
    r16 = DYMsg(self, @selector(notifyChange));

label_0x03a4a8: ;
    return;
}

// [0x03a4b4..0x03a4f8] // Keys: tkks.inAppBanner.glassEnabled
- (BOOL)inAppBannerGlassEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x03a4f0;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"tkks.inAppBanner.glassEnabled");

label_0x03a4f0: ;
    return v0;
}

// [0x03a4f8..0x03a538] // Keys: tkks.inAppBanner.glassEnabled
- (void)setInAppBannerGlassEnabled:(BOOL)inAppBannerGlassEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), inAppBannerGlassEnabled, @"tkks.inAppBanner.glassEnabled");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03a538..0x03a57c] // Keys: tkks.chat.glassEnabled.v1
- (BOOL)chatGlassEnabled {
    DYVal r1, r2, r3;
    DYVal v0, v1;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x03a574;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"tkks.chat.glassEnabled.v1");

label_0x03a574: ;
    return v0;
}

// [0x03a57c..0x03a580]
- (BOOL)chatMessageStyleEnabled {
    return self->_chatMessageStyleEnabled;
}

// [0x03a580..0x03a5c0] // Keys: tkks.chat.messageStyle.enabled
- (void)setChatMessageStyleEnabled:(BOOL)chatMessageStyleEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatMessageStyleEnabled, @"tkks.chat.messageStyle.enabled");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03a5c0..0x03a624] // Keys: tkks.chat.glassEnabled.v1, tkks.chat.messageStyle.enabled
- (void)setChatGlassEnabled:(BOOL)chatGlassEnabled {
    DYVal r1, r2, r3, r4;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatGlassEnabled, @"tkks.chat.glassEnabled.v1");
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setBool:forKey:), chatGlassEnabled, @"tkks.chat.messageStyle.enabled");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03a624..0x03a66c] // Keys: tkks.chat.style.v1
- (NSInteger)chatStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.chat.style.v1");
    return (((r2 - 3) != 3) ? ((r2 == 2) ? DYVal(r2 ) : DYVal(0)) : (0 + 1));
}

// [0x03a66c..0x03a6bc] // Keys: tkks.chat.style.v1
- (void)setChatStyle:(NSInteger)chatStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), (((chatStyle - 3) != 3) ? ((chatStyle == 2) ? DYVal(chatStyle ) : DYVal(0)) : (0 + 1)), @"tkks.chat.style.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03a6bc..0x03a734]
- (BOOL)telegramBool:(id)telegramBool default:(BOOL)default_2 {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), telegramBool);
    if (!r2) goto label_0x03a71c;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(boolForKey:), telegramBool);
    return r4;

label_0x03a71c: ;
    return (BOOL)DYVal();
}

// [0x03a734..0x03a778]
- (void)setTelegramBool:(BOOL)telegramBool key:(id)key {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), telegramBool, key);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03a778..0x03a800]
- (double)telegramFloat:(id)telegramFloat default:(double)default_2 min:(double)min max:(double)max {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), telegramFloat);
    if (!r2) goto label_0x03a7f0;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(doubleForKey:), telegramFloat);
    return telegramFloat;

label_0x03a7f0: ;
    return (double)DYVal();
}

// [0x03a800..0x03a870]
- (void)setTelegramFloat:(double)telegramFloat key:(id)key min:(double)min max:(double)max {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), telegramFloat, key);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03a870..0x03a8f8]
- (NSInteger)telegramInt:(id)telegramInt default:(NSInteger)default_2 min:(NSInteger)min max:(NSInteger)max {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), telegramInt);
    if (!r2) goto label_0x03a8e8;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(integerForKey:), telegramInt);
    return ((min > ((max < r4) ? DYVal(max ) : DYVal(r4))) ? min : ((max < r4) ? DYVal(max ) : DYVal(r4)));

label_0x03a8e8: ;
    return (NSInteger)DYVal();
}

// [0x03a8f8..0x03a964]
- (void)setTelegramInt:(NSInteger)telegramInt key:(id)key min:(NSInteger)min max:(NSInteger)max {
    DYVal r1, r3, tmp2;
    r1 = DYMsg(self, @selector(defaults));
    tmp2 = ((min > ((max < telegramInt) ? DYVal(max ) : DYVal(telegramInt))) ? min : ((max < telegramInt) ? DYVal(max ) : DYVal(telegramInt)));
    r3 = DYMsg(r1, @selector(setInteger:forKey:), tmp2, key);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03a964..0x03a970]
- (BOOL)telegramGroupHeaderEnabled {
    return self->_telegramGroupHeaderEnabled;
}

// [0x03a970..0x03a97c]
- (void)setTelegramGroupHeaderEnabled:(BOOL)telegramGroupHeaderEnabled {
    self->_telegramGroupHeaderEnabled = telegramGroupHeaderEnabled;
    return;
}

// [0x03a97c..0x03a9c0] // Keys: tkks.chat.tg.avatarShape
- (NSInteger)telegramAvatarShape {
    DYVal r1;
    r1 = DYMsg(self, @selector(telegramInt:default:min:max:), @"tkks.chat.tg.avatarShape", 9, 0, 14);
    return ((r1 < 2) ? 9 : ((r1 > 4) ? DYVal(r1 ) : DYVal(4)));
}

// [0x03a9c0..0x03a9d4]
- (void)setTelegramAvatarShape:(NSInteger)telegramAvatarShape {
    self->_telegramAvatarShape = telegramAvatarShape;
    return;
}

// [0x03a9d4..0x03a9f0]
- (NSInteger)telegramAvatarShapeMode {
    return self->_telegramAvatarShapeMode;
}

// [0x03a9f0..0x03a9fc]
- (void)setTelegramAvatarShapeMode:(NSInteger)telegramAvatarShapeMode {
    self->_telegramAvatarShapeMode = telegramAvatarShapeMode;
    return;
}

// [0x03a9fc..0x03aa24] // Keys: tkks.chat.tg.avatarSize
- (double)telegramAvatarSize {
    DYVal v3, v4, v5;
    return DYMsg(self, @selector(telegramFloat:default:min:max:), @"tkks.chat.tg.avatarSize", v3, v4, v5);
}

// [0x03aa24..0x03aa40]
- (void)setTelegramAvatarSize:(double)telegramAvatarSize {
    self->_telegramAvatarSize = telegramAvatarSize;
    return;
}

// [0x03aa40..0x03ab70] // Keys: tkks.chat.tg.avatarAlign, tkks.chat.tg.avatarAlign.v2
- (NSInteger)telegramAvatarAlign {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.chat.tg.avatarAlign.v2");
    if (!(r2 & 1)) goto label_0x03aaa4;
    return DYMsg(self, @selector(telegramInt:default:min:max:), @"tkks.chat.tg.avatarAlign", 0, 0, 3);

label_0x03aaa4: ;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(objectForKey:), @"tkks.chat.tg.avatarAlign");
    if (!r4) goto label_0x03aafc;
    r5 = DYMsg(self, @selector(defaults));
    r6 = DYMsg(r5, @selector(integerForKey:), @"tkks.chat.tg.avatarAlign");
    goto label_0x03ab00;

label_0x03aafc: ;
    r7 = DYMsg(self, @selector(defaults));
    r8 = DYMsg(r7, @selector(setInteger:forKey:), ((0 != 1) ? ((0 == 2) ? DYVal(3 ) : DYVal(0)) : (0 + 1)), @"tkks.chat.tg.avatarAlign");
    r9 = DYMsg(self, @selector(defaults));
    r10 = DYMsg(r9, @selector(setBool:forKey:), 1, @"tkks.chat.tg.avatarAlign.v2");
    return ((0 != 1) ? ((0 == 2) ? DYVal(3 ) : DYVal(0)) : (0 + 1));

label_0x03ab00: ;
    return (NSInteger)DYVal();
}

// [0x03ab70..0x03abc8] // Keys: tkks.chat.tg.avatarAlign, tkks.chat.tg.avatarAlign.v2
- (void)setTelegramAvatarAlign:(NSInteger)telegramAvatarAlign {
    DYVal r1, r2;
    DYVal v2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), 1, @"tkks.chat.tg.avatarAlign.v2");
    DYMsg(self, @selector(setTelegramInt:key:min:max:), telegramAvatarAlign, @"tkks.chat.tg.avatarAlign", 0, 3);
    return;
}

// [0x03abc8..0x03abe4]
- (NSInteger)telegramDateFormat {
    return self->_telegramDateFormat;
}

// [0x03abe4..0x03abf8]
- (void)setTelegramDateFormat:(NSInteger)telegramDateFormat {
    self->_telegramDateFormat = telegramDateFormat;
    return;
}

// [0x03abf8..0x03ac14]
- (double)telegramHeaderFontSize {
    return self->_telegramHeaderFontSize;
}

// [0x03ac14..0x03ac28]
- (void)setTelegramHeaderFontSize:(double)telegramHeaderFontSize {
    self->_telegramHeaderFontSize = telegramHeaderFontSize;
    return;
}

// [0x03ac28..0x03ac74] // Keys: tkks.chat.tg.headerColor
- (id)telegramHeaderColorHex {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.chat.tg.headerColor");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x03ac74..0x03acc0] // Keys: tkks.chat.tg.headerColor
- (void)setTelegramHeaderColorHex:(id)telegramHeaderColorHex {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((telegramHeaderColorHex == 0) ? DYVal(@"" ) : DYVal(telegramHeaderColorHex)), @"tkks.chat.tg.headerColor");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03acc0..0x03acf8]
- (id)telegramHeaderColor {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(telegramHeaderColorHex));
    r2 = hook_or_fn_0x0486ac(r1);
    return r2;
}

// [0x03acf8..0x03ad20] // Keys: tkks.chat.tg.groupSpacing
- (double)telegramGroupSpacing {
    DYVal v3, v4, v5;
    return DYMsg(self, @selector(telegramFloat:default:min:max:), @"tkks.chat.tg.groupSpacing", v3, v4, v5);
}

// [0x03ad20..0x03ad3c]
- (void)setTelegramGroupSpacing:(double)telegramGroupSpacing {
    self->_telegramGroupSpacing = telegramGroupSpacing;
    return;
}

// [0x03ad3c..0x03ad58]
- (double)telegramMessageSpacing {
    return self->_telegramMessageSpacing;
}

// [0x03ad58..0x03ad6c]
- (void)setTelegramMessageSpacing:(double)telegramMessageSpacing {
    self->_telegramMessageSpacing = telegramMessageSpacing;
    return;
}

// [0x03ad6c..0x03ad8c] // Keys: tkks.chat.tg.bubbleMargin
- (double)telegramBubbleMargin {
    DYVal v3, v4, v5;
    return DYMsg(self, @selector(telegramFloat:default:min:max:), @"tkks.chat.tg.bubbleMargin", v3, v4, v5);
}

// [0x03ad8c..0x03ada8]
- (void)setTelegramBubbleMargin:(double)telegramBubbleMargin {
    self->_telegramBubbleMargin = telegramBubbleMargin;
    return;
}

// [0x03ada8..0x03adb4]
- (BOOL)telegramSmallTimeEnabled {
    return self->_telegramSmallTimeEnabled;
}

// [0x03adb4..0x03adc0]
- (void)setTelegramSmallTimeEnabled:(BOOL)telegramSmallTimeEnabled {
    self->_telegramSmallTimeEnabled = telegramSmallTimeEnabled;
    return;
}

// [0x03adc0..0x03add8]
- (double)telegramSmallTimeFontSize {
    return self->_telegramSmallTimeFontSize;
}

// [0x03add8..0x03adec]
- (void)setTelegramSmallTimeFontSize:(double)telegramSmallTimeFontSize {
    self->_telegramSmallTimeFontSize = telegramSmallTimeFontSize;
    return;
}

// [0x03adec..0x03ae38] // Keys: tkks.chat.tg.smallTimeColor
- (id)telegramSmallTimeColorHex {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.chat.tg.smallTimeColor");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x03ae38..0x03ae84] // Keys: tkks.chat.tg.smallTimeColor
- (void)setTelegramSmallTimeColorHex:(id)telegramSmallTimeColorHex {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((telegramSmallTimeColorHex == 0) ? DYVal(@"" ) : DYVal(telegramSmallTimeColorHex)), @"tkks.chat.tg.smallTimeColor");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03ae84..0x03aebc]
- (id)telegramSmallTimeColor {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(telegramSmallTimeColorHex));
    r2 = hook_or_fn_0x0486ac(r1);
    return r2;
}

// [0x03aebc..0x03aec8]
- (BOOL)telegramNamePillEnabled {
    return self->_telegramNamePillEnabled;
}

// [0x03aec8..0x03aed4]
- (void)setTelegramNamePillEnabled:(BOOL)telegramNamePillEnabled {
    self->_telegramNamePillEnabled = telegramNamePillEnabled;
    return;
}

// [0x03aed4..0x03aef4] // Keys: tkks.chat.tg.namePillAlpha
- (double)telegramNamePillAlpha {
    DYVal v3, v4, v5;
    return DYMsg(self, @selector(telegramFloat:default:min:max:), @"tkks.chat.tg.namePillAlpha", v3, v4, v5);
}

// [0x03aef4..0x03af0c]
- (void)setTelegramNamePillAlpha:(double)telegramNamePillAlpha {
    self->_telegramNamePillAlpha = telegramNamePillAlpha;
    return;
}

// [0x03af0c..0x03af18]
- (BOOL)telegramRailEnabled {
    return self->_telegramRailEnabled;
}

// [0x03af18..0x03af24]
- (void)setTelegramRailEnabled:(BOOL)telegramRailEnabled {
    self->_telegramRailEnabled = telegramRailEnabled;
    return;
}

// [0x03af24..0x03af40]
- (NSInteger)telegramRailSide {
    return self->_telegramRailSide;
}

// [0x03af40..0x03af4c]
- (void)setTelegramRailSide:(NSInteger)telegramRailSide {
    self->_telegramRailSide = telegramRailSide;
    return;
}

// [0x03af4c..0x03af7c] // Keys: tkks.chat.tg.railBtn
- (double)telegramRailButtonSize {
    DYVal v3, v4, v5;
    return DYMsg(self, @selector(telegramFloat:default:min:max:), @"tkks.chat.tg.railBtn", v3, v4, v5);
}

// [0x03af7c..0x03afa0] // Keys: tkks.chat.tg.railBtn
- (void)setTelegramRailButtonSize:(double)telegramRailButtonSize {
    DYVal v3, v4, v5;
    DYMsg(self, @selector(setTelegramFloat:key:min:max:), @"tkks.chat.tg.railBtn", v3, v4, v5);
    return;
}

// [0x03afa0..0x03afc0] // Keys: tkks.chat.tg.railAlpha
- (double)telegramRailAlpha {
    DYVal v3, v4, v5;
    return DYMsg(self, @selector(telegramFloat:default:min:max:), @"tkks.chat.tg.railAlpha", v3, v4, v5);
}

// [0x03afc0..0x03afd8]
- (void)setTelegramRailAlpha:(double)telegramRailAlpha {
    self->_telegramRailAlpha = telegramRailAlpha;
    return;
}

// [0x03afd8..0x03afe4]
- (BOOL)telegramSparkEnabled {
    return self->_telegramSparkEnabled;
}

// [0x03afe4..0x03aff0]
- (void)setTelegramSparkEnabled:(BOOL)telegramSparkEnabled {
    self->_telegramSparkEnabled = telegramSparkEnabled;
    return;
}

// [0x03aff0..0x03affc]
- (BOOL)telegramHideNativeTime {
    return self->_telegramHideNativeTime;
}

// [0x03affc..0x03b008]
- (void)setTelegramHideNativeTime:(BOOL)telegramHideNativeTime {
    self->_telegramHideNativeTime = telegramHideNativeTime;
    return;
}

// [0x03b008..0x03b048] // Keys: tkks.comment.style.v1
- (NSInteger)commentStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.comment.style.v1");
    return ((r2 > 3) ? DYVal(0 ) : DYVal(r2));
}

// [0x03b048..0x03b090] // Keys: tkks.comment.style.v1
- (void)setCommentStyle:(NSInteger)commentStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((commentStyle > 3) ? DYVal(0 ) : DYVal(commentStyle)), @"tkks.comment.style.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b090..0x03b0c8] // Keys: tkks.home.glassEnabled.v1
- (BOOL)homeGlassEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.home.glassEnabled.v1");
    return r2;
}

// [0x03b0c8..0x03b1c4] // Keys: tkks.home.glassEnabled.v1, tkks.home.rail.collapse, tkks.home.rail.glass
- (void)setHomeGlassEnabled:(BOOL)homeGlassEnabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.home.rail.collapse");
    if (r2) goto label_0x03b138;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(self, @selector(homeGlassEnabled));
    r5 = DYMsg(r3, @selector(setBool:forKey:), r4, @"tkks.home.rail.collapse");

label_0x03b138: ;
    r6 = DYMsg(self, @selector(defaults));
    r7 = DYMsg(r6, @selector(objectForKey:), @"tkks.home.rail.glass");
    if (r7) goto label_0x03b194;
    r8 = DYMsg(self, @selector(defaults));
    r9 = DYMsg(self, @selector(homeGlassEnabled));
    r10 = DYMsg(r8, @selector(setBool:forKey:), r9, @"tkks.home.rail.glass");

label_0x03b194: ;
    r11 = DYMsg(self, @selector(defaults));
    r12 = DYMsg(r11, @selector(setBool:forKey:), homeGlassEnabled, @"tkks.home.glassEnabled.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b1c4..0x03b24c] // Keys: tkks.home.rail.collapse
- (BOOL)homeRailAutoCollapse {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.home.rail.collapse");
    if (!r2) goto label_0x03b22c;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"tkks.home.rail.collapse");
    goto label_0x03b238;

label_0x03b22c: ;
    r5 = DYMsg(r4, @selector(homeGlassEnabled));
    return r5;

label_0x03b238: ;
    return (BOOL)DYVal();
}

// [0x03b24c..0x03b28c] // Keys: tkks.home.rail.collapse
- (void)setHomeRailAutoCollapse:(BOOL)homeRailAutoCollapse {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), homeRailAutoCollapse, @"tkks.home.rail.collapse");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b28c..0x03b318] // Keys: tkks.home.rail.collapseSec
- (NSInteger)homeRailAutoCollapseSeconds {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.home.rail.collapseSec");
    if (!r2) goto label_0x03b30c;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(integerForKey:), @"tkks.home.rail.collapseSec");
    goto label_0x03b310;

label_0x03b30c: ;

label_0x03b310: ;
    return v0;
}

// [0x03b318..0x03b36c] // Keys: tkks.home.rail.collapseSec
- (void)setHomeRailAutoCollapseSeconds:(NSInteger)homeRailAutoCollapseSeconds {
    DYVal r2, r3, tmp1;
    tmp1 = ((((homeRailAutoCollapseSeconds > 1) ? homeRailAutoCollapseSeconds : (0 + 1)) < 30) ? ((homeRailAutoCollapseSeconds > 1) ? homeRailAutoCollapseSeconds : (0 + 1)) : 30);
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), tmp1, @"tkks.home.rail.collapseSec");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b36c..0x03b3f4] // Keys: tkks.home.rail.glass
- (BOOL)homeRailGlassEnabled {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.home.rail.glass");
    if (!r2) goto label_0x03b3d4;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"tkks.home.rail.glass");
    goto label_0x03b3e0;

label_0x03b3d4: ;
    r5 = DYMsg(r4, @selector(homeGlassEnabled));
    return r5;

label_0x03b3e0: ;
    return (BOOL)DYVal();
}

// [0x03b3f4..0x03b458] // Keys: tkks.home.rail.glass, tkks.home.rail.glassPerItem
- (void)setHomeRailGlassEnabled:(BOOL)homeRailGlassEnabled {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), homeRailGlassEnabled, @"tkks.home.rail.glass");
    if ((homeRailGlassEnabled & 1)) goto label_0x03b44c;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setBool:forKey:), 0, @"tkks.home.rail.glassPerItem");

label_0x03b44c: ;
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b458..0x03b4d4] // Keys: tkks.home.rail.glassPerItem
- (BOOL)homeRailGlassPerItem {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.home.rail.glassPerItem");
    if (!r2) goto label_0x03b4c8;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"tkks.home.rail.glassPerItem");
    goto label_0x03b4cc;

label_0x03b4c8: ;

label_0x03b4cc: ;
    return v0;
}

// [0x03b4d4..0x03b538] // Keys: tkks.home.rail.glass, tkks.home.rail.glassPerItem
- (void)setHomeRailGlassPerItem:(BOOL)homeRailGlassPerItem {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), homeRailGlassPerItem, @"tkks.home.rail.glassPerItem");
    if (!homeRailGlassPerItem) goto label_0x03b52c;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setBool:forKey:), 1, @"tkks.home.rail.glass");

label_0x03b52c: ;
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b538..0x03b568]
- (NSInteger)homeRailGlassStyle {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(self, @selector(homeRailGlassPerItem));
    if (!(r1 & 1)) goto label_0x03b558;
    goto label_0x03b560;
    r2 = DYMsg(self, @selector(homeRailGlassEnabled));

label_0x03b560: ;
    return v0;

label_0x03b558: ;
    return (NSInteger)DYVal();
}

// [0x03b568..0x03b5d8] // Keys: tkks.home.rail.glass, tkks.home.rail.glassPerItem
- (void)setHomeRailGlassStyle:(NSInteger)homeRailGlassStyle {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), (homeRailGlassStyle > 1), @"tkks.home.rail.glassPerItem");
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setBool:forKey:), (homeRailGlassStyle > 0), @"tkks.home.rail.glass");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b5d8..0x03b624] // Keys: tkks.home.rail.verticalOffset
- (NSInteger)homeRailVerticalOffset {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.home.rail.verticalOffset");
    return ((((r2 > -0x64) ? DYVal(r2 ) : DYVal(-100)) < 0x64) ? ((r2 > -0x64) ? DYVal(r2 ) : DYVal(-100)) : 100);
}

// [0x03b624..0x03b694] // Keys: tkks.home.rail.verticalOffset
- (void)setHomeRailVerticalOffset:(NSInteger)homeRailVerticalOffset {
    DYVal r2, r3, r4, tmp1;
    tmp1 = ((((homeRailVerticalOffset > -0x64) ? DYVal(homeRailVerticalOffset ) : DYVal(-100)) < 0x64) ? ((homeRailVerticalOffset > -0x64) ? DYVal(homeRailVerticalOffset ) : DYVal(-100)) : 100);
    r2 = DYMsg(self, @selector(homeRailVerticalOffset));
    if (r2 != tmp1) goto label_0x03b664;
    return;

label_0x03b664: ;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setInteger:forKey:), tmp1, @"tkks.home.rail.verticalOffset");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b694..0x03b6cc] // Keys: tkks.home.dock.glowEnabled
- (BOOL)homeDockGlowEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.home.dock.glowEnabled");
    return r2;
}

// [0x03b6cc..0x03b724] // Keys: tkks.home.dock.glowEnabled
- (void)setHomeDockGlowEnabled:(BOOL)homeDockGlowEnabled {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(homeDockGlowEnabled));
    if (homeDockGlowEnabled == r1) goto label_0x03b71c;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setBool:forKey:), homeDockGlowEnabled, @"tkks.home.dock.glowEnabled");
    DYMsg(self, @selector(notifyChange));
    return;

label_0x03b71c: ;
    return;
}

// [0x03b724..0x03b75c] // Keys: tkks.chat.input.glowEnabled
- (BOOL)chatInputGlowEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.chat.input.glowEnabled");
    return r2;
}

// [0x03b75c..0x03b7b4] // Keys: tkks.chat.input.glowEnabled
- (void)setChatInputGlowEnabled:(BOOL)chatInputGlowEnabled {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(chatInputGlowEnabled));
    if (chatInputGlowEnabled == r1) goto label_0x03b7ac;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setBool:forKey:), chatInputGlowEnabled, @"tkks.chat.input.glowEnabled");
    DYMsg(self, @selector(notifyChange));
    return;

label_0x03b7ac: ;
    return;
}

// [0x03b7b4..0x03b7ec] // Keys: tkks.chat.title.glowEnabled
- (BOOL)chatTitleGlowEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.chat.title.glowEnabled");
    return r2;
}

// [0x03b7ec..0x03b844] // Keys: tkks.chat.title.glowEnabled
- (void)setChatTitleGlowEnabled:(BOOL)chatTitleGlowEnabled {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(chatTitleGlowEnabled));
    if (chatTitleGlowEnabled == r1) goto label_0x03b83c;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setBool:forKey:), chatTitleGlowEnabled, @"tkks.chat.title.glowEnabled");
    DYMsg(self, @selector(notifyChange));
    return;

label_0x03b83c: ;
    return;
}

// [0x03b844..0x03b848]
- (BOOL)homeVideoFullScreen {
    return self->_homeVideoFullScreen;
}

// [0x03b848..0x03b84c]
- (void)setHomeVideoFullScreen:(BOOL)homeVideoFullScreen {
    self->_homeVideoFullScreen = homeVideoFullScreen;
    return;
}

// [0x03b84c..0x03b850]
- (BOOL)progressPersistent {
    return self->_progressPersistent;
}

// [0x03b850..0x03b854]
- (void)setProgressPersistent:(BOOL)progressPersistent {
    self->_progressPersistent = progressPersistent;
    return;
}

// [0x03b854..0x03b858]
- (NSInteger)progressTimePlacement {
    return self->_progressTimePlacement;
}

// [0x03b858..0x03b85c]
- (void)setProgressTimePlacement:(NSInteger)progressTimePlacement {
    self->_progressTimePlacement = progressTimePlacement;
    return;
}

// [0x03b85c..0x03b860]
- (id)hiddenPlaybackItems {
    return self->_hiddenPlaybackItems;
}

// [0x03b860..0x03b864]
- (void)setHiddenPlaybackItems:(id)hiddenPlaybackItems {
    self->_hiddenPlaybackItems = hiddenPlaybackItems;
    return;
}

// [0x03b864..0x03b8ec] // Keys: tkks.home.hideChannelTabs, tkks.home.hideRecommendation
- (BOOL)homeHideChannelTabs {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.home.hideChannelTabs");
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(boolForKey:), ((r2 == 0) ? DYVal(@"tkks.home.hideRecommendation" ) : DYVal(@"tkks.home.hideChannelTabs")));
    return r4;
}

// [0x03b8ec..0x03b92c] // Keys: tkks.home.hideChannelTabs
- (void)setHomeHideChannelTabs:(BOOL)homeHideChannelTabs {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), homeHideChannelTabs, @"tkks.home.hideChannelTabs");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b92c..0x03b974]
- (NSInteger)homeOffsetForKey:(id)homeOffsetForKey {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), homeOffsetForKey);
    return ((v8 < 0x64) ? DYVal(v8 ) : DYVal(100));
}

// [0x03b974..0x03b9c4]
- (void)setHomeOffset:(NSInteger)homeOffset forKey:(id)forKey {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((v8 < 0x64) ? DYVal(v8 ) : DYVal(100)), forKey);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03b9c4..0x03b9d0]
- (NSInteger)homeVideoProgressOffset {
    return self->_homeVideoProgressOffset;
}

// [0x03b9d0..0x03b9dc]
- (void)setHomeVideoProgressOffset:(NSInteger)homeVideoProgressOffset {
    self->_homeVideoProgressOffset = homeVideoProgressOffset;
    return;
}

// [0x03b9dc..0x03b9e8]
- (NSInteger)homeImageIndicatorOffset {
    return self->_homeImageIndicatorOffset;
}

// [0x03b9e8..0x03b9f4]
- (void)setHomeImageIndicatorOffset:(NSInteger)homeImageIndicatorOffset {
    self->_homeImageIndicatorOffset = homeImageIndicatorOffset;
    return;
}

// [0x03b9f4..0x03ba00]
- (NSInteger)homeRelatedBarOffset {
    return self->_homeRelatedBarOffset;
}

// [0x03ba00..0x03ba0c]
- (void)setHomeRelatedBarOffset:(NSInteger)homeRelatedBarOffset {
    self->_homeRelatedBarOffset = homeRelatedBarOffset;
    return;
}

// [0x03ba0c..0x03ba5c] // Keys: tkks.home.rail.iconChoices
- (BOOL)homeRailHasIconChoices {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"tkks.home.rail.iconChoices");
    r3 = DYMsg(r2, @selector(count));
    return (r3 != 0);
}

// [0x03ba5c..0x03badc] // Keys: tkks.home.rail.iconChoices
- (id)homeRailIconChoiceForKey:(id)homeRailIconChoiceForKey {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"tkks.home.rail.iconChoices");
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), homeRailIconChoiceForKey);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, homeRailIconChoiceForKey);
    return ((cond != 0) ? DYVal(r3 ) : DYVal(@""));
}

// [0x03badc..0x03bba8] // Keys: tkks.home.rail.iconChoices
- (void)setHomeRailIconChoice:(id)homeRailIconChoice forKey:(id)forKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"tkks.home.rail.iconChoices");
    r3 = DYMsg(r2, @selector(mutableCopy));
    if (!r3) goto label_0x03bb38;
    goto label_0x03bb44;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r5 = DYMsg(homeRailIconChoice, @selector(length));
    if (!r5) goto label_0x03bb64;
    r6 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), homeRailIconChoice, forKey);
    goto label_0x03bb6c;
    r7 = DYMsg(r4, @selector(removeObjectForKey:), forKey);

label_0x03bb6c: ;
    r8 = DYMsg(self, @selector(defaults));
    r9 = DYMsg(r8, @selector(setObject:forKey:), r4, @"tkks.home.rail.iconChoices");
    r10 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03bb38: ;
label_0x03bb44: ;
label_0x03bb64: ;
    return;
}

// [0x03bba8..0x03bbe0] // Keys: tkks.home.dockEnabled.v1
- (BOOL)homeDockEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.home.dockEnabled.v1");
    return r2;
}

// [0x03bbe0..0x03bc20] // Keys: tkks.home.dockEnabled.v1
- (void)setHomeDockEnabled:(BOOL)homeDockEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), homeDockEnabled, @"tkks.home.dockEnabled.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03bc20..0x03bc58] // Keys: tkks.home.doubleColumnImmersion.v1
- (BOOL)homeDoubleColumnImmersionEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.home.doubleColumnImmersion.v1");
    return r2;
}

// [0x03bc58..0x03bc98] // Keys: tkks.home.doubleColumnImmersion.v1
- (void)setHomeDoubleColumnImmersionEnabled:(BOOL)homeDoubleColumnImmersionEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), homeDoubleColumnImmersionEnabled, @"tkks.home.doubleColumnImmersion.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03bc98..0x03bcd0] // Keys: tkks.profile.gridGlass.v1
- (BOOL)profileGridGlassEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.profile.gridGlass.v1");
    return r2;
}

// [0x03bcd0..0x03bd10] // Keys: tkks.profile.gridGlass.v1
- (void)setProfileGridGlassEnabled:(BOOL)profileGridGlassEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), profileGridGlassEnabled, @"tkks.profile.gridGlass.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03bd10..0x03bd48] // Keys: tkks.profile.gridGlow.v1
- (BOOL)profileGridGlowEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.profile.gridGlow.v1");
    return r2;
}

// [0x03bd48..0x03bd88] // Keys: tkks.profile.gridGlow.v1
- (void)setProfileGridGlowEnabled:(BOOL)profileGridGlowEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), profileGridGlowEnabled, @"tkks.profile.gridGlow.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03bd88..0x03bdf0] // Keys: tkks.profile.gridRadius.v1
- (double)profileGridCornerRadius {
    DYVal r1, r2, r3;
    DYVal v1;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.profile.gridRadius.v1");
    if (!r2) goto label_0x03bdcc;
    r3 = DYMsg(r2, @selector(doubleValue));
    goto label_0x03bdd0;

label_0x03bdcc: ;

label_0x03bdd0: ;
    return d0;
}

// [0x03bdf0..0x03be3c] // Keys: tkks.profile.gridRadius.v1
- (void)setProfileGridCornerRadius:(double)profileGridCornerRadius {
    DYVal r1, r2;
    DYVal v1, v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.profile.gridRadius.v1", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03be3c..0x03be74] // Keys: tkks.home.hideSearch.v1
- (BOOL)homeHideSearch {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.home.hideSearch.v1");
    return r2;
}

// [0x03be74..0x03beb4] // Keys: tkks.home.hideSearch.v1
- (void)setHomeHideSearch:(BOOL)homeHideSearch {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), homeHideSearch, @"tkks.home.hideSearch.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03beb4..0x03beec] // Keys: tkks.home.hideMenu.v1
- (BOOL)homeHideMenu {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.home.hideMenu.v1");
    return r2;
}

// [0x03beec..0x03bf2c] // Keys: tkks.home.hideMenu.v1
- (void)setHomeHideMenu:(BOOL)homeHideMenu {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), homeHideMenu, @"tkks.home.hideMenu.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03bf2c..0x03bfc8] // Keys: tkks.dock.tabSpacing.v1, tkks.dock.tabSpacing.v2
- (NSInteger)dockTabSpacing {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v1, v2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.dock.tabSpacing.v2");
    r3 = DYMsg(self, @selector(defaults));
    if (!r2) goto label_0x03bfa4;
    r4 = DYMsg(r3, @selector(integerForKey:), @"tkks.dock.tabSpacing.v2");
    goto label_0x03bfc0;

label_0x03bfa4: ;
    r5 = DYMsg(r3, @selector(integerForKey:), @"tkks.dock.tabSpacing.v1");

label_0x03bfc0: ;
    return v0;
}

// [0x03bfc8..0x03c02c] // Keys: tkks.dock.tabSpacing.v2
- (void)setDockTabSpacing:(NSInteger)dockTabSpacing {
    DYVal r1, r2, r3;
    DYVal v2;
    r1 = DYMsg(self, @selector(dockTabSpacing));
    if (r1 != ((dockTabSpacing >= 0) ? (dockTabSpacing > 0) : 0)) goto label_0x03bffc;
    return;

label_0x03bffc: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), ((dockTabSpacing >= 0) ? (dockTabSpacing > 0) : 0), @"tkks.dock.tabSpacing.v2");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c02c..0x03c064] // Keys: tkks.dock.showsTitles.v1
- (BOOL)dockShowsTitles {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.dock.showsTitles.v1");
    return r2;
}

// [0x03c064..0x03c0a4] // Keys: tkks.dock.showsTitles.v1
- (void)setDockShowsTitles:(BOOL)dockShowsTitles {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), dockShowsTitles, @"tkks.dock.showsTitles.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c0a4..0x03c0dc] // Keys: tkks.dock.hidesUnreadBadges.v1
- (BOOL)dockHidesUnreadBadges {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.dock.hidesUnreadBadges.v1");
    return r2;
}

// [0x03c0dc..0x03c11c] // Keys: tkks.dock.hidesUnreadBadges.v1
- (void)setDockHidesUnreadBadges:(BOOL)dockHidesUnreadBadges {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), dockHidesUnreadBadges, @"tkks.dock.hidesUnreadBadges.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c11c..0x03c154]
- (NSInteger)homeRailIconStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks_home_rail_icon_style_v1");
    return ((r2 < 6) ? DYVal(r2 ) : DYVal(0));
}

// [0x03c154..0x03c194]
- (void)setHomeRailIconStyle:(NSInteger)homeRailIconStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((homeRailIconStyle < 6) ? DYVal(homeRailIconStyle ) : DYVal(0)), @"tkks_home_rail_icon_style_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c194..0x03c1d0]
- (NSInteger)dockIconPreset {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks_dock_icon_preset_v1");
    return ((r2 < 5) ? DYVal(r2 ) : DYVal(0));
}

// [0x03c1d0..0x03c210]
- (void)setDockIconPreset:(NSInteger)dockIconPreset {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((dockIconPreset < 5) ? DYVal(dockIconPreset ) : DYVal(0)), @"tkks_dock_icon_preset_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c210..0x03c248]
- (NSInteger)dockFabSide {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks_dock_fab_side_v1");
    return (r2 == 1);
}

// [0x03c248..0x03c290]
- (void)setDockFabSide:(NSInteger)dockFabSide {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), (dockFabSide == 1), @"tkks_dock_fab_side_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c290..0x03c2c8]
- (NSInteger)dockFabMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks_dock_fab_mode_v1");
    return ((r2 < 4) ? DYVal(r2 ) : DYVal(0));
}

// [0x03c2c8..0x03c308]
- (void)setDockFabMode:(NSInteger)dockFabMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((dockFabMode < 4) ? DYVal(dockFabMode ) : DYVal(0)), @"tkks_dock_fab_mode_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c308..0x03c340]
- (NSInteger)dockFabAction {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks_dock_fab_action_v1");
    return ((r2 < 6) ? DYVal(r2 ) : DYVal(0));
}

// [0x03c340..0x03c380]
- (void)setDockFabAction:(NSInteger)dockFabAction {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((dockFabAction < 6) ? DYVal(dockFabAction ) : DYVal(0)), @"tkks_dock_fab_action_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c380..0x03c3bc]
- (NSInteger)dockAutoCollapseSeconds {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks_dock_auto_collapse_sec_v1");
    return ((v8 < 30) ? DYVal(v8 ) : DYVal(30));
}

// [0x03c3bc..0x03c40c]
- (void)setDockAutoCollapseSeconds:(NSInteger)dockAutoCollapseSeconds {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((v8 < 30) ? DYVal(v8 ) : DYVal(30)), @"tkks_dock_auto_collapse_sec_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c40c..0x03c448]
- (NSInteger)dockCollapseSide {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks_dock_collapse_side_v1");
    return ((r2 < 5) ? DYVal(r2 ) : DYVal(0));
}

// [0x03c448..0x03c488]
- (void)setDockCollapseSide:(NSInteger)dockCollapseSide {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((dockCollapseSide < 5) ? DYVal(dockCollapseSide ) : DYVal(0)), @"tkks_dock_collapse_side_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c488..0x03c4c0]
- (NSInteger)dockCollapseIcon {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks_dock_collapse_icon_v1");
    return ((r2 < 6) ? DYVal(r2 ) : DYVal(0));
}

// [0x03c4c0..0x03c500]
- (void)setDockCollapseIcon:(NSInteger)dockCollapseIcon {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((dockCollapseIcon < 6) ? DYVal(dockCollapseIcon ) : DYVal(0)), @"tkks_dock_collapse_icon_v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c500..0x03c550] // Keys: tkks.home.hiddenChannels.v1
- (id)hiddenHomeChannels {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringArrayForKey:), @"tkks.home.hiddenChannels.v1");
    return ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2));
}

// [0x03c550..0x03c598] // Keys: tkks.home.hiddenChannels.v1
- (void)setHiddenHomeChannels:(id)hiddenHomeChannels {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((hiddenHomeChannels == 0) ? DYVal(NSArray0__struct ) : DYVal(hiddenHomeChannels)), @"tkks.home.hiddenChannels.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c598..0x03c5e8] // Keys: tkks.dock.hiddenTabs.v1
- (id)hiddenDockTabs {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringArrayForKey:), @"tkks.dock.hiddenTabs.v1");
    return ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2));
}

// [0x03c5e8..0x03c630] // Keys: tkks.dock.hiddenTabs.v1
- (void)setHiddenDockTabs:(id)hiddenDockTabs {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((hiddenDockTabs == 0) ? DYVal(NSArray0__struct ) : DYVal(hiddenDockTabs)), @"tkks.dock.hiddenTabs.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c630..0x03c680] // Keys: tkks.home.channelChoices.v1
- (id)homeChannelChoices {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.home.channelChoices.v1");
    return ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2));
}

// [0x03c680..0x03c6d0] // Keys: tkks.dock.tabChoices.v1
- (id)dockTabChoices {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.dock.tabChoices.v1");
    return ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2));
}

// [0x03c6d0..0x03c73c] // Keys: tkks.home.channelChoices.v1
- (void)recordHomeChannelChoices:(id)recordHomeChannelChoices {
    DYVal r1, r2, r3, r4, r5;
    DYVal v1;
    r1 = DYMsg(recordHomeChannelChoices, @selector(count));
    if (!r1) goto label_0x03c730;
    r2 = DYMsg(self, @selector(homeChannelChoices));
    r3 = DYMsg(recordHomeChannelChoices, @selector(isEqualToArray:), r2);
    if ((r3 & 1)) goto label_0x03c730;
    r4 = DYMsg(self, @selector(defaults));
    r5 = DYMsg(r4, @selector(setObject:forKey:), recordHomeChannelChoices, @"tkks.home.channelChoices.v1");

label_0x03c730: ;
    return;
}

// [0x03c73c..0x03c7a8] // Keys: tkks.dock.tabChoices.v1
- (void)recordDockTabChoices:(id)recordDockTabChoices {
    DYVal r1, r2, r3, r4, r5;
    DYVal v1;
    r1 = DYMsg(recordDockTabChoices, @selector(count));
    if (!r1) goto label_0x03c79c;
    r2 = DYMsg(self, @selector(dockTabChoices));
    r3 = DYMsg(recordDockTabChoices, @selector(isEqualToArray:), r2);
    if ((r3 & 1)) goto label_0x03c79c;
    r4 = DYMsg(self, @selector(defaults));
    r5 = DYMsg(r4, @selector(setObject:forKey:), recordDockTabChoices, @"tkks.dock.tabChoices.v1");

label_0x03c79c: ;
    return;
}

// [0x03c7a8..0x03c7d8] // Keys: tkks.chat.inputBarStyle.v1
- (NSInteger)chatInputBarStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.chat.inputBarStyle.v1");
    return 1;
}

// [0x03c7d8..0x03c844] // Keys: tkks.chat.inputBarStyle.v1
- (void)setChatInputBarStyle:(NSInteger)chatInputBarStyle {
    DYVal r1, r2, r3, r4;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.chat.inputBarStyle.v1");
    if (r2 != 1) goto label_0x03c814;
    return;

label_0x03c814: ;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setInteger:forKey:), 1, @"tkks.chat.inputBarStyle.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c844..0x03c87c] // Keys: tkks.chat.timelineAxis.v1
- (BOOL)chatShowTimelineAxisLine {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.chat.timelineAxis.v1");
    return r2;
}

// [0x03c87c..0x03c8bc] // Keys: tkks.chat.timelineAxis.v1
- (void)setChatShowTimelineAxisLine:(BOOL)chatShowTimelineAxisLine {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatShowTimelineAxisLine, @"tkks.chat.timelineAxis.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c8bc..0x03c8f4] // Keys: DYInsDYskinChatTimelineSide
- (NSInteger)chatTimelineSide {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinChatTimelineSide");
    return (r2 == 1);
}

// [0x03c8f4..0x03c93c] // Keys: DYInsDYskinChatTimelineSide
- (void)setChatTimelineSide:(NSInteger)chatTimelineSide {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), (chatTimelineSide == 1), @"DYInsDYskinChatTimelineSide");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c93c..0x03c974] // Keys: DYInsDYskinMsgListStyle
- (NSInteger)messageListStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinMsgListStyle");
    return ((r2 < 4) ? DYVal(r2 ) : DYVal(0));
}

// [0x03c974..0x03c9b4] // Keys: DYInsDYskinMsgListStyle
- (void)setMessageListStyle:(NSInteger)messageListStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((messageListStyle < 4) ? DYVal(messageListStyle ) : DYVal(0)), @"DYInsDYskinMsgListStyle");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03c9b4..0x03ca54] // Keys: DYInsDYskinChannelTitle
- (id)channelCustomTitle {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsDYskinChannelTitle");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsDYskinChannelTitle");
    if (!(r4 & 1)) goto label_0x03ca34;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x03ca3c;
    goto label_0x03ca40;
    goto label_0x03ca44;

label_0x03ca40: ;
    return @"";

label_0x03ca34: ;
label_0x03ca3c: ;
label_0x03ca44: ;
    return (id)DYVal();
}

// [0x03ca54..0x03cad8] // Keys: DYInsDYskinChannelTitle
- (void)setChannelCustomTitle:(id)channelCustomTitle {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, channelCustomTitle, r1, channelCustomTitle);
    if (!(r2 & 1)) goto label_0x03ca9c;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(channelCustomTitle, @selector(stringByTrimmingCharactersInSet:), r3);
    goto label_0x03caa0;

label_0x03caa0: ;
    r5 = DYMsg(self, @selector(defaults));
    r6 = DYMsg(r5, @selector(setObject:forKey:), @"", @"DYInsDYskinChannelTitle");
    r7 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03ca9c: ;
    return;
}

// [0x03cad8..0x03cb10] // Keys: DYInsDYskinChannelPillGlassStyle
- (NSInteger)channelPillGlassStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinChannelPillGlassStyle");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x03cb10..0x03cb50] // Keys: DYInsDYskinChannelPillGlassStyle
- (void)setChannelPillGlassStyle:(NSInteger)channelPillGlassStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((channelPillGlassStyle < 3) ? DYVal(channelPillGlassStyle ) : DYVal(0)), @"DYInsDYskinChannelPillGlassStyle");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03cb50..0x03cb88] // Keys: DYInsDYskinChannelCardGlassStyle
- (NSInteger)channelCardGlassStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinChannelCardGlassStyle");
    return ((r2 < 4) ? DYVal(r2 ) : DYVal(0));
}

// [0x03cb88..0x03cbc8] // Keys: DYInsDYskinChannelCardGlassStyle
- (void)setChannelCardGlassStyle:(NSInteger)channelCardGlassStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((channelCardGlassStyle < 4) ? DYVal(channelCardGlassStyle ) : DYVal(0)), @"DYInsDYskinChannelCardGlassStyle");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03cbc8..0x03cc00] // Keys: DYInsDYskinRailPosition
- (NSInteger)railPositionMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinRailPosition");
    return ((r2 < 4) ? DYVal(r2 ) : DYVal(0));
}

// [0x03cc00..0x03cc40] // Keys: DYInsDYskinRailPosition
- (void)setRailPositionMode:(NSInteger)railPositionMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((railPositionMode < 4) ? DYVal(railPositionMode ) : DYVal(0)), @"DYInsDYskinRailPosition");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03cc40..0x03ccbc] // Keys: DYInsDYskinRailSeparateCards
- (BOOL)railSeparateRowCards {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDYskinRailSeparateCards");
    if (!r2) goto label_0x03ccb0;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsDYskinRailSeparateCards");
    goto label_0x03ccb4;

label_0x03ccb0: ;

label_0x03ccb4: ;
    return v0;
}

// [0x03ccbc..0x03ccfc] // Keys: DYInsDYskinRailSeparateCards
- (void)setRailSeparateRowCards:(BOOL)railSeparateRowCards {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), railSeparateRowCards, @"DYInsDYskinRailSeparateCards");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03ccfc..0x03cd34] // Keys: DYInsDYskinRailListGlassStyle
- (NSInteger)railListGlassStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinRailListGlassStyle");
    return ((r2 < 4) ? DYVal(r2 ) : DYVal(0));
}

// [0x03cd34..0x03cd74] // Keys: DYInsDYskinRailListGlassStyle
- (void)setRailListGlassStyle:(NSInteger)railListGlassStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((railListGlassStyle < 4) ? DYVal(railListGlassStyle ) : DYVal(0)), @"DYInsDYskinRailListGlassStyle");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03cd74..0x03cdac] // Keys: DYInsDYskinRailSelectedStyle
- (NSInteger)railSelectedStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinRailSelectedStyle");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x03cdac..0x03cdec] // Keys: DYInsDYskinRailSelectedStyle
- (void)setRailSelectedStyle:(NSInteger)railSelectedStyle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((railSelectedStyle < 3) ? DYVal(railSelectedStyle ) : DYVal(0)), @"DYInsDYskinRailSelectedStyle");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03cdec..0x03ce24] // Keys: DYInsDYskinRailDockedInList
- (BOOL)railDockedInList {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinRailDockedInList");
    return r2;
}

// [0x03ce24..0x03ce64] // Keys: DYInsDYskinRailDockedInList
- (void)setRailDockedInList:(BOOL)railDockedInList {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), railDockedInList, @"DYInsDYskinRailDockedInList");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03ce64..0x03ceb8] // Keys: DYInsDYskinRailListHeight
- (NSInteger)railListHeight {
    DYVal r1, r2, tmp3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinRailListHeight");
    tmp3 = ((r2 > 0) ? ((((r2 > 0xf0) ? DYVal(r2 ) : DYVal(240)) < 0x320) ? ((r2 > 0xf0) ? DYVal(r2 ) : DYVal(240)) : 800) : 0);
    return tmp3;
}

// [0x03ceb8..0x03cf18] // Keys: DYInsDYskinRailListHeight
- (void)setRailListHeight:(NSInteger)railListHeight {
    DYVal r2, r3, tmp1;
    tmp1 = ((((railListHeight > 0xf0) ? DYVal(railListHeight ) : DYVal(240)) < 0x320) ? ((railListHeight > 0xf0) ? DYVal(railListHeight ) : DYVal(240)) : 800);
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), ((railListHeight > 0) ? DYVal(tmp1 ) : DYVal(0)), @"DYInsDYskinRailListHeight");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03cf18..0x03cf50] // Keys: DYInsDYskinMsgLongPressGlass
- (NSInteger)messageLongPressGlassMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinMsgLongPressGlass");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x03cf50..0x03cf90] // Keys: DYInsDYskinMsgLongPressGlass
- (void)setMessageLongPressGlassMode:(NSInteger)messageLongPressGlassMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((messageLongPressGlassMode < 3) ? DYVal(messageLongPressGlassMode ) : DYVal(0)), @"DYInsDYskinMsgLongPressGlass");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03cf90..0x03d074] // Keys: DYInsDYskinRailCustomLabels
- (id)railCustomLabelForGroupId:(id)railCustomLabelForGroupId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(railCustomLabelForGroupId, @selector(length));
    if (!r1) goto label_0x03d014;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(dictionaryForKey:), @"DYInsDYskinRailCustomLabels");
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), railCustomLabelForGroupId);
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, railCustomLabelForGroupId);
    if (!(r6 & 1)) goto label_0x03d01c;
    r7 = DYMsg(r3, @selector(objectForKeyedSubscript:), railCustomLabelForGroupId);
    goto label_0x03d020;

label_0x03d014: ;
    goto label_0x03d064;

label_0x03d01c: ;
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r9 = DYMsg(0, @selector(stringByTrimmingCharactersInSet:), r8);
    r10 = DYMsg(r9, @selector(length));
    return ((r10 == 0) ? DYVal(0 ) : DYVal(r9));

label_0x03d020: ;
label_0x03d064: ;
    return (id)DYVal();
}

// [0x03d074..0x03d180] // Keys: DYInsDYskinRailCustomLabels
- (void)setRailCustomLabel:(id)railCustomLabel forGroupId:(id)forGroupId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    r1 = DYMsg(forGroupId, @selector(length));
    if (!r1) goto label_0x03d170;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(dictionaryForKey:), @"DYInsDYskinRailCustomLabels");
    if (!r3) goto label_0x03d0d0;
    r4 = DYMsg(r3, @selector(mutableCopy));
    goto label_0x03d0e0;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x03d0e0: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, railCustomLabel, r6);
    if (!(r7 & 1)) goto label_0x03d118;
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r9 = DYMsg(railCustomLabel, @selector(stringByTrimmingCharactersInSet:), r8);
    goto label_0x03d120;

label_0x03d118: ;
    r10 = DYMsg(@"", @selector(length));
    if (!r10) goto label_0x03d134;
    r11 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), @"", forGroupId);
    goto label_0x03d13c;
    r12 = DYMsg(v0, @selector(removeObjectForKey:), forGroupId);

label_0x03d13c: ;
    r13 = DYMsg(self, @selector(defaults));
    r14 = DYMsg(r13, @selector(setObject:forKey:), v0, @"DYInsDYskinRailCustomLabels");
    r15 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03d0d0: ;
label_0x03d120: ;
label_0x03d134: ;
label_0x03d170: ;
    return;
}

// [0x03d180..0x03d258]
- (id)railCustomIconForGroupId:(id)railCustomIconForGroupId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v3;
    r1 = DYMsg(railCustomIconForGroupId, @selector(length));
    if (!r1) goto label_0x03d22c;
    r2 = hook_or_fn_0x0485a8(railCustomIconForGroupId, railCustomIconForGroupId);
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(fileExistsAtPath:), r2);
    if (!r4) goto label_0x03d234;
    r5 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r2);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x03d23c;
    r7 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r8 = DYMsg(r7, @selector(scale));
    r9 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:scale:), r5, v3);
    goto label_0x03d240;

label_0x03d22c: ;
    goto label_0x03d248;

label_0x03d234: ;
    goto label_0x03d244;

label_0x03d23c: ;
    return 0;

label_0x03d240: ;
label_0x03d244: ;
label_0x03d248: ;
    return (id)DYVal();
}

// [0x03d258..0x03d2e8]
- (void)setRailCustomIconImage:(id)railCustomIconImage forGroupId:(id)forGroupId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(forGroupId, @selector(length));
    if (!r1) goto label_0x03d2d8;
    r2 = hook_or_fn_0x0485a8(forGroupId, railCustomIconImage, forGroupId);
    if (!railCustomIconImage) goto label_0x03d2b8;
    r3 = DYCallSDK(UIImagePNGRepresentation, railCustomIconImage, railCustomIconImage, forGroupId);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x03d2cc;
    r5 = DYMsg(r3, @selector(writeToFile:atomically:), r2, 1);
    goto label_0x03d2cc;
    r6 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r7 = DYMsg(r6, @selector(removeItemAtPath:error:), r2, 0);
    r8 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03d2b8: ;
label_0x03d2cc: ;
label_0x03d2d8: ;
    return;
}

// [0x03d2e8..0x03d354] // Keys: DYInsDYskinChannelPillFrostBlur
- (double)channelPillFrostBlur {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDYskinChannelPillFrostBlur");
    if (!r2) goto label_0x03d33c;
    r3 = DYMsg(r2, @selector(doubleValue));
    goto label_0x03d344;

label_0x03d33c: ;
    return d0;

label_0x03d344: ;
    return (double)DYVal();
}

// [0x03d354..0x03d3a0] // Keys: DYInsDYskinChannelPillFrostBlur
- (void)setChannelPillFrostBlur:(double)channelPillFrostBlur {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsDYskinChannelPillFrostBlur", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03d3a0..0x03d3d8] // Keys: DYInsDYskinChannelPillFrostTone
- (NSInteger)channelPillFrostTone {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinChannelPillFrostTone");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x03d3d8..0x03d418] // Keys: DYInsDYskinChannelPillFrostTone
- (void)setChannelPillFrostTone:(NSInteger)channelPillFrostTone {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((channelPillFrostTone < 3) ? DYVal(channelPillFrostTone ) : DYVal(0)), @"DYInsDYskinChannelPillFrostTone");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03d418..0x03d484] // Keys: DYInsDYskinChannelCardFrostBlur
- (double)channelCardFrostBlur {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDYskinChannelCardFrostBlur");
    if (!r2) goto label_0x03d46c;
    r3 = DYMsg(r2, @selector(doubleValue));
    goto label_0x03d474;

label_0x03d46c: ;
    return d0;

label_0x03d474: ;
    return (double)DYVal();
}

// [0x03d484..0x03d4d0] // Keys: DYInsDYskinChannelCardFrostBlur
- (void)setChannelCardFrostBlur:(double)channelCardFrostBlur {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsDYskinChannelCardFrostBlur", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03d4d0..0x03d508] // Keys: DYInsDYskinChannelCardFrostTone
- (NSInteger)channelCardFrostTone {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinChannelCardFrostTone");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x03d508..0x03d548] // Keys: DYInsDYskinChannelCardFrostTone
- (void)setChannelCardFrostTone:(NSInteger)channelCardFrostTone {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((channelCardFrostTone < 3) ? DYVal(channelCardFrostTone ) : DYVal(0)), @"DYInsDYskinChannelCardFrostTone");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03d548..0x03d5b4] // Keys: DYInsDYskinRailListFrostBlur
- (double)railListFrostBlur {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDYskinRailListFrostBlur");
    if (!r2) goto label_0x03d59c;
    r3 = DYMsg(r2, @selector(doubleValue));
    goto label_0x03d5a4;

label_0x03d59c: ;
    return d0;

label_0x03d5a4: ;
    return (double)DYVal();
}

// [0x03d5b4..0x03d600] // Keys: DYInsDYskinRailListFrostBlur
- (void)setRailListFrostBlur:(double)railListFrostBlur {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"DYInsDYskinRailListFrostBlur", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03d600..0x03d638] // Keys: DYInsDYskinRailListFrostTone
- (NSInteger)railListFrostTone {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDYskinRailListFrostTone");
    return ((r2 < 3) ? DYVal(r2 ) : DYVal(0));
}

// [0x03d638..0x03d678] // Keys: DYInsDYskinRailListFrostTone
- (void)setRailListFrostTone:(NSInteger)railListFrostTone {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((railListFrostTone < 3) ? DYVal(railListFrostTone ) : DYVal(0)), @"DYInsDYskinRailListFrostTone");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03d678..0x03d8b0]
- (id)customMessageGroupsForStyle:(NSInteger)customMessageGroupsForStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10, local_0x50, local_0x68, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    if (customMessageGroupsForStyle <= 0) goto label_0x03d874;
    r1 = hook_or_fn_0x04855c(customMessageGroupsForStyle, v30, customMessageGroupsForStyle);
    r2 = DYMsg(@"tkks_custom_message_groups_v1", @selector(stringByAppendingString:), r1);
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(arrayForKey:), r2);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r2);
    if (!(r6 & 1)) goto label_0x03d88c;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (!r8) goto label_0x03d85c;

label_0x03d72c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03d73c;
    r9 = DYCallSDK(objc_enumerationMutation, r4);

label_0x03d73c: ;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x03d844;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r15 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"members");
    if (!(r16 & 1)) goto label_0x03d7c4;
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r12, r18, @"members");
    if (!(r19 & 1)) goto label_0x03d838;
    r20 = DYMsg(r12, @selector(length));
    if (!r20) goto label_0x03d838;
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r13, r21, @"members");
    if (!(r22 & 1)) goto label_0x03d838;
    r23 = DYMsg(r13, @selector(length));
    if (!r23) goto label_0x03d838;
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x50, 3);
    r25 = DYMsg(r7, @selector(addObject:), r24);
    if ((0 + 1) < r8) goto label_0x03d730;
    r26 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (r26) goto label_0x03d72c;
    r27 = DYMsg(r7, @selector(copy));
    goto label_0x03d890;

label_0x03d874: ;
    r28 = DYMsg(r27, @selector(customMessageGroups));
    goto label_0x03d898;
    if (stack_chk_guard != v8) goto label_0x03d8ac;
    return NSArray0__struct;

label_0x03d8ac: ;

label_0x03d730: ;
label_0x03d7c4: ;
label_0x03d838: ;
label_0x03d844: ;
label_0x03d85c: ;
label_0x03d88c: ;
label_0x03d890: ;
label_0x03d898: ;
    return (id)DYVal();
}

// [0x03d8b0..0x03d93c]
- (void)setCustomMessageGroups:(id)customMessageGroups forStyle:(NSInteger)forStyle {
    DYVal r1, r2, r3, r4, r5, r6;
    if (forStyle <= 0) goto label_0x03d928;
    r1 = hook_or_fn_0x04855c(forStyle, customMessageGroups, forStyle);
    r2 = DYMsg(@"tkks_custom_message_groups_v1", @selector(stringByAppendingString:), r1);
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setObject:forKey:), ((customMessageGroups == 0) ? DYVal(NSArray0__struct ) : DYVal(customMessageGroups)), r2);
    r5 = DYMsg(self, @selector(notifyChange));
    goto label_0x03d930;
    r6 = DYMsg(self, @selector(setCustomMessageGroups:), r2);

label_0x03d930: ;
    return;

label_0x03d928: ;
    return;
}

// [0x03d93c..0x03dc4c]
- (id)messageSectionOrderForStyle:(NSInteger)messageSectionOrderForStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x10, local_0x110, local_0x190, local_0x210, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    if (messageSectionOrderForStyle <= 0) goto label_0x03dc1c;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), @[@"special", @"pinned", @"friends", @"groups", @"system"]);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(customMessageGroupsForStyle:), messageSectionOrderForStyle);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (!r4) goto label_0x03da24;

label_0x03d9c8: ;

label_0x03d9cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03d9dc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x03d9dc: ;
    r6 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x03da08;
    r8 = DYMsg(r1, @selector(addObject:), r6);
    r9 = DYMsg(r2, @selector(addObject:), r6);
    if ((0 + 1) < r4) goto label_0x03d9cc;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (r10) goto label_0x03d9c8;
    r11 = hook_or_fn_0x04855c(messageSectionOrderForStyle, &local_0xd0, (v29 - 0xe0));
    r12 = DYMsg(@"tkks_message_section_order_v1", @selector(stringByAppendingString:), r11);
    r13 = DYMsg(self, @selector(defaults));
    r14 = DYMsg(r13, @selector(arrayForKey:), r12);
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r16 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r17 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (!r17) goto label_0x03db2c;

label_0x03dac8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03dad8;
    r18 = DYCallSDK(objc_enumerationMutation, r14);

label_0x03dad8: ;
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r19);
    if (!(r20 & 1)) goto label_0x03db14;
    r21 = DYMsg(r1, @selector(containsObject:), v8[0]);
    if (!r21) goto label_0x03db10;
    r22 = DYMsg(r16, @selector(containsObject:), v8[0]);
    if ((r22 & 1)) goto label_0x03db10;
    r23 = DYMsg(r16, @selector(addObject:), v8[0]);
    r24 = DYMsg(r15, @selector(addObject:), v8[0]);
    if ((0 + 1) < r17) goto label_0x03dacc;
    r25 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (r25) goto label_0x03dac8;
    r26 = DYMsg(@[@"special", @"pinned", @"friends", @"groups", @"system"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x190, 16);
    if (!r26) goto label_0x03db98;

label_0x03db58: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03db68;
    r27 = DYCallSDK(objc_enumerationMutation, @[@"special", @"pinned", @"friends", @"groups", @"system"]);

label_0x03db68: ;
    r28 = DYMsg(r16, @selector(containsObject:), v8[0]);
    if ((r28 & 1)) goto label_0x03db80;
    r29 = DYMsg(r16, @selector(addObject:), v8[0]);
    r30 = DYMsg(r15, @selector(addObject:), v8[0]);
    if ((0 + 1) < r26) goto label_0x03db5c;
    r31 = DYMsg(@[@"special", @"pinned", @"friends", @"groups", @"system"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x190, 16);
    if (r31) goto label_0x03db58;
    r32 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x110, 16);
    if (!r32) goto label_0x03dbf8;

label_0x03dbb4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03dbc4;
    r33 = DYCallSDK(objc_enumerationMutation, r2);

label_0x03dbc4: ;
    r34 = DYMsg(r16, @selector(containsObject:), v8[0]);
    if ((r34 & 1)) goto label_0x03dbe0;
    r35 = DYMsg(r16, @selector(addObject:), v8[0]);
    r36 = DYMsg(r15, @selector(addObject:), v8[0]);
    if ((0 + 1) < r32) goto label_0x03dbb8;
    r37 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x110, 16);
    if (r37) goto label_0x03dbb4;
    r38 = DYMsg(r15, @selector(copy));
    goto label_0x03dc30;

label_0x03dc1c: ;
    r39 = DYMsg(r14, @selector(messageSectionOrder));
    if (stack_chk_guard != v8) goto label_0x03dc48;
    return r39;

label_0x03dc48: ;

label_0x03da08: ;
label_0x03da24: ;
label_0x03dacc: ;
label_0x03db10: ;
label_0x03db14: ;
label_0x03db2c: ;
label_0x03db5c: ;
label_0x03db80: ;
label_0x03db98: ;
label_0x03dbb8: ;
label_0x03dbe0: ;
label_0x03dbf8: ;
label_0x03dc30: ;
    return (id)DYVal();
}

// [0x03dc4c..0x03dd7c]
- (void)setMessageSectionOrder:(id)messageSectionOrder forStyle:(NSInteger)forStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (forStyle <= 0) goto label_0x03dd5c;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(messageSectionOrder, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x03dcfc;

label_0x03dcac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03dcbc;
    r4 = DYCallSDK(objc_enumerationMutation, messageSectionOrder);
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x03dce8;
    r7 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (!r7) goto label_0x03dce8;
    r8 = DYMsg(r2, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r8 & 1)) goto label_0x03dce8;
    r9 = DYMsg(r2, @selector(addObject:), (*DYVal(v8))[0]);
    r10 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x03dcb0;
    r11 = DYMsg(messageSectionOrder, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r11) goto label_0x03dcac;
    r12 = hook_or_fn_0x04855c(forStyle, r5, &local_0x0, &local_0x40);
    r13 = DYMsg(@"tkks_message_section_order_v1", @selector(stringByAppendingString:), r12);
    r14 = DYMsg(self, @selector(defaults));
    r15 = DYMsg(r14, @selector(setObject:forKey:), r1, r13);
    r16 = DYMsg(self, @selector(notifyChange));
    goto label_0x03dd64;
    r17 = DYMsg(self, @selector(setMessageSectionOrder:), messageSectionOrder);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x03dd78;
    return;

label_0x03dd78: ;

label_0x03dcb0: ;
label_0x03dcbc: ;
label_0x03dce8: ;
label_0x03dcfc: ;
label_0x03dd5c: ;
label_0x03dd64: ;
    return;
}

// [0x03dd7c..0x03dfd4]
- (id)messageSectionTitleForId:(id)messageSectionTitleForId style:(NSInteger)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (style <= 0) goto label_0x03de28;
    r1 = DYMsg(messageSectionTitleForId, @selector(length));
    if (!r1) goto label_0x03de40;
    r2 = DYMsg(messageSectionTitleForId, @selector(hasPrefix:), @"custom_");
    if (!r2) goto label_0x03de48;
    r3 = DYMsg(self, @selector(customMessageGroupsForStyle:), style);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x03de1c;

label_0x03ddd8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x03dde8;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(isEqualToString:), messageSectionTitleForId);
    if (r7) goto label_0x03dee8;
    if ((0 + 1) < r4) goto label_0x03dddc;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x03ddd8;
    goto label_0x03dfb8;
    r9 = DYMsg(@"id", @selector(messageSectionTitleForId:), messageSectionTitleForId);
    goto label_0x03dfb8;
    goto label_0x03dfb8;
    r10 = DYMsg(@"tkks_message_section_name_v1_", @selector(stringByAppendingString:), messageSectionTitleForId);
    r11 = hook_or_fn_0x04855c(r3, messageSectionTitleForId, &local_0x48);
    r12 = DYMsg(r10, @selector(stringByAppendingString:), r11);
    r13 = DYMsg(@"id", @selector(defaults));
    r14 = DYMsg(r13, @selector(stringForKey:), r12);
    r15 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r16 = DYMsg(r14, @selector(stringByTrimmingCharactersInSet:), r15);
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x03df40;
    goto label_0x03dfac;
    r18 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"name");
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, @"name", &local_0x48);
    if (!(r20 & 1)) goto label_0x03df24;
    r21 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"name");
    r22 = DYMsg(r21, @selector(length));
    goto label_0x03dfb0;

label_0x03df40: ;
    r23 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"special");
    if (!(r23 & 1)) goto label_0x03df5c;
    goto label_0x03dfac;
    r24 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"pinned");
    if (!(r24 & 1)) goto label_0x03df70;
    goto label_0x03dfac;
    r25 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"friends");
    if (!(r25 & 1)) goto label_0x03df84;
    goto label_0x03dfac;
    r26 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"groups");
    if (!(r26 & 1)) goto label_0x03df98;
    goto label_0x03dfac;
    r27 = DYMsg(messageSectionTitleForId, @selector(isEqualToString:), @"system");
    if (!(r27 & 1)) goto label_0x03dee0;

label_0x03dfac: ;

label_0x03dfb0: ;
    if (stack_chk_guard != v8) goto label_0x03dfd0;
    return @"系统通知";

label_0x03dfd0: ;

label_0x03dddc: ;
label_0x03dde8: ;
label_0x03de1c: ;
label_0x03de28: ;
label_0x03de40: ;
label_0x03de48: ;
label_0x03dee0: ;
label_0x03dee8: ;
label_0x03df24: ;
label_0x03df5c: ;
label_0x03df70: ;
label_0x03df84: ;
label_0x03df98: ;
label_0x03dfb8: ;
    return (id)DYVal();
}

// [0x03dfd4..0x03e0e8]
- (void)setMessageSectionTitle:(id)messageSectionTitle forId:(id)forId style:(NSInteger)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    if (style <= 0) goto label_0x03e054;
    r1 = DYMsg(forId, @selector(length));
    if (!r1) goto label_0x03e0d8;
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r3 = DYMsg(messageSectionTitle, @selector(stringByTrimmingCharactersInSet:), r2);
    r4 = DYMsg(forId, @selector(hasPrefix:), @"custom_");
    if (!r4) goto label_0x03e060;
    r5 = DYMsg(r3, @selector(length));
    r6 = DYMsg(self, @selector(updateCustomMessageGroupId:name:members:style:), forId, ((r5 == 0) ? DYVal(@"自定义分组" ) : DYVal(r3)), 0, style);
    goto label_0x03e0d4;
    r7 = DYMsg(self, @selector(setMessageSectionTitle:forId:), messageSectionTitle, forId);
    goto label_0x03e0d8;
    r8 = DYMsg(@"tkks_message_section_name_v1_", @selector(stringByAppendingString:), forId);
    r9 = hook_or_fn_0x04855c(style, v30, forId, forId);
    r10 = DYMsg(r8, @selector(stringByAppendingString:), r9);
    r11 = DYMsg(r3, @selector(length));
    r12 = DYMsg(self, @selector(defaults));
    if (!r11) goto label_0x03e0c4;
    r13 = DYMsg(r12, @selector(setObject:forKey:), r3, r10);
    goto label_0x03e0c8;
    r14 = DYMsg(r13, @selector(removeObjectForKey:), r10);
    r15 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03e054: ;
label_0x03e060: ;
label_0x03e0c4: ;
label_0x03e0c8: ;
label_0x03e0d4: ;
label_0x03e0d8: ;
    return;
}

// [0x03e0e8..0x03e214]
- (id)specialCareMemberIDsForStyle:(NSInteger)specialCareMemberIDsForStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (specialCareMemberIDsForStyle <= 0) goto label_0x03e1d8;
    r1 = hook_or_fn_0x04855c(specialCareMemberIDsForStyle, v30, specialCareMemberIDsForStyle);
    r2 = DYMsg(@"tkks_special_care_members_v1", @selector(stringByAppendingString:), r1);
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(arrayForKey:), r2);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, r2);
    if (!(r6 & 1)) goto label_0x03e1f0;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x03e1c8;

label_0x03e184: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03e194;
    r9 = DYCallSDK(objc_enumerationMutation, r4);
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r10);
    if (!(r11 & 1)) goto label_0x03e1b4;
    r12 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (!r12) goto label_0x03e1b4;
    r13 = DYMsg(r7, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r8) goto label_0x03e188;
    r14 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x03e184;
    r15 = DYMsg(r7, @selector(copy));
    goto label_0x03e1f4;

label_0x03e1d8: ;
    r16 = DYMsg(r4, @selector(specialCareMemberIDs));
    goto label_0x03e1fc;
    if (stack_chk_guard != v8) goto label_0x03e210;
    return NSArray0__struct;

label_0x03e210: ;

label_0x03e188: ;
label_0x03e194: ;
label_0x03e1b4: ;
label_0x03e1c8: ;
label_0x03e1f0: ;
label_0x03e1f4: ;
label_0x03e1fc: ;
    return (id)DYVal();
}

// [0x03e214..0x03e298]
- (void)setSpecialCareMemberIDs:(id)specialCareMemberIDs forStyle:(NSInteger)forStyle {
    DYVal r1, r2, r3, r4, r5, r6;
    if (forStyle <= 0) goto label_0x03e284;
    r1 = hook_or_fn_0x04855c(forStyle, specialCareMemberIDs, forStyle);
    r2 = DYMsg(@"tkks_special_care_members_v1", @selector(stringByAppendingString:), r1);
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setObject:forKey:), ((specialCareMemberIDs == 0) ? DYVal(NSArray0__struct ) : DYVal(specialCareMemberIDs)), r2);
    r5 = DYMsg(self, @selector(notifyChange));
    goto label_0x03e28c;
    r6 = DYMsg(self, @selector(setSpecialCareMemberIDs:), r2);

label_0x03e28c: ;
    return;

label_0x03e284: ;
    return;
}

// [0x03e298..0x03e4e4]
- (id)createCustomMessageGroupWithName:(id)name members:(id)members style:(NSInteger)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    if (style <= 0) goto label_0x03e4a8;
    r1 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r2 = DYMsg(r1, @selector(UUIDString));
    r3 = DYMsg(r2, @selector(substringToIndex:), 8);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"custom_%@");
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(name, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
    if (r7) goto label_0x03e378;
    r8 = DYMsg(self, @selector(customMessageGroupsForStyle:), style);
    r9 = DYMsg(r8, @selector(mutableCopy));
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r11 = DYMsg(r9, @selector(addObject:), r10);
    r12 = hook_or_fn_0x04855c(style, v30, r10, &local_0x8);
    r13 = DYMsg(@"tkks_custom_message_groups_v1", @selector(stringByAppendingString:), r12);
    r14 = DYMsg(self, @selector(defaults));
    r15 = DYMsg(r14, @selector(setObject:forKey:), r9, r13);
    r16 = DYMsg(self, @selector(messageSectionOrderForStyle:), style);
    r17 = DYMsg(r16, @selector(mutableCopy));
    r18 = DYMsg(r17, @selector(containsObject:), r4);
    if ((r18 & 1)) goto label_0x03e440;
    r19 = DYMsg(r17, @selector(addObject:), r4);

label_0x03e440: ;
    r20 = hook_or_fn_0x04855c(style);
    r21 = DYMsg(@"tkks_message_section_order_v1", @selector(stringByAppendingString:), r20);
    r22 = DYMsg(self, @selector(defaults));
    r23 = DYMsg(r22, @selector(setObject:forKey:), r17, r21);
    r24 = DYMsg(self, @selector(notifyChange));
    goto label_0x03e4c4;
    r25 = DYMsg(self, @selector(createCustomMessageGroupWithName:members:), r9, members);

label_0x03e4c4: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x03e4e0;
    return r25;

label_0x03e4e0: ;

label_0x03e378: ;
label_0x03e4a8: ;
    return (id)DYVal();
}

// [0x03e4e4..0x03e68c]
- (void)updateCustomMessageGroupId:(id)updateCustomMessageGroupId name:(id)name members:(id)members style:(NSInteger)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    if (style <= 0) goto label_0x03e58c;
    r1 = DYMsg(updateCustomMessageGroupId, @selector(length));
    if (!r1) goto label_0x03e678;
    r2 = DYMsg(self, @selector(customMessageGroupsForStyle:), style);
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r3, @selector(count));
    if (0 >= r4) goto label_0x03e61c;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(isEqualToString:), updateCustomMessageGroupId);
    if (r7) goto label_0x03e598;
    goto label_0x03e544;
    r8 = DYMsg(r7, @selector(updateCustomMessageGroupId:name:members:), updateCustomMessageGroupId, name, members);
    goto label_0x03e678;
    r9 = DYMsg(r3, @selector(objectAtIndexedSubscript:), (0 + 1));
    r10 = DYMsg(r9, @selector(mutableCopy));
    if (!name) goto label_0x03e5f4;
    r11 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r12 = DYMsg(name, @selector(stringByTrimmingCharactersInSet:), r11);
    r13 = DYMsg(r12, @selector(length));
    r14 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), ((r13 == 0) ? DYVal(@"自定义分组" ) : DYVal(r12)), @"name");

label_0x03e5f4: ;
    if (!members) goto label_0x03e608;
    r15 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), members, @"members");
    r16 = DYMsg(r10, @selector(copy));
    r17 = DYMsg(r3, @selector(setObject:atIndexedSubscript:), r16, (0 + 1));

label_0x03e61c: ;
    r18 = hook_or_fn_0x04855c(style);
    r19 = DYMsg(@"tkks_custom_message_groups_v1", @selector(stringByAppendingString:), r18);
    r20 = DYMsg(self, @selector(defaults));
    r21 = DYMsg(r20, @selector(setObject:forKey:), r3, r19);
    r22 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03e544: ;
label_0x03e58c: ;
label_0x03e598: ;
label_0x03e608: ;
label_0x03e678: ;
    return;
}

// [0x03e68c..0x03e804]
- (void)deleteCustomMessageGroupId:(id)deleteCustomMessageGroupId style:(NSInteger)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    if (style <= 0) goto label_0x03e7f0;
    r1 = DYMsg(deleteCustomMessageGroupId, @selector(length));
    if (!r1) goto label_0x03e7f8;
    r2 = DYMsg(self, @selector(customMessageGroupsForStyle:), style);
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r3, @selector(count));

label_0x03e6dc: ;
    if (r4 <= 0) goto label_0x03e728;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), (r4 - 1));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(isEqualToString:), deleteCustomMessageGroupId);
    if (!r7) goto label_0x03e6dc;
    r8 = DYMsg(r3, @selector(removeObjectAtIndex:), (r4 - 1));
    goto label_0x03e6dc;

label_0x03e728: ;
    r9 = hook_or_fn_0x04855c(style);
    r10 = DYMsg(@"tkks_custom_message_groups_v1", @selector(stringByAppendingString:), r9);
    r11 = DYMsg(self, @selector(defaults));
    r12 = DYMsg(r11, @selector(setObject:forKey:), r3, r10);
    r13 = DYMsg(self, @selector(messageSectionOrderForStyle:), style);
    r14 = DYMsg(r13, @selector(mutableCopy));
    r15 = DYMsg(r14, @selector(removeObject:), deleteCustomMessageGroupId);
    r16 = hook_or_fn_0x04855c(style, deleteCustomMessageGroupId, r10);
    r17 = DYMsg(@"tkks_message_section_order_v1", @selector(stringByAppendingString:), r16);
    r18 = DYMsg(self, @selector(defaults));
    r19 = DYMsg(r18, @selector(setObject:forKey:), r14, r17);
    r20 = DYMsg(self, @selector(notifyChange));
    goto label_0x03e7f8;
    r21 = DYMsg(self, @selector(deleteCustomMessageGroupId:), deleteCustomMessageGroupId);

label_0x03e7f8: ;
    return;

label_0x03e7f0: ;
    return;
}

// [0x03e804..0x03e80c]
- (id)buildOrderedMessageGroupsFromChats:(id)buildOrderedMessageGroupsFromChats includeAllGroup:(BOOL)includeAllGroup {
    return DYMsg(self, @selector(buildOrderedMessageGroupsFromChats:includeAllGroup:style:), buildOrderedMessageGroupsFromChats, includeAllGroup, 0);
}

// [0x03e80c..0x03f610]
- (id)buildOrderedMessageGroupsFromChats:(id)buildOrderedMessageGroupsFromChats includeAllGroup:(BOOL)includeAllGroup style:(NSInteger)style {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x250, local_0x290, local_0x2d0, local_0x310, local_0x350, local_0x390, local_0x3d0;
    DYVal local_0x3f0, local_0x410, local_0x490, local_0x510, local_0x590, local_0x610, local_0x690, local_0x710, local_0x790, local_0x810, local_0x890, local_0x90;
    DYVal local_0x910, local_0x990, local_0xa10, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(count));
    if (!r2) goto label_0x03f5f0;
    if (!includeAllGroup) goto label_0x03e9a4;
    r3 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x390, (v29 - 0xe0), 16);
    if (!r3) goto label_0x03e8b4;

label_0x03e874: ;

label_0x03e878: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03e888;
    r4 = DYCallSDK(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03e888: ;
    r5 = hook_or_fn_0x0484f0(v8[0]);
    if ((0 + 1) < r3) goto label_0x03e878;
    r6 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x390, (v29 - 0xe0), 16);
    if (r6) goto label_0x03e874;
    goto label_0x03e8b8;

label_0x03e8b4: ;
    if (style <= 0) goto label_0x03e8dc;
    goto label_0x03e920;
    r7 = DYMsg(self, @selector(messageFilterTitleForTab:), 0);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x03e914;
    r9 = DYMsg(self, @selector(messageFilterTitleForTab:), 0);
    goto label_0x03e91c;

label_0x03e914: ;

label_0x03e920: ;
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x100), &local_0xa10, 4);
    r12 = DYMsg(r1, @selector(addObject:), r11);

label_0x03e9a4: ;
    r13 = DYMsg(self, @selector(specialCareMemberIDsForStyle:), style);
    r14 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), ((r13 == 0) ? DYVal(NSArray0__struct ) : DYVal(r13)));
    r15 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r16 = DYMsg(self, @selector(customMessageGroupsForStyle:), style);
    r17 = DYMsg(((r16 == 0) ? DYVal(NSArray0__struct ) : DYVal(r16)), @selector(countByEnumeratingWithState:objects:count:), &local_0x350, &local_0x990, 16);
    if (!r17) goto label_0x03eaf0;

label_0x03ea54: ;

label_0x03ea58: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03ea68;
    r18 = DYCallSDK(objc_enumerationMutation, ((r16 == 0) ? DYVal(NSArray0__struct ) : DYVal(r16)));

label_0x03ea68: ;
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r19);
    if (!(r20 & 1)) goto label_0x03ead4;
    r21 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r22 = DYMsg(objc_getClass("NSString"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22, @"id");
    if (!(r23 & 1)) goto label_0x03eab8;
    r24 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    goto label_0x03eabc;

label_0x03eab8: ;
    r25 = DYMsg(0, @selector(length));
    if (!r25) goto label_0x03ead0;
    r26 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), v8[0], 0);
    if ((0 + 1) < r17) goto label_0x03ea58;
    r27 = DYMsg(((r16 == 0) ? DYVal(NSArray0__struct ) : DYVal(r16)), @selector(countByEnumeratingWithState:objects:count:), &local_0x350, &local_0x990, 16);
    if (r27) goto label_0x03ea54;
    r28 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r29 = DYMsg(self, @selector(messageSectionOrderForStyle:), style);
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x310, &local_0x910, 16);
    if (!r30) goto label_0x03ebb0;

label_0x03eb58: ;

label_0x03eb5c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03eb6c;
    r31 = DYCallSDK(objc_enumerationMutation, r29);

label_0x03eb6c: ;
    r32 = DYMsg(r28, @selector(addObject:), v8[0]);
    r33 = DYMsg(v8[0], @selector(isEqualToString:), @"pinned");
    if (!r33) goto label_0x03eb90;
    r34 = DYMsg(r28, @selector(addObject:), @"unread");
    if ((0 + 1) < r30) goto label_0x03eb5c;
    r35 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x310, &local_0x910, 16);
    if (r35) goto label_0x03eb58;
    if ((1 & 1)) goto label_0x03ebc0;

label_0x03ebb0: ;
    r36 = DYMsg(r28, @selector(insertObject:atIndex:), @"unread", 0);
    r37 = DYMsg(@[@"special", @"pinned", @"unread", @"friends", @"groups", @"system"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2d0, &local_0x890, 16);
    if (!r37) goto label_0x03ec3c;

label_0x03ebf4: ;

label_0x03ebf8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03ec08;
    r38 = DYCallSDK(objc_enumerationMutation, @[@"special", @"pinned", @"unread", @"friends", @"groups", @"system"]);

label_0x03ec08: ;
    r39 = DYMsg(r28, @selector(containsObject:), v8[0]);
    if ((r39 & 1)) goto label_0x03ec20;
    r40 = DYMsg(r28, @selector(addObject:), v8[0]);
    if ((0 + 1) < r37) goto label_0x03ebf8;
    r41 = DYMsg(@[@"special", @"pinned", @"unread", @"friends", @"groups", @"system"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2d0, &local_0x890, 16);
    if (r41) goto label_0x03ebf4;
    r42 = DYMsg(r15, @selector(allKeys));
    r43 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x810, 16);
    if (!r43) goto label_0x03ecbc;

label_0x03ec74: ;

label_0x03ec78: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03ec88;
    r44 = DYCallSDK(objc_enumerationMutation, r42);

label_0x03ec88: ;
    r45 = DYMsg(r28, @selector(containsObject:), v8[0]);
    if ((r45 & 1)) goto label_0x03eca0;
    r46 = DYMsg(r28, @selector(addObject:), v8[0]);
    if ((0 + 1) < r43) goto label_0x03ec78;
    r47 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x290, &local_0x810, 16);
    if (r47) goto label_0x03ec74;
    r48 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x790, 16);
    if (!r48) goto label_0x03f5d8;

label_0x03ecf8: ;

label_0x03ecfc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03ed0c;
    r49 = DYCallSDK(objc_enumerationMutation, r28);

label_0x03ed0c: ;
    r50 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r51 = DYMsg(v8[0], @selector(isEqualToString:), @"unread");
    if (!r51) goto label_0x03ed54;
    if (style <= 0) goto label_0x03ef58;
    goto label_0x03f064;

label_0x03ed54: ;
    r52 = DYMsg(v8[0], @selector(isEqualToString:), @"pinned");
    if (!r52) goto label_0x03ee18;
    r53 = DYMsg(self, @selector(messageSectionTitleForId:style:), @"pinned", style);
    r54 = DYMsg(r53, @selector(length));
    if (r54) goto label_0x03ed88;

label_0x03ed88: ;
    r55 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x690, 16);
    if (!r55) goto label_0x03f0ec;

label_0x03edb0: ;

label_0x03edb4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03edc4;
    r56 = DYCallSDK(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03edc4: ;
    r57 = DYMsg(v8[0], @selector(valueForKey:), @"isPinned");
    r58 = DYMsg(r57, @selector(boolValue));
    if (!r58) goto label_0x03edf8;
    r59 = DYMsg(r50, @selector(addObject:), v8[0]);
    r60 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r55) goto label_0x03edb4;
    r61 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x690, 16);
    if (r61) goto label_0x03edb0;
    goto label_0x03f0d8;

label_0x03ee18: ;
    r62 = DYMsg(r57, @selector(isEqualToString:), @"special");
    if (!r62) goto label_0x03ef8c;
    r63 = DYMsg((r60 + 0), @selector(messageSectionTitleForId:style:), @"special", style);
    r64 = DYMsg(r63, @selector(length));
    if (r64) goto label_0x03ee54;
    r65 = DYMsg(r14, @selector(count));
    if (!r65) goto label_0x03f3bc;
    r66 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x610, 16);
    if (!r66) goto label_0x03f0ec;

label_0x03ee80: ;

label_0x03ee84: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03ee94;
    r67 = DYCallSDK(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03ee94: ;
    r68 = DYMsg(v8[0], @selector(valueForKey:), @"identifier");
    r69 = DYMsg(v8[0], @selector(valueForKey:), @"title");
    r70 = DYMsg(((r68 == 0) ? DYVal(@"" ) : DYVal(r68)), @selector(length));
    if (!r70) goto label_0x03ef08;
    r71 = DYMsg(r14, @selector(containsObject:), ((r68 == 0) ? DYVal(@"" ) : DYVal(r68)));
    if ((r71 & 1)) goto label_0x03ef1c;
    r72 = DYMsg(((r69 == 0) ? DYVal(@"" ) : DYVal(r69)), @selector(length));
    if (!r72) goto label_0x03ef2c;
    r73 = DYMsg(r14, @selector(containsObject:), ((r69 == 0) ? DYVal(@"" ) : DYVal(r69)));
    if (!r73) goto label_0x03ef2c;
    r74 = DYMsg(r50, @selector(addObject:), v8[0]);
    r75 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r66) goto label_0x03ee84;
    r76 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x610, 16);
    if (r76) goto label_0x03ee80;
    goto label_0x03f33c;
    r77 = DYMsg((r75 + 0), @selector(messageFilterTitleForTab:), 1);
    r78 = DYMsg(r77, @selector(length));
    if (!r78) goto label_0x03f054;
    r79 = DYMsg((r75 + 0), @selector(messageFilterTitleForTab:), 1);
    goto label_0x03f060;

label_0x03ef8c: ;
    r80 = DYMsg(((r68 == 0) ? DYVal(@"" ) : DYVal(r68)), @selector(isEqualToString:), @"friends");
    if (!r80) goto label_0x03f1ac;
    r81 = DYMsg((r75 + 0), @selector(messageSectionTitleForId:style:), @"friends", style);
    r82 = DYMsg(r81, @selector(length));
    if (r82) goto label_0x03efc8;

label_0x03efc8: ;
    r83 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x590, 16);
    if (!r83) goto label_0x03f0ec;

label_0x03efec: ;

label_0x03eff0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03f000;
    r84 = DYCallSDK(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f000: ;
    r85 = DYMsg(v8[0], @selector(valueForKey:), @"category");
    r86 = DYMsg(r85, @selector(integerValue));
    if (r86) goto label_0x03f034;
    r87 = DYMsg(r50, @selector(addObject:), v8[0]);
    r88 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r83) goto label_0x03eff0;
    r89 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x590, 16);
    if (r89) goto label_0x03efec;
    goto label_0x03f33c;

label_0x03f054: ;

label_0x03f064: ;
    r90 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x710, 16);
    if (!r90) goto label_0x03f0ec;

label_0x03f08c: ;

label_0x03f090: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03f0a0;
    r91 = DYCallSDK(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f0a0: ;
    r92 = hook_or_fn_0x0484f0(v8[0]);
    if (!r92) goto label_0x03f0bc;
    r93 = DYMsg(r50, @selector(addObject:), v8[0]);
    r94 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r90) goto label_0x03f090;
    r95 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x710, 16);
    if (r95) goto label_0x03f08c;

label_0x03f0d8: ;

label_0x03f0e0: ;
    goto label_0x03f0f4;

label_0x03f0ec: ;
    r96 = DYMsg(r50, @selector(count));
    if (!r96) goto label_0x03f18c;
    r97 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r98 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3f0, &local_0x3d0, 4);
    r99 = DYMsg((0 + 1), @selector(addObject:), r98);
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x03ecfc;
    goto label_0x03f5c0;

label_0x03f1ac: ;
    r100 = DYMsg(@"未读", @selector(isEqualToString:), @"groups");
    if (!r100) goto label_0x03f278;
    r101 = DYMsg(0, @selector(messageSectionTitleForId:style:), @"groups", style);
    r102 = DYMsg(r101, @selector(length));
    if (r102) goto label_0x03f1e8;

label_0x03f1e8: ;
    r103 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x510, 16);
    if (!r103) goto label_0x03f39c;

label_0x03f20c: ;

label_0x03f210: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03f220;
    r104 = DYCallSDK(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f220: ;
    r105 = DYMsg(v8[0], @selector(valueForKey:), @"category");
    r106 = DYMsg(r105, @selector(integerValue));
    if (r106 != 1) goto label_0x03f258;
    r107 = DYMsg(r50, @selector(addObject:), v8[0]);
    r108 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r103) goto label_0x03f210;
    r109 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x510, 16);
    if (r109) goto label_0x03f20c;
    goto label_0x03f33c;

label_0x03f278: ;
    r110 = DYMsg(r106, @selector(isEqualToString:), @"system");
    if (!r110) goto label_0x03f348;
    r111 = DYMsg((r108 + 0), @selector(messageSectionTitleForId:style:), @"system", style);
    r112 = DYMsg(r111, @selector(length));
    if (r112) goto label_0x03f2b4;

label_0x03f2b4: ;
    r113 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x490, 16);
    if (!r113) goto label_0x03f3a8;

label_0x03f2d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03f2e8;
    r114 = DYCallSDK(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f2e8: ;
    r115 = DYMsg(v8[0], @selector(valueForKey:), @"category");
    r116 = DYMsg(r115, @selector(integerValue));
    if (r116 != 2) goto label_0x03f320;
    r117 = DYMsg(r50, @selector(addObject:), v8[0]);
    r118 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r113) goto label_0x03f2dc;
    r119 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x490, 16);
    if (r119) goto label_0x03f2d8;

label_0x03f33c: ;
    goto label_0x03f0dc;

label_0x03f348: ;
    r120 = DYMsg(r15, @selector(objectForKeyedSubscript:), r116);
    if (!r120) goto label_0x03f3b8;
    r121 = DYMsg(r15, @selector(objectForKeyedSubscript:), r116);
    r122 = DYMsg((r118 + 0), @selector(messageSectionTitleForId:style:), r116, style);
    r123 = DYMsg(r122, @selector(length));
    if (!r123) goto label_0x03f3c4;
    goto label_0x03f430;

label_0x03f39c: ;
    goto label_0x03f0e0;

label_0x03f3a8: ;
    goto label_0x03f0f4;

label_0x03f3b8: ;

label_0x03f3bc: ;
    goto label_0x03f0f8;

label_0x03f3c4: ;
    r124 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(objectForKeyedSubscript:), @"name");
    r125 = DYMsg(objc_getClass("NSString"), @selector(class));
    r126 = DYCallSDK(objc_opt_isKindOfClass, r124, r125, @"name");
    if (!(r126 & 1)) goto label_0x03f418;
    r127 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(objectForKeyedSubscript:), @"name");
    if (!(r126 & 1)) goto label_0x03f428;

label_0x03f430: ;
    r128 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(objectForKeyedSubscript:), @"members");
    r129 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r130 = DYCallSDK(objc_opt_isKindOfClass, r128, r129, @"members");
    if (!(r130 & 1)) goto label_0x03f470;
    r131 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(objectForKeyedSubscript:), @"members");
    r132 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r131);
    r133 = DYMsg(r132, @selector(count));
    if (!r133) goto label_0x03f590;
    r134 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x410, 16);
    if (!r134) goto label_0x03f598;

label_0x03f4bc: ;

label_0x03f4c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03f4d0;
    r135 = DYCallSDK(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f4d0: ;
    r136 = DYMsg(v8[0], @selector(valueForKey:), @"identifier");
    r137 = DYMsg(v8[0], @selector(valueForKey:), @"title");
    r138 = DYMsg(((r136 == 0) ? DYVal(@"" ) : DYVal(r136)), @selector(length));
    if (!r138) goto label_0x03f540;
    r139 = DYMsg(r132, @selector(containsObject:), ((r136 == 0) ? DYVal(@"" ) : DYVal(r136)));
    if ((r139 & 1)) goto label_0x03f554;
    r140 = DYMsg(((r137 == 0) ? DYVal(@"" ) : DYVal(r137)), @selector(length));
    if (!r140) goto label_0x03f564;
    r141 = DYMsg(r132, @selector(containsObject:), ((r137 == 0) ? DYVal(@"" ) : DYVal(r137)));
    if (!r141) goto label_0x03f564;
    r142 = DYMsg(r50, @selector(addObject:), v8[0]);
    r143 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r134) goto label_0x03f4c0;
    r144 = DYMsg(buildOrderedMessageGroupsFromChats, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x410, 16);
    if (r144) goto label_0x03f4bc;
    goto label_0x03f59c;

label_0x03f590: ;
    goto label_0x03f5b0;

label_0x03f598: ;
    goto label_0x03f0f4;

label_0x03f5c0: ;
    r145 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x250, &local_0x790, 16);
    if (r145) goto label_0x03ecf8;

label_0x03f5d8: ;
    if (stack_chk_guard != v8) goto label_0x03f60c;
    return r1;

label_0x03f60c: ;

label_0x03e8b8: ;
label_0x03e8dc: ;
label_0x03e91c: ;
label_0x03eabc: ;
label_0x03ead0: ;
label_0x03ead4: ;
label_0x03eaf0: ;
label_0x03eb90: ;
label_0x03ebc0: ;
label_0x03ec20: ;
label_0x03ec3c: ;
label_0x03eca0: ;
label_0x03ecbc: ;
label_0x03edf8: ;
label_0x03ee54: ;
label_0x03ef08: ;
label_0x03ef1c: ;
label_0x03ef2c: ;
label_0x03ef58: ;
label_0x03f034: ;
label_0x03f060: ;
label_0x03f0bc: ;
label_0x03f0dc: ;
label_0x03f0f4: ;
label_0x03f0f8: ;
label_0x03f18c: ;
label_0x03f258: ;
label_0x03f2dc: ;
label_0x03f320: ;
label_0x03f418: ;
label_0x03f428: ;
label_0x03f470: ;
label_0x03f540: ;
label_0x03f554: ;
label_0x03f564: ;
label_0x03f59c: ;
label_0x03f5b0: ;
label_0x03f5f0: ;
    return (id)DYVal();
}

// [0x03f610..0x03f660] // Keys: tkks.chat.timelineNicknameColor.v1
- (id)chatTimelineNicknameColorHex {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.chat.timelineNicknameColor.v1");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x03f660..0x03f750] // Keys: tkks.chat.timelineNicknameColor.v1
- (void)setChatTimelineNicknameColorHex:(id)chatTimelineNicknameColorHex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, chatTimelineNicknameColorHex, r1, chatTimelineNicknameColorHex);
    if (!(r2 & 1)) goto label_0x03f6c8;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(chatTimelineNicknameColorHex, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(uppercaseString));

label_0x03f6c8: ;
    r6 = DYMsg(self, @selector(defaults));
    r7 = DYMsg(r6, @selector(stringForKey:), @"tkks.chat.timelineNicknameColor.v1");
    r8 = DYMsg(self, @selector(defaults));
    r9 = DYMsg(r8, @selector(setObject:forKey:), r5, @"tkks.chat.timelineNicknameColor.v1");
    r10 = DYMsg(self, @selector(setCachedChatNicknameColor:), 0);
    r11 = DYMsg(((r7 == 0) ? DYVal(@"" ) : DYVal(r7)), @selector(isEqualToString:), r5);
    if ((r11 & 1)) goto label_0x03f740;
    r12 = DYMsg(self, @selector(notifyChange));
    return;

label_0x03f740: ;
    return;
}

// [0x03f750..0x03f88c]
- (id)chatTimelineNicknameColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0xc;
    DYVal v0, v3, v4, v5;
    r1 = DYMsg(self, @selector(cachedChatNicknameColor));
    if (!r1) goto label_0x03f7b4;
    r2 = DYMsg(self, @selector(cachedChatNicknameColor));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x03f7e8;
    r5 = DYMsg(self, @selector(cachedChatNicknameColor));
    goto label_0x03f87c;

label_0x03f7b4: ;
    r6 = DYMsg(v0, @selector(chatTimelineNicknameColorHex));
    r7 = DYMsg(r6, @selector(hasPrefix:), @"#");
    if (!(r7 & 1)) goto label_0x03f7f0;
    r8 = DYMsg(r6, @selector(substringFromIndex:), 1);
    goto label_0x03f7f8;

label_0x03f7e8: ;
    goto label_0x03f87c;
    r9 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r10 = DYMsg(r6, @selector(length));
    if (r10 != 6) goto label_0x03f854;
    r11 = DYMsg(r9, @selector(scanHexInt:), &local_0xc);
    if (!(r11 & 1)) goto label_0x03f854;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, v3, v4, v5);
    r13 = DYMsg(self, @selector(setCachedChatNicknameColor:), r12);
    goto label_0x03f874;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r15 = DYMsg(self, @selector(setCachedChatNicknameColor:), r14);
    return 0;

label_0x03f7f0: ;
label_0x03f7f8: ;
label_0x03f854: ;
label_0x03f874: ;
label_0x03f87c: ;
    return (id)DYVal();
}

// [0x03f88c..0x03f91c]
- (void)setChatTimelineNicknameColor:(id)chatTimelineNicknameColor {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x20, local_0x28, local_0x30;
    DYVal v29;
    if (!chatTimelineNicknameColor) goto label_0x03f904;
    r1 = DYMsg(chatTimelineNicknameColor, @selector(getRed:green:blue:alpha:), (v29 - 0x28), &local_0x30, &local_0x28, &local_0x20);
    if ((r1 & 1)) goto label_0x03f8c0;
    r2 = DYMsg(chatTimelineNicknameColor, @selector(getWhite:alpha:), &local_0x18, &local_0x20);
    if (!r2) goto label_0x03f8c0;

label_0x03f8c0: ;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    r4 = DYMsg(self, @selector(setChatTimelineNicknameColorHex:), r3);
    goto label_0x03f910;
    r5 = DYMsg(self, @selector(setChatTimelineNicknameColorHex:), @"");
    return;

label_0x03f904: ;
label_0x03f910: ;
    return;
}

// [0x03f91c..0x03f954] // Keys: tkks.chat.hidePushGuide.v1
- (BOOL)chatHidePushGuide {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.chat.hidePushGuide.v1");
    return r2;
}

// [0x03f954..0x03f994] // Keys: tkks.chat.hidePushGuide.v1
- (void)setChatHidePushGuide:(BOOL)chatHidePushGuide {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatHidePushGuide, @"tkks.chat.hidePushGuide.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03f994..0x03f9cc] // Keys: tkks.chat.hideQuickBar.v1
- (BOOL)chatHideQuickActionBar {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.chat.hideQuickBar.v1");
    return r2;
}

// [0x03f9cc..0x03fa0c] // Keys: tkks.chat.hideQuickBar.v1
- (void)setChatHideQuickActionBar:(BOOL)chatHideQuickActionBar {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatHideQuickActionBar, @"tkks.chat.hideQuickBar.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03fa0c..0x03fa64] // Keys: tkks.chat.nicknameMarquee.v1
- (BOOL)chatNicknameMarqueeEnabled {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.chat.nicknameMarquee.v1");
    if (!r2) goto label_0x03fa50;
    r3 = DYMsg(r2, @selector(boolValue));
    goto label_0x03fa54;

label_0x03fa50: ;
    return 1;

label_0x03fa54: ;
    return (BOOL)DYVal();
}

// [0x03fa64..0x03faa4] // Keys: tkks.chat.nicknameMarquee.v1
- (void)setChatNicknameMarqueeEnabled:(BOOL)chatNicknameMarqueeEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatNicknameMarqueeEnabled, @"tkks.chat.nicknameMarquee.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03faa4..0x03fafc] // Keys: tkks.chat.inputMarquee.v1
- (BOOL)chatInputMarqueeEnabled {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.chat.inputMarquee.v1");
    if (!r2) goto label_0x03fae8;
    r3 = DYMsg(r2, @selector(boolValue));
    goto label_0x03faec;

label_0x03fae8: ;
    return 1;

label_0x03faec: ;
    return (BOOL)DYVal();
}

// [0x03fafc..0x03fb3c] // Keys: tkks.chat.inputMarquee.v1
- (void)setChatInputMarqueeEnabled:(BOOL)chatInputMarqueeEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatInputMarqueeEnabled, @"tkks.chat.inputMarquee.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03fb3c..0x03fb80] // Keys: tkks.profile.enabled
- (BOOL)profileGlassEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x03fb78;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"tkks.profile.enabled");

label_0x03fb78: ;
    return v0;
}

// [0x03fb80..0x03fbc0] // Keys: tkks.profile.enabled
- (void)setProfileGlassEnabled:(BOOL)profileGlassEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), profileGlassEnabled, @"tkks.profile.enabled");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03fbc0..0x03fce0] // Keys: tkks.profile.hiddenTabs
- (id)hiddenProfileTabTitles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringArrayForKey:), @"tkks.profile.hiddenTabs");
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), ((r2 == 0) ? DYVal(NSArray0__struct ) : DYVal(r2)));
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(@{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"}, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x03fcc4;

label_0x03fc54: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03fc64;
    r6 = DYCallSDK(objc_enumerationMutation, @{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"});
    r7 = DYMsg(r4, @selector(boolForKey:), (*DYVal(v8))[0]);
    if (!r7) goto label_0x03fcb0;
    r8 = DYMsg(@{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"}, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r9 = DYMsg(r3, @selector(containsObject:), r8);
    if ((r9 & 1)) goto label_0x03fcb0;
    r10 = DYMsg(@{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"}, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r11 = DYMsg(r3, @selector(addObject:), r10);
    if ((0 + 1) < r5) goto label_0x03fc58;
    r12 = DYMsg(@{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"}, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x03fc54;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x03fcdc;
    return r3;

label_0x03fcdc: ;

label_0x03fc58: ;
label_0x03fc64: ;
label_0x03fcb0: ;
label_0x03fcc4: ;
    return (id)DYVal();
}

// [0x03fce0..0x03fde0] // Keys: tkks.profile.hiddenTabs
- (void)setHiddenProfileTabTitles:(id)hiddenProfileTabTitles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(configurableProfileTabTitles));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x03fd68;

label_0x03fd30: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x03fd40;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(hiddenProfileTabTitles, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r5) goto label_0x03fd54;
    r6 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x03fd34;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x03fd30;
    r8 = DYMsg(r1, @selector(count));
    r9 = DYMsg(r2, @selector(count));
    if (r8 == r9) goto label_0x03fdc0;
    r10 = DYMsg(self, @selector(hiddenProfileTabTitles));
    r11 = DYMsg(r1, @selector(isEqualToArray:), r10);
    if ((r11 & 1)) goto label_0x03fdc0;
    r12 = DYMsg(self, @selector(defaults));
    r13 = DYMsg(r12, @selector(setObject:forKey:), r1, @"tkks.profile.hiddenTabs");
    r14 = DYMsg(self, @selector(notifyChange));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x03fddc;
    return;

label_0x03fddc: ;

label_0x03fd34: ;
label_0x03fd40: ;
label_0x03fd54: ;
label_0x03fd68: ;
label_0x03fdc0: ;
    return;
}

// [0x03fde0..0x03feb8] // Keys: DYInsProfileAddFriendMode, DYInsProfileEditMode, DYInsProfileHideTopSearch, DYInsProfileSearchMode
- (NSUInteger)hiddenProfileElements {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v1, v20, v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.profile.hiddenElements.v1");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(integerForKey:), @"DYInsProfileAddFriendMode");
    r5 = DYMsg(r3, @selector(integerForKey:), @"DYInsProfileVisitorMode");
    r6 = DYMsg(r3, @selector(integerForKey:), @"DYInsProfileSearchMode");
    if (r6) goto label_0x03fe74;
    r7 = DYMsg(r3, @selector(boolForKey:), @"DYInsProfileHideTopSearch");
    if (!r7) goto label_0x03fe78;

label_0x03fe74: ;

label_0x03fe78: ;
    r8 = DYMsg(r3, @selector(integerForKey:), @"DYInsProfileSideBarMode");
    r9 = DYMsg(r3, @selector(integerForKey:), @"DYInsProfileEditMode");
    return ((r9 == 0) ? ((r8 == 0) ? ((r5 == 0) ? v20 : (r4 != 0)) : v8) : v8);
}

// [0x03feb8..0x03ff14] // Keys: tkks.profile.hiddenElements.v1
- (void)setHiddenProfileElements:(NSUInteger)hiddenProfileElements {
    DYVal r1, r2, r3;
    DYVal v1, v20;
    r1 = DYMsg(self, @selector(hiddenProfileElements));
    if (r1 != v20) goto label_0x03fee4;
    return;

label_0x03fee4: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), v20, @"tkks.profile.hiddenElements.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03ff14..0x03ff4c] // Keys: tkks.userDetail.hiddenElements.v1
- (NSUInteger)hiddenUserDetailElements {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.userDetail.hiddenElements.v1");
    return r1;
}

// [0x03ff4c..0x03ffa8] // Keys: tkks.userDetail.hiddenElements.v1
- (void)setHiddenUserDetailElements:(NSUInteger)hiddenUserDetailElements {
    DYVal r1, r2, r3;
    DYVal v1, v20;
    r1 = DYMsg(self, @selector(hiddenUserDetailElements));
    if (r1 != v20) goto label_0x03ff78;
    return;

label_0x03ff78: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), v20, @"tkks.userDetail.hiddenElements.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x03ffa8..0x03ffe0] // Keys: tkks.msg.hiddenElements.v1
- (NSUInteger)hiddenMessageElements {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.msg.hiddenElements.v1");
    return r1;
}

// [0x03ffe0..0x04003c] // Keys: tkks.msg.hiddenElements.v1
- (void)setHiddenMessageElements:(NSUInteger)hiddenMessageElements {
    DYVal r1, r2, r3;
    DYVal v1, v20;
    r1 = DYMsg(self, @selector(hiddenMessageElements));
    if (r1 != v20) goto label_0x04000c;
    return;

label_0x04000c: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), v20, @"tkks.msg.hiddenElements.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04003c..0x0400cc] // Keys: tkks.msg.navTitle.v1
- (id)messageNavTitle {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.msg.navTitle.v1");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"tkks.msg.navTitle.v1");
    if (!(r4 & 1)) goto label_0x0400bc;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r5);
    return ((r6 == 0) ? DYVal(@"" ) : DYVal(r6));

label_0x0400bc: ;
    return (id)DYVal();
}

// [0x0400cc..0x040174] // Keys: tkks.msg.navTitle.v1
- (void)setMessageNavTitle:(id)messageNavTitle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, messageNavTitle, r1, messageNavTitle);
    if (!(r2 & 1)) goto label_0x040118;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(messageNavTitle, @selector(stringByTrimmingCharactersInSet:), r3);
    goto label_0x04011c;

label_0x04011c: ;
    r5 = DYMsg(self, @selector(messageNavTitle));
    r6 = DYMsg(r5, @selector(isEqualToString:), @"");
    if ((r6 & 1)) goto label_0x040164;
    r7 = DYMsg(self, @selector(defaults));
    r8 = DYMsg(r7, @selector(setObject:forKey:), @"", @"tkks.msg.navTitle.v1");
    r9 = DYMsg(self, @selector(notifyChange));
    return;

label_0x040118: ;
label_0x040164: ;
    return;
}

// [0x040174..0x0401a8] // Keys: tkks.profile.mode
- (NSInteger)profileMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.profile.mode");
    return ((r2 > 17) ? DYVal(0 ) : DYVal(r2));
}

// [0x0401a8..0x040208] // Keys: tkks.profile.mode
- (void)setProfileMode:(NSInteger)profileMode {
    DYVal r1, r2, r3;
    if (profileMode > 17) goto label_0x0401d0;
    r1 = DYMsg(self, @selector(profileMode));
    if (r1 != profileMode) goto label_0x0401d8;

label_0x0401d0: ;
    return;

label_0x0401d8: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), profileMode, @"tkks.profile.mode");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040208..0x040284] // Keys: tkks.userDetail.syncProfile.v1
- (BOOL)userDetailSyncWithProfile {
    DYVal r1, r2, r3, r4;
    DYVal v0, v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"tkks.userDetail.syncProfile.v1");
    if (!r2) goto label_0x040278;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"tkks.userDetail.syncProfile.v1");
    goto label_0x04027c;

label_0x040278: ;

label_0x04027c: ;
    return v0;
}

// [0x040284..0x0402dc] // Keys: tkks.userDetail.syncProfile.v1
- (void)setUserDetailSyncWithProfile:(BOOL)profile {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = DYMsg(self, @selector(userDetailSyncWithProfile));
    if (profile == r1) goto label_0x0402d4;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setBool:forKey:), profile, @"tkks.userDetail.syncProfile.v1");
    DYMsg(self, @selector(notifyChange));
    return;

label_0x0402d4: ;
    return;
}

// [0x0402dc..0x040318] // Keys: tkks.userDetail.profileMode.v1
- (NSInteger)userDetailProfileMode {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.userDetail.profileMode.v1");
    return ((r2 > 17) ? DYVal(0 ) : DYVal(r2));
}

// [0x040318..0x040378] // Keys: tkks.userDetail.profileMode.v1
- (void)setUserDetailProfileMode:(NSInteger)userDetailProfileMode {
    DYVal r1, r2, r3;
    DYVal v1;
    if (userDetailProfileMode > 17) goto label_0x040340;
    r1 = DYMsg(self, @selector(userDetailProfileMode));
    if (r1 != userDetailProfileMode) goto label_0x040348;

label_0x040340: ;
    return;

label_0x040348: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), userDetailProfileMode, @"tkks.userDetail.profileMode.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040378..0x0403b0]
- (NSInteger)effectiveUserDetailProfileMode {
    DYVal r1;
    r1 = DYMsg(self, @selector(userDetailSyncWithProfile));
    if (!r1) goto label_0x0403a0;
    return DYMsg(self, @selector(profileMode));

label_0x0403a0: ;
    return DYMsg(self, @selector(userDetailProfileMode));
}

// [0x0403b0..0x040400] // Keys: tkks.userDetail.style.v2
- (NSInteger)userDetailStyle {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x0403f4;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(integerForKey:), @"tkks.userDetail.style.v2");
    goto label_0x0403f8;

label_0x0403f4: ;

label_0x0403f8: ;
    return v0;
}

// [0x040400..0x040460] // Keys: tkks.userDetail.style.v2
- (void)setUserDetailStyle:(NSInteger)userDetailStyle {
    DYVal r1, r2, r3;
    DYVal v2;
    if (userDetailStyle > 3) goto label_0x040428;
    r1 = DYMsg(self, @selector(userDetailStyle));
    if (r1 != userDetailStyle) goto label_0x040430;

label_0x040428: ;
    return;

label_0x040430: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), userDetailStyle, @"tkks.userDetail.style.v2");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040460..0x040500] // Keys: DYInsProfileHideTagArea, tkks.profile.components
- (NSUInteger)visibleProfileComponents {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v21;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.profile.components");
    if (v21) goto label_0x0404c8;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(setInteger:forKey:), 127, @"tkks.profile.components");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(boolForKey:), @"DYInsProfileHideTagArea");
    return ((r6 != 0) ? @selector(iconOnlyMode) : 127);

label_0x0404c8: ;
    return (NSUInteger)DYVal();
}

// [0x040500..0x04055c] // Keys: tkks.profile.components
- (void)setVisibleProfileComponents:(NSUInteger)visibleProfileComponents {
    DYVal r1, r2, r3;
    DYVal v20;
    r1 = DYMsg(self, @selector(visibleProfileComponents));
    if (r1 != v20) goto label_0x04052c;
    return;

label_0x04052c: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), v20, @"tkks.profile.components");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04055c..0x040594] // Keys: tkks.profile.bgMode
- (NSInteger)profileBackgroundMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.profile.bgMode");
    return r2;
}

// [0x040594..0x0405d4] // Keys: tkks.profile.bgMode
- (void)setProfileBackgroundMode:(NSInteger)profileBackgroundMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), profileBackgroundMode, @"tkks.profile.bgMode");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0405d4..0x04060c] // Keys: tkks.profile.purify
- (BOOL)profilePurifyEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.profile.purify");
    return r2;
}

// [0x04060c..0x04064c] // Keys: tkks.profile.purify
- (void)setProfilePurifyEnabled:(BOOL)profilePurifyEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), profilePurifyEnabled, @"tkks.profile.purify");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04064c..0x040684] // Keys: tkks.profile.statsGlow.enabled
- (BOOL)profileStatsGlowEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.profile.statsGlow.enabled");
    return r2;
}

// [0x040684..0x0406c4] // Keys: tkks.profile.statsGlow.enabled
- (void)setProfileStatsGlowEnabled:(BOOL)profileStatsGlowEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), profileStatsGlowEnabled, @"tkks.profile.statsGlow.enabled");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0406c4..0x040714] // Keys: tkks.profile.statsGlow.speed
- (double)profileStatsGlowSpeed {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(doubleForKey:), @"tkks.profile.statsGlow.speed");
    return 3;
}

// [0x040714..0x04076c] // Keys: tkks.profile.statsGlow.speed
- (void)setProfileStatsGlowSpeed:(double)profileStatsGlowSpeed {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.profile.statsGlow.speed", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04076c..0x0407a4] // Keys: tkks.headerMode
- (NSInteger)headerMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.headerMode");
    return r2;
}

// [0x0407a4..0x0407e4] // Keys: tkks.headerMode
- (void)setHeaderMode:(NSInteger)headerMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), headerMode, @"tkks.headerMode");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0407e4..0x04081c] // Keys: tkks.floatingTabBar.v2
- (BOOL)floatingTabBarEnabled {
    DYVal r1, r2;
    DYVal v2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.floatingTabBar.v2");
    return r2;
}

// [0x04081c..0x04085c] // Keys: tkks.floatingTabBar.v2
- (void)setFloatingTabBarEnabled:(BOOL)floatingTabBarEnabled {
    DYVal r1, r2;
    DYVal v2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), floatingTabBarEnabled, @"tkks.floatingTabBar.v2");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04085c..0x040894] // Keys: tkks.liquidGlass.mode
- (NSInteger)liquidGlassMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.liquidGlass.mode");
    return r2;
}

// [0x040894..0x0408d4] // Keys: tkks.liquidGlass.mode
- (void)setLiquidGlassMode:(NSInteger)liquidGlassMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), liquidGlassMode, @"tkks.liquidGlass.mode");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0408d4..0x04090c] // Keys: tkks.sparkles
- (BOOL)sparklesEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.sparkles");
    return r2;
}

// [0x04090c..0x04094c] // Keys: tkks.sparkles
- (void)setSparklesEnabled:(BOOL)sparklesEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), sparklesEnabled, @"tkks.sparkles");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04094c..0x040984] // Keys: tkks.mist.chatTop.on
- (BOOL)chatTopMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.mist.chatTop.on");
    return r2;
}

// [0x040984..0x0409c4] // Keys: tkks.mist.chatTop.on
- (void)setChatTopMistEnabled:(BOOL)chatTopMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatTopMistEnabled, @"tkks.mist.chatTop.on");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0409c4..0x040a00] // Keys: tkks.mist.chatTop.intensity
- (double)chatTopMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.chatTop.intensity");
    return d0;
}

// [0x040a00..0x040a4c] // Keys: tkks.mist.chatTop.intensity
- (void)setChatTopMistIntensity:(double)chatTopMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.chatTop.intensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040a4c..0x040a88] // Keys: tkks.mist.chatTop.range
- (double)chatTopMistRange {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048414(r1, @"tkks.mist.chatTop.range");
    return d0;
}

// [0x040a88..0x040ac8] // Keys: tkks.mist.chatTop.range
- (void)setChatTopMistRange:(double)chatTopMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.chatTop.range", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040ac8..0x040b00] // Keys: tkks.mist.chatBot.on
- (BOOL)chatBottomMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.mist.chatBot.on");
    return r2;
}

// [0x040b00..0x040b40] // Keys: tkks.mist.chatBot.on
- (void)setChatBottomMistEnabled:(BOOL)chatBottomMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatBottomMistEnabled, @"tkks.mist.chatBot.on");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040b40..0x040b7c] // Keys: tkks.mist.chatBot.intensity
- (double)chatBottomMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.chatBot.intensity");
    return d0;
}

// [0x040b7c..0x040bc8] // Keys: tkks.mist.chatBot.intensity
- (void)setChatBottomMistIntensity:(double)chatBottomMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.chatBot.intensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040bc8..0x040c04] // Keys: tkks.mist.chatBot.range
- (double)chatBottomMistRange {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048414(r1, @"tkks.mist.chatBot.range");
    return d0;
}

// [0x040c04..0x040c44] // Keys: tkks.mist.chatBot.range
- (void)setChatBottomMistRange:(double)chatBottomMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.chatBot.range", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040c44..0x040c7c] // Keys: DYInsDYskinChatQuickActionGlass
- (BOOL)chatQuickActionGlassEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinChatQuickActionGlass");
    return r2;
}

// [0x040c7c..0x040cbc] // Keys: DYInsDYskinChatQuickActionGlass
- (void)setChatQuickActionGlassEnabled:(BOOL)chatQuickActionGlassEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), chatQuickActionGlassEnabled, @"DYInsDYskinChatQuickActionGlass");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040cbc..0x040cf4] // Keys: tkks.mist.msgTop.on
- (BOOL)msgTopMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.mist.msgTop.on");
    return r2;
}

// [0x040cf4..0x040d34] // Keys: tkks.mist.msgTop.on
- (void)setMsgTopMistEnabled:(BOOL)msgTopMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), msgTopMistEnabled, @"tkks.mist.msgTop.on");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040d34..0x040d70] // Keys: tkks.mist.msgTop.intensity
- (double)msgTopMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.msgTop.intensity");
    return d0;
}

// [0x040d70..0x040dbc] // Keys: tkks.mist.msgTop.intensity
- (void)setMsgTopMistIntensity:(double)msgTopMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.msgTop.intensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040dbc..0x040e00] // Keys: tkks.mist.msgTop.range
- (double)msgTopMistRange {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.msgTop.range");
    return 90;
}

// [0x040e00..0x040e40] // Keys: tkks.mist.msgTop.range
- (void)setMsgTopMistRange:(double)msgTopMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.msgTop.range", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040e40..0x040e78] // Keys: tkks.mist.msgBot.on
- (BOOL)msgBottomMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.mist.msgBot.on");
    return r2;
}

// [0x040e78..0x040eb8] // Keys: tkks.mist.msgBot.on
- (void)setMsgBottomMistEnabled:(BOOL)msgBottomMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), msgBottomMistEnabled, @"tkks.mist.msgBot.on");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040eb8..0x040ef4] // Keys: tkks.mist.msgBot.intensity
- (double)msgBottomMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.msgBot.intensity");
    return d0;
}

// [0x040ef4..0x040f40] // Keys: tkks.mist.msgBot.intensity
- (void)setMsgBottomMistIntensity:(double)msgBottomMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.msgBot.intensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040f40..0x040f84] // Keys: tkks.mist.msgBot.range
- (double)msgBottomMistRange {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.msgBot.range");
    return 90;
}

// [0x040f84..0x040fc4] // Keys: tkks.mist.msgBot.range
- (void)setMsgBottomMistRange:(double)msgBottomMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.msgBot.range", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x040fc4..0x040ffc] // Keys: tkks.mist.profTop.on
- (BOOL)profileTopMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.mist.profTop.on");
    return r2;
}

// [0x040ffc..0x04103c] // Keys: tkks.mist.profTop.on
- (void)setProfileTopMistEnabled:(BOOL)profileTopMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), profileTopMistEnabled, @"tkks.mist.profTop.on");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04103c..0x041078] // Keys: tkks.mist.profTop.intensity
- (double)profileTopMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.profTop.intensity");
    return d0;
}

// [0x041078..0x0410c4] // Keys: tkks.mist.profTop.intensity
- (void)setProfileTopMistIntensity:(double)profileTopMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.profTop.intensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0410c4..0x041108] // Keys: tkks.mist.profTop.range
- (double)profileTopMistRange {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.profTop.range");
    return 90;
}

// [0x041108..0x041148] // Keys: tkks.mist.profTop.range
- (void)setProfileTopMistRange:(double)profileTopMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.profTop.range", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041148..0x041180] // Keys: tkks.mist.profBot.on
- (BOOL)profileBottomMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.mist.profBot.on");
    return r2;
}

// [0x041180..0x0411c0] // Keys: tkks.mist.profBot.on
- (void)setProfileBottomMistEnabled:(BOOL)profileBottomMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), profileBottomMistEnabled, @"tkks.mist.profBot.on");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0411c0..0x0411fc] // Keys: tkks.mist.profBot.intensity
- (double)profileBottomMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.profBot.intensity");
    return d0;
}

// [0x0411fc..0x041248] // Keys: tkks.mist.profBot.intensity
- (void)setProfileBottomMistIntensity:(double)profileBottomMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.profBot.intensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041248..0x04128c] // Keys: tkks.mist.profBot.range
- (double)profileBottomMistRange {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.profBot.range");
    return 90;
}

// [0x04128c..0x0412cc] // Keys: tkks.mist.profBot.range
- (void)setProfileBottomMistRange:(double)profileBottomMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.profBot.range", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0412cc..0x041304] // Keys: tkks.mist.udTop.on
- (BOOL)userDetailTopMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.mist.udTop.on");
    return r2;
}

// [0x041304..0x041344] // Keys: tkks.mist.udTop.on
- (void)setUserDetailTopMistEnabled:(BOOL)userDetailTopMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), userDetailTopMistEnabled, @"tkks.mist.udTop.on");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041344..0x041380] // Keys: tkks.mist.udTop.intensity
- (double)userDetailTopMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.udTop.intensity");
    return d0;
}

// [0x041380..0x0413cc] // Keys: tkks.mist.udTop.intensity
- (void)setUserDetailTopMistIntensity:(double)userDetailTopMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.udTop.intensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0413cc..0x041410] // Keys: tkks.mist.udTop.range
- (double)userDetailTopMistRange {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.udTop.range");
    return 90;
}

// [0x041410..0x041450] // Keys: tkks.mist.udTop.range
- (void)setUserDetailTopMistRange:(double)userDetailTopMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.udTop.range", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041450..0x041454]
- (BOOL)userDetailBottomMistEnabled {
    return self->_userDetailBottomMistEnabled;
}

// [0x041454..0x041488] // Keys: tkks.mist.udBot.on
- (void)setUserDetailBottomMistEnabled:(BOOL)userDetailBottomMistEnabled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), 0, @"tkks.mist.udBot.on");
    return;
}

// [0x041488..0x0414c4] // Keys: tkks.mist.udBot.intensity
- (double)userDetailBottomMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.udBot.intensity");
    return d0;
}

// [0x0414c4..0x041510] // Keys: tkks.mist.udBot.intensity
- (void)setUserDetailBottomMistIntensity:(double)userDetailBottomMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.udBot.intensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041510..0x04154c] // Keys: tkks.mist.udBot.range
- (double)userDetailBottomMistRange {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = hook_or_fn_0x048414(r1, @"tkks.mist.udBot.range");
    return d0;
}

// [0x04154c..0x04158c] // Keys: tkks.mist.udBot.range
- (void)setUserDetailBottomMistRange:(double)userDetailBottomMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.mist.udBot.range", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04158c..0x04161c] // Keys: DYInsDYskinDockScale
- (double)dockScale {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDYskinDockScale");
    if (!r2) goto label_0x041610;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(integerForKey:), @"DYInsDYskinDockScale");
    if ((r4 - 0x7e) < -56) goto label_0x041610;

label_0x041610: ;
    return d0;
}

// [0x04161c..0x041678] // Keys: DYInsDYskinDockScale
- (void)setDockScale:(double)dockScale {
    DYVal r1, r2;
    DYVal v20;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), v20, @"DYInsDYskinDockScale");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041678..0x041708] // Keys: DYInsDYskinDockLength
- (double)dockLengthDelta {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDYskinDockLength");
    if (!r2) goto label_0x0416fc;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(integerForKey:), @"DYInsDYskinDockLength");
    goto label_0x041700;

label_0x0416fc: ;

label_0x041700: ;
    return d0;
}

// [0x041708..0x04175c] // Keys: DYInsDYskinDockLength
- (void)setDockLengthDelta:(double)dockLengthDelta {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), dockLengthDelta, @"DYInsDYskinDockLength");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04175c..0x0417ec] // Keys: DYInsDYskinDockHeight
- (double)dockHeightDelta {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsDYskinDockHeight");
    if (!r2) goto label_0x0417e0;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(integerForKey:), @"DYInsDYskinDockHeight");
    goto label_0x0417e4;

label_0x0417e0: ;

label_0x0417e4: ;
    return d0;
}

// [0x0417ec..0x04183c] // Keys: DYInsDYskinDockHeight
- (void)setDockHeightDelta:(double)dockHeightDelta {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), dockHeightDelta, @"DYInsDYskinDockHeight");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04183c..0x041878] // Keys: tkks.blurIntensity
- (double)backgroundBlurIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(doubleForKey:), @"tkks.blurIntensity");
    return d0;
}

// [0x041878..0x0418bc] // Keys: tkks.blurIntensity
- (void)setBackgroundBlurIntensity:(double)backgroundBlurIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.blurIntensity", v3);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0418bc..0x0418f4] // Keys: tkks.appearance.mode
- (NSInteger)appearanceMode {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.appearance.mode");
    return r2;
}

// [0x0418f4..0x041944] // Keys: tkks.appearance.mode
- (void)setAppearanceMode:(NSInteger)appearanceMode {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), appearanceMode, @"tkks.appearance.mode");
    r3 = DYMsg(self, @selector(wallpaperRevision));
    r4 = DYMsg(self, @selector(setWallpaperRevision:), (r3 + 1));
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041944..0x04197c] // Keys: tkks.wallpaper.separatePages
- (BOOL)useSeparatePageWallpapers {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.wallpaper.separatePages");
    return r2;
}

// [0x04197c..0x0419cc] // Keys: tkks.wallpaper.separatePages
- (void)setUseSeparatePageWallpapers:(BOOL)useSeparatePageWallpapers {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), useSeparatePageWallpapers, @"tkks.wallpaper.separatePages");
    r3 = DYMsg(self, @selector(wallpaperRevision));
    r4 = DYMsg(self, @selector(setWallpaperRevision:), (r3 + 1));
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0419cc..0x0419ec]
- (NSInteger)preferredInterfaceStyle {
    DYVal r1;
    r1 = DYMsg(self, @selector(appearanceMode));
    return ((r1 != 1) ? ((r1 == 2) ? DYVal(r1 ) : DYVal(0)) : (0 + 1));
}

// [0x0419ec..0x041c84]
- (BOOL)isDarkActiveForTraitCollection:(id)isDarkActiveForTraitCollection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(appearanceMode));
    if (r1 == 2) goto label_0x041a28;
    if (r1 != 1) goto label_0x041a30;

label_0x041a20: ;
    goto label_0x041c48;

label_0x041a28: ;
    goto label_0x041c48;

label_0x041a30: ;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(connectedScenes));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r4) goto label_0x041b24;

label_0x041a7c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x041a8c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x041a8c: ;
    r6 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x041b0c;
    r8 = DYMsg(v8[0], @selector(activationState));
    if (!r8) goto label_0x041ab4;
    r9 = DYMsg(v8[0], @selector(activationState));
    if (r9 != 1) goto label_0x041b08;

label_0x041ab4: ;
    r10 = hook_or_fn_0x038560(17, 0, 0);
    if (!r10) goto label_0x041ae4;
    r11 = DYMsg(v8[0], @selector(traitOverrides));
    r12 = DYMsg(objc_getClass("UITraitUserInterfaceStyle"), @selector(class));
    r13 = DYMsg(r11, @selector(containsTrait:), r12);
    goto label_0x041ae8;

label_0x041ae4: ;

label_0x041ae8: ;
    r14 = DYMsg(v8[0], @selector(traitCollection));
    r15 = DYMsg(r14, @selector(userInterfaceStyle));
    if ((0 & 1)) goto label_0x041b08;
    if (r15) goto label_0x041c34;
    if ((0 + 1) < r4) goto label_0x041a80;
    r16 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r16) goto label_0x041a7c;
    r17 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r18 = DYMsg(r17, @selector(connectedScenes));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r19) goto label_0x041bf4;

label_0x041b64: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x041b74;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x041b74: ;
    r21 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r21);
    if (!(r22 & 1)) goto label_0x041be0;
    r23 = hook_or_fn_0x038560(v8[0], 17, 0, 0);
    if (!r23) goto label_0x041bb8;
    r24 = DYMsg(v8[0], @selector(traitOverrides));
    r25 = DYMsg(objc_getClass("UITraitUserInterfaceStyle"), @selector(class));
    r26 = DYMsg(r24, @selector(containsTrait:), r25);
    goto label_0x041bbc;

label_0x041bb8: ;

label_0x041bbc: ;
    r27 = DYMsg(v8[0], @selector(traitCollection));
    r28 = DYMsg(r27, @selector(userInterfaceStyle));
    if ((0 & 1)) goto label_0x041be0;
    if (r28) goto label_0x041c38;
    if ((0 + 1) < r19) goto label_0x041b68;
    r29 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r29) goto label_0x041b64;
    r30 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r31 = DYMsg(r30, @selector(traitCollection));
    r32 = DYMsg(r31, @selector(userInterfaceStyle));
    if (!r32) goto label_0x041c60;
    goto label_0x041c40;

label_0x041c40: ;
    if (stack_chk_guard != v8) goto label_0x041c80;
    return (r28 == 2);

label_0x041c60: ;
    if (!isDarkActiveForTraitCollection) goto label_0x041a20;
    r33 = DYMsg(isDarkActiveForTraitCollection, @selector(userInterfaceStyle));
    if (!r33) goto label_0x041a20;
    r34 = DYMsg(isDarkActiveForTraitCollection, @selector(userInterfaceStyle));
    goto label_0x041c48;

label_0x041c80: ;

label_0x041a80: ;
label_0x041b08: ;
label_0x041b0c: ;
label_0x041b24: ;
label_0x041b68: ;
label_0x041be0: ;
label_0x041bf4: ;
label_0x041c34: ;
label_0x041c38: ;
label_0x041c48: ;
    return (BOOL)DYVal();
}

// [0x041c84..0x041cbc] // Keys: tkks.board.showDaily
- (BOOL)showDailySkylightCard {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.board.showDaily");
    return r2;
}

// [0x041cbc..0x041cfc] // Keys: tkks.board.showDaily
- (void)setShowDailySkylightCard:(BOOL)showDailySkylightCard {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), showDailySkylightCard, @"tkks.board.showDaily");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041cfc..0x041d34] // Keys: tkks.board.showPieces
- (BOOL)showBoardPiecesCard {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.board.showPieces");
    return r2;
}

// [0x041d34..0x041d74] // Keys: tkks.board.showPieces
- (void)setShowBoardPiecesCard:(BOOL)showBoardPiecesCard {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), showBoardPiecesCard, @"tkks.board.showPieces");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041d74..0x041dac] // Keys: tkks.board.showBubbleWall
- (BOOL)showBubbleWall {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.board.showBubbleWall");
    return r2;
}

// [0x041dac..0x041dec] // Keys: tkks.board.showBubbleWall
- (void)setShowBubbleWall:(BOOL)showBubbleWall {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), showBubbleWall, @"tkks.board.showBubbleWall");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041dec..0x041e24] // Keys: tkks.board.bubbleGravity.v1
- (BOOL)bubbleWallGravityEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.board.bubbleGravity.v1");
    return r2;
}

// [0x041e24..0x041e64] // Keys: tkks.board.bubbleGravity.v1
- (void)setBubbleWallGravityEnabled:(BOOL)bubbleWallGravityEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), bubbleWallGravityEnabled, @"tkks.board.bubbleGravity.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041e64..0x041e9c] // Keys: tkks.board.showCouple
- (BOOL)showCoupleCard {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.board.showCouple");
    return r2;
}

// [0x041e9c..0x041edc] // Keys: tkks.board.showCouple
- (void)setShowCoupleCard:(BOOL)showCoupleCard {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), showCoupleCard, @"tkks.board.showCouple");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041edc..0x041f14] // Keys: tkks.board.showCountdown
- (BOOL)showCountdownBar {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"tkks.board.showCountdown");
    return r2;
}

// [0x041f14..0x041f54] // Keys: tkks.board.showCountdown
- (void)setShowCountdownBar:(BOOL)showCountdownBar {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), showCountdownBar, @"tkks.board.showCountdown");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x041f54..0x0420b0]
- (id)normalizedBoardModuleOrder:(id)normalizedBoardModuleOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(defaultBoardModuleOrder));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r2);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, normalizedBoardModuleOrder, r4, r2);
    if (!(r5 & 1)) goto label_0x042040;
    r6 = DYMsg(normalizedBoardModuleOrder, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r6) goto label_0x04203c;

label_0x041fc8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x041fd8;
    r7 = DYCallSDK(objc_enumerationMutation, normalizedBoardModuleOrder);

label_0x041fd8: ;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x042024;
    r10 = DYMsg(v8[0], @selector(integerValue));
    if (r10 > 4) goto label_0x042024;
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r10);
    r12 = DYMsg(r3, @selector(containsObject:), r11);
    if ((r12 & 1)) goto label_0x042020;
    r13 = DYMsg(r3, @selector(addObject:), r11);
    if ((0 + 1) < r6) goto label_0x041fcc;
    r14 = DYMsg(normalizedBoardModuleOrder, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r14) goto label_0x041fc8;
    r15 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r15) goto label_0x042084;

label_0x042050: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x042060;
    r16 = DYCallSDK(objc_enumerationMutation, r1);
    r17 = DYMsg(r3, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r17 & 1)) goto label_0x042070;
    r18 = DYMsg(r3, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r15) goto label_0x042054;
    r19 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r19) goto label_0x042050;
    r20 = DYMsg(r3, @selector(copy));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0420ac;
    return r20;

label_0x0420ac: ;

label_0x041fcc: ;
label_0x042020: ;
label_0x042024: ;
label_0x04203c: ;
label_0x042040: ;
label_0x042054: ;
label_0x042060: ;
label_0x042070: ;
label_0x042084: ;
    return (id)DYVal();
}

// [0x0420b0..0x04210c] // Keys: tkks.board.moduleOrder.v1
- (id)boardModuleOrder {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.board.moduleOrder.v1");
    r3 = DYMsg(self, @selector(normalizedBoardModuleOrder:), r2);
    return r3;
}

// [0x04210c..0x042180] // Keys: tkks.board.moduleOrder.v1
- (void)setBoardModuleOrder:(id)boardModuleOrder {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v1;
    r1 = DYMsg(self, @selector(normalizedBoardModuleOrder:), boardModuleOrder);
    r2 = DYMsg(self, @selector(boardModuleOrder));
    r3 = DYMsg(r2, @selector(isEqualToArray:), r1);
    if ((r3 & 1)) goto label_0x042174;
    r4 = DYMsg(self, @selector(defaults));
    r5 = DYMsg(r4, @selector(setObject:forKey:), r1, @"tkks.board.moduleOrder.v1");
    r6 = DYMsg(self, @selector(notifyChange));

label_0x042174: ;
    return;
}

// [0x042180..0x0421d8] // Keys: tkks.pieces.title
- (id)piecesTitle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.pieces.title");
    return ((r2 == 0) ? DYVal(@"Pieces" ) : DYVal(r2));
}

// [0x0421d8..0x04222c] // Keys: tkks.pieces.title
- (void)setPiecesTitle:(id)piecesTitle {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(piecesTitle, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"Pieces" ) : DYVal(piecesTitle)), @"tkks.pieces.title");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04222c..0x042278] // Keys: tkks.pieces.subtitleFormat
- (id)piecesSubtitleFormat {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.pieces.subtitleFormat");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x042278..0x0422c4] // Keys: tkks.pieces.subtitleFormat
- (void)setPiecesSubtitleFormat:(id)piecesSubtitleFormat {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((piecesSubtitleFormat == 0) ? DYVal(@"" ) : DYVal(piecesSubtitleFormat)), @"tkks.pieces.subtitleFormat");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0422c4..0x042310] // Keys: tkks.pieces.quoteEN
- (id)piecesQuoteEN {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.pieces.quoteEN");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x042310..0x04235c] // Keys: tkks.pieces.quoteEN
- (void)setPiecesQuoteEN:(id)piecesQuoteEN {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((piecesQuoteEN == 0) ? DYVal(@"" ) : DYVal(piecesQuoteEN)), @"tkks.pieces.quoteEN");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04235c..0x0423a8] // Keys: tkks.pieces.quoteZH
- (id)piecesQuoteZH {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.pieces.quoteZH");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x0423a8..0x0423f4] // Keys: tkks.pieces.quoteZH
- (void)setPiecesQuoteZH:(id)piecesQuoteZH {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((piecesQuoteZH == 0) ? DYVal(@"" ) : DYVal(piecesQuoteZH)), @"tkks.pieces.quoteZH");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0423f4..0x04242c] // Keys: tkks.board.cardStyle.v1
- (NSInteger)boardCardStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.board.cardStyle.v1");
    return r2;
}

// [0x04242c..0x04246c] // Keys: tkks.board.cardStyle.v1
- (void)setBoardCardStyle:(NSInteger)boardCardStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), boardCardStyle, @"tkks.board.cardStyle.v1");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04246c..0x0424c4] // Keys: tkks.couple.bondLabel
- (id)coupleBondLabel {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.couple.bondLabel");
    return ((r2 == 0) ? DYVal(@"♥ 相恋纪念" ) : DYVal(r2));
}

// [0x0424c4..0x042518] // Keys: tkks.couple.bondLabel
- (void)setCoupleBondLabel:(id)coupleBondLabel {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(coupleBondLabel, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"♥ 相恋纪念" ) : DYVal(coupleBondLabel)), @"tkks.couple.bondLabel");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x042518..0x042570] // Keys: tkks.couple.leftName
- (id)coupleLeftName {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.couple.leftName");
    return ((r2 == 0) ? DYVal(@"Tuki" ) : DYVal(r2));
}

// [0x042570..0x0425bc] // Keys: tkks.couple.leftName
- (void)setCoupleLeftName:(id)coupleLeftName {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((coupleLeftName == 0) ? DYVal(@"" ) : DYVal(coupleLeftName)), @"tkks.couple.leftName");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0425bc..0x042614] // Keys: tkks.couple.rightName
- (id)coupleRightName {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.couple.rightName");
    return ((r2 == 0) ? @"(づ'▽')づ (言)" : r2);
}

// [0x042614..0x042660] // Keys: tkks.couple.rightName
- (void)setCoupleRightName:(id)coupleRightName {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((coupleRightName == 0) ? DYVal(@"" ) : DYVal(coupleRightName)), @"tkks.couple.rightName");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x042660..0x0426b8] // Keys: tkks.couple.startDate
- (id)coupleStartDate {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.couple.startDate");
    return ((r2 == 0) ? DYVal(@"2024-05-20" ) : DYVal(r2));
}

// [0x0426b8..0x04270c] // Keys: tkks.couple.startDate
- (void)setCoupleStartDate:(id)coupleStartDate {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(coupleStartDate, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"2024-05-20" ) : DYVal(coupleStartDate)), @"tkks.couple.startDate");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x04270c..0x042764] // Keys: tkks.countdown.label
- (id)countdownLabel {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.countdown.label");
    return ((r2 == 0) ? DYVal(@"下次见面" ) : DYVal(r2));
}

// [0x042764..0x0427b8] // Keys: tkks.countdown.label
- (void)setCountdownLabel:(id)countdownLabel {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(countdownLabel, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"下次见面" ) : DYVal(countdownLabel)), @"tkks.countdown.label");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0427b8..0x042810] // Keys: tkks.countdown.targetDate
- (id)countdownTargetDate {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.countdown.targetDate");
    return ((r2 == 0) ? DYVal(@"2026-12-31" ) : DYVal(r2));
}

// [0x042810..0x042864] // Keys: tkks.countdown.targetDate
- (void)setCountdownTargetDate:(id)countdownTargetDate {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(countdownTargetDate, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"2026-12-31" ) : DYVal(countdownTargetDate)), @"tkks.countdown.targetDate");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x042864..0x0428bc] // Keys: tkks.todayMood
- (id)todayMoodText {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.todayMood");
    return ((r2 == 0) ? DYVal(@"☕ 摸鱼中" ) : DYVal(r2));
}

// [0x0428bc..0x042910] // Keys: tkks.todayMood
- (void)setTodayMoodText:(id)todayMoodText {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(todayMoodText, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"☕ 摸鱼中" ) : DYVal(todayMoodText)), @"tkks.todayMood");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x042910..0x04294c] // Keys: tkks.board.moodIndex
- (NSInteger)moodRadioIndex {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.board.moodIndex");
    return ((r2 < 5) ? DYVal(r2 ) : DYVal(0));
}

// [0x04294c..0x0429d4] // Keys: tkks.board.moodIndex, tkks.todayMood
- (void)setMoodRadioIndex:(NSInteger)moodRadioIndex {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((moodRadioIndex < 5) ? DYVal(moodRadioIndex ) : DYVal(0)), @"tkks.board.moodIndex");
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(@[@"🎧 听歌中", @"☕ 摸鱼中", @"✨ 好心情", @"🍜 干饭中", @"🌙 想睡觉"], @selector(objectAtIndexedSubscript:), ((moodRadioIndex < 5) ? DYVal(moodRadioIndex ) : DYVal(0)));
    r5 = DYMsg(r3, @selector(setObject:forKey:), r4, @"tkks.todayMood");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0429d4..0x042a20] // Keys: tkks.board.customQuote
- (id)dailyCustomQuote {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.board.customQuote");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x042a20..0x042a6c] // Keys: tkks.board.customQuote
- (void)setDailyCustomQuote:(id)dailyCustomQuote {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((dailyCustomQuote == 0) ? DYVal(@"" ) : DYVal(dailyCustomQuote)), @"tkks.board.customQuote");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x042a6c..0x042ac4] // Keys: tkks.board.habitTitle
- (id)habitTitle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.board.habitTitle");
    return ((r2 == 0) ? DYVal(@"每日喝水 & 早睡" ) : DYVal(r2));
}

// [0x042ac4..0x042b18] // Keys: tkks.board.habitTitle
- (void)setHabitTitle:(id)habitTitle {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(habitTitle, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"每日喝水 & 早睡" ) : DYVal(habitTitle)), @"tkks.board.habitTitle");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x042b18..0x042b70] // Keys: tkks.board.habitEmoji
- (id)habitEmoji {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.board.habitEmoji");
    return ((r2 == 0) ? DYVal(@"💧" ) : DYVal(r2));
}

// [0x042b70..0x042bc4] // Keys: tkks.board.habitEmoji
- (void)setHabitEmoji:(id)habitEmoji {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(habitEmoji, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"💧" ) : DYVal(habitEmoji)), @"tkks.board.habitEmoji");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x042bc4..0x042c1c] // Keys: tkks.board.quickNote
- (id)quickNoteText {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.board.quickNote");
    return ((r2 == 0) ? DYVal(@"记得早点休息，照顾好自己" ) : DYVal(r2));
}

// [0x042c1c..0x042c70] // Keys: tkks.board.quickNote
- (void)setQuickNoteText:(id)quickNoteText {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(quickNoteText, @selector(length));
    r3 = DYMsg(r1, @selector(setObject:forKey:), ((r2 == 0) ? DYVal(@"记得早点休息，照顾好自己" ) : DYVal(quickNoteText)), @"tkks.board.quickNote");
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x042c70..0x042cf0]
- (id)cycleTodayMood {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    r1 = DYMsg(self, @selector(todayMoodText));
    r2 = DYMsg(@[@"☕ 摸鱼中", @"🎧 听歌发呆", @"✨ 好心情", @"🌙 准备睡觉", @"🍜 觅食中", @"💼 忙碌中"], @selector(indexOfObject:), r1);
    if (r2 != 9223372036854775807) goto label_0x042cb4;
    goto label_0x042cc8;

label_0x042cb4: ;
    r3 = DYMsg(@[@"☕ 摸鱼中", @"🎧 听歌发呆", @"✨ 好心情", @"🌙 准备睡觉", @"🍜 觅食中", @"💼 忙碌中"], @selector(count));

label_0x042cc8: ;
    r4 = DYMsg(@[@"☕ 摸鱼中", @"🎧 听歌发呆", @"✨ 好心情", @"🌙 准备睡觉", @"🍜 觅食中", @"💼 忙碌中"], @selector(objectAtIndexedSubscript:), v2);
    r5 = DYMsg(self, @selector(setTodayMoodText:), r4);
    return r4;
}

// [0x042cf0..0x042d6c] // Keys: tkks.board.habitDates.v1
- (id)habitCheckedDateSet {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.board.habitDates.v1");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"tkks.board.habitDates.v1");
    if (!(r4 & 1)) goto label_0x042d50;
    r5 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r2);
    goto label_0x042d5c;

label_0x042d50: ;
    r6 = DYMsg(v0, @selector(set));
    return r6;

label_0x042d5c: ;
    return (id)DYVal();
}

// [0x042d6c..0x042de0]
- (BOOL)isHabitCheckedInToday {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(isoDateFormatter));
    r2 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r3 = DYMsg(r1, @selector(stringFromDate:), r2);
    r4 = DYMsg(self, @selector(habitCheckedDateSet));
    r5 = DYMsg(r4, @selector(containsObject:), r3);
    return r5;
}

// [0x042de0..0x042f08] // Keys: tkks.board.habitDates.v1
- (BOOL)toggleHabitCheckInToday {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v1;
    r1 = DYMsg(self, @selector(isoDateFormatter));
    r2 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r3 = DYMsg(r1, @selector(stringFromDate:), r2);
    r4 = DYMsg(self, @selector(habitCheckedDateSet));
    r5 = DYMsg(r4, @selector(mutableCopy));
    r6 = DYMsg(r5, @selector(containsObject:), r3);
    if (!r6) goto label_0x042e68;
    r7 = DYMsg(r5, @selector(removeObject:), r3);
    goto label_0x042e6c;
    r8 = DYMsg(r5, @selector(addObject:), r3);

label_0x042e6c: ;
    r9 = DYMsg(r5, @selector(allObjects));
    r10 = DYMsg(r9, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r11 = DYMsg(r10, @selector(count));
    if (r11 < 61) goto label_0x042ec8;
    r12 = DYMsg(r10, @selector(count));
    r13 = DYMsg(r10, @selector(subarrayWithRange:), (r12 - 0x3c));

label_0x042ec8: ;
    r14 = DYMsg(self, @selector(defaults));
    r15 = DYMsg(r14, @selector(setObject:forKey:), r13, @"tkks.board.habitDates.v1");
    r16 = DYMsg(self, @selector(notifyChange));
    return r3;

label_0x042e68: ;
    return (BOOL)DYVal();
}

// [0x042f08..0x043034]
- (id)habitLast14DaysStates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(habitCheckedDateSet));
    r2 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r3 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r4 = DYMsg(r2, @selector(startOfDayForDate:), r3);
    r5 = DYMsg(self, @selector(isoDateFormatter));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 14);
    if (!-14) goto label_0x043018;

label_0x042f9c: ;
    r7 = DYMsg(r2, @selector(dateByAddingUnit:value:toDate:options:), 16, (-14 + 1), r4, 0);
    if (!r7) goto label_0x042fd8;
    r8 = DYMsg(r5, @selector(stringFromDate:), r7);
    goto label_0x042fe0;

label_0x042fd8: ;

label_0x042fe0: ;
    r9 = DYMsg(r1, @selector(containsObject:), @"");
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r9);
    r11 = DYMsg(r6, @selector(addObject:), r10);
    if ((-14 + 1)) goto label_0x042f9c;
    return r6;

label_0x043018: ;
    return (id)DYVal();
}

// [0x043034..0x043148]
- (NSInteger)habitCurrentStreak {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v8;
    r1 = DYMsg(self, @selector(habitCheckedDateSet));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x043134;
    r3 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r3, @selector(startOfDayForDate:), r4);
    r6 = DYMsg(self, @selector(isoDateFormatter));
    r7 = DYMsg(r6, @selector(stringFromDate:), r5);
    r8 = DYMsg(r1, @selector(containsObject:), r7);

label_0x0430cc: ;
    if (v8 == 60) goto label_0x043124;
    r9 = DYMsg(r3, @selector(dateByAddingUnit:value:toDate:options:), 16, (r8 - 1), r5, 0);
    if (!r9) goto label_0x043124;
    r10 = DYMsg(r6, @selector(stringFromDate:), r9);
    r11 = DYMsg(r1, @selector(containsObject:), r10);
    if ((r11 & 1)) goto label_0x0430cc;
    goto label_0x043138;

label_0x043134: ;
    return 0;

label_0x043124: ;
label_0x043138: ;
    return (NSInteger)DYVal();
}

// [0x043148..0x043194]
- (id)isoDateFormatter {
    DYVal r1;
    if (g_data_0x88cf20 != -1) goto label_0x04317c;

label_0x043164: ;
    return g_data_0x88cf18;

label_0x04317c: ;
    r1 = DYCallSDK(dispatch_once, 0x88cf20, __global_block_0x0483ac);
    goto label_0x043164;
    return (id)DYVal();
}

// [0x043194..0x043280]
- (NSInteger)daysSinceCoupleStart {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(isoDateFormatter));
    r2 = DYMsg(self, @selector(coupleStartDate));
    r3 = DYMsg(r1, @selector(dateFromString:), r2);
    if (!r3) goto label_0x04326c;
    r4 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r5 = DYMsg(r4, @selector(startOfDayForDate:), r3);
    r6 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r7 = DYMsg(r4, @selector(startOfDayForDate:), r6);
    r8 = DYMsg(r4, @selector(components:fromDate:toDate:options:), 16, r5, r7, 0);
    r9 = DYMsg(r8, @selector(day));
    goto label_0x043270;

label_0x04326c: ;
    return 0;

label_0x043270: ;
    return (NSInteger)DYVal();
}

// [0x043280..0x04336c]
- (NSInteger)daysUntilCountdownTarget {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(isoDateFormatter));
    r2 = DYMsg(self, @selector(countdownTargetDate));
    r3 = DYMsg(r1, @selector(dateFromString:), r2);
    if (!r3) goto label_0x043358;
    r4 = DYMsg(objc_getClass("NSCalendar"), @selector(currentCalendar));
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = DYMsg(r4, @selector(startOfDayForDate:), r5);
    r7 = DYMsg(r4, @selector(startOfDayForDate:), r3);
    r8 = DYMsg(r4, @selector(components:fromDate:toDate:options:), 16, r6, r7, 0);
    r9 = DYMsg(r8, @selector(day));
    goto label_0x04335c;

label_0x043358: ;
    return 0;

label_0x04335c: ;
    return (NSInteger)DYVal();
}

// [0x04336c..0x0433b8]
- (BOOL)isSectionExpanded:(NSInteger)isSectionExpanded {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(self, @selector(sectionKey:), isSectionExpanded);
    r3 = DYMsg(r1, @selector(boolForKey:), r2);
    return r3;
}

// [0x0433b8..0x043408]
- (void)setSection:(NSInteger)section expanded:(BOOL)expanded {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(self, @selector(sectionKey:), section);
    r3 = DYMsg(r1, @selector(setBool:forKey:), expanded, r2);
    return;
}

// [0x043408..0x043454]
- (id)wallpaperPathForSlot:(NSInteger)wallpaperPathForSlot {
    DYVal r1, r2;
    if (wallpaperPathForSlot > 8) goto label_0x043448;
    r1 = DYMsg(self, @selector(storageDir));
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), DYVal(0x739fe8)[wallpaperPathForSlot]);

label_0x043448: ;
    return r2;
}

// [0x043454..0x0434a4]
- (BOOL)hasCustomWallpaperForSlot:(NSInteger)hasCustomWallpaperForSlot {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(self, @selector(wallpaperPathForSlot:), hasCustomWallpaperForSlot);
    r3 = DYMsg(r1, @selector(fileExistsAtPath:), r2);
    return r3;
}

// [0x0434a4..0x0435e4]
- (id)wallpaperImageForSlot:(NSInteger)wallpaperImageForSlot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(wallpaperCache));
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), wallpaperImageForSlot);
    r3 = DYMsg(r1, @selector(objectForKey:), r2);
    if (!r3) goto label_0x043510;
    goto label_0x0435d4;
    r4 = DYMsg(self, @selector(wallpaperPathForSlot:), wallpaperImageForSlot);
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(r5, @selector(fileExistsAtPath:), r4);
    if (!r6) goto label_0x0435c0;
    r7 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r4);
    if (!r7) goto label_0x0435c8;
    r8 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), r7);
    if (!r8) goto label_0x0435cc;
    r9 = DYMsg(self, @selector(wallpaperCache));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), wallpaperImageForSlot);
    r11 = DYMsg(r9, @selector(setObject:forKey:), r8, r10);
    goto label_0x0435cc;

label_0x0435c0: ;
    goto label_0x0435d0;

label_0x0435c8: ;
    return 0;

label_0x043510: ;
label_0x0435cc: ;
label_0x0435d0: ;
label_0x0435d4: ;
    return (id)DYVal();
}

// [0x0435e4..0x043710]
- (BOOL)saveWallpaperImage:(id)saveWallpaperImage forSlot:(NSInteger)forSlot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(wallpaperPathForSlot:), forSlot);
    if (!saveWallpaperImage) goto label_0x043674;
    r2 = DYCallSDK(UIImageJPEGRepresentation, saveWallpaperImage, forSlot, forSlot);
    r3 = DYMsg(r2, @selector(writeToFile:atomically:), r1, 1);
    if (!r3) goto label_0x0436f4;
    r4 = DYMsg(self, @selector(wallpaperCache));
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), forSlot);
    r6 = DYMsg(r4, @selector(setObject:forKey:), saveWallpaperImage, r5);
    goto label_0x0436cc;
    r7 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r8 = DYMsg(r7, @selector(fileExistsAtPath:), r1);
    if (!r8) goto label_0x04369c;
    r9 = DYMsg(r7, @selector(removeItemAtPath:error:), r1, 0);
    if (!r9) goto label_0x0436f4;

label_0x04369c: ;
    r10 = DYMsg(self, @selector(wallpaperCache));
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r5);
    r12 = DYMsg(r10, @selector(removeObjectForKey:), r11);
    r13 = DYMsg(self, @selector(wallpaperRevision));
    r14 = DYMsg(self, @selector(setWallpaperRevision:), (r13 + 1));
    r15 = DYMsg(self, @selector(notifyChange));
    goto label_0x0436fc;
    return 0;

label_0x043674: ;
label_0x0436cc: ;
label_0x0436f4: ;
label_0x0436fc: ;
    return (BOOL)DYVal();
}

// [0x043710..0x043868]
- (id)effectiveWallpaperForScope:(NSInteger)effectiveWallpaperForScope dark:(BOOL)dark isFallbackFromOtherTheme:(BOOL *)isFallbackFromOtherTheme {
    DYVal r1, r2, r3, r4, r5, r8, r9, r10, r11, r12, tmp6, tmp7;
    DYVal v0, v2, v21;
    if (!isFallbackFromOtherTheme) goto label_0x04373c;
    *isFallbackFromOtherTheme = 0;

label_0x04373c: ;
    if (effectiveWallpaperForScope != 3) goto label_0x0437b8;
    r1 = DYMsg(self, @selector(wallpaperImageForSlot:), ((dark == 0) ? 6 : (6 + 1)));
    if (r1) goto label_0x043860;
    r2 = DYMsg(self, @selector(useSeparatePageWallpapers));
    if (!r2) goto label_0x04379c;
    r3 = DYMsg(self, @selector(wallpaperImageForSlot:), ((dark == 0) ? 2 : (2 + 1)));
    if (r3) goto label_0x043860;
    r4 = DYMsg(self, @selector(wallpaperImageForSlot:), dark);
    if (r4) goto label_0x043860;
    goto label_0x04381c;

label_0x0437b8: ;
    r5 = DYMsg(self, @selector(useSeparatePageWallpapers));
    if (!((dark != 0) ? 6 : (6 + 1))) goto label_0x043830;
    if (!(r5 & 1)) goto label_0x043830;
    tmp6 = ((((dark != 0) ? 6 : (6 + 1)) == 1) ? ((dark == 0) ? 2 : (2 + 1)) : ((dark == 0) ? 4 : (4 + 1)));
    tmp7 = ((((dark != 0) ? 6 : (6 + 1)) == 1) ? ((dark != 0) ? 2 : (2 + 1)) : ((dark != 0) ? 4 : (4 + 1)));
    r8 = DYMsg(self, @selector(wallpaperImageForSlot:), tmp6);
    if (r8) goto label_0x043860;
    r9 = DYMsg(self, @selector(wallpaperImageForSlot:), dark);
    if (r9) goto label_0x043860;

label_0x04381c: ;
    r10 = DYMsg(v0, @selector(wallpaperImageForSlot:), v2);
    if (!r10) goto label_0x043844;
    goto label_0x043858;
    r11 = DYMsg(self, @selector(wallpaperImageForSlot:), dark);
    if (r11) goto label_0x043860;
    r12 = DYMsg(self, @selector(wallpaperImageForSlot:), v21);
    if (!r12) goto label_0x043860;

label_0x043858: ;
    if (!isFallbackFromOtherTheme) goto label_0x043860;
    *isFallbackFromOtherTheme = 1;

label_0x043860: ;
    return v0;

label_0x04379c: ;
label_0x043830: ;
label_0x043844: ;
    return (id)DYVal();
}

// [0x043868..0x043870]
- (id)customWallpaperImage {
    return DYMsg(self, @selector(wallpaperImageForSlot:), 0);
}

// [0x043870..0x043878]
- (void)saveCustomWallpaperImage:(id)saveCustomWallpaperImage {
    DYMsg(self, @selector(saveWallpaperImage:forSlot:), saveCustomWallpaperImage, 0);
    return;
}

// [0x043878..0x043974]
- (id)namedImagePathForKey:(id)namedImagePathForKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(alphanumericCharacterSet));
    r2 = DYMsg(r1, @selector(invertedSet));
    r3 = DYMsg(namedImagePathForKey, @selector(componentsSeparatedByCharactersInSet:), r2);
    r4 = DYMsg(r3, @selector(componentsJoinedByString:), @"_");
    r5 = DYMsg(namedImagePathForKey, @selector(hasPrefix:), @"home_rail_");
    r6 = DYMsg(self, @selector(storageDir));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"named_%@.%@");
    r8 = DYMsg(r6, @selector(stringByAppendingPathComponent:), r7);
    return r8;
}

// [0x043974..0x043a30]
- (id)namedImageForKey:(id)namedImageForKey {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(namedImageForKey, @selector(length));
    if (!r1) goto label_0x0439c8;
    r2 = DYMsg(self, @selector(namedImageCache));
    r3 = DYMsg(r2, @selector(objectForKey:), namedImageForKey);
    if (!r3) goto label_0x0439d0;
    goto label_0x043a1c;

label_0x0439c8: ;
    goto label_0x043a20;

label_0x0439d0: ;
    r4 = DYMsg(self, @selector(namedImagePathForKey:), namedImageForKey);
    r5 = DYMsg(objc_getClass("UIImage"), @selector(imageWithContentsOfFile:), r4);
    if (!r5) goto label_0x043a1c;
    r6 = DYMsg(self, @selector(namedImageCache));
    r7 = DYMsg(r6, @selector(setObject:forKey:), r5, namedImageForKey);
    return r5;

label_0x043a1c: ;
label_0x043a20: ;
    return (id)DYVal();
}

// [0x043a30..0x043c5c]
- (BOOL)saveNamedImage:(id)saveNamedImage forKey:(id)forKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(forKey, @selector(length));
    if (!r1) goto label_0x043b74;
    r2 = DYMsg(self, @selector(namedImagePathForKey:), forKey);
    if (!saveNamedImage) goto label_0x043b7c;
    r3 = DYMsg(forKey, @selector(hasPrefix:), @"home_rail_");
    if (!r3) goto label_0x043bc4;
    r4 = DYMsg(saveNamedImage, @selector(size));
    r5 = DYMsg(saveNamedImage, @selector(size));
    if (saveNamedImage <= 0.0) goto label_0x043c30;
    r6 = DYMsg(saveNamedImage, @selector(size));
    r7 = DYMsg(saveNamedImage, @selector(size));
    r8 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r9 = DYMsg(r8, @selector(setScale:), @"home_rail_");
    r10 = DYMsg(r8, @selector(setOpaque:), 0);
    r11 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r8, forKey);
    r12 = DYMsg(r11, @selector(imageWithActions:), &local_0x8);
    r13 = DYCallSDK(UIImagePNGRepresentation, r12, v30, &local_0x8, forKey);
    goto label_0x043be0;

label_0x043b74: ;
    goto label_0x043c38;
    r14 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r15 = DYMsg(r14, @selector(fileExistsAtPath:), r2);
    if (!r15) goto label_0x043ba4;
    r16 = DYMsg(r14, @selector(removeItemAtPath:error:), r2, 0);
    if (!r16) goto label_0x043c28;

label_0x043ba4: ;
    r17 = DYMsg(0, @selector(namedImageCache));
    r18 = DYMsg(r17, @selector(removeObjectForKey:), forKey);
    goto label_0x043c0c;

label_0x043bc4: ;
    r19 = DYCallSDK(UIImageJPEGRepresentation, 0);
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x043c20;
    r21 = DYMsg(r19, @selector(writeToFile:atomically:), r2, 1);
    if (!(r21 & 1)) goto label_0x043c20;
    r22 = DYMsg(0, @selector(namedImageCache));
    r23 = DYMsg(r22, @selector(setObject:forKey:), 0, forKey);
    r24 = DYMsg(0, @selector(notifyChange));
    goto label_0x043c34;
    goto label_0x043c30;

label_0x043c30: ;
    return 0;

label_0x043b7c: ;
label_0x043be0: ;
label_0x043c0c: ;
label_0x043c20: ;
label_0x043c28: ;
label_0x043c34: ;
label_0x043c38: ;
    return (BOOL)DYVal();
}

// [0x043c5c..0x043c9c]
- (id)messageDressIconPath {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(storageDir));
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), @"img_msg_dress_icon.png");
    return r2;
}

// [0x043c9c..0x043d4c]
- (id)messageDressIconImage {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(namedImageCache));
    r2 = DYMsg(r1, @selector(objectForKey:), @"__msg_dress_icon_png__");
    if (!r2) goto label_0x043ce8;
    goto label_0x043d3c;

label_0x043ce8: ;
    r3 = DYMsg(self, @selector(messageDressIconPath));
    r4 = DYMsg(objc_getClass("UIImage"), @selector(imageWithContentsOfFile:), r3);
    if (!r4) goto label_0x043d3c;
    r5 = DYMsg(self, @selector(namedImageCache));
    r6 = DYMsg(r5, @selector(setObject:forKey:), r4, @"__msg_dress_icon_png__");
    return r4;

label_0x043d3c: ;
    return (id)DYVal();
}

// [0x043d4c..0x043eb4]
- (void)saveMessageDressIconImage:(id)saveMessageDressIconImage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x8;
    DYVal v3;
    double d10 = 0.0;
    r1 = DYMsg(self, @selector(messageDressIconPath));
    if (!saveMessageDressIconImage) goto label_0x043e60;
    r2 = DYMsg(saveMessageDressIconImage, @selector(size));
    if (d10 <= 192) goto label_0x043e0c;
    r3 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r4 = DYMsg(r3, @selector(setScale:), saveMessageDressIconImage);
    r5 = DYMsg(r3, @selector(setOpaque:), 0);
    r6 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r3, v3);
    r7 = DYMsg(r6, @selector(imageWithActions:), &local_0x8);

label_0x043e0c: ;
    r8 = DYCallSDK(UIImagePNGRepresentation, r7);
    if (!r8) goto label_0x043e50;
    r9 = DYMsg(r8, @selector(writeToFile:atomically:), r1, 1);
    r10 = DYMsg(self, @selector(namedImageCache));
    r11 = DYMsg(r10, @selector(setObject:forKey:), r7, @"__msg_dress_icon_png__");
    r12 = DYMsg(self, @selector(notifyChange));
    goto label_0x043ea4;

label_0x043e60: ;
    r13 = DYMsg(self, @selector(namedImageCache));
    r14 = DYMsg(r13, @selector(removeObjectForKey:), @"__msg_dress_icon_png__");
    r15 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r16 = DYMsg(r15, @selector(removeItemAtPath:error:), r1, 0);
    r17 = DYMsg(self, @selector(notifyChange));
    return;

label_0x043e50: ;
label_0x043ea4: ;
    return;
}

// [0x043eb4..0x043ef4]
- (id)messageInteractIconPath {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(storageDir));
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), @"img_msg_interact_icon.png");
    return r2;
}

// [0x043ef4..0x043fa4]
- (id)messageInteractIconImage {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(namedImageCache));
    r2 = DYMsg(r1, @selector(objectForKey:), @"__msg_interact_icon_png__");
    if (!r2) goto label_0x043f40;
    goto label_0x043f94;

label_0x043f40: ;
    r3 = DYMsg(self, @selector(messageInteractIconPath));
    r4 = DYMsg(objc_getClass("UIImage"), @selector(imageWithContentsOfFile:), r3);
    if (!r4) goto label_0x043f94;
    r5 = DYMsg(self, @selector(namedImageCache));
    r6 = DYMsg(r5, @selector(setObject:forKey:), r4, @"__msg_interact_icon_png__");
    return r4;

label_0x043f94: ;
    return (id)DYVal();
}

// [0x043fa4..0x04410c]
- (void)saveMessageInteractIconImage:(id)saveMessageInteractIconImage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x8;
    DYVal v3;
    double d10 = 0.0;
    r1 = DYMsg(self, @selector(messageInteractIconPath));
    if (!saveMessageInteractIconImage) goto label_0x0440b8;
    r2 = DYMsg(saveMessageInteractIconImage, @selector(size));
    if (d10 <= 192) goto label_0x044064;
    r3 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r4 = DYMsg(r3, @selector(setScale:), saveMessageInteractIconImage);
    r5 = DYMsg(r3, @selector(setOpaque:), 0);
    r6 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r3, v3);
    r7 = DYMsg(r6, @selector(imageWithActions:), &local_0x8);

label_0x044064: ;
    r8 = DYCallSDK(UIImagePNGRepresentation, r7);
    if (!r8) goto label_0x0440a8;
    r9 = DYMsg(r8, @selector(writeToFile:atomically:), r1, 1);
    r10 = DYMsg(self, @selector(namedImageCache));
    r11 = DYMsg(r10, @selector(setObject:forKey:), r7, @"__msg_interact_icon_png__");
    r12 = DYMsg(self, @selector(notifyChange));
    goto label_0x0440fc;

label_0x0440b8: ;
    r13 = DYMsg(self, @selector(namedImageCache));
    r14 = DYMsg(r13, @selector(removeObjectForKey:), @"__msg_interact_icon_png__");
    r15 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r16 = DYMsg(r15, @selector(removeItemAtPath:error:), r1, 0);
    r17 = DYMsg(self, @selector(notifyChange));
    return;

label_0x0440a8: ;
label_0x0440fc: ;
    return;
}

// [0x04410c..0x0441f8]
- (id)piecesDirForScope:(id)piecesDirForScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, piecesDirForScope, r1, piecesDirForScope);
    if (!(r2 & 1)) goto label_0x044160;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(piecesDirForScope, @selector(stringByTrimmingCharactersInSet:), r3);
    goto label_0x044168;

label_0x044160: ;
    r5 = DYMsg(@"", @selector(length));
    if (!r5) goto label_0x0441a0;
    r6 = DYMsg(@"", @selector(isEqualToString:), @"pieces");
    if ((r6 & 1)) goto label_0x0441a0;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"pieces_%@");

label_0x0441a0: ;
    r8 = DYMsg(self, @selector(storageDir));
    r9 = DYMsg(r8, @selector(stringByAppendingPathComponent:), r7);
    r10 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r11 = DYMsg(r10, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r9, 1, 0, 0);
    return r9;

label_0x044168: ;
    return (id)DYVal();
}

// [0x0441f8..0x044200]
- (id)piecesDir {
    return DYMsg(self, @selector(piecesDirForScope:), 0);
}

// [0x044200..0x04433c]
- (id)sortedPiecesFileNamesForScope:(id)sortedPiecesFileNamesForScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(self, @selector(piecesDirForScope:), sortedPiecesFileNamesForScope);
    r3 = DYMsg(r1, @selector(contentsOfDirectoryAtPath:error:), r2, 0);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r5) goto label_0x0442fc;

label_0x044280: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x044290;
    r6 = DYCallSDK(objc_enumerationMutation, r3);

label_0x044290: ;
    r7 = DYMsg(v8[0], @selector(lowercaseString));
    r8 = DYMsg(r7, @selector(hasSuffix:), @".jpg");
    if (!r8) goto label_0x0442b8;
    goto label_0x0442e4;

label_0x0442b8: ;
    r9 = DYMsg(v8[0], @selector(lowercaseString));
    r10 = DYMsg(r9, @selector(hasSuffix:), @".png");
    if (!r10) goto label_0x0442e8;
    r11 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r5) goto label_0x044284;
    r12 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r12) goto label_0x044280;
    r13 = DYMsg(r4, @selector(sortedArrayUsingSelector:), @selector(compare:));
    if (stack_chk_guard != @selector(cardActionDisabled)) goto label_0x044338;
    return r13;

label_0x044338: ;

label_0x044284: ;
label_0x0442e4: ;
label_0x0442e8: ;
label_0x0442fc: ;
    return (id)DYVal();
}

// [0x04433c..0x044344]
- (id)sortedPiecesFileNames {
    return DYMsg(self, @selector(sortedPiecesFileNamesForScope:), 0);
}

// [0x044344..0x044434]
- (id)piecesImagesForScope:(id)piecesImagesForScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(piecesDirForScope:), piecesImagesForScope);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(self, @selector(sortedPiecesFileNamesForScope:), piecesImagesForScope);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x044408;

label_0x0443ac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0443bc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(r1, @selector(stringByAppendingPathComponent:), (*DYVal(v8))[0]);
    r7 = DYMsg(objc_getClass("UIImage"), @selector(imageWithContentsOfFile:), r6);
    if (!r7) goto label_0x0443f0;
    r8 = DYMsg(r2, @selector(addObject:), r7);
    if ((0 + 1) < r4) goto label_0x0443b0;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x0443ac;
    r10 = DYMsg(r2, @selector(copy));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x044430;
    return r10;

label_0x044430: ;

label_0x0443b0: ;
label_0x0443bc: ;
label_0x0443f0: ;
label_0x044408: ;
    return (id)DYVal();
}

// [0x044434..0x04443c]
- (id)piecesImages {
    return DYMsg(self, @selector(piecesImagesForScope:), 0);
}

// [0x04443c..0x044528]
- (void)addPiecesImage:(id)addPiecesImage forScope:(id)forScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if (!addPiecesImage) goto label_0x044524;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
    r3 = DYCallSDK(arc4random_uniform, 0x270f, v30, addPiecesImage, forScope);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"piece_%lld_%u.jpg");
    r5 = DYMsg(self, @selector(piecesDirForScope:), forScope);
    r6 = DYMsg(r5, @selector(stringByAppendingPathComponent:), r4);
    r7 = DYCallSDK(UIImageJPEGRepresentation, addPiecesImage, v30, r4, forScope);
    r8 = DYMsg(r7, @selector(writeToFile:atomically:), r6, 1);
    r9 = DYMsg(self, @selector(notifyChange));
    return;

label_0x044524: ;
    return;
}

// [0x044528..0x044530]
- (void)addPiecesImage:(id)addPiecesImage {
    DYMsg(self, @selector(addPiecesImage:forScope:), addPiecesImage, 0);
    return;
}

// [0x044530..0x0445dc]
- (void)removePiecesImageAtIndex:(NSUInteger)removePiecesImageAtIndex forScope:(id)forScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(sortedPiecesFileNamesForScope:), forScope);
    r2 = DYMsg(r1, @selector(count));
    if (removePiecesImageAtIndex >= r2) goto label_0x0445cc;
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(self, @selector(piecesDirForScope:), forScope);
    r5 = DYMsg(r1, @selector(objectAtIndexedSubscript:), removePiecesImageAtIndex);
    r6 = DYMsg(r4, @selector(stringByAppendingPathComponent:), r5);
    r7 = DYMsg(r3, @selector(removeItemAtPath:error:), r6, 0);
    r8 = DYMsg(self, @selector(notifyChange));
    return;

label_0x0445cc: ;
    return;
}

// [0x0445dc..0x0445e4]
- (void)removePiecesImageAtIndex:(NSUInteger)removePiecesImageAtIndex {
    DYMsg(self, @selector(removePiecesImageAtIndex:forScope:), removePiecesImageAtIndex, 0);
    return;
}

// [0x0445e4..0x0446b8]
- (void)clearPiecesImagesForScope:(id)clearPiecesImagesForScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(piecesDirForScope:), clearPiecesImagesForScope);
    r2 = DYMsg(self, @selector(sortedPiecesFileNamesForScope:), clearPiecesImagesForScope);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x044694;

label_0x044638: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x044648;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(r1, @selector(stringByAppendingPathComponent:), (*DYVal(v8))[0]);
    r7 = DYMsg(r5, @selector(removeItemAtPath:error:), r6, 0);
    if ((0 + 1) < r3) goto label_0x04463c;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r8) goto label_0x044638;
    r9 = DYMsg(self, @selector(notifyChange));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0446b4;
    return;

label_0x0446b4: ;

label_0x04463c: ;
label_0x044648: ;
label_0x044694: ;
    return;
}

// [0x0446b8..0x0446c0]
- (void)clearPiecesImages {
    DYMsg(self, @selector(clearPiecesImagesForScope:), 0);
    return;
}

// [0x0446c0..0x044728]
- (id)piecesSlotFilePath:(NSUInteger)piecesSlotFilePath {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(piecesDir));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"piece_slot_%02lu.jpg");
    r3 = DYMsg(r1, @selector(stringByAppendingPathComponent:), r2);
    return r3;
}

// [0x044728..0x044788]
- (BOOL)hasPiecesImageAtSlot:(NSUInteger)hasPiecesImageAtSlot {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    if ((hasPiecesImageAtSlot - 11) >= -10) goto label_0x044738;
    return 0;

label_0x044738: ;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(v0, @selector(piecesSlotFilePath:), v2);
    r3 = DYMsg(r1, @selector(fileExistsAtPath:), r2);
    return r3;
}

// [0x044788..0x044790]
- (void)setPiecesImage:(id)piecesImage atSlot:(NSUInteger)atSlot {
    DYMsg(self, @selector(setPiecesImage:atSlot:completion:), piecesImage, atSlot, 0);
    return;
}

// [0x044790..0x044880]
- (void)setPiecesImage:(id)piecesImage atSlot:(NSUInteger)atSlot completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v30;
    if ((atSlot - 11) > -11) goto label_0x0447cc;
    if (!completion) goto label_0x044870;
    (completion[0x10])(completion, v30, piecesImage, atSlot);
    return;
    goto label_0x044870;
    r1 = DYMsg(self, @selector(piecesSlotFilePath:), atSlot);
    if (!piecesImage) goto label_0x044844;
    r2 = DYCallSDK(dispatch_get_global_queue, 0, 0, atSlot, atSlot);
    r3 = DYCallSDK(dispatch_async, r2, &local_0x0, atSlot, atSlot);
    goto label_0x04486c;
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(r4, @selector(removeItemAtPath:error:), r1, 0);
    r6 = DYMsg(self, @selector(notifyChange));
    if (!completion) goto label_0x04486c;
    (completion[0x10])(completion, &local_0x0, r1, 0);
    return;
    return;

label_0x0447cc: ;
label_0x044844: ;
label_0x04486c: ;
label_0x044870: ;
    return;
}

// [0x044880..0x044e90]
- (id)exportShareCode {
    DYVal r1, r2, r3, r4, r5, r7, r8, r10, r11, r13, r14, r15, r16, r17, r19, r20;
    DYVal r22, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r35, r36, r37, r38, r39;
    DYVal r40, r41, r42, r43, r44, r46, r48, r49, r50, r52, r53, r54, r55, r56, r57, r58;
    DYVal r59, r60, r61, r62, r63, r64, r65, r66, r67, r68, r69, r70, tmp6, tmp9, tmp12, tmp18;
    DYVal tmp21, tmp23, tmp34, tmp45, tmp47, tmp51;
    DYVal local_0x30, local_0x38, local_0x40, local_0x48, local_0x50, local_0x58, local_0x70, local_0x7e;
    DYVal stack_chk_guard, v8, w8, w9;
    r1 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithCapacity:), 52);
    r2 = DYMsg(self, @selector(customTextColor));
    r3 = DYMsg(self, @selector(enabled));
    r4 = DYMsg(self, @selector(inAppBannerGlassEnabled));
    r5 = DYMsg(self, @selector(profileGlassEnabled));
    tmp6 = ((r5 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : ((r4 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : r3));
    r7 = DYMsg(self, @selector(profilePurifyEnabled));
    r8 = DYMsg(self, @selector(profileStatsGlowEnabled));
    tmp9 = ((r8 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : ((r7 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp6));
    r10 = DYMsg(self, @selector(sparklesEnabled));
    r11 = DYMsg(self, @selector(floatingTabBarEnabled));
    tmp12 = ((r11 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : ((r10 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp9));
    r13 = DYMsg(self, @selector(useSeparatePageWallpapers));
    r14 = DYMsg(self, @selector(bentoUnreadAccentColor));
    r15 = DYMsg(self, @selector(showDailySkylightCard));
    r16 = DYMsg(self, @selector(showBoardPiecesCard));
    r17 = DYMsg(self, @selector(showBubbleWall));
    tmp18 = ((r17 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : ((r16 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : r15));
    r19 = DYMsg(self, @selector(bubbleWallGravityEnabled));
    r20 = DYMsg(self, @selector(showCoupleCard));
    tmp21 = ((r20 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : ((r19 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : tmp18));
    r22 = DYMsg(self, @selector(showCountdownBar));
    tmp23 = ((r14 == 0) ? ((r22 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : tmp21) : w9);
    r24 = DYMsg(self, @selector(appearanceMode));
    r25 = DYMsg(self, @selector(liquidGlassMode));
    r26 = DYMsg(self, @selector(profileMode));
    r27 = DYMsg(self, @selector(profileBackgroundMode));
    r28 = DYMsg(self, @selector(headerMode));
    r29 = DYMsg(self, @selector(userDetailStyle));
    r30 = DYMsg(self, @selector(boardCardStyle));
    r31 = DYMsg(self, @selector(profileMode));
    r32 = DYMsg(self, @selector(backgroundBlurIntensity));
    r33 = DYMsg(self, @selector(profileStatsGlowSpeed));
    tmp34 = ((((0x4049000000000000 > 15) ? DYVal(0x4049000000000000 ) : DYVal(15)) < 0x96) ? ((0x4049000000000000 > 15) ? DYVal(0x4049000000000000 ) : DYVal(15)) : 150);
    r35 = DYMsg(self, @selector(visibleProfileComponents));
    r36 = DYMsg(self, @selector(hiddenProfileElements));
    r37 = DYMsg(self, @selector(hiddenMessageElements));
    r38 = DYMsg(objc_getClass("TKKSConfig"), @selector(configurableProfileTabTitles));
    r39 = DYMsg(self, @selector(hiddenProfileTabTitles));
    r40 = DYMsg(r38, @selector(count));
    if (0 >= r40) goto label_0x044b08;
    r41 = DYMsg(r38, @selector(objectAtIndexedSubscript:), 0);
    r42 = DYMsg(r39, @selector(containsObject:), r41);
    goto label_0x044ac4;

label_0x044b08: ;
    if (!r14) goto label_0x044b90;
    r43 = DYMsg(r14, @selector(getRed:green:blue:alpha:), &local_0x58, &local_0x70, &local_0x50, &local_0x48);
    if ((r43 & 1)) goto label_0x044b5c;
    r44 = DYMsg(r14, @selector(getWhite:alpha:), &local_0x40, &local_0x48);
    if (!r44) goto label_0x044b5c;

label_0x044b5c: ;
    tmp45 = ((((((w8 < 0xff) ? DYVal(w8 ) : DYVal(255)) < 0xff) ? ((w8 < 0xff) ? DYVal(w8 ) : DYVal(255)) : 255) < 0xff) ? ((((w8 < 0xff) ? DYVal(w8 ) : DYVal(255)) < 0xff) ? ((w8 < 0xff) ? DYVal(w8 ) : DYVal(255)) : 255) : 255);

label_0x044b90: ;
    r46 = DYMsg(self, @selector(globalFontScale));
    tmp47 = ((((0x4059000000000000 > 0x55) ? DYVal(0x4059000000000000 ) : DYVal(85)) < 0x7d) ? ((0x4059000000000000 > 0x55) ? DYVal(0x4059000000000000 ) : DYVal(85)) : 125);

label_0x044be0: ;
    if (0 == 8) goto label_0x044cd8;
    r48 = DYMsg(self, @selector(explicitTextColorForZone:), 0);
    if (!r48) goto label_0x044c90;
    r49 = DYMsg(r48, @selector(getRed:green:blue:alpha:), &local_0x50, &local_0x48, &local_0x40, &local_0x38);
    if ((r49 & 1)) goto label_0x044c50;
    r50 = DYMsg(r48, @selector(getWhite:alpha:), &local_0x30, &local_0x38);
    if (!r50) goto label_0x044c50;

label_0x044c50: ;
    tmp51 = ((((((w8 < 0xff) ? DYVal(w8 ) : DYVal(255)) < 0xff) ? ((w8 < 0xff) ? DYVal(w8 ) : DYVal(255)) : 255) < 0xff) ? ((((w8 < 0xff) ? DYVal(w8 ) : DYVal(255)) < 0xff) ? ((w8 < 0xff) ? DYVal(w8 ) : DYVal(255)) : 255) : 255);
    *(&local_0x58 + 2) = tmp51;
    r52 = DYMsg(self, @selector(fontScaleForZone:), 0);
    (&local_0x70)[0] = ((((tmp51 > 0x50) ? DYVal(tmp51 ) : DYVal(80)) < 0x87) ? ((tmp51 > 0x50) ? DYVal(tmp51 ) : DYVal(80)) : 135);
    goto label_0x044be0;

label_0x044cd8: ;
    r53 = DYMsg(r1, @selector(appendBytes:length:), &local_0x7e, 18);

label_0x044d00: ;
    if (0 == 8) goto label_0x044d24;
    if (!(v8 & 1)) goto label_0x044d18;
    r54 = DYMsg(r1, @selector(appendBytes:length:), &local_0x58, 3);

label_0x044d18: ;
    goto label_0x044d00;

label_0x044d24: ;

label_0x044d30: ;
    if (0 == 8) goto label_0x044d54;
    if (!(v8 & 1)) goto label_0x044d4c;
    r55 = DYMsg(r1, @selector(appendBytes:length:), (&local_0x70 + 0), 1);

label_0x044d4c: ;
    goto label_0x044d30;

label_0x044d54: ;
    if (!r2) goto label_0x044db0;
    r56 = DYMsg(r2, @selector(getRed:green:blue:alpha:), &local_0x50, &local_0x48, &local_0x40, 0);
    r57 = DYMsg(r1, @selector(appendBytes:length:), &local_0x38, 3);
    r58 = DYMsg(r1, @selector(bytes));
    r59 = DYMsg(r1, @selector(length));
    r60 = hook_or_fn_0x0482a0(r58, r59, &local_0x38, 3);
    r61 = DYMsg(r1, @selector(appendBytes:length:), &local_0x50, 1);
    r62 = DYMsg(r1, @selector(base64EncodedStringWithOptions:), 0);
    r63 = DYMsg(r62, @selector(mutableCopy));
    r64 = DYMsg(r63, @selector(length));
    r65 = DYMsg(r63, @selector(replaceOccurrencesOfString:withString:options:range:), @"+", @"-", 0, 0);
    r66 = DYMsg(r63, @selector(length));
    r67 = DYMsg(r63, @selector(replaceOccurrencesOfString:withString:options:range:), @"/", @"_", 0, 0);
    r68 = DYMsg(r63, @selector(length));
    r69 = DYMsg(r63, @selector(replaceOccurrencesOfString:withString:options:range:), @"=", @"", 0, 0);
    r70 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"TukiKingskin1:%@");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x044e8c;
    return r70;

label_0x044e8c: ;

label_0x044ac4: ;
label_0x044c90: ;
label_0x044db0: ;
    return (id)DYVal();
}

// [0x044e90..0x044ee0]
- (id)exportShareMessage {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(exportShareCode));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"TukiKingskin 主题分享 %@ 复制整段打开抖音即可导入");
    return r2;
}

// [0x044ee0..0x0455c0]
- (id)previewShareCode:(id)previewShareCode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x70;
    DYVal stack_chk_guard, v11, v29, v8, w8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, previewShareCode, r1, previewShareCode);
    if (!(r2 & 1)) goto label_0x044fd4;
    r3 = DYMsg(previewShareCode, @selector(length));
    if (!r3) goto label_0x044fd4;
    r4 = DYMsg(previewShareCode, @selector(rangeOfString:options:), @"TukiKingskin1:", 1);
    if (r4 == 9223372036854775807) goto label_0x044fd4;
    r5 = DYMsg(previewShareCode, @selector(length));
    if ((r4 + r1) >= r5) goto label_0x044fd4;
    r6 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r7 = DYMsg(previewShareCode, @selector(length));
    if ((r4 + r1) >= r7) goto label_0x045178;
    r8 = DYMsg(previewShareCode, @selector(characterAtIndex:), (r4 + r1));
    if ((r8 - 0x30) < 10) goto label_0x044fc0;
    if (0x877fd5 > 52) goto label_0x045178;
    if (0x877fd5 == 52) goto label_0x045178;

label_0x044fc0: ;
    r9 = DYMsg(r6, @selector(appendFormat:), @"%C");
    goto label_0x044f74;

label_0x044fd4: ;
    r10 = DYMsg(0, @selector(length));
    if (!r10) goto label_0x045074;
    r11 = DYMsg(0, @selector(mutableCopy));
    r12 = DYMsg(r11, @selector(length));
    r13 = DYMsg(r11, @selector(replaceOccurrencesOfString:withString:options:range:), @"-", @"+", 0, 0);
    r14 = DYMsg(r11, @selector(length));
    r15 = DYMsg(r11, @selector(replaceOccurrencesOfString:withString:options:range:), @"_", @"/", 0, 0);
    r16 = DYMsg(r11, @selector(length));
    if (0x877fd5 == 52) goto label_0x045044;
    r17 = DYMsg(r11, @selector(appendString:), @"=");
    goto label_0x04502c;
    r18 = DYMsg(DYMsg(objc_getClass("NSData"), @selector(alloc)), @selector(initWithBase64EncodedString:options:), r11, 1);
    r19 = DYMsg(r18, @selector(length));
    if (r19 >= 16) goto label_0x045094;

label_0x045068: ;
    goto label_0x045078;

label_0x045074: ;
    if (stack_chk_guard != v8) goto label_0x0455bc;
    return 0;
    r20 = DYMsg(r18, @selector(bytes));
    if ((*DYVal(r20)) != 1) goto label_0x045124;
    r21 = DYMsg(r18, @selector(length));
    if (r21 != 16) goto label_0x045068;
    r22 = DYMsg(r18, @selector(length));
    r23 = hook_or_fn_0x0482a0(r20, (r22 - 1));
    r24 = DYMsg(r18, @selector(length));
    if (r23 != (r20 + r24)) goto label_0x045068;
    r25 = DYMsg(@[@"跟随系统", @"浅色", @"深色"], @selector(count));
    if (r25 <= 0x10000000040015) goto label_0x0451bc;
    r26 = DYMsg(@[@"跟随系统", @"浅色", @"深色"], @selector(objectAtIndexedSubscript:), 0x10000000040015);
    goto label_0x0451c8;

label_0x045124: ;
    if (w8 != 2) goto label_0x045068;
    r27 = DYMsg(r18, @selector(length));
    if (r27 < 19) goto label_0x045068;

label_0x045150: ;
    if (w8 == 8) goto label_0x045190;
    goto label_0x045150;
    r28 = DYMsg(r18, @selector(length));
    goto label_0x044fd8;
    r29 = DYMsg(r18, @selector(length));
    if (r29 != (((((*DYVal(r20)) == 3) ? 22 : 19) + (0 + v11)) + ((0 + v11) + ((0 + v11) << 1)))) goto label_0x045068;
    goto label_0x0450b8;

label_0x0451bc: ;

label_0x0451c8: ;
    r30 = DYMsg(@[@"清透液态", @"标准液态", @"经典磨砂"], @selector(count));
    if (r30 <= (0 + v11)) goto label_0x045200;
    r31 = DYMsg(@[@"清透液态", @"标准液态", @"经典磨砂"], @selector(objectAtIndexedSubscript:), (0 + v11));
    goto label_0x04520c;

label_0x045200: ;

label_0x04520c: ;
    r32 = DYMsg(@[@"Pieces卡片", @"3D星环", @"全能看板", @"隐藏顶栏", @"Bento拼图", @"3D封面流", @"明信片桌台", @"玻璃日历", @"NaiwaCard卡片墙"], @selector(count));
    if (r32 <= (0 + v11)) goto label_0x045244;
    r33 = DYMsg(@[@"Pieces卡片", @"3D星环", @"全能看板", @"隐藏顶栏", @"Bento拼图", @"3D封面流", @"明信片桌台", @"玻璃日历", @"NaiwaCard卡片墙"], @selector(objectAtIndexedSubscript:), (0 + v11));
    goto label_0x045250;

label_0x045244: ;

label_0x045250: ;
    r34 = DYMsg(@[@"画报极简", @"Bento名片"], @selector(count));
    if (r34 <= (0 + v11)) goto label_0x045288;
    r35 = DYMsg(@[@"画报极简", @"Bento名片"], @selector(objectAtIndexedSubscript:), (0 + v11));
    goto label_0x045294;

label_0x045288: ;

label_0x045294: ;
    r36 = DYMsg(@[@"关闭", @"星幕画报", @"玻璃档案卡", @"电影海报"], @selector(count));
    if (r36 <= (0 + v11)) goto label_0x0452c8;
    r37 = DYMsg(@[@"关闭", @"星幕画报", @"玻璃档案卡", @"电影海报"], @selector(objectAtIndexedSubscript:), (0 + v11));
    goto label_0x0452d0;

label_0x0452c8: ;

label_0x0452d0: ;
    if ((*DYVal(r20)) != 3) goto label_0x045310;
    r38 = DYMsg(r18, @selector(length));
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    goto label_0x045340;

label_0x045310: ;
    if ((*DYVal(r20)) != 1) goto label_0x045338;
    if (((r20[0x2] >> 6) & 1)) goto label_0x0454d0;
    goto label_0x04550c;
    r40 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x045368: ;
    if (w8 == 8) goto label_0x045390;
    goto label_0x045368;
    r41 = DYMsg(@"", @selector(length));
    if (!r41) goto label_0x0453b8;
    r42 = DYMsg(@"主题色 ", @selector(stringByAppendingString:), @"");
    r43 = DYMsg(r40, @selector(addObject:), r42);

label_0x0453b8: ;
    if (!(0 + v11)) goto label_0x0453e0;
    r44 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 处配色");
    r45 = DYMsg(r40, @selector(addObject:), r44);

label_0x0453e0: ;
    if (!(0 + v11)) goto label_0x045408;
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 处字号");
    r47 = DYMsg(r40, @selector(addObject:), r46);

label_0x045408: ;
    if (r20[0xf] == 0x64) goto label_0x045438;
    r48 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"全局字号 %u%%");
    r49 = DYMsg(r40, @selector(addObject:), r48);

label_0x045438: ;
    if (!((r20[0x2] >> 31) & 1)) goto label_0x045470;
    r50 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"未读色 #%02X%02X%02X");
    r51 = DYMsg(r40, @selector(addObject:), r50);
    r52 = DYMsg(r40, @selector(count));
    if (!r52) goto label_0x0454c0;
    r53 = DYMsg(r40, @selector(componentsJoinedByString:), @" · ");
    r54 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"配色与字号：%@");
    goto label_0x045508;

label_0x0454c0: ;
    goto label_0x045508;

label_0x0454d0: ;
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"文字颜色：#%02X%02X%02X");

label_0x04550c: ;
    r56 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"外观：%@ · %@ · 模糊 %u%%\n消息顶栏：%@\n我主页：%@ · 他人主页：%@\n%@");
    r57 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), &local_0x70, 4);
    goto label_0x04506c;

label_0x0455bc: ;

label_0x044f74: ;
label_0x044fd8: ;
label_0x04502c: ;
label_0x045044: ;
label_0x04506c: ;
label_0x045078: ;
label_0x045094: ;
label_0x0450b8: ;
label_0x045178: ;
label_0x045190: ;
label_0x045338: ;
label_0x045340: ;
label_0x045390: ;
label_0x045470: ;
label_0x045508: ;
    return (id)DYVal();
}

// [0x0455c0..0x045c54] // Keys: tkks.appearance.mode, tkks.bento.unreadAccentColorHex.v1, tkks.blurIntensity, tkks.board.bubbleGravity.v1
- (BOOL)importShareCode:(id)importShareCode errorMessage:(id *)errorMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal v1, v2, v3, v8, w9;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(previewShareCode:), importShareCode);
    if (!r1) goto label_0x045964;
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data");
    r3 = DYMsg(r2, @selector(bytes));
    r4 = DYMsg(self, @selector(defaults));
    r5 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.enabled");
    r6 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.inAppBanner.glassEnabled");
    r7 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.profile.enabled");
    r8 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.profile.purify");
    r9 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.profile.statsGlow.enabled");
    r10 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.sparkles");
    r11 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.floatingTabBar.v2");
    r12 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.wallpaper.separatePages");
    r13 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.board.showDaily");
    r14 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.board.showPieces");
    r15 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.board.showBubbleWall");
    r16 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.board.bubbleGravity.v1");
    r17 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.board.showCouple");
    r18 = DYMsg(r4, @selector(setBool:forKey:), @"data", @"tkks.board.showCountdown");
    r19 = DYMsg(r4, @selector(setInteger:forKey:), ((w9 == 3) ? DYVal(2 ) : DYVal(w9)), @"tkks.appearance.mode");
    r20 = DYMsg(r4, @selector(setInteger:forKey:), ((w9 == 3) ? DYVal(2 ) : DYVal(w9)), @"tkks.liquidGlass.mode");
    r21 = DYMsg(r4, @selector(setInteger:forKey:), (w9 != 3), @"tkks.profile.mode");
    r22 = DYMsg(r4, @selector(setInteger:forKey:), (r3[0x3] > 63), @"tkks.profile.bgMode");
    r23 = DYMsg(r4, @selector(setInteger:forKey:), ((w9 < 7) ? DYVal(w9 ) : DYVal(7)), @"tkks.headerMode");
    r24 = DYMsg(r4, @selector(setInteger:forKey:), ((r3[0x4] < 3) ? DYVal(r3[0x4] ) : DYVal(3)), @"tkks.userDetail.style.v2");
    r25 = DYMsg(r4, @selector(setInteger:forKey:), ((r3[0x5] < 5) ? DYVal(r3[0x5] ) : DYVal(5)), @"tkks.board.cardStyle.v1");
    r26 = DYMsg(r4, @selector(setDouble:forKey:), @"tkks.blurIntensity", @"tkks.board.cardStyle.v1");
    r27 = DYMsg(r4, @selector(setDouble:forKey:), @"tkks.profile.statsGlow.speed", @"tkks.board.cardStyle.v1");
    r28 = DYMsg(r4, @selector(setInteger:forKey:), @"tkks.profile.statsGlow.speed", @"tkks.profile.components");
    r29 = DYMsg(r4, @selector(setInteger:forKey:), @"tkks.profile.statsGlow.speed", @"tkks.profile.hiddenElements.v1");
    r30 = DYMsg(r4, @selector(setInteger:forKey:), @"tkks.profile.statsGlow.speed", @"tkks.msg.hiddenElements.v1");
    r31 = DYMsg(objc_getClass("TKKSConfig"), @selector(configurableProfileTabTitles));
    r32 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r33 = DYMsg(r31, @selector(count));
    if (0 >= r33) goto label_0x045904;
    if (!(r3[0xb] & 1)) goto label_0x0458fc;
    r34 = DYMsg(r31, @selector(objectAtIndexedSubscript:), 0);
    r35 = DYMsg(r32, @selector(addObject:), r34);

label_0x0458fc: ;
    goto label_0x0458c4;
    r36 = DYMsg(r32, @selector(count));
    r37 = DYMsg(r31, @selector(count));
    if (r36 < r37) goto label_0x045928;
    r38 = DYMsg(r32, @selector(count));
    if (!r38) goto label_0x045928;
    r39 = DYMsg(r32, @selector(removeLastObject));

label_0x045928: ;
    r40 = DYMsg(r4, @selector(setObject:forKey:), r32, @"tkks.profile.hiddenTabs");
    if ((*DYVal(r3)) != 1) goto label_0x045978;
    if (((r3[0x2] >> 6) & 1)) goto label_0x0459c4;
    r41 = DYMsg(r4, @selector(setObject:forKey:), @"", @"tkks.typography.textColorHex.v1");
    goto label_0x0459fc;

label_0x045964: ;
    if (!r36) goto label_0x045a44;
    *r36 = @"未识别到有效的 TukiKingskin1 分享码，请检查是否复制完整";
    goto label_0x045a44;

label_0x045978: ;
    r42 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"themeHex");
    r43 = DYMsg(r4, @selector(setObject:forKey:), r42, @"tkks.typography.textColorHex.v1");
    if (((r3[0x2] >> 7) & 1)) goto label_0x045a6c;
    r44 = DYMsg(r4, @selector(setObject:forKey:), @"", @"tkks.bento.unreadAccentColorHex.v1");
    goto label_0x045aa4;
    r45 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    r46 = DYMsg(r4, @selector(setObject:forKey:), r45, @"tkks.typography.textColorHex.v1");

label_0x0459fc: ;
    r47 = DYMsg(self, @selector(zoneColorCache));
    r48 = DYMsg(r47, @selector(removeAllObjects));
    r49 = DYMsg(self, @selector(setCachedBentoUnreadColor:), 0);
    r50 = DYMsg(self, @selector(setCachedCustomTextColor:), 0);
    r51 = DYMsg(self, @selector(setCachedCustomTextColorHex:), 0);
    r52 = DYMsg(self, @selector(notifyChange));

label_0x045a44: ;
    return (r1 != 0);

label_0x045a6c: ;
    r53 = DYMsg((r1 != 0)[0xb88], @selector(stringWithFormat:), @"#%02X%02X%02X");
    r54 = DYMsg(r4, @selector(setObject:forKey:), r53, @"tkks.bento.unreadAccentColorHex.v1");

label_0x045aa4: ;
    r55 = DYMsg(r4, @selector(setDouble:forKey:), @"tkks.typography.globalFontScale.v1", v3);
    r56 = DYMsg(self, @selector(setCachedGlobalFontScale:), @"tkks.typography.globalFontScale.v1");
    r57 = DYMsg(self, @selector(setGlobalFontScaleLoaded:), 1);

label_0x045af8: ;
    if (0 == 8) goto label_0x045b98;
    if (!(v8 & 1)) goto label_0x045b1c;
    r58 = DYMsg(r2, @selector(length));
    if ((18 + 3) ls (r58 - 1)) goto label_0x045b3c;
    r59 = DYMsg(self, @selector(zoneColorKey:), 0);
    r60 = DYMsg(r4, @selector(setObject:forKey:), @"", r59);
    goto label_0x045b8c;

label_0x045b3c: ;
    r61 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    r62 = DYMsg(self, @selector(zoneColorKey:), 0);
    r63 = DYMsg(r4, @selector(setObject:forKey:), r61, r62);
    goto label_0x045af8;

label_0x045b98: ;

label_0x045bb4: ;
    if (0 == 8) goto label_0x0459fc;
    if (!(r3[0x11] & 1)) goto label_0x045bdc;
    r64 = DYMsg(r2, @selector(length));
    if (((18 + 3) + 1) ls (r64 - 1)) goto label_0x045bfc;
    r65 = DYMsg(self, @selector(zoneScaleKey:), 0);
    r66 = DYMsg(r4, @selector(removeObjectForKey:), r65);
    goto label_0x045c38;

label_0x045bfc: ;
    r67 = DYMsg(self, @selector(zoneScaleKey:), 0);
    r68 = DYMsg(r4, @selector(setDouble:forKey:), r67, v3);
    *((self + (0 << 3)) + 0x8) = d8;
    *((self + 0) + 0x48) = 1;
    goto label_0x045bb4;

label_0x0458c4: ;
label_0x045904: ;
label_0x0459c4: ;
label_0x045b1c: ;
label_0x045b8c: ;
label_0x045bdc: ;
label_0x045c38: ;
    return (BOOL)DYVal();
}

// [0x045c54..0x045ce4] // Keys: tkks.typography.textColorHex.v1
- (id)customTextColorHex {
    DYVal r1, r2, r3, r4, r5;
    DYVal v1;
    r1 = DYMsg(self, @selector(cachedCustomTextColorHex));
    if (!r1) goto label_0x045c94;
    r2 = DYMsg(self, @selector(cachedCustomTextColorHex));
    goto label_0x045cd8;

label_0x045c94: ;
    r3 = DYMsg(self, @selector(defaults));
    r4 = DYMsg(r3, @selector(stringForKey:), @"tkks.typography.textColorHex.v1");
    r5 = DYMsg(self, @selector(setCachedCustomTextColorHex:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));

label_0x045cd8: ;
    return ((r4 == 0) ? DYVal(@"" ) : DYVal(r4));
}

// [0x045ce4..0x045e64] // Keys: tkks.typography.textColorHex.v1
- (void)setCustomTextColorHex:(id)customTextColorHex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, customTextColorHex, r1, customTextColorHex);
    if (!(r2 & 1)) goto label_0x045d48;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(customTextColorHex, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(uppercaseString));
    goto label_0x045d4c;
    r6 = DYMsg(@"", @selector(length));
    if (!r6) goto label_0x045e00;
    r7 = DYMsg(@"", @selector(hasPrefix:), @"#");
    if (!(r7 & 1)) goto label_0x045d78;
    r8 = DYMsg(@"", @selector(substringFromIndex:), 1);
    goto label_0x045d80;

label_0x045d80: ;
    r9 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789ABCDEF");
    r10 = DYMsg(r9, @selector(invertedSet));
    r11 = DYMsg(@"", @selector(length));
    if (r11 != 6) goto label_0x045df0;
    r12 = DYMsg(@"", @selector(rangeOfCharacterFromSet:), r10);
    if (r12 != 9223372036854775807) goto label_0x045df0;
    r13 = DYMsg(@"#", @selector(stringByAppendingString:), @"");
    goto label_0x045df4;

label_0x045df0: ;
    if (!0) goto label_0x045e54;

label_0x045e00: ;
    r14 = DYMsg(self, @selector(customTextColorHex));
    r15 = DYMsg(r14, @selector(isEqualToString:), r13);
    if ((r15 & 1)) goto label_0x045e54;
    r16 = DYMsg(self, @selector(defaults));
    r17 = DYMsg(r16, @selector(setObject:forKey:), r13, @"tkks.typography.textColorHex.v1");
    r18 = DYMsg(self, @selector(setCachedCustomTextColor:), 0);
    r19 = DYMsg(self, @selector(setCachedCustomTextColorHex:), r13);
    r20 = DYMsg(self, @selector(notifyChange));
    return;

label_0x045d48: ;
label_0x045d4c: ;
label_0x045d78: ;
label_0x045df4: ;
label_0x045e54: ;
    return;
}

// [0x045e64..0x045f80]
- (id)customTextColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0xc;
    DYVal v3, v4, v5;
    r1 = DYMsg(self, @selector(customTextColorHex));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x045ec0;
    r3 = DYMsg(self, @selector(cachedCustomTextColor));
    if (!r3) goto label_0x045ec8;
    r4 = DYMsg(self, @selector(cachedCustomTextColor));
    goto label_0x045f70;

label_0x045ec0: ;
    goto label_0x045f70;
    r5 = DYMsg(r1, @selector(hasPrefix:), @"#");
    if (!(r5 & 1)) goto label_0x045eec;
    r6 = DYMsg(r1, @selector(substringFromIndex:), 1);
    goto label_0x045ef4;
    r7 = DYMsg(r1, @selector(length));
    if (r7 != 6) goto label_0x045f5c;
    r8 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r1);
    r9 = DYMsg(r8, @selector(scanHexInt:), &local_0xc);
    if (!r9) goto label_0x045f64;
    r10 = DYMsg(r8, @selector(isAtEnd));
    if (!r10) goto label_0x045f64;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, v3, v4, v5);
    r12 = DYMsg(self, @selector(setCachedCustomTextColor:), r11);
    r13 = DYMsg(self, @selector(setCachedCustomTextColorHex:), r1);
    goto label_0x045f68;

label_0x045f5c: ;
    goto label_0x045f6c;

label_0x045f64: ;
    return 0;

label_0x045ec8: ;
label_0x045eec: ;
label_0x045ef4: ;
label_0x045f68: ;
label_0x045f6c: ;
label_0x045f70: ;
    return (id)DYVal();
}

// [0x045f80..0x046010]
- (void)setCustomTextColor:(id)customTextColor {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x20, local_0x28, local_0x30;
    DYVal v29;
    if (!customTextColor) goto label_0x045ff8;
    r1 = DYMsg(customTextColor, @selector(getRed:green:blue:alpha:), (v29 - 0x28), &local_0x30, &local_0x28, &local_0x20);
    if ((r1 & 1)) goto label_0x045fb4;
    r2 = DYMsg(customTextColor, @selector(getWhite:alpha:), &local_0x18, &local_0x20);
    if (!r2) goto label_0x045fb4;

label_0x045fb4: ;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    r4 = DYMsg(self, @selector(setCustomTextColorHex:), r3);
    goto label_0x046004;
    r5 = DYMsg(self, @selector(setCustomTextColorHex:), @"");
    return;

label_0x045ff8: ;
label_0x046004: ;
    return;
}

// [0x046010..0x046060] // Keys: tkks.bento.unreadAccentColorHex.v1
- (id)bentoUnreadAccentColorHex {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.bento.unreadAccentColorHex.v1");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x046060..0x046100] // Keys: tkks.bento.unreadAccentColorHex.v1
- (void)setBentoUnreadAccentColorHex:(id)bentoUnreadAccentColorHex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, bentoUnreadAccentColorHex, r1, bentoUnreadAccentColorHex);
    if (!(r2 & 1)) goto label_0x0460c0;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(bentoUnreadAccentColorHex, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(uppercaseString));
    goto label_0x0460c4;

label_0x0460c4: ;
    r6 = DYMsg(self, @selector(defaults));
    r7 = DYMsg(r6, @selector(setObject:forKey:), @"", @"tkks.bento.unreadAccentColorHex.v1");
    r8 = DYMsg(self, @selector(setCachedBentoUnreadColor:), 0);
    r9 = DYMsg(self, @selector(notifyChange));
    return;

label_0x0460c0: ;
    return;
}

// [0x046100..0x046278]
- (id)bentoUnreadAccentColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0xc;
    DYVal v0, v3, v4, v5;
    r1 = DYMsg(self, @selector(cachedBentoUnreadColor));
    if (!r1) goto label_0x046164;
    r2 = DYMsg(self, @selector(cachedBentoUnreadColor));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x0461b8;
    r5 = DYMsg(self, @selector(cachedBentoUnreadColor));
    goto label_0x046268;

label_0x046164: ;
    r6 = DYMsg(v0, @selector(bentoUnreadAccentColorHex));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x04619c;
    r8 = DYMsg(r6, @selector(hasPrefix:), @"#");
    if (!(r8 & 1)) goto label_0x0461c0;
    r9 = DYMsg(r6, @selector(substringFromIndex:), 1);
    goto label_0x0461c8;
    r10 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r11 = DYMsg(self, @selector(setCachedBentoUnreadColor:), r10);

label_0x0461b8: ;
    goto label_0x046268;
    r12 = DYMsg(r6, @selector(length));
    if (r12 != 6) goto label_0x04621c;
    r13 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r6);
    r14 = DYMsg(r13, @selector(scanHexInt:), &local_0xc);
    if (!(r14 & 1)) goto label_0x046240;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, v3, v4, v5);
    r16 = DYMsg(self, @selector(setCachedBentoUnreadColor:), r15);
    goto label_0x046260;
    r17 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r18 = DYMsg(self, @selector(setCachedBentoUnreadColor:), r17);
    goto label_0x046264;
    r19 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r20 = DYMsg(self, @selector(setCachedBentoUnreadColor:), r19);
    return 0;

label_0x04619c: ;
label_0x0461c0: ;
label_0x0461c8: ;
label_0x04621c: ;
label_0x046240: ;
label_0x046260: ;
label_0x046264: ;
label_0x046268: ;
    return (id)DYVal();
}

// [0x046278..0x046308]
- (void)setBentoUnreadAccentColor:(id)bentoUnreadAccentColor {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x20, local_0x28, local_0x30;
    DYVal v29;
    if (!bentoUnreadAccentColor) goto label_0x0462f0;
    r1 = DYMsg(bentoUnreadAccentColor, @selector(getRed:green:blue:alpha:), (v29 - 0x28), &local_0x30, &local_0x28, &local_0x20);
    if ((r1 & 1)) goto label_0x0462ac;
    r2 = DYMsg(bentoUnreadAccentColor, @selector(getWhite:alpha:), &local_0x18, &local_0x20);
    if (!r2) goto label_0x0462ac;

label_0x0462ac: ;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    r4 = DYMsg(self, @selector(setBentoUnreadAccentColorHex:), r3);
    goto label_0x0462fc;
    r5 = DYMsg(self, @selector(setBentoUnreadAccentColorHex:), @"");
    return;

label_0x0462f0: ;
label_0x0462fc: ;
    return;
}

// [0x046308..0x04632c]
- (id)zoneColorKey:(NSInteger)zoneColorKey {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%ld");
    return r1;
}

// [0x04632c..0x046350]
- (id)zoneScaleKey:(NSInteger)zoneScaleKey {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%ld");
    return r1;
}

// [0x046350..0x0463b4]
- (id)textColorHexForZone:(NSInteger)textColorHexForZone {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(self, @selector(zoneColorKey:), textColorHexForZone);
    r3 = DYMsg(r1, @selector(stringForKey:), r2);
    return ((r3 == 0) ? DYVal(@"" ) : DYVal(r3));
}

// [0x0463b4..0x04649c]
- (void)setTextColorHex:(id)textColorHex forZone:(NSInteger)forZone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, textColorHex, r1, textColorHex, forZone);
    if (!(r2 & 1)) goto label_0x046418;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(textColorHex, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(uppercaseString));
    goto label_0x04641c;

label_0x04641c: ;
    r6 = DYMsg(self, @selector(defaults));
    r7 = DYMsg(self, @selector(zoneColorKey:), forZone);
    r8 = DYMsg(r6, @selector(setObject:forKey:), @"", r7);
    r9 = DYMsg(self, @selector(zoneColorCache));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), forZone);
    r11 = DYMsg(r9, @selector(removeObjectForKey:), r10);
    r12 = DYMsg(self, @selector(notifyChange));
    return;

label_0x046418: ;
    return;
}

// [0x04649c..0x0464f0]
- (id)textColorForZone:(NSInteger)textColorForZone {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(explicitTextColorForZone:), textColorForZone);
    if (!r1) goto label_0x0464cc;
    goto label_0x0464e0;

label_0x0464cc: ;
    r2 = DYMsg(r1, @selector(customTextColor));
    return r2;

label_0x0464e0: ;
    return (id)DYVal();
}

// [0x0464f0..0x046720]
- (id)explicitTextColorForZone:(NSInteger)explicitTextColorForZone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0xc;
    DYVal v4, v5;
    r1 = DYMsg(self, @selector(zoneColorCache));
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), explicitTextColorForZone);
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), r2);
    if (!r3) goto label_0x046564;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r2);
    goto label_0x046710;
    r6 = DYMsg(self, @selector(textColorHexForZone:), explicitTextColorForZone);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x0465a0;
    r8 = DYMsg(r6, @selector(hasPrefix:), @"#");
    if (!(r8 & 1)) goto label_0x0465ec;
    r9 = DYMsg(r6, @selector(substringFromIndex:), 1);
    goto label_0x0465f4;
    r10 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r11 = DYMsg(self, @selector(zoneColorCache));
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), explicitTextColorForZone);
    r13 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r10, r12);
    goto label_0x04670c;
    r14 = DYMsg(r6, @selector(length));
    if (r14 != 6) goto label_0x046670;
    r15 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r6);
    r16 = DYMsg(r15, @selector(scanHexInt:), &local_0xc);
    if (!(r16 & 1)) goto label_0x0466bc;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, r12, v4, v5);
    r18 = DYMsg(r11, @selector(zoneColorCache));
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r12);
    r20 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r17, r19);
    goto label_0x0466fc;
    r21 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r22 = DYMsg(r19, @selector(zoneColorCache));
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r12);
    r24 = DYMsg(r22, @selector(setObject:forKeyedSubscript:), r21, r23);
    goto label_0x046708;
    r25 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r26 = DYMsg(r22, @selector(zoneColorCache));
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r23);
    r28 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r25, r27);
    return 0;

label_0x046564: ;
label_0x0465a0: ;
label_0x0465ec: ;
label_0x0465f4: ;
label_0x046670: ;
label_0x0466bc: ;
label_0x0466fc: ;
label_0x046708: ;
label_0x04670c: ;
label_0x046710: ;
    return (id)DYVal();
}

// [0x046720..0x0467b4]
- (void)setTextColor:(id)textColor forZone:(NSInteger)forZone {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x20, local_0x28, local_0x30;
    DYVal v29;
    if (!textColor) goto label_0x04679c;
    r1 = DYMsg(textColor, @selector(getRed:green:blue:alpha:), (v29 - 0x28), &local_0x30, &local_0x28, &local_0x20);
    if ((r1 & 1)) goto label_0x046754;
    r2 = DYMsg(textColor, @selector(getWhite:alpha:), &local_0x18, &local_0x20);
    if (!r2) goto label_0x046754;

label_0x046754: ;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    r4 = DYMsg(self, @selector(setTextColorHex:forZone:), r3, forZone);
    goto label_0x0467a8;
    r5 = DYMsg(self, @selector(setTextColorHex:forZone:), @"", forZone);
    return;

label_0x04679c: ;
label_0x0467a8: ;
    return;
}

// [0x0467b4..0x046888]
- (double)fontScaleForZone:(NSInteger)fontScaleForZone {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    if (fontScaleForZone > 7) goto label_0x0467f0;
    if ((self + fontScaleForZone)[0x48] != 1) goto label_0x0467f0;
    goto label_0x04687c;

label_0x0467f0: ;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(self, @selector(zoneScaleKey:), fontScaleForZone);
    r3 = DYMsg(r1, @selector(objectForKey:), r2);
    if (!r3) goto label_0x046858;
    r4 = DYMsg(r3, @selector(doubleValue));
    goto label_0x04685c;

label_0x046858: ;

label_0x04685c: ;
    if (fontScaleForZone > 7) goto label_0x046878;
    *((self + (fontScaleForZone << 3)) + 0x8) = d8;
    *((self + fontScaleForZone) + 0x48) = 1;

label_0x04687c: ;
    return d0;

label_0x046878: ;
    return (double)DYVal();
}

// [0x046888..0x046918]
- (void)setFontScale:(double)fontScale forZone:(NSInteger)forZone {
    DYVal r1, r2, r3;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(self, @selector(zoneScaleKey:), fontScale);
    r3 = DYMsg(r1, @selector(setDouble:forKey:), r2, forZone);
    if (fontScale > 7) goto label_0x046900;
    *((self + (fontScale << 3)) + 0x8) = d8;
    *((self + fontScale) + 0x48) = 1;

label_0x046900: ;
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x046918..0x0469f4]
- (void)resetTypographyForZone:(NSInteger)resetTypographyForZone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(self, @selector(zoneColorKey:), resetTypographyForZone);
    r3 = DYMsg(r1, @selector(setObject:forKey:), @"", r2);
    r4 = DYMsg(self, @selector(defaults));
    r5 = DYMsg(self, @selector(zoneScaleKey:), resetTypographyForZone);
    r6 = DYMsg(r4, @selector(removeObjectForKey:), r5);
    r7 = DYMsg(self, @selector(zoneColorCache));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), resetTypographyForZone);
    r9 = DYMsg(r7, @selector(removeObjectForKey:), r8);
    if (resetTypographyForZone > 7) goto label_0x0469e8;
    *((self + (resetTypographyForZone << 3)) + 0x8) = 0x3ff0000000000000;
    *((self + resetTypographyForZone) + 0x48) = 1;

label_0x0469e8: ;
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x0469f4..0x046b18] // Keys: tkks.bento.unreadAccentColorHex.v1, tkks.chat.timelineNicknameColor.v1
- (void)resetAllZoneTypography {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v1;

label_0x046a18: ;
    r1 = DYMsg(self, @selector(defaults));
    if (0 == 8) goto label_0x046a9c;
    r2 = DYMsg(self, @selector(zoneColorKey:), 0);
    r3 = DYMsg(r1, @selector(setObject:forKey:), @"", r2);
    r4 = DYMsg(self, @selector(defaults));
    r5 = DYMsg(self, @selector(zoneScaleKey:), 0);
    r6 = DYMsg(r4, @selector(removeObjectForKey:), r5);
    *((self + (0 << 3)) + 0x8) = 0x3ff0000000000000;
    *((self + 0) + 0x48) = 1;
    goto label_0x046a18;

label_0x046a9c: ;
    r7 = DYMsg(r4, @selector(setObject:forKey:), @"", @"tkks.bento.unreadAccentColorHex.v1");
    r8 = DYMsg(self, @selector(defaults));
    r9 = DYMsg(r8, @selector(setObject:forKey:), @"", @"tkks.chat.timelineNicknameColor.v1");
    r10 = DYMsg(self, @selector(setCachedChatNicknameColor:), 0);
    r11 = DYMsg(self, @selector(zoneColorCache));
    r12 = DYMsg(r11, @selector(removeAllObjects));
    r13 = DYMsg(self, @selector(setCachedBentoUnreadColor:), 0);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x046b18..0x046cd4]
- (BOOL)registerFontAtPath:(id)registerFontAtPath outPostScriptName:(id *)outPostScriptName outDisplayName:(id *)outDisplayName errorMessage:(id *)errorMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal v3, v8;
    r1 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), registerFontAtPath);
    r2 = DYMsg(r1, @selector(length));
    if (r2 > 63) goto label_0x046b68;
    if (!errorMessage) goto label_0x046c04;
    goto label_0x046bfc;

label_0x046b68: ;
    r3 = DYCallSDK(CGDataProviderCreateWithCFData, r1);
    if (!r3) goto label_0x046bd8;
    r4 = DYCallSDK(CGFontCreateWithDataProvider, r3);
    r5 = DYCallSDK(CGDataProviderRelease, r3);
    if (!r4) goto label_0x046bec;
    r6 = DYCallSDK(CGFontCopyPostScriptName, r4);
    r7 = DYCallSDK(CGFontCopyFullName, r4);
    r8 = DYMsg(r6, @selector(length));
    if (!r8) goto label_0x046c0c;
    r9 = DYCallSDK(CTFontManagerRegisterGraphicsFont, r4, &local_0x8);
    if ((r9 & 1)) goto label_0x046c50;
    if (!0) goto label_0x046c50;
    r10 = DYCallSDK(CFErrorGetCode, 0, &local_0x8);
    if (r10 != 0x69) goto label_0x046c28;
    goto label_0x046c48;

label_0x046bd8: ;
    if (!errorMessage) goto label_0x046c04;
    goto label_0x046bfc;

label_0x046bec: ;
    if (!errorMessage) goto label_0x046c04;

label_0x046bfc: ;
    *errorMessage = v8;
    goto label_0x046cc4;

label_0x046c04: ;
    goto label_0x046cc4;

label_0x046c0c: ;
    r11 = DYCallSDK(CGFontRelease, r4);
    if (!errorMessage) goto label_0x046cbc;
    goto label_0x046cb8;

label_0x046c28: ;
    r12 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), r6, v3);

label_0x046c48: ;
    r13 = DYCallSDK(CFRelease, 0);

label_0x046c50: ;
    r14 = DYCallSDK(CGFontRelease, r4);
    if (!(r12 != 0)) goto label_0x046ca8;
    r15 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), r6, v3);
    if (!r15) goto label_0x046ca8;
    if (!outPostScriptName) goto label_0x046c88;
    *outPostScriptName = r6;

label_0x046c88: ;
    if (!0) goto label_0x046ca0;
    r16 = DYMsg(r7, @selector(length));
    *0 = ((r16 == 0) ? DYVal(r6 ) : DYVal(r7));

label_0x046ca0: ;
    goto label_0x046cbc;

label_0x046ca8: ;
    if (!errorMessage) goto label_0x046cbc;

label_0x046cb8: ;
    *errorMessage = v8;
    return 0;

label_0x046cbc: ;
label_0x046cc4: ;
    return (BOOL)DYVal();
}

// [0x046cd4..0x046e74] // Keys: tkks.typography.fontLibrary.v2
- (id)importedFontList {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v2, v8;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"tkks.typography.fontLibrary.v2");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"tkks.typography.fontLibrary.v2");
    if (!(r4 & 1)) goto label_0x046e54;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x046e38;

label_0x046d70: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x046d80;
    r8 = DYCallSDK(objc_enumerationMutation, r2);

label_0x046d80: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x046e24;
    r11 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"fileName");
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"fileName");
    if (!(r13 & 1)) goto label_0x046e20;
    r14 = DYMsg(r11, @selector(length));
    if (!r14) goto label_0x046e20;
    r15 = DYMsg(self, @selector(storageDir));
    r16 = DYMsg(r15, @selector(stringByAppendingPathComponent:), r11);
    r17 = DYMsg(r6, @selector(fileExistsAtPath:), r16);
    if (!r17) goto label_0x046e20;
    r18 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r7) goto label_0x046d74;
    r19 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r19) goto label_0x046d70;
    r20 = DYMsg(r5, @selector(copy));
    goto label_0x046e58;
    if (stack_chk_guard != v8) goto label_0x046e70;
    return NSArray0__struct;

label_0x046e70: ;

label_0x046d74: ;
label_0x046e20: ;
label_0x046e24: ;
label_0x046e38: ;
label_0x046e54: ;
label_0x046e58: ;
    return (id)DYVal();
}

// [0x046e74..0x0472e4] // Keys: tkks.typography.activeFontID.v2, tkks.typography.fontFile.v1, tkks.typography.fontLibrary.v2
- (void)loadPersistedCustomFontIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x30, local_0x38, local_0x40, local_0x88, local_0x90, local_0x98;
    DYVal stack_chk_guard, v1, v2, v29, v8;
    r1 = DYMsg(self, @selector(importedFontList));
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(stringForKey:), @"tkks.typography.fontFile.v1");
    r4 = DYMsg(r1, @selector(count));
    if (r4) goto label_0x04703c;
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x04703c;
    r6 = DYMsg(self, @selector(storageDir));
    r7 = DYMsg(r6, @selector(stringByAppendingPathComponent:), r3);
    r8 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r9 = DYMsg(r8, @selector(fileExistsAtPath:), r7);
    if (!r9) goto label_0x047038;
    r10 = DYMsg(self, @selector(registerFontAtPath:outPostScriptName:outDisplayName:errorMessage:), r7, &local_0x90, &local_0x88, 0);
    if (!r10) goto label_0x04702c;
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), (v29 - 0xa0), 4);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 1);
    r13 = DYMsg(self, @selector(defaults));
    r14 = DYMsg(r13, @selector(setObject:forKey:), r12, @"tkks.typography.fontLibrary.v2");
    r15 = DYMsg(self, @selector(defaults));
    r16 = DYMsg(r15, @selector(setObject:forKey:), @"font_legacy_1", @"tkks.typography.activeFontID.v2");

label_0x04703c: ;
    r17 = DYMsg(self, @selector(defaults));
    r18 = DYMsg(r17, @selector(stringForKey:), @"tkks.typography.activeFontID.v2");
    r19 = DYMsg(((r18 == 0) ? DYVal(@"" ) : DYVal(r18)), @selector(length));
    if (!r19) goto label_0x047290;
    r20 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x98, 16);
    if (!r20) goto label_0x04725c;

label_0x0470b4: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x0470c8;
    r21 = DYCallSDK(objc_enumerationMutation, r12);

label_0x0470c8: ;
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r23 = DYMsg(r22, @selector(isEqualToString:), ((r18 == 0) ? DYVal(@"" ) : DYVal(r18)));
    if (!r23) goto label_0x047244;
    r24 = DYMsg(self, @selector(storageDir));
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"fileName");
    r26 = DYMsg(r24, @selector(stringByAppendingPathComponent:), ((r25 == 0) ? DYVal(@"" ) : DYVal(r25)));
    r27 = DYMsg(self, @selector(registerFontAtPath:outPostScriptName:outDisplayName:errorMessage:), r26, &local_0x38, &local_0x30, 0);
    if (!r27) goto label_0x047228;
    r28 = DYMsg(self, @selector(setActiveCustomFontID:), ((r18 == 0) ? DYVal(@"" ) : DYVal(r18)));
    if (r24) goto label_0x0471b4;
    r29 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"psName");

label_0x0471b4: ;
    r30 = DYMsg(self, @selector(setCustomFontPostScriptName:), v2);
    if (r24) goto label_0x0471c4;

label_0x0471c4: ;
    if (r12) goto label_0x0471f8;
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayName");
    r32 = DYMsg(self, @selector(setCustomFontDisplayName:), ((r31 == 0) ? DYVal(@"" ) : DYVal(r31)));
    if (r12) goto label_0x047208;

label_0x047208: ;
    r33 = DYMsg(self, @selector(customFontPostScriptName));
    r34 = DYMsg(r33, @selector(length));
    r35 = DYMsg(self, @selector(setCustomFontRegistered:), (r34 != 0));
    if ((r27 & 1)) goto label_0x0472bc;
    if ((0 + 1) < r20) goto label_0x0470bc;
    r36 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x98, 16);
    if (r36) goto label_0x0470b4;
    r37 = DYMsg(self, @selector(setActiveCustomFontID:), @"");
    r38 = DYMsg(self, @selector(setCustomFontDisplayName:), @"");
    r39 = DYMsg(self, @selector(setCustomFontPostScriptName:), @"");
    r40 = DYMsg(self, @selector(setCustomFontRegistered:), 0);
    goto label_0x0472c0;

label_0x047290: ;
    r41 = DYMsg(self, @selector(setActiveCustomFontID:), @"");
    r42 = DYMsg(self, @selector(setCustomFontDisplayName:), @"");
    r43 = DYMsg(self, @selector(setCustomFontPostScriptName:), @"");
    r44 = DYMsg(self, @selector(setCustomFontRegistered:), 0);
    goto label_0x0472c4;

label_0x0472c0: ;
    if (stack_chk_guard != v8) goto label_0x0472e0;
    return;

label_0x0472e0: ;

label_0x04702c: ;
label_0x047038: ;
label_0x0470bc: ;
label_0x0471f8: ;
label_0x047228: ;
label_0x047244: ;
label_0x04725c: ;
label_0x0472bc: ;
label_0x0472c4: ;
    return;
}

// [0x0472e4..0x04732c]
- (BOOL)hasCustomFont {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(customFontRegistered));
    if (!r1) goto label_0x04731c;
    r2 = DYMsg(self, @selector(customFontPostScriptName));
    r3 = DYMsg(r2, @selector(length));
    goto label_0x047320;

label_0x04731c: ;

label_0x047320: ;
    return 0;
}

// [0x04732c..0x0477c4] // Keys: tkks.typography.activeFontID.v2, tkks.typography.fontLibrary.v2
- (BOOL)importCustomFontFromURL:(id)importCustomFontFromURL errorMessage:(id *)errorMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x58, local_0x60, local_0x68, local_0x70;
    DYVal stack_chk_guard, v2, v29;
    if (!importCustomFontFromURL) goto label_0x0473bc;
    r1 = DYMsg(importCustomFontFromURL, @selector(startAccessingSecurityScopedResource));
    r2 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:), importCustomFontFromURL);
    r3 = DYMsg(importCustomFontFromURL, @selector(pathExtension));
    r4 = DYMsg(r3, @selector(lowercaseString));
    if (!r1) goto label_0x047398;
    r5 = DYMsg(importCustomFontFromURL, @selector(stopAccessingSecurityScopedResource));
    r6 = DYMsg(r2, @selector(length));
    if (r6 > 63) goto label_0x0473d4;
    if (!errorMessage) goto label_0x047794;
    *errorMessage = @"无法读取所选字体文件";
    goto label_0x047794;

label_0x0473bc: ;
    if (!errorMessage) goto label_0x04779c;
    *errorMessage = @"未选择字体文件";
    goto label_0x04779c;

label_0x0473d4: ;
    r7 = DYMsg(r4, @selector(isEqualToString:), @"ttf");
    if ((r7 & 1)) goto label_0x047410;
    r8 = DYMsg(r4, @selector(isEqualToString:), @"otf");
    if ((r8 & 1)) goto label_0x047410;
    r9 = DYMsg(r4, @selector(isEqualToString:), @"ttc");
    if ((r9 & 1)) goto label_0x047410;

label_0x047410: ;
    r10 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r11 = DYMsg(r10, @selector(timeIntervalSince1970));
    r12 = DYCallSDK(arc4random_uniform, 0x270f);
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"font_%llu_%u");
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.font.%@");
    r15 = DYMsg(self, @selector(storageDir));
    r16 = DYMsg(r15, @selector(stringByAppendingPathComponent:), r14);
    r17 = DYMsg(r2, @selector(writeToFile:atomically:), r16, 1);
    if (!(r17 & 1)) goto label_0x0475fc;
    r18 = DYMsg(self, @selector(registerFontAtPath:outPostScriptName:outDisplayName:errorMessage:), r16, &local_0x68, &local_0x60, &local_0x58);
    if (!(r18 & 1)) goto label_0x047614;
    r19 = DYMsg(self, @selector(importedFontList));
    r20 = DYMsg(r19, @selector(mutableCopy));
    r21 = DYMsg(r20, @selector(count));

label_0x047534: ;
    if (r21 <= 0) goto label_0x047654;
    r22 = DYMsg(r20, @selector(objectAtIndexedSubscript:), (r21 - 1));
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"psName");
    r24 = DYMsg(r23, @selector(isEqualToString:), r16);
    if (!r24) goto label_0x047534;
    r25 = DYMsg(r20, @selector(objectAtIndexedSubscript:), (r21 - 1));
    r26 = DYMsg(r25, @selector(objectForKeyedSubscript:), @"fileName");
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x0475ec;
    r28 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r29 = DYMsg(self, @selector(storageDir));
    r30 = DYMsg(r29, @selector(stringByAppendingPathComponent:), r26);
    r31 = DYMsg(r28, @selector(removeItemAtPath:error:), r30, 0);
    r32 = DYMsg(r20, @selector(removeObjectAtIndex:), (r21 - 1));
    goto label_0x047534;

label_0x0475fc: ;
    if (!r20) goto label_0x047788;
    *r20 = @"保存字体文件失败";
    goto label_0x047788;
    r33 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r34 = DYMsg(r33, @selector(removeItemAtPath:error:), r28, 0);
    if (!r20) goto label_0x047774;
    *r20 = ((0 == 0) ? DYVal(@"导入字体失败" ) : DYVal(0));
    goto label_0x047774;

label_0x047654: ;
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), &local_0x70, 4);
    r36 = DYMsg(r20, @selector(insertObject:atIndex:), r35, 0);
    r37 = DYMsg(self, @selector(defaults));
    r38 = DYMsg(r37, @selector(setObject:forKey:), r20, @"tkks.typography.fontLibrary.v2");
    r39 = DYMsg(self, @selector(defaults));
    r40 = DYMsg(r39, @selector(setObject:forKey:), r28, @"tkks.typography.activeFontID.v2");
    r41 = DYMsg(self, @selector(setActiveCustomFontID:), r28);
    r42 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"displayName");
    r43 = DYMsg(self, @selector(setCustomFontDisplayName:), r42);
    r44 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"psName");
    r45 = DYMsg(self, @selector(setCustomFontPostScriptName:), r44);
    r46 = DYMsg(self, @selector(setCustomFontRegistered:), 1);
    r47 = DYMsg(self, @selector(notifyChange));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0477c0;
    return r18;

label_0x0477c0: ;

label_0x047398: ;
label_0x0475ec: ;
label_0x047614: ;
label_0x047774: ;
label_0x047788: ;
label_0x047794: ;
label_0x04779c: ;
    return (BOOL)DYVal();
}

// [0x0477c4..0x047a4c] // Keys: tkks.typography.activeFontID.v2
- (BOOL)selectCustomFontWithID:(id)iD {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x30, local_0x38, local_0x40, local_0x80;
    DYVal stack_chk_guard, v2, v8;
    r1 = DYMsg(iD, @selector(length));
    if (!r1) goto label_0x0479dc;
    r2 = DYMsg(self, @selector(importedFontList));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r3) goto label_0x0479d0;

label_0x047820: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x047834;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x047834: ;
    r5 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r6 = DYMsg(r5, @selector(isEqualToString:), iD);
    if (!r6) goto label_0x0479b8;
    r7 = DYMsg(self, @selector(storageDir));
    r8 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"fileName");
    r9 = DYMsg(r7, @selector(stringByAppendingPathComponent:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    r10 = DYMsg(self, @selector(registerFontAtPath:outPostScriptName:outDisplayName:errorMessage:), r9, &local_0x38, &local_0x30, 0);
    if (!r10) goto label_0x0479a4;
    r11 = DYMsg(self, @selector(defaults));
    r12 = DYMsg(r11, @selector(setObject:forKey:), iD, @"tkks.typography.activeFontID.v2");
    r13 = DYMsg(self, @selector(setActiveCustomFontID:), iD);
    if ((*stack_chk_guard)) goto label_0x047934;
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"psName");

label_0x047934: ;
    r15 = DYMsg(self, @selector(setCustomFontPostScriptName:), v2);
    if ((*stack_chk_guard)) goto label_0x047944;

label_0x047944: ;
    if (r8) goto label_0x047978;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayName");

label_0x047978: ;
    r17 = DYMsg(self, @selector(setCustomFontDisplayName:), v2);
    if (r8) goto label_0x04798c;
    r18 = DYMsg(self, @selector(setCustomFontRegistered:), 1);
    r19 = DYMsg(self, @selector(notifyChange));
    if ((r10 & 1)) goto label_0x047a28;
    if ((0 + 1) < r9) goto label_0x047828;
    r20 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r20) goto label_0x047820;
    goto label_0x047a30;

label_0x0479dc: ;
    r21 = DYMsg(0, @selector(defaults));
    r22 = DYMsg(r21, @selector(setObject:forKey:), @"", @"tkks.typography.activeFontID.v2");
    r23 = DYMsg(0, @selector(setActiveCustomFontID:), @"");
    r24 = DYMsg(0, @selector(setCustomFontDisplayName:), @"");
    r25 = DYMsg(0, @selector(setCustomFontPostScriptName:), @"");
    r26 = DYMsg(0, @selector(setCustomFontRegistered:), 0);
    r27 = DYMsg(0, @selector(notifyChange));
    goto label_0x047a2c;

label_0x047a2c: ;
    if (stack_chk_guard != v8) goto label_0x047a48;
    return 1;

label_0x047a48: ;

label_0x047828: ;
label_0x04798c: ;
label_0x0479a4: ;
label_0x0479b8: ;
label_0x0479d0: ;
label_0x047a28: ;
label_0x047a30: ;
    return (BOOL)DYVal();
}

// [0x047a4c..0x047bd8] // Keys: tkks.typography.fontLibrary.v2
- (BOOL)deleteCustomFontWithID:(id)iD {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v0, v2;
    r1 = DYMsg(iD, @selector(length));
    if (!r1) goto label_0x047bb8;
    r2 = DYMsg(self, @selector(importedFontList));
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r3, @selector(count));

label_0x047aa0: ;
    if (r4 <= 0) goto label_0x047b64;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), (r4 - 1));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(r6, @selector(isEqualToString:), iD);
    if (!r7) goto label_0x047aa0;
    r8 = DYMsg(r3, @selector(objectAtIndexedSubscript:), (r4 - 1));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"fileName");
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x047b50;
    r11 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r12 = DYMsg(self, @selector(storageDir));
    r13 = DYMsg(r12, @selector(stringByAppendingPathComponent:), r9);
    r14 = DYMsg(r11, @selector(removeItemAtPath:error:), r13, 0);
    r15 = DYMsg(r3, @selector(removeObjectAtIndex:), (r4 - 1));
    goto label_0x047aa0;

label_0x047b64: ;
    if (!(1 & 1)) goto label_0x047bc4;
    r16 = DYMsg(self, @selector(defaults));
    r17 = DYMsg(r16, @selector(setObject:forKey:), r3, @"tkks.typography.fontLibrary.v2");
    r18 = DYMsg(self, @selector(activeCustomFontID));
    r19 = DYMsg(r18, @selector(isEqualToString:), iD);
    if (!r19) goto label_0x047bc0;
    r20 = DYMsg(self, @selector(selectCustomFontWithID:), 0);
    goto label_0x047bc4;

label_0x047bb8: ;
    goto label_0x047bc8;

label_0x047bc0: ;
    r21 = DYMsg(v0, @selector(notifyChange));
    return iD;

label_0x047b50: ;
label_0x047bc4: ;
label_0x047bc8: ;
    return (BOOL)DYVal();
}

// [0x047bd8..0x047be0]
- (void)clearCustomFont {
    DYMsg(self, @selector(selectCustomFontWithID:), 0);
    return;
}

// [0x047be0..0x047c90] // Keys: tkks.typography.globalFontScale.v1
- (double)globalFontScale {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v1, v2;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(globalFontScaleLoaded));
    if (!r1) goto label_0x047c18;
    return DYMsg(self, @selector(cachedGlobalFontScale));

label_0x047c18: ;
    r2 = DYMsg(self, @selector(defaults));
    r3 = DYMsg(r2, @selector(objectForKey:), @"tkks.typography.globalFontScale.v1");
    if (!r3) goto label_0x047c6c;
    r4 = DYMsg(r3, @selector(doubleValue));
    goto label_0x047c70;

label_0x047c6c: ;
    r5 = DYMsg(self, @selector(setCachedGlobalFontScale:), v2);
    r6 = DYMsg(self, @selector(setGlobalFontScaleLoaded:), 1);
    return d0;

label_0x047c70: ;
    return (double)DYVal();
}

// [0x047c90..0x047cf8] // Keys: tkks.typography.globalFontScale.v1
- (void)setGlobalFontScale:(double)globalFontScale {
    DYVal r1, r2, r3, r4;
    DYVal v1, v3;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setDouble:forKey:), @"tkks.typography.globalFontScale.v1", v3);
    r3 = DYMsg(self, @selector(setCachedGlobalFontScale:), @"tkks.typography.globalFontScale.v1");
    r4 = DYMsg(self, @selector(setGlobalFontScaleLoaded:), 1);
    DYMsg(self, @selector(notifyChange));
    return;
}

// [0x047cf8..0x047d44] // Keys: tkks.preview.lastVisitedUID.v1
- (id)lastVisitedUserID {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.preview.lastVisitedUID.v1");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x047d44..0x047d88] // Keys: tkks.preview.lastVisitedUID.v1
- (void)setLastVisitedUserID:(id)lastVisitedUserID {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((lastVisitedUserID == 0) ? DYVal(@"" ) : DYVal(lastVisitedUserID)), @"tkks.preview.lastVisitedUID.v1");
    return;
}

// [0x047d88..0x047dd4] // Keys: tkks.preview.lastVisitedSecUID.v1
- (id)lastVisitedSecUID {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.preview.lastVisitedSecUID.v1");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x047dd4..0x047e18] // Keys: tkks.preview.lastVisitedSecUID.v1
- (void)setLastVisitedSecUID:(id)lastVisitedSecUID {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((lastVisitedSecUID == 0) ? DYVal(@"" ) : DYVal(lastVisitedSecUID)), @"tkks.preview.lastVisitedSecUID.v1");
    return;
}

// [0x047e18..0x047e64] // Keys: tkks.preview.lastVisitedChatCID.v1
- (id)lastVisitedChatSessionID {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.preview.lastVisitedChatCID.v1");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x047e64..0x047ea8] // Keys: tkks.preview.lastVisitedChatCID.v1
- (void)setLastVisitedChatSessionID:(id)lastVisitedChatSessionID {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((lastVisitedChatSessionID == 0) ? DYVal(@"" ) : DYVal(lastVisitedChatSessionID)), @"tkks.preview.lastVisitedChatCID.v1");
    return;
}

// [0x047ea8..0x047ef4] // Keys: tkks.preview.lastVisitedChatPeerUID.v1
- (id)lastVisitedChatPeerUID {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.preview.lastVisitedChatPeerUID.v1");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x047ef4..0x047f38] // Keys: tkks.preview.lastVisitedChatPeerUID.v1
- (void)setLastVisitedChatPeerUID:(id)lastVisitedChatPeerUID {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((lastVisitedChatPeerUID == 0) ? DYVal(@"" ) : DYVal(lastVisitedChatPeerUID)), @"tkks.preview.lastVisitedChatPeerUID.v1");
    return;
}

// [0x047f38..0x047f84] // Keys: tkks.preview.lastVisitedChatTitle.v1
- (id)lastVisitedChatTitle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"tkks.preview.lastVisitedChatTitle.v1");
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));
}

// [0x047f84..0x047fc8] // Keys: tkks.preview.lastVisitedChatTitle.v1
- (void)setLastVisitedChatTitle:(id)lastVisitedChatTitle {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((lastVisitedChatTitle == 0) ? DYVal(@"" ) : DYVal(lastVisitedChatTitle)), @"tkks.preview.lastVisitedChatTitle.v1");
    return;
}

// [0x047fc8..0x048008] // Keys: tkks.preview.lastVisitedChatConvType.v1
- (NSInteger)lastVisitedChatConvType {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"tkks.preview.lastVisitedChatConvType.v1");
    return ((r2 != 2) ? 1 : (1 + 1));
}

// [0x048008..0x04804c] // Keys: tkks.preview.lastVisitedChatConvType.v1
- (void)setLastVisitedChatConvType:(NSInteger)lastVisitedChatConvType {
    DYVal r1, r2;
    DYVal v1;
    r1 = DYMsg(self, @selector(defaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), ((lastVisitedChatConvType != 2) ? 1 : (1 + 1)), @"tkks.preview.lastVisitedChatConvType.v1");
    return;
}

// [0x04804c..0x0480b0]
- (id)customFontOfSize:(double)customFontOfSize weight:(double)weight {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(hasCustomFont));
    if (!r1) goto label_0x0480a0;
    r2 = DYMsg(self, @selector(customFontPostScriptName));
    r3 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), r2, weight);
    goto label_0x0480a4;

label_0x0480a0: ;

label_0x0480a4: ;
    return 0;
}

// [0x0480b0..0x0480dc]
- (void)notifyChange {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x0480dc..0x0480e0]
- (NSUInteger)wallpaperRevision {
    return self->_wallpaperRevision;
}

// [0x0480e0..0x0480e4]
- (void)setWallpaperRevision:(NSUInteger)wallpaperRevision {
    self->_wallpaperRevision = wallpaperRevision;
    return;
}

// [0x0480e4..0x0480e8]
- (id)customFontDisplayName {
    return self->_customFontDisplayName;
}

// [0x0480e8..0x0480ec]
- (void)setCustomFontDisplayName:(id)customFontDisplayName {
    self->_customFontDisplayName = customFontDisplayName;
    return;
}

// [0x0480ec..0x0480f0]
- (id)customFontPostScriptName {
    return self->_customFontPostScriptName;
}

// [0x0480f0..0x0480f4]
- (void)setCustomFontPostScriptName:(id)customFontPostScriptName {
    self->_customFontPostScriptName = customFontPostScriptName;
    return;
}

// [0x0480f4..0x0480f8]
- (id)activeCustomFontID {
    return self->_activeCustomFontID;
}

// [0x0480f8..0x0480fc]
- (void)setActiveCustomFontID:(id)activeCustomFontID {
    self->_activeCustomFontID = activeCustomFontID;
    return;
}

// [0x0480fc..0x048100]
- (id)defaults {
    return self->_defaults;
}

// [0x048100..0x04811c]
- (void)setDefaults:(id)defaults {
    self->_defaults = defaults;
    return;
}

// [0x04811c..0x048120]
- (id)storageDir {
    return self->_storageDir;
}

// [0x048120..0x048124]
- (void)setStorageDir:(id)storageDir {
    self->_storageDir = storageDir;
    return;
}

// [0x048124..0x048128]
- (id)namedImageCache {
    return self->_namedImageCache;
}

// [0x048128..0x048144]
- (void)setNamedImageCache:(id)namedImageCache {
    self->_namedImageCache = namedImageCache;
    return;
}

// [0x048144..0x048148]
- (id)wallpaperCache {
    return self->_wallpaperCache;
}

// [0x048148..0x048164]
- (void)setWallpaperCache:(id)wallpaperCache {
    self->_wallpaperCache = wallpaperCache;
    return;
}

// [0x048164..0x048168]
- (id)cachedCustomTextColor {
    return self->_cachedCustomTextColor;
}

// [0x048168..0x048184]
- (void)setCachedCustomTextColor:(id)cachedCustomTextColor {
    self->_cachedCustomTextColor = cachedCustomTextColor;
    return;
}

// [0x048184..0x048188]
- (id)cachedCustomTextColorHex {
    return self->_cachedCustomTextColorHex;
}

// [0x048188..0x04818c]
- (void)setCachedCustomTextColorHex:(id)cachedCustomTextColorHex {
    self->_cachedCustomTextColorHex = cachedCustomTextColorHex;
    return;
}

// [0x04818c..0x048190]
- (id)cachedBentoUnreadColor {
    return self->_cachedBentoUnreadColor;
}

// [0x048190..0x0481ac]
- (void)setCachedBentoUnreadColor:(id)cachedBentoUnreadColor {
    self->_cachedBentoUnreadColor = cachedBentoUnreadColor;
    return;
}

// [0x0481ac..0x0481b0]
- (id)cachedChatNicknameColor {
    return self->_cachedChatNicknameColor;
}

// [0x0481b0..0x0481cc]
- (void)setCachedChatNicknameColor:(id)cachedChatNicknameColor {
    self->_cachedChatNicknameColor = cachedChatNicknameColor;
    return;
}

// [0x0481cc..0x0481d0]
- (id)zoneColorCache {
    return self->_zoneColorCache;
}

// [0x0481d0..0x0481ec]
- (void)setZoneColorCache:(id)zoneColorCache {
    self->_zoneColorCache = zoneColorCache;
    return;
}

// [0x0481ec..0x0481f4]
- (BOOL)globalFontScaleLoaded {
    return self->_globalFontScaleLoaded;
}

// [0x0481f4..0x0481fc]
- (void)setGlobalFontScaleLoaded:(BOOL)globalFontScaleLoaded {
    self->_globalFontScaleLoaded = globalFontScaleLoaded;
    return;
}

// [0x0481fc..0x048204]
- (double)cachedGlobalFontScale {
    return self->_cachedGlobalFontScale;
}

// [0x048204..0x04820c]
- (void)setCachedGlobalFontScale:(double)cachedGlobalFontScale {
    self->_cachedGlobalFontScale = cachedGlobalFontScale;
    return;
}

// [0x04820c..0x048214]
- (BOOL)customFontRegistered {
    return self->_customFontRegistered;
}

// [0x048214..0x04821c]
- (void)setCustomFontRegistered:(BOOL)customFontRegistered {
    self->_customFontRegistered = customFontRegistered;
    return;
}


// [0x048764..0x0487b0]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88cf10 != -1) goto label_0x048798;

label_0x048780: ;
    return g_data_0x88cf08;

label_0x048798: ;
    r1 = DYCallSDK(dispatch_once, 0x88cf10, __global_block_0x048820);
    goto label_0x048780;
    return (id)DYVal();
}

// [0x0487b0..0x0487b4]
+ (id)playbackSections {
    return NSArray0__struct;
}

// [0x0487b4..0x0487c0]
+ (id)displayNameForChatInputBarStyle:(NSInteger)displayNameForChatInputBarStyle {
    return @"头像三段液态胶囊";
}

// [0x0487c0..0x0487cc]
+ (id)configurableProfileTabTitles {
    return @[@"作品", @"日常", @"推荐", @"收藏", @"喜欢", @"足迹"];
}

// [0x0487cc..0x0487d8]
+ (id)defaultBoardModuleOrder {
    return @[@(9007199261271543), @(0x8007f0), @(0x800850), @(9007199261271543), @(0x800880)];
}

// [0x0487d8..0x0487fc]
+ (id)displayNameForTypographyZone:(NSInteger)displayNameForTypographyZone {
    if (displayNameForTypographyZone > 7) goto label_0x0487f0;
    return DYVal(0x73a030)[displayNameForTypographyZone];

label_0x0487f0: ;
    return @"文字";
}

// [0x0487fc..0x048820]
+ (id)groupNameForTypographyZone:(NSInteger)groupNameForTypographyZone {
    if (groupNameForTypographyZone > 6) goto label_0x048814;
    return DYVal(0x73a070)[groupNameForTypographyZone];

label_0x048814: ;
    return @"顶部通知横幅";
}

@end
