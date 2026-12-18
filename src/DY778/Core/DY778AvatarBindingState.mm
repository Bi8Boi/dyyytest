// ============================================================================
//  DY778AvatarBindingState.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778AvatarBindingState : NSObject
//  Layout    : Binary Class @ 0x883d38 | Instance Size: 40 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 7 helper/hook funcs
//  Class Refs: AWEIMUserDBManager, HTSServiceCenter, NSArray, NSDate, NSDictionary, NSMutableDictionary, NSMutableOrderedSet, NSNumber (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2133fc..0x213420]
DYVal hook_or_fn_0x2133fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88e1b0 = r1;
    return g_data_0x88e1b0;
}

// [0x213450..0x2134ac] // Refs: NSMutableOrderedSet
DYVal hook_or_fn_0x213450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSet));
    r2 = hook_or_fn_0x2134ac(arg0, 0, r1, arg3);
    r3 = DYMsg(r1, @selector(array));
    return r3;
}

// [0x2134ac..0x21369c] // Refs: NSArray, NSString, NSURL
DYVal hook_or_fn_0x2134ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x213614;
    if (arg1 == 7) goto label_0x213614;
    r1 = DYMsg(arg2, @selector(count));
    if (r1 > 15) goto label_0x213614;
    r2 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x213514;
    r4 = DYMsg(arg0, @selector(absoluteString));

label_0x213514: ;
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x21359c;
    r7 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r4);
    r8 = DYMsg(r7, @selector(scheme));
    r9 = DYMsg(r8, @selector(lowercaseString));
    r10 = DYMsg(@[@"https", @"http"], @selector(containsObject:), r9);
    if (!r10) goto label_0x213604;
    r11 = DYMsg(r7, @selector(host));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x21360c;
    r13 = DYMsg(arg2, @selector(addObject:), r4);
    goto label_0x21360c;

label_0x21359c: ;
    r14 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r4, r14);
    if (!(r15 & 1)) goto label_0x21362c;
    r16 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r16) goto label_0x2135fc;

label_0x2135cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2135dc;
    r17 = DYCallSDK(objc_enumerationMutation, r4);
    r18 = hook_or_fn_0x2134ac((*DYVal(v8))[0], (r7 + 1), arg2);
    if ((0 + 1) < r16) goto label_0x2135d0;
    r19 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r19) goto label_0x2135cc;

label_0x2135fc: ;
    goto label_0x213610;

label_0x21360c: ;

label_0x213610: ;
    if (stack_chk_guard != v8) goto label_0x213698;
    return r4;
    r20 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"url_list", @"URLListArray", @"url", @"URL", @"downloadURLList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r20) goto label_0x213614;

label_0x21364c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x21365c;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList", @"url_list", @"URLListArray", @"url", @"URL", @"downloadURLList"]);
    r22 = hook_or_fn_0x190d78(r4, (*DYVal(v8))[0]);
    r23 = hook_or_fn_0x2134ac(r22, (r7 + 1), arg2);
    if ((0 + 1) < r20) goto label_0x213650;
    r24 = DYMsg(@[@"originURLList", @"URLList", @"urlList", @"url_list", @"URLListArray", @"url", @"URL", @"downloadURLList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r24) goto label_0x21364c;
    goto label_0x213614;

label_0x213698: ;

label_0x2135d0: ;
label_0x2135dc: ;
label_0x213604: ;
label_0x213614: ;
label_0x21362c: ;
label_0x213650: ;
label_0x21365c: ;
    return (DYVal)DYVal();
}

// [0x21369c..0x213880] // Refs: NSDictionary, NSMutableOrderedSet, TKKSChatBackingState
DYVal hook_or_fn_0x21369c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x10, local_0x50, local_0x80, local_0xb0;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x213880(arg0, @[@"uid", @"userID"], arg2, arg3);
    r2 = hook_or_fn_0x213880(arg0, @[@"nickname", @"name", @"senderNickName"], arg2, arg3);
    r3 = hook_or_fn_0x213880(arg0, @[@"alias", @"remark_name", @"remark"], arg2, arg3);
    r4 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSet));
    r5 = DYMsg(@[@"avatarLarger", @"avatar_larger", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarStrUrls", @"avatarURL", @"avatar", @"senderPortrait", @"avatarThumb", @"avatar_thumb", @"avatarSmallStrUrl", /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xb0, 16);
    if (!r5) goto label_0x2137a8;

label_0x213748: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x213758;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"avatarLarger", @"avatar_larger", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarStrUrls", @"avatarURL", @"avatar", @"senderPortrait", @"avatarThumb", @"avatar_thumb", @"avatarSmallStrUrl", /* +1 more */]);

label_0x213758: ;
    r7 = hook_or_fn_0x190d78(arg0, v8[0]);
    r8 = hook_or_fn_0x213450(r7, v8[0]);
    r9 = DYMsg(r4, @selector(addObjectsFromArray:), r8);
    if ((0 + 1) < r5) goto label_0x21374c;
    r10 = DYMsg(@[@"avatarLarger", @"avatar_larger", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarStrUrls", @"avatarURL", @"avatar", @"senderPortrait", @"avatarThumb", @"avatar_thumb", @"avatarSmallStrUrl", /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xb0, 16);
    if (r10) goto label_0x213748;

label_0x2137a8: ;
    r11 = DYMsg(r4, @selector(firstObject));
    r12 = DYMsg(r3, @selector(length));
    r13 = DYMsg(r4, @selector(array));
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, &local_0x50, 6);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x21387c;
    return r14;

label_0x21387c: ;

label_0x21374c: ;
    return (DYVal)DYVal();
}

// [0x213880..0x21393c]
DYVal hook_or_fn_0x213880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x213910;

label_0x2138b4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2138c4;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x190d78(arg0, (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x191d50(r3, (*DYVal(v8))[0]);
    r5 = DYMsg(r4, @selector(length));
    if (r5) goto label_0x213918;
    if ((0 + 1) < r1) goto label_0x2138b8;
    r6 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2138b4;
    goto label_0x213918;

label_0x213910: ;
    if (stack_chk_guard != v8) goto label_0x213938;
    return @"";

label_0x213938: ;

label_0x2138b8: ;
label_0x2138c4: ;
label_0x213918: ;
    return (DYVal)DYVal();
}

// [0x21393c..0x213940]
DYVal hook_or_fn_0x21393c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], NSDictionary0__struct, arg0[0x20][0x10], arg3);
}

// [0x213940..0x2140d8] // Refs: AWEIMUserDBManager, HTSServiceCenter, NSArray, NSDate
DYVal hook_or_fn_0x213940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74;
    DYVal local_0x38, local_0x78;
    DYVal stack_chk_guard, v29, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x211eb8(arg0[0x20], arg0[0x38], arg2, arg3);
    if (!(r1 & 1)) goto label_0x213c80;
    if (g_data_0x88e1a0) goto label_0x2139a8;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88e1a0 = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88e1a8 = r3;

label_0x2139a8: ;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 2);
    r5 = DYMsg(r4, @selector(componentsJoinedByString:), @"/");
    r6 = DYMsg(g_data_0x88e1a0, @selector(objectForKeyedSubscript:), r5);
    r7 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r8 = DYMsg(r7, @selector(timeIntervalSince1970));
    if (!r6) goto label_0x213a4c;
    r9 = DYMsg(g_data_0x88e1a8, @selector(objectForKeyedSubscript:), r5);
    r10 = DYMsg(r9, @selector(doubleValue));
    if (!((d8 - d0) > 120)) goto label_0x213d2c;

label_0x213a4c: ;
    r11 = hook_or_fn_0x211e74(((d8 - d0) > 120));
    r12 = hook_or_fn_0x214118(DYCallSDK(NSClassFromString, @"HTSServiceCenter"), @"defaultCenter", 0, 0);
    r13 = hook_or_fn_0x214118(r12, @"getService:", DYCallSDK(NSClassFromString, @"AWEIMUserDBManager"), 1);
    if (r13) goto label_0x213ae0;
    r14 = hook_or_fn_0x214118(DYCallSDK(NSClassFromString, @"AWEIMUserDBManager"), @"sharedInstance", 0, 0);
    r15 = hook_or_fn_0x190d78(r14, @"currentDataBaseUid", 0, 0);
    r16 = hook_or_fn_0x191d50(r15, @"currentDataBaseUid", 0, 0);
    if (!r14) goto label_0x213cb8;
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x213cb8;
    r18 = DYMsg(r16, @selector(isEqual:), r9);
    if (!r18) goto label_0x213cb8;
    r19 = hook_or_fn_0x211eb8(r9, r11, r9, 0);
    if (!r19) goto label_0x213cb8;
    r20 = DYCallSDK(NSSelectorFromString, @"userWithId:readScene:", r11, r9, 0);
    r21 = DYMsg(r14, @selector(methodSignatureForSelector:), r20);
    if (!r21) goto label_0x213e88;
    r22 = DYMsg(r21, @selector(numberOfArguments));
    if (r22 != 4) goto label_0x213e88;
    r23 = DYMsg(r21, @selector(methodReturnType));
    if ((*DYVal(r23)) != 64) goto label_0x213e88;
    r24 = DYMsg(r21, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r24)) != 64) goto label_0x213e88;
    r25 = DYMsg(r21, @selector(getArgumentTypeAtIndex:), 3);
    if (!(*DYVal(r25))) goto label_0x213ba4;
    if ((*DYVal(r25)) == 0x71) goto label_0x213ba4;
    if ((*DYVal(r25)) != 0x51) goto label_0x213e88;
    r26 = DYMsg(r14, r20, ((d8 - d0) > 120));
    r27 = hook_or_fn_0x190d78(r14, @"currentDataBaseUid", ((d8 - d0) > 120), 0);
    r28 = hook_or_fn_0x191d50(r27, @"currentDataBaseUid", ((d8 - d0) > 120), 0);
    r29 = DYMsg(r16, @selector(isEqual:), r28);
    if (!r29) goto label_0x213e94;
    r30 = hook_or_fn_0x211eb8(r9, r11, r28, 0);
    if (!(r30 & 1)) goto label_0x213ea0;
    r31 = hook_or_fn_0x21369c(r26, r11, r28, 0);
    r32 = DYMsg(((d8 - d0) > 120), @selector(isEqual:), r9);
    if (!r32) goto label_0x214050;
    r33 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"uid");
    r34 = DYMsg(r33, @selector(isEqual:), ((d8 - d0) > 120));
    if (!(r34 & 1)) goto label_0x213ea8;
    r35 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"avatar");
    r36 = DYMsg(r35, @selector(length));
    if (((r36 == 0) & 1)) goto label_0x213eac;
    goto label_0x214050;
    r37 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x78, @"avatar", 0);
    goto label_0x213e74;

label_0x213cb8: ;
    r38 = hook_or_fn_0x21369c(0);
    r39 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"uid");
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x213d34;
    r41 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"uid");
    r42 = DYMsg(r41, @selector(isEqual:), arg0[0x30][0x28]);
    if (r42) goto label_0x213d34;
    goto label_0x213db8;

label_0x213d2c: ;
    goto label_0x213e04;

label_0x213d34: ;
    r43 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"name");
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x213d5c;
    goto label_0x213d84;

label_0x213d5c: ;
    r45 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"avatar");
    r46 = DYMsg(r45, @selector(length));

label_0x213d84: ;
    if (((r40 == 0) & 1)) goto label_0x213da4;
    if (((r46 != 0) & 1)) goto label_0x213dac;
    goto label_0x213dbc;
    if (!(r46 != 0)) goto label_0x213dbc;
    r47 = DYMsg(g_data_0x88e1a0, @selector(setObject:forKeyedSubscript:), ((r38 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r38)), arg0[0x30]);
    r48 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r49 = DYMsg(g_data_0x88e1a8, @selector(setObject:forKeyedSubscript:), r48, arg0[0x30]);
    r50 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x38, r48, arg0[0x30]);
    if (stack_chk_guard != arg0[0x30][0x38]) goto label_0x214074;
    return arg0[0x30];

label_0x213e88: ;
    goto label_0x213cbc;

label_0x213e98: ;
    goto label_0x214058;

label_0x213ea0: ;
    goto label_0x21405c;
    r51 = hook_or_fn_0x211eb8(arg0[0x30][0x20], r43);
    if (!r51) goto label_0x213e98;
    r52 = DYCallSDK(NSSelectorFromString, @"userWithId:readScene:readUserOnlyFromIMDB:", r43);
    r53 = DYMsg(&local_0x38, @selector(methodSignatureForSelector:), r52);
    if (!r53) goto label_0x214050;
    r54 = DYMsg(r53, @selector(numberOfArguments));
    if (r54 != 5) goto label_0x214050;
    r55 = DYMsg(r53, @selector(methodReturnType));
    if ((*DYVal(r55)) != 64) goto label_0x214050;
    r56 = DYMsg(r53, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r56)) != 64) goto label_0x214050;
    r57 = DYMsg(r53, @selector(getArgumentTypeAtIndex:), 3);
    if (!(*DYVal(r57))) goto label_0x213f3c;
    if ((*DYVal(r57)) == 0x71) goto label_0x213f3c;
    if ((*DYVal(r57)) != 0x51) goto label_0x214050;
    r58 = DYMsg(r53, @selector(getArgumentTypeAtIndex:), 4);
    if (!(*DYVal(r58))) goto label_0x213f64;
    if ((*DYVal(r58)) == 0x42) goto label_0x213f64;
    if ((*DYVal(r58)) != 0x63) goto label_0x214050;

label_0x213f64: ;
    r59 = DYMsg(&local_0x38, r52, ((r38 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r38)));
    r60 = hook_or_fn_0x190d78(&local_0x38, @"currentDataBaseUid", ((r38 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r38)), 0);
    r61 = hook_or_fn_0x191d50(r60, @"currentDataBaseUid", ((r38 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r38)), 0);
    r62 = DYMsg((r40 == 0), @selector(isEqual:), r61);
    if (!r62) goto label_0x214064;
    r63 = hook_or_fn_0x211eb8(arg0[0x30][0x20], r43, r61, 0);
    if (!(r63 & 1)) goto label_0x21406c;
    r64 = hook_or_fn_0x21369c(r59, r43, r61, 0);
    r65 = DYMsg(r64, @selector(objectForKeyedSubscript:), @"uid");
    r66 = DYMsg(r65, @selector(isEqual:), arg0[0x30][0x20]);
    if (!(r66 & 1)) goto label_0x214078;
    r67 = DYMsg(r64, @selector(objectForKeyedSubscript:), @"avatar");
    r68 = DYMsg(r67, @selector(length));
    if (((r68 == 0) & 1)) goto label_0x21407c;
    goto label_0x214080;

label_0x214050: ;
    goto label_0x213e8c;
    goto label_0x213e98;

label_0x214074: ;
    if (!1) goto label_0x214058;
    r69 = hook_or_fn_0x211eb8(arg0[0x30][0x20], r43);
    goto label_0x214054;
    goto label_0x2140a8;

label_0x2140a8: ;
    if (w1 != 1) goto label_0x2140d4;
    r70 = DYCallSDK(objc_begin_catch);
    r71 = DYCallSDK(objc_end_catch, r70);
    goto label_0x214090;
    if (w1 != 1) goto label_0x2140d4;
    r72 = DYCallSDK(objc_begin_catch, r71);
    r73 = DYCallSDK(objc_end_catch, r72);
    goto label_0x213bbc;

label_0x2140d4: ;
    r74 = __Unwind_Resume();

label_0x213ae0: ;
label_0x213ba4: ;
label_0x213bbc: ;
label_0x213c80: ;
label_0x213cbc: ;
label_0x213da4: ;
label_0x213dac: ;
label_0x213db8: ;
label_0x213dbc: ;
label_0x213e04: ;
label_0x213e74: ;
label_0x213e8c: ;
label_0x213e94: ;
label_0x213ea8: ;
label_0x213eac: ;
label_0x213f3c: ;
label_0x214054: ;
label_0x214058: ;
label_0x21405c: ;
label_0x214064: ;
label_0x21406c: ;
label_0x214078: ;
label_0x21407c: ;
label_0x214080: ;
label_0x214090: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778AvatarBindingState

@implementation DY778AvatarBindingState

// [0x213420..0x213424]
- (id)binding {
    return self->_binding;
}

// [0x213424..0x213428]
- (void)setBinding:(id)binding {
    self->_binding = binding;
    return;
}

// [0x213428..0x21342c]
- (BOOL)loaded {
    return self->_loaded;
}

// [0x21342c..0x213430]
- (void)setLoaded:(BOOL)loaded {
    self->_loaded = loaded;
    return;
}

// [0x213430..0x213434]
- (BOOL)loading {
    return self->_loading;
}

// [0x213434..0x213438]
- (void)setLoading:(BOOL)loading {
    self->_loading = loading;
    return;
}

// [0x213438..0x21343c]
- (double)nextAttempt {
    return self->_nextAttempt;
}

// [0x21343c..0x213440]
- (void)setNextAttempt:(double)nextAttempt {
    self->_nextAttempt = nextAttempt;
    return;
}

// [0x213440..0x213444]
- (NSUInteger)attempts {
    return self->_attempts;
}

// [0x213444..0x213448]
- (void)setAttempts:(NSUInteger)attempts {
    self->_attempts = attempts;
    return;
}


@end
