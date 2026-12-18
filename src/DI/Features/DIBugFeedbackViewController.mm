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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x38abe0;
    r2 = [(id)*(arg0 + 0x48) di_setSubmitting:0 title:arg0[0x20]];
    r3 = [(id)*(arg0 + 0x48) view];
    r4 = hook_or_fn_0x38aae8(r3, arg1, 4, @"xmark.circle.fill");
    goto label_0x38b5f8;

label_0x38abe0: ;
    r5 = [(id)*(arg0 + 0x48) suggestionMode];
    r6 = [(id)*(arg0 + 0x48) di_setSubmitting:1 title:((r5 != 0) ? @"正在提交建议…" : @"正在提交反馈…")];
    r7 = hook_or_fn_0x38b62c(r6, 1, ((r5 != 0) ? @"正在提交建议…" : @"正在提交反馈…"));
    r8 = [NSBundle mainBundle];
    r9 = [(id)r8 objectForInfoDictionaryKey:@"CFBundleShortVersionString"];
    r10 = [(id)*(arg0 + 0x48) suggestionMode];
    if (!(r10 & 1)) goto label_0x38ac8c;
    r11 = hook_or_fn_0x38b6e0(r7, @"CFBundleShortVersionString", ((r5 != 0) ? @"正在提交建议…" : @"正在提交反馈…"));
    goto label_0x38acf4;

label_0x38ac8c: ;
    r12 = [(id)*(arg0 + 0x48) modelField];
    r13 = [(id)r12 text];
    r14 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r15 = [(id)r13 stringByTrimmingCharactersInSet:r14];
    r16 = [(id)*(arg0 + 0x48) suggestionMode];
    if (!(r16 & 1)) goto label_0x38ad4c;
    r17 = UIDevice.currentDevice;
    r18 = [(id)r17 systemVersion];
    r19 = [NSString stringWithFormat:@"iOS %@"];
    goto label_0x38ada8;

label_0x38ad4c: ;
    r20 = [(id)*(arg0 + 0x48) iosField];
    r21 = [(id)r20 text];
    r22 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r23 = [(id)r21 stringByTrimmingCharactersInSet:r22];

label_0x38ada8: ;
    r24 = [(id)*(arg0 + 0x48) suggestionMode];
    if (!(r24 & 1)) goto label_0x38ade4;
    r25 = [NSString stringWithFormat:@"[功能建议] %@\n%@"];
    goto label_0x38adec;

label_0x38ade4: ;

label_0x38adec: ;
    r26 = __dyld_image_count();

label_0x38ae0c: ;
    if (r26 == 0) goto label_0x38ae58;
    r27 = __dyld_get_image_name(0);
    if (!r27) goto label_0x38ae50;
    r28 = DY_SDK_CALL(strrchr, r27, 47);
    r29 = DY_SDK_CALL(strncasecmp, ((r28 == 0) ? r27 : (r28 + 1)), "DYins", 5);
    if (r29) goto label_0x38ae50;
    r30 = DY_SDK_CALL(strstr, ((r28 == 0) ? r27 : (r28 + 1)), ".dylib", 5);

label_0x38ae50: ;
    goto label_0x38ae0c;

label_0x38ae58: ;
    r31 = UIScreen.mainScreen;
    r32 = [(id)r31 bounds];
    r33 = [NSMutableDictionary dictionary];
    r34 = UIScreen.mainScreen;
    r35 = [(id)r34 scale];
    r36 = [NSString stringWithFormat:@"%.0fx%.0f@%.0fx"];
    r37 = [(id)r33 setObject:r36 forKeyedSubscript:@"screen"];
    r38 = hook_or_fn_0x457224(0, r36, @"screen");
    r39 = [NSNumber numberWithBool:r38];
    r40 = [(id)r33 setObject:r39 forKeyedSubscript:@"is_dark"];
    r41 = hook_or_fn_0x45a5f0(r39, r39, @"is_dark");
    r42 = [NSNumber numberWithBool:r41];
    r43 = [(id)r33 setObject:r42 forKeyedSubscript:@"native_glass"];
    r44 = [NSNumber numberWithUnsignedInteger:((r30 == 0) ? 0 : (0 + 1))];
    r45 = [(id)r33 setObject:r44 forKeyedSubscript:@"dyins_images"];
    r46 = [NSBundle mainBundle];
    r47 = [(id)r46 bundleIdentifier];
    r48 = [(id)r33 setObject:((r47 == 0) ? @"" : r47) forKeyedSubscript:@"bundle_id"];
    r49 = [NSBundle mainBundle];
    r50 = [(id)r49 objectForInfoDictionaryKey:@"CFBundleVersion"];
    r51 = [(id)r33 setObject:((r50 == 0) ? @"" : r50) forKeyedSubscript:@"app_build"];
    r52 = [(id)r33 mutableCopy];
    r53 = [(id)*(arg0 + 0x48) suggestionMode];
    r54 = [(id)r52 setObject:((r53 != 0) ? @"suggestion" : @"bug") forKeyedSubscript:@"feedback_type"];
    r55 = [(id)*(arg0 + 0x48) suggestionMode];
    if (!r55) goto label_0x38b050;
    r56 = [r3[0x28] length];
    if (!r56) goto label_0x38b050;
    r57 = [(id)r52 setObject:r3[0x28] forKeyedSubscript:@"suggestion_title"];

label_0x38b050: ;
    r58 = [(id)*(arg0 + 0x48) suggestionMode];
    r59 = [(id)*(arg0 + 0x48) contactField];
    r60 = [(id)r59 text];
    r61 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r62 = [(id)r60 stringByTrimmingCharactersInSet:r61];
    r63 = [v9[0xbe8] currentDevice];
    r64 = [(id)r63 systemVersion];
    r65 = [(id)*(arg0 + 0x48) suggestionMode];
    if (!(r65 & 1)) goto label_0x38b1c0;
    goto label_0x38b3d8;
    r66 = NSUserDefaults.standardUserDefaults;
    r67 = [(id)r66 dictionaryRepresentation];
    r68 = [NSMutableDictionary dictionary];
    r69 = [(id)r67 countByEnumeratingWithState:&local_0x100 objects:&local_0x268 count:16];
    if (!r69) goto label_0x38b3cc;

label_0x38b230: ;

label_0x38b234: ;
    if ((*v8) == (*&local_0x100)) goto label_0x38b244;
    r70 = DY_SDK_CALL(objc_enumerationMutation, r67);

label_0x38b244: ;
    r71 = [v8[0] hasPrefix:@"DYIns"];
    if (!r71) goto label_0x38b368;
    r72 = [v8[0] lowercaseString];
    r73 = [@[@"token", @"secret", @"auth", @"card", @"password", @"passwd", @"cookie", @"sparktarget", @"sparkmyuid", @"sparkprogress", @"sparkmessage", @"recallarchive", /* +9 more */] countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xf8) count:16];
    if (!r73) goto label_0x38b2d8;

label_0x38b298: ;

label_0x38b29c: ;
    if ((*v8) == (*&local_0x100)) goto label_0x38b2ac;
    r74 = DY_SDK_CALL(objc_enumerationMutation, @[@"token", @"secret", @"auth", @"card", @"password", @"passwd", @"cookie", @"sparktarget", @"sparkmyuid", @"sparkprogress", @"sparkmessage", @"recallarchive", /* +9 more */]);

label_0x38b2ac: ;
    r75 = [(id)r72 containsString:v8[0]];
    if ((r75 & 1)) goto label_0x38b364;
    if ((0 + 1) < r73) goto label_0x38b29c;
    r76 = [@[@"token", @"secret", @"auth", @"card", @"password", @"passwd", @"cookie", @"sparktarget", @"sparkmyuid", @"sparkprogress", @"sparkmessage", @"recallarchive", /* +9 more */] countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xf8) count:16];
    if (r76) goto label_0x38b298;
    r77 = [v8[0] containsString:@"Cache"];
    if ((r77 & 1)) goto label_0x38b368;
    r78 = [v8[0] containsString:@"History"];
    if ((r78 & 1)) goto label_0x38b368;
    r79 = [v8[0] containsString:@"Order_"];
    if ((r79 & 1)) goto label_0x38b368;
    r80 = [(id)r67 objectForKeyedSubscript:v8[0]];
    r81 = [NSNumber class];
    r82 = DY_SDK_CALL(objc_opt_isKindOfClass, r80, r81, v8[0], (v29 - 0xf8));
    if (!(r82 & 1)) goto label_0x38b374;
    r83 = [(id)r80 doubleValue];
    if (d0 == 0.0) goto label_0x38b35c;

label_0x38b354: ;
    r84 = [(id)r68 setObject:r80 forKeyedSubscript:v8[0]];
    goto label_0x38b3a4;
    if ((0 + 1) < r69) goto label_0x38b234;
    goto label_0x38b3bc;
    r85 = [NSString class];
    r86 = DY_SDK_CALL(objc_opt_isKindOfClass, r80, r85, r80, v8[0]);
    if (!(r86 & 1)) goto label_0x38b3a4;
    r87 = [(id)r80 length];
    if (!r87) goto label_0x38b35c;
    r88 = [(id)r80 length];
    if (r88 ls 48) goto label_0x38b354;
    goto label_0x38b35c;
    r89 = [(id)r68 count];
    if (!(r89 < 0xf0)) goto label_0x38b3cc;
    goto label_0x38b368;
    r90 = [(id)r67 countByEnumeratingWithState:&local_0x100 objects:&local_0x268 count:16];
    if (r90) goto label_0x38b230;

label_0x38b3d8: ;
    r91 = [NSDictionary dictionaryWithObjects:&local_0x1f8 forKeys:&local_0x188 count:14];
    if ((r65 & 1)) goto label_0x38b434;
    r92 = [NSJSONSerialization dataWithJSONObject:r91 options:0 error:0];
    if (!r92) goto label_0x38b5c4;
    r93 = [NSURL URLWithString:@"https://api.xxdou.icu/api/v1/client/feedback"];
    r94 = [NSMutableURLRequest requestWithURL:r93 cachePolicy:1 timeoutInterval:0];
    r95 = [(id)r94 setHTTPMethod:@"POST"];
    r96 = [(id)r94 setValue:@"application/json; charset=utf-8" forHTTPHeaderField:@"Content-Type"];
    r97 = [(id)r94 setHTTPBody:r92];
    r98 = [NSURLSession sharedSession];
    r99 = [(id)r98 dataTaskWithRequest:r94 completionHandler:&local_0xa8];
    r100 = [(id)r99 resume];
    goto label_0x38b5d4;

label_0x38b5c4: ;
    r101 = [(id)v0 di_setSubmitting:0 title:v8[0x20]];
    if ((*stack_chk_guard) != v8) goto label_0x38b614;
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
    r1 = DY_SDK_CALL(bzero, &local_0x8, 0x500, arg2, arg3);
    r2 = DY_SDK_CALL(uname, &local_0x8, 0x500, arg2, arg3);
    if (!r2) goto label_0x38b698;
    r3 = UIDevice.currentDevice;
    r4 = [(id)r3 model];
    goto label_0x38b6bc;
    r5 = [NSString stringWithUTF8String:(((r4 == 0) ? @"iPhone" : r4) + 0x400)];
    if ((*stack_chk_guard) != @"iPhone") goto label_0x38b6dc;
    return ((r5 == 0) ? @"iPhone" : r5);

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
    r1 = [(id)g_data_0x88f0b0 objectForKeyedSubscript:arg0];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x38b74c;
    r3 = [NSString stringWithFormat:@"%@ (%@)"];
    goto label_0x38b798;
    r4 = [(id)arg0 length];
    if (!r4) goto label_0x38b760;
    goto label_0x38b798;
    r5 = UIDevice.currentDevice;
    r6 = [(id)r5 model];
    return ((r6 == 0) ? @"iPhone" : r6);

label_0x38b7ac: ;
    r7 = DY_SDK_CALL(dispatch_once, 0x88f0b8, __global_block_0x38bf38);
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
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
    r1 = [(id)*(arg0 + 0x68) di_setSubmitting:0 title:arg0[0x20]];
    r2 = [NSHTTPURLResponse class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], r2, 0, arg0[0x20]);
    if (!(r3 & 1)) goto label_0x38b90c;
    r4 = [arg0[0x28] statusCode];

label_0x38b90c: ;
    if (!arg0[0x30]) goto label_0x38b934;
    r5 = [NSJSONSerialization JSONObjectWithData:arg0[0x30] options:0 error:0];
    goto label_0x38b938;

label_0x38b934: ;

label_0x38b938: ;
    if ((arg0[0x38] == 0) != 1) goto label_0x38baa0;
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r6);
    if (!(r7 & 1)) goto label_0x38baa0;
    r8 = [0 objectForKeyedSubscript:@"ok"];
    r9 = [(id)r8 boolValue];
    if (!r9) goto label_0x38baa0;
    r10 = [0 objectForKeyedSubscript:@"id"];
    r11 = [arg0[0x40] count];
    r12 = [(id)*(arg0 + 0x68) suggestionMode];
    r13 = [(id)*(arg0 + 0x68) di_historyKey];
    r14 = hook_or_fn_0x38bdcc(r13, r6, @"id");
    r15 = [NSDateFormatter new];
    r16 = [(id)r15 setDateFormat:@"MM-dd HH:mm"];
    r17 = [NSUUID UUID];
    r18 = [(id)r17 UUIDString];
    if (!r10) goto label_0x38bb58;
    r19 = [NSString stringWithFormat:@"#%@"];
    goto label_0x38bb60;

label_0x38baa0: ;
    r20 = [NSDictionary class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r20);
    if (!(r21 & 1)) goto label_0x38baf4;
    r22 = [0 objectForKeyedSubscript:@"error"];
    r23 = [NSString class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, @"error");
    if (!(r24 & 1)) goto label_0x38bb00;
    r25 = [0 objectForKeyedSubscript:@"error"];
    goto label_0x38bb08;

label_0x38baf4: ;
    goto label_0x38bb0c;

label_0x38bb00: ;

label_0x38bb0c: ;
    r26 = [(id)*(arg0 + 0x68) view];
    r27 = hook_or_fn_0x38aae8(r26, @"提交失败，请检查网络后重试", 4, @"xmark.circle.fill");

label_0x38bb3c: ;
    if ((*stack_chk_guard) != v8) goto label_0x38bd84;
    return *(arg0 + 0x68);

label_0x38bb58: ;

label_0x38bb60: ;
    r28 = [NSDate date];
    r29 = [(id)r15 stringFromDate:r28];
    r30 = [NSNumber numberWithUnsignedInteger:r11];
    r31 = [NSDictionary dictionaryWithObjects:&local_0x78 forKeys:&local_0x40 count:7];
    if (!r10) goto label_0x38bc44;
    r32 = [(id)r14 insertObject:r31 atIndex:0];
    r33 = hook_or_fn_0x38beb0(r13, r14, r31, 0);
    r34 = [(id)*(arg0 + 0x68) suggestionMode];
    if (!r34) goto label_0x38bca4;
    r35 = [(id)*(arg0 + 0x68) ideaTitleField];
    r36 = [(id)r35 setText:@""];

label_0x38bca4: ;
    r37 = [(id)*(arg0 + 0x68) descTextView];
    r38 = [(id)r37 setText:@""];
    r39 = [(id)*(arg0 + 0x68) placeholderLabel];
    r40 = [(id)r39 setHidden:0];
    r41 = [(id)*(arg0 + 0x68) di_cleanupAttachmentFiles];
    r42 = [(id)*(arg0 + 0x68) attachments];
    r43 = [(id)r42 removeAllObjects];
    r44 = [(id)*(arg0 + 0x68) di_reloadAttachmentsAndLayout];
    r45 = [(id)*(arg0 + 0x68) suggestionMode];
    if (!r10) goto label_0x38bd48;
    r46 = [NSString stringWithFormat:((r45 != 0) ? @"功能建议已提交（#%@），感谢建议" : @"反馈已提交（#%@），感谢反馈")];

label_0x38bd48: ;
    r47 = [(id)*(arg0 + 0x68) view];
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x68), (arg1 + 0x68), arg2, arg3);
}

// [0x38bdcc..0x38beb0] // Keys: DYInsBugFeedbackHistory_v1 | Refs: NSArray, NSDictionary, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x38bdcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:((arg0 == 0) ? @"DYInsBugFeedbackHistory_v1" : arg0)];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, ((arg0 == 0) ? @"DYInsBugFeedbackHistory_v1" : arg0), arg3);
    r5 = [NSMutableArray array];
    if (!(r4 & 1)) goto label_0x38be90;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x38be8c;

label_0x38be50: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x38be60;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if (!(r9 & 1)) goto label_0x38be78;
    r10 = [(id)r5 addObject:(*v8)[0]];
    if ((0 + 1) < r6) goto label_0x38be54;
    r11 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x38be50;
    if ((*stack_chk_guard) != (*v8)) goto label_0x38beac;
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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self di_cleanupAttachmentFiles];
    r4 = [super dealloc];
    return;
}

// [0x38680c..0x3868d0]
- (void)di_cleanupAttachmentFiles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self attachments];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x3868b8;

label_0x386844: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x386854;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x386854: ;
    r4 = [v8[0] filePath];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x3868a4;
    r6 = [NSFileManager defaultManager];
    r7 = [v8[0] filePath];
    r8 = [(id)r6 removeItemAtPath:r7 error:0];
    if ((0 + 1) < r2) goto label_0x386848;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x386844;
    if ((*stack_chk_guard) != v8) goto label_0x3868cc;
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
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    r4 = [self navigationController];
    r5 = [(id)r4 interactivePopGestureRecognizer];
    r6 = [(id)r5 setEnabled:1];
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
    r1 = [super viewDidLoad];
    r2 = [self suggestionMode];
    r3 = [self setTitle:((r2 != 0) ? @"功能建议" : @"反馈 Bug")];
    r4 = [DAITheme canvasBg];
    r5 = [self view];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [NSMutableArray array];
    r8 = [self setAttachments:r7];
    r9 = [self title];
    r10 = [DAITheme buildDYinsTopBarForViewController:self title:r9 rightButtons:0];
    r11 = [self view];
    r12 = [(id)r11 addSubview:r10];
    r13 = [(id)r10 topAnchor];
    r14 = [self view];
    r15 = [(id)r14 topAnchor];
    r16 = [(id)r13 constraintEqualToAnchor:r15];
    r17 = [(id)r10 leadingAnchor];
    r18 = [self view];
    r19 = [(id)r18 leadingAnchor];
    r20 = [(id)r17 constraintEqualToAnchor:r19];
    r21 = [(id)r10 trailingAnchor];
    r22 = [self view];
    r23 = [(id)r22 trailingAnchor];
    r24 = [(id)r21 constraintEqualToAnchor:r23];
    r25 = [(id)r10 bottomAnchor];
    r26 = [self view];
    r27 = [(id)r26 safeAreaLayoutGuide];
    r28 = [(id)r27 topAnchor];
    r29 = [(id)r25 constraintEqualToAnchor:r28 constant:r9];
    r30 = [NSArray arrayWithObjects:(v29 - 0xc0) count:4];
    r31 = [NSLayoutConstraint activateConstraints:r30];
    r32 = [[UIScrollView alloc] initWithFrame:CGRectMake(54, d1, d2, d3)];
    r33 = [(id)r32 setTranslatesAutoresizingMaskIntoConstraints:0];
    r34 = [(id)r32 setAlwaysBounceVertical:1];
    r35 = [(id)r32 setKeyboardDismissMode:1];
    r36 = [(id)r32 setContentInsetAdjustmentBehavior:2];
    r37 = [self view];
    r38 = [(id)r37 addSubview:r32];
    r39 = [(id)r32 topAnchor];
    r40 = [(id)r10 bottomAnchor];
    r41 = [(id)r39 constraintEqualToAnchor:r40];
    r42 = [(id)r32 leadingAnchor];
    r43 = [self view];
    r44 = [(id)r43 leadingAnchor];
    r45 = [(id)r42 constraintEqualToAnchor:r44];
    r46 = [(id)r32 trailingAnchor];
    r47 = [self view];
    r48 = [(id)r47 trailingAnchor];
    r49 = [(id)r46 constraintEqualToAnchor:r48];
    r50 = [(id)r32 bottomAnchor];
    r51 = [self view];
    r52 = [(id)r51 bottomAnchor];
    r53 = [(id)r50 constraintEqualToAnchor:r52];
    r54 = [NSArray arrayWithObjects:&local_0xc0 count:4];
    r55 = [NSLayoutConstraint activateConstraints:r54];
    r56 = [self setScrollView:r32];
    r57 = [self view];
    r58 = [(id)r57 bounds];
    r59 = DY_SDK_CALL(CGRectGetWidth, r58, @selector(viewDidLoad), r32, 4);
    r60 = [[UIToolbar alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 44)];
    r61 = [(id)r60 sizeToFit];
    r62 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:5 target:0 action:0];
    r63 = [[UIBarButtonItem alloc] initWithTitle:@"完成" style:2 target:self action:@selector(di_endEdit)];
    r64 = [NSArray arrayWithObjects:&local_0xb0 count:2];
    r65 = [(id)r60 setItems:r64];
    r66 = [self setKeyboardToolbar:r60];
    r67 = NSNotificationCenter.defaultCenter;
    r68 = [(id)r67 addObserver:self selector:@selector(di_keyboardWillChange:) name:(*UIKeyboardWillShowNotification) object:0];
    r69 = NSNotificationCenter.defaultCenter;
    r70 = [(id)r69 addObserver:self selector:@selector(di_keyboardWillHide:) name:(*UIKeyboardWillHideNotification) object:0];
    r71 = [self view];
    r72 = [(id)r71 bounds];
    r73 = DY_SDK_CALL(CGRectGetWidth, r72, @selector(viewDidLoad), self, @selector(di_keyboardWillHide:));
    r74 = [self suggestionMode];
    if (!r74) goto label_0x386f74;
    r75 = [self di_addFieldWithLabel:@"建议功能名称（必填）" placeholder:@"例如：评论区快捷复制 / 液态配色自定义" initialValue:0 topY:&local_0x68 width:v6 pad:v7];
    r76 = [self setIdeaTitleField:r75];
    r77 = [self di_addFieldWithLabel:@"联系方式（选填）" placeholder:@"QQ / 微信 / TG，方便沟通细节" initialValue:0 topY:&local_0x68 width:v6 pad:v7];
    r78 = [self setContactField:r77];
    goto label_0x387088;

label_0x386f74: ;
    r79 = hook_or_fn_0x38b62c();
    r80 = hook_or_fn_0x38b6e0(r79);
    r81 = [self di_addFieldWithLabel:@"手机型号" placeholder:@"例如 iPhone 16 Pro" initialValue:r80 topY:&local_0x68 width:v6 pad:v7];
    r82 = [self setModelField:r81];
    r83 = UIDevice.currentDevice;
    r84 = [(id)r83 systemVersion];
    r85 = [NSString stringWithFormat:@"iOS %@"];
    r86 = [self di_addFieldWithLabel:@"手机系统版本" placeholder:@"例如 iOS 26.2" initialValue:r85 topY:&local_0x68 width:v6 pad:v7];
    r87 = [self setIosField:r86];
    r88 = [self di_addFieldWithLabel:@"联系方式（选填）" placeholder:@"QQ / 微信 / TG，方便联系复现" initialValue:0 topY:&local_0x68 width:v6 pad:v7];
    r89 = [self setContactField:r88];
    r90 = [[UILabel alloc] initWithFrame:CGRectMake(20, 16, d2, 20)];
    r91 = [self suggestionMode];
    r92 = [(id)r90 setText:((r91 != 0) ? @"建议详细说明（必填）" : @"Bug 详细描述（必填）")];
    r93 = [UIFont systemFontOfSize:((r91 != 0) ? @"建议详细说明（必填）" : @"Bug 详细描述（必填）") weight:@"QQ / 微信 / TG，方便联系复现"];
    r94 = [(id)r90 setFont:r93];
    r95 = [UIColor secondaryLabelColor];
    r96 = [(id)r90 setTextColor:r95];
    r97 = [(id)r32 addSubview:r90];
    r98 = [[UITextView alloc] initWithFrame:CGRectMake(16, 16, d2, 136)];
    r99 = [UIFont systemFontOfSize:15];
    r100 = [(id)r98 setFont:r99];
    r101 = [UIColor labelColor];
    r102 = [(id)r98 setTextColor:r101];
    r103 = [UIColor secondarySystemGroupedBackgroundColor];
    r104 = [(id)r98 setBackgroundColor:r103];
    r105 = [(id)r98 layer];
    r106 = [(id)r105 setCornerRadius:12];
    r107 = [(id)r98 setTextContainerInset:r103];
    r108 = [(id)r98 setDelegate:self];
    r109 = [self keyboardToolbar];
    r110 = [(id)r98 setInputAccessoryView:r109];
    r111 = [(id)r32 addSubview:r98];
    r112 = [self setDescTextView:r98];
    r113 = [[UILabel alloc] initWithFrame:CGRectMake(15, 12, (d9 + -30), 44)];
    r114 = [self suggestionMode];
    tmp115 = ((r114 != 0) ? @"请详细描述你想要的新功能、使用场景或期待的交互效果" : @"请描述具体异常现象与操作步骤（例如：在哪个页面、开启了什么功能后出现）");
    r116 = [(id)r113 setText:tmp115];
    r117 = [UIFont systemFontOfSize:14.5];
    r118 = [(id)r113 setFont:r117];
    r119 = [UIColor placeholderTextColor];
    r120 = [(id)r113 setTextColor:r119];
    r121 = [(id)r113 setNumberOfLines:0];
    r122 = [(id)r98 addSubview:r113];
    r123 = [self setPlaceholderLabel:r113];
    r124 = [[UILabel alloc] initWithFrame:CGRectMake(20, 148, (d9 + -30), 20)];
    r125 = [self suggestionMode];
    tmp126 = ((r125 != 0) ? @"上传参考截图 / 录屏（选填，最多 6 个，单文件 ≤ 50MB）" : @"上传截图 / 录屏 / 文件（选填，最多 6 个，单文件 ≤ 50MB）");
    r127 = [(id)r124 setText:tmp126];
    r128 = [UIFont systemFontOfSize:tmp126 weight:@"QQ / 微信 / TG，方便联系复现"];
    r129 = [(id)r124 setFont:r128];
    r130 = [UIColor secondaryLabelColor];
    r131 = [(id)r124 setTextColor:r130];
    r132 = [(id)r32 addSubview:r124];
    r133 = [self setAttachTitleLabel:r124];
    r134 = [self di_makeOutlineButtonWithTitle:@" 添加图片 / 视频" symbol:@"photo.on.rectangle.angled"];
    r135 = [(id)r134 setFrame:CGRectMake(16, 0.5, (d9 + -30), 20)];
    r136 = [(id)r134 addTarget:self action:@selector(di_pickMedia) forControlEvents:64];
    r137 = [(id)r32 addSubview:r134];
    r138 = [self setAddMediaBtn:r134];
    r139 = [self suggestionMode];
    r140 = [self di_makeOutlineButtonWithTitle:((r139 != 0) ? @" 添加参考文件" : @" 添加文件 / 调试包") symbol:@"doc.badge.plus"];
    r141 = [(id)r140 setFrame:CGRectMake(((24 + 16) + 10), 0.5, ((d9 - 24) + -10), 20)];
    r142 = [(id)r140 addTarget:self action:@selector(di_pickFiles) forControlEvents:64];
    r143 = [(id)r32 addSubview:r140];
    r144 = [self setAddFileBtn:r140];
    r145 = [self suggestionMode];
    if ((r145 & 1)) goto label_0x3876bc;
    r146 = [UIFont systemFontOfSize:r140 weight:@selector(di_pickFiles)];
    r147 = [[NSMutableParagraphStyle alloc] init];
    r148 = [(id)r147 setLineSpacing:r140];
    r149 = [UIColor labelColor];
    r150 = [NSDictionary dictionaryWithObjects:&local_0x98 forKeys:&local_0x80 count:3];
    r151 = [[NSAttributedString alloc] initWithString:@"如果遇到闪退，请打开手机「设置」搜索「分析日志」，再搜索 Aweme 找到最新日期的 .ips 文件（注意是 .ips），然后点击上方「添加文件 / 调试包」提交此文件。" attributes:r150];
    r152 = [(id)r151 boundingRectWithSize:3 options:0 context:3];
    r153 = [[UIView alloc] initWithFrame:CGRectMake(16, 56, ((d9 - 24) + -10), 20)];
    r154 = [UIColor secondarySystemGroupedBackgroundColor];
    r155 = [(id)r153 setBackgroundColor:r154];
    r156 = [(id)r153 layer];
    r157 = [(id)r156 setCornerRadius:12];
    r158 = [(id)r153 layer];
    r159 = [(id)r158 setBorderWidth:0.7];
    r160 = [UIColor separatorColor];
    r161 = [(id)r160 colorWithAlphaComponent:r154];
    r162 = [(id)r161 CGColor];
    r163 = [(id)r153 layer];
    r164 = [(id)r163 setBorderColor:r162];
    r165 = [[UIImageView alloc] initWithFrame:CGRectMake(12, 13, 18, 18)];
    r166 = [UIColor labelColor];
    r167 = [(id)r165 setTintColor:r166];
    r168 = [(id)r165 setContentMode:1];
    r169 = [UIImage systemImageNamed:@"doc.text.magnifyingglass"];
    r170 = [(id)r165 setImage:r169];
    r171 = [(id)r153 addSubview:r165];
    r172 = [[UILabel alloc] initWithFrame:CGRectMake(36, 10, (d9 + -46), (24 + -20))];
    r173 = [(id)r172 setNumberOfLines:0];
    r174 = [(id)r172 setAttributedText:r151];
    r175 = [(id)r153 addSubview:r172];
    r176 = [(id)r32 addSubview:r153];
    r177 = [self setCrashLogTipCard:r153];

label_0x3876bc: ;
    r178 = [self setAttachListTopY:v2];
    r179 = [[UIView alloc] initWithFrame:CGRectMake(0.0, d1, d2, 0.0)];
    r180 = [self setAttachmentsContainer:r179];
    r181 = [self attachmentsContainer];
    r182 = [(id)r32 addSubview:r181];
    r183 = [[UILabel alloc] initWithFrame:CGRectMake(20, d1, d2, 52)];
    r184 = [self suggestionMode];
    tmp185 = ((r184 != 0) ? @"你的功能建议将直接上传至后台，作者会定期查阅并在后续版本中评估实现。" : @"提交时将自动附带：当前已开启的插件功能开关、抖音与插件版本号、屏幕与深浅色状态（绝不包含密码、令牌或聊天隐私），用于快速定位修复。");
    r186 = [(id)r183 setText:tmp185];
    r187 = [UIFont systemFontOfSize:12];
    r188 = [(id)r183 setFont:r187];
    r189 = [UIColor secondaryLabelColor];
    r190 = [(id)r183 setTextColor:r189];
    r191 = [(id)r183 setNumberOfLines:0];
    r192 = [(id)r32 addSubview:r183];
    r193 = [self setTipLabel:r183];
    r194 = [UIButton buttonWithType:1];
    r195 = [(id)r194 setFrame:CGRectMake(16, (12 + 60), d2, 48)];
    r196 = [UIColor colorWithDynamicProvider:__global_block_0x38ccf8];
    r197 = [(id)r194 setBackgroundColor:r196];
    r198 = [self suggestionMode];
    r199 = [(id)r194 setTitle:((r198 != 0) ? @"提交功能建议" : @"提交反馈") forState:0];
    r200 = [UIColor colorWithDynamicProvider:__global_block_0x38ccbc];
    r201 = [(id)r194 setTitleColor:r200 forState:0];
    r202 = [UIFont systemFontOfSize:r200 weight:0];
    r203 = [(id)r194 titleLabel];
    r204 = [(id)r203 setFont:r202];
    r205 = [(id)r194 layer];
    r206 = [(id)r205 setCornerRadius:12];
    r207 = [(id)r194 addTarget:self action:@selector(di_submit) forControlEvents:64];
    r208 = [(id)r32 addSubview:r194];
    r209 = [self setSubmitBtn:r194];
    r210 = [[UIView alloc] initWithFrame:CGRectMake(0.0, (12 + 124), d2, 10)];
    r211 = [self setHistoryContainer:r210];
    r212 = [self historyContainer];
    r213 = [(id)r32 addSubview:r212];
    r214 = [self di_reloadAttachmentsAndLayout];
    r215 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(di_endEdit)];
    r216 = [(id)r215 setCancelsTouchesInView:0];
    r217 = [(id)r32 addGestureRecognizer:r215];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x387940;
    return;

label_0x387940: ;

label_0x387088: ;
    return;
}

// [0x387944..0x387af0]
- (id)di_makeOutlineButtonWithTitle:(id)title symbol:(id)symbol {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = [UIButton buttonWithType:1];
    r2 = [UIColor secondarySystemGroupedBackgroundColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor labelColor];
    r5 = [(id)r1 setTintColor:r4];
    r6 = [UIColor labelColor];
    r7 = [(id)r1 setTitleColor:r6 forState:0];
    r8 = [(id)r1 setTitle:title forState:0];
    r9 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:0];
    r10 = [UIImage systemImageNamed:symbol withConfiguration:r9];
    r11 = [(id)r1 setImage:r10 forState:0];
    r12 = [UIFont systemFontOfSize:r10 weight:0];
    r13 = [(id)r1 titleLabel];
    r14 = [(id)r13 setFont:r12];
    r15 = [(id)r1 layer];
    r16 = [(id)r15 setCornerRadius:10];
    r17 = [(id)r1 layer];
    r18 = [(id)r17 setBorderWidth:0.7];
    r19 = [UIColor separatorColor];
    r20 = [(id)r19 colorWithAlphaComponent:r12];
    r21 = [(id)r20 CGColor];
    r22 = [(id)r1 layer];
    r23 = [(id)r22 setBorderColor:r21];
    return r1;
}

// [0x387af0..0x387c64]
- (void)di_pickMedia {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [self submitting];
    if ((r1 & 1)) goto label_0x387c50;
    r2 = [self view];
    r3 = [(id)r2 endEditing:1];
    r4 = [self attachments];
    r5 = [(id)r4 count];
    if (r5 < 6) goto label_0x387b7c;
    r6 = [self view];
    r7 = hook_or_fn_0x38aae8(r6, @"最多上传 6 个附件", 3, @"exclamationmark.circle.fill");
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x387c60;
    return;

label_0x387b7c: ;
    r8 = [[PHPickerConfiguration alloc] init];
    r9 = [(id)r6 attachments];
    r10 = [(id)r9 count];
    r11 = [(id)r8 setSelectionLimit:(6 - r10)];
    r12 = [PHPickerFilter imagesFilter];
    r13 = [PHPickerFilter videosFilter];
    r14 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r15 = [PHPickerFilter anyFilterMatchingSubfilters:r14];
    r16 = [(id)r8 setFilter:r15];
    r17 = [(id)r8 setPreferredAssetRepresentationMode:1];
    r18 = [[PHPickerViewController alloc] initWithConfiguration:r8];
    r19 = [(id)r18 setDelegate:r6];
    r20 = [(id)r6 presentViewController:r18 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x387c60;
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
    r1 = [self submitting];
    if ((r1 & 1)) goto label_0x387d4c;
    r2 = [self view];
    r3 = [(id)r2 endEditing:1];
    r4 = [self attachments];
    r5 = [(id)r4 count];
    if (r5 < 6) goto label_0x387cf4;
    r6 = [self view];
    r7 = hook_or_fn_0x38aae8(r6, @"最多上传 6 个附件", 3, @"exclamationmark.circle.fill");
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x387d5c;
    return;

label_0x387cf4: ;
    r8 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r9 = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:r8 asCopy:1];
    r10 = [(id)r9 setAllowsMultipleSelection:1];
    r11 = [(id)r9 setDelegate:r6];
    r12 = [(id)r6 presentViewController:r9 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x387d5c;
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
    r1 = [di_appendAttachment filePath];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x387e54;
    r3 = [self attachments];
    r4 = [(id)r3 count];
    if (r4 < 6) goto label_0x387de4;
    r5 = [NSFileManager defaultManager];
    r6 = [di_appendAttachment filePath];
    r7 = [(id)r5 removeItemAtPath:r6 error:0];
    goto label_0x387e50;
    r8 = [di_appendAttachment fileSize];
    if (!r8) goto label_0x387e00;
    r9 = [di_appendAttachment fileSize];
    if (r9 < 0x3200001) goto label_0x387e60;
    r10 = [NSFileManager defaultManager];
    r11 = [di_appendAttachment filePath];
    r12 = [(id)r10 removeItemAtPath:r11 error:0];
    r13 = [(id)r5 view];
    r14 = hook_or_fn_0x38aae8(r13, @"单个附件大小不能超过 50MB", 3, @"exclamationmark.circle.fill");

label_0x387e54: ;
    return;

label_0x387e60: ;
    r15 = [(id)r13 attachments];
    r16 = [(id)r15 addObject:di_appendAttachment];
    r17 = [(id)r13 di_reloadAttachmentsAndLayout];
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
    r1 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, di_importImage, suggestedName);
    r2 = DY_SDK_CALL(dispatch_async, r1, &local_0x8, di_importImage, suggestedName);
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
    r1 = [di_importFileURL startAccessingSecurityScopedResource];
    r2 = [di_importFileURL lastPathComponent];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x387f58;
    r4 = [di_importFileURL lastPathComponent];
    goto label_0x387f60;

label_0x387f58: ;
    r5 = [@"file.bin" pathExtension];
    r6 = [(id)r5 lowercaseString];
    r7 = [(id)r6 length];
    if (r7) goto label_0x387fa0;

label_0x387fa0: ;
    r8 = [NSUUID UUID];
    r9 = [(id)r8 UUIDString];
    r10 = [(id)r9 substringToIndex:8];
    r11 = [NSString stringWithFormat:@"att_%@.%@"];
    r12 = hook_or_fn_0x38c8bc(r8, @"att_%@.%@");
    r13 = [(id)r12 stringByAppendingPathComponent:r11];
    r14 = [NSFileManager defaultManager];
    r15 = [(id)r14 removeItemAtPath:r13 error:0];
    r16 = [NSFileManager defaultManager];
    r17 = [NSURL fileURLWithPath:r13];
    r18 = [(id)r16 copyItemAtURL:di_importFileURL toURL:r17 error:&local_0x58];
    if (!r1) goto label_0x3880ac;
    r19 = [di_importFileURL stopAccessingSecurityScopedResource];

label_0x3880ac: ;
    if (!(r18 & 1)) goto label_0x38813c;
    r20 = [NSFileManager defaultManager];
    r21 = [(id)r20 attributesOfItemAtPath:r13 error:0];
    r22 = [(id)r21 fileSize];
    if ((r22 + -52428801) hi -52428801) goto label_0x388170;
    r23 = [NSFileManager defaultManager];
    r24 = [(id)r23 removeItemAtPath:r13 error:0];
    r25 = [self view];
    goto label_0x388164;

label_0x38813c: ;
    r26 = [self view];

label_0x388164: ;
    r27 = hook_or_fn_0x38aae8();
    goto label_0x3882a0;
    r28 = forceKind.length;
    if (r28) goto label_0x3881cc;
    r29 = [@[@"jpg", @"jpeg", @"png", @"gif", @"webp", @"heic"] containsObject:@"bin"];
    if (!r29) goto label_0x3881a4;
    goto label_0x3881cc;

label_0x3881a4: ;
    r30 = [@[@"mp4", @"mov", @"m4v", @"flv", @"mkv", @"webm"] containsObject:@"bin"];

label_0x3881cc: ;
    r31 = [((r30 != 0) ? @"video" : @"file") isEqualToString:@"image"];
    if (!r31) goto label_0x38820c;
    r32 = [UIImage imageWithContentsOfFile:r13];
    r33 = hook_or_fn_0x38ca18(r32, r13);
    goto label_0x388238;

label_0x38820c: ;
    r34 = [((r30 != 0) ? @"video" : @"file") isEqualToString:@"video"];
    if (!r34) goto label_0x388234;
    r35 = hook_or_fn_0x38c918(r13, @"video");
    goto label_0x388238;

label_0x388234: ;
    r36 = [DIFeedbackAttachment new];
    r37 = [(id)r36 setKind:((r30 != 0) ? @"video" : @"file")];
    r38 = [(id)r36 setFilePath:r13];
    r39 = [(id)r36 setOrigName:@"file.bin"];
    r40 = [(id)r36 setFileSize:r22];
    r41 = [(id)r36 setThumb:0];
    r42 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x28, 0);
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
    r1 = [picker dismissViewControllerAnimated:1 completion:0];
    r2 = didFinishPicking.count;
    if (!r2) goto label_0x388570;
    *(v29 - 0xf8) = /* weak */ self;
    r3 = [didFinishPicking countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x388568;

label_0x388374: ;

label_0x388378: ;
    if ((*v8) == (*v11)) goto label_0x388388;
    r4 = DY_SDK_CALL(objc_enumerationMutation, didFinishPicking);

label_0x388388: ;
    r5 = [v8[0] itemProvider];
    r6 = [(id)r5 suggestedName];
    r7 = [(*UTTypeMovie) identifier];
    r8 = [(id)r5 hasItemConformingToTypeIdentifier:r7];
    if (!r8) goto label_0x388444;
    r9 = [(*UTTypeMovie) identifier];
    r10 = [(id)r5 loadFileRepresentationForTypeIdentifier:r9 completionHandler:&local_0x90];
    goto label_0x388538;
    r11 = [UIImage class];
    r12 = [(id)r5 canLoadObjectOfClass:r11];
    if (!r12) goto label_0x3884b4;
    r13 = [UIImage class];
    r14 = [(id)r5 loadObjectOfClass:r13 completionHandler:&local_0x60];
    goto label_0x388538;

label_0x3884b4: ;
    r15 = [(id)v0 identifier];
    r16 = [(id)r5 hasItemConformingToTypeIdentifier:r15];
    if (!r16) goto label_0x388544;
    r17 = [(id)r15 identifier];
    r18 = [(id)r5 loadFileRepresentationForTypeIdentifier:r17 completionHandler:&local_0x30];

label_0x388538: ;
    if ((0 + 1) < r3) goto label_0x388378;
    r19 = [didFinishPicking countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf0) count:16];
    if (r19) goto label_0x388374;
    if ((*stack_chk_guard) != v8) goto label_0x38858c;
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
    r1 = [imagePickerController dismissViewControllerAnimated:1 completion:0];
    r2 = [didFinishPickingMediaWithInfo objectForKeyedSubscript:(*UIImagePickerControllerMediaURL)];
    if (!r2) goto label_0x388634;
    r3 = [self di_importFileURL:r2 forceKind:@"video"];
    goto label_0x388664;
    r4 = [didFinishPickingMediaWithInfo objectForKeyedSubscript:(*UIImagePickerControllerOriginalImage)];
    if (!r4) goto label_0x388660;
    r5 = [self di_importImage:r4 suggestedName:@"photo.jpg"];
    return;

label_0x388634: ;
label_0x388660: ;
label_0x388664: ;
    return;
}

// [0x388674..0x38867c]
- (void)imagePickerControllerDidCancel:(id)imagePickerControllerDidCancel {
    [imagePickerControllerDidCancel dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x38867c..0x388718]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [didPickDocumentsAtURLs countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x3886fc;

label_0x3886ac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3886bc;
    r2 = DY_SDK_CALL(objc_enumerationMutation, didPickDocumentsAtURLs);
    r3 = [self attachments];
    r4 = [(id)r3 count];
    if (r4 hi 5) goto label_0x3886fc;
    r5 = [self di_importFileURL:(*v8)[0] forceKind:0];
    if ((0 + 1) < r1) goto label_0x3886b0;
    r6 = [didPickDocumentsAtURLs countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x3886ac;
    if ((*stack_chk_guard) != (*v8)) goto label_0x388714;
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
    r1 = [self submitting];
    if ((r1 & 1)) goto label_0x3887fc;
    r2 = [di_removeAttachmentAt tag];
    if (((r2 >> 63) & 1)) goto label_0x3887fc;
    r3 = [self attachments];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x3887fc;
    r5 = [self attachments];
    r6 = [(id)r5 objectAtIndexedSubscript:r2];
    r7 = [(id)r6 filePath];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x3887d4;
    r9 = [NSFileManager defaultManager];
    r10 = [(id)r6 filePath];
    r11 = [(id)r9 removeItemAtPath:r10 error:0];

label_0x3887d4: ;
    r12 = [self attachments];
    r13 = [(id)r12 removeObjectAtIndex:r2];
    r14 = [self di_reloadAttachmentsAndLayout];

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
    r1 = [self attachmentsContainer];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r4) goto label_0x388890;

label_0x388860: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x388870;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x388870: ;
    r6 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r4) goto label_0x388864;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r7) goto label_0x388860;
    r8 = [self view];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, &local_0x40, &local_0x80);

label_0x388928: ;
    r11 = [self attachments];
    r12 = [(id)r11 count];
    if (0 >= r12) goto label_0x388ea0;
    r13 = [self attachments];
    r14 = [(id)r13 objectAtIndexedSubscript:0];
    r15 = [[UIView alloc] initWithFrame:CGRectMake(16, d1, d2, 54)];
    r16 = [UIColor secondarySystemGroupedBackgroundColor];
    r17 = [(id)r15 setBackgroundColor:r16];
    r18 = [(id)r15 layer];
    r19 = [(id)r18 setCornerRadius:10];
    r20 = [[UIImageView alloc] initWithFrame:CGRectMake(8, 7, 40, 54)];
    r21 = [(id)r20 layer];
    r22 = [(id)r21 setCornerRadius:8];
    r23 = [(id)r20 setClipsToBounds:1];
    r24 = [UIColor tertiarySystemFillColor];
    r25 = [(id)r24 colorWithAlphaComponent:1];
    r26 = [(id)r20 setBackgroundColor:r25];
    r27 = [(id)r14 thumb];
    if (!r27) goto label_0x388a68;
    r28 = [(id)r20 setContentMode:2];
    r29 = [(id)r14 thumb];
    r30 = [(id)r20 setImage:r29];
    goto label_0x388b0c;
    r31 = [(id)r30 setContentMode:4];
    r32 = [UIColor labelColor];
    r33 = [(id)r20 setTintColor:r32];
    r34 = [(id)r14 kind];
    r35 = [(id)r34 isEqualToString:@"video"];
    if ((r35 & 1)) goto label_0x388ae8;
    r36 = [(id)r14 kind];
    r37 = [(id)r36 isEqualToString:@"image"];
    r38 = [UIImage systemImageNamed:((r37 != 0) ? @"photo.fill" : @"doc.zipper")];
    r39 = [(id)r20 setImage:r38];
    r40 = [(id)r15 addSubview:r20];
    r41 = [(id)r14 kind];
    r42 = [(id)r41 isEqualToString:@"video"];
    if (!r42) goto label_0x388bec;
    r43 = [[UILabel alloc] initWithFrame:CGRectMake(2, 24, 36, 14)];
    r44 = [(id)r43 setText:@"视频"];
    r45 = [(id)r43 setTextAlignment:1];
    r46 = [UIFont systemFontOfSize:1 weight:v3];
    r47 = [(id)r43 setFont:r46];
    r48 = [UIColor whiteColor];
    r49 = [(id)r43 setTextColor:r48];
    r50 = [UIColor colorWithWhite:r48 alpha:v3];
    r51 = [(id)r43 setBackgroundColor:r50];
    r52 = [(id)r43 layer];
    r53 = [(id)r52 setCornerRadius:4];
    r54 = [(id)r43 setClipsToBounds:1];
    r55 = [(id)r20 addSubview:r43];
    r56 = [[UILabel alloc] initWithFrame:CGRectMake(4, 9, 36, 18)];
    r57 = [(id)r14 origName];
    r58 = [(id)r56 setText:((r57 == 0) ? @"附件" : r57)];
    r59 = [UIFont systemFontOfSize:((r57 == 0) ? @"附件" : r57) weight:v3];
    r60 = [(id)r56 setFont:r59];
    r61 = [UIColor labelColor];
    r62 = [(id)r56 setTextColor:r61];
    r63 = [(id)r56 setLineBreakMode:5];
    r64 = [(id)r15 addSubview:r56];
    r65 = [(id)r14 kind];
    r66 = [(id)r65 isEqualToString:@"image"];
    if ((r66 & 1)) goto label_0x388ccc;
    r67 = [(id)r14 kind];
    r68 = [(id)r67 isEqualToString:@"video"];
    r69 = [[UILabel alloc] initWithFrame:CGRectMake(13.5, 29, 36, 16)];
    r70 = [(id)r14 fileSize];
    if (r70 < 0x100000) goto label_0x388d1c;
    goto label_0x388d50;

label_0x388d1c: ;
    if (v0 < 0x400) goto label_0x388d40;
    goto label_0x388d50;

label_0x388d40: ;

label_0x388d50: ;
    r71 = [(id)v0 stringWithFormat:v2];
    r72 = [NSString stringWithFormat:@"%@ · %@"];
    r73 = [(id)r69 setText:r72];
    r74 = [UIFont systemFontOfSize:12];
    r75 = [(id)r69 setFont:r74];
    r76 = [UIColor secondaryLabelColor];
    r77 = [(id)r69 setTextColor:r76];
    r78 = [(id)r15 addSubview:r69];
    r79 = [UIButton buttonWithType:1];
    r80 = [(id)r79 setFrame:CGRectMake(12, 11, d2, d3)];
    r81 = [(id)r79 setTag:0];
    r82 = [UIColor secondaryLabelColor];
    r83 = [(id)r79 setTintColor:r82];
    r84 = [UIImage systemImageNamed:@"xmark.circle.fill"];
    r85 = [(id)r79 setImage:r84 forState:0];
    r86 = [(id)r79 addTarget:@selector(iconOnlyMode) action:0 forControlEvents:64];
    r87 = [(id)r15 addSubview:r79];
    r88 = [@selector(iconOnlyMode) attachmentsContainer];
    r89 = [(id)r88 addSubview:r15];
    goto label_0x388928;

label_0x388ea0: ;
    r90 = [@selector(iconOnlyMode) attachListTopY];
    r91 = [@selector(iconOnlyMode) attachmentsContainer];
    r92 = [(id)r91 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r93 = [@selector(iconOnlyMode) attachListTopY];
    r94 = [@selector(iconOnlyMode) tipLabel];
    r95 = [(id)r94 setFrame:CGRectMake(20, (d10 + 4), 2, 52)];
    r96 = [@selector(iconOnlyMode) submitBtn];
    r97 = [(id)r96 setFrame:CGRectMake(16, (d10 + 4), 2, 48)];
    r98 = [@selector(iconOnlyMode) historyContainer];
    r99 = [(id)r98 frame];
    r100 = DY_SDK_CALL(CGRectGetHeight, r99);
    r101 = [@selector(iconOnlyMode) historyContainer];
    r102 = [(id)r101 setFrame:CGRectMake(0.0, (d10 + 4), 2, 48)];
    r103 = [@selector(iconOnlyMode) di_reloadHistoryUI];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x388f9c;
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
    r1 = [self suggestionMode];
    return ((r1 != 0) ? @"DYInsFeatureSuggestionHistory_v1" : @"DYInsBugFeedbackHistory_v1");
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
    r1 = [self historyContainer];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:&local_0xd0 count:16];
    if (!r4) goto label_0x389060;

label_0x389030: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x389040;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x389040: ;
    r6 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r4) goto label_0x389034;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x90 objects:&local_0xd0 count:16];
    if (r7) goto label_0x389030;
    r8 = [self view];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, &local_0x90, &local_0xd0);
    r11 = [self di_historyKey];
    r12 = hook_or_fn_0x38bdcc(r11, &local_0x90, &local_0xd0);
    r13 = [[UILabel alloc] initWithFrame:CGRectMake(20, 0.0, ((d10 + -32) + -88), 22)];
    r14 = [self suggestionMode];
    r15 = [(id)r12 count];
    r16 = [NSString stringWithFormat:@"%@（%lu 条）"];
    r17 = [(id)r13 setText:r16];
    r18 = [UIFont systemFontOfSize:r16 weight:&local_0xd0];
    r19 = [(id)r13 setFont:r18];
    r20 = [UIColor secondaryLabelColor];
    r21 = [(id)r13 setTextColor:r20];
    r22 = [self historyContainer];
    r23 = [(id)r22 addSubview:r13];
    r24 = [(id)r12 count];
    if (!r24) goto label_0x389270;
    r25 = [UIButton buttonWithType:1];
    r26 = [(id)r25 setFrame:CGRectMake(((d10 + -16) + -72), -2, 72, 26)];
    r27 = [(id)r25 setTitle:@"清空记录" forState:0];
    r28 = [UIColor systemRedColor];
    r29 = [(id)r25 setTitleColor:r28 forState:0];
    r30 = [UIFont systemFontOfSize:r28 weight:0];
    r31 = [(id)r25 titleLabel];
    r32 = [(id)r31 setFont:r30];
    r33 = [(id)r25 setContentHorizontalAlignment:2];
    r34 = [(id)r25 addTarget:self action:@selector(di_clearAllHistory) forControlEvents:64];
    r35 = [self historyContainer];
    r36 = [(id)r35 addSubview:r25];
    r37 = [(id)r12 count];
    if (!r37) goto label_0x3897ac;
    r38 = [(id)r12 count];
    if (0 >= r38) goto label_0x3897a4;
    r39 = [(id)r12 objectAtIndexedSubscript:0];
    r40 = [(id)r39 objectForKeyedSubscript:@"id"];
    r41 = [NSString class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r41, @"id", @selector(di_clearAllHistory));
    if (!(r42 & 1)) goto label_0x389348;
    r43 = [(id)r39 objectForKeyedSubscript:@"id"];

label_0x389348: ;
    r44 = [(id)r39 objectForKeyedSubscript:@"time"];
    r45 = [NSString class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45, @"time");
    if (!(r46 & 1)) goto label_0x389394;
    r47 = [(id)r39 objectForKeyedSubscript:@"time"];
    r48 = [(id)r39 objectForKeyedSubscript:@"model"];
    r49 = [NSString class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r49, @"model");
    if (!(r50 & 1)) goto label_0x3893dc;
    r51 = [(id)r39 objectForKeyedSubscript:@"model"];
    r52 = [(id)r39 objectForKeyedSubscript:@"ios"];
    r53 = [NSString class];
    r54 = DY_SDK_CALL(objc_opt_isKindOfClass, r52, r53, @"ios");
    if (!(r54 & 1)) goto label_0x389424;
    r55 = [(id)r39 objectForKeyedSubscript:@"ios"];

label_0x389424: ;
    r56 = [(id)r39 objectForKeyedSubscript:@"desc"];
    r57 = [NSString class];
    r58 = DY_SDK_CALL(objc_opt_isKindOfClass, r56, r57, @"desc");
    if (!(r58 & 1)) goto label_0x389470;
    r59 = [(id)r39 objectForKeyedSubscript:@"desc"];
    r60 = [(id)r39 objectForKeyedSubscript:@"att"];
    r61 = DY_SDK_CALL(objc_opt_respondsToSelector, r60, r57, @"att");
    if (!(r61 & 1)) goto label_0x3894ac;
    r62 = [(id)r39 objectForKeyedSubscript:@"att"];
    r63 = [(id)r62 integerValue];
    goto label_0x3894b0;

label_0x3894ac: ;
    r64 = [[UIView alloc] initWithFrame:CGRectMake(16, d1, d2, d3)];
    r65 = [UIColor secondarySystemGroupedBackgroundColor];
    r66 = [(id)r64 setBackgroundColor:r65];
    r67 = [(id)r64 layer];
    r68 = [(id)r67 setCornerRadius:12];
    r69 = [[UILabel alloc] initWithFrame:CGRectMake(12, 10, d2, 18)];
    if (0 < 1) goto label_0x38953c;
    r70 = [NSString stringWithFormat:@" · %ld 附件"];

label_0x38953c: ;
    r71 = [(id)r51 length];
    r72 = [NSString stringWithFormat:@"%@  ·  %@  %@%@"];
    r73 = [(id)r69 setText:r72];
    r74 = [UIFont systemFontOfSize:r72 weight:v3];
    r75 = [(id)r69 setFont:r74];
    r76 = [UIColor secondaryLabelColor];
    r77 = [(id)r69 setTextColor:r76];
    r78 = [(id)r64 addSubview:r69];
    r79 = [[UILabel alloc] initWithFrame:CGRectMake(12, 31, d2, d3)];
    r80 = [(id)r79 setText:r59];
    r81 = [UIFont systemFontOfSize:14];
    r82 = [(id)r79 setFont:r81];
    r83 = [UIColor labelColor];
    r84 = [(id)r79 setTextColor:r83];
    r85 = [(id)r79 setNumberOfLines:2];
    r86 = [(id)r64 addSubview:r79];
    r87 = [UIButton buttonWithType:1];
    r88 = [(id)r87 setFrame:CGRectMake(14, 23, d2, 30)];
    r89 = [(id)r87 setTag:0];
    r90 = [(id)r87 setTitle:@"删除" forState:0];
    r91 = [UIColor systemRedColor];
    r92 = [(id)r87 setTitleColor:r91 forState:0];
    r93 = [UIFont systemFontOfSize:r91 weight:0];
    r94 = [(id)r87 titleLabel];
    r95 = [(id)r94 setFont:r93];
    r96 = [UIColor systemRedColor];
    r97 = [(id)r96 colorWithAlphaComponent:r93];
    r98 = [(id)r87 setBackgroundColor:r97];
    r99 = [(id)r87 layer];
    r100 = [(id)r99 setCornerRadius:8];
    r101 = [(id)r87 addTarget:r97 action:0 forControlEvents:64];
    r102 = [(id)r64 addSubview:r87];
    r103 = [(id)r97 historyContainer];
    r104 = [(id)r103 addSubview:r64];
    goto label_0x3892dc;

label_0x3897a4: ;
    goto label_0x389870;

label_0x3897ac: ;
    r105 = [[(id)g_data_0x7bc880 alloc] initWithFrame:CGRectMake(16, 28, d2, 44)];
    r106 = [(id)r105 setText:@"暂无提交记录"];
    r107 = [(id)r105 setTextAlignment:1];
    r108 = [r87[0xc20] systemFontOfSize:13.5];
    r109 = [(id)r105 setFont:r108];
    r110 = [r39[0xbb0] tertiaryLabelColor];
    r111 = [(id)r105 setTextColor:r110];
    r112 = [r39[0xbb0] secondarySystemGroupedBackgroundColor];
    r113 = [(id)r105 setBackgroundColor:r112];
    r114 = [(id)r105 layer];
    r115 = [(id)r114 setCornerRadius:12];
    r116 = [(id)r105 setClipsToBounds:1];
    r117 = [(id)r97 historyContainer];
    r118 = [(id)r117 addSubview:r105];

label_0x389870: ;
    r119 = [(id)r97 historyContainer];
    r120 = [(id)r119 frame];
    r121 = DY_SDK_CALL(CGRectGetMinY, r120);
    r122 = [(id)r97 historyContainer];
    r123 = [(id)r122 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r124 = [(id)r97 scrollView];
    r125 = [(id)r124 setContentSize:v2];
    if ((*stack_chk_guard) != 0x4040000000000000) goto label_0x3898f8;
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
    r1 = [self di_historyKey];
    r2 = hook_or_fn_0x38bdcc(r1, di_deleteHistoryAt);
    r3 = [di_deleteHistoryAt tag];
    if (((r3 >> 63) & 1)) goto label_0x3899b0;
    r4 = [(id)r2 count];
    if (r3 >= r4) goto label_0x3899b0;
    r5 = [(id)r2 removeObjectAtIndex:r3];
    r6 = [self di_historyKey];
    r7 = hook_or_fn_0x38beb0(r6, r2, r3);
    r8 = [self di_reloadHistoryUI];
    r9 = [self view];
    r10 = hook_or_fn_0x38aae8(r9, @"已删除该条记录", 1, @"trash.fill");

label_0x3899b0: ;
    return;
}

// [0x3899bc..0x389aac]
- (void)di_clearAllHistory {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    DYVal stack_chk_guard;
    r1 = [self suggestionMode];
    r2 = [DAIInsDialogAction actionWithTitle:@"清空" style:2 handler:&local_0x0];
    r3 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r4 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r5 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"trash" title:((r1 != 0) ? @"清空建议记录" : @"清空反馈记录") message:@"仅删除本机显示的记录，不影响后台已收到的提交。" actions:r4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x389aa8;
    return;

label_0x389aa8: ;
    return;
}

// [0x389aac..0x389cbc]
- (id)di_addFieldWithLabel:(id)label placeholder:(id)placeholder initialValue:(id)initialValue topY:(double *)topY width:(double)width pad:(double)pad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    double d8 = 0.0, d9 = 0.0;
    r1 = [[UILabel alloc] initWithFrame:CGRectMake((d9 + 4), (*topY), (d8 + -8), 20)];
    r2 = [(id)r1 setText:label];
    r3 = [UIFont systemFontOfSize:label weight:placeholder];
    r4 = [(id)r1 setFont:r3];
    r5 = [UIColor secondaryLabelColor];
    r6 = [(id)r1 setTextColor:r5];
    r7 = [self scrollView];
    r8 = [(id)r7 addSubview:r1];
    *topY = ((*topY) + 24);
    r9 = [[UITextField alloc] initWithFrame:CGRectMake(((*topY) + 24), (*topY), (d8 + -8), 20)];
    r10 = [UIColor secondarySystemGroupedBackgroundColor];
    r11 = [(id)r9 setBackgroundColor:r10];
    r12 = [UIColor labelColor];
    r13 = [(id)r9 setTextColor:r12];
    r14 = [UIFont systemFontOfSize:15];
    r15 = [(id)r9 setFont:r14];
    r16 = [(id)r9 setPlaceholder:placeholder];
    r17 = [(id)r9 setText:initialValue];
    r18 = [(id)r9 layer];
    r19 = [(id)r18 setCornerRadius:10];
    r20 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 12, 20)];
    r21 = [(id)r9 setLeftView:r20];
    r22 = [(id)r9 setLeftViewMode:3];
    r23 = [(id)r9 setClearButtonMode:1];
    r24 = [(id)r9 setReturnKeyType:9];
    r25 = [(id)r9 setDelegate:self];
    r26 = [self keyboardToolbar];
    r27 = [(id)r9 setInputAccessoryView:r26];
    r28 = [self scrollView];
    r29 = [(id)r28 addSubview:r9];
    *topY = ((*topY) + 56);
    return r9;
}

// [0x389cbc..0x389cd4]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x389cd4..0x389dd8]
- (void)di_keyboardWillChange:(id)di_keyboardWillChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, v30;
    r1 = [di_keyboardWillChange userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r3 = [(id)r2 CGRectValue];
    r4 = [self view];
    r5 = [(id)r4 convertRect:0 fromView:v3];
    r6 = [self scrollView];
    r7 = [(id)r6 frame];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r7, v30, 0);
    r9 = DY_SDK_CALL(CGRectGetMinY, r8, v30, 0);
    r10 = [self scrollView];
    r11 = [(id)r10 contentInset];
    r12 = [self scrollView];
    r13 = [(id)r12 setContentInset:0];
    r14 = [self scrollView];
    r15 = [(id)r14 setScrollIndicatorInsets:0];
    return;
}

// [0x389dd8..0x389e60]
- (void)di_keyboardWillHide:(id)di_keyboardWillHide {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self scrollView];
    r2 = [(id)r1 contentInset];
    r3 = [self scrollView];
    r4 = [(id)r3 setContentInset:di_keyboardWillHide];
    r5 = [self scrollView];
    r6 = [(id)r5 setScrollIndicatorInsets:di_keyboardWillHide];
    return;
}

// [0x389e60..0x389eb0]
- (void)textViewDidChange:(id)textViewDidChange {
    DYVal r1, r2, r3, r4;
    r1 = [textViewDidChange text];
    r2 = [(id)r1 length];
    r3 = [self placeholderLabel];
    r4 = [(id)r3 setHidden:(r2 != 0)];
    return;
}

// [0x389eb0..0x389f08]
- (void)di_endEdit {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [self view];
    r4 = [(id)r3 window];
    r5 = [(id)r4 endEditing:1];
    return;
}

// [0x389f08..0x389f28]
- (void)di_close {
    DYVal r1;
    r1 = [self di_endEdit];
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x389f28..0x389fc4]
- (void)di_setSubmitting:(BOOL)di_setSubmitting title:(id)title {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self setSubmitting:di_setSubmitting];
    r2 = [self submitBtn];
    r3 = [(id)r2 setEnabled:di_setSubmitting];
    r4 = [self addMediaBtn];
    r5 = [(id)r4 setEnabled:di_setSubmitting];
    r6 = [self addFileBtn];
    r7 = [(id)r6 setEnabled:di_setSubmitting];
    r8 = [self submitBtn];
    r9 = [(id)r8 setTitle:((title == 0) ? @"提交反馈" : title) forState:0];
    return;
}

// [0x389fc4..0x38a2e0]
- (void)di_uploadAttachmentAtIndex:(NSUInteger)di_uploadAttachmentAtIndex deviceID:(id)deviceID collected:(id)collected completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x28;
    DYVal v1, v29, v4;
    r1 = [self attachments];
    r2 = [(id)r1 count];
    if (di_uploadAttachmentAtIndex >= r2) goto label_0x38a084;
    r3 = [self attachments];
    r4 = [(id)r3 objectAtIndexedSubscript:di_uploadAttachmentAtIndex];
    r5 = [(id)r4 uploadedMeta];
    if (!r5) goto label_0x38a090;
    r6 = [(id)r4 uploadedMeta];
    r7 = [collected addObject:r6];
    r8 = [self di_uploadAttachmentAtIndex:(di_uploadAttachmentAtIndex + 1) deviceID:deviceID collected:collected completion:completion];
    goto label_0x38a2b0;

label_0x38a084: ;
    if (!completion) goto label_0x38a2b4;
    (completion[0x10])(completion, 0);
    return;
    goto label_0x38a2b4;

label_0x38a090: ;
    r9 = [self attachments];
    r10 = [(id)r9 count];
    r11 = [NSString stringWithFormat:@"正在上传附件 (%lu/%lu)…"];
    r12 = [self di_setSubmitting:1 title:r11];
    r13 = [NSURL URLWithString:@"https://api.xxdou.icu/api/v1/client/feedback/upload"];
    r14 = [NSMutableURLRequest requestWithURL:r13 cachePolicy:1 timeoutInterval:v4];
    r15 = [(id)r14 setHTTPMethod:@"POST"];
    r16 = [(id)r14 setValue:@"application/octet-stream" forHTTPHeaderField:@"Content-Type"];
    r17 = [(id)r14 setValue:deviceID forHTTPHeaderField:@"X-Device-Id"];
    r18 = [(id)r4 origName];
    r19 = [NSCharacterSet URLQueryAllowedCharacterSet];
    r20 = [(id)r18 stringByAddingPercentEncodingWithAllowedCharacters:r19];
    r21 = [(id)r14 setValue:((r20 == 0) ? @"file.bin" : r20) forHTTPHeaderField:@"X-Filename"];
    r22 = [(id)r4 filePath];
    r23 = [NSURL fileURLWithPath:r22];
    *(v29 - 0x58) = /* weak */ self;
    r24 = [NSURLSession sharedSession];
    r25 = [(id)r24 uploadTaskWithRequest:r14 fromFile:r23 completionHandler:&local_0x28];
    r26 = [(id)r25 resume];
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
    r1 = [self submitting];
    if ((r1 & 1)) goto label_0x38a660;
    r2 = [self view];
    r3 = [(id)r2 endEditing:1];
    r4 = [self suggestionMode];
    if (!r4) goto label_0x38a390;
    r5 = [self ideaTitleField];
    r6 = [(id)r5 text];
    r7 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r8 = [(id)r6 stringByTrimmingCharactersInSet:r7];

label_0x38a390: ;
    r9 = [self descTextView];
    r10 = [(id)r9 text];
    r11 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r12 = [(id)r10 stringByTrimmingCharactersInSet:r11];
    r13 = [self suggestionMode];
    if (!r13) goto label_0x38a428;
    r14 = [((r8 == 0) ? @"" : r8) length];
    if (r14 hi 1) goto label_0x38a428;
    r15 = [self view];
    r16 = hook_or_fn_0x38aae8(r15, @"请先填写建议功能名称", 3, @"exclamationmark.circle.fill");
    goto label_0x38a654;
    r17 = [((r12 == 0) ? @"" : r12) length];
    if (r17 hi 1) goto label_0x38a474;
    r18 = [(id)r15 view];
    r19 = [(id)r15 suggestionMode];
    r20 = hook_or_fn_0x38aae8(r18, ((r19 != 0) ? @"请先填写建议详细说明" : @"请先填写 Bug 详细描述"), 3, @"exclamationmark.circle.fill");
    goto label_0x38a650;
    r21 = [(id)r15 suggestionMode];
    r22 = NSUserDefaults.standardUserDefaults;
    r23 = [(id)r22 stringForKey:@"DYInsFeedbackDeviceID"];
    r24 = [(id)r23 length];
    if (r24 < 12) goto label_0x38a4cc;
    goto label_0x38a594;
    r25 = UIDevice.currentDevice;
    r26 = [(id)r25 identifierForVendor];
    r27 = [(id)r26 UUIDString];
    r28 = [(id)r27 length];
    if (r28 hi 11) goto label_0x38a560;
    r29 = [NSUUID UUID];
    r30 = [(id)r29 UUIDString];
    r31 = [NSString stringWithFormat:@"fb_%@"];
    goto label_0x38a580;

label_0x38a560: ;
    r32 = [(id)r31 stringWithFormat:@"fb_%@"];

label_0x38a580: ;
    r33 = [(id)r22 setObject:r32 forKey:@"DYInsFeedbackDeviceID"];
    r34 = [NSMutableArray array];
    *&local_0x58 = /* weak */ r15;
    r35 = [(id)r15 di_setSubmitting:1 title:@"正在提交…"];
    r36 = [(id)r15 di_uploadAttachmentAtIndex:0 deviceID:r32 collected:r34 completion:&local_0x8];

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

// [0x38aa80..0x38aae8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
