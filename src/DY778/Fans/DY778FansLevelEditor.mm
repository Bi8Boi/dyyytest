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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    r3 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"scale");
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"scale", arg3);
    if (!(r5 & 1)) goto label_0x236648;
    r6 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"scale");
    r7 = DYMsg(r6, @selector(doubleValue));
    r8 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"capsuleScale");
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"capsuleScale", arg3);
    if (!(r10 & 1)) goto label_0x236698;
    r11 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"capsuleScale");
    r12 = DYMsg(r11, @selector(doubleValue));
    r13 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"fontScale");
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, @"fontScale", arg3);
    if (!(r15 & 1)) goto label_0x2366e4;
    r16 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"fontScale");
    r17 = DYMsg(r16, @selector(doubleValue));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r20 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"text");
    r21 = DYMsg(objc_getClass("NSString"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, @"text", arg3);
    if (!(r22 & 1)) goto label_0x2367b4;
    r23 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"text");
    goto label_0x2367bc;

label_0x2367b4: ;

label_0x2367bc: ;
    r24 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"fill");
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25, @"fill");
    if (!(r26 & 1)) goto label_0x23680c;
    r27 = DYMsg(((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct)), @selector(objectForKeyedSubscript:), @"fill");
    goto label_0x236814;

label_0x23680c: ;

label_0x236814: ;
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x28, &local_0x8, 4);
    if (!(r26 & 1)) goto label_0x236838;
    if (!(r22 & 1)) goto label_0x236844;
    if (stack_chk_guard != stack_chk_guard) goto label_0x236878;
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 / 100));
    r2 = DYMsg(*(arg0 + 0x28), @selector(draft));
    r3 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r1, arg0[0x20]);
    r4 = DYMsg(*(arg0 + 0x28), @selector(badge));
    r5 = DYMsg(*(arg0 + 0x28), @selector(draft));
    r6 = DYMsg(r4, @selector(configureLevel:style:), 0x801630, r5);

label_0x236904: ;
    return *(arg0 + 0x28);
}

// [0x236910..0x2369bc] // Refs: NSNumber
DYVal hook_or_fn_0x236910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x2369b0;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 / 100));
    r2 = DYMsg(*(arg0 + 0x28), @selector(draft));
    r3 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r1, arg0[0x20]);
    r4 = DYMsg(*(arg0 + 0x28), @selector(badge));
    r5 = DYMsg(*(arg0 + 0x28), @selector(draft));
    r6 = DYMsg(r4, @selector(configureLevel:style:), 0x801630, r5);
    r7 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r8 = DYMsg(r7, @selector(reloadData));

label_0x2369b0: ;
    return *(arg0 + 0x28);
}

// [0x2369bc..0x236a18] // Refs: NSUserDefaults
DYVal hook_or_fn_0x2369bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"fans.levelAppearance");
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
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x236a58;
    r3 = DYMsg(arg0, @selector(count));
    if (r3 < 0x12d) goto label_0x236a8c;

label_0x236a58: ;
    if (!arg1) goto label_0x236a84;
    r4 = hook_or_fn_0x246dd8(400, @"主播库最多可保存 300 位主播。");
    *arg1 = r4;
    goto label_0x237270;

label_0x236a84: ;
    goto label_0x237270;

label_0x236a8c: ;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r7 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (!r7) goto label_0x237218;

label_0x236af0: ;

label_0x236af8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x236b08;
    r8 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x236b08: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x23728c;
    r11 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"enabled");
    if (!r11) goto label_0x236b64;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"enabled");
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"enabled");
    if (!(r14 & 1)) goto label_0x23729c;
    r15 = DYMsg(@{@"handle": @(0x801660), @"id": @(9007199261256542), @"name": @(9007199261256542), @"secUID": @(0x801690), @"uid": @(9007199261256542)}, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x250, 16);
    if (!r15) goto label_0x236c10;

label_0x236b80: ;

label_0x236b84: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x236b98;
    r16 = DYCallSDK(objc_enumerationMutation, @{@"handle": @(0x801660), @"id": @(9007199261256542), @"name": @(9007199261256542), @"secUID": @(0x801690), @"uid": @(9007199261256542)});

label_0x236b98: ;
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r18 = hook_or_fn_0x246b88(r17, v8[0]);
    r19 = DYMsg(r18, @selector(length));
    r20 = DYMsg(@{@"handle": @(0x801660), @"id": @(9007199261256542), @"name": @(9007199261256542), @"secUID": @(0x801690), @"uid": @(9007199261256542)}, @selector(objectForKeyedSubscript:), v8[0]);
    r21 = DYMsg(r20, @selector(unsignedIntegerValue));
    if (r19 > r21) goto label_0x237234;
    if ((0 + 1) < r15) goto label_0x236b84;
    r22 = DYMsg(@{@"handle": @(0x801660), @"id": @(9007199261256542), @"name": @(9007199261256542), @"secUID": @(0x801690), @"uid": @(9007199261256542)}, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x250, 16);
    if (r22) goto label_0x236b80;

label_0x236c10: ;
    r23 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"handle");
    r24 = hook_or_fn_0x2372b0(r23, 64, @"handle");
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r26 = hook_or_fn_0x2372b0(r25, 80, @"uid");
    r27 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"secUID");
    r28 = hook_or_fn_0x2372b0(r27, 256, @"secUID");
    r29 = DYMsg(r24, @selector(UTF8String));
    r30 = DYMsg(r24, @selector(lengthOfBytesUsingEncoding:), 4);
    r31 = hook_or_fn_0x24106c(r29, r30, 4);
    r32 = DYMsg(r24, @selector(length));
    if (!r32) goto label_0x236cc8;
    if (!r31) goto label_0x236d50;
    r33 = DYMsg(r26, @selector(length));
    if (!r33) goto label_0x236cdc;
    r34 = hook_or_fn_0x246c80(r26, r30, 4);
    if (!r34) goto label_0x236d50;
    r35 = DYMsg(r28, @selector(length));
    if (!r35) goto label_0x236cf0;
    r36 = hook_or_fn_0x246ce8(r28, r30, 4);
    if (!r36) goto label_0x236d50;
    r37 = DYMsg(r24, @selector(length));
    if (r37) goto label_0x236d08;
    r38 = DYMsg(r26, @selector(length));
    if (r38) goto label_0x236d08;
    r39 = DYMsg(r28, @selector(length));
    if (!r39) goto label_0x236d50;

label_0x236d08: ;
    r40 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r41 = hook_or_fn_0x2372b0(r40, 300, @"id");
    r42 = DYMsg(r41, @selector(length));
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
    r44 = DYMsg(r24, @selector(length));
    if (!r44) goto label_0x236de0;
    r45 = DYMsg(r24, @selector(lowercaseString));
    r46 = DYMsg(@"handle:", @selector(stringByAppendingString:), r45);
    goto label_0x236e38;
    r47 = DYMsg(r46, @selector(length));
    if (!r47) goto label_0x236e10;
    r48 = DYMsg(@"uid:", @selector(stringByAppendingString:), r46);
    goto label_0x236e38;

label_0x236e10: ;
    r49 = DYMsg(@"sec:", @selector(stringByAppendingString:), @selector(iconOnlyMode));
    if (!1) goto label_0x236e48;

label_0x236e48: ;
    if (!0) goto label_0x236e50;

label_0x236e50: ;
    if (!r44) goto label_0x236e64;

label_0x236e64: ;
    r50 = DYMsg(@"id:", @selector(stringByAppendingString:), r49);
    r51 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r50);
    r52 = DYMsg(r24, @selector(length));
    if (!r52) goto label_0x236ee0;
    r53 = DYMsg(r24, @selector(lowercaseString));
    r54 = DYMsg(@"handle:", @selector(stringByAppendingString:), r53);
    r55 = DYMsg(r51, @selector(addObject:), r54);

label_0x236ee0: ;
    r56 = DYMsg(r26, @selector(length));
    if (!r56) goto label_0x236f10;
    r57 = DYMsg(@"uid:", @selector(stringByAppendingString:), r26);
    r58 = DYMsg(r51, @selector(addObject:), r57);
    r59 = DYMsg(@selector(iconOnlyMode), @selector(length));
    if (!r59) goto label_0x236f3c;
    r60 = DYMsg(@"sec:", @selector(stringByAppendingString:), @selector(iconOnlyMode));
    r61 = DYMsg(r51, @selector(addObject:), r60);
    r62 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d0, 16);
    if (!r62) goto label_0x236f94;

label_0x236f58: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x236f68;
    r63 = DYCallSDK(objc_enumerationMutation, r51);

label_0x236f68: ;
    r64 = DYMsg(r19, @selector(containsObject:), v8[0]);
    if (r64) goto label_0x23711c;
    if ((0 + 1) < r62) goto label_0x236f5c;
    r65 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d0, 16);
    if (r65) goto label_0x236f58;
    r66 = DYMsg(r19, @selector(addObjectsFromArray:), r51);
    r67 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r68 = hook_or_fn_0x2372b0(r67, 128, @"name", &local_0x1d0);
    r69 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"roomID");
    r70 = hook_or_fn_0x2372b0(r69, 80, @"roomID", &local_0x1d0);
    r71 = DYMsg(r68, @selector(length));
    if (r71) goto label_0x237048;
    r72 = DYMsg(r24, @selector(length));
    if (r72) goto label_0x237048;
    r73 = DYMsg(r26, @selector(length));

label_0x237048: ;
    r74 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"avatarURL");
    r75 = hook_or_fn_0x23ec94(r74, @"avatarURL");
    r76 = hook_or_fn_0x246c80(r70, @"avatarURL");
    r77 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"enabled");
    if (!r77) goto label_0x23715c;
    r78 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"enabled");
    r79 = DYMsg(r78, @selector(boolValue));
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
    r81 = DYMsg(@selector(iconOnlyMode), @selector(numberWithInt:), v2);
    r82 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x190, &local_0x150, 8);
    r83 = DYMsg((0 + 1), @selector(addObject:), r82);
    if (!r77) goto label_0x2371b8;
    if (!1) goto label_0x237260;
    if ((r24 + 1) < r26) goto label_0x236af8;
    r84 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (r84) goto label_0x236af0;
    r85 = hook_or_fn_0x237328((0 + 1), &local_0x110, (v29 - 0xe0));
    goto label_0x237268;

label_0x237234: ;
    if (!r81) goto label_0x237260;

label_0x237248: ;
    r86 = hook_or_fn_0x246dd8(400);
    *r81 = r86;
    if (stack_chk_guard != v8) goto label_0x2372ac;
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
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r3 = DYMsg(r1, @selector(stringByTrimmingCharactersInSet:), r2);
    r4 = DYMsg(r3, @selector(length));
    return ((r4 > arg1) ? DYVal(@"" ) : DYVal(r3));
}

// [0x237328..0x237390] // Refs: NSPropertyListSerialization
DYVal hook_or_fn_0x237328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSPropertyListSerialization"), @selector(dataWithPropertyList:format:options:error:), arg0, 200, 0, 0);
    if (!r1) goto label_0x23737c;
    r2 = DYMsg(objc_getClass("NSPropertyListSerialization"), @selector(propertyListWithData:options:format:error:), r1, 0, 0, 0);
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
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 1);
    r2 = hook_or_fn_0x236a18(r1, 0, (v29 - 0x78), 1);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x237480;
    r4 = DYMsg(r2, @selector(firstObject));
    r5 = DYMsg(r4, @selector(mutableCopy));
    r6 = hook_or_fn_0x2377a8(r5, arg1, (v29 - 0x78), 1);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"person");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"person", 1);
    if (!(r9 & 1)) goto label_0x237488;
    r10 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"person");
    r11 = hook_or_fn_0x23e2a8(r10, r8, @"person", 1);
    goto label_0x23748c;

label_0x237480: ;
    goto label_0x23766c;

label_0x237488: ;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x237594;
    r14 = hook_or_fn_0x2378f0(r5, 0);
    if (!r14) goto label_0x237594;
    r15 = DYMsg(@[@"uid", @"secUID", @"name", @"avatarURL", @"roomID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x68, 16);
    if (!r15) goto label_0x237558;

label_0x2374e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2374f0;
    r16 = DYCallSDK(objc_enumerationMutation, @[@"uid", @"secUID", @"name", @"avatarURL", @"roomID"]);
    r17 = DYMsg(0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r18 = hook_or_fn_0x246b88(r17, (*DYVal(v8))[0]);
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x237540;
    r20 = DYMsg(0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r21 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r20, (*DYVal(v8))[0]);
    if ((0 + 1) < r15) goto label_0x2374e4;
    r22 = DYMsg(@[@"uid", @"secUID", @"name", @"avatarURL", @"roomID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x68, 16);
    if (r22) goto label_0x2374e0;
    r23 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"handle");
    r24 = hook_or_fn_0x246b88(r23, @"handle", &local_0x68);
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x23768c;
    goto label_0x2376ec;

label_0x237594: ;
    r26 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), @"unresolved", @"profileState");
    r27 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"failure");
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, @"failure", @"profileState");
    if (!(r29 & 1)) goto label_0x237650;
    r30 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"failure");
    r31 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r30, @"resolutionReason");
    r32 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"failureTime");
    r33 = hook_or_fn_0x2379e0(r32, r28, @"failureTime", @"resolutionReason");
    r34 = DYMsg(r23[0xba0], @selector(numberWithDouble:), (d0 + 900));
    r35 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r34, @"resolutionRetryAfter");

label_0x237650: ;
    r36 = hook_or_fn_0x237328(r5);
    if (stack_chk_guard != v8) goto label_0x2377a4;
    return r36;
    r37 = DYMsg(0, @selector(objectForKeyedSubscript:), @"handle");
    r38 = hook_or_fn_0x246b88(r37, @"handle");
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x2376f0;
    r40 = DYMsg(0, @selector(objectForKeyedSubscript:), @"handle");
    r41 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r40, @"handle");

label_0x2376f0: ;
    r42 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"time");
    r43 = hook_or_fn_0x2379e0(r42, @"time");
    r44 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r45 = DYMsg(r44, @selector(timeIntervalSince1970));
    r46 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), @"resolved", @"profileState");
    r47 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r48 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r47, @"cachedAt");
    if ((d0 - d8) <= 0.0) goto label_0x2375ac;
    r49 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), @"0", @"roomID");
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
    r1 = DYMsg(self, @selector(setTitle:), @"等级胶囊样式");
    r2 = hook_or_fn_0x2369bc(r1, @"等级胶囊样式");
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(self, @selector(setDraft:), r3);
    r5 = DYMsg(objc_getClass("DY778FansLevelLabel"), @selector(new));
    r6 = DYMsg(self, @selector(setBadge:), r5);
    r7 = DYMsg(self, @selector(badge));
    r8 = DYMsg(self, @selector(draft));
    r9 = DYMsg(r7, @selector(configureLevel:style:), 0x801630, r8);
    r10 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansLevelEditor")), @selector(viewDidLoad));
    return;
}

// [0x235870..0x2358e4]
- (id)dyinsRightBarButtons {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"保存", self, @selector(save));
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2358e0;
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
    return DYMsg(@[@"主页预览", @"胶囊外观", @""], @selector(objectAtIndexedSubscript:), titleForHeaderInSection);
}

// [0x235908..0x235934]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1;
    r1 = DYMsg(heightForRowAtIndexPath, @selector(section));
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
    r1 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r1) goto label_0x235990;
    r2 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r2 != 2) goto label_0x235d54;
    r3 = hook_or_fn_0x316648(@"恢复默认样式", 0, @"arrow.counterclockwise", 0);
    goto label_0x235f88;

label_0x235990: ;
    r4 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, 0, v4, v5);
    r6 = DYMsg(r4, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(r4, @selector(setSelectionStyle:), 0);
    r8 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r9 = DYMsg(r8, @selector(setText:), @"3.7万");
    r10 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r11 = DYMsg(r8, @selector(setTextColor:), r10);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r10, 0);
    r13 = DYMsg(r8, @selector(setFont:), r12);
    r14 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r15 = DYMsg(r14, @selector(setText:), @"粉丝");
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"粉丝", 0);
    r17 = DYMsg(r14, @selector(setTextColor:), r16);
    r18 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r16, 0);
    r19 = DYMsg(r14, @selector(setFont:), r18);
    r20 = DYMsg(self, @selector(badge));
    r21 = DYMsg(r20, @selector(removeFromSuperview));
    r22 = DYMsg(self, @selector(badge));
    r23 = DYMsg(self, @selector(draft));
    r24 = DYMsg(r22, @selector(configureLevel:style:), 0x801630, r23);
    r25 = DYMsg(self, @selector(badge));
    r26 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 3);
    r27 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r26);
    r28 = DYMsg(r27, @selector(setAlignment:), 3);
    r29 = DYMsg(r27, @selector(setSpacing:), 3);
    r30 = DYMsg(r27, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r31 = DYMsg(r4, @selector(contentView));
    r32 = DYMsg(r31, @selector(addSubview:), r27);
    r33 = DYMsg(r27, @selector(centerXAnchor));
    r34 = DYMsg(r4, @selector(contentView));
    r35 = DYMsg(r34, @selector(centerXAnchor));
    r36 = DYMsg(r33, @selector(constraintEqualToAnchor:), r35);
    r37 = DYMsg(r27, @selector(centerYAnchor));
    r38 = DYMsg(r4, @selector(contentView));
    r39 = DYMsg(r38, @selector(centerYAnchor));
    r40 = DYMsg(r37, @selector(constraintEqualToAnchor:), r39);
    r41 = DYMsg(r27, @selector(leadingAnchor));
    r42 = DYMsg(r4, @selector(contentView));
    r43 = DYMsg(r42, @selector(leadingAnchor));
    r44 = DYMsg(r41, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r43, 3);
    r45 = DYMsg(r27, @selector(trailingAnchor));
    r46 = DYMsg(r4, @selector(contentView));
    r47 = DYMsg(r46, @selector(trailingAnchor));
    r48 = DYMsg(r45, @selector(constraintLessThanOrEqualToAnchor:constant:), r47, 3);
    r49 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 4);
    r50 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r49);
    goto label_0x235f84;
    r51 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r51) goto label_0x235d68;
    r52 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r52 != 1) goto label_0x235e34;
    r53 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r54 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r55 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r56 = DYMsg(r27, @selector(draft));
    r57 = DYMsg(r56, @selector(objectForKeyedSubscript:), ((r53 == 0) ? DYVal(@"capsuleScale" ) : DYVal(@"fontScale")));
    r58 = DYMsg(r57, @selector(doubleValue));
    r59 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r60 = hook_or_fn_0x316ab8(((r54 == 0) ? DYVal(@"胶囊大小" ) : DYVal(@"文字大小")), r59, ((r55 == 0) ? DYVal(@"capsule" ) : DYVal(@"textformat.size")), 1);
    goto label_0x235f80;
    r61 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r62 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r63 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r64 = hook_or_fn_0x316648(((r62 == 2) ? DYVal(@"文字颜色" ) : DYVal(@"背景颜色")), 0, ((r63 == 2) ? DYVal(@"textformat" ) : DYVal(@"paintpalette")), 0);
    r65 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 26, 26));
    r66 = DYMsg(r65, @selector(layer));
    r67 = DYMsg(r66, @selector(setCornerRadius:), 13);
    r68 = DYMsg(r65, @selector(layer));
    r69 = DYMsg(r68, @selector(setBorderWidth:), 1);
    r70 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r71 = DYMsg(r70, @selector(CGColor));
    r72 = DYMsg(r65, @selector(layer));
    r73 = DYMsg(r72, @selector(setBorderColor:), r71);
    r74 = DYMsg(r56, @selector(draft));
    r75 = DYMsg(r74, @selector(objectForKeyedSubscript:), ((r61 == 2) ? DYVal(@"text" ) : DYVal(@"fill")));
    r76 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r77 = hook_or_fn_0x192304(r75, r76, ((r61 == 2) ? DYVal(@"text" ) : DYVal(@"fill")), 0);
    r78 = DYMsg(r65, @selector(setBackgroundColor:), r77);
    r79 = DYMsg(r64, @selector(setAccessoryView:), r65);

label_0x235f80: ;

label_0x235f84: ;
    if (stack_chk_guard != v8) goto label_0x235fa0;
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r2 != 2) goto label_0x23604c;
    r3 = hook_or_fn_0x2365b8(0, v30, didSelectRowAtIndexPath, 1);
    r4 = DYMsg(r3, @selector(mutableCopy));
    r5 = DYMsg(self, @selector(setDraft:), r4);
    r6 = DYMsg(self, @selector(badge));
    r7 = DYMsg(self, @selector(draft));
    r8 = DYMsg(r6, @selector(configureLevel:style:), 0x801630, r7);
    r9 = DYMsg(self, @selector(tableView));
    r10 = DYMsg(r9, @selector(reloadData));
    goto label_0x236240;
    r11 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r11 != 1) goto label_0x236240;
    *&local_0x68 = /* weak */ r9;
    r12 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r12) goto label_0x236074;
    r13 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r13 != 1) goto label_0x23618c;
    r14 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r15 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r16 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r17 = DYMsg(r9, @selector(draft));
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), ((r14 == 0) ? DYVal(@"capsuleScale" ) : DYVal(@"fontScale")));
    r19 = DYMsg(r18, @selector(doubleValue));
    r20 = hook_or_fn_0x4c3af8(r9, ((r15 == 0) ? DYVal(@"胶囊大小" ) : DYVal(@"文字大小")), ((r16 == 0) ? DYVal(70 ) : DYVal(75)), 140);
    goto label_0x236238;
    r21 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r22 = DYMsg(r9, @selector(setColorKey:), ((r21 == 2) ? DYVal(@"text" ) : DYVal(@"fill")));
    r23 = DYMsg(objc_getClass("UIColorPickerViewController"), @selector(new));
    r24 = DYMsg(r23, @selector(setSupportsAlpha:), 0);
    r25 = DYMsg(r9, @selector(draft));
    r26 = DYMsg(r9, @selector(colorKey));
    r27 = DYMsg(r25, @selector(objectForKeyedSubscript:), r26);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r29 = hook_or_fn_0x192304(r27, r28, r26, 140);
    r30 = DYMsg(r23, @selector(setSelectedColor:), r29);
    r31 = DYMsg(r23, @selector(setDelegate:), r9);
    r32 = DYMsg(r9, @selector(presentViewController:animated:completion:), r23, 1, 0);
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
    r1 = DYMsg(colorPickerViewControllerDidSelectColor, @selector(selectedColor));
    r2 = DYMsg(r1, @selector(getRed:green:blue:alpha:), &local_0x38, &local_0x30, &local_0x28, &local_0x20);
    if (!r2) goto label_0x23642c;
    r3 = DYMsg(self, @selector(colorKey));
    if (!r3) goto label_0x236430;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%02X%02X%02X");
    r5 = DYMsg(self, @selector(draft));
    r6 = DYMsg(self, @selector(colorKey));
    r7 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r4, r6);
    r8 = DYMsg(self, @selector(badge));
    r9 = DYMsg(self, @selector(draft));
    r10 = DYMsg(r8, @selector(configureLevel:style:), 0x801630, r9);
    r11 = DYMsg(self, @selector(colorKey));
    r12 = DYMsg(r11, @selector(isEqual:), @"text");
    r13 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), ((r12 != 0) ? 2 : (2 + 1)), 1);
    r14 = DYMsg(colorPickerViewControllerDidSelectColor, @selector(selectedColor));
    r15 = DYMsg(self, @selector(tableView));
    r16 = DYMsg(r15, @selector(cellForRowAtIndexPath:), r13);
    r17 = DYMsg(r16, @selector(accessoryView));
    r18 = DYMsg(r17, @selector(setBackgroundColor:), r14);
    return;

label_0x23642c: ;
label_0x236430: ;
    return;
}

// [0x23643c..0x236504]
- (void)save {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = DYMsg(self, @selector(draft));
    r2 = hook_or_fn_0x2365b8(r1);
    r3 = hook_or_fn_0x191c70(@"fans.levelAppearance", r2);
    r4 = hook_or_fn_0x192874(@"等级胶囊样式已保存", r2);
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(viewControllers));
    r7 = DYMsg(r6, @selector(count));
    if (r7 < 2) goto label_0x2364ec;
    r8 = DYMsg(self, @selector(navigationController));
    r9 = DYMsg(r8, @selector(popViewControllerAnimated:), 1);
    return;

label_0x2364ec: ;
    DYMsg(v0, @selector(dismissViewControllerAnimated:completion:), 1, 0);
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


@end
