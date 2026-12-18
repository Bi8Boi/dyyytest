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
    if (((*v0) - 0x30) hi 9) goto label_0x0386fc;
    if (((*v0) - 0x30) != 9) goto label_0x0386d4;

label_0x0386fc: ;
    v1[v8] = w10;

label_0x038700: ;
    if ((*v0) == 32) goto label_0x03871c;
    if ((*v0) == 45) goto label_0x03871c;
    if ((*v0) != 0x5f) goto label_0x038724;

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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"TKKSConfigDidChangeNotification" object:arg0[0x20]];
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
    r1 = DY_SDK_CALL(UIImageJPEGRepresentation, arg0[0x20], arg1, arg2, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x048314;
    r3 = [(id)r1 writeToFile:arg0[0x28] atomically:1];
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, arg0[0x28], 1);
    return r1;

label_0x048314: ;
    return (DYVal)DYVal();
}

// [0x048358..0x048388]
DYVal hook_or_fn_0x048358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] notifyChange];
    if (!arg0[0x28]) goto label_0x048380;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x048380: ;
    return v0;
}

// [0x048388..0x04838c]
DYVal hook_or_fn_0x048388(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] drawInRect:arg2];
}

// [0x04838c..0x048390]
DYVal hook_or_fn_0x04838c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] drawInRect:arg2];
}

// [0x048390..0x0483ac]
DYVal hook_or_fn_0x048390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] drawInRect:arg2];
}

// [0x0483ac..0x048414] // GlobalBlock struct @ 0x739fc8 | Refs: NSDateFormatter, NSLocale
DYVal __global_block_invoke_0x0483ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [[NSDateFormatter alloc] init];
    g_data_0x88cf18 = r1;
    r2 = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    r3 = [(id)g_data_0x88cf18 setLocale:r2];
    return [(id)g_data_0x88cf18 setDateFormat:@"yyyy-MM-dd"];
}

// [0x048414..0x048420]
DYVal hook_or_fn_0x048414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x048420(arg0, arg1, arg2, arg3);
}

// [0x048420..0x048484]
DYVal hook_or_fn_0x048420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg0 objectForKey:arg1];
    if (!r1) goto label_0x048470;
    r2 = [(id)arg0 doubleForKey:arg1];
    return arg0;

label_0x048470: ;
    return (DYVal)DYVal();
}

// [0x048484..0x0484f0]
DYVal hook_or_fn_0x048484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg0 objectForKey:arg1];
    if (!r1) goto label_0x0484d4;
    r2 = [(id)arg0 doubleForKey:arg1];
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
    r1 = [(id)arg0 valueForKey:@"hasUnreadDot"];
    r2 = [(id)r1 boolValue];
    r3 = [(id)arg0 valueForKey:@"unreadCount"];
    r4 = [(id)r3 integerValue];
    return ((cond > 0) ? r4 : r2);
}

// [0x04855c..0x0485a8] // Refs: NSString
DYVal hook_or_fn_0x04855c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (arg0 hi 3) goto label_0x04859c;
    r1 = [NSString stringWithFormat:@"_s%ld"];
    return r1;

label_0x04859c: ;
    return @"";
}

// [0x0485a8..0x0486ac] // Refs: NSCharacterSet, NSFileManager
DYVal hook_or_fn_0x0485a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 stringByAppendingPathComponent:@"DYinsRailIcons"];
    r4 = [NSFileManager defaultManager];
    r5 = [(id)r4 createDirectoryAtPath:r3 withIntermediateDirectories:1 attributes:0 error:0];
    r6 = [NSCharacterSet characterSetWithCharactersInString:@"/\\:?%*|\"<>"];
    r7 = [(id)arg0 componentsSeparatedByCharactersInSet:r6];
    r8 = [(id)r7 componentsJoinedByString:@"_"];
    r9 = [(id)r8 stringByAppendingPathExtension:@"png"];
    r10 = [(id)r3 stringByAppendingPathComponent:r9];
    return r10;
}

// [0x0486ac..0x048764] // Refs: NSScanner, UIColor
DYVal hook_or_fn_0x0486ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0xc;
    DYVal v4, v5;
    r1 = [(id)arg0 hasPrefix:@"#"];
    if (!(r1 & 1)) goto label_0x0486e8;
    r2 = [(id)arg0 substringFromIndex:1];
    goto label_0x0486f0;
    r3 = [NSScanner scannerWithString:((arg0 == 0) ? @"" : arg0)];
    r4 = [(id)arg0 length];
    if (r4 != 6) goto label_0x048748;
    r5 = [(id)r3 scanHexInt:&local_0xc];
    if (!r5) goto label_0x048748;
    r6 = [UIColor colorWithRed:&local_0xc green:arg3 blue:v4 alpha:v5];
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
    r1 = [[TKKSConfig alloc] init];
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
    r1 = DY_SDK_CALL(CGRectGetHeight);
    r2 = DY_SDK_CALL(CGRectGetMinY, r1);
    r3 = DY_SDK_CALL(CGRectGetHeight, r2);
    r4 = DY_SDK_CALL(CGRectGetMidY, r3);
    if (!arg1) goto label_0x0489a8;

label_0x04895c: ;
    *((*arg0) + 0x28) = d9;
    r5 = DY_SDK_CALL(CGRectGetMidX);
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
    r1 = [super init];
    if (!r1) goto label_0x0388b8;
    r2 = NSUserDefaults.standardUserDefaults;
    *(r1 + 0x78) = r2;
    r3 = [[NSCache alloc] init];
    *(r1 + 0x88) = r3;
    r4 = [r1[0x88] setCountLimit:40];
    r5 = [[NSCache alloc] init];
    *(r1 + 0x90) = r5;
    r6 = [r1[0x90] setCountLimit:8];
    r7 = [NSMutableDictionary dictionary];
    *(r1 + 0xb8) = r7;
    *(r1 + 0x58) = 1;
    r8 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1);
    r9 = [(id)r8 firstObject];
    r10 = [(id)r9 stringByAppendingPathComponent:@"TukiKingskinAssets"];
    *(r1 + 0x80) = r10;
    r11 = [NSFileManager defaultManager];
    r12 = [(id)r11 createDirectoryAtPath:r1[0x80] withIntermediateDirectories:1 attributes:0 error:0];
    r13 = [(id)r1 registerDefaultsIfNeeded];
    r14 = [r1[0x78] integerForKey:@"tkks.chat.style.v1"];
    if (r14 == (((r14 - 3) != 3) ? ((r14 == 2) ? r14 : 0) : (0 + 1))) goto label_0x03888c;
    r15 = [r1[0x78] setInteger:(((r14 - 3) != 3) ? ((r14 == 2) ? r14 : 0) : (0 + 1)) forKey:@"tkks.chat.style.v1"];

label_0x03888c: ;
    r16 = [r1[0x78] integerForKey:@"tkks.profile.mode"];
    if (r16 != 2) goto label_0x0388ac;
    r17 = [r1[0x78] setInteger:1 forKey:@"tkks.profile.mode"];

label_0x0388ac: ;
    r18 = [(id)r1 loadPersistedCustomFontIfNeeded];

label_0x0388b8: ;
    return r1;
}

// [0x0388c4..0x038e1c] // Keys: tkks.bento.unreadAccentColorHex.v1, tkks.typography.fontDisplay.v1, tkks.typography.fontFile.v1, tkks.typography.fontPSName.v1
- (void)registerDefaultsIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x240, local_0x8;
    DYVal stack_chk_guard;
    r1 = [self sectionKey:0];
    r2 = [self sectionKey:1];
    r3 = [self sectionKey:2];
    r4 = [self sectionKey:3];
    r5 = [NSDictionary dictionaryWithObjects:&local_0x240 forKeys:&local_0x8 count:71];
    r6 = [self[0x78] registerDefaults:r5];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x038e18;
    return;

label_0x038e18: ;
    return;
}

// [0x038e1c..0x038e40]
- (id)sectionKey:(NSInteger)sectionKey {
    DYVal r1;
    r1 = [NSString stringWithFormat:@"%@%ld"];
    return r1;
}

// [0x038e40..0x038e84] // Keys: tkks.enabled
- (BOOL)enabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x038e7c;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"tkks.enabled"];

label_0x038e7c: ;
    return v0;
}

// [0x038e84..0x038ec4] // Keys: tkks.enabled
- (void)setEnabled:(BOOL)enabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:enabled forKey:@"tkks.enabled"];
    [self notifyChange];
    return;
}

// [0x038ec4..0x038efc] // Keys: tkks.msg.hideBuiltinGroups.v1
- (BOOL)hideBuiltinMessageGroups {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.msg.hideBuiltinGroups.v1"];
    return r2;
}

// [0x038efc..0x038f54] // Keys: tkks.msg.hideBuiltinGroups.v1
- (void)setHideBuiltinMessageGroups:(BOOL)hideBuiltinMessageGroups {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = [self hideBuiltinMessageGroups];
    if (hideBuiltinMessageGroups == r1) goto label_0x038f4c;
    r2 = [self defaults];
    r3 = [(id)r2 setBool:hideBuiltinMessageGroups forKey:@"tkks.msg.hideBuiltinGroups.v1"];
    [self notifyChange];
    return;

label_0x038f4c: ;
    return;
}

// [0x038f54..0x038fd0]
- (BOOL)messageGroupingEnabled {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks_message_grouping_enabled_v1"];
    if (!r2) goto label_0x038fc4;
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:@"tkks_message_grouping_enabled_v1"];
    goto label_0x038fc8;

label_0x038fc4: ;

label_0x038fc8: ;
    return v0;
}

// [0x038fd0..0x039028]
- (void)setMessageGroupingEnabled:(BOOL)messageGroupingEnabled {
    DYVal r1, r2, r3;
    r1 = [self messageGroupingEnabled];
    if (messageGroupingEnabled == r1) goto label_0x039020;
    r2 = [self defaults];
    r3 = [(id)r2 setBool:messageGroupingEnabled forKey:@"tkks_message_grouping_enabled_v1"];
    [self notifyChange];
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
    r1 = [self defaults];
    r2 = [(id)r1 arrayForKey:@"tkks_message_filter_order_v1"];
    r3 = [NSMutableArray array];
    r4 = [NSMutableSet set];
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x03914c;

label_0x0390a4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0390b4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r7 = [NSNumber class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r7);
    if (!(r8 & 1)) goto label_0x039138;
    r9 = [(*v8)[0] integerValue];
    if (r9 hi 3) goto label_0x039138;
    r10 = [NSNumber numberWithInteger:r9];
    r11 = [(id)r4 containsObject:r10];
    if ((r11 & 1)) goto label_0x039138;
    r12 = [NSNumber numberWithInteger:r9];
    r13 = [(id)r4 addObject:r12];
    r14 = [NSNumber numberWithInteger:r9];
    r15 = [(id)r3 addObject:r14];
    if ((0 + 1) < r5) goto label_0x0390a8;
    r16 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r16) goto label_0x0390a4;

label_0x039154: ;
    if (0 == 4) goto label_0x0391a4;
    r17 = [NSNumber numberWithInteger:0];
    r18 = [(id)r4 containsObject:r17];
    if ((r18 & 1)) goto label_0x03919c;
    r19 = [NSNumber numberWithInteger:0];
    r20 = [(id)r3 addObject:r19];

label_0x03919c: ;
    goto label_0x039154;
    r21 = [(id)r3 copy];
    if ((*stack_chk_guard) != v8) goto label_0x0391c8;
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
    r1 = [NSMutableArray array];
    r2 = [NSMutableSet set];
    r3 = [messageFilterOrder countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r3) goto label_0x0392d0;

label_0x039228: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x039238;
    r4 = DY_SDK_CALL(objc_enumerationMutation, messageFilterOrder);
    r5 = [NSNumber class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x0392bc;
    r7 = [(*v8)[0] integerValue];
    if (r7 hi 3) goto label_0x0392bc;
    r8 = [NSNumber numberWithInteger:r7];
    r9 = [(id)r2 containsObject:r8];
    if ((r9 & 1)) goto label_0x0392bc;
    r10 = [NSNumber numberWithInteger:r7];
    r11 = [(id)r2 addObject:r10];
    r12 = [NSNumber numberWithInteger:r7];
    r13 = [(id)r1 addObject:r12];
    if ((0 + 1) < r3) goto label_0x03922c;
    r14 = [messageFilterOrder countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r14) goto label_0x039228;

label_0x0392d8: ;
    if (0 == 4) goto label_0x03932c;
    r15 = [NSNumber numberWithInteger:0];
    r16 = [(id)r2 containsObject:r15];
    if ((r16 & 1)) goto label_0x039324;
    r17 = [NSNumber numberWithInteger:0];
    r18 = [(id)r1 addObject:r17];

label_0x039324: ;
    goto label_0x0392d8;
    r19 = [self defaults];
    r20 = [(id)r19 setObject:r1 forKey:@"tkks_message_filter_order_v1"];
    r21 = [self notifyChange];
    if ((*stack_chk_guard) != v8) goto label_0x039370;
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
    r1 = [@[@"全部", @"未读", @"置顶", @"群聊"] count];
    if (messageFilterTitleForTab >= r1) goto label_0x03942c;
    r2 = [NSString stringWithFormat:@"%@%ld"];
    r3 = [self defaults];
    r4 = [(id)r3 stringForKey:r2];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x039438;
    goto label_0x039454;

label_0x03942c: ;
    goto label_0x03945c;

label_0x039438: ;
    r8 = [@[@"全部", @"未读", @"置顶", @"群聊"] objectAtIndexedSubscript:@""];

label_0x03945c: ;
    return r8;

label_0x039454: ;
    return (id)DYVal();
}

// [0x039468..0x039530]
- (void)setMessageFilterTitle:(id)messageFilterTitle forTab:(NSInteger)forTab {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2;
    if (forTab ls 3) goto label_0x039474;
    return;

label_0x039474: ;
    r1 = [NSString stringWithFormat:@"%@%ld"];
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [(id)v2 stringByTrimmingCharactersInSet:r2];
    r4 = [(id)r3 length];
    r5 = [(id)v0 defaults];
    if (!r4) goto label_0x039514;
    r6 = [(id)r5 setObject:r3 forKey:r1];
    goto label_0x039518;
    r7 = [(id)r6 removeObjectForKey:r1];
    r8 = [(id)v0 notifyChange];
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
    r1 = [self defaults];
    r2 = [(id)r1 arrayForKey:@"tkks_custom_message_groups_v1"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"tkks_custom_message_groups_v1");
    if (!(r4 & 1)) goto label_0x039624;
    r5 = [NSMutableArray array];
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r6) goto label_0x039610;

label_0x0395b0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0395c0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if (!(r9 & 1)) goto label_0x0395fc;
    r10 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"id");
    if (!(r12 & 1)) goto label_0x0395fc;
    r13 = [(id)r5 addObject:(*v8)[0]];
    if ((0 + 1) < r6) goto label_0x0395b4;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r14) goto label_0x0395b0;
    r15 = [(id)r5 copy];
    goto label_0x039628;
    if ((*stack_chk_guard) != (*v8)) goto label_0x039640;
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
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((customMessageGroups == 0) ? NSArray0__struct : customMessageGroups) forKey:@"tkks_custom_message_groups_v1"];
    [self notifyChange];
    return;
}

// [0x039688..0x039938]
- (id)messageSectionOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x0, local_0x100, local_0x180, local_0x200, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSMutableSet setWithArray:@[@"special", @"pinned", @"friends", @"groups", @"system"]];
    r2 = [NSMutableArray array];
    r3 = [self customMessageGroups];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x039768;

label_0x03970c: ;

label_0x039710: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x039720;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x039720: ;
    r6 = [v8[0] objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x03974c;
    r8 = [(id)r1 addObject:r6];
    r9 = [(id)r2 addObject:r6];
    if ((0 + 1) < r4) goto label_0x039710;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x03970c;
    r11 = [self defaults];
    r12 = [(id)r11 arrayForKey:@"tkks_message_section_order_v1"];
    r13 = [NSMutableArray array];
    r14 = [NSMutableSet set];
    r15 = [(id)r12 countByEnumeratingWithState:&local_0x80 objects:&local_0x200 count:16];
    if (!r15) goto label_0x039840;

label_0x0397e0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0397f0;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r17 = [NSString class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r17);
    if (!(r18 & 1)) goto label_0x039828;
    r19 = [(id)r1 containsObject:(*v8)[0]];
    if (!r19) goto label_0x039824;
    r20 = [(id)r14 containsObject:(*v8)[0]];
    if ((r20 & 1)) goto label_0x039824;
    r21 = [(id)r14 addObject:(*v8)[0]];
    r22 = [(id)r13 addObject:(*v8)[0]];
    if ((0 + 1) < r15) goto label_0x0397e4;
    r23 = [(id)r12 countByEnumeratingWithState:&local_0x80 objects:&local_0x200 count:16];
    if (r23) goto label_0x0397e0;
    r24 = [@[@"special", @"pinned", @"friends", @"groups", @"system"] countByEnumeratingWithState:&local_0x40 objects:&local_0x180 count:16];
    if (!r24) goto label_0x0398b0;

label_0x03986c: ;
    if ((*v8) == (*(*v8))) goto label_0x03987c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, @[@"special", @"pinned", @"friends", @"groups", @"system"]);

label_0x03987c: ;
    r26 = [(id)r14 containsObject:v8[0]];
    if ((r26 & 1)) goto label_0x039898;
    r27 = [(id)r14 addObject:v8[0]];
    r28 = [(id)r13 addObject:v8[0]];
    if ((0 + 1) < r24) goto label_0x039870;
    r29 = [@[@"special", @"pinned", @"friends", @"groups", @"system"] countByEnumeratingWithState:&local_0x40 objects:&local_0x180 count:16];
    if (r29) goto label_0x03986c;
    r30 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x100 count:16];
    if (!r30) goto label_0x039900;

label_0x0398c4: ;
    if ((*v8) == (*v8)) goto label_0x0398d4;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r32 = [(id)r14 containsObject:(*v8)[0]];
    if ((r32 & 1)) goto label_0x0398e8;
    r33 = [(id)r14 addObject:(*v8)[0]];
    r34 = [(id)r13 addObject:(*v8)[0]];
    if ((0 + 1) < r30) goto label_0x0398c8;
    r35 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x100 count:16];
    if (r35) goto label_0x0398c4;
    r36 = [(id)r13 copy];
    if ((*stack_chk_guard) != (*v8)) goto label_0x039934;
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
    r1 = [NSMutableArray array];
    r2 = [NSMutableSet set];
    r3 = [messageSectionOrder countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x0399dc;

label_0x03998c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03999c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, messageSectionOrder);
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x0399c8;
    r7 = [(*v8)[0] length];
    if (!r7) goto label_0x0399c8;
    r8 = [(id)r2 containsObject:(*v8)[0]];
    if ((r8 & 1)) goto label_0x0399c8;
    r9 = [(id)r2 addObject:(*v8)[0]];
    r10 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r3) goto label_0x039990;
    r11 = [messageSectionOrder countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x03998c;
    r12 = [self defaults];
    r13 = [(id)r12 setObject:r1 forKey:@"tkks_message_section_order_v1"];
    r14 = [self notifyChange];
    if ((*stack_chk_guard) != (*v8)) goto label_0x039a24;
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
    r1 = messageSectionTitleForId.length;
    if (!r1) goto label_0x039ac4;
    r2 = [messageSectionTitleForId hasPrefix:@"custom_"];
    if (!r2) goto label_0x039acc;
    r3 = [self customMessageGroups];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x039ab8;

label_0x039a74: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x039a84;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 isEqualToString:messageSectionTitleForId];
    if (r7) goto label_0x039b44;
    if ((0 + 1) < r4) goto label_0x039a78;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x039a74;
    goto label_0x039c14;
    goto label_0x039c14;
    r9 = [@"tkks_message_section_name_v1_" stringByAppendingString:messageSectionTitleForId];
    r10 = [@"id" defaults];
    r11 = [(id)r10 stringForKey:r9];
    r12 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r13 = [(id)r11 stringByTrimmingCharactersInSet:r12];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x039b9c;
    goto label_0x039c08;
    r15 = [(id)r11 objectForKeyedSubscript:@"name"];
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, @"name", &local_0x48);
    if (!(r17 & 1)) goto label_0x039b80;
    r18 = [(id)r11 objectForKeyedSubscript:@"name"];
    r19 = [(id)r18 length];
    goto label_0x039c0c;

label_0x039b9c: ;
    r20 = [messageSectionTitleForId isEqualToString:@"special"];
    if (!(r20 & 1)) goto label_0x039bb8;
    goto label_0x039c08;
    r21 = [messageSectionTitleForId isEqualToString:@"pinned"];
    if (!(r21 & 1)) goto label_0x039bcc;
    goto label_0x039c08;
    r22 = [messageSectionTitleForId isEqualToString:@"friends"];
    if (!(r22 & 1)) goto label_0x039be0;
    goto label_0x039c08;
    r23 = [messageSectionTitleForId isEqualToString:@"groups"];
    if (!(r23 & 1)) goto label_0x039bf4;
    goto label_0x039c08;
    r24 = [messageSectionTitleForId isEqualToString:@"system"];
    if (!(r24 & 1)) goto label_0x039b3c;

label_0x039c08: ;

label_0x039c0c: ;
    if ((*stack_chk_guard) != v8) goto label_0x039c2c;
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
    r1 = forId.length;
    if (!r1) goto label_0x039cf0;
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [messageSectionTitle stringByTrimmingCharactersInSet:r2];
    r4 = [forId hasPrefix:@"custom_"];
    if (!r4) goto label_0x039ca0;
    r5 = [(id)r3 length];
    r6 = [self updateCustomMessageGroupId:forId name:((r5 == 0) ? @"自定义分组" : r3) members:0];
    goto label_0x039cec;
    r7 = [@"tkks_message_section_name_v1_" stringByAppendingString:forId];
    r8 = [(id)r3 length];
    r9 = [self defaults];
    if (!r8) goto label_0x039cdc;
    r10 = [(id)r9 setObject:r3 forKey:r7];
    goto label_0x039ce0;
    r11 = [(id)r10 removeObjectForKey:r7];
    r12 = [self notifyChange];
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
    r1 = isSectionExpandedForId.length;
    if (!r1) goto label_0x039d30;
    r2 = [isSectionExpandedForId isEqualToString:@"pinned"];
    if (!r2) goto label_0x039d38;
    goto label_0x039d64;

label_0x039d30: ;
    goto label_0x039d6c;
    r3 = [isSectionExpandedForId isEqualToString:@"friends"];
    if (!r3) goto label_0x039d48;
    goto label_0x039d64;
    r4 = [isSectionExpandedForId isEqualToString:@"groups"];
    if (!r4) goto label_0x039d58;
    goto label_0x039d64;
    r5 = [isSectionExpandedForId isEqualToString:@"system"];
    if (!r5) goto label_0x039d7c;

label_0x039d64: ;
    r6 = [(id)v0 isSectionExpanded:v2];
    return r6;

label_0x039d7c: ;
    r7 = [@"tkks_message_section_exp_v1_" stringByAppendingString:isSectionExpandedForId];
    r8 = [(id)r6 defaults];
    r9 = [(id)r8 objectForKey:r7];
    if (!r9) goto label_0x039de0;
    r10 = [(id)r6 defaults];
    r11 = [(id)r10 boolForKey:r7];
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
    r1 = forId.length;
    if (!r1) goto label_0x039e54;
    r2 = [forId isEqualToString:@"pinned"];
    if (!r2) goto label_0x039e20;
    goto label_0x039e4c;
    r3 = [forId isEqualToString:@"friends"];
    if (!r3) goto label_0x039e30;
    goto label_0x039e4c;
    r4 = [forId isEqualToString:@"groups"];
    if (!r4) goto label_0x039e40;
    goto label_0x039e4c;
    r5 = [forId isEqualToString:@"system"];
    if (!r5) goto label_0x039e60;

label_0x039e4c: ;
    r6 = [(id)v0 setSection:v2 expanded:sectionExpanded];

label_0x039e54: ;
    return;

label_0x039e60: ;
    r7 = [@"tkks_message_section_exp_v1_" stringByAppendingString:forId];
    r8 = [self defaults];
    r9 = [(id)r8 setBool:sectionExpanded forKey:r7];
    r10 = [self notifyChange];
    goto label_0x039e54;

label_0x039e20: ;
label_0x039e30: ;
label_0x039e40: ;
    return;
}

// [0x039ea4..0x039edc]
- (BOOL)specialCareEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks_special_care_enabled_v1"];
    return r2;
}

// [0x039edc..0x039f1c]
- (void)setSpecialCareEnabled:(BOOL)specialCareEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:specialCareEnabled forKey:@"tkks_special_care_enabled_v1"];
    [self notifyChange];
    return;
}

// [0x039f1c..0x03a004]
- (id)specialCareMemberIDs {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self defaults];
    r2 = [(id)r1 arrayForKey:@"tkks_special_care_members_v1"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"tkks_special_care_members_v1");
    if (!(r4 & 1)) goto label_0x039fe4;
    r5 = [NSMutableArray array];
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x039fd4;

label_0x039f90: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x039fa0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if (!(r9 & 1)) goto label_0x039fc0;
    r10 = [(*v8)[0] length];
    if (!r10) goto label_0x039fc0;
    r11 = [(id)r5 addObject:(*v8)[0]];
    if ((0 + 1) < r6) goto label_0x039f94;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x039f90;
    r13 = [(id)r5 copy];
    goto label_0x039fe8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x03a000;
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
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((specialCareMemberIDs == 0) ? NSArray0__struct : specialCareMemberIDs) forKey:@"tkks_special_care_members_v1"];
    r3 = [((specialCareMemberIDs == 0) ? NSArray0__struct : specialCareMemberIDs) count];
    if (!r3) goto label_0x03a084;
    r4 = [self specialCareEnabled];
    if ((r4 & 1)) goto label_0x03a084;
    r5 = [self defaults];
    r6 = [(id)r5 setBool:1 forKey:@"tkks_special_care_enabled_v1"];
    r7 = [self notifyChange];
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
    r1 = [NSUUID UUID];
    r2 = [(id)r1 UUIDString];
    r3 = [(id)r2 substringToIndex:8];
    r4 = [NSString stringWithFormat:@"custom_%@"];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [name stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (r7) goto label_0x03a160;

label_0x03a160: ;
    r8 = [self customMessageGroups];
    r9 = [(id)r8 mutableCopy];
    r10 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r11 = [(id)r9 addObject:r10];
    r12 = [self defaults];
    r13 = [(id)r12 setObject:r9 forKey:@"tkks_custom_message_groups_v1"];
    r14 = [self messageSectionOrder];
    r15 = [(id)r14 mutableCopy];
    r16 = [(id)r15 containsObject:r4];
    if ((r16 & 1)) goto label_0x03a200;
    r17 = [(id)r15 addObject:r4];

label_0x03a200: ;
    r18 = [self defaults];
    r19 = [(id)r18 setObject:r15 forKey:@"tkks_message_section_order_v1"];
    r20 = [self notifyChange];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x03a250;
    return r4;

label_0x03a250: ;
    return (id)DYVal();
}

// [0x03a254..0x03a3a8]
- (void)updateCustomMessageGroupId:(id)updateCustomMessageGroupId name:(id)name members:(id)members {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = updateCustomMessageGroupId.length;
    if (!r1) goto label_0x03a394;
    r2 = [self customMessageGroups];
    r3 = [(id)r2 mutableCopy];
    r4 = [(id)r3 count];
    if (0 >= r4) goto label_0x03a36c;
    r5 = [(id)r3 objectAtIndexedSubscript:0];
    r6 = [(id)r5 objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 isEqualToString:updateCustomMessageGroupId];
    if (r7) goto label_0x03a2e8;
    goto label_0x03a2a4;
    r8 = [(id)r3 objectAtIndexedSubscript:(0 + 1)];
    r9 = [(id)r8 mutableCopy];
    if (!name) goto label_0x03a344;
    r10 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r11 = [name stringByTrimmingCharactersInSet:r10];
    r12 = [(id)r11 length];
    r13 = [(id)r9 setObject:((r12 == 0) ? @"自定义分组" : r11) forKeyedSubscript:@"name"];

label_0x03a344: ;
    if (!members) goto label_0x03a358;
    r14 = [(id)r9 setObject:members forKeyedSubscript:@"members"];
    r15 = [(id)r9 copy];
    r16 = [(id)r3 setObject:r15 atIndexedSubscript:(0 + 1)];

label_0x03a36c: ;
    r17 = [self defaults];
    r18 = [(id)r17 setObject:r3 forKey:@"tkks_custom_message_groups_v1"];
    r19 = [self notifyChange];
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
    r1 = deleteCustomMessageGroupId.length;
    if (!r1) goto label_0x03a4a8;
    r2 = [self customMessageGroups];
    r3 = [(id)r2 mutableCopy];
    r4 = [(id)r3 count];

label_0x03a3f0: ;
    if (r4 <= 0) goto label_0x03a438;
    r5 = [(id)r3 objectAtIndexedSubscript:(r4 - 1)];
    r6 = [(id)r5 objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 isEqualToString:deleteCustomMessageGroupId];
    if (!r7) goto label_0x03a3f0;
    r8 = [(id)r3 removeObjectAtIndex:(r4 - 1)];
    goto label_0x03a3f0;

label_0x03a438: ;
    r9 = [self defaults];
    r10 = [(id)r9 setObject:r3 forKey:@"tkks_custom_message_groups_v1"];
    r11 = [self messageSectionOrder];
    r12 = [(id)r11 mutableCopy];
    r13 = [(id)r12 removeObject:deleteCustomMessageGroupId];
    r14 = [self defaults];
    r15 = [(id)r14 setObject:r12 forKey:@"tkks_message_section_order_v1"];
    r16 = [self notifyChange];

label_0x03a4a8: ;
    return;
}

// [0x03a4b4..0x03a4f8] // Keys: tkks.inAppBanner.glassEnabled
- (BOOL)inAppBannerGlassEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x03a4f0;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"tkks.inAppBanner.glassEnabled"];

label_0x03a4f0: ;
    return v0;
}

// [0x03a4f8..0x03a538] // Keys: tkks.inAppBanner.glassEnabled
- (void)setInAppBannerGlassEnabled:(BOOL)inAppBannerGlassEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:inAppBannerGlassEnabled forKey:@"tkks.inAppBanner.glassEnabled"];
    [self notifyChange];
    return;
}

// [0x03a538..0x03a57c] // Keys: tkks.chat.glassEnabled.v1
- (BOOL)chatGlassEnabled {
    DYVal r1, r2, r3;
    DYVal v0, v1;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x03a574;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"tkks.chat.glassEnabled.v1"];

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
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatMessageStyleEnabled forKey:@"tkks.chat.messageStyle.enabled"];
    [self notifyChange];
    return;
}

// [0x03a5c0..0x03a624] // Keys: tkks.chat.glassEnabled.v1, tkks.chat.messageStyle.enabled
- (void)setChatGlassEnabled:(BOOL)chatGlassEnabled {
    DYVal r1, r2, r3, r4;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatGlassEnabled forKey:@"tkks.chat.glassEnabled.v1"];
    r3 = [self defaults];
    r4 = [(id)r3 setBool:chatGlassEnabled forKey:@"tkks.chat.messageStyle.enabled"];
    [self notifyChange];
    return;
}

// [0x03a624..0x03a66c] // Keys: tkks.chat.style.v1
- (NSInteger)chatStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.chat.style.v1"];
    return (((r2 - 3) != 3) ? ((r2 == 2) ? r2 : 0) : (0 + 1));
}

// [0x03a66c..0x03a6bc] // Keys: tkks.chat.style.v1
- (void)setChatStyle:(NSInteger)chatStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:(((chatStyle - 3) != 3) ? ((chatStyle == 2) ? chatStyle : 0) : (0 + 1)) forKey:@"tkks.chat.style.v1"];
    [self notifyChange];
    return;
}

// [0x03a6bc..0x03a734]
- (BOOL)telegramBool:(id)telegramBool default:(BOOL)default_2 {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:telegramBool];
    if (!r2) goto label_0x03a71c;
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:telegramBool];
    return r4;

label_0x03a71c: ;
    return (BOOL)DYVal();
}

// [0x03a734..0x03a778]
- (void)setTelegramBool:(BOOL)telegramBool key:(id)key {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:telegramBool forKey:key];
    [self notifyChange];
    return;
}

// [0x03a778..0x03a800]
- (double)telegramFloat:(id)telegramFloat default:(double)default_2 min:(double)min max:(double)max {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:telegramFloat];
    if (!r2) goto label_0x03a7f0;
    r3 = [self defaults];
    r4 = [(id)r3 doubleForKey:telegramFloat];
    return telegramFloat;

label_0x03a7f0: ;
    return (double)DYVal();
}

// [0x03a800..0x03a870]
- (void)setTelegramFloat:(double)telegramFloat key:(id)key min:(double)min max:(double)max {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:telegramFloat forKey:key];
    [self notifyChange];
    return;
}

// [0x03a870..0x03a8f8]
- (NSInteger)telegramInt:(id)telegramInt default:(NSInteger)default_2 min:(NSInteger)min max:(NSInteger)max {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:telegramInt];
    if (!r2) goto label_0x03a8e8;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:telegramInt];
    return ((min > ((max < r4) ? max : r4)) ? min : ((max < r4) ? max : r4));

label_0x03a8e8: ;
    return (NSInteger)DYVal();
}

// [0x03a8f8..0x03a964]
- (void)setTelegramInt:(NSInteger)telegramInt key:(id)key min:(NSInteger)min max:(NSInteger)max {
    DYVal r1, r3, tmp2;
    r1 = [self defaults];
    tmp2 = ((min > ((max < telegramInt) ? max : telegramInt)) ? min : ((max < telegramInt) ? max : telegramInt));
    r3 = [(id)r1 setInteger:tmp2 forKey:key];
    [self notifyChange];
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
    r1 = [self telegramInt:@"tkks.chat.tg.avatarShape" default:9 min:0 max:14];
    return ((r1 < 2) ? 9 : ((r1 > 4) ? r1 : 4));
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
    return [self telegramFloat:@"tkks.chat.tg.avatarSize" default:v3 min:v4 max:v5];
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
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.chat.tg.avatarAlign.v2"];
    if (!(r2 & 1)) goto label_0x03aaa4;
    return [self telegramInt:@"tkks.chat.tg.avatarAlign" default:0 min:0 max:3];

label_0x03aaa4: ;
    r3 = [self defaults];
    r4 = [(id)r3 objectForKey:@"tkks.chat.tg.avatarAlign"];
    if (!r4) goto label_0x03aafc;
    r5 = [self defaults];
    r6 = [(id)r5 integerForKey:@"tkks.chat.tg.avatarAlign"];
    goto label_0x03ab00;

label_0x03aafc: ;
    r7 = [self defaults];
    r8 = [(id)r7 setInteger:((0 != 1) ? ((0 == 2) ? 3 : 0) : (0 + 1)) forKey:@"tkks.chat.tg.avatarAlign"];
    r9 = [self defaults];
    r10 = [(id)r9 setBool:1 forKey:@"tkks.chat.tg.avatarAlign.v2"];
    return ((0 != 1) ? ((0 == 2) ? 3 : 0) : (0 + 1));

label_0x03ab00: ;
    return (NSInteger)DYVal();
}

// [0x03ab70..0x03abc8] // Keys: tkks.chat.tg.avatarAlign, tkks.chat.tg.avatarAlign.v2
- (void)setTelegramAvatarAlign:(NSInteger)telegramAvatarAlign {
    DYVal r1, r2;
    DYVal v2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:1 forKey:@"tkks.chat.tg.avatarAlign.v2"];
    [self setTelegramInt:telegramAvatarAlign key:@"tkks.chat.tg.avatarAlign" min:0 max:3];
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
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.chat.tg.headerColor"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x03ac74..0x03acc0] // Keys: tkks.chat.tg.headerColor
- (void)setTelegramHeaderColorHex:(id)telegramHeaderColorHex {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((telegramHeaderColorHex == 0) ? @"" : telegramHeaderColorHex) forKey:@"tkks.chat.tg.headerColor"];
    [self notifyChange];
    return;
}

// [0x03acc0..0x03acf8]
- (id)telegramHeaderColor {
    DYVal r1, r2;
    r1 = [self telegramHeaderColorHex];
    r2 = hook_or_fn_0x0486ac(r1);
    return r2;
}

// [0x03acf8..0x03ad20] // Keys: tkks.chat.tg.groupSpacing
- (double)telegramGroupSpacing {
    DYVal v3, v4, v5;
    return [self telegramFloat:@"tkks.chat.tg.groupSpacing" default:v3 min:v4 max:v5];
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
    return [self telegramFloat:@"tkks.chat.tg.bubbleMargin" default:v3 min:v4 max:v5];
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
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.chat.tg.smallTimeColor"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x03ae38..0x03ae84] // Keys: tkks.chat.tg.smallTimeColor
- (void)setTelegramSmallTimeColorHex:(id)telegramSmallTimeColorHex {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((telegramSmallTimeColorHex == 0) ? @"" : telegramSmallTimeColorHex) forKey:@"tkks.chat.tg.smallTimeColor"];
    [self notifyChange];
    return;
}

// [0x03ae84..0x03aebc]
- (id)telegramSmallTimeColor {
    DYVal r1, r2;
    r1 = [self telegramSmallTimeColorHex];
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
    return [self telegramFloat:@"tkks.chat.tg.namePillAlpha" default:v3 min:v4 max:v5];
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
    return [self telegramFloat:@"tkks.chat.tg.railBtn" default:v3 min:v4 max:v5];
}

// [0x03af7c..0x03afa0] // Keys: tkks.chat.tg.railBtn
- (void)setTelegramRailButtonSize:(double)telegramRailButtonSize {
    DYVal v3, v4, v5;
    [self setTelegramFloat:@"tkks.chat.tg.railBtn" key:v3 min:v4 max:v5];
    return;
}

// [0x03afa0..0x03afc0] // Keys: tkks.chat.tg.railAlpha
- (double)telegramRailAlpha {
    DYVal v3, v4, v5;
    return [self telegramFloat:@"tkks.chat.tg.railAlpha" default:v3 min:v4 max:v5];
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
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.comment.style.v1"];
    return ((r2 hi 3) ? 0 : r2);
}

// [0x03b048..0x03b090] // Keys: tkks.comment.style.v1
- (void)setCommentStyle:(NSInteger)commentStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((commentStyle hi 3) ? 0 : commentStyle) forKey:@"tkks.comment.style.v1"];
    [self notifyChange];
    return;
}

// [0x03b090..0x03b0c8] // Keys: tkks.home.glassEnabled.v1
- (BOOL)homeGlassEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.home.glassEnabled.v1"];
    return r2;
}

// [0x03b0c8..0x03b1c4] // Keys: tkks.home.glassEnabled.v1, tkks.home.rail.collapse, tkks.home.rail.glass
- (void)setHomeGlassEnabled:(BOOL)homeGlassEnabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.home.rail.collapse"];
    if (r2) goto label_0x03b138;
    r3 = [self defaults];
    r4 = [self homeGlassEnabled];
    r5 = [(id)r3 setBool:r4 forKey:@"tkks.home.rail.collapse"];

label_0x03b138: ;
    r6 = [self defaults];
    r7 = [(id)r6 objectForKey:@"tkks.home.rail.glass"];
    if (r7) goto label_0x03b194;
    r8 = [self defaults];
    r9 = [self homeGlassEnabled];
    r10 = [(id)r8 setBool:r9 forKey:@"tkks.home.rail.glass"];

label_0x03b194: ;
    r11 = [self defaults];
    r12 = [(id)r11 setBool:homeGlassEnabled forKey:@"tkks.home.glassEnabled.v1"];
    [self notifyChange];
    return;
}

// [0x03b1c4..0x03b24c] // Keys: tkks.home.rail.collapse
- (BOOL)homeRailAutoCollapse {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.home.rail.collapse"];
    if (!r2) goto label_0x03b22c;
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:@"tkks.home.rail.collapse"];
    goto label_0x03b238;

label_0x03b22c: ;
    r5 = [(id)r4 homeGlassEnabled];
    return r5;

label_0x03b238: ;
    return (BOOL)DYVal();
}

// [0x03b24c..0x03b28c] // Keys: tkks.home.rail.collapse
- (void)setHomeRailAutoCollapse:(BOOL)homeRailAutoCollapse {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:homeRailAutoCollapse forKey:@"tkks.home.rail.collapse"];
    [self notifyChange];
    return;
}

// [0x03b28c..0x03b318] // Keys: tkks.home.rail.collapseSec
- (NSInteger)homeRailAutoCollapseSeconds {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.home.rail.collapseSec"];
    if (!r2) goto label_0x03b30c;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"tkks.home.rail.collapseSec"];
    goto label_0x03b310;

label_0x03b30c: ;

label_0x03b310: ;
    return v0;
}

// [0x03b318..0x03b36c] // Keys: tkks.home.rail.collapseSec
- (void)setHomeRailAutoCollapseSeconds:(NSInteger)homeRailAutoCollapseSeconds {
    DYVal r2, r3, tmp1;
    tmp1 = ((((homeRailAutoCollapseSeconds > 1) ? homeRailAutoCollapseSeconds : (0 + 1)) < 30) ? ((homeRailAutoCollapseSeconds > 1) ? homeRailAutoCollapseSeconds : (0 + 1)) : 30);
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:tmp1 forKey:@"tkks.home.rail.collapseSec"];
    [self notifyChange];
    return;
}

// [0x03b36c..0x03b3f4] // Keys: tkks.home.rail.glass
- (BOOL)homeRailGlassEnabled {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.home.rail.glass"];
    if (!r2) goto label_0x03b3d4;
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:@"tkks.home.rail.glass"];
    goto label_0x03b3e0;

label_0x03b3d4: ;
    r5 = [(id)r4 homeGlassEnabled];
    return r5;

label_0x03b3e0: ;
    return (BOOL)DYVal();
}

// [0x03b3f4..0x03b458] // Keys: tkks.home.rail.glass, tkks.home.rail.glassPerItem
- (void)setHomeRailGlassEnabled:(BOOL)homeRailGlassEnabled {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:homeRailGlassEnabled forKey:@"tkks.home.rail.glass"];
    if ((homeRailGlassEnabled & 1)) goto label_0x03b44c;
    r3 = [self defaults];
    r4 = [(id)r3 setBool:0 forKey:@"tkks.home.rail.glassPerItem"];

label_0x03b44c: ;
    [self notifyChange];
    return;
}

// [0x03b458..0x03b4d4] // Keys: tkks.home.rail.glassPerItem
- (BOOL)homeRailGlassPerItem {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.home.rail.glassPerItem"];
    if (!r2) goto label_0x03b4c8;
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:@"tkks.home.rail.glassPerItem"];
    goto label_0x03b4cc;

label_0x03b4c8: ;

label_0x03b4cc: ;
    return v0;
}

// [0x03b4d4..0x03b538] // Keys: tkks.home.rail.glass, tkks.home.rail.glassPerItem
- (void)setHomeRailGlassPerItem:(BOOL)homeRailGlassPerItem {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:homeRailGlassPerItem forKey:@"tkks.home.rail.glassPerItem"];
    if (!homeRailGlassPerItem) goto label_0x03b52c;
    r3 = [self defaults];
    r4 = [(id)r3 setBool:1 forKey:@"tkks.home.rail.glass"];

label_0x03b52c: ;
    [self notifyChange];
    return;
}

// [0x03b538..0x03b568]
- (NSInteger)homeRailGlassStyle {
    DYVal r1, r2;
    DYVal v0;
    r1 = [self homeRailGlassPerItem];
    if (!(r1 & 1)) goto label_0x03b558;
    goto label_0x03b560;
    r2 = [self homeRailGlassEnabled];

label_0x03b560: ;
    return v0;

label_0x03b558: ;
    return (NSInteger)DYVal();
}

// [0x03b568..0x03b5d8] // Keys: tkks.home.rail.glass, tkks.home.rail.glassPerItem
- (void)setHomeRailGlassStyle:(NSInteger)homeRailGlassStyle {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:(homeRailGlassStyle > 1) forKey:@"tkks.home.rail.glassPerItem"];
    r3 = [self defaults];
    r4 = [(id)r3 setBool:(homeRailGlassStyle > 0) forKey:@"tkks.home.rail.glass"];
    [self notifyChange];
    return;
}

// [0x03b5d8..0x03b624] // Keys: tkks.home.rail.verticalOffset
- (NSInteger)homeRailVerticalOffset {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.home.rail.verticalOffset"];
    return ((((r2 > -0x64) ? r2 : -100) < 0x64) ? ((r2 > -0x64) ? r2 : -100) : 100);
}

// [0x03b624..0x03b694] // Keys: tkks.home.rail.verticalOffset
- (void)setHomeRailVerticalOffset:(NSInteger)homeRailVerticalOffset {
    DYVal r2, r3, r4, tmp1;
    tmp1 = ((((homeRailVerticalOffset > -0x64) ? homeRailVerticalOffset : -100) < 0x64) ? ((homeRailVerticalOffset > -0x64) ? homeRailVerticalOffset : -100) : 100);
    r2 = [self homeRailVerticalOffset];
    if (r2 != tmp1) goto label_0x03b664;
    return;

label_0x03b664: ;
    r3 = [self defaults];
    r4 = [(id)r3 setInteger:tmp1 forKey:@"tkks.home.rail.verticalOffset"];
    [self notifyChange];
    return;
}

// [0x03b694..0x03b6cc] // Keys: tkks.home.dock.glowEnabled
- (BOOL)homeDockGlowEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.home.dock.glowEnabled"];
    return r2;
}

// [0x03b6cc..0x03b724] // Keys: tkks.home.dock.glowEnabled
- (void)setHomeDockGlowEnabled:(BOOL)homeDockGlowEnabled {
    DYVal r1, r2, r3;
    r1 = [self homeDockGlowEnabled];
    if (homeDockGlowEnabled == r1) goto label_0x03b71c;
    r2 = [self defaults];
    r3 = [(id)r2 setBool:homeDockGlowEnabled forKey:@"tkks.home.dock.glowEnabled"];
    [self notifyChange];
    return;

label_0x03b71c: ;
    return;
}

// [0x03b724..0x03b75c] // Keys: tkks.chat.input.glowEnabled
- (BOOL)chatInputGlowEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.chat.input.glowEnabled"];
    return r2;
}

// [0x03b75c..0x03b7b4] // Keys: tkks.chat.input.glowEnabled
- (void)setChatInputGlowEnabled:(BOOL)chatInputGlowEnabled {
    DYVal r1, r2, r3;
    r1 = [self chatInputGlowEnabled];
    if (chatInputGlowEnabled == r1) goto label_0x03b7ac;
    r2 = [self defaults];
    r3 = [(id)r2 setBool:chatInputGlowEnabled forKey:@"tkks.chat.input.glowEnabled"];
    [self notifyChange];
    return;

label_0x03b7ac: ;
    return;
}

// [0x03b7b4..0x03b7ec] // Keys: tkks.chat.title.glowEnabled
- (BOOL)chatTitleGlowEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.chat.title.glowEnabled"];
    return r2;
}

// [0x03b7ec..0x03b844] // Keys: tkks.chat.title.glowEnabled
- (void)setChatTitleGlowEnabled:(BOOL)chatTitleGlowEnabled {
    DYVal r1, r2, r3;
    r1 = [self chatTitleGlowEnabled];
    if (chatTitleGlowEnabled == r1) goto label_0x03b83c;
    r2 = [self defaults];
    r3 = [(id)r2 setBool:chatTitleGlowEnabled forKey:@"tkks.chat.title.glowEnabled"];
    [self notifyChange];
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
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.home.hideChannelTabs"];
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:((r2 == 0) ? @"tkks.home.hideRecommendation" : @"tkks.home.hideChannelTabs")];
    return r4;
}

// [0x03b8ec..0x03b92c] // Keys: tkks.home.hideChannelTabs
- (void)setHomeHideChannelTabs:(BOOL)homeHideChannelTabs {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:homeHideChannelTabs forKey:@"tkks.home.hideChannelTabs"];
    [self notifyChange];
    return;
}

// [0x03b92c..0x03b974]
- (NSInteger)homeOffsetForKey:(id)homeOffsetForKey {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:homeOffsetForKey];
    return ((v8 < 0x64) ? v8 : 100);
}

// [0x03b974..0x03b9c4]
- (void)setHomeOffset:(NSInteger)homeOffset forKey:(id)forKey {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((v8 < 0x64) ? v8 : 100) forKey:forKey];
    [self notifyChange];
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
    r1 = [self defaults];
    r2 = [(id)r1 dictionaryForKey:@"tkks.home.rail.iconChoices"];
    r3 = [(id)r2 count];
    return (r3 != 0);
}

// [0x03ba5c..0x03badc] // Keys: tkks.home.rail.iconChoices
- (id)homeRailIconChoiceForKey:(id)homeRailIconChoiceForKey {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = [self defaults];
    r2 = [(id)r1 dictionaryForKey:@"tkks.home.rail.iconChoices"];
    r3 = [(id)r2 objectForKeyedSubscript:homeRailIconChoiceForKey];
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, homeRailIconChoiceForKey);
    return ((cond != 0) ? r3 : @"");
}

// [0x03badc..0x03bba8] // Keys: tkks.home.rail.iconChoices
- (void)setHomeRailIconChoice:(id)homeRailIconChoice forKey:(id)forKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self defaults];
    r2 = [(id)r1 dictionaryForKey:@"tkks.home.rail.iconChoices"];
    r3 = [(id)r2 mutableCopy];
    if (!r3) goto label_0x03bb38;
    goto label_0x03bb44;
    r4 = [NSMutableDictionary new];
    r5 = homeRailIconChoice.length;
    if (!r5) goto label_0x03bb64;
    r6 = [(id)r4 setObject:homeRailIconChoice forKeyedSubscript:forKey];
    goto label_0x03bb6c;
    r7 = [(id)r4 removeObjectForKey:forKey];

label_0x03bb6c: ;
    r8 = [self defaults];
    r9 = [(id)r8 setObject:r4 forKey:@"tkks.home.rail.iconChoices"];
    r10 = [self notifyChange];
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
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.home.dockEnabled.v1"];
    return r2;
}

// [0x03bbe0..0x03bc20] // Keys: tkks.home.dockEnabled.v1
- (void)setHomeDockEnabled:(BOOL)homeDockEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:homeDockEnabled forKey:@"tkks.home.dockEnabled.v1"];
    [self notifyChange];
    return;
}

// [0x03bc20..0x03bc58] // Keys: tkks.home.doubleColumnImmersion.v1
- (BOOL)homeDoubleColumnImmersionEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.home.doubleColumnImmersion.v1"];
    return r2;
}

// [0x03bc58..0x03bc98] // Keys: tkks.home.doubleColumnImmersion.v1
- (void)setHomeDoubleColumnImmersionEnabled:(BOOL)homeDoubleColumnImmersionEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:homeDoubleColumnImmersionEnabled forKey:@"tkks.home.doubleColumnImmersion.v1"];
    [self notifyChange];
    return;
}

// [0x03bc98..0x03bcd0] // Keys: tkks.profile.gridGlass.v1
- (BOOL)profileGridGlassEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.profile.gridGlass.v1"];
    return r2;
}

// [0x03bcd0..0x03bd10] // Keys: tkks.profile.gridGlass.v1
- (void)setProfileGridGlassEnabled:(BOOL)profileGridGlassEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:profileGridGlassEnabled forKey:@"tkks.profile.gridGlass.v1"];
    [self notifyChange];
    return;
}

// [0x03bd10..0x03bd48] // Keys: tkks.profile.gridGlow.v1
- (BOOL)profileGridGlowEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.profile.gridGlow.v1"];
    return r2;
}

// [0x03bd48..0x03bd88] // Keys: tkks.profile.gridGlow.v1
- (void)setProfileGridGlowEnabled:(BOOL)profileGridGlowEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:profileGridGlowEnabled forKey:@"tkks.profile.gridGlow.v1"];
    [self notifyChange];
    return;
}

// [0x03bd88..0x03bdf0] // Keys: tkks.profile.gridRadius.v1
- (double)profileGridCornerRadius {
    DYVal r1, r2, r3;
    DYVal v1;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.profile.gridRadius.v1"];
    if (!r2) goto label_0x03bdcc;
    r3 = [(id)r2 doubleValue];
    goto label_0x03bdd0;

label_0x03bdcc: ;

label_0x03bdd0: ;
    return d0;
}

// [0x03bdf0..0x03be3c] // Keys: tkks.profile.gridRadius.v1
- (void)setProfileGridCornerRadius:(double)profileGridCornerRadius {
    DYVal r1, r2;
    DYVal v1, v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.profile.gridRadius.v1" forKey:v3];
    [self notifyChange];
    return;
}

// [0x03be3c..0x03be74] // Keys: tkks.home.hideSearch.v1
- (BOOL)homeHideSearch {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.home.hideSearch.v1"];
    return r2;
}

// [0x03be74..0x03beb4] // Keys: tkks.home.hideSearch.v1
- (void)setHomeHideSearch:(BOOL)homeHideSearch {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:homeHideSearch forKey:@"tkks.home.hideSearch.v1"];
    [self notifyChange];
    return;
}

// [0x03beb4..0x03beec] // Keys: tkks.home.hideMenu.v1
- (BOOL)homeHideMenu {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.home.hideMenu.v1"];
    return r2;
}

// [0x03beec..0x03bf2c] // Keys: tkks.home.hideMenu.v1
- (void)setHomeHideMenu:(BOOL)homeHideMenu {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:homeHideMenu forKey:@"tkks.home.hideMenu.v1"];
    [self notifyChange];
    return;
}

// [0x03bf2c..0x03bfc8] // Keys: tkks.dock.tabSpacing.v1, tkks.dock.tabSpacing.v2
- (NSInteger)dockTabSpacing {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v1, v2;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.dock.tabSpacing.v2"];
    r3 = [self defaults];
    if (!r2) goto label_0x03bfa4;
    r4 = [(id)r3 integerForKey:@"tkks.dock.tabSpacing.v2"];
    goto label_0x03bfc0;

label_0x03bfa4: ;
    r5 = [(id)r3 integerForKey:@"tkks.dock.tabSpacing.v1"];

label_0x03bfc0: ;
    return v0;
}

// [0x03bfc8..0x03c02c] // Keys: tkks.dock.tabSpacing.v2
- (void)setDockTabSpacing:(NSInteger)dockTabSpacing {
    DYVal r1, r2, r3;
    DYVal v2;
    r1 = [self dockTabSpacing];
    if (r1 != ((dockTabSpacing >= 0) ? (dockTabSpacing > 0) : 0)) goto label_0x03bffc;
    return;

label_0x03bffc: ;
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:((dockTabSpacing >= 0) ? (dockTabSpacing > 0) : 0) forKey:@"tkks.dock.tabSpacing.v2"];
    [self notifyChange];
    return;
}

// [0x03c02c..0x03c064] // Keys: tkks.dock.showsTitles.v1
- (BOOL)dockShowsTitles {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.dock.showsTitles.v1"];
    return r2;
}

// [0x03c064..0x03c0a4] // Keys: tkks.dock.showsTitles.v1
- (void)setDockShowsTitles:(BOOL)dockShowsTitles {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:dockShowsTitles forKey:@"tkks.dock.showsTitles.v1"];
    [self notifyChange];
    return;
}

// [0x03c0a4..0x03c0dc] // Keys: tkks.dock.hidesUnreadBadges.v1
- (BOOL)dockHidesUnreadBadges {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.dock.hidesUnreadBadges.v1"];
    return r2;
}

// [0x03c0dc..0x03c11c] // Keys: tkks.dock.hidesUnreadBadges.v1
- (void)setDockHidesUnreadBadges:(BOOL)dockHidesUnreadBadges {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:dockHidesUnreadBadges forKey:@"tkks.dock.hidesUnreadBadges.v1"];
    [self notifyChange];
    return;
}

// [0x03c11c..0x03c154]
- (NSInteger)homeRailIconStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks_home_rail_icon_style_v1"];
    return ((r2 < 6) ? r2 : 0);
}

// [0x03c154..0x03c194]
- (void)setHomeRailIconStyle:(NSInteger)homeRailIconStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((homeRailIconStyle < 6) ? homeRailIconStyle : 0) forKey:@"tkks_home_rail_icon_style_v1"];
    [self notifyChange];
    return;
}

// [0x03c194..0x03c1d0]
- (NSInteger)dockIconPreset {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks_dock_icon_preset_v1"];
    return ((r2 < 5) ? r2 : 0);
}

// [0x03c1d0..0x03c210]
- (void)setDockIconPreset:(NSInteger)dockIconPreset {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((dockIconPreset < 5) ? dockIconPreset : 0) forKey:@"tkks_dock_icon_preset_v1"];
    [self notifyChange];
    return;
}

// [0x03c210..0x03c248]
- (NSInteger)dockFabSide {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks_dock_fab_side_v1"];
    return (r2 == 1);
}

// [0x03c248..0x03c290]
- (void)setDockFabSide:(NSInteger)dockFabSide {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:(dockFabSide == 1) forKey:@"tkks_dock_fab_side_v1"];
    [self notifyChange];
    return;
}

// [0x03c290..0x03c2c8]
- (NSInteger)dockFabMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks_dock_fab_mode_v1"];
    return ((r2 < 4) ? r2 : 0);
}

// [0x03c2c8..0x03c308]
- (void)setDockFabMode:(NSInteger)dockFabMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((dockFabMode < 4) ? dockFabMode : 0) forKey:@"tkks_dock_fab_mode_v1"];
    [self notifyChange];
    return;
}

// [0x03c308..0x03c340]
- (NSInteger)dockFabAction {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks_dock_fab_action_v1"];
    return ((r2 < 6) ? r2 : 0);
}

// [0x03c340..0x03c380]
- (void)setDockFabAction:(NSInteger)dockFabAction {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((dockFabAction < 6) ? dockFabAction : 0) forKey:@"tkks_dock_fab_action_v1"];
    [self notifyChange];
    return;
}

// [0x03c380..0x03c3bc]
- (NSInteger)dockAutoCollapseSeconds {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks_dock_auto_collapse_sec_v1"];
    return ((v8 < 30) ? v8 : 30);
}

// [0x03c3bc..0x03c40c]
- (void)setDockAutoCollapseSeconds:(NSInteger)dockAutoCollapseSeconds {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((v8 < 30) ? v8 : 30) forKey:@"tkks_dock_auto_collapse_sec_v1"];
    [self notifyChange];
    return;
}

// [0x03c40c..0x03c448]
- (NSInteger)dockCollapseSide {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks_dock_collapse_side_v1"];
    return ((r2 < 5) ? r2 : 0);
}

// [0x03c448..0x03c488]
- (void)setDockCollapseSide:(NSInteger)dockCollapseSide {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((dockCollapseSide < 5) ? dockCollapseSide : 0) forKey:@"tkks_dock_collapse_side_v1"];
    [self notifyChange];
    return;
}

// [0x03c488..0x03c4c0]
- (NSInteger)dockCollapseIcon {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks_dock_collapse_icon_v1"];
    return ((r2 < 6) ? r2 : 0);
}

// [0x03c4c0..0x03c500]
- (void)setDockCollapseIcon:(NSInteger)dockCollapseIcon {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((dockCollapseIcon < 6) ? dockCollapseIcon : 0) forKey:@"tkks_dock_collapse_icon_v1"];
    [self notifyChange];
    return;
}

// [0x03c500..0x03c550] // Keys: tkks.home.hiddenChannels.v1
- (id)hiddenHomeChannels {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringArrayForKey:@"tkks.home.hiddenChannels.v1"];
    return ((r2 == 0) ? NSArray0__struct : r2);
}

// [0x03c550..0x03c598] // Keys: tkks.home.hiddenChannels.v1
- (void)setHiddenHomeChannels:(id)hiddenHomeChannels {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((hiddenHomeChannels == 0) ? NSArray0__struct : hiddenHomeChannels) forKey:@"tkks.home.hiddenChannels.v1"];
    [self notifyChange];
    return;
}

// [0x03c598..0x03c5e8] // Keys: tkks.dock.hiddenTabs.v1
- (id)hiddenDockTabs {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringArrayForKey:@"tkks.dock.hiddenTabs.v1"];
    return ((r2 == 0) ? NSArray0__struct : r2);
}

// [0x03c5e8..0x03c630] // Keys: tkks.dock.hiddenTabs.v1
- (void)setHiddenDockTabs:(id)hiddenDockTabs {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((hiddenDockTabs == 0) ? NSArray0__struct : hiddenDockTabs) forKey:@"tkks.dock.hiddenTabs.v1"];
    [self notifyChange];
    return;
}

// [0x03c630..0x03c680] // Keys: tkks.home.channelChoices.v1
- (id)homeChannelChoices {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 arrayForKey:@"tkks.home.channelChoices.v1"];
    return ((r2 == 0) ? NSArray0__struct : r2);
}

// [0x03c680..0x03c6d0] // Keys: tkks.dock.tabChoices.v1
- (id)dockTabChoices {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 arrayForKey:@"tkks.dock.tabChoices.v1"];
    return ((r2 == 0) ? NSArray0__struct : r2);
}

// [0x03c6d0..0x03c73c] // Keys: tkks.home.channelChoices.v1
- (void)recordHomeChannelChoices:(id)recordHomeChannelChoices {
    DYVal r1, r2, r3, r4, r5;
    DYVal v1;
    r1 = recordHomeChannelChoices.count;
    if (!r1) goto label_0x03c730;
    r2 = [self homeChannelChoices];
    r3 = [recordHomeChannelChoices isEqualToArray:r2];
    if ((r3 & 1)) goto label_0x03c730;
    r4 = [self defaults];
    r5 = [(id)r4 setObject:recordHomeChannelChoices forKey:@"tkks.home.channelChoices.v1"];

label_0x03c730: ;
    return;
}

// [0x03c73c..0x03c7a8] // Keys: tkks.dock.tabChoices.v1
- (void)recordDockTabChoices:(id)recordDockTabChoices {
    DYVal r1, r2, r3, r4, r5;
    DYVal v1;
    r1 = recordDockTabChoices.count;
    if (!r1) goto label_0x03c79c;
    r2 = [self dockTabChoices];
    r3 = [recordDockTabChoices isEqualToArray:r2];
    if ((r3 & 1)) goto label_0x03c79c;
    r4 = [self defaults];
    r5 = [(id)r4 setObject:recordDockTabChoices forKey:@"tkks.dock.tabChoices.v1"];

label_0x03c79c: ;
    return;
}

// [0x03c7a8..0x03c7d8] // Keys: tkks.chat.inputBarStyle.v1
- (NSInteger)chatInputBarStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.chat.inputBarStyle.v1"];
    return 1;
}

// [0x03c7d8..0x03c844] // Keys: tkks.chat.inputBarStyle.v1
- (void)setChatInputBarStyle:(NSInteger)chatInputBarStyle {
    DYVal r1, r2, r3, r4;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.chat.inputBarStyle.v1"];
    if (r2 != 1) goto label_0x03c814;
    return;

label_0x03c814: ;
    r3 = [self defaults];
    r4 = [(id)r3 setInteger:1 forKey:@"tkks.chat.inputBarStyle.v1"];
    [self notifyChange];
    return;
}

// [0x03c844..0x03c87c] // Keys: tkks.chat.timelineAxis.v1
- (BOOL)chatShowTimelineAxisLine {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.chat.timelineAxis.v1"];
    return r2;
}

// [0x03c87c..0x03c8bc] // Keys: tkks.chat.timelineAxis.v1
- (void)setChatShowTimelineAxisLine:(BOOL)chatShowTimelineAxisLine {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatShowTimelineAxisLine forKey:@"tkks.chat.timelineAxis.v1"];
    [self notifyChange];
    return;
}

// [0x03c8bc..0x03c8f4] // Keys: DYInsDYskinChatTimelineSide
- (NSInteger)chatTimelineSide {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinChatTimelineSide"];
    return (r2 == 1);
}

// [0x03c8f4..0x03c93c] // Keys: DYInsDYskinChatTimelineSide
- (void)setChatTimelineSide:(NSInteger)chatTimelineSide {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:(chatTimelineSide == 1) forKey:@"DYInsDYskinChatTimelineSide"];
    [self notifyChange];
    return;
}

// [0x03c93c..0x03c974] // Keys: DYInsDYskinMsgListStyle
- (NSInteger)messageListStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinMsgListStyle"];
    return ((r2 < 4) ? r2 : 0);
}

// [0x03c974..0x03c9b4] // Keys: DYInsDYskinMsgListStyle
- (void)setMessageListStyle:(NSInteger)messageListStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((messageListStyle < 4) ? messageListStyle : 0) forKey:@"DYInsDYskinMsgListStyle"];
    [self notifyChange];
    return;
}

// [0x03c9b4..0x03ca54] // Keys: DYInsDYskinChannelTitle
- (id)channelCustomTitle {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"DYInsDYskinChannelTitle"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsDYskinChannelTitle");
    if (!(r4 & 1)) goto label_0x03ca34;
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r2 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, channelCustomTitle, r1, channelCustomTitle);
    if (!(r2 & 1)) goto label_0x03ca9c;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [channelCustomTitle stringByTrimmingCharactersInSet:r3];
    goto label_0x03caa0;

label_0x03caa0: ;
    r5 = [self defaults];
    r6 = [(id)r5 setObject:@"" forKey:@"DYInsDYskinChannelTitle"];
    r7 = [self notifyChange];
    return;

label_0x03ca9c: ;
    return;
}

// [0x03cad8..0x03cb10] // Keys: DYInsDYskinChannelPillGlassStyle
- (NSInteger)channelPillGlassStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinChannelPillGlassStyle"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x03cb10..0x03cb50] // Keys: DYInsDYskinChannelPillGlassStyle
- (void)setChannelPillGlassStyle:(NSInteger)channelPillGlassStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((channelPillGlassStyle < 3) ? channelPillGlassStyle : 0) forKey:@"DYInsDYskinChannelPillGlassStyle"];
    [self notifyChange];
    return;
}

// [0x03cb50..0x03cb88] // Keys: DYInsDYskinChannelCardGlassStyle
- (NSInteger)channelCardGlassStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinChannelCardGlassStyle"];
    return ((r2 < 4) ? r2 : 0);
}

// [0x03cb88..0x03cbc8] // Keys: DYInsDYskinChannelCardGlassStyle
- (void)setChannelCardGlassStyle:(NSInteger)channelCardGlassStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((channelCardGlassStyle < 4) ? channelCardGlassStyle : 0) forKey:@"DYInsDYskinChannelCardGlassStyle"];
    [self notifyChange];
    return;
}

// [0x03cbc8..0x03cc00] // Keys: DYInsDYskinRailPosition
- (NSInteger)railPositionMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinRailPosition"];
    return ((r2 < 4) ? r2 : 0);
}

// [0x03cc00..0x03cc40] // Keys: DYInsDYskinRailPosition
- (void)setRailPositionMode:(NSInteger)railPositionMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((railPositionMode < 4) ? railPositionMode : 0) forKey:@"DYInsDYskinRailPosition"];
    [self notifyChange];
    return;
}

// [0x03cc40..0x03ccbc] // Keys: DYInsDYskinRailSeparateCards
- (BOOL)railSeparateRowCards {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsDYskinRailSeparateCards"];
    if (!r2) goto label_0x03ccb0;
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:@"DYInsDYskinRailSeparateCards"];
    goto label_0x03ccb4;

label_0x03ccb0: ;

label_0x03ccb4: ;
    return v0;
}

// [0x03ccbc..0x03ccfc] // Keys: DYInsDYskinRailSeparateCards
- (void)setRailSeparateRowCards:(BOOL)railSeparateRowCards {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:railSeparateRowCards forKey:@"DYInsDYskinRailSeparateCards"];
    [self notifyChange];
    return;
}

// [0x03ccfc..0x03cd34] // Keys: DYInsDYskinRailListGlassStyle
- (NSInteger)railListGlassStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinRailListGlassStyle"];
    return ((r2 < 4) ? r2 : 0);
}

// [0x03cd34..0x03cd74] // Keys: DYInsDYskinRailListGlassStyle
- (void)setRailListGlassStyle:(NSInteger)railListGlassStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((railListGlassStyle < 4) ? railListGlassStyle : 0) forKey:@"DYInsDYskinRailListGlassStyle"];
    [self notifyChange];
    return;
}

// [0x03cd74..0x03cdac] // Keys: DYInsDYskinRailSelectedStyle
- (NSInteger)railSelectedStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinRailSelectedStyle"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x03cdac..0x03cdec] // Keys: DYInsDYskinRailSelectedStyle
- (void)setRailSelectedStyle:(NSInteger)railSelectedStyle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((railSelectedStyle < 3) ? railSelectedStyle : 0) forKey:@"DYInsDYskinRailSelectedStyle"];
    [self notifyChange];
    return;
}

// [0x03cdec..0x03ce24] // Keys: DYInsDYskinRailDockedInList
- (BOOL)railDockedInList {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsDYskinRailDockedInList"];
    return r2;
}

// [0x03ce24..0x03ce64] // Keys: DYInsDYskinRailDockedInList
- (void)setRailDockedInList:(BOOL)railDockedInList {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:railDockedInList forKey:@"DYInsDYskinRailDockedInList"];
    [self notifyChange];
    return;
}

// [0x03ce64..0x03ceb8] // Keys: DYInsDYskinRailListHeight
- (NSInteger)railListHeight {
    DYVal r1, r2, tmp3;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinRailListHeight"];
    tmp3 = ((r2 > 0) ? ((((r2 > 0xf0) ? r2 : 240) < 0x320) ? ((r2 > 0xf0) ? r2 : 240) : 800) : 0);
    return tmp3;
}

// [0x03ceb8..0x03cf18] // Keys: DYInsDYskinRailListHeight
- (void)setRailListHeight:(NSInteger)railListHeight {
    DYVal r2, r3, tmp1;
    tmp1 = ((((railListHeight hi 0xf0) ? railListHeight : 240) < 0x320) ? ((railListHeight hi 0xf0) ? railListHeight : 240) : 800);
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:((railListHeight > 0) ? tmp1 : 0) forKey:@"DYInsDYskinRailListHeight"];
    [self notifyChange];
    return;
}

// [0x03cf18..0x03cf50] // Keys: DYInsDYskinMsgLongPressGlass
- (NSInteger)messageLongPressGlassMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinMsgLongPressGlass"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x03cf50..0x03cf90] // Keys: DYInsDYskinMsgLongPressGlass
- (void)setMessageLongPressGlassMode:(NSInteger)messageLongPressGlassMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((messageLongPressGlassMode < 3) ? messageLongPressGlassMode : 0) forKey:@"DYInsDYskinMsgLongPressGlass"];
    [self notifyChange];
    return;
}

// [0x03cf90..0x03d074] // Keys: DYInsDYskinRailCustomLabels
- (id)railCustomLabelForGroupId:(id)railCustomLabelForGroupId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = railCustomLabelForGroupId.length;
    if (!r1) goto label_0x03d014;
    r2 = [self defaults];
    r3 = [(id)r2 dictionaryForKey:@"DYInsDYskinRailCustomLabels"];
    r4 = [(id)r3 objectForKeyedSubscript:railCustomLabelForGroupId];
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, railCustomLabelForGroupId);
    if (!(r6 & 1)) goto label_0x03d01c;
    r7 = [(id)r3 objectForKeyedSubscript:railCustomLabelForGroupId];
    goto label_0x03d020;

label_0x03d014: ;
    goto label_0x03d064;

label_0x03d01c: ;
    r8 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r9 = [0 stringByTrimmingCharactersInSet:r8];
    r10 = [(id)r9 length];
    return ((r10 == 0) ? 0 : r9);

label_0x03d020: ;
label_0x03d064: ;
    return (id)DYVal();
}

// [0x03d074..0x03d180] // Keys: DYInsDYskinRailCustomLabels
- (void)setRailCustomLabel:(id)railCustomLabel forGroupId:(id)forGroupId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    r1 = forGroupId.length;
    if (!r1) goto label_0x03d170;
    r2 = [self defaults];
    r3 = [(id)r2 dictionaryForKey:@"DYInsDYskinRailCustomLabels"];
    if (!r3) goto label_0x03d0d0;
    r4 = [(id)r3 mutableCopy];
    goto label_0x03d0e0;
    r5 = [NSMutableDictionary dictionary];

label_0x03d0e0: ;
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, railCustomLabel, r6);
    if (!(r7 & 1)) goto label_0x03d118;
    r8 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r9 = [railCustomLabel stringByTrimmingCharactersInSet:r8];
    goto label_0x03d120;

label_0x03d118: ;
    r10 = [@"" length];
    if (!r10) goto label_0x03d134;
    r11 = [(id)v0 setObject:@"" forKeyedSubscript:forGroupId];
    goto label_0x03d13c;
    r12 = [(id)v0 removeObjectForKey:forGroupId];

label_0x03d13c: ;
    r13 = [self defaults];
    r14 = [(id)r13 setObject:v0 forKey:@"DYInsDYskinRailCustomLabels"];
    r15 = [self notifyChange];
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
    r1 = railCustomIconForGroupId.length;
    if (!r1) goto label_0x03d22c;
    r2 = hook_or_fn_0x0485a8(railCustomIconForGroupId, railCustomIconForGroupId);
    r3 = [NSFileManager defaultManager];
    r4 = [(id)r3 fileExistsAtPath:r2];
    if (!r4) goto label_0x03d234;
    r5 = [NSData dataWithContentsOfFile:r2];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x03d23c;
    r7 = UIScreen.mainScreen;
    r8 = [(id)r7 scale];
    r9 = [UIImage imageWithData:r5 scale:v3];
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
    r1 = forGroupId.length;
    if (!r1) goto label_0x03d2d8;
    r2 = hook_or_fn_0x0485a8(forGroupId, railCustomIconImage, forGroupId);
    if (!railCustomIconImage) goto label_0x03d2b8;
    r3 = DY_SDK_CALL(UIImagePNGRepresentation, railCustomIconImage, railCustomIconImage, forGroupId);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x03d2cc;
    r5 = [(id)r3 writeToFile:r2 atomically:1];
    goto label_0x03d2cc;
    r6 = [NSFileManager defaultManager];
    r7 = [(id)r6 removeItemAtPath:r2 error:0];
    r8 = [self notifyChange];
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
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsDYskinChannelPillFrostBlur"];
    if (!r2) goto label_0x03d33c;
    r3 = [(id)r2 doubleValue];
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
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"DYInsDYskinChannelPillFrostBlur" forKey:v3];
    [self notifyChange];
    return;
}

// [0x03d3a0..0x03d3d8] // Keys: DYInsDYskinChannelPillFrostTone
- (NSInteger)channelPillFrostTone {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinChannelPillFrostTone"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x03d3d8..0x03d418] // Keys: DYInsDYskinChannelPillFrostTone
- (void)setChannelPillFrostTone:(NSInteger)channelPillFrostTone {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((channelPillFrostTone < 3) ? channelPillFrostTone : 0) forKey:@"DYInsDYskinChannelPillFrostTone"];
    [self notifyChange];
    return;
}

// [0x03d418..0x03d484] // Keys: DYInsDYskinChannelCardFrostBlur
- (double)channelCardFrostBlur {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsDYskinChannelCardFrostBlur"];
    if (!r2) goto label_0x03d46c;
    r3 = [(id)r2 doubleValue];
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
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"DYInsDYskinChannelCardFrostBlur" forKey:v3];
    [self notifyChange];
    return;
}

// [0x03d4d0..0x03d508] // Keys: DYInsDYskinChannelCardFrostTone
- (NSInteger)channelCardFrostTone {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinChannelCardFrostTone"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x03d508..0x03d548] // Keys: DYInsDYskinChannelCardFrostTone
- (void)setChannelCardFrostTone:(NSInteger)channelCardFrostTone {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((channelCardFrostTone < 3) ? channelCardFrostTone : 0) forKey:@"DYInsDYskinChannelCardFrostTone"];
    [self notifyChange];
    return;
}

// [0x03d548..0x03d5b4] // Keys: DYInsDYskinRailListFrostBlur
- (double)railListFrostBlur {
    DYVal r1, r2, r3;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsDYskinRailListFrostBlur"];
    if (!r2) goto label_0x03d59c;
    r3 = [(id)r2 doubleValue];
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
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"DYInsDYskinRailListFrostBlur" forKey:v3];
    [self notifyChange];
    return;
}

// [0x03d600..0x03d638] // Keys: DYInsDYskinRailListFrostTone
- (NSInteger)railListFrostTone {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"DYInsDYskinRailListFrostTone"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x03d638..0x03d678] // Keys: DYInsDYskinRailListFrostTone
- (void)setRailListFrostTone:(NSInteger)railListFrostTone {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((railListFrostTone < 3) ? railListFrostTone : 0) forKey:@"DYInsDYskinRailListFrostTone"];
    [self notifyChange];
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
    r2 = [@"tkks_custom_message_groups_v1" stringByAppendingString:r1];
    r3 = [self defaults];
    r4 = [(id)r3 arrayForKey:r2];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, r2);
    if (!(r6 & 1)) goto label_0x03d88c;
    r7 = [NSMutableArray array];
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (!r8) goto label_0x03d85c;

label_0x03d72c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03d73c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x03d73c: ;
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x03d844;
    r12 = [v8[0] objectForKeyedSubscript:@"id"];
    r13 = [v8[0] objectForKeyedSubscript:@"name"];
    r14 = [v8[0] objectForKeyedSubscript:@"members"];
    r15 = [NSArray class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"members");
    if (!(r16 & 1)) goto label_0x03d7c4;
    r17 = [v8[0] objectForKeyedSubscript:@"members"];
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r18, @"members");
    if (!(r19 & 1)) goto label_0x03d838;
    r20 = [(id)r12 length];
    if (!r20) goto label_0x03d838;
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r21, @"members");
    if (!(r22 & 1)) goto label_0x03d838;
    r23 = [(id)r13 length];
    if (!r23) goto label_0x03d838;
    r24 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x50 count:3];
    r25 = [(id)r7 addObject:r24];
    if ((0 + 1) < r8) goto label_0x03d730;
    r26 = [(id)r4 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (r26) goto label_0x03d72c;
    r27 = [(id)r7 copy];
    goto label_0x03d890;

label_0x03d874: ;
    r28 = [(id)r27 customMessageGroups];
    goto label_0x03d898;
    if ((*stack_chk_guard) != v8) goto label_0x03d8ac;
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
    r2 = [@"tkks_custom_message_groups_v1" stringByAppendingString:r1];
    r3 = [self defaults];
    r4 = [(id)r3 setObject:((customMessageGroups == 0) ? NSArray0__struct : customMessageGroups) forKey:r2];
    r5 = [self notifyChange];
    goto label_0x03d930;
    r6 = [self setCustomMessageGroups:r2];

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
    r1 = [NSMutableSet setWithArray:@[@"special", @"pinned", @"friends", @"groups", @"system"]];
    r2 = [NSMutableArray array];
    r3 = [self customMessageGroupsForStyle:messageSectionOrderForStyle];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x03da24;

label_0x03d9c8: ;

label_0x03d9cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03d9dc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x03d9dc: ;
    r6 = [v8[0] objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x03da08;
    r8 = [(id)r1 addObject:r6];
    r9 = [(id)r2 addObject:r6];
    if ((0 + 1) < r4) goto label_0x03d9cc;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x03d9c8;
    r11 = hook_or_fn_0x04855c(messageSectionOrderForStyle, &local_0xd0, (v29 - 0xe0));
    r12 = [@"tkks_message_section_order_v1" stringByAppendingString:r11];
    r13 = [self defaults];
    r14 = [(id)r13 arrayForKey:r12];
    r15 = [NSMutableArray array];
    r16 = [NSMutableSet set];
    r17 = [(id)r14 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (!r17) goto label_0x03db2c;

label_0x03dac8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03dad8;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x03dad8: ;
    r19 = [NSString class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r19);
    if (!(r20 & 1)) goto label_0x03db14;
    r21 = [(id)r1 containsObject:v8[0]];
    if (!r21) goto label_0x03db10;
    r22 = [(id)r16 containsObject:v8[0]];
    if ((r22 & 1)) goto label_0x03db10;
    r23 = [(id)r16 addObject:v8[0]];
    r24 = [(id)r15 addObject:v8[0]];
    if ((0 + 1) < r17) goto label_0x03dacc;
    r25 = [(id)r14 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (r25) goto label_0x03dac8;
    r26 = [@[@"special", @"pinned", @"friends", @"groups", @"system"] countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (!r26) goto label_0x03db98;

label_0x03db58: ;
    if ((*v8) == (*v8)) goto label_0x03db68;
    r27 = DY_SDK_CALL(objc_enumerationMutation, @[@"special", @"pinned", @"friends", @"groups", @"system"]);

label_0x03db68: ;
    r28 = [(id)r16 containsObject:v8[0]];
    if ((r28 & 1)) goto label_0x03db80;
    r29 = [(id)r16 addObject:v8[0]];
    r30 = [(id)r15 addObject:v8[0]];
    if ((0 + 1) < r26) goto label_0x03db5c;
    r31 = [@[@"special", @"pinned", @"friends", @"groups", @"system"] countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (r31) goto label_0x03db58;
    r32 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x110 count:16];
    if (!r32) goto label_0x03dbf8;

label_0x03dbb4: ;
    if ((*v8) == (*v8)) goto label_0x03dbc4;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x03dbc4: ;
    r34 = [(id)r16 containsObject:v8[0]];
    if ((r34 & 1)) goto label_0x03dbe0;
    r35 = [(id)r16 addObject:v8[0]];
    r36 = [(id)r15 addObject:v8[0]];
    if ((0 + 1) < r32) goto label_0x03dbb8;
    r37 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x110 count:16];
    if (r37) goto label_0x03dbb4;
    r38 = [(id)r15 copy];
    goto label_0x03dc30;

label_0x03dc1c: ;
    r39 = [(id)r14 messageSectionOrder];
    if ((*stack_chk_guard) != v8) goto label_0x03dc48;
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
    r1 = [NSMutableArray array];
    r2 = [NSMutableSet set];
    r3 = [messageSectionOrder countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r3) goto label_0x03dcfc;

label_0x03dcac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03dcbc;
    r4 = DY_SDK_CALL(objc_enumerationMutation, messageSectionOrder);
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x03dce8;
    r7 = [(*v8)[0] length];
    if (!r7) goto label_0x03dce8;
    r8 = [(id)r2 containsObject:(*v8)[0]];
    if ((r8 & 1)) goto label_0x03dce8;
    r9 = [(id)r2 addObject:(*v8)[0]];
    r10 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r3) goto label_0x03dcb0;
    r11 = [messageSectionOrder countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r11) goto label_0x03dcac;
    r12 = hook_or_fn_0x04855c(forStyle, r5, &local_0x0, &local_0x40);
    r13 = [@"tkks_message_section_order_v1" stringByAppendingString:r12];
    r14 = [self defaults];
    r15 = [(id)r14 setObject:r1 forKey:r13];
    r16 = [self notifyChange];
    goto label_0x03dd64;
    r17 = [self setMessageSectionOrder:messageSectionOrder];
    if ((*stack_chk_guard) != (*v8)) goto label_0x03dd78;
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
    r1 = messageSectionTitleForId.length;
    if (!r1) goto label_0x03de40;
    r2 = [messageSectionTitleForId hasPrefix:@"custom_"];
    if (!r2) goto label_0x03de48;
    r3 = [self customMessageGroupsForStyle:style];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x03de1c;

label_0x03ddd8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x03dde8;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 isEqualToString:messageSectionTitleForId];
    if (r7) goto label_0x03dee8;
    if ((0 + 1) < r4) goto label_0x03dddc;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x03ddd8;
    goto label_0x03dfb8;
    r9 = [@"id" messageSectionTitleForId:messageSectionTitleForId];
    goto label_0x03dfb8;
    goto label_0x03dfb8;
    r10 = [@"tkks_message_section_name_v1_" stringByAppendingString:messageSectionTitleForId];
    r11 = hook_or_fn_0x04855c(r3, messageSectionTitleForId, &local_0x48);
    r12 = [(id)r10 stringByAppendingString:r11];
    r13 = [@"id" defaults];
    r14 = [(id)r13 stringForKey:r12];
    r15 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r16 = [(id)r14 stringByTrimmingCharactersInSet:r15];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x03df40;
    goto label_0x03dfac;
    r18 = [(id)r14 objectForKeyedSubscript:@"name"];
    r19 = [NSString class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, @"name", &local_0x48);
    if (!(r20 & 1)) goto label_0x03df24;
    r21 = [(id)r14 objectForKeyedSubscript:@"name"];
    r22 = [(id)r21 length];
    goto label_0x03dfb0;

label_0x03df40: ;
    r23 = [messageSectionTitleForId isEqualToString:@"special"];
    if (!(r23 & 1)) goto label_0x03df5c;
    goto label_0x03dfac;
    r24 = [messageSectionTitleForId isEqualToString:@"pinned"];
    if (!(r24 & 1)) goto label_0x03df70;
    goto label_0x03dfac;
    r25 = [messageSectionTitleForId isEqualToString:@"friends"];
    if (!(r25 & 1)) goto label_0x03df84;
    goto label_0x03dfac;
    r26 = [messageSectionTitleForId isEqualToString:@"groups"];
    if (!(r26 & 1)) goto label_0x03df98;
    goto label_0x03dfac;
    r27 = [messageSectionTitleForId isEqualToString:@"system"];
    if (!(r27 & 1)) goto label_0x03dee0;

label_0x03dfac: ;

label_0x03dfb0: ;
    if ((*stack_chk_guard) != v8) goto label_0x03dfd0;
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
    r1 = forId.length;
    if (!r1) goto label_0x03e0d8;
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [messageSectionTitle stringByTrimmingCharactersInSet:r2];
    r4 = [forId hasPrefix:@"custom_"];
    if (!r4) goto label_0x03e060;
    r5 = [(id)r3 length];
    r6 = [self updateCustomMessageGroupId:forId name:((r5 == 0) ? @"自定义分组" : r3) members:0 style:style];
    goto label_0x03e0d4;
    r7 = [self setMessageSectionTitle:messageSectionTitle forId:forId];
    goto label_0x03e0d8;
    r8 = [@"tkks_message_section_name_v1_" stringByAppendingString:forId];
    r9 = hook_or_fn_0x04855c(style, v30, forId, forId);
    r10 = [(id)r8 stringByAppendingString:r9];
    r11 = [(id)r3 length];
    r12 = [self defaults];
    if (!r11) goto label_0x03e0c4;
    r13 = [(id)r12 setObject:r3 forKey:r10];
    goto label_0x03e0c8;
    r14 = [(id)r13 removeObjectForKey:r10];
    r15 = [self notifyChange];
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
    r2 = [@"tkks_special_care_members_v1" stringByAppendingString:r1];
    r3 = [self defaults];
    r4 = [(id)r3 arrayForKey:r2];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, r2);
    if (!(r6 & 1)) goto label_0x03e1f0;
    r7 = [NSMutableArray array];
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x03e1c8;

label_0x03e184: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03e194;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r10 = [NSString class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r10);
    if (!(r11 & 1)) goto label_0x03e1b4;
    r12 = [(*v8)[0] length];
    if (!r12) goto label_0x03e1b4;
    r13 = [(id)r7 addObject:(*v8)[0]];
    if ((0 + 1) < r8) goto label_0x03e188;
    r14 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r14) goto label_0x03e184;
    r15 = [(id)r7 copy];
    goto label_0x03e1f4;

label_0x03e1d8: ;
    r16 = [(id)r4 specialCareMemberIDs];
    goto label_0x03e1fc;
    if ((*stack_chk_guard) != v8) goto label_0x03e210;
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
    r2 = [@"tkks_special_care_members_v1" stringByAppendingString:r1];
    r3 = [self defaults];
    r4 = [(id)r3 setObject:((specialCareMemberIDs == 0) ? NSArray0__struct : specialCareMemberIDs) forKey:r2];
    r5 = [self notifyChange];
    goto label_0x03e28c;
    r6 = [self setSpecialCareMemberIDs:r2];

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
    r1 = [NSUUID UUID];
    r2 = [(id)r1 UUIDString];
    r3 = [(id)r2 substringToIndex:8];
    r4 = [NSString stringWithFormat:@"custom_%@"];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [name stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (r7) goto label_0x03e378;
    r8 = [self customMessageGroupsForStyle:style];
    r9 = [(id)r8 mutableCopy];
    r10 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r11 = [(id)r9 addObject:r10];
    r12 = hook_or_fn_0x04855c(style, v30, r10, &local_0x8);
    r13 = [@"tkks_custom_message_groups_v1" stringByAppendingString:r12];
    r14 = [self defaults];
    r15 = [(id)r14 setObject:r9 forKey:r13];
    r16 = [self messageSectionOrderForStyle:style];
    r17 = [(id)r16 mutableCopy];
    r18 = [(id)r17 containsObject:r4];
    if ((r18 & 1)) goto label_0x03e440;
    r19 = [(id)r17 addObject:r4];

label_0x03e440: ;
    r20 = hook_or_fn_0x04855c(style);
    r21 = [@"tkks_message_section_order_v1" stringByAppendingString:r20];
    r22 = [self defaults];
    r23 = [(id)r22 setObject:r17 forKey:r21];
    r24 = [self notifyChange];
    goto label_0x03e4c4;
    r25 = [self createCustomMessageGroupWithName:r9 members:members];

label_0x03e4c4: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x03e4e0;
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
    r1 = updateCustomMessageGroupId.length;
    if (!r1) goto label_0x03e678;
    r2 = [self customMessageGroupsForStyle:style];
    r3 = [(id)r2 mutableCopy];
    r4 = [(id)r3 count];
    if (0 >= r4) goto label_0x03e61c;
    r5 = [(id)r3 objectAtIndexedSubscript:0];
    r6 = [(id)r5 objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 isEqualToString:updateCustomMessageGroupId];
    if (r7) goto label_0x03e598;
    goto label_0x03e544;
    r8 = [(id)r7 updateCustomMessageGroupId:updateCustomMessageGroupId name:name members:members];
    goto label_0x03e678;
    r9 = [(id)r3 objectAtIndexedSubscript:(0 + 1)];
    r10 = [(id)r9 mutableCopy];
    if (!name) goto label_0x03e5f4;
    r11 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r12 = [name stringByTrimmingCharactersInSet:r11];
    r13 = [(id)r12 length];
    r14 = [(id)r10 setObject:((r13 == 0) ? @"自定义分组" : r12) forKeyedSubscript:@"name"];

label_0x03e5f4: ;
    if (!members) goto label_0x03e608;
    r15 = [(id)r10 setObject:members forKeyedSubscript:@"members"];
    r16 = [(id)r10 copy];
    r17 = [(id)r3 setObject:r16 atIndexedSubscript:(0 + 1)];

label_0x03e61c: ;
    r18 = hook_or_fn_0x04855c(style);
    r19 = [@"tkks_custom_message_groups_v1" stringByAppendingString:r18];
    r20 = [self defaults];
    r21 = [(id)r20 setObject:r3 forKey:r19];
    r22 = [self notifyChange];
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
    r1 = deleteCustomMessageGroupId.length;
    if (!r1) goto label_0x03e7f8;
    r2 = [self customMessageGroupsForStyle:style];
    r3 = [(id)r2 mutableCopy];
    r4 = [(id)r3 count];

label_0x03e6dc: ;
    if (r4 <= 0) goto label_0x03e728;
    r5 = [(id)r3 objectAtIndexedSubscript:(r4 - 1)];
    r6 = [(id)r5 objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 isEqualToString:deleteCustomMessageGroupId];
    if (!r7) goto label_0x03e6dc;
    r8 = [(id)r3 removeObjectAtIndex:(r4 - 1)];
    goto label_0x03e6dc;

label_0x03e728: ;
    r9 = hook_or_fn_0x04855c(style);
    r10 = [@"tkks_custom_message_groups_v1" stringByAppendingString:r9];
    r11 = [self defaults];
    r12 = [(id)r11 setObject:r3 forKey:r10];
    r13 = [self messageSectionOrderForStyle:style];
    r14 = [(id)r13 mutableCopy];
    r15 = [(id)r14 removeObject:deleteCustomMessageGroupId];
    r16 = hook_or_fn_0x04855c(style, deleteCustomMessageGroupId, r10);
    r17 = [@"tkks_message_section_order_v1" stringByAppendingString:r16];
    r18 = [self defaults];
    r19 = [(id)r18 setObject:r14 forKey:r17];
    r20 = [self notifyChange];
    goto label_0x03e7f8;
    r21 = [self deleteCustomMessageGroupId:deleteCustomMessageGroupId];

label_0x03e7f8: ;
    return;

label_0x03e7f0: ;
    return;
}

// [0x03e804..0x03e80c]
- (id)buildOrderedMessageGroupsFromChats:(id)buildOrderedMessageGroupsFromChats includeAllGroup:(BOOL)includeAllGroup {
    return [self buildOrderedMessageGroupsFromChats:buildOrderedMessageGroupsFromChats includeAllGroup:includeAllGroup style:0];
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
    r1 = [NSMutableArray array];
    r2 = buildOrderedMessageGroupsFromChats.count;
    if (!r2) goto label_0x03f5f0;
    if (!includeAllGroup) goto label_0x03e9a4;
    r3 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x390 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x03e8b4;

label_0x03e874: ;

label_0x03e878: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03e888;
    r4 = DY_SDK_CALL(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03e888: ;
    r5 = hook_or_fn_0x0484f0(v8[0]);
    if ((0 + 1) < r3) goto label_0x03e878;
    r6 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x390 objects:(v29 - 0xe0) count:16];
    if (r6) goto label_0x03e874;
    goto label_0x03e8b8;

label_0x03e8b4: ;
    if (style <= 0) goto label_0x03e8dc;
    goto label_0x03e920;
    r7 = [self messageFilterTitleForTab:0];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x03e914;
    r9 = [self messageFilterTitleForTab:0];
    goto label_0x03e91c;

label_0x03e914: ;

label_0x03e920: ;
    r10 = [NSNumber numberWithInteger:0];
    r11 = [NSDictionary dictionaryWithObjects:(v29 - 0x100) forKeys:&local_0xa10 count:4];
    r12 = [(id)r1 addObject:r11];

label_0x03e9a4: ;
    r13 = [self specialCareMemberIDsForStyle:style];
    r14 = [NSSet setWithArray:((r13 == 0) ? NSArray0__struct : r13)];
    r15 = [NSMutableDictionary dictionary];
    r16 = [self customMessageGroupsForStyle:style];
    r17 = [((r16 == 0) ? NSArray0__struct : r16) countByEnumeratingWithState:&local_0x350 objects:&local_0x990 count:16];
    if (!r17) goto label_0x03eaf0;

label_0x03ea54: ;

label_0x03ea58: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03ea68;
    r18 = DY_SDK_CALL(objc_enumerationMutation, ((r16 == 0) ? NSArray0__struct : r16));

label_0x03ea68: ;
    r19 = [NSDictionary class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r19);
    if (!(r20 & 1)) goto label_0x03ead4;
    r21 = [v8[0] objectForKeyedSubscript:@"id"];
    r22 = [NSString class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22, @"id");
    if (!(r23 & 1)) goto label_0x03eab8;
    r24 = [v8[0] objectForKeyedSubscript:@"id"];
    goto label_0x03eabc;

label_0x03eab8: ;
    r25 = [0 length];
    if (!r25) goto label_0x03ead0;
    r26 = [(id)r15 setObject:v8[0] forKeyedSubscript:0];
    if ((0 + 1) < r17) goto label_0x03ea58;
    r27 = [((r16 == 0) ? NSArray0__struct : r16) countByEnumeratingWithState:&local_0x350 objects:&local_0x990 count:16];
    if (r27) goto label_0x03ea54;
    r28 = [NSMutableArray array];
    r29 = [self messageSectionOrderForStyle:style];
    r30 = [(id)r29 countByEnumeratingWithState:&local_0x310 objects:&local_0x910 count:16];
    if (!r30) goto label_0x03ebb0;

label_0x03eb58: ;

label_0x03eb5c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03eb6c;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x03eb6c: ;
    r32 = [(id)r28 addObject:v8[0]];
    r33 = [v8[0] isEqualToString:@"pinned"];
    if (!r33) goto label_0x03eb90;
    r34 = [(id)r28 addObject:@"unread"];
    if ((0 + 1) < r30) goto label_0x03eb5c;
    r35 = [(id)r29 countByEnumeratingWithState:&local_0x310 objects:&local_0x910 count:16];
    if (r35) goto label_0x03eb58;
    if ((1 & 1)) goto label_0x03ebc0;

label_0x03ebb0: ;
    r36 = [(id)r28 insertObject:@"unread" atIndex:0];
    r37 = [@[@"special", @"pinned", @"unread", @"friends", @"groups", @"system"] countByEnumeratingWithState:&local_0x2d0 objects:&local_0x890 count:16];
    if (!r37) goto label_0x03ec3c;

label_0x03ebf4: ;

label_0x03ebf8: ;
    if ((*v8) == (*v8)) goto label_0x03ec08;
    r38 = DY_SDK_CALL(objc_enumerationMutation, @[@"special", @"pinned", @"unread", @"friends", @"groups", @"system"]);

label_0x03ec08: ;
    r39 = [(id)r28 containsObject:v8[0]];
    if ((r39 & 1)) goto label_0x03ec20;
    r40 = [(id)r28 addObject:v8[0]];
    if ((0 + 1) < r37) goto label_0x03ebf8;
    r41 = [@[@"special", @"pinned", @"unread", @"friends", @"groups", @"system"] countByEnumeratingWithState:&local_0x2d0 objects:&local_0x890 count:16];
    if (r41) goto label_0x03ebf4;
    r42 = [(id)r15 allKeys];
    r43 = [(id)r42 countByEnumeratingWithState:&local_0x290 objects:&local_0x810 count:16];
    if (!r43) goto label_0x03ecbc;

label_0x03ec74: ;

label_0x03ec78: ;
    if ((*v8) == (*v8)) goto label_0x03ec88;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r42);

label_0x03ec88: ;
    r45 = [(id)r28 containsObject:v8[0]];
    if ((r45 & 1)) goto label_0x03eca0;
    r46 = [(id)r28 addObject:v8[0]];
    if ((0 + 1) < r43) goto label_0x03ec78;
    r47 = [(id)r42 countByEnumeratingWithState:&local_0x290 objects:&local_0x810 count:16];
    if (r47) goto label_0x03ec74;
    r48 = [(id)r28 countByEnumeratingWithState:&local_0x250 objects:&local_0x790 count:16];
    if (!r48) goto label_0x03f5d8;

label_0x03ecf8: ;

label_0x03ecfc: ;
    if ((*v8) == (*v8)) goto label_0x03ed0c;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x03ed0c: ;
    r50 = [NSMutableArray array];
    r51 = [v8[0] isEqualToString:@"unread"];
    if (!r51) goto label_0x03ed54;
    if (style <= 0) goto label_0x03ef58;
    goto label_0x03f064;

label_0x03ed54: ;
    r52 = [v8[0] isEqualToString:@"pinned"];
    if (!r52) goto label_0x03ee18;
    r53 = [self messageSectionTitleForId:@"pinned" style:style];
    r54 = [(id)r53 length];
    if (r54) goto label_0x03ed88;

label_0x03ed88: ;
    r55 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x1d0 objects:&local_0x690 count:16];
    if (!r55) goto label_0x03f0ec;

label_0x03edb0: ;

label_0x03edb4: ;
    if ((*v8) == (*v8)) goto label_0x03edc4;
    r56 = DY_SDK_CALL(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03edc4: ;
    r57 = [v8[0] valueForKey:@"isPinned"];
    r58 = [(id)r57 boolValue];
    if (!r58) goto label_0x03edf8;
    r59 = [(id)r50 addObject:v8[0]];
    r60 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r55) goto label_0x03edb4;
    r61 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x1d0 objects:&local_0x690 count:16];
    if (r61) goto label_0x03edb0;
    goto label_0x03f0d8;

label_0x03ee18: ;
    r62 = [(id)r57 isEqualToString:@"special"];
    if (!r62) goto label_0x03ef8c;
    r63 = [(r60 + 0) messageSectionTitleForId:@"special" style:style];
    r64 = [(id)r63 length];
    if (r64) goto label_0x03ee54;
    r65 = [(id)r14 count];
    if (!r65) goto label_0x03f3bc;
    r66 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x190 objects:&local_0x610 count:16];
    if (!r66) goto label_0x03f0ec;

label_0x03ee80: ;

label_0x03ee84: ;
    if ((*v8) == (*v8)) goto label_0x03ee94;
    r67 = DY_SDK_CALL(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03ee94: ;
    r68 = [v8[0] valueForKey:@"identifier"];
    r69 = [v8[0] valueForKey:@"title"];
    r70 = [((r68 == 0) ? @"" : r68) length];
    if (!r70) goto label_0x03ef08;
    r71 = [(id)r14 containsObject:((r68 == 0) ? @"" : r68)];
    if ((r71 & 1)) goto label_0x03ef1c;
    r72 = [((r69 == 0) ? @"" : r69) length];
    if (!r72) goto label_0x03ef2c;
    r73 = [(id)r14 containsObject:((r69 == 0) ? @"" : r69)];
    if (!r73) goto label_0x03ef2c;
    r74 = [(id)r50 addObject:v8[0]];
    r75 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r66) goto label_0x03ee84;
    r76 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x190 objects:&local_0x610 count:16];
    if (r76) goto label_0x03ee80;
    goto label_0x03f33c;
    r77 = [(r75 + 0) messageFilterTitleForTab:1];
    r78 = [(id)r77 length];
    if (!r78) goto label_0x03f054;
    r79 = [(r75 + 0) messageFilterTitleForTab:1];
    goto label_0x03f060;

label_0x03ef8c: ;
    r80 = [((r68 == 0) ? @"" : r68) isEqualToString:@"friends"];
    if (!r80) goto label_0x03f1ac;
    r81 = [(r75 + 0) messageSectionTitleForId:@"friends" style:style];
    r82 = [(id)r81 length];
    if (r82) goto label_0x03efc8;

label_0x03efc8: ;
    r83 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x150 objects:&local_0x590 count:16];
    if (!r83) goto label_0x03f0ec;

label_0x03efec: ;

label_0x03eff0: ;
    if ((*v8) == (*v8)) goto label_0x03f000;
    r84 = DY_SDK_CALL(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f000: ;
    r85 = [v8[0] valueForKey:@"category"];
    r86 = [(id)r85 integerValue];
    if (r86) goto label_0x03f034;
    r87 = [(id)r50 addObject:v8[0]];
    r88 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r83) goto label_0x03eff0;
    r89 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x150 objects:&local_0x590 count:16];
    if (r89) goto label_0x03efec;
    goto label_0x03f33c;

label_0x03f054: ;

label_0x03f064: ;
    r90 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x210 objects:&local_0x710 count:16];
    if (!r90) goto label_0x03f0ec;

label_0x03f08c: ;

label_0x03f090: ;
    if ((*v8) == (*v8)) goto label_0x03f0a0;
    r91 = DY_SDK_CALL(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f0a0: ;
    r92 = hook_or_fn_0x0484f0(v8[0]);
    if (!r92) goto label_0x03f0bc;
    r93 = [(id)r50 addObject:v8[0]];
    r94 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r90) goto label_0x03f090;
    r95 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x210 objects:&local_0x710 count:16];
    if (r95) goto label_0x03f08c;

label_0x03f0d8: ;

label_0x03f0e0: ;
    goto label_0x03f0f4;

label_0x03f0ec: ;
    r96 = [(id)r50 count];
    if (!r96) goto label_0x03f18c;
    r97 = [NSNumber numberWithInteger:0];
    r98 = [NSDictionary dictionaryWithObjects:&local_0x3f0 forKeys:&local_0x3d0 count:4];
    r99 = [(0 + 1) addObject:r98];
    if ((0 + 1) < @selector(iconOnlyMode)) goto label_0x03ecfc;
    goto label_0x03f5c0;

label_0x03f1ac: ;
    r100 = [@"未读" isEqualToString:@"groups"];
    if (!r100) goto label_0x03f278;
    r101 = [0 messageSectionTitleForId:@"groups" style:style];
    r102 = [(id)r101 length];
    if (r102) goto label_0x03f1e8;

label_0x03f1e8: ;
    r103 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x110 objects:&local_0x510 count:16];
    if (!r103) goto label_0x03f39c;

label_0x03f20c: ;

label_0x03f210: ;
    if ((*v8) == (*v8)) goto label_0x03f220;
    r104 = DY_SDK_CALL(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f220: ;
    r105 = [v8[0] valueForKey:@"category"];
    r106 = [(id)r105 integerValue];
    if (r106 != 1) goto label_0x03f258;
    r107 = [(id)r50 addObject:v8[0]];
    r108 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r103) goto label_0x03f210;
    r109 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x110 objects:&local_0x510 count:16];
    if (r109) goto label_0x03f20c;
    goto label_0x03f33c;

label_0x03f278: ;
    r110 = [(id)r106 isEqualToString:@"system"];
    if (!r110) goto label_0x03f348;
    r111 = [(r108 + 0) messageSectionTitleForId:@"system" style:style];
    r112 = [(id)r111 length];
    if (r112) goto label_0x03f2b4;

label_0x03f2b4: ;
    r113 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0xd0 objects:&local_0x490 count:16];
    if (!r113) goto label_0x03f3a8;

label_0x03f2d8: ;
    if ((*v8) == (*v8)) goto label_0x03f2e8;
    r114 = DY_SDK_CALL(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f2e8: ;
    r115 = [v8[0] valueForKey:@"category"];
    r116 = [(id)r115 integerValue];
    if (r116 != 2) goto label_0x03f320;
    r117 = [(id)r50 addObject:v8[0]];
    r118 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r113) goto label_0x03f2dc;
    r119 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0xd0 objects:&local_0x490 count:16];
    if (r119) goto label_0x03f2d8;

label_0x03f33c: ;
    goto label_0x03f0dc;

label_0x03f348: ;
    r120 = [(id)r15 objectForKeyedSubscript:r116];
    if (!r120) goto label_0x03f3b8;
    r121 = [(id)r15 objectForKeyedSubscript:r116];
    r122 = [(r118 + 0) messageSectionTitleForId:r116 style:style];
    r123 = [(id)r122 length];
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
    r124 = [buildOrderedMessageGroupsFromChats objectForKeyedSubscript:@"name"];
    r125 = [NSString class];
    r126 = DY_SDK_CALL(objc_opt_isKindOfClass, r124, r125, @"name");
    if (!(r126 & 1)) goto label_0x03f418;
    r127 = [buildOrderedMessageGroupsFromChats objectForKeyedSubscript:@"name"];
    if (!(r126 & 1)) goto label_0x03f428;

label_0x03f430: ;
    r128 = [buildOrderedMessageGroupsFromChats objectForKeyedSubscript:@"members"];
    r129 = [NSArray class];
    r130 = DY_SDK_CALL(objc_opt_isKindOfClass, r128, r129, @"members");
    if (!(r130 & 1)) goto label_0x03f470;
    r131 = [buildOrderedMessageGroupsFromChats objectForKeyedSubscript:@"members"];
    r132 = [NSSet setWithArray:r131];
    r133 = [(id)r132 count];
    if (!r133) goto label_0x03f590;
    r134 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x90 objects:&local_0x410 count:16];
    if (!r134) goto label_0x03f598;

label_0x03f4bc: ;

label_0x03f4c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03f4d0;
    r135 = DY_SDK_CALL(objc_enumerationMutation, buildOrderedMessageGroupsFromChats);

label_0x03f4d0: ;
    r136 = [v8[0] valueForKey:@"identifier"];
    r137 = [v8[0] valueForKey:@"title"];
    r138 = [((r136 == 0) ? @"" : r136) length];
    if (!r138) goto label_0x03f540;
    r139 = [(id)r132 containsObject:((r136 == 0) ? @"" : r136)];
    if ((r139 & 1)) goto label_0x03f554;
    r140 = [((r137 == 0) ? @"" : r137) length];
    if (!r140) goto label_0x03f564;
    r141 = [(id)r132 containsObject:((r137 == 0) ? @"" : r137)];
    if (!r141) goto label_0x03f564;
    r142 = [(id)r50 addObject:v8[0]];
    r143 = hook_or_fn_0x0484f0(v8[0], v8[0]);
    if ((0 + 1) < r134) goto label_0x03f4c0;
    r144 = [buildOrderedMessageGroupsFromChats countByEnumeratingWithState:&local_0x90 objects:&local_0x410 count:16];
    if (r144) goto label_0x03f4bc;
    goto label_0x03f59c;

label_0x03f590: ;
    goto label_0x03f5b0;

label_0x03f598: ;
    goto label_0x03f0f4;

label_0x03f5c0: ;
    r145 = [(id)r28 countByEnumeratingWithState:&local_0x250 objects:&local_0x790 count:16];
    if (r145) goto label_0x03ecf8;

label_0x03f5d8: ;
    if ((*stack_chk_guard) != v8) goto label_0x03f60c;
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
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.chat.timelineNicknameColor.v1"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x03f660..0x03f750] // Keys: tkks.chat.timelineNicknameColor.v1
- (void)setChatTimelineNicknameColorHex:(id)chatTimelineNicknameColorHex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v1;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, chatTimelineNicknameColorHex, r1, chatTimelineNicknameColorHex);
    if (!(r2 & 1)) goto label_0x03f6c8;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [chatTimelineNicknameColorHex stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 uppercaseString];

label_0x03f6c8: ;
    r6 = [self defaults];
    r7 = [(id)r6 stringForKey:@"tkks.chat.timelineNicknameColor.v1"];
    r8 = [self defaults];
    r9 = [(id)r8 setObject:r5 forKey:@"tkks.chat.timelineNicknameColor.v1"];
    r10 = [self setCachedChatNicknameColor:0];
    r11 = [((r7 == 0) ? @"" : r7) isEqualToString:r5];
    if ((r11 & 1)) goto label_0x03f740;
    r12 = [self notifyChange];
    return;

label_0x03f740: ;
    return;
}

// [0x03f750..0x03f88c]
- (id)chatTimelineNicknameColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0xc;
    DYVal v0, v3, v4, v5;
    r1 = [self cachedChatNicknameColor];
    if (!r1) goto label_0x03f7b4;
    r2 = [self cachedChatNicknameColor];
    r3 = [UIColor class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x03f7e8;
    r5 = [self cachedChatNicknameColor];
    goto label_0x03f87c;

label_0x03f7b4: ;
    r6 = [(id)v0 chatTimelineNicknameColorHex];
    r7 = [(id)r6 hasPrefix:@"#"];
    if (!(r7 & 1)) goto label_0x03f7f0;
    r8 = [(id)r6 substringFromIndex:1];
    goto label_0x03f7f8;

label_0x03f7e8: ;
    goto label_0x03f87c;
    r9 = [NSScanner scannerWithString:((r6 == 0) ? @"" : r6)];
    r10 = [(id)r6 length];
    if (r10 != 6) goto label_0x03f854;
    r11 = [(id)r9 scanHexInt:&local_0xc];
    if (!(r11 & 1)) goto label_0x03f854;
    r12 = [UIColor colorWithRed:&local_0xc green:v3 blue:v4 alpha:v5];
    r13 = [self setCachedChatNicknameColor:r12];
    goto label_0x03f874;
    r14 = [NSNull null];
    r15 = [self setCachedChatNicknameColor:r14];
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
    r1 = [chatTimelineNicknameColor getRed:(v29 - 0x28) green:&local_0x30 blue:&local_0x28 alpha:&local_0x20];
    if ((r1 & 1)) goto label_0x03f8c0;
    r2 = [chatTimelineNicknameColor getWhite:&local_0x18 alpha:&local_0x20];
    if (!r2) goto label_0x03f8c0;

label_0x03f8c0: ;
    r3 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    r4 = [self setChatTimelineNicknameColorHex:r3];
    goto label_0x03f910;
    r5 = [self setChatTimelineNicknameColorHex:@""];
    return;

label_0x03f904: ;
label_0x03f910: ;
    return;
}

// [0x03f91c..0x03f954] // Keys: tkks.chat.hidePushGuide.v1
- (BOOL)chatHidePushGuide {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.chat.hidePushGuide.v1"];
    return r2;
}

// [0x03f954..0x03f994] // Keys: tkks.chat.hidePushGuide.v1
- (void)setChatHidePushGuide:(BOOL)chatHidePushGuide {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatHidePushGuide forKey:@"tkks.chat.hidePushGuide.v1"];
    [self notifyChange];
    return;
}

// [0x03f994..0x03f9cc] // Keys: tkks.chat.hideQuickBar.v1
- (BOOL)chatHideQuickActionBar {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.chat.hideQuickBar.v1"];
    return r2;
}

// [0x03f9cc..0x03fa0c] // Keys: tkks.chat.hideQuickBar.v1
- (void)setChatHideQuickActionBar:(BOOL)chatHideQuickActionBar {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatHideQuickActionBar forKey:@"tkks.chat.hideQuickBar.v1"];
    [self notifyChange];
    return;
}

// [0x03fa0c..0x03fa64] // Keys: tkks.chat.nicknameMarquee.v1
- (BOOL)chatNicknameMarqueeEnabled {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.chat.nicknameMarquee.v1"];
    if (!r2) goto label_0x03fa50;
    r3 = [(id)r2 boolValue];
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
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatNicknameMarqueeEnabled forKey:@"tkks.chat.nicknameMarquee.v1"];
    [self notifyChange];
    return;
}

// [0x03faa4..0x03fafc] // Keys: tkks.chat.inputMarquee.v1
- (BOOL)chatInputMarqueeEnabled {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.chat.inputMarquee.v1"];
    if (!r2) goto label_0x03fae8;
    r3 = [(id)r2 boolValue];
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
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatInputMarqueeEnabled forKey:@"tkks.chat.inputMarquee.v1"];
    [self notifyChange];
    return;
}

// [0x03fb3c..0x03fb80] // Keys: tkks.profile.enabled
- (BOOL)profileGlassEnabled {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x03fb78;
    r2 = [self defaults];
    r3 = [(id)r2 boolForKey:@"tkks.profile.enabled"];

label_0x03fb78: ;
    return v0;
}

// [0x03fb80..0x03fbc0] // Keys: tkks.profile.enabled
- (void)setProfileGlassEnabled:(BOOL)profileGlassEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:profileGlassEnabled forKey:@"tkks.profile.enabled"];
    [self notifyChange];
    return;
}

// [0x03fbc0..0x03fce0] // Keys: tkks.profile.hiddenTabs
- (id)hiddenProfileTabTitles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self defaults];
    r2 = [(id)r1 stringArrayForKey:@"tkks.profile.hiddenTabs"];
    r3 = [NSMutableArray arrayWithArray:((r2 == 0) ? NSArray0__struct : r2)];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [@{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"} countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x03fcc4;

label_0x03fc54: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03fc64;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"});
    r7 = [(id)r4 boolForKey:(*v8)[0]];
    if (!r7) goto label_0x03fcb0;
    r8 = [@{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"} objectForKeyedSubscript:(*v8)[0]];
    r9 = [(id)r3 containsObject:r8];
    if ((r9 & 1)) goto label_0x03fcb0;
    r10 = [@{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"} objectForKeyedSubscript:(*v8)[0]];
    r11 = [(id)r3 addObject:r10];
    if ((0 + 1) < r5) goto label_0x03fc58;
    r12 = [@{@"DYInsProfileRemoveDailyTab": @"日常", @"DYInsProfileRemoveFavoriteTab": @"收藏", @"DYInsProfileRemoveFootprintTab": @"足迹", @"DYInsProfileRemoveLikeTab": @"喜欢", @"DYInsProfileRemovePostTab": @"作品", @"DYInsProfileRemoveRecommendTab": @"推荐"} countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x03fc54;
    if ((*stack_chk_guard) != (*v8)) goto label_0x03fcdc;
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
    r1 = [NSMutableArray array];
    r2 = [TKKSConfig configurableProfileTabTitles];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x03fd68;

label_0x03fd30: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x03fd40;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [hiddenProfileTabTitles containsObject:(*v8)[0]];
    if (!r5) goto label_0x03fd54;
    r6 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r3) goto label_0x03fd34;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x03fd30;
    r8 = [(id)r1 count];
    r9 = [(id)r2 count];
    if (r8 == r9) goto label_0x03fdc0;
    r10 = [self hiddenProfileTabTitles];
    r11 = [(id)r1 isEqualToArray:r10];
    if ((r11 & 1)) goto label_0x03fdc0;
    r12 = [self defaults];
    r13 = [(id)r12 setObject:r1 forKey:@"tkks.profile.hiddenTabs"];
    r14 = [self notifyChange];
    if ((*stack_chk_guard) != (*v8)) goto label_0x03fddc;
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
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.profile.hiddenElements.v1"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 integerForKey:@"DYInsProfileAddFriendMode"];
    r5 = [(id)r3 integerForKey:@"DYInsProfileVisitorMode"];
    r6 = [(id)r3 integerForKey:@"DYInsProfileSearchMode"];
    if (r6) goto label_0x03fe74;
    r7 = [(id)r3 boolForKey:@"DYInsProfileHideTopSearch"];
    if (!r7) goto label_0x03fe78;

label_0x03fe74: ;

label_0x03fe78: ;
    r8 = [(id)r3 integerForKey:@"DYInsProfileSideBarMode"];
    r9 = [(id)r3 integerForKey:@"DYInsProfileEditMode"];
    return ((r9 == 0) ? ((r8 == 0) ? ((r5 == 0) ? v20 : (r4 != 0)) : v8) : v8);
}

// [0x03feb8..0x03ff14] // Keys: tkks.profile.hiddenElements.v1
- (void)setHiddenProfileElements:(NSUInteger)hiddenProfileElements {
    DYVal r1, r2, r3;
    DYVal v1, v20;
    r1 = [self hiddenProfileElements];
    if (r1 != v20) goto label_0x03fee4;
    return;

label_0x03fee4: ;
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:v20 forKey:@"tkks.profile.hiddenElements.v1"];
    [self notifyChange];
    return;
}

// [0x03ff14..0x03ff4c] // Keys: tkks.userDetail.hiddenElements.v1
- (NSUInteger)hiddenUserDetailElements {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.userDetail.hiddenElements.v1"];
    return r1;
}

// [0x03ff4c..0x03ffa8] // Keys: tkks.userDetail.hiddenElements.v1
- (void)setHiddenUserDetailElements:(NSUInteger)hiddenUserDetailElements {
    DYVal r1, r2, r3;
    DYVal v1, v20;
    r1 = [self hiddenUserDetailElements];
    if (r1 != v20) goto label_0x03ff78;
    return;

label_0x03ff78: ;
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:v20 forKey:@"tkks.userDetail.hiddenElements.v1"];
    [self notifyChange];
    return;
}

// [0x03ffa8..0x03ffe0] // Keys: tkks.msg.hiddenElements.v1
- (NSUInteger)hiddenMessageElements {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.msg.hiddenElements.v1"];
    return r1;
}

// [0x03ffe0..0x04003c] // Keys: tkks.msg.hiddenElements.v1
- (void)setHiddenMessageElements:(NSUInteger)hiddenMessageElements {
    DYVal r1, r2, r3;
    DYVal v1, v20;
    r1 = [self hiddenMessageElements];
    if (r1 != v20) goto label_0x04000c;
    return;

label_0x04000c: ;
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:v20 forKey:@"tkks.msg.hiddenElements.v1"];
    [self notifyChange];
    return;
}

// [0x04003c..0x0400cc] // Keys: tkks.msg.navTitle.v1
- (id)messageNavTitle {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.msg.navTitle.v1"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"tkks.msg.navTitle.v1");
    if (!(r4 & 1)) goto label_0x0400bc;
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r2 stringByTrimmingCharactersInSet:r5];
    return ((r6 == 0) ? @"" : r6);

label_0x0400bc: ;
    return (id)DYVal();
}

// [0x0400cc..0x040174] // Keys: tkks.msg.navTitle.v1
- (void)setMessageNavTitle:(id)messageNavTitle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v1;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, messageNavTitle, r1, messageNavTitle);
    if (!(r2 & 1)) goto label_0x040118;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [messageNavTitle stringByTrimmingCharactersInSet:r3];
    goto label_0x04011c;

label_0x04011c: ;
    r5 = [self messageNavTitle];
    r6 = [(id)r5 isEqualToString:@""];
    if ((r6 & 1)) goto label_0x040164;
    r7 = [self defaults];
    r8 = [(id)r7 setObject:@"" forKey:@"tkks.msg.navTitle.v1"];
    r9 = [self notifyChange];
    return;

label_0x040118: ;
label_0x040164: ;
    return;
}

// [0x040174..0x0401a8] // Keys: tkks.profile.mode
- (NSInteger)profileMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.profile.mode"];
    return ((r2 hi 17) ? 0 : r2);
}

// [0x0401a8..0x040208] // Keys: tkks.profile.mode
- (void)setProfileMode:(NSInteger)profileMode {
    DYVal r1, r2, r3;
    if (profileMode hi 17) goto label_0x0401d0;
    r1 = [self profileMode];
    if (r1 != profileMode) goto label_0x0401d8;

label_0x0401d0: ;
    return;

label_0x0401d8: ;
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:profileMode forKey:@"tkks.profile.mode"];
    [self notifyChange];
    return;
}

// [0x040208..0x040284] // Keys: tkks.userDetail.syncProfile.v1
- (BOOL)userDetailSyncWithProfile {
    DYVal r1, r2, r3, r4;
    DYVal v0, v1;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"tkks.userDetail.syncProfile.v1"];
    if (!r2) goto label_0x040278;
    r3 = [self defaults];
    r4 = [(id)r3 boolForKey:@"tkks.userDetail.syncProfile.v1"];
    goto label_0x04027c;

label_0x040278: ;

label_0x04027c: ;
    return v0;
}

// [0x040284..0x0402dc] // Keys: tkks.userDetail.syncProfile.v1
- (void)setUserDetailSyncWithProfile:(BOOL)profile {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = [self userDetailSyncWithProfile];
    if (profile == r1) goto label_0x0402d4;
    r2 = [self defaults];
    r3 = [(id)r2 setBool:profile forKey:@"tkks.userDetail.syncProfile.v1"];
    [self notifyChange];
    return;

label_0x0402d4: ;
    return;
}

// [0x0402dc..0x040318] // Keys: tkks.userDetail.profileMode.v1
- (NSInteger)userDetailProfileMode {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.userDetail.profileMode.v1"];
    return ((r2 hi 17) ? 0 : r2);
}

// [0x040318..0x040378] // Keys: tkks.userDetail.profileMode.v1
- (void)setUserDetailProfileMode:(NSInteger)userDetailProfileMode {
    DYVal r1, r2, r3;
    DYVal v1;
    if (userDetailProfileMode hi 17) goto label_0x040340;
    r1 = [self userDetailProfileMode];
    if (r1 != userDetailProfileMode) goto label_0x040348;

label_0x040340: ;
    return;

label_0x040348: ;
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:userDetailProfileMode forKey:@"tkks.userDetail.profileMode.v1"];
    [self notifyChange];
    return;
}

// [0x040378..0x0403b0]
- (NSInteger)effectiveUserDetailProfileMode {
    DYVal r1;
    r1 = [self userDetailSyncWithProfile];
    if (!r1) goto label_0x0403a0;
    return [self profileMode];

label_0x0403a0: ;
    return [self userDetailProfileMode];
}

// [0x0403b0..0x040400] // Keys: tkks.userDetail.style.v2
- (NSInteger)userDetailStyle {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    r1 = hook_or_fn_0x3812a4(self);
    if (!r1) goto label_0x0403f4;
    r2 = [self defaults];
    r3 = [(id)r2 integerForKey:@"tkks.userDetail.style.v2"];
    goto label_0x0403f8;

label_0x0403f4: ;

label_0x0403f8: ;
    return v0;
}

// [0x040400..0x040460] // Keys: tkks.userDetail.style.v2
- (void)setUserDetailStyle:(NSInteger)userDetailStyle {
    DYVal r1, r2, r3;
    DYVal v2;
    if (userDetailStyle hi 3) goto label_0x040428;
    r1 = [self userDetailStyle];
    if (r1 != userDetailStyle) goto label_0x040430;

label_0x040428: ;
    return;

label_0x040430: ;
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:userDetailStyle forKey:@"tkks.userDetail.style.v2"];
    [self notifyChange];
    return;
}

// [0x040460..0x040500] // Keys: DYInsProfileHideTagArea, tkks.profile.components
- (NSUInteger)visibleProfileComponents {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v21;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.profile.components"];
    if (v21) goto label_0x0404c8;
    r3 = [self defaults];
    r4 = [(id)r3 setInteger:127 forKey:@"tkks.profile.components"];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 boolForKey:@"DYInsProfileHideTagArea"];
    return ((r6 != 0) ? @selector(iconOnlyMode) : 127);

label_0x0404c8: ;
    return (NSUInteger)DYVal();
}

// [0x040500..0x04055c] // Keys: tkks.profile.components
- (void)setVisibleProfileComponents:(NSUInteger)visibleProfileComponents {
    DYVal r1, r2, r3;
    DYVal v20;
    r1 = [self visibleProfileComponents];
    if (r1 != v20) goto label_0x04052c;
    return;

label_0x04052c: ;
    r2 = [self defaults];
    r3 = [(id)r2 setInteger:v20 forKey:@"tkks.profile.components"];
    [self notifyChange];
    return;
}

// [0x04055c..0x040594] // Keys: tkks.profile.bgMode
- (NSInteger)profileBackgroundMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.profile.bgMode"];
    return r2;
}

// [0x040594..0x0405d4] // Keys: tkks.profile.bgMode
- (void)setProfileBackgroundMode:(NSInteger)profileBackgroundMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:profileBackgroundMode forKey:@"tkks.profile.bgMode"];
    [self notifyChange];
    return;
}

// [0x0405d4..0x04060c] // Keys: tkks.profile.purify
- (BOOL)profilePurifyEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.profile.purify"];
    return r2;
}

// [0x04060c..0x04064c] // Keys: tkks.profile.purify
- (void)setProfilePurifyEnabled:(BOOL)profilePurifyEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:profilePurifyEnabled forKey:@"tkks.profile.purify"];
    [self notifyChange];
    return;
}

// [0x04064c..0x040684] // Keys: tkks.profile.statsGlow.enabled
- (BOOL)profileStatsGlowEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.profile.statsGlow.enabled"];
    return r2;
}

// [0x040684..0x0406c4] // Keys: tkks.profile.statsGlow.enabled
- (void)setProfileStatsGlowEnabled:(BOOL)profileStatsGlowEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:profileStatsGlowEnabled forKey:@"tkks.profile.statsGlow.enabled"];
    [self notifyChange];
    return;
}

// [0x0406c4..0x040714] // Keys: tkks.profile.statsGlow.speed
- (double)profileStatsGlowSpeed {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 doubleForKey:@"tkks.profile.statsGlow.speed"];
    return 3;
}

// [0x040714..0x04076c] // Keys: tkks.profile.statsGlow.speed
- (void)setProfileStatsGlowSpeed:(double)profileStatsGlowSpeed {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.profile.statsGlow.speed" forKey:v3];
    [self notifyChange];
    return;
}

// [0x04076c..0x0407a4] // Keys: tkks.headerMode
- (NSInteger)headerMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.headerMode"];
    return r2;
}

// [0x0407a4..0x0407e4] // Keys: tkks.headerMode
- (void)setHeaderMode:(NSInteger)headerMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:headerMode forKey:@"tkks.headerMode"];
    [self notifyChange];
    return;
}

// [0x0407e4..0x04081c] // Keys: tkks.floatingTabBar.v2
- (BOOL)floatingTabBarEnabled {
    DYVal r1, r2;
    DYVal v2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.floatingTabBar.v2"];
    return r2;
}

// [0x04081c..0x04085c] // Keys: tkks.floatingTabBar.v2
- (void)setFloatingTabBarEnabled:(BOOL)floatingTabBarEnabled {
    DYVal r1, r2;
    DYVal v2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:floatingTabBarEnabled forKey:@"tkks.floatingTabBar.v2"];
    [self notifyChange];
    return;
}

// [0x04085c..0x040894] // Keys: tkks.liquidGlass.mode
- (NSInteger)liquidGlassMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.liquidGlass.mode"];
    return r2;
}

// [0x040894..0x0408d4] // Keys: tkks.liquidGlass.mode
- (void)setLiquidGlassMode:(NSInteger)liquidGlassMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:liquidGlassMode forKey:@"tkks.liquidGlass.mode"];
    [self notifyChange];
    return;
}

// [0x0408d4..0x04090c] // Keys: tkks.sparkles
- (BOOL)sparklesEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.sparkles"];
    return r2;
}

// [0x04090c..0x04094c] // Keys: tkks.sparkles
- (void)setSparklesEnabled:(BOOL)sparklesEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:sparklesEnabled forKey:@"tkks.sparkles"];
    [self notifyChange];
    return;
}

// [0x04094c..0x040984] // Keys: tkks.mist.chatTop.on
- (BOOL)chatTopMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.mist.chatTop.on"];
    return r2;
}

// [0x040984..0x0409c4] // Keys: tkks.mist.chatTop.on
- (void)setChatTopMistEnabled:(BOOL)chatTopMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatTopMistEnabled forKey:@"tkks.mist.chatTop.on"];
    [self notifyChange];
    return;
}

// [0x0409c4..0x040a00] // Keys: tkks.mist.chatTop.intensity
- (double)chatTopMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.chatTop.intensity");
    return d0;
}

// [0x040a00..0x040a4c] // Keys: tkks.mist.chatTop.intensity
- (void)setChatTopMistIntensity:(double)chatTopMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.chatTop.intensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x040a4c..0x040a88] // Keys: tkks.mist.chatTop.range
- (double)chatTopMistRange {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048414(r1, @"tkks.mist.chatTop.range");
    return d0;
}

// [0x040a88..0x040ac8] // Keys: tkks.mist.chatTop.range
- (void)setChatTopMistRange:(double)chatTopMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.chatTop.range" forKey:v3];
    [self notifyChange];
    return;
}

// [0x040ac8..0x040b00] // Keys: tkks.mist.chatBot.on
- (BOOL)chatBottomMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.mist.chatBot.on"];
    return r2;
}

// [0x040b00..0x040b40] // Keys: tkks.mist.chatBot.on
- (void)setChatBottomMistEnabled:(BOOL)chatBottomMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatBottomMistEnabled forKey:@"tkks.mist.chatBot.on"];
    [self notifyChange];
    return;
}

// [0x040b40..0x040b7c] // Keys: tkks.mist.chatBot.intensity
- (double)chatBottomMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.chatBot.intensity");
    return d0;
}

// [0x040b7c..0x040bc8] // Keys: tkks.mist.chatBot.intensity
- (void)setChatBottomMistIntensity:(double)chatBottomMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.chatBot.intensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x040bc8..0x040c04] // Keys: tkks.mist.chatBot.range
- (double)chatBottomMistRange {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048414(r1, @"tkks.mist.chatBot.range");
    return d0;
}

// [0x040c04..0x040c44] // Keys: tkks.mist.chatBot.range
- (void)setChatBottomMistRange:(double)chatBottomMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.chatBot.range" forKey:v3];
    [self notifyChange];
    return;
}

// [0x040c44..0x040c7c] // Keys: DYInsDYskinChatQuickActionGlass
- (BOOL)chatQuickActionGlassEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"DYInsDYskinChatQuickActionGlass"];
    return r2;
}

// [0x040c7c..0x040cbc] // Keys: DYInsDYskinChatQuickActionGlass
- (void)setChatQuickActionGlassEnabled:(BOOL)chatQuickActionGlassEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:chatQuickActionGlassEnabled forKey:@"DYInsDYskinChatQuickActionGlass"];
    [self notifyChange];
    return;
}

// [0x040cbc..0x040cf4] // Keys: tkks.mist.msgTop.on
- (BOOL)msgTopMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.mist.msgTop.on"];
    return r2;
}

// [0x040cf4..0x040d34] // Keys: tkks.mist.msgTop.on
- (void)setMsgTopMistEnabled:(BOOL)msgTopMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:msgTopMistEnabled forKey:@"tkks.mist.msgTop.on"];
    [self notifyChange];
    return;
}

// [0x040d34..0x040d70] // Keys: tkks.mist.msgTop.intensity
- (double)msgTopMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.msgTop.intensity");
    return d0;
}

// [0x040d70..0x040dbc] // Keys: tkks.mist.msgTop.intensity
- (void)setMsgTopMistIntensity:(double)msgTopMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.msgTop.intensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x040dbc..0x040e00] // Keys: tkks.mist.msgTop.range
- (double)msgTopMistRange {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.msgTop.range");
    return 90;
}

// [0x040e00..0x040e40] // Keys: tkks.mist.msgTop.range
- (void)setMsgTopMistRange:(double)msgTopMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.msgTop.range" forKey:v3];
    [self notifyChange];
    return;
}

// [0x040e40..0x040e78] // Keys: tkks.mist.msgBot.on
- (BOOL)msgBottomMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.mist.msgBot.on"];
    return r2;
}

// [0x040e78..0x040eb8] // Keys: tkks.mist.msgBot.on
- (void)setMsgBottomMistEnabled:(BOOL)msgBottomMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:msgBottomMistEnabled forKey:@"tkks.mist.msgBot.on"];
    [self notifyChange];
    return;
}

// [0x040eb8..0x040ef4] // Keys: tkks.mist.msgBot.intensity
- (double)msgBottomMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.msgBot.intensity");
    return d0;
}

// [0x040ef4..0x040f40] // Keys: tkks.mist.msgBot.intensity
- (void)setMsgBottomMistIntensity:(double)msgBottomMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.msgBot.intensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x040f40..0x040f84] // Keys: tkks.mist.msgBot.range
- (double)msgBottomMistRange {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.msgBot.range");
    return 90;
}

// [0x040f84..0x040fc4] // Keys: tkks.mist.msgBot.range
- (void)setMsgBottomMistRange:(double)msgBottomMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.msgBot.range" forKey:v3];
    [self notifyChange];
    return;
}

// [0x040fc4..0x040ffc] // Keys: tkks.mist.profTop.on
- (BOOL)profileTopMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.mist.profTop.on"];
    return r2;
}

// [0x040ffc..0x04103c] // Keys: tkks.mist.profTop.on
- (void)setProfileTopMistEnabled:(BOOL)profileTopMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:profileTopMistEnabled forKey:@"tkks.mist.profTop.on"];
    [self notifyChange];
    return;
}

// [0x04103c..0x041078] // Keys: tkks.mist.profTop.intensity
- (double)profileTopMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.profTop.intensity");
    return d0;
}

// [0x041078..0x0410c4] // Keys: tkks.mist.profTop.intensity
- (void)setProfileTopMistIntensity:(double)profileTopMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.profTop.intensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x0410c4..0x041108] // Keys: tkks.mist.profTop.range
- (double)profileTopMistRange {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.profTop.range");
    return 90;
}

// [0x041108..0x041148] // Keys: tkks.mist.profTop.range
- (void)setProfileTopMistRange:(double)profileTopMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.profTop.range" forKey:v3];
    [self notifyChange];
    return;
}

// [0x041148..0x041180] // Keys: tkks.mist.profBot.on
- (BOOL)profileBottomMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.mist.profBot.on"];
    return r2;
}

// [0x041180..0x0411c0] // Keys: tkks.mist.profBot.on
- (void)setProfileBottomMistEnabled:(BOOL)profileBottomMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:profileBottomMistEnabled forKey:@"tkks.mist.profBot.on"];
    [self notifyChange];
    return;
}

// [0x0411c0..0x0411fc] // Keys: tkks.mist.profBot.intensity
- (double)profileBottomMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.profBot.intensity");
    return d0;
}

// [0x0411fc..0x041248] // Keys: tkks.mist.profBot.intensity
- (void)setProfileBottomMistIntensity:(double)profileBottomMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.profBot.intensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x041248..0x04128c] // Keys: tkks.mist.profBot.range
- (double)profileBottomMistRange {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.profBot.range");
    return 90;
}

// [0x04128c..0x0412cc] // Keys: tkks.mist.profBot.range
- (void)setProfileBottomMistRange:(double)profileBottomMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.profBot.range" forKey:v3];
    [self notifyChange];
    return;
}

// [0x0412cc..0x041304] // Keys: tkks.mist.udTop.on
- (BOOL)userDetailTopMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.mist.udTop.on"];
    return r2;
}

// [0x041304..0x041344] // Keys: tkks.mist.udTop.on
- (void)setUserDetailTopMistEnabled:(BOOL)userDetailTopMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:userDetailTopMistEnabled forKey:@"tkks.mist.udTop.on"];
    [self notifyChange];
    return;
}

// [0x041344..0x041380] // Keys: tkks.mist.udTop.intensity
- (double)userDetailTopMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.udTop.intensity");
    return d0;
}

// [0x041380..0x0413cc] // Keys: tkks.mist.udTop.intensity
- (void)setUserDetailTopMistIntensity:(double)userDetailTopMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.udTop.intensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x0413cc..0x041410] // Keys: tkks.mist.udTop.range
- (double)userDetailTopMistRange {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048420(r1, @"tkks.mist.udTop.range");
    return 90;
}

// [0x041410..0x041450] // Keys: tkks.mist.udTop.range
- (void)setUserDetailTopMistRange:(double)userDetailTopMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.udTop.range" forKey:v3];
    [self notifyChange];
    return;
}

// [0x041450..0x041454]
- (BOOL)userDetailBottomMistEnabled {
    return self->_userDetailBottomMistEnabled;
}

// [0x041454..0x041488] // Keys: tkks.mist.udBot.on
- (void)setUserDetailBottomMistEnabled:(BOOL)userDetailBottomMistEnabled {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:0 forKey:@"tkks.mist.udBot.on"];
    return;
}

// [0x041488..0x0414c4] // Keys: tkks.mist.udBot.intensity
- (double)userDetailBottomMistIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048484(r1, @"tkks.mist.udBot.intensity");
    return d0;
}

// [0x0414c4..0x041510] // Keys: tkks.mist.udBot.intensity
- (void)setUserDetailBottomMistIntensity:(double)userDetailBottomMistIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.udBot.intensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x041510..0x04154c] // Keys: tkks.mist.udBot.range
- (double)userDetailBottomMistRange {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = hook_or_fn_0x048414(r1, @"tkks.mist.udBot.range");
    return d0;
}

// [0x04154c..0x04158c] // Keys: tkks.mist.udBot.range
- (void)setUserDetailBottomMistRange:(double)userDetailBottomMistRange {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.mist.udBot.range" forKey:v3];
    [self notifyChange];
    return;
}

// [0x04158c..0x04161c] // Keys: DYInsDYskinDockScale
- (double)dockScale {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsDYskinDockScale"];
    if (!r2) goto label_0x041610;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"DYInsDYskinDockScale"];
    if ((r4 - 0x7e) < -56) goto label_0x041610;

label_0x041610: ;
    return d0;
}

// [0x04161c..0x041678] // Keys: DYInsDYskinDockScale
- (void)setDockScale:(double)dockScale {
    DYVal r1, r2;
    DYVal v20;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:v20 forKey:@"DYInsDYskinDockScale"];
    [self notifyChange];
    return;
}

// [0x041678..0x041708] // Keys: DYInsDYskinDockLength
- (double)dockLengthDelta {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsDYskinDockLength"];
    if (!r2) goto label_0x0416fc;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"DYInsDYskinDockLength"];
    goto label_0x041700;

label_0x0416fc: ;

label_0x041700: ;
    return d0;
}

// [0x041708..0x04175c] // Keys: DYInsDYskinDockLength
- (void)setDockLengthDelta:(double)dockLengthDelta {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:dockLengthDelta forKey:@"DYInsDYskinDockLength"];
    [self notifyChange];
    return;
}

// [0x04175c..0x0417ec] // Keys: DYInsDYskinDockHeight
- (double)dockHeightDelta {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = [(id)r1 objectForKey:@"DYInsDYskinDockHeight"];
    if (!r2) goto label_0x0417e0;
    r3 = [self defaults];
    r4 = [(id)r3 integerForKey:@"DYInsDYskinDockHeight"];
    goto label_0x0417e4;

label_0x0417e0: ;

label_0x0417e4: ;
    return d0;
}

// [0x0417ec..0x04183c] // Keys: DYInsDYskinDockHeight
- (void)setDockHeightDelta:(double)dockHeightDelta {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:dockHeightDelta forKey:@"DYInsDYskinDockHeight"];
    [self notifyChange];
    return;
}

// [0x04183c..0x041878] // Keys: tkks.blurIntensity
- (double)backgroundBlurIntensity {
    DYVal r1, r2;
    double d0 = 0.0;
    r1 = [self defaults];
    r2 = [(id)r1 doubleForKey:@"tkks.blurIntensity"];
    return d0;
}

// [0x041878..0x0418bc] // Keys: tkks.blurIntensity
- (void)setBackgroundBlurIntensity:(double)backgroundBlurIntensity {
    DYVal r1, r2;
    DYVal v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.blurIntensity" forKey:v3];
    [self notifyChange];
    return;
}

// [0x0418bc..0x0418f4] // Keys: tkks.appearance.mode
- (NSInteger)appearanceMode {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.appearance.mode"];
    return r2;
}

// [0x0418f4..0x041944] // Keys: tkks.appearance.mode
- (void)setAppearanceMode:(NSInteger)appearanceMode {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:appearanceMode forKey:@"tkks.appearance.mode"];
    r3 = [self wallpaperRevision];
    r4 = [self setWallpaperRevision:(r3 + 1)];
    [self notifyChange];
    return;
}

// [0x041944..0x04197c] // Keys: tkks.wallpaper.separatePages
- (BOOL)useSeparatePageWallpapers {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.wallpaper.separatePages"];
    return r2;
}

// [0x04197c..0x0419cc] // Keys: tkks.wallpaper.separatePages
- (void)setUseSeparatePageWallpapers:(BOOL)useSeparatePageWallpapers {
    DYVal r1, r2, r3, r4;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:useSeparatePageWallpapers forKey:@"tkks.wallpaper.separatePages"];
    r3 = [self wallpaperRevision];
    r4 = [self setWallpaperRevision:(r3 + 1)];
    [self notifyChange];
    return;
}

// [0x0419cc..0x0419ec]
- (NSInteger)preferredInterfaceStyle {
    DYVal r1;
    r1 = [self appearanceMode];
    return ((r1 != 1) ? ((r1 == 2) ? r1 : 0) : (0 + 1));
}

// [0x0419ec..0x041c84]
- (BOOL)isDarkActiveForTraitCollection:(id)isDarkActiveForTraitCollection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self appearanceMode];
    if (r1 == 2) goto label_0x041a28;
    if (r1 != 1) goto label_0x041a30;

label_0x041a20: ;
    goto label_0x041c48;

label_0x041a28: ;
    goto label_0x041c48;

label_0x041a30: ;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 connectedScenes];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x041b24;

label_0x041a7c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x041a8c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x041a8c: ;
    r6 = [UIWindowScene class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x041b0c;
    r8 = [v8[0] activationState];
    if (!r8) goto label_0x041ab4;
    r9 = [v8[0] activationState];
    if (r9 != 1) goto label_0x041b08;

label_0x041ab4: ;
    r10 = hook_or_fn_0x038560(17, 0, 0);
    if (!r10) goto label_0x041ae4;
    r11 = [v8[0] traitOverrides];
    r12 = [UITraitUserInterfaceStyle class];
    r13 = [(id)r11 containsTrait:r12];
    goto label_0x041ae8;

label_0x041ae4: ;

label_0x041ae8: ;
    r14 = [v8[0] traitCollection];
    r15 = [(id)r14 userInterfaceStyle];
    if ((0 & 1)) goto label_0x041b08;
    if (r15) goto label_0x041c34;
    if ((0 + 1) < r4) goto label_0x041a80;
    r16 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r16) goto label_0x041a7c;
    r17 = UIApplication.sharedApplication;
    r18 = [(id)r17 connectedScenes];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r19) goto label_0x041bf4;

label_0x041b64: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x041b74;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x041b74: ;
    r21 = [UIWindowScene class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r21);
    if (!(r22 & 1)) goto label_0x041be0;
    r23 = hook_or_fn_0x038560(v8[0], 17, 0, 0);
    if (!r23) goto label_0x041bb8;
    r24 = [v8[0] traitOverrides];
    r25 = [UITraitUserInterfaceStyle class];
    r26 = [(id)r24 containsTrait:r25];
    goto label_0x041bbc;

label_0x041bb8: ;

label_0x041bbc: ;
    r27 = [v8[0] traitCollection];
    r28 = [(id)r27 userInterfaceStyle];
    if ((0 & 1)) goto label_0x041be0;
    if (r28) goto label_0x041c38;
    if ((0 + 1) < r19) goto label_0x041b68;
    r29 = [(id)r18 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r29) goto label_0x041b64;
    r30 = UIScreen.mainScreen;
    r31 = [(id)r30 traitCollection];
    r32 = [(id)r31 userInterfaceStyle];
    if (!r32) goto label_0x041c60;
    goto label_0x041c40;

label_0x041c40: ;
    if ((*stack_chk_guard) != v8) goto label_0x041c80;
    return (r28 == 2);

label_0x041c60: ;
    if (!isDarkActiveForTraitCollection) goto label_0x041a20;
    r33 = [isDarkActiveForTraitCollection userInterfaceStyle];
    if (!r33) goto label_0x041a20;
    r34 = [isDarkActiveForTraitCollection userInterfaceStyle];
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
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.board.showDaily"];
    return r2;
}

// [0x041cbc..0x041cfc] // Keys: tkks.board.showDaily
- (void)setShowDailySkylightCard:(BOOL)showDailySkylightCard {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:showDailySkylightCard forKey:@"tkks.board.showDaily"];
    [self notifyChange];
    return;
}

// [0x041cfc..0x041d34] // Keys: tkks.board.showPieces
- (BOOL)showBoardPiecesCard {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.board.showPieces"];
    return r2;
}

// [0x041d34..0x041d74] // Keys: tkks.board.showPieces
- (void)setShowBoardPiecesCard:(BOOL)showBoardPiecesCard {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:showBoardPiecesCard forKey:@"tkks.board.showPieces"];
    [self notifyChange];
    return;
}

// [0x041d74..0x041dac] // Keys: tkks.board.showBubbleWall
- (BOOL)showBubbleWall {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.board.showBubbleWall"];
    return r2;
}

// [0x041dac..0x041dec] // Keys: tkks.board.showBubbleWall
- (void)setShowBubbleWall:(BOOL)showBubbleWall {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:showBubbleWall forKey:@"tkks.board.showBubbleWall"];
    [self notifyChange];
    return;
}

// [0x041dec..0x041e24] // Keys: tkks.board.bubbleGravity.v1
- (BOOL)bubbleWallGravityEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.board.bubbleGravity.v1"];
    return r2;
}

// [0x041e24..0x041e64] // Keys: tkks.board.bubbleGravity.v1
- (void)setBubbleWallGravityEnabled:(BOOL)bubbleWallGravityEnabled {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:bubbleWallGravityEnabled forKey:@"tkks.board.bubbleGravity.v1"];
    [self notifyChange];
    return;
}

// [0x041e64..0x041e9c] // Keys: tkks.board.showCouple
- (BOOL)showCoupleCard {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.board.showCouple"];
    return r2;
}

// [0x041e9c..0x041edc] // Keys: tkks.board.showCouple
- (void)setShowCoupleCard:(BOOL)showCoupleCard {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:showCoupleCard forKey:@"tkks.board.showCouple"];
    [self notifyChange];
    return;
}

// [0x041edc..0x041f14] // Keys: tkks.board.showCountdown
- (BOOL)showCountdownBar {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 boolForKey:@"tkks.board.showCountdown"];
    return r2;
}

// [0x041f14..0x041f54] // Keys: tkks.board.showCountdown
- (void)setShowCountdownBar:(BOOL)showCountdownBar {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setBool:showCountdownBar forKey:@"tkks.board.showCountdown"];
    [self notifyChange];
    return;
}

// [0x041f54..0x0420b0]
- (id)normalizedBoardModuleOrder:(id)normalizedBoardModuleOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [TKKSConfig defaultBoardModuleOrder];
    r2 = [(id)r1 count];
    r3 = [NSMutableArray arrayWithCapacity:r2];
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, normalizedBoardModuleOrder, r4, r2);
    if (!(r5 & 1)) goto label_0x042040;
    r6 = [normalizedBoardModuleOrder countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r6) goto label_0x04203c;

label_0x041fc8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x041fd8;
    r7 = DY_SDK_CALL(objc_enumerationMutation, normalizedBoardModuleOrder);

label_0x041fd8: ;
    r8 = [NSNumber class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x042024;
    r10 = [v8[0] integerValue];
    if (r10 hi 4) goto label_0x042024;
    r11 = [NSNumber numberWithInteger:r10];
    r12 = [(id)r3 containsObject:r11];
    if ((r12 & 1)) goto label_0x042020;
    r13 = [(id)r3 addObject:r11];
    if ((0 + 1) < r6) goto label_0x041fcc;
    r14 = [normalizedBoardModuleOrder countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r14) goto label_0x041fc8;
    r15 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r15) goto label_0x042084;

label_0x042050: ;
    if ((*v8) == (*v8)) goto label_0x042060;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r17 = [(id)r3 containsObject:(*v8)[0]];
    if ((r17 & 1)) goto label_0x042070;
    r18 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r15) goto label_0x042054;
    r19 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r19) goto label_0x042050;
    r20 = [(id)r3 copy];
    if ((*stack_chk_guard) != (*v8)) goto label_0x0420ac;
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
    r1 = [self defaults];
    r2 = [(id)r1 arrayForKey:@"tkks.board.moduleOrder.v1"];
    r3 = [self normalizedBoardModuleOrder:r2];
    return r3;
}

// [0x04210c..0x042180] // Keys: tkks.board.moduleOrder.v1
- (void)setBoardModuleOrder:(id)boardModuleOrder {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v1;
    r1 = [self normalizedBoardModuleOrder:boardModuleOrder];
    r2 = [self boardModuleOrder];
    r3 = [(id)r2 isEqualToArray:r1];
    if ((r3 & 1)) goto label_0x042174;
    r4 = [self defaults];
    r5 = [(id)r4 setObject:r1 forKey:@"tkks.board.moduleOrder.v1"];
    r6 = [self notifyChange];

label_0x042174: ;
    return;
}

// [0x042180..0x0421d8] // Keys: tkks.pieces.title
- (id)piecesTitle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.pieces.title"];
    return ((r2 == 0) ? @"Pieces" : r2);
}

// [0x0421d8..0x04222c] // Keys: tkks.pieces.title
- (void)setPiecesTitle:(id)piecesTitle {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = piecesTitle.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"Pieces" : piecesTitle) forKey:@"tkks.pieces.title"];
    [self notifyChange];
    return;
}

// [0x04222c..0x042278] // Keys: tkks.pieces.subtitleFormat
- (id)piecesSubtitleFormat {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.pieces.subtitleFormat"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x042278..0x0422c4] // Keys: tkks.pieces.subtitleFormat
- (void)setPiecesSubtitleFormat:(id)piecesSubtitleFormat {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((piecesSubtitleFormat == 0) ? @"" : piecesSubtitleFormat) forKey:@"tkks.pieces.subtitleFormat"];
    [self notifyChange];
    return;
}

// [0x0422c4..0x042310] // Keys: tkks.pieces.quoteEN
- (id)piecesQuoteEN {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.pieces.quoteEN"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x042310..0x04235c] // Keys: tkks.pieces.quoteEN
- (void)setPiecesQuoteEN:(id)piecesQuoteEN {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((piecesQuoteEN == 0) ? @"" : piecesQuoteEN) forKey:@"tkks.pieces.quoteEN"];
    [self notifyChange];
    return;
}

// [0x04235c..0x0423a8] // Keys: tkks.pieces.quoteZH
- (id)piecesQuoteZH {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.pieces.quoteZH"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x0423a8..0x0423f4] // Keys: tkks.pieces.quoteZH
- (void)setPiecesQuoteZH:(id)piecesQuoteZH {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((piecesQuoteZH == 0) ? @"" : piecesQuoteZH) forKey:@"tkks.pieces.quoteZH"];
    [self notifyChange];
    return;
}

// [0x0423f4..0x04242c] // Keys: tkks.board.cardStyle.v1
- (NSInteger)boardCardStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.board.cardStyle.v1"];
    return r2;
}

// [0x04242c..0x04246c] // Keys: tkks.board.cardStyle.v1
- (void)setBoardCardStyle:(NSInteger)boardCardStyle {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:boardCardStyle forKey:@"tkks.board.cardStyle.v1"];
    [self notifyChange];
    return;
}

// [0x04246c..0x0424c4] // Keys: tkks.couple.bondLabel
- (id)coupleBondLabel {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.couple.bondLabel"];
    return ((r2 == 0) ? @"♥ 相恋纪念" : r2);
}

// [0x0424c4..0x042518] // Keys: tkks.couple.bondLabel
- (void)setCoupleBondLabel:(id)coupleBondLabel {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = coupleBondLabel.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"♥ 相恋纪念" : coupleBondLabel) forKey:@"tkks.couple.bondLabel"];
    [self notifyChange];
    return;
}

// [0x042518..0x042570] // Keys: tkks.couple.leftName
- (id)coupleLeftName {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.couple.leftName"];
    return ((r2 == 0) ? @"Tuki" : r2);
}

// [0x042570..0x0425bc] // Keys: tkks.couple.leftName
- (void)setCoupleLeftName:(id)coupleLeftName {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((coupleLeftName == 0) ? @"" : coupleLeftName) forKey:@"tkks.couple.leftName"];
    [self notifyChange];
    return;
}

// [0x0425bc..0x042614] // Keys: tkks.couple.rightName
- (id)coupleRightName {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.couple.rightName"];
    return ((r2 == 0) ? @"(づ'▽')づ (言)" : r2);
}

// [0x042614..0x042660] // Keys: tkks.couple.rightName
- (void)setCoupleRightName:(id)coupleRightName {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((coupleRightName == 0) ? @"" : coupleRightName) forKey:@"tkks.couple.rightName"];
    [self notifyChange];
    return;
}

// [0x042660..0x0426b8] // Keys: tkks.couple.startDate
- (id)coupleStartDate {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.couple.startDate"];
    return ((r2 == 0) ? @"2024-05-20" : r2);
}

// [0x0426b8..0x04270c] // Keys: tkks.couple.startDate
- (void)setCoupleStartDate:(id)coupleStartDate {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = coupleStartDate.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"2024-05-20" : coupleStartDate) forKey:@"tkks.couple.startDate"];
    [self notifyChange];
    return;
}

// [0x04270c..0x042764] // Keys: tkks.countdown.label
- (id)countdownLabel {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.countdown.label"];
    return ((r2 == 0) ? @"下次见面" : r2);
}

// [0x042764..0x0427b8] // Keys: tkks.countdown.label
- (void)setCountdownLabel:(id)countdownLabel {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = countdownLabel.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"下次见面" : countdownLabel) forKey:@"tkks.countdown.label"];
    [self notifyChange];
    return;
}

// [0x0427b8..0x042810] // Keys: tkks.countdown.targetDate
- (id)countdownTargetDate {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.countdown.targetDate"];
    return ((r2 == 0) ? @"2026-12-31" : r2);
}

// [0x042810..0x042864] // Keys: tkks.countdown.targetDate
- (void)setCountdownTargetDate:(id)countdownTargetDate {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = countdownTargetDate.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"2026-12-31" : countdownTargetDate) forKey:@"tkks.countdown.targetDate"];
    [self notifyChange];
    return;
}

// [0x042864..0x0428bc] // Keys: tkks.todayMood
- (id)todayMoodText {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.todayMood"];
    return ((r2 == 0) ? @"☕ 摸鱼中" : r2);
}

// [0x0428bc..0x042910] // Keys: tkks.todayMood
- (void)setTodayMoodText:(id)todayMoodText {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = todayMoodText.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"☕ 摸鱼中" : todayMoodText) forKey:@"tkks.todayMood"];
    [self notifyChange];
    return;
}

// [0x042910..0x04294c] // Keys: tkks.board.moodIndex
- (NSInteger)moodRadioIndex {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.board.moodIndex"];
    return ((r2 < 5) ? r2 : 0);
}

// [0x04294c..0x0429d4] // Keys: tkks.board.moodIndex, tkks.todayMood
- (void)setMoodRadioIndex:(NSInteger)moodRadioIndex {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((moodRadioIndex < 5) ? moodRadioIndex : 0) forKey:@"tkks.board.moodIndex"];
    r3 = [self defaults];
    r4 = [@[@"🎧 听歌中", @"☕ 摸鱼中", @"✨ 好心情", @"🍜 干饭中", @"🌙 想睡觉"] objectAtIndexedSubscript:((moodRadioIndex < 5) ? moodRadioIndex : 0)];
    r5 = [(id)r3 setObject:r4 forKey:@"tkks.todayMood"];
    [self notifyChange];
    return;
}

// [0x0429d4..0x042a20] // Keys: tkks.board.customQuote
- (id)dailyCustomQuote {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.board.customQuote"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x042a20..0x042a6c] // Keys: tkks.board.customQuote
- (void)setDailyCustomQuote:(id)dailyCustomQuote {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((dailyCustomQuote == 0) ? @"" : dailyCustomQuote) forKey:@"tkks.board.customQuote"];
    [self notifyChange];
    return;
}

// [0x042a6c..0x042ac4] // Keys: tkks.board.habitTitle
- (id)habitTitle {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.board.habitTitle"];
    return ((r2 == 0) ? @"每日喝水 & 早睡" : r2);
}

// [0x042ac4..0x042b18] // Keys: tkks.board.habitTitle
- (void)setHabitTitle:(id)habitTitle {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = habitTitle.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"每日喝水 & 早睡" : habitTitle) forKey:@"tkks.board.habitTitle"];
    [self notifyChange];
    return;
}

// [0x042b18..0x042b70] // Keys: tkks.board.habitEmoji
- (id)habitEmoji {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.board.habitEmoji"];
    return ((r2 == 0) ? @"💧" : r2);
}

// [0x042b70..0x042bc4] // Keys: tkks.board.habitEmoji
- (void)setHabitEmoji:(id)habitEmoji {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = habitEmoji.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"💧" : habitEmoji) forKey:@"tkks.board.habitEmoji"];
    [self notifyChange];
    return;
}

// [0x042bc4..0x042c1c] // Keys: tkks.board.quickNote
- (id)quickNoteText {
    DYVal r1, r2;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.board.quickNote"];
    return ((r2 == 0) ? @"记得早点休息，照顾好自己" : r2);
}

// [0x042c1c..0x042c70] // Keys: tkks.board.quickNote
- (void)setQuickNoteText:(id)quickNoteText {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = quickNoteText.length;
    r3 = [(id)r1 setObject:((r2 == 0) ? @"记得早点休息，照顾好自己" : quickNoteText) forKey:@"tkks.board.quickNote"];
    [self notifyChange];
    return;
}

// [0x042c70..0x042cf0]
- (id)cycleTodayMood {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    r1 = [self todayMoodText];
    r2 = [@[@"☕ 摸鱼中", @"🎧 听歌发呆", @"✨ 好心情", @"🌙 准备睡觉", @"🍜 觅食中", @"💼 忙碌中"] indexOfObject:r1];
    if (r2 != 9223372036854775807) goto label_0x042cb4;
    goto label_0x042cc8;

label_0x042cb4: ;
    r3 = [@[@"☕ 摸鱼中", @"🎧 听歌发呆", @"✨ 好心情", @"🌙 准备睡觉", @"🍜 觅食中", @"💼 忙碌中"] count];

label_0x042cc8: ;
    r4 = [@[@"☕ 摸鱼中", @"🎧 听歌发呆", @"✨ 好心情", @"🌙 准备睡觉", @"🍜 觅食中", @"💼 忙碌中"] objectAtIndexedSubscript:v2];
    r5 = [self setTodayMoodText:r4];
    return r4;
}

// [0x042cf0..0x042d6c] // Keys: tkks.board.habitDates.v1
- (id)habitCheckedDateSet {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v1;
    r1 = [self defaults];
    r2 = [(id)r1 arrayForKey:@"tkks.board.habitDates.v1"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"tkks.board.habitDates.v1");
    if (!(r4 & 1)) goto label_0x042d50;
    r5 = [NSSet setWithArray:r2];
    goto label_0x042d5c;

label_0x042d50: ;
    r6 = [(id)v0 set];
    return r6;

label_0x042d5c: ;
    return (id)DYVal();
}

// [0x042d6c..0x042de0]
- (BOOL)isHabitCheckedInToday {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self isoDateFormatter];
    r2 = [NSDate date];
    r3 = [(id)r1 stringFromDate:r2];
    r4 = [self habitCheckedDateSet];
    r5 = [(id)r4 containsObject:r3];
    return r5;
}

// [0x042de0..0x042f08] // Keys: tkks.board.habitDates.v1
- (BOOL)toggleHabitCheckInToday {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v1;
    r1 = [self isoDateFormatter];
    r2 = [NSDate date];
    r3 = [(id)r1 stringFromDate:r2];
    r4 = [self habitCheckedDateSet];
    r5 = [(id)r4 mutableCopy];
    r6 = [(id)r5 containsObject:r3];
    if (!r6) goto label_0x042e68;
    r7 = [(id)r5 removeObject:r3];
    goto label_0x042e6c;
    r8 = [(id)r5 addObject:r3];

label_0x042e6c: ;
    r9 = [(id)r5 allObjects];
    r10 = [(id)r9 sortedArrayUsingSelector:@selector(compare:)];
    r11 = [(id)r10 count];
    if (r11 < 61) goto label_0x042ec8;
    r12 = [(id)r10 count];
    r13 = [(id)r10 subarrayWithRange:(r12 - 0x3c)];

label_0x042ec8: ;
    r14 = [self defaults];
    r15 = [(id)r14 setObject:r13 forKey:@"tkks.board.habitDates.v1"];
    r16 = [self notifyChange];
    return r3;

label_0x042e68: ;
    return (BOOL)DYVal();
}

// [0x042f08..0x043034]
- (id)habitLast14DaysStates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self habitCheckedDateSet];
    r2 = [NSCalendar currentCalendar];
    r3 = [NSDate date];
    r4 = [(id)r2 startOfDayForDate:r3];
    r5 = [self isoDateFormatter];
    r6 = [NSMutableArray arrayWithCapacity:14];
    if (!-14) goto label_0x043018;

label_0x042f9c: ;
    r7 = [(id)r2 dateByAddingUnit:16 value:(-14 + 1) toDate:r4 options:0];
    if (!r7) goto label_0x042fd8;
    r8 = [(id)r5 stringFromDate:r7];
    goto label_0x042fe0;

label_0x042fd8: ;

label_0x042fe0: ;
    r9 = [(id)r1 containsObject:@""];
    r10 = [NSNumber numberWithBool:r9];
    r11 = [(id)r6 addObject:r10];
    if ((-14 + 1)) goto label_0x042f9c;
    return r6;

label_0x043018: ;
    return (id)DYVal();
}

// [0x043034..0x043148]
- (NSInteger)habitCurrentStreak {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v8;
    r1 = [self habitCheckedDateSet];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x043134;
    r3 = [NSCalendar currentCalendar];
    r4 = [NSDate date];
    r5 = [(id)r3 startOfDayForDate:r4];
    r6 = [self isoDateFormatter];
    r7 = [(id)r6 stringFromDate:r5];
    r8 = [(id)r1 containsObject:r7];

label_0x0430cc: ;
    if (v8 == 60) goto label_0x043124;
    r9 = [(id)r3 dateByAddingUnit:16 value:(r8 - 1) toDate:r5 options:0];
    if (!r9) goto label_0x043124;
    r10 = [(id)r6 stringFromDate:r9];
    r11 = [(id)r1 containsObject:r10];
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88cf20, __global_block_0x0483ac);
    goto label_0x043164;
    return (id)DYVal();
}

// [0x043194..0x043280]
- (NSInteger)daysSinceCoupleStart {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self isoDateFormatter];
    r2 = [self coupleStartDate];
    r3 = [(id)r1 dateFromString:r2];
    if (!r3) goto label_0x04326c;
    r4 = [NSCalendar currentCalendar];
    r5 = [(id)r4 startOfDayForDate:r3];
    r6 = [NSDate date];
    r7 = [(id)r4 startOfDayForDate:r6];
    r8 = [(id)r4 components:16 fromDate:r5 toDate:r7 options:0];
    r9 = [(id)r8 day];
    goto label_0x043270;

label_0x04326c: ;
    return 0;

label_0x043270: ;
    return (NSInteger)DYVal();
}

// [0x043280..0x04336c]
- (NSInteger)daysUntilCountdownTarget {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self isoDateFormatter];
    r2 = [self countdownTargetDate];
    r3 = [(id)r1 dateFromString:r2];
    if (!r3) goto label_0x043358;
    r4 = [NSCalendar currentCalendar];
    r5 = [NSDate date];
    r6 = [(id)r4 startOfDayForDate:r5];
    r7 = [(id)r4 startOfDayForDate:r3];
    r8 = [(id)r4 components:16 fromDate:r6 toDate:r7 options:0];
    r9 = [(id)r8 day];
    goto label_0x04335c;

label_0x043358: ;
    return 0;

label_0x04335c: ;
    return (NSInteger)DYVal();
}

// [0x04336c..0x0433b8]
- (BOOL)isSectionExpanded:(NSInteger)isSectionExpanded {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = [self sectionKey:isSectionExpanded];
    r3 = [(id)r1 boolForKey:r2];
    return r3;
}

// [0x0433b8..0x043408]
- (void)setSection:(NSInteger)section expanded:(BOOL)expanded {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = [self sectionKey:section];
    r3 = [(id)r1 setBool:expanded forKey:r2];
    return;
}

// [0x043408..0x043454]
- (id)wallpaperPathForSlot:(NSInteger)wallpaperPathForSlot {
    DYVal r1, r2;
    if (wallpaperPathForSlot hi 8) goto label_0x043448;
    r1 = [self storageDir];
    r2 = [(id)r1 stringByAppendingPathComponent:0x739fe8[wallpaperPathForSlot]];

label_0x043448: ;
    return r2;
}

// [0x043454..0x0434a4]
- (BOOL)hasCustomWallpaperForSlot:(NSInteger)hasCustomWallpaperForSlot {
    DYVal r1, r2, r3;
    r1 = [NSFileManager defaultManager];
    r2 = [self wallpaperPathForSlot:hasCustomWallpaperForSlot];
    r3 = [(id)r1 fileExistsAtPath:r2];
    return r3;
}

// [0x0434a4..0x0435e4]
- (id)wallpaperImageForSlot:(NSInteger)wallpaperImageForSlot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self wallpaperCache];
    r2 = [NSNumber numberWithInteger:wallpaperImageForSlot];
    r3 = [(id)r1 objectForKey:r2];
    if (!r3) goto label_0x043510;
    goto label_0x0435d4;
    r4 = [self wallpaperPathForSlot:wallpaperImageForSlot];
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r5 fileExistsAtPath:r4];
    if (!r6) goto label_0x0435c0;
    r7 = [NSData dataWithContentsOfFile:r4];
    if (!r7) goto label_0x0435c8;
    r8 = [UIImage imageWithData:r7];
    if (!r8) goto label_0x0435cc;
    r9 = [self wallpaperCache];
    r10 = [NSNumber numberWithInteger:wallpaperImageForSlot];
    r11 = [(id)r9 setObject:r8 forKey:r10];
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
    r1 = [self wallpaperPathForSlot:forSlot];
    if (!saveWallpaperImage) goto label_0x043674;
    r2 = DY_SDK_CALL(UIImageJPEGRepresentation, saveWallpaperImage, forSlot, forSlot);
    r3 = [(id)r2 writeToFile:r1 atomically:1];
    if (!r3) goto label_0x0436f4;
    r4 = [self wallpaperCache];
    r5 = [NSNumber numberWithInteger:forSlot];
    r6 = [(id)r4 setObject:saveWallpaperImage forKey:r5];
    goto label_0x0436cc;
    r7 = [NSFileManager defaultManager];
    r8 = [(id)r7 fileExistsAtPath:r1];
    if (!r8) goto label_0x04369c;
    r9 = [(id)r7 removeItemAtPath:r1 error:0];
    if (!r9) goto label_0x0436f4;

label_0x04369c: ;
    r10 = [self wallpaperCache];
    r11 = [NSNumber numberWithInteger:r5];
    r12 = [(id)r10 removeObjectForKey:r11];
    r13 = [self wallpaperRevision];
    r14 = [self setWallpaperRevision:(r13 + 1)];
    r15 = [self notifyChange];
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
    r1 = [self wallpaperImageForSlot:((dark == 0) ? 6 : (6 + 1))];
    if (r1) goto label_0x043860;
    r2 = [self useSeparatePageWallpapers];
    if (!r2) goto label_0x04379c;
    r3 = [self wallpaperImageForSlot:((dark == 0) ? 2 : (2 + 1))];
    if (r3) goto label_0x043860;
    r4 = [self wallpaperImageForSlot:dark];
    if (r4) goto label_0x043860;
    goto label_0x04381c;

label_0x0437b8: ;
    r5 = [self useSeparatePageWallpapers];
    if (!((dark != 0) ? 6 : (6 + 1))) goto label_0x043830;
    if (!(r5 & 1)) goto label_0x043830;
    tmp6 = ((((dark != 0) ? 6 : (6 + 1)) == 1) ? ((dark == 0) ? 2 : (2 + 1)) : ((dark == 0) ? 4 : (4 + 1)));
    tmp7 = ((((dark != 0) ? 6 : (6 + 1)) == 1) ? ((dark != 0) ? 2 : (2 + 1)) : ((dark != 0) ? 4 : (4 + 1)));
    r8 = [self wallpaperImageForSlot:tmp6];
    if (r8) goto label_0x043860;
    r9 = [self wallpaperImageForSlot:dark];
    if (r9) goto label_0x043860;

label_0x04381c: ;
    r10 = [(id)v0 wallpaperImageForSlot:v2];
    if (!r10) goto label_0x043844;
    goto label_0x043858;
    r11 = [self wallpaperImageForSlot:dark];
    if (r11) goto label_0x043860;
    r12 = [self wallpaperImageForSlot:v21];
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
    return [self wallpaperImageForSlot:0];
}

// [0x043870..0x043878]
- (void)saveCustomWallpaperImage:(id)saveCustomWallpaperImage {
    [self saveWallpaperImage:saveCustomWallpaperImage forSlot:0];
    return;
}

// [0x043878..0x043974]
- (id)namedImagePathForKey:(id)namedImagePathForKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSCharacterSet alphanumericCharacterSet];
    r2 = [(id)r1 invertedSet];
    r3 = [namedImagePathForKey componentsSeparatedByCharactersInSet:r2];
    r4 = [(id)r3 componentsJoinedByString:@"_"];
    r5 = [namedImagePathForKey hasPrefix:@"home_rail_"];
    r6 = [self storageDir];
    r7 = [NSString stringWithFormat:@"named_%@.%@"];
    r8 = [(id)r6 stringByAppendingPathComponent:r7];
    return r8;
}

// [0x043974..0x043a30]
- (id)namedImageForKey:(id)namedImageForKey {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = namedImageForKey.length;
    if (!r1) goto label_0x0439c8;
    r2 = [self namedImageCache];
    r3 = [(id)r2 objectForKey:namedImageForKey];
    if (!r3) goto label_0x0439d0;
    goto label_0x043a1c;

label_0x0439c8: ;
    goto label_0x043a20;

label_0x0439d0: ;
    r4 = [self namedImagePathForKey:namedImageForKey];
    r5 = [UIImage imageWithContentsOfFile:r4];
    if (!r5) goto label_0x043a1c;
    r6 = [self namedImageCache];
    r7 = [(id)r6 setObject:r5 forKey:namedImageForKey];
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
    r1 = forKey.length;
    if (!r1) goto label_0x043b74;
    r2 = [self namedImagePathForKey:forKey];
    if (!saveNamedImage) goto label_0x043b7c;
    r3 = [forKey hasPrefix:@"home_rail_"];
    if (!r3) goto label_0x043bc4;
    r4 = [saveNamedImage size];
    r5 = [saveNamedImage size];
    if (saveNamedImage ls 0.0) goto label_0x043c30;
    r6 = [saveNamedImage size];
    r7 = [saveNamedImage size];
    r8 = [UIGraphicsImageRendererFormat defaultFormat];
    r9 = [(id)r8 setScale:@"home_rail_"];
    r10 = [(id)r8 setOpaque:0];
    r11 = [[UIGraphicsImageRenderer alloc] initWithSize:r8 format:forKey];
    r12 = [(id)r11 imageWithActions:&local_0x8];
    r13 = DY_SDK_CALL(UIImagePNGRepresentation, r12, v30, &local_0x8, forKey);
    goto label_0x043be0;

label_0x043b74: ;
    goto label_0x043c38;
    r14 = [NSFileManager defaultManager];
    r15 = [(id)r14 fileExistsAtPath:r2];
    if (!r15) goto label_0x043ba4;
    r16 = [(id)r14 removeItemAtPath:r2 error:0];
    if (!r16) goto label_0x043c28;

label_0x043ba4: ;
    r17 = [0 namedImageCache];
    r18 = [(id)r17 removeObjectForKey:forKey];
    goto label_0x043c0c;

label_0x043bc4: ;
    r19 = DY_SDK_CALL(UIImageJPEGRepresentation, 0);
    r20 = [(id)r19 length];
    if (!r20) goto label_0x043c20;
    r21 = [(id)r19 writeToFile:r2 atomically:1];
    if (!(r21 & 1)) goto label_0x043c20;
    r22 = [0 namedImageCache];
    r23 = [(id)r22 setObject:0 forKey:forKey];
    r24 = [0 notifyChange];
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
    r1 = [self storageDir];
    r2 = [(id)r1 stringByAppendingPathComponent:@"img_msg_dress_icon.png"];
    return r2;
}

// [0x043c9c..0x043d4c]
- (id)messageDressIconImage {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self namedImageCache];
    r2 = [(id)r1 objectForKey:@"__msg_dress_icon_png__"];
    if (!r2) goto label_0x043ce8;
    goto label_0x043d3c;

label_0x043ce8: ;
    r3 = [self messageDressIconPath];
    r4 = [UIImage imageWithContentsOfFile:r3];
    if (!r4) goto label_0x043d3c;
    r5 = [self namedImageCache];
    r6 = [(id)r5 setObject:r4 forKey:@"__msg_dress_icon_png__"];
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
    r1 = [self messageDressIconPath];
    if (!saveMessageDressIconImage) goto label_0x043e60;
    r2 = [saveMessageDressIconImage size];
    if (d10 <= 192) goto label_0x043e0c;
    r3 = [UIGraphicsImageRendererFormat defaultFormat];
    r4 = [(id)r3 setScale:saveMessageDressIconImage];
    r5 = [(id)r3 setOpaque:0];
    r6 = [[UIGraphicsImageRenderer alloc] initWithSize:r3 format:v3];
    r7 = [(id)r6 imageWithActions:&local_0x8];

label_0x043e0c: ;
    r8 = DY_SDK_CALL(UIImagePNGRepresentation, r7);
    if (!r8) goto label_0x043e50;
    r9 = [(id)r8 writeToFile:r1 atomically:1];
    r10 = [self namedImageCache];
    r11 = [(id)r10 setObject:r7 forKey:@"__msg_dress_icon_png__"];
    r12 = [self notifyChange];
    goto label_0x043ea4;

label_0x043e60: ;
    r13 = [self namedImageCache];
    r14 = [(id)r13 removeObjectForKey:@"__msg_dress_icon_png__"];
    r15 = [NSFileManager defaultManager];
    r16 = [(id)r15 removeItemAtPath:r1 error:0];
    r17 = [self notifyChange];
    return;

label_0x043e50: ;
label_0x043ea4: ;
    return;
}

// [0x043eb4..0x043ef4]
- (id)messageInteractIconPath {
    DYVal r1, r2;
    r1 = [self storageDir];
    r2 = [(id)r1 stringByAppendingPathComponent:@"img_msg_interact_icon.png"];
    return r2;
}

// [0x043ef4..0x043fa4]
- (id)messageInteractIconImage {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self namedImageCache];
    r2 = [(id)r1 objectForKey:@"__msg_interact_icon_png__"];
    if (!r2) goto label_0x043f40;
    goto label_0x043f94;

label_0x043f40: ;
    r3 = [self messageInteractIconPath];
    r4 = [UIImage imageWithContentsOfFile:r3];
    if (!r4) goto label_0x043f94;
    r5 = [self namedImageCache];
    r6 = [(id)r5 setObject:r4 forKey:@"__msg_interact_icon_png__"];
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
    r1 = [self messageInteractIconPath];
    if (!saveMessageInteractIconImage) goto label_0x0440b8;
    r2 = [saveMessageInteractIconImage size];
    if (d10 <= 192) goto label_0x044064;
    r3 = [UIGraphicsImageRendererFormat defaultFormat];
    r4 = [(id)r3 setScale:saveMessageInteractIconImage];
    r5 = [(id)r3 setOpaque:0];
    r6 = [[UIGraphicsImageRenderer alloc] initWithSize:r3 format:v3];
    r7 = [(id)r6 imageWithActions:&local_0x8];

label_0x044064: ;
    r8 = DY_SDK_CALL(UIImagePNGRepresentation, r7);
    if (!r8) goto label_0x0440a8;
    r9 = [(id)r8 writeToFile:r1 atomically:1];
    r10 = [self namedImageCache];
    r11 = [(id)r10 setObject:r7 forKey:@"__msg_interact_icon_png__"];
    r12 = [self notifyChange];
    goto label_0x0440fc;

label_0x0440b8: ;
    r13 = [self namedImageCache];
    r14 = [(id)r13 removeObjectForKey:@"__msg_interact_icon_png__"];
    r15 = [NSFileManager defaultManager];
    r16 = [(id)r15 removeItemAtPath:r1 error:0];
    r17 = [self notifyChange];
    return;

label_0x0440a8: ;
label_0x0440fc: ;
    return;
}

// [0x04410c..0x0441f8]
- (id)piecesDirForScope:(id)piecesDirForScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, piecesDirForScope, r1, piecesDirForScope);
    if (!(r2 & 1)) goto label_0x044160;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [piecesDirForScope stringByTrimmingCharactersInSet:r3];
    goto label_0x044168;

label_0x044160: ;
    r5 = [@"" length];
    if (!r5) goto label_0x0441a0;
    r6 = [@"" isEqualToString:@"pieces"];
    if ((r6 & 1)) goto label_0x0441a0;
    r7 = [NSString stringWithFormat:@"pieces_%@"];

label_0x0441a0: ;
    r8 = [self storageDir];
    r9 = [(id)r8 stringByAppendingPathComponent:r7];
    r10 = [NSFileManager defaultManager];
    r11 = [(id)r10 createDirectoryAtPath:r9 withIntermediateDirectories:1 attributes:0 error:0];
    return r9;

label_0x044168: ;
    return (id)DYVal();
}

// [0x0441f8..0x044200]
- (id)piecesDir {
    return [self piecesDirForScope:0];
}

// [0x044200..0x04433c]
- (id)sortedPiecesFileNamesForScope:(id)sortedPiecesFileNamesForScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [NSFileManager defaultManager];
    r2 = [self piecesDirForScope:sortedPiecesFileNamesForScope];
    r3 = [(id)r1 contentsOfDirectoryAtPath:r2 error:0];
    r4 = [NSMutableArray array];
    r5 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x0442fc;

label_0x044280: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x044290;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x044290: ;
    r7 = [v8[0] lowercaseString];
    r8 = [(id)r7 hasSuffix:@".jpg"];
    if (!r8) goto label_0x0442b8;
    goto label_0x0442e4;

label_0x0442b8: ;
    r9 = [v8[0] lowercaseString];
    r10 = [(id)r9 hasSuffix:@".png"];
    if (!r10) goto label_0x0442e8;
    r11 = [(id)r4 addObject:v8[0]];
    if ((0 + 1) < r5) goto label_0x044284;
    r12 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r12) goto label_0x044280;
    r13 = [(id)r4 sortedArrayUsingSelector:@selector(compare:)];
    if ((*stack_chk_guard) != @selector(cardActionDisabled)) goto label_0x044338;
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
    return [self sortedPiecesFileNamesForScope:0];
}

// [0x044344..0x044434]
- (id)piecesImagesForScope:(id)piecesImagesForScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self piecesDirForScope:piecesImagesForScope];
    r2 = [NSMutableArray array];
    r3 = [self sortedPiecesFileNamesForScope:piecesImagesForScope];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x044408;

label_0x0443ac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0443bc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(id)r1 stringByAppendingPathComponent:(*v8)[0]];
    r7 = [UIImage imageWithContentsOfFile:r6];
    if (!r7) goto label_0x0443f0;
    r8 = [(id)r2 addObject:r7];
    if ((0 + 1) < r4) goto label_0x0443b0;
    r9 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x0443ac;
    r10 = [(id)r2 copy];
    if ((*stack_chk_guard) != (*v8)) goto label_0x044430;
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
    return [self piecesImagesForScope:0];
}

// [0x04443c..0x044528]
- (void)addPiecesImage:(id)addPiecesImage forScope:(id)forScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if (!addPiecesImage) goto label_0x044524;
    r1 = [NSDate date];
    r2 = [(id)r1 timeIntervalSince1970];
    r3 = DY_SDK_CALL(arc4random_uniform, 0x270f, v30, addPiecesImage, forScope);
    r4 = [NSString stringWithFormat:@"piece_%lld_%u.jpg"];
    r5 = [self piecesDirForScope:forScope];
    r6 = [(id)r5 stringByAppendingPathComponent:r4];
    r7 = DY_SDK_CALL(UIImageJPEGRepresentation, addPiecesImage, v30, r4, forScope);
    r8 = [(id)r7 writeToFile:r6 atomically:1];
    r9 = [self notifyChange];
    return;

label_0x044524: ;
    return;
}

// [0x044528..0x044530]
- (void)addPiecesImage:(id)addPiecesImage {
    [self addPiecesImage:addPiecesImage forScope:0];
    return;
}

// [0x044530..0x0445dc]
- (void)removePiecesImageAtIndex:(NSUInteger)removePiecesImageAtIndex forScope:(id)forScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self sortedPiecesFileNamesForScope:forScope];
    r2 = [(id)r1 count];
    if (removePiecesImageAtIndex >= r2) goto label_0x0445cc;
    r3 = [NSFileManager defaultManager];
    r4 = [self piecesDirForScope:forScope];
    r5 = [(id)r1 objectAtIndexedSubscript:removePiecesImageAtIndex];
    r6 = [(id)r4 stringByAppendingPathComponent:r5];
    r7 = [(id)r3 removeItemAtPath:r6 error:0];
    r8 = [self notifyChange];
    return;

label_0x0445cc: ;
    return;
}

// [0x0445dc..0x0445e4]
- (void)removePiecesImageAtIndex:(NSUInteger)removePiecesImageAtIndex {
    [self removePiecesImageAtIndex:removePiecesImageAtIndex forScope:0];
    return;
}

// [0x0445e4..0x0446b8]
- (void)clearPiecesImagesForScope:(id)clearPiecesImagesForScope {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self piecesDirForScope:clearPiecesImagesForScope];
    r2 = [self sortedPiecesFileNamesForScope:clearPiecesImagesForScope];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r3) goto label_0x044694;

label_0x044638: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x044648;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r1 stringByAppendingPathComponent:(*v8)[0]];
    r7 = [(id)r5 removeItemAtPath:r6 error:0];
    if ((0 + 1) < r3) goto label_0x04463c;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r8) goto label_0x044638;
    r9 = [self notifyChange];
    if ((*stack_chk_guard) != (*v8)) goto label_0x0446b4;
    return;

label_0x0446b4: ;

label_0x04463c: ;
label_0x044648: ;
label_0x044694: ;
    return;
}

// [0x0446b8..0x0446c0]
- (void)clearPiecesImages {
    [self clearPiecesImagesForScope:0];
    return;
}

// [0x0446c0..0x044728]
- (id)piecesSlotFilePath:(NSUInteger)piecesSlotFilePath {
    DYVal r1, r2, r3;
    r1 = [self piecesDir];
    r2 = [NSString stringWithFormat:@"piece_slot_%02lu.jpg"];
    r3 = [(id)r1 stringByAppendingPathComponent:r2];
    return r3;
}

// [0x044728..0x044788]
- (BOOL)hasPiecesImageAtSlot:(NSUInteger)hasPiecesImageAtSlot {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    if ((hasPiecesImageAtSlot - 11) >= -10) goto label_0x044738;
    return 0;

label_0x044738: ;
    r1 = [NSFileManager defaultManager];
    r2 = [(id)v0 piecesSlotFilePath:v2];
    r3 = [(id)r1 fileExistsAtPath:r2];
    return r3;
}

// [0x044788..0x044790]
- (void)setPiecesImage:(id)piecesImage atSlot:(NSUInteger)atSlot {
    [self setPiecesImage:piecesImage atSlot:atSlot completion:0];
    return;
}

// [0x044790..0x044880]
- (void)setPiecesImage:(id)piecesImage atSlot:(NSUInteger)atSlot completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v30;
    if ((atSlot - 11) hi -11) goto label_0x0447cc;
    if (!completion) goto label_0x044870;
    (completion[0x10])(completion, v30, piecesImage, atSlot);
    return;
    goto label_0x044870;
    r1 = [self piecesSlotFilePath:atSlot];
    if (!piecesImage) goto label_0x044844;
    r2 = DY_SDK_CALL(dispatch_get_global_queue, 0, 0, atSlot, atSlot);
    r3 = DY_SDK_CALL(dispatch_async, r2, &local_0x0, atSlot, atSlot);
    goto label_0x04486c;
    r4 = [NSFileManager defaultManager];
    r5 = [(id)r4 removeItemAtPath:r1 error:0];
    r6 = [self notifyChange];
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
    r1 = [NSMutableData dataWithCapacity:52];
    r2 = [self customTextColor];
    r3 = [self enabled];
    r4 = [self inAppBannerGlassEnabled];
    r5 = [self profileGlassEnabled];
    tmp6 = ((r5 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : ((r4 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : r3));
    r7 = [self profilePurifyEnabled];
    r8 = [self profileStatsGlowEnabled];
    tmp9 = ((r8 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : ((r7 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp6));
    r10 = [self sparklesEnabled];
    r11 = [self floatingTabBarEnabled];
    tmp12 = ((r11 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : ((r10 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp9));
    r13 = [self useSeparatePageWallpapers];
    r14 = [self bentoUnreadAccentColor];
    r15 = [self showDailySkylightCard];
    r16 = [self showBoardPiecesCard];
    r17 = [self showBubbleWall];
    tmp18 = ((r17 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : ((r16 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : r15));
    r19 = [self bubbleWallGravityEnabled];
    r20 = [self showCoupleCard];
    tmp21 = ((r20 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : ((r19 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : tmp18));
    r22 = [self showCountdownBar];
    tmp23 = ((r14 == 0) ? ((r22 != 0) ? ((r13 != 0) ? ((r2 == 0) ? 2 : (2 + 1)) : tmp12) : tmp21) : w9);
    r24 = [self appearanceMode];
    r25 = [self liquidGlassMode];
    r26 = [self profileMode];
    r27 = [self profileBackgroundMode];
    r28 = [self headerMode];
    r29 = [self userDetailStyle];
    r30 = [self boardCardStyle];
    r31 = [self profileMode];
    r32 = [self backgroundBlurIntensity];
    r33 = [self profileStatsGlowSpeed];
    tmp34 = ((((0x4049000000000000 > 15) ? 0x4049000000000000 : 15) < 0x96) ? ((0x4049000000000000 > 15) ? 0x4049000000000000 : 15) : 150);
    r35 = [self visibleProfileComponents];
    r36 = [self hiddenProfileElements];
    r37 = [self hiddenMessageElements];
    r38 = [TKKSConfig configurableProfileTabTitles];
    r39 = [self hiddenProfileTabTitles];
    r40 = [(id)r38 count];
    if (0 >= r40) goto label_0x044b08;
    r41 = [(id)r38 objectAtIndexedSubscript:0];
    r42 = [(id)r39 containsObject:r41];
    goto label_0x044ac4;

label_0x044b08: ;
    if (!r14) goto label_0x044b90;
    r43 = [(id)r14 getRed:&local_0x58 green:&local_0x70 blue:&local_0x50 alpha:&local_0x48];
    if ((r43 & 1)) goto label_0x044b5c;
    r44 = [(id)r14 getWhite:&local_0x40 alpha:&local_0x48];
    if (!r44) goto label_0x044b5c;

label_0x044b5c: ;
    tmp45 = ((((((w8 < 0xff) ? w8 : 255) < 0xff) ? ((w8 < 0xff) ? w8 : 255) : 255) < 0xff) ? ((((w8 < 0xff) ? w8 : 255) < 0xff) ? ((w8 < 0xff) ? w8 : 255) : 255) : 255);

label_0x044b90: ;
    r46 = [self globalFontScale];
    tmp47 = ((((0x4059000000000000 > 0x55) ? 0x4059000000000000 : 85) < 0x7d) ? ((0x4059000000000000 > 0x55) ? 0x4059000000000000 : 85) : 125);

label_0x044be0: ;
    if (0 == 8) goto label_0x044cd8;
    r48 = [self explicitTextColorForZone:0];
    if (!r48) goto label_0x044c90;
    r49 = [(id)r48 getRed:&local_0x50 green:&local_0x48 blue:&local_0x40 alpha:&local_0x38];
    if ((r49 & 1)) goto label_0x044c50;
    r50 = [(id)r48 getWhite:&local_0x30 alpha:&local_0x38];
    if (!r50) goto label_0x044c50;

label_0x044c50: ;
    tmp51 = ((((((w8 < 0xff) ? w8 : 255) < 0xff) ? ((w8 < 0xff) ? w8 : 255) : 255) < 0xff) ? ((((w8 < 0xff) ? w8 : 255) < 0xff) ? ((w8 < 0xff) ? w8 : 255) : 255) : 255);
    *(&local_0x58 + 2) = tmp51;
    r52 = [self fontScaleForZone:0];
    (&local_0x70)[0] = ((((tmp51 > 0x50) ? tmp51 : 80) < 0x87) ? ((tmp51 > 0x50) ? tmp51 : 80) : 135);
    goto label_0x044be0;

label_0x044cd8: ;
    r53 = [(id)r1 appendBytes:&local_0x7e length:18];

label_0x044d00: ;
    if (0 == 8) goto label_0x044d24;
    if (!(v8 & 1)) goto label_0x044d18;
    r54 = [(id)r1 appendBytes:&local_0x58 length:3];

label_0x044d18: ;
    goto label_0x044d00;

label_0x044d24: ;

label_0x044d30: ;
    if (0 == 8) goto label_0x044d54;
    if (!(v8 & 1)) goto label_0x044d4c;
    r55 = [(id)r1 appendBytes:(&local_0x70 + 0) length:1];

label_0x044d4c: ;
    goto label_0x044d30;

label_0x044d54: ;
    if (!r2) goto label_0x044db0;
    r56 = [(id)r2 getRed:&local_0x50 green:&local_0x48 blue:&local_0x40 alpha:0];
    r57 = [(id)r1 appendBytes:&local_0x38 length:3];
    r58 = [(id)r1 bytes];
    r59 = [(id)r1 length];
    r60 = hook_or_fn_0x0482a0(r58, r59, &local_0x38, 3);
    r61 = [(id)r1 appendBytes:&local_0x50 length:1];
    r62 = [(id)r1 base64EncodedStringWithOptions:0];
    r63 = [(id)r62 mutableCopy];
    r64 = [(id)r63 length];
    r65 = [(id)r63 replaceOccurrencesOfString:@"+" withString:@"-" options:0 range:0];
    r66 = [(id)r63 length];
    r67 = [(id)r63 replaceOccurrencesOfString:@"/" withString:@"_" options:0 range:0];
    r68 = [(id)r63 length];
    r69 = [(id)r63 replaceOccurrencesOfString:@"=" withString:@"" options:0 range:0];
    r70 = [NSString stringWithFormat:@"TukiKingskin1:%@"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x044e8c;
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
    r1 = [self exportShareCode];
    r2 = [NSString stringWithFormat:@"TukiKingskin 主题分享 %@ 复制整段打开抖音即可导入"];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, previewShareCode, r1, previewShareCode);
    if (!(r2 & 1)) goto label_0x044fd4;
    r3 = previewShareCode.length;
    if (!r3) goto label_0x044fd4;
    r4 = [previewShareCode rangeOfString:@"TukiKingskin1:" options:1];
    if (r4 == 9223372036854775807) goto label_0x044fd4;
    r5 = previewShareCode.length;
    if ((r4 + r1) >= r5) goto label_0x044fd4;
    r6 = [NSMutableString string];
    r7 = previewShareCode.length;
    if ((r4 + r1) >= r7) goto label_0x045178;
    r8 = [previewShareCode characterAtIndex:(r4 + r1)];
    if ((r8 - 0x30) < 10) goto label_0x044fc0;
    if (0x877fd5 hi 52) goto label_0x045178;
    if (0x877fd5 == 52) goto label_0x045178;

label_0x044fc0: ;
    r9 = [(id)r6 appendFormat:@"%C"];
    goto label_0x044f74;

label_0x044fd4: ;
    r10 = [0 length];
    if (!r10) goto label_0x045074;
    r11 = [0 mutableCopy];
    r12 = [(id)r11 length];
    r13 = [(id)r11 replaceOccurrencesOfString:@"-" withString:@"+" options:0 range:0];
    r14 = [(id)r11 length];
    r15 = [(id)r11 replaceOccurrencesOfString:@"_" withString:@"/" options:0 range:0];
    r16 = [(id)r11 length];
    if (0x877fd5 == 52) goto label_0x045044;
    r17 = [(id)r11 appendString:@"="];
    goto label_0x04502c;
    r18 = [[NSData alloc] initWithBase64EncodedString:r11 options:1];
    r19 = [(id)r18 length];
    if (r19 >= 16) goto label_0x045094;

label_0x045068: ;
    goto label_0x045078;

label_0x045074: ;
    if ((*stack_chk_guard) != v8) goto label_0x0455bc;
    return 0;
    r20 = [(id)r18 bytes];
    if ((*r20) != 1) goto label_0x045124;
    r21 = [(id)r18 length];
    if (r21 != 16) goto label_0x045068;
    r22 = [(id)r18 length];
    r23 = hook_or_fn_0x0482a0(r20, (r22 - 1));
    r24 = [(id)r18 length];
    if (r23 != (r20 + r24)) goto label_0x045068;
    r25 = [@[@"跟随系统", @"浅色", @"深色"] count];
    if (r25 <= 0x10000000040015) goto label_0x0451bc;
    r26 = [@[@"跟随系统", @"浅色", @"深色"] objectAtIndexedSubscript:0x10000000040015];
    goto label_0x0451c8;

label_0x045124: ;
    if (w8 != 2) goto label_0x045068;
    r27 = [(id)r18 length];
    if (r27 < 19) goto label_0x045068;

label_0x045150: ;
    if (w8 == 8) goto label_0x045190;
    goto label_0x045150;
    r28 = [(id)r18 length];
    goto label_0x044fd8;
    r29 = [(id)r18 length];
    if (r29 != (((((*r20) == 3) ? 22 : 19) + (0 + v11)) + ((0 + v11) + ((0 + v11) << 1)))) goto label_0x045068;
    goto label_0x0450b8;

label_0x0451bc: ;

label_0x0451c8: ;
    r30 = [@[@"清透液态", @"标准液态", @"经典磨砂"] count];
    if (r30 <= (0 + v11)) goto label_0x045200;
    r31 = [@[@"清透液态", @"标准液态", @"经典磨砂"] objectAtIndexedSubscript:(0 + v11)];
    goto label_0x04520c;

label_0x045200: ;

label_0x04520c: ;
    r32 = [@[@"Pieces卡片", @"3D星环", @"全能看板", @"隐藏顶栏", @"Bento拼图", @"3D封面流", @"明信片桌台", @"玻璃日历", @"NaiwaCard卡片墙"] count];
    if (r32 <= (0 + v11)) goto label_0x045244;
    r33 = [@[@"Pieces卡片", @"3D星环", @"全能看板", @"隐藏顶栏", @"Bento拼图", @"3D封面流", @"明信片桌台", @"玻璃日历", @"NaiwaCard卡片墙"] objectAtIndexedSubscript:(0 + v11)];
    goto label_0x045250;

label_0x045244: ;

label_0x045250: ;
    r34 = [@[@"画报极简", @"Bento名片"] count];
    if (r34 <= (0 + v11)) goto label_0x045288;
    r35 = [@[@"画报极简", @"Bento名片"] objectAtIndexedSubscript:(0 + v11)];
    goto label_0x045294;

label_0x045288: ;

label_0x045294: ;
    r36 = [@[@"关闭", @"星幕画报", @"玻璃档案卡", @"电影海报"] count];
    if (r36 <= (0 + v11)) goto label_0x0452c8;
    r37 = [@[@"关闭", @"星幕画报", @"玻璃档案卡", @"电影海报"] objectAtIndexedSubscript:(0 + v11)];
    goto label_0x0452d0;

label_0x0452c8: ;

label_0x0452d0: ;
    if ((*r20) != 3) goto label_0x045310;
    r38 = [(id)r18 length];
    r39 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    goto label_0x045340;

label_0x045310: ;
    if ((*r20) != 1) goto label_0x045338;
    if (((r20[0x2] >> 6) & 1)) goto label_0x0454d0;
    goto label_0x04550c;
    r40 = [NSMutableArray array];

label_0x045368: ;
    if (w8 == 8) goto label_0x045390;
    goto label_0x045368;
    r41 = [@"" length];
    if (!r41) goto label_0x0453b8;
    r42 = [@"主题色 " stringByAppendingString:@""];
    r43 = [(id)r40 addObject:r42];

label_0x0453b8: ;
    if (!(0 + v11)) goto label_0x0453e0;
    r44 = [NSString stringWithFormat:@"%lu 处配色"];
    r45 = [(id)r40 addObject:r44];

label_0x0453e0: ;
    if (!(0 + v11)) goto label_0x045408;
    r46 = [NSString stringWithFormat:@"%lu 处字号"];
    r47 = [(id)r40 addObject:r46];

label_0x045408: ;
    if (r20[0xf] == 0x64) goto label_0x045438;
    r48 = [NSString stringWithFormat:@"全局字号 %u%%"];
    r49 = [(id)r40 addObject:r48];

label_0x045438: ;
    if (!((r20[0x2] >> 31) & 1)) goto label_0x045470;
    r50 = [NSString stringWithFormat:@"未读色 #%02X%02X%02X"];
    r51 = [(id)r40 addObject:r50];
    r52 = [(id)r40 count];
    if (!r52) goto label_0x0454c0;
    r53 = [(id)r40 componentsJoinedByString:@" · "];
    r54 = [NSString stringWithFormat:@"配色与字号：%@"];
    goto label_0x045508;

label_0x0454c0: ;
    goto label_0x045508;

label_0x0454d0: ;
    r55 = [NSString stringWithFormat:@"文字颜色：#%02X%02X%02X"];

label_0x04550c: ;
    r56 = [NSString stringWithFormat:@"外观：%@ · %@ · 模糊 %u%%\n消息顶栏：%@\n我主页：%@ · 他人主页：%@\n%@"];
    r57 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:&local_0x70 count:4];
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
    r1 = [self previewShareCode:importShareCode];
    if (!r1) goto label_0x045964;
    r2 = [(id)r1 objectForKeyedSubscript:@"data"];
    r3 = [(id)r2 bytes];
    r4 = [self defaults];
    r5 = [(id)r4 setBool:@"data" forKey:@"tkks.enabled"];
    r6 = [(id)r4 setBool:@"data" forKey:@"tkks.inAppBanner.glassEnabled"];
    r7 = [(id)r4 setBool:@"data" forKey:@"tkks.profile.enabled"];
    r8 = [(id)r4 setBool:@"data" forKey:@"tkks.profile.purify"];
    r9 = [(id)r4 setBool:@"data" forKey:@"tkks.profile.statsGlow.enabled"];
    r10 = [(id)r4 setBool:@"data" forKey:@"tkks.sparkles"];
    r11 = [(id)r4 setBool:@"data" forKey:@"tkks.floatingTabBar.v2"];
    r12 = [(id)r4 setBool:@"data" forKey:@"tkks.wallpaper.separatePages"];
    r13 = [(id)r4 setBool:@"data" forKey:@"tkks.board.showDaily"];
    r14 = [(id)r4 setBool:@"data" forKey:@"tkks.board.showPieces"];
    r15 = [(id)r4 setBool:@"data" forKey:@"tkks.board.showBubbleWall"];
    r16 = [(id)r4 setBool:@"data" forKey:@"tkks.board.bubbleGravity.v1"];
    r17 = [(id)r4 setBool:@"data" forKey:@"tkks.board.showCouple"];
    r18 = [(id)r4 setBool:@"data" forKey:@"tkks.board.showCountdown"];
    r19 = [(id)r4 setInteger:((w9 == 3) ? 2 : w9) forKey:@"tkks.appearance.mode"];
    r20 = [(id)r4 setInteger:((w9 == 3) ? 2 : w9) forKey:@"tkks.liquidGlass.mode"];
    r21 = [(id)r4 setInteger:(w9 != 3) forKey:@"tkks.profile.mode"];
    r22 = [(id)r4 setInteger:(r3[0x3] hi 63) forKey:@"tkks.profile.bgMode"];
    r23 = [(id)r4 setInteger:((w9 < 7) ? w9 : 7) forKey:@"tkks.headerMode"];
    r24 = [(id)r4 setInteger:((r3[0x4] < 3) ? r3[0x4] : 3) forKey:@"tkks.userDetail.style.v2"];
    r25 = [(id)r4 setInteger:((r3[0x5] < 5) ? r3[0x5] : 5) forKey:@"tkks.board.cardStyle.v1"];
    r26 = [(id)r4 setDouble:@"tkks.blurIntensity" forKey:@"tkks.board.cardStyle.v1"];
    r27 = [(id)r4 setDouble:@"tkks.profile.statsGlow.speed" forKey:@"tkks.board.cardStyle.v1"];
    r28 = [(id)r4 setInteger:@"tkks.profile.statsGlow.speed" forKey:@"tkks.profile.components"];
    r29 = [(id)r4 setInteger:@"tkks.profile.statsGlow.speed" forKey:@"tkks.profile.hiddenElements.v1"];
    r30 = [(id)r4 setInteger:@"tkks.profile.statsGlow.speed" forKey:@"tkks.msg.hiddenElements.v1"];
    r31 = [TKKSConfig configurableProfileTabTitles];
    r32 = [NSMutableArray array];
    r33 = [(id)r31 count];
    if (0 >= r33) goto label_0x045904;
    if (!(r3[0xb] & 1)) goto label_0x0458fc;
    r34 = [(id)r31 objectAtIndexedSubscript:0];
    r35 = [(id)r32 addObject:r34];

label_0x0458fc: ;
    goto label_0x0458c4;
    r36 = [(id)r32 count];
    r37 = [(id)r31 count];
    if (r36 < r37) goto label_0x045928;
    r38 = [(id)r32 count];
    if (!r38) goto label_0x045928;
    r39 = [(id)r32 removeLastObject];

label_0x045928: ;
    r40 = [(id)r4 setObject:r32 forKey:@"tkks.profile.hiddenTabs"];
    if ((*r3) != 1) goto label_0x045978;
    if (((r3[0x2] >> 6) & 1)) goto label_0x0459c4;
    r41 = [(id)r4 setObject:@"" forKey:@"tkks.typography.textColorHex.v1"];
    goto label_0x0459fc;

label_0x045964: ;
    if (!r36) goto label_0x045a44;
    *r36 = @"未识别到有效的 TukiKingskin1 分享码，请检查是否复制完整";
    goto label_0x045a44;

label_0x045978: ;
    r42 = [(id)r1 objectForKeyedSubscript:@"themeHex"];
    r43 = [(id)r4 setObject:r42 forKey:@"tkks.typography.textColorHex.v1"];
    if (((r3[0x2] >> 7) & 1)) goto label_0x045a6c;
    r44 = [(id)r4 setObject:@"" forKey:@"tkks.bento.unreadAccentColorHex.v1"];
    goto label_0x045aa4;
    r45 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    r46 = [(id)r4 setObject:r45 forKey:@"tkks.typography.textColorHex.v1"];

label_0x0459fc: ;
    r47 = [self zoneColorCache];
    r48 = [(id)r47 removeAllObjects];
    r49 = [self setCachedBentoUnreadColor:0];
    r50 = [self setCachedCustomTextColor:0];
    r51 = [self setCachedCustomTextColorHex:0];
    r52 = [self notifyChange];

label_0x045a44: ;
    return (r1 != 0);

label_0x045a6c: ;
    r53 = [(r1 != 0)[0xb88] stringWithFormat:@"#%02X%02X%02X"];
    r54 = [(id)r4 setObject:r53 forKey:@"tkks.bento.unreadAccentColorHex.v1"];

label_0x045aa4: ;
    r55 = [(id)r4 setDouble:@"tkks.typography.globalFontScale.v1" forKey:v3];
    r56 = [self setCachedGlobalFontScale:@"tkks.typography.globalFontScale.v1"];
    r57 = [self setGlobalFontScaleLoaded:1];

label_0x045af8: ;
    if (0 == 8) goto label_0x045b98;
    if (!(v8 & 1)) goto label_0x045b1c;
    r58 = [(id)r2 length];
    if ((18 + 3) ls (r58 - 1)) goto label_0x045b3c;
    r59 = [self zoneColorKey:0];
    r60 = [(id)r4 setObject:@"" forKey:r59];
    goto label_0x045b8c;

label_0x045b3c: ;
    r61 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    r62 = [self zoneColorKey:0];
    r63 = [(id)r4 setObject:r61 forKey:r62];
    goto label_0x045af8;

label_0x045b98: ;

label_0x045bb4: ;
    if (0 == 8) goto label_0x0459fc;
    if (!(r3[0x11] & 1)) goto label_0x045bdc;
    r64 = [(id)r2 length];
    if (((18 + 3) + 1) ls (r64 - 1)) goto label_0x045bfc;
    r65 = [self zoneScaleKey:0];
    r66 = [(id)r4 removeObjectForKey:r65];
    goto label_0x045c38;

label_0x045bfc: ;
    r67 = [self zoneScaleKey:0];
    r68 = [(id)r4 setDouble:r67 forKey:v3];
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
    r1 = [self cachedCustomTextColorHex];
    if (!r1) goto label_0x045c94;
    r2 = [self cachedCustomTextColorHex];
    goto label_0x045cd8;

label_0x045c94: ;
    r3 = [self defaults];
    r4 = [(id)r3 stringForKey:@"tkks.typography.textColorHex.v1"];
    r5 = [self setCachedCustomTextColorHex:((r4 == 0) ? @"" : r4)];

label_0x045cd8: ;
    return ((r4 == 0) ? @"" : r4);
}

// [0x045ce4..0x045e64] // Keys: tkks.typography.textColorHex.v1
- (void)setCustomTextColorHex:(id)customTextColorHex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v1;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, customTextColorHex, r1, customTextColorHex);
    if (!(r2 & 1)) goto label_0x045d48;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [customTextColorHex stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 uppercaseString];
    goto label_0x045d4c;
    r6 = [@"" length];
    if (!r6) goto label_0x045e00;
    r7 = [@"" hasPrefix:@"#"];
    if (!(r7 & 1)) goto label_0x045d78;
    r8 = [@"" substringFromIndex:1];
    goto label_0x045d80;

label_0x045d80: ;
    r9 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789ABCDEF"];
    r10 = [(id)r9 invertedSet];
    r11 = [@"" length];
    if (r11 != 6) goto label_0x045df0;
    r12 = [@"" rangeOfCharacterFromSet:r10];
    if (r12 != 9223372036854775807) goto label_0x045df0;
    r13 = [@"#" stringByAppendingString:@""];
    goto label_0x045df4;

label_0x045df0: ;
    if (!0) goto label_0x045e54;

label_0x045e00: ;
    r14 = [self customTextColorHex];
    r15 = [(id)r14 isEqualToString:r13];
    if ((r15 & 1)) goto label_0x045e54;
    r16 = [self defaults];
    r17 = [(id)r16 setObject:r13 forKey:@"tkks.typography.textColorHex.v1"];
    r18 = [self setCachedCustomTextColor:0];
    r19 = [self setCachedCustomTextColorHex:r13];
    r20 = [self notifyChange];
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
    r1 = [self customTextColorHex];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x045ec0;
    r3 = [self cachedCustomTextColor];
    if (!r3) goto label_0x045ec8;
    r4 = [self cachedCustomTextColor];
    goto label_0x045f70;

label_0x045ec0: ;
    goto label_0x045f70;
    r5 = [(id)r1 hasPrefix:@"#"];
    if (!(r5 & 1)) goto label_0x045eec;
    r6 = [(id)r1 substringFromIndex:1];
    goto label_0x045ef4;
    r7 = [(id)r1 length];
    if (r7 != 6) goto label_0x045f5c;
    r8 = [NSScanner scannerWithString:r1];
    r9 = [(id)r8 scanHexInt:&local_0xc];
    if (!r9) goto label_0x045f64;
    r10 = [(id)r8 isAtEnd];
    if (!r10) goto label_0x045f64;
    r11 = [UIColor colorWithRed:&local_0xc green:v3 blue:v4 alpha:v5];
    r12 = [self setCachedCustomTextColor:r11];
    r13 = [self setCachedCustomTextColorHex:r1];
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
    r1 = [customTextColor getRed:(v29 - 0x28) green:&local_0x30 blue:&local_0x28 alpha:&local_0x20];
    if ((r1 & 1)) goto label_0x045fb4;
    r2 = [customTextColor getWhite:&local_0x18 alpha:&local_0x20];
    if (!r2) goto label_0x045fb4;

label_0x045fb4: ;
    r3 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    r4 = [self setCustomTextColorHex:r3];
    goto label_0x046004;
    r5 = [self setCustomTextColorHex:@""];
    return;

label_0x045ff8: ;
label_0x046004: ;
    return;
}

// [0x046010..0x046060] // Keys: tkks.bento.unreadAccentColorHex.v1
- (id)bentoUnreadAccentColorHex {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.bento.unreadAccentColorHex.v1"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x046060..0x046100] // Keys: tkks.bento.unreadAccentColorHex.v1
- (void)setBentoUnreadAccentColorHex:(id)bentoUnreadAccentColorHex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v1;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, bentoUnreadAccentColorHex, r1, bentoUnreadAccentColorHex);
    if (!(r2 & 1)) goto label_0x0460c0;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [bentoUnreadAccentColorHex stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 uppercaseString];
    goto label_0x0460c4;

label_0x0460c4: ;
    r6 = [self defaults];
    r7 = [(id)r6 setObject:@"" forKey:@"tkks.bento.unreadAccentColorHex.v1"];
    r8 = [self setCachedBentoUnreadColor:0];
    r9 = [self notifyChange];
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
    r1 = [self cachedBentoUnreadColor];
    if (!r1) goto label_0x046164;
    r2 = [self cachedBentoUnreadColor];
    r3 = [UIColor class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x0461b8;
    r5 = [self cachedBentoUnreadColor];
    goto label_0x046268;

label_0x046164: ;
    r6 = [(id)v0 bentoUnreadAccentColorHex];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x04619c;
    r8 = [(id)r6 hasPrefix:@"#"];
    if (!(r8 & 1)) goto label_0x0461c0;
    r9 = [(id)r6 substringFromIndex:1];
    goto label_0x0461c8;
    r10 = [NSNull null];
    r11 = [self setCachedBentoUnreadColor:r10];

label_0x0461b8: ;
    goto label_0x046268;
    r12 = [(id)r6 length];
    if (r12 != 6) goto label_0x04621c;
    r13 = [NSScanner scannerWithString:r6];
    r14 = [(id)r13 scanHexInt:&local_0xc];
    if (!(r14 & 1)) goto label_0x046240;
    r15 = [UIColor colorWithRed:&local_0xc green:v3 blue:v4 alpha:v5];
    r16 = [self setCachedBentoUnreadColor:r15];
    goto label_0x046260;
    r17 = [NSNull null];
    r18 = [self setCachedBentoUnreadColor:r17];
    goto label_0x046264;
    r19 = [NSNull null];
    r20 = [self setCachedBentoUnreadColor:r19];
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
    r1 = [bentoUnreadAccentColor getRed:(v29 - 0x28) green:&local_0x30 blue:&local_0x28 alpha:&local_0x20];
    if ((r1 & 1)) goto label_0x0462ac;
    r2 = [bentoUnreadAccentColor getWhite:&local_0x18 alpha:&local_0x20];
    if (!r2) goto label_0x0462ac;

label_0x0462ac: ;
    r3 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    r4 = [self setBentoUnreadAccentColorHex:r3];
    goto label_0x0462fc;
    r5 = [self setBentoUnreadAccentColorHex:@""];
    return;

label_0x0462f0: ;
label_0x0462fc: ;
    return;
}

// [0x046308..0x04632c]
- (id)zoneColorKey:(NSInteger)zoneColorKey {
    DYVal r1;
    r1 = [NSString stringWithFormat:@"%@%ld"];
    return r1;
}

// [0x04632c..0x046350]
- (id)zoneScaleKey:(NSInteger)zoneScaleKey {
    DYVal r1;
    r1 = [NSString stringWithFormat:@"%@%ld"];
    return r1;
}

// [0x046350..0x0463b4]
- (id)textColorHexForZone:(NSInteger)textColorHexForZone {
    DYVal r1, r2, r3;
    r1 = [self defaults];
    r2 = [self zoneColorKey:textColorHexForZone];
    r3 = [(id)r1 stringForKey:r2];
    return ((r3 == 0) ? @"" : r3);
}

// [0x0463b4..0x04649c]
- (void)setTextColorHex:(id)textColorHex forZone:(NSInteger)forZone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, textColorHex, r1, textColorHex, forZone);
    if (!(r2 & 1)) goto label_0x046418;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [textColorHex stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 uppercaseString];
    goto label_0x04641c;

label_0x04641c: ;
    r6 = [self defaults];
    r7 = [self zoneColorKey:forZone];
    r8 = [(id)r6 setObject:@"" forKey:r7];
    r9 = [self zoneColorCache];
    r10 = [NSNumber numberWithInteger:forZone];
    r11 = [(id)r9 removeObjectForKey:r10];
    r12 = [self notifyChange];
    return;

label_0x046418: ;
    return;
}

// [0x04649c..0x0464f0]
- (id)textColorForZone:(NSInteger)textColorForZone {
    DYVal r1, r2;
    r1 = [self explicitTextColorForZone:textColorForZone];
    if (!r1) goto label_0x0464cc;
    goto label_0x0464e0;

label_0x0464cc: ;
    r2 = [(id)r1 customTextColor];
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
    r1 = [self zoneColorCache];
    r2 = [NSNumber numberWithInteger:explicitTextColorForZone];
    r3 = [(id)r1 objectForKeyedSubscript:r2];
    if (!r3) goto label_0x046564;
    r4 = [UIColor class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, r2);
    goto label_0x046710;
    r6 = [self textColorHexForZone:explicitTextColorForZone];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x0465a0;
    r8 = [(id)r6 hasPrefix:@"#"];
    if (!(r8 & 1)) goto label_0x0465ec;
    r9 = [(id)r6 substringFromIndex:1];
    goto label_0x0465f4;
    r10 = [NSNull null];
    r11 = [self zoneColorCache];
    r12 = [NSNumber numberWithInteger:explicitTextColorForZone];
    r13 = [(id)r11 setObject:r10 forKeyedSubscript:r12];
    goto label_0x04670c;
    r14 = [(id)r6 length];
    if (r14 != 6) goto label_0x046670;
    r15 = [NSScanner scannerWithString:r6];
    r16 = [(id)r15 scanHexInt:&local_0xc];
    if (!(r16 & 1)) goto label_0x0466bc;
    r17 = [UIColor colorWithRed:&local_0xc green:r12 blue:v4 alpha:v5];
    r18 = [(id)r11 zoneColorCache];
    r19 = [NSNumber numberWithInteger:r12];
    r20 = [(id)r18 setObject:r17 forKeyedSubscript:r19];
    goto label_0x0466fc;
    r21 = [NSNull null];
    r22 = [(id)r19 zoneColorCache];
    r23 = [NSNumber numberWithInteger:r12];
    r24 = [(id)r22 setObject:r21 forKeyedSubscript:r23];
    goto label_0x046708;
    r25 = [NSNull null];
    r26 = [(id)r22 zoneColorCache];
    r27 = [NSNumber numberWithInteger:r23];
    r28 = [(id)r26 setObject:r25 forKeyedSubscript:r27];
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
    r1 = [textColor getRed:(v29 - 0x28) green:&local_0x30 blue:&local_0x28 alpha:&local_0x20];
    if ((r1 & 1)) goto label_0x046754;
    r2 = [textColor getWhite:&local_0x18 alpha:&local_0x20];
    if (!r2) goto label_0x046754;

label_0x046754: ;
    r3 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    r4 = [self setTextColorHex:r3 forZone:forZone];
    goto label_0x0467a8;
    r5 = [self setTextColorHex:@"" forZone:forZone];
    return;

label_0x04679c: ;
label_0x0467a8: ;
    return;
}

// [0x0467b4..0x046888]
- (double)fontScaleForZone:(NSInteger)fontScaleForZone {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    if (fontScaleForZone hi 7) goto label_0x0467f0;
    if ((self + fontScaleForZone)[0x48] != 1) goto label_0x0467f0;
    goto label_0x04687c;

label_0x0467f0: ;
    r1 = [self defaults];
    r2 = [self zoneScaleKey:fontScaleForZone];
    r3 = [(id)r1 objectForKey:r2];
    if (!r3) goto label_0x046858;
    r4 = [(id)r3 doubleValue];
    goto label_0x04685c;

label_0x046858: ;

label_0x04685c: ;
    if (fontScaleForZone hi 7) goto label_0x046878;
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
    r1 = [self defaults];
    r2 = [self zoneScaleKey:fontScale];
    r3 = [(id)r1 setDouble:r2 forKey:forZone];
    if (fontScale hi 7) goto label_0x046900;
    *((self + (fontScale << 3)) + 0x8) = d8;
    *((self + fontScale) + 0x48) = 1;

label_0x046900: ;
    [self notifyChange];
    return;
}

// [0x046918..0x0469f4]
- (void)resetTypographyForZone:(NSInteger)resetTypographyForZone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self defaults];
    r2 = [self zoneColorKey:resetTypographyForZone];
    r3 = [(id)r1 setObject:@"" forKey:r2];
    r4 = [self defaults];
    r5 = [self zoneScaleKey:resetTypographyForZone];
    r6 = [(id)r4 removeObjectForKey:r5];
    r7 = [self zoneColorCache];
    r8 = [NSNumber numberWithInteger:resetTypographyForZone];
    r9 = [(id)r7 removeObjectForKey:r8];
    if (resetTypographyForZone hi 7) goto label_0x0469e8;
    *((self + (resetTypographyForZone << 3)) + 0x8) = 0x3ff0000000000000;
    *((self + resetTypographyForZone) + 0x48) = 1;

label_0x0469e8: ;
    [self notifyChange];
    return;
}

// [0x0469f4..0x046b18] // Keys: tkks.bento.unreadAccentColorHex.v1, tkks.chat.timelineNicknameColor.v1
- (void)resetAllZoneTypography {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v1;

label_0x046a18: ;
    r1 = [self defaults];
    if (0 == 8) goto label_0x046a9c;
    r2 = [self zoneColorKey:0];
    r3 = [(id)r1 setObject:@"" forKey:r2];
    r4 = [self defaults];
    r5 = [self zoneScaleKey:0];
    r6 = [(id)r4 removeObjectForKey:r5];
    *((self + (0 << 3)) + 0x8) = 0x3ff0000000000000;
    *((self + 0) + 0x48) = 1;
    goto label_0x046a18;

label_0x046a9c: ;
    r7 = [(id)r4 setObject:@"" forKey:@"tkks.bento.unreadAccentColorHex.v1"];
    r8 = [self defaults];
    r9 = [(id)r8 setObject:@"" forKey:@"tkks.chat.timelineNicknameColor.v1"];
    r10 = [self setCachedChatNicknameColor:0];
    r11 = [self zoneColorCache];
    r12 = [(id)r11 removeAllObjects];
    r13 = [self setCachedBentoUnreadColor:0];
    [self notifyChange];
    return;
}

// [0x046b18..0x046cd4]
- (BOOL)registerFontAtPath:(id)registerFontAtPath outPostScriptName:(id *)outPostScriptName outDisplayName:(id *)outDisplayName errorMessage:(id *)errorMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal v3, v8;
    r1 = [NSData dataWithContentsOfFile:registerFontAtPath];
    r2 = [(id)r1 length];
    if (r2 hi 63) goto label_0x046b68;
    if (!errorMessage) goto label_0x046c04;
    goto label_0x046bfc;

label_0x046b68: ;
    r3 = DY_SDK_CALL(CGDataProviderCreateWithCFData, r1);
    if (!r3) goto label_0x046bd8;
    r4 = DY_SDK_CALL(CGFontCreateWithDataProvider, r3);
    r5 = DY_SDK_CALL(CGDataProviderRelease, r3);
    if (!r4) goto label_0x046bec;
    r6 = DY_SDK_CALL(CGFontCopyPostScriptName, r4);
    r7 = DY_SDK_CALL(CGFontCopyFullName, r4);
    r8 = [(id)r6 length];
    if (!r8) goto label_0x046c0c;
    r9 = DY_SDK_CALL(CTFontManagerRegisterGraphicsFont, r4, &local_0x8);
    if ((r9 & 1)) goto label_0x046c50;
    if (!0) goto label_0x046c50;
    r10 = DY_SDK_CALL(CFErrorGetCode, 0, &local_0x8);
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
    r11 = DY_SDK_CALL(CGFontRelease, r4);
    if (!errorMessage) goto label_0x046cbc;
    goto label_0x046cb8;

label_0x046c28: ;
    r12 = [UIFont fontWithName:r6 size:v3];

label_0x046c48: ;
    r13 = DY_SDK_CALL(CFRelease, 0);

label_0x046c50: ;
    r14 = DY_SDK_CALL(CGFontRelease, r4);
    if (!(r12 != 0)) goto label_0x046ca8;
    r15 = [UIFont fontWithName:r6 size:v3];
    if (!r15) goto label_0x046ca8;
    if (!outPostScriptName) goto label_0x046c88;
    *outPostScriptName = r6;

label_0x046c88: ;
    if (!0) goto label_0x046ca0;
    r16 = [(id)r7 length];
    *0 = ((r16 == 0) ? r6 : r7);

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
    r1 = [self defaults];
    r2 = [(id)r1 arrayForKey:@"tkks.typography.fontLibrary.v2"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"tkks.typography.fontLibrary.v2");
    if (!(r4 & 1)) goto label_0x046e54;
    r5 = [NSMutableArray array];
    r6 = [NSFileManager defaultManager];
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r7) goto label_0x046e38;

label_0x046d70: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x046d80;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x046d80: ;
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x046e24;
    r11 = [v8[0] objectForKeyedSubscript:@"fileName"];
    r12 = [NSString class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"fileName");
    if (!(r13 & 1)) goto label_0x046e20;
    r14 = [(id)r11 length];
    if (!r14) goto label_0x046e20;
    r15 = [self storageDir];
    r16 = [(id)r15 stringByAppendingPathComponent:r11];
    r17 = [(id)r6 fileExistsAtPath:r16];
    if (!r17) goto label_0x046e20;
    r18 = [(id)r5 addObject:v8[0]];
    if ((0 + 1) < r7) goto label_0x046d74;
    r19 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r19) goto label_0x046d70;
    r20 = [(id)r5 copy];
    goto label_0x046e58;
    if ((*stack_chk_guard) != v8) goto label_0x046e70;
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
    r1 = [self importedFontList];
    r2 = [self defaults];
    r3 = [(id)r2 stringForKey:@"tkks.typography.fontFile.v1"];
    r4 = [(id)r1 count];
    if (r4) goto label_0x04703c;
    r5 = [(id)r3 length];
    if (!r5) goto label_0x04703c;
    r6 = [self storageDir];
    r7 = [(id)r6 stringByAppendingPathComponent:r3];
    r8 = [NSFileManager defaultManager];
    r9 = [(id)r8 fileExistsAtPath:r7];
    if (!r9) goto label_0x047038;
    r10 = [self registerFontAtPath:r7 outPostScriptName:&local_0x90 outDisplayName:&local_0x88 errorMessage:0];
    if (!r10) goto label_0x04702c;
    r11 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0xa0) count:4];
    r12 = [NSArray arrayWithObjects:(v29 - 0xa8) count:1];
    r13 = [self defaults];
    r14 = [(id)r13 setObject:r12 forKey:@"tkks.typography.fontLibrary.v2"];
    r15 = [self defaults];
    r16 = [(id)r15 setObject:@"font_legacy_1" forKey:@"tkks.typography.activeFontID.v2"];

label_0x04703c: ;
    r17 = [self defaults];
    r18 = [(id)r17 stringForKey:@"tkks.typography.activeFontID.v2"];
    r19 = [((r18 == 0) ? @"" : r18) length];
    if (!r19) goto label_0x047290;
    r20 = [(id)r12 countByEnumeratingWithState:&local_0x40 objects:&local_0x98 count:16];
    if (!r20) goto label_0x04725c;

label_0x0470b4: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x0470c8;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x0470c8: ;
    r22 = [v8[0] objectForKeyedSubscript:@"id"];
    r23 = [(id)r22 isEqualToString:((r18 == 0) ? @"" : r18)];
    if (!r23) goto label_0x047244;
    r24 = [self storageDir];
    r25 = [v8[0] objectForKeyedSubscript:@"fileName"];
    r26 = [(id)r24 stringByAppendingPathComponent:((r25 == 0) ? @"" : r25)];
    r27 = [self registerFontAtPath:r26 outPostScriptName:&local_0x38 outDisplayName:&local_0x30 errorMessage:0];
    if (!r27) goto label_0x047228;
    r28 = [self setActiveCustomFontID:((r18 == 0) ? @"" : r18)];
    if (r24) goto label_0x0471b4;
    r29 = [v8[0] objectForKeyedSubscript:@"psName"];

label_0x0471b4: ;
    r30 = [self setCustomFontPostScriptName:v2];
    if (r24) goto label_0x0471c4;

label_0x0471c4: ;
    if (r12) goto label_0x0471f8;
    r31 = [v8[0] objectForKeyedSubscript:@"displayName"];
    r32 = [self setCustomFontDisplayName:((r31 == 0) ? @"" : r31)];
    if (r12) goto label_0x047208;

label_0x047208: ;
    r33 = [self customFontPostScriptName];
    r34 = [(id)r33 length];
    r35 = [self setCustomFontRegistered:(r34 != 0)];
    if ((r27 & 1)) goto label_0x0472bc;
    if ((0 + 1) < r20) goto label_0x0470bc;
    r36 = [(id)r12 countByEnumeratingWithState:&local_0x40 objects:&local_0x98 count:16];
    if (r36) goto label_0x0470b4;
    r37 = [self setActiveCustomFontID:@""];
    r38 = [self setCustomFontDisplayName:@""];
    r39 = [self setCustomFontPostScriptName:@""];
    r40 = [self setCustomFontRegistered:0];
    goto label_0x0472c0;

label_0x047290: ;
    r41 = [self setActiveCustomFontID:@""];
    r42 = [self setCustomFontDisplayName:@""];
    r43 = [self setCustomFontPostScriptName:@""];
    r44 = [self setCustomFontRegistered:0];
    goto label_0x0472c4;

label_0x0472c0: ;
    if ((*stack_chk_guard) != v8) goto label_0x0472e0;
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
    r1 = [self customFontRegistered];
    if (!r1) goto label_0x04731c;
    r2 = [self customFontPostScriptName];
    r3 = [(id)r2 length];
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
    r1 = [importCustomFontFromURL startAccessingSecurityScopedResource];
    r2 = [NSData dataWithContentsOfURL:importCustomFontFromURL];
    r3 = [importCustomFontFromURL pathExtension];
    r4 = [(id)r3 lowercaseString];
    if (!r1) goto label_0x047398;
    r5 = [importCustomFontFromURL stopAccessingSecurityScopedResource];
    r6 = [(id)r2 length];
    if (r6 hi 63) goto label_0x0473d4;
    if (!errorMessage) goto label_0x047794;
    *errorMessage = @"无法读取所选字体文件";
    goto label_0x047794;

label_0x0473bc: ;
    if (!errorMessage) goto label_0x04779c;
    *errorMessage = @"未选择字体文件";
    goto label_0x04779c;

label_0x0473d4: ;
    r7 = [(id)r4 isEqualToString:@"ttf"];
    if ((r7 & 1)) goto label_0x047410;
    r8 = [(id)r4 isEqualToString:@"otf"];
    if ((r8 & 1)) goto label_0x047410;
    r9 = [(id)r4 isEqualToString:@"ttc"];
    if ((r9 & 1)) goto label_0x047410;

label_0x047410: ;
    r10 = [NSDate date];
    r11 = [(id)r10 timeIntervalSince1970];
    r12 = DY_SDK_CALL(arc4random_uniform, 0x270f);
    r13 = [NSString stringWithFormat:@"font_%llu_%u"];
    r14 = [NSString stringWithFormat:@"%@.font.%@"];
    r15 = [self storageDir];
    r16 = [(id)r15 stringByAppendingPathComponent:r14];
    r17 = [(id)r2 writeToFile:r16 atomically:1];
    if (!(r17 & 1)) goto label_0x0475fc;
    r18 = [self registerFontAtPath:r16 outPostScriptName:&local_0x68 outDisplayName:&local_0x60 errorMessage:&local_0x58];
    if (!(r18 & 1)) goto label_0x047614;
    r19 = [self importedFontList];
    r20 = [(id)r19 mutableCopy];
    r21 = [(id)r20 count];

label_0x047534: ;
    if (r21 <= 0) goto label_0x047654;
    r22 = [(id)r20 objectAtIndexedSubscript:(r21 - 1)];
    r23 = [(id)r22 objectForKeyedSubscript:@"psName"];
    r24 = [(id)r23 isEqualToString:r16];
    if (!r24) goto label_0x047534;
    r25 = [(id)r20 objectAtIndexedSubscript:(r21 - 1)];
    r26 = [(id)r25 objectForKeyedSubscript:@"fileName"];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x0475ec;
    r28 = [NSFileManager defaultManager];
    r29 = [self storageDir];
    r30 = [(id)r29 stringByAppendingPathComponent:r26];
    r31 = [(id)r28 removeItemAtPath:r30 error:0];
    r32 = [(id)r20 removeObjectAtIndex:(r21 - 1)];
    goto label_0x047534;

label_0x0475fc: ;
    if (!r20) goto label_0x047788;
    *r20 = @"保存字体文件失败";
    goto label_0x047788;
    r33 = [NSFileManager defaultManager];
    r34 = [(id)r33 removeItemAtPath:r28 error:0];
    if (!r20) goto label_0x047774;
    *r20 = ((0 == 0) ? @"导入字体失败" : 0);
    goto label_0x047774;

label_0x047654: ;
    r35 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:&local_0x70 count:4];
    r36 = [(id)r20 insertObject:r35 atIndex:0];
    r37 = [self defaults];
    r38 = [(id)r37 setObject:r20 forKey:@"tkks.typography.fontLibrary.v2"];
    r39 = [self defaults];
    r40 = [(id)r39 setObject:r28 forKey:@"tkks.typography.activeFontID.v2"];
    r41 = [self setActiveCustomFontID:r28];
    r42 = [(id)r35 objectForKeyedSubscript:@"displayName"];
    r43 = [self setCustomFontDisplayName:r42];
    r44 = [(id)r35 objectForKeyedSubscript:@"psName"];
    r45 = [self setCustomFontPostScriptName:r44];
    r46 = [self setCustomFontRegistered:1];
    r47 = [self notifyChange];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0477c0;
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
    r1 = iD.length;
    if (!r1) goto label_0x0479dc;
    r2 = [self importedFontList];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r3) goto label_0x0479d0;

label_0x047820: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x047834;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x047834: ;
    r5 = [v8[0] objectForKeyedSubscript:@"id"];
    r6 = [(id)r5 isEqualToString:iD];
    if (!r6) goto label_0x0479b8;
    r7 = [self storageDir];
    r8 = [v8[0] objectForKeyedSubscript:@"fileName"];
    r9 = [(id)r7 stringByAppendingPathComponent:((r8 == 0) ? @"" : r8)];
    r10 = [self registerFontAtPath:r9 outPostScriptName:&local_0x38 outDisplayName:&local_0x30 errorMessage:0];
    if (!r10) goto label_0x0479a4;
    r11 = [self defaults];
    r12 = [(id)r11 setObject:iD forKey:@"tkks.typography.activeFontID.v2"];
    r13 = [self setActiveCustomFontID:iD];
    if ((*(*stack_chk_guard))) goto label_0x047934;
    r14 = [v8[0] objectForKeyedSubscript:@"psName"];

label_0x047934: ;
    r15 = [self setCustomFontPostScriptName:v2];
    if ((*(*stack_chk_guard))) goto label_0x047944;

label_0x047944: ;
    if (r8) goto label_0x047978;
    r16 = [v8[0] objectForKeyedSubscript:@"displayName"];

label_0x047978: ;
    r17 = [self setCustomFontDisplayName:v2];
    if (r8) goto label_0x04798c;
    r18 = [self setCustomFontRegistered:1];
    r19 = [self notifyChange];
    if ((r10 & 1)) goto label_0x047a28;
    if ((0 + 1) < r9) goto label_0x047828;
    r20 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r20) goto label_0x047820;
    goto label_0x047a30;

label_0x0479dc: ;
    r21 = [0 defaults];
    r22 = [(id)r21 setObject:@"" forKey:@"tkks.typography.activeFontID.v2"];
    r23 = [0 setActiveCustomFontID:@""];
    r24 = [0 setCustomFontDisplayName:@""];
    r25 = [0 setCustomFontPostScriptName:@""];
    r26 = [0 setCustomFontRegistered:0];
    r27 = [0 notifyChange];
    goto label_0x047a2c;

label_0x047a2c: ;
    if ((*stack_chk_guard) != v8) goto label_0x047a48;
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
    r1 = iD.length;
    if (!r1) goto label_0x047bb8;
    r2 = [self importedFontList];
    r3 = [(id)r2 mutableCopy];
    r4 = [(id)r3 count];

label_0x047aa0: ;
    if (r4 <= 0) goto label_0x047b64;
    r5 = [(id)r3 objectAtIndexedSubscript:(r4 - 1)];
    r6 = [(id)r5 objectForKeyedSubscript:@"id"];
    r7 = [(id)r6 isEqualToString:iD];
    if (!r7) goto label_0x047aa0;
    r8 = [(id)r3 objectAtIndexedSubscript:(r4 - 1)];
    r9 = [(id)r8 objectForKeyedSubscript:@"fileName"];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x047b50;
    r11 = [NSFileManager defaultManager];
    r12 = [self storageDir];
    r13 = [(id)r12 stringByAppendingPathComponent:r9];
    r14 = [(id)r11 removeItemAtPath:r13 error:0];
    r15 = [(id)r3 removeObjectAtIndex:(r4 - 1)];
    goto label_0x047aa0;

label_0x047b64: ;
    if (!(1 & 1)) goto label_0x047bc4;
    r16 = [self defaults];
    r17 = [(id)r16 setObject:r3 forKey:@"tkks.typography.fontLibrary.v2"];
    r18 = [self activeCustomFontID];
    r19 = [(id)r18 isEqualToString:iD];
    if (!r19) goto label_0x047bc0;
    r20 = [self selectCustomFontWithID:0];
    goto label_0x047bc4;

label_0x047bb8: ;
    goto label_0x047bc8;

label_0x047bc0: ;
    r21 = [(id)v0 notifyChange];
    return iD;

label_0x047b50: ;
label_0x047bc4: ;
label_0x047bc8: ;
    return (BOOL)DYVal();
}

// [0x047bd8..0x047be0]
- (void)clearCustomFont {
    [self selectCustomFontWithID:0];
    return;
}

// [0x047be0..0x047c90] // Keys: tkks.typography.globalFontScale.v1
- (double)globalFontScale {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v1, v2;
    double d0 = 0.0;
    r1 = [self globalFontScaleLoaded];
    if (!r1) goto label_0x047c18;
    return [self cachedGlobalFontScale];

label_0x047c18: ;
    r2 = [self defaults];
    r3 = [(id)r2 objectForKey:@"tkks.typography.globalFontScale.v1"];
    if (!r3) goto label_0x047c6c;
    r4 = [(id)r3 doubleValue];
    goto label_0x047c70;

label_0x047c6c: ;
    r5 = [self setCachedGlobalFontScale:v2];
    r6 = [self setGlobalFontScaleLoaded:1];
    return d0;

label_0x047c70: ;
    return (double)DYVal();
}

// [0x047c90..0x047cf8] // Keys: tkks.typography.globalFontScale.v1
- (void)setGlobalFontScale:(double)globalFontScale {
    DYVal r1, r2, r3, r4;
    DYVal v1, v3;
    r1 = [self defaults];
    r2 = [(id)r1 setDouble:@"tkks.typography.globalFontScale.v1" forKey:v3];
    r3 = [self setCachedGlobalFontScale:@"tkks.typography.globalFontScale.v1"];
    r4 = [self setGlobalFontScaleLoaded:1];
    [self notifyChange];
    return;
}

// [0x047cf8..0x047d44] // Keys: tkks.preview.lastVisitedUID.v1
- (id)lastVisitedUserID {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.preview.lastVisitedUID.v1"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x047d44..0x047d88] // Keys: tkks.preview.lastVisitedUID.v1
- (void)setLastVisitedUserID:(id)lastVisitedUserID {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((lastVisitedUserID == 0) ? @"" : lastVisitedUserID) forKey:@"tkks.preview.lastVisitedUID.v1"];
    return;
}

// [0x047d88..0x047dd4] // Keys: tkks.preview.lastVisitedSecUID.v1
- (id)lastVisitedSecUID {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.preview.lastVisitedSecUID.v1"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x047dd4..0x047e18] // Keys: tkks.preview.lastVisitedSecUID.v1
- (void)setLastVisitedSecUID:(id)lastVisitedSecUID {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((lastVisitedSecUID == 0) ? @"" : lastVisitedSecUID) forKey:@"tkks.preview.lastVisitedSecUID.v1"];
    return;
}

// [0x047e18..0x047e64] // Keys: tkks.preview.lastVisitedChatCID.v1
- (id)lastVisitedChatSessionID {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.preview.lastVisitedChatCID.v1"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x047e64..0x047ea8] // Keys: tkks.preview.lastVisitedChatCID.v1
- (void)setLastVisitedChatSessionID:(id)lastVisitedChatSessionID {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((lastVisitedChatSessionID == 0) ? @"" : lastVisitedChatSessionID) forKey:@"tkks.preview.lastVisitedChatCID.v1"];
    return;
}

// [0x047ea8..0x047ef4] // Keys: tkks.preview.lastVisitedChatPeerUID.v1
- (id)lastVisitedChatPeerUID {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.preview.lastVisitedChatPeerUID.v1"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x047ef4..0x047f38] // Keys: tkks.preview.lastVisitedChatPeerUID.v1
- (void)setLastVisitedChatPeerUID:(id)lastVisitedChatPeerUID {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((lastVisitedChatPeerUID == 0) ? @"" : lastVisitedChatPeerUID) forKey:@"tkks.preview.lastVisitedChatPeerUID.v1"];
    return;
}

// [0x047f38..0x047f84] // Keys: tkks.preview.lastVisitedChatTitle.v1
- (id)lastVisitedChatTitle {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 stringForKey:@"tkks.preview.lastVisitedChatTitle.v1"];
    return ((r2 == 0) ? @"" : r2);
}

// [0x047f84..0x047fc8] // Keys: tkks.preview.lastVisitedChatTitle.v1
- (void)setLastVisitedChatTitle:(id)lastVisitedChatTitle {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setObject:((lastVisitedChatTitle == 0) ? @"" : lastVisitedChatTitle) forKey:@"tkks.preview.lastVisitedChatTitle.v1"];
    return;
}

// [0x047fc8..0x048008] // Keys: tkks.preview.lastVisitedChatConvType.v1
- (NSInteger)lastVisitedChatConvType {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 integerForKey:@"tkks.preview.lastVisitedChatConvType.v1"];
    return ((r2 != 2) ? 1 : (1 + 1));
}

// [0x048008..0x04804c] // Keys: tkks.preview.lastVisitedChatConvType.v1
- (void)setLastVisitedChatConvType:(NSInteger)lastVisitedChatConvType {
    DYVal r1, r2;
    DYVal v1;
    r1 = [self defaults];
    r2 = [(id)r1 setInteger:((lastVisitedChatConvType != 2) ? 1 : (1 + 1)) forKey:@"tkks.preview.lastVisitedChatConvType.v1"];
    return;
}

// [0x04804c..0x0480b0]
- (id)customFontOfSize:(double)customFontOfSize weight:(double)weight {
    DYVal r1, r2, r3;
    r1 = [self hasCustomFont];
    if (!r1) goto label_0x0480a0;
    r2 = [self customFontPostScriptName];
    r3 = [UIFont fontWithName:r2 size:weight];
    goto label_0x0480a4;

label_0x0480a0: ;

label_0x0480a4: ;
    return 0;
}

// [0x0480b0..0x0480dc]
- (void)notifyChange {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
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

// [0x04821c..0x048264]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x048764..0x0487b0]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88cf10 != -1) goto label_0x048798;

label_0x048780: ;
    return g_data_0x88cf08;

label_0x048798: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88cf10, __global_block_0x048820);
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
    return @[@(9007199261271543), 0x8007f0, 0x800850, @(9007199261271543), 0x800880];
}

// [0x0487d8..0x0487fc]
+ (id)displayNameForTypographyZone:(NSInteger)displayNameForTypographyZone {
    if (displayNameForTypographyZone hi 7) goto label_0x0487f0;
    return 0x73a030[displayNameForTypographyZone];

label_0x0487f0: ;
    return @"文字";
}

// [0x0487fc..0x048820]
+ (id)groupNameForTypographyZone:(NSInteger)groupNameForTypographyZone {
    if (groupNameForTypographyZone hi 6) goto label_0x048814;
    return 0x73a070[groupNameForTypographyZone];

label_0x048814: ;
    return @"顶部通知横幅";
}

@end
