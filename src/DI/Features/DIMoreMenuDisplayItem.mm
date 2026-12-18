// ============================================================================
//  DIMoreMenuDisplayItem.mm
//  Subsystem : DI / Features
//  Hierarchy : DIMoreMenuDisplayItem : NSObject
//  Layout    : Binary Class @ 0x887668 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 13 helper/hook funcs
//  Pref Keys : DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
//  Class Refs: DIInsCustomParseCardOverlay, DIInsParsedStream, DIWorkDataPanelVC, DIWorkDataWindow, DKPromptContent, NSArray, NSCharacterSet, NSDate (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3b3794..0x3b3818] // Refs: NSCharacterSet, NSNumber, NSString
DYVal hook_or_fn_0x3b3794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3b37dc;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    goto label_0x3b3808;
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, r3, arg3);
    if (!(r6 & 1)) goto label_0x3b3800;
    r7 = DYMsg(arg0, @selector(stringValue));
    goto label_0x3b3808;

label_0x3b3800: ;
    return @"";

label_0x3b37dc: ;
label_0x3b3808: ;
    return (DYVal)DYVal();
}

// [0x3b3818..0x3b3954] // Refs: DIInsCustomParseCardOverlay, DKPromptContent
DYVal hook_or_fn_0x3b3818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!(arg0[0x38][0x8][0x18] & 1)) goto label_0x3b382c;
    return arg0;

label_0x3b382c: ;
    if (!v0[0x20]) goto label_0x3b385c;
    if (!v0[0x40][0x8][0x28]) goto label_0x3b38a8;
    r1 = DYMsg(v0[0x40][0x8][0x28], @selector(dismiss));
    goto label_0x3b38b0;
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTitle:), @"获取失败");
    r4 = DYMsg(r2, @selector(setSubtitle:), ((v0[0x30] == 0) ? DYVal(@"请稍后重试" ) : DYVal(v0[0x30])));
    r5 = DYMsg(r2, @selector(setTone:), 4);
    if (!v0[0x40][0x8][0x28]) goto label_0x3b392c;
    r6 = DYMsg(v0[0x40][0x8][0x28], @selector(finish:), r2);
    goto label_0x3b3948;

label_0x3b38a8: ;
    r7 = hook_or_fn_0x02e578(@"di_custom_parse", v0[0x28]);

label_0x3b38b0: ;
    r8 = hook_or_fn_0x3aef90(v0[0x28]);
    if (!r8) goto label_0x3b3948;
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYMsg(DYMsg(objc_getClass("DIInsCustomParseCardOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    if (v0[0x28]) goto label_0x3b3900;
    r11 = DYMsg(r8, @selector(windowScene));
    r12 = DYMsg(r10, @selector(setTargetScene:), r11);
    if (v0[0x28]) goto label_0x3b3910;
    r13 = DYMsg(r10, @selector(showLoadingInWindow:), r8);
    r14 = DYMsg(r10, @selector(updateWithResult:error:), v0[0x20], 0);
    goto label_0x3b3948;

label_0x3b392c: ;
    r15 = hook_or_fn_0x02e570(r8, v0[0x28], @"di_custom_parse");

label_0x3b3948: ;
    return r8;

label_0x3b385c: ;
label_0x3b3900: ;
label_0x3b3910: ;
    return (DYVal)DYVal();
}

// [0x3b3954..0x3b397c]
DYVal hook_or_fn_0x3b3954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
}

// [0x3b397c..0x3b39a8]
DYVal hook_or_fn_0x3b397c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_dispose(arg0[0x40], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x3b39a8..0x3b3a78] // Refs: DIInsParsedStream
DYVal hook_or_fn_0x3b39a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v4;
    r1 = hook_or_fn_0x3b3794(arg3, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3b3a64;
    r3 = DYMsg(r1, @selector(hasPrefix:), @"http://");
    if ((r3 & 1)) goto label_0x3b3a04;
    r4 = DYMsg(r1, @selector(hasPrefix:), @"https://");
    if (!r4) goto label_0x3b3a64;

label_0x3b3a04: ;
    r5 = DYMsg(arg0[0x20], @selector(containsObject:), r1);
    if ((r5 & 1)) goto label_0x3b3a64;
    r6 = DYMsg(arg0[0x20], @selector(addObject:), r1);
    r7 = DYMsg(objc_getClass("DIInsParsedStream"), @selector(new));
    r8 = DYMsg(arg1, @selector(length));
    r9 = DYMsg(r7, @selector(setLabel:), ((r8 == 0) ? DYVal(@"默认画质" ) : DYVal(arg1)));
    r10 = DYMsg(r7, @selector(setDetail:), ((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)));
    r11 = DYMsg(r7, @selector(setUrlString:), r1);
    r12 = DYMsg(r7, @selector(setKind:), v4);
    r13 = DYMsg(arg0[0x28], @selector(addObject:), r7);
    return arg1;

label_0x3b3a64: ;
    return (DYVal)DYVal();
}

// [0x3b3a78..0x3b3b00] // Refs: NSString
DYVal hook_or_fn_0x3b3a78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2, v8;
    if ((arg0 + 0x-140000001) >= (0x-140000001 + 1)) goto label_0x3b3a9c;

label_0x3b3a90: ;
    return @"";

label_0x3b3a9c: ;
    if (!v8) goto label_0x3b3ab4;
    goto label_0x3b3ac8;

label_0x3b3ab4: ;
    if (v0 < 0x400) goto label_0x3b3a90;

label_0x3b3ac8: ;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), v2);
    return r1;
}

// [0x3b3b00..0x3b3b34] // GlobalBlock struct @ 0x749db8 | Refs: NSDateFormatter
DYVal __global_block_invoke_0x3b3b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    g_data_0x88f330 = r1;
    return DYMsg(g_data_0x88f330, @selector(setDateFormat:), @"yyyy-MM-dd HH:mm:ss");
}

// [0x3b3b34..0x3b4940] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL | Refs: DIWorkDataPanelVC, DKPromptContent, NSArray, NSCharacterSet
DYVal hook_or_fn_0x3b3b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134;
    DYVal local_0x100, local_0x138, local_0x168, local_0x18f, local_0x190, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x2c0, local_0x308, local_0x388;
    DYVal local_0x408, local_0x488;
    DYVal stack_chk_guard, v0, v29, v30, v8, v9, w1;
    r1 = hook_or_fn_0x3812a4(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x3b482c;
    r2 = hook_or_fn_0x3b0b08(arg0, arg1, v30, arg3);
    if (!arg0) goto label_0x3b3bb4;
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x3b3bb4;
    r4 = hook_or_fn_0x3aef90(arg1, arg1, v30, arg3);
    if (!arg1) goto label_0x3b3bcc;
    goto label_0x3b3be0;

label_0x3b3bb4: ;
    r5 = hook_or_fn_0x3aaaf4(@"未获取到当前作品数据", 3, arg1);
    goto label_0x3b4824;

label_0x3b3bcc: ;
    r6 = DYMsg(v0, @selector(windowScene));
    if (!r6) goto label_0x3b481c;

label_0x3b3be0: ;
    r7 = hook_or_fn_0x3b0c80(arg0);
    r8 = hook_or_fn_0x4e303c(arg0);
    r9 = hook_or_fn_0x4ea7a8(((r8 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r8)));
    r10 = DYMsg(arg0, @selector(valueForKey:), @"author");
    r11 = DYMsg(@[@"uniqueID", @"shortID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x388, 16);
    if (!r11) goto label_0x3b3d0c;

label_0x3b3c8c: ;

label_0x3b3c90: ;
    if ((*DYVal(v8)) == (*&local_0x1c0)) goto label_0x3b3ca0;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"uniqueID", @"shortID"]);

label_0x3b3ca0: ;
    r13 = DYMsg(r10, @selector(valueForKey:), v8[0]);
    r14 = hook_or_fn_0x3b3794(r13, v8[0]);
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x3b3ce8;
    r16 = DYMsg(r14, @selector(isEqualToString:), @"0");
    if (!(r16 & 1)) goto label_0x3b3d14;
    if ((0 + 1) < r11) goto label_0x3b3c90;
    r17 = DYMsg(@[@"uniqueID", @"shortID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x388, 16);
    if (r17) goto label_0x3b3c8c;
    goto label_0x3b3d14;

label_0x3b3d14: ;
    r18 = DYMsg(r10, @selector(valueForKey:), @"userID");
    r19 = hook_or_fn_0x3b3794(r18, @"userID");
    r20 = DYMsg(r10, @selector(valueForKey:), @"secUid");
    r21 = hook_or_fn_0x3b3794(r20, @"secUid");
    if (!r10) goto label_0x3b4070;
    r22 = DYMsg(@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x408, 16);
    if (!r22) goto label_0x3b4070;

label_0x3b3dd8: ;

label_0x3b3ddc: ;
    if ((*DYVal(v8)) == v9) goto label_0x3b3df4;
    r23 = DYCallSDK(objc_enumerationMutation, @[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"]);

label_0x3b3df4: ;
    r24 = DYMsg(r10, @selector(valueForKey:), v8[0]);
    if (!r24) goto label_0x3b3ff8;
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, v8[0]);
    if (!(r26 & 1)) goto label_0x3b3e6c;
    r27 = hook_or_fn_0x3b3794(r24, r25, v8[0]);
    r28 = DYMsg(r27, @selector(hasPrefix:), @"http://");
    if ((r28 & 1)) goto label_0x3b3e58;
    r29 = DYMsg(r27, @selector(hasPrefix:), @"https://");
    if (!r29) goto label_0x3b3e5c;

label_0x3b3e58: ;

label_0x3b3e5c: ;
    goto label_0x3b4000;

label_0x3b3e6c: ;
    r30 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"url_list"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xf8), 16);
    if (!r30) goto label_0x3b3ff8;

label_0x3b3ea4: ;

label_0x3b3ea8: ;
    if ((*DYVal(v8)) == (*&local_0x1c0)) goto label_0x3b3ec8;
    r31 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList", @"url_list"]);

label_0x3b3ec8: ;
    r32 = DYMsg(r24, @selector(valueForKey:), v8[0]);
    r33 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, v8[0]);
    if (!(r34 & 1)) goto label_0x3b3f8c;
    r35 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x488, 16);
    if (!r35) goto label_0x3b3f84;

label_0x3b3f24: ;

label_0x3b3f28: ;
    if ((*DYVal(v8)) == (*&local_0x1c0)) goto label_0x3b3f38;
    r36 = DYCallSDK(objc_enumerationMutation, r32);

label_0x3b3f38: ;
    r37 = hook_or_fn_0x3b3794(v8[0]);
    r38 = DYMsg(r37, @selector(hasPrefix:), @"http://");
    if ((r38 & 1)) goto label_0x3b3f94;
    r39 = DYMsg(r37, @selector(hasPrefix:), @"https://");
    if ((r39 & 1)) goto label_0x3b3f94;
    if ((0 + 1) < r35) goto label_0x3b3f28;
    r40 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x488, 16);
    if (r40) goto label_0x3b3f24;

label_0x3b3f84: ;
    goto label_0x3b3f9c;
    goto label_0x3b3fa8;

label_0x3b3f94: ;
    if (!0) goto label_0x3b4000;
    if ((0 + 1) < r30) goto label_0x3b3ea8;
    goto label_0x3b3fdc;
    goto label_0x3b3fc4;
    goto label_0x3b3fc4;
    goto label_0x3b3fc4;
    goto label_0x3b3fc4;

label_0x3b3fc4: ;
    if (w1 != 1) goto label_0x3b4040;
    r41 = DYCallSDK(objc_begin_catch, v0);
    r42 = DYCallSDK(objc_end_catch, r41);
    goto label_0x3b3fa8;

label_0x3b3fdc: ;
    r43 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"url_list"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xf8), 16);
    if (r43) goto label_0x3b3ea4;
    r44 = DYMsg(@"", @selector(length));
    if (r44) goto label_0x3b4078;

label_0x3b4018: ;
    if ((0 + 1) < v8) goto label_0x3b3ddc;
    goto label_0x3b4054;
    goto label_0x3b403c;
    goto label_0x3b403c;

label_0x3b403c: ;

label_0x3b4040: ;
    if (w1 != 1) goto label_0x3b491c;
    r45 = DYCallSDK(objc_begin_catch, v0);
    r46 = DYCallSDK(objc_end_catch, r45);
    goto label_0x3b4018;

label_0x3b4054: ;
    r47 = DYMsg(@[@"avatarLarger", @"avatar300", @"avatarMedium", @"avatarThumb"], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x408, 16);
    if (r47) goto label_0x3b3dd8;
    r48 = DYMsg(@[@"ipAttribution", @"ipLocation", @"city"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x308, 16);
    if (!r48) goto label_0x3b4180;

label_0x3b40bc: ;

label_0x3b40c0: ;
    if ((*DYVal(v8)) == (*&local_0x1c0)) goto label_0x3b40d0;
    r49 = DYCallSDK(objc_enumerationMutation, @[@"ipAttribution", @"ipLocation", @"city"]);

label_0x3b40d0: ;
    r50 = DYMsg(arg0, @selector(valueForKey:), v8[0]);
    r51 = hook_or_fn_0x3b3794(r50, v8[0]);
    r52 = DYMsg(r51, @selector(length));
    if (r52) goto label_0x3b4128;
    if ((0 + 1) < r48) goto label_0x3b40c0;
    r53 = DYMsg(@[@"ipAttribution", @"ipLocation", @"city"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x308, 16);
    if (r53) goto label_0x3b40bc;
    goto label_0x3b4188;

label_0x3b4128: ;
    r54 = DYMsg(r51, @selector(stringByReplacingOccurrencesOfString:withString:), @"IP属地：", @"");
    r55 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r56 = DYMsg(r54, @selector(stringByTrimmingCharactersInSet:), r55);
    goto label_0x3b4188;

label_0x3b4188: ;
    r57 = DYMsg(arg0, @selector(valueForKey:), @"shareInfo");
    r58 = DYMsg(r57, @selector(valueForKey:), @"shareUrl");
    r59 = hook_or_fn_0x3b3794(r58, @"shareUrl");
    r60 = DYMsg(r59, @selector(hasPrefix:), @"http://");
    if ((r60 & 1)) goto label_0x3b41ec;
    r61 = DYMsg(r59, @selector(hasPrefix:), @"https://");
    if (!r61) goto label_0x3b41f8;
    goto label_0x3b41fc;

label_0x3b41fc: ;
    r62 = DYMsg(arg0, @selector(valueForKey:), @"statistics");
    if (!r62) goto label_0x3b4278;
    r63 = DYMsg(r62, @selector(valueForKey:), @"playCount");
    r64 = hook_or_fn_0x3afa98(r63, 0, @"playCount");
    r65 = DYMsg(r62, @selector(valueForKey:), @"downloadCount");
    r66 = hook_or_fn_0x3afa98(r65, 0, @"downloadCount");
    goto label_0x3b4280;

label_0x3b4278: ;

label_0x3b428c: ;
    if (g_data_0x88f328 != -1) goto label_0x3b4858;

label_0x3b429c: ;
    r67 = DYMsg(objc_getClass("DIWorkDataPanelVC"), @selector(new));
    r68 = DYMsg(r67, @selector(setTargetScene:), r6);
    r69 = DYMsg(r67, @selector(setAweme:), arg0);
    r70 = DYMsg(r67, @selector(setAwemeID:), r2);
    r71 = DYMsg(r67, @selector(setWorkTypeTag:), ((r9 != 0) ? DYVal(@"图集" ) : DYVal(@"视频")));
    r72 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"author");
    r73 = hook_or_fn_0x3b3794(r72, @"author");
    r74 = DYMsg(r67, @selector(setNickname:), r73);
    r75 = DYMsg(r67, @selector(setDouyinID:), @"");
    r76 = DYMsg(r67, @selector(setUid:), r19);
    r77 = DYMsg(r67, @selector(setSecUID:), r21);
    r78 = DYMsg(r67, @selector(setAvatarURL:), @"");
    r79 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r80 = DYMsg(g_data_0x88f320, @selector(stringFromDate:), r79);
    r81 = DYMsg(r67, @selector(setFetchTime:), ((r80 == 0) ? DYVal(@"" ) : DYVal(r80)));
    r82 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"title");
    r83 = hook_or_fn_0x3b3794(r82, @"title");
    r84 = DYMsg(r67, @selector(setDescText:), r83);
    r85 = DYMsg(r67, @selector(setIpLocation:), @"");
    r86 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"createTime");
    r87 = hook_or_fn_0x3b3794(r86, @"createTime");
    r88 = DYMsg(r67, @selector(setPublishTime:), r87);
    r89 = DYMsg(@"", @selector(length));
    if (r89) goto label_0x3b4448;
    r90 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://www.douyin.com/video/%@");

label_0x3b4448: ;
    r91 = DYMsg(r67, @selector(setWorkLink:), r90);
    if (!(r89 == 0)) goto label_0x3b4460;
    r92 = DYMsg(r67, @selector(setPlayCount:), 0);
    r93 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"digg");
    r94 = DYMsg(r93, @selector(longLongValue));
    r95 = DYMsg(r67, @selector(setDiggCount:), r94);
    r96 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"comment");
    r97 = DYMsg(r96, @selector(longLongValue));
    r98 = DYMsg(r67, @selector(setCommentCount:), r97);
    r99 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"collect");
    r100 = DYMsg(r99, @selector(longLongValue));
    r101 = DYMsg(r67, @selector(setCollectCount:), r100);
    r102 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"share");
    r103 = DYMsg(r102, @selector(longLongValue));
    r104 = DYMsg(r67, @selector(setShareCount:), r103);
    r105 = DYMsg(r67, @selector(setDownloadCount:), 0);
    r106 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r107 = DYMsg(r106, @selector(stringForKey:), @"DYInsWorkDataAPIURL");
    r108 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r109 = DYMsg(r107, @selector(stringByTrimmingCharactersInSet:), r108);
    r110 = DYMsg(r106, @selector(stringForKey:), @"DYInsWorkDataAPIKey");
    r111 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r112 = DYMsg(r110, @selector(stringByTrimmingCharactersInSet:), r111);
    r113 = DYMsg(((r109 == 0) ? DYVal(@"" ) : DYVal(r109)), @selector(length));
    if (r113) goto label_0x3b461c;
    r114 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(length));
    if (!r114) goto label_0x3b4848;

label_0x3b461c: ;
    r115 = hook_or_fn_0x3af1bc(r2, ((r109 == 0) ? DYVal(@"" ) : DYVal(r109)), ((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), &local_0x18f);
    r116 = DYMsg(r115, @selector(count));
    if (!r116) goto label_0x3b47c4;
    r117 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r118 = DYMsg(r117, @selector(setTitle:), @"正在解析");
    r119 = DYMsg(r117, @selector(setTone:), 0);
    r120 = DYMsg(r117, @selector(setProgressMode:), 2);
    r121 = DYMsg(r117, @selector(setProgressText:), @"请求中");
    r122 = DYMsg(r117, @selector(setCardAction:), &local_0x100);
    r123 = hook_or_fn_0x02dd28(r117, r6, @"di_work_data_load", &local_0x18f);
    *(&local_0x138 + 0x28) = r123;
    r124 = hook_or_fn_0x3af4c8(r115, 0, ((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), r6);
    r125 = __Block_object_dispose(&local_0x138, 8, ((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), r6);
    r126 = __Block_object_dispose(&local_0x168, 8, ((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), r6);
    goto label_0x3b47d0;

label_0x3b47c4: ;
    return (DYVal(&local_0x190[0x10]))(&local_0x190, 0, 0, 0);
    if (stack_chk_guard != &local_0x190[0x10]) goto label_0x3b4870;
    return arg0;

label_0x3b4848: ;
    return (DYVal(&local_0x190[0x10]))(&local_0x190, 0, 0, 0);
    goto label_0x3b47d4;

label_0x3b4858: ;
    r127 = DYCallSDK(dispatch_once, 0x88f328, __global_block_0x3b4b78);
    goto label_0x3b429c;

label_0x3b4870: ;
    goto label_0x3b48d0;
    goto label_0x3b48e0;
    goto label_0x3b4908;
    goto label_0x3b489c;
    goto label_0x3b48e0;
    goto label_0x3b4908;
    goto label_0x3b48e0;
    goto label_0x3b48f0;

label_0x3b489c: ;
    goto label_0x3b48f0;
    r128 = __Block_object_dispose(&local_0x138, 8);
    r129 = __Block_object_dispose(&local_0x168, 8);
    goto label_0x3b493c;
    goto label_0x3b491c;

label_0x3b48d0: ;
    goto label_0x3b491c;
    goto label_0x3b48e0;
    goto label_0x3b4908;

label_0x3b48e0: ;

label_0x3b48f0: ;
    if (w1 != 1) goto label_0x3b493c;
    r130 = DYCallSDK(objc_begin_catch, v0);
    r131 = DYCallSDK(objc_end_catch, r130);
    goto label_0x3b428c;

label_0x3b4908: ;

label_0x3b491c: ;
    if (w1 != 1) goto label_0x3b493c;
    r132 = DYCallSDK(objc_begin_catch, v0);
    r133 = DYCallSDK(objc_end_catch, r132);
    goto label_0x3b4080;
    r134 = __Unwind_Resume(r133);

label_0x3b3ce8: ;
label_0x3b3d0c: ;
label_0x3b3f8c: ;
label_0x3b3f9c: ;
label_0x3b3fa8: ;
label_0x3b3ff8: ;
label_0x3b4000: ;
label_0x3b4070: ;
label_0x3b4078: ;
label_0x3b4080: ;
label_0x3b4180: ;
label_0x3b41ec: ;
label_0x3b41f8: ;
label_0x3b4280: ;
label_0x3b4460: ;
label_0x3b47d0: ;
label_0x3b47d4: ;
label_0x3b481c: ;
label_0x3b4824: ;
label_0x3b482c: ;
label_0x3b493c: ;
    return (DYVal)DYVal();
}

// [0x3b4940..0x3b4ab0] // Refs: DIWorkDataWindow, UIColor
DYVal hook_or_fn_0x3b4940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    if (arg1 < 1) goto label_0x3b496c;
    r1 = DYMsg(arg0[0x20], @selector(setPlayCount:), arg1);

label_0x3b496c: ;
    if (!arg2) goto label_0x3b4a0c;
    r2 = hook_or_fn_0x3af844(arg2, @[@"digg_count", @"diggCount"], 0);
    r3 = hook_or_fn_0x3af844(arg2, @[@"comment_count", @"commentCount"], 0);
    r4 = hook_or_fn_0x3af844(arg2, @[@"collect_count", @"collectCount", @"favorite_count", @"favoriteCount"], 0);
    r5 = hook_or_fn_0x3af844(arg2, @[@"share_count", @"shareCount"], 0);
    r6 = hook_or_fn_0x3af844(arg2, @[@"download_count", @"downloadCount"], 0);
    if (!r2) goto label_0x3b49d0;
    r7 = DYMsg(arg0[0x20], @selector(setDiggCount:), r2);

label_0x3b49d0: ;
    if (!r3) goto label_0x3b49e0;
    r8 = DYMsg(arg0[0x20], @selector(setCommentCount:), r3);

label_0x3b49e0: ;
    if (!r4) goto label_0x3b49f0;
    r9 = DYMsg(arg0[0x20], @selector(setCollectCount:), r4);

label_0x3b49f0: ;
    if (!r5) goto label_0x3b4a00;
    r10 = DYMsg(arg0[0x20], @selector(setShareCount:), r5);

label_0x3b4a00: ;
    if (!r6) goto label_0x3b4a0c;
    r11 = DYMsg(arg0[0x20], @selector(setDownloadCount:), r6);

label_0x3b4a0c: ;
    r12 = DYMsg(arg0[0x20], @selector(setRemoteFailed:), arg3);
    r13 = DYMsg(arg0[0x20], @selector(setSkipInitialRemoteQuery:), 1);
    if (!g_data_0x88bc40) goto label_0x3b4a44;
    r14 = DYMsg(g_data_0x88bc40, @selector(setHidden:), 1);
    r15 = DYMsg(g_data_0x88bc40, @selector(setRootViewController:), 0);
    g_data_0x88bc40 = 0;
    r16 = DYMsg(DYMsg(objc_getClass("DIWorkDataWindow"), @selector(alloc)), @selector(initWithWindowScene:), arg0[0x28]);
    r17 = DYMsg(r16, @selector(setAllowKeyInput:), 0);
    r18 = DYMsg(r16, @selector(setWindowLevel:), 0);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r20 = DYMsg(r16, @selector(setBackgroundColor:), r19);
    r21 = DYMsg(r16, @selector(setRootViewController:), arg0[0x20]);
    g_data_0x88bc40 = r16;
    r22 = DYMsg(r16, @selector(setHidden:), 0);
    return arg2;

label_0x3b4a44: ;
    return (DYVal)DYVal();
}

// [0x3b4ab0..0x3b4b14] // Refs: DKPromptContent
DYVal hook_or_fn_0x3b4ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x3b4ac4;
    return arg0;

label_0x3b4ac4: ;
    *(v8 + 0x18) = 1;
    r1 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r2 = DYMsg(r1, @selector(setTitle:), @"已取消");
    r3 = DYMsg(r1, @selector(setTone:), 5);
    if (!v0[0x30][0x8][0x28]) goto label_0x3b4b00;
    r4 = DYMsg(v0[0x30][0x8][0x28], @selector(finish:), r1);
    goto label_0x3b4b08;

label_0x3b4b00: ;
    r5 = hook_or_fn_0x02e578(@"di_work_data_load", v0[0x20]);

label_0x3b4b08: ;
    return r1;
}

// [0x3b4b14..0x3b4b18]
DYVal hook_or_fn_0x3b4b14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20][0x8][0x18];
}

// [0x3b4b18..0x3b4b78]
DYVal hook_or_fn_0x3b4b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if ((arg0[0x30][0x8][0x18] & 1)) goto label_0x3b4b6c;
    if (!arg0[0x38][0x8][0x28]) goto label_0x3b4b4c;
    r1 = DYMsg(arg0[0x38][0x8][0x28], @selector(dismiss));
    goto label_0x3b4b54;

label_0x3b4b4c: ;
    r2 = hook_or_fn_0x02e578(@"di_work_data_load", arg0[0x20]);

label_0x3b4b54: ;
    r3 = (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, (arg1 < 1));

label_0x3b4b6c: ;
    return arg2;
}

// [0x3b4b78..0x3b4bac] // GlobalBlock struct @ 0x749ac8 | Refs: NSDateFormatter
DYVal __global_block_invoke_0x3b4b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    g_data_0x88f320 = r1;
    return DYMsg(g_data_0x88f320, @selector(setDateFormat:), @"yyyy-MM-dd HH:mm:ss");
}

#pragma mark - @implementation DIMoreMenuDisplayItem

@implementation DIMoreMenuDisplayItem

// [0x3b4bac..0x3b4bb0]
- (id)configID {
    return self->_configID;
}

// [0x3b4bb0..0x3b4bb4]
- (void)setConfigID:(id)configID {
    self->_configID = configID;
    return;
}

// [0x3b4bb4..0x3b4bb8]
- (id)actionID {
    return self->_actionID;
}

// [0x3b4bb8..0x3b4bbc]
- (void)setActionID:(id)actionID {
    self->_actionID = actionID;
    return;
}

// [0x3b4bbc..0x3b4bc0]
- (id)title {
    return self->_title;
}

// [0x3b4bc0..0x3b4bc4]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x3b4bc4..0x3b4bc8]
- (id)iconKey {
    return self->_iconKey;
}

// [0x3b4bc8..0x3b4bcc]
- (void)setIconKey:(id)iconKey {
    self->_iconKey = iconKey;
    return;
}

// [0x3b4bcc..0x3b4bd0]
- (NSInteger)group {
    return self->_group;
}

// [0x3b4bd0..0x3b4bd4]
- (void)setGroup:(NSInteger)group {
    self->_group = group;
    return;
}


@end
