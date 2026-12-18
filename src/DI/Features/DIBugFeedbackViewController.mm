// ============================================================================
//  DIBugFeedbackViewController.mm
//  Subsystem : DI / Features
//  Hierarchy : DIBugFeedbackViewController : UIViewController <UITextViewDelegate, UITextFieldDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIDocumentPickerDelegate>
//  Layout    : Binary Class @ 0x8871e0 | Instance Size: 160 bytes
//  Members   : 20 ivars, 24 properties, 71 methods, 8 helper/hook funcs
//  Pref Keys : DYIns, DYInsBugFeedbackHistory_v1, DYInsFeatureSuggestionHistory_v1, DYInsFeedbackDeviceID
//  Class Refs: DAIInsDialogAction, DAITheme, DIFeedbackAttachment, NSArray, NSAttributedString, NSBundle, NSCharacterSet, NSDate (+37 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x38aae8..0x38ab64]
DYVal hook_or_fn_0x38aae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;
}

// [0x38ab64..0x38b62c] // Keys: DYIns | Refs: NSBundle, NSCharacterSet, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x38ab64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102;
    DYVal local_0x100, local_0x140, local_0x188, local_0x1f8, local_0x268, local_0xa8;
    DYVal stack_chk_guard, v0, v1, v29, v8, v9;
    double d0 = 0.0;
    if (!*(arg0 + 0x48)) goto label_0x38b5f8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x38abe0;
    r2 = DYMsg(*(arg0 + 0x48), @selector(di_setSubmitting:title:), 0, arg0[0x20]);
    r3 = DYMsg(*(arg0 + 0x48), @selector(view));
    r4 = hook_or_fn_0x38aae8(r3, arg1, 4, @"xmark.circle.fill");
    goto label_0x38b5f8;

label_0x38abe0: ;
    r5 = DYMsg(*(arg0 + 0x48), @selector(suggestionMode));
    r6 = DYMsg(*(arg0 + 0x48), @selector(di_setSubmitting:title:), 1, ((r5 != 0) ? DYVal(@"正在提交建议…" ) : DYVal(@"正在提交反馈…")));
    r7 = hook_or_fn_0x38b62c(r6, 1, ((r5 != 0) ? DYVal(@"正在提交建议…" ) : DYVal(@"正在提交反馈…")));
    r8 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r9 = DYMsg(r8, @selector(objectForInfoDictionaryKey:), @"CFBundleShortVersionString");
    r10 = DYMsg(*(arg0 + 0x48), @selector(suggestionMode));
    if (!(r10 & 1)) goto label_0x38ac8c;
    r11 = hook_or_fn_0x38b6e0(r7, @"CFBundleShortVersionString", ((r5 != 0) ? DYVal(@"正在提交建议…" ) : DYVal(@"正在提交反馈…")));
    goto label_0x38acf4;

label_0x38ac8c: ;
    r12 = DYMsg(*(arg0 + 0x48), @selector(modelField));
    r13 = DYMsg(r12, @selector(text));
    r14 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r15 = DYMsg(r13, @selector(stringByTrimmingCharactersInSet:), r14);
    r16 = DYMsg(*(arg0 + 0x48), @selector(suggestionMode));
    if (!(r16 & 1)) goto label_0x38ad4c;
    r17 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r18 = DYMsg(r17, @selector(systemVersion));
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"iOS %@");
    goto label_0x38ada8;

label_0x38ad4c: ;
    r20 = DYMsg(*(arg0 + 0x48), @selector(iosField));
    r21 = DYMsg(r20, @selector(text));
    r22 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r23 = DYMsg(r21, @selector(stringByTrimmingCharactersInSet:), r22);

label_0x38ada8: ;
    r24 = DYMsg(*(arg0 + 0x48), @selector(suggestionMode));
    if (!(r24 & 1)) goto label_0x38ade4;
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"[功能建议] %@\n%@");
    goto label_0x38adec;

label_0x38ade4: ;

label_0x38adec: ;
    r26 = __dyld_image_count();

label_0x38ae0c: ;
    if (r26 == 0) goto label_0x38ae58;
    r27 = __dyld_get_image_name(0);
    if (!r27) goto label_0x38ae50;
    r28 = DYCallSDK(strrchr, r27, 47);
    r29 = DYCallSDK(strncasecmp, ((r28 == 0) ? r27 : (r28 + 1)), "DYins", 5);
    if (r29) goto label_0x38ae50;
    r30 = DYCallSDK(strstr, ((r28 == 0) ? r27 : (r28 + 1)), ".dylib", 5);

label_0x38ae50: ;
    goto label_0x38ae0c;

label_0x38ae58: ;
    r31 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r32 = DYMsg(r31, @selector(bounds));
    r33 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r34 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r35 = DYMsg(r34, @selector(scale));
    r36 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0fx%.0.0f@%.0fx");
    r37 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), r36, @"screen");
    r38 = hook_or_fn_0x457224(0, r36, @"screen");
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r38);
    r40 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), r39, @"is_dark");
    r41 = hook_or_fn_0x45a5f0(r39, r39, @"is_dark");
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r41);
    r43 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), r42, @"native_glass");
    r44 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), ((r30 == 0) ? 0 : (0 + 1)));
    r45 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), r44, @"dyins_images");
    r46 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r47 = DYMsg(r46, @selector(bundleIdentifier));
    r48 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), ((r47 == 0) ? DYVal(@"" ) : DYVal(r47)), @"bundle_id");
    r49 = DYMsg(objc_getClass("NSBundle"), @selector(mainBundle));
    r50 = DYMsg(r49, @selector(objectForInfoDictionaryKey:), @"CFBundleVersion");
    r51 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), ((r50 == 0) ? DYVal(@"" ) : DYVal(r50)), @"app_build");
    r52 = DYMsg(r33, @selector(mutableCopy));
    r53 = DYMsg(*(arg0 + 0x48), @selector(suggestionMode));
    r54 = DYMsg(r52, @selector(setObject:forKeyedSubscript:), ((r53 != 0) ? DYVal(@"suggestion" ) : DYVal(@"bug")), @"feedback_type");
    r55 = DYMsg(*(arg0 + 0x48), @selector(suggestionMode));
    if (!r55) goto label_0x38b050;
    r56 = DYMsg(r3[0x28], @selector(length));
    if (!r56) goto label_0x38b050;
    r57 = DYMsg(r52, @selector(setObject:forKeyedSubscript:), r3[0x28], @"suggestion_title");

label_0x38b050: ;
    r58 = DYMsg(*(arg0 + 0x48), @selector(suggestionMode));
    r59 = DYMsg(*(arg0 + 0x48), @selector(contactField));
    r60 = DYMsg(r59, @selector(text));
    r61 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r62 = DYMsg(r60, @selector(stringByTrimmingCharactersInSet:), r61);
    r63 = DYMsg(v9[0xbe8], @selector(currentDevice));
    r64 = DYMsg(r63, @selector(systemVersion));
    r65 = DYMsg(*(arg0 + 0x48), @selector(suggestionMode));
    if (!(r65 & 1)) goto label_0x38b1c0;
    goto label_0x38b3d8;
    r66 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r67 = DYMsg(r66, @selector(dictionaryRepresentation));
    r68 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r69 = DYMsg(r67, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x268, 16);
    if (!r69) goto label_0x38b3cc;

label_0x38b230: ;

label_0x38b234: ;
    if ((*DYVal(v8)) == (*&local_0x100)) goto label_0x38b244;
    r70 = DYCallSDK(objc_enumerationMutation, r67);

label_0x38b244: ;
    r71 = DYMsg(v8[0], @selector(hasPrefix:), @"DYIns");
    if (!r71) goto label_0x38b368;
    r72 = DYMsg(v8[0], @selector(lowercaseString));
    r73 = DYMsg(@[@"token", @"secret", @"auth", @"card", @"password", @"passwd", @"cookie", @"sparktarget", @"sparkmyuid", @"sparkprogress", @"sparkmessage", @"recallarchive", /* +9 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf8), 16);
    if (!r73) goto label_0x38b2d8;

label_0x38b298: ;

label_0x38b29c: ;
    if ((*DYVal(v8)) == (*&local_0x100)) goto label_0x38b2ac;
    r74 = DYCallSDK(objc_enumerationMutation, @[@"token", @"secret", @"auth", @"card", @"password", @"passwd", @"cookie", @"sparktarget", @"sparkmyuid", @"sparkprogress", @"sparkmessage", @"recallarchive", /* +9 more */]);

label_0x38b2ac: ;
    r75 = DYMsg(r72, @selector(containsString:), v8[0]);
    if ((r75 & 1)) goto label_0x38b364;
    if ((0 + 1) < r73) goto label_0x38b29c;
    r76 = DYMsg(@[@"token", @"secret", @"auth", @"card", @"password", @"passwd", @"cookie", @"sparktarget", @"sparkmyuid", @"sparkprogress", @"sparkmessage", @"recallarchive", /* +9 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf8), 16);
    if (r76) goto label_0x38b298;
    r77 = DYMsg(v8[0], @selector(containsString:), @"Cache");
    if ((r77 & 1)) goto label_0x38b368;
    r78 = DYMsg(v8[0], @selector(containsString:), @"History");
    if ((r78 & 1)) goto label_0x38b368;
    r79 = DYMsg(v8[0], @selector(containsString:), @"Order_");
    if ((r79 & 1)) goto label_0x38b368;
    r80 = DYMsg(r67, @selector(objectForKeyedSubscript:), v8[0]);
    r81 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r82 = DYCallSDK(objc_opt_isKindOfClass, r80, r81, v8[0], (v29 - 0xf8));
    if (!(r82 & 1)) goto label_0x38b374;
    r83 = DYMsg(r80, @selector(doubleValue));
    if (d0 == 0.0) goto label_0x38b35c;

label_0x38b354: ;
    r84 = DYMsg(r68, @selector(setObject:forKeyedSubscript:), r80, v8[0]);
    goto label_0x38b3a4;
    if ((0 + 1) < r69) goto label_0x38b234;
    goto label_0x38b3bc;
    r85 = DYMsg(objc_getClass("NSString"), @selector(class));
    r86 = DYCallSDK(objc_opt_isKindOfClass, r80, r85, r80, v8[0]);
    if (!(r86 & 1)) goto label_0x38b3a4;
    r87 = DYMsg(r80, @selector(length));
    if (!r87) goto label_0x38b35c;
    r88 = DYMsg(r80, @selector(length));
    if (r88 <= 48) goto label_0x38b354;
    goto label_0x38b35c;
    r89 = DYMsg(r68, @selector(count));
    if (!(r89 < 0xf0)) goto label_0x38b3cc;
    goto label_0x38b368;
    r90 = DYMsg(r67, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x268, 16);
    if (r90) goto label_0x38b230;

label_0x38b3d8: ;
    r91 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1f8, &local_0x188, 14);
    if ((r65 & 1)) goto label_0x38b434;
    r92 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r91, 0, 0);
    if (!r92) goto label_0x38b5c4;
    r93 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://api.xxdou.icu/api/v1/client/feedback");
    r94 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r93, 1, 0);
    r95 = DYMsg(r94, @selector(setHTTPMethod:), @"POST");
    r96 = DYMsg(r94, @selector(setValue:forHTTPHeaderField:), @"application/json; charset=utf-8", @"Content-Type");
    r97 = DYMsg(r94, @selector(setHTTPBody:), r92);
    r98 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r99 = DYMsg(r98, @selector(dataTaskWithRequest:completionHandler:), r94, &local_0xa8);
    r100 = DYMsg(r99, @selector(resume));
    goto label_0x38b5d4;

label_0x38b5c4: ;
    r101 = DYMsg(v0, @selector(di_setSubmitting:title:), 0, v8[0x20]);
    if (stack_chk_guard != v8) goto label_0x38b614;
    return arg1;

label_0x38b614: ;
    goto label_0x38b628;
    r102 = __Unwind_Resume((&local_0xa8 + 0x50));

label_0x38acf4: ;
label_0x38b1c0: ;
label_0x38b2d8: ;
label_0x38b35c: ;
label_0x38b364: ;
label_0x38b368: ;
label_0x38b374: ;
label_0x38b3a4: ;
label_0x38b3bc: ;
label_0x38b3cc: ;
label_0x38b434: ;
label_0x38b5d4: ;
label_0x38b5f8: ;
label_0x38b628: ;
    return (DYVal)DYVal();
}

// [0x38b62c..0x38b6e0] // Refs: NSString, UIDevice
DYVal hook_or_fn_0x38b62c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYCallSDK(bzero, &local_0x8, 0x500, arg2, arg3);
    r2 = DYCallSDK(uname, &local_0x8, 0x500, arg2, arg3);
    if (!r2) goto label_0x38b698;
    r3 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r4 = DYMsg(r3, @selector(model));
    goto label_0x38b6bc;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), (((r4 == 0) ? DYVal(@"iPhone" ) : DYVal(r4)) + 0x400));
    if (stack_chk_guard != @"iPhone") goto label_0x38b6dc;
    return ((r5 == 0) ? DYVal(@"iPhone" ) : DYVal(r5));

label_0x38b6dc: ;

label_0x38b698: ;
label_0x38b6bc: ;
    return (DYVal)DYVal();
}

// [0x38b6e0..0x38b7c4] // Refs: NSString, UIDevice
DYVal hook_or_fn_0x38b6e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (g_data_0x88f0b8 != -1) goto label_0x38b7ac;

label_0x38b708: ;
    r1 = DYMsg(g_data_0x88f0b0, @selector(objectForKeyedSubscript:), arg0);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x38b74c;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ (%@)");
    goto label_0x38b798;
    r4 = DYMsg(arg0, @selector(length));
    if (!r4) goto label_0x38b760;
    goto label_0x38b798;
    r5 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r6 = DYMsg(r5, @selector(model));
    return ((r6 == 0) ? DYVal(@"iPhone" ) : DYVal(r6));

label_0x38b7ac: ;
    r7 = DYCallSDK(dispatch_once, 0x88f0b8, __global_block_0x38bf38);
    goto label_0x38b708;

label_0x38b74c: ;
label_0x38b760: ;
label_0x38b798: ;
    return (DYVal)DYVal();
}

// [0x38b7c4..0x38b8b4]
DYVal hook_or_fn_0x38b7c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x68);
}

// [0x38b8b4..0x38bd88] // Refs: NSDate, NSDateFormatter, NSDictionary, NSHTTPURLResponse
DYVal hook_or_fn_0x38b8b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x40, local_0x78;
    DYVal stack_chk_guard, v8;
    if (!*(arg0 + 0x68)) goto label_0x38bb44;
    r1 = DYMsg(*(arg0 + 0x68), @selector(di_setSubmitting:title:), 0, arg0[0x20]);
    r2 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r2, 0, arg0[0x20]);
    if (!(r3 & 1)) goto label_0x38b90c;
    r4 = DYMsg(arg0[0x28], @selector(statusCode));

label_0x38b90c: ;
    if (!arg0[0x30]) goto label_0x38b934;
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg0[0x30], 0, 0);
    goto label_0x38b938;

label_0x38b934: ;

label_0x38b938: ;
    if ((arg0[0x38] == 0) != 1) goto label_0x38baa0;
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, 0, r6);
    if (!(r7 & 1)) goto label_0x38baa0;
    r8 = DYMsg(0, @selector(objectForKeyedSubscript:), @"ok");
    r9 = DYMsg(r8, @selector(boolValue));
    if (!r9) goto label_0x38baa0;
    r10 = DYMsg(0, @selector(objectForKeyedSubscript:), @"id");
    r11 = DYMsg(arg0[0x40], @selector(count));
    r12 = DYMsg(*(arg0 + 0x68), @selector(suggestionMode));
    r13 = DYMsg(*(arg0 + 0x68), @selector(di_historyKey));
    r14 = hook_or_fn_0x38bdcc(r13, r6, @"id");
    r15 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r16 = DYMsg(r15, @selector(setDateFormat:), @"MM-dd HH:mm");
    r17 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r18 = DYMsg(r17, @selector(UUIDString));
    if (!r10) goto label_0x38bb58;
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%@");
    goto label_0x38bb60;

label_0x38baa0: ;
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, 0, r20);
    if (!(r21 & 1)) goto label_0x38baf4;
    r22 = DYMsg(0, @selector(objectForKeyedSubscript:), @"error");
    r23 = DYMsg(objc_getClass("NSString"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"error");
    if (!(r24 & 1)) goto label_0x38bb00;
    r25 = DYMsg(0, @selector(objectForKeyedSubscript:), @"error");
    goto label_0x38bb08;

label_0x38baf4: ;
    goto label_0x38bb0c;

label_0x38bb00: ;

label_0x38bb0c: ;
    r26 = DYMsg(*(arg0 + 0x68), @selector(view));
    r27 = hook_or_fn_0x38aae8(r26, @"提交失败，请检查网络后重试", 4, @"xmark.circle.fill");

label_0x38bb3c: ;
    if (stack_chk_guard != v8) goto label_0x38bd84;
    return *(arg0 + 0x68);

label_0x38bb58: ;

label_0x38bb60: ;
    r28 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r29 = DYMsg(r15, @selector(stringFromDate:), r28);
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r11);
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x78, &local_0x40, 7);
    if (!r10) goto label_0x38bc44;
    r32 = DYMsg(r14, @selector(insertObject:atIndex:), r31, 0);
    r33 = hook_or_fn_0x38beb0(r13, r14, r31, 0);
    r34 = DYMsg(*(arg0 + 0x68), @selector(suggestionMode));
    if (!r34) goto label_0x38bca4;
    r35 = DYMsg(*(arg0 + 0x68), @selector(ideaTitleField));
    r36 = DYMsg(r35, @selector(setText:), @"");

label_0x38bca4: ;
    r37 = DYMsg(*(arg0 + 0x68), @selector(descTextView));
    r38 = DYMsg(r37, @selector(setText:), @"");
    r39 = DYMsg(*(arg0 + 0x68), @selector(placeholderLabel));
    r40 = DYMsg(r39, @selector(setHidden:), 0);
    r41 = DYMsg(*(arg0 + 0x68), @selector(di_cleanupAttachmentFiles));
    r42 = DYMsg(*(arg0 + 0x68), @selector(attachments));
    r43 = DYMsg(r42, @selector(removeAllObjects));
    r44 = DYMsg(*(arg0 + 0x68), @selector(di_reloadAttachmentsAndLayout));
    r45 = DYMsg(*(arg0 + 0x68), @selector(suggestionMode));
    if (!r10) goto label_0x38bd48;
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), ((r45 != 0) ? DYVal(@"功能建议已提交（#%@），感谢建议" ) : DYVal(@"反馈已提交（#%@），感谢反馈")));

label_0x38bd48: ;
    r47 = DYMsg(*(arg0 + 0x68), @selector(view));
    r48 = hook_or_fn_0x38aae8(r47, r46, 2, @"checkmark.circle.fill");
    goto label_0x38bb3c;

label_0x38bd84: ;

label_0x38bb08: ;
label_0x38bb44: ;
label_0x38bc44: ;
    return (DYVal)DYVal();
}

// [0x38bd88..0x38bdcc]
DYVal hook_or_fn_0x38bd88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x68), (arg1 + 0x68), arg2, arg3);
}

// [0x38bdcc..0x38beb0] // Keys: DYInsBugFeedbackHistory_v1 | Refs: NSArray, NSDictionary, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x38bdcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), ((arg0 == 0) ? DYVal(@"DYInsBugFeedbackHistory_v1" ) : DYVal(arg0)));
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, ((arg0 == 0) ? DYVal(@"DYInsBugFeedbackHistory_v1" ) : DYVal(arg0)), arg3);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!(r4 & 1)) goto label_0x38be90;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x38be8c;

label_0x38be50: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x38be60;
    r7 = DYCallSDK(objc_enumerationMutation, r2);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if (!(r9 & 1)) goto label_0x38be78;
    r10 = DYMsg(r5, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x38be54;
    r11 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x38be50;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x38beac;
    return r5;

label_0x38beac: ;

label_0x38be54: ;
label_0x38be60: ;
label_0x38be78: ;
label_0x38be8c: ;
label_0x38be90: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIBugFeedbackViewController

@implementation DIBugFeedbackViewController

// [0x3867b4..0x38680c]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self, @selector(di_cleanupAttachmentFiles));
    r4 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIBugFeedbackViewController")), @selector(dealloc));
    return;
}

// [0x38680c..0x3868d0]
- (void)di_cleanupAttachmentFiles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(attachments));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x3868b8;

label_0x386844: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x386854;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x386854: ;
    r4 = DYMsg(v8[0], @selector(filePath));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x3868a4;
    r6 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r7 = DYMsg(v8[0], @selector(filePath));
    r8 = DYMsg(r6, @selector(removeItemAtPath:error:), r7, 0);
    if ((0 + 1) < r2) goto label_0x386848;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x386844;
    if (stack_chk_guard != v8) goto label_0x3868cc;
    return;

label_0x3868cc: ;

label_0x386848: ;
label_0x3868a4: ;
label_0x3868b8: ;
    return;
}

// [0x3868d0..0x386954]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIBugFeedbackViewController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(interactivePopGestureRecognizer));
    r6 = DYMsg(r5, @selector(setEnabled:), 1);
    return;
}

// [0x386954..0x387944]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r127, r128, r129, r130;
    DYVal r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145, r146;
    DYVal r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161, r162;
    DYVal r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177, r178;
    DYVal r179, r180, r181, r182, r183, r184, r186, r187, r188, r189, r190, r191, r192, r193, r194, r195;
    DYVal r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209, r210, r211;
    DYVal r212, r213, r214, r215, r216, r217, tmp115, tmp126, tmp185;
    DYVal local_0x68, local_0x80, local_0x98, local_0xb0, local_0xc0;
    DYVal stack_chk_guard, v2, v29, v6, v7;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIBugFeedbackViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(suggestionMode));
    r3 = DYMsg(self, @selector(setTitle:), ((r2 != 0) ? DYVal(@"功能建议" ) : DYVal(@"反馈 Bug")));
    r4 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(self, @selector(setAttachments:), r7);
    r9 = DYMsg(self, @selector(title));
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, r9, 0);
    r11 = DYMsg(self, @selector(view));
    r12 = DYMsg(r11, @selector(addSubview:), r10);
    r13 = DYMsg(r10, @selector(topAnchor));
    r14 = DYMsg(self, @selector(view));
    r15 = DYMsg(r14, @selector(topAnchor));
    r16 = DYMsg(r13, @selector(constraintEqualToAnchor:), r15);
    r17 = DYMsg(r10, @selector(leadingAnchor));
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(leadingAnchor));
    r20 = DYMsg(r17, @selector(constraintEqualToAnchor:), r19);
    r21 = DYMsg(r10, @selector(trailingAnchor));
    r22 = DYMsg(self, @selector(view));
    r23 = DYMsg(r22, @selector(trailingAnchor));
    r24 = DYMsg(r21, @selector(constraintEqualToAnchor:), r23);
    r25 = DYMsg(r10, @selector(bottomAnchor));
    r26 = DYMsg(self, @selector(view));
    r27 = DYMsg(r26, @selector(safeAreaLayoutGuide));
    r28 = DYMsg(r27, @selector(topAnchor));
    r29 = DYMsg(r25, @selector(constraintEqualToAnchor:constant:), r28, r9);
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc0), 4);
    r31 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r30);
    r32 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(54, d1, d2, d3));
    r33 = DYMsg(r32, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r34 = DYMsg(r32, @selector(setAlwaysBounceVertical:), 1);
    r35 = DYMsg(r32, @selector(setKeyboardDismissMode:), 1);
    r36 = DYMsg(r32, @selector(setContentInsetAdjustmentBehavior:), 2);
    r37 = DYMsg(self, @selector(view));
    r38 = DYMsg(r37, @selector(addSubview:), r32);
    r39 = DYMsg(r32, @selector(topAnchor));
    r40 = DYMsg(r10, @selector(bottomAnchor));
    r41 = DYMsg(r39, @selector(constraintEqualToAnchor:), r40);
    r42 = DYMsg(r32, @selector(leadingAnchor));
    r43 = DYMsg(self, @selector(view));
    r44 = DYMsg(r43, @selector(leadingAnchor));
    r45 = DYMsg(r42, @selector(constraintEqualToAnchor:), r44);
    r46 = DYMsg(r32, @selector(trailingAnchor));
    r47 = DYMsg(self, @selector(view));
    r48 = DYMsg(r47, @selector(trailingAnchor));
    r49 = DYMsg(r46, @selector(constraintEqualToAnchor:), r48);
    r50 = DYMsg(r32, @selector(bottomAnchor));
    r51 = DYMsg(self, @selector(view));
    r52 = DYMsg(r51, @selector(bottomAnchor));
    r53 = DYMsg(r50, @selector(constraintEqualToAnchor:), r52);
    r54 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc0, 4);
    r55 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r54);
    r56 = DYMsg(self, @selector(setScrollView:), r32);
    r57 = DYMsg(self, @selector(view));
    r58 = DYMsg(r57, @selector(bounds));
    r59 = DYCallSDK(CGRectGetWidth, r58, @selector(viewDidLoad), r32, 4);
    r60 = DYMsg(DYMsg(objc_getClass("UIToolbar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 44));
    r61 = DYMsg(r60, @selector(sizeToFit));
    r62 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithBarButtonSystemItem:target:action:), 5, 0, 0);
    r63 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), @"完成", 2, self, @selector(di_endEdit));
    r64 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb0, 2);
    r65 = DYMsg(r60, @selector(setItems:), r64);
    r66 = DYMsg(self, @selector(setKeyboardToolbar:), r60);
    r67 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r68 = DYMsg(r67, @selector(addObserver:selector:name:object:), self, @selector(di_keyboardWillChange:), DYVal(UIKeyboardWillShowNotification), 0);
    r69 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r70 = DYMsg(r69, @selector(addObserver:selector:name:object:), self, @selector(di_keyboardWillHide:), DYVal(UIKeyboardWillHideNotification), 0);
    r71 = DYMsg(self, @selector(view));
    r72 = DYMsg(r71, @selector(bounds));
    r73 = DYCallSDK(CGRectGetWidth, r72, @selector(viewDidLoad), self, @selector(di_keyboardWillHide:));
    r74 = DYMsg(self, @selector(suggestionMode));
    if (!r74) goto label_0x386f74;
    r75 = DYMsg(self, @selector(di_addFieldWithLabel:placeholder:initialValue:topY:width:pad:), @"建议功能名称（必填）", @"例如：评论区快捷复制 / 液态配色自定义", 0, &local_0x68, v6, v7);
    r76 = DYMsg(self, @selector(setIdeaTitleField:), r75);
    r77 = DYMsg(self, @selector(di_addFieldWithLabel:placeholder:initialValue:topY:width:pad:), @"联系方式（选填）", @"QQ / 微信 / TG，方便沟通细节", 0, &local_0x68, v6, v7);
    r78 = DYMsg(self, @selector(setContactField:), r77);
    goto label_0x387088;

label_0x386f74: ;
    r79 = hook_or_fn_0x38b62c();
    r80 = hook_or_fn_0x38b6e0(r79);
    r81 = DYMsg(self, @selector(di_addFieldWithLabel:placeholder:initialValue:topY:width:pad:), @"手机型号", @"例如 iPhone 16 Pro", r80, &local_0x68, v6, v7);
    r82 = DYMsg(self, @selector(setModelField:), r81);
    r83 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r84 = DYMsg(r83, @selector(systemVersion));
    r85 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"iOS %@");
    r86 = DYMsg(self, @selector(di_addFieldWithLabel:placeholder:initialValue:topY:width:pad:), @"手机系统版本", @"例如 iOS 26.2", r85, &local_0x68, v6, v7);
    r87 = DYMsg(self, @selector(setIosField:), r86);
    r88 = DYMsg(self, @selector(di_addFieldWithLabel:placeholder:initialValue:topY:width:pad:), @"联系方式（选填）", @"QQ / 微信 / TG，方便联系复现", 0, &local_0x68, v6, v7);
    r89 = DYMsg(self, @selector(setContactField:), r88);
    r90 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 16, d2, 20));
    r91 = DYMsg(self, @selector(suggestionMode));
    r92 = DYMsg(r90, @selector(setText:), ((r91 != 0) ? DYVal(@"建议详细说明（必填）" ) : DYVal(@"Bug 详细描述（必填）")));
    r93 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r91 != 0) ? DYVal(@"建议详细说明（必填）" ) : DYVal(@"Bug 详细描述（必填）")), @"QQ / 微信 / TG，方便联系复现");
    r94 = DYMsg(r90, @selector(setFont:), r93);
    r95 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r96 = DYMsg(r90, @selector(setTextColor:), r95);
    r97 = DYMsg(r32, @selector(addSubview:), r90);
    r98 = DYMsg(DYMsg(objc_getClass("UITextView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 16, d2, 136));
    r99 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 15);
    r100 = DYMsg(r98, @selector(setFont:), r99);
    r101 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r102 = DYMsg(r98, @selector(setTextColor:), r101);
    r103 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemGroupedBackgroundColor));
    r104 = DYMsg(r98, @selector(setBackgroundColor:), r103);
    r105 = DYMsg(r98, @selector(layer));
    r106 = DYMsg(r105, @selector(setCornerRadius:), 12);
    r107 = DYMsg(r98, @selector(setTextContainerInset:), r103);
    r108 = DYMsg(r98, @selector(setDelegate:), self);
    r109 = DYMsg(self, @selector(keyboardToolbar));
    r110 = DYMsg(r98, @selector(setInputAccessoryView:), r109);
    r111 = DYMsg(r32, @selector(addSubview:), r98);
    r112 = DYMsg(self, @selector(setDescTextView:), r98);
    r113 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(15, 12, (d9 + -30), 44));
    r114 = DYMsg(self, @selector(suggestionMode));
    tmp115 = ((r114 != 0) ? DYVal(@"请详细描述你想要的新功能、使用场景或期待的交互效果" ) : DYVal(@"请描述具体异常现象与操作步骤（例如：在哪个页面、开启了什么功能后出现）"));
    r116 = DYMsg(r113, @selector(setText:), tmp115);
    r117 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14.5);
    r118 = DYMsg(r113, @selector(setFont:), r117);
    r119 = DYMsg(objc_getClass("UIColor"), @selector(placeholderTextColor));
    r120 = DYMsg(r113, @selector(setTextColor:), r119);
    r121 = DYMsg(r113, @selector(setNumberOfLines:), 0);
    r122 = DYMsg(r98, @selector(addSubview:), r113);
    r123 = DYMsg(self, @selector(setPlaceholderLabel:), r113);
    r124 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 148, (d9 + -30), 20));
    r125 = DYMsg(self, @selector(suggestionMode));
    tmp126 = ((r125 != 0) ? DYVal(@"上传参考截图 / 录屏（选填，最多 6 个，单文件 ≤ 50MB）" ) : DYVal(@"上传截图 / 录屏 / 文件（选填，最多 6 个，单文件 ≤ 50MB）"));
    r127 = DYMsg(r124, @selector(setText:), tmp126);
    r128 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), tmp126, @"QQ / 微信 / TG，方便联系复现");
    r129 = DYMsg(r124, @selector(setFont:), r128);
    r130 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r131 = DYMsg(r124, @selector(setTextColor:), r130);
    r132 = DYMsg(r32, @selector(addSubview:), r124);
    r133 = DYMsg(self, @selector(setAttachTitleLabel:), r124);
    r134 = DYMsg(self, @selector(di_makeOutlineButtonWithTitle:symbol:), @" 添加图片 / 视频", @"photo.on.rectangle.angled");
    r135 = DYMsg(r134, @selector(setFrame:), CGRectMake(16, 0.5, (d9 + -30), 20));
    r136 = DYMsg(r134, @selector(addTarget:action:forControlEvents:), self, @selector(di_pickMedia), 64);
    r137 = DYMsg(r32, @selector(addSubview:), r134);
    r138 = DYMsg(self, @selector(setAddMediaBtn:), r134);
    r139 = DYMsg(self, @selector(suggestionMode));
    r140 = DYMsg(self, @selector(di_makeOutlineButtonWithTitle:symbol:), ((r139 != 0) ? DYVal(@" 添加参考文件" ) : DYVal(@" 添加文件 / 调试包")), @"doc.badge.plus");
    r141 = DYMsg(r140, @selector(setFrame:), CGRectMake(((24 + 16) + 10), 0.5, ((d9 - 24) + -10), 20));
    r142 = DYMsg(r140, @selector(addTarget:action:forControlEvents:), self, @selector(di_pickFiles), 64);
    r143 = DYMsg(r32, @selector(addSubview:), r140);
    r144 = DYMsg(self, @selector(setAddFileBtn:), r140);
    r145 = DYMsg(self, @selector(suggestionMode));
    if ((r145 & 1)) goto label_0x3876bc;
    r146 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r140, @selector(di_pickFiles));
    r147 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));
    r148 = DYMsg(r147, @selector(setLineSpacing:), r140);
    r149 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r150 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x98, &local_0x80, 3);
    r151 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"如果遇到闪退，请打开手机「设置」搜索「分析日志」，再搜索 Aweme 找到最新日期的 .ips 文件（注意是 .ips），然后点击上方「添加文件 / 调试包」提交此文件。", r150);
    r152 = DYMsg(r151, @selector(boundingRectWithSize:options:context:), 3, 0, 3);
    r153 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 56, ((d9 - 24) + -10), 20));
    r154 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemGroupedBackgroundColor));
    r155 = DYMsg(r153, @selector(setBackgroundColor:), r154);
    r156 = DYMsg(r153, @selector(layer));
    r157 = DYMsg(r156, @selector(setCornerRadius:), 12);
    r158 = DYMsg(r153, @selector(layer));
    r159 = DYMsg(r158, @selector(setBorderWidth:), 0.7);
    r160 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r161 = DYMsg(r160, @selector(colorWithAlphaComponent:), r154);
    r162 = DYMsg(r161, @selector(CGColor));
    r163 = DYMsg(r153, @selector(layer));
    r164 = DYMsg(r163, @selector(setBorderColor:), r162);
    r165 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 13, 18, 18));
    r166 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r167 = DYMsg(r165, @selector(setTintColor:), r166);
    r168 = DYMsg(r165, @selector(setContentMode:), 1);
    r169 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"doc.text.magnifyingglass");
    r170 = DYMsg(r165, @selector(setImage:), r169);
    r171 = DYMsg(r153, @selector(addSubview:), r165);
    r172 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(36, 10, (d9 + -46), (24 + -20)));
    r173 = DYMsg(r172, @selector(setNumberOfLines:), 0);
    r174 = DYMsg(r172, @selector(setAttributedText:), r151);
    r175 = DYMsg(r153, @selector(addSubview:), r172);
    r176 = DYMsg(r32, @selector(addSubview:), r153);
    r177 = DYMsg(self, @selector(setCrashLogTipCard:), r153);

label_0x3876bc: ;
    r178 = DYMsg(self, @selector(setAttachListTopY:), v2);
    r179 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, 0.0));
    r180 = DYMsg(self, @selector(setAttachmentsContainer:), r179);
    r181 = DYMsg(self, @selector(attachmentsContainer));
    r182 = DYMsg(r32, @selector(addSubview:), r181);
    r183 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, d1, d2, 52));
    r184 = DYMsg(self, @selector(suggestionMode));
    tmp185 = ((r184 != 0) ? DYVal(@"你的功能建议将直接上传至后台，作者会定期查阅并在后续版本中评估实现。" ) : DYVal(@"提交时将自动附带：当前已开启的插件功能开关、抖音与插件版本号、屏幕与深浅色状态（绝不包含密码、令牌或聊天隐私），用于快速定位修复。"));
    r186 = DYMsg(r183, @selector(setText:), tmp185);
    r187 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12);
    r188 = DYMsg(r183, @selector(setFont:), r187);
    r189 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r190 = DYMsg(r183, @selector(setTextColor:), r189);
    r191 = DYMsg(r183, @selector(setNumberOfLines:), 0);
    r192 = DYMsg(r32, @selector(addSubview:), r183);
    r193 = DYMsg(self, @selector(setTipLabel:), r183);
    r194 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r195 = DYMsg(r194, @selector(setFrame:), CGRectMake(16, (12 + 60), d2, 48));
    r196 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x38ccf8);
    r197 = DYMsg(r194, @selector(setBackgroundColor:), r196);
    r198 = DYMsg(self, @selector(suggestionMode));
    r199 = DYMsg(r194, @selector(setTitle:forState:), ((r198 != 0) ? DYVal(@"提交功能建议" ) : DYVal(@"提交反馈")), 0);
    r200 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x38ccbc);
    r201 = DYMsg(r194, @selector(setTitleColor:forState:), r200, 0);
    r202 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r200, 0);
    r203 = DYMsg(r194, @selector(titleLabel));
    r204 = DYMsg(r203, @selector(setFont:), r202);
    r205 = DYMsg(r194, @selector(layer));
    r206 = DYMsg(r205, @selector(setCornerRadius:), 12);
    r207 = DYMsg(r194, @selector(addTarget:action:forControlEvents:), self, @selector(di_submit), 64);
    r208 = DYMsg(r32, @selector(addSubview:), r194);
    r209 = DYMsg(self, @selector(setSubmitBtn:), r194);
    r210 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, (12 + 124), d2, 10));
    r211 = DYMsg(self, @selector(setHistoryContainer:), r210);
    r212 = DYMsg(self, @selector(historyContainer));
    r213 = DYMsg(r32, @selector(addSubview:), r212);
    r214 = DYMsg(self, @selector(di_reloadAttachmentsAndLayout));
    r215 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(di_endEdit));
    r216 = DYMsg(r215, @selector(setCancelsTouchesInView:), 0);
    r217 = DYMsg(r32, @selector(addGestureRecognizer:), r215);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x387940;
    return;

label_0x387940: ;

label_0x387088: ;
    return;
}

// [0x387944..0x387af0]
- (id)di_makeOutlineButtonWithTitle:(id)title symbol:(id)symbol {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemGroupedBackgroundColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r5 = DYMsg(r1, @selector(setTintColor:), r4);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r7 = DYMsg(r1, @selector(setTitleColor:forState:), r6, 0);
    r8 = DYMsg(r1, @selector(setTitle:forState:), title, 0);
    r9 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, 0);
    r10 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), symbol, r9);
    r11 = DYMsg(r1, @selector(setImage:forState:), r10, 0);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r10, 0);
    r13 = DYMsg(r1, @selector(titleLabel));
    r14 = DYMsg(r13, @selector(setFont:), r12);
    r15 = DYMsg(r1, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerRadius:), 10);
    r17 = DYMsg(r1, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderWidth:), 0.7);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r20 = DYMsg(r19, @selector(colorWithAlphaComponent:), r12);
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(r1, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderColor:), r21);
    return r1;
}

// [0x387af0..0x387c64]
- (void)di_pickMedia {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(submitting));
    if ((r1 & 1)) goto label_0x387c50;
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(endEditing:), 1);
    r4 = DYMsg(self, @selector(attachments));
    r5 = DYMsg(r4, @selector(count));
    if (r5 < 6) goto label_0x387b7c;
    r6 = DYMsg(self, @selector(view));
    r7 = hook_or_fn_0x38aae8(r6, @"最多上传 6 个附件", 3, @"exclamationmark.circle.fill");
    if (stack_chk_guard != stack_chk_guard) goto label_0x387c60;
    return;

label_0x387b7c: ;
    r8 = DYMsg(DYMsg(objc_getClass("PHPickerConfiguration"), @selector(alloc)), @selector(init));
    r9 = DYMsg(r6, @selector(attachments));
    r10 = DYMsg(r9, @selector(count));
    r11 = DYMsg(r8, @selector(setSelectionLimit:), (6 - r10));
    r12 = DYMsg(objc_getClass("PHPickerFilter"), @selector(imagesFilter));
    r13 = DYMsg(objc_getClass("PHPickerFilter"), @selector(videosFilter));
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r15 = DYMsg(objc_getClass("PHPickerFilter"), @selector(anyFilterMatchingSubfilters:), r14);
    r16 = DYMsg(r8, @selector(setFilter:), r15);
    r17 = DYMsg(r8, @selector(setPreferredAssetRepresentationMode:), 1);
    r18 = DYMsg(DYMsg(objc_getClass("PHPickerViewController"), @selector(alloc)), @selector(initWithConfiguration:), r8);
    r19 = DYMsg(r18, @selector(setDelegate:), r6);
    r20 = DYMsg(r6, @selector(presentViewController:animated:completion:), r18, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x387c60;
    return;

label_0x387c60: ;

label_0x387c50: ;
    return;
}

// [0x387c64..0x387d60]
- (void)di_pickFiles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(submitting));
    if ((r1 & 1)) goto label_0x387d4c;
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(endEditing:), 1);
    r4 = DYMsg(self, @selector(attachments));
    r5 = DYMsg(r4, @selector(count));
    if (r5 < 6) goto label_0x387cf4;
    r6 = DYMsg(self, @selector(view));
    r7 = hook_or_fn_0x38aae8(r6, @"最多上传 6 个附件", 3, @"exclamationmark.circle.fill");
    if (stack_chk_guard != stack_chk_guard) goto label_0x387d5c;
    return;

label_0x387cf4: ;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r9 = DYMsg(DYMsg(objc_getClass("UIDocumentPickerViewController"), @selector(alloc)), @selector(initForOpeningContentTypes:asCopy:), r8, 1);
    r10 = DYMsg(r9, @selector(setAllowsMultipleSelection:), 1);
    r11 = DYMsg(r9, @selector(setDelegate:), r6);
    r12 = DYMsg(r6, @selector(presentViewController:animated:completion:), r9, 1, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x387d5c;
    return;

label_0x387d5c: ;

label_0x387d4c: ;
    return;
}

// [0x387d60..0x387e84]
- (void)di_appendAttachment:(id)di_appendAttachment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (!di_appendAttachment) goto label_0x387e54;
    r1 = DYMsg(di_appendAttachment, @selector(filePath));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x387e54;
    r3 = DYMsg(self, @selector(attachments));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 6) goto label_0x387de4;
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(di_appendAttachment, @selector(filePath));
    r7 = DYMsg(r5, @selector(removeItemAtPath:error:), r6, 0);
    goto label_0x387e50;
    r8 = DYMsg(di_appendAttachment, @selector(fileSize));
    if (!r8) goto label_0x387e00;
    r9 = DYMsg(di_appendAttachment, @selector(fileSize));
    if (r9 < 0x3200001) goto label_0x387e60;
    r10 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r11 = DYMsg(di_appendAttachment, @selector(filePath));
    r12 = DYMsg(r10, @selector(removeItemAtPath:error:), r11, 0);
    r13 = DYMsg(r5, @selector(view));
    r14 = hook_or_fn_0x38aae8(r13, @"单个附件大小不能超过 50MB", 3, @"exclamationmark.circle.fill");

label_0x387e54: ;
    return;

label_0x387e60: ;
    r15 = DYMsg(r13, @selector(attachments));
    r16 = DYMsg(r15, @selector(addObject:), di_appendAttachment);
    r17 = DYMsg(r13, @selector(di_reloadAttachmentsAndLayout));
    goto label_0x387e54;

label_0x387de4: ;
label_0x387e00: ;
label_0x387e50: ;
    return;
}

// [0x387e84..0x387efc]
- (void)di_importImage:(id)di_importImage suggestedName:(id)suggestedName {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!di_importImage) goto label_0x387eec;
    r1 = DYCallSDK(dispatch_get_global_queue, 25, 0, di_importImage, suggestedName);
    r2 = DYCallSDK(dispatch_async, r1, &local_0x8, di_importImage, suggestedName);
    return;

label_0x387eec: ;
    return;
}

// [0x387efc..0x3882c8]
- (void)di_importFileURL:(id)di_importFileURL forceKind:(id)forceKind {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x28, local_0x58;
    if (!di_importFileURL) goto label_0x3882b8;
    r1 = DYMsg(di_importFileURL, @selector(startAccessingSecurityScopedResource));
    r2 = DYMsg(di_importFileURL, @selector(lastPathComponent));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x387f58;
    r4 = DYMsg(di_importFileURL, @selector(lastPathComponent));
    goto label_0x387f60;

label_0x387f58: ;
    r5 = DYMsg(@"file.bin", @selector(pathExtension));
    r6 = DYMsg(r5, @selector(lowercaseString));
    r7 = DYMsg(r6, @selector(length));
    if (r7) goto label_0x387fa0;

label_0x387fa0: ;
    r8 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r9 = DYMsg(r8, @selector(UUIDString));
    r10 = DYMsg(r9, @selector(substringToIndex:), 8);
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"att_%@.%@");
    r12 = hook_or_fn_0x38c8bc(r8, @"att_%@.%@");
    r13 = DYMsg(r12, @selector(stringByAppendingPathComponent:), r11);
    r14 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r15 = DYMsg(r14, @selector(removeItemAtPath:error:), r13, 0);
    r16 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r17 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r13);
    r18 = DYMsg(r16, @selector(copyItemAtURL:toURL:error:), di_importFileURL, r17, &local_0x58);
    if (!r1) goto label_0x3880ac;
    r19 = DYMsg(di_importFileURL, @selector(stopAccessingSecurityScopedResource));

label_0x3880ac: ;
    if (!(r18 & 1)) goto label_0x38813c;
    r20 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r21 = DYMsg(r20, @selector(attributesOfItemAtPath:error:), r13, 0);
    r22 = DYMsg(r21, @selector(fileSize));
    if ((r22 + -52428801) > -52428801) goto label_0x388170;
    r23 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r24 = DYMsg(r23, @selector(removeItemAtPath:error:), r13, 0);
    r25 = DYMsg(self, @selector(view));
    goto label_0x388164;

label_0x38813c: ;
    r26 = DYMsg(self, @selector(view));

label_0x388164: ;
    r27 = hook_or_fn_0x38aae8();
    goto label_0x3882a0;
    r28 = DYMsg(forceKind, @selector(length));
    if (r28) goto label_0x3881cc;
    r29 = DYMsg(@[@"jpg", @"jpeg", @"png", @"gif", @"webp", @"heic"], @selector(containsObject:), @"bin");
    if (!r29) goto label_0x3881a4;
    goto label_0x3881cc;

label_0x3881a4: ;
    r30 = DYMsg(@[@"mp4", @"mov", @"m4v", @"flv", @"mkv", @"webm"], @selector(containsObject:), @"bin");

label_0x3881cc: ;
    r31 = DYMsg(((r30 != 0) ? DYVal(@"video" ) : DYVal(@"file")), @selector(isEqualToString:), @"image");
    if (!r31) goto label_0x38820c;
    r32 = DYMsg(objc_getClass("UIImage"), @selector(imageWithContentsOfFile:), r13);
    r33 = hook_or_fn_0x38ca18(r32, r13);
    goto label_0x388238;

label_0x38820c: ;
    r34 = DYMsg(((r30 != 0) ? DYVal(@"video" ) : DYVal(@"file")), @selector(isEqualToString:), @"video");
    if (!r34) goto label_0x388234;
    r35 = hook_or_fn_0x38c918(r13, @"video");
    goto label_0x388238;

label_0x388234: ;
    r36 = DYMsg(objc_getClass("DIFeedbackAttachment"), @selector(new));
    r37 = DYMsg(r36, @selector(setKind:), ((r30 != 0) ? DYVal(@"video" ) : DYVal(@"file")));
    r38 = DYMsg(r36, @selector(setFilePath:), r13);
    r39 = DYMsg(r36, @selector(setOrigName:), @"file.bin");
    r40 = DYMsg(r36, @selector(setFileSize:), r22);
    r41 = DYMsg(r36, @selector(setThumb:), 0);
    r42 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x28, 0);
    return;

label_0x387f60: ;
label_0x388170: ;
label_0x388238: ;
label_0x3882a0: ;
label_0x3882b8: ;
    return;
}

// [0x3882c8..0x3885e4]
- (void)picker:(id)picker didFinishPicking:(id)didFinishPicking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x30, local_0x60, local_0x90, local_0xc0;
    DYVal stack_chk_guard, v0, v11, v29, v8;
    r1 = DYMsg(picker, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    r2 = DYMsg(didFinishPicking, @selector(count));
    if (!r2) goto label_0x388570;
    *(v29 - 0xf8) = /* weak */ self;
    r3 = DYMsg(didFinishPicking, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (!r3) goto label_0x388568;

label_0x388374: ;

label_0x388378: ;
    if ((*DYVal(v8)) == (*DYVal(v11))) goto label_0x388388;
    r4 = DYCallSDK(objc_enumerationMutation, didFinishPicking);

label_0x388388: ;
    r5 = DYMsg(v8[0], @selector(itemProvider));
    r6 = DYMsg(r5, @selector(suggestedName));
    r7 = DYMsg(DYVal(UTTypeMovie), @selector(identifier));
    r8 = DYMsg(r5, @selector(hasItemConformingToTypeIdentifier:), r7);
    if (!r8) goto label_0x388444;
    r9 = DYMsg(DYVal(UTTypeMovie), @selector(identifier));
    r10 = DYMsg(r5, @selector(loadFileRepresentationForTypeIdentifier:completionHandler:), r9, &local_0x90);
    goto label_0x388538;
    r11 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r12 = DYMsg(r5, @selector(canLoadObjectOfClass:), r11);
    if (!r12) goto label_0x3884b4;
    r13 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r14 = DYMsg(r5, @selector(loadObjectOfClass:completionHandler:), r13, &local_0x60);
    goto label_0x388538;

label_0x3884b4: ;
    r15 = DYMsg(v0, @selector(identifier));
    r16 = DYMsg(r5, @selector(hasItemConformingToTypeIdentifier:), r15);
    if (!r16) goto label_0x388544;
    r17 = DYMsg(r15, @selector(identifier));
    r18 = DYMsg(r5, @selector(loadFileRepresentationForTypeIdentifier:completionHandler:), r17, &local_0x30);

label_0x388538: ;
    if ((0 + 1) < r3) goto label_0x388378;
    r19 = DYMsg(didFinishPicking, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (r19) goto label_0x388374;
    if (stack_chk_guard != v8) goto label_0x38858c;
    return;

label_0x38858c: ;
    goto label_0x3885d0;
    goto label_0x3885d0;
    goto label_0x3885d4;
    goto label_0x3885d4;
    goto label_0x3885d4;
    goto label_0x3885d0;
    goto label_0x3885d0;

label_0x3885d0: ;
    goto label_0x3885e0;
    r20 = __Unwind_Resume((v29 - 0xf8));

label_0x388444: ;
label_0x388544: ;
label_0x388568: ;
label_0x388570: ;
label_0x3885d4: ;
label_0x3885e0: ;
    return;
}

// [0x3885e4..0x388674]
- (void)imagePickerController:(id)imagePickerController didFinishPickingMediaWithInfo:(id)didFinishPickingMediaWithInfo {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(imagePickerController, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    r2 = DYMsg(didFinishPickingMediaWithInfo, @selector(objectForKeyedSubscript:), DYVal(UIImagePickerControllerMediaURL));
    if (!r2) goto label_0x388634;
    r3 = DYMsg(self, @selector(di_importFileURL:forceKind:), r2, @"video");
    goto label_0x388664;
    r4 = DYMsg(didFinishPickingMediaWithInfo, @selector(objectForKeyedSubscript:), DYVal(UIImagePickerControllerOriginalImage));
    if (!r4) goto label_0x388660;
    r5 = DYMsg(self, @selector(di_importImage:suggestedName:), r4, @"photo.jpg");
    return;

label_0x388634: ;
label_0x388660: ;
label_0x388664: ;
    return;
}

// [0x388674..0x38867c]
- (void)imagePickerControllerDidCancel:(id)imagePickerControllerDidCancel {
    DYMsg(imagePickerControllerDidCancel, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x38867c..0x388718]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(didPickDocumentsAtURLs, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x3886fc;

label_0x3886ac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3886bc;
    r2 = DYCallSDK(objc_enumerationMutation, didPickDocumentsAtURLs);
    r3 = DYMsg(self, @selector(attachments));
    r4 = DYMsg(r3, @selector(count));
    if (r4 > 5) goto label_0x3886fc;
    r5 = DYMsg(self, @selector(di_importFileURL:forceKind:), (*DYVal(v8))[0], 0);
    if ((0 + 1) < r1) goto label_0x3886b0;
    r6 = DYMsg(didPickDocumentsAtURLs, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x3886ac;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x388714;
    return;

label_0x388714: ;

label_0x3886b0: ;
label_0x3886bc: ;
label_0x3886fc: ;
    return;
}

// [0x388718..0x388808]
- (void)di_removeAttachmentAt:(id)di_removeAttachmentAt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(self, @selector(submitting));
    if ((r1 & 1)) goto label_0x3887fc;
    r2 = DYMsg(di_removeAttachmentAt, @selector(tag));
    if (((r2 >> 63) & 1)) goto label_0x3887fc;
    r3 = DYMsg(self, @selector(attachments));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x3887fc;
    r5 = DYMsg(self, @selector(attachments));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r2);
    r7 = DYMsg(r6, @selector(filePath));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x3887d4;
    r9 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r10 = DYMsg(r6, @selector(filePath));
    r11 = DYMsg(r9, @selector(removeItemAtPath:error:), r10, 0);

label_0x3887d4: ;
    r12 = DYMsg(self, @selector(attachments));
    r13 = DYMsg(r12, @selector(removeObjectAtIndex:), r2);
    r14 = DYMsg(self, @selector(di_reloadAttachmentsAndLayout));

label_0x3887fc: ;
    return;
}

// [0x388808..0x388fa0]
- (void)di_reloadAttachmentsAndLayout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(attachmentsContainer));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r4) goto label_0x388890;

label_0x388860: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x388870;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x388870: ;
    r6 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r4) goto label_0x388864;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r7) goto label_0x388860;
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, &local_0x40, &local_0x80);

label_0x388928: ;
    r11 = DYMsg(self, @selector(attachments));
    r12 = DYMsg(r11, @selector(count));
    if (0 >= r12) goto label_0x388ea0;
    r13 = DYMsg(self, @selector(attachments));
    r14 = DYMsg(r13, @selector(objectAtIndexedSubscript:), 0);
    r15 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, d1, d2, 54));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemGroupedBackgroundColor));
    r17 = DYMsg(r15, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(r15, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 10);
    r20 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(8, 7, 40, 54));
    r21 = DYMsg(r20, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerRadius:), 8);
    r23 = DYMsg(r20, @selector(setClipsToBounds:), 1);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(tertiarySystemFillColor));
    r25 = DYMsg(r24, @selector(colorWithAlphaComponent:), 1);
    r26 = DYMsg(r20, @selector(setBackgroundColor:), r25);
    r27 = DYMsg(r14, @selector(thumb));
    if (!r27) goto label_0x388a68;
    r28 = DYMsg(r20, @selector(setContentMode:), 2);
    r29 = DYMsg(r14, @selector(thumb));
    r30 = DYMsg(r20, @selector(setImage:), r29);
    goto label_0x388b0c;
    r31 = DYMsg(r30, @selector(setContentMode:), 4);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r33 = DYMsg(r20, @selector(setTintColor:), r32);
    r34 = DYMsg(r14, @selector(kind));
    r35 = DYMsg(r34, @selector(isEqualToString:), @"video");
    if ((r35 & 1)) goto label_0x388ae8;
    r36 = DYMsg(r14, @selector(kind));
    r37 = DYMsg(r36, @selector(isEqualToString:), @"image");
    r38 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), ((r37 != 0) ? DYVal(@"photo.fill" ) : DYVal(@"doc.zipper")));
    r39 = DYMsg(r20, @selector(setImage:), r38);
    r40 = DYMsg(r15, @selector(addSubview:), r20);
    r41 = DYMsg(r14, @selector(kind));
    r42 = DYMsg(r41, @selector(isEqualToString:), @"video");
    if (!r42) goto label_0x388bec;
    r43 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(2, 24, 36, 14));
    r44 = DYMsg(r43, @selector(setText:), @"视频");
    r45 = DYMsg(r43, @selector(setTextAlignment:), 1);
    r46 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r47 = DYMsg(r43, @selector(setFont:), r46);
    r48 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r49 = DYMsg(r43, @selector(setTextColor:), r48);
    r50 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r48, v3);
    r51 = DYMsg(r43, @selector(setBackgroundColor:), r50);
    r52 = DYMsg(r43, @selector(layer));
    r53 = DYMsg(r52, @selector(setCornerRadius:), 4);
    r54 = DYMsg(r43, @selector(setClipsToBounds:), 1);
    r55 = DYMsg(r20, @selector(addSubview:), r43);
    r56 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(4, 9, 36, 18));
    r57 = DYMsg(r14, @selector(origName));
    r58 = DYMsg(r56, @selector(setText:), ((r57 == 0) ? DYVal(@"附件" ) : DYVal(r57)));
    r59 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r57 == 0) ? DYVal(@"附件" ) : DYVal(r57)), v3);
    r60 = DYMsg(r56, @selector(setFont:), r59);
    r61 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r62 = DYMsg(r56, @selector(setTextColor:), r61);
    r63 = DYMsg(r56, @selector(setLineBreakMode:), 5);
    r64 = DYMsg(r15, @selector(addSubview:), r56);
    r65 = DYMsg(r14, @selector(kind));
    r66 = DYMsg(r65, @selector(isEqualToString:), @"image");
    if ((r66 & 1)) goto label_0x388ccc;
    r67 = DYMsg(r14, @selector(kind));
    r68 = DYMsg(r67, @selector(isEqualToString:), @"video");
    r69 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13.5, 29, 36, 16));
    r70 = DYMsg(r14, @selector(fileSize));
    if (r70 < 0x100000) goto label_0x388d1c;
    goto label_0x388d50;

label_0x388d1c: ;
    if (v0 < 0x400) goto label_0x388d40;
    goto label_0x388d50;

label_0x388d40: ;

label_0x388d50: ;
    r71 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r72 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    r73 = DYMsg(r69, @selector(setText:), r72);
    r74 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12);
    r75 = DYMsg(r69, @selector(setFont:), r74);
    r76 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r77 = DYMsg(r69, @selector(setTextColor:), r76);
    r78 = DYMsg(r15, @selector(addSubview:), r69);
    r79 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r80 = DYMsg(r79, @selector(setFrame:), CGRectMake(12, 11, d2, d3));
    r81 = DYMsg(r79, @selector(setTag:), 0);
    r82 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r83 = DYMsg(r79, @selector(setTintColor:), r82);
    r84 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"xmark.circle.fill");
    r85 = DYMsg(r79, @selector(setImage:forState:), r84, 0);
    r86 = DYMsg(r79, @selector(addTarget:action:forControlEvents:), @selector(iconOnlyMode), 0, 64);
    r87 = DYMsg(r15, @selector(addSubview:), r79);
    r88 = DYMsg(@selector(iconOnlyMode), @selector(attachmentsContainer));
    r89 = DYMsg(r88, @selector(addSubview:), r15);
    goto label_0x388928;

label_0x388ea0: ;
    r90 = DYMsg(@selector(iconOnlyMode), @selector(attachListTopY));
    r91 = DYMsg(@selector(iconOnlyMode), @selector(attachmentsContainer));
    r92 = DYMsg(r91, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r93 = DYMsg(@selector(iconOnlyMode), @selector(attachListTopY));
    r94 = DYMsg(@selector(iconOnlyMode), @selector(tipLabel));
    r95 = DYMsg(r94, @selector(setFrame:), CGRectMake(20, (d10 + 4), 2, 52));
    r96 = DYMsg(@selector(iconOnlyMode), @selector(submitBtn));
    r97 = DYMsg(r96, @selector(setFrame:), CGRectMake(16, (d10 + 4), 2, 48));
    r98 = DYMsg(@selector(iconOnlyMode), @selector(historyContainer));
    r99 = DYMsg(r98, @selector(frame));
    r100 = DYCallSDK(CGRectGetHeight, r99);
    r101 = DYMsg(@selector(iconOnlyMode), @selector(historyContainer));
    r102 = DYMsg(r101, @selector(setFrame:), CGRectMake(0.0, (d10 + 4), 2, 48));
    r103 = DYMsg(@selector(iconOnlyMode), @selector(di_reloadHistoryUI));
    if (stack_chk_guard != 0x5c0000) goto label_0x388f9c;
    return;

label_0x388f9c: ;

label_0x388864: ;
label_0x388890: ;
label_0x388a68: ;
label_0x388ae8: ;
label_0x388b0c: ;
label_0x388bec: ;
label_0x388ccc: ;
    return;
}

// [0x388fa0..0x388fd0] // Keys: DYInsBugFeedbackHistory_v1, DYInsFeatureSuggestionHistory_v1
- (id)di_historyKey {
    DYVal r1;
    r1 = DYMsg(self, @selector(suggestionMode));
    return ((r1 != 0) ? DYVal(@"DYInsFeatureSuggestionHistory_v1" ) : DYVal(@"DYInsBugFeedbackHistory_v1"));
}

// [0x388fd0..0x3898fc]
- (void)di_reloadHistoryUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125;
    DYVal local_0x90, local_0xd0;
    DYVal stack_chk_guard, v2, v3, v8;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(historyContainer));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd0, 16);
    if (!r4) goto label_0x389060;

label_0x389030: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x389040;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x389040: ;
    r6 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r4) goto label_0x389034;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd0, 16);
    if (r7) goto label_0x389030;
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, &local_0x90, &local_0xd0);
    r11 = DYMsg(self, @selector(di_historyKey));
    r12 = hook_or_fn_0x38bdcc(r11, &local_0x90, &local_0xd0);
    r13 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 0.0, ((d10 + -32) + -88), 22));
    r14 = DYMsg(self, @selector(suggestionMode));
    r15 = DYMsg(r12, @selector(count));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@（%lu 条）");
    r17 = DYMsg(r13, @selector(setText:), r16);
    r18 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r16, &local_0xd0);
    r19 = DYMsg(r13, @selector(setFont:), r18);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r21 = DYMsg(r13, @selector(setTextColor:), r20);
    r22 = DYMsg(self, @selector(historyContainer));
    r23 = DYMsg(r22, @selector(addSubview:), r13);
    r24 = DYMsg(r12, @selector(count));
    if (!r24) goto label_0x389270;
    r25 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r26 = DYMsg(r25, @selector(setFrame:), CGRectMake(((d10 + -16) + -72), -2, 72, 26));
    r27 = DYMsg(r25, @selector(setTitle:forState:), @"清空记录", 0);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r29 = DYMsg(r25, @selector(setTitleColor:forState:), r28, 0);
    r30 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r28, 0);
    r31 = DYMsg(r25, @selector(titleLabel));
    r32 = DYMsg(r31, @selector(setFont:), r30);
    r33 = DYMsg(r25, @selector(setContentHorizontalAlignment:), 2);
    r34 = DYMsg(r25, @selector(addTarget:action:forControlEvents:), self, @selector(di_clearAllHistory), 64);
    r35 = DYMsg(self, @selector(historyContainer));
    r36 = DYMsg(r35, @selector(addSubview:), r25);
    r37 = DYMsg(r12, @selector(count));
    if (!r37) goto label_0x3897ac;
    r38 = DYMsg(r12, @selector(count));
    if (0 >= r38) goto label_0x3897a4;
    r39 = DYMsg(r12, @selector(objectAtIndexedSubscript:), 0);
    r40 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"id");
    r41 = DYMsg(objc_getClass("NSString"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r40, r41, @"id", @selector(di_clearAllHistory));
    if (!(r42 & 1)) goto label_0x389348;
    r43 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"id");

label_0x389348: ;
    r44 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"time");
    r45 = DYMsg(objc_getClass("NSString"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45, @"time");
    if (!(r46 & 1)) goto label_0x389394;
    r47 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"time");
    r48 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"model");
    r49 = DYMsg(objc_getClass("NSString"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r48, r49, @"model");
    if (!(r50 & 1)) goto label_0x3893dc;
    r51 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"model");
    r52 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"ios");
    r53 = DYMsg(objc_getClass("NSString"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, r52, r53, @"ios");
    if (!(r54 & 1)) goto label_0x389424;
    r55 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"ios");

label_0x389424: ;
    r56 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"desc");
    r57 = DYMsg(objc_getClass("NSString"), @selector(class));
    r58 = DYCallSDK(objc_opt_isKindOfClass, r56, r57, @"desc");
    if (!(r58 & 1)) goto label_0x389470;
    r59 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"desc");
    r60 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"att");
    r61 = DYCallSDK(objc_opt_respondsToSelector, r60, r57, @"att");
    if (!(r61 & 1)) goto label_0x3894ac;
    r62 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"att");
    r63 = DYMsg(r62, @selector(integerValue));
    goto label_0x3894b0;

label_0x3894ac: ;
    r64 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, d1, d2, d3));
    r65 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemGroupedBackgroundColor));
    r66 = DYMsg(r64, @selector(setBackgroundColor:), r65);
    r67 = DYMsg(r64, @selector(layer));
    r68 = DYMsg(r67, @selector(setCornerRadius:), 12);
    r69 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 10, d2, 18));
    if (0 < 1) goto label_0x38953c;
    r70 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" · %ld 附件");

label_0x38953c: ;
    r71 = DYMsg(r51, @selector(length));
    r72 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  ·  %@  %@%@");
    r73 = DYMsg(r69, @selector(setText:), r72);
    r74 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r72, v3);
    r75 = DYMsg(r69, @selector(setFont:), r74);
    r76 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r77 = DYMsg(r69, @selector(setTextColor:), r76);
    r78 = DYMsg(r64, @selector(addSubview:), r69);
    r79 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 31, d2, d3));
    r80 = DYMsg(r79, @selector(setText:), r59);
    r81 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r82 = DYMsg(r79, @selector(setFont:), r81);
    r83 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r84 = DYMsg(r79, @selector(setTextColor:), r83);
    r85 = DYMsg(r79, @selector(setNumberOfLines:), 2);
    r86 = DYMsg(r64, @selector(addSubview:), r79);
    r87 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r88 = DYMsg(r87, @selector(setFrame:), CGRectMake(14, 23, d2, 30));
    r89 = DYMsg(r87, @selector(setTag:), 0);
    r90 = DYMsg(r87, @selector(setTitle:forState:), @"删除", 0);
    r91 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r92 = DYMsg(r87, @selector(setTitleColor:forState:), r91, 0);
    r93 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r91, 0);
    r94 = DYMsg(r87, @selector(titleLabel));
    r95 = DYMsg(r94, @selector(setFont:), r93);
    r96 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r97 = DYMsg(r96, @selector(colorWithAlphaComponent:), r93);
    r98 = DYMsg(r87, @selector(setBackgroundColor:), r97);
    r99 = DYMsg(r87, @selector(layer));
    r100 = DYMsg(r99, @selector(setCornerRadius:), 8);
    r101 = DYMsg(r87, @selector(addTarget:action:forControlEvents:), r97, 0, 64);
    r102 = DYMsg(r64, @selector(addSubview:), r87);
    r103 = DYMsg(r97, @selector(historyContainer));
    r104 = DYMsg(r103, @selector(addSubview:), r64);
    goto label_0x3892dc;

label_0x3897a4: ;
    goto label_0x389870;

label_0x3897ac: ;
    r105 = DYMsg(DYMsg(g_data_0x7bc880, @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 28, d2, 44));
    r106 = DYMsg(r105, @selector(setText:), @"暂无提交记录");
    r107 = DYMsg(r105, @selector(setTextAlignment:), 1);
    r108 = DYMsg(r87[0xc20], @selector(systemFontOfSize:), 13.5);
    r109 = DYMsg(r105, @selector(setFont:), r108);
    r110 = DYMsg(r39[0xbb0], @selector(tertiaryLabelColor));
    r111 = DYMsg(r105, @selector(setTextColor:), r110);
    r112 = DYMsg(r39[0xbb0], @selector(secondarySystemGroupedBackgroundColor));
    r113 = DYMsg(r105, @selector(setBackgroundColor:), r112);
    r114 = DYMsg(r105, @selector(layer));
    r115 = DYMsg(r114, @selector(setCornerRadius:), 12);
    r116 = DYMsg(r105, @selector(setClipsToBounds:), 1);
    r117 = DYMsg(r97, @selector(historyContainer));
    r118 = DYMsg(r117, @selector(addSubview:), r105);

label_0x389870: ;
    r119 = DYMsg(r97, @selector(historyContainer));
    r120 = DYMsg(r119, @selector(frame));
    r121 = DYCallSDK(CGRectGetMinY, r120);
    r122 = DYMsg(r97, @selector(historyContainer));
    r123 = DYMsg(r122, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    r124 = DYMsg(r97, @selector(scrollView));
    r125 = DYMsg(r124, @selector(setContentSize:), v2);
    if (stack_chk_guard != 0x4040000000000000) goto label_0x3898f8;
    return;

label_0x3898f8: ;

label_0x389034: ;
label_0x389060: ;
label_0x389270: ;
label_0x3892dc: ;
label_0x389394: ;
label_0x3893dc: ;
label_0x389470: ;
label_0x3894b0: ;
    return;
}

// [0x3898fc..0x3899bc]
- (void)di_deleteHistoryAt:(id)di_deleteHistoryAt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(di_historyKey));
    r2 = hook_or_fn_0x38bdcc(r1, di_deleteHistoryAt);
    r3 = DYMsg(di_deleteHistoryAt, @selector(tag));
    if (((r3 >> 63) & 1)) goto label_0x3899b0;
    r4 = DYMsg(r2, @selector(count));
    if (r3 >= r4) goto label_0x3899b0;
    r5 = DYMsg(r2, @selector(removeObjectAtIndex:), r3);
    r6 = DYMsg(self, @selector(di_historyKey));
    r7 = hook_or_fn_0x38beb0(r6, r2, r3);
    r8 = DYMsg(self, @selector(di_reloadHistoryUI));
    r9 = DYMsg(self, @selector(view));
    r10 = hook_or_fn_0x38aae8(r9, @"已删除该条记录", 1, @"trash.fill");

label_0x3899b0: ;
    return;
}

// [0x3899bc..0x389aac]
- (void)di_clearAllHistory {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(suggestionMode));
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"清空", 2, &local_0x0);
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"trash", ((r1 != 0) ? DYVal(@"清空建议记录" ) : DYVal(@"清空反馈记录")), @"仅删除本机显示的记录，不影响后台已收到的提交。", r4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x389aa8;
    return;

label_0x389aa8: ;
    return;
}

// [0x389aac..0x389cbc]
- (id)di_addFieldWithLabel:(id)label placeholder:(id)placeholder initialValue:(id)initialValue topY:(double *)topY width:(double)width pad:(double)pad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d9 + 4), DYVal(topY), (d8 + -8), 20));
    r2 = DYMsg(r1, @selector(setText:), label);
    r3 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), label, placeholder);
    r4 = DYMsg(r1, @selector(setFont:), r3);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r6 = DYMsg(r1, @selector(setTextColor:), r5);
    r7 = DYMsg(self, @selector(scrollView));
    r8 = DYMsg(r7, @selector(addSubview:), r1);
    *topY = (DYVal(topY) + 24);
    r9 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((DYVal(topY) + 24), DYVal(topY), (d8 + -8), 20));
    r10 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemGroupedBackgroundColor));
    r11 = DYMsg(r9, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r13 = DYMsg(r9, @selector(setTextColor:), r12);
    r14 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 15);
    r15 = DYMsg(r9, @selector(setFont:), r14);
    r16 = DYMsg(r9, @selector(setPlaceholder:), placeholder);
    r17 = DYMsg(r9, @selector(setText:), initialValue);
    r18 = DYMsg(r9, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 10);
    r20 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 12, 20));
    r21 = DYMsg(r9, @selector(setLeftView:), r20);
    r22 = DYMsg(r9, @selector(setLeftViewMode:), 3);
    r23 = DYMsg(r9, @selector(setClearButtonMode:), 1);
    r24 = DYMsg(r9, @selector(setReturnKeyType:), 9);
    r25 = DYMsg(r9, @selector(setDelegate:), self);
    r26 = DYMsg(self, @selector(keyboardToolbar));
    r27 = DYMsg(r9, @selector(setInputAccessoryView:), r26);
    r28 = DYMsg(self, @selector(scrollView));
    r29 = DYMsg(r28, @selector(addSubview:), r9);
    *topY = (DYVal(topY) + 56);
    return r9;
}

// [0x389cbc..0x389cd4]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x389cd4..0x389dd8]
- (void)di_keyboardWillChange:(id)di_keyboardWillChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, v30;
    r1 = DYMsg(di_keyboardWillChange, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r3 = DYMsg(r2, @selector(CGRectValue));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(convertRect:fromView:), 0, v3);
    r6 = DYMsg(self, @selector(scrollView));
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYCallSDK(CGRectGetMaxY, r7, v30, 0);
    r9 = DYCallSDK(CGRectGetMinY, r8, v30, 0);
    r10 = DYMsg(self, @selector(scrollView));
    r11 = DYMsg(r10, @selector(contentInset));
    r12 = DYMsg(self, @selector(scrollView));
    r13 = DYMsg(r12, @selector(setContentInset:), 0);
    r14 = DYMsg(self, @selector(scrollView));
    r15 = DYMsg(r14, @selector(setScrollIndicatorInsets:), 0);
    return;
}

// [0x389dd8..0x389e60]
- (void)di_keyboardWillHide:(id)di_keyboardWillHide {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(scrollView));
    r2 = DYMsg(r1, @selector(contentInset));
    r3 = DYMsg(self, @selector(scrollView));
    r4 = DYMsg(r3, @selector(setContentInset:), di_keyboardWillHide);
    r5 = DYMsg(self, @selector(scrollView));
    r6 = DYMsg(r5, @selector(setScrollIndicatorInsets:), di_keyboardWillHide);
    return;
}

// [0x389e60..0x389eb0]
- (void)textViewDidChange:(id)textViewDidChange {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(textViewDidChange, @selector(text));
    r2 = DYMsg(r1, @selector(length));
    r3 = DYMsg(self, @selector(placeholderLabel));
    r4 = DYMsg(r3, @selector(setHidden:), (r2 != 0));
    return;
}

// [0x389eb0..0x389f08]
- (void)di_endEdit {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(window));
    r5 = DYMsg(r4, @selector(endEditing:), 1);
    return;
}

// [0x389f08..0x389f28]
- (void)di_close {
    DYVal r1;
    r1 = DYMsg(self, @selector(di_endEdit));
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x389f28..0x389fc4]
- (void)di_setSubmitting:(BOOL)di_setSubmitting title:(id)title {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(setSubmitting:), di_setSubmitting);
    r2 = DYMsg(self, @selector(submitBtn));
    r3 = DYMsg(r2, @selector(setEnabled:), di_setSubmitting);
    r4 = DYMsg(self, @selector(addMediaBtn));
    r5 = DYMsg(r4, @selector(setEnabled:), di_setSubmitting);
    r6 = DYMsg(self, @selector(addFileBtn));
    r7 = DYMsg(r6, @selector(setEnabled:), di_setSubmitting);
    r8 = DYMsg(self, @selector(submitBtn));
    r9 = DYMsg(r8, @selector(setTitle:forState:), ((title == 0) ? DYVal(@"提交反馈" ) : DYVal(title)), 0);
    return;
}

// [0x389fc4..0x38a2e0]
- (void)di_uploadAttachmentAtIndex:(NSUInteger)di_uploadAttachmentAtIndex deviceID:(id)deviceID collected:(id)collected completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x28;
    DYVal v1, v29, v4;
    r1 = DYMsg(self, @selector(attachments));
    r2 = DYMsg(r1, @selector(count));
    if (di_uploadAttachmentAtIndex >= r2) goto label_0x38a084;
    r3 = DYMsg(self, @selector(attachments));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), di_uploadAttachmentAtIndex);
    r5 = DYMsg(r4, @selector(uploadedMeta));
    if (!r5) goto label_0x38a090;
    r6 = DYMsg(r4, @selector(uploadedMeta));
    r7 = DYMsg(collected, @selector(addObject:), r6);
    r8 = DYMsg(self, @selector(di_uploadAttachmentAtIndex:deviceID:collected:completion:), (di_uploadAttachmentAtIndex + 1), deviceID, collected, completion);
    goto label_0x38a2b0;

label_0x38a084: ;
    if (!completion) goto label_0x38a2b4;
    (completion[0x10])(completion, 0);
    return;
    goto label_0x38a2b4;

label_0x38a090: ;
    r9 = DYMsg(self, @selector(attachments));
    r10 = DYMsg(r9, @selector(count));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"正在上传附件 (%lu/%lu)…");
    r12 = DYMsg(self, @selector(di_setSubmitting:title:), 1, r11);
    r13 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://api.xxdou.icu/api/v1/client/feedback/upload");
    r14 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r13, 1, v4);
    r15 = DYMsg(r14, @selector(setHTTPMethod:), @"POST");
    r16 = DYMsg(r14, @selector(setValue:forHTTPHeaderField:), @"application/octet-stream", @"Content-Type");
    r17 = DYMsg(r14, @selector(setValue:forHTTPHeaderField:), deviceID, @"X-Device-Id");
    r18 = DYMsg(r4, @selector(origName));
    r19 = DYMsg(objc_getClass("NSCharacterSet"), @selector(URLQueryAllowedCharacterSet));
    r20 = DYMsg(r18, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r19);
    r21 = DYMsg(r14, @selector(setValue:forHTTPHeaderField:), ((r20 == 0) ? DYVal(@"file.bin" ) : DYVal(r20)), @"X-Filename");
    r22 = DYMsg(r4, @selector(filePath));
    r23 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r22);
    *(v29 - 0x58) = /* weak */ self;
    r24 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r25 = DYMsg(r24, @selector(uploadTaskWithRequest:fromFile:completionHandler:), r14, r23, &local_0x28);
    r26 = DYMsg(r25, @selector(resume));
    return;
    goto label_0x38a2d8;
    r27 = __Unwind_Resume(deviceID, (v29 - 0x58), r14, r23);

label_0x38a2b0: ;
label_0x38a2b4: ;
label_0x38a2d8: ;
    return;
}

// [0x38a2e0..0x38a680] // Keys: DYInsFeedbackDeviceID
- (void)di_submit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x58, local_0x8;
    r1 = DYMsg(self, @selector(submitting));
    if ((r1 & 1)) goto label_0x38a660;
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(endEditing:), 1);
    r4 = DYMsg(self, @selector(suggestionMode));
    if (!r4) goto label_0x38a390;
    r5 = DYMsg(self, @selector(ideaTitleField));
    r6 = DYMsg(r5, @selector(text));
    r7 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r8 = DYMsg(r6, @selector(stringByTrimmingCharactersInSet:), r7);

label_0x38a390: ;
    r9 = DYMsg(self, @selector(descTextView));
    r10 = DYMsg(r9, @selector(text));
    r11 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r12 = DYMsg(r10, @selector(stringByTrimmingCharactersInSet:), r11);
    r13 = DYMsg(self, @selector(suggestionMode));
    if (!r13) goto label_0x38a428;
    r14 = DYMsg(((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), @selector(length));
    if (r14 > 1) goto label_0x38a428;
    r15 = DYMsg(self, @selector(view));
    r16 = hook_or_fn_0x38aae8(r15, @"请先填写建议功能名称", 3, @"exclamationmark.circle.fill");
    goto label_0x38a654;
    r17 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(length));
    if (r17 > 1) goto label_0x38a474;
    r18 = DYMsg(r15, @selector(view));
    r19 = DYMsg(r15, @selector(suggestionMode));
    r20 = hook_or_fn_0x38aae8(r18, ((r19 != 0) ? DYVal(@"请先填写建议详细说明" ) : DYVal(@"请先填写 Bug 详细描述")), 3, @"exclamationmark.circle.fill");
    goto label_0x38a650;
    r21 = DYMsg(r15, @selector(suggestionMode));
    r22 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r23 = DYMsg(r22, @selector(stringForKey:), @"DYInsFeedbackDeviceID");
    r24 = DYMsg(r23, @selector(length));
    if (r24 < 12) goto label_0x38a4cc;
    goto label_0x38a594;
    r25 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r26 = DYMsg(r25, @selector(identifierForVendor));
    r27 = DYMsg(r26, @selector(UUIDString));
    r28 = DYMsg(r27, @selector(length));
    if (r28 > 11) goto label_0x38a560;
    r29 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r30 = DYMsg(r29, @selector(UUIDString));
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"fb_%@");
    goto label_0x38a580;

label_0x38a560: ;
    r32 = DYMsg(r31, @selector(stringWithFormat:), @"fb_%@");

label_0x38a580: ;
    r33 = DYMsg(r22, @selector(setObject:forKey:), r32, @"DYInsFeedbackDeviceID");
    r34 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x58 = /* weak */ r15;
    r35 = DYMsg(r15, @selector(di_setSubmitting:title:), 1, @"正在提交…");
    r36 = DYMsg(r15, @selector(di_uploadAttachmentAtIndex:deviceID:collected:completion:), 0, r32, r34, &local_0x8);

label_0x38a650: ;

label_0x38a654: ;

label_0x38a660: ;
    return;
    goto label_0x38a678;
    r37 = __Unwind_Resume((&local_0x8 + 0x48));

label_0x38a428: ;
label_0x38a474: ;
label_0x38a4cc: ;
label_0x38a594: ;
label_0x38a678: ;
    return;
}

// [0x38a680..0x38a68c]
- (BOOL)suggestionMode {
    return self->_suggestionMode;
}

// [0x38a68c..0x38a698]
- (void)setSuggestionMode:(BOOL)suggestionMode {
    self->_suggestionMode = suggestionMode;
    return;
}

// [0x38a698..0x38a6a4]
- (id)scrollView {
    return self->_scrollView;
}

// [0x38a6a4..0x38a6d0]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x38a6d0..0x38a6dc]
- (id)keyboardToolbar {
    return self->_keyboardToolbar;
}

// [0x38a6dc..0x38a708]
- (void)setKeyboardToolbar:(id)keyboardToolbar {
    self->_keyboardToolbar = keyboardToolbar;
    return;
}

// [0x38a708..0x38a714]
- (id)ideaTitleField {
    return self->_ideaTitleField;
}

// [0x38a714..0x38a740]
- (void)setIdeaTitleField:(id)ideaTitleField {
    self->_ideaTitleField = ideaTitleField;
    return;
}

// [0x38a740..0x38a74c]
- (id)modelField {
    return self->_modelField;
}

// [0x38a74c..0x38a778]
- (void)setModelField:(id)modelField {
    self->_modelField = modelField;
    return;
}

// [0x38a778..0x38a784]
- (id)iosField {
    return self->_iosField;
}

// [0x38a784..0x38a7b0]
- (void)setIosField:(id)iosField {
    self->_iosField = iosField;
    return;
}

// [0x38a7b0..0x38a7bc]
- (id)contactField {
    return self->_contactField;
}

// [0x38a7bc..0x38a7e8]
- (void)setContactField:(id)contactField {
    self->_contactField = contactField;
    return;
}

// [0x38a7e8..0x38a7f4]
- (id)descTextView {
    return self->_descTextView;
}

// [0x38a7f4..0x38a820]
- (void)setDescTextView:(id)descTextView {
    self->_descTextView = descTextView;
    return;
}

// [0x38a820..0x38a82c]
- (id)placeholderLabel {
    return self->_placeholderLabel;
}

// [0x38a82c..0x38a858]
- (void)setPlaceholderLabel:(id)placeholderLabel {
    self->_placeholderLabel = placeholderLabel;
    return;
}

// [0x38a858..0x38a864]
- (id)attachTitleLabel {
    return self->_attachTitleLabel;
}

// [0x38a864..0x38a890]
- (void)setAttachTitleLabel:(id)attachTitleLabel {
    self->_attachTitleLabel = attachTitleLabel;
    return;
}

// [0x38a890..0x38a89c]
- (id)addMediaBtn {
    return self->_addMediaBtn;
}

// [0x38a89c..0x38a8c8]
- (void)setAddMediaBtn:(id)addMediaBtn {
    self->_addMediaBtn = addMediaBtn;
    return;
}

// [0x38a8c8..0x38a8d4]
- (id)addFileBtn {
    return self->_addFileBtn;
}

// [0x38a8d4..0x38a900]
- (void)setAddFileBtn:(id)addFileBtn {
    self->_addFileBtn = addFileBtn;
    return;
}

// [0x38a900..0x38a90c]
- (id)crashLogTipCard {
    return self->_crashLogTipCard;
}

// [0x38a90c..0x38a938]
- (void)setCrashLogTipCard:(id)crashLogTipCard {
    self->_crashLogTipCard = crashLogTipCard;
    return;
}

// [0x38a938..0x38a944]
- (id)attachmentsContainer {
    return self->_attachmentsContainer;
}

// [0x38a944..0x38a970]
- (void)setAttachmentsContainer:(id)attachmentsContainer {
    self->_attachmentsContainer = attachmentsContainer;
    return;
}

// [0x38a970..0x38a97c]
- (id)tipLabel {
    return self->_tipLabel;
}

// [0x38a97c..0x38a9a8]
- (void)setTipLabel:(id)tipLabel {
    self->_tipLabel = tipLabel;
    return;
}

// [0x38a9a8..0x38a9b4]
- (id)submitBtn {
    return self->_submitBtn;
}

// [0x38a9b4..0x38a9e0]
- (void)setSubmitBtn:(id)submitBtn {
    self->_submitBtn = submitBtn;
    return;
}

// [0x38a9e0..0x38a9ec]
- (id)historyContainer {
    return self->_historyContainer;
}

// [0x38a9ec..0x38aa18]
- (void)setHistoryContainer:(id)historyContainer {
    self->_historyContainer = historyContainer;
    return;
}

// [0x38aa18..0x38aa24]
- (double)attachListTopY {
    return self->_attachListTopY;
}

// [0x38aa24..0x38aa30]
- (void)setAttachListTopY:(double)attachListTopY {
    self->_attachListTopY = attachListTopY;
    return;
}

// [0x38aa30..0x38aa3c]
- (BOOL)submitting {
    return self->_submitting;
}

// [0x38aa3c..0x38aa48]
- (void)setSubmitting:(BOOL)submitting {
    self->_submitting = submitting;
    return;
}

// [0x38aa48..0x38aa54]
- (id)attachments {
    return self->_attachments;
}

// [0x38aa54..0x38aa80]
- (void)setAttachments:(id)attachments {
    self->_attachments = attachments;
    return;
}


@end
