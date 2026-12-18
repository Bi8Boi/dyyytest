// ============================================================================
//  DIInsIGCommentItem.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsIGCommentItem : NSObject
//  Layout    : Binary Class @ 0x887348 | Instance Size: 136 bytes
//  Members   : 19 ivars, 19 properties, 39 methods, 15 helper/hook funcs
//  Pref Keys : DYInsCacheAutoCleanOnLaunch, DYInsCacheCleanNow, DYInsCacheHidePrompt
//  Class Refs: DAIVideoExtractor, DKPromptContent, NSFileManager, NSString, NSURLCache, NSUserDefaults
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x399c80..0x399cfc]
DYVal hook_or_fn_0x399c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88f240, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x399ce4;

label_0x399cb8: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x399cc8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x3992d4((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x399cbc;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x399cb8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x399cf8;
    return r1;

label_0x399cf8: ;

label_0x399cbc: ;
label_0x399cc8: ;
label_0x399ce4: ;
    return (DYVal)DYVal();
}

// [0x399dbc..0x399e30] // GlobalBlock struct @ 0x749678 | Keys: DYInsCacheAutoCleanOnLaunch | Refs: NSUserDefaults
DYVal __global_block_invoke_0x399dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if ((g_data_0x88bc20 & 1)) goto label_0x399e24;
    g_data_0x88bc20 = 1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsCacheAutoCleanOnLaunch");
    if (!r2) goto label_0x399e24;
    r3 = DYCallSDK(dispatch_time, 0, 0xee6b2800, @"DYInsCacheAutoCleanOnLaunch", arg3);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, __global_block_0x399e30, arg3);

label_0x399e24: ;
    return arg1;
}

// [0x399e30..0x399e54] // GlobalBlock struct @ 0x749698
DYVal __global_block_invoke_0x399e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x399e4c;
    return hook_or_fn_0x399e54(0, arg1, arg2, arg3);

label_0x399e4c: ;
    return v0;
}

// [0x399e54..0x399efc]
DYVal hook_or_fn_0x399e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfd4, arg1, arg2, arg3);
    if (g_data_0x88bec4 != 1) goto label_0x399e9c;
    return DYCallSDK(os_unfair_lock_unlock, 0x88bfd4, arg1, arg2, arg3);
    g_data_0x88bec4 = 1;
    r2 = DYCallSDK(os_unfair_lock_unlock, 0x88bfd4, arg1, arg2, arg3);
    if (!arg0) goto label_0x399ec4;
    r3 = hook_or_fn_0x399efc(@"正在清理缓存…", @"保留登录态、私信与草稿", 0, arg3);
    r4 = DYCallSDK(dispatch_get_global_queue, 17, 0, 0, arg3);
    r5 = DYCallSDK(dispatch_async, r4, &local_0x8, 0, arg3);
    return r4;

label_0x399e9c: ;
label_0x399ec4: ;
    return (DYVal)DYVal();
}

// [0x399efc..0x399f88] // Keys: DYInsCacheHidePrompt | Refs: NSUserDefaults
DYVal hook_or_fn_0x399efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsCacheHidePrompt");
    if ((r2 & 1)) goto label_0x399f78;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, @"DYInsCacheHidePrompt", v30);
    return arg0;

label_0x399f78: ;
    return (DYVal)DYVal();
}

// [0x399f88..0x39a4c8] // Refs: NSFileManager, NSString, NSURLCache
DYVal hook_or_fn_0x399f88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x138, local_0x1b8, local_0x58, local_0x60, local_0xaf, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v10, v25, v29, v8, v9, w1;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    if ((v25 & 1)) goto label_0x399fec;
    r2 = DYMsg(objc_getClass("NSURLCache"), @selector(sharedURLCache));
    r3 = DYMsg(r2, @selector(removeAllCachedResponses));

label_0x399fec: ;
    r4 = DYCallSDK(NSTemporaryDirectory);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x39a0ec;
    r6 = DYMsg(r1, @selector(contentsOfDirectoryAtPath:error:), r4, 0);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe8), 16);
    if (!r7) goto label_0x39a0f4;

label_0x39a040: ;

label_0x39a044: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x39a054;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x39a054: ;
    r9 = hook_or_fn_0x39a4c8(v8[0]);
    if ((r9 & 1)) goto label_0x39a0cc;
    r10 = DYMsg(r4, @selector(stringByAppendingPathComponent:), v8[0]);
    r11 = hook_or_fn_0x39a5a8(r1, r10, v8[0]);
    if ((r11 & 1)) goto label_0x39a0c8;
    r12 = hook_or_fn_0x39a628(r1, r10, &local_0x1b8);
    r13 = DYMsg(r1, @selector(removeItemAtPath:error:), r10, 0);
    if (!r13) goto label_0x39a0c8;
    if ((0 + 1) < r7) goto label_0x39a044;
    r14 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe8), 16);
    if (r14) goto label_0x39a040;
    goto label_0x39a0f8;

label_0x39a0ec: ;
    goto label_0x39a0fc;

label_0x39a0f4: ;
    r15 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 13, 1, 1);
    r16 = DYMsg(r15, @selector(firstObject));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x39a334;
    r18 = DYMsg(r1, @selector(contentsOfDirectoryAtPath:error:), r16, 0);
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (!r19) goto label_0x39a330;

label_0x39a174: ;

label_0x39a178: ;
    if ((*DYVal(v8)) == (*DYVal(r19))) goto label_0x39a190;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x39a190: ;
    r21 = hook_or_fn_0x39a4c8(v8[v10]);
    if ((r21 & 1)) goto label_0x39a308;
    r22 = DYMsg(r16, @selector(stringByAppendingPathComponent:), v8[v10]);
    r23 = DYMsg(r1, @selector(fileExistsAtPath:isDirectory:), r22, &local_0xaf);
    if (!r23) goto label_0x39a304;
    if (!(0 & 1)) goto label_0x39a2b8;
    r24 = DYMsg(r1, @selector(contentsOfDirectoryAtPath:error:), r22, 0);
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x138, 16);
    if (!r25) goto label_0x39a2b0;

label_0x39a210: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x39a220;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x39a220: ;
    r27 = hook_or_fn_0x39a4c8(v8[0]);
    if ((r27 & 1)) goto label_0x39a294;
    r28 = DYMsg(r22, @selector(stringByAppendingPathComponent:), v8[0]);
    r29 = hook_or_fn_0x39a5a8(r1, r28, v8[0]);
    if ((r29 & 1)) goto label_0x39a290;
    r30 = hook_or_fn_0x39a628(r1, r28, &local_0x58);
    r31 = DYMsg(r1, @selector(removeItemAtPath:error:), r28, 0);
    if (!r31) goto label_0x39a290;
    if ((0 + 1) < r25) goto label_0x39a214;
    r32 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x138, 16);
    if (r32) goto label_0x39a210;
    goto label_0x39a304;

label_0x39a2b8: ;
    r33 = hook_or_fn_0x39a5a8(r1, r22);
    if ((r33 & 1)) goto label_0x39a304;
    r34 = DYMsg(r1, @selector(attributesOfItemAtPath:error:), r22, 0);
    r35 = DYMsg(r34, @selector(fileSize));
    r36 = DYMsg(r1, @selector(removeItemAtPath:error:), r22, 0);

label_0x39a308: ;
    if ((v10 + 1) < v8) goto label_0x39a178;
    r37 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1b8, 16);
    if (r37) goto label_0x39a174;
    r38 = DYCallSDK(os_unfair_lock_lock, 0x88bfd4, &local_0xb0, &local_0x1b8);
    g_data_0x88bec4 = 0;
    r39 = DYCallSDK(os_unfair_lock_unlock, 0x88bfd4, &local_0xb0, &local_0x1b8);
    if ((arg0[0x20] & 1)) goto label_0x39a374;
    if ((r30 + v8) < 0x500000) goto label_0x39a498;

label_0x39a374: ;
    if (!v9) goto label_0x39a3ac;
    if (!v8) goto label_0x39a3b8;
    r40 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.2.0f GB");
    goto label_0x39a42c;

label_0x39a3ac: ;
    goto label_0x39a450;

label_0x39a3b8: ;
    if (v9 < 0x100000) goto label_0x39a3e4;
    r41 = DYMsg(@"缓存已很干净", @selector(stringWithFormat:), @"%.1.0f MB");
    goto label_0x39a42c;

label_0x39a3e4: ;
    if (v9 < 0x400) goto label_0x39a410;
    r42 = DYMsg(@"缓存已很干净", @selector(stringWithFormat:), @"%.0.0f KB");
    goto label_0x39a42c;

label_0x39a410: ;
    r43 = DYMsg(@"缓存已很干净", @selector(stringWithFormat:), @"%llu B");

label_0x39a42c: ;
    r44 = DYMsg(@"缓存已很干净", @selector(stringWithFormat:), @"已清理 %@");

label_0x39a450: ;
    if (!(((0 > 1) ? 0 : (0 + 1)) + v9)) goto label_0x39a47c;
    r45 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"安全移除 %lu 个临时缓存文件");
    goto label_0x39a484;

label_0x39a47c: ;
    r46 = hook_or_fn_0x399efc(r44, @"未发现可安全清理的冗余缓存", 2);
    if (stack_chk_guard != v8) goto label_0x39a4ac;
    return r44;

label_0x39a4ac: ;
    if (w1 != 1) goto label_0x39a4c4;
    r47 = DYCallSDK(objc_begin_catch);
    r48 = DYCallSDK(objc_end_catch, r47);
    goto label_0x399fec;

label_0x39a4c4: ;
    r49 = __Unwind_Resume();

label_0x39a0c8: ;
label_0x39a0cc: ;
label_0x39a0f8: ;
label_0x39a0fc: ;
label_0x39a214: ;
label_0x39a290: ;
label_0x39a294: ;
label_0x39a2b0: ;
label_0x39a304: ;
label_0x39a330: ;
label_0x39a334: ;
label_0x39a484: ;
label_0x39a498: ;
    return (DYVal)DYVal();
}

// [0x39a4c8..0x39a5a8]
DYVal hook_or_fn_0x39a4c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x39a570;
    r2 = DYMsg(arg0, @selector(lowercaseString));
    if (g_data_0x88f298 != -1) goto label_0x39a58c;
    r3 = DYMsg(g_data_0x88f290, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x39a564;

label_0x39a52c: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x39a53c;
    r4 = DYCallSDK(objc_enumerationMutation, g_data_0x88f290);
    r5 = DYMsg(r2, @selector(containsString:), (*DYVal(v8))[0]);
    if ((r5 & 1)) goto label_0x39a560;
    if ((0 + 1) < r3) goto label_0x39a530;
    r6 = DYMsg(g_data_0x88f290, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x39a52c;
    goto label_0x39a564;

label_0x39a560: ;
    goto label_0x39a574;

label_0x39a570: ;
    if (stack_chk_guard != v8) goto label_0x39a5a4;
    return 1;

label_0x39a58c: ;
    r7 = DYCallSDK(dispatch_once, 0x88f298, __global_block_0x39a788);
    goto label_0x39a50c;

label_0x39a5a4: ;

label_0x39a50c: ;
label_0x39a530: ;
label_0x39a53c: ;
label_0x39a564: ;
label_0x39a574: ;
    return (DYVal)DYVal();
}

// [0x39a5a8..0x39a628]
DYVal hook_or_fn_0x39a5a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg2) goto label_0x39a608;
    r1 = DYMsg(arg0, @selector(attributesOfItemAtPath:error:), arg1, 0);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(NSFileModificationDate));
    if (!r2) goto label_0x39a610;
    r3 = DYMsg(r2, @selector(timeIntervalSinceNow));
    goto label_0x39a614;

label_0x39a608: ;
    goto label_0x39a61c;

label_0x39a610: ;

label_0x39a61c: ;
    return 0;

label_0x39a614: ;
    return (DYVal)DYVal();
}

// [0x39a628..0x39a788]
DYVal hook_or_fn_0x39a628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x1f;
    r1 = DYMsg(arg0, @selector(fileExistsAtPath:isDirectory:), arg1, &local_0x1f);
    if (!r1) goto label_0x39a73c;
    if (!(0 & 1)) goto label_0x39a744;
    r2 = DYMsg(arg0, @selector(enumeratorAtPath:), arg1);

label_0x39a694: ;
    r3 = DYMsg(r2, @selector(nextObject));
    if (!r3) goto label_0x39a764;
    r4 = hook_or_fn_0x39a4c8(r3);
    if (!r4) goto label_0x39a6cc;
    r5 = DYMsg(r2, @selector(skipDescendants));
    goto label_0x39a730;
    r6 = DYMsg(arg1, @selector(stringByAppendingPathComponent:), r3);
    r7 = DYMsg(arg0, @selector(attributesOfItemAtPath:error:), r6, 0);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), DYVal(NSFileType));
    r9 = DYMsg(r8, @selector(isEqualToString:), DYVal(NSFileTypeRegular));
    if (!r9) goto label_0x39a728;
    r10 = DYMsg(r7, @selector(fileSize));
    *arg2 = ((*DYVal(arg2)) + 1);

label_0x39a730: ;
    goto label_0x39a694;

label_0x39a73c: ;
    goto label_0x39a768;
    r11 = DYMsg(arg0, @selector(attributesOfItemAtPath:error:), arg1, 0);
    *arg2 = ((*DYVal(arg2)) + 1);
    r12 = DYMsg(r11, @selector(fileSize));
    return r12;

label_0x39a6cc: ;
label_0x39a728: ;
label_0x39a744: ;
label_0x39a764: ;
label_0x39a768: ;
    return (DYVal)DYVal();
}

// [0x39a788..0x39a7a0] // GlobalBlock struct @ 0x7496b8
DYVal __global_block_invoke_0x39a788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88f290 = @[@"dyins", @"dai_im", @"timx", @"aweim", @"iesim", @"draft", @"passport", @"account", @"login", @"session", @"cookie", @"keychain", /* +14 more */];
    return g_data_0x88f290;
}

// [0x39a7a0..0x39a824] // Refs: DAIVideoExtractor, DKPromptContent
DYVal hook_or_fn_0x39a7a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(r1, @selector(windowScene));
    r3 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r4 = DYMsg(r3, @selector(setTitle:), arg0[0x20]);
    r5 = DYMsg(r3, @selector(setSubtitle:), arg0[0x28]);
    r6 = DYMsg(r3, @selector(setTone:), arg0[0x30]);
    r7 = hook_or_fn_0x02e570(r3, r2, @"di_cache_clean", arg3);
    return r1;
}

// [0x39a824..0x39a840] // GlobalBlock struct @ 0x749658 | Keys: DYInsCacheHidePrompt
DYVal __global_block_invoke_0x39a824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsCacheHidePrompt", @"屏蔽清理缓存提示", @"开启后无论是手动清理还是冷启动自动清理，均完全静默执行，不再弹出已清理多少缓存的提示胶囊。", arg3);
}

// [0x39a840..0x39a85c] // GlobalBlock struct @ 0x749638 | Keys: DYInsCacheAutoCleanOnLaunch
DYVal __global_block_invoke_0x39a840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsCacheAutoCleanOnLaunch", @"冷启动自动清理缓存", @"每次启动后静默清理安全范围内的冗余视频/临时缓存（严格保留登录态、私信、草稿与当前播放缓存）。", arg3);
}

// [0x39a85c..0x39a880] // GlobalBlock struct @ 0x7495f8 | Keys: DYInsCacheCleanNow
DYVal __global_block_invoke_0x39a85c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsCacheCleanNow", @"立即安全清理缓存", @"释放空间", __global_block_0x39a880);
}

// [0x39a880..0x39a888] // GlobalBlock struct @ 0x749618
DYVal __global_block_invoke_0x39a880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x399e54(1, arg1, arg2, arg3);
}

#pragma mark - @implementation DIInsIGCommentItem

@implementation DIInsIGCommentItem

// [0x39a888..0x39a88c]
- (id)cid {
    return self->_cid;
}

// [0x39a88c..0x39a890]
- (void)setCid:(id)cid {
    self->_cid = cid;
    return;
}

// [0x39a890..0x39a894]
- (id)parentCID {
    return self->_parentCID;
}

// [0x39a894..0x39a898]
- (void)setParentCID:(id)parentCID {
    self->_parentCID = parentCID;
    return;
}

// [0x39a898..0x39a89c]
- (id)uid {
    return self->_uid;
}

// [0x39a89c..0x39a8a0]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x39a8a0..0x39a8a4]
- (id)secUID {
    return self->_secUID;
}

// [0x39a8a4..0x39a8a8]
- (void)setSecUID:(id)secUID {
    self->_secUID = secUID;
    return;
}

// [0x39a8a8..0x39a8ac]
- (id)nickname {
    return self->_nickname;
}

// [0x39a8ac..0x39a8b0]
- (void)setNickname:(id)nickname {
    self->_nickname = nickname;
    return;
}

// [0x39a8b0..0x39a8b4]
- (id)avatarURLs {
    return self->_avatarURLs;
}

// [0x39a8b4..0x39a8b8]
- (void)setAvatarURLs:(id)avatarURLs {
    self->_avatarURLs = avatarURLs;
    return;
}

// [0x39a8b8..0x39a8bc]
- (id)text {
    return self->_text;
}

// [0x39a8bc..0x39a8c0]
- (void)setText:(id)text {
    self->_text = text;
    return;
}

// [0x39a8c0..0x39a8c4]
- (id)localAttachImage {
    return self->_localAttachImage;
}

// [0x39a8c4..0x39a8e0]
- (void)setLocalAttachImage:(id)localAttachImage {
    self->_localAttachImage = localAttachImage;
    return;
}

// [0x39a8e0..0x39a8e4]
- (id)timeText {
    return self->_timeText;
}

// [0x39a8e4..0x39a8e8]
- (void)setTimeText:(id)timeText {
    self->_timeText = timeText;
    return;
}

// [0x39a8e8..0x39a8ec]
- (id)labelText {
    return self->_labelText;
}

// [0x39a8ec..0x39a8f0]
- (void)setLabelText:(id)labelText {
    self->_labelText = labelText;
    return;
}

// [0x39a8f0..0x39a8f4]
- (NSInteger)diggCount {
    return self->_diggCount;
}

// [0x39a8f4..0x39a8f8]
- (void)setDiggCount:(NSInteger)diggCount {
    self->_diggCount = diggCount;
    return;
}

// [0x39a8f8..0x39a8fc]
- (BOOL)userDigged {
    return self->_userDigged;
}

// [0x39a8fc..0x39a900]
- (void)setUserDigged:(BOOL)userDigged {
    self->_userDigged = userDigged;
    return;
}

// [0x39a900..0x39a904]
- (NSInteger)replyTotal {
    return self->_replyTotal;
}

// [0x39a904..0x39a908]
- (void)setReplyTotal:(NSInteger)replyTotal {
    self->_replyTotal = replyTotal;
    return;
}

// [0x39a908..0x39a90c]
- (BOOL)isSubReply {
    return self->_isSubReply;
}

// [0x39a90c..0x39a910]
- (void)setIsSubReply:(BOOL)isSubReply {
    self->_isSubReply = isSubReply;
    return;
}

// [0x39a910..0x39a914]
- (BOOL)repliesExpanded {
    return self->_repliesExpanded;
}

// [0x39a914..0x39a918]
- (void)setRepliesExpanded:(BOOL)repliesExpanded {
    self->_repliesExpanded = repliesExpanded;
    return;
}

// [0x39a918..0x39a91c]
- (BOOL)loadingReplies {
    return self->_loadingReplies;
}

// [0x39a91c..0x39a920]
- (void)setLoadingReplies:(BOOL)loadingReplies {
    self->_loadingReplies = loadingReplies;
    return;
}

// [0x39a920..0x39a924]
- (id)loadedReplies {
    return self->_loadedReplies;
}

// [0x39a924..0x39a940]
- (void)setLoadedReplies:(id)loadedReplies {
    self->_loadedReplies = loadedReplies;
    return;
}

// [0x39a940..0x39a944]
- (double)cachedRowWidth {
    return self->_cachedRowWidth;
}

// [0x39a944..0x39a948]
- (void)setCachedRowWidth:(double)cachedRowWidth {
    self->_cachedRowWidth = cachedRowWidth;
    return;
}

// [0x39a948..0x39a94c]
- (double)cachedRowHeight {
    return self->_cachedRowHeight;
}

// [0x39a94c..0x39a950]
- (void)setCachedRowHeight:(double)cachedRowHeight {
    self->_cachedRowHeight = cachedRowHeight;
    return;
}


@end
