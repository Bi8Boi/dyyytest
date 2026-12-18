// ============================================================================
//  DIDisclaimerViewController.mm
//  Subsystem : DI / Features
//  Hierarchy : DIDisclaimerViewController : UIViewController
//  Layout    : Binary Class @ 0x886fb0 | Instance Size: 56 bytes
//  Members   : 7 ivars, 7 properties, 23 methods, 59 helper/hook funcs
//  Pref Keys : DYInsBackupRestore, DYInsCheckUpdate, DYInsDisclaimerEntry, DYInsDonateEntry, DYInsGroupQQ, DYInsGroupTGChat, DYInsGroupTGGather, DYInsInternal_DismissedUpdateVer (+5 more)
//  Class Refs: AVAudioPlayer, AVAudioSession, AVPlayer, AVPlayerItem, DAIInsDialogAction, DAITheme, DIDonateSheetViewController, DIUpdateLogViewController (+33 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x36ce94..0x36d424] // Refs: NSAttributedString, NSDictionary, NSMutableDictionary, NSValue
DYVal hook_or_fn_0x36ce94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v2, v29, v3, v4, v5, v6, v8, v9, w8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x36d3e0;
    if (g_data_0x88eec0 != -1) goto label_0x36d408;

label_0x36cef8: ;
    if (!g_data_0x88eeb8) goto label_0x36cf2c;
    r2 = DYMsg(arg1, @selector(length));
    r3 = DYMsg(g_data_0x88eeb8, @selector(matchesInString:options:range:), arg1, 0, 0);
    goto label_0x36cf30;

label_0x36cf30: ;
    r4 = NSArray0__struct.count;
    if (!r4) goto label_0x36d10c;
    r5 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r5) goto label_0x36d248;

label_0x36cf64: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x36cf74;
    r6 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x36cf74: ;
    r7 = DYMsg(v8[0], @selector(range));
    if (r7 <= 0) goto label_0x36cfac;
    r8 = DYMsg(v8[0], @selector(range));
    r9 = DYMsg(arg1, @selector(substringWithRange:), 0);
    r10 = hook_or_fn_0x36ce94(r9, r9, 0, (r8 - 0));
    r11 = DYMsg(v8[0], @selector(rangeAtIndex:), 2);
    if (r11 != 9223372036854775807) goto label_0x36d014;
    r12 = DYMsg(v8[0], @selector(rangeAtIndex:), 3);
    if (r12 != 9223372036854775807) goto label_0x36d054;
    r13 = DYMsg(v8[0], @selector(rangeAtIndex:), 4);
    if (r13 != 9223372036854775807) goto label_0x36d098;
    r14 = DYMsg(v8[0], @selector(rangeAtIndex:), 5);
    if (r14 != 9223372036854775807) goto label_0x36d0bc;
    r15 = DYMsg(v8[0], @selector(rangeAtIndex:), 6);
    if (r15 == 9223372036854775807) goto label_0x36d084;
    r16 = DYMsg(v8[0], @selector(rangeAtIndex:), 6);
    r17 = DYMsg(arg1, @selector(substringWithRange:), r16);
    goto label_0x36d04c;
    r18 = DYMsg(v8[0], @selector(rangeAtIndex:), 2);
    r19 = DYMsg(arg1, @selector(substringWithRange:), r18);

label_0x36d034: ;

label_0x36d048: ;

label_0x36d04c: ;
    goto label_0x36d07c;

label_0x36d054: ;
    r20 = DYMsg(v8[0], @selector(rangeAtIndex:), 3);
    r21 = DYMsg(arg1, @selector(substringWithRange:), r20);

label_0x36d07c: ;
    r22 = hook_or_fn_0x36ce94();
    r23 = DYMsg(v8[0], @selector(range));
    if ((0 + 1) < r5) goto label_0x36cf68;
    goto label_0x36d0f4;
    r24 = DYMsg(v8[0], @selector(rangeAtIndex:), 4);
    r25 = DYMsg(arg1, @selector(substringWithRange:), r24);
    goto label_0x36d034;
    r26 = DYMsg(v8[0], @selector(rangeAtIndex:), 5);
    r27 = DYMsg(arg1, @selector(substringWithRange:), r26);
    goto label_0x36d048;
    r28 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r28) goto label_0x36cf64;
    goto label_0x36d24c;

label_0x36d10c: ;
    if (!v6) goto label_0x36d1f4;
    r29 = DYMsg(((w8 != 0) ? DYVal(v9 ) : DYVal(v8)), @selector(fontDescriptor));
    r30 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGAffineTransform:), (v29 - 0xa0));
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa0), (v29 - 0x68), 1);
    r32 = DYMsg(r29, @selector(fontDescriptorByAddingAttributes:), r31);
    r33 = DYMsg(((w8 != 0) ? DYVal(v9 ) : DYVal(v8)), @selector(pointSize));
    r34 = DYMsg(objc_getClass("UIFont"), @selector(fontWithDescriptor:size:), r32, (v29 - 0x68));
    r35 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r36 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), ((r34 == 0) ? ((w8 != 0) ? DYVal(v9 ) : DYVal(v8)) : r34), DYVal(NSFontAttributeName));
    if (!(v29[0x11] & 1)) goto label_0x36d290;
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), ((r34 == 0) ? ((w8 != 0) ? DYVal(v9 ) : DYVal(v8)) : r34), DYVal(NSFontAttributeName), 1, v5);
    goto label_0x36d298;

label_0x36d248: ;
    r38 = DYMsg(arg1, @selector(length));
    if (0 >= r38) goto label_0x36d3dc;
    r39 = DYMsg(arg1, @selector(substringFromIndex:), 0);
    r40 = hook_or_fn_0x36ce94(r39, r39, 0);
    goto label_0x36d3d8;

label_0x36d290: ;
    r41 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), v4, DYVal(NSForegroundColorAttributeName));
    if (!v6) goto label_0x36d2c4;
    r42 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), @(0.24), DYVal(NSObliquenessAttributeName));

label_0x36d2c4: ;
    if (w8) goto label_0x36d2e0;
    if (v29[0x10]) goto label_0x36d320;

label_0x36d2d8: ;
    if (v29[0x11]) goto label_0x36d360;
    goto label_0x36d3b4;

label_0x36d2e0: ;
    r43 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), @(9007199261271543), DYVal(NSStrikethroughStyleAttributeName));
    r44 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), v4, DYVal(NSStrikethroughColorAttributeName));
    r45 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), @(0.0), DYVal(NSBaselineOffsetAttributeName));
    if (!v29[0x10]) goto label_0x36d2d8;

label_0x36d320: ;
    r46 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), @(9007199261271543), DYVal(NSUnderlineStyleAttributeName));
    r47 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), v4, DYVal(NSUnderlineColorAttributeName));
    r48 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), @(0.0), DYVal(NSBaselineOffsetAttributeName));
    if (!v29[0x11]) goto label_0x36d3b4;

label_0x36d360: ;
    if (v29[0x18]) goto label_0x36d398;
    r49 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x36d398: ;
    r50 = DYMsg(r35, @selector(setObject:forKeyedSubscript:), r49, DYVal(NSBackgroundColorAttributeName));
    if (v29[0x18]) goto label_0x36d3b4;
    r51 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), arg1, r35);
    r52 = DYMsg(arg0, @selector(appendAttributedString:), r51);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x36d420;
    return arg0;

label_0x36d408: ;
    r53 = DYCallSDK(dispatch_once, 0x88eec0, __global_block_0x36d424);
    goto label_0x36cef8;

label_0x36d420: ;

label_0x36cf2c: ;
label_0x36cf68: ;
label_0x36cfac: ;
label_0x36d014: ;
label_0x36d084: ;
label_0x36d098: ;
label_0x36d0bc: ;
label_0x36d0f4: ;
label_0x36d1f4: ;
label_0x36d24c: ;
label_0x36d298: ;
label_0x36d3b4: ;
label_0x36d3d8: ;
label_0x36d3dc: ;
label_0x36d3e0: ;
    return (DYVal)DYVal();
}

// [0x36d424..0x36d468] // GlobalBlock struct @ 0x7486b0 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x36d424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"(\\*\\*(.+?)\\*\\*|~~(.+?)~~|==(.+?)==|__(.+?)__|\\*([^\\*]+?)\\*)", 8, 0);
    g_data_0x88eeb8 = r1;
    return g_data_0x88eeb8;
}

// [0x36d468..0x36d498]
DYVal hook_or_fn_0x36d468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(player));
    r2 = DYMsg(r1, @selector(play));
    return r1;
}

// [0x36d498..0x36d538]
DYVal hook_or_fn_0x36d498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x36d52c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(pullRefresh));
    r2 = DYMsg(r1, @selector(isRefreshing));
    if (!r2) goto label_0x36d508;
    r3 = DYMsg(*(arg0 + 0x20), @selector(pullRefresh));
    r4 = DYMsg(r3, @selector(endRefreshing));

label_0x36d508: ;
    if (!arg1) goto label_0x36d520;
    r5 = DYMsg(*(arg0 + 0x20), @selector(renderWithMeta:), arg1);
    goto label_0x36d52c;

label_0x36d520: ;
    r6 = hook_or_fn_0x364ce0(@"无法连接服务器，已展示本地缓存");

label_0x36d52c: ;
    return arg1;
}

// [0x36d538..0x36d5a8]
DYVal hook_or_fn_0x36d538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x364390(0x5d397f, 19, 55, arg3);
    r2 = hook_or_fn_0x364560(r1, 0, &local_0x8, arg3);
    return arg0;
}

// [0x36d5a8..0x36d8dc] // Keys: DYInsInternal_LastMetaJSON | Refs: NSArray, NSDictionary, NSError, NSJSONSerialization
DYVal hook_or_fn_0x36d5a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v3, v8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(@[@"update", @"announcement", @"changelogs", @"changelog_bgm_url", @"changelog_bgm_autoplay"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r2) goto label_0x36d7cc;

label_0x36d620: ;
    if ((*@selector(boolValue)) == @selector(iconOnlyMode)) goto label_0x36d648;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"update", @"announcement", @"changelogs", @"changelog_bgm_url", @"changelog_bgm_autoplay"]);

label_0x36d648: ;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), v8[0]);
    r5 = DYMsg(v8[0], @selector(isEqualToString:), @"update");
    if ((r5 & 1)) goto label_0x36d680;
    r6 = DYMsg(v8[0], @selector(isEqualToString:), @"announcement");
    if (!r6) goto label_0x36d744;

label_0x36d680: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r4, r7);
    if (!(r8 & 1)) goto label_0x36d7a8;
    r9 = DYMsg(r4, @selector(mutableCopy));
    r10 = DYMsg(@[@"enabled", @"version", @"every_launch"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r10) goto label_0x36d718;

label_0x36d6b4: ;
    if (@selector(instances) == (*DYVal(v8))) goto label_0x36d6cc;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"enabled", @"version", @"every_launch"]);

label_0x36d6cc: ;
    r12 = DYMsg(r9, @selector(objectForKeyedSubscript:), v8[0]);
    r13 = DYCallSDK(objc_opt_respondsToSelector, r12, @selector(integerValue), v8[0]);
    if ((r13 & 1)) goto label_0x36d700;
    r14 = DYMsg(r9, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r10) goto label_0x36d6c0;
    r15 = DYMsg(@[@"enabled", @"version", @"every_launch"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r15) goto label_0x36d6b4;

label_0x36d718: ;
    r16 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), r9, v3);
    goto label_0x36d7a8;

label_0x36d744: ;
    r17 = DYMsg(r15, @selector(isEqualToString:), @"changelogs");
    if (!r17) goto label_0x36d760;
    r18 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, @selector(integerValue), r18, @"changelogs");
    if ((r19 & 1)) goto label_0x36d7a0;

label_0x36d760: ;
    r20 = DYMsg(r15, @selector(isEqualToString:), @"changelog_bgm_url");
    if (!r20) goto label_0x36d780;
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, @selector(integerValue), r21, @"changelog_bgm_url");
    if ((r22 & 1)) goto label_0x36d7a0;

label_0x36d780: ;
    r23 = DYMsg(r15, @selector(isEqualToString:), @"changelog_bgm_autoplay");
    if (!r23) goto label_0x36d7a8;
    r24 = DYCallSDK(objc_opt_respondsToSelector, @selector(integerValue), @selector(boolValue), @"changelog_bgm_autoplay");
    if (!(r24 & 1)) goto label_0x36d7a8;

label_0x36d7a0: ;
    r25 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), @selector(integerValue), r15);
    if ((0 + 1) < (0 + 1)) goto label_0x36d634;
    r26 = DYMsg(@[@"update", @"announcement", @"changelogs", @"changelog_bgm_url", @"changelog_bgm_autoplay"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r26) goto label_0x36d620;

label_0x36d7cc: ;
    r27 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"ok");
    r28 = DYMsg(r27, @selector(isEqual:), kCFBooleanFalse);
    if (!(r28 & 1)) goto label_0x36d800;
    goto label_0x36d880;
    r29 = DYMsg(r1, @selector(count));
    if (!r29) goto label_0x36d880;
    r30 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r1, 0, 0);
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x36d868;
    r32 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r33 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r30, 4);
    r34 = DYMsg(r32, @selector(setObject:forKey:), r33, @"DYInsInternal_LastMetaJSON");

label_0x36d868: ;
    return (arg0[0x20][0x10])(arg0[0x20], r1, 0);
    goto label_0x36d8b4;

label_0x36d880: ;
    if (arg2) goto label_0x36d8a8;
    r35 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DYinsMetadata", -1, 0);
    return (arg0[0x20][0x10])(arg0[0x20], 0, r35, -1);
    if (arg2) goto label_0x36d8b8;
    if (stack_chk_guard != arg0[0x20][0x10]) goto label_0x36d8d8;
    return r12;

label_0x36d8d8: ;

label_0x36d634: ;
label_0x36d6c0: ;
label_0x36d700: ;
label_0x36d7a8: ;
label_0x36d800: ;
label_0x36d8a8: ;
label_0x36d8b4: ;
label_0x36d8b8: ;
    return (DYVal)DYVal();
}

// [0x36d8dc..0x36d978]
DYVal hook_or_fn_0x36d8dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_get_global_queue, 25, 0, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, r1, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x36d978..0x36d994]
DYVal hook_or_fn_0x36d978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x36d994..0x36d998]
DYVal hook_or_fn_0x36d994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x36d998..0x36dad0] // Refs: NSURLRequest
DYVal hook_or_fn_0x36d998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x10;
    DYVal v0, v4;
    r1 = DYMsg(objc_getClass("NSURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), arg0[0x20], 1, v4);
    r2 = hook_or_fn_0x36c3f0(r1, arg1, arg0[0x20], 1);
    r3 = DYMsg(r2, @selector(downloadTaskWithRequest:completionHandler:), r1, &local_0x10);
    r4 = DYMsg(arg0[0x48], @selector(setBgmDownloadTask:), r3);
    r5 = DYMsg(r3, @selector(resume));
    return r1;
    goto label_0x36dac0;

label_0x36dac0: ;
    r6 = __Unwind_Resume(v0);
    return (DYVal)DYVal();
}

// [0x36dad0..0x36db10]
DYVal hook_or_fn_0x36dad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x58), arg1[0x58], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x60), (arg1 + 0x60), 8, arg3);
}

// [0x36db10..0x36db50]
DYVal hook_or_fn_0x36db10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x58], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x36db50..0x36dd1c] // Refs: NSFileHandle, NSFileManager, NSHTTPURLResponse, NSString
DYVal hook_or_fn_0x36db50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x20;
    DYVal w8;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x36db90;
    r3 = DYMsg(arg2, @selector(statusCode));
    goto label_0x36db94;

label_0x36db90: ;

label_0x36db94: ;
    if (!arg1) goto label_0x36dc94;
    if (arg3) goto label_0x36dc94;
    if (!w8) goto label_0x36dc94;
    r4 = DYMsg(arg1, @selector(path));
    r5 = DYMsg(objc_getClass("NSFileHandle"), @selector(fileHandleForReadingAtPath:), r4);
    r6 = DYMsg(r5, @selector(readDataOfLength:), 16);
    r7 = DYMsg(r5, @selector(closeFile));
    r8 = hook_or_fn_0x36dd84(r6, arg0[0x20], 16);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r10 = DYMsg(r4, @selector(stringByAppendingPathComponent:), r9);
    r11 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r12 = DYMsg(r11, @selector(removeItemAtPath:error:), r10, 0);
    r13 = DYMsg(arg1, @selector(path));
    r14 = DYMsg(r11, @selector(moveItemAtPath:toPath:error:), r13, r10, 0);
    if (!r14) goto label_0x36dc80;
    r15 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x20, r13, r10);
    return arg1;

label_0x36dc80: ;
label_0x36dc94: ;
    return (DYVal)DYVal();
}

// [0x36dd1c..0x36dd50]
DYVal hook_or_fn_0x36dd1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), 8, arg3);
}

// [0x36dd50..0x36dd84]
DYVal hook_or_fn_0x36dd50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x48], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x36dd84..0x36df34]
DYVal hook_or_fn_0x36dd84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, w8;
    r1 = DYMsg(arg0, @selector(length));
    if (r1 < 12) goto label_0x36def0;
    r2 = DYMsg(arg0, @selector(bytes));
    if ((*DYVal(r2)) == 0x4f) goto label_0x36de5c;
    if ((*DYVal(r2)) == 0x52) goto label_0x36ddfc;
    if ((*DYVal(r2)) != 0x66) goto label_0x36de8c;
    if (r2[0x1] != 0x4c) goto label_0x36de8c;
    if (r2[0x2] != 0x61) goto label_0x36de8c;
    if (r2[0x3] != 0x43) goto label_0x36de8c;
    goto label_0x36df08;

label_0x36ddfc: ;
    if (v0[0x1] != 0x49) goto label_0x36de8c;
    if (v0[0x2] != 0x46) goto label_0x36de8c;
    if (v0[0x3] != 0x46) goto label_0x36de8c;
    if (v0[0x8] != 0x57) goto label_0x36de8c;
    if (v0[0x9] != 0x41) goto label_0x36de8c;
    if (v0[0xa] != 0x56) goto label_0x36de8c;
    if (v0[0xb] != 0x45) goto label_0x36de8c;
    goto label_0x36df08;

label_0x36de5c: ;
    if (v0[0x1] != 0x67) goto label_0x36de8c;
    if (v0[0x2] != 0x67) goto label_0x36de8c;
    if (v0[0x3] != 0x53) goto label_0x36de8c;
    goto label_0x36df08;

label_0x36de8c: ;
    if (v0[0x4] != 0x66) goto label_0x36dec8;
    if (v0[0x5] != 0x74) goto label_0x36dec8;
    if (v0[0x6] != 0x79) goto label_0x36dec8;
    if (v0[0x7] != 0x70) goto label_0x36dec8;
    goto label_0x36df08;

label_0x36dec8: ;
    if (w8 == 0xff) goto label_0x36df1c;
    if (w8 != 0x49) goto label_0x36def0;
    if (v0[0x1] != 0x44) goto label_0x36def0;
    if (v0[0x2] == 51) goto label_0x36df28;
    r3 = DYMsg(arg1, @selector(length));
    return ((r3 == 0) ? DYVal(@"mp3" ) : DYVal(arg1));

label_0x36df1c: ;
    if (v0[0x1] <= 0xdf) goto label_0x36def0;

label_0x36df28: ;
    goto label_0x36df08;

label_0x36def0: ;
label_0x36df08: ;
    return (DYVal)DYVal();
}

// [0x36df34..0x36e028]
DYVal hook_or_fn_0x36df34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal v30;
    if (!*(arg0 + 0x40)) goto label_0x36e01c;
    r1 = DYMsg(*(arg0 + 0x40), @selector(currentBgmURL));
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    if (!r2) goto label_0x36e01c;
    r3 = DYMsg(*(arg0 + 0x40), @selector(setBgmDownloadTask:), 0);
    r4 = DYMsg(arg0[0x28], @selector(length));
    if (!r4) goto label_0x36df8c;
    return (r4[0x10])(r4, v30, 0, arg3);
    goto label_0x36e01c;

label_0x36df8c: ;
    if (arg0[0x48] < 1) goto label_0x36e010;
    r5 = DYMsg(*(arg0 + 0x40), @selector(pageVisible));
    if (!r5) goto label_0x36e010;
    r6 = DYCallSDK(dispatch_time, 0, ((arg0[0x48] == 2) ? DYVal(0x47868c00 ) : DYVal(0x9af8da00)));
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x0);
    goto label_0x36e01c;
    r8 = DYMsg(*(arg0 + 0x40), @selector(setBgmPlaying:), 0);
    r9 = DYMsg(*(arg0 + 0x40), @selector(updateBgmButtonUI));
    return *(arg0 + 0x40);

label_0x36e010: ;
label_0x36e01c: ;
    return (DYVal)DYVal();
}

// [0x36e028..0x36e050]
DYVal hook_or_fn_0x36e028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 8, arg3);
}

// [0x36e050..0x36e0ac]
DYVal hook_or_fn_0x36e050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x30)) goto label_0x36e0a0;
    r1 = DYMsg(*(arg0 + 0x30), @selector(pageVisible));
    if (!r1) goto label_0x36e0a0;
    r2 = DYMsg(*(arg0 + 0x30), @selector(currentBgmURL));
    r3 = DYMsg(r2, @selector(isEqualToString:), arg0[0x20]);
    if (!r3) goto label_0x36e0a0;
    return (arg0[0x28][0x8][0x28][0x10])(arg0[0x28][0x8][0x28], (arg0[0x38] - 1), arg0[0x20], arg3);

label_0x36e0a0: ;
    return *(arg0 + 0x30);
}

// [0x36e0ac..0x36e3a8] // Refs: AVAudioPlayer, AVAudioSession, NSFileHandle, NSFileManager
DYVal hook_or_fn_0x36e0ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x20, local_0x60, local_0x68;
    DYVal v29, w1;
    r1 = DYMsg(objc_getClass("NSFileHandle"), @selector(fileHandleForReadingAtPath:), arg0[0x20]);
    r2 = DYMsg(r1, @selector(readDataOfLength:), 16);
    r3 = DYMsg(r1, @selector(closeFile));
    r4 = DYMsg(arg0[0x20], @selector(pathExtension));
    r5 = hook_or_fn_0x36dd84(r2, r4, 16, arg3);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x36e1d0;
    r7 = DYMsg(arg0[0x20], @selector(pathExtension));
    r8 = DYMsg(r7, @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(isEqualToString:), r5);
    if ((r9 & 1)) goto label_0x36e1d0;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r11 = DYMsg(r7, @selector(stringByAppendingPathComponent:), r10);
    r12 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r13 = DYMsg(r12, @selector(removeItemAtPath:error:), r11, 0);
    r14 = DYMsg(r12, @selector(moveItemAtPath:toPath:error:), arg0[0x20], r11, 0);
    if (!r14) goto label_0x36e1c8;

label_0x36e1d0: ;
    r15 = DYMsg(objc_getClass("AVAudioSession"), @selector(sharedInstance));
    r16 = DYMsg(r15, @selector(setCategory:withOptions:error:), DYVal(AVAudioSessionCategoryPlayback), 1, (v29 - 0x70));
    if (!r9) goto label_0x36e220;
    r17 = DYMsg(r15, @selector(setCategory:error:), DYVal(AVAudioSessionCategoryPlayback), 0);
    r18 = DYMsg(r15, @selector(setActive:error:), 1, 0);
    r19 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r11);
    r20 = DYMsg(DYMsg(objc_getClass("AVAudioPlayer"), @selector(alloc)), @selector(initWithContentsOfURL:error:), r19, &local_0x60);
    if (!r20) goto label_0x36e348;
    if (0) goto label_0x36e348;
    r21 = DYMsg(r20, @selector(setNumberOfLoops:), -1);
    r22 = DYMsg(r20, @selector(setVolume:), -1);
    r23 = DYMsg(r20, @selector(prepareToPlay));
    r24 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x20, -1, &local_0x60);
    goto label_0x36e350;

label_0x36e348: ;
    return (DYVal(&local_0x68[0x10]))(&local_0x68);
    return r11;
    goto label_0x36e388;
    if (w1 != 1) goto label_0x36e3a4;
    r25 = DYCallSDK(objc_begin_catch, r11);
    r26 = DYCallSDK(objc_end_catch, r25);
    goto label_0x36e230;
    r27 = __Unwind_Resume(r26);

label_0x36e1c8: ;
label_0x36e220: ;
label_0x36e230: ;
label_0x36e350: ;
label_0x36e388: ;
label_0x36e3a4: ;
    return (DYVal)DYVal();
}

// [0x36e3a8..0x36e4f8] // Refs: AVPlayer, AVPlayerItem, NSNotificationCenter, NSOperationQueue
DYVal hook_or_fn_0x36e3a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x40, local_0x8;
    DYVal v29;
    r1 = DYMsg(objc_getClass("AVPlayerItem"), @selector(playerItemWithURL:), arg0[0x20]);
    r2 = DYMsg(objc_getClass("AVPlayer"), @selector(playerWithPlayerItem:), r1);
    r3 = DYMsg(r2, @selector(setVolume:), r1);
    *(v29 - 0x58) = /* weak */ r2;
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r6 = DYMsg(r4, @selector(addObserverForName:object:queue:usingBlock:), DYVal(AVPlayerItemDidPlayToEndTimeNotification), r1, r5, &local_0x40);
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, DYVal(AVPlayerItemDidPlayToEndTimeNotification), r1);
    return r1;
    goto label_0x36e4f0;
    r8 = __Unwind_Resume((&local_0x40 + 0x20), &local_0x8, DYVal(AVPlayerItemDidPlayToEndTimeNotification), r1);

label_0x36e4f0: ;
    return (DYVal)DYVal();
}

// [0x36e4f8..0x36e5d4] // Refs: AVAudioSession
DYVal hook_or_fn_0x36e4f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal w1;
    if (!*(arg0 + 0x38)) goto label_0x36e594;
    r1 = DYMsg(*(arg0 + 0x38), @selector(pageVisible));
    if (!r1) goto label_0x36e594;
    r2 = DYMsg(*(arg0 + 0x38), @selector(currentBgmURL));
    r3 = DYMsg(r2, @selector(isEqualToString:), arg0[0x20]);
    if (!(r3 & 1)) goto label_0x36e594;
    r4 = DYMsg(arg0[0x28], @selector(play));
    if ((r4 & 1)) goto label_0x36e57c;
    r5 = DYMsg(objc_getClass("AVAudioSession"), @selector(sharedInstance));
    r6 = DYMsg(r5, @selector(setCategory:error:), DYVal(AVAudioSessionCategoryPlayback), 0);
    r7 = DYMsg(r5, @selector(setActive:error:), 1, 0);

label_0x36e570: ;
    r8 = DYMsg(arg0[0x28], @selector(play));
    if (!r8) goto label_0x36e5a8;
    r9 = DYMsg(*(arg0 + 0x38), @selector(setBgmAudioPlayer:), arg0[0x28]);
    r10 = DYMsg(*(arg0 + 0x38), @selector(setBgmPlaying:), 1);
    r11 = DYMsg(*(arg0 + 0x38), @selector(updateBgmButtonUI));
    goto label_0x36e59c;

label_0x36e594: ;
    r12 = DYMsg(arg0[0x28], @selector(stop));

label_0x36e59c: ;
    return *(arg0 + 0x38);

label_0x36e5a8: ;
    r13 = DYMsg(arg0[0x28], @selector(stop));
    return (arg0[0x30][0x10])(arg0[0x30]);
    goto label_0x36e59c;
    if (w1 != 1) goto label_0x36e5d0;
    r14 = DYCallSDK(objc_begin_catch, arg0[0x30]);
    r15 = DYCallSDK(objc_end_catch, r14);
    goto label_0x36e570;

label_0x36e5d0: ;
    r16 = __Unwind_Resume();

label_0x36e57c: ;
    return (DYVal)DYVal();
}

// [0x36e5d4..0x36e610]
DYVal hook_or_fn_0x36e5d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    if (!*(arg0 + 0x20)) goto label_0x36e604;
    r1 = DYMsg(*(arg0 + 0x20), @selector(seekToTime:), &local_0x0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(play));
    return *(arg0 + 0x20);

label_0x36e604: ;
    return (DYVal)DYVal();
}

// [0x36e610..0x36e684]
DYVal hook_or_fn_0x36e610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x30)) goto label_0x36e670;
    r1 = DYMsg(*(arg0 + 0x30), @selector(pageVisible));
    if (!r1) goto label_0x36e670;
    r2 = DYMsg(*(arg0 + 0x30), @selector(currentBgmURL));
    r3 = DYMsg(r2, @selector(isEqualToString:), arg0[0x20]);
    if (!(r3 & 1)) goto label_0x36e670;
    r4 = DYMsg(*(arg0 + 0x30), @selector(setBgmFallbackPlayer:), arg0[0x28]);
    r5 = DYMsg(arg0[0x28], @selector(play));
    r6 = DYMsg(*(arg0 + 0x30), @selector(setBgmPlaying:), 1);
    r7 = DYMsg(*(arg0 + 0x30), @selector(updateBgmButtonUI));
    goto label_0x36e678;

label_0x36e670: ;
    r8 = DYMsg(arg0[0x28], @selector(pause));

label_0x36e678: ;
    return *(arg0 + 0x30);
}

// [0x36e684..0x36e734] // GlobalBlock struct @ 0x748670 | Refs: NSFileManager
DYVal __global_block_invoke_0x36e684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    if (!r2) goto label_0x36e6c8;
    goto label_0x36e6d8;

label_0x36e6c8: ;
    r3 = DYCallSDK(NSTemporaryDirectory);
    r4 = DYMsg(r3, @selector(stringByAppendingPathComponent:), @"dyins_bgm_cache");
    g_data_0x88ee98 = r4;
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(r5, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), g_data_0x88ee98, 1, 0, 0);
    return r3;

label_0x36e6d8: ;
    return (DYVal)DYVal();
}

// [0x36e734..0x36e768]
DYVal hook_or_fn_0x36e734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(renderFromCachedMeta));
    r2 = DYMsg(*(arg0 + 0x20), @selector(fetchLatest));
    return *(arg0 + 0x20);
}

// [0x36fc24..0x36fc28] // GlobalBlock struct @ 0x7485d0
DYVal __global_block_invoke_0x36fc24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x36fc28(arg0, arg1, arg2, arg3);
}

// [0x36fc28..0x36fd84] // Keys: DYInsInternal_LastReportedVer, DYInsInternal_PublicMetaAttempt_v1 | Refs: NSDate, NSNumber, NSString, NSUserDefaults
DYVal hook_or_fn_0x36fc28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v0, v8, w0;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(applicationState));
    if (r2) goto label_0x36fd7c;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r4, @selector(timeIntervalSince1970));
    r6 = DYMsg(r3, @selector(doubleForKey:), @"DYInsInternal_PublicMetaAttempt_v1");
    r7 = DYMsg(r3, @selector(stringForKey:), @"DYInsInternal_LastReportedVer");
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"DYInsInternal_LastReportedVer", arg3);
    if (!(r9 & 1)) goto label_0x36fcd0;
    r10 = DYMsg(r7, @selector(isEqualToString:), @"1.1.8");
    goto label_0x36fcd4;

label_0x36fcd0: ;

label_0x36fcd4: ;
    if (g_data_0x88bbe8 != 1) goto label_0x36fd0c;
    if (!w0) goto label_0x36fd0c;
    if (d9 > 0.0) goto label_0x36fd0c;
    if ((d8 - d9) > 1800) goto label_0x36fd74;

label_0x36fd0c: ;
    *(v8 + 0xbe8) = 1;
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r12 = DYMsg(r3, @selector(setObject:forKey:), r11, @"DYInsInternal_PublicMetaAttempt_v1");
    r13 = hook_or_fn_0x36d538(&local_0x8, r11, @"DYInsInternal_PublicMetaAttempt_v1");

label_0x36fd7c: ;
    return v0;

label_0x36fd74: ;
    return (DYVal)DYVal();
}

// [0x36fd84..0x37006c] // Keys: DYInsInternal_LastAnnVer, DYInsInternal_LastReportedVer | Refs: DAITheme, NSDictionary, NSString, NSUserDefaults
DYVal hook_or_fn_0x36fd84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x18;
    DYVal v9;
    if (!arg1) goto label_0x37005c;
    r1 = DYMsg(arg0[0x20], @selector(setObject:forKey:), @"1.1.8", @"DYInsInternal_LastReportedVer");
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (r3) goto label_0x37005c;
    r4 = hook_or_fn_0x4b5278(r2, arg1, @"1.1.8", @"DYInsInternal_LastReportedVer");
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"update");
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"announcement");
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7, @"announcement", @"DYInsInternal_LastReportedVer");
    if (!(r8 & 1)) goto label_0x36fe68;
    r9 = hook_or_fn_0x37006c(0, 0, @"announcement", @"DYInsInternal_LastReportedVer");
    if (!r9) goto label_0x36fe68;
    r10 = DYCallSDK(dispatch_time, 0, 0x23c34600, @"announcement", @"DYInsInternal_LastReportedVer");
    r11 = DYCallSDK(dispatch_after, r10, dispatch_main_q, &local_0x18, @"DYInsInternal_LastReportedVer");
    goto label_0x370050;
    r12 = DYMsg(r10[0xc18], @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r6, r12, &local_0x18, @"DYInsInternal_LastReportedVer");
    if (!(r13 & 1)) goto label_0x370054;
    r14 = DYMsg(r10[0xc18], @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r6, r14, &local_0x18, @"DYInsInternal_LastReportedVer");
    if (!(r15 & 1)) goto label_0x37004c;
    r16 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"enabled");
    r17 = DYMsg(r16, @selector(boolValue));
    r18 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"title");
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, @"title", @"DYInsInternal_LastReportedVer");
    if (!(r20 & 1)) goto label_0x36fee4;
    r21 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"title");
    goto label_0x36feec;

label_0x36fee4: ;
    r22 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"content");
    r23 = DYMsg(objc_getClass("NSString"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"content");
    if (!(r24 & 1)) goto label_0x36ff38;
    r25 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"content");
    goto label_0x36ff40;

label_0x36ff38: ;
    if (!r17) goto label_0x370044;
    r26 = DYMsg(@"", @selector(length));
    if (r26) goto label_0x36ff58;
    r27 = DYMsg(@"", @selector(length));
    if (!r27) goto label_0x370044;

label_0x36ff58: ;
    r28 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"version");
    r29 = DYMsg(r28, @selector(integerValue));
    r30 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"every_launch");
    r31 = DYMsg(r30, @selector(boolValue));
    r32 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r33 = DYMsg(r32, @selector(integerForKey:), @"DYInsInternal_LastAnnVer");
    if ((r31 & 1)) goto label_0x36ffc8;
    if (r29 <= r33) goto label_0x370044;
    r34 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r35 = DYMsg(r34, @selector(setInteger:forKey:), r29, @"DYInsInternal_LastAnnVer");
    r36 = hook_or_fn_0x37028c(r34, r29, @"DYInsInternal_LastAnnVer");
    if (!r36) goto label_0x370040;
    r37 = DYMsg(@"", @selector(length));
    r38 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), r36, @"megaphone", ((r37 == 0) ? DYVal(@"DYins 公告" ) : DYVal(@"")), @"", @"知道了", 0, @"DYins 公告", v9);

label_0x37004c: ;

label_0x370050: ;
    return arg1;

label_0x36fe68: ;
label_0x36feec: ;
label_0x36ff40: ;
label_0x36ffc8: ;
label_0x370040: ;
label_0x370044: ;
label_0x370054: ;
label_0x37005c: ;
    return (DYVal)DYVal();
}

// [0x37006c..0x37027c] // Keys: DYInsInternal_LastMetaJSON | Refs: NSDictionary, NSJSONSerialization, NSString, NSUserDefaults
DYVal hook_or_fn_0x37006c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v30;
    r1 = hook_or_fn_0x36496c(arg0, arg1, v30, arg3);
    if (!(r1 & 1)) goto label_0x370094;
    goto label_0x370270;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(stringForKey:), @"DYInsInternal_LastMetaJSON");
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x370148;
    r5 = DYMsg(r3, @selector(dataUsingEncoding:), 4);
    r6 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r5, 0, 0);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, r5, 0);
    if (!(r8 & 1)) goto label_0x370150;
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"update");
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"update", 0);
    if (!(r11 & 1)) goto label_0x370158;
    r12 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"update");
    goto label_0x37015c;

label_0x370148: ;
    goto label_0x37026c;

label_0x370150: ;
    goto label_0x370268;

label_0x370158: ;
    r13 = DYMsg(0, @selector(objectForKeyedSubscript:), @"enabled");
    r14 = DYCallSDK(objc_opt_respondsToSelector, r13, @selector(boolValue), @"enabled");
    if (!(r14 & 1)) goto label_0x37025c;
    r15 = DYMsg(0, @selector(objectForKeyedSubscript:), @"enabled");
    r16 = DYMsg(r15, @selector(boolValue));
    if (!r16) goto label_0x3701e4;
    r17 = DYMsg(0, @selector(objectForKeyedSubscript:), @"latest_version");
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, @"latest_version");
    if (!(r19 & 1)) goto label_0x3701ec;
    r20 = DYMsg(0, @selector(objectForKeyedSubscript:), @"latest_version");
    goto label_0x3701f4;

label_0x3701e4: ;
    goto label_0x370264;

label_0x3701ec: ;
    r21 = DYMsg(@"", @selector(length));
    if (!r21) goto label_0x37025c;
    r22 = hook_or_fn_0x370940(@"");
    if (r22 != 1) goto label_0x37025c;
    if (!arg0) goto label_0x37021c;
    *arg0 = @"";

label_0x37021c: ;
    if (!0) goto label_0x370254;
    r23 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url");
    r24 = hook_or_fn_0x37081c(r23, @"", @"url");
    *0 = r24;

label_0x370254: ;
    goto label_0x370260;

label_0x37025c: ;

label_0x370270: ;
    return 0;

label_0x370094: ;
label_0x37015c: ;
label_0x3701f4: ;
label_0x370260: ;
label_0x370264: ;
label_0x370268: ;
label_0x37026c: ;
    return (DYVal)DYVal();
}

// [0x37027c..0x37028c]
DYVal hook_or_fn_0x37027c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3703d8(0, arg0[0x20], 0, arg3);
}

// [0x37028c..0x3703d8] // Refs: UINavigationController, UISplitViewController, UITabBarController
DYVal hook_or_fn_0x37028c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0, v30;
    r1 = hook_or_fn_0x364de4(v30, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(rootViewController));

label_0x3702d0: ;
    if (0 > 11) goto label_0x3703cc;
    if (!r2) goto label_0x3703cc;
    r3 = DYMsg(r2, @selector(presentedViewController));
    if (!r3) goto label_0x370310;
    r4 = DYMsg(r2, @selector(presentedViewController));
    r5 = DYMsg(r4, @selector(isBeingDismissed));
    if (!(r5 & 1)) goto label_0x370360;

label_0x370310: ;
    r6 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r2, r6);
    if (!(r7 & 1)) goto label_0x370334;
    r8 = DYMsg(r2, @selector(topViewController));
    goto label_0x370354;

label_0x370334: ;
    r9 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r2, r9);
    if (!(r10 & 1)) goto label_0x370378;
    r11 = DYMsg(r2, @selector(selectedViewController));

label_0x370354: ;
    if (!v0) goto label_0x3703c8;
    goto label_0x3703b0;

label_0x370360: ;
    r12 = DYMsg(r2, @selector(presentedViewController));
    goto label_0x3703b8;

label_0x370378: ;
    r13 = DYMsg(objc_getClass("UISplitViewController"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r2, r13);
    if (!(r14 & 1)) goto label_0x3703cc;
    r15 = DYMsg(r2, @selector(viewControllers));
    r16 = DYMsg(r15, @selector(lastObject));
    if (!r16) goto label_0x3703c8;

label_0x3703b0: ;
    if (r16 == r2) goto label_0x3703c8;
    goto label_0x3702d0;

label_0x3703cc: ;
    return r16;

label_0x3703b8: ;
label_0x3703c8: ;
    return (DYVal)DYVal();
}

// [0x3703d8..0x37081c] // Keys: DYInsInternal_DismissedUpdateVer | Refs: DAIInsDialogAction, DAITheme, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x3703d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x20, local_0x58, local_0x80;
    DYVal v30, v8, v9;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x3705f0;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"enabled");
    r4 = DYMsg(r3, @selector(boolValue));
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"latest_version");
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"latest_version", v30);
    if (!(r7 & 1)) goto label_0x370464;
    r8 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"latest_version");
    goto label_0x370468;
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"log");
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"log", v30);
    if (!(r11 & 1)) goto label_0x3704ac;
    r12 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"log");
    goto label_0x3704b0;
    r13 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"url");
    r14 = hook_or_fn_0x37081c(r13, @"", @"url", v30);
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x370518;
    r16 = DYMsg(r14, @selector(lowercaseString));
    r17 = DYMsg(r16, @selector(hasPrefix:), @"https://");
    if ((r17 & 1)) goto label_0x370518;

label_0x370518: ;
    if (!r4) goto label_0x3705bc;
    r18 = DYMsg(@"", @selector(length));
    if (!r18) goto label_0x3705bc;
    r19 = hook_or_fn_0x370940(@"");
    if (r19 != 1) goto label_0x3705bc;
    if ((arg2 & 1)) goto label_0x370584;
    r20 = hook_or_fn_0x36496c(r19);
    if ((r20 & 1)) goto label_0x3705e4;
    r21 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r22 = DYMsg(r21, @selector(stringForKey:), @"DYInsInternal_DismissedUpdateVer");
    r23 = DYMsg(objc_getClass("NSString"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"DYInsInternal_DismissedUpdateVer");
    if (!(r24 & 1)) goto label_0x370580;
    r25 = DYMsg(r22, @selector(isEqualToString:), @"");
    if ((r25 & 1)) goto label_0x3705e0;

label_0x370584: ;
    if (!arg0) goto label_0x370600;
    r26 = DYMsg(arg0, @selector(viewIfLoaded));
    r27 = DYMsg(r26, @selector(window));
    if (!r27) goto label_0x370600;
    goto label_0x370614;

label_0x3705bc: ;
    if (!arg0) goto label_0x3705e4;
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前已是最新版本 v%@");
    r29 = hook_or_fn_0x364ce0(r28, @"当前已是最新版本 v%@");
    return arg0;

label_0x370600: ;
    r30 = hook_or_fn_0x37028c();
    if (!arg0) goto label_0x370618;

label_0x370618: ;
    if (!r30) goto label_0x3705e0;
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"发现新版本 v%@");
    r32 = DYMsg(@"", @selector(length));
    if (!r32) goto label_0x370650;
    goto label_0x37066c;
    r33 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前版本 v%@，可点击下方按钮通过直链立即下载最新版本。");
    r34 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r35 = DYMsg(@"", @selector(length));
    if (!r35) goto label_0x3706f4;
    r36 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"立即更新", 0, &local_0x80);
    r37 = DYMsg(r34, @selector(addObject:), r36);

label_0x3706f4: ;
    r38 = DYMsg(v8[0xf20], @selector(actionWithTitle:style:handler:), @"查看更新日志", 1, &local_0x58);
    r39 = DYMsg(r34, @selector(addObject:), r38);
    r40 = DYMsg(v8[0xf20], @selector(actionWithTitle:style:handler:), @"不再提示", 2, &local_0x20);
    r41 = DYMsg(r34, @selector(addObject:), r40);
    r42 = DYMsg(v8[0xf20], @selector(actionWithTitle:style:handler:), @"稍后", 3, 0);
    r43 = DYMsg(r34, @selector(addObject:), r42);
    r44 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r30, @"arrow.down.circle", v9, v8, r34);
    goto label_0x3705e0;

label_0x370464: ;
label_0x370468: ;
label_0x3704ac: ;
label_0x3704b0: ;
label_0x370580: ;
label_0x3705e0: ;
label_0x3705e4: ;
label_0x3705f0: ;
label_0x370614: ;
label_0x370650: ;
label_0x37066c: ;
    return (DYVal)DYVal();
}

// [0x37081c..0x370940] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x37081c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v2, v30;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x37086c;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    goto label_0x370870;
    r5 = DYMsg(@"", @selector(length));
    if (!r5) goto label_0x3708a4;
    r6 = DYMsg(@"", @selector(hasPrefix:), @"https://");
    if ((r6 & 1)) goto label_0x370898;
    r7 = DYMsg(@"", @selector(hasPrefix:), @"http://");
    if (!r7) goto label_0x3708a4;
    goto label_0x370928;
    r8 = DYMsg(@"", @selector(length));
    if (!r8) goto label_0x3708d0;
    r9 = DYMsg(@"", @selector(hasPrefix:), @"/");
    if (!r9) goto label_0x3708d0;
    r10 = hook_or_fn_0x364958(r9, r1, @"/", arg3);
    goto label_0x370918;
    r11 = DYMsg(arg1, @selector(length));
    r12 = hook_or_fn_0x364958(r11, r1, @"", arg3);
    if (!r11) goto label_0x37090c;
    r13 = DYMsg(r12, @selector(stringByAppendingFormat:), @"/download/DYins-v%@.dylib");
    goto label_0x370924;

label_0x37090c: ;

label_0x370918: ;
    r14 = DYMsg(v0, @selector(stringByAppendingString:), v2);
    return r14;

label_0x37086c: ;
label_0x370870: ;
label_0x370898: ;
label_0x3708a4: ;
label_0x3708d0: ;
label_0x370924: ;
label_0x370928: ;
    return (DYVal)DYVal();
}

// [0x370940..0x370a48]
DYVal hook_or_fn_0x370940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(((arg0 == 0) ? DYVal(@"0" ) : DYVal(arg0)), @selector(componentsSeparatedByString:), @".");
    r2 = DYMsg(@"1.1.8", @selector(componentsSeparatedByString:), @".");
    r3 = DYMsg(r1, @selector(count));
    r4 = DYMsg(r2, @selector(count));

label_0x3709b0: ;
    if (((r3 > r4) ? DYVal(r3 ) : DYVal(r4)) == 0) goto label_0x370a28;
    r5 = DYMsg(r1, @selector(count));
    if (0 >= r5) goto label_0x3709e0;
    r6 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(integerValue));
    goto label_0x3709e4;

label_0x3709e0: ;
    r8 = DYMsg(r2, @selector(count));
    if (0 >= r8) goto label_0x370a0c;
    r9 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(integerValue));
    goto label_0x370a10;

label_0x370a0c: ;

label_0x370a10: ;
    if (0 < 0) goto label_0x370a30;
    if (0 <= 0) goto label_0x3709b0;
    goto label_0x370a34;

label_0x370a28: ;
    goto label_0x370a34;

label_0x370a30: ;
    return -1;

label_0x3709e4: ;
label_0x370a34: ;
    return (DYVal)DYVal();
}

// [0x370a48..0x370a9c] // Refs: NSURL, UIApplication
DYVal hook_or_fn_0x370a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0[0x20]);
    if (!r1) goto label_0x370a90;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(openURL:options:completionHandler:), r1, NSDictionary0__struct, 0);

label_0x370a90: ;
    return r1;
}

// [0x370a9c..0x370aa4]
DYVal hook_or_fn_0x370a9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x370cb8(arg0[0x20], arg1, arg2, arg3);
}

// [0x370aa4..0x370c1c] // Refs: DAIInsDialogAction, DAITheme, NSArray, NSString
DYVal hook_or_fn_0x370aa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x37028c(arg0, v30, arg2, arg3);
    if (r1) goto label_0x370ad8;
    if (!arg0[0x20]) goto label_0x370c00;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"新版本 v%@ 可能有你需要的修复问题，旧版本不会维护。\n确定忽略此版本的更新提示吗？");
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"确定不再提示", 2, &local_0x30);
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"返回更新", 0, &local_0x8);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 2);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg0[0x20], @"exclamationmark.triangle", @"确定不再提示吗？", r2, r5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x370c18;
    return arg0[0x20];

label_0x370c18: ;

label_0x370ad8: ;
label_0x370c00: ;
    return (DYVal)DYVal();
}

// [0x370c1c..0x370ca8] // Keys: DYInsInternal_DismissedUpdateVer | Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x370c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), arg0[0x20], @"DYInsInternal_DismissedUpdateVer");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已忽略 v%@ 更新提示");
    r6 = hook_or_fn_0x364ce0(r5, arg1, @"已忽略 v%@ 更新提示", @"DYInsInternal_DismissedUpdateVer");
    return r5;
}

// [0x370ca8..0x370cb8]
DYVal hook_or_fn_0x370ca8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3703d8(0, arg0[0x20], 1, arg3);
}

// [0x370cb8..0x370d60] // Refs: DIUpdateLogViewController, UINavigationController
DYVal hook_or_fn_0x370cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x370cdc;
    goto label_0x370cf0;

label_0x370cdc: ;
    r1 = hook_or_fn_0x37028c();
    if (!r1) goto label_0x370d54;

label_0x370cf0: ;
    r2 = DYMsg(objc_getClass("DIUpdateLogViewController"), @selector(new));
    r3 = DYMsg(r1, @selector(navigationController));
    if (!r3) goto label_0x370d30;
    r4 = DYMsg(r1, @selector(navigationController));
    r5 = DYMsg(r4, @selector(pushViewController:animated:), r2, 1);
    goto label_0x370d48;
    r6 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r2);
    r7 = DYMsg(r6, @selector(setModalPresentationStyle:), 0);
    r8 = DYMsg(r1, @selector(presentViewController:animated:completion:), r6, 1, 0);

label_0x370d54: ;
    return arg0;

label_0x370d30: ;
label_0x370d48: ;
    return (DYVal)DYVal();
}

// [0x370d60..0x370d64] // GlobalBlock struct @ 0x7485b0
DYVal __global_block_invoke_0x370d60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x36fc28(arg0, arg1, arg2, arg3);
}

// [0x370d64..0x370d88] // GlobalBlock struct @ 0x748570 | Keys: DYInsGroupQQ
DYVal __global_block_invoke_0x370d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsGroupQQ", @"QQ群", @"点击加群", __global_block_0x370d88);
}

// [0x370d88..0x370dd8] // GlobalBlock struct @ 0x748590 | Refs: NSURL, UIApplication
DYVal __global_block_invoke_0x370d88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://qm.qq.com/q/Ekh9AREtgs");
    if (!r1) goto label_0x370dcc;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(openURL:options:completionHandler:), r1, NSDictionary0__struct, 0);

label_0x370dcc: ;
    return r1;
}

// [0x370dd8..0x370dfc] // GlobalBlock struct @ 0x748530 | Keys: DYInsGroupTGGather
DYVal __global_block_invoke_0x370dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsGroupTGGather", @"TG聚集地", @"Telegram", __global_block_0x370dfc);
}

// [0x370dfc..0x370e4c] // GlobalBlock struct @ 0x748550 | Refs: NSURL, UIApplication
DYVal __global_block_invoke_0x370dfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://t.me/beans1011");
    if (!r1) goto label_0x370e40;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(openURL:options:completionHandler:), r1, NSDictionary0__struct, 0);

label_0x370e40: ;
    return r1;
}

// [0x370e4c..0x370e70] // GlobalBlock struct @ 0x7484f0 | Keys: DYInsGroupTGChat
DYVal __global_block_invoke_0x370e4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsGroupTGChat", @"TG交流群", @"Telegram", __global_block_0x370e70);
}

// [0x370e70..0x370ec0] // GlobalBlock struct @ 0x748510 | Refs: NSURL, UIApplication
DYVal __global_block_invoke_0x370e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://t.me/beans0416");
    if (!r1) goto label_0x370eb4;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(openURL:options:completionHandler:), r1, NSDictionary0__struct, 0);

label_0x370eb4: ;
    return r1;
}

// [0x370ec0..0x370ee4] // GlobalBlock struct @ 0x7484b0 | Keys: DYInsDisclaimerEntry
DYVal __global_block_invoke_0x370ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDisclaimerEntry", @"免责声明", @"使用必读", __global_block_0x370ee4);
}

// [0x370ee4..0x370f8c] // GlobalBlock struct @ 0x7484d0 | Refs: DIDisclaimerViewController, UINavigationController
DYVal __global_block_invoke_0x370ee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg2) goto label_0x370f08;
    goto label_0x370f1c;

label_0x370f08: ;
    r1 = hook_or_fn_0x37028c();
    if (!r1) goto label_0x370f80;

label_0x370f1c: ;
    r2 = DYMsg(objc_getClass("DIDisclaimerViewController"), @selector(new));
    r3 = DYMsg(r1, @selector(navigationController));
    if (!r3) goto label_0x370f5c;
    r4 = DYMsg(r1, @selector(navigationController));
    r5 = DYMsg(r4, @selector(pushViewController:animated:), r2, 1);
    goto label_0x370f74;
    r6 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r2);
    r7 = DYMsg(r6, @selector(setModalPresentationStyle:), 0);
    r8 = DYMsg(r1, @selector(presentViewController:animated:completion:), r6, 1, 0);

label_0x370f80: ;
    return arg2;

label_0x370f5c: ;
label_0x370f74: ;
    return (DYVal)DYVal();
}

// [0x370f8c..0x370fb0] // GlobalBlock struct @ 0x748470 | Keys: DYInsCheckUpdate
DYVal __global_block_invoke_0x370f8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsCheckUpdate", @"更新日志", @"", __global_block_0x370fb0);
}

// [0x370fb0..0x370fb8] // GlobalBlock struct @ 0x748490
DYVal __global_block_invoke_0x370fb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x370cb8(arg2, arg1, arg2, arg3);
}

// [0x370fb8..0x371010] // GlobalBlock struct @ 0x748430 | Keys: DYInsMutePluginUpdate
DYVal __global_block_invoke_0x370fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsMutePluginUpdate", @"屏蔽插件更新", @"开启后不再弹出新版本提示，头像下方也不再显示更新条", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x371010, @"开启后不再弹出新版本提示，头像下方也不再显示更新条", arg3);
    return r1;
}

// [0x371010..0x37102c] // GlobalBlock struct @ 0x748450
DYVal __global_block_invoke_0x371010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x36d538(__global_block_0x37102c, arg1, arg2, arg3);
}

// [0x37102c..0x371030] // GlobalBlock struct @ 0x7481e0
DYVal __global_block_invoke_0x37102c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x371030..0x371054] // GlobalBlock struct @ 0x7483f0 | Keys: DYInsDonateEntry
DYVal __global_block_invoke_0x371030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDonateEntry", @"自愿赞助", @"微信 / 支付宝", __global_block_0x371054);
}

// [0x371054..0x3710c4] // GlobalBlock struct @ 0x748410 | Refs: DIDonateSheetViewController
DYVal __global_block_invoke_0x371054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg2) goto label_0x371078;
    goto label_0x37108c;

label_0x371078: ;
    r1 = hook_or_fn_0x37028c();
    if (!r1) goto label_0x3710b8;

label_0x37108c: ;
    r2 = DYMsg(objc_getClass("DIDonateSheetViewController"), @selector(new));
    r3 = DYMsg(r2, @selector(setModalPresentationStyle:), 5);
    r4 = DYMsg(r2, @selector(setModalTransitionStyle:), 2);
    r5 = DYMsg(r1, @selector(presentViewController:animated:completion:), r2, 0, 0);

label_0x3710b8: ;
    return arg2;
}

// [0x3710c4..0x3710e8] // GlobalBlock struct @ 0x7483b0 | Keys: DYInsBackupRestore
DYVal __global_block_invoke_0x3710c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsBackupRestore", @"配置备份与恢复", @"", __global_block_0x3710e8);
}

// [0x3710e8..0x37131c] // GlobalBlock struct @ 0x7483d0 | Refs: DAIInsDialogAction, DAITheme, NSArray
DYVal __global_block_invoke_0x3710e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28, local_0x50, local_0x78, local_0x80;
    DYVal stack_chk_guard;
    if (!arg2) goto label_0x371114;
    *&local_0x78 = /* weak */ arg2;
    goto label_0x371130;

label_0x371114: ;
    r1 = hook_or_fn_0x37028c();
    *&local_0x78 = /* weak */ r1;

label_0x371130: ;
    if (((*&local_0x78 == 0) & 1)) goto label_0x3712cc;
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"导出插件配置", 0, &local_0x50);
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"从本地文件恢复", 1, &local_0x28);
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"恢复全部设置", 2, &local_0x0);
    r5 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 4);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), *&local_0x78, @"tray.and.arrow.down", @"配置备份与恢复", @"导出或恢复你的 DYins 个性化配置（不影响双关注记录）", r6);
    if (stack_chk_guard != &local_0x50) goto label_0x3712e4;
    return arg2;

label_0x3712e4: ;
    goto label_0x371300;
    goto label_0x371304;

label_0x371304: ;
    goto label_0x371318;
    r8 = __Unwind_Resume(&local_0x78);

label_0x3712cc: ;
label_0x371300: ;
label_0x371318: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIDisclaimerViewController

@implementation DIDisclaimerViewController

// [0x36e768..0x36e76c]
- (NSInteger)preferredStatusBarStyle {
    return 3;
}

// [0x36e76c..0x36e9b4]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal v3, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDisclaimerViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), 1);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(setBackgroundColor:), r3);
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, 1));
    self->_scrollView = r8;
    r9 = DYMsg(self->_scrollView, @selector(setAutoresizingMask:), 18);
    r10 = DYMsg(self->_scrollView, @selector(setAlwaysBounceVertical:), 1);
    r11 = DYMsg(self->_scrollView, @selector(setContentInsetAdjustmentBehavior:), 2);
    r12 = DYMsg(self, @selector(view));
    r13 = DYMsg(r12, @selector(addSubview:), self->_scrollView);
    r14 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_contentBox = r14;
    r15 = DYMsg(self->_scrollView, @selector(addSubview:), self->_contentBox);
    r16 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_topBar = r16;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_contentBox, v3, v4, v5);
    r18 = DYMsg(self->_topBar, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(self, @selector(view));
    r20 = DYMsg(r19, @selector(addSubview:), self->_topBar);
    r21 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_backBtn = r21;
    r22 = DYMsg(self->_backBtn, @selector(setTitle:forState:), @"‹ 返回", 0);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r24 = DYMsg(self->_backBtn, @selector(setTitleColor:forState:), r23, 0);
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r23, 0);
    r26 = DYMsg(self->_backBtn, @selector(titleLabel));
    r27 = DYMsg(r26, @selector(setFont:), r25);
    r28 = DYMsg(self->_backBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleBack), 64);
    r29 = DYMsg(self->_topBar, @selector(addSubview:), self->_backBtn);
    r30 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_titleLbl = r30;
    r31 = DYMsg(self->_titleLbl, @selector(setText:), @"免责声明");
    r32 = DYMsg(self->_titleLbl, @selector(setTextAlignment:), 1);
    r33 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleBack));
    r34 = DYMsg(self->_titleLbl, @selector(setFont:), r33);
    r35 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r36 = DYMsg(self->_titleLbl, @selector(setTextColor:), r35);
    r37 = DYMsg(self->_topBar, @selector(addSubview:), self->_titleLbl);
    r38 = DYMsg(self, @selector(buildContent));
    return;
}

// [0x36e9b4..0x36ea34]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDisclaimerViewController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    if (!r2) goto label_0x36ea2c;
    r3 = DYMsg(self, @selector(navigationController));
    r4 = DYMsg(r3, @selector(isNavigationBarHidden));
    r5 = DYMsg(self, @selector(setPrevNavHidden:), r4);
    r6 = DYMsg(self, @selector(navigationController));
    r7 = DYMsg(r6, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);

label_0x36ea2c: ;
    return;
}

// [0x36ea34..0x36eaa0]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDisclaimerViewController")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(navigationController));
    if (!r2) goto label_0x36ea98;
    r3 = DYMsg(self, @selector(navigationController));
    r4 = DYMsg(self, @selector(prevNavHidden));
    r5 = DYMsg(r3, @selector(setNavigationBarHidden:animated:), r4, viewWillDisappear);

label_0x36ea98: ;
    return;
}

// [0x36eaa0..0x36ec90]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDisclaimerViewController")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(topBar));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r9 = DYMsg(self, @selector(backBtn));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(12, 0.0, 66, d3));
    r11 = DYMsg(self, @selector(titleLbl));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(84, 0.0, 66, d3));
    r13 = DYMsg(self, @selector(scrollView));
    r14 = DYMsg(r13, @selector(contentInset));
    if (0.0 != 0.0) goto label_0x36ebf8;
    if (d3 != 0.0) goto label_0x36ebf8;
    if ((d8 + 50) != 32) goto label_0x36ebfc;
    r15 = DYMsg(self, @selector(didAlignInitialTop));
    if ((r15 & 1)) goto label_0x36ec88;
    if (d8 <= 0.0) goto label_0x36ec88;
    r16 = DYMsg(self, @selector(scrollView));
    r17 = DYMsg(r16, @selector(setContentOffset:), v2);
    goto label_0x36ec80;
    r18 = DYMsg(self, @selector(scrollView));
    r19 = DYMsg(r18, @selector(setContentInset:), v2);
    r20 = DYMsg(self, @selector(scrollView));
    r21 = DYMsg(r20, @selector(setScrollIndicatorInsets:), v2);
    r22 = DYMsg(self, @selector(didAlignInitialTop));
    if ((r22 & 1)) goto label_0x36ec88;
    r23 = DYMsg(self, @selector(scrollView));
    r24 = DYMsg(r23, @selector(setContentOffset:), v2);
    if (d8 <= 0.0) goto label_0x36ec88;
    r25 = DYMsg(self, @selector(setDidAlignInitialTop:), 1);

label_0x36ec88: ;
    return;

label_0x36ebf8: ;
label_0x36ebfc: ;
label_0x36ec80: ;
    return;
}

// [0x36ec90..0x36ed28]
- (void)handleBack {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(navigationController));
    if (!r1) goto label_0x36ed1c;
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 2) goto label_0x36ed1c;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(popViewControllerAnimated:), 1);
    return;
    DYMsg(r5, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;

label_0x36ed1c: ;
    return;
}

// [0x36ed28..0x36ee44]
- (id)makeCard:(double)makeCard dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v2, v3, v4, v5;
    double d8 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 0.0, (d8 + -32), 60));
    if (!makeCard) goto label_0x36ed84;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), makeCard, dark, v4, v5);
    goto label_0x36ed90;

label_0x36ed84: ;
    r3 = DYMsg(v0, @selector(whiteColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerRadius:), 20);
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r9 = DYMsg(r1, @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderWidth:), 0.5);
    if (!makeCard) goto label_0x36edfc;
    goto label_0x36ee08;

label_0x36edfc: ;

label_0x36ee08: ;
    r11 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setBorderColor:), r12);
    return r1;

label_0x36ed90: ;
    return (id)DYVal();
}

// [0x36ee44..0x36f984]
- (void)buildContent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154;
    DYVal local_0x130, local_0x170, local_0x188, local_0x1a0, local_0x1b8, local_0x1d0, local_0x250, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v3, v30, v4, v5, v8;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30);
    if (d10 <= 200) goto label_0x36ef24;
    r7 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYCallSDK(CGRectGetWidth, r8, v30);
    r10 = DYMsg(self, @selector(makeCard:dark:), 0, v3);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r12 = DYMsg(r10, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 16, 86, 20));
    r14 = DYMsg(r13, @selector(setText:), @"NOTICE · 须知");
    r15 = DYMsg(r13, @selector(setTextAlignment:), 1);
    r16 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r17 = DYMsg(r13, @selector(setFont:), r16);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r19 = DYMsg(r13, @selector(setTextColor:), r18);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r21 = DYMsg(r13, @selector(setBackgroundColor:), r20);
    r22 = DYMsg(r13, @selector(layer));
    r23 = DYMsg(r22, @selector(setCornerRadius:), 10);
    r24 = DYMsg(r13, @selector(setClipsToBounds:), 1);
    r25 = DYMsg(r10, @selector(addSubview:), r13);
    r26 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 16, 86, 24));
    r27 = DYMsg(r26, @selector(setText:), @"重要须知 — 使用前请完整阅读本声明");
    r28 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"重要须知 — 使用前请完整阅读本声明", v3);
    r29 = DYMsg(r26, @selector(setFont:), r28);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r31 = DYMsg(r26, @selector(setTextColor:), r30);
    r32 = DYMsg(r26, @selector(setNumberOfLines:), 0);
    r33 = DYMsg(r26, @selector(sizeThatFits:), 0);
    r34 = DYMsg(r26, @selector(setFrame:), CGRectMake(16, 16, 86, 24));
    r35 = DYMsg(r10, @selector(addSubview:), r26);
    r36 = DYMsg(r26, @selector(frame));
    r37 = DYCallSDK(CGRectGetMaxY, r36, v30, r26);
    r38 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, (16 + 8), 86, 40));
    r39 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r40 = DYMsg(r39, @selector(setLineSpacing:), r26);
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 13.5);
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r26, v3);
    r43 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), (v29 - 0xd0), 3);
    r44 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"本扩展是一款面向技术交流与学习研究的实验性工具。使用此工具默认同意免责声明；在开启或继续使用任何功能前，请务必仔细审阅下方各项说明与限制条款。", r43);
    r45 = DYMsg(r38, @selector(setAttributedText:), r44);
    r46 = DYMsg(r38, @selector(setNumberOfLines:), 0);
    r47 = DYMsg(r38, @selector(sizeThatFits:), 0);
    r48 = DYMsg(r26, @selector(frame));
    r49 = DYCallSDK(CGRectGetMaxY, r48, v30, 0, r43);
    r50 = DYMsg(r38, @selector(setFrame:), CGRectMake(16, (0.84 + 8), 86, (0.84 + 2)));
    r51 = DYMsg(r10, @selector(addSubview:), r38);
    r52 = DYMsg(r38, @selector(frame));
    r53 = DYCallSDK(CGRectGetMaxY, r52, v30, r38, r43);
    r54 = DYMsg(r10, @selector(setFrame:), CGRectMake(16, 6, 86, (-32 + 18)));
    r55 = DYMsg(self, @selector(contentBox));
    r56 = DYMsg(r55, @selector(addSubview:), r10);
    r57 = DYMsg(r10, @selector(frame));
    r58 = DYCallSDK(CGRectGetMaxY, r57, v30, r10, r43);
    r59 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r60 = DYMsg(r59, @selector(setLineSpacing:), r10);
    r61 = DYMsg(@[@{@"items": @[@"本扩展仅面向 iOS 逆向机制探索、界面渲染研究与个人技术学习用途。", @"插件不收费。普通账号需自行关注两位作者，关注关系由本机核验。", @"当前版本属于阶段性测试产物，仅供短时学习观摩，请于下载安装后 24 小时内自行移除。"], @"num": @"01", @"title": @"一、工具属性与定位"}, @{@"items": @[@"个别界面净化与适配流程会随客户端正常网络通道处理公开数据。", @"使用期间请勿在本扩展相关输入框或交互页面中填写密码、身份证号、银行卡号等任何个人敏感信息。", @"关注关系由抖音提供，核验结果按账号保存在本机。每日公告与更新请求仅提交插件标识及版本，不提交抖音账号或设备标识。反馈与赞助由你主动提交。"], @"num": @"02", @"title": @"二、数据通道与隐私安全"}, @{@"items": @[@"本扩展仅允许在个人非公开环境中用于技术学习、原理研究及功能验证。", @"严禁以任何形式将本扩展用于商业推广、二次贩售或一切营利性活动。", @"严禁利用本扩展从事违反所在国家或地区法律法规的非法行为。", @"严禁借助本扩展实施任何侵犯个人、企业或其他第三方合法权益的操作。"], @"num": @"03", @"title": @"三、合规使用边界"}, @{@"items": @[@"安装、启用或持续使用本扩展，即代表您已充分知悉、理解并无条件接受本声明的全部约定。", @"因下载、配置或运行本扩展而引发的任何直接或间接损失、数据异常或服务变动，开发者均不承担任何赔偿或连带责任。", @"使用者应独立评估并自行承担由使用行为带来的一切技术风险及法律后果。", @"开发者保留在不作预先通知的前提下，随时对本扩展功能进行调整、更新或停止维护的权利。"], @"num": @"04", @"title": @"四、责任豁免与风险说明"}, @{@"items": @[@"本项目始终尊重原客户端及各相关权利方的著作权、商标权及其他受法律保护的知识产权。", @"如发现扩展中存在任何可能涉及权利争议的元素或实现，请权利人及时联系反馈，核实后将第一时间移除处理。"], @"num": @"05", @"title": @"五、知识产权声明"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x250, 16);
    if (!r61) goto label_0x36f6dc;

label_0x36f2d8: ;

label_0x36f2dc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x36f2f4;
    r62 = DYCallSDK(objc_enumerationMutation, @[@{@"items": @[@"本扩展仅面向 iOS 逆向机制探索、界面渲染研究与个人技术学习用途。", @"插件不收费。普通账号需自行关注两位作者，关注关系由本机核验。", @"当前版本属于阶段性测试产物，仅供短时学习观摩，请于下载安装后 24 小时内自行移除。"], @"num": @"01", @"title": @"一、工具属性与定位"}, @{@"items": @[@"个别界面净化与适配流程会随客户端正常网络通道处理公开数据。", @"使用期间请勿在本扩展相关输入框或交互页面中填写密码、身份证号、银行卡号等任何个人敏感信息。", @"关注关系由抖音提供，核验结果按账号保存在本机。每日公告与更新请求仅提交插件标识及版本，不提交抖音账号或设备标识。反馈与赞助由你主动提交。"], @"num": @"02", @"title": @"二、数据通道与隐私安全"}, @{@"items": @[@"本扩展仅允许在个人非公开环境中用于技术学习、原理研究及功能验证。", @"严禁以任何形式将本扩展用于商业推广、二次贩售或一切营利性活动。", @"严禁利用本扩展从事违反所在国家或地区法律法规的非法行为。", @"严禁借助本扩展实施任何侵犯个人、企业或其他第三方合法权益的操作。"], @"num": @"03", @"title": @"三、合规使用边界"}, @{@"items": @[@"安装、启用或持续使用本扩展，即代表您已充分知悉、理解并无条件接受本声明的全部约定。", @"因下载、配置或运行本扩展而引发的任何直接或间接损失、数据异常或服务变动，开发者均不承担任何赔偿或连带责任。", @"使用者应独立评估并自行承担由使用行为带来的一切技术风险及法律后果。", @"开发者保留在不作预先通知的前提下，随时对本扩展功能进行调整、更新或停止维护的权利。"], @"num": @"04", @"title": @"四、责任豁免与风险说明"}, @{@"items": @[@"本项目始终尊重原客户端及各相关权利方的著作权、商标权及其他受法律保护的知识产权。", @"如发现扩展中存在任何可能涉及权利争议的元素或实现，请权利人及时联系反馈，核实后将第一时间移除处理。"], @"num": @"05", @"title": @"五、知识产权声明"}]);

label_0x36f2f4: ;
    r63 = DYMsg(self, @selector(makeCard:dark:), 0, v3);
    r64 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 17, 26, 20));
    r65 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"num");
    r66 = DYMsg(r64, @selector(setText:), r65);
    r67 = DYMsg(r64, @selector(setTextAlignment:), 1);
    r68 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 1, v3);
    r69 = DYMsg(r64, @selector(setFont:), r68);
    r70 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r71 = DYMsg(r64, @selector(setTextColor:), r70);
    r72 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r70, v3, v4, v5);
    r73 = DYMsg(r64, @selector(setBackgroundColor:), r72);
    r74 = DYMsg(r64, @selector(layer));
    r75 = DYMsg(r74, @selector(setCornerRadius:), 6);
    r76 = DYMsg(r64, @selector(setClipsToBounds:), 1);
    r77 = DYMsg(r63, @selector(addSubview:), r64);
    r78 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 16, 26, 22));
    r79 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    r80 = DYMsg(r78, @selector(setText:), r79);
    r81 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r79, v3);
    r82 = DYMsg(r78, @selector(setFont:), r81);
    r83 = DYMsg(r78, @selector(setTextColor:), r1);
    r84 = DYMsg(r63, @selector(addSubview:), r78);
    r85 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 16, 26, 0.5));
    r86 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r78, v3);
    r87 = DYMsg(r85, @selector(setBackgroundColor:), r86);
    r88 = DYMsg(r63, @selector(addSubview:), r85);
    r89 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"items");
    r90 = DYMsg(r89, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x1d0, 16);
    if (!r90) goto label_0x36f658;

label_0x36f4e8: ;

label_0x36f4ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x36f4fc;
    r91 = DYCallSDK(objc_enumerationMutation, r89);

label_0x36f4fc: ;
    r92 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, (d8 + d10), 4.5, 4.5));
    r93 = DYMsg(r92, @selector(setBackgroundColor:), r3);
    r94 = DYMsg(r92, @selector(layer));
    r95 = DYMsg(r94, @selector(setCornerRadius:), 2.25);
    r96 = DYMsg(r63, @selector(addSubview:), r92);
    r97 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(31, (d8 + d10), 4.5, 20));
    r98 = DYMsg(r97, @selector(setNumberOfLines:), 0);
    r99 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 13.5);
    r100 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1b8, &local_0x1a0, 3);
    r101 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), v8[0], r100);
    r102 = DYMsg(r97, @selector(setAttributedText:), r101);
    r103 = DYMsg(r97, @selector(sizeThatFits:), r101);
    r104 = DYMsg(r97, @selector(setFrame:), CGRectMake(31, (d8 + d10), 4.5, (13.5 + d9)));
    r105 = DYMsg(r63, @selector(addSubview:), r97);
    r106 = DYMsg(r97, @selector(frame));
    r107 = DYCallSDK(CGRectGetMaxY, r106, r97, r100);
    if ((0 + 1) < r90) goto label_0x36f4ec;
    r108 = DYMsg(r89, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x1d0, 16);
    if (r108) goto label_0x36f4e8;
    goto label_0x36f660;

label_0x36f658: ;
    r109 = DYMsg(r63, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r110 = DYMsg(self, @selector(contentBox));
    r111 = DYMsg(r110, @selector(addSubview:), r63);
    r112 = DYMsg(r63, @selector(frame));
    r113 = DYCallSDK(CGRectGetMaxY, r112, r63);
    if ((v8[0] + 1) < r61) goto label_0x36f2dc;
    r114 = DYMsg(@[@{@"items": @[@"本扩展仅面向 iOS 逆向机制探索、界面渲染研究与个人技术学习用途。", @"插件不收费。普通账号需自行关注两位作者，关注关系由本机核验。", @"当前版本属于阶段性测试产物，仅供短时学习观摩，请于下载安装后 24 小时内自行移除。"], @"num": @"01", @"title": @"一、工具属性与定位"}, @{@"items": @[@"个别界面净化与适配流程会随客户端正常网络通道处理公开数据。", @"使用期间请勿在本扩展相关输入框或交互页面中填写密码、身份证号、银行卡号等任何个人敏感信息。", @"关注关系由抖音提供，核验结果按账号保存在本机。每日公告与更新请求仅提交插件标识及版本，不提交抖音账号或设备标识。反馈与赞助由你主动提交。"], @"num": @"02", @"title": @"二、数据通道与隐私安全"}, @{@"items": @[@"本扩展仅允许在个人非公开环境中用于技术学习、原理研究及功能验证。", @"严禁以任何形式将本扩展用于商业推广、二次贩售或一切营利性活动。", @"严禁利用本扩展从事违反所在国家或地区法律法规的非法行为。", @"严禁借助本扩展实施任何侵犯个人、企业或其他第三方合法权益的操作。"], @"num": @"03", @"title": @"三、合规使用边界"}, @{@"items": @[@"安装、启用或持续使用本扩展，即代表您已充分知悉、理解并无条件接受本声明的全部约定。", @"因下载、配置或运行本扩展而引发的任何直接或间接损失、数据异常或服务变动，开发者均不承担任何赔偿或连带责任。", @"使用者应独立评估并自行承担由使用行为带来的一切技术风险及法律后果。", @"开发者保留在不作预先通知的前提下，随时对本扩展功能进行调整、更新或停止维护的权利。"], @"num": @"04", @"title": @"四、责任豁免与风险说明"}, @{@"items": @[@"本项目始终尊重原客户端及各相关权利方的著作权、商标权及其他受法律保护的知识产权。", @"如发现扩展中存在任何可能涉及权利争议的元素或实现，请权利人及时联系反馈，核实后将第一时间移除处理。"], @"num": @"05", @"title": @"五、知识产权声明"}], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x250, 16);
    if (r114) goto label_0x36f2d8;

label_0x36f6dc: ;
    r115 = DYMsg(self, @selector(makeCard:dark:), 0, v3);
    r116 = DYMsg(r115, @selector(layer));
    r117 = DYMsg(r116, @selector(setBorderWidth:), 1);
    r118 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r119 = DYMsg(r118, @selector(CGColor));
    r120 = DYMsg(r115, @selector(layer));
    r121 = DYMsg(r120, @selector(setBorderColor:), r119);
    r122 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 16, d2, 22));
    r123 = DYMsg(r122, @selector(setText:), @"特别提醒 — 请严格遵守 24 小时体验时限");
    r124 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"特别提醒 — 请严格遵守 24 小时体验时限", v3);
    r125 = DYMsg(r122, @selector(setFont:), r124);
    r126 = DYMsg(r122, @selector(setTextColor:), r1);
    r127 = DYMsg(r122, @selector(setNumberOfLines:), 0);
    r128 = DYMsg(r122, @selector(sizeThatFits:), 0);
    r129 = DYMsg(r122, @selector(setFrame:), CGRectMake(16, 16, d2, 22));
    r130 = DYMsg(r115, @selector(addSubview:), r122);
    r131 = DYMsg(r122, @selector(frame));
    r132 = DYCallSDK(CGRectGetMaxY, r131, r122);
    r133 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, (16 + 8), d2, 20));
    r134 = DYMsg(r133, @selector(setNumberOfLines:), 0);
    r135 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 13.5);
    r136 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x188, &local_0x170, 3);
    r137 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"使用此工具默认同意免责声明。本工具仅作短期学习验证之用，请在安装体验满 24 小时前主动卸载清理，感谢理解与配合。", r136);
    r138 = DYMsg(r133, @selector(setAttributedText:), r137);
    r139 = DYMsg(r133, @selector(sizeThatFits:), r137);
    r140 = DYMsg(r122, @selector(frame));
    r141 = DYCallSDK(CGRectGetMaxY, r140, r137, r136);
    r142 = DYMsg(r133, @selector(setFrame:), CGRectMake(16, (13.5 + 8), d2, (13.5 + d9)));
    r143 = DYMsg(r115, @selector(addSubview:), r133);
    r144 = DYMsg(r133, @selector(frame));
    r145 = DYCallSDK(CGRectGetMaxY, r144, r133, r136);
    r146 = DYMsg(r115, @selector(setFrame:), CGRectMake(16, 16, d2, (16 + 16)));
    r147 = DYMsg(self, @selector(contentBox));
    r148 = DYMsg(r147, @selector(addSubview:), r115);
    r149 = DYMsg(r115, @selector(frame));
    r150 = DYCallSDK(CGRectGetMaxY, r149, r115, r136);
    r151 = DYMsg(self, @selector(contentBox));
    r152 = DYMsg(r151, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, (16 + 16)));
    r153 = DYMsg(self, @selector(scrollView));
    r154 = DYMsg(r153, @selector(setContentSize:), r115);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x36f980;
    return;

label_0x36f980: ;

label_0x36ef24: ;
label_0x36f660: ;
    return;
}

// [0x36f984..0x36f990]
- (id)scrollView {
    return self->_scrollView;
}

// [0x36f990..0x36f9bc]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x36f9bc..0x36f9c8]
- (id)contentBox {
    return self->_contentBox;
}

// [0x36f9c8..0x36f9f4]
- (void)setContentBox:(id)contentBox {
    self->_contentBox = contentBox;
    return;
}

// [0x36f9f4..0x36fa00]
- (id)topBar {
    return self->_topBar;
}

// [0x36fa00..0x36fa2c]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x36fa2c..0x36fa38]
- (id)backBtn {
    return self->_backBtn;
}

// [0x36fa38..0x36fa64]
- (void)setBackBtn:(id)backBtn {
    self->_backBtn = backBtn;
    return;
}

// [0x36fa64..0x36fa70]
- (id)titleLbl {
    return self->_titleLbl;
}

// [0x36fa70..0x36fa9c]
- (void)setTitleLbl:(id)titleLbl {
    self->_titleLbl = titleLbl;
    return;
}

// [0x36fa9c..0x36faa8]
- (BOOL)prevNavHidden {
    return self->_prevNavHidden;
}

// [0x36faa8..0x36fab4]
- (void)setPrevNavHidden:(BOOL)prevNavHidden {
    self->_prevNavHidden = prevNavHidden;
    return;
}

// [0x36fab4..0x36fac0]
- (BOOL)didAlignInitialTop {
    return self->_didAlignInitialTop;
}

// [0x36fac0..0x36facc]
- (void)setDidAlignInitialTop:(BOOL)didAlignInitialTop {
    self->_didAlignInitialTop = didAlignInitialTop;
    return;
}


@end
