// ============================================================================
//  DIBackupDocumentPickerDelegate.mm
//  Subsystem : DI / Features
//  Hierarchy : DIBackupDocumentPickerDelegate : NSObject <UIDocumentPickerDelegate>
//  Layout    : Binary Class @ 0x886ee8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 4 properties, 2 methods, 13 helper/hook funcs
//  Pref Keys : DYIns, DYInsBugFeedbackHistory_v1, DYInsChatShareCardRadius, DYInsChatShareEmojiRadius, DYInsCleanHideAuthorInfo, DYInsCleanHideBottomTabBar, DYInsCleanHideDanmaku, DYInsCleanHideProgress (+95 more)
//  Class Refs: DKPromptContent, NSArray, NSBundle, NSCharacterSet, NSData, NSDictionary, NSError, NSFileManager (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x364ac0..0x364c58] // Refs: NSDictionary, NSError, NSHTTPURLResponse, NSJSONSerialization
DYVal hook_or_fn_0x364ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x40, local_0x8;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x364af8;
    r3 = DYMsg(arg2, @selector(statusCode));
    goto label_0x364afc;

label_0x364af8: ;

label_0x364afc: ;
    if (arg3) goto label_0x364b38;
    if ((0 - 0xc8) > 0x63) goto label_0x364b38;
    r4 = DYMsg(arg1, @selector(length));
    if (!r4) goto label_0x364b34;
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg1, 0, 0);
    goto label_0x364b38;

label_0x364b34: ;
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, 0, r6);
    if (!(((0 - 0xc8) != 0x63) ? 0 : 0)) goto label_0x364ba0;
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    goto label_0x364c14;

label_0x364ba0: ;
    if (arg0[0x30][0x38] < 1) goto label_0x364c34;
    r9 = DYCallSDK(dispatch_time, 0, 0x17d78400);
    r10 = DYCallSDK(dispatch_after, r9, dispatch_main_q, &local_0x40);
    return arg1;

label_0x364c34: ;
    if (arg3) goto label_0x364b54;
    r11 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DYinsMetadata", r9, 0);
    goto label_0x364b58;

label_0x364b38: ;
label_0x364b54: ;
label_0x364b58: ;
label_0x364c14: ;
    return (DYVal)DYVal();
}

// [0x364c58..0x364c6c]
DYVal hook_or_fn_0x364c58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8, v9;
    return hook_or_fn_0x3649a8(v8, arg1, (v9 - 1), arg3);
}

// [0x364c6c..0x364c70]
DYVal hook_or_fn_0x364c6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg0[0x20], arg2, v8[0x10]);
}

// [0x364c70..0x364ce0] // GlobalBlock struct @ 0x748650 | Refs: NSURLSession, NSURLSessionConfiguration
DYVal __global_block_invoke_0x364c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r2 = DYMsg(r1, @selector(setTimeoutIntervalForRequest:), arg2);
    r3 = DYMsg(r1, @selector(setTimeoutIntervalForResource:), arg2);
    r4 = DYMsg(r1, @selector(setWaitsForConnectivity:), 0);
    r5 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:), r1);
    g_data_0x88ee88 = r5;
    return r1;
}

// [0x364ce0..0x364d3c]
DYVal hook_or_fn_0x364ce0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x364d2c;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x364d2c: ;
    return (DYVal)DYVal();
}

// [0x364d3c..0x364de4] // Refs: DKPromptContent, UIImage
DYVal hook_or_fn_0x364d3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x364de4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTone:), 1);
    r4 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"sparkles");
    r5 = DYMsg(r2, @selector(setIcon:), r4);
    r6 = DYMsg(r2, @selector(setTitle:), arg0[0x20]);
    r7 = DYMsg(r2, @selector(setMaterialOverride:), arg0[0x28]);
    r8 = DYMsg(r1, @selector(windowScene));
    r9 = hook_or_fn_0x02e570(r2, r8, @"dyins.auth", arg3);
    return r1;
}

// [0x364de4..0x365104] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x364de4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x120, local_0x1a0, local_0x20, local_0x220, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (!r3) goto label_0x36509c;

label_0x364e6c: ;

label_0x364e74: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x364e84;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x364e84: ;
    r5 = DYMsg(v8[0], @selector(activationState));
    if (r5) goto label_0x365080;
    r6 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x365080;
    r8 = DYMsg(v8[0], @selector(windows));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (!r9) goto label_0x364f94;

label_0x364ed4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x364ee4;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x364ee4: ;
    r11 = DYMsg(v8[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x364f70;
    r12 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d10) goto label_0x364f70;
    r13 = DYMsg(v8[0], @selector(rootViewController));
    if (!r13) goto label_0x364f70;
    r14 = DYMsg(v8[0], @selector(class));
    r15 = DYCallSDK(NSStringFromClass, r14);
    r16 = DYMsg(r15, @selector(isEqualToString:), @"DIQPNoKeyWindow");
    if ((r16 & 1)) goto label_0x364f40;
    r17 = DYMsg(r15, @selector(isEqualToString:), @"DIToolboxNoKeyWindow");
    if (!r17) goto label_0x364f58;

label_0x364f40: ;
    if (!0) goto label_0x364f60;
    r18 = DYMsg(v8[0], @selector(windowLevel));
    r19 = DYMsg(0, @selector(windowLevel));
    if (d8 >= d0) goto label_0x364f60;

label_0x364f58: ;
    goto label_0x364f68;
    if ((0 + 1) < r9) goto label_0x364ed8;
    r20 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (r20) goto label_0x364ed4;
    if (0) goto label_0x3650e0;
    goto label_0x364f98;
    r21 = DYMsg(v8[0], @selector(windows));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (!r22) goto label_0x365000;

label_0x364fc0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x364fd0;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x364fd0: ;
    r24 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r24) goto label_0x364fe8;
    r25 = DYMsg(v8[0], @selector(isHidden));
    if (!r25) goto label_0x3650c8;
    if ((0 + 1) < r22) goto label_0x364fc4;
    r26 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (r26) goto label_0x364fc0;
    r27 = DYMsg(v8[0], @selector(windows));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (!r28) goto label_0x365070;

label_0x36502c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x36503c;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x36503c: ;
    r30 = DYMsg(v8[0], @selector(isHidden));
    if ((r30 & 1)) goto label_0x365058;
    r31 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 == d9) goto label_0x3650d4;
    if ((0 + 1) < r28) goto label_0x365030;
    r32 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x120, 16);
    if (r32) goto label_0x36502c;
    if ((0 + 1) < r32) goto label_0x364e74;
    r33 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (r33) goto label_0x364e6c;
    r34 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r35 = DYMsg(r34, @selector(keyWindow));
    goto label_0x3650e4;
    goto label_0x3650dc;

label_0x3650dc: ;

label_0x3650e0: ;
    if (stack_chk_guard != v8) goto label_0x365100;
    return r35;

label_0x365100: ;

label_0x364ed8: ;
label_0x364f60: ;
label_0x364f68: ;
label_0x364f70: ;
label_0x364f94: ;
label_0x364f98: ;
label_0x364fc4: ;
label_0x364fe8: ;
label_0x365000: ;
label_0x365030: ;
label_0x365058: ;
label_0x365070: ;
label_0x365080: ;
label_0x36509c: ;
label_0x3650c8: ;
label_0x3650d4: ;
label_0x3650e4: ;
    return (DYVal)DYVal();
}

// [0x365104..0x365128]
DYVal hook_or_fn_0x365104(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x30), @selector(submitDonationCode:note:), arg2, arg3);
    return *(arg0 + 0x30);
}

// [0x365128..0x36518c]
DYVal hook_or_fn_0x365128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(cardView));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    r5 = DYMsg(arg0[0x20], @selector(cardView));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x365d90..0x365e34]
DYVal hook_or_fn_0x365d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0xc;
    DYVal stack_chk_guard, v12, v8, v9;

label_0x365dc8: ;
    if (v8 == 24) goto label_0x365de8;
    v12[v8] = v9[v8];
    goto label_0x365dc8;

label_0x365de8: ;
    r1 = DYCallSDK(CC_SHA256, &local_0xc, 28);
    r2 = DYCallSDK(CC_SHA256, &local_0xc, 28, arg1);
    if (stack_chk_guard != 0x5c1000) goto label_0x365e30;
    return r2;

label_0x365e30: ;
    return (DYVal)DYVal();
}

// [0x365e34..0x365f64] // Keys: DYInsBugFeedbackHistory_v1, DYInsCustomParseHintShown_v1, DYInsCustomParseURL, DYInsFeatureSuggestionHistory_v1 | Refs: NSString
DYVal hook_or_fn_0x365e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x365ecc;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x365ecc;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"DYInsInternal_");
    if ((r4 & 1)) goto label_0x365ecc;
    r5 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsCustomParseURL");
    if ((r5 & 1)) goto label_0x365ecc;
    r6 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsFeedbackDeviceID");
    if ((r6 & 1)) goto label_0x365ecc;
    r7 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsBugFeedbackHistory_v1");
    if ((r7 & 1)) goto label_0x365ecc;
    r8 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsFeatureSuggestionHistory_v1");
    if ((r8 & 1)) goto label_0x365ecc;
    r9 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsWelcomeShown_v1");
    if ((r9 & 1)) goto label_0x365ecc;
    r10 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsCustomParseHintShown_v1");
    if (!(r10 & 1)) goto label_0x365ee0;

label_0x365ecc: ;
    return 1;

label_0x365ee0: ;
    r11 = DYMsg(arg0, @selector(lowercaseString));
    r12 = DYMsg(r11, @selector(containsString:), @"parseurl");
    if ((r12 & 1)) goto label_0x365f44;
    r13 = DYMsg(r11, @selector(containsString:), @"customurl");
    if ((r13 & 1)) goto label_0x365f44;
    r14 = DYMsg(r11, @selector(containsString:), @"token");
    if ((r14 & 1)) goto label_0x365f44;
    r15 = DYMsg(r11, @selector(containsString:), @"cookie");
    if ((r15 & 1)) goto label_0x365f44;
    r16 = DYMsg(r11, @selector(containsString:), @"secret");
    if (!(r16 & 1)) goto label_0x365f50;

label_0x365f44: ;
    goto label_0x365ed0;

label_0x365f50: ;
    r17 = DYMsg(r11, @selector(containsString:), @"authcode");
    goto label_0x365f48;

label_0x365ed0: ;
label_0x365f48: ;
    return (DYVal)DYVal();
}

// [0x365f64..0x3660e8] // Keys: DYIns, DYInsBugFeedbackHistory_v1, DYInsCustomParseHintShown_v1, DYInsFeatureSuggestionHistory_v1 | Refs: NSString
DYVal hook_or_fn_0x365f64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x365fe8;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x365fe8;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"DYInsInternal_");
    if ((r4 & 1)) goto label_0x365fe8;
    r5 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsFeedbackDeviceID");
    if ((r5 & 1)) goto label_0x365fe8;
    r6 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsBugFeedbackHistory_v1");
    if ((r6 & 1)) goto label_0x365fe8;
    r7 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsFeatureSuggestionHistory_v1");
    if ((r7 & 1)) goto label_0x365fe8;
    r8 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsWelcomeShown_v1");
    if ((r8 & 1)) goto label_0x365fe8;
    r9 = DYMsg(arg0, @selector(isEqualToString:), @"DYInsCustomParseHintShown_v1");
    if (!(r9 & 1)) goto label_0x365ffc;

label_0x365fe8: ;
    return 0;

label_0x365ffc: ;
    r10 = DYMsg(arg0, @selector(hasPrefix:), @"DYIns");
    if ((r10 & 1)) goto label_0x3660cc;
    r11 = DYMsg(arg0, @selector(hasPrefix:), @"DYK");
    if ((r11 & 1)) goto label_0x3660cc;
    r12 = DYMsg(arg0, @selector(hasPrefix:), @"DK");
    if ((r12 & 1)) goto label_0x3660cc;
    r13 = DYMsg(arg0, @selector(hasPrefix:), @"DAI");
    if ((r13 & 1)) goto label_0x3660cc;
    r14 = DYMsg(arg0, @selector(hasPrefix:), @"dai_");
    if ((r14 & 1)) goto label_0x3660cc;
    r15 = DYMsg(arg0, @selector(hasPrefix:), @"DIIns");
    if ((r15 & 1)) goto label_0x3660cc;
    r16 = DYMsg(arg0, @selector(hasPrefix:), @"DIX");
    if ((r16 & 1)) goto label_0x3660cc;
    r17 = DYMsg(arg0, @selector(hasPrefix:), @"DITg");
    if ((r17 & 1)) goto label_0x3660cc;
    r18 = DYMsg(arg0, @selector(hasPrefix:), @"DITopDrop");
    if ((r18 & 1)) goto label_0x3660cc;
    r19 = DYMsg(arg0, @selector(hasPrefix:), @"DIExtra");
    if ((r19 & 1)) goto label_0x3660cc;
    r20 = DYMsg(arg0, @selector(hasPrefix:), @"DIProfile");
    if ((r20 & 1)) goto label_0x3660cc;
    r21 = DYMsg(arg0, @selector(hasPrefix:), @"tkks.");
    if ((r21 & 1)) goto label_0x3660cc;
    r22 = DYMsg(arg0, @selector(hasPrefix:), @"TukiKingDYhelper");
    if (!(r22 & 1)) goto label_0x3660d4;

label_0x3660cc: ;
    goto label_0x365fec;

label_0x3660d4: ;
    r23 = DYMsg(arg0, @selector(hasPrefix:), @"TKPureOrbit");
    goto label_0x365fec;

label_0x365fec: ;
    return (DYVal)DYVal();
}

// [0x3660e8..0x3678dc] // Keys: DYInsChatShareCardRadius, DYInsChatShareEmojiRadius, DYInsCleanHideAuthorInfo, DYInsCleanHideBottomTabBar | Refs: NSArray, NSBundle, NSData, NSDictionary
DYVal hook_or_fn_0x3660e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2a0, local_0x2e0, local_0x320, local_0x360, local_0x3a0, local_0x3e0;
    DYVal local_0x428, local_0x4a8, local_0x528, local_0x5a8, local_0x60, local_0x628, local_0x6a8, local_0x728, local_0x790, local_0x810, local_0x890, local_0x910;
    DYVal local_0x990, local_0xa0, local_0xa10, local_0xa90, local_0xb10, local_0xe0;
    DYVal stack_chk_guard, v0, v1, v2, v29, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(r1, @selector(dictionaryRepresentation));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0xa90, 16);
    if (!r4) goto label_0x3661d0;

label_0x366174: ;

label_0x366178: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x366188;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x366188: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x3661b4;
    r8 = hook_or_fn_0x365f64(v8[0], r6);
    if (!r8) goto label_0x3661b4;
    r9 = DYMsg(r8, @selector(addObject:), v8[0]);
    if ((0 + 1) < r4) goto label_0x366178;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x360, &local_0xa90, 16);
    if (r10) goto label_0x366174;
    r11 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r12 = DYMsg(r11, @selector(bundleIdentifier));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x366228;
    r14 = DYMsg(r13, @selector(persistentDomainForName:), r12);
    goto label_0x36622c;

label_0x366228: ;
    r15 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0xa10, 16);
    if (!r15) goto label_0x3662b0;

label_0x366254: ;

label_0x366258: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x366268;
    r16 = DYCallSDK(objc_enumerationMutation, 0);

label_0x366268: ;
    r17 = DYMsg(objc_getClass("NSString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r17);
    if (!(r18 & 1)) goto label_0x366294;
    r19 = hook_or_fn_0x365f64(v8[0], r17);
    if (!r19) goto label_0x366294;
    r20 = DYMsg(r19, @selector(addObject:), v8[0]);
    if ((0 + 1) < r15) goto label_0x366258;
    r21 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x320, &local_0xa10, 16);
    if (r21) goto label_0x366254;
    r22 = DYCallSDK(CFPreferencesCopyKeyList, DYVal(kCFPreferencesCurrentApplication), DYVal(kCFPreferencesCurrentUser), DYVal(kCFPreferencesAnyHost), &local_0xa10);
    if (!r22) goto label_0x366374;
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x990, 16);
    if (!r23) goto label_0x36636c;

label_0x366310: ;

label_0x366314: ;
    if ((*DYVal(v8)) == DYVal(kCFPreferencesAnyHost)) goto label_0x366324;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x366324: ;
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r25);
    if (!(r26 & 1)) goto label_0x366350;
    r27 = hook_or_fn_0x365f64(v8[0], r25);
    if (!r27) goto label_0x366350;
    r28 = DYMsg(r27, @selector(addObject:), v8[0]);
    if ((0 + 1) < r23) goto label_0x366314;
    r29 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x990, 16);
    if (r29) goto label_0x366310;

label_0x366374: ;
    r30 = DYCallSDK(CFPreferencesCopyKeyList, DYVal(kCFPreferencesCurrentHost));
    if (!r30) goto label_0x36641c;
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x910, 16);
    if (!r31) goto label_0x366414;

label_0x3663b8: ;

label_0x3663bc: ;
    if ((*DYVal(v8)) == DYVal(kCFPreferencesCurrentHost)) goto label_0x3663cc;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x3663cc: ;
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r33);
    if (!(r34 & 1)) goto label_0x3663f8;
    r35 = hook_or_fn_0x365f64(v8[0], r33);
    if (!r35) goto label_0x3663f8;
    r36 = DYMsg(r35, @selector(addObject:), v8[0]);
    if ((0 + 1) < r31) goto label_0x3663bc;
    r37 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x2a0, &local_0x910, 16);
    if (r37) goto label_0x3663b8;
    r38 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r39 = DYMsg(DYVal(kCFPreferencesCurrentHost), @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x890, 16);
    if (!r39) goto label_0x3665d4;

label_0x366468: ;

label_0x36646c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x36647c;
    r40 = DYCallSDK(objc_enumerationMutation);

label_0x36647c: ;
    r41 = DYMsg(r3, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r41) goto label_0x3664a8;
    goto label_0x3664c8;

label_0x3664a8: ;
    r42 = DYMsg(0, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r42) goto label_0x366524;

label_0x3664c8: ;
    r43 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((r42 == r43) & 1)) goto label_0x366524;
    r44 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r42, r44);
    if (!(r45 & 1)) goto label_0x366530;
    r46 = DYCallSDK(CFGetTypeID, r42, r44);
    r47 = DYCallSDK(CFBooleanGetTypeID, r46, r44);
    goto label_0x3665a4;
    r48 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, v8[0]);
    goto label_0x3665b4;
    r49 = DYMsg(objc_getClass("NSString"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r42, r49, kCFBooleanFalse, v8[0]);
    if ((r50 & 1)) goto label_0x3665a4;
    r51 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r52 = DYCallSDK(objc_opt_isKindOfClass, r42, r51, kCFBooleanFalse, v8[0]);
    if ((r52 & 1)) goto label_0x3665a4;
    r53 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, r42, r53, kCFBooleanFalse, v8[0]);
    if ((r54 & 1)) goto label_0x3665a4;
    r55 = DYMsg(objc_getClass("NSData"), @selector(class));
    r56 = DYCallSDK(objc_opt_isKindOfClass, r42, r55, kCFBooleanFalse, v8[0]);
    if (!(r56 & 1)) goto label_0x3665a4;
    r57 = DYMsg(objc_getClass("NSData"), @selector(data));
    r58 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), r57, v8[0]);
    if ((0 + 1) < r39) goto label_0x36646c;
    r59 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x890, 16);
    if (r59) goto label_0x366468;
    r60 = DYMsg(r38, @selector(allKeys));
    r61 = DYMsg(r60, @selector(copy));
    r62 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x810, 16);
    if (!r62) goto label_0x366924;

label_0x366630: ;

label_0x366634: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x366644;
    r63 = DYCallSDK(objc_enumerationMutation, r61);

label_0x366644: ;
    r64 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsCommentGlassAlpha");
    if ((r64 & 1)) goto label_0x366680;
    r65 = DYMsg(v8[0], @selector(hasSuffix:), @"Alpha");
    if ((r65 & 1)) goto label_0x36667c;
    r66 = DYMsg(v8[0], @selector(hasSuffix:), @"Scale");
    if (!(r66 & 1)) goto label_0x366694;

label_0x36667c: ;

label_0x366680: ;
    r67 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), v2, v8[0]);
    if ((0 + 1) < r62) goto label_0x366634;
    goto label_0x366910;

label_0x366694: ;
    r68 = DYMsg(v8[0], @selector(hasPrefix:), @"DYInsElemAdj.");
    if (!r68) goto label_0x3666d0;
    r69 = DYMsg(v8[0], @selector(hasSuffix:), @".a");
    if ((r69 & 1)) goto label_0x36667c;
    r70 = DYMsg(v8[0], @selector(hasSuffix:), @".s");
    if ((r70 & 1)) goto label_0x36667c;

label_0x3666d0: ;
    r71 = DYMsg(v8[0], @selector(hasPrefix:), @"DYInsXCtrl_");
    if (!r71) goto label_0x36670c;
    r72 = DYMsg(v8[0], @selector(hasSuffix:), @"_A");
    if ((r72 & 1)) goto label_0x36667c;
    r73 = DYMsg(v8[0], @selector(hasSuffix:), @"_S");
    if ((r73 & 1)) goto label_0x36667c;

label_0x36670c: ;
    r74 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsXCtrl_iconAdjust_size");
    if ((r74 & 1)) goto label_0x366680;
    r75 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsXCtrl_actions_gap");
    if ((r75 & 1)) goto label_0x366680;
    r76 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsXCtrl_actionsGlass_gap");
    if ((r76 & 1)) goto label_0x366680;
    r77 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsGlassTabBarCapsuleHeight");
    if ((r77 & 1)) goto label_0x36667c;
    r78 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsGlassTabBarCapsuleLength");
    if ((r78 & 1)) goto label_0x36667c;
    r79 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsGlassTabBarPlusSize");
    if ((r79 & 1)) goto label_0x36667c;
    r80 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsTopBarGlassHeight");
    if ((r80 & 1)) goto label_0x36667c;
    r81 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsTopBarGlassLength");
    if ((r81 & 1)) goto label_0x36667c;
    r82 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsDYskinDockHeight");
    if ((r82 & 1)) goto label_0x36667c;
    r83 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsDYskinDockLength");
    if ((r83 & 1)) goto label_0x36667c;
    r84 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsFeedMenuColumns");
    if ((r84 & 1)) goto label_0x366814;
    r85 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsCommentMenuColumns");
    if (!(r85 & 1)) goto label_0x366820;

label_0x366814: ;
    goto label_0x366680;

label_0x366820: ;
    r86 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsTabBarIdleShrinkSize");
    if ((r86 & 1)) goto label_0x366680;
    r87 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsTabBarBlurPercent");
    if ((r87 & 1)) goto label_0x366680;
    r88 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsDYskinDockBlurPercent");
    if ((r88 & 1)) goto label_0x366680;
    r89 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsChatShareCardRadius");
    if ((r89 & 1)) goto label_0x36689c;
    r90 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsChatShareEmojiRadius");
    if (!(r90 & 1)) goto label_0x3668a8;

label_0x36689c: ;
    goto label_0x366680;

label_0x3668a8: ;
    r91 = DYMsg(v8[0], @selector(hasSuffix:), @"MistRange");
    if ((r91 & 1)) goto label_0x366680;
    r92 = DYMsg(v8[0], @selector(hasSuffix:), @"MistIntensity");
    if ((r92 & 1)) goto label_0x366680;
    r93 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsToastCenterEnabled");
    if ((r93 & 1)) goto label_0x366908;
    r94 = DYMsg(v8[0], @selector(hasPrefix:), @"DYInsToastCat_");
    if (!r94) goto label_0x366688;
    goto label_0x366680;

label_0x366910: ;
    r95 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x810, 16);
    if (r95) goto label_0x366630;
    r96 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"DYInsToastCenterEnabled");
    r97 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"DYInsCommentGlassAlpha");
    if (((r97 == 0) & 1)) goto label_0x366974;
    r98 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @(9007199261256542), @"DYInsCommentGlassAlpha");

label_0x366974: ;
    r99 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"DYInsStyleProfileStatSlot0");
    if (((r99 == 0) & 1)) goto label_0x3669b0;
    r100 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @(9007199261256542), @"DYInsStyleProfileStatSlot0");

label_0x3669b0: ;
    r101 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"DYInsStyleProfileStatSlot1");
    if (((r101 == 0) & 1)) goto label_0x3669ec;
    r102 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), 0x802200, @"DYInsStyleProfileStatSlot1");

label_0x3669ec: ;
    r103 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"DYInsStyleProfileStatSlot2");
    if (((r103 == 0) & 1)) goto label_0x366a28;
    r104 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @(9007199261256542), @"DYInsStyleProfileStatSlot2");

label_0x366a28: ;
    r105 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"DYInsStyleProfileStatSlot3");
    if (((r105 == 0) & 1)) goto label_0x366a64;
    r106 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), 0x802140, @"DYInsStyleProfileStatSlot3");

label_0x366a64: ;
    r107 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"DYInsPro_VoiceChangerRate");
    if (((r107 == 0) & 1)) goto label_0x366aa0;
    r108 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), 0x8020e0, @"DYInsPro_VoiceChangerRate");

label_0x366aa0: ;
    r109 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"DYInsDYskinBlurIntensity");
    if (((r109 == 0) & 1)) goto label_0x366adc;
    r110 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), 0x802230, @"DYInsDYskinBlurIntensity");

label_0x366adc: ;
    r111 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"DYInsTopDropMenuRowSpacing");
    if (((r111 == 0) & 1)) goto label_0x366b18;
    r112 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @(9007199261256542), @"DYInsTopDropMenuRowSpacing");

label_0x366b18: ;
    r113 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.profile.components");
    if (((r113 == 0) & 1)) goto label_0x366b54;
    r114 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), 0x802260, @"tkks.profile.components");

label_0x366b54: ;
    r115 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.profile.gridRadius.v1");
    if (((r115 == 0) & 1)) goto label_0x366b90;
    r116 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @(14.0), @"tkks.profile.gridRadius.v1");

label_0x366b90: ;
    r117 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.blurIntensity");
    if (((r117 == 0) & 1)) goto label_0x366bcc;
    r118 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @(0.22), @"tkks.blurIntensity");

label_0x366bcc: ;
    r119 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.profile.statsGlow.speed");
    if (((r119 == 0) & 1)) goto label_0x366c08;
    r120 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @(1.0), @"tkks.profile.statsGlow.speed");

label_0x366c08: ;
    r121 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.pieces.title");
    if (((r121 == 0) & 1)) goto label_0x366c44;
    r122 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @"Pieces", @"tkks.pieces.title");

label_0x366c44: ;
    r123 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.pieces.subtitleFormat");
    if (((r123 == 0) & 1)) goto label_0x366c80;
    r124 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @"moment | 拾光碎片", @"tkks.pieces.subtitleFormat");

label_0x366c80: ;
    r125 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.pieces.quoteEN");
    if (((r125 == 0) & 1)) goto label_0x366cbc;
    r126 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @"Life is a collage of small beautiful things", @"tkks.pieces.quoteEN");

label_0x366cbc: ;
    r127 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.pieces.quoteZH");
    if (((r127 == 0) & 1)) goto label_0x366cf8;
    r128 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @"生活是由小小美好拼成的画", @"tkks.pieces.quoteZH");

label_0x366cf8: ;
    r129 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.board.showDaily");
    if (((r129 == 0) & 1)) goto label_0x366d30;
    r130 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"tkks.board.showDaily");

label_0x366d30: ;
    r131 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.board.showPieces");
    if (((r131 == 0) & 1)) goto label_0x366d68;
    r132 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"tkks.board.showPieces");

label_0x366d68: ;
    r133 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.board.showBubbleWall");
    if (((r133 == 0) & 1)) goto label_0x366da0;
    r134 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"tkks.board.showBubbleWall");

label_0x366da0: ;
    r135 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.board.bubbleGravity.v1");
    if (((r135 == 0) & 1)) goto label_0x366dd8;
    r136 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"tkks.board.bubbleGravity.v1");

label_0x366dd8: ;
    r137 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.board.showCouple");
    if (((r137 == 0) & 1)) goto label_0x366e10;
    r138 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"tkks.board.showCouple");

label_0x366e10: ;
    r139 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.board.showCountdown");
    if (((r139 == 0) & 1)) goto label_0x366e48;
    r140 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"tkks.board.showCountdown");

label_0x366e48: ;
    r141 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"tkks.section.expanded.0");
    if (((r141 == 0) & 1)) goto label_0x366e80;
    r142 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"tkks.section.expanded.0");

label_0x366e80: ;
    if (!arg0) goto label_0x3672b8;
    r143 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb10, 40);
    r144 = DYMsg(r143, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x790, 16);
    if (!r144) goto label_0x3670f8;

label_0x3670b4: ;

label_0x3670b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3670c8;
    r145 = DYCallSDK(objc_enumerationMutation, r143);

label_0x3670c8: ;
    r146 = DYMsg(v0, @selector(removeObject:), v8[0]);
    r147 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, v8[0]);
    if ((0 + 1) < r144) goto label_0x3670b8;
    r148 = DYMsg(r143, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x790, 16);
    if (r148) goto label_0x3670b4;
    r149 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x728, 13);
    r150 = DYMsg(r149, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x6a8, 16);
    if (!r150) goto label_0x367204;

label_0x3671c0: ;

label_0x3671c4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3671d4;
    r151 = DYCallSDK(objc_enumerationMutation, r149);

label_0x3671d4: ;
    r152 = DYMsg(v0, @selector(removeObject:), v8[0]);
    r153 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, v8[0]);
    if ((0 + 1) < r150) goto label_0x3671c4;
    r154 = DYMsg(r149, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x6a8, 16);
    if (r154) goto label_0x3671c0;
    r155 = hook_or_fn_0x038560(r149, 26, 0, 0);
    if (!r155) goto label_0x367284;
    r156 = DYMsg(r155, @selector(removeObject:), @"DYInsPromptMaterialMode");
    r157 = DYMsg(r156, @selector(removeObject:), @"DYInsMediaSaveGlass");
    r158 = DYMsg(r157, @selector(removeObject:), @"DYInsMediaSaveGlassClear");
    r159 = DYMsg(r158, @selector(removeObject:), @"DYInsPromptInsSolid");
    r160 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), 0x802200, @"DYInsPromptMaterialMode");
    r161 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"DYInsMediaSaveGlass");
    r162 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"DYInsMediaSaveGlassClear");
    r163 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"DYInsPromptInsSolid");

label_0x367284: ;
    r164 = DYMsg(v0, @selector(removeObject:), @"DYInsEnhancedMore_Enabled_v2");
    r165 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), @{@"auto_play": @(0x0001ef), @"clean_screen": @(0x0001ef), @"copy_author": @(0x0001ef), @"copy_desc": @(0x0001ef), @"copy_link": @(0x0001ef), @"custom_parse": @(0x0001ef), @"download": @(0x0001ef), @"joker_author": @(0x0001ef), @"native_more": @(0x0001ef), @"plugin_settings": @(0x0001ef), @"save_audio": @(0x0001ef), @"save_cover": @(0x0001ef), /* +1 more */}, @"DYInsEnhancedMore_Enabled_v2");
    r166 = DYMsg(r165, @selector(addObject:), @"DYInsEnhancedMore_LiveEnabled_v1");

label_0x3672b8: ;
    r167 = DYMsg(v0, @selector(allObjects));
    g_data_0x88bf0f = 1;
    r168 = DYMsg(r12, @selector(length));
    if (!r168) goto label_0x367424;
    r169 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r170 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x628, 16);
    if (!r170) goto label_0x367394;

label_0x367314: ;

label_0x367318: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x367328;
    r171 = DYCallSDK(objc_enumerationMutation, 0);

label_0x367328: ;
    r172 = DYMsg(objc_getClass("NSString"), @selector(class));
    r173 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r172);
    if (!(r173 & 1)) goto label_0x367378;
    r174 = hook_or_fn_0x365f64(v8[0], r172);
    if ((r174 & 1)) goto label_0x367374;
    r175 = DYMsg(0, @selector(objectForKeyedSubscript:), v8[0]);
    r176 = DYMsg(r169, @selector(setObject:forKeyedSubscript:), r175, v8[0]);
    if ((0 + 1) < r170) goto label_0x367318;
    r177 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x628, 16);
    if (r177) goto label_0x367314;
    r178 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x5a8, 16);
    if (!r178) goto label_0x36740c;

label_0x3673b8: ;

label_0x3673bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3673cc;
    r179 = DYCallSDK(objc_enumerationMutation, r38);

label_0x3673cc: ;
    r180 = DYMsg(r38, @selector(objectForKeyedSubscript:), v8[0]);
    r181 = DYMsg(r169, @selector(setObject:forKeyedSubscript:), r180, v8[0]);
    if ((0 + 1) < r178) goto label_0x3673bc;
    r182 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x5a8, 16);
    if (r182) goto label_0x3673b8;
    r183 = DYMsg(r38, @selector(setPersistentDomain:forName:), r169, r12);
    r184 = DYCallSDK(CFPreferencesSetMultiple, r38, 0, r169, r12);
    r185 = DYCallSDK(CFPreferencesSetMultiple, r38, 0, r169, r12);
    r186 = DYMsg(r167, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x528, 16);
    if (!r186) goto label_0x3674a0;

label_0x367464: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x367474;
    r187 = DYCallSDK(objc_enumerationMutation, r167);

label_0x367474: ;
    r188 = DYMsg(v0, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r186) goto label_0x367468;
    r189 = DYMsg(r167, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x528, 16);
    if (r189) goto label_0x367464;
    r190 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x4a8, 16);
    if (!r190) goto label_0x36751c;

label_0x3674c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3674d4;
    r191 = DYCallSDK(objc_enumerationMutation, r38);

label_0x3674d4: ;
    r192 = DYMsg(r38, @selector(objectForKeyedSubscript:), v8[0]);
    r193 = DYMsg(r192, @selector(setObject:forKey:), r192, v8[0]);
    if ((0 + 1) < r190) goto label_0x3674c8;
    r194 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x4a8, 16);
    if (r194) goto label_0x3674c4;
    r195 = DYCallSDK(CFPreferencesSynchronize, r38, DYVal(kCFPreferencesAnyHost), &local_0x4a8);
    r196 = DYCallSDK(CFPreferencesSynchronize, r195, DYVal(kCFPreferencesCurrentHost), &local_0x4a8);
    r197 = DYCallSDK(CFPreferencesAppSynchronize, r196, DYVal(kCFPreferencesCurrentHost), &local_0x4a8);
    r198 = DYMsg(r197, @selector(synchronize));
    r199 = hook_or_fn_0x4584fc(r38, DYVal(kCFPreferencesCurrentHost), &local_0x4a8);
    r200 = DYCallSDK(objc_sync_enter, r199, DYVal(kCFPreferencesCurrentHost), &local_0x4a8);
    r201 = hook_or_fn_0x4584fc(r200, DYVal(kCFPreferencesCurrentHost), &local_0x4a8);
    r202 = DYMsg(r201, @selector(allKeys));
    r203 = DYMsg(r202, @selector(copy));
    r204 = DYMsg(r203, @selector(countByEnumeratingWithState:objects:count:), &local_0x3e0, &local_0xb10, 16);
    if (!r204) goto label_0x3675fc;

label_0x3675b0: ;

label_0x3675b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3675c4;
    r205 = DYCallSDK(objc_enumerationMutation, r203);

label_0x3675c4: ;
    r206 = DYMsg(v8[0], @selector(hasPrefix:), @"DYInsInternal_");
    if ((r206 & 1)) goto label_0x3675e0;
    r207 = DYMsg(r201, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r204) goto label_0x3675b4;
    r208 = DYMsg(r203, @selector(countByEnumeratingWithState:objects:count:), &local_0x3e0, &local_0xb10, 16);
    if (r208) goto label_0x3675b0;
    r209 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r210 = DYCallSDK(objc_opt_isKindOfClass, r38, r209, &local_0x3e0, &local_0xb10);
    if (!(r210 & 1)) goto label_0x3676dc;
    r211 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x3a0, (v29 - 0xe0), 16);
    if (!r211) goto label_0x3676d8;

label_0x367640: ;

label_0x367644: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x367654;
    r212 = DYCallSDK(objc_enumerationMutation, r38);

label_0x367654: ;
    r213 = hook_or_fn_0x45baec(v8[0]);
    if (!r213) goto label_0x3676bc;
    r214 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsHomeSeenHistoryIDs");
    if ((r214 & 1)) goto label_0x3676bc;
    r215 = DYMsg(r38, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r215) goto label_0x3676b8;
    r216 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((r215 == r216) & 1)) goto label_0x3676b8;
    r217 = DYMsg(r201, @selector(setObject:forKeyedSubscript:), r215, v8[0]);
    if ((0 + 1) < r211) goto label_0x367644;
    r218 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x3a0, (v29 - 0xe0), 16);
    if (r218) goto label_0x367640;
    r219 = DYMsg(r201, @selector(count));
    if (!r219) goto label_0x367700;
    r220 = hook_or_fn_0x45b848(r219, &local_0x3a0, (v29 - 0xe0));
    r221 = DYMsg(r201, @selector(writeToFile:atomically:), r220, 1);
    goto label_0x367734;

label_0x367700: ;
    r222 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r223 = hook_or_fn_0x45b848(r222);
    r224 = DYMsg(r222, @selector(removeItemAtPath:error:), r223, 0);
    r225 = DYCallSDK(objc_sync_exit, r199, r223, 0);
    g_data_0x88bf0f = 0;
    if (!arg0) goto label_0x367878;
    r226 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r227 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1, 0);
    r228 = DYMsg(r227, @selector(firstObject));
    r229 = DYMsg(r228, @selector(length));
    if (!r229) goto label_0x36781c;
    r230 = DYMsg(@[@"DYins_XIcons", @"DYinsEnhancedMoreIcon.dat", @"DYinsEnhancedMorePet.webp", @"DYinsStoryRingAvatars"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x428, 16);
    if (!r230) goto label_0x36781c;

label_0x3677cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3677dc;
    r231 = DYCallSDK(objc_enumerationMutation, @[@"DYins_XIcons", @"DYinsEnhancedMoreIcon.dat", @"DYinsEnhancedMorePet.webp", @"DYinsStoryRingAvatars"]);

label_0x3677dc: ;
    r232 = DYMsg(r228, @selector(stringByAppendingPathComponent:), v8[0]);
    r233 = DYMsg(r226, @selector(removeItemAtPath:error:), r232, 0);
    if ((0 + 1) < r230) goto label_0x3677d0;
    r234 = DYMsg(@[@"DYins_XIcons", @"DYinsEnhancedMoreIcon.dat", @"DYinsEnhancedMorePet.webp", @"DYinsStoryRingAvatars"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x428, 16);
    if (r234) goto label_0x3677cc;
    r235 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 13, 1, 1, &local_0x428);
    r236 = DYMsg(r235, @selector(firstObject));
    r237 = DYMsg(r236, @selector(length));
    if (!r237) goto label_0x36786c;
    r238 = DYMsg(r236, @selector(stringByAppendingPathComponent:), @"dai_im_msg_vault_v103.plist");
    r239 = DYMsg(r226, @selector(removeItemAtPath:error:), r238, 0);
    if (stack_chk_guard != v8) goto label_0x3678a8;
    return r3;

label_0x3678a8: ;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    r240 = DYCallSDK(objc_sync_exit, r199);
    goto label_0x3678d8;
    r241 = __Unwind_Resume(r240);

label_0x3661b4: ;
label_0x3661d0: ;
label_0x36622c: ;
label_0x366294: ;
label_0x3662b0: ;
label_0x366350: ;
label_0x36636c: ;
label_0x3663f8: ;
label_0x366414: ;
label_0x36641c: ;
label_0x366524: ;
label_0x366530: ;
label_0x3665a4: ;
label_0x3665b4: ;
label_0x3665d4: ;
label_0x366688: ;
label_0x366908: ;
label_0x366924: ;
label_0x3670f8: ;
label_0x367204: ;
label_0x367374: ;
label_0x367378: ;
label_0x367394: ;
label_0x36740c: ;
label_0x367424: ;
label_0x367468: ;
label_0x3674a0: ;
label_0x3674c8: ;
label_0x36751c: ;
label_0x3675e0: ;
label_0x3675fc: ;
label_0x3676b8: ;
label_0x3676bc: ;
label_0x3676d8: ;
label_0x3676dc: ;
label_0x367734: ;
label_0x3677d0: ;
label_0x36781c: ;
label_0x36786c: ;
label_0x367878: ;
label_0x3678c8: ;
label_0x3678d8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIBackupDocumentPickerDelegate

@implementation DIBackupDocumentPickerDelegate

// [0x36518c..0x365d80] // Keys: DYInsDockCustomIconsEnabled, DYInsHomeSeenHistoryIDs
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133;
    DYVal local_0x100, local_0x140, local_0x1c0, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v29, v8, v9, w8;
    r1 = DYMsg(didPickDocumentsAtURLs, @selector(firstObject));
    g_data_0x88ee80 = 0;
    if (!r1) goto label_0x365d38;
    r2 = DYMsg(r1, @selector(startAccessingSecurityScopedResource));
    r3 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:), r1);
    if (!r2) goto label_0x365218;
    r4 = DYMsg(r1, @selector(stopAccessingSecurityScopedResource));
    r5 = DYMsg(r3, @selector(length));
    if (!r5) goto label_0x36533c;
    r6 = DYMsg(r3, @selector(bytes));
    r7 = DYMsg(r3, @selector(length));
    if (r7 < 3) goto label_0x365294;
    if ((*DYVal(r6)) != 0xef) goto label_0x365294;
    if (r6[0x1] != 0xbb) goto label_0x365294;
    if (r6[0x2] != 0xbf) goto label_0x365294;
    r8 = DYMsg(r3, @selector(length));
    r9 = DYMsg(r3, @selector(subdataWithRange:), 3);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x36534c;
    r11 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r9, 4);
    r12 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r13 = DYMsg(r11, @selector(stringByTrimmingCharactersInSet:), r12);
    r14 = DYMsg(r13, @selector(hasPrefix:), @"DYINS_CFG_V2:");
    if (!r14) goto label_0x36535c;
    r15 = DYMsg(@"DYINS_CFG_V2:", @selector(length));
    r16 = DYMsg(r13, @selector(substringFromIndex:), r15);
    r17 = DYMsg(DYMsg(objc_getClass("NSData"), @selector(alloc)), @selector(initWithBase64EncodedString:options:), r16, 1);
    r18 = DYMsg(r17, @selector(length));
    if (r18 >= 50) goto label_0x365368;
    goto label_0x3654a8;

label_0x36533c: ;
    goto label_0x365cdc;

label_0x36534c: ;
    goto label_0x3654b8;

label_0x36535c: ;
    goto label_0x3654b0;
    r19 = DYMsg(@"配置内容为空", @selector(bytes));
    if ((*DYVal(r19)) != 2) goto label_0x3653e8;
    r20 = hook_or_fn_0x365d90((v29 - 0xe0), &local_0x1c0);
    r21 = DYMsg(@"配置内容为空", @selector(length));
    r22 = DYCallSDK(CCHmac, 2, &local_0x1c0, 32, r19);

label_0x3653c8: ;
    if (v9 == 32) goto label_0x3653f8;
    goto label_0x3653c8;

label_0x3653e8: ;
    goto label_0x3654a8;

label_0x3653f8: ;
    if (!w8) goto label_0x36540c;
    goto label_0x3654a8;

label_0x36540c: ;
    r23 = DYMsg(objc_getClass("NSMutableData"), @selector(dataWithLength:), (r21 - 0x21));
    r24 = DYMsg(r23, @selector(mutableBytes));
    r25 = DYMsg(r23, @selector(length));
    r26 = DYCallSDK(CCCrypt, 1, 0, 1, (v29 - 0xe0));
    if (r26) goto label_0x3654a4;
    if (!0) goto label_0x3654a4;
    r27 = DYMsg(r23, @selector(setLength:), 0);
    if (!(0 & 1)) goto label_0x365560;
    r28 = DYMsg(r23, @selector(length));
    if (!r28) goto label_0x3655bc;
    r29 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r23, 0, 0);
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r29, r30, r23, 0);
    if (!(r31 & 1)) goto label_0x3655d8;
    r32 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"assets");
    r33 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, @"assets", 0);
    if (!(r34 & 1)) goto label_0x3655e8;
    r35 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"assets");
    goto label_0x3655ec;

label_0x365560: ;
    r36 = DYMsg(r34[0xc50], @selector(JSONObjectWithData:options:error:), r9, 0, 0);
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37, r9, 0);
    if ((r38 & 1)) goto label_0x3655b4;
    r39 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r36, r39, r9, 0);
    goto label_0x3655d0;

label_0x3655bc: ;

label_0x3655d0: ;
    goto label_0x365cd4;

label_0x3655d8: ;
    goto label_0x365ccc;

label_0x3655e8: ;

label_0x3655ec: ;
    r41 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"settings");
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r41, r42, @"settings");
    if (!(r43 & 1)) goto label_0x365644;
    r44 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"settings");
    r45 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45, @"settings");
    if (!(r46 & 1)) goto label_0x36598c;
    r47 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r48 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1c0, 16);
    if (!r48) goto label_0x365738;

label_0x365690: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3656a0;
    r49 = DYCallSDK(objc_enumerationMutation, r44);

label_0x3656a0: ;
    r50 = DYMsg(objc_getClass("NSString"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r50);
    if (!(r51 & 1)) goto label_0x365720;
    r52 = hook_or_fn_0x365e34(v8[0], r50);
    if ((r52 & 1)) goto label_0x36571c;
    r53 = hook_or_fn_0x365f64(v8[0], r50);
    if (!r53) goto label_0x36571c;
    r54 = DYMsg(r44, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r54) goto label_0x365718;
    r55 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((r54 == r55) & 1)) goto label_0x365718;
    r56 = DYMsg(r47, @selector(setObject:forKeyedSubscript:), r54, v8[0]);
    if ((0 + 1) < r48) goto label_0x365694;
    r57 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1c0, 16);
    if (r57) goto label_0x365690;
    r58 = DYMsg(r47, @selector(count));
    if (!r58) goto label_0x365994;
    r59 = hook_or_fn_0x3660e8(0, r50, &local_0xc0, &local_0x1c0);
    r60 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    g_data_0x88bf0f = 1;
    r61 = DYCallSDK(CFPreferencesSetMultiple, r47, 0, DYVal(kCFPreferencesCurrentApplication), DYVal(kCFPreferencesCurrentUser));
    r62 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x140, 16);
    if (!r62) goto label_0x365814;

label_0x3657c4: ;
    if ((*DYVal(v8)) == DYVal(kCFPreferencesAnyHost)) goto label_0x3657d4;
    r63 = DYCallSDK(objc_enumerationMutation, r47);

label_0x3657d4: ;
    r64 = DYMsg(r47, @selector(objectForKeyedSubscript:), v8[0]);
    r65 = DYMsg(r60, @selector(setObject:forKey:), r64, v8[0]);
    if ((0 + 1) < r62) goto label_0x3657c8;
    r66 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x140, 16);
    if (r66) goto label_0x3657c4;
    r67 = DYCallSDK(CFPreferencesSynchronize, DYVal(kCFPreferencesCurrentApplication), DYVal(kCFPreferencesCurrentUser), DYVal(kCFPreferencesAnyHost), &local_0x140);
    r68 = DYMsg(r60, @selector(synchronize));
    r69 = hook_or_fn_0x4584fc(r47, DYVal(kCFPreferencesCurrentUser), DYVal(kCFPreferencesAnyHost), &local_0x140);
    r70 = DYCallSDK(objc_sync_enter, r69, DYVal(kCFPreferencesCurrentUser), DYVal(kCFPreferencesAnyHost), &local_0x140);
    r71 = hook_or_fn_0x4584fc(r70, DYVal(kCFPreferencesCurrentUser), DYVal(kCFPreferencesAnyHost), &local_0x140);
    r72 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r73 = DYCallSDK(objc_opt_isKindOfClass, r47, r72, DYVal(kCFPreferencesAnyHost), &local_0x140);
    if (!(r73 & 1)) goto label_0x365928;
    r74 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xe0), 16);
    if (!r74) goto label_0x365924;

label_0x365894: ;

label_0x365898: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3658a8;
    r75 = DYCallSDK(objc_enumerationMutation, r47);

label_0x3658a8: ;
    r76 = hook_or_fn_0x45baec(v8[0]);
    if (!r76) goto label_0x36590c;
    r77 = DYMsg(v8[0], @selector(isEqualToString:), @"DYInsHomeSeenHistoryIDs");
    if ((r77 & 1)) goto label_0x36590c;
    r78 = DYMsg(r47, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r78) goto label_0x365908;
    r79 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((r78 == r79) & 1)) goto label_0x365908;
    r80 = DYMsg(r71, @selector(setObject:forKeyedSubscript:), r78, v8[0]);
    if ((0 + 1) < r74) goto label_0x365898;
    r81 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xe0), 16);
    if (r81) goto label_0x365894;
    r82 = DYMsg(r71, @selector(count));
    if (!r82) goto label_0x365950;
    r83 = hook_or_fn_0x45b848(r82, &local_0x100, (v29 - 0xe0));
    r84 = DYMsg(r71, @selector(writeToFile:atomically:), r83, 1);
    r85 = DYCallSDK(objc_sync_exit, r69, r83, 1);
    g_data_0x88bf0f = 0;
    r86 = hook_or_fn_0x45686c(r47, r83, 1);
    r87 = hook_or_fn_0x487404(r86, r83, 1);
    r88 = hook_or_fn_0x4684d8(r87, r83, 1);
    r89 = hook_or_fn_0x4b5278(r88, r83, 1);
    r90 = DYMsg(r47, @selector(count));
    goto label_0x365998;

label_0x36598c: ;
    goto label_0x36599c;

label_0x365994: ;
    r91 = DYMsg(0, @selector(count));
    if (!r91) goto label_0x365c54;
    r92 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, 0, r92);
    if (!(r93 & 1)) goto label_0x365c4c;
    r94 = DYMsg(0, @selector(count));
    if (!r94) goto label_0x365c4c;
    r95 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 9, 1, 1);
    r96 = DYMsg(r95, @selector(firstObject));
    r97 = DYMsg(r96, @selector(length));
    if (!r97) goto label_0x365c5c;
    r98 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r99 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, (v29 - 0xe0), 16);
    if (!r99) goto label_0x365c64;

label_0x365a3c: ;

label_0x365a40: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x365a50;
    r100 = DYCallSDK(objc_enumerationMutation, 0);

label_0x365a50: ;
    r101 = DYMsg(objc_getClass("NSString"), @selector(class));
    r102 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r101);
    if (!(r102 & 1)) goto label_0x365b60;
    r103 = hook_or_fn_0x3678dc(v8[0], r101);
    if (!r103) goto label_0x365b5c;
    r104 = DYMsg(0, @selector(objectForKeyedSubscript:), v8[0]);
    r105 = DYMsg(objc_getClass("NSString"), @selector(class));
    r106 = DYCallSDK(objc_opt_isKindOfClass, r104, r105, v8[0]);
    if (!(r106 & 1)) goto label_0x365b58;
    r107 = DYMsg(r104, @selector(length));
    if (!r107) goto label_0x365b58;
    r108 = DYMsg(DYMsg(objc_getClass("NSData"), @selector(alloc)), @selector(initWithBase64EncodedString:options:), r104, 1);
    r109 = DYMsg(r108, @selector(length));
    if (!r109) goto label_0x365b54;
    r110 = DYMsg(r96, @selector(stringByAppendingPathComponent:), v8[0]);
    r111 = DYMsg(r110, @selector(stringByDeletingLastPathComponent));
    r112 = DYMsg(r111, @selector(length));
    if (!r112) goto label_0x365afc;
    r113 = DYMsg(r98, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r111, 1, 0, 0);
    r114 = DYMsg(r108, @selector(writeToFile:atomically:), r110, 1);
    if (!r114) goto label_0x365b4c;
    r115 = DYMsg(v8[0], @selector(hasPrefix:), @"TukiKingskinAssets/NaiwaCards/");
    r116 = DYMsg(v8[0], @selector(hasPrefix:), @"DYins_XIcons/dock_");
    if ((0 + 1) < r99) goto label_0x365a40;
    r117 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, (v29 - 0xe0), 16);
    if (r117) goto label_0x365a3c;
    if (!(0 & 1)) goto label_0x365bec;
    r118 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r119 = DYMsg(r118, @selector(objectForKey:), @"DYInsDockCustomIconsEnabled");
    if (!(r119 == 0)) goto label_0x365bec;
    r120 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r121 = DYMsg(r120, @selector(setBool:forKey:), 1, @"DYInsDockCustomIconsEnabled");

label_0x365bec: ;
    if (!(0 & 1)) goto label_0x365c70;
    if (!DYCallSDK(NSClassFromString, @"TKKSCardRepository")) goto label_0x365c70;
    r122 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"TKKSCardRepository"), @selector(shared));
    if (!(r122 & 1)) goto label_0x365c70;
    r123 = DYMsg(DYCallSDK(NSClassFromString, @"TKKSCardRepository"), @selector(shared));
    r124 = DYCallSDK(NSSelectorFromString, @"reloadCatalogFromDisk", @selector(shared));
    if (!r123) goto label_0x365c6c;
    r125 = DYCallSDK(objc_opt_respondsToSelector, r123, r124);
    if (!(r125 & 1)) goto label_0x365c6c;
    r126 = DYMsg(r123, r124, v2);
    goto label_0x365c6c;

label_0x365c4c: ;
    goto label_0x365c78;

label_0x365c54: ;
    goto label_0x365c80;

label_0x365c5c: ;
    goto label_0x365c74;

label_0x365c64: ;

label_0x365c80: ;
    if (0 < 0) goto label_0x365cb8;
    if (v9 < 1) goto label_0x365ca8;
    r127 = hook_or_fn_0x487404();
    r128 = hook_or_fn_0x4684d8(r127);

label_0x365ca8: ;
    goto label_0x365cc4;

label_0x365cb8: ;
    if (0 < 1) goto label_0x365d18;
    r129 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已导入 %ld 项设置与资源，即将自动重启");
    r130 = hook_or_fn_0x367990(r129, @"已导入 %ld 项设置与资源，即将自动重启");
    goto label_0x365d2c;

label_0x365d18: ;
    r131 = hook_or_fn_0x364ce0(((@"文件中未找到可恢复的 DYins 配置项" == 0) ? DYVal(@"读取备份文件失败" ) : DYVal(@"文件中未找到可恢复的 DYins 配置项")));
    if (stack_chk_guard != @"读取备份文件失败") goto label_0x365d58;
    return;

label_0x365d58: ;
    goto label_0x365d6c;
    goto label_0x365d6c;
    goto label_0x365d6c;
    goto label_0x365d6c;
    r132 = DYCallSDK(objc_sync_exit, r96);
    goto label_0x365d7c;
    r133 = __Unwind_Resume(r132);

label_0x365218: ;
label_0x365294: ;
label_0x365368: ;
label_0x3654a4: ;
label_0x3654a8: ;
label_0x3654b0: ;
label_0x3654b8: ;
label_0x3655b4: ;
label_0x365644: ;
label_0x365694: ;
label_0x365718: ;
label_0x36571c: ;
label_0x365720: ;
label_0x365738: ;
label_0x3657c8: ;
label_0x365814: ;
label_0x365908: ;
label_0x36590c: ;
label_0x365924: ;
label_0x365928: ;
label_0x365950: ;
label_0x365998: ;
label_0x36599c: ;
label_0x365afc: ;
label_0x365b4c: ;
label_0x365b54: ;
label_0x365b58: ;
label_0x365b5c: ;
label_0x365b60: ;
label_0x365c6c: ;
label_0x365c70: ;
label_0x365c74: ;
label_0x365c78: ;
label_0x365cc4: ;
label_0x365ccc: ;
label_0x365cd4: ;
label_0x365cdc: ;
label_0x365d2c: ;
label_0x365d38: ;
label_0x365d6c: ;
label_0x365d7c: ;
    return;
}

// [0x365d80..0x365d90]
- (void)documentPickerWasCancelled:(id)documentPickerWasCancelled {
    g_data_0x88ee80 = 0;
    return;
}

@end
