// ============================================================================
//  DAIJokerProfile.mm
//  Subsystem : DAI / Joker
//  Hierarchy : DAIJokerProfile : NSObject
//  Layout    : Binary Class @ 0x889260 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 13 methods, 44 helper/hook funcs
//  Pref Keys : DYInsJokerProfileDidChangeNotification, dai_joker_saved_target_v32
//  Class Refs: AWEAwemeStatisticsModel, AWEDetailAwemeCollectionViewCell, AWENetworkService, AWEProfilePullRefreshComponent, AWEProfileResponseModel, AWEProfileUtilities, AWESearchUserManager, AWEURLModel (+37 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1af608..0x1af650] // Refs: DAIConfig
DYVal hook_or_fn_0x1af608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setHasAcceptedJokerDisclaimer:), 1);
    if (!arg0[0x20]) goto label_0x1af648;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], 1, arg3);

label_0x1af648: ;
    return v0;
}

// [0x1af650..0x1af6c0]
DYVal hook_or_fn_0x1af650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x1af6c0..0x1afa38] // Refs: AWENetworkService, NSDictionary, NSError, NSMutableArray
DYVal hook_or_fn_0x1af6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x38, local_0x60, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x1af7e0;
    if (!arg2) goto label_0x1af778;
    r1 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:modelClass:completion:", arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1af778;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r1, arg0);
    goto label_0x1afa10;
    if (r1 != 1) goto label_0x1afa34;
    r4 = DYCallSDK(objc_begin_catch, arg3, r1, arg0, arg1);
    r5 = DYCallSDK(objc_end_catch, r4, r1, arg0, arg1);

label_0x1af778: ;
    r6 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:");
    r7 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r6);
    if (!(r7 & 1)) goto label_0x1af7e0;
    r8 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r6, arg0);
    goto label_0x1afa10;
    if (r6 != 1) goto label_0x1afa34;
    r9 = DYCallSDK(objc_begin_catch, arg3, r6, arg0, arg1);
    r10 = DYCallSDK(objc_end_catch, r9, r6, arg0, arg1);

label_0x1af7e0: ;
    r11 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), arg0);
    r12 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r13 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r13) goto label_0x1af8c8;

label_0x1af840: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1af850;
    r14 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x1af850: ;
    r15 = DYMsg(arg1, @selector(objectForKeyedSubscript:), v8[0]);
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@");
    r17 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), v8[0], r16);
    r18 = DYMsg(r12, @selector(addObject:), r17);
    if ((0 + 1) < r13) goto label_0x1af844;
    r19 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r19) goto label_0x1af840;
    r20 = DYMsg(r11, @selector(setQueryItems:), r12);
    r21 = DYMsg(r11, @selector(URL));
    if ((r21 == 0)) goto label_0x1af990;
    r22 = DYMsg(r11, @selector(URL));
    r23 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r22);
    r24 = DYMsg(r23, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X)", @"User-Agent");
    r25 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r26 = DYMsg(r25, @selector(dataTaskWithRequest:completionHandler:), r23, &local_0x38);
    r27 = DYMsg(r26, @selector(resume));
    goto label_0x1afa00;

label_0x1af990: ;
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe8), &local_0xf0, 1);
    r29 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DAIJoker", -1, r28);
    return (DYVal(@selector(iconOnlyMode)))(arg3, 0, r29, -1);

label_0x1afa10: ;
    if (stack_chk_guard != v8) goto label_0x1afa30;
    return arg0;

label_0x1afa30: ;

label_0x1afa34: ;
    r30 = __Unwind_Resume();

label_0x1af844: ;
label_0x1af8c8: ;
label_0x1afa00: ;
    return (DYVal)DYVal();
}

// [0x1afa38..0x1afa48]
DYVal hook_or_fn_0x1afa38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x1afa44;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);

label_0x1afa44: ;
    return v0;
}

// [0x1afa48..0x1afa58]
DYVal hook_or_fn_0x1afa48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x1afa54;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);

label_0x1afa54: ;
    return v0;
}

// [0x1afa58..0x1afad4] // Refs: NSJSONSerialization
DYVal hook_or_fn_0x1afa58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (arg3) goto label_0x1afab0;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1afab0;
    r2 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg1, 0, 0);
    if (!arg0[0x20]) goto label_0x1afaa8;
    return (arg0[0x20][0x10])(arg0[0x20], r2, 0, 0);
    goto label_0x1afac0;

label_0x1afab0: ;
    if (!arg0[0x20]) goto label_0x1afac0;
    return (arg0[0x20][0x10])(arg0[0x20], 0, arg3);
    return arg1;

label_0x1afaa8: ;
label_0x1afac0: ;
    return (DYVal)DYVal();
}

// [0x1afad4..0x1afbd4] // Refs: NSDictionary
DYVal hook_or_fn_0x1afad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v0, v1;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1afb24;
    r3 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"user");
    r4 = hook_or_fn_0x1afbd4(r3, r1, @"user", arg3);
    goto label_0x1afb5c;

label_0x1afb24: ;
    if (!v0) goto label_0x1afb78;
    r5 = hook_or_fn_0x1b0160(@"user");
    if (r5) goto label_0x1afb44;
    r6 = hook_or_fn_0x1b01c8(arg0[0x20], @"user");
    if (!r6) goto label_0x1afb78;
    r7 = hook_or_fn_0x1b096c(r6, arg0[0x28], arg0[0x38]);
    goto label_0x1afbc8;
    r8 = hook_or_fn_0x1af6c0(@"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r6, 0, &local_0x0);
    return arg0[0x20];

label_0x1afb44: ;
label_0x1afb5c: ;
label_0x1afb78: ;
label_0x1afbc8: ;
    return (DYVal)DYVal();
}

// [0x1afbd4..0x1b0160] // Refs: DAIJokerTarget, NSArray, NSDictionary
DYVal hook_or_fn_0x1afbd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1afd88;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"nickname");
    r4 = hook_or_fn_0x1b2994(r3, r1, @"nickname", arg3);
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x1b2994(r5, r1, @"uid", arg3);
    r7 = DYMsg(r4, @selector(length));
    if (r7) goto label_0x1afc58;
    r8 = DYMsg(r6, @selector(length));
    if (!r8) goto label_0x1afdbc;
    r9 = DYMsg(DYMsg(objc_getClass("DAIJokerTarget"), @selector(alloc)), @selector(init));
    r10 = DYMsg(r9, @selector(setUid:), r6);
    r11 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"sec_uid");
    r12 = hook_or_fn_0x1b2994(r11, r1, @"sec_uid", arg3);
    r13 = DYMsg(r9, @selector(setSecUid:), r12);
    r14 = DYMsg(r4, @selector(length));
    r15 = DYMsg(r9, @selector(setNickname:), ((r14 == 0) ? DYVal(@"抖音用户" ) : DYVal(r4)));
    r16 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"unique_id");
    r17 = hook_or_fn_0x1b2994(r16, r1, @"unique_id", arg3);
    r18 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"short_id");
    r19 = hook_or_fn_0x1b2994(r18, r1, @"short_id", arg3);
    r20 = DYMsg(r17, @selector(length));
    r21 = DYMsg(r9, @selector(setUniqueId:), ((r20 == 0) ? DYVal(r19 ) : DYVal(r17)));
    r22 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"signature");
    r23 = hook_or_fn_0x1b2994(r22, r1, @"signature", arg3);
    r24 = DYMsg(r9, @selector(setSignatureText:), r23);
    r25 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"avatar_larger");
    if (!r25) goto label_0x1afd90;
    goto label_0x1afde4;

label_0x1afd88: ;
    goto label_0x1b0150;

label_0x1afd90: ;
    r26 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"avatar_medium");
    if (!r26) goto label_0x1afdc4;
    goto label_0x1afde4;

label_0x1afdbc: ;
    goto label_0x1b0148;

label_0x1afdc4: ;
    r27 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"avatar_thumb");

label_0x1afde4: ;
    r28 = hook_or_fn_0x1b48f4(r27);
    r29 = DYMsg(0, @selector(setAvatarURL:), r28);
    if (!1) goto label_0x1afe0c;

label_0x1afe0c: ;
    if (r25) goto label_0x1afe14;
    r30 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"cover_url");
    r31 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r30, r31, @"cover_url");
    if (!(r32 & 1)) goto label_0x1afe60;
    r33 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"cover_url");
    goto label_0x1afe64;

label_0x1afe60: ;
    r34 = DYMsg(0, @selector(count));
    if (!r34) goto label_0x1afe9c;
    r35 = DYMsg(0, @selector(firstObject));
    r36 = hook_or_fn_0x1b48f4(r35);
    goto label_0x1afea4;

label_0x1afe9c: ;
    r37 = DYMsg(0, @selector(setCoverURL:), @"");
    if (!r34) goto label_0x1afeb8;

label_0x1afeb8: ;
    r38 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"ip_location");
    r39 = hook_or_fn_0x1b2994(r38, @"ip_location");
    r40 = DYMsg(0, @selector(setIpLocation:), r39);
    r41 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"city");
    r42 = hook_or_fn_0x1b2994(r41, @"city");
    r43 = DYMsg(0, @selector(setCity:), r42);
    r44 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"province");
    r45 = hook_or_fn_0x1b2994(r44, @"province");
    r46 = DYMsg(0, @selector(setProvince:), r45);
    r47 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"custom_verify");
    r48 = hook_or_fn_0x1b2994(r47, @"custom_verify");
    r49 = DYMsg(0, @selector(setCustomVerify:), r48);
    r50 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"enterprise_verify_reason");
    r51 = hook_or_fn_0x1b2994(r50, @"enterprise_verify_reason");
    r52 = DYMsg(0, @selector(setEnterpriseVerifyReason:), r51);
    r53 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"verification_type");
    r54 = DYMsg(r53, @selector(integerValue));
    r55 = DYMsg(0, @selector(setVerificationType:), r54);
    r56 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"gender");
    r57 = DYMsg(r56, @selector(integerValue));
    r58 = DYMsg(0, @selector(setGender:), r57);
    r59 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"birthday");
    r60 = hook_or_fn_0x1b2994(r59, @"birthday");
    r61 = DYMsg(0, @selector(setBirthday:), r60);
    r62 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"school_name");
    r63 = hook_or_fn_0x1b2994(r62, @"school_name");
    r64 = DYMsg(0, @selector(setSchoolName:), r63);
    r65 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"total_favorited");
    r66 = DYMsg(r65, @selector(longLongValue));
    r67 = DYMsg(0, @selector(setTotalFavorited:), r66);
    r68 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"following_count");
    r69 = DYMsg(r68, @selector(longLongValue));
    r70 = DYMsg(0, @selector(setFollowingCount:), r69);
    r71 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"follower_count");
    r72 = DYMsg(r71, @selector(longLongValue));
    r73 = DYMsg(0, @selector(setFollowerCount:), r72);
    r74 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"aweme_count");
    r75 = DYMsg(r74, @selector(longLongValue));
    r76 = DYMsg(0, @selector(setAwemeCount:), r75);
    r77 = DYMsg(0, @selector(setRawTargetUserModel:), 0);
    r78 = hook_or_fn_0x1b0f14(0, 0);
    r79 = DYMsg(0, @selector(setDisplayUserModel:), r78);
    return 0;

label_0x1afc58: ;
label_0x1afe14: ;
label_0x1afe64: ;
label_0x1afea4: ;
label_0x1b0148: ;
label_0x1b0150: ;
    return (DYVal)DYVal();
}

// [0x1b0160..0x1b01c8]
DYVal hook_or_fn_0x1b0160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1b01b0;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1b01b0;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1b01b0;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1b01b4;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x1b01b0: ;
    return 0;

label_0x1b01b4: ;
    return (DYVal)DYVal();
}

// [0x1b01c8..0x1b096c] // Refs: DAIJokerTarget, NSArray
DYVal hook_or_fn_0x1b01c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v29, v8;
    if (!arg0) goto label_0x1b03ec;
    r1 = hook_or_fn_0x1b0160(arg0, @"nickname", arg2, arg3);
    r2 = hook_or_fn_0x1b2994(r1, @"nickname", arg2, arg3);
    r3 = hook_or_fn_0x1b0160(arg0, @"userID", arg2, arg3);
    r4 = hook_or_fn_0x1b2994(r3, @"userID", arg2, arg3);
    r5 = DYMsg(r2, @selector(length));
    if (r5) goto label_0x1b0248;
    r6 = DYMsg(r4, @selector(length));
    if (!r6) goto label_0x1b0420;
    r7 = DYMsg(DYMsg(objc_getClass("DAIJokerTarget"), @selector(alloc)), @selector(init));
    r8 = DYMsg(r7, @selector(setUid:), r4);
    r9 = hook_or_fn_0x1b0160(arg0, @"secUserID", r4, arg3);
    r10 = hook_or_fn_0x1b2994(r9, @"secUserID", r4, arg3);
    r11 = DYMsg(r7, @selector(setSecUid:), r10);
    r12 = DYMsg(r2, @selector(length));
    r13 = DYMsg(r7, @selector(setNickname:), ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)));
    r14 = hook_or_fn_0x1b0160(arg0, @"uniqueIDForShow", ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)), arg3);
    r15 = hook_or_fn_0x1b2994(r14, @"uniqueIDForShow", ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)), arg3);
    r16 = hook_or_fn_0x1b0160(arg0, @"uniqueID", ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)), arg3);
    r17 = hook_or_fn_0x1b2994(r16, @"uniqueID", ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)), arg3);
    r18 = hook_or_fn_0x1b0160(arg0, @"uniqueId", ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)), arg3);
    r19 = hook_or_fn_0x1b2994(r18, @"uniqueId", ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)), arg3);
    r20 = hook_or_fn_0x1b0160(arg0, @"shortID", ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)), arg3);
    r21 = hook_or_fn_0x1b2994(r20, @"shortID", ((r12 == 0) ? DYVal(@"抖音用户" ) : DYVal(r2)), arg3);
    r22 = DYMsg(r15, @selector(length));
    if (r22) goto label_0x1b0374;
    r23 = DYMsg(r17, @selector(length));
    if (r23) goto label_0x1b0374;
    r24 = DYMsg(r19, @selector(length));

label_0x1b0374: ;
    r25 = DYMsg(r7, @selector(setUniqueId:), v2);
    r26 = hook_or_fn_0x1b0160(arg0, @"signature");
    r27 = hook_or_fn_0x1b2994(r26, @"signature");
    r28 = DYMsg(r7, @selector(setSignatureText:), r27);
    r29 = hook_or_fn_0x1b0160(arg0, @"avatarLarger", r27);
    if (!r29) goto label_0x1b03f4;
    goto label_0x1b0448;

label_0x1b03ec: ;
    goto label_0x1b094c;

label_0x1b03f4: ;
    r30 = hook_or_fn_0x1b0160(arg0, @"avatarMedium");
    if (!r30) goto label_0x1b0428;
    goto label_0x1b0448;

label_0x1b0420: ;
    goto label_0x1b0944;

label_0x1b0428: ;
    r31 = hook_or_fn_0x1b0160(arg0, @"avatarThumb");

label_0x1b0448: ;
    r32 = hook_or_fn_0x1b48f4(r31);
    r33 = DYMsg(r7, @selector(setAvatarURL:), r32);
    if (!1) goto label_0x1b046c;

label_0x1b046c: ;
    if (r29) goto label_0x1b0478;
    r34 = DYMsg(@[@"coverURL", @"profileCover", @"roomCover"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r34) goto label_0x1b0508;

label_0x1b04ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b04bc;
    r35 = DYCallSDK(objc_enumerationMutation, @[@"coverURL", @"profileCover", @"roomCover"]);

label_0x1b04bc: ;
    r36 = hook_or_fn_0x1b0160(arg0, v8[0]);
    r37 = hook_or_fn_0x1b48f4(r36, v8[0]);
    r38 = DYMsg(r37, @selector(length));
    if (r38) goto label_0x1b05dc;
    if ((0 + 1) < r34) goto label_0x1b04b0;
    r39 = DYMsg(@[@"coverURL", @"profileCover", @"roomCover"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r39) goto label_0x1b04ac;
    r40 = DYMsg(@[@"coverUrls", @"whiteCoverUrl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r40) goto label_0x1b05d8;

label_0x1b0534: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b0544;
    r41 = DYCallSDK(objc_enumerationMutation, @[@"coverUrls", @"whiteCoverUrl"]);

label_0x1b0544: ;
    r42 = hook_or_fn_0x1b0160(arg0, v8[0]);
    r43 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43);
    if (!(r44 & 1)) goto label_0x1b05bc;
    r45 = DYMsg(r42, @selector(count));
    if (!r45) goto label_0x1b05bc;
    r46 = DYMsg(r42, @selector(firstObject));
    r47 = hook_or_fn_0x1b48f4(r46, r43);
    r48 = DYMsg(r47, @selector(length));
    if (!r48) goto label_0x1b05ac;
    if (r48) goto label_0x1b05dc;
    goto label_0x1b05c0;
    if ((0 + 1) < r40) goto label_0x1b0538;
    r49 = DYMsg(@[@"coverUrls", @"whiteCoverUrl"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r49) goto label_0x1b0534;
    r50 = DYMsg(r7, @selector(setCoverURL:), @"");
    r51 = hook_or_fn_0x1b0160(arg0, @"ipLocation", @"", &local_0xc0);
    r52 = hook_or_fn_0x1b2994(r51, @"ipLocation", @"", &local_0xc0);
    r53 = DYMsg(r7, @selector(setIpLocation:), r52);
    r54 = hook_or_fn_0x1b0160(arg0, @"city", r52, &local_0xc0);
    r55 = hook_or_fn_0x1b2994(r54, @"city", r52, &local_0xc0);
    r56 = DYMsg(r7, @selector(setCity:), r55);
    r57 = hook_or_fn_0x1b0160(arg0, @"province", r55, &local_0xc0);
    r58 = hook_or_fn_0x1b2994(r57, @"province", r55, &local_0xc0);
    r59 = DYMsg(r7, @selector(setProvince:), r58);
    r60 = hook_or_fn_0x1b0160(arg0, @"customVerify", r58, &local_0xc0);
    r61 = hook_or_fn_0x1b2994(r60, @"customVerify", r58, &local_0xc0);
    r62 = DYMsg(r7, @selector(setCustomVerify:), r61);
    r63 = hook_or_fn_0x1b0160(arg0, @"enterpriseVerifyReason", r61, &local_0xc0);
    r64 = hook_or_fn_0x1b2994(r63, @"enterpriseVerifyReason", r61, &local_0xc0);
    r65 = DYMsg(r7, @selector(setEnterpriseVerifyReason:), r64);
    r66 = hook_or_fn_0x1b0160(arg0, @"verificationType", r64, &local_0xc0);
    r67 = DYMsg(r66, @selector(integerValue));
    r68 = DYMsg(r7, @selector(setVerificationType:), r67);
    r69 = hook_or_fn_0x1b0160(arg0, @"gender", r67, &local_0xc0);
    r70 = DYMsg(r69, @selector(integerValue));
    r71 = DYMsg(r7, @selector(setGender:), r70);
    r72 = hook_or_fn_0x1b0160(arg0, @"birthday", r70, &local_0xc0);
    r73 = hook_or_fn_0x1b2994(r72, @"birthday", r70, &local_0xc0);
    r74 = DYMsg(r7, @selector(setBirthday:), r73);
    r75 = hook_or_fn_0x1b0160(arg0, @"schoolName", r73, &local_0xc0);
    r76 = hook_or_fn_0x1b2994(r75, @"schoolName", r73, &local_0xc0);
    r77 = DYMsg(r7, @selector(setSchoolName:), r76);
    r78 = hook_or_fn_0x1b0160(arg0, @"totalFavorited", r76, &local_0xc0);
    r79 = DYMsg(r78, @selector(longLongValue));
    if (r79) goto label_0x1b0810;
    r80 = hook_or_fn_0x1b0160(arg0, @"favoritedCount", r79, &local_0xc0);
    r81 = DYMsg(r80, @selector(longLongValue));

label_0x1b0810: ;
    r82 = DYMsg(r7, @selector(setTotalFavorited:), v2);
    if (r79) goto label_0x1b0828;
    r83 = hook_or_fn_0x1b0160(arg0, @"followingCount");
    r84 = DYMsg(r83, @selector(longLongValue));
    if (r84) goto label_0x1b0874;
    r85 = hook_or_fn_0x1b0160(arg0, @"followCount", r84);
    r86 = DYMsg(r85, @selector(longLongValue));

label_0x1b0874: ;
    r87 = DYMsg(r7, @selector(setFollowingCount:), v2);
    if (r84) goto label_0x1b0884;
    r88 = hook_or_fn_0x1b0160(arg0, @"followerCount");
    r89 = DYMsg(r88, @selector(longLongValue));
    if (r89) goto label_0x1b08d0;
    r90 = hook_or_fn_0x1b0160(arg0, @"fansCount", r89);
    r91 = DYMsg(r90, @selector(longLongValue));

label_0x1b08d0: ;
    r92 = DYMsg(r7, @selector(setFollowerCount:), v2);
    if (r89) goto label_0x1b08e0;
    r93 = hook_or_fn_0x1b0160(arg0, @"awemeCount");
    r94 = DYMsg(r93, @selector(longLongValue));
    r95 = DYMsg(r7, @selector(setAwemeCount:), r94);
    r96 = DYMsg(r7, @selector(setRawTargetUserModel:), arg0);
    r97 = hook_or_fn_0x1b0f14(r7, @"awemeCount", arg0);
    r98 = DYMsg(r7, @selector(setDisplayUserModel:), r97);
    if (stack_chk_guard != v8) goto label_0x1b0968;
    return r7;

label_0x1b0968: ;

label_0x1b0248: ;
label_0x1b0478: ;
label_0x1b04b0: ;
label_0x1b0508: ;
label_0x1b0538: ;
label_0x1b05ac: ;
label_0x1b05bc: ;
label_0x1b05c0: ;
label_0x1b05d8: ;
label_0x1b05dc: ;
label_0x1b0828: ;
label_0x1b0884: ;
label_0x1b08e0: ;
label_0x1b0944: ;
label_0x1b094c: ;
    return (DYVal)DYVal();
}

// [0x1b096c..0x1b0b48] // Refs: DAITheme, NSString
DYVal hook_or_fn_0x1b096c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x50;
    if (!arg1) goto label_0x1b0b38;
    r1 = DYMsg(arg0, @selector(nickname));
    r2 = DYMsg(arg0, @selector(uniqueId));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1b09e4;
    r4 = DYMsg(arg0, @selector(uniqueId));
    goto label_0x1b0a24;

label_0x1b09e4: ;
    r5 = DYMsg(arg0, @selector(uid));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1b0a18;
    r7 = DYMsg(arg0, @selector(uid));
    goto label_0x1b0a24;

label_0x1b0a18: ;

label_0x1b0a24: ;
    r8 = DYMsg(arg0, @selector(totalFavorited));
    r9 = hook_or_fn_0x1b0d2c(r8);
    r10 = DYMsg(arg0, @selector(followingCount));
    r11 = hook_or_fn_0x1b0d2c(r10);
    r12 = DYMsg(arg0, @selector(followerCount));
    r13 = hook_or_fn_0x1b0d2c(r12);
    r14 = DYMsg(arg0, @selector(awemeCount));
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"昵称：%@\n抖音号：%@\n获赞 %@ · 关注 %@ · 粉丝 %@ · 作品 %lld\n\n开启后将保留抖音原生「我」主页界面，仅在本机展示层替换为对方资料与作品列表，不改服务器真实资料、不影响真实刷视频/点赞/关注/私信。\n\n恢复方式：在「我」主页下拉刷新或在「伪装主页」设置页点击立即恢复；重启抖音默认持续保持伪装。");
    if (!0) goto label_0x1b0aa4;

label_0x1b0aa4: ;
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg1, @"eyeglasses", @"确认伪装主页目标", r15, @"确认伪装", @"取消", &local_0x50, 0x751218);
    return arg0;

label_0x1b0b38: ;
    return (DYVal)DYVal();
}

// [0x1b0b48..0x1b0bac]
DYVal hook_or_fn_0x1b0b48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x1b0bac..0x1b0c34] // Refs: NSDictionary
DYVal hook_or_fn_0x1b0bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b0bec;
    r3 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"user");
    goto label_0x1b0bf0;

label_0x1b0bec: ;

label_0x1b0bf0: ;
    r4 = hook_or_fn_0x1afbd4(0);
    if (!r4) goto label_0x1b0c18;
    r5 = hook_or_fn_0x1b096c(r4);
    goto label_0x1b0c24;

label_0x1b0c18: ;
    r6 = hook_or_fn_0x1b0c34(@"未能拉取对方资料，请直接打开对方主页后点击右上角「伪装主页」");
    return 0;

label_0x1b0c24: ;
    return (DYVal)DYVal();
}

// [0x1b0c34..0x1b0c80]
DYVal hook_or_fn_0x1b0c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1b0c74;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;

label_0x1b0c74: ;
    return (DYVal)DYVal();
}

// [0x1b0c80..0x1b0d2c] // Refs: DAIVideoExtractor, DKPromptContent, UIImage
DYVal hook_or_fn_0x1b0c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTone:), 1);
    r4 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.badge.checkmark");
    r5 = DYMsg(r2, @selector(setIcon:), r4);
    r6 = DYMsg(r2, @selector(setTitle:), arg0[0x20]);
    r7 = DYMsg(r1, @selector(windowScene));
    r8 = hook_or_fn_0x02e570(r2, r7, @"dyins.joker", arg3);
    return r1;
}

// [0x1b0d2c..0x1b0dc4] // Refs: NSString
DYVal hook_or_fn_0x1b0d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2, v8;
    if (arg0 < 0x5f5e100) goto label_0x1b0d70;
    goto label_0x1b0db0;

label_0x1b0d70: ;
    if (v8 < 0x2710) goto label_0x1b0da0;
    goto label_0x1b0db0;

label_0x1b0da0: ;

label_0x1b0db0: ;
    r1 = DYMsg(v0, @selector(stringWithFormat:), v2);
    return r1;
}

// [0x1b0dc4..0x1b0f14] // Keys: DYInsJokerProfileDidChangeNotification, dai_joker_saved_target_v32 | Refs: DAIConfig, NSNotificationCenter, NSString, NSUserDefaults
DYVal hook_or_fn_0x1b0dc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    g_data_0x88d560 = arg0[0x20];
    r1 = hook_or_fn_0x1b0f14(arg0[0x20], arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88d560, @selector(setDisplayUserModel:), r1);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(arg0[0x20], @selector(toDictionary));
    r5 = DYMsg(r3, @selector(setObject:forKey:), r4, @"dai_joker_saved_target_v32");
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(synchronize));
    r8 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(setJokerEnabled:), 1);
    r10 = hook_or_fn_0x1b1828(r8, arg1, 1, @"dai_joker_saved_target_v32");
    r11 = DYMsg(arg0[0x20], @selector(nickname));
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已伪装为「%@」，切到「我」查看");
    r13 = hook_or_fn_0x1b0c34(r12, arg1, @"已伪装为「%@」，切到「我」查看", @"dai_joker_saved_target_v32");
    r14 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r15 = DYMsg(r14, @selector(postNotificationName:object:), @"DYInsJokerProfileDidChangeNotification", 0);
    if (!arg0[0x28]) goto label_0x1b0f0c;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], @"DYInsJokerProfileDidChangeNotification", 0);

label_0x1b0f0c: ;
    return v0;
}

// [0x1b0f14..0x1b1828] // Refs: AWEURLModel, AWEUserModel, NSArray, NSNumber
DYVal hook_or_fn_0x1b0f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal local_0x10, local_0x50, local_0x58, local_0x60, local_0x68, local_0x70, local_0x78, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x1b1070;
    r1 = hook_or_fn_0x1b274c(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x1b0160(r1, @"userID", arg2, arg3);
    r3 = hook_or_fn_0x1b2994(r2, @"userID", arg2, arg3);
    r4 = hook_or_fn_0x1b0160(r1, @"secUserID", arg2, arg3);
    r5 = hook_or_fn_0x1b2994(r4, @"secUserID", arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"AWEUserModel")) goto label_0x1b17d8;
    if (!r1) goto label_0x1b0fc8;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(copyWithZone:), arg2, arg3);
    if (!(r6 & 1)) goto label_0x1b0fc8;
    r7 = DYMsg(r1, @selector(copy));
    if (r7) goto label_0x1b0fd8;

label_0x1b0fc8: ;
    r8 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEUserModel"), @selector(alloc)), @selector(init));
    if (!r8) goto label_0x1b17d8;

label_0x1b0fd8: ;
    r9 = DYMsg(arg0, @selector(rawTargetUserModel));
    if (!r9) goto label_0x1b1078;
    r10 = DYMsg(@[@"nickname", @"signature", @"uniqueID", @"uniqueId", @"shortID", @"customID", @"uniqueIDForShow", @"avatarLarger", @"avatarMedium", @"avatarThumb", @"avatar168", @"avatar300", /* +31 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (!r10) goto label_0x1b1730;

label_0x1b1018: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b1028;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"nickname", @"signature", @"uniqueID", @"uniqueId", @"shortID", @"customID", @"uniqueIDForShow", @"avatarLarger", @"avatarMedium", @"avatarThumb", @"avatar168", @"avatar300", /* +31 more */]);
    r12 = hook_or_fn_0x1b0160(r9, (*DYVal(v8))[0]);
    if (!r12) goto label_0x1b1050;
    r13 = hook_or_fn_0x1b2f58(r8, (*DYVal(v8))[0], r12);
    if ((0 + 1) < r10) goto label_0x1b101c;
    r14 = DYMsg(@[@"nickname", @"signature", @"uniqueID", @"uniqueId", @"shortID", @"customID", @"uniqueIDForShow", @"avatarLarger", @"avatarMedium", @"avatarThumb", @"avatar168", @"avatar300", /* +31 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (r14) goto label_0x1b1018;
    goto label_0x1b1730;

label_0x1b1070: ;
    goto label_0x1b1808;

label_0x1b1078: ;
    r15 = DYMsg(arg0, @selector(nickname));
    r16 = hook_or_fn_0x1b2f58(0, @"nickname", r15);
    r17 = DYMsg(arg0, @selector(signatureText));
    r18 = hook_or_fn_0x1b2f58(0, @"signature", r17);
    r19 = DYMsg(arg0, @selector(uniqueId));
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x1b1168;
    r21 = DYMsg(arg0, @selector(uniqueId));
    r22 = hook_or_fn_0x1b2f58(0, @"uniqueID", r21);
    r23 = DYMsg(arg0, @selector(uniqueId));
    r24 = hook_or_fn_0x1b2f58(0, @"uniqueId", r23);
    r25 = DYMsg(arg0, @selector(uniqueId));
    r26 = hook_or_fn_0x1b2f58(0, @"uniqueIDForShow", r25);
    r27 = DYMsg(arg0, @selector(uniqueId));
    r28 = hook_or_fn_0x1b2f58(0, @"shortID", r27);

label_0x1b1168: ;
    r29 = DYMsg(arg0, @selector(totalFavorited));
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r29);
    r31 = hook_or_fn_0x1b2f58(0, @"totalFavorited", r30);
    r32 = DYMsg(arg0, @selector(totalFavorited));
    r33 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r32);
    r34 = hook_or_fn_0x1b2f58(0, @"favoritedCount", r33);
    r35 = DYMsg(arg0, @selector(totalFavorited));
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r35);
    r37 = hook_or_fn_0x1b2f58(0, @"praiseCount", r36);
    r38 = DYMsg(arg0, @selector(followingCount));
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r38);
    r40 = hook_or_fn_0x1b2f58(0, @"followingCount", r39);
    r41 = DYMsg(arg0, @selector(followingCount));
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r41);
    r43 = hook_or_fn_0x1b2f58(0, @"followCount", r42);
    r44 = DYMsg(arg0, @selector(followerCount));
    r45 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r44);
    r46 = hook_or_fn_0x1b2f58(0, @"followerCount", r45);
    r47 = DYMsg(arg0, @selector(followerCount));
    r48 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r47);
    r49 = hook_or_fn_0x1b2f58(0, @"fansCount", r48);
    r50 = DYMsg(arg0, @selector(awemeCount));
    r51 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r50);
    r52 = hook_or_fn_0x1b2f58(0, @"awemeCount", r51);
    r53 = DYMsg(arg0, @selector(ipLocation));
    r54 = DYMsg(r53, @selector(length));
    if (!r54) goto label_0x1b130c;
    r55 = DYMsg(arg0, @selector(ipLocation));
    r56 = hook_or_fn_0x1b2f58(0, @"ipLocation", r55);

label_0x1b130c: ;
    r57 = DYMsg(arg0, @selector(city));
    r58 = DYMsg(r57, @selector(length));
    if (!r58) goto label_0x1b134c;
    r59 = DYMsg(arg0, @selector(city));
    r60 = hook_or_fn_0x1b2f58(0, @"city", r59);

label_0x1b134c: ;
    r61 = DYMsg(arg0, @selector(province));
    r62 = DYMsg(r61, @selector(length));
    if (!r62) goto label_0x1b138c;
    r63 = DYMsg(arg0, @selector(province));
    r64 = hook_or_fn_0x1b2f58(0, @"province", r63);

label_0x1b138c: ;
    r65 = DYMsg(arg0, @selector(customVerify));
    r66 = DYMsg(r65, @selector(length));
    if (!r66) goto label_0x1b13cc;
    r67 = DYMsg(arg0, @selector(customVerify));
    r68 = hook_or_fn_0x1b2f58(0, @"customVerify", r67);

label_0x1b13cc: ;
    r69 = DYMsg(arg0, @selector(enterpriseVerifyReason));
    r70 = DYMsg(r69, @selector(length));
    if (!r70) goto label_0x1b140c;
    r71 = DYMsg(arg0, @selector(enterpriseVerifyReason));
    r72 = hook_or_fn_0x1b2f58(0, @"enterpriseVerifyReason", r71);

label_0x1b140c: ;
    r73 = DYMsg(arg0, @selector(verificationType));
    if (r73 < 1) goto label_0x1b1448;
    r74 = DYMsg(arg0, @selector(verificationType));
    r75 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r74);
    r76 = hook_or_fn_0x1b2f58(0, @"verificationType", r75);

label_0x1b1448: ;
    r77 = DYMsg(arg0, @selector(gender));
    if (r77 < 1) goto label_0x1b1484;
    r78 = DYMsg(arg0, @selector(gender));
    r79 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r78);
    r80 = hook_or_fn_0x1b2f58(0, @"gender", r79);

label_0x1b1484: ;
    r81 = DYMsg(arg0, @selector(birthday));
    r82 = DYMsg(r81, @selector(length));
    if (!r82) goto label_0x1b14c4;
    r83 = DYMsg(arg0, @selector(birthday));
    r84 = hook_or_fn_0x1b2f58(0, @"birthday", r83);

label_0x1b14c4: ;
    r85 = DYMsg(arg0, @selector(schoolName));
    r86 = DYMsg(r85, @selector(length));
    if (!r86) goto label_0x1b1504;
    r87 = DYMsg(arg0, @selector(schoolName));
    r88 = hook_or_fn_0x1b2f58(0, @"schoolName", r87);

label_0x1b1504: ;
    if (!DYCallSDK(NSClassFromString, @"AWEURLModel")) goto label_0x1b1730;
    r89 = DYMsg(arg0, @selector(avatarURL));
    r90 = DYMsg(r89, @selector(length));
    if (!r90) goto label_0x1b1600;
    r91 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEURLModel"), @selector(alloc)), @selector(init));
    r92 = DYMsg(arg0, @selector(avatarURL));
    r93 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 1);
    r94 = hook_or_fn_0x1b2f58(r91, @"originURLList", r93, 1);
    r95 = DYMsg(arg0, @selector(avatarURL));
    r96 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x70, 1);
    r97 = hook_or_fn_0x1b2f58(r91, @"URLList", r96, 1);
    r98 = hook_or_fn_0x1b2f58(0, @"avatarLarger", r91, 1);
    r99 = hook_or_fn_0x1b2f58(0, @"avatarMedium", r91, 1);
    r100 = hook_or_fn_0x1b2f58(0, @"avatarThumb", r91, 1);

label_0x1b1600: ;
    r101 = DYMsg(arg0, @selector(coverURL));
    r102 = DYMsg(r101, @selector(length));
    if (((r102 == 0) & 1)) goto label_0x1b1730;
    r103 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEURLModel"), @selector(alloc)), @selector(init));
    r104 = DYMsg(arg0, @selector(coverURL));
    r105 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x68, 1);
    r106 = hook_or_fn_0x1b2f58(r103, @"originURLList", r105, 1);
    r107 = DYMsg(arg0, @selector(coverURL));
    r108 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 1);
    r109 = hook_or_fn_0x1b2f58(r103, @"URLList", r108, 1);
    r110 = hook_or_fn_0x1b2f58(0, @"coverURL", r103, 1);
    r111 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 1);
    r112 = hook_or_fn_0x1b2f58(0, @"coverUrls", r111, 1);
    r113 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 1);
    r114 = hook_or_fn_0x1b2f58(0, @"whiteCoverUrl", r113, 1);
    r115 = DYMsg(r3, @selector(length));
    if (!r115) goto label_0x1b1748;
    r116 = hook_or_fn_0x1b2f58(0, @"userID", r3, 1);

label_0x1b1748: ;
    r117 = DYMsg(r5, @selector(length));
    if (!r117) goto label_0x1b1764;
    r118 = hook_or_fn_0x1b2f58(0, @"secUserID", r5);

label_0x1b1764: ;
    r119 = hook_or_fn_0x1b2f58(0, @"isMe", kCFBooleanTrue);
    r120 = hook_or_fn_0x1b2f58(0, @"followStatus", @(9007199261256542));
    r121 = hook_or_fn_0x1b2f58(0, @"followerStatus", @(9007199261256542));
    r122 = DYMsg(arg0, @selector(setDisplayBuiltWithRealMe:), (r1 != 0));
    goto label_0x1b17fc;
    if (@"followerStatus" != 1) goto label_0x1b1824;
    r123 = DYCallSDK(objc_begin_catch, 0, @"followerStatus", (r1 != 0));
    r124 = DYCallSDK(objc_end_catch, r123, @"followerStatus", (r1 != 0));
    goto label_0x1b0fc8;
    if (@"followerStatus" != 1) goto label_0x1b1824;
    r125 = DYCallSDK(objc_begin_catch, r124, @"followerStatus", (r1 != 0));
    r126 = DYCallSDK(objc_end_catch, r125, @"followerStatus", (r1 != 0));

label_0x1b17d8: ;
    if (!r1) goto label_0x1b17e8;
    goto label_0x1b17fc;

label_0x1b17e8: ;
    r127 = DYMsg(arg0, @selector(rawTargetUserModel));
    if (stack_chk_guard != v8) goto label_0x1b1820;
    return r127;

label_0x1b1820: ;

label_0x1b1824: ;
    r128 = __Unwind_Resume();

label_0x1b101c: ;
label_0x1b1028: ;
label_0x1b1050: ;
label_0x1b1730: ;
label_0x1b17fc: ;
label_0x1b1808: ;
    return (DYVal)DYVal();
}

// [0x1b1828..0x1b1830]
DYVal hook_or_fn_0x1b1828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1b1830(1, arg1, arg2, arg3);
}

// [0x1b1830..0x1b1864]
DYVal hook_or_fn_0x1b1830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return r1;
}

// [0x1b1864..0x1b19b8] // Refs: DAIJokerProfile, DAIVideoExtractor
DYVal hook_or_fn_0x1b1864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x8;
    DYVal v0, v30;
    if (!(*DYVal(0x88d570))) goto label_0x1b1890;
    r1 = hook_or_fn_0x1b19b8((*DYVal(0x88d570)), v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x1b18e4;

label_0x1b1890: ;
    r2 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r3 = DYMsg(r2, @selector(rootViewController));
    r4 = hook_or_fn_0x1b1d40(r3);
    (*DYVal(0x88d570)) = /* weak */ r4;
    if (!r4) goto label_0x1b19b0;

label_0x1b18e4: ;
    g_data_0x88be11 = 1;
    r5 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r5) goto label_0x1b1940;
    if (!g_data_0x88d560) goto label_0x1b1940;
    r6 = hook_or_fn_0x1b1f2c(g_data_0x88d560);
    r7 = DYMsg(g_data_0x88d560, @selector(uid));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x1b1950;
    r9 = DYMsg(g_data_0x88d560, @selector(uid));
    goto label_0x1b195c;

label_0x1b1940: ;
    g_data_0x88d568 = 0;
    goto label_0x1b1974;

label_0x1b1950: ;
    r10 = DYMsg(v0, @selector(nickname));
    g_data_0x88d568 = r10;
    r11 = hook_or_fn_0x1b1fc4(r4, 0, arg0[0x20]);
    r12 = hook_or_fn_0x1b24a4(r4, 0, arg0[0x20]);
    r13 = DYCallSDK(dispatch_time, 0, 0x1ad27480, arg0[0x20]);
    r14 = DYCallSDK(dispatch_after, r13, dispatch_main_q, &local_0x8);

label_0x1b19b0: ;
    return v0;

label_0x1b195c: ;
label_0x1b1974: ;
    return (DYVal)DYVal();
}

// [0x1b19b8..0x1b1d40] // Refs: NSArray, UIViewController
DYVal hook_or_fn_0x1b19b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x10, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    if (!arg0) goto label_0x1b19dc;
    r1 = hook_or_fn_0x1b2bb8(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1b19e4;

label_0x1b19dc: ;
    goto label_0x1b1d18;
    r2 = DYMsg(arg0, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2);
    r4 = DYMsg(r3, @selector(isEqualToString:), @"AWEUserHomeViewControllerV2");
    if ((r4 & 1)) goto label_0x1b1a2c;
    r5 = DYMsg(r3, @selector(isEqualToString:), @"AWEUserHomeViewController");
    if ((r5 & 1)) goto label_0x1b1a2c;
    r6 = DYMsg(r3, @selector(containsString:), @"UserHomeViewController");
    if ((r6 & 1)) goto label_0x1b1a2c;
    r7 = DYMsg(r3, @selector(containsString:), @"MyProfile");
    if (!r7) goto label_0x1b1c00;
    r8 = hook_or_fn_0x1b0160(arg0, @"pageContext", @"MyProfile");
    if (!r8) goto label_0x1b1a50;
    goto label_0x1b1a64;
    r9 = hook_or_fn_0x1b0160(arg0, @"context", @"MyProfile");
    if (!r9) goto label_0x1b1a8c;
    goto label_0x1b1a98;

label_0x1b1a8c: ;

label_0x1b1a98: ;
    r10 = DYMsg(v0, @selector(arrayWithObjects:count:), v2, v3);
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (!r11) goto label_0x1b1b58;

label_0x1b1ad0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b1ae4;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x1b1ae4: ;
    r13 = hook_or_fn_0x1b0160(v8[0], @"isCurrentUser");
    r14 = DYCallSDK(objc_opt_respondsToSelector, r13, v8[0x8d8]);
    if (!(r14 & 1)) goto label_0x1b1b10;
    r15 = DYMsg(r13, @selector(boolValue));
    if (!r15) goto label_0x1b1be8;
    r16 = hook_or_fn_0x1b0160(v8[0], @"isMine");
    r17 = DYCallSDK(objc_opt_respondsToSelector, r16, v8[0x8d8]);
    if (!(r17 & 1)) goto label_0x1b1b34;
    r18 = DYMsg(r16, @selector(boolValue));
    if (!r18) goto label_0x1b1be4;
    if ((0 + 1) < r11) goto label_0x1b1ad8;
    r19 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (r19) goto label_0x1b1ad0;
    r20 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, arg0, r20, &local_0x10, &local_0x70);
    if (!(r21 & 1)) goto label_0x1b1bf4;
    r22 = DYMsg(arg0, @selector(navigationController));
    if (!r22) goto label_0x1b1c0c;
    r23 = DYMsg(arg0, @selector(navigationController));
    r24 = DYMsg(r23, @selector(viewControllers));
    r25 = DYMsg(r24, @selector(count));
    if (r25 <= 1) goto label_0x1b1c08;
    r26 = DYMsg(r24, @selector(firstObject));
    if (r26 == arg0) goto label_0x1b1c0c;
    goto label_0x1b1d0c;

label_0x1b1be8: ;
    goto label_0x1b1d08;

label_0x1b1bf4: ;
    goto label_0x1b1d10;

label_0x1b1c00: ;
    goto label_0x1b1d14;

label_0x1b1c0c: ;
    r27 = DYMsg(arg0, @selector(parentViewController));

label_0x1b1c2c: ;
    if (!r27) goto label_0x1b1d04;
    if (0 > 7) goto label_0x1b1d04;
    r28 = hook_or_fn_0x1b2bb8(r27);
    if ((r28 & 1)) goto label_0x1b1d00;
    r29 = DYMsg(r27, @selector(navigationController));
    if (!r29) goto label_0x1b1ce0;
    r30 = DYMsg(r27, @selector(navigationController));
    r31 = DYMsg(r30, @selector(viewControllers));
    r32 = DYMsg(r31, @selector(count));
    if (r32 < 2) goto label_0x1b1cdc;
    r33 = DYMsg(r31, @selector(firstObject));
    if (r33 == r27) goto label_0x1b1cd8;
    r34 = DYMsg(r27, @selector(class));
    r35 = DYCallSDK(NSStringFromClass, r34);
    r36 = DYMsg(r35, @selector(containsString:), @"TabBar");
    if (!(r36 & 1)) goto label_0x1b1d00;
    goto label_0x1b1ce0;

label_0x1b1ce0: ;
    r37 = DYMsg(r27, @selector(parentViewController));
    goto label_0x1b1c2c;

label_0x1b1d00: ;

label_0x1b1d04: ;
    if (stack_chk_guard != v8) goto label_0x1b1d3c;
    return 0;

label_0x1b1d3c: ;

label_0x1b19e4: ;
label_0x1b1a2c: ;
label_0x1b1a50: ;
label_0x1b1a64: ;
label_0x1b1ad8: ;
label_0x1b1b10: ;
label_0x1b1b34: ;
label_0x1b1b58: ;
label_0x1b1be4: ;
label_0x1b1c08: ;
label_0x1b1cd8: ;
label_0x1b1cdc: ;
label_0x1b1d08: ;
label_0x1b1d0c: ;
label_0x1b1d10: ;
label_0x1b1d14: ;
label_0x1b1d18: ;
    return (DYVal)DYVal();
}

// [0x1b1d40..0x1b1f2c] // Refs: TKKSChatBackingState, UINavigationController, UITabBarController
DYVal hook_or_fn_0x1b1d40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x148, local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x1b1efc;
    r1 = hook_or_fn_0x1b19b8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1b1d78;
    goto label_0x1b1f00;
    r2 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1b1df0;
    r4 = DYMsg(arg0, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (!r5) goto label_0x1b1dec;

label_0x1b1dac: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x1b1dbc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x1b1d40((*DYVal(v8))[0]);
    if (r7) goto label_0x1b1ef4;
    if ((0 + 1) < r5) goto label_0x1b1db0;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (r8) goto label_0x1b1dac;
    r9 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9, &local_0x80, (v29 - 0xc8));
    if (!(r10 & 1)) goto label_0x1b1e5c;
    r11 = DYMsg(arg0, @selector(viewControllers));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (!r12) goto label_0x1b1e58;

label_0x1b1e1c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1b1e2c;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x1b1d40((*DYVal(v8))[0]);
    if (r14) goto label_0x1b1ef4;
    if ((0 + 1) < r12) goto label_0x1b1e20;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (r15) goto label_0x1b1e1c;
    r16 = DYMsg(arg0, @selector(childViewControllers));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (!r17) goto label_0x1b1eb8;

label_0x1b1e7c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x1b1e8c;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x1b1d40((*DYVal(v8))[0]);
    if (r19) goto label_0x1b1ef4;
    if ((0 + 1) < r17) goto label_0x1b1e80;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (r20) goto label_0x1b1e7c;
    r21 = DYMsg(arg0, @selector(presentedViewController));
    if (!r21) goto label_0x1b1efc;
    r22 = DYMsg(arg0, @selector(presentedViewController));
    r23 = hook_or_fn_0x1b1d40(r22, &local_0x0, &local_0xc8);
    goto label_0x1b1f00;

label_0x1b1efc: ;
    if (stack_chk_guard != v8) goto label_0x1b1f28;
    return 0;

label_0x1b1f28: ;

label_0x1b1d78: ;
label_0x1b1db0: ;
label_0x1b1dbc: ;
label_0x1b1dec: ;
label_0x1b1df0: ;
label_0x1b1e20: ;
label_0x1b1e2c: ;
label_0x1b1e58: ;
label_0x1b1e5c: ;
label_0x1b1e80: ;
label_0x1b1e8c: ;
label_0x1b1eb8: ;
label_0x1b1ef4: ;
label_0x1b1f00: ;
    return (DYVal)DYVal();
}

// [0x1b1f2c..0x1b1fc4]
DYVal hook_or_fn_0x1b1f2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1b1fb0;
    r1 = DYMsg(arg0, @selector(displayUserModel));
    if (!r1) goto label_0x1b1f7c;
    r2 = DYMsg(arg0, @selector(displayBuiltWithRealMe));
    if ((r2 & 1)) goto label_0x1b1f94;
    r3 = hook_or_fn_0x1b274c(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x1b1f98;

label_0x1b1f7c: ;
    r4 = hook_or_fn_0x1b0f14(arg0);
    r5 = DYMsg(arg0, @selector(setDisplayUserModel:), r4);

label_0x1b1f98: ;
    r6 = DYMsg(arg0, @selector(displayUserModel));
    goto label_0x1b1fb4;

label_0x1b1fb0: ;
    return 0;

label_0x1b1f94: ;
label_0x1b1fb4: ;
    return (DYVal)DYVal();
}

// [0x1b1fc4..0x1b24a4] // Refs: DAIJokerProfile, NSMutableArray, UIViewController
DYVal hook_or_fn_0x1b1fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v30, v8, w1;
    if (!arg0) goto label_0x1b2430;
    if (arg1 > 7) goto label_0x1b2430;
    r1 = hook_or_fn_0x1b2bb8(arg0, arg1, arg2, v30);
    if ((r1 & 1)) goto label_0x1b2430;
    r2 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, arg2, v30);
    r5 = DYMsg(r4, @selector(containsString:), @"PostWork");
    if ((r5 & 1)) goto label_0x1b2054;
    r6 = DYMsg(r4, @selector(containsString:), @"UserWork");
    if ((r6 & 1)) goto label_0x1b2054;
    r7 = DYMsg(r4, @selector(containsString:), @"WorkViewController");
    if (!r7) goto label_0x1b2448;

label_0x1b2054: ;
    if (!((g_data_0x88d560 == 0) ? DYVal(0 ) : DYVal(r2))) goto label_0x1b2088;
    r8 = DYMsg(g_data_0x88d560, @selector(uid));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x1b2088;
    r10 = DYMsg(g_data_0x88d560, @selector(uid));
    goto label_0x1b209c;

label_0x1b2088: ;
    r11 = hook_or_fn_0x1b2eb0();
    if (!((g_data_0x88d560 == 0) ? DYVal(0 ) : DYVal(r2))) goto label_0x1b20d0;
    r12 = DYMsg(g_data_0x88d560, @selector(secUid));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x1b20d0;
    r14 = DYMsg(g_data_0x88d560, @selector(secUid));
    goto label_0x1b20e4;

label_0x1b20d0: ;
    r15 = hook_or_fn_0x1b2f04();
    if (!((g_data_0x88d560 == 0) ? DYVal(0 ) : DYVal(r2))) goto label_0x1b20e8;
    r16 = DYMsg(r11, @selector(length));
    if (!r16) goto label_0x1b20fc;
    r17 = hook_or_fn_0x1b2f58(arg0, @"userID", r11);
    r18 = DYMsg(r15, @selector(length));
    if (!r18) goto label_0x1b2110;
    r19 = hook_or_fn_0x1b2f58(arg0, @"secUserID", r15);

label_0x1b2110: ;
    if (!((g_data_0x88d560 == 0) ? DYVal(0 ) : DYVal(r2))) goto label_0x1b2168;
    r20 = DYMsg(g_data_0x88d560, @selector(rawTargetUserModel));
    if (!r20) goto label_0x1b219c;
    r21 = DYMsg(g_data_0x88d560, @selector(rawTargetUserModel));
    r22 = hook_or_fn_0x1b2f58(arg0, @"user", r21);
    r23 = DYMsg(g_data_0x88d560, @selector(rawTargetUserModel));
    goto label_0x1b2188;

label_0x1b2168: ;
    r24 = hook_or_fn_0x1b274c();
    if (!r24) goto label_0x1b2198;
    r25 = hook_or_fn_0x1b2f58(arg0, @"user", r24);

label_0x1b2188: ;
    r26 = hook_or_fn_0x1b2f58(arg0, @"userModel", r24);
    r27 = hook_or_fn_0x1b0160(arg0, @"dataController", r24);
    if (!r27) goto label_0x1b21c0;
    goto label_0x1b21dc;

label_0x1b21c0: ;
    r28 = hook_or_fn_0x1b0160(arg0, @"postWorkDataController");
    r29 = hook_or_fn_0x1b302c(r28, ((g_data_0x88d560 == 0) ? DYVal(0 ) : DYVal(r2)), arg2, arg0);
    r30 = DYCallSDK(NSSelectorFromString, @"configWithContext:user:useCache:", ((g_data_0x88d560 == 0) ? DYVal(0 ) : DYVal(r2)), arg2, arg0);
    r31 = DYCallSDK(objc_opt_respondsToSelector, arg0, r30, arg2, arg0);
    if (!(r31 & 1)) goto label_0x1b229c;
    if (!(((g_data_0x88d560 == 0) ? 0 : ((g_data_0x88d560 == 0) ? DYVal(0 ) : DYVal(r2))) & 1)) goto label_0x1b2234;
    r32 = hook_or_fn_0x1b1f2c(g_data_0x88d560, r30, arg2, arg0);
    goto label_0x1b2240;

label_0x1b2234: ;
    r33 = hook_or_fn_0x1b274c();

label_0x1b2240: ;
    r34 = hook_or_fn_0x1b0160(arg0, @"context");
    if (!r34) goto label_0x1b2268;
    goto label_0x1b227c;
    r35 = hook_or_fn_0x1b0160(arg0, @"pageContext");
    if (!v0) goto label_0x1b2294;
    r36 = DYMsg(arg0, r30, r35);

label_0x1b229c: ;
    if (!arg2) goto label_0x1b2310;
    r37 = DYMsg(@[@"refreshUserData", @"refreshData", @"reloadData", @"p_refreshData", @"refreshDataIfNeed"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r37) goto label_0x1b2310;

label_0x1b22c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b22d8;
    r38 = DYCallSDK(objc_enumerationMutation, @[@"refreshUserData", @"refreshData", @"reloadData", @"p_refreshData", @"refreshDataIfNeed"]);
    r39 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r40 = DYCallSDK(objc_opt_respondsToSelector, arg0, r39);
    if ((r40 & 1)) goto label_0x1b2308;
    if ((0 + 1) < r37) goto label_0x1b22cc;
    r41 = DYMsg(@[@"refreshUserData", @"refreshData", @"reloadData", @"p_refreshData", @"refreshDataIfNeed"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r41) goto label_0x1b22c8;
    goto label_0x1b2310;
    r42 = DYMsg(arg0, r39, &local_0x90);

label_0x1b2310: ;
    r43 = DYMsg(arg0, @selector(childViewControllers));
    r44 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r43);
    r45 = DYMsg(@[@"tabContainerVC", @"mergedTabContainerVC", @"currentTabVC", @"postWorkVC", @"headerVC"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r45) goto label_0x1b23d0;

label_0x1b2364: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1b2374;
    r46 = DYCallSDK(objc_enumerationMutation, @[@"tabContainerVC", @"mergedTabContainerVC", @"currentTabVC", @"postWorkVC", @"headerVC"]);

label_0x1b2374: ;
    r47 = hook_or_fn_0x1b0160(arg0, v8[0]);
    r48 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r47, r48);
    if (!(r49 & 1)) goto label_0x1b23b4;
    r50 = DYMsg(r44, @selector(containsObject:), r47);
    if ((r50 & 1)) goto label_0x1b23b4;
    r51 = DYMsg(r44, @selector(addObject:), r47);
    if ((0 + 1) < r45) goto label_0x1b2368;
    r52 = DYMsg(@[@"tabContainerVC", @"mergedTabContainerVC", @"currentTabVC", @"postWorkVC", @"headerVC"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r52) goto label_0x1b2364;
    r53 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (!r53) goto label_0x1b2424;

label_0x1b23ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b23fc;
    r54 = DYCallSDK(objc_enumerationMutation, r44);
    r55 = hook_or_fn_0x1b1fc4((*DYVal(v8))[0], (arg1 + 1), arg2);
    if ((0 + 1) < r53) goto label_0x1b23f0;
    r56 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (r56) goto label_0x1b23ec;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1b2474;
    return arg0;
    r57 = hook_or_fn_0x1b0160(arg0, @"dataController", &local_0x10, &local_0xd0);
    if (!r57) goto label_0x1b21f8;
    r58 = hook_or_fn_0x1b302c(r57, r44, arg2, arg0);
    goto label_0x1b21f8;

label_0x1b2474: ;
    if (w1 != 1) goto label_0x1b24a0;
    r59 = DYCallSDK(objc_begin_catch);
    r60 = DYCallSDK(objc_end_catch, r59);
    goto label_0x1b2310;
    if (w1 != 1) goto label_0x1b24a0;
    r61 = DYCallSDK(objc_begin_catch, r60);
    r62 = DYCallSDK(objc_end_catch, r61);
    goto label_0x1b2294;

label_0x1b24a0: ;
    r63 = __Unwind_Resume();

label_0x1b209c: ;
label_0x1b20e4: ;
label_0x1b20e8: ;
label_0x1b20fc: ;
label_0x1b2198: ;
label_0x1b219c: ;
label_0x1b21dc: ;
label_0x1b21f8: ;
label_0x1b2268: ;
label_0x1b227c: ;
label_0x1b2294: ;
label_0x1b22cc: ;
label_0x1b22d8: ;
label_0x1b2308: ;
label_0x1b2368: ;
label_0x1b23b4: ;
label_0x1b23d0: ;
label_0x1b23f0: ;
label_0x1b23fc: ;
label_0x1b2424: ;
label_0x1b2430: ;
label_0x1b2448: ;
    return (DYVal)DYVal();
}

// [0x1b24a4..0x1b2620] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b24a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x50, local_0x8;
    DYVal v30;
    if (!arg0) goto label_0x1b260c;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r1) goto label_0x1b260c;
    r2 = hook_or_fn_0x1b274c(r1, v30, arg2, arg3);
    r3 = hook_or_fn_0x1b0160(r2, @"nickname", arg2, arg3);
    r4 = hook_or_fn_0x1b2994(r3, @"nickname", arg2, arg3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x1b2604;
    r6 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r6) goto label_0x1b2540;
    r7 = DYMsg(g_data_0x88d560, @selector(nickname));
    r8 = DYMsg(r7, @selector(length));
    goto label_0x1b2544;

label_0x1b2540: ;

label_0x1b2544: ;
    r9 = DYMsg(arg0, @selector(viewIfLoaded));
    r10 = DYMsg(r9, @selector(safeAreaInsets));
    g_data_0x73fdf8 = &local_0x8;
    return (DYVal(&local_0x8[0x10]))(&local_0x8, r9, 0);
    *(&local_0x8[0x10] + 0x28) = 0;
    r11 = __Block_object_dispose(&local_0x50, 8, 0);
    return arg0;
    r12 = __Block_object_dispose(&local_0x50, 8, 0);
    r13 = __Unwind_Resume(arg0, 8, 0);

label_0x1b2604: ;
label_0x1b260c: ;
    return (DYVal)DYVal();
}

// [0x1b2620..0x1b2694] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b2620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    g_data_0x88be11 = 0;
    if (!arg0[0x20]) goto label_0x1b268c;
    r1 = hook_or_fn_0x1b24a4(arg0[0x20], arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r2) goto label_0x1b268c;
    r3 = DYMsg(arg0[0x20], @selector(viewIfLoaded));
    if (!r3) goto label_0x1b268c;
    r4 = DYMsg(arg0[0x20], @selector(viewIfLoaded));
    r5 = hook_or_fn_0x1b2694(r4, 0, arg2, arg3);
    return r4;

label_0x1b268c: ;
    return v0;
}

// [0x1b2694..0x1b274c] // Refs: TKKSChatBackingState, UICollectionView, UITableView
DYVal hook_or_fn_0x1b2694(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x1b2734;
    if (arg1 == 7) goto label_0x1b2734;
    r1 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if ((r2 & 1)) goto label_0x1b26e0;
    r3 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x1b26e4;
    r5 = DYMsg(arg0, @selector(reloadData));
    r6 = DYMsg(arg0, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x1b2730;

label_0x1b2700: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x1b2710;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x1b2694((*DYVal(v8))[0], (arg1 + 1));
    if ((0 + 1) < r7) goto label_0x1b2704;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x1b2700;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1b2748;
    return arg0;

label_0x1b2748: ;

label_0x1b26e0: ;
label_0x1b26e4: ;
label_0x1b2704: ;
label_0x1b2710: ;
label_0x1b2730: ;
label_0x1b2734: ;
    return (DYVal)DYVal();
}

// [0x1b274c..0x1b2994]
DYVal hook_or_fn_0x1b274c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x170, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v10, v2, v29, v8, w1;
    r1 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (!r1) goto label_0x1b2968;

label_0x1b2790: ;

label_0x1b2794: ;
    if ((*DYVal(v8)) == (*DYVal(r1))) goto label_0x1b27b4;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"]);

label_0x1b27b4: ;
    if (!DYCallSDK(NSClassFromString, v8[v10])) goto label_0x1b2940;
    r3 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (!r3) goto label_0x1b2940;

label_0x1b27f4: ;

label_0x1b27f8: ;
    if ((*DYVal(v8)) == (*DYVal(r3))) goto label_0x1b2810;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"]);

label_0x1b2810: ;
    r5 = DYCallSDK(NSSelectorFromString, v8[0]);
    r6 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[v10]), r5);
    if (!(r6 & 1)) goto label_0x1b28fc;
    r7 = DYMsg(DYCallSDK(NSClassFromString, v8[v10]), r5, v2);
    if (!r7) goto label_0x1b28fc;
    r8 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (!r8) goto label_0x1b28f8;

label_0x1b2860: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b2878;
    r9 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x1b2878: ;
    r10 = hook_or_fn_0x1b0160(r7, v8[0]);
    if (!r10) goto label_0x1b28d4;
    r11 = hook_or_fn_0x1b0160(r10, @"userID");
    r12 = hook_or_fn_0x1b2994(r11, @"userID");
    r13 = DYMsg(r12, @selector(length));
    if (!(r13 == 0)) goto label_0x1b2970;
    if ((0 + 1) < r8) goto label_0x1b2864;
    r14 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (r14) goto label_0x1b2860;

label_0x1b28fc: ;
    if ((0 + 1) < r3) goto label_0x1b27f8;
    goto label_0x1b2924;
    if (w1 != 1) goto label_0x1b2990;
    r15 = DYCallSDK(objc_begin_catch);
    r16 = DYCallSDK(objc_end_catch, r15);
    goto label_0x1b28fc;
    r17 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager", @"defaultManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (r17) goto label_0x1b27f4;

label_0x1b2940: ;
    if ((v10 + 1) < v8) goto label_0x1b2794;
    r18 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager", @"IESLiveUserServiceImpl"], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (r18) goto label_0x1b2790;

label_0x1b2968: ;
    goto label_0x1b2974;
    if (stack_chk_guard != v8) goto label_0x1b298c;
    return 0;

label_0x1b298c: ;

label_0x1b2990: ;
    r19 = __Unwind_Resume();

label_0x1b2864: ;
label_0x1b28d4: ;
label_0x1b28f8: ;
label_0x1b2924: ;
label_0x1b2970: ;
label_0x1b2974: ;
    return (DYVal)DYVal();
}

// [0x1b2994..0x1b2a00] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1b2994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b29bc;
    goto label_0x1b29f0;

label_0x1b29bc: ;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x1b29e8;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x1b29f0;

label_0x1b29e8: ;
    return @"";

label_0x1b29f0: ;
    return (DYVal)DYVal();
}

// [0x1b2a00..0x1b2a1c]
DYVal hook_or_fn_0x1b2a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x1b2a1c..0x1b2a20]
DYVal hook_or_fn_0x1b2a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x1b2a20..0x1b2bb8] // Refs: UILabel
DYVal hook_or_fn_0x1b2a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg1) goto label_0x1b2b90;
    if (arg2 > 6) goto label_0x1b2b90;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1b2b2c;
    r3 = DYMsg(arg1, @selector(bounds));
    r4 = DYMsg(arg1, @selector(convertRect:toView:), arg0[0x20], v30);
    r5 = DYCallSDK(CGRectGetMinY, r4, r1, arg0[0x20], v30);
    if (d0 < -10) goto label_0x1b2b28;
    r6 = DYCallSDK(CGRectGetMaxY, r5, r1, arg0[0x20], v30);
    if (d0 > arg0[0x38]) goto label_0x1b2b28;
    if (arg0[0x40] != 1) goto label_0x1b2aec;
    r7 = DYMsg(arg1, @selector(text));
    r8 = DYMsg(r7, @selector(isEqualToString:), arg0[0x28]);
    if (!r8) goto label_0x1b2ae4;
    r9 = DYMsg(g_data_0x88d560, @selector(nickname));
    r10 = DYMsg(arg1, @selector(setText:), r9);
    goto label_0x1b2b1c;

label_0x1b2ae4: ;
    if ((arg0[0x40] & 1)) goto label_0x1b2b28;

label_0x1b2aec: ;
    r11 = DYCallSDK(objc_getAssociatedObject, arg1, 0x5c2813);
    r12 = DYMsg(r11, @selector(boolValue));
    if (!r12) goto label_0x1b2b28;
    r13 = DYMsg(arg1, @selector(setText:), arg0[0x28]);

label_0x1b2b1c: ;
    r14 = DYCallSDK(objc_setAssociatedObject, arg1, 0x5c2813, 1);
    r15 = DYMsg(arg1, @selector(subviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r16) goto label_0x1b2b8c;

label_0x1b2b48: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b2b58;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x1b2b58: ;
    if (!arg0[0x30][0x8][0x28]) goto label_0x1b2b78;
    r18 = (arg0[0x30][0x8][0x28][0x10])(arg0[0x30][0x8][0x28], arg0[0x30][0x8][0], (arg2 + 1));
    if ((0 + 1) < r16) goto label_0x1b2b4c;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r19) goto label_0x1b2b48;
    if (stack_chk_guard != arg0[0x30][0x8][0x28][0x10]) goto label_0x1b2bb4;
    return v30;

label_0x1b2bb4: ;

label_0x1b2b28: ;
label_0x1b2b2c: ;
label_0x1b2b4c: ;
label_0x1b2b78: ;
label_0x1b2b8c: ;
label_0x1b2b90: ;
    return (DYVal)DYVal();
}

// [0x1b2bb8..0x1b2eb0] // Refs: NSArray
DYVal hook_or_fn_0x1b2bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x20, local_0x68;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x1b2d88;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserDetailViewControllerV2");
    if ((r3 & 1)) goto label_0x1b2c18;
    r4 = DYMsg(r2, @selector(isEqualToString:), @"AWEUserDetailViewController");
    if ((r4 & 1)) goto label_0x1b2c18;
    r5 = DYMsg(r2, @selector(containsString:), @"UserDetailViewController");
    if (!r5) goto label_0x1b2e70;
    r6 = hook_or_fn_0x1b0160(arg0, @"pageContext", @"UserDetailViewController", arg3);
    if (r6) goto label_0x1b2c4c;
    r7 = hook_or_fn_0x1b0160(arg0, @"profileContext", @"UserDetailViewController", arg3);
    if (!r7) goto label_0x1b2e78;

label_0x1b2c4c: ;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x70), 2);
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x68, 16);
    if (!r9) goto label_0x1b2d60;

label_0x1b2ca8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1b2cbc;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x1b2cbc: ;
    r11 = hook_or_fn_0x1b0160(v8[0], @"isCurrentUser");
    r12 = DYCallSDK(objc_opt_respondsToSelector, r11, @selector(boolValue));
    if (!(r12 & 1)) goto label_0x1b2ce8;
    r13 = DYMsg(r11, @selector(boolValue));
    if ((r13 & 1)) goto label_0x1b2d90;
    r14 = hook_or_fn_0x1b0160(v8[0], @"isCurrentUserProfilePage");
    r15 = DYCallSDK(objc_opt_respondsToSelector, r14, @selector(boolValue));
    if (!(r15 & 1)) goto label_0x1b2d0c;
    r16 = DYMsg(r14, @selector(boolValue));
    if ((r16 & 1)) goto label_0x1b2d9c;

label_0x1b2d0c: ;
    r17 = hook_or_fn_0x1b0160(v8[0], @"isMine");
    r18 = DYCallSDK(objc_opt_respondsToSelector, r17, @selector(boolValue));
    if (!(r18 & 1)) goto label_0x1b2d38;
    r19 = DYMsg(r17, @selector(boolValue));
    if ((r19 & 1)) goto label_0x1b2d98;
    if ((0 + 1) < r9) goto label_0x1b2cb0;
    r20 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x68, 16);
    if (r20) goto label_0x1b2ca8;
    r21 = hook_or_fn_0x1b0160(@selector(iconOnlyMode), @"user", &local_0x20, &local_0x68);
    if (!r21) goto label_0x1b2da4;
    goto label_0x1b2dc8;

label_0x1b2d88: ;
    goto label_0x1b2e58;
    goto label_0x1b2e44;
    goto label_0x1b2e40;

label_0x1b2da4: ;
    r22 = hook_or_fn_0x1b0160(@selector(iconOnlyMode), @"userModel");
    if (!r22) goto label_0x1b2ea0;

label_0x1b2dc8: ;
    r23 = hook_or_fn_0x1b0160(r22, @"isMe");
    r24 = DYCallSDK(objc_opt_respondsToSelector, r23, DYVal(0)[0x8d8]);
    if (!(r24 & 1)) goto label_0x1b2e04;
    r25 = DYMsg(r23, @selector(boolValue));
    if (!(r25 & 1)) goto label_0x1b2e04;
    goto label_0x1b2e44;
    r26 = hook_or_fn_0x1b0160(r22, @"isCurrentUser");
    r27 = DYCallSDK(objc_opt_respondsToSelector, r26, 0);
    if (!(r27 & 1)) goto label_0x1b2e34;
    r28 = DYMsg(r26, @selector(boolValue));
    if (!(r28 & 1)) goto label_0x1b2e34;
    goto label_0x1b2e40;

label_0x1b2e34: ;
    r29 = hook_or_fn_0x1b4820(r22);
    if (stack_chk_guard != v8) goto label_0x1b2eac;
    return 0;

label_0x1b2e70: ;
    goto label_0x1b2e54;

label_0x1b2e78: ;
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 1);
    goto label_0x1b2c74;

label_0x1b2ea0: ;
    goto label_0x1b2e4c;

label_0x1b2eac: ;

label_0x1b2c18: ;
label_0x1b2c74: ;
label_0x1b2cb0: ;
label_0x1b2ce8: ;
label_0x1b2d38: ;
label_0x1b2d60: ;
label_0x1b2d90: ;
label_0x1b2d98: ;
label_0x1b2d9c: ;
label_0x1b2e04: ;
label_0x1b2e40: ;
label_0x1b2e44: ;
label_0x1b2e4c: ;
label_0x1b2e54: ;
label_0x1b2e58: ;
    return (DYVal)DYVal();
}

// [0x1b2eb0..0x1b2f04]
DYVal hook_or_fn_0x1b2eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1b274c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1b0160(r1, @"userID", arg2, arg3);
    r3 = hook_or_fn_0x1b2994(r2, @"userID", arg2, arg3);
    return r3;
}

// [0x1b2f04..0x1b2f58]
DYVal hook_or_fn_0x1b2f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1b274c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1b0160(r1, @"secUserID", arg2, arg3);
    r3 = hook_or_fn_0x1b2994(r2, @"secUserID", arg2, arg3);
    return r3;
}

// [0x1b2f58..0x1b302c] // Refs: NSString
DYVal hook_or_fn_0x1b2f58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    if (!arg0) goto label_0x1b3000;
    r1 = DYMsg(arg1, @selector(length));
    if (!arg2) goto label_0x1b3000;
    if (!r1) goto label_0x1b3000;
    r2 = DYMsg(arg1, @selector(substringToIndex:), 1);
    r3 = DYMsg(r2, @selector(uppercaseString));
    r4 = DYMsg(arg1, @selector(substringFromIndex:), 1);
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set%@%@:");
    r6 = DYCallSDK(NSSelectorFromString, r5, arg1, @"set%@%@:", v30);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6, @"set%@%@:", v30);
    if (!(r7 & 1)) goto label_0x1b2ffc;
    r8 = DYMsg(arg0, @selector(setValue:forKey:), arg2, arg1);
    return arg0;
    if (r6 != 1) goto label_0x1b3028;
    r9 = DYCallSDK(objc_begin_catch, arg0, r6, arg2, arg1);
    r10 = DYCallSDK(objc_end_catch, r9, r6, arg2, arg1);
    goto label_0x1b2ffc;

label_0x1b3028: ;
    r11 = __Unwind_Resume();

label_0x1b2ffc: ;
label_0x1b3000: ;
    return (DYVal)DYVal();
}

// [0x1b302c..0x1b3bdc] // Refs: NSMutableArray, NSMutableSet, NSString
DYVal hook_or_fn_0x1b302c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal local_0x118, local_0x148, local_0x180, local_0x1c0, local_0x1f0, local_0x220, local_0x260, local_0x2e0, local_0x50, local_0x80, local_0xb0, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8, w1;
    if (!arg0) goto label_0x1b3b44;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsString:), @"PostWork");
    if ((r3 & 1)) goto label_0x1b30b8;
    r4 = DYMsg(r2, @selector(containsString:), @"UserWork");
    if ((r4 & 1)) goto label_0x1b30b8;
    r5 = DYMsg(r2, @selector(containsString:), @"AwemePost");
    if ((r5 & 1)) goto label_0x1b30b8;
    r6 = DYMsg(r2, @selector(containsString:), @"WorkDataController");
    if (!r6) goto label_0x1b3b3c;
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x5c2810, kCFBooleanTrue, 1);
    if (g_data_0x88ba48) goto label_0x1b30f8;
    r8 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88ba48 = r8;
    r9 = DYMsg(arg0, @selector(class));
    r10 = DYCallSDK(NSStringFromClass, r9, 0x5c2810, kCFBooleanTrue, 1);
    if (!r10) goto label_0x1b3984;
    r11 = DYMsg(g_data_0x88ba48, @selector(containsObject:), r10);
    if ((r11 & 1)) goto label_0x1b3984;
    r12 = DYMsg(g_data_0x88ba48, @selector(addObject:), r10);
    r13 = DYMsg(@[@"loadMoreWithCompletion:", @"refreshWithCompletion:", @"initFetchWithCompletion:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, (v29 - 0xf0), 16);
    if (!r13) goto label_0x1b330c;

label_0x1b316c: ;

label_0x1b3170: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x1b3188;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"loadMoreWithCompletion:", @"refreshWithCompletion:", @"initFetchWithCompletion:"]);

label_0x1b3188: ;
    r15 = DYCallSDK(NSSelectorFromString, v8[0]);
    if (!r9) goto label_0x1b32e8;

label_0x1b31a4: ;
    r16 = DYCallSDK(NSStringFromClass, r9);
    r17 = DYMsg(r16, @selector(hasPrefix:), @"AWE");
    if (!r17) goto label_0x1b3224;
    r18 = DYCallSDK(class_copyMethodList, r9, &local_0x2e0, @"AWE");

label_0x1b31dc: ;
    if (v8 >= 0) goto label_0x1b3204;
    r19 = DYCallSDK(method_getName, r18[v8]);
    if (r19 != r15) goto label_0x1b31dc;
    r20 = DYCallSDK(free, r18);
    if (v8 < 0) goto label_0x1b3224;
    r21 = DYCallSDK(class_getSuperclass, r9);
    if (!r21) goto label_0x1b32e8;
    goto label_0x1b31a4;

label_0x1b3224: ;
    if (!r18[v8]) goto label_0x1b32e8;
    r22 = DYCallSDK(NSStringFromClass, r21);
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r24 = DYMsg(g_data_0x88ba48, @selector(containsObject:), r23);
    if ((r24 & 1)) goto label_0x1b32e4;
    r25 = DYCallSDK(method_getImplementation, r18[v8], r23);
    r26 = DYCallSDK(imp_implementationWithBlock, &local_0x1f0, r23);
    r27 = hook_or_fn_0x1cb920(r21, r15, 0, 118);
    if (!r27) goto label_0x1b32d8;
    *(&local_0x2e0 + 0x18) = r27;
    r28 = DYMsg(g_data_0x88ba48, @selector(addObject:), r23);
    goto label_0x1b32dc;
    r29 = DYCallSDK(imp_removeBlock, r26, r15, r23, 118);

label_0x1b32dc: ;
    r30 = __Block_object_dispose(&local_0x2e0, 8);
    if ((0 + 1) < r13) goto label_0x1b3170;
    r31 = DYMsg(@[@"loadMoreWithCompletion:", @"refreshWithCompletion:", @"initFetchWithCompletion:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, (v29 - 0xf0), 16);
    if (r31) goto label_0x1b316c;

label_0x1b330c: ;
    r32 = DYCallSDK(NSSelectorFromString, @"loadMoreWithFilteredCompletion:");
    if (!r9) goto label_0x1b3468;

label_0x1b3320: ;
    r33 = DYCallSDK(NSStringFromClass, r9);
    r34 = DYMsg(r33, @selector(hasPrefix:), @"AWE");
    if (!r34) goto label_0x1b3398;
    r35 = DYCallSDK(class_copyMethodList, r9, &local_0x2e0, @"AWE");

label_0x1b3354: ;
    if (v8 >= 0) goto label_0x1b337c;
    r36 = DYCallSDK(method_getName, r35[v8]);
    if (r36 != r32) goto label_0x1b3354;
    r37 = DYCallSDK(free, r35);
    if (v8 < 0) goto label_0x1b3398;
    r38 = DYCallSDK(class_getSuperclass, r9);
    if (!r38) goto label_0x1b3468;
    goto label_0x1b3320;

label_0x1b3398: ;
    if (!r35[v8]) goto label_0x1b3468;
    r39 = DYCallSDK(NSStringFromClass, r38);
    r40 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|loadMoreWithFilteredCompletion:");
    r41 = DYMsg(g_data_0x88ba48, @selector(containsObject:), r40);
    if ((r41 & 1)) goto label_0x1b3464;
    r42 = DYCallSDK(method_getImplementation, r35[v8], r40);
    r43 = DYCallSDK(imp_implementationWithBlock, &local_0x1c0, r40);
    r44 = hook_or_fn_0x1cb920(r38, r32, 0, 118);
    if (!r44) goto label_0x1b3458;
    *(&local_0x2e0 + 0x18) = r44;
    r45 = DYMsg(g_data_0x88ba48, @selector(addObject:), r40);
    goto label_0x1b345c;
    r46 = DYCallSDK(imp_removeBlock, r43, r32, r40, 118);

label_0x1b345c: ;
    r47 = __Block_object_dispose(&local_0x2e0, 8);
    r48 = DYMsg(@[@"userID", @"userId", @"secUserID", @"secUserId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x2e0, 16);
    if (!r48) goto label_0x1b366c;

label_0x1b34a8: ;

label_0x1b34ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b34c4;
    r49 = DYCallSDK(objc_enumerationMutation, @[@"userID", @"userId", @"secUserID", @"secUserId"]);

label_0x1b34c4: ;
    r50 = DYCallSDK(NSSelectorFromString, v8[0]);
    if (!r9) goto label_0x1b3648;

label_0x1b34dc: ;
    r51 = DYCallSDK(NSStringFromClass, r9);
    r52 = DYMsg(r51, @selector(hasPrefix:), @"AWE");
    if (!r52) goto label_0x1b3558;
    r53 = DYCallSDK(class_copyMethodList, r9, &local_0x260, @"AWE");

label_0x1b3514: ;
    if (v8 >= 0) goto label_0x1b353c;
    r54 = DYCallSDK(method_getName, r53[v8]);
    if (r54 != r50) goto label_0x1b3514;
    r55 = DYCallSDK(free, r53);
    if (v8 < 0) goto label_0x1b3558;
    r56 = DYCallSDK(class_getSuperclass, r9);
    if (!r56) goto label_0x1b3648;
    goto label_0x1b34dc;

label_0x1b3558: ;
    if (!r53[v8]) goto label_0x1b3648;
    r57 = DYCallSDK(NSStringFromClass, r56);
    r58 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|get_%@");
    r59 = DYMsg(g_data_0x88ba48, @selector(containsObject:), r58);
    if ((r59 & 1)) goto label_0x1b3644;
    r60 = DYMsg(v8[0], @selector(lowercaseString));
    r61 = DYMsg(r60, @selector(containsString:), @"sec");
    r62 = DYCallSDK(method_getImplementation, r53[v8], @"sec");
    r63 = DYCallSDK(imp_implementationWithBlock, &local_0x148, @"sec");
    r64 = hook_or_fn_0x1cb920(r56, r50, 0, 64);
    if (!r64) goto label_0x1b3638;
    *(&local_0x260 + 0x18) = r64;
    r65 = DYMsg(g_data_0x88ba48, @selector(addObject:), r58);
    goto label_0x1b363c;
    r66 = DYCallSDK(imp_removeBlock, r63, r50, r58, 64);

label_0x1b363c: ;
    r67 = __Block_object_dispose(&local_0x260, 8);
    if ((0 + 1) < r48) goto label_0x1b34ac;
    r68 = DYMsg(@[@"userID", @"userId", @"secUserID", @"secUserId"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x2e0, 16);
    if (r68) goto label_0x1b34a8;

label_0x1b366c: ;
    r69 = DYCallSDK(NSSelectorFromString, @"fetchWithCount:type:completion:");
    if (!r9) goto label_0x1b37d0;

label_0x1b3680: ;
    r70 = DYCallSDK(NSStringFromClass, r9);
    r71 = DYMsg(r70, @selector(hasPrefix:), @"AWE");
    if (!r71) goto label_0x1b36f8;
    r72 = DYCallSDK(class_copyMethodList, r9, &local_0x260, @"AWE");

label_0x1b36b4: ;
    if (v8 >= 0) goto label_0x1b36dc;
    r73 = DYCallSDK(method_getName, r72[v8]);
    if (r73 != r69) goto label_0x1b36b4;
    r74 = DYCallSDK(free, r72);
    if (v8 < 0) goto label_0x1b36f8;
    r75 = DYCallSDK(class_getSuperclass, r9);
    if (!r75) goto label_0x1b37d0;
    goto label_0x1b3680;

label_0x1b36f8: ;
    if (!r72[v8]) goto label_0x1b37d0;
    r76 = DYCallSDK(NSStringFromClass, r75);
    r77 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|fetchWithCount:type:completion:");
    r78 = DYMsg(g_data_0x88ba48, @selector(containsObject:), r77);
    if ((r78 & 1)) goto label_0x1b37cc;
    r79 = DYCallSDK(method_getImplementation, r72[v8], r77);
    r80 = DYCallSDK(imp_implementationWithBlock, &local_0x118, r77);
    r81 = hook_or_fn_0x1cb920(r75, r69, 0, 118);
    if (!r81) goto label_0x1b37c0;
    *(&local_0x260 + 0x18) = r81;
    r82 = DYMsg(g_data_0x88ba48, @selector(addObject:), r77);
    goto label_0x1b37c4;
    r83 = DYCallSDK(imp_removeBlock, r80, r69, r77, 118);

label_0x1b37c4: ;
    r84 = __Block_object_dispose(&local_0x260, 8);
    r85 = DYMsg(@[@"getParams", @"requestParams", @"commonParams"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x260, 16);
    if (!r85) goto label_0x1b3984;

label_0x1b380c: ;

label_0x1b3810: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1b3828;
    r86 = DYCallSDK(objc_enumerationMutation, @[@"getParams", @"requestParams", @"commonParams"]);

label_0x1b3828: ;
    r87 = DYCallSDK(NSSelectorFromString, v8[0]);
    if (!r9) goto label_0x1b3964;

label_0x1b3844: ;
    r88 = DYCallSDK(NSStringFromClass, r9);
    r89 = DYMsg(r88, @selector(hasPrefix:), @"AWE");
    if (!r89) goto label_0x1b38c4;
    r90 = DYCallSDK(class_copyMethodList, r9, &local_0xb0, @"AWE");

label_0x1b387c: ;
    if (v8 >= 0) goto label_0x1b38a4;
    r91 = DYCallSDK(method_getName, r90[v8]);
    if (r91 != r87) goto label_0x1b387c;
    r92 = DYCallSDK(free, r90);
    if (v8 < 0) goto label_0x1b38c4;
    r93 = DYCallSDK(class_getSuperclass, r9);
    if (!r93) goto label_0x1b3964;
    goto label_0x1b3844;

label_0x1b38c4: ;
    if (!r90[v8]) goto label_0x1b3964;
    r94 = DYCallSDK(NSStringFromClass, r93);
    r95 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r96 = DYMsg(g_data_0x88ba48, @selector(containsObject:), r95);
    if ((r96 & 1)) goto label_0x1b3960;
    r97 = DYCallSDK(method_getImplementation, r90[v8], r95);
    r98 = DYCallSDK(imp_implementationWithBlock, &local_0x80, r95);
    r99 = hook_or_fn_0x1cb920(r93, r87, 0, 64);
    if (!r99) goto label_0x1b3958;
    *(&local_0xb0 + 0x18) = r99;
    r100 = DYMsg(g_data_0x88ba48, @selector(addObject:), r95);
    goto label_0x1b395c;
    r101 = DYCallSDK(imp_removeBlock, r98, r87, r95, 64);
    r102 = __Block_object_dispose(&local_0xb0, 8, r95, 64);
    if ((0 + 1) < r85) goto label_0x1b3810;
    r103 = DYMsg(@[@"getParams", @"requestParams", @"commonParams"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x260, 16);
    if (r103) goto label_0x1b380c;
    r104 = hook_or_fn_0x1b4050(arg0, arg1, &local_0xd0, &local_0x260);
    if (!(arg2 & 1)) goto label_0x1b3ab8;
    r105 = hook_or_fn_0x1b2f58(arg0, @"useCache", kCFBooleanFalse, &local_0x260);
    r106 = hook_or_fn_0x1b2f58(arg0, @"maxCursor", @(9007199261256542), &local_0x260);
    r107 = hook_or_fn_0x1b2f58(arg0, @"minCursor", @(9007199261256542), &local_0x260);
    r108 = hook_or_fn_0x1b2f58(arg0, @"cursor", @(9007199261256542), &local_0x260);
    r109 = hook_or_fn_0x1b2f58(arg0, @"loadmoreHasMore", kCFBooleanTrue, &local_0x260);
    r110 = hook_or_fn_0x1b2f58(arg0, @"hasMore", kCFBooleanTrue, &local_0x260);
    r111 = hook_or_fn_0x1b0160(arg0, @"dataSource", kCFBooleanTrue, &local_0x260);
    r112 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r113 = DYCallSDK(objc_opt_isKindOfClass, r111, r112, kCFBooleanTrue, &local_0x260);
    if (!(r113 & 1)) goto label_0x1b3a30;
    r114 = DYMsg(r111, @selector(removeAllObjects));

label_0x1b3a30: ;
    *(v29 - 0xf0) = /* weak */ arg3;
    r115 = DYCallSDK(NSSelectorFromString, @"refreshWithCompletion:", (v29 - 0xf0));
    r116 = DYCallSDK(NSSelectorFromString, @"initFetchWithCompletion:", (v29 - 0xf0));
    r117 = DYCallSDK(objc_opt_respondsToSelector, arg0, r115);
    if (!(r117 & 1)) goto label_0x1b3b04;
    r118 = DYMsg(arg0, r115, &local_0x50);
    goto label_0x1b3b24;

label_0x1b3ab8: ;
    if (!arg1) goto label_0x1b3b3c;
    r119 = hook_or_fn_0x1b418c(arg0);
    r120 = DYMsg(arg3, @selector(viewIfLoaded));
    if (((r120 == 0) & 1)) goto label_0x1b3b3c;
    r121 = DYMsg(arg3, @selector(viewIfLoaded));
    r122 = hook_or_fn_0x1b2694(r121, 0);
    goto label_0x1b3b38;

label_0x1b3b04: ;
    r123 = DYCallSDK(objc_opt_respondsToSelector, arg0, &local_0x50);
    if (!(r123 & 1)) goto label_0x1b3b24;
    r124 = DYMsg(arg0, &local_0x50, (r120 == 0));
    if (stack_chk_guard != v8) goto label_0x1b3b60;
    return arg0;

label_0x1b3b60: ;
    goto label_0x1b3bb8;
    goto label_0x1b3bc4;
    goto label_0x1b3bb8;
    goto label_0x1b3b78;
    goto label_0x1b3bc4;
    if (w1 != 1) goto label_0x1b3b94;
    r125 = DYCallSDK(objc_begin_catch, v0);
    r126 = DYCallSDK(objc_end_catch, r125);
    goto label_0x1b3b24;
    goto label_0x1b3b90;

label_0x1b3b90: ;
    goto label_0x1b3bd8;
    goto label_0x1b3bac;
    goto label_0x1b3bb8;
    goto label_0x1b3bc4;

label_0x1b3bac: ;
    goto label_0x1b3bcc;

label_0x1b3bb8: ;
    goto label_0x1b3bcc;

label_0x1b3bc4: ;
    r127 = __Block_object_dispose(&local_0x2e0, 8);
    goto label_0x1b3bd8;
    r128 = __Unwind_Resume(r127, 8);

label_0x1b30b8: ;
label_0x1b30f8: ;
label_0x1b3204: ;
label_0x1b32d8: ;
label_0x1b32e4: ;
label_0x1b32e8: ;
label_0x1b337c: ;
label_0x1b3458: ;
label_0x1b3464: ;
label_0x1b3468: ;
label_0x1b353c: ;
label_0x1b3638: ;
label_0x1b3644: ;
label_0x1b3648: ;
label_0x1b36dc: ;
label_0x1b37c0: ;
label_0x1b37cc: ;
label_0x1b37d0: ;
label_0x1b38a4: ;
label_0x1b3958: ;
label_0x1b395c: ;
label_0x1b3960: ;
label_0x1b3964: ;
label_0x1b3984: ;
label_0x1b3b24: ;
label_0x1b3b38: ;
label_0x1b3b3c: ;
label_0x1b3b44: ;
label_0x1b3b78: ;
label_0x1b3b94: ;
label_0x1b3bcc: ;
label_0x1b3bd8: ;
    return (DYVal)DYVal();
}

// [0x1b3bdc..0x1b3cb8] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b3bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x5c2810, arg2, v30);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x1b3c40;
    r3 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r3) goto label_0x1b3c40;
    if (!g_data_0x88d560) goto label_0x1b3c40;
    r4 = hook_or_fn_0x1b4050(arg1, 1, arg2, v30);
    if (!arg2) goto label_0x1b3c4c;
    r5 = DYMsg(arg2, @selector(copy));
    goto label_0x1b3c50;
    goto label_0x1b3c90;

label_0x1b3c4c: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b3ca4;
    r6 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], &local_0x0);
    return arg1;

label_0x1b3c40: ;
label_0x1b3c50: ;
label_0x1b3c90: ;
label_0x1b3ca4: ;
    return (DYVal)DYVal();
}

// [0x1b3cb8..0x1b3d90] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b3cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x5c2810, arg2, v30);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x1b3d10;
    r3 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r3) goto label_0x1b3d10;
    if (!g_data_0x88d560) goto label_0x1b3d10;
    r4 = hook_or_fn_0x1b4050(arg1, 1, arg2, v30);
    if (!arg2) goto label_0x1b3d68;
    if (!1) goto label_0x1b3d68;
    r5 = DYMsg(arg2, @selector(copy));
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b3d7c;
    r6 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], &local_0x0, v30);
    return arg1;

label_0x1b3d10: ;
label_0x1b3d68: ;
label_0x1b3d7c: ;
    return (DYVal)DYVal();
}

// [0x1b3d90..0x1b3e34] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b3d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x5c2810, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x1b3e00;
    r3 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r3) goto label_0x1b3e00;
    if (!g_data_0x88d560) goto label_0x1b3e00;
    if (!(arg0[0x30] & 1)) goto label_0x1b3de8;
    r4 = DYMsg(g_data_0x88d560, @selector(secUid));
    goto label_0x1b3df4;

label_0x1b3de8: ;
    r5 = DYMsg(v0, @selector(uid));
    r6 = DYMsg(r5, @selector(length));
    if (r6) goto label_0x1b3e24;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b3e20;
    r7 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28]);
    goto label_0x1b3e24;

label_0x1b3e20: ;
    return 0;

label_0x1b3df4: ;
label_0x1b3e00: ;
label_0x1b3e24: ;
    return (DYVal)DYVal();
}

// [0x1b3e34..0x1b3f18] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1b3e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x5c2810, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x1b3e90;
    r3 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r3) goto label_0x1b3e90;
    if (!g_data_0x88d560) goto label_0x1b3e90;
    r4 = hook_or_fn_0x1b4050(arg1, 1, arg2, arg3);
    if (!v4) goto label_0x1b3eec;
    if (!1) goto label_0x1b3eec;
    r5 = DYMsg(v4, @selector(copy));
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b3f04;
    r6 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x1b3e90: ;
label_0x1b3eec: ;
label_0x1b3f04: ;
    return (DYVal)DYVal();
}

// [0x1b3f18..0x1b4050] // Refs: DAIJokerProfile, NSDictionary
DYVal hook_or_fn_0x1b3f18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1b3f50;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1b3f54;

label_0x1b3f50: ;
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x5c2810);
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x1b4034;
    r4 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r4) goto label_0x1b4034;
    if (!g_data_0x88d560) goto label_0x1b4034;
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    if (!(r6 & 1)) goto label_0x1b4034;
    r7 = DYMsg(0, @selector(mutableCopy));
    r8 = DYMsg(g_data_0x88d560, @selector(uid));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x1b3ff0;
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"user_id");
    if (!r10) goto label_0x1b3ff4;
    r11 = DYMsg(g_data_0x88d560, @selector(uid));
    r12 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r11, @"user_id");

label_0x1b3ff4: ;
    r13 = DYMsg(g_data_0x88d560, @selector(secUid));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x1b403c;
    r15 = DYMsg(g_data_0x88d560, @selector(secUid));
    r16 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r15, @"sec_user_id");
    goto label_0x1b403c;
    return 0;

label_0x1b3f54: ;
label_0x1b3ff0: ;
label_0x1b4034: ;
label_0x1b403c: ;
    return (DYVal)DYVal();
}

// [0x1b4050..0x1b418c] // Refs: NSNumber
DYVal hook_or_fn_0x1b4050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    if (!arg0) goto label_0x1b4180;
    if (!arg1) goto label_0x1b40a4;
    r1 = DYMsg(g_data_0x88d560, @selector(uid));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1b40a4;
    r3 = DYMsg(g_data_0x88d560, @selector(uid));
    goto label_0x1b40b8;

label_0x1b40a4: ;
    r4 = hook_or_fn_0x1b2eb0();
    if (!arg1) goto label_0x1b40ec;
    r5 = DYMsg(g_data_0x88d560, @selector(secUid));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1b40ec;
    r7 = DYMsg(g_data_0x88d560, @selector(secUid));
    goto label_0x1b4100;

label_0x1b40ec: ;
    r8 = hook_or_fn_0x1b2f04();
    if (!arg1) goto label_0x1b4104;
    r9 = DYMsg(r4, @selector(length));
    if (!r9) goto label_0x1b4128;
    r10 = hook_or_fn_0x1b2f58(arg0, @"userID", r4);
    r11 = hook_or_fn_0x1b2f58(arg0, @"userId", r4);
    r12 = DYMsg(r8, @selector(length));
    if (!r12) goto label_0x1b414c;
    r13 = hook_or_fn_0x1b2f58(arg0, @"secUserID", r8);
    r14 = hook_or_fn_0x1b2f58(arg0, @"secUserId", r8);

label_0x1b414c: ;
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    r16 = hook_or_fn_0x1b2f58(arg0, @"isCurrentUser", r15);

label_0x1b4180: ;
    return arg0;

label_0x1b40b8: ;
label_0x1b4100: ;
label_0x1b4104: ;
label_0x1b4128: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAIJokerProfile

@implementation DAIJokerProfile

// [0x1adc48..0x1ae5d0] // Keys: dai_joker_saved_target_v32
+ (void)install {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102;
    DYVal local_0x0, local_0x120, local_0x140, local_0x170, local_0x1a0, local_0x1d0, local_0x200, local_0x230, local_0x260, local_0x290, local_0x310, local_0x40;
    DYVal local_0x80, local_0xc0, local_0xf0;
    DYVal stack_chk_guard, v0, v29, v8;
    if ((g_data_0x88be0f & 1)) goto label_0x1ae51c;
    g_data_0x88be0f = 1;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(jokerAutoRestoreOnRestart));
    if (!r2) goto label_0x1adce4;
    g_data_0x88d560 = 0;
    g_data_0x88d568 = 0;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"dai_joker_saved_target_v32");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(synchronize));
    goto label_0x1add94;

label_0x1adce4: ;
    r7 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(jokerEnabled));
    if (!r8) goto label_0x1add94;
    r9 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r10 = DYMsg(r9, @selector(hasAcceptedJokerDisclaimer));
    if (!r10) goto label_0x1add98;
    r11 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r12 = DYMsg(r11, @selector(dictionaryForKey:), @"dai_joker_saved_target_v32");
    r13 = DYMsg(objc_getClass("DAIJokerTarget"), @selector(fromDictionary:), r12);
    g_data_0x88d560 = r13;
    if (!g_data_0x88d560) goto label_0x1add94;
    r14 = DYCallSDK(dispatch_time, 0, 0x6b49d200, r12);
    r15 = DYCallSDK(dispatch_after, r14, dispatch_main_q, __global_block_0x1b8bb0);

label_0x1add98: ;
    r16 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r17 = hook_or_fn_0x1cb920(r16, @selector(viewDidAppear:), 0, 118);
    g_data_0x88d590 = r17;
    r18 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r19 = hook_or_fn_0x1cb920(r18, @selector(viewWillDisappear:), 0, 118);
    g_data_0x88d598 = r19;
    r20 = DYMsg(@[@"AWEUserHomeViewControllerV2", @"AWEUserHomeViewController", @"AWEProfileHeaderMyProfileViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (!r20) goto label_0x1adedc;

label_0x1ade48: ;
    if ((*DYVal(v8)) == g_data_0x85e000) goto label_0x1ade60;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserHomeViewControllerV2", @"AWEUserHomeViewController", @"AWEProfileHeaderMyProfileViewController"]);
    if (!DYCallSDK(NSClassFromString, (*DYVal(v8))[0])) goto label_0x1adebc;
    r22 = DYCallSDK(NSSelectorFromString, @"user");
    r23 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r22, 0, 64);
    r24 = DYCallSDK(NSSelectorFromString, @"userModel", r22, 0, 64);
    r25 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r24, 0, 64);
    r26 = DYCallSDK(NSSelectorFromString, @"userForTabVC", r24, 0, 64);
    r27 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r26, 0, 64);
    r28 = DYCallSDK(NSSelectorFromString, @"configWithContext:user:useCache:", r26, 0, 64);
    r29 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r28, 0, 118);
    if ((0 + 1) < r20) goto label_0x1ade4c;
    r30 = DYMsg(@[@"AWEUserHomeViewControllerV2", @"AWEUserHomeViewController", @"AWEProfileHeaderMyProfileViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (r30) goto label_0x1ade48;
    r31 = DYMsg(@[@"AWEProfileBaseHeaderSectionController", @"AWEProfileHeaderSocialStatisticSectionControllerV2", @"AWEProfileCommonComponent"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x310, 16);
    if (!r31) goto label_0x1adf74;

label_0x1adf20: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x1adf30;
    r32 = DYCallSDK(objc_enumerationMutation, @[@"AWEProfileBaseHeaderSectionController", @"AWEProfileHeaderSocialStatisticSectionControllerV2", @"AWEProfileCommonComponent"]);

label_0x1adf30: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1adf58;
    r33 = DYCallSDK(NSSelectorFromString, @"configWithContext:user:useCache:");
    r34 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, v8[0]), r33, 0, 118);
    if ((0 + 1) < r31) goto label_0x1adf24;
    r35 = DYMsg(@[@"AWEProfileBaseHeaderSectionController", @"AWEProfileHeaderSocialStatisticSectionControllerV2", @"AWEProfileCommonComponent"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x310, 16);
    if (r35) goto label_0x1adf20;
    r36 = DYMsg(@[@"AWEProfileHeaderSocialStatisticSectionControllerV2", @"AWEProfileSocialStatisticView", @"AWEProfileSocialStatisticViewV2"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x290, 16);
    if (!r36) goto label_0x1ae004;

label_0x1adfb4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1adfc4;
    r37 = DYCallSDK(objc_enumerationMutation, @[@"AWEProfileHeaderSocialStatisticSectionControllerV2", @"AWEProfileSocialStatisticView", @"AWEProfileSocialStatisticViewV2"]);
    if (!DYCallSDK(NSClassFromString, (*DYVal(v8))[0])) goto label_0x1adfe8;
    r38 = DYCallSDK(NSSelectorFromString, @"p_updateSocialStatisticContent:");
    r39 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, (*DYVal(v8))[0]), r38, 0, 118);
    if ((0 + 1) < r36) goto label_0x1adfb8;
    r40 = DYMsg(@[@"AWEProfileHeaderSocialStatisticSectionControllerV2", @"AWEProfileSocialStatisticView", @"AWEProfileSocialStatisticViewV2"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x290, 16);
    if (r40) goto label_0x1adfb4;

label_0x1ae004: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfilePullRefreshComponent")) goto label_0x1ae078;
    r41 = DYCallSDK(NSSelectorFromString, @"refreshWithType:completion:");
    r42 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWEProfilePullRefreshComponent"), r41, 0, 118);
    g_data_0x88d5a0 = r42;
    r43 = DYCallSDK(NSSelectorFromString, @"scrollViewWillEndDraggingWithScrollView:withVelocity:targetContentOffset:", r41, 0, 118);
    r44 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWEProfilePullRefreshComponent"), r43, 0, 118);
    g_data_0x88d5a8 = r44;

label_0x1ae078: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileUtilities")) goto label_0x1ae0dc;
    r45 = DYCallSDK(NSSelectorFromString, @"playCountDescWithPlayCount:forModel:");
    r46 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWEProfileUtilities"), r45, 1, 64);
    g_data_0x88d5b0 = r46;
    if (r46) goto label_0x1ae0dc;
    r47 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWEProfileUtilities"), r45, 1, 64);
    g_data_0x88d5b8 = r47;

label_0x1ae0dc: ;
    if (!DYCallSDK(NSClassFromString, @"AWEDetailAwemeCollectionViewCell")) goto label_0x1ae120;
    r48 = DYCallSDK(NSSelectorFromString, @"configCell:index:model:");
    r49 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWEDetailAwemeCollectionViewCell"), r48, 0, 118);
    g_data_0x88d5c0 = r49;
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x1ae448;
    r50 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:modelClass:completion:", r48, 0, 118);
    r51 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"AWENetworkService"), r50, 0, 118);
    if (!r51) goto label_0x1ae204;
    r52 = DYCallSDK(method_getImplementation, r51, r50, 0, 118);
    r53 = DYCallSDK(imp_implementationWithBlock, &local_0x260, r50, 0, 118);
    r54 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWENetworkService"), r50, 1, 64);
    if (r54) goto label_0x1ae1fc;
    r55 = DYCallSDK(imp_removeBlock, r53, r50, 1, 64);
    r56 = DYCallSDK(imp_implementationWithBlock, &local_0x230, r50, 1, 64);
    r57 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWENetworkService"), r50, 1, 118);
    if (!r57) goto label_0x1ae530;
    *(&local_0x200 + 0x18) = r57;
    r58 = __Block_object_dispose(&local_0x200, 8, 1, 118);
    r59 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:", 8, 1, 118);
    r60 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"AWENetworkService"), r59, 1, 118);
    if (!r60) goto label_0x1ae2c0;
    r61 = DYCallSDK(method_getImplementation, r60, r59, 1, 118);
    r62 = DYCallSDK(imp_implementationWithBlock, &local_0x200, r59, 1, 118);
    r63 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWENetworkService"), r59, 1, 64);
    if (r63) goto label_0x1ae2b4;
    r64 = DYCallSDK(imp_removeBlock, r62, r59, 1, 64);
    r65 = DYCallSDK(imp_implementationWithBlock, &local_0x1d0, r59, 1, 64);
    r66 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWENetworkService"), r59, 1, 118);
    if (!r66) goto label_0x1ae538;

label_0x1ae2b4: ;
    *(v8 + 0x18) = v0;
    r67 = __Block_object_dispose(&local_0x1a0, 8);

label_0x1ae2c0: ;
    r68 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:needCommonParams:modelClass:completion:");
    r69 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"AWENetworkService"), r68);
    if (!r69) goto label_0x1ae348;
    r70 = DYCallSDK(method_getImplementation, r69, r68);
    r71 = DYCallSDK(imp_implementationWithBlock, &local_0x1a0, r68);
    r72 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWENetworkService"), r68, 1, 64);
    if (!r72) goto label_0x1ae33c;
    g_data_0x1b7600 = r72;
    goto label_0x1ae340;
    r73 = DYCallSDK(imp_removeBlock, r71, r68, 1, 64);

label_0x1ae340: ;
    r74 = __Block_object_dispose(&local_0x170, 8);

label_0x1ae348: ;
    r75 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:modelClass:responseBlock:completionBlock:");
    r76 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"AWENetworkService"), r75);
    if (!r76) goto label_0x1ae3c8;
    r77 = DYCallSDK(method_getImplementation, r76, r75);
    r78 = DYCallSDK(imp_implementationWithBlock, &local_0x170, r75);
    r79 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWENetworkService"), r75, 1, 64);
    if (!r79) goto label_0x1ae3c0;
    g_data_0x1b76f4 = r79;
    goto label_0x1ae3c4;
    r80 = DYCallSDK(imp_removeBlock, r78, r75, 1, 64);
    r81 = __Block_object_dispose(&local_0x140, 8, 1, 64);

label_0x1ae3c8: ;
    r82 = DYCallSDK(NSSelectorFromString, @"requestWithRequest:");
    r83 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"AWENetworkService"), r82);
    if (!r83) goto label_0x1ae448;
    r84 = DYCallSDK(method_getImplementation, r83, r82);
    r85 = DYCallSDK(imp_implementationWithBlock, &local_0x140, r82);
    r86 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWENetworkService"), r82, 1, 64);
    if (!r86) goto label_0x1ae440;
    g_data_0x1b77ec = r86;
    goto label_0x1ae444;
    r87 = DYCallSDK(imp_removeBlock, r85, r82, 1, 64);
    r88 = __Block_object_dispose(&local_0xf0, 8, 1, 64);

label_0x1ae448: ;
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeStatisticsModel")) goto label_0x1ae51c;
    r89 = DYCallSDK(NSSelectorFromString, @"playCount");
    r90 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEAwemeStatisticsModel"), r89);
    if (!r90) goto label_0x1ae51c;
    r91 = DYCallSDK(method_getImplementation, r90, r89);
    r92 = DYCallSDK(imp_implementationWithBlock, &local_0xf0, r89);
    r93 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWEAwemeStatisticsModel"), r89, 0, 64);
    if (r93) goto label_0x1ae50c;
    r94 = DYCallSDK(imp_removeBlock, r92, r89, 0, 64);
    r95 = DYCallSDK(imp_implementationWithBlock, &local_0xc0, r89, 0, 64);
    r96 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"AWEAwemeStatisticsModel"), r89, 0, 113);
    if (!r96) goto label_0x1ae540;

label_0x1ae50c: ;
    *(v8 + 0x18) = v0;

label_0x1ae514: ;
    r97 = __Block_object_dispose(&local_0x120, 8);
    if (stack_chk_guard != v8) goto label_0x1ae548;
    return;
    r98 = DYCallSDK(imp_removeBlock, r95, 8);
    goto label_0x1ae200;
    r99 = DYCallSDK(imp_removeBlock, r95, 8);
    goto label_0x1ae2bc;
    r100 = DYCallSDK(imp_removeBlock, r95, 8);
    goto label_0x1ae514;

label_0x1ae548: ;
    goto label_0x1ae588;
    goto label_0x1ae5ac;
    goto label_0x1ae5b8;
    goto label_0x1ae588;
    goto label_0x1ae5ac;
    goto label_0x1ae5b8;
    goto label_0x1ae57c;
    goto label_0x1ae588;
    goto label_0x1ae594;
    goto label_0x1ae5a0;
    goto label_0x1ae5ac;
    goto label_0x1ae5b8;

label_0x1ae57c: ;
    goto label_0x1ae5c0;

label_0x1ae588: ;
    goto label_0x1ae5c0;

label_0x1ae594: ;
    goto label_0x1ae5c0;

label_0x1ae5a0: ;
    goto label_0x1ae5c0;

label_0x1ae5ac: ;
    goto label_0x1ae5c0;

label_0x1ae5b8: ;
    r101 = __Block_object_dispose(&local_0x200, 8);
    goto label_0x1ae5cc;
    r102 = __Unwind_Resume(r101, 8);

label_0x1add94: ;
label_0x1ade4c: ;
label_0x1ade60: ;
label_0x1adebc: ;
label_0x1adedc: ;
label_0x1adf24: ;
label_0x1adf58: ;
label_0x1adf74: ;
label_0x1adfb8: ;
label_0x1adfc4: ;
label_0x1adfe8: ;
label_0x1ae120: ;
label_0x1ae1fc: ;
label_0x1ae200: ;
label_0x1ae204: ;
label_0x1ae2bc: ;
label_0x1ae33c: ;
label_0x1ae3c0: ;
label_0x1ae3c4: ;
label_0x1ae440: ;
label_0x1ae444: ;
label_0x1ae51c: ;
label_0x1ae530: ;
label_0x1ae538: ;
label_0x1ae540: ;
label_0x1ae5c0: ;
label_0x1ae5cc: ;
    return;
}

// [0x1ae5d0..0x1ae890]
+ (void)syncWithConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(jokerEnabled));
    if (!(r2 & 1)) goto label_0x1ae668;
    if (!g_data_0x88d560) goto label_0x1ae640;
    r3 = hook_or_fn_0x1b0f14(g_data_0x88d560);
    r4 = DYMsg(g_data_0x88d560, @selector(setDisplayUserModel:), r3);
    r5 = hook_or_fn_0x1b1828(r3, r3);
    r6 = hook_or_fn_0x1b58dc((*DYVal(0x88d578)), r3);
    if (!r6) goto label_0x1ae6a4;
    goto label_0x1ae850;

label_0x1ae668: ;
    g_data_0x88d560 = 0;
    g_data_0x88d568 = 0;
    r7 = hook_or_fn_0x1b5890(0);
    if (!(*DYVal(0x88d578))) goto label_0x1ae878;
    if (stack_chk_guard != v8) goto label_0x1ae88c;
    hook_or_fn_0x1b1828(v30);
    return;

label_0x1ae6a4: ;
    r8 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r9 = DYMsg(r8, @selector(rootViewController));
    if (!r9) goto label_0x1ae6f8;
    r10 = DYMsg(r8, @selector(rootViewController));
    r11 = hook_or_fn_0x1b5a00(r10, 0);
    if (r11) goto label_0x1ae84c;
    r12 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r13 = DYMsg(r12, @selector(connectedScenes));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r14) goto label_0x1ae848;

label_0x1ae744: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1ae758;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r16);
    if (!(r17 & 1)) goto label_0x1ae820;
    r18 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r19) goto label_0x1ae810;

label_0x1ae794: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x1ae7a4;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x1ae7a4: ;
    r21 = DYMsg(v8[0], @selector(rootViewController));
    if (!r21) goto label_0x1ae7fc;
    r22 = DYMsg(v8[0], @selector(isHidden));
    if ((r22 & 1)) goto label_0x1ae7fc;
    r23 = DYMsg(v8[0], @selector(rootViewController));
    r24 = hook_or_fn_0x1b5a00(r23, 0);
    if (r24) goto label_0x1ae840;
    if ((0 + 1) < r19) goto label_0x1ae798;
    r25 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r25) goto label_0x1ae794;
    if ((0 + 1) < r24) goto label_0x1ae74c;
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r26) goto label_0x1ae744;
    goto label_0x1ae848;
    if (!r26) goto label_0x1ae874;
    (*DYVal(0x88d578)) = /* weak */ r26;
    r27 = hook_or_fn_0x1b5890(r26, r26, &local_0x60, (v29 - 0xe0));
    if (stack_chk_guard != v8) goto label_0x1ae88c;
    return;

label_0x1ae88c: ;

label_0x1ae640: ;
label_0x1ae6f8: ;
label_0x1ae74c: ;
label_0x1ae758: ;
label_0x1ae798: ;
label_0x1ae7fc: ;
label_0x1ae810: ;
label_0x1ae820: ;
label_0x1ae840: ;
label_0x1ae848: ;
label_0x1ae84c: ;
label_0x1ae850: ;
label_0x1ae874: ;
label_0x1ae878: ;
    return;
}

// [0x1ae890..0x1ae900]
+ (BOOL)isCurrentlyActive {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasAcceptedJokerDisclaimer));
    if (!r2) goto label_0x1ae8ec;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(jokerEnabled));
    goto label_0x1ae8f0;

label_0x1ae8ec: ;
    return 0;

label_0x1ae8f0: ;
    return (BOOL)DYVal();
}

// [0x1ae900..0x1ae9b8]
+ (id)activeTargetSummary {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(self, @selector(isCurrentlyActive));
    if (!r1) goto label_0x1ae96c;
    r2 = DYMsg(g_data_0x88d560, @selector(nickname));
    r3 = DYMsg(g_data_0x88d560, @selector(uniqueId));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x1ae974;
    r5 = DYMsg(g_data_0x88d560, @selector(uniqueId));
    goto label_0x1ae980;

label_0x1ae96c: ;
    goto label_0x1ae9ac;

label_0x1ae974: ;
    r6 = DYMsg(v0, @selector(uid));

label_0x1ae980: ;
    r7 = DYMsg(0, @selector(stringWithFormat:), @"%@（%@）");

label_0x1ae9ac: ;
    return r7;
}

// [0x1ae9b8..0x1aea1c]
+ (id)activeTargetAvatarURLString {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(isCurrentlyActive));
    if (!r1) goto label_0x1aea00;
    r2 = DYMsg(g_data_0x88d560, @selector(avatarURL));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1aea08;
    r4 = DYMsg(g_data_0x88d560, @selector(avatarURL));
    goto label_0x1aea0c;

label_0x1aea00: ;
    goto label_0x1aea10;

label_0x1aea08: ;

label_0x1aea10: ;
    return 0;

label_0x1aea0c: ;
    return (id)DYVal();
}

// [0x1aea1c..0x1aeadc] // Keys: DYInsJokerProfileDidChangeNotification, dai_joker_saved_target_v32
+ (void)restoreOriginalProfileWithToast:(BOOL)toast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(isCurrentlyActive));
    g_data_0x88d560 = 0;
    g_data_0x88d568 = 0;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(removeObjectForKey:), @"dai_joker_saved_target_v32");
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(synchronize));
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(r6, @selector(postNotificationName:object:), @"DYInsJokerProfileDidChangeNotification", 0);
    if (!r1) goto label_0x1aead4;
    r8 = hook_or_fn_0x1b1828(r6, @"DYInsJokerProfileDidChangeNotification", 0);
    if (!toast) goto label_0x1aead4;
    hook_or_fn_0x1b0c34(@"已恢复本人真实主页", @"DYInsJokerProfileDidChangeNotification", 0);
    return;

label_0x1aead4: ;
    return;
}

// [0x1aeadc..0x1aed34]
+ (void)triggerFromCurrentScreenAuthor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(topMostViewController));
    if (!r1) goto label_0x1aed28;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(hasAcceptedJokerDisclaimer));
    if (!(r3 & 1)) goto label_0x1aeb54;
    r4 = hook_or_fn_0x1b54b8((*DYVal(0x88d578)), v30);
    if (!r4) goto label_0x1aeb7c;
    goto label_0x1aeb90;
    r5 = DYMsg(self, @selector(presentDisclaimerGateFromViewController:onAccepted:), r1, &local_0x8);
    goto label_0x1aed28;

label_0x1aeb7c: ;
    r6 = hook_or_fn_0x1b54b8(r1);
    if (!r6) goto label_0x1aec28;
    r7 = hook_or_fn_0x1b2eb0((*DYVal(0x88d578)));
    r8 = hook_or_fn_0x1b0160(r6, @"userID");
    r9 = hook_or_fn_0x1b2994(r8, @"userID");
    r10 = DYMsg(r7, @selector(length));
    if (!r10) goto label_0x1aebe4;
    r11 = DYMsg(r9, @selector(isEqualToString:), r7);
    if ((r11 & 1)) goto label_0x1aec20;

label_0x1aebe4: ;
    r12 = hook_or_fn_0x1b01c8(r6);
    if (!r12) goto label_0x1aec20;
    r13 = DYMsg(r12, @selector(followerCount));
    if (r13) goto label_0x1aec10;
    r14 = DYMsg(r12, @selector(totalFavorited));
    if (!r14) goto label_0x1aecc0;
    r15 = hook_or_fn_0x1b096c(r12, r1, 0);
    goto label_0x1aed18;

label_0x1aec28: ;
    r16 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(currentVisibleAwemeModel));
    r17 = hook_or_fn_0x1b0160(r16, @"author");
    if (!r17) goto label_0x1aecb4;
    r18 = hook_or_fn_0x1b01c8(r17, @"author");
    if (!r18) goto label_0x1aecb0;
    r19 = DYMsg(r18, @selector(secUid));
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x1aec90;
    goto label_0x1aecdc;

label_0x1aec90: ;
    r21 = DYMsg(r18, @selector(uid));
    r22 = DYMsg(r21, @selector(length));
    if (r22) goto label_0x1aecdc;
    r23 = DYMsg(self, @selector(promptTargetInputFromViewController:onActivated:), r1, 0);
    goto label_0x1aed1c;

label_0x1aecc0: ;
    r24 = DYMsg(r18, @selector(secUid));
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x1aec10;

label_0x1aecdc: ;
    r26 = DYMsg(r18, @selector(secUid));
    r27 = DYMsg(r18, @selector(uid));
    r28 = DYMsg(self, @selector(fetchProfileBySecUid:uid:presenter:onActivated:), r26, r27, r1, 0);
    return;

label_0x1aeb54: ;
label_0x1aeb90: ;
label_0x1aec10: ;
label_0x1aec20: ;
label_0x1aecb0: ;
label_0x1aecb4: ;
label_0x1aed18: ;
label_0x1aed1c: ;
label_0x1aed28: ;
    return;
}

// [0x1aed34..0x1aeeb4]
+ (void)promptTargetInputFromViewController:(id)promptTargetInputFromViewController onActivated:(id /* block */)onActivated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x48, local_0x8;
    if (!promptTargetInputFromViewController) goto label_0x1aeea4;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasAcceptedJokerDisclaimer));
    if (!(r2 & 1)) goto label_0x1aee54;
    r3 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"伪装主页 · 选择目标主页", @"输入目标账号的抖音号，或粘贴对方个人主页分享链接（本机原生 UI 渲染替换，不影响真实账号）：", 1);
    r4 = DYMsg(r3, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x1b5450);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"识别并预览", 0, &local_0x8);
    r6 = DYMsg(r3, @selector(addAction:), r5);
    r7 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r8 = DYMsg(r3, @selector(addAction:), r7);
    r9 = DYMsg(promptTargetInputFromViewController, @selector(presentViewController:animated:completion:), r3, 1, 0);
    goto label_0x1aeea0;
    r10 = DYMsg(r7, @selector(presentDisclaimerGateFromViewController:onAccepted:), promptTargetInputFromViewController, &local_0x48);
    return;

label_0x1aee54: ;
label_0x1aeea0: ;
label_0x1aeea4: ;
    return;
}

// [0x1aeeb4..0x1af1b0]
+ (void)resolveTargetInput:(id)resolveTargetInput presenter:(id)presenter onActivated:(id /* block */)onActivated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x58;
    DYVal v30;
    r1 = hook_or_fn_0x1b0c34(@"正在解析目标账号资料…", v30, resolveTargetInput, presenter);
    r2 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"https?://[^\\s\\u4e00-\\u9fa5]+", 0, 0);
    r3 = DYMsg(resolveTargetInput, @selector(length));
    r4 = DYMsg(r2, @selector(firstMatchInString:options:range:), resolveTargetInput, 0, 0);
    if (!r4) goto label_0x1aef74;
    r5 = DYMsg(r4, @selector(range));
    r6 = DYMsg(resolveTargetInput, @selector(substringWithRange:), r5);
    r7 = DYMsg(self, @selector(extractSecUidFromURLString:), r6);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x1aef9c;
    r9 = DYMsg(self, @selector(fetchProfileBySecUid:uid:presenter:onActivated:), r7, @"", presenter, onActivated);
    goto label_0x1af0a4;

label_0x1aef74: ;
    r10 = DYMsg(resolveTargetInput, @selector(hasPrefix:), @"MS4w");
    if (!r10) goto label_0x1af0cc;
    r11 = DYMsg(self, @selector(fetchProfileBySecUid:uid:presenter:onActivated:), resolveTargetInput, @"", presenter, onActivated);
    goto label_0x1af0b0;

label_0x1aef9c: ;
    r12 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r6);
    r13 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r14 = DYMsg(r13, @selector(setProtocolClasses:), NSArray0__struct);
    r15 = DYMsg(r13, @selector(setTimeoutIntervalForRequest:), NSArray0__struct);
    r16 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:), r13);
    r17 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r12);
    r18 = DYMsg(r17, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X)", @"User-Agent");
    r19 = DYMsg(r16, @selector(dataTaskWithRequest:completionHandler:), r17, &local_0x58);
    r20 = DYMsg(r19, @selector(resume));

label_0x1af0a4: ;

label_0x1af0a8: ;
    return;

label_0x1af0cc: ;
    r21 = DYCallSDK(NSSelectorFromString, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:");
    if (!DYCallSDK(NSClassFromString, @"AWESearchUserManager")) goto label_0x1af19c;
    r22 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWESearchUserManager"), @selector(alloc)), @selector(init));
    r23 = DYCallSDK(objc_opt_respondsToSelector, r22, r21);
    if (!(r23 & 1)) goto label_0x1af198;
    r24 = DYMsg(r22, r21, resolveTargetInput);
    goto label_0x1af0a8;
    if (r21 != 1) goto label_0x1af1ac;
    r25 = DYCallSDK(objc_begin_catch, r22, r21, resolveTargetInput, @(9007199261256542));
    r26 = DYCallSDK(objc_end_catch, r25, r21, resolveTargetInput, @(9007199261256542));

label_0x1af19c: ;
    r27 = DYMsg(r19, @selector(searchUserViaNetworkKeyword:presenter:onActivated:), resolveTargetInput, presenter, onActivated);
    goto label_0x1af0b0;

label_0x1af1ac: ;
    r28 = __Unwind_Resume();

label_0x1af0b0: ;
label_0x1af198: ;
    return;
}

// [0x1af1b0..0x1af2f0]
+ (void)searchUserViaNetworkKeyword:(id)searchUserViaNetworkKeyword presenter:(id)presenter onActivated:(id /* block */)onActivated {
    DYVal r1, r2;
    DYVal local_0x48, local_0x8;
    DYVal stack_chk_guard, v1, v29;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x60), &local_0x48, 5);
    r2 = hook_or_fn_0x1af6c0(@"https://aweme.snssdk.com/aweme/v1/discover/search/", r1, 0, &local_0x8);
    if (stack_chk_guard != &hook_or_fn_0x1b4b30) goto label_0x1af2ec;
    return;

label_0x1af2ec: ;
    return;
}

// [0x1af2f0..0x1af3d8]
+ (void)fetchProfileBySecUid:(id)fetchProfileBySecUid uid:(id)uid presenter:(id)presenter onActivated:(id /* block */)onActivated {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal v1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(fetchProfileBySecUid, @selector(length));
    if (!r2) goto label_0x1af340;
    r3 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), fetchProfileBySecUid, @"sec_user_id");
    r4 = DYMsg(uid, @selector(length));
    if (!r4) goto label_0x1af350;
    r5 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), uid, @"user_id");
    r6 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), @"other_profile", @"source");
    if (DYCallSDK(NSClassFromString, @"AWEUserProfileResponseModel")) goto label_0x1af36c;
    r7 = hook_or_fn_0x1af6c0(@"https://aweme.snssdk.com/aweme/v1/user/profile/other/", r1, DYCallSDK(NSClassFromString, @"AWEProfileResponseModel"), &local_0x8);
    return;

label_0x1af340: ;
label_0x1af350: ;
label_0x1af36c: ;
    return;
}

// [0x1af3d8..0x1af52c]
+ (id)extractSecUidFromURLString:(id)extractSecUidFromURLString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(extractSecUidFromURLString, @selector(length));
    if (!r1) goto label_0x1af500;
    r2 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"/user/([A-Za-z0-9_\\-]+)", 0, 0);
    r3 = DYMsg(extractSecUidFromURLString, @selector(length));
    r4 = DYMsg(r2, @selector(firstMatchInString:options:range:), extractSecUidFromURLString, 0, 0);
    if (!r4) goto label_0x1af46c;
    r5 = DYMsg(r4, @selector(numberOfRanges));
    if (r5 < 2) goto label_0x1af46c;
    r6 = DYMsg(r4, @selector(rangeAtIndex:), 1);
    r7 = DYMsg(extractSecUidFromURLString, @selector(substringWithRange:), r6);
    goto label_0x1af514;

label_0x1af46c: ;
    r8 = DYMsg(r7[0xe08], @selector(regularExpressionWithPattern:options:error:), @"sec_uid=([A-Za-z0-9_\\-%]+)", 0, 0);
    r9 = DYMsg(extractSecUidFromURLString, @selector(length));
    r10 = DYMsg(r8, @selector(firstMatchInString:options:range:), extractSecUidFromURLString, 0, 0);
    if (!r10) goto label_0x1af508;
    r11 = DYMsg(r10, @selector(numberOfRanges));
    if (r11 < 2) goto label_0x1af50c;
    r12 = DYMsg(r10, @selector(rangeAtIndex:), 1);
    r13 = DYMsg(extractSecUidFromURLString, @selector(substringWithRange:), r12);
    r14 = DYMsg(r13, @selector(stringByRemovingPercentEncoding));
    goto label_0x1af50c;
    goto label_0x1af51c;
    return @"";

label_0x1af500: ;
label_0x1af508: ;
label_0x1af50c: ;
label_0x1af514: ;
label_0x1af51c: ;
    return (id)DYVal();
}

// [0x1af52c..0x1af608]
+ (void)presentDisclaimerGateFromViewController:(id)presentDisclaimerGateFromViewController onAccepted:(id /* block */)onAccepted {
    DYVal r1, r2, r3;
    DYVal local_0x18;
    if (!presentDisclaimerGateFromViewController) goto label_0x1af5fc;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasAcceptedJokerDisclaimer));
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(presentComplianceGateFromViewController:title:subtitle:clauses:checkboxText:countdownSeconds:confirmButtonTitle:cancelButtonTitle:onAccepted:), presentDisclaimerGateFromViewController, @"「伪装主页」合规与免责声明", @"仅限本地界面演示 · 严禁违法违规 · 与作者无关", @[@"1. 仅本地视觉演示：本功能仅在当前设备界面层模拟目标主页外观，绝不修改服务器真实账号数据，他人看到的仍为你的真实主页。", @"2. 严禁违法违规：仅供个人娱乐与界面测试，严禁用于冒充他人身份、虚假背书、欺骗诈骗、敲诈勒索或任何违反法律法规与平台规则的行为。", @"3. 责任完全自负：因使用本功能产生的一切法律责任、账号风控及纠纷均由使用者本人独立承担，与插件作者无关。"], @"我已阅读并承诺：仅用于本地个人娱乐，绝不用于违法违规或冒充诈骗，一切后果自负，与作者无关", ((r2 != 0) ? DYVal(0 ) : DYVal(5)), &local_0x18, @"暂不使用", @"我已知晓并开启");
    return;

label_0x1af5fc: ;
    return;
}

@end
