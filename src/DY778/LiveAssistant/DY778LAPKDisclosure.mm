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
    r1 = DYMsg(*(arg0 + 0x28), @selector(rooms));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (r2 == *(arg0 + 0x30)) goto label_0x29b3fc;
    goto label_0x29b444;
    r3 = DYMsg(*(arg0 + 0x28), @selector(changed));
    if (!r3) goto label_0x29b454;
    r4 = DYMsg(*(arg0 + 0x28), @selector(changed));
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
    r1 = DYMsg(arg1, @selector(scheme));
    r2 = DYMsg(r1, @selector(lowercaseString));
    r3 = DYMsg(r2, @selector(isEqual:), @"https");
    if (!r3) goto label_0x29b4dc;
    r4 = DYMsg(arg1, @selector(user));
    if (r4) goto label_0x29b4d8;
    r5 = DYMsg(arg1, @selector(password));
    if (!r5) goto label_0x29b508;

label_0x29b4d8: ;
    if (stack_chk_guard != NSDictionary0__struct) goto label_0x29bb7c;
    return NSDictionary0__struct;

label_0x29b508: ;
    r6 = DYMsg(arg1, @selector(port));
    if (!r6) goto label_0x29b548;
    r7 = DYMsg(arg1, @selector(port));
    r8 = DYMsg(r7, @selector(integerValue));
    if (r8 == 0x1bb) goto label_0x29b548;
    goto label_0x29b58c;

label_0x29b548: ;
    r9 = DYMsg(arg1, @selector(host));
    r10 = DYMsg(r9, @selector(lowercaseString));
    r11 = DYMsg(@[@"webcast.amemv.com", @"live.douyin.com", @"www.douyin.com", @"webcast100-ws-web-hl.douyin.com", @"webcast100-ws-web-lf.douyin.com", @"webcast100-ws-web-lq.douyin.com"], @selector(containsObject:), r10);
    if (!r6) goto label_0x29b594;
    if ((1 & 1)) goto label_0x29b4e4;
    r12 = DYMsg(objc_getClass("NSCharacterSet"), @selector(controlCharacterSet));
    r13 = DYMsg(r12, @selector(mutableCopy));
    r14 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r15 = DYMsg(r13, @selector(formUnionWithCharacterSet:), r14);
    r16 = DYMsg(r13, @selector(addCharactersInString:), @";");
    r17 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r18 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r19 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r19) goto label_0x29bb48;

label_0x29b638: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x29b648;
    r20 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x29b648: ;
    r21 = DYMsg(objc_getClass("NSHTTPCookie"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r21);
    if (!(r22 & 1)) goto label_0x29bb10;
    r23 = DYMsg(v8[0], @selector(name));
    r24 = DYMsg(@[@"ttwid"], @selector(containsObject:), r23);
    if (!r24) goto label_0x29bb0c;
    r25 = DYMsg(v8[0], @selector(value));
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x29b6b8;
    r27 = DYMsg(v8[0], @selector(value));
    r28 = DYMsg(r27, @selector(length));
    if (r28 <= 0x2000) goto label_0x29b6c0;
    goto label_0x29b974;

label_0x29b6b8: ;
    goto label_0x29b97c;

label_0x29b6c0: ;
    r29 = DYMsg(v8[0], @selector(expiresDate));
    if (!r29) goto label_0x29b6f8;
    r30 = DYMsg(v8[0], @selector(expiresDate));
    r31 = DYMsg(r30, @selector(timeIntervalSinceNow));
    if (d0 <= 0.0) goto label_0x29b854;

label_0x29b6f8: ;
    r32 = DYMsg(v8[0], @selector(value));
    r33 = DYMsg(r32, @selector(rangeOfCharacterFromSet:), r13);
    if (r33 != 9223372036854775807) goto label_0x29b848;
    r34 = DYMsg(v8[0], @selector(domain));
    r35 = DYMsg(r34, @selector(lowercaseString));
    r36 = DYMsg(arg1, @selector(host));
    r37 = DYMsg(r36, @selector(lowercaseString));
    r38 = DYMsg(r35, @selector(hasPrefix:), @".");
    if (!r38) goto label_0x29b7a8;
    r39 = DYMsg(r35, @selector(substringFromIndex:), 1);
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x29b874;
    r41 = DYMsg(r39, @selector(isEqual:), @"douyin.com");
    if ((r41 & 1)) goto label_0x29b800;
    r42 = DYMsg(r39, @selector(hasSuffix:), @".douyin.com");
    if ((r42 & 1)) goto label_0x29b800;
    r43 = DYMsg(r39, @selector(isEqual:), @"amemv.com");
    if ((r43 & 1)) goto label_0x29b800;
    r44 = DYMsg(r39, @selector(hasSuffix:), @".amemv.com");
    if (!r44) goto label_0x29b874;

label_0x29b800: ;
    r45 = DYMsg(r39, @selector(isEqual:), r37);
    if ((r45 & 1)) goto label_0x29b85c;
    if ((v8 & 1)) goto label_0x29b85c;
    r46 = DYMsg(@".", @selector(stringByAppendingString:), r39);
    r47 = DYMsg(r37, @selector(hasSuffix:), r46);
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
    r48 = DYMsg(v8[0], @selector(path));
    r49 = DYMsg(r48, @selector(length));
    if (!r49) goto label_0x29b8ac;
    r50 = DYMsg(v8[0], @selector(path));
    goto label_0x29b8b8;

label_0x29b8ac: ;
    r51 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithURL:resolvingAgainstBaseURL:), arg1, 0);
    r52 = DYMsg(r51, @selector(percentEncodedPath));
    r53 = DYMsg(r52, @selector(length));
    if (r53) goto label_0x29b900;

label_0x29b900: ;
    r54 = DYMsg(@"/", @selector(hasPrefix:), @"/");
    if (!r54) goto label_0x29b940;
    r55 = DYMsg(@"/", @selector(length));
    r56 = DYMsg(@"/", @selector(length));
    if (r55 == r56) goto label_0x29b938;
    r57 = DYMsg(@"/", @selector(hasSuffix:), @"/");
    if (!(r57 & 1)) goto label_0x29bb1c;

label_0x29b938: ;
    goto label_0x29b944;

label_0x29b940: ;

label_0x29b964: ;
    if (!r29) goto label_0x29b974;
    if (!(1 & 1)) goto label_0x29b994;
    goto label_0x29bb10;

label_0x29b994: ;
    r58 = DYMsg(v8[0], @selector(name));
    r59 = DYMsg(r17, @selector(objectForKeyedSubscript:), r58);
    if (!r59) goto label_0x29bac8;
    r60 = DYMsg(r59, @selector(path));
    r61 = DYMsg(r60, @selector(length));
    r62 = DYMsg(v8[0], @selector(path));
    r63 = DYMsg(r62, @selector(length));
    if (r61 <= r63) goto label_0x29b9fc;
    goto label_0x29bb04;

label_0x29b9fc: ;
    r64 = DYMsg(r59, @selector(path));
    r65 = DYMsg(r64, @selector(length));
    r66 = DYMsg(v8[0], @selector(path));
    r67 = DYMsg(r66, @selector(length));
    if (r65 != r67) goto label_0x29ba80;
    r68 = DYMsg(r59, @selector(value));
    r69 = DYMsg(v8[0], @selector(value));
    r70 = DYMsg(r68, @selector(isEqual:), r69);
    if ((r70 & 1)) goto label_0x29ba88;
    r71 = DYMsg(v8[0], @selector(name));
    r72 = DYMsg(r18, @selector(addObject:), r71);
    goto label_0x29ba84;

label_0x29ba88: ;
    r73 = DYMsg(v8[0], @selector(path));
    r74 = DYMsg(r73, @selector(length));
    r75 = DYMsg(r59, @selector(path));
    r76 = DYMsg(r75, @selector(length));
    if (r74 <= r76) goto label_0x29bae4;

label_0x29bac8: ;
    r77 = DYMsg(v8[0], @selector(name));
    r78 = DYMsg(r18, @selector(removeObject:), r77);

label_0x29bae4: ;
    r79 = DYMsg(v8[0], @selector(name));
    r80 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), v8[0], r79);

label_0x29bb04: ;
    if ((0 + 1) < r19) goto label_0x29b63c;
    goto label_0x29bb38;
    r81 = DYMsg(@[@"ttwid"], @selector(length));
    r82 = DYMsg(@"/", @selector(characterAtIndex:), r81);
    goto label_0x29b944;
    r83 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r83) goto label_0x29b638;
    r84 = DYMsg(r18, @selector(allObjects));
    r85 = DYMsg(r17, @selector(removeObjectsForKeys:), r84);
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
    r1 = DYMsg(arg0, @selector(name));
    r2 = DYMsg(arg0, @selector(value));
    r3 = DYMsg(arg0, @selector(domain));
    r4 = DYMsg(arg0, @selector(path));
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x28, &local_0x8, 4);
    r6 = DYMsg(r5, @selector(mutableCopy));
    r7 = DYMsg(arg0, @selector(expiresDate));
    if (!r7) goto label_0x29bca0;
    r8 = DYMsg(arg0, @selector(expiresDate));
    r9 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r8, DYVal(NSHTTPCookieExpires));

label_0x29bca0: ;
    r10 = DYMsg(arg0, @selector(isSecure));
    if (!r10) goto label_0x29bcc4;
    r11 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), @"TRUE", DYVal(NSHTTPCookieSecure));

label_0x29bcc4: ;
    r12 = DYMsg(arg0, @selector(isHTTPOnly));
    if (!r12) goto label_0x29bce4;
    r13 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), @"TRUE", @"HttpOnly");
    if (stack_chk_guard != stack_chk_guard) goto label_0x29bcfc;
    return r6;

label_0x29bcfc: ;

label_0x29bce4: ;
    return (DYVal)DYVal();
}

// [0x29c0a4..0x29c0fc] // Refs: DY778LADisplayCatalogStorage
DYVal hook_or_fn_0x29c0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DY778LADisplayCatalogStorage"), @selector(class));
    r2 = DYCallSDK(objc_sync_enter, r1, arg1, arg2, arg3);
    if (g_data_0x88bb78) goto label_0x29c0e4;
    g_data_0x88bb78 = @[@{@"detail": @"仅显示或隐藏当前房间的主播数据卡；不改变房间归属。", @"group": @"主播与榜单", @"icon": @"person.crop.square", @"key": @"liveAnalysis.display.currentAnchor", @"title": @"当前主播卡片"}, @{@"detail": @"显示或隐藏百强列表；后台业务与进入直播间的校验保持不变。", @"group": @"主播与榜单", @"icon": @"list.number", @"key": @"liveAnalysis.display.top100", @"title": @"百强主播列表"}, @{@"detail": @"当前主播及百强卡片的排名标记。", @"group": @"主播与榜单", @"icon": @"number", @"key": @"liveAnalysis.display.anchorRank", @"title": @"主播排名"}, @{@"detail": @"当前主播及百强卡片的头像。", @"group": @"主播与榜单", @"icon": @"person.crop.circle", @"key": @"liveAnalysis.display.anchorAvatar", @"title": @"主播头像"}, @{@"detail": @"当前主播及百强卡片的抖音号。", @"group": @"主播与榜单", @"icon": @"at", @"key": @"liveAnalysis.display.anchorHandle", @"title": @"主播抖音号"}, @{@"detail": @"卡片内直播中、已下播状态；错误和权限提示始终保留。", @"group": @"主播与榜单", @"icon": @"dot.radiowaves.left.and.right", @"key": @"liveAnalysis.display.anchorStatus", @"title": @"直播状态"}, @{@"detail": @"卡片及榜单的更新时间；不影响刷新频率。", @"group": @"主播与榜单", @"icon": @"clock", @"key": @"liveAnalysis.display.updatedAt", @"title": @"数据更新时间"}, @{@"detail": @"人气榜数值及区间说明。", @"group": @"直播指标", @"icon": @"flame", @"key": @"liveAnalysis.display.popularity", @"title": @"人气数值"}, @{@"detail": @"当前直播间在线人数。", @"group": @"直播指标", @"icon": @"person.2", @"key": @"liveAnalysis.display.online", @"title": @"在线人数"}, @{@"detail": @"直播间响应中的涨粉数量；没有提供时明确标记。", @"group": @"直播指标", @"icon": @"person.badge.plus", @"key": @"liveAnalysis.display.newFollowers", @"title": @"新增粉丝"}, @{@"detail": @"官方榜单返回的助力人数或说明。", @"group": @"直播指标", @"icon": @"hands.clap", @"key": @"liveAnalysis.display.help", @"title": @"助力人数"}, @{@"detail": @"本场累计观看人次。", @"group": @"直播指标", @"icon": @"eye", @"key": @"liveAnalysis.display.total", @"title": @"累计观看"}, /* +18 more */];
    r3 = DYCallSDK(objc_sync_exit, r1, arg1, arg2, arg3);
    return @[@{@"detail": @"仅显示或隐藏当前房间的主播数据卡；不改变房间归属。", @"group": @"主播与榜单", @"icon": @"person.crop.square", @"key": @"liveAnalysis.display.currentAnchor", @"title": @"当前主播卡片"}, @{@"detail": @"显示或隐藏百强列表；后台业务与进入直播间的校验保持不变。", @"group": @"主播与榜单", @"icon": @"list.number", @"key": @"liveAnalysis.display.top100", @"title": @"百强主播列表"}, @{@"detail": @"当前主播及百强卡片的排名标记。", @"group": @"主播与榜单", @"icon": @"number", @"key": @"liveAnalysis.display.anchorRank", @"title": @"主播排名"}, @{@"detail": @"当前主播及百强卡片的头像。", @"group": @"主播与榜单", @"icon": @"person.crop.circle", @"key": @"liveAnalysis.display.anchorAvatar", @"title": @"主播头像"}, @{@"detail": @"当前主播及百强卡片的抖音号。", @"group": @"主播与榜单", @"icon": @"at", @"key": @"liveAnalysis.display.anchorHandle", @"title": @"主播抖音号"}, @{@"detail": @"卡片内直播中、已下播状态；错误和权限提示始终保留。", @"group": @"主播与榜单", @"icon": @"dot.radiowaves.left.and.right", @"key": @"liveAnalysis.display.anchorStatus", @"title": @"直播状态"}, @{@"detail": @"卡片及榜单的更新时间；不影响刷新频率。", @"group": @"主播与榜单", @"icon": @"clock", @"key": @"liveAnalysis.display.updatedAt", @"title": @"数据更新时间"}, @{@"detail": @"人气榜数值及区间说明。", @"group": @"直播指标", @"icon": @"flame", @"key": @"liveAnalysis.display.popularity", @"title": @"人气数值"}, @{@"detail": @"当前直播间在线人数。", @"group": @"直播指标", @"icon": @"person.2", @"key": @"liveAnalysis.display.online", @"title": @"在线人数"}, @{@"detail": @"直播间响应中的涨粉数量；没有提供时明确标记。", @"group": @"直播指标", @"icon": @"person.badge.plus", @"key": @"liveAnalysis.display.newFollowers", @"title": @"新增粉丝"}, @{@"detail": @"官方榜单返回的助力人数或说明。", @"group": @"直播指标", @"icon": @"hands.clap", @"key": @"liveAnalysis.display.help", @"title": @"助力人数"}, @{@"detail": @"本场累计观看人次。", @"group": @"直播指标", @"icon": @"eye", @"key": @"liveAnalysis.display.total", @"title": @"累计观看"}, /* +18 more */];

label_0x29c0e4: ;
    return (DYVal)DYVal();
}

// [0x29c0fc..0x29c24c] // Refs: NSNumber, NSString, NSUserDefaults
DYVal hook_or_fn_0x29c0fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x29c14c;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x29c14c;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"liveAnalysis.display.");
    if (!r4) goto label_0x29c154;
    goto label_0x29c170;

label_0x29c14c: ;
    goto label_0x29c230;

label_0x29c154: ;
    r5 = DYMsg(@"liveAnalysis.display.", @selector(stringByAppendingString:), arg0);
    r6 = hook_or_fn_0x29c0a4(r5, arg0);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x29c224;

label_0x29c194: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x29c1a4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"key");
    r10 = DYMsg(r9, @selector(isEqual:), r5);
    if ((r10 & 1)) goto label_0x29c1dc;
    if ((0 + 1) < r7) goto label_0x29c198;
    r11 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r11) goto label_0x29c224;
    goto label_0x29c194;
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r12, @selector(objectForKey:), r5);
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, r5, &local_0x48);
    if (!(r15 & 1)) goto label_0x29c224;
    r16 = DYMsg(r13, @selector(boolValue));
    goto label_0x29c228;

label_0x29c224: ;
    if (stack_chk_guard != v8) goto label_0x29c248;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKDisclosure")), @selector(init));
    if (!r1) goto label_0x29bd40;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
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
    r1 = DYMsg(self, @selector(scope));
    r2 = DYMsg(updateScope, @selector(isEqual:), r1);
    if ((r2 & 1)) goto label_0x29bdb4;
    r3 = DYMsg(self, @selector(expanded));
    r4 = DYMsg(r3, @selector(removeAllObjects));
    r5 = DYMsg(updateScope, @selector(copy));
    r6 = DYMsg(self, @selector(setScope:), r5);

label_0x29bdb4: ;
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r8 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r9 = DYMsg(teams, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x29be58;

label_0x29bdf8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x29be08;
    r10 = DYCallSDK(objc_enumerationMutation, teams);
    r11 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r12 = DYMsg(objc_getClass("NSString"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, @"id");
    if (!(r13 & 1)) goto label_0x29be40;
    r14 = DYMsg(r7, @selector(containsObject:), r11);
    if (!r14) goto label_0x29be3c;
    r15 = DYMsg(r8, @selector(addObject:), r11);
    r16 = DYMsg(r7, @selector(addObject:), r11);
    if ((0 + 1) < r9) goto label_0x29bdfc;
    r17 = DYMsg(teams, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x29bdf8;
    r18 = DYMsg(r7, @selector(minusSet:), r8);
    r19 = DYMsg(r7, @selector(copy));
    r20 = DYMsg(self, @selector(setKeys:), r19);
    r21 = DYMsg(self, @selector(expanded));
    r22 = DYMsg(r21, @selector(intersectSet:), r7);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x29beb0;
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
    r1 = DYMsg(self, @selector(keys));
    r2 = DYMsg(r1, @selector(containsObject:), isExpanded);
    if (!r2) goto label_0x29bf10;
    r3 = DYMsg(self, @selector(expanded));
    r4 = DYMsg(r3, @selector(containsObject:), isExpanded);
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
    r1 = DYMsg(self, @selector(keys));
    r2 = DYMsg(r1, @selector(containsObject:), toggle);
    if (!r2) goto label_0x29bf94;
    r3 = DYMsg(self, @selector(expanded));
    r4 = DYMsg(r3, @selector(containsObject:), toggle);
    r5 = DYMsg(self, @selector(expanded));
    if (!r4) goto label_0x29bf9c;
    r6 = DYMsg(r5, @selector(removeObject:), toggle);
    goto label_0x29bfa0;

label_0x29bf94: ;
    goto label_0x29bfa8;

label_0x29bf9c: ;
    r7 = DYMsg(v0, @selector(addObject:), v2);
    return 1;

label_0x29bfa0: ;
label_0x29bfa8: ;
    return (BOOL)DYVal();
}

// [0x29bfb8..0x29c054]
- (NSUInteger)rowCount:(id)rowCount {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(rowCount, @selector(objectForKeyedSubscript:), @"id");
    r2 = DYMsg(self, @selector(isExpanded:), r1);
    if (!r2) goto label_0x29c02c;
    r3 = DYMsg(rowCount, @selector(objectForKeyedSubscript:), @"members");
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"members");
    if (!(r5 & 1)) goto label_0x29c034;
    r6 = DYMsg(r3, @selector(count));
    goto label_0x29c038;

label_0x29c02c: ;
    goto label_0x29c044;

label_0x29c034: ;

label_0x29c038: ;
    return ((v0 > 1) ? v0 : (0 + 1));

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


@end
