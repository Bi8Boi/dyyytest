// ============================================================================
//  DY778FansLevelEditor.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansLevelEditor : DY778RadarTableController <UIColorPickerViewControllerDelegate>
//  Layout    : Binary Class @ 0x8842b0 | Instance Size: 32 bytes
//  Members   : 3 ivars, 7 properties, 17 methods, 8 helper/hook funcs
//  Class Refs: DAITheme, DY778FansLevelLabel, NSArray, NSCharacterSet, NSDate, NSDictionary, NSIndexPath, NSLayoutConstraint (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2365b8..0x23687c] // Refs: NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x2365b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x28, local_0x8;
    DYVal cond, stack_chk_guard;
    double d0 = 0.0;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    r3 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"scale"];
    r4 = [NSNumber class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"scale", arg3);
    if (!(r5 & 1)) goto label_0x236648;
    r6 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"scale"];
    r7 = [(id)r6 doubleValue];
    r8 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"capsuleScale"];
    r9 = [NSNumber class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, @"capsuleScale", arg3);
    if (!(r10 & 1)) goto label_0x236698;
    r11 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"capsuleScale"];
    r12 = [(id)r11 doubleValue];
    r13 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"fontScale"];
    r14 = [NSNumber class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, @"fontScale", arg3);
    if (!(r15 & 1)) goto label_0x2366e4;
    r16 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"fontScale"];
    r17 = [(id)r16 doubleValue];
    r18 = [NSNumber numberWithDouble:d0];
    r19 = [NSNumber numberWithDouble:d0];
    r20 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"text"];
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"text", arg3);
    if (!(r22 & 1)) goto label_0x2367b4;
    r23 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"text"];
    goto label_0x2367bc;

label_0x2367b4: ;

label_0x2367bc: ;
    r24 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"fill"];
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, @"fill");
    if (!(r26 & 1)) goto label_0x23680c;
    r27 = [((cond != 0) ? arg0 : NSDictionary0__struct) objectForKeyedSubscript:@"fill"];
    goto label_0x236814;

label_0x23680c: ;

label_0x236814: ;
    r28 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x8 count:4];
    if (!(r26 & 1)) goto label_0x236838;
    if (!(r22 & 1)) goto label_0x236844;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x236878;
    return r28;

label_0x236878: ;

label_0x236648: ;
label_0x236698: ;
label_0x2366e4: ;
label_0x236838: ;
label_0x236844: ;
    return (DYVal)DYVal();
}

// [0x23687c..0x236910] // Refs: NSNumber
DYVal hook_or_fn_0x23687c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x236904;
    r1 = [NSNumber numberWithDouble:(d0 / 100)];
    r2 = [(id)*(arg0 + 0x28) draft];
    r3 = [(id)r2 setObject:r1 forKeyedSubscript:arg0[0x20]];
    r4 = [(id)*(arg0 + 0x28) badge];
    r5 = [(id)*(arg0 + 0x28) draft];
    r6 = [(id)r4 configureLevel:0x801630 style:r5];

label_0x236904: ;
    return *(arg0 + 0x28);
}

// [0x236910..0x2369bc] // Refs: NSNumber
DYVal hook_or_fn_0x236910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x2369b0;
    r1 = [NSNumber numberWithDouble:(d0 / 100)];
    r2 = [(id)*(arg0 + 0x28) draft];
    r3 = [(id)r2 setObject:r1 forKeyedSubscript:arg0[0x20]];
    r4 = [(id)*(arg0 + 0x28) badge];
    r5 = [(id)*(arg0 + 0x28) draft];
    r6 = [(id)r4 configureLevel:0x801630 style:r5];
    r7 = [(id)*(arg0 + 0x28) tableView];
    r8 = [(id)r7 reloadData];

label_0x2369b0: ;
    return *(arg0 + 0x28);
}

// [0x2369bc..0x236a18] // Refs: NSUserDefaults
DYVal hook_or_fn_0x2369bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"fans.levelAppearance"];
    r3 = hook_or_fn_0x2365b8(r2, arg1, @"fans.levelAppearance", arg3);
    return r3;
}

// [0x236a18..0x2372b0] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x236a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x250, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x236a58;
    r3 = [(id)arg0 count];
    if (r3 < 0x12d) goto label_0x236a8c;

label_0x236a58: ;
    if (!arg1) goto label_0x236a84;
    r4 = hook_or_fn_0x246dd8(400, @"主播库最多可保存 300 位主播。");
    *arg1 = r4;
    goto label_0x237270;

label_0x236a84: ;
    goto label_0x237270;

label_0x236a8c: ;
    r5 = [NSMutableArray array];
    r6 = [NSMutableSet set];
    r7 = [(id)arg0 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x237218;

label_0x236af0: ;

label_0x236af8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x236b08;
    r8 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x236b08: ;
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x23728c;
    r11 = [v8[0] objectForKeyedSubscript:@"enabled"];
    if (!r11) goto label_0x236b64;
    r12 = [v8[0] objectForKeyedSubscript:@"enabled"];
    r13 = [NSNumber class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"enabled");
    if (!(r14 & 1)) goto label_0x23729c;
    r15 = [@{@"handle": 0x801660, @"id": @(9007199261256542), @"name": @(9007199261256542), @"secUID": 0x801690, @"uid": @(9007199261256542)} countByEnumeratingWithState:&local_0xd0 objects:&local_0x250 count:16];
    if (!r15) goto label_0x236c10;

label_0x236b80: ;

label_0x236b84: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x236b98;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @{@"handle": 0x801660, @"id": @(9007199261256542), @"name": @(9007199261256542), @"secUID": 0x801690, @"uid": @(9007199261256542)});

label_0x236b98: ;
    r17 = [v8[0] objectForKeyedSubscript:v8[0]];
    r18 = hook_or_fn_0x246b88(r17, v8[0]);
    r19 = [(id)r18 length];
    r20 = [@{@"handle": 0x801660, @"id": @(9007199261256542), @"name": @(9007199261256542), @"secUID": 0x801690, @"uid": @(9007199261256542)} objectForKeyedSubscript:v8[0]];
    r21 = [(id)r20 unsignedIntegerValue];
    if (r19 hi r21) goto label_0x237234;
    if ((0 + 1) < r15) goto label_0x236b84;
    r22 = [@{@"handle": 0x801660, @"id": @(9007199261256542), @"name": @(9007199261256542), @"secUID": 0x801690, @"uid": @(9007199261256542)} countByEnumeratingWithState:&local_0xd0 objects:&local_0x250 count:16];
    if (r22) goto label_0x236b80;

label_0x236c10: ;
    r23 = [v8[0] objectForKeyedSubscript:@"handle"];
    r24 = hook_or_fn_0x2372b0(r23, 64, @"handle");
    r25 = [v8[0] objectForKeyedSubscript:@"uid"];
    r26 = hook_or_fn_0x2372b0(r25, 80, @"uid");
    r27 = [v8[0] objectForKeyedSubscript:@"secUID"];
    r28 = hook_or_fn_0x2372b0(r27, 256, @"secUID");
    r29 = [(id)r24 UTF8String];
    r30 = [(id)r24 lengthOfBytesUsingEncoding:4];
    r31 = hook_or_fn_0x24106c(r29, r30, 4);
    r32 = [(id)r24 length];
    if (!r32) goto label_0x236cc8;
    if (!r31) goto label_0x236d50;
    r33 = [(id)r26 length];
    if (!r33) goto label_0x236cdc;
    r34 = hook_or_fn_0x246c80(r26, r30, 4);
    if (!r34) goto label_0x236d50;
    r35 = [(id)r28 length];
    if (!r35) goto label_0x236cf0;
    r36 = hook_or_fn_0x246ce8(r28, r30, 4);
    if (!r36) goto label_0x236d50;
    r37 = [(id)r24 length];
    if (r37) goto label_0x236d08;
    r38 = [(id)r26 length];
    if (r38) goto label_0x236d08;
    r39 = [(id)r28 length];
    if (!r39) goto label_0x236d50;

label_0x236d08: ;
    r40 = [v8[0] objectForKeyedSubscript:@"id"];
    r41 = hook_or_fn_0x2372b0(r40, 300, @"id");
    r42 = [(id)r41 length];
    if (!r42) goto label_0x236d90;
    goto label_0x236e64;

label_0x236d50: ;
    if (!r40) goto label_0x236d80;
    r43 = hook_or_fn_0x246dd8(400, @"请填写准确的抖音号或有效的用户标识，数字抖音号不会自动当作 UID。");
    *r40 = r43;
    goto label_0x236d84;

label_0x236d80: ;

label_0x236d84: ;
    goto label_0x2371e0;
    r44 = [(id)r24 length];
    if (!r44) goto label_0x236de0;
    r45 = [(id)r24 lowercaseString];
    r46 = [@"handle:" stringByAppendingString:r45];
    goto label_0x236e38;
    r47 = [(id)r46 length];
    if (!r47) goto label_0x236e10;
    r48 = [@"uid:" stringByAppendingString:r46];
    goto label_0x236e38;

label_0x236e10: ;
    r49 = [@"sec:" stringByAppendingString:@selector(iconOnlyMode)];
    if (!1) goto label_0x236e48;

label_0x236e48: ;
    if (!0) goto label_0x236e50;

label_0x236e50: ;
    if (!r44) goto label_0x236e64;

label_0x236e64: ;
    r50 = [@"id:" stringByAppendingString:r49];
    r51 = [NSMutableArray arrayWithObject:r50];
    r52 = [(id)r24 length];
    if (!r52) goto label_0x236ee0;
    r53 = [(id)r24 lowercaseString];
    r54 = [@"handle:" stringByAppendingString:r53];
    r55 = [(id)r51 addObject:r54];

label_0x236ee0: ;
    r56 = [(id)r26 length];
    if (!r56) goto label_0x236f10;
    r57 = [@"uid:" stringByAppendingString:r26];
    r58 = [(id)r51 addObject:r57];
    r59 = [@selector(iconOnlyMode) length];
    if (!r59) goto label_0x236f3c;
    r60 = [@"sec:" stringByAppendingString:@selector(iconOnlyMode)];
    r61 = [(id)r51 addObject:r60];
    r62 = [(id)r51 countByEnumeratingWithState:&local_0x90 objects:&local_0x1d0 count:16];
    if (!r62) goto label_0x236f94;

label_0x236f58: ;
    if ((*v8) == (*v8)) goto label_0x236f68;
    r63 = DY_SDK_CALL(objc_enumerationMutation, r51);

label_0x236f68: ;
    r64 = [(id)r19 containsObject:v8[0]];
    if (r64) goto label_0x23711c;
    if ((0 + 1) < r62) goto label_0x236f5c;
    r65 = [(id)r51 countByEnumeratingWithState:&local_0x90 objects:&local_0x1d0 count:16];
    if (r65) goto label_0x236f58;
    r66 = [(id)r19 addObjectsFromArray:r51];
    r67 = [v8[0] objectForKeyedSubscript:@"name"];
    r68 = hook_or_fn_0x2372b0(r67, 128, @"name", &local_0x1d0);
    r69 = [v8[0] objectForKeyedSubscript:@"roomID"];
    r70 = hook_or_fn_0x2372b0(r69, 80, @"roomID", &local_0x1d0);
    r71 = [(id)r68 length];
    if (r71) goto label_0x237048;
    r72 = [(id)r24 length];
    if (r72) goto label_0x237048;
    r73 = [(id)r26 length];

label_0x237048: ;
    r74 = [v8[0] objectForKeyedSubscript:@"avatarURL"];
    r75 = hook_or_fn_0x23ec94(r74, @"avatarURL");
    r76 = hook_or_fn_0x246c80(r70, @"avatarURL");
    r77 = [v8[0] objectForKeyedSubscript:@"enabled"];
    if (!r77) goto label_0x23715c;
    r78 = [v8[0] objectForKeyedSubscript:@"enabled"];
    r79 = [(id)r78 boolValue];
    goto label_0x237160;

label_0x23711c: ;
    if (!r68) goto label_0x23714c;
    r80 = hook_or_fn_0x246dd8(409, @"主播库中有重复主播，请删除重复条目后保存。");
    *r68 = r80;
    goto label_0x237150;

label_0x23714c: ;

label_0x237150: ;
    goto label_0x2371d4;

label_0x23715c: ;

label_0x237160: ;
    r81 = [@selector(iconOnlyMode) numberWithInt:v2];
    r82 = [NSDictionary dictionaryWithObjects:&local_0x190 forKeys:&local_0x150 count:8];
    r83 = [(0 + 1) addObject:r82];
    if (!r77) goto label_0x2371b8;
    if (!1) goto label_0x237260;
    if ((r24 + 1) < r26) goto label_0x236af8;
    r84 = [(id)arg0 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (r84) goto label_0x236af0;
    r85 = hook_or_fn_0x237328((0 + 1), &local_0x110, (v29 - 0xe0));
    goto label_0x237268;

label_0x237234: ;
    if (!r81) goto label_0x237260;

label_0x237248: ;
    r86 = hook_or_fn_0x246dd8(400);
    *r81 = r86;
    if ((*stack_chk_guard) != v8) goto label_0x2372ac;
    return 0;

label_0x23728c: ;
    if (!r81) goto label_0x237260;
    goto label_0x237248;

label_0x23729c: ;
    if (!r81) goto label_0x237260;
    goto label_0x237248;

label_0x2372ac: ;

label_0x236b64: ;
label_0x236cc8: ;
label_0x236cdc: ;
label_0x236cf0: ;
label_0x236d90: ;
label_0x236de0: ;
label_0x236e38: ;
label_0x236f10: ;
label_0x236f3c: ;
label_0x236f5c: ;
label_0x236f94: ;
label_0x2371b8: ;
label_0x2371d4: ;
label_0x2371e0: ;
label_0x237218: ;
label_0x237260: ;
label_0x237268: ;
label_0x237270: ;
    return (DYVal)DYVal();
}

// [0x2372b0..0x237328] // Refs: NSCharacterSet
DYVal hook_or_fn_0x2372b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x246b88(arg0, arg1, arg2, arg3);
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [(id)r1 stringByTrimmingCharactersInSet:r2];
    r4 = [(id)r3 length];
    return ((r4 hi arg1) ? @"" : r3);
}

// [0x237328..0x237390] // Refs: NSPropertyListSerialization
DYVal hook_or_fn_0x237328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSPropertyListSerialization dataWithPropertyList:arg0 format:200 options:0 error:0];
    if (!r1) goto label_0x23737c;
    r2 = [NSPropertyListSerialization propertyListWithData:r1 options:0 format:0 error:0];
    goto label_0x237380;

label_0x23737c: ;
    return 0;

label_0x237380: ;
    return (DYVal)DYVal();
}

// [0x237390..0x2377a8] // Refs: NSArray, NSDate, NSDictionary, NSNumber
DYVal hook_or_fn_0x237390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x20, local_0x68;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [NSArray arrayWithObjects:(v29 - 0x78) count:1];
    r2 = hook_or_fn_0x236a18(r1, 0, (v29 - 0x78), 1);
    r3 = [(id)r2 count];
    if (!r3) goto label_0x237480;
    r4 = [(id)r2 firstObject];
    r5 = [(id)r4 mutableCopy];
    r6 = hook_or_fn_0x2377a8(r5, arg1, (v29 - 0x78), 1);
    r7 = [(id)r6 objectForKeyedSubscript:@"person"];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"person", 1);
    if (!(r9 & 1)) goto label_0x237488;
    r10 = [(id)r6 objectForKeyedSubscript:@"person"];
    r11 = hook_or_fn_0x23e2a8(r10, r8, @"person", 1);
    goto label_0x23748c;

label_0x237480: ;
    goto label_0x23766c;

label_0x237488: ;
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x237594;
    r14 = hook_or_fn_0x2378f0(r5, 0);
    if (!r14) goto label_0x237594;
    r15 = [@[@"uid", @"secUID", @"name", @"avatarURL", @"roomID"] countByEnumeratingWithState:&local_0x20 objects:&local_0x68 count:16];
    if (!r15) goto label_0x237558;

label_0x2374e0: ;
    if ((*v8) == (*v8)) goto label_0x2374f0;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @[@"uid", @"secUID", @"name", @"avatarURL", @"roomID"]);
    r17 = [0 objectForKeyedSubscript:(*v8)[0]];
    r18 = hook_or_fn_0x246b88(r17, (*v8)[0]);
    r19 = [(id)r18 length];
    if (!r19) goto label_0x237540;
    r20 = [0 objectForKeyedSubscript:(*v8)[0]];
    r21 = [(id)r5 setObject:r20 forKeyedSubscript:(*v8)[0]];
    if ((0 + 1) < r15) goto label_0x2374e4;
    r22 = [@[@"uid", @"secUID", @"name", @"avatarURL", @"roomID"] countByEnumeratingWithState:&local_0x20 objects:&local_0x68 count:16];
    if (r22) goto label_0x2374e0;
    r23 = [(id)r5 objectForKeyedSubscript:@"handle"];
    r24 = hook_or_fn_0x246b88(r23, @"handle", &local_0x68);
    r25 = [(id)r24 length];
    if (!r25) goto label_0x23768c;
    goto label_0x2376ec;

label_0x237594: ;
    r26 = [(id)r5 setObject:@"unresolved" forKeyedSubscript:@"profileState"];
    r27 = [(*v8) objectForKeyedSubscript:@"failure"];
    r28 = [NSString class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, @"failure", @"profileState");
    if (!(r29 & 1)) goto label_0x237650;
    r30 = [(*v8) objectForKeyedSubscript:@"failure"];
    r31 = [(id)r5 setObject:r30 forKeyedSubscript:@"resolutionReason"];
    r32 = [(*v8) objectForKeyedSubscript:@"failureTime"];
    r33 = hook_or_fn_0x2379e0(r32, r28, @"failureTime", @"resolutionReason");
    r34 = [r23[0xba0] numberWithDouble:(d0 + 900)];
    r35 = [(id)r5 setObject:r34 forKeyedSubscript:@"resolutionRetryAfter"];

label_0x237650: ;
    r36 = hook_or_fn_0x237328(r5);
    if ((*stack_chk_guard) != v8) goto label_0x2377a4;
    return r36;
    r37 = [0 objectForKeyedSubscript:@"handle"];
    r38 = hook_or_fn_0x246b88(r37, @"handle");
    r39 = [(id)r38 length];
    if (!r39) goto label_0x2376f0;
    r40 = [0 objectForKeyedSubscript:@"handle"];
    r41 = [(id)r5 setObject:r40 forKeyedSubscript:@"handle"];

label_0x2376f0: ;
    r42 = [(*v8) objectForKeyedSubscript:@"time"];
    r43 = hook_or_fn_0x2379e0(r42, @"time");
    r44 = [NSDate date];
    r45 = [(id)r44 timeIntervalSince1970];
    r46 = [(id)r5 setObject:@"resolved" forKeyedSubscript:@"profileState"];
    r47 = [NSNumber numberWithDouble:d0];
    r48 = [(id)r5 setObject:r47 forKeyedSubscript:@"cachedAt"];
    if ((d0 - d8) <= 0.0) goto label_0x2375ac;
    r49 = [(id)r5 setObject:@"0" forKeyedSubscript:@"roomID"];
    goto label_0x2375ac;

label_0x2377a4: ;

label_0x23748c: ;
label_0x2374e4: ;
label_0x2374f0: ;
label_0x237540: ;
label_0x237558: ;
label_0x2375ac: ;
label_0x23766c: ;
label_0x23768c: ;
label_0x2376ec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansLevelEditor

@implementation DY778FansLevelEditor

// [0x2357c8..0x235870]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self setTitle:@"等级胶囊样式"];
    r2 = hook_or_fn_0x2369bc(r1, @"等级胶囊样式");
    r3 = [(id)r2 mutableCopy];
    r4 = [self setDraft:r3];
    r5 = [DY778FansLevelLabel new];
    r6 = [self setBadge:r5];
    r7 = [self badge];
    r8 = [self draft];
    r9 = [(id)r7 configureLevel:0x801630 style:r8];
    r10 = [super viewDidLoad];
    return;
}

// [0x235870..0x2358e4]
- (id)dyinsRightBarButtons {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [DAITheme makeTopBarPillButtonWithTitle:@"保存" target:self action:@selector(save)];
    r2 = [NSArray arrayWithObjects:&local_0x0 count:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2358e0;
    return r2;

label_0x2358e0: ;
    return (id)DYVal();
}

// [0x2358e4..0x2358e8]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 3;
}

// [0x2358e8..0x2358f8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return ((numberOfRowsInSection == 1) ? 4 : (0 + 1));
}

// [0x2358f8..0x235908]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    return [@[@"主页预览", @"胶囊外观", @""] objectAtIndexedSubscript:titleForHeaderInSection];
}

// [0x235908..0x235934]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1;
    r1 = [heightForRowAtIndexPath section];
    return 52;
}

// [0x235934..0x235fa4]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79;
    DYVal local_0x78;
    DYVal stack_chk_guard, v29, v4, v5, v8;
    r1 = [cellForRowAtIndexPath section];
    if (!r1) goto label_0x235990;
    r2 = [cellForRowAtIndexPath section];
    if (r2 != 2) goto label_0x235d54;
    r3 = hook_or_fn_0x316648(@"恢复默认样式", 0, @"arrow.counterclockwise", 0);
    goto label_0x235f88;

label_0x235990: ;
    r4 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r5 = [UIColor colorWithRed:0 green:0 blue:v4 alpha:v5];
    r6 = [(id)r4 setBackgroundColor:r5];
    r7 = [(id)r4 setSelectionStyle:0];
    r8 = [UILabel new];
    r9 = [(id)r8 setText:@"3.7万"];
    r10 = [UIColor whiteColor];
    r11 = [(id)r8 setTextColor:r10];
    r12 = [UIFont systemFontOfSize:r10 weight:0];
    r13 = [(id)r8 setFont:r12];
    r14 = [UILabel new];
    r15 = [(id)r14 setText:@"粉丝"];
    r16 = [UIColor colorWithWhite:@"粉丝" alpha:0];
    r17 = [(id)r14 setTextColor:r16];
    r18 = [UIFont systemFontOfSize:r16 weight:0];
    r19 = [(id)r14 setFont:r18];
    r20 = [self badge];
    r21 = [(id)r20 removeFromSuperview];
    r22 = [self badge];
    r23 = [self draft];
    r24 = [(id)r22 configureLevel:0x801630 style:r23];
    r25 = [self badge];
    r26 = [NSArray arrayWithObjects:(v29 - 0x78) count:3];
    r27 = [[UIStackView alloc] initWithArrangedSubviews:r26];
    r28 = [(id)r27 setAlignment:3];
    r29 = [(id)r27 setSpacing:3];
    r30 = [(id)r27 setTranslatesAutoresizingMaskIntoConstraints:0];
    r31 = [(id)r4 contentView];
    r32 = [(id)r31 addSubview:r27];
    r33 = [(id)r27 centerXAnchor];
    r34 = [(id)r4 contentView];
    r35 = [(id)r34 centerXAnchor];
    r36 = [(id)r33 constraintEqualToAnchor:r35];
    r37 = [(id)r27 centerYAnchor];
    r38 = [(id)r4 contentView];
    r39 = [(id)r38 centerYAnchor];
    r40 = [(id)r37 constraintEqualToAnchor:r39];
    r41 = [(id)r27 leadingAnchor];
    r42 = [(id)r4 contentView];
    r43 = [(id)r42 leadingAnchor];
    r44 = [(id)r41 constraintGreaterThanOrEqualToAnchor:r43 constant:3];
    r45 = [(id)r27 trailingAnchor];
    r46 = [(id)r4 contentView];
    r47 = [(id)r46 trailingAnchor];
    r48 = [(id)r45 constraintLessThanOrEqualToAnchor:r47 constant:3];
    r49 = [NSArray arrayWithObjects:&local_0x78 count:4];
    r50 = [NSLayoutConstraint activateConstraints:r49];
    goto label_0x235f84;
    r51 = [cellForRowAtIndexPath row];
    if (!r51) goto label_0x235d68;
    r52 = [cellForRowAtIndexPath row];
    if (r52 != 1) goto label_0x235e34;
    r53 = [cellForRowAtIndexPath row];
    r54 = [cellForRowAtIndexPath row];
    r55 = [cellForRowAtIndexPath row];
    r56 = [(id)r27 draft];
    r57 = [(id)r56 objectForKeyedSubscript:((r53 == 0) ? @"capsuleScale" : @"fontScale")];
    r58 = [(id)r57 doubleValue];
    r59 = [NSString stringWithFormat:@"%.0f%%"];
    r60 = hook_or_fn_0x316ab8(((r54 == 0) ? @"胶囊大小" : @"文字大小"), r59, ((r55 == 0) ? @"capsule" : @"textformat.size"), 1);
    goto label_0x235f80;
    r61 = [cellForRowAtIndexPath row];
    r62 = [cellForRowAtIndexPath row];
    r63 = [cellForRowAtIndexPath row];
    r64 = hook_or_fn_0x316648(((r62 == 2) ? @"文字颜色" : @"背景颜色"), 0, ((r63 == 2) ? @"textformat" : @"paintpalette"), 0);
    r65 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 26, 26)];
    r66 = [(id)r65 layer];
    r67 = [(id)r66 setCornerRadius:13];
    r68 = [(id)r65 layer];
    r69 = [(id)r68 setBorderWidth:1];
    r70 = [DAITheme separatorColor];
    r71 = [(id)r70 CGColor];
    r72 = [(id)r65 layer];
    r73 = [(id)r72 setBorderColor:r71];
    r74 = [(id)r56 draft];
    r75 = [(id)r74 objectForKeyedSubscript:((r61 == 2) ? @"text" : @"fill")];
    r76 = [UIColor whiteColor];
    r77 = hook_or_fn_0x192304(r75, r76, ((r61 == 2) ? @"text" : @"fill"), 0);
    r78 = [(id)r65 setBackgroundColor:r77];
    r79 = [(id)r64 setAccessoryView:r65];

label_0x235f80: ;

label_0x235f84: ;
    if ((*stack_chk_guard) != v8) goto label_0x235fa0;
    return r64;

label_0x235fa0: ;

label_0x235d54: ;
label_0x235d68: ;
label_0x235e34: ;
label_0x235f88: ;
    return (id)DYVal();
}

// [0x235fa4..0x236280]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x68;
    DYVal v0, v30;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (r2 != 2) goto label_0x23604c;
    r3 = hook_or_fn_0x2365b8(0, v30, didSelectRowAtIndexPath, 1);
    r4 = [(id)r3 mutableCopy];
    r5 = [self setDraft:r4];
    r6 = [self badge];
    r7 = [self draft];
    r8 = [(id)r6 configureLevel:0x801630 style:r7];
    r9 = [self tableView];
    r10 = [(id)r9 reloadData];
    goto label_0x236240;
    r11 = [didSelectRowAtIndexPath section];
    if (r11 != 1) goto label_0x236240;
    *&local_0x68 = /* weak */ r9;
    r12 = [didSelectRowAtIndexPath row];
    if (!r12) goto label_0x236074;
    r13 = [didSelectRowAtIndexPath row];
    if (r13 != 1) goto label_0x23618c;
    r14 = [didSelectRowAtIndexPath row];
    r15 = [didSelectRowAtIndexPath row];
    r16 = [didSelectRowAtIndexPath row];
    r17 = [(id)r9 draft];
    r18 = [(id)r17 objectForKeyedSubscript:((r14 == 0) ? @"capsuleScale" : @"fontScale")];
    r19 = [(id)r18 doubleValue];
    r20 = hook_or_fn_0x4c3af8(r9, ((r15 == 0) ? @"胶囊大小" : @"文字大小"), ((r16 == 0) ? 70 : 75), 140);
    goto label_0x236238;
    r21 = [didSelectRowAtIndexPath row];
    r22 = [(id)r9 setColorKey:((r21 == 2) ? @"text" : @"fill")];
    r23 = [UIColorPickerViewController new];
    r24 = [(id)r23 setSupportsAlpha:0];
    r25 = [(id)r9 draft];
    r26 = [(id)r9 colorKey];
    r27 = [(id)r25 objectForKeyedSubscript:r26];
    r28 = [UIColor whiteColor];
    r29 = hook_or_fn_0x192304(r27, r28, r26, 140);
    r30 = [(id)r23 setSelectedColor:r29];
    r31 = [(id)r23 setDelegate:r9];
    r32 = [(id)r9 presentViewController:r23 animated:1 completion:0];
    return;
    goto label_0x236278;
    goto label_0x236274;
    goto label_0x236274;
    goto label_0x236274;
    goto label_0x236274;
    goto label_0x236274;

label_0x236274: ;
    r33 = __Unwind_Resume(v0);

label_0x23604c: ;
label_0x236074: ;
label_0x23618c: ;
label_0x236238: ;
label_0x236240: ;
label_0x236278: ;
    return;
}

// [0x236280..0x23643c]
- (void)colorPickerViewControllerDidSelectColor:(id)colorPickerViewControllerDidSelectColor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x28, local_0x30, local_0x38;
    r1 = [colorPickerViewControllerDidSelectColor selectedColor];
    r2 = [(id)r1 getRed:&local_0x38 green:&local_0x30 blue:&local_0x28 alpha:&local_0x20];
    if (!r2) goto label_0x23642c;
    r3 = [self colorKey];
    if (!r3) goto label_0x236430;
    r4 = [NSString stringWithFormat:@"#%02X%02X%02X"];
    r5 = [self draft];
    r6 = [self colorKey];
    r7 = [(id)r5 setObject:r4 forKeyedSubscript:r6];
    r8 = [self badge];
    r9 = [self draft];
    r10 = [(id)r8 configureLevel:0x801630 style:r9];
    r11 = [self colorKey];
    r12 = [(id)r11 isEqual:@"text"];
    r13 = [NSIndexPath indexPathForRow:((r12 != 0) ? 2 : (2 + 1)) inSection:1];
    r14 = [colorPickerViewControllerDidSelectColor selectedColor];
    r15 = [self tableView];
    r16 = [(id)r15 cellForRowAtIndexPath:r13];
    r17 = [(id)r16 accessoryView];
    r18 = [(id)r17 setBackgroundColor:r14];
    return;

label_0x23642c: ;
label_0x236430: ;
    return;
}

// [0x23643c..0x236504]
- (void)save {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = [self draft];
    r2 = hook_or_fn_0x2365b8(r1);
    r3 = hook_or_fn_0x191c70(@"fans.levelAppearance", r2);
    r4 = hook_or_fn_0x192874(@"等级胶囊样式已保存", r2);
    r5 = [self navigationController];
    r6 = [(id)r5 viewControllers];
    r7 = [(id)r6 count];
    if (r7 < 2) goto label_0x2364ec;
    r8 = [self navigationController];
    r9 = [(id)r8 popViewControllerAnimated:1];
    return;

label_0x2364ec: ;
    [(id)v0 dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x236504..0x236510]
- (id)draft {
    return self->_draft;
}

// [0x236510..0x23653c]
- (void)setDraft:(id)draft {
    self->_draft = draft;
    return;
}

// [0x23653c..0x236548]
- (id)badge {
    return self->_badge;
}

// [0x236548..0x236574]
- (void)setBadge:(id)badge {
    self->_badge = badge;
    return;
}

// [0x236574..0x236580]
- (id)colorKey {
    return self->_colorKey;
}

// [0x236580..0x23658c]
- (void)setColorKey:(id)colorKey {
    self->_colorKey = colorKey;
    return;
}

// [0x23658c..0x2365b8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
