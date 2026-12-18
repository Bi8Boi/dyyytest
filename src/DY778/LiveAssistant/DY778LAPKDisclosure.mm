// ============================================================================
//  DY778LAPKDisclosure.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPKDisclosure : NSObject
//  Layout    : Binary Class @ 0x884ff8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 12 methods, 5 helper/hook funcs
//  Class Refs: DY778LADisplayCatalogStorage, NSArray, NSCharacterSet, NSDictionary, NSHTTPCookie, NSMutableDictionary, NSMutableSet, NSNumber (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x29b3a8..0x29b45c]
DYVal hook_or_fn_0x29b3a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v30;
    r1 = [(id)*(arg0 + 0x28) rooms];
    r2 = [(id)r1 objectForKeyedSubscript:arg0[0x20]];
    if (r2 == *(arg0 + 0x30)) goto label_0x29b3fc;
    goto label_0x29b444;
    r3 = [(id)*(arg0 + 0x28) changed];
    if (!r3) goto label_0x29b454;
    r4 = [(id)*(arg0 + 0x28) changed];
    return (r4[0x10])(r4, v30, arg0[0x20], arg3);
    return *(arg0 + 0x28);

label_0x29b454: ;
    return v0;

label_0x29b3fc: ;
label_0x29b444: ;
    return (DYVal)DYVal();
}

// [0x29b45c..0x29bb80] // Refs: NSCharacterSet, NSHTTPCookie, NSMutableDictionary, NSMutableSet
DYVal hook_or_fn_0x29b45c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v8, v9;
    double d0 = 0.0;
    r1 = [(id)arg1 scheme];
    r2 = [(id)r1 lowercaseString];
    r3 = [(id)r2 isEqual:@"https"];
    if (!r3) goto label_0x29b4dc;
    r4 = [(id)arg1 user];
    if (r4) goto label_0x29b4d8;
    r5 = [(id)arg1 password];
    if (!r5) goto label_0x29b508;

label_0x29b4d8: ;
    if ((*stack_chk_guard) != NSDictionary0__struct) goto label_0x29bb7c;
    return NSDictionary0__struct;

label_0x29b508: ;
    r6 = [(id)arg1 port];
    if (!r6) goto label_0x29b548;
    r7 = [(id)arg1 port];
    r8 = [(id)r7 integerValue];
    if (r8 == 0x1bb) goto label_0x29b548;
    goto label_0x29b58c;

label_0x29b548: ;
    r9 = [(id)arg1 host];
    r10 = [(id)r9 lowercaseString];
    r11 = [@[@"webcast.amemv.com", @"live.douyin.com", @"www.douyin.com", @"webcast100-ws-web-hl.douyin.com", @"webcast100-ws-web-lf.douyin.com", @"webcast100-ws-web-lq.douyin.com"] containsObject:r10];
    if (!r6) goto label_0x29b594;
    if ((1 & 1)) goto label_0x29b4e4;
    r12 = [NSCharacterSet controlCharacterSet];
    r13 = [(id)r12 mutableCopy];
    r14 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r15 = [(id)r13 formUnionWithCharacterSet:r14];
    r16 = [(id)r13 addCharactersInString:@";"];
    r17 = [NSMutableDictionary new];
    r18 = [NSMutableSet new];
    r19 = [(id)arg0 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r19) goto label_0x29bb48;

label_0x29b638: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x29b648;
    r20 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x29b648: ;
    r21 = [NSHTTPCookie class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r21);
    if (!(r22 & 1)) goto label_0x29bb10;
    r23 = [v8[0] name];
    r24 = [@[@"ttwid"] containsObject:r23];
    if (!r24) goto label_0x29bb0c;
    r25 = [v8[0] value];
    r26 = [(id)r25 length];
    if (!r26) goto label_0x29b6b8;
    r27 = [v8[0] value];
    r28 = [(id)r27 length];
    if (r28 ls 0x2000) goto label_0x29b6c0;
    goto label_0x29b974;

label_0x29b6b8: ;
    goto label_0x29b97c;

label_0x29b6c0: ;
    r29 = [v8[0] expiresDate];
    if (!r29) goto label_0x29b6f8;
    r30 = [v8[0] expiresDate];
    r31 = [(id)r30 timeIntervalSinceNow];
    if (d0 ls 0.0) goto label_0x29b854;

label_0x29b6f8: ;
    r32 = [v8[0] value];
    r33 = [(id)r32 rangeOfCharacterFromSet:r13];
    if (r33 != 9223372036854775807) goto label_0x29b848;
    r34 = [v8[0] domain];
    r35 = [(id)r34 lowercaseString];
    r36 = [(id)arg1 host];
    r37 = [(id)r36 lowercaseString];
    r38 = [(id)r35 hasPrefix:@"."];
    if (!r38) goto label_0x29b7a8;
    r39 = [(id)r35 substringFromIndex:1];
    r40 = [(id)r39 length];
    if (!r40) goto label_0x29b874;
    r41 = [(id)r39 isEqual:@"douyin.com"];
    if ((r41 & 1)) goto label_0x29b800;
    r42 = [(id)r39 hasSuffix:@".douyin.com"];
    if ((r42 & 1)) goto label_0x29b800;
    r43 = [(id)r39 isEqual:@"amemv.com"];
    if ((r43 & 1)) goto label_0x29b800;
    r44 = [(id)r39 hasSuffix:@".amemv.com"];
    if (!r44) goto label_0x29b874;

label_0x29b800: ;
    r45 = [(id)r39 isEqual:r37];
    if ((r45 & 1)) goto label_0x29b85c;
    if ((v8 & 1)) goto label_0x29b85c;
    r46 = [@"." stringByAppendingString:r39];
    r47 = [(id)r37 hasSuffix:r46];
    if (!(r38 & 1)) goto label_0x29b86c;
    if (!(r47 & 1)) goto label_0x29b874;
    goto label_0x29b87c;
    goto label_0x29b964;

label_0x29b854: ;
    goto label_0x29b96c;

label_0x29b85c: ;
    if (!(v9 & 1)) goto label_0x29b870;
    goto label_0x29b874;

label_0x29b86c: ;

label_0x29b870: ;
    if (!(v8 & 1)) goto label_0x29b87c;

label_0x29b874: ;
    goto label_0x29b94c;

label_0x29b87c: ;
    r48 = [v8[0] path];
    r49 = [(id)r48 length];
    if (!r49) goto label_0x29b8ac;
    r50 = [v8[0] path];
    goto label_0x29b8b8;

label_0x29b8ac: ;
    r51 = [NSURLComponents componentsWithURL:arg1 resolvingAgainstBaseURL:0];
    r52 = [(id)r51 percentEncodedPath];
    r53 = [(id)r52 length];
    if (r53) goto label_0x29b900;

label_0x29b900: ;
    r54 = [@"/" hasPrefix:@"/"];
    if (!r54) goto label_0x29b940;
    r55 = [@"/" length];
    r56 = [@"/" length];
    if (r55 == r56) goto label_0x29b938;
    r57 = [@"/" hasSuffix:@"/"];
    if (!(r57 & 1)) goto label_0x29bb1c;

label_0x29b938: ;
    goto label_0x29b944;

label_0x29b940: ;

label_0x29b964: ;
    if (!r29) goto label_0x29b974;
    if (!(1 & 1)) goto label_0x29b994;
    goto label_0x29bb10;

label_0x29b994: ;
    r58 = [v8[0] name];
    r59 = [(id)r17 objectForKeyedSubscript:r58];
    if (!r59) goto label_0x29bac8;
    r60 = [(id)r59 path];
    r61 = [(id)r60 length];
    r62 = [v8[0] path];
    r63 = [(id)r62 length];
    if (r61 ls r63) goto label_0x29b9fc;
    goto label_0x29bb04;

label_0x29b9fc: ;
    r64 = [(id)r59 path];
    r65 = [(id)r64 length];
    r66 = [v8[0] path];
    r67 = [(id)r66 length];
    if (r65 != r67) goto label_0x29ba80;
    r68 = [(id)r59 value];
    r69 = [v8[0] value];
    r70 = [(id)r68 isEqual:r69];
    if ((r70 & 1)) goto label_0x29ba88;
    r71 = [v8[0] name];
    r72 = [(id)r18 addObject:r71];
    goto label_0x29ba84;

label_0x29ba88: ;
    r73 = [v8[0] path];
    r74 = [(id)r73 length];
    r75 = [(id)r59 path];
    r76 = [(id)r75 length];
    if (r74 ls r76) goto label_0x29bae4;

label_0x29bac8: ;
    r77 = [v8[0] name];
    r78 = [(id)r18 removeObject:r77];

label_0x29bae4: ;
    r79 = [v8[0] name];
    r80 = [(id)r17 setObject:v8[0] forKeyedSubscript:r79];

label_0x29bb04: ;
    if ((0 + 1) < r19) goto label_0x29b63c;
    goto label_0x29bb38;
    r81 = [@[@"ttwid"] length];
    r82 = [@"/" characterAtIndex:r81];
    goto label_0x29b944;
    r83 = [(id)arg0 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r83) goto label_0x29b638;
    r84 = [(id)r18 allObjects];
    r85 = [(id)r17 removeObjectsForKeys:r84];
    goto label_0x29b4ec;

label_0x29bb7c: ;

label_0x29b4dc: ;
label_0x29b4e4: ;
label_0x29b4ec: ;
label_0x29b58c: ;
label_0x29b594: ;
label_0x29b63c: ;
label_0x29b7a8: ;
label_0x29b848: ;
label_0x29b8b8: ;
label_0x29b944: ;
label_0x29b94c: ;
label_0x29b96c: ;
label_0x29b974: ;
label_0x29b97c: ;
label_0x29ba80: ;
label_0x29ba84: ;
label_0x29bb0c: ;
label_0x29bb10: ;
label_0x29bb1c: ;
label_0x29bb38: ;
label_0x29bb48: ;
    return (DYVal)DYVal();
}

// [0x29bb80..0x29bd00] // Refs: NSDictionary
DYVal hook_or_fn_0x29bb80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard;
    r1 = [(id)arg0 name];
    r2 = [(id)arg0 value];
    r3 = [(id)arg0 domain];
    r4 = [(id)arg0 path];
    r5 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x8 count:4];
    r6 = [(id)r5 mutableCopy];
    r7 = [(id)arg0 expiresDate];
    if (!r7) goto label_0x29bca0;
    r8 = [(id)arg0 expiresDate];
    r9 = [(id)r6 setObject:r8 forKeyedSubscript:(*NSHTTPCookieExpires)];

label_0x29bca0: ;
    r10 = [(id)arg0 isSecure];
    if (!r10) goto label_0x29bcc4;
    r11 = [(id)r6 setObject:@"TRUE" forKeyedSubscript:(*NSHTTPCookieSecure)];

label_0x29bcc4: ;
    r12 = [(id)arg0 isHTTPOnly];
    if (!r12) goto label_0x29bce4;
    r13 = [(id)r6 setObject:@"TRUE" forKeyedSubscript:@"HttpOnly"];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x29bcfc;
    return r6;

label_0x29bcfc: ;

label_0x29bce4: ;
    return (DYVal)DYVal();
}

// [0x29c0a4..0x29c0fc] // Refs: DY778LADisplayCatalogStorage
DYVal hook_or_fn_0x29c0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [DY778LADisplayCatalogStorage class];
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, arg2, arg3);
    if (g_data_0x88bb78) goto label_0x29c0e4;
    g_data_0x88bb78 = @[@{@"detail": @"仅显示或隐藏当前房间的主播数据卡；不改变房间归属。", @"group": @"主播与榜单", @"icon": @"person.crop.square", @"key": @"liveAnalysis.display.currentAnchor", @"title": @"当前主播卡片"}, @{@"detail": @"显示或隐藏百强列表；后台业务与进入直播间的校验保持不变。", @"group": @"主播与榜单", @"icon": @"list.number", @"key": @"liveAnalysis.display.top100", @"title": @"百强主播列表"}, @{@"detail": @"当前主播及百强卡片的排名标记。", @"group": @"主播与榜单", @"icon": @"number", @"key": @"liveAnalysis.display.anchorRank", @"title": @"主播排名"}, @{@"detail": @"当前主播及百强卡片的头像。", @"group": @"主播与榜单", @"icon": @"person.crop.circle", @"key": @"liveAnalysis.display.anchorAvatar", @"title": @"主播头像"}, @{@"detail": @"当前主播及百强卡片的抖音号。", @"group": @"主播与榜单", @"icon": @"at", @"key": @"liveAnalysis.display.anchorHandle", @"title": @"主播抖音号"}, @{@"detail": @"卡片内直播中、已下播状态；错误和权限提示始终保留。", @"group": @"主播与榜单", @"icon": @"dot.radiowaves.left.and.right", @"key": @"liveAnalysis.display.anchorStatus", @"title": @"直播状态"}, @{@"detail": @"卡片及榜单的更新时间；不影响刷新频率。", @"group": @"主播与榜单", @"icon": @"clock", @"key": @"liveAnalysis.display.updatedAt", @"title": @"数据更新时间"}, @{@"detail": @"人气榜数值及区间说明。", @"group": @"直播指标", @"icon": @"flame", @"key": @"liveAnalysis.display.popularity", @"title": @"人气数值"}, @{@"detail": @"当前直播间在线人数。", @"group": @"直播指标", @"icon": @"person.2", @"key": @"liveAnalysis.display.online", @"title": @"在线人数"}, @{@"detail": @"直播间响应中的涨粉数量；没有提供时明确标记。", @"group": @"直播指标", @"icon": @"person.badge.plus", @"key": @"liveAnalysis.display.newFollowers", @"title": @"新增粉丝"}, @{@"detail": @"官方榜单返回的助力人数或说明。", @"group": @"直播指标", @"icon": @"hands.clap", @"key": @"liveAnalysis.display.help", @"title": @"助力人数"}, @{@"detail": @"本场累计观看人次。", @"group": @"直播指标", @"icon": @"eye", @"key": @"liveAnalysis.display.total", @"title": @"累计观看"}, /* +18 more */];
    r3 = DY_SDK_CALL(objc_sync_exit, r1, arg1, arg2, arg3);
    return @[@{@"detail": @"仅显示或隐藏当前房间的主播数据卡；不改变房间归属。", @"group": @"主播与榜单", @"icon": @"person.crop.square", @"key": @"liveAnalysis.display.currentAnchor", @"title": @"当前主播卡片"}, @{@"detail": @"显示或隐藏百强列表；后台业务与进入直播间的校验保持不变。", @"group": @"主播与榜单", @"icon": @"list.number", @"key": @"liveAnalysis.display.top100", @"title": @"百强主播列表"}, @{@"detail": @"当前主播及百强卡片的排名标记。", @"group": @"主播与榜单", @"icon": @"number", @"key": @"liveAnalysis.display.anchorRank", @"title": @"主播排名"}, @{@"detail": @"当前主播及百强卡片的头像。", @"group": @"主播与榜单", @"icon": @"person.crop.circle", @"key": @"liveAnalysis.display.anchorAvatar", @"title": @"主播头像"}, @{@"detail": @"当前主播及百强卡片的抖音号。", @"group": @"主播与榜单", @"icon": @"at", @"key": @"liveAnalysis.display.anchorHandle", @"title": @"主播抖音号"}, @{@"detail": @"卡片内直播中、已下播状态；错误和权限提示始终保留。", @"group": @"主播与榜单", @"icon": @"dot.radiowaves.left.and.right", @"key": @"liveAnalysis.display.anchorStatus", @"title": @"直播状态"}, @{@"detail": @"卡片及榜单的更新时间；不影响刷新频率。", @"group": @"主播与榜单", @"icon": @"clock", @"key": @"liveAnalysis.display.updatedAt", @"title": @"数据更新时间"}, @{@"detail": @"人气榜数值及区间说明。", @"group": @"直播指标", @"icon": @"flame", @"key": @"liveAnalysis.display.popularity", @"title": @"人气数值"}, @{@"detail": @"当前直播间在线人数。", @"group": @"直播指标", @"icon": @"person.2", @"key": @"liveAnalysis.display.online", @"title": @"在线人数"}, @{@"detail": @"直播间响应中的涨粉数量；没有提供时明确标记。", @"group": @"直播指标", @"icon": @"person.badge.plus", @"key": @"liveAnalysis.display.newFollowers", @"title": @"新增粉丝"}, @{@"detail": @"官方榜单返回的助力人数或说明。", @"group": @"直播指标", @"icon": @"hands.clap", @"key": @"liveAnalysis.display.help", @"title": @"助力人数"}, @{@"detail": @"本场累计观看人次。", @"group": @"直播指标", @"icon": @"eye", @"key": @"liveAnalysis.display.total", @"title": @"累计观看"}, /* +18 more */];

label_0x29c0e4: ;
    return (DYVal)DYVal();
}

// [0x29c0fc..0x29c24c] // Refs: NSNumber, NSString, NSUserDefaults
DYVal hook_or_fn_0x29c0fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x29c14c;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x29c14c;
    r4 = [(id)arg0 hasPrefix:@"liveAnalysis.display."];
    if (!r4) goto label_0x29c154;
    goto label_0x29c170;

label_0x29c14c: ;
    goto label_0x29c230;

label_0x29c154: ;
    r5 = [@"liveAnalysis.display." stringByAppendingString:arg0];
    r6 = hook_or_fn_0x29c0a4(r5, arg0);
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x29c224;

label_0x29c194: ;
    if ((*v8) == (*v8)) goto label_0x29c1a4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(*v8)[0] objectForKeyedSubscript:@"key"];
    r10 = [(id)r9 isEqual:r5];
    if ((r10 & 1)) goto label_0x29c1dc;
    if ((0 + 1) < r7) goto label_0x29c198;
    r11 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r11) goto label_0x29c224;
    goto label_0x29c194;
    r12 = NSUserDefaults.standardUserDefaults;
    r13 = [(id)r12 objectForKey:r5];
    r14 = [NSNumber class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, r5, &local_0x48);
    if (!(r15 & 1)) goto label_0x29c224;
    r16 = [(id)r13 boolValue];
    goto label_0x29c228;

label_0x29c224: ;
    if ((*stack_chk_guard) != v8) goto label_0x29c248;
    return 1;

label_0x29c248: ;

label_0x29c170: ;
label_0x29c198: ;
label_0x29c1a4: ;
label_0x29c1dc: ;
label_0x29c228: ;
label_0x29c230: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPKDisclosure

@implementation DY778LAPKDisclosure

// [0x29bd00..0x29bd4c]
- (id)init {
    DYVal r1, r2;
    r1 = [super init];
    if (!r1) goto label_0x29bd40;
    r2 = [NSMutableSet new];
    *(r1 + 0x18) = r2;

label_0x29bd40: ;
    return r1;
}

// [0x29bd4c..0x29beb4]
- (void)updateScope:(id)updateScope teams:(id)teams {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [self scope];
    r2 = [updateScope isEqual:r1];
    if ((r2 & 1)) goto label_0x29bdb4;
    r3 = [self expanded];
    r4 = [(id)r3 removeAllObjects];
    r5 = updateScope.copy;
    r6 = [self setScope:r5];

label_0x29bdb4: ;
    r7 = [NSMutableSet new];
    r8 = [NSMutableSet new];
    r9 = [teams countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r9) goto label_0x29be58;

label_0x29bdf8: ;
    if ((*v8) == (*v8)) goto label_0x29be08;
    r10 = DY_SDK_CALL(objc_enumerationMutation, teams);
    r11 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r12 = [NSString class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"id");
    if (!(r13 & 1)) goto label_0x29be40;
    r14 = [(id)r7 containsObject:r11];
    if (!r14) goto label_0x29be3c;
    r15 = [(id)r8 addObject:r11];
    r16 = [(id)r7 addObject:r11];
    if ((0 + 1) < r9) goto label_0x29bdfc;
    r17 = [teams countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r17) goto label_0x29bdf8;
    r18 = [(id)r7 minusSet:r8];
    r19 = [(id)r7 copy];
    r20 = [self setKeys:r19];
    r21 = [self expanded];
    r22 = [(id)r21 intersectSet:r7];
    if ((*stack_chk_guard) != (*v8)) goto label_0x29beb0;
    return;

label_0x29beb0: ;

label_0x29bdfc: ;
label_0x29be08: ;
label_0x29be3c: ;
label_0x29be40: ;
label_0x29be58: ;
    return;
}

// [0x29beb4..0x29bf28]
- (BOOL)isExpanded:(id)isExpanded {
    DYVal r1, r2, r3, r4;
    if (!isExpanded) goto label_0x29bf08;
    r1 = [self keys];
    r2 = [(id)r1 containsObject:isExpanded];
    if (!r2) goto label_0x29bf10;
    r3 = [self expanded];
    r4 = [(id)r3 containsObject:isExpanded];
    goto label_0x29bf14;

label_0x29bf08: ;
    goto label_0x29bf18;

label_0x29bf10: ;
    return 0;

label_0x29bf14: ;
label_0x29bf18: ;
    return (BOOL)DYVal();
}

// [0x29bf28..0x29bfb8]
- (BOOL)toggle:(id)toggle {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v2;
    if (!toggle) goto label_0x29bf94;
    r1 = [self keys];
    r2 = [(id)r1 containsObject:toggle];
    if (!r2) goto label_0x29bf94;
    r3 = [self expanded];
    r4 = [(id)r3 containsObject:toggle];
    r5 = [self expanded];
    if (!r4) goto label_0x29bf9c;
    r6 = [(id)r5 removeObject:toggle];
    goto label_0x29bfa0;

label_0x29bf94: ;
    goto label_0x29bfa8;

label_0x29bf9c: ;
    r7 = [(id)v0 addObject:v2];
    return 1;

label_0x29bfa0: ;
label_0x29bfa8: ;
    return (BOOL)DYVal();
}

// [0x29bfb8..0x29c054]
- (NSUInteger)rowCount:(id)rowCount {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = [rowCount objectForKeyedSubscript:@"id"];
    r2 = [self isExpanded:r1];
    if (!r2) goto label_0x29c02c;
    r3 = [rowCount objectForKeyedSubscript:@"members"];
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"members");
    if (!(r5 & 1)) goto label_0x29c034;
    r6 = [(id)r3 count];
    goto label_0x29c038;

label_0x29c02c: ;
    goto label_0x29c044;

label_0x29c034: ;

label_0x29c038: ;
    return ((v0 hi 1) ? v0 : (0 + 1));

label_0x29c044: ;
    return (NSUInteger)DYVal();
}

// [0x29c054..0x29c058]
- (id)scope {
    return self->_scope;
}

// [0x29c058..0x29c05c]
- (void)setScope:(id)scope {
    self->_scope = scope;
    return;
}

// [0x29c05c..0x29c060]
- (id)keys {
    return self->_keys;
}

// [0x29c060..0x29c064]
- (void)setKeys:(id)keys {
    self->_keys = keys;
    return;
}

// [0x29c064..0x29c068]
- (id)expanded {
    return self->_expanded;
}

// [0x29c068..0x29c084]
- (void)setExpanded:(id)expanded {
    self->_expanded = expanded;
    return;
}

// [0x29c084..0x29c0a4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
