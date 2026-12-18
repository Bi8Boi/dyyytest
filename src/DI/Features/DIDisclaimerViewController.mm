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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x36d3e0;
    if (g_data_0x88eec0 != -1) goto label_0x36d408;

label_0x36cef8: ;
    if (!g_data_0x88eeb8) goto label_0x36cf2c;
    r2 = [(id)arg1 length];
    r3 = [(id)g_data_0x88eeb8 matchesInString:arg1 options:0 range:0];
    goto label_0x36cf30;

label_0x36cf30: ;
    r4 = NSArray0__struct.count;
    if (!r4) goto label_0x36d10c;
    r5 = [NSArray0__struct countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r5) goto label_0x36d248;

label_0x36cf64: ;
    if ((*v8) == (*v8)) goto label_0x36cf74;
    r6 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);

label_0x36cf74: ;
    r7 = [v8[0] range];
    if (r7 ls 0) goto label_0x36cfac;
    r8 = [v8[0] range];
    r9 = [(id)arg1 substringWithRange:0];
    r10 = hook_or_fn_0x36ce94(r9, r9, 0, (r8 - 0));
    r11 = [v8[0] rangeAtIndex:2];
    if (r11 != 9223372036854775807) goto label_0x36d014;
    r12 = [v8[0] rangeAtIndex:3];
    if (r12 != 9223372036854775807) goto label_0x36d054;
    r13 = [v8[0] rangeAtIndex:4];
    if (r13 != 9223372036854775807) goto label_0x36d098;
    r14 = [v8[0] rangeAtIndex:5];
    if (r14 != 9223372036854775807) goto label_0x36d0bc;
    r15 = [v8[0] rangeAtIndex:6];
    if (r15 == 9223372036854775807) goto label_0x36d084;
    r16 = [v8[0] rangeAtIndex:6];
    r17 = [(id)arg1 substringWithRange:r16];
    goto label_0x36d04c;
    r18 = [v8[0] rangeAtIndex:2];
    r19 = [(id)arg1 substringWithRange:r18];

label_0x36d034: ;

label_0x36d048: ;

label_0x36d04c: ;
    goto label_0x36d07c;

label_0x36d054: ;
    r20 = [v8[0] rangeAtIndex:3];
    r21 = [(id)arg1 substringWithRange:r20];

label_0x36d07c: ;
    r22 = hook_or_fn_0x36ce94();
    r23 = [v8[0] range];
    if ((0 + 1) < r5) goto label_0x36cf68;
    goto label_0x36d0f4;
    r24 = [v8[0] rangeAtIndex:4];
    r25 = [(id)arg1 substringWithRange:r24];
    goto label_0x36d034;
    r26 = [v8[0] rangeAtIndex:5];
    r27 = [(id)arg1 substringWithRange:r26];
    goto label_0x36d048;
    r28 = [NSArray0__struct countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r28) goto label_0x36cf64;
    goto label_0x36d24c;

label_0x36d10c: ;
    if (!v6) goto label_0x36d1f4;
    r29 = [((w8 != 0) ? v9 : v8) fontDescriptor];
    r30 = [NSValue valueWithCGAffineTransform:(v29 - 0xa0)];
    r31 = [NSDictionary dictionaryWithObjects:(v29 - 0xa0) forKeys:(v29 - 0x68) count:1];
    r32 = [(id)r29 fontDescriptorByAddingAttributes:r31];
    r33 = [((w8 != 0) ? v9 : v8) pointSize];
    r34 = [UIFont fontWithDescriptor:r32 size:(v29 - 0x68)];
    r35 = [NSMutableDictionary dictionary];
    r36 = [(id)r35 setObject:((r34 == 0) ? ((w8 != 0) ? v9 : v8) : r34) forKeyedSubscript:(*NSFontAttributeName)];
    if (!(v29[0x11] & 1)) goto label_0x36d290;
    r37 = [UIColor colorWithRed:((r34 == 0) ? ((w8 != 0) ? v9 : v8) : r34) green:(*NSFontAttributeName) blue:1 alpha:v5];
    goto label_0x36d298;

label_0x36d248: ;
    r38 = [(id)arg1 length];
    if (0 >= r38) goto label_0x36d3dc;
    r39 = [(id)arg1 substringFromIndex:0];
    r40 = hook_or_fn_0x36ce94(r39, r39, 0);
    goto label_0x36d3d8;

label_0x36d290: ;
    r41 = [(id)r35 setObject:v4 forKeyedSubscript:(*NSForegroundColorAttributeName)];
    if (!v6) goto label_0x36d2c4;
    r42 = [(id)r35 setObject:@(0.24) forKeyedSubscript:(*NSObliquenessAttributeName)];

label_0x36d2c4: ;
    if (w8) goto label_0x36d2e0;
    if (v29[0x10]) goto label_0x36d320;

label_0x36d2d8: ;
    if (v29[0x11]) goto label_0x36d360;
    goto label_0x36d3b4;

label_0x36d2e0: ;
    r43 = [(id)r35 setObject:@(9007199261271543) forKeyedSubscript:(*NSStrikethroughStyleAttributeName)];
    r44 = [(id)r35 setObject:v4 forKeyedSubscript:(*NSStrikethroughColorAttributeName)];
    r45 = [(id)r35 setObject:@(0.0) forKeyedSubscript:(*NSBaselineOffsetAttributeName)];
    if (!v29[0x10]) goto label_0x36d2d8;

label_0x36d320: ;
    r46 = [(id)r35 setObject:@(9007199261271543) forKeyedSubscript:(*NSUnderlineStyleAttributeName)];
    r47 = [(id)r35 setObject:v4 forKeyedSubscript:(*NSUnderlineColorAttributeName)];
    r48 = [(id)r35 setObject:@(0.0) forKeyedSubscript:(*NSBaselineOffsetAttributeName)];
    if (!v29[0x11]) goto label_0x36d3b4;

label_0x36d360: ;
    if (v29[0x18]) goto label_0x36d398;
    r49 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x36d398: ;
    r50 = [(id)r35 setObject:r49 forKeyedSubscript:(*NSBackgroundColorAttributeName)];
    if (v29[0x18]) goto label_0x36d3b4;
    r51 = [[NSAttributedString alloc] initWithString:arg1 attributes:r35];
    r52 = [(id)arg0 appendAttributedString:r51];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x36d420;
    return arg0;

label_0x36d408: ;
    r53 = DY_SDK_CALL(dispatch_once, 0x88eec0, __global_block_0x36d424);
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
    r1 = [NSRegularExpression regularExpressionWithPattern:@"(\\*\\*(.+?)\\*\\*|~~(.+?)~~|==(.+?)==|__(.+?)__|\\*([^\\*]+?)\\*)" options:8 error:0];
    g_data_0x88eeb8 = r1;
    return g_data_0x88eeb8;
}

// [0x36d468..0x36d498]
DYVal hook_or_fn_0x36d468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] player];
    r2 = [(id)r1 play];
    return r1;
}

// [0x36d498..0x36d538]
DYVal hook_or_fn_0x36d498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x36d52c;
    r1 = [(id)*(arg0 + 0x20) pullRefresh];
    r2 = [(id)r1 isRefreshing];
    if (!r2) goto label_0x36d508;
    r3 = [(id)*(arg0 + 0x20) pullRefresh];
    r4 = [(id)r3 endRefreshing];

label_0x36d508: ;
    if (!arg1) goto label_0x36d520;
    r5 = [(id)*(arg0 + 0x20) renderWithMeta:arg1];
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
    r1 = [NSMutableDictionary dictionary];
    r2 = [@[@"update", @"announcement", @"changelogs", @"changelog_bgm_url", @"changelog_bgm_autoplay"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x36d7cc;

label_0x36d620: ;
    if ((*@selector(boolValue)) == @selector(iconOnlyMode)) goto label_0x36d648;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"update", @"announcement", @"changelogs", @"changelog_bgm_url", @"changelog_bgm_autoplay"]);

label_0x36d648: ;
    r4 = [(id)arg1 objectForKeyedSubscript:v8[0]];
    r5 = [v8[0] isEqualToString:@"update"];
    if ((r5 & 1)) goto label_0x36d680;
    r6 = [v8[0] isEqualToString:@"announcement"];
    if (!r6) goto label_0x36d744;

label_0x36d680: ;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r7);
    if (!(r8 & 1)) goto label_0x36d7a8;
    r9 = [(id)r4 mutableCopy];
    r10 = [@[@"enabled", @"version", @"every_launch"] countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (!r10) goto label_0x36d718;

label_0x36d6b4: ;
    if (@selector(instances) == (*v8)) goto label_0x36d6cc;
    r11 = DY_SDK_CALL(objc_enumerationMutation, @[@"enabled", @"version", @"every_launch"]);

label_0x36d6cc: ;
    r12 = [(id)r9 objectForKeyedSubscript:v8[0]];
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, r12, @selector(integerValue), v8[0]);
    if ((r13 & 1)) goto label_0x36d700;
    r14 = [(id)r9 removeObjectForKey:v8[0]];
    if ((0 + 1) < r10) goto label_0x36d6c0;
    r15 = [@[@"enabled", @"version", @"every_launch"] countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (r15) goto label_0x36d6b4;

label_0x36d718: ;
    r16 = [(id)v0 setObject:r9 forKeyedSubscript:v3];
    goto label_0x36d7a8;

label_0x36d744: ;
    r17 = [(id)r15 isEqualToString:@"changelogs"];
    if (!r17) goto label_0x36d760;
    r18 = [NSArray class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, @selector(integerValue), r18, @"changelogs");
    if ((r19 & 1)) goto label_0x36d7a0;

label_0x36d760: ;
    r20 = [(id)r15 isEqualToString:@"changelog_bgm_url"];
    if (!r20) goto label_0x36d780;
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, @selector(integerValue), r21, @"changelog_bgm_url");
    if ((r22 & 1)) goto label_0x36d7a0;

label_0x36d780: ;
    r23 = [(id)r15 isEqualToString:@"changelog_bgm_autoplay"];
    if (!r23) goto label_0x36d7a8;
    r24 = DY_SDK_CALL(objc_opt_respondsToSelector, @selector(integerValue), @selector(boolValue), @"changelog_bgm_autoplay");
    if (!(r24 & 1)) goto label_0x36d7a8;

label_0x36d7a0: ;
    r25 = [(id)r1 setObject:@selector(integerValue) forKeyedSubscript:r15];
    if ((0 + 1) < (0 + 1)) goto label_0x36d634;
    r26 = [@[@"update", @"announcement", @"changelogs", @"changelog_bgm_url", @"changelog_bgm_autoplay"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r26) goto label_0x36d620;

label_0x36d7cc: ;
    r27 = [(id)r12 objectForKeyedSubscript:@"ok"];
    r28 = [(id)r27 isEqual:kCFBooleanFalse];
    if (!(r28 & 1)) goto label_0x36d800;
    goto label_0x36d880;
    r29 = [(id)r1 count];
    if (!r29) goto label_0x36d880;
    r30 = [NSJSONSerialization dataWithJSONObject:r1 options:0 error:0];
    r31 = [(id)r30 length];
    if (!r31) goto label_0x36d868;
    r32 = NSUserDefaults.standardUserDefaults;
    r33 = [[NSString alloc] initWithData:r30 encoding:4];
    r34 = [(id)r32 setObject:r33 forKey:@"DYInsInternal_LastMetaJSON"];

label_0x36d868: ;
    return (arg0[0x20][0x10])(arg0[0x20], r1, 0);
    goto label_0x36d8b4;

label_0x36d880: ;
    if (arg2) goto label_0x36d8a8;
    r35 = [NSError errorWithDomain:@"DYinsMetadata" code:-1 userInfo:0];
    return (arg0[0x20][0x10])(arg0[0x20], 0, r35, -1);
    if (arg2) goto label_0x36d8b8;
    if ((*stack_chk_guard) != arg0[0x20][0x10]) goto label_0x36d8d8;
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
    r1 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_async, r1, &local_0x8, arg2, arg3);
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
    r1 = [NSURLRequest requestWithURL:arg0[0x20] cachePolicy:1 timeoutInterval:v4];
    r2 = hook_or_fn_0x36c3f0(r1, arg1, arg0[0x20], 1);
    r3 = [(id)r2 downloadTaskWithRequest:r1 completionHandler:&local_0x10];
    r4 = [arg0[0x48] setBgmDownloadTask:r3];
    r5 = [(id)r3 resume];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x60), (arg1 + 0x60), 8, arg3);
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
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x36db90;
    r3 = [(id)arg2 statusCode];
    goto label_0x36db94;

label_0x36db90: ;

label_0x36db94: ;
    if (!arg1) goto label_0x36dc94;
    if (arg3) goto label_0x36dc94;
    if (!w8) goto label_0x36dc94;
    r4 = [(id)arg1 path];
    r5 = [NSFileHandle fileHandleForReadingAtPath:r4];
    r6 = [(id)r5 readDataOfLength:16];
    r7 = [(id)r5 closeFile];
    r8 = hook_or_fn_0x36dd84(r6, arg0[0x20], 16);
    r9 = [NSString stringWithFormat:@"%@.%@"];
    r10 = [(id)r4 stringByAppendingPathComponent:r9];
    r11 = [NSFileManager defaultManager];
    r12 = [(id)r11 removeItemAtPath:r10 error:0];
    r13 = [(id)arg1 path];
    r14 = [(id)r11 moveItemAtPath:r13 toPath:r10 error:0];
    if (!r14) goto label_0x36dc80;
    r15 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x20, r13, r10);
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), 8, arg3);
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
    r1 = [(id)arg0 length];
    if (r1 < 12) goto label_0x36def0;
    r2 = [(id)arg0 bytes];
    if ((*r2) == 0x4f) goto label_0x36de5c;
    if ((*r2) == 0x52) goto label_0x36ddfc;
    if ((*r2) != 0x66) goto label_0x36de8c;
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
    r3 = [(id)arg1 length];
    return ((r3 == 0) ? @"mp3" : arg1);

label_0x36df1c: ;
    if (v0[0x1] ls 0xdf) goto label_0x36def0;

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
    r1 = [(id)*(arg0 + 0x40) currentBgmURL];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
    if (!r2) goto label_0x36e01c;
    r3 = [(id)*(arg0 + 0x40) setBgmDownloadTask:0];
    r4 = [arg0[0x28] length];
    if (!r4) goto label_0x36df8c;
    return (r4[0x10])(r4, v30, 0, arg3);
    goto label_0x36e01c;

label_0x36df8c: ;
    if (arg0[0x48] < 1) goto label_0x36e010;
    r5 = [(id)*(arg0 + 0x40) pageVisible];
    if (!r5) goto label_0x36e010;
    r6 = DY_SDK_CALL(dispatch_time, 0, ((arg0[0x48] == 2) ? 0x47868c00 : 0x9af8da00));
    r7 = DY_SDK_CALL(dispatch_after, r6, dispatch_main_q, &local_0x0);
    goto label_0x36e01c;
    r8 = [(id)*(arg0 + 0x40) setBgmPlaying:0];
    r9 = [(id)*(arg0 + 0x40) updateBgmButtonUI];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 8, arg3);
}

// [0x36e050..0x36e0ac]
DYVal hook_or_fn_0x36e050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x30)) goto label_0x36e0a0;
    r1 = [(id)*(arg0 + 0x30) pageVisible];
    if (!r1) goto label_0x36e0a0;
    r2 = [(id)*(arg0 + 0x30) currentBgmURL];
    r3 = [(id)r2 isEqualToString:arg0[0x20]];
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
    r1 = [NSFileHandle fileHandleForReadingAtPath:arg0[0x20]];
    r2 = [(id)r1 readDataOfLength:16];
    r3 = [(id)r1 closeFile];
    r4 = [arg0[0x20] pathExtension];
    r5 = hook_or_fn_0x36dd84(r2, r4, 16, arg3);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x36e1d0;
    r7 = [arg0[0x20] pathExtension];
    r8 = [(id)r7 lowercaseString];
    r9 = [(id)r8 isEqualToString:r5];
    if ((r9 & 1)) goto label_0x36e1d0;
    r10 = [NSString stringWithFormat:@"%@.%@"];
    r11 = [(id)r7 stringByAppendingPathComponent:r10];
    r12 = [NSFileManager defaultManager];
    r13 = [(id)r12 removeItemAtPath:r11 error:0];
    r14 = [(id)r12 moveItemAtPath:arg0[0x20] toPath:r11 error:0];
    if (!r14) goto label_0x36e1c8;

label_0x36e1d0: ;
    r15 = [AVAudioSession sharedInstance];
    r16 = [(id)r15 setCategory:(*AVAudioSessionCategoryPlayback) withOptions:1 error:(v29 - 0x70)];
    if (!r9) goto label_0x36e220;
    r17 = [(id)r15 setCategory:(*AVAudioSessionCategoryPlayback) error:0];
    r18 = [(id)r15 setActive:1 error:0];
    r19 = [NSURL fileURLWithPath:r11];
    r20 = [[AVAudioPlayer alloc] initWithContentsOfURL:r19 error:&local_0x60];
    if (!r20) goto label_0x36e348;
    if (0) goto label_0x36e348;
    r21 = [(id)r20 setNumberOfLoops:-1];
    r22 = [(id)r20 setVolume:-1];
    r23 = [(id)r20 prepareToPlay];
    r24 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x20, -1, &local_0x60);
    goto label_0x36e350;

label_0x36e348: ;
    return (&local_0x68[0x10])(&local_0x68);
    return r11;
    goto label_0x36e388;
    if (w1 != 1) goto label_0x36e3a4;
    r25 = DY_SDK_CALL(objc_begin_catch, r11);
    r26 = DY_SDK_CALL(objc_end_catch, r25);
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
    r1 = [AVPlayerItem playerItemWithURL:arg0[0x20]];
    r2 = [AVPlayer playerWithPlayerItem:r1];
    r3 = [(id)r2 setVolume:r1];
    *(v29 - 0x58) = /* weak */ r2;
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [NSOperationQueue mainQueue];
    r6 = [(id)r4 addObserverForName:(*AVPlayerItemDidPlayToEndTimeNotification) object:r1 queue:r5 usingBlock:&local_0x40];
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, (*AVPlayerItemDidPlayToEndTimeNotification), r1);
    return r1;
    goto label_0x36e4f0;
    r8 = __Unwind_Resume((&local_0x40 + 0x20), &local_0x8, (*AVPlayerItemDidPlayToEndTimeNotification), r1);

label_0x36e4f0: ;
    return (DYVal)DYVal();
}

// [0x36e4f8..0x36e5d4] // Refs: AVAudioSession
DYVal hook_or_fn_0x36e4f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal w1;
    if (!*(arg0 + 0x38)) goto label_0x36e594;
    r1 = [(id)*(arg0 + 0x38) pageVisible];
    if (!r1) goto label_0x36e594;
    r2 = [(id)*(arg0 + 0x38) currentBgmURL];
    r3 = [(id)r2 isEqualToString:arg0[0x20]];
    if (!(r3 & 1)) goto label_0x36e594;
    r4 = [arg0[0x28] play];
    if ((r4 & 1)) goto label_0x36e57c;
    r5 = [AVAudioSession sharedInstance];
    r6 = [(id)r5 setCategory:(*AVAudioSessionCategoryPlayback) error:0];
    r7 = [(id)r5 setActive:1 error:0];

label_0x36e570: ;
    r8 = [arg0[0x28] play];
    if (!r8) goto label_0x36e5a8;
    r9 = [(id)*(arg0 + 0x38) setBgmAudioPlayer:arg0[0x28]];
    r10 = [(id)*(arg0 + 0x38) setBgmPlaying:1];
    r11 = [(id)*(arg0 + 0x38) updateBgmButtonUI];
    goto label_0x36e59c;

label_0x36e594: ;
    r12 = [arg0[0x28] stop];

label_0x36e59c: ;
    return *(arg0 + 0x38);

label_0x36e5a8: ;
    r13 = [arg0[0x28] stop];
    return (arg0[0x30][0x10])(arg0[0x30]);
    goto label_0x36e59c;
    if (w1 != 1) goto label_0x36e5d0;
    r14 = DY_SDK_CALL(objc_begin_catch, arg0[0x30]);
    r15 = DY_SDK_CALL(objc_end_catch, r14);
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
    r1 = [(id)*(arg0 + 0x20) seekToTime:&local_0x0];
    r2 = [(id)*(arg0 + 0x20) play];
    return *(arg0 + 0x20);

label_0x36e604: ;
    return (DYVal)DYVal();
}

// [0x36e610..0x36e684]
DYVal hook_or_fn_0x36e610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x30)) goto label_0x36e670;
    r1 = [(id)*(arg0 + 0x30) pageVisible];
    if (!r1) goto label_0x36e670;
    r2 = [(id)*(arg0 + 0x30) currentBgmURL];
    r3 = [(id)r2 isEqualToString:arg0[0x20]];
    if (!(r3 & 1)) goto label_0x36e670;
    r4 = [(id)*(arg0 + 0x30) setBgmFallbackPlayer:arg0[0x28]];
    r5 = [arg0[0x28] play];
    r6 = [(id)*(arg0 + 0x30) setBgmPlaying:1];
    r7 = [(id)*(arg0 + 0x30) updateBgmButtonUI];
    goto label_0x36e678;

label_0x36e670: ;
    r8 = [arg0[0x28] pause];

label_0x36e678: ;
    return *(arg0 + 0x30);
}

// [0x36e684..0x36e734] // GlobalBlock struct @ 0x748670 | Refs: NSFileManager
DYVal __global_block_invoke_0x36e684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    if (!r2) goto label_0x36e6c8;
    goto label_0x36e6d8;

label_0x36e6c8: ;
    r3 = DY_SDK_CALL(NSTemporaryDirectory);
    r4 = [(id)r3 stringByAppendingPathComponent:@"dyins_bgm_cache"];
    g_data_0x88ee98 = r4;
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r5 createDirectoryAtPath:g_data_0x88ee98 withIntermediateDirectories:1 attributes:0 error:0];
    return r3;

label_0x36e6d8: ;
    return (DYVal)DYVal();
}

// [0x36e734..0x36e768]
DYVal hook_or_fn_0x36e734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) renderFromCachedMeta];
    r2 = [(id)*(arg0 + 0x20) fetchLatest];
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
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 applicationState];
    if (r2) goto label_0x36fd7c;
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [NSDate date];
    r5 = [(id)r4 timeIntervalSince1970];
    r6 = [(id)r3 doubleForKey:@"DYInsInternal_PublicMetaAttempt_v1"];
    r7 = [(id)r3 stringForKey:@"DYInsInternal_LastReportedVer"];
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"DYInsInternal_LastReportedVer", arg3);
    if (!(r9 & 1)) goto label_0x36fcd0;
    r10 = [(id)r7 isEqualToString:@"1.1.8"];
    goto label_0x36fcd4;

label_0x36fcd0: ;

label_0x36fcd4: ;
    if (g_data_0x88bbe8 != 1) goto label_0x36fd0c;
    if (!w0) goto label_0x36fd0c;
    if (d9 hi 0.0) goto label_0x36fd0c;
    if ((d8 - d9) > 1800) goto label_0x36fd74;

label_0x36fd0c: ;
    *(v8 + 0xbe8) = 1;
    r11 = [NSNumber numberWithDouble:d0];
    r12 = [(id)r3 setObject:r11 forKey:@"DYInsInternal_PublicMetaAttempt_v1"];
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
    r1 = [arg0[0x20] setObject:@"1.1.8" forKey:@"DYInsInternal_LastReportedVer"];
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    if (r3) goto label_0x37005c;
    r4 = hook_or_fn_0x4b5278(r2, arg1, @"1.1.8", @"DYInsInternal_LastReportedVer");
    r5 = [(id)arg1 objectForKeyedSubscript:@"update"];
    r6 = [(id)arg1 objectForKeyedSubscript:@"announcement"];
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7, @"announcement", @"DYInsInternal_LastReportedVer");
    if (!(r8 & 1)) goto label_0x36fe68;
    r9 = hook_or_fn_0x37006c(0, 0, @"announcement", @"DYInsInternal_LastReportedVer");
    if (!r9) goto label_0x36fe68;
    r10 = DY_SDK_CALL(dispatch_time, 0, 0x23c34600, @"announcement", @"DYInsInternal_LastReportedVer");
    r11 = DY_SDK_CALL(dispatch_after, r10, dispatch_main_q, &local_0x18, @"DYInsInternal_LastReportedVer");
    goto label_0x370050;
    r12 = [r10[0xc18] class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r12, &local_0x18, @"DYInsInternal_LastReportedVer");
    if (!(r13 & 1)) goto label_0x370054;
    r14 = [r10[0xc18] class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r14, &local_0x18, @"DYInsInternal_LastReportedVer");
    if (!(r15 & 1)) goto label_0x37004c;
    r16 = [(id)r6 objectForKeyedSubscript:@"enabled"];
    r17 = [(id)r16 boolValue];
    r18 = [(id)r6 objectForKeyedSubscript:@"title"];
    r19 = [NSString class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, @"title", @"DYInsInternal_LastReportedVer");
    if (!(r20 & 1)) goto label_0x36fee4;
    r21 = [(id)r6 objectForKeyedSubscript:@"title"];
    goto label_0x36feec;

label_0x36fee4: ;
    r22 = [(id)r6 objectForKeyedSubscript:@"content"];
    r23 = [NSString class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, @"content");
    if (!(r24 & 1)) goto label_0x36ff38;
    r25 = [(id)r6 objectForKeyedSubscript:@"content"];
    goto label_0x36ff40;

label_0x36ff38: ;
    if (!r17) goto label_0x370044;
    r26 = [@"" length];
    if (r26) goto label_0x36ff58;
    r27 = [@"" length];
    if (!r27) goto label_0x370044;

label_0x36ff58: ;
    r28 = [(id)r6 objectForKeyedSubscript:@"version"];
    r29 = [(id)r28 integerValue];
    r30 = [(id)r6 objectForKeyedSubscript:@"every_launch"];
    r31 = [(id)r30 boolValue];
    r32 = NSUserDefaults.standardUserDefaults;
    r33 = [(id)r32 integerForKey:@"DYInsInternal_LastAnnVer"];
    if ((r31 & 1)) goto label_0x36ffc8;
    if (r29 <= r33) goto label_0x370044;
    r34 = NSUserDefaults.standardUserDefaults;
    r35 = [(id)r34 setInteger:r29 forKey:@"DYInsInternal_LastAnnVer"];
    r36 = hook_or_fn_0x37028c(r34, r29, @"DYInsInternal_LastAnnVer");
    if (!r36) goto label_0x370040;
    r37 = [@"" length];
    r38 = [DAITheme presentInsDialogFromViewController:r36 symbolName:@"megaphone" title:((r37 == 0) ? @"DYins 公告" : @"") message:@"" primaryButtonTitle:@"知道了" secondaryButtonTitle:0 onPrimary:@"DYins 公告" onSecondary:v9];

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
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 stringForKey:@"DYInsInternal_LastMetaJSON"];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x370148;
    r5 = [(id)r3 dataUsingEncoding:4];
    r6 = [NSJSONSerialization JSONObjectWithData:r5 options:0 error:0];
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, r5, 0);
    if (!(r8 & 1)) goto label_0x370150;
    r9 = [(id)r6 objectForKeyedSubscript:@"update"];
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"update", 0);
    if (!(r11 & 1)) goto label_0x370158;
    r12 = [(id)r6 objectForKeyedSubscript:@"update"];
    goto label_0x37015c;

label_0x370148: ;
    goto label_0x37026c;

label_0x370150: ;
    goto label_0x370268;

label_0x370158: ;
    r13 = [0 objectForKeyedSubscript:@"enabled"];
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, @selector(boolValue), @"enabled");
    if (!(r14 & 1)) goto label_0x37025c;
    r15 = [0 objectForKeyedSubscript:@"enabled"];
    r16 = [(id)r15 boolValue];
    if (!r16) goto label_0x3701e4;
    r17 = [0 objectForKeyedSubscript:@"latest_version"];
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, @"latest_version");
    if (!(r19 & 1)) goto label_0x3701ec;
    r20 = [0 objectForKeyedSubscript:@"latest_version"];
    goto label_0x3701f4;

label_0x3701e4: ;
    goto label_0x370264;

label_0x3701ec: ;
    r21 = [@"" length];
    if (!r21) goto label_0x37025c;
    r22 = hook_or_fn_0x370940(@"");
    if (r22 != 1) goto label_0x37025c;
    if (!arg0) goto label_0x37021c;
    *arg0 = @"";

label_0x37021c: ;
    if (!0) goto label_0x370254;
    r23 = [0 objectForKeyedSubscript:@"url"];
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
    r2 = [(id)r1 rootViewController];

label_0x3702d0: ;
    if (0 hi 11) goto label_0x3703cc;
    if (!r2) goto label_0x3703cc;
    r3 = [(id)r2 presentedViewController];
    if (!r3) goto label_0x370310;
    r4 = [(id)r2 presentedViewController];
    r5 = [(id)r4 isBeingDismissed];
    if (!(r5 & 1)) goto label_0x370360;

label_0x370310: ;
    r6 = [UINavigationController class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r6);
    if (!(r7 & 1)) goto label_0x370334;
    r8 = [(id)r2 topViewController];
    goto label_0x370354;

label_0x370334: ;
    r9 = [UITabBarController class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r9);
    if (!(r10 & 1)) goto label_0x370378;
    r11 = [(id)r2 selectedViewController];

label_0x370354: ;
    if (!v0) goto label_0x3703c8;
    goto label_0x3703b0;

label_0x370360: ;
    r12 = [(id)r2 presentedViewController];
    goto label_0x3703b8;

label_0x370378: ;
    r13 = [UISplitViewController class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r13);
    if (!(r14 & 1)) goto label_0x3703cc;
    r15 = [(id)r2 viewControllers];
    r16 = [(id)r15 lastObject];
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x3705f0;
    r3 = [(id)arg1 objectForKeyedSubscript:@"enabled"];
    r4 = [(id)r3 boolValue];
    r5 = [(id)arg1 objectForKeyedSubscript:@"latest_version"];
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"latest_version", v30);
    if (!(r7 & 1)) goto label_0x370464;
    r8 = [(id)arg1 objectForKeyedSubscript:@"latest_version"];
    goto label_0x370468;
    r9 = [(id)arg1 objectForKeyedSubscript:@"log"];
    r10 = [NSString class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"log", v30);
    if (!(r11 & 1)) goto label_0x3704ac;
    r12 = [(id)arg1 objectForKeyedSubscript:@"log"];
    goto label_0x3704b0;
    r13 = [(id)arg1 objectForKeyedSubscript:@"url"];
    r14 = hook_or_fn_0x37081c(r13, @"", @"url", v30);
    r15 = [(id)r14 length];
    if (!r15) goto label_0x370518;
    r16 = [(id)r14 lowercaseString];
    r17 = [(id)r16 hasPrefix:@"https://"];
    if ((r17 & 1)) goto label_0x370518;

label_0x370518: ;
    if (!r4) goto label_0x3705bc;
    r18 = [@"" length];
    if (!r18) goto label_0x3705bc;
    r19 = hook_or_fn_0x370940(@"");
    if (r19 != 1) goto label_0x3705bc;
    if ((arg2 & 1)) goto label_0x370584;
    r20 = hook_or_fn_0x36496c(r19);
    if ((r20 & 1)) goto label_0x3705e4;
    r21 = NSUserDefaults.standardUserDefaults;
    r22 = [(id)r21 stringForKey:@"DYInsInternal_DismissedUpdateVer"];
    r23 = [NSString class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, @"DYInsInternal_DismissedUpdateVer");
    if (!(r24 & 1)) goto label_0x370580;
    r25 = [(id)r22 isEqualToString:@""];
    if ((r25 & 1)) goto label_0x3705e0;

label_0x370584: ;
    if (!arg0) goto label_0x370600;
    r26 = [(id)arg0 viewIfLoaded];
    r27 = [(id)r26 window];
    if (!r27) goto label_0x370600;
    goto label_0x370614;

label_0x3705bc: ;
    if (!arg0) goto label_0x3705e4;
    r28 = [NSString stringWithFormat:@"当前已是最新版本 v%@"];
    r29 = hook_or_fn_0x364ce0(r28, @"当前已是最新版本 v%@");
    return arg0;

label_0x370600: ;
    r30 = hook_or_fn_0x37028c();
    if (!arg0) goto label_0x370618;

label_0x370618: ;
    if (!r30) goto label_0x3705e0;
    r31 = [NSString stringWithFormat:@"发现新版本 v%@"];
    r32 = [@"" length];
    if (!r32) goto label_0x370650;
    goto label_0x37066c;
    r33 = [NSString stringWithFormat:@"当前版本 v%@，可点击下方按钮通过直链立即下载最新版本。"];
    r34 = [NSMutableArray array];
    r35 = [@"" length];
    if (!r35) goto label_0x3706f4;
    r36 = [DAIInsDialogAction actionWithTitle:@"立即更新" style:0 handler:&local_0x80];
    r37 = [(id)r34 addObject:r36];

label_0x3706f4: ;
    r38 = [v8[0xf20] actionWithTitle:@"查看更新日志" style:1 handler:&local_0x58];
    r39 = [(id)r34 addObject:r38];
    r40 = [v8[0xf20] actionWithTitle:@"不再提示" style:2 handler:&local_0x20];
    r41 = [(id)r34 addObject:r40];
    r42 = [v8[0xf20] actionWithTitle:@"稍后" style:3 handler:0];
    r43 = [(id)r34 addObject:r42];
    r44 = [DAITheme presentInsActionsDialogFromViewController:r30 symbolName:@"arrow.down.circle" title:v9 message:v8 actions:r34];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x37086c;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    goto label_0x370870;
    r5 = [@"" length];
    if (!r5) goto label_0x3708a4;
    r6 = [@"" hasPrefix:@"https://"];
    if ((r6 & 1)) goto label_0x370898;
    r7 = [@"" hasPrefix:@"http://"];
    if (!r7) goto label_0x3708a4;
    goto label_0x370928;
    r8 = [@"" length];
    if (!r8) goto label_0x3708d0;
    r9 = [@"" hasPrefix:@"/"];
    if (!r9) goto label_0x3708d0;
    r10 = hook_or_fn_0x364958(r9, r1, @"/", arg3);
    goto label_0x370918;
    r11 = [(id)arg1 length];
    r12 = hook_or_fn_0x364958(r11, r1, @"", arg3);
    if (!r11) goto label_0x37090c;
    r13 = [(id)r12 stringByAppendingFormat:@"/download/DYins-v%@.dylib"];
    goto label_0x370924;

label_0x37090c: ;

label_0x370918: ;
    r14 = [(id)v0 stringByAppendingString:v2];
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
    r1 = [((arg0 == 0) ? @"0" : arg0) componentsSeparatedByString:@"."];
    r2 = [@"1.1.8" componentsSeparatedByString:@"."];
    r3 = [(id)r1 count];
    r4 = [(id)r2 count];

label_0x3709b0: ;
    if (((r3 hi r4) ? r3 : r4) == 0) goto label_0x370a28;
    r5 = [(id)r1 count];
    if (0 >= r5) goto label_0x3709e0;
    r6 = [(id)r1 objectAtIndexedSubscript:0];
    r7 = [(id)r6 integerValue];
    goto label_0x3709e4;

label_0x3709e0: ;
    r8 = [(id)r2 count];
    if (0 >= r8) goto label_0x370a0c;
    r9 = [(id)r2 objectAtIndexedSubscript:0];
    r10 = [(id)r9 integerValue];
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
    r1 = [NSURL URLWithString:arg0[0x20]];
    if (!r1) goto label_0x370a90;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 openURL:r1 options:NSDictionary0__struct completionHandler:0];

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
    r2 = [NSString stringWithFormat:@"新版本 v%@ 可能有你需要的修复问题，旧版本不会维护。\n确定忽略此版本的更新提示吗？"];
    r3 = [DAIInsDialogAction actionWithTitle:@"确定不再提示" style:2 handler:&local_0x30];
    r4 = [DAIInsDialogAction actionWithTitle:@"返回更新" style:0 handler:&local_0x8];
    r5 = [NSArray arrayWithObjects:&local_0x58 count:2];
    r6 = [DAITheme presentInsActionsDialogFromViewController:arg0[0x20] symbolName:@"exclamationmark.triangle" title:@"确定不再提示吗？" message:r2 actions:r5];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x370c18;
    return arg0[0x20];

label_0x370c18: ;

label_0x370ad8: ;
label_0x370c00: ;
    return (DYVal)DYVal();
}

// [0x370c1c..0x370ca8] // Keys: DYInsInternal_DismissedUpdateVer | Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x370c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setObject:arg0[0x20] forKey:@"DYInsInternal_DismissedUpdateVer"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 synchronize];
    r5 = [NSString stringWithFormat:@"已忽略 v%@ 更新提示"];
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
    r2 = [DIUpdateLogViewController new];
    r3 = [(id)r1 navigationController];
    if (!r3) goto label_0x370d30;
    r4 = [(id)r1 navigationController];
    r5 = [(id)r4 pushViewController:r2 animated:1];
    goto label_0x370d48;
    r6 = [[UINavigationController alloc] initWithRootViewController:r2];
    r7 = [(id)r6 setModalPresentationStyle:0];
    r8 = [(id)r1 presentViewController:r6 animated:1 completion:0];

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
    r1 = [NSURL URLWithString:@"https://qm.qq.com/q/Ekh9AREtgs"];
    if (!r1) goto label_0x370dcc;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 openURL:r1 options:NSDictionary0__struct completionHandler:0];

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
    r1 = [NSURL URLWithString:@"https://t.me/beans1011"];
    if (!r1) goto label_0x370e40;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 openURL:r1 options:NSDictionary0__struct completionHandler:0];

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
    r1 = [NSURL URLWithString:@"https://t.me/beans0416"];
    if (!r1) goto label_0x370eb4;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 openURL:r1 options:NSDictionary0__struct completionHandler:0];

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
    r2 = [DIDisclaimerViewController new];
    r3 = [(id)r1 navigationController];
    if (!r3) goto label_0x370f5c;
    r4 = [(id)r1 navigationController];
    r5 = [(id)r4 pushViewController:r2 animated:1];
    goto label_0x370f74;
    r6 = [[UINavigationController alloc] initWithRootViewController:r2];
    r7 = [(id)r6 setModalPresentationStyle:0];
    r8 = [(id)r1 presentViewController:r6 animated:1 completion:0];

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
    r2 = [DIDonateSheetViewController new];
    r3 = [(id)r2 setModalPresentationStyle:5];
    r4 = [(id)r2 setModalTransitionStyle:2];
    r5 = [(id)r1 presentViewController:r2 animated:0 completion:0];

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
    r2 = [DAIInsDialogAction actionWithTitle:@"导出插件配置" style:0 handler:&local_0x50];
    r3 = [DAIInsDialogAction actionWithTitle:@"从本地文件恢复" style:1 handler:&local_0x28];
    r4 = [DAIInsDialogAction actionWithTitle:@"恢复全部设置" style:2 handler:&local_0x0];
    r5 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r6 = [NSArray arrayWithObjects:&local_0x80 count:4];
    r7 = [DAITheme presentInsActionsDialogFromViewController:*&local_0x78 symbolName:@"tray.and.arrow.down" title:@"配置备份与恢复" message:@"导出或恢复你的 DYins 个性化配置（不影响双关注记录）" actions:r6];
    if ((*stack_chk_guard) != &local_0x50) goto label_0x3712e4;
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
    r1 = [super viewDidLoad];
    r2 = [self setOverrideUserInterfaceStyle:1];
    r3 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r4 = [self view];
    r5 = [(id)r4 setBackgroundColor:r3];
    r6 = [self view];
    r7 = [(id)r6 bounds];
    r8 = [[UIScrollView alloc] initWithFrame:CGRectMake(d0, d1, d2, 1)];
    self->_scrollView = r8;
    r9 = [self->_scrollView setAutoresizingMask:18];
    r10 = [self->_scrollView setAlwaysBounceVertical:1];
    r11 = [self->_scrollView setContentInsetAdjustmentBehavior:2];
    r12 = [self view];
    r13 = [(id)r12 addSubview:self->_scrollView];
    r14 = [UIView new];
    self->_contentBox = r14;
    r15 = [self->_scrollView addSubview:self->_contentBox];
    r16 = [UIView new];
    self->_topBar = r16;
    r17 = [UIColor colorWithRed:self->_contentBox green:v3 blue:v4 alpha:v5];
    r18 = [self->_topBar setBackgroundColor:r17];
    r19 = [self view];
    r20 = [(id)r19 addSubview:self->_topBar];
    r21 = [UIButton buttonWithType:1];
    self->_backBtn = r21;
    r22 = [self->_backBtn setTitle:@"‹ 返回" forState:0];
    r23 = [UIColor blackColor];
    r24 = [self->_backBtn setTitleColor:r23 forState:0];
    r25 = [UIFont systemFontOfSize:r23 weight:0];
    r26 = [self->_backBtn titleLabel];
    r27 = [(id)r26 setFont:r25];
    r28 = [self->_backBtn addTarget:self action:@selector(handleBack) forControlEvents:64];
    r29 = [self->_topBar addSubview:self->_backBtn];
    r30 = [UILabel new];
    self->_titleLbl = r30;
    r31 = [self->_titleLbl setText:@"免责声明"];
    r32 = [self->_titleLbl setTextAlignment:1];
    r33 = [UIFont systemFontOfSize:1 weight:@selector(handleBack)];
    r34 = [self->_titleLbl setFont:r33];
    r35 = [UIColor blackColor];
    r36 = [self->_titleLbl setTextColor:r35];
    r37 = [self->_topBar addSubview:self->_titleLbl];
    r38 = [self buildContent];
    return;
}

// [0x36e9b4..0x36ea34]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    if (!r2) goto label_0x36ea2c;
    r3 = [self navigationController];
    r4 = [(id)r3 isNavigationBarHidden];
    r5 = [self setPrevNavHidden:r4];
    r6 = [self navigationController];
    r7 = [(id)r6 setNavigationBarHidden:1 animated:viewWillAppear];

label_0x36ea2c: ;
    return;
}

// [0x36ea34..0x36eaa0]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self navigationController];
    if (!r2) goto label_0x36ea98;
    r3 = [self navigationController];
    r4 = [self prevNavHidden];
    r5 = [(id)r3 setNavigationBarHidden:r4 animated:viewWillDisappear];

label_0x36ea98: ;
    return;
}

// [0x36eaa0..0x36ec90]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 safeAreaInsets];
    r7 = [self topBar];
    r8 = [(id)r7 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r9 = [self backBtn];
    r10 = [(id)r9 setFrame:CGRectMake(12, 0.0, 66, d3)];
    r11 = [self titleLbl];
    r12 = [(id)r11 setFrame:CGRectMake(84, 0.0, 66, d3)];
    r13 = [self scrollView];
    r14 = [(id)r13 contentInset];
    if (0.0 != 0.0) goto label_0x36ebf8;
    if (d3 != 0.0) goto label_0x36ebf8;
    if ((d8 + 50) != 32) goto label_0x36ebfc;
    r15 = [self didAlignInitialTop];
    if ((r15 & 1)) goto label_0x36ec88;
    if (d8 <= 0.0) goto label_0x36ec88;
    r16 = [self scrollView];
    r17 = [(id)r16 setContentOffset:v2];
    goto label_0x36ec80;
    r18 = [self scrollView];
    r19 = [(id)r18 setContentInset:v2];
    r20 = [self scrollView];
    r21 = [(id)r20 setScrollIndicatorInsets:v2];
    r22 = [self didAlignInitialTop];
    if ((r22 & 1)) goto label_0x36ec88;
    r23 = [self scrollView];
    r24 = [(id)r23 setContentOffset:v2];
    if (d8 <= 0.0) goto label_0x36ec88;
    r25 = [self setDidAlignInitialTop:1];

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
    r1 = [self navigationController];
    if (!r1) goto label_0x36ed1c;
    r2 = [self navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 < 2) goto label_0x36ed1c;
    r5 = [self navigationController];
    r6 = [(id)r5 popViewControllerAnimated:1];
    return;
    [(id)r5 dismissViewControllerAnimated:1 completion:0];
    return;

label_0x36ed1c: ;
    return;
}

// [0x36ed28..0x36ee44]
- (id)makeCard:(double)makeCard dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v2, v3, v4, v5;
    double d8 = 0.0;
    r1 = [[UIView alloc] initWithFrame:CGRectMake(16, 0.0, (d8 + -32), 60)];
    if (!makeCard) goto label_0x36ed84;
    r2 = [UIColor colorWithRed:makeCard green:dark blue:v4 alpha:v5];
    goto label_0x36ed90;

label_0x36ed84: ;
    r3 = [(id)v0 whiteColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 layer];
    r6 = [(id)r5 setCornerRadius:20];
    r7 = [(id)r1 layer];
    r8 = [(id)r7 setCornerCurve:(*kCACornerCurveContinuous)];
    r9 = [(id)r1 layer];
    r10 = [(id)r9 setBorderWidth:0.5];
    if (!makeCard) goto label_0x36edfc;
    goto label_0x36ee08;

label_0x36edfc: ;

label_0x36ee08: ;
    r11 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r12 = [(id)r11 CGColor];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setBorderColor:r12];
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
    r1 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r2 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [self view];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30);
    if (d10 <= 200) goto label_0x36ef24;
    r7 = UIScreen.mainScreen;
    r8 = [(id)r7 bounds];
    r9 = DY_SDK_CALL(CGRectGetWidth, r8, v30);
    r10 = [self makeCard:0 dark:v3];
    r11 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r12 = [(id)r10 setBackgroundColor:r11];
    r13 = [[UILabel alloc] initWithFrame:CGRectMake(16, 16, 86, 20)];
    r14 = [(id)r13 setText:@"NOTICE · 须知"];
    r15 = [(id)r13 setTextAlignment:1];
    r16 = [UIFont systemFontOfSize:1 weight:v3];
    r17 = [(id)r13 setFont:r16];
    r18 = [UIColor blackColor];
    r19 = [(id)r13 setTextColor:r18];
    r20 = [UIColor whiteColor];
    r21 = [(id)r13 setBackgroundColor:r20];
    r22 = [(id)r13 layer];
    r23 = [(id)r22 setCornerRadius:10];
    r24 = [(id)r13 setClipsToBounds:1];
    r25 = [(id)r10 addSubview:r13];
    r26 = [[UILabel alloc] initWithFrame:CGRectMake(16, 16, 86, 24)];
    r27 = [(id)r26 setText:@"重要须知 — 使用前请完整阅读本声明"];
    r28 = [UIFont systemFontOfSize:@"重要须知 — 使用前请完整阅读本声明" weight:v3];
    r29 = [(id)r26 setFont:r28];
    r30 = [UIColor whiteColor];
    r31 = [(id)r26 setTextColor:r30];
    r32 = [(id)r26 setNumberOfLines:0];
    r33 = [(id)r26 sizeThatFits:0];
    r34 = [(id)r26 setFrame:CGRectMake(16, 16, 86, 24)];
    r35 = [(id)r10 addSubview:r26];
    r36 = [(id)r26 frame];
    r37 = DY_SDK_CALL(CGRectGetMaxY, r36, v30, r26);
    r38 = [[UILabel alloc] initWithFrame:CGRectMake(16, (16 + 8), 86, 40)];
    r39 = [NSMutableParagraphStyle new];
    r40 = [(id)r39 setLineSpacing:r26];
    r41 = [UIFont systemFontOfSize:13.5];
    r42 = [UIColor colorWithWhite:r26 alpha:v3];
    r43 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:(v29 - 0xd0) count:3];
    r44 = [[NSAttributedString alloc] initWithString:@"本扩展是一款面向技术交流与学习研究的实验性工具。使用此工具默认同意免责声明；在开启或继续使用任何功能前，请务必仔细审阅下方各项说明与限制条款。" attributes:r43];
    r45 = [(id)r38 setAttributedText:r44];
    r46 = [(id)r38 setNumberOfLines:0];
    r47 = [(id)r38 sizeThatFits:0];
    r48 = [(id)r26 frame];
    r49 = DY_SDK_CALL(CGRectGetMaxY, r48, v30, 0, r43);
    r50 = [(id)r38 setFrame:CGRectMake(16, (0.84 + 8), 86, (0.84 + 2))];
    r51 = [(id)r10 addSubview:r38];
    r52 = [(id)r38 frame];
    r53 = DY_SDK_CALL(CGRectGetMaxY, r52, v30, r38, r43);
    r54 = [(id)r10 setFrame:CGRectMake(16, 6, 86, (-32 + 18))];
    r55 = [self contentBox];
    r56 = [(id)r55 addSubview:r10];
    r57 = [(id)r10 frame];
    r58 = DY_SDK_CALL(CGRectGetMaxY, r57, v30, r10, r43);
    r59 = [NSMutableParagraphStyle new];
    r60 = [(id)r59 setLineSpacing:r10];
    r61 = [@[@{@"items": @[@"本扩展仅面向 iOS 逆向机制探索、界面渲染研究与个人技术学习用途。", @"插件不收费。普通账号需自行关注两位作者，关注关系由本机核验。", @"当前版本属于阶段性测试产物，仅供短时学习观摩，请于下载安装后 24 小时内自行移除。"], @"num": @"01", @"title": @"一、工具属性与定位"}, @{@"items": @[@"个别界面净化与适配流程会随客户端正常网络通道处理公开数据。", @"使用期间请勿在本扩展相关输入框或交互页面中填写密码、身份证号、银行卡号等任何个人敏感信息。", @"关注关系由抖音提供，核验结果按账号保存在本机。每日公告与更新请求仅提交插件标识及版本，不提交抖音账号或设备标识。反馈与赞助由你主动提交。"], @"num": @"02", @"title": @"二、数据通道与隐私安全"}, @{@"items": @[@"本扩展仅允许在个人非公开环境中用于技术学习、原理研究及功能验证。", @"严禁以任何形式将本扩展用于商业推广、二次贩售或一切营利性活动。", @"严禁利用本扩展从事违反所在国家或地区法律法规的非法行为。", @"严禁借助本扩展实施任何侵犯个人、企业或其他第三方合法权益的操作。"], @"num": @"03", @"title": @"三、合规使用边界"}, @{@"items": @[@"安装、启用或持续使用本扩展，即代表您已充分知悉、理解并无条件接受本声明的全部约定。", @"因下载、配置或运行本扩展而引发的任何直接或间接损失、数据异常或服务变动，开发者均不承担任何赔偿或连带责任。", @"使用者应独立评估并自行承担由使用行为带来的一切技术风险及法律后果。", @"开发者保留在不作预先通知的前提下，随时对本扩展功能进行调整、更新或停止维护的权利。"], @"num": @"04", @"title": @"四、责任豁免与风险说明"}, @{@"items": @[@"本项目始终尊重原客户端及各相关权利方的著作权、商标权及其他受法律保护的知识产权。", @"如发现扩展中存在任何可能涉及权利争议的元素或实现，请权利人及时联系反馈，核实后将第一时间移除处理。"], @"num": @"05", @"title": @"五、知识产权声明"}] countByEnumeratingWithState:&local_0x130 objects:&local_0x250 count:16];
    if (!r61) goto label_0x36f6dc;

label_0x36f2d8: ;

label_0x36f2dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x36f2f4;
    r62 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"items": @[@"本扩展仅面向 iOS 逆向机制探索、界面渲染研究与个人技术学习用途。", @"插件不收费。普通账号需自行关注两位作者，关注关系由本机核验。", @"当前版本属于阶段性测试产物，仅供短时学习观摩，请于下载安装后 24 小时内自行移除。"], @"num": @"01", @"title": @"一、工具属性与定位"}, @{@"items": @[@"个别界面净化与适配流程会随客户端正常网络通道处理公开数据。", @"使用期间请勿在本扩展相关输入框或交互页面中填写密码、身份证号、银行卡号等任何个人敏感信息。", @"关注关系由抖音提供，核验结果按账号保存在本机。每日公告与更新请求仅提交插件标识及版本，不提交抖音账号或设备标识。反馈与赞助由你主动提交。"], @"num": @"02", @"title": @"二、数据通道与隐私安全"}, @{@"items": @[@"本扩展仅允许在个人非公开环境中用于技术学习、原理研究及功能验证。", @"严禁以任何形式将本扩展用于商业推广、二次贩售或一切营利性活动。", @"严禁利用本扩展从事违反所在国家或地区法律法规的非法行为。", @"严禁借助本扩展实施任何侵犯个人、企业或其他第三方合法权益的操作。"], @"num": @"03", @"title": @"三、合规使用边界"}, @{@"items": @[@"安装、启用或持续使用本扩展，即代表您已充分知悉、理解并无条件接受本声明的全部约定。", @"因下载、配置或运行本扩展而引发的任何直接或间接损失、数据异常或服务变动，开发者均不承担任何赔偿或连带责任。", @"使用者应独立评估并自行承担由使用行为带来的一切技术风险及法律后果。", @"开发者保留在不作预先通知的前提下，随时对本扩展功能进行调整、更新或停止维护的权利。"], @"num": @"04", @"title": @"四、责任豁免与风险说明"}, @{@"items": @[@"本项目始终尊重原客户端及各相关权利方的著作权、商标权及其他受法律保护的知识产权。", @"如发现扩展中存在任何可能涉及权利争议的元素或实现，请权利人及时联系反馈，核实后将第一时间移除处理。"], @"num": @"05", @"title": @"五、知识产权声明"}]);

label_0x36f2f4: ;
    r63 = [self makeCard:0 dark:v3];
    r64 = [[UILabel alloc] initWithFrame:CGRectMake(16, 17, 26, 20)];
    r65 = [v8[0] objectForKeyedSubscript:@"num"];
    r66 = [(id)r64 setText:r65];
    r67 = [(id)r64 setTextAlignment:1];
    r68 = [UIFont monospacedDigitSystemFontOfSize:1 weight:v3];
    r69 = [(id)r64 setFont:r68];
    r70 = [UIColor whiteColor];
    r71 = [(id)r64 setTextColor:r70];
    r72 = [UIColor colorWithRed:r70 green:v3 blue:v4 alpha:v5];
    r73 = [(id)r64 setBackgroundColor:r72];
    r74 = [(id)r64 layer];
    r75 = [(id)r74 setCornerRadius:6];
    r76 = [(id)r64 setClipsToBounds:1];
    r77 = [(id)r63 addSubview:r64];
    r78 = [[UILabel alloc] initWithFrame:CGRectMake(6, 16, 26, 22)];
    r79 = [v8[0] objectForKeyedSubscript:@"title"];
    r80 = [(id)r78 setText:r79];
    r81 = [UIFont systemFontOfSize:r79 weight:v3];
    r82 = [(id)r78 setFont:r81];
    r83 = [(id)r78 setTextColor:r1];
    r84 = [(id)r63 addSubview:r78];
    r85 = [[UIView alloc] initWithFrame:CGRectMake(16, 16, 26, 0.5)];
    r86 = [UIColor colorWithWhite:r78 alpha:v3];
    r87 = [(id)r85 setBackgroundColor:r86];
    r88 = [(id)r63 addSubview:r85];
    r89 = [v8[0] objectForKeyedSubscript:@"items"];
    r90 = [(id)r89 countByEnumeratingWithState:&local_0xf0 objects:&local_0x1d0 count:16];
    if (!r90) goto label_0x36f658;

label_0x36f4e8: ;

label_0x36f4ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x36f4fc;
    r91 = DY_SDK_CALL(objc_enumerationMutation, r89);

label_0x36f4fc: ;
    r92 = [[UIView alloc] initWithFrame:CGRectMake(18, (d8 + d10), 4.5, 4.5)];
    r93 = [(id)r92 setBackgroundColor:r3];
    r94 = [(id)r92 layer];
    r95 = [(id)r94 setCornerRadius:2.25];
    r96 = [(id)r63 addSubview:r92];
    r97 = [[UILabel alloc] initWithFrame:CGRectMake(31, (d8 + d10), 4.5, 20)];
    r98 = [(id)r97 setNumberOfLines:0];
    r99 = [UIFont systemFontOfSize:13.5];
    r100 = [NSDictionary dictionaryWithObjects:&local_0x1b8 forKeys:&local_0x1a0 count:3];
    r101 = [[NSAttributedString alloc] initWithString:v8[0] attributes:r100];
    r102 = [(id)r97 setAttributedText:r101];
    r103 = [(id)r97 sizeThatFits:r101];
    r104 = [(id)r97 setFrame:CGRectMake(31, (d8 + d10), 4.5, (13.5 + d9))];
    r105 = [(id)r63 addSubview:r97];
    r106 = [(id)r97 frame];
    r107 = DY_SDK_CALL(CGRectGetMaxY, r106, r97, r100);
    if ((0 + 1) < r90) goto label_0x36f4ec;
    r108 = [(id)r89 countByEnumeratingWithState:&local_0xf0 objects:&local_0x1d0 count:16];
    if (r108) goto label_0x36f4e8;
    goto label_0x36f660;

label_0x36f658: ;
    r109 = [(id)r63 setFrame:CGRectMake(16, d1, d2, d3)];
    r110 = [self contentBox];
    r111 = [(id)r110 addSubview:r63];
    r112 = [(id)r63 frame];
    r113 = DY_SDK_CALL(CGRectGetMaxY, r112, r63);
    if ((v8[0] + 1) < r61) goto label_0x36f2dc;
    r114 = [@[@{@"items": @[@"本扩展仅面向 iOS 逆向机制探索、界面渲染研究与个人技术学习用途。", @"插件不收费。普通账号需自行关注两位作者，关注关系由本机核验。", @"当前版本属于阶段性测试产物，仅供短时学习观摩，请于下载安装后 24 小时内自行移除。"], @"num": @"01", @"title": @"一、工具属性与定位"}, @{@"items": @[@"个别界面净化与适配流程会随客户端正常网络通道处理公开数据。", @"使用期间请勿在本扩展相关输入框或交互页面中填写密码、身份证号、银行卡号等任何个人敏感信息。", @"关注关系由抖音提供，核验结果按账号保存在本机。每日公告与更新请求仅提交插件标识及版本，不提交抖音账号或设备标识。反馈与赞助由你主动提交。"], @"num": @"02", @"title": @"二、数据通道与隐私安全"}, @{@"items": @[@"本扩展仅允许在个人非公开环境中用于技术学习、原理研究及功能验证。", @"严禁以任何形式将本扩展用于商业推广、二次贩售或一切营利性活动。", @"严禁利用本扩展从事违反所在国家或地区法律法规的非法行为。", @"严禁借助本扩展实施任何侵犯个人、企业或其他第三方合法权益的操作。"], @"num": @"03", @"title": @"三、合规使用边界"}, @{@"items": @[@"安装、启用或持续使用本扩展，即代表您已充分知悉、理解并无条件接受本声明的全部约定。", @"因下载、配置或运行本扩展而引发的任何直接或间接损失、数据异常或服务变动，开发者均不承担任何赔偿或连带责任。", @"使用者应独立评估并自行承担由使用行为带来的一切技术风险及法律后果。", @"开发者保留在不作预先通知的前提下，随时对本扩展功能进行调整、更新或停止维护的权利。"], @"num": @"04", @"title": @"四、责任豁免与风险说明"}, @{@"items": @[@"本项目始终尊重原客户端及各相关权利方的著作权、商标权及其他受法律保护的知识产权。", @"如发现扩展中存在任何可能涉及权利争议的元素或实现，请权利人及时联系反馈，核实后将第一时间移除处理。"], @"num": @"05", @"title": @"五、知识产权声明"}] countByEnumeratingWithState:&local_0x130 objects:&local_0x250 count:16];
    if (r114) goto label_0x36f2d8;

label_0x36f6dc: ;
    r115 = [self makeCard:0 dark:v3];
    r116 = [(id)r115 layer];
    r117 = [(id)r116 setBorderWidth:1];
    r118 = [UIColor colorWithWhite:0 alpha:v3];
    r119 = [(id)r118 CGColor];
    r120 = [(id)r115 layer];
    r121 = [(id)r120 setBorderColor:r119];
    r122 = [[UILabel alloc] initWithFrame:CGRectMake(16, 16, d2, 22)];
    r123 = [(id)r122 setText:@"特别提醒 — 请严格遵守 24 小时体验时限"];
    r124 = [UIFont systemFontOfSize:@"特别提醒 — 请严格遵守 24 小时体验时限" weight:v3];
    r125 = [(id)r122 setFont:r124];
    r126 = [(id)r122 setTextColor:r1];
    r127 = [(id)r122 setNumberOfLines:0];
    r128 = [(id)r122 sizeThatFits:0];
    r129 = [(id)r122 setFrame:CGRectMake(16, 16, d2, 22)];
    r130 = [(id)r115 addSubview:r122];
    r131 = [(id)r122 frame];
    r132 = DY_SDK_CALL(CGRectGetMaxY, r131, r122);
    r133 = [[UILabel alloc] initWithFrame:CGRectMake(16, (16 + 8), d2, 20)];
    r134 = [(id)r133 setNumberOfLines:0];
    r135 = [UIFont systemFontOfSize:13.5];
    r136 = [NSDictionary dictionaryWithObjects:&local_0x188 forKeys:&local_0x170 count:3];
    r137 = [[NSAttributedString alloc] initWithString:@"使用此工具默认同意免责声明。本工具仅作短期学习验证之用，请在安装体验满 24 小时前主动卸载清理，感谢理解与配合。" attributes:r136];
    r138 = [(id)r133 setAttributedText:r137];
    r139 = [(id)r133 sizeThatFits:r137];
    r140 = [(id)r122 frame];
    r141 = DY_SDK_CALL(CGRectGetMaxY, r140, r137, r136);
    r142 = [(id)r133 setFrame:CGRectMake(16, (13.5 + 8), d2, (13.5 + d9))];
    r143 = [(id)r115 addSubview:r133];
    r144 = [(id)r133 frame];
    r145 = DY_SDK_CALL(CGRectGetMaxY, r144, r133, r136);
    r146 = [(id)r115 setFrame:CGRectMake(16, 16, d2, (16 + 16))];
    r147 = [self contentBox];
    r148 = [(id)r147 addSubview:r115];
    r149 = [(id)r115 frame];
    r150 = DY_SDK_CALL(CGRectGetMaxY, r149, r115, r136);
    r151 = [self contentBox];
    r152 = [(id)r151 setFrame:CGRectMake(0.0, 0.0, d2, (16 + 16))];
    r153 = [self scrollView];
    r154 = [(id)r153 setContentSize:r115];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x36f980;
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

// [0x36facc..0x36fb00]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
