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
    r2 = DYCallSDK(objc_sync_enter, r1, arg1, v30, arg3);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(dictionaryForKey:), @"DY778.fans.library.profiles.v1");
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"DY778.fans.library.profiles.v1", arg3);
    if (!(r6 & 1)) goto label_0x237844;
    r7 = hook_or_fn_0x237a8c(arg1, r5, @"DY778.fans.library.profiles.v1", arg3);
    r8 = DYMsg(r4, @selector(objectForKeyedSubscript:), r7);
    goto label_0x237848;

label_0x237844: ;

label_0x237848: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x237884;
    r11 = hook_or_fn_0x237ac4(arg0, r9);
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), r11);
    goto label_0x237888;

label_0x237884: ;

label_0x237888: ;
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, 0, r13);
    if (!(r14 & 1)) goto label_0x2378b4;
    r15 = hook_or_fn_0x237328(0, r13);
    goto label_0x2378b8;

label_0x2378b4: ;
    r16 = DYCallSDK(objc_sync_exit, r1);
    return 0;
    goto label_0x2378e8;
    goto label_0x2378e8;
    r17 = DYCallSDK(objc_sync_exit, r1);
    r18 = __Unwind_Resume(0);

label_0x2378b8: ;
label_0x2378e8: ;
    return (DYVal)DYVal();
}

// [0x2378f0..0x2379e0] // Refs: NSDictionary
DYVal hook_or_fn_0x2378f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x237960;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r4 = hook_or_fn_0x246c80(r3, r1, @"uid", arg3);
    if (!r4) goto label_0x237960;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x246c80(r5, r1, @"uid", arg3);
    if (!r6) goto label_0x237978;
    goto label_0x237998;

label_0x237960: ;
    return 0;
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secUID");
    r8 = hook_or_fn_0x246ce8(r7, @"secUID");
    if (!r8) goto label_0x2379a8;
    r9 = hook_or_fn_0x23ea8c(arg0, arg1, @"secUID");
    goto label_0x237964;
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"handle");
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x237a30;
    r3 = DYMsg(arg0, @selector(doubleValue));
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
    r1 = DYCallSDK(dispatch_once, 0x88e468, __global_block_0x237bd4);
    goto label_0x237a5c;
    return (DYVal)DYVal();
}

// [0x237a8c..0x237ac4]
DYVal hook_or_fn_0x237a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x246c80(arg0, arg1, arg2, arg3);
    return ((r1 != 0) ? DYVal(arg0 ) : DYVal(@"signed-out"));
}

// [0x237ac4..0x237bd4]
DYVal hook_or_fn_0x237ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"handle");
    r2 = hook_or_fn_0x2372b0(r1, 64, @"handle", arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x237b2c;
    r4 = DYMsg(r2, @selector(lowercaseString));
    goto label_0x237ba0;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x246c80(r5, 64, @"uid", arg3);
    if (!r6) goto label_0x237b68;
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x237ba0;
    r8 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secUID");
    r9 = hook_or_fn_0x246ce8(r8, 64, @"secUID", arg3);
    if (!r9) goto label_0x237bc8;
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secUID");

label_0x237ba0: ;
    r11 = DYMsg(v0, @selector(stringByAppendingString:), r10);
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
    r1 = DYMsg(objc_getClass("NSObject"), @selector(new));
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
    r2 = DYCallSDK(objc_sync_enter, r1, v30, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(dictionaryForKey:), @"DY778.fans.library.v1");
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"DY778.fans.library.v1", arg3);
    if (!(r6 & 1)) goto label_0x237c90;
    r7 = hook_or_fn_0x237a8c(arg0, r5, @"DY778.fans.library.v1", arg3);
    r8 = DYMsg(r4, @selector(objectForKeyedSubscript:), r7);
    goto label_0x237c94;

label_0x237c90: ;

label_0x237c94: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, 0, r9);
    if (!(r10 & 1)) goto label_0x237cc8;
    r11 = hook_or_fn_0x236a18(0, 0);
    goto label_0x237cd0;
    r12 = DYCallSDK(objc_sync_exit, r1, 0);
    if (0) goto label_0x237d08;
    if (g_data_0x88e478 != -1) goto label_0x237dac;

label_0x237cf4: ;

label_0x237d08: ;
    r13 = DYMsg(((g_data_0x88e470 == 0) ? DYVal(NSArray0__struct ) : DYVal(g_data_0x88e470)), @selector(count));
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r13);
    r15 = DYMsg(((g_data_0x88e470 == 0) ? DYVal(NSArray0__struct ) : DYVal(g_data_0x88e470)), @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r15) goto label_0x237d84;

label_0x237d3c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x237d4c;
    r16 = DYCallSDK(objc_enumerationMutation, ((g_data_0x88e470 == 0) ? DYVal(NSArray0__struct ) : DYVal(g_data_0x88e470)));
    r17 = hook_or_fn_0x237390((*DYVal(v8))[0], arg0);
    if (!r17) goto label_0x237d6c;
    r18 = DYMsg(r14, @selector(addObject:), r17);
    if ((0 + 1) < r15) goto label_0x237d40;
    r19 = DYMsg(((g_data_0x88e470 == 0) ? DYVal(NSArray0__struct ) : DYVal(g_data_0x88e470)), @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r19) goto label_0x237d3c;
    r20 = DYMsg(r14, @selector(copy));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x237dc4;
    return r20;

label_0x237dac: ;
    r21 = DYCallSDK(dispatch_once, 0x88e478, __global_block_0x237ddc);
    goto label_0x237cf4;

label_0x237dc4: ;
    goto label_0x237dcc;
    r22 = DYCallSDK(objc_sync_exit, r14);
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(@"陈泽 9896719.\n活着不玩不如死 76084627741\n陈泽陈泽 woaihualai666\n旭旭宝宝 renyixu1989\n陈伯全能王 keyis153\n陈伯小号 FF9985521\n刘回 848686939\n迪士尼在逃公主 60829777\n斩虍 5152963\n吕德华 dehua66888\n阿哲 y522893\n林思琪 852703780\n三斤 o333\n皮皮朱 yiyizhu1031\n孙恩盛 xc72300\n小软日记 xiaoruanriji\n斤宝317 Tx0317888\n余泽 323byb\n迅猛龙 Yoursisterrp\n王不染 5453940\n贝儿 ntt989898\n来福 68745005332\n花小龙 huaxiaoze530\n大哥远 zd1833232711\n何秋亊 hzspyy\n开心元元 KXyy12345678\n喵小莎 meishasha0525\n姜添 40198586290\ncoke老师 Ccoke\n户外发 huwaifa168\n云福晋 5200nono\n惠子 sh61610827\n龙浩天 hotan2029\n王浩宇 Whys010821\n索图 GaoGongZi888\nHangHang HHang02\n昊天 32707556121qu\n金铲铲小叶 yeziyYX\n克烈 kelie329157\n红豆 502hongdou\n白泽 66611144541\n沙子哥 ylxsz2001\n骚男 196343414\n张大仙 Big688xian\nPDD pdd_liumou101\nUZI uzijzh970405\n姿态 1311600154\n一条小团团 tuantuanxhchibb\n呆妹儿小霸王 d92000\n沫子 Mozz36D\n茄子 Bigqiezi\n天赐 tianci775\n大司马 NICE6666NS\n疯狂小杨哥 6182390\n李佳琦 people\n董宇辉 1076554100\n广东夫妇 AresCheng\npapi酱 27213480170\n张百乔 zbq960921\n刘畊宏 lghfeiyoukakadia\n涂磊 189251310\n猴哥说车 hougeshuoche\n郭有才 51192723700\n唐艺 Baobao102\n听泉赏宝 1676336575\n木森 MS1407\n", @selector(componentsSeparatedByString:), @"\n");
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r3) goto label_0x237f5c;

label_0x237e48: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x237e58;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(rangeOfString:options:), @" ", 4);
    if (r5 == 9223372036854775807) goto label_0x237f44;
    r6 = DYMsg((*DYVal(v8))[0], @selector(substringToIndex:), r5);
    r7 = DYMsg((*DYVal(v8))[0], @selector(substringFromIndex:), (r5 + v1));
    r8 = DYMsg(r7, @selector(lowercaseString));
    r9 = DYMsg(@"builtin:", @selector(stringByAppendingString:), r8);
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x70, &local_0x50, 4);
    r11 = DYMsg(r1, @selector(addObject:), r10);
    if ((0 + 1) < r3) goto label_0x237e4c;
    r12 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r12) goto label_0x237e48;
    r13 = hook_or_fn_0x236a18(r1, 0, &local_0x10, &local_0x90);
    g_data_0x88e470 = r13;
    if (stack_chk_guard != g_data_0x88e470) goto label_0x237f98;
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
    r2 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r3 = DYMsg(r2, @selector(timeIntervalSince1970));
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"failureTime");
    r5 = hook_or_fn_0x2379e0(r4, arg1, @"failureTime", v30);
    r6 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"failure");
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"failure", v30);
    if (!(r8 & 1)) goto label_0x2380e0;
    if ((d8 - d9) < 0.0) goto label_0x2380e0;
    if ((d8 - d9) <= 900) goto label_0x2380e4;
    r9 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"failure");
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r11 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778Fans", 429, r10);
    *arg2 = r11;
    goto label_0x238194;

label_0x2380e4: ;
    r12 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"time");
    r13 = hook_or_fn_0x2379e0(r12, @"time");
    if ((d8 - d0) > 0.0) goto label_0x23819c;
    if ((d8 - d0) >= 86400) goto label_0x23819c;
    r14 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"person");
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"person");
    if (!(r16 & 1)) goto label_0x238190;
    r17 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"person");
    r18 = hook_or_fn_0x2378f0(arg0, r17, @"person");
    if (!r18) goto label_0x238198;
    r19 = hook_or_fn_0x237390(arg0, arg1, @"person");
    goto label_0x23819c;

label_0x238190: ;

label_0x238194: ;

label_0x238198: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2381d0;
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x238670;
    if (!arg2) goto label_0x238240;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x238670;
    r5 = hook_or_fn_0x23e2a8(arg2, r3, arg2, arg3);
    if (!r5) goto label_0x238670;

label_0x238240: ;
    r6 = hook_or_fn_0x237ac4(arg0);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x23866c;
    if (!arg3) goto label_0x23827c;
    r8 = DYMsg(arg3, @selector(code));
    if (r8 == -0x3e7) goto label_0x23866c;
    if (r5) goto label_0x238280;
    goto label_0x238290;

label_0x23827c: ;
    if (!r5) goto label_0x23866c;
    r9 = hook_or_fn_0x2378f0(arg0, r5);
    if (!r9) goto label_0x23866c;

label_0x238290: ;
    r10 = hook_or_fn_0x237a40();
    r11 = DYCallSDK(objc_sync_enter, r10);
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r12, @selector(dictionaryForKey:), @"DY778.fans.library.profiles.v1");
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, @"DY778.fans.library.profiles.v1");
    if (!(r15 & 1)) goto label_0x2382f8;
    r16 = DYMsg(r13, @selector(mutableCopy));
    goto label_0x238308;

label_0x2382f8: ;
    r17 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x238308: ;
    r18 = hook_or_fn_0x237a8c(arg1);
    r19 = DYMsg(v0, @selector(objectForKeyedSubscript:), r18);
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, r18);
    if (!(r21 & 1)) goto label_0x238354;
    r22 = DYMsg(r19, @selector(mutableCopy));
    goto label_0x238364;

label_0x238354: ;
    r23 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x238364: ;
    r24 = DYMsg(v0, @selector(objectForKeyedSubscript:), r6);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, r6);
    if (!(r26 & 1)) goto label_0x2383b8;
    r27 = DYMsg(v0, @selector(objectForKeyedSubscript:), r6);
    r28 = DYMsg(r27, @selector(mutableCopy));
    goto label_0x2383d0;

label_0x2383b8: ;
    r29 = DYMsg(DYVal(1)[0xcf8], @selector(dictionary));
    if (!1) goto label_0x23846c;
    r30 = hook_or_fn_0x237328(r5);
    r31 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), r30, @"person");
    r32 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r33 = DYMsg(r32, @selector(timeIntervalSince1970));
    r34 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r35 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), r34, @"time");
    r36 = DYMsg(r29, @selector(removeObjectForKey:), @"failure");
    r37 = DYMsg(r29, @selector(removeObjectForKey:), @"failureTime");
    goto label_0x2384e4;

label_0x23846c: ;
    r38 = DYMsg(arg3, @selector(localizedDescription));
    r39 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), ((r38 == 0) ? DYVal(@"暂未取得主播资料，稍后再试。" ) : DYVal(r38)), @"failure");
    r40 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r41 = DYMsg(r40, @selector(timeIntervalSince1970));
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r43 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), r42, @"failureTime");

label_0x2384e4: ;
    r44 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), v2, v3);
    r45 = DYMsg(v0, @selector(count));
    if (r45 < 0x191) goto label_0x23858c;
    r46 = DYMsg(v0, @selector(allKeys));
    r47 = DYMsg(r46, @selector(sortedArrayUsingComparator:), &local_0x88);
    r48 = DYMsg(v0, @selector(count));
    if (r48 <= 0x190) goto label_0x238584;
    r49 = DYMsg(r47, @selector(objectAtIndexedSubscript:), 0);
    r50 = DYMsg(v0, @selector(removeObjectForKey:), r49);
    goto label_0x238554;
    r51 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), v0, r18);
    r52 = DYMsg(v0, @selector(count));
    if (r52 < 9) goto label_0x238620;
    r53 = DYMsg(v0, @selector(allKeys));
    r54 = DYMsg(r53, @selector(copy));
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xb0, 16);
    if (!r55) goto label_0x23861c;

label_0x2385d0: ;
    if ((*DYVal(v8)) == g_data_0x2386d0) goto label_0x2385e0;
    r56 = DYCallSDK(objc_enumerationMutation, r54);
    r57 = DYMsg((*DYVal(v8))[0], @selector(isEqual:), r18);
    if ((r57 & 1)) goto label_0x238604;
    r58 = DYMsg(v0, @selector(count));
    if (r58 < 9) goto label_0x238604;
    r59 = DYMsg(v0, @selector(removeObjectForKey:), (*DYVal(v8))[0]);
    if ((0 + 1) < r55) goto label_0x2385d4;
    r60 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xb0, 16);
    if (r60) goto label_0x2385d0;
    r61 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r62 = DYMsg(r61, @selector(setObject:forKey:), v0, @"DY778.fans.library.profiles.v1");
    r63 = DYCallSDK(objc_sync_exit, r10, v0, @"DY778.fans.library.profiles.v1");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x238690;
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
    r64 = DYCallSDK(objc_sync_exit, r10);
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
    r1 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), arg1);
    r2 = hook_or_fn_0x2465d8(r1, @"time", arg1, v30);
    r3 = hook_or_fn_0x2379e0(r2, @"time", arg1, v30);
    r4 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), arg1);
    r5 = hook_or_fn_0x2465d8(r4, @"failureTime", arg1, v30);
    r6 = hook_or_fn_0x2379e0(r5, @"failureTime", arg1, v30);
    r7 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), arg2);
    r8 = hook_or_fn_0x2465d8(r7, @"time", arg2, v30);
    r9 = hook_or_fn_0x2379e0(r8, @"time", arg2, v30);
    r10 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), arg2);
    r11 = hook_or_fn_0x2465d8(r10, @"failureTime", arg2, v30);
    r12 = hook_or_fn_0x2379e0(r11, @"failureTime", arg2, v30);
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r15 = DYMsg(r13, @selector(compare:), r14);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansBatchEditor")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setTitle:), @"批量添加主播");
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"添加", self, @selector(add));
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 1);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"批量添加主播", r8);
    r10 = DYMsg(self, @selector(setTopBar:), r9);
    r11 = DYMsg(self, @selector(view));
    r12 = DYMsg(self, @selector(topBar));
    r13 = DYMsg(r11, @selector(addSubview:), r12);
    r14 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"抖音号 / 链接", @"用户 UID"]);
    r15 = DYMsg(self, @selector(setInputMode:), r14);
    r16 = DYMsg(self, @selector(inputMode));
    r17 = DYMsg(r16, @selector(setSelectedSegmentIndex:), 0);
    r18 = DYMsg(self, @selector(inputMode));
    r19 = DYMsg(r18, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(self, @selector(inputMode));
    r22 = DYMsg(r20, @selector(addSubview:), r21);
    r23 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r24 = DYMsg(r23, @selector(setText:), @"一行一个，支持抖音号、UID 或主页链接");
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"一行一个，支持抖音号、UID 或主页链接", @"批量添加主播");
    r26 = DYMsg(r23, @selector(setFont:), r25);
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r28 = DYMsg(r23, @selector(setTextColor:), r27);
    r29 = DYMsg(r23, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r30 = DYMsg(self, @selector(view));
    r31 = DYMsg(r30, @selector(addSubview:), r23);
    r32 = DYMsg(objc_getClass("UITextView"), @selector(new));
    r33 = DYMsg(self, @selector(setInput:), r32);
    r34 = DYMsg(self, @selector(input));
    r35 = DYMsg(r34, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r36 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r37 = DYMsg(self, @selector(input));
    r38 = DYMsg(r37, @selector(setBackgroundColor:), r36);
    r39 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r40 = DYMsg(self, @selector(input));
    r41 = DYMsg(r40, @selector(setTextColor:), r39);
    r42 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r43 = DYMsg(self, @selector(input));
    r44 = DYMsg(r43, @selector(setTintColor:), r42);
    r45 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r42, @"批量添加主播");
    r46 = DYMsg(self, @selector(input));
    r47 = DYMsg(r46, @selector(setFont:), r45);
    r48 = DYMsg(self, @selector(input));
    r49 = DYMsg(r48, @selector(setAutocorrectionType:), 1);
    r50 = DYMsg(self, @selector(input));
    r51 = DYMsg(r50, @selector(setAutocapitalizationType:), 0);
    r52 = DYMsg(self, @selector(input));
    r53 = DYMsg(r52, @selector(setTextContainerInset:), 0);
    r54 = DYMsg(self, @selector(input));
    r55 = DYMsg(r54, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 16);
    r57 = DYMsg(self, @selector(input));
    r58 = DYMsg(r57, @selector(layer));
    r59 = DYMsg(r58, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r60 = DYMsg(self, @selector(input));
    r61 = DYMsg(r60, @selector(layer));
    r62 = DYMsg(r61, @selector(setBorderWidth:), 0.5);
    r63 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r64 = DYMsg(r63, @selector(CGColor));
    r65 = DYMsg(self, @selector(input));
    r66 = DYMsg(r65, @selector(layer));
    r67 = DYMsg(r66, @selector(setBorderColor:), r64);
    r68 = DYMsg(self, @selector(view));
    r69 = DYMsg(self, @selector(input));
    r70 = DYMsg(r68, @selector(addSubview:), r69);
    r71 = DYMsg(self, @selector(topBar));
    r72 = DYMsg(r71, @selector(topAnchor));
    r73 = DYMsg(self, @selector(view));
    r74 = DYMsg(r73, @selector(topAnchor));
    r75 = DYMsg(r72, @selector(constraintEqualToAnchor:), r74);
    r76 = DYMsg(self, @selector(topBar));
    r77 = DYMsg(r76, @selector(leadingAnchor));
    r78 = DYMsg(self, @selector(view));
    r79 = DYMsg(r78, @selector(leadingAnchor));
    r80 = DYMsg(r77, @selector(constraintEqualToAnchor:), r79);
    r81 = DYMsg(self, @selector(topBar));
    r82 = DYMsg(r81, @selector(trailingAnchor));
    r83 = DYMsg(self, @selector(view));
    r84 = DYMsg(r83, @selector(trailingAnchor));
    r85 = DYMsg(r82, @selector(constraintEqualToAnchor:), r84);
    r86 = DYMsg(self, @selector(topBar));
    r87 = DYMsg(r86, @selector(bottomAnchor));
    r88 = DYMsg(self, @selector(view));
    r89 = DYMsg(r88, @selector(safeAreaLayoutGuide));
    r90 = DYMsg(r89, @selector(topAnchor));
    r91 = DYMsg(r87, @selector(constraintEqualToAnchor:constant:), r90, @"批量添加主播");
    r92 = DYMsg(self, @selector(inputMode));
    r93 = DYMsg(r92, @selector(topAnchor));
    r94 = DYMsg(self, @selector(topBar));
    r95 = DYMsg(r94, @selector(bottomAnchor));
    r96 = DYMsg(r93, @selector(constraintEqualToAnchor:constant:), r95, @"批量添加主播");
    r97 = DYMsg(self, @selector(inputMode));
    r98 = DYMsg(r97, @selector(leadingAnchor));
    r99 = DYMsg(self, @selector(view));
    r100 = DYMsg(r99, @selector(leadingAnchor));
    r101 = DYMsg(r98, @selector(constraintEqualToAnchor:constant:), r100, @"批量添加主播");
    r102 = DYMsg(self, @selector(inputMode));
    r103 = DYMsg(r102, @selector(trailingAnchor));
    r104 = DYMsg(self, @selector(view));
    r105 = DYMsg(r104, @selector(trailingAnchor));
    r106 = DYMsg(r103, @selector(constraintEqualToAnchor:constant:), r105, @"批量添加主播");
    r107 = DYMsg(self, @selector(inputMode));
    r108 = DYMsg(r107, @selector(heightAnchor));
    r109 = DYMsg(r108, @selector(constraintEqualToConstant:), r105);
    r110 = DYMsg(r23, @selector(topAnchor));
    r111 = DYMsg(self, @selector(inputMode));
    r112 = DYMsg(r111, @selector(bottomAnchor));
    r113 = DYMsg(r110, @selector(constraintEqualToAnchor:constant:), r112, @"批量添加主播");
    r114 = DYMsg(r23, @selector(leadingAnchor));
    r115 = DYMsg(self, @selector(inputMode));
    r116 = DYMsg(r115, @selector(leadingAnchor));
    r117 = DYMsg(r114, @selector(constraintEqualToAnchor:constant:), r116, @"批量添加主播");
    r118 = DYMsg(r23, @selector(trailingAnchor));
    r119 = DYMsg(self, @selector(inputMode));
    r120 = DYMsg(r119, @selector(trailingAnchor));
    r121 = DYMsg(r118, @selector(constraintEqualToAnchor:), r120);
    r122 = DYMsg(self, @selector(input));
    r123 = DYMsg(r122, @selector(topAnchor));
    r124 = DYMsg(r23, @selector(bottomAnchor));
    r125 = DYMsg(r123, @selector(constraintEqualToAnchor:constant:), r124, @"批量添加主播");
    r126 = DYMsg(self, @selector(input));
    r127 = DYMsg(r126, @selector(leadingAnchor));
    r128 = DYMsg(self, @selector(inputMode));
    r129 = DYMsg(r128, @selector(leadingAnchor));
    r130 = DYMsg(r127, @selector(constraintEqualToAnchor:), r129);
    r131 = DYMsg(self, @selector(input));
    r132 = DYMsg(r131, @selector(trailingAnchor));
    r133 = DYMsg(self, @selector(inputMode));
    r134 = DYMsg(r133, @selector(trailingAnchor));
    r135 = DYMsg(r132, @selector(constraintEqualToAnchor:), r134);
    r136 = DYMsg(self, @selector(input));
    r137 = DYMsg(r136, @selector(bottomAnchor));
    r138 = DYMsg(self, @selector(view));
    r139 = DYMsg(r138, @selector(safeAreaLayoutGuide));
    r140 = DYMsg(r139, @selector(bottomAnchor));
    r141 = DYMsg(r137, @selector(constraintEqualToAnchor:constant:), r140, @"批量添加主播");
    r142 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 15);
    r143 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r142);
    r144 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r145 = DYMsg(r144, @selector(addObserver:selector:name:object:), self, @selector(keyboard:), DYVal(UIKeyboardWillChangeFrameNotification), 0);
    if (stack_chk_guard != UIKeyboardWillChangeFrameNotification) goto label_0x239390;
    return;

label_0x239390: ;
    return;
}

// [0x239394..0x2393e0]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansBatchEditor")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x2393e0..0x239430]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansBatchEditor")), @selector(dealloc));
    return;
}

// [0x239430..0x239530]
- (void)keyboard:(id)keyboard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, v30;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(keyboard, @selector(userInfo));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r4 = DYMsg(r3, @selector(CGRectValue));
    r5 = DYMsg(r1, @selector(convertRect:fromView:), 0, v3);
    r6 = DYMsg(self, @selector(input));
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYCallSDK(CGRectGetMaxY, r7, v30, 0);
    r9 = DYCallSDK(CGRectGetMinY, r8, v30, 0);
    r10 = DYMsg(self, @selector(input));
    r11 = DYMsg(r10, @selector(setContentInset:), 0);
    r12 = DYMsg(self, @selector(input));
    r13 = DYMsg(r12, @selector(contentInset));
    r14 = DYMsg(self, @selector(input));
    r15 = DYMsg(r14, @selector(setScrollIndicatorInsets:), 0);
    return;
}

// [0x239530..0x2399f0]
- (void)add {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x40, local_0x48, local_0x50, local_0x68, local_0x80;
    DYVal stack_chk_guard, v1, v29, v8;
    r1 = DYMsg(self, @selector(input));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(self, @selector(inputMode));
    r4 = DYMsg(r3, @selector(selectedSegmentIndex));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r2, r6);
    if (!(r7 & 1)) goto label_0x2395a8;
    r8 = DYMsg(r2, @selector(length));
    if (r8 <= 0x40000) goto label_0x239608;

label_0x2395a8: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, (v29 - 0xa0), 1);
    r10 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778FansBatch", 400, r9);
    goto label_0x2398f8;

label_0x239608: ;
    r11 = DYMsg(objc_getClass("NSCharacterSet"), @selector(newlineCharacterSet));
    r12 = DYMsg(r2, @selector(componentsSeparatedByCharactersInSet:), r11);
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xa0), &local_0x80, 16);
    if (!r13) goto label_0x239860;

label_0x239670: ;

label_0x239674: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x239684;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x239684: ;
    r15 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r16 = DYMsg(v8[0], @selector(stringByTrimmingCharactersInSet:), r15);
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x2397d4;
    r18 = DYMsg(r16, @selector(rangeOfString:options:), @"https://", 1);
    if (r18 != 9223372036854775807) goto label_0x239728;
    r19 = DYMsg(r16, @selector(rangeOfString:options:), @"http://", 1);
    if (r19 != 9223372036854775807) goto label_0x239728;
    r20 = DYMsg(r16, @selector(rangeOfString:options:), @"(?i)^(?:uid|udid)[:：]\\s*", 1024);
    if (r20) goto label_0x2397e4;
    if (!v1) goto label_0x2397e4;
    r21 = DYMsg(r16, @selector(substringFromIndex:), v1);
    goto label_0x23972c;

label_0x239728: ;

label_0x239734: ;
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 2);
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%@");
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x50, 3);
    r25 = DYMsg(r5, @selector(addObject:), r24);
    r26 = DYMsg(r5, @selector(count));
    if (r26 >= 0x12d) goto label_0x23985c;
    if ((0 + 1) < r13) goto label_0x239674;
    goto label_0x239844;

label_0x2397e4: ;
    if (v8 != 1) goto label_0x2397f8;
    goto label_0x23972c;

label_0x2397f8: ;
    r27 = DYMsg(r21, @selector(lowercaseString));
    r28 = DYMsg(r27, @selector(hasPrefix:), @"@");
    if (!r28) goto label_0x23983c;
    r29 = DYMsg(r27, @selector(substringFromIndex:), 1);
    goto label_0x239734;

label_0x23983c: ;
    goto label_0x239734;

label_0x239844: ;
    r30 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xa0), &local_0x80, 16);
    if (r30) goto label_0x239670;
    goto label_0x239860;
    r31 = DYMsg(r5, @selector(count));
    if (!r31) goto label_0x239878;
    r32 = DYMsg(r5, @selector(count));
    if (r32 < 0x12d) goto label_0x2398e8;

label_0x239878: ;
    r33 = DYMsg(r5, @selector(count));
    r34 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x40, 1);
    r35 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778FansBatch", 400, r34);
    goto label_0x2398f0;
    r36 = DYMsg(r5, @selector(copy));

label_0x2398f0: ;
    if (!r36) goto label_0x2399b4;
    r37 = DYMsg(@selector(iconOnlyMode), @selector(view));
    r38 = DYMsg(r37, @selector(endEditing:), 1);
    r39 = DYMsg(@selector(iconOnlyMode), @selector(submit));
    if (!r39) goto label_0x239960;
    r40 = DYMsg(@selector(iconOnlyMode), @selector(submit));
    (r40[0x10])(r40, r36, 1);
    return;

label_0x239960: ;
    r41 = DYMsg(@selector(iconOnlyMode), @selector(navigationController));
    r42 = DYMsg(r41, @selector(viewControllers));
    r43 = DYMsg(r42, @selector(count));
    if (r43 < 2) goto label_0x2399d0;
    r44 = DYMsg(@selector(iconOnlyMode), @selector(navigationController));
    r45 = DYMsg(r44, @selector(popViewControllerAnimated:), 1);
    goto label_0x2399c8;

label_0x2399b4: ;
    r46 = DYMsg(0, @selector(localizedDescription));
    r47 = hook_or_fn_0x192488(r46);
    goto label_0x2399d4;
    r48 = DYMsg(r46, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    if (stack_chk_guard != v8) goto label_0x2399ec;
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


@end
