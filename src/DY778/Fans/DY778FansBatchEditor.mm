// ============================================================================
//  DY778FansBatchEditor.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansBatchEditor : UIViewController
//  Layout    : Binary Class @ 0x884300 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 14 methods, 12 helper/hook funcs
//  Pref Keys : DY778.fans.library.profiles.v1, DY778.fans.library.v1
//  Class Refs: DAITheme, NSArray, NSCharacterSet, NSDate, NSDictionary, NSError, NSLayoutConstraint, NSMutableArray (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2377a8..0x2378f0] // Keys: DY778.fans.library.profiles.v1 | Refs: NSDictionary, NSUserDefaults
DYVal hook_or_fn_0x2377a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v1, v30;
    r1 = hook_or_fn_0x237a40(arg1, arg1, v30, arg3);
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, v30, arg3);
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 dictionaryForKey:@"DY778.fans.library.profiles.v1"];
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"DY778.fans.library.profiles.v1", arg3);
    if (!(r6 & 1)) goto label_0x237844;
    r7 = hook_or_fn_0x237a8c(arg1, r5, @"DY778.fans.library.profiles.v1", arg3);
    r8 = [(id)r4 objectForKeyedSubscript:r7];
    goto label_0x237848;

label_0x237844: ;

label_0x237848: ;
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x237884;
    r11 = hook_or_fn_0x237ac4(arg0, r9);
    r12 = [0 objectForKeyedSubscript:r11];
    goto label_0x237888;

label_0x237884: ;

label_0x237888: ;
    r13 = [NSDictionary class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r13);
    if (!(r14 & 1)) goto label_0x2378b4;
    r15 = hook_or_fn_0x237328(0, r13);
    goto label_0x2378b8;

label_0x2378b4: ;
    r16 = DY_SDK_CALL(objc_sync_exit, r1);
    return 0;
    goto label_0x2378e8;
    goto label_0x2378e8;
    r17 = DY_SDK_CALL(objc_sync_exit, r1);
    r18 = __Unwind_Resume(0);

label_0x2378b8: ;
label_0x2378e8: ;
    return (DYVal)DYVal();
}

// [0x2378f0..0x2379e0] // Refs: NSDictionary
DYVal hook_or_fn_0x2378f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x237960;
    r3 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r4 = hook_or_fn_0x246c80(r3, r1, @"uid", arg3);
    if (!r4) goto label_0x237960;
    r5 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r6 = hook_or_fn_0x246c80(r5, r1, @"uid", arg3);
    if (!r6) goto label_0x237978;
    goto label_0x237998;

label_0x237960: ;
    return 0;
    r7 = [(id)arg0 objectForKeyedSubscript:@"secUID"];
    r8 = hook_or_fn_0x246ce8(r7, @"secUID");
    if (!r8) goto label_0x2379a8;
    r9 = hook_or_fn_0x23ea8c(arg0, arg1, @"secUID");
    goto label_0x237964;
    r10 = [(id)arg0 objectForKeyedSubscript:@"handle"];
    r11 = hook_or_fn_0x246b88(r10, arg1, @"handle");
    r12 = hook_or_fn_0x240a58(arg1, r11, @"handle");
    goto label_0x237964;

label_0x237964: ;
label_0x237978: ;
label_0x237998: ;
label_0x2379a8: ;
    return (DYVal)DYVal();
}

// [0x2379e0..0x237a40] // Refs: NSNumber
DYVal hook_or_fn_0x2379e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x237a30;
    r3 = [(id)arg0 doubleValue];
    return arg0;

label_0x237a30: ;
    return (DYVal)DYVal();
}

// [0x237a40..0x237a8c]
DYVal hook_or_fn_0x237a40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e468 != -1) goto label_0x237a74;

label_0x237a5c: ;
    return g_data_0x88e460;

label_0x237a74: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88e468, __global_block_0x237bd4);
    goto label_0x237a5c;
    return (DYVal)DYVal();
}

// [0x237a8c..0x237ac4]
DYVal hook_or_fn_0x237a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x246c80(arg0, arg1, arg2, arg3);
    return ((r1 != 0) ? arg0 : @"signed-out");
}

// [0x237ac4..0x237bd4]
DYVal hook_or_fn_0x237ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    r1 = [(id)arg0 objectForKeyedSubscript:@"handle"];
    r2 = hook_or_fn_0x2372b0(r1, 64, @"handle", arg3);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x237b2c;
    r4 = [(id)r2 lowercaseString];
    goto label_0x237ba0;
    r5 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r6 = hook_or_fn_0x246c80(r5, 64, @"uid", arg3);
    if (!r6) goto label_0x237b68;
    r7 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    goto label_0x237ba0;
    r8 = [(id)arg0 objectForKeyedSubscript:@"secUID"];
    r9 = hook_or_fn_0x246ce8(r8, 64, @"secUID", arg3);
    if (!r9) goto label_0x237bc8;
    r10 = [(id)arg0 objectForKeyedSubscript:@"secUID"];

label_0x237ba0: ;
    r11 = [(id)v0 stringByAppendingString:r10];
    return r11;

label_0x237bc8: ;
    goto label_0x237bb4;

label_0x237b2c: ;
label_0x237b68: ;
label_0x237bb4: ;
    return (DYVal)DYVal();
}

// [0x237bd4..0x237c00] // GlobalBlock struct @ 0x7440d0 | Refs: NSObject
DYVal __global_block_invoke_0x237bd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSObject new];
    g_data_0x88e460 = r1;
    return g_data_0x88e460;
}

// [0x237c00..0x237ddc] // Keys: DY778.fans.library.v1 | Refs: NSArray, NSDictionary, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x237c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v1, v30, v8;
    r1 = hook_or_fn_0x237a40(arg0, v30, arg2, arg3);
    r2 = DY_SDK_CALL(objc_sync_enter, r1, v30, arg2, arg3);
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 dictionaryForKey:@"DY778.fans.library.v1"];
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"DY778.fans.library.v1", arg3);
    if (!(r6 & 1)) goto label_0x237c90;
    r7 = hook_or_fn_0x237a8c(arg0, r5, @"DY778.fans.library.v1", arg3);
    r8 = [(id)r4 objectForKeyedSubscript:r7];
    goto label_0x237c94;

label_0x237c90: ;

label_0x237c94: ;
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x237cc8;
    r11 = hook_or_fn_0x236a18(0, 0);
    goto label_0x237cd0;
    r12 = DY_SDK_CALL(objc_sync_exit, r1, 0);
    if (0) goto label_0x237d08;
    if (g_data_0x88e478 != -1) goto label_0x237dac;

label_0x237cf4: ;

label_0x237d08: ;
    r13 = [((g_data_0x88e470 == 0) ? NSArray0__struct : g_data_0x88e470) count];
    r14 = [NSMutableArray arrayWithCapacity:r13];
    r15 = [((g_data_0x88e470 == 0) ? NSArray0__struct : g_data_0x88e470) countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r15) goto label_0x237d84;

label_0x237d3c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x237d4c;
    r16 = DY_SDK_CALL(objc_enumerationMutation, ((g_data_0x88e470 == 0) ? NSArray0__struct : g_data_0x88e470));
    r17 = hook_or_fn_0x237390((*v8)[0], arg0);
    if (!r17) goto label_0x237d6c;
    r18 = [(id)r14 addObject:r17];
    if ((0 + 1) < r15) goto label_0x237d40;
    r19 = [((g_data_0x88e470 == 0) ? NSArray0__struct : g_data_0x88e470) countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r19) goto label_0x237d3c;
    r20 = [(id)r14 copy];
    if ((*stack_chk_guard) != (*v8)) goto label_0x237dc4;
    return r20;

label_0x237dac: ;
    r21 = DY_SDK_CALL(dispatch_once, 0x88e478, __global_block_0x237ddc);
    goto label_0x237cf4;

label_0x237dc4: ;
    goto label_0x237dcc;
    r22 = DY_SDK_CALL(objc_sync_exit, r14);
    goto label_0x237dd8;
    r23 = __Unwind_Resume(r22);

label_0x237cc8: ;
label_0x237cd0: ;
label_0x237d40: ;
label_0x237d4c: ;
label_0x237d6c: ;
label_0x237d84: ;
label_0x237dcc: ;
label_0x237dd8: ;
    return (DYVal)DYVal();
}

// [0x237ddc..0x237f9c] // GlobalBlock struct @ 0x7440f0 | Refs: NSDictionary, NSMutableArray
DYVal __global_block_invoke_0x237ddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50, local_0x70, local_0x90;
    DYVal stack_chk_guard, v1, v8;
    r1 = [NSMutableArray array];
    r2 = [@"陈泽 9896719.\n活着不玩不如死 76084627741\n陈泽陈泽 woaihualai666\n旭旭宝宝 renyixu1989\n陈伯全能王 keyis153\n陈伯小号 FF9985521\n刘回 848686939\n迪士尼在逃公主 60829777\n斩虍 5152963\n吕德华 dehua66888\n阿哲 y522893\n林思琪 852703780\n三斤 o333\n皮皮朱 yiyizhu1031\n孙恩盛 xc72300\n小软日记 xiaoruanriji\n斤宝317 Tx0317888\n余泽 323byb\n迅猛龙 Yoursisterrp\n王不染 5453940\n贝儿 ntt989898\n来福 68745005332\n花小龙 huaxiaoze530\n大哥远 zd1833232711\n何秋亊 hzspyy\n开心元元 KXyy12345678\n喵小莎 meishasha0525\n姜添 40198586290\ncoke老师 Ccoke\n户外发 huwaifa168\n云福晋 5200nono\n惠子 sh61610827\n龙浩天 hotan2029\n王浩宇 Whys010821\n索图 GaoGongZi888\nHangHang HHang02\n昊天 32707556121qu\n金铲铲小叶 yeziyYX\n克烈 kelie329157\n红豆 502hongdou\n白泽 66611144541\n沙子哥 ylxsz2001\n骚男 196343414\n张大仙 Big688xian\nPDD pdd_liumou101\nUZI uzijzh970405\n姿态 1311600154\n一条小团团 tuantuanxhchibb\n呆妹儿小霸王 d92000\n沫子 Mozz36D\n茄子 Bigqiezi\n天赐 tianci775\n大司马 NICE6666NS\n疯狂小杨哥 6182390\n李佳琦 people\n董宇辉 1076554100\n广东夫妇 AresCheng\npapi酱 27213480170\n张百乔 zbq960921\n刘畊宏 lghfeiyoukakadia\n涂磊 189251310\n猴哥说车 hougeshuoche\n郭有才 51192723700\n唐艺 Baobao102\n听泉赏宝 1676336575\n木森 MS1407\n" componentsSeparatedByString:@"\n"];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r3) goto label_0x237f5c;

label_0x237e48: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x237e58;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] rangeOfString:@" " options:4];
    if (r5 == 9223372036854775807) goto label_0x237f44;
    r6 = [(*v8)[0] substringToIndex:r5];
    r7 = [(*v8)[0] substringFromIndex:(r5 + v1)];
    r8 = [(id)r7 lowercaseString];
    r9 = [@"builtin:" stringByAppendingString:r8];
    r10 = [NSDictionary dictionaryWithObjects:&local_0x70 forKeys:&local_0x50 count:4];
    r11 = [(id)r1 addObject:r10];
    if ((0 + 1) < r3) goto label_0x237e4c;
    r12 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r12) goto label_0x237e48;
    r13 = hook_or_fn_0x236a18(r1, 0, &local_0x10, &local_0x90);
    g_data_0x88e470 = r13;
    if ((*stack_chk_guard) != g_data_0x88e470) goto label_0x237f98;
    return r1;

label_0x237f98: ;

label_0x237e4c: ;
label_0x237e58: ;
label_0x237f44: ;
label_0x237f5c: ;
    return (DYVal)DYVal();
}

// [0x237f9c..0x2381d4] // Refs: NSDate, NSDictionary, NSError, NSString
DYVal hook_or_fn_0x237f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x2377a8(arg0, arg1, arg2, v30);
    r2 = [NSDate date];
    r3 = [(id)r2 timeIntervalSince1970];
    r4 = [(id)r1 objectForKeyedSubscript:@"failureTime"];
    r5 = hook_or_fn_0x2379e0(r4, arg1, @"failureTime", v30);
    r6 = [(id)r1 objectForKeyedSubscript:@"failure"];
    r7 = [NSString class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"failure", v30);
    if (!(r8 & 1)) goto label_0x2380e0;
    if ((d8 - d9) < 0.0) goto label_0x2380e0;
    if ((d8 - d9) <= 900) goto label_0x2380e4;
    r9 = [(id)r1 objectForKeyedSubscript:@"failure"];
    r10 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r11 = [NSError errorWithDomain:@"DY778Fans" code:429 userInfo:r10];
    *arg2 = r11;
    goto label_0x238194;

label_0x2380e4: ;
    r12 = [(id)r1 objectForKeyedSubscript:@"time"];
    r13 = hook_or_fn_0x2379e0(r12, @"time");
    if ((d8 - d0) > 0.0) goto label_0x23819c;
    if ((d8 - d0) >= 86400) goto label_0x23819c;
    r14 = [(id)r1 objectForKeyedSubscript:@"person"];
    r15 = [NSDictionary class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"person");
    if (!(r16 & 1)) goto label_0x238190;
    r17 = [(id)r1 objectForKeyedSubscript:@"person"];
    r18 = hook_or_fn_0x2378f0(arg0, r17, @"person");
    if (!r18) goto label_0x238198;
    r19 = hook_or_fn_0x237390(arg0, arg1, @"person");
    goto label_0x23819c;

label_0x238190: ;

label_0x238194: ;

label_0x238198: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2381d0;
    return 0;

label_0x2381d0: ;

label_0x2380e0: ;
label_0x23819c: ;
    return (DYVal)DYVal();
}

// [0x2381d4..0x2386d0] // Keys: DY778.fans.library.profiles.v1 | Refs: NSDate, NSDictionary, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x2381d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x40, local_0x88, local_0xb0;
    DYVal stack_chk_guard, v0, v1, v2, v3, v8;
    double d0 = 0.0;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x238670;
    if (!arg2) goto label_0x238240;
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x238670;
    r5 = hook_or_fn_0x23e2a8(arg2, r3, arg2, arg3);
    if (!r5) goto label_0x238670;

label_0x238240: ;
    r6 = hook_or_fn_0x237ac4(arg0);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x23866c;
    if (!arg3) goto label_0x23827c;
    r8 = [(id)arg3 code];
    if (r8 == -0x3e7) goto label_0x23866c;
    if (r5) goto label_0x238280;
    goto label_0x238290;

label_0x23827c: ;
    if (!r5) goto label_0x23866c;
    r9 = hook_or_fn_0x2378f0(arg0, r5);
    if (!r9) goto label_0x23866c;

label_0x238290: ;
    r10 = hook_or_fn_0x237a40();
    r11 = DY_SDK_CALL(objc_sync_enter, r10);
    r12 = NSUserDefaults.standardUserDefaults;
    r13 = [(id)r12 dictionaryForKey:@"DY778.fans.library.profiles.v1"];
    r14 = [NSDictionary class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, @"DY778.fans.library.profiles.v1");
    if (!(r15 & 1)) goto label_0x2382f8;
    r16 = [(id)r13 mutableCopy];
    goto label_0x238308;

label_0x2382f8: ;
    r17 = [NSMutableDictionary dictionary];

label_0x238308: ;
    r18 = hook_or_fn_0x237a8c(arg1);
    r19 = [(id)v0 objectForKeyedSubscript:r18];
    r20 = [NSDictionary class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20, r18);
    if (!(r21 & 1)) goto label_0x238354;
    r22 = [(id)r19 mutableCopy];
    goto label_0x238364;

label_0x238354: ;
    r23 = [NSMutableDictionary dictionary];

label_0x238364: ;
    r24 = [(id)v0 objectForKeyedSubscript:r6];
    r25 = [NSDictionary class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, r6);
    if (!(r26 & 1)) goto label_0x2383b8;
    r27 = [(id)v0 objectForKeyedSubscript:r6];
    r28 = [(id)r27 mutableCopy];
    goto label_0x2383d0;

label_0x2383b8: ;
    r29 = [1[0xcf8] dictionary];
    if (!1) goto label_0x23846c;
    r30 = hook_or_fn_0x237328(r5);
    r31 = [(id)r29 setObject:r30 forKeyedSubscript:@"person"];
    r32 = [NSDate date];
    r33 = [(id)r32 timeIntervalSince1970];
    r34 = [NSNumber numberWithDouble:d0];
    r35 = [(id)r29 setObject:r34 forKeyedSubscript:@"time"];
    r36 = [(id)r29 removeObjectForKey:@"failure"];
    r37 = [(id)r29 removeObjectForKey:@"failureTime"];
    goto label_0x2384e4;

label_0x23846c: ;
    r38 = [(id)arg3 localizedDescription];
    r39 = [(id)r29 setObject:((r38 == 0) ? @"暂未取得主播资料，稍后再试。" : r38) forKeyedSubscript:@"failure"];
    r40 = [NSDate date];
    r41 = [(id)r40 timeIntervalSince1970];
    r42 = [NSNumber numberWithDouble:d0];
    r43 = [(id)r29 setObject:r42 forKeyedSubscript:@"failureTime"];

label_0x2384e4: ;
    r44 = [(id)v0 setObject:v2 forKeyedSubscript:v3];
    r45 = [(id)v0 count];
    if (r45 < 0x191) goto label_0x23858c;
    r46 = [(id)v0 allKeys];
    r47 = [(id)r46 sortedArrayUsingComparator:&local_0x88];
    r48 = [(id)v0 count];
    if (r48 ls 0x190) goto label_0x238584;
    r49 = [(id)r47 objectAtIndexedSubscript:0];
    r50 = [(id)v0 removeObjectForKey:r49];
    goto label_0x238554;
    r51 = [(id)v0 setObject:v0 forKeyedSubscript:r18];
    r52 = [(id)v0 count];
    if (r52 < 9) goto label_0x238620;
    r53 = [(id)v0 allKeys];
    r54 = [(id)r53 copy];
    r55 = [(id)r54 countByEnumeratingWithState:&local_0x40 objects:&local_0xb0 count:16];
    if (!r55) goto label_0x23861c;

label_0x2385d0: ;
    if ((*v8) == g_data_0x2386d0) goto label_0x2385e0;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);
    r57 = [(*v8)[0] isEqual:r18];
    if ((r57 & 1)) goto label_0x238604;
    r58 = [(id)v0 count];
    if (r58 < 9) goto label_0x238604;
    r59 = [(id)v0 removeObjectForKey:(*v8)[0]];
    if ((0 + 1) < r55) goto label_0x2385d4;
    r60 = [(id)r54 countByEnumeratingWithState:&local_0x40 objects:&local_0xb0 count:16];
    if (r60) goto label_0x2385d0;
    r61 = NSUserDefaults.standardUserDefaults;
    r62 = [(id)r61 setObject:v0 forKey:@"DY778.fans.library.profiles.v1"];
    r63 = DY_SDK_CALL(objc_sync_exit, r10, v0, @"DY778.fans.library.profiles.v1");
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x238690;
    return arg0;

label_0x238690: ;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386c4;
    goto label_0x2386cc;
    r64 = DY_SDK_CALL(objc_sync_exit, r10);
    r65 = __Unwind_Resume(v0);

label_0x238280: ;
label_0x2383d0: ;
label_0x238554: ;
label_0x238584: ;
label_0x23858c: ;
label_0x2385d4: ;
label_0x2385e0: ;
label_0x238604: ;
label_0x23861c: ;
label_0x238620: ;
label_0x23866c: ;
label_0x238670: ;
label_0x2386c4: ;
label_0x2386cc: ;
    return (DYVal)DYVal();
}

// [0x2386d0..0x238834] // Refs: NSNumber
DYVal hook_or_fn_0x2386d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    double d0 = 0.0;
    r1 = [arg0[0x20] objectForKeyedSubscript:arg1];
    r2 = hook_or_fn_0x2465d8(r1, @"time", arg1, v30);
    r3 = hook_or_fn_0x2379e0(r2, @"time", arg1, v30);
    r4 = [arg0[0x20] objectForKeyedSubscript:arg1];
    r5 = hook_or_fn_0x2465d8(r4, @"failureTime", arg1, v30);
    r6 = hook_or_fn_0x2379e0(r5, @"failureTime", arg1, v30);
    r7 = [arg0[0x20] objectForKeyedSubscript:arg2];
    r8 = hook_or_fn_0x2465d8(r7, @"time", arg2, v30);
    r9 = hook_or_fn_0x2379e0(r8, @"time", arg2, v30);
    r10 = [arg0[0x20] objectForKeyedSubscript:arg2];
    r11 = hook_or_fn_0x2465d8(r10, @"failureTime", arg2, v30);
    r12 = hook_or_fn_0x2379e0(r11, @"failureTime", arg2, v30);
    r13 = [NSNumber numberWithDouble:d0];
    r14 = [NSNumber numberWithDouble:d0];
    r15 = [(id)r13 compare:r14];
    return r15;
}

#pragma mark - @implementation DY778FansBatchEditor

@implementation DY778FansBatchEditor

// [0x238834..0x239394]
- (void)viewDidLoad {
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
    DYVal stack_chk_guard, v29;
    r1 = [super viewDidLoad];
    r2 = [self setTitle:@"批量添加主播"];
    r3 = [DAITheme applyAmberStyleToViewController:self];
    r4 = [DAITheme canvasBg];
    r5 = [self view];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [DAITheme makeTopBarPillButtonWithTitle:@"添加" target:self action:@selector(add)];
    r8 = [NSArray arrayWithObjects:(v29 - 0x78) count:1];
    r9 = [DAITheme buildDYinsTopBarForViewController:self title:@"批量添加主播" rightButtons:r8];
    r10 = [self setTopBar:r9];
    r11 = [self view];
    r12 = [self topBar];
    r13 = [(id)r11 addSubview:r12];
    r14 = [[UISegmentedControl alloc] initWithItems:@[@"抖音号 / 链接", @"用户 UID"]];
    r15 = [self setInputMode:r14];
    r16 = [self inputMode];
    r17 = [(id)r16 setSelectedSegmentIndex:0];
    r18 = [self inputMode];
    r19 = [(id)r18 setTranslatesAutoresizingMaskIntoConstraints:0];
    r20 = [self view];
    r21 = [self inputMode];
    r22 = [(id)r20 addSubview:r21];
    r23 = [[UILabel alloc] init];
    r24 = [(id)r23 setText:@"一行一个，支持抖音号、UID 或主页链接"];
    r25 = [UIFont systemFontOfSize:@"一行一个，支持抖音号、UID 或主页链接" weight:@"批量添加主播"];
    r26 = [(id)r23 setFont:r25];
    r27 = [DAITheme secondaryText];
    r28 = [(id)r23 setTextColor:r27];
    r29 = [(id)r23 setTranslatesAutoresizingMaskIntoConstraints:0];
    r30 = [self view];
    r31 = [(id)r30 addSubview:r23];
    r32 = [UITextView new];
    r33 = [self setInput:r32];
    r34 = [self input];
    r35 = [(id)r34 setTranslatesAutoresizingMaskIntoConstraints:0];
    r36 = [DAITheme cardBg];
    r37 = [self input];
    r38 = [(id)r37 setBackgroundColor:r36];
    r39 = [DAITheme primaryText];
    r40 = [self input];
    r41 = [(id)r40 setTextColor:r39];
    r42 = [DAITheme monoAccentBg];
    r43 = [self input];
    r44 = [(id)r43 setTintColor:r42];
    r45 = [UIFont systemFontOfSize:r42 weight:@"批量添加主播"];
    r46 = [self input];
    r47 = [(id)r46 setFont:r45];
    r48 = [self input];
    r49 = [(id)r48 setAutocorrectionType:1];
    r50 = [self input];
    r51 = [(id)r50 setAutocapitalizationType:0];
    r52 = [self input];
    r53 = [(id)r52 setTextContainerInset:0];
    r54 = [self input];
    r55 = [(id)r54 layer];
    r56 = [(id)r55 setCornerRadius:16];
    r57 = [self input];
    r58 = [(id)r57 layer];
    r59 = [(id)r58 setCornerCurve:(*kCACornerCurveContinuous)];
    r60 = [self input];
    r61 = [(id)r60 layer];
    r62 = [(id)r61 setBorderWidth:0.5];
    r63 = [DAITheme separatorColor];
    r64 = [(id)r63 CGColor];
    r65 = [self input];
    r66 = [(id)r65 layer];
    r67 = [(id)r66 setBorderColor:r64];
    r68 = [self view];
    r69 = [self input];
    r70 = [(id)r68 addSubview:r69];
    r71 = [self topBar];
    r72 = [(id)r71 topAnchor];
    r73 = [self view];
    r74 = [(id)r73 topAnchor];
    r75 = [(id)r72 constraintEqualToAnchor:r74];
    r76 = [self topBar];
    r77 = [(id)r76 leadingAnchor];
    r78 = [self view];
    r79 = [(id)r78 leadingAnchor];
    r80 = [(id)r77 constraintEqualToAnchor:r79];
    r81 = [self topBar];
    r82 = [(id)r81 trailingAnchor];
    r83 = [self view];
    r84 = [(id)r83 trailingAnchor];
    r85 = [(id)r82 constraintEqualToAnchor:r84];
    r86 = [self topBar];
    r87 = [(id)r86 bottomAnchor];
    r88 = [self view];
    r89 = [(id)r88 safeAreaLayoutGuide];
    r90 = [(id)r89 topAnchor];
    r91 = [(id)r87 constraintEqualToAnchor:r90 constant:@"批量添加主播"];
    r92 = [self inputMode];
    r93 = [(id)r92 topAnchor];
    r94 = [self topBar];
    r95 = [(id)r94 bottomAnchor];
    r96 = [(id)r93 constraintEqualToAnchor:r95 constant:@"批量添加主播"];
    r97 = [self inputMode];
    r98 = [(id)r97 leadingAnchor];
    r99 = [self view];
    r100 = [(id)r99 leadingAnchor];
    r101 = [(id)r98 constraintEqualToAnchor:r100 constant:@"批量添加主播"];
    r102 = [self inputMode];
    r103 = [(id)r102 trailingAnchor];
    r104 = [self view];
    r105 = [(id)r104 trailingAnchor];
    r106 = [(id)r103 constraintEqualToAnchor:r105 constant:@"批量添加主播"];
    r107 = [self inputMode];
    r108 = [(id)r107 heightAnchor];
    r109 = [(id)r108 constraintEqualToConstant:r105];
    r110 = [(id)r23 topAnchor];
    r111 = [self inputMode];
    r112 = [(id)r111 bottomAnchor];
    r113 = [(id)r110 constraintEqualToAnchor:r112 constant:@"批量添加主播"];
    r114 = [(id)r23 leadingAnchor];
    r115 = [self inputMode];
    r116 = [(id)r115 leadingAnchor];
    r117 = [(id)r114 constraintEqualToAnchor:r116 constant:@"批量添加主播"];
    r118 = [(id)r23 trailingAnchor];
    r119 = [self inputMode];
    r120 = [(id)r119 trailingAnchor];
    r121 = [(id)r118 constraintEqualToAnchor:r120];
    r122 = [self input];
    r123 = [(id)r122 topAnchor];
    r124 = [(id)r23 bottomAnchor];
    r125 = [(id)r123 constraintEqualToAnchor:r124 constant:@"批量添加主播"];
    r126 = [self input];
    r127 = [(id)r126 leadingAnchor];
    r128 = [self inputMode];
    r129 = [(id)r128 leadingAnchor];
    r130 = [(id)r127 constraintEqualToAnchor:r129];
    r131 = [self input];
    r132 = [(id)r131 trailingAnchor];
    r133 = [self inputMode];
    r134 = [(id)r133 trailingAnchor];
    r135 = [(id)r132 constraintEqualToAnchor:r134];
    r136 = [self input];
    r137 = [(id)r136 bottomAnchor];
    r138 = [self view];
    r139 = [(id)r138 safeAreaLayoutGuide];
    r140 = [(id)r139 bottomAnchor];
    r141 = [(id)r137 constraintEqualToAnchor:r140 constant:@"批量添加主播"];
    r142 = [NSArray arrayWithObjects:(v29 - 0xf0) count:15];
    r143 = [NSLayoutConstraint activateConstraints:r142];
    r144 = NSNotificationCenter.defaultCenter;
    r145 = [(id)r144 addObserver:self selector:@selector(keyboard:) name:(*UIKeyboardWillChangeFrameNotification) object:0];
    if ((*stack_chk_guard) != UIKeyboardWillChangeFrameNotification) goto label_0x239390;
    return;

label_0x239390: ;
    return;
}

// [0x239394..0x2393e0]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    return;
}

// [0x2393e0..0x239430]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x239430..0x239530]
- (void)keyboard:(id)keyboard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, v30;
    r1 = [self view];
    r2 = [keyboard userInfo];
    r3 = [(id)r2 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r4 = [(id)r3 CGRectValue];
    r5 = [(id)r1 convertRect:0 fromView:v3];
    r6 = [self input];
    r7 = [(id)r6 frame];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r7, v30, 0);
    r9 = DY_SDK_CALL(CGRectGetMinY, r8, v30, 0);
    r10 = [self input];
    r11 = [(id)r10 setContentInset:0];
    r12 = [self input];
    r13 = [(id)r12 contentInset];
    r14 = [self input];
    r15 = [(id)r14 setScrollIndicatorInsets:0];
    return;
}

// [0x239530..0x2399f0]
- (void)add {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x40, local_0x48, local_0x50, local_0x68, local_0x80;
    DYVal stack_chk_guard, v1, v29, v8;
    r1 = [self input];
    r2 = [(id)r1 text];
    r3 = [self inputMode];
    r4 = [(id)r3 selectedSegmentIndex];
    r5 = [NSMutableArray new];
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r6);
    if (!(r7 & 1)) goto label_0x2395a8;
    r8 = [(id)r2 length];
    if (r8 ls 0x40000) goto label_0x239608;

label_0x2395a8: ;
    r9 = [NSDictionary dictionaryWithObjects:&local_0x80 forKeys:(v29 - 0xa0) count:1];
    r10 = [NSError errorWithDomain:@"DY778FansBatch" code:400 userInfo:r9];
    goto label_0x2398f8;

label_0x239608: ;
    r11 = [NSCharacterSet newlineCharacterSet];
    r12 = [(id)r2 componentsSeparatedByCharactersInSet:r11];
    r13 = [(id)r12 countByEnumeratingWithState:(v29 - 0xa0) objects:&local_0x80 count:16];
    if (!r13) goto label_0x239860;

label_0x239670: ;

label_0x239674: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x239684;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x239684: ;
    r15 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r16 = [v8[0] stringByTrimmingCharactersInSet:r15];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x2397d4;
    r18 = [(id)r16 rangeOfString:@"https://" options:1];
    if (r18 != 9223372036854775807) goto label_0x239728;
    r19 = [(id)r16 rangeOfString:@"http://" options:1];
    if (r19 != 9223372036854775807) goto label_0x239728;
    r20 = [(id)r16 rangeOfString:@"(?i)^(?:uid|udid)[:：]\\s*" options:1024];
    if (r20) goto label_0x2397e4;
    if (!v1) goto label_0x2397e4;
    r21 = [(id)r16 substringFromIndex:v1];
    goto label_0x23972c;

label_0x239728: ;

label_0x239734: ;
    r22 = [NSNumber numberWithInteger:2];
    r23 = [NSString stringWithFormat:@"%ld:%@"];
    r24 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x50 count:3];
    r25 = [(id)r5 addObject:r24];
    r26 = [(id)r5 count];
    if (r26 >= 0x12d) goto label_0x23985c;
    if ((0 + 1) < r13) goto label_0x239674;
    goto label_0x239844;

label_0x2397e4: ;
    if (v8 != 1) goto label_0x2397f8;
    goto label_0x23972c;

label_0x2397f8: ;
    r27 = [(id)r21 lowercaseString];
    r28 = [(id)r27 hasPrefix:@"@"];
    if (!r28) goto label_0x23983c;
    r29 = [(id)r27 substringFromIndex:1];
    goto label_0x239734;

label_0x23983c: ;
    goto label_0x239734;

label_0x239844: ;
    r30 = [(id)r12 countByEnumeratingWithState:(v29 - 0xa0) objects:&local_0x80 count:16];
    if (r30) goto label_0x239670;
    goto label_0x239860;
    r31 = [(id)r5 count];
    if (!r31) goto label_0x239878;
    r32 = [(id)r5 count];
    if (r32 < 0x12d) goto label_0x2398e8;

label_0x239878: ;
    r33 = [(id)r5 count];
    r34 = [NSDictionary dictionaryWithObjects:&local_0x48 forKeys:&local_0x40 count:1];
    r35 = [NSError errorWithDomain:@"DY778FansBatch" code:400 userInfo:r34];
    goto label_0x2398f0;
    r36 = [(id)r5 copy];

label_0x2398f0: ;
    if (!r36) goto label_0x2399b4;
    r37 = [@selector(iconOnlyMode) view];
    r38 = [(id)r37 endEditing:1];
    r39 = [@selector(iconOnlyMode) submit];
    if (!r39) goto label_0x239960;
    r40 = [@selector(iconOnlyMode) submit];
    (r40[0x10])(r40, r36, 1);
    return;

label_0x239960: ;
    r41 = [@selector(iconOnlyMode) navigationController];
    r42 = [(id)r41 viewControllers];
    r43 = [(id)r42 count];
    if (r43 < 2) goto label_0x2399d0;
    r44 = [@selector(iconOnlyMode) navigationController];
    r45 = [(id)r44 popViewControllerAnimated:1];
    goto label_0x2399c8;

label_0x2399b4: ;
    r46 = [0 localizedDescription];
    r47 = hook_or_fn_0x192488(r46);
    goto label_0x2399d4;
    r48 = [(id)r46 dismissViewControllerAnimated:1 completion:0];
    if ((*stack_chk_guard) != v8) goto label_0x2399ec;
    return;

label_0x2399ec: ;

label_0x23972c: ;
label_0x2397d4: ;
label_0x23985c: ;
label_0x239860: ;
label_0x2398e8: ;
label_0x2398f8: ;
label_0x2399c8: ;
label_0x2399d0: ;
label_0x2399d4: ;
    return;
}

// [0x2399f0..0x2399fc]
- (id)input {
    return self->_input;
}

// [0x2399fc..0x239a28]
- (void)setInput:(id)input {
    self->_input = input;
    return;
}

// [0x239a28..0x239a34]
- (id)inputMode {
    return self->_inputMode;
}

// [0x239a34..0x239a60]
- (void)setInputMode:(id)inputMode {
    self->_inputMode = inputMode;
    return;
}

// [0x239a60..0x239a6c]
- (id)topBar {
    return self->_topBar;
}

// [0x239a6c..0x239a98]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x239a98..0x239aa4]
- (id /* block */)submit {
    return self->_submit;
}

// [0x239aa4..0x239ab0]
- (void)setSubmit:(id /* block */)submit {
    self->_submit = submit;
    return;
}

// [0x239ab0..0x239ae0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
