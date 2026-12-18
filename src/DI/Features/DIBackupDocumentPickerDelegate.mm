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
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x364af8;
    r3 = [(id)arg2 statusCode];
    goto label_0x364afc;

label_0x364af8: ;

label_0x364afc: ;
    if (arg3) goto label_0x364b38;
    if ((0 - 0xc8) hi 0x63) goto label_0x364b38;
    r4 = [(id)arg1 length];
    if (!r4) goto label_0x364b34;
    r5 = [NSJSONSerialization JSONObjectWithData:arg1 options:0 error:0];
    goto label_0x364b38;

label_0x364b34: ;
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r6);
    if (!(((0 - 0xc8) != 0x63) ? 0 : 0)) goto label_0x364ba0;
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    goto label_0x364c14;

label_0x364ba0: ;
    if (arg0[0x30][0x38] < 1) goto label_0x364c34;
    r9 = DY_SDK_CALL(dispatch_time, 0, 0x17d78400);
    r10 = DY_SDK_CALL(dispatch_after, r9, dispatch_main_q, &local_0x40);
    return arg1;

label_0x364c34: ;
    if (arg3) goto label_0x364b54;
    r11 = [NSError errorWithDomain:@"DYinsMetadata" code:r9 userInfo:0];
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
    r1 = [NSURLSessionConfiguration ephemeralSessionConfiguration];
    r2 = [(id)r1 setTimeoutIntervalForRequest:arg2];
    r3 = [(id)r1 setTimeoutIntervalForResource:arg2];
    r4 = [(id)r1 setWaitsForConnectivity:0];
    r5 = [NSURLSession sessionWithConfiguration:r1];
    g_data_0x88ee88 = r5;
    return r1;
}

// [0x364ce0..0x364d3c]
DYVal hook_or_fn_0x364ce0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x364d2c;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x364d2c: ;
    return (DYVal)DYVal();
}

// [0x364d3c..0x364de4] // Refs: DKPromptContent, UIImage
DYVal hook_or_fn_0x364d3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x364de4(arg0, arg1, arg2, arg3);
    r2 = [DKPromptContent new];
    r3 = [(id)r2 setTone:1];
    r4 = [UIImage systemImageNamed:@"sparkles"];
    r5 = [(id)r2 setIcon:r4];
    r6 = [(id)r2 setTitle:arg0[0x20]];
    r7 = [(id)r2 setMaterialOverride:arg0[0x28]];
    r8 = [(id)r1 windowScene];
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
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (!r3) goto label_0x36509c;

label_0x364e6c: ;

label_0x364e74: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x364e84;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x364e84: ;
    r5 = [v8[0] activationState];
    if (r5) goto label_0x365080;
    r6 = [UIWindowScene class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x365080;
    r8 = [v8[0] windows];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0xa0 objects:&local_0x220 count:16];
    if (!r9) goto label_0x364f94;

label_0x364ed4: ;
    if ((*v8) == (*v8)) goto label_0x364ee4;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x364ee4: ;
    r11 = [v8[0] isHidden];
    if ((r11 & 1)) goto label_0x364f70;
    r12 = [v8[0] alpha];
    if (d0 > d10) goto label_0x364f70;
    r13 = [v8[0] rootViewController];
    if (!r13) goto label_0x364f70;
    r14 = [v8[0] class];
    r15 = DY_SDK_CALL(NSStringFromClass, r14);
    r16 = [(id)r15 isEqualToString:@"DIQPNoKeyWindow"];
    if ((r16 & 1)) goto label_0x364f40;
    r17 = [(id)r15 isEqualToString:@"DIToolboxNoKeyWindow"];
    if (!r17) goto label_0x364f58;

label_0x364f40: ;
    if (!0) goto label_0x364f60;
    r18 = [v8[0] windowLevel];
    r19 = [0 windowLevel];
    if (d8 >= d0) goto label_0x364f60;

label_0x364f58: ;
    goto label_0x364f68;
    if ((0 + 1) < r9) goto label_0x364ed8;
    r20 = [(id)r8 countByEnumeratingWithState:&local_0xa0 objects:&local_0x220 count:16];
    if (r20) goto label_0x364ed4;
    if (0) goto label_0x3650e0;
    goto label_0x364f98;
    r21 = [v8[0] windows];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a0 count:16];
    if (!r22) goto label_0x365000;

label_0x364fc0: ;
    if ((*v8) == (*v8)) goto label_0x364fd0;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x364fd0: ;
    r24 = [v8[0] isKeyWindow];
    if (!r24) goto label_0x364fe8;
    r25 = [v8[0] isHidden];
    if (!r25) goto label_0x3650c8;
    if ((0 + 1) < r22) goto label_0x364fc4;
    r26 = [(id)r21 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a0 count:16];
    if (r26) goto label_0x364fc0;
    r27 = [v8[0] windows];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0x20 objects:&local_0x120 count:16];
    if (!r28) goto label_0x365070;

label_0x36502c: ;
    if ((*v8) == (*v8)) goto label_0x36503c;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x36503c: ;
    r30 = [v8[0] isHidden];
    if ((r30 & 1)) goto label_0x365058;
    r31 = [v8[0] windowLevel];
    if (d0 == d9) goto label_0x3650d4;
    if ((0 + 1) < r28) goto label_0x365030;
    r32 = [(id)r27 countByEnumeratingWithState:&local_0x20 objects:&local_0x120 count:16];
    if (r32) goto label_0x36502c;
    if ((0 + 1) < r32) goto label_0x364e74;
    r33 = [(id)r27 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0x100) count:16];
    if (r33) goto label_0x364e6c;
    r34 = UIApplication.sharedApplication;
    r35 = [(id)r34 keyWindow];
    goto label_0x3650e4;
    goto label_0x3650dc;

label_0x3650dc: ;

label_0x3650e0: ;
    if ((*stack_chk_guard) != v8) goto label_0x365100;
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
    r1 = [(id)*(arg0 + 0x30) submitDonationCode:arg2 note:arg3];
    return *(arg0 + 0x30);
}

// [0x365128..0x36518c]
DYVal hook_or_fn_0x365128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] cardView];
    r4 = [(id)r3 setAlpha:1];
    r5 = [arg0[0x20] cardView];
    r6 = [(id)r5 setTransform:&local_0x0];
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
    r1 = DY_SDK_CALL(CC_SHA256, &local_0xc, 28);
    r2 = DY_SDK_CALL(CC_SHA256, &local_0xc, 28, arg1);
    if ((*stack_chk_guard) != 0x5c1000) goto label_0x365e30;
    return r2;

label_0x365e30: ;
    return (DYVal)DYVal();
}

// [0x365e34..0x365f64] // Keys: DYInsBugFeedbackHistory_v1, DYInsCustomParseHintShown_v1, DYInsCustomParseURL, DYInsFeatureSuggestionHistory_v1 | Refs: NSString
DYVal hook_or_fn_0x365e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x365ecc;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x365ecc;
    r4 = [(id)arg0 hasPrefix:@"DYInsInternal_"];
    if ((r4 & 1)) goto label_0x365ecc;
    r5 = [(id)arg0 isEqualToString:@"DYInsCustomParseURL"];
    if ((r5 & 1)) goto label_0x365ecc;
    r6 = [(id)arg0 isEqualToString:@"DYInsFeedbackDeviceID"];
    if ((r6 & 1)) goto label_0x365ecc;
    r7 = [(id)arg0 isEqualToString:@"DYInsBugFeedbackHistory_v1"];
    if ((r7 & 1)) goto label_0x365ecc;
    r8 = [(id)arg0 isEqualToString:@"DYInsFeatureSuggestionHistory_v1"];
    if ((r8 & 1)) goto label_0x365ecc;
    r9 = [(id)arg0 isEqualToString:@"DYInsWelcomeShown_v1"];
    if ((r9 & 1)) goto label_0x365ecc;
    r10 = [(id)arg0 isEqualToString:@"DYInsCustomParseHintShown_v1"];
    if (!(r10 & 1)) goto label_0x365ee0;

label_0x365ecc: ;
    return 1;

label_0x365ee0: ;
    r11 = [(id)arg0 lowercaseString];
    r12 = [(id)r11 containsString:@"parseurl"];
    if ((r12 & 1)) goto label_0x365f44;
    r13 = [(id)r11 containsString:@"customurl"];
    if ((r13 & 1)) goto label_0x365f44;
    r14 = [(id)r11 containsString:@"token"];
    if ((r14 & 1)) goto label_0x365f44;
    r15 = [(id)r11 containsString:@"cookie"];
    if ((r15 & 1)) goto label_0x365f44;
    r16 = [(id)r11 containsString:@"secret"];
    if (!(r16 & 1)) goto label_0x365f50;

label_0x365f44: ;
    goto label_0x365ed0;

label_0x365f50: ;
    r17 = [(id)r11 containsString:@"authcode"];
    goto label_0x365f48;

label_0x365ed0: ;
label_0x365f48: ;
    return (DYVal)DYVal();
}

// [0x365f64..0x3660e8] // Keys: DYIns, DYInsBugFeedbackHistory_v1, DYInsCustomParseHintShown_v1, DYInsFeatureSuggestionHistory_v1 | Refs: NSString
DYVal hook_or_fn_0x365f64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x365fe8;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x365fe8;
    r4 = [(id)arg0 hasPrefix:@"DYInsInternal_"];
    if ((r4 & 1)) goto label_0x365fe8;
    r5 = [(id)arg0 isEqualToString:@"DYInsFeedbackDeviceID"];
    if ((r5 & 1)) goto label_0x365fe8;
    r6 = [(id)arg0 isEqualToString:@"DYInsBugFeedbackHistory_v1"];
    if ((r6 & 1)) goto label_0x365fe8;
    r7 = [(id)arg0 isEqualToString:@"DYInsFeatureSuggestionHistory_v1"];
    if ((r7 & 1)) goto label_0x365fe8;
    r8 = [(id)arg0 isEqualToString:@"DYInsWelcomeShown_v1"];
    if ((r8 & 1)) goto label_0x365fe8;
    r9 = [(id)arg0 isEqualToString:@"DYInsCustomParseHintShown_v1"];
    if (!(r9 & 1)) goto label_0x365ffc;

label_0x365fe8: ;
    return 0;

label_0x365ffc: ;
    r10 = [(id)arg0 hasPrefix:@"DYIns"];
    if ((r10 & 1)) goto label_0x3660cc;
    r11 = [(id)arg0 hasPrefix:@"DYK"];
    if ((r11 & 1)) goto label_0x3660cc;
    r12 = [(id)arg0 hasPrefix:@"DK"];
    if ((r12 & 1)) goto label_0x3660cc;
    r13 = [(id)arg0 hasPrefix:@"DAI"];
    if ((r13 & 1)) goto label_0x3660cc;
    r14 = [(id)arg0 hasPrefix:@"dai_"];
    if ((r14 & 1)) goto label_0x3660cc;
    r15 = [(id)arg0 hasPrefix:@"DIIns"];
    if ((r15 & 1)) goto label_0x3660cc;
    r16 = [(id)arg0 hasPrefix:@"DIX"];
    if ((r16 & 1)) goto label_0x3660cc;
    r17 = [(id)arg0 hasPrefix:@"DITg"];
    if ((r17 & 1)) goto label_0x3660cc;
    r18 = [(id)arg0 hasPrefix:@"DITopDrop"];
    if ((r18 & 1)) goto label_0x3660cc;
    r19 = [(id)arg0 hasPrefix:@"DIExtra"];
    if ((r19 & 1)) goto label_0x3660cc;
    r20 = [(id)arg0 hasPrefix:@"DIProfile"];
    if ((r20 & 1)) goto label_0x3660cc;
    r21 = [(id)arg0 hasPrefix:@"tkks."];
    if ((r21 & 1)) goto label_0x3660cc;
    r22 = [(id)arg0 hasPrefix:@"TukiKingDYhelper"];
    if (!(r22 & 1)) goto label_0x3660d4;

label_0x3660cc: ;
    goto label_0x365fec;

label_0x3660d4: ;
    r23 = [(id)arg0 hasPrefix:@"TKPureOrbit"];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [NSMutableSet set];
    r3 = [(id)r1 dictionaryRepresentation];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x360 objects:&local_0xa90 count:16];
    if (!r4) goto label_0x3661d0;

label_0x366174: ;

label_0x366178: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x366188;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x366188: ;
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x3661b4;
    r8 = hook_or_fn_0x365f64(v8[0], r6);
    if (!r8) goto label_0x3661b4;
    r9 = [(id)r8 addObject:v8[0]];
    if ((0 + 1) < r4) goto label_0x366178;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0x360 objects:&local_0xa90 count:16];
    if (r10) goto label_0x366174;
    r11 = [NSBundle mainBundle];
    r12 = [(id)r11 bundleIdentifier];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x366228;
    r14 = [(id)r13 persistentDomainForName:r12];
    goto label_0x36622c;

label_0x366228: ;
    r15 = [0 countByEnumeratingWithState:&local_0x320 objects:&local_0xa10 count:16];
    if (!r15) goto label_0x3662b0;

label_0x366254: ;

label_0x366258: ;
    if ((*v8) == (*v8)) goto label_0x366268;
    r16 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x366268: ;
    r17 = [NSString class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r17);
    if (!(r18 & 1)) goto label_0x366294;
    r19 = hook_or_fn_0x365f64(v8[0], r17);
    if (!r19) goto label_0x366294;
    r20 = [(id)r19 addObject:v8[0]];
    if ((0 + 1) < r15) goto label_0x366258;
    r21 = [0 countByEnumeratingWithState:&local_0x320 objects:&local_0xa10 count:16];
    if (r21) goto label_0x366254;
    r22 = DY_SDK_CALL(CFPreferencesCopyKeyList, (*kCFPreferencesCurrentApplication), (*kCFPreferencesCurrentUser), (*kCFPreferencesAnyHost), &local_0xa10);
    if (!r22) goto label_0x366374;
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x2e0 objects:&local_0x990 count:16];
    if (!r23) goto label_0x36636c;

label_0x366310: ;

label_0x366314: ;
    if ((*v8) == (*kCFPreferencesAnyHost)) goto label_0x366324;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x366324: ;
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r25);
    if (!(r26 & 1)) goto label_0x366350;
    r27 = hook_or_fn_0x365f64(v8[0], r25);
    if (!r27) goto label_0x366350;
    r28 = [(id)r27 addObject:v8[0]];
    if ((0 + 1) < r23) goto label_0x366314;
    r29 = [(id)r22 countByEnumeratingWithState:&local_0x2e0 objects:&local_0x990 count:16];
    if (r29) goto label_0x366310;

label_0x366374: ;
    r30 = DY_SDK_CALL(CFPreferencesCopyKeyList, (*kCFPreferencesCurrentHost));
    if (!r30) goto label_0x36641c;
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x910 count:16];
    if (!r31) goto label_0x366414;

label_0x3663b8: ;

label_0x3663bc: ;
    if ((*v8) == (*kCFPreferencesCurrentHost)) goto label_0x3663cc;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x3663cc: ;
    r33 = [NSString class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r33);
    if (!(r34 & 1)) goto label_0x3663f8;
    r35 = hook_or_fn_0x365f64(v8[0], r33);
    if (!r35) goto label_0x3663f8;
    r36 = [(id)r35 addObject:v8[0]];
    if ((0 + 1) < r31) goto label_0x3663bc;
    r37 = [(id)r30 countByEnumeratingWithState:&local_0x2a0 objects:&local_0x910 count:16];
    if (r37) goto label_0x3663b8;
    r38 = [NSMutableDictionary dictionary];
    r39 = [(*kCFPreferencesCurrentHost) countByEnumeratingWithState:&local_0x260 objects:&local_0x890 count:16];
    if (!r39) goto label_0x3665d4;

label_0x366468: ;

label_0x36646c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x36647c;
    r40 = DY_SDK_CALL(objc_enumerationMutation);

label_0x36647c: ;
    r41 = [(id)r3 objectForKeyedSubscript:v8[0]];
    if (!r41) goto label_0x3664a8;
    goto label_0x3664c8;

label_0x3664a8: ;
    r42 = [0 objectForKeyedSubscript:v8[0]];
    if (!r42) goto label_0x366524;

label_0x3664c8: ;
    r43 = [NSNull null];
    if (((r42 == r43) & 1)) goto label_0x366524;
    r44 = [NSNumber class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r44);
    if (!(r45 & 1)) goto label_0x366530;
    r46 = DY_SDK_CALL(CFGetTypeID, r42, r44);
    r47 = DY_SDK_CALL(CFBooleanGetTypeID, r46, r44);
    goto label_0x3665a4;
    r48 = [(id)r38 setObject:kCFBooleanFalse forKeyedSubscript:v8[0]];
    goto label_0x3665b4;
    r49 = [NSString class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r49, kCFBooleanFalse, v8[0]);
    if ((r50 & 1)) goto label_0x3665a4;
    r51 = [NSArray class];
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r51, kCFBooleanFalse, v8[0]);
    if ((r52 & 1)) goto label_0x3665a4;
    r53 = [NSDictionary class];
    r54 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r53, kCFBooleanFalse, v8[0]);
    if ((r54 & 1)) goto label_0x3665a4;
    r55 = [NSData class];
    r56 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r55, kCFBooleanFalse, v8[0]);
    if (!(r56 & 1)) goto label_0x3665a4;
    r57 = [NSData data];
    r58 = [(id)r38 setObject:r57 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r39) goto label_0x36646c;
    r59 = [(id)r42 countByEnumeratingWithState:&local_0x260 objects:&local_0x890 count:16];
    if (r59) goto label_0x366468;
    r60 = [(id)r38 allKeys];
    r61 = [(id)r60 copy];
    r62 = [(id)r61 countByEnumeratingWithState:&local_0x220 objects:&local_0x810 count:16];
    if (!r62) goto label_0x366924;

label_0x366630: ;

label_0x366634: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x366644;
    r63 = DY_SDK_CALL(objc_enumerationMutation, r61);

label_0x366644: ;
    r64 = [v8[0] isEqualToString:@"DYInsCommentGlassAlpha"];
    if ((r64 & 1)) goto label_0x366680;
    r65 = [v8[0] hasSuffix:@"Alpha"];
    if ((r65 & 1)) goto label_0x36667c;
    r66 = [v8[0] hasSuffix:@"Scale"];
    if (!(r66 & 1)) goto label_0x366694;

label_0x36667c: ;

label_0x366680: ;
    r67 = [(id)r38 setObject:v2 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r62) goto label_0x366634;
    goto label_0x366910;

label_0x366694: ;
    r68 = [v8[0] hasPrefix:@"DYInsElemAdj."];
    if (!r68) goto label_0x3666d0;
    r69 = [v8[0] hasSuffix:@".a"];
    if ((r69 & 1)) goto label_0x36667c;
    r70 = [v8[0] hasSuffix:@".s"];
    if ((r70 & 1)) goto label_0x36667c;

label_0x3666d0: ;
    r71 = [v8[0] hasPrefix:@"DYInsXCtrl_"];
    if (!r71) goto label_0x36670c;
    r72 = [v8[0] hasSuffix:@"_A"];
    if ((r72 & 1)) goto label_0x36667c;
    r73 = [v8[0] hasSuffix:@"_S"];
    if ((r73 & 1)) goto label_0x36667c;

label_0x36670c: ;
    r74 = [v8[0] isEqualToString:@"DYInsXCtrl_iconAdjust_size"];
    if ((r74 & 1)) goto label_0x366680;
    r75 = [v8[0] isEqualToString:@"DYInsXCtrl_actions_gap"];
    if ((r75 & 1)) goto label_0x366680;
    r76 = [v8[0] isEqualToString:@"DYInsXCtrl_actionsGlass_gap"];
    if ((r76 & 1)) goto label_0x366680;
    r77 = [v8[0] isEqualToString:@"DYInsGlassTabBarCapsuleHeight"];
    if ((r77 & 1)) goto label_0x36667c;
    r78 = [v8[0] isEqualToString:@"DYInsGlassTabBarCapsuleLength"];
    if ((r78 & 1)) goto label_0x36667c;
    r79 = [v8[0] isEqualToString:@"DYInsGlassTabBarPlusSize"];
    if ((r79 & 1)) goto label_0x36667c;
    r80 = [v8[0] isEqualToString:@"DYInsTopBarGlassHeight"];
    if ((r80 & 1)) goto label_0x36667c;
    r81 = [v8[0] isEqualToString:@"DYInsTopBarGlassLength"];
    if ((r81 & 1)) goto label_0x36667c;
    r82 = [v8[0] isEqualToString:@"DYInsDYskinDockHeight"];
    if ((r82 & 1)) goto label_0x36667c;
    r83 = [v8[0] isEqualToString:@"DYInsDYskinDockLength"];
    if ((r83 & 1)) goto label_0x36667c;
    r84 = [v8[0] isEqualToString:@"DYInsFeedMenuColumns"];
    if ((r84 & 1)) goto label_0x366814;
    r85 = [v8[0] isEqualToString:@"DYInsCommentMenuColumns"];
    if (!(r85 & 1)) goto label_0x366820;

label_0x366814: ;
    goto label_0x366680;

label_0x366820: ;
    r86 = [v8[0] isEqualToString:@"DYInsTabBarIdleShrinkSize"];
    if ((r86 & 1)) goto label_0x366680;
    r87 = [v8[0] isEqualToString:@"DYInsTabBarBlurPercent"];
    if ((r87 & 1)) goto label_0x366680;
    r88 = [v8[0] isEqualToString:@"DYInsDYskinDockBlurPercent"];
    if ((r88 & 1)) goto label_0x366680;
    r89 = [v8[0] isEqualToString:@"DYInsChatShareCardRadius"];
    if ((r89 & 1)) goto label_0x36689c;
    r90 = [v8[0] isEqualToString:@"DYInsChatShareEmojiRadius"];
    if (!(r90 & 1)) goto label_0x3668a8;

label_0x36689c: ;
    goto label_0x366680;

label_0x3668a8: ;
    r91 = [v8[0] hasSuffix:@"MistRange"];
    if ((r91 & 1)) goto label_0x366680;
    r92 = [v8[0] hasSuffix:@"MistIntensity"];
    if ((r92 & 1)) goto label_0x366680;
    r93 = [v8[0] isEqualToString:@"DYInsToastCenterEnabled"];
    if ((r93 & 1)) goto label_0x366908;
    r94 = [v8[0] hasPrefix:@"DYInsToastCat_"];
    if (!r94) goto label_0x366688;
    goto label_0x366680;

label_0x366910: ;
    r95 = [(id)r61 countByEnumeratingWithState:&local_0x220 objects:&local_0x810 count:16];
    if (r95) goto label_0x366630;
    r96 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"DYInsToastCenterEnabled"];
    r97 = [(id)r38 objectForKeyedSubscript:@"DYInsCommentGlassAlpha"];
    if (((r97 == 0) & 1)) goto label_0x366974;
    r98 = [(id)r38 setObject:@(9007199261256542) forKeyedSubscript:@"DYInsCommentGlassAlpha"];

label_0x366974: ;
    r99 = [(id)r38 objectForKeyedSubscript:@"DYInsStyleProfileStatSlot0"];
    if (((r99 == 0) & 1)) goto label_0x3669b0;
    r100 = [(id)r38 setObject:@(9007199261256542) forKeyedSubscript:@"DYInsStyleProfileStatSlot0"];

label_0x3669b0: ;
    r101 = [(id)r38 objectForKeyedSubscript:@"DYInsStyleProfileStatSlot1"];
    if (((r101 == 0) & 1)) goto label_0x3669ec;
    r102 = [(id)r38 setObject:0x802200 forKeyedSubscript:@"DYInsStyleProfileStatSlot1"];

label_0x3669ec: ;
    r103 = [(id)r38 objectForKeyedSubscript:@"DYInsStyleProfileStatSlot2"];
    if (((r103 == 0) & 1)) goto label_0x366a28;
    r104 = [(id)r38 setObject:@(9007199261256542) forKeyedSubscript:@"DYInsStyleProfileStatSlot2"];

label_0x366a28: ;
    r105 = [(id)r38 objectForKeyedSubscript:@"DYInsStyleProfileStatSlot3"];
    if (((r105 == 0) & 1)) goto label_0x366a64;
    r106 = [(id)r38 setObject:0x802140 forKeyedSubscript:@"DYInsStyleProfileStatSlot3"];

label_0x366a64: ;
    r107 = [(id)r38 objectForKeyedSubscript:@"DYInsPro_VoiceChangerRate"];
    if (((r107 == 0) & 1)) goto label_0x366aa0;
    r108 = [(id)r38 setObject:0x8020e0 forKeyedSubscript:@"DYInsPro_VoiceChangerRate"];

label_0x366aa0: ;
    r109 = [(id)r38 objectForKeyedSubscript:@"DYInsDYskinBlurIntensity"];
    if (((r109 == 0) & 1)) goto label_0x366adc;
    r110 = [(id)r38 setObject:0x802230 forKeyedSubscript:@"DYInsDYskinBlurIntensity"];

label_0x366adc: ;
    r111 = [(id)r38 objectForKeyedSubscript:@"DYInsTopDropMenuRowSpacing"];
    if (((r111 == 0) & 1)) goto label_0x366b18;
    r112 = [(id)r38 setObject:@(9007199261256542) forKeyedSubscript:@"DYInsTopDropMenuRowSpacing"];

label_0x366b18: ;
    r113 = [(id)r38 objectForKeyedSubscript:@"tkks.profile.components"];
    if (((r113 == 0) & 1)) goto label_0x366b54;
    r114 = [(id)r38 setObject:0x802260 forKeyedSubscript:@"tkks.profile.components"];

label_0x366b54: ;
    r115 = [(id)r38 objectForKeyedSubscript:@"tkks.profile.gridRadius.v1"];
    if (((r115 == 0) & 1)) goto label_0x366b90;
    r116 = [(id)r38 setObject:@(14.0) forKeyedSubscript:@"tkks.profile.gridRadius.v1"];

label_0x366b90: ;
    r117 = [(id)r38 objectForKeyedSubscript:@"tkks.blurIntensity"];
    if (((r117 == 0) & 1)) goto label_0x366bcc;
    r118 = [(id)r38 setObject:@(0.22) forKeyedSubscript:@"tkks.blurIntensity"];

label_0x366bcc: ;
    r119 = [(id)r38 objectForKeyedSubscript:@"tkks.profile.statsGlow.speed"];
    if (((r119 == 0) & 1)) goto label_0x366c08;
    r120 = [(id)r38 setObject:@(1.0) forKeyedSubscript:@"tkks.profile.statsGlow.speed"];

label_0x366c08: ;
    r121 = [(id)r38 objectForKeyedSubscript:@"tkks.pieces.title"];
    if (((r121 == 0) & 1)) goto label_0x366c44;
    r122 = [(id)r38 setObject:@"Pieces" forKeyedSubscript:@"tkks.pieces.title"];

label_0x366c44: ;
    r123 = [(id)r38 objectForKeyedSubscript:@"tkks.pieces.subtitleFormat"];
    if (((r123 == 0) & 1)) goto label_0x366c80;
    r124 = [(id)r38 setObject:@"moment | 拾光碎片" forKeyedSubscript:@"tkks.pieces.subtitleFormat"];

label_0x366c80: ;
    r125 = [(id)r38 objectForKeyedSubscript:@"tkks.pieces.quoteEN"];
    if (((r125 == 0) & 1)) goto label_0x366cbc;
    r126 = [(id)r38 setObject:@"Life is a collage of small beautiful things" forKeyedSubscript:@"tkks.pieces.quoteEN"];

label_0x366cbc: ;
    r127 = [(id)r38 objectForKeyedSubscript:@"tkks.pieces.quoteZH"];
    if (((r127 == 0) & 1)) goto label_0x366cf8;
    r128 = [(id)r38 setObject:@"生活是由小小美好拼成的画" forKeyedSubscript:@"tkks.pieces.quoteZH"];

label_0x366cf8: ;
    r129 = [(id)r38 objectForKeyedSubscript:@"tkks.board.showDaily"];
    if (((r129 == 0) & 1)) goto label_0x366d30;
    r130 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"tkks.board.showDaily"];

label_0x366d30: ;
    r131 = [(id)r38 objectForKeyedSubscript:@"tkks.board.showPieces"];
    if (((r131 == 0) & 1)) goto label_0x366d68;
    r132 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"tkks.board.showPieces"];

label_0x366d68: ;
    r133 = [(id)r38 objectForKeyedSubscript:@"tkks.board.showBubbleWall"];
    if (((r133 == 0) & 1)) goto label_0x366da0;
    r134 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"tkks.board.showBubbleWall"];

label_0x366da0: ;
    r135 = [(id)r38 objectForKeyedSubscript:@"tkks.board.bubbleGravity.v1"];
    if (((r135 == 0) & 1)) goto label_0x366dd8;
    r136 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"tkks.board.bubbleGravity.v1"];

label_0x366dd8: ;
    r137 = [(id)r38 objectForKeyedSubscript:@"tkks.board.showCouple"];
    if (((r137 == 0) & 1)) goto label_0x366e10;
    r138 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"tkks.board.showCouple"];

label_0x366e10: ;
    r139 = [(id)r38 objectForKeyedSubscript:@"tkks.board.showCountdown"];
    if (((r139 == 0) & 1)) goto label_0x366e48;
    r140 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"tkks.board.showCountdown"];

label_0x366e48: ;
    r141 = [(id)r38 objectForKeyedSubscript:@"tkks.section.expanded.0"];
    if (((r141 == 0) & 1)) goto label_0x366e80;
    r142 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"tkks.section.expanded.0"];

label_0x366e80: ;
    if (!arg0) goto label_0x3672b8;
    r143 = [NSArray arrayWithObjects:&local_0xb10 count:40];
    r144 = [(id)r143 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x790 count:16];
    if (!r144) goto label_0x3670f8;

label_0x3670b4: ;

label_0x3670b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3670c8;
    r145 = DY_SDK_CALL(objc_enumerationMutation, r143);

label_0x3670c8: ;
    r146 = [(id)v0 removeObject:v8[0]];
    r147 = [(id)r38 setObject:kCFBooleanFalse forKeyedSubscript:v8[0]];
    if ((0 + 1) < r144) goto label_0x3670b8;
    r148 = [(id)r143 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x790 count:16];
    if (r148) goto label_0x3670b4;
    r149 = [NSArray arrayWithObjects:&local_0x728 count:13];
    r150 = [(id)r149 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x6a8 count:16];
    if (!r150) goto label_0x367204;

label_0x3671c0: ;

label_0x3671c4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3671d4;
    r151 = DY_SDK_CALL(objc_enumerationMutation, r149);

label_0x3671d4: ;
    r152 = [(id)v0 removeObject:v8[0]];
    r153 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:v8[0]];
    if ((0 + 1) < r150) goto label_0x3671c4;
    r154 = [(id)r149 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x6a8 count:16];
    if (r154) goto label_0x3671c0;
    r155 = hook_or_fn_0x038560(r149, 26, 0, 0);
    if (!r155) goto label_0x367284;
    r156 = [(id)r155 removeObject:@"DYInsPromptMaterialMode"];
    r157 = [(id)r156 removeObject:@"DYInsMediaSaveGlass"];
    r158 = [(id)r157 removeObject:@"DYInsMediaSaveGlassClear"];
    r159 = [(id)r158 removeObject:@"DYInsPromptInsSolid"];
    r160 = [(id)r38 setObject:0x802200 forKeyedSubscript:@"DYInsPromptMaterialMode"];
    r161 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"DYInsMediaSaveGlass"];
    r162 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"DYInsMediaSaveGlassClear"];
    r163 = [(id)r38 setObject:kCFBooleanFalse forKeyedSubscript:@"DYInsPromptInsSolid"];

label_0x367284: ;
    r164 = [(id)v0 removeObject:@"DYInsEnhancedMore_Enabled_v2"];
    r165 = [(id)r38 setObject:@{@"auto_play": 0x0001ef, @"clean_screen": 0x0001ef, @"copy_author": 0x0001ef, @"copy_desc": 0x0001ef, @"copy_link": 0x0001ef, @"custom_parse": 0x0001ef, @"download": 0x0001ef, @"joker_author": 0x0001ef, @"native_more": 0x0001ef, @"plugin_settings": 0x0001ef, @"save_audio": 0x0001ef, @"save_cover": 0x0001ef, /* +1 more */} forKeyedSubscript:@"DYInsEnhancedMore_Enabled_v2"];
    r166 = [(id)r165 addObject:@"DYInsEnhancedMore_LiveEnabled_v1"];

label_0x3672b8: ;
    r167 = [(id)v0 allObjects];
    g_data_0x88bf0f = 1;
    r168 = [(id)r12 length];
    if (!r168) goto label_0x367424;
    r169 = [NSMutableDictionary dictionary];
    r170 = [0 countByEnumeratingWithState:&local_0x160 objects:&local_0x628 count:16];
    if (!r170) goto label_0x367394;

label_0x367314: ;

label_0x367318: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x367328;
    r171 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x367328: ;
    r172 = [NSString class];
    r173 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r172);
    if (!(r173 & 1)) goto label_0x367378;
    r174 = hook_or_fn_0x365f64(v8[0], r172);
    if ((r174 & 1)) goto label_0x367374;
    r175 = [0 objectForKeyedSubscript:v8[0]];
    r176 = [(id)r169 setObject:r175 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r170) goto label_0x367318;
    r177 = [0 countByEnumeratingWithState:&local_0x160 objects:&local_0x628 count:16];
    if (r177) goto label_0x367314;
    r178 = [(id)r38 countByEnumeratingWithState:&local_0x120 objects:&local_0x5a8 count:16];
    if (!r178) goto label_0x36740c;

label_0x3673b8: ;

label_0x3673bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3673cc;
    r179 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x3673cc: ;
    r180 = [(id)r38 objectForKeyedSubscript:v8[0]];
    r181 = [(id)r169 setObject:r180 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r178) goto label_0x3673bc;
    r182 = [(id)r38 countByEnumeratingWithState:&local_0x120 objects:&local_0x5a8 count:16];
    if (r182) goto label_0x3673b8;
    r183 = [(id)r38 setPersistentDomain:r169 forName:r12];
    r184 = DY_SDK_CALL(CFPreferencesSetMultiple, r38, 0, r169, r12);
    r185 = DY_SDK_CALL(CFPreferencesSetMultiple, r38, 0, r169, r12);
    r186 = [(id)r167 countByEnumeratingWithState:&local_0xe0 objects:&local_0x528 count:16];
    if (!r186) goto label_0x3674a0;

label_0x367464: ;
    if ((*v8) == (*v8)) goto label_0x367474;
    r187 = DY_SDK_CALL(objc_enumerationMutation, r167);

label_0x367474: ;
    r188 = [(id)v0 removeObjectForKey:v8[0]];
    if ((0 + 1) < r186) goto label_0x367468;
    r189 = [(id)r167 countByEnumeratingWithState:&local_0xe0 objects:&local_0x528 count:16];
    if (r189) goto label_0x367464;
    r190 = [(id)r38 countByEnumeratingWithState:&local_0xa0 objects:&local_0x4a8 count:16];
    if (!r190) goto label_0x36751c;

label_0x3674c4: ;
    if ((*v8) == (*v8)) goto label_0x3674d4;
    r191 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x3674d4: ;
    r192 = [(id)r38 objectForKeyedSubscript:v8[0]];
    r193 = [(id)r192 setObject:r192 forKey:v8[0]];
    if ((0 + 1) < r190) goto label_0x3674c8;
    r194 = [(id)r38 countByEnumeratingWithState:&local_0xa0 objects:&local_0x4a8 count:16];
    if (r194) goto label_0x3674c4;
    r195 = DY_SDK_CALL(CFPreferencesSynchronize, r38, (*kCFPreferencesAnyHost), &local_0x4a8);
    r196 = DY_SDK_CALL(CFPreferencesSynchronize, r195, (*kCFPreferencesCurrentHost), &local_0x4a8);
    r197 = DY_SDK_CALL(CFPreferencesAppSynchronize, r196, (*kCFPreferencesCurrentHost), &local_0x4a8);
    r198 = [(id)r197 synchronize];
    r199 = hook_or_fn_0x4584fc(r38, (*kCFPreferencesCurrentHost), &local_0x4a8);
    r200 = DY_SDK_CALL(objc_sync_enter, r199, (*kCFPreferencesCurrentHost), &local_0x4a8);
    r201 = hook_or_fn_0x4584fc(r200, (*kCFPreferencesCurrentHost), &local_0x4a8);
    r202 = [(id)r201 allKeys];
    r203 = [(id)r202 copy];
    r204 = [(id)r203 countByEnumeratingWithState:&local_0x3e0 objects:&local_0xb10 count:16];
    if (!r204) goto label_0x3675fc;

label_0x3675b0: ;

label_0x3675b4: ;
    if ((*v8) == (*v8)) goto label_0x3675c4;
    r205 = DY_SDK_CALL(objc_enumerationMutation, r203);

label_0x3675c4: ;
    r206 = [v8[0] hasPrefix:@"DYInsInternal_"];
    if ((r206 & 1)) goto label_0x3675e0;
    r207 = [(id)r201 removeObjectForKey:v8[0]];
    if ((0 + 1) < r204) goto label_0x3675b4;
    r208 = [(id)r203 countByEnumeratingWithState:&local_0x3e0 objects:&local_0xb10 count:16];
    if (r208) goto label_0x3675b0;
    r209 = [NSDictionary class];
    r210 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r209, &local_0x3e0, &local_0xb10);
    if (!(r210 & 1)) goto label_0x3676dc;
    r211 = [(id)r38 countByEnumeratingWithState:&local_0x3a0 objects:(v29 - 0xe0) count:16];
    if (!r211) goto label_0x3676d8;

label_0x367640: ;

label_0x367644: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x367654;
    r212 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x367654: ;
    r213 = hook_or_fn_0x45baec(v8[0]);
    if (!r213) goto label_0x3676bc;
    r214 = [v8[0] isEqualToString:@"DYInsHomeSeenHistoryIDs"];
    if ((r214 & 1)) goto label_0x3676bc;
    r215 = [(id)r38 objectForKeyedSubscript:v8[0]];
    if (!r215) goto label_0x3676b8;
    r216 = [NSNull null];
    if (((r215 == r216) & 1)) goto label_0x3676b8;
    r217 = [(id)r201 setObject:r215 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r211) goto label_0x367644;
    r218 = [(id)r38 countByEnumeratingWithState:&local_0x3a0 objects:(v29 - 0xe0) count:16];
    if (r218) goto label_0x367640;
    r219 = [(id)r201 count];
    if (!r219) goto label_0x367700;
    r220 = hook_or_fn_0x45b848(r219, &local_0x3a0, (v29 - 0xe0));
    r221 = [(id)r201 writeToFile:r220 atomically:1];
    goto label_0x367734;

label_0x367700: ;
    r222 = [NSFileManager defaultManager];
    r223 = hook_or_fn_0x45b848(r222);
    r224 = [(id)r222 removeItemAtPath:r223 error:0];
    r225 = DY_SDK_CALL(objc_sync_exit, r199, r223, 0);
    g_data_0x88bf0f = 0;
    if (!arg0) goto label_0x367878;
    r226 = [NSFileManager defaultManager];
    r227 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, 0);
    r228 = [(id)r227 firstObject];
    r229 = [(id)r228 length];
    if (!r229) goto label_0x36781c;
    r230 = [@[@"DYins_XIcons", @"DYinsEnhancedMoreIcon.dat", @"DYinsEnhancedMorePet.webp", @"DYinsStoryRingAvatars"] countByEnumeratingWithState:&local_0x60 objects:&local_0x428 count:16];
    if (!r230) goto label_0x36781c;

label_0x3677cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3677dc;
    r231 = DY_SDK_CALL(objc_enumerationMutation, @[@"DYins_XIcons", @"DYinsEnhancedMoreIcon.dat", @"DYinsEnhancedMorePet.webp", @"DYinsStoryRingAvatars"]);

label_0x3677dc: ;
    r232 = [(id)r228 stringByAppendingPathComponent:v8[0]];
    r233 = [(id)r226 removeItemAtPath:r232 error:0];
    if ((0 + 1) < r230) goto label_0x3677d0;
    r234 = [@[@"DYins_XIcons", @"DYinsEnhancedMoreIcon.dat", @"DYinsEnhancedMorePet.webp", @"DYinsStoryRingAvatars"] countByEnumeratingWithState:&local_0x60 objects:&local_0x428 count:16];
    if (r234) goto label_0x3677cc;
    r235 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 13, 1, 1, &local_0x428);
    r236 = [(id)r235 firstObject];
    r237 = [(id)r236 length];
    if (!r237) goto label_0x36786c;
    r238 = [(id)r236 stringByAppendingPathComponent:@"dai_im_msg_vault_v103.plist"];
    r239 = [(id)r226 removeItemAtPath:r238 error:0];
    if ((*stack_chk_guard) != v8) goto label_0x3678a8;
    return r3;

label_0x3678a8: ;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    goto label_0x3678c8;
    r240 = DY_SDK_CALL(objc_sync_exit, r199);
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
    r1 = didPickDocumentsAtURLs.firstObject;
    g_data_0x88ee80 = 0;
    if (!r1) goto label_0x365d38;
    r2 = [(id)r1 startAccessingSecurityScopedResource];
    r3 = [NSData dataWithContentsOfURL:r1];
    if (!r2) goto label_0x365218;
    r4 = [(id)r1 stopAccessingSecurityScopedResource];
    r5 = [(id)r3 length];
    if (!r5) goto label_0x36533c;
    r6 = [(id)r3 bytes];
    r7 = [(id)r3 length];
    if (r7 < 3) goto label_0x365294;
    if ((*r6) != 0xef) goto label_0x365294;
    if (r6[0x1] != 0xbb) goto label_0x365294;
    if (r6[0x2] != 0xbf) goto label_0x365294;
    r8 = [(id)r3 length];
    r9 = [(id)r3 subdataWithRange:3];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x36534c;
    r11 = [[NSString alloc] initWithData:r9 encoding:4];
    r12 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r13 = [(id)r11 stringByTrimmingCharactersInSet:r12];
    r14 = [(id)r13 hasPrefix:@"DYINS_CFG_V2:"];
    if (!r14) goto label_0x36535c;
    r15 = [@"DYINS_CFG_V2:" length];
    r16 = [(id)r13 substringFromIndex:r15];
    r17 = [[NSData alloc] initWithBase64EncodedString:r16 options:1];
    r18 = [(id)r17 length];
    if (r18 >= 50) goto label_0x365368;
    goto label_0x3654a8;

label_0x36533c: ;
    goto label_0x365cdc;

label_0x36534c: ;
    goto label_0x3654b8;

label_0x36535c: ;
    goto label_0x3654b0;
    r19 = [@"配置内容为空" bytes];
    if ((*r19) != 2) goto label_0x3653e8;
    r20 = hook_or_fn_0x365d90((v29 - 0xe0), &local_0x1c0);
    r21 = [@"配置内容为空" length];
    r22 = DY_SDK_CALL(CCHmac, 2, &local_0x1c0, 32, r19);

label_0x3653c8: ;
    if (v9 == 32) goto label_0x3653f8;
    goto label_0x3653c8;

label_0x3653e8: ;
    goto label_0x3654a8;

label_0x3653f8: ;
    if (!w8) goto label_0x36540c;
    goto label_0x3654a8;

label_0x36540c: ;
    r23 = [NSMutableData dataWithLength:(r21 - 0x21)];
    r24 = [(id)r23 mutableBytes];
    r25 = [(id)r23 length];
    r26 = DY_SDK_CALL(CCCrypt, 1, 0, 1, (v29 - 0xe0));
    if (r26) goto label_0x3654a4;
    if (!0) goto label_0x3654a4;
    r27 = [(id)r23 setLength:0];
    if (!(0 & 1)) goto label_0x365560;
    r28 = [(id)r23 length];
    if (!r28) goto label_0x3655bc;
    r29 = [NSJSONSerialization JSONObjectWithData:r23 options:0 error:0];
    r30 = [NSDictionary class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, r30, r23, 0);
    if (!(r31 & 1)) goto label_0x3655d8;
    r32 = [(id)r29 objectForKeyedSubscript:@"assets"];
    r33 = [NSDictionary class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r33, @"assets", 0);
    if (!(r34 & 1)) goto label_0x3655e8;
    r35 = [(id)r29 objectForKeyedSubscript:@"assets"];
    goto label_0x3655ec;

label_0x365560: ;
    r36 = [r34[0xc50] JSONObjectWithData:r9 options:0 error:0];
    r37 = [NSDictionary class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37, r9, 0);
    if ((r38 & 1)) goto label_0x3655b4;
    r39 = [NSArray class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r39, r9, 0);
    goto label_0x3655d0;

label_0x3655bc: ;

label_0x3655d0: ;
    goto label_0x365cd4;

label_0x3655d8: ;
    goto label_0x365ccc;

label_0x3655e8: ;

label_0x3655ec: ;
    r41 = [(id)r29 objectForKeyedSubscript:@"settings"];
    r42 = [NSDictionary class];
    r43 = DY_SDK_CALL(objc_opt_isKindOfClass, r41, r42, @"settings");
    if (!(r43 & 1)) goto label_0x365644;
    r44 = [(id)r29 objectForKeyedSubscript:@"settings"];
    r45 = [NSDictionary class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45, @"settings");
    if (!(r46 & 1)) goto label_0x36598c;
    r47 = [NSMutableDictionary dictionary];
    r48 = [(id)r44 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c0 count:16];
    if (!r48) goto label_0x365738;

label_0x365690: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3656a0;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r44);

label_0x3656a0: ;
    r50 = [NSString class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r50);
    if (!(r51 & 1)) goto label_0x365720;
    r52 = hook_or_fn_0x365e34(v8[0], r50);
    if ((r52 & 1)) goto label_0x36571c;
    r53 = hook_or_fn_0x365f64(v8[0], r50);
    if (!r53) goto label_0x36571c;
    r54 = [(id)r44 objectForKeyedSubscript:v8[0]];
    if (!r54) goto label_0x365718;
    r55 = [NSNull null];
    if (((r54 == r55) & 1)) goto label_0x365718;
    r56 = [(id)r47 setObject:r54 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r48) goto label_0x365694;
    r57 = [(id)r44 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1c0 count:16];
    if (r57) goto label_0x365690;
    r58 = [(id)r47 count];
    if (!r58) goto label_0x365994;
    r59 = hook_or_fn_0x3660e8(0, r50, &local_0xc0, &local_0x1c0);
    r60 = NSUserDefaults.standardUserDefaults;
    g_data_0x88bf0f = 1;
    r61 = DY_SDK_CALL(CFPreferencesSetMultiple, r47, 0, (*kCFPreferencesCurrentApplication), (*kCFPreferencesCurrentUser));
    r62 = [(id)r47 countByEnumeratingWithState:&local_0x80 objects:&local_0x140 count:16];
    if (!r62) goto label_0x365814;

label_0x3657c4: ;
    if ((*v8) == (*kCFPreferencesAnyHost)) goto label_0x3657d4;
    r63 = DY_SDK_CALL(objc_enumerationMutation, r47);

label_0x3657d4: ;
    r64 = [(id)r47 objectForKeyedSubscript:v8[0]];
    r65 = [(id)r60 setObject:r64 forKey:v8[0]];
    if ((0 + 1) < r62) goto label_0x3657c8;
    r66 = [(id)r47 countByEnumeratingWithState:&local_0x80 objects:&local_0x140 count:16];
    if (r66) goto label_0x3657c4;
    r67 = DY_SDK_CALL(CFPreferencesSynchronize, (*kCFPreferencesCurrentApplication), (*kCFPreferencesCurrentUser), (*kCFPreferencesAnyHost), &local_0x140);
    r68 = [(id)r60 synchronize];
    r69 = hook_or_fn_0x4584fc(r47, (*kCFPreferencesCurrentUser), (*kCFPreferencesAnyHost), &local_0x140);
    r70 = DY_SDK_CALL(objc_sync_enter, r69, (*kCFPreferencesCurrentUser), (*kCFPreferencesAnyHost), &local_0x140);
    r71 = hook_or_fn_0x4584fc(r70, (*kCFPreferencesCurrentUser), (*kCFPreferencesAnyHost), &local_0x140);
    r72 = [NSDictionary class];
    r73 = DY_SDK_CALL(objc_opt_isKindOfClass, r47, r72, (*kCFPreferencesAnyHost), &local_0x140);
    if (!(r73 & 1)) goto label_0x365928;
    r74 = [(id)r47 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe0) count:16];
    if (!r74) goto label_0x365924;

label_0x365894: ;

label_0x365898: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3658a8;
    r75 = DY_SDK_CALL(objc_enumerationMutation, r47);

label_0x3658a8: ;
    r76 = hook_or_fn_0x45baec(v8[0]);
    if (!r76) goto label_0x36590c;
    r77 = [v8[0] isEqualToString:@"DYInsHomeSeenHistoryIDs"];
    if ((r77 & 1)) goto label_0x36590c;
    r78 = [(id)r47 objectForKeyedSubscript:v8[0]];
    if (!r78) goto label_0x365908;
    r79 = [NSNull null];
    if (((r78 == r79) & 1)) goto label_0x365908;
    r80 = [(id)r71 setObject:r78 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r74) goto label_0x365898;
    r81 = [(id)r47 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe0) count:16];
    if (r81) goto label_0x365894;
    r82 = [(id)r71 count];
    if (!r82) goto label_0x365950;
    r83 = hook_or_fn_0x45b848(r82, &local_0x100, (v29 - 0xe0));
    r84 = [(id)r71 writeToFile:r83 atomically:1];
    r85 = DY_SDK_CALL(objc_sync_exit, r69, r83, 1);
    g_data_0x88bf0f = 0;
    r86 = hook_or_fn_0x45686c(r47, r83, 1);
    r87 = hook_or_fn_0x487404(r86, r83, 1);
    r88 = hook_or_fn_0x4684d8(r87, r83, 1);
    r89 = hook_or_fn_0x4b5278(r88, r83, 1);
    r90 = [(id)r47 count];
    goto label_0x365998;

label_0x36598c: ;
    goto label_0x36599c;

label_0x365994: ;
    r91 = [0 count];
    if (!r91) goto label_0x365c54;
    r92 = [NSDictionary class];
    r93 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r92);
    if (!(r93 & 1)) goto label_0x365c4c;
    r94 = [0 count];
    if (!r94) goto label_0x365c4c;
    r95 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1);
    r96 = [(id)r95 firstObject];
    r97 = [(id)r96 length];
    if (!r97) goto label_0x365c5c;
    r98 = [NSFileManager defaultManager];
    r99 = [0 countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xe0) count:16];
    if (!r99) goto label_0x365c64;

label_0x365a3c: ;

label_0x365a40: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x365a50;
    r100 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x365a50: ;
    r101 = [NSString class];
    r102 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r101);
    if (!(r102 & 1)) goto label_0x365b60;
    r103 = hook_or_fn_0x3678dc(v8[0], r101);
    if (!r103) goto label_0x365b5c;
    r104 = [0 objectForKeyedSubscript:v8[0]];
    r105 = [NSString class];
    r106 = DY_SDK_CALL(objc_opt_isKindOfClass, r104, r105, v8[0]);
    if (!(r106 & 1)) goto label_0x365b58;
    r107 = [(id)r104 length];
    if (!r107) goto label_0x365b58;
    r108 = [[NSData alloc] initWithBase64EncodedString:r104 options:1];
    r109 = [(id)r108 length];
    if (!r109) goto label_0x365b54;
    r110 = [(id)r96 stringByAppendingPathComponent:v8[0]];
    r111 = [(id)r110 stringByDeletingLastPathComponent];
    r112 = [(id)r111 length];
    if (!r112) goto label_0x365afc;
    r113 = [(id)r98 createDirectoryAtPath:r111 withIntermediateDirectories:1 attributes:0 error:0];
    r114 = [(id)r108 writeToFile:r110 atomically:1];
    if (!r114) goto label_0x365b4c;
    r115 = [v8[0] hasPrefix:@"TukiKingskinAssets/NaiwaCards/"];
    r116 = [v8[0] hasPrefix:@"DYins_XIcons/dock_"];
    if ((0 + 1) < r99) goto label_0x365a40;
    r117 = [0 countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xe0) count:16];
    if (r117) goto label_0x365a3c;
    if (!(0 & 1)) goto label_0x365bec;
    r118 = NSUserDefaults.standardUserDefaults;
    r119 = [(id)r118 objectForKey:@"DYInsDockCustomIconsEnabled"];
    if (!(r119 == 0)) goto label_0x365bec;
    r120 = NSUserDefaults.standardUserDefaults;
    r121 = [(id)r120 setBool:1 forKey:@"DYInsDockCustomIconsEnabled"];

label_0x365bec: ;
    if (!(0 & 1)) goto label_0x365c70;
    if (!DY_SDK_CALL(NSClassFromString, @"TKKSCardRepository")) goto label_0x365c70;
    r122 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"TKKSCardRepository"), @selector(shared));
    if (!(r122 & 1)) goto label_0x365c70;
    r123 = [DY_SDK_CALL(NSClassFromString, @"TKKSCardRepository") shared];
    r124 = DY_SDK_CALL(NSSelectorFromString, @"reloadCatalogFromDisk", @selector(shared));
    if (!r123) goto label_0x365c6c;
    r125 = DY_SDK_CALL(objc_opt_respondsToSelector, r123, r124);
    if (!(r125 & 1)) goto label_0x365c6c;
    r126 = objc_msgSend(r123, r124, v2);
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
    r129 = [NSString stringWithFormat:@"已导入 %ld 项设置与资源，即将自动重启"];
    r130 = hook_or_fn_0x367990(r129, @"已导入 %ld 项设置与资源，即将自动重启");
    goto label_0x365d2c;

label_0x365d18: ;
    r131 = hook_or_fn_0x364ce0(((@"文件中未找到可恢复的 DYins 配置项" == 0) ? @"读取备份文件失败" : @"文件中未找到可恢复的 DYins 配置项"));
    if ((*stack_chk_guard) != @"读取备份文件失败") goto label_0x365d58;
    return;

label_0x365d58: ;
    goto label_0x365d6c;
    goto label_0x365d6c;
    goto label_0x365d6c;
    goto label_0x365d6c;
    r132 = DY_SDK_CALL(objc_sync_exit, r96);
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
