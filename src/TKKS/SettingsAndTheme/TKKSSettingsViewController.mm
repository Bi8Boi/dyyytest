// ============================================================================
//  TKKSSettingsViewController.mm
//  Subsystem : TKKS / SettingsAndTheme
//  Hierarchy : TKKSSettingsViewController : UIViewController
//  Layout    : Binary Class @ 0x8810b0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 8 methods, 87 helper/hook funcs
//  Pref Keys : DYInsDYskinAppearanceMode, DYInsDYskinBlurIntensity, DYInsDYskinChatEnabled, DYInsDYskinChatHidePushGuide, DYInsDYskinChatHideQuickBar, DYInsDYskinChatInputMarquee, DYInsDYskinChatNicknameMarquee, DYInsDYskinChatStyle (+67 more)
//  Class Refs: DAIInsDialogAction, DAITheme, DIDYskinImagePickerHelper, DIDYskinPresetPreviewVC, NSArray, NSCharacterSet, NSMutableArray, NSString (+17 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x04e6d4..0x04e6d8]
DYVal hook_or_fn_0x04e6d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x04e6d8..0x04e6dc]
DYVal hook_or_fn_0x04e6d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(drawInRect:), arg2);
}

// [0x04e6dc..0x04e75c] // Refs: UIImage
DYVal hook_or_fn_0x04e6dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal cond;
    r1 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    r3 = hook_or_fn_0x04e5f0(((cond != 0) ? DYVal(arg1 ) : DYVal(0)), r1, arg2, arg3);
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x04e75c..0x04e7f4] // Refs: UIImage
DYVal hook_or_fn_0x04e75c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x04e79c;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    goto label_0x04e7a0;

label_0x04e79c: ;

label_0x04e7a0: ;
    r3 = hook_or_fn_0x04e5f0(0);
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;
}

// [0x04e7f4..0x04e808]
DYVal hook_or_fn_0x04e7f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x04e804;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x04e804: ;
    return v0;
}

// [0x04e808..0x04e81c]
DYVal hook_or_fn_0x04e808(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x04e818;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x04e818: ;
    return v0;
}

// [0x04e81c..0x04e820] // GlobalBlock struct @ 0x73a138
DYVal __global_block_invoke_0x04e81c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88b938 = 0;
    return g_data_0x88b938;
}

// [0x04ee68..0x04eea0]
DYVal hook_or_fn_0x04ee68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x04ee94;
    r2 = DYMsg(arg0[0x20], @selector(setPiecesQuoteZH:), arg1);
    if (!arg0[0x28]) goto label_0x04ee94;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04ee94: ;
    return arg1;
}

// [0x04eea0..0x04efec] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x04eea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x30;
    if (!arg0) goto label_0x04efd8;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), arg1, arg2, 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x30);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x0);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(arg0, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return arg3;

label_0x04efd8: ;
    return (DYVal)DYVal();
}

// [0x04efec..0x04f028]
DYVal hook_or_fn_0x04efec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), arg0[0x20]);
    r2 = DYMsg(arg1, @selector(setText:), ((arg0[0x28] == 0) ? DYVal(@"" ) : DYVal(arg0[0x28])));
    r3 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

// [0x04f028..0x04f0d0] // Refs: NSCharacterSet
DYVal hook_or_fn_0x04f028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    if (!arg0[0x28]) goto label_0x04f0c4;
    return (arg0[0x28][0x10])(arg0[0x28], ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), r4, arg3);

label_0x04f0c4: ;
    return ((r5 == 0) ? DYVal(@"" ) : DYVal(r5));
}

// [0x04f0d0..0x04f108]
DYVal hook_or_fn_0x04f0d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x04f0fc;
    r2 = DYMsg(arg0[0x20], @selector(setPiecesTitle:), arg1);
    if (!arg0[0x28]) goto label_0x04f0fc;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f0fc: ;
    return arg1;
}

// [0x04f108..0x04f138]
DYVal hook_or_fn_0x04f108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(setCoupleBondLabel:), ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)));
    if (!arg0[0x28]) goto label_0x04f130;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)), arg3);

label_0x04f130: ;
    return v0;
}

// [0x04f138..0x04f168]
DYVal hook_or_fn_0x04f138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(setDailyCustomQuote:), ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)));
    if (!arg0[0x28]) goto label_0x04f160;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)), arg3);

label_0x04f160: ;
    return v0;
}

// [0x04f168..0x04f1a0]
DYVal hook_or_fn_0x04f168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x04f194;
    r2 = DYMsg(arg0[0x20], @selector(setHabitTitle:), arg1);
    if (!arg0[0x28]) goto label_0x04f194;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f194: ;
    return arg1;
}

// [0x04f1a0..0x04f1d8]
DYVal hook_or_fn_0x04f1a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x04f1cc;
    r2 = DYMsg(arg0[0x20], @selector(setQuickNoteText:), arg1);
    if (!arg0[0x28]) goto label_0x04f1cc;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f1cc: ;
    return arg1;
}

// [0x04f1d8..0x04f214]
DYVal hook_or_fn_0x04f1d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 < 8) goto label_0x04f208;
    r2 = DYMsg(arg0[0x20], @selector(setCountdownTargetDate:), arg1);
    if (!arg0[0x28]) goto label_0x04f208;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f208: ;
    return arg1;
}

// [0x04f214..0x04f250]
DYVal hook_or_fn_0x04f214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 < 8) goto label_0x04f244;
    r2 = DYMsg(arg0[0x20], @selector(setCoupleStartDate:), arg1);
    if (!arg0[0x28]) goto label_0x04f244;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f244: ;
    return arg1;
}

// [0x04f250..0x04f29c]
DYVal hook_or_fn_0x04f250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x04f290;
    if (arg0[0x30] != 1) goto label_0x04f280;
    r2 = DYMsg(arg0[0x20], @selector(setCoupleLeftName:), arg1);
    goto label_0x04f284;

label_0x04f280: ;
    r3 = DYMsg(v0, @selector(setCoupleRightName:), v2);

label_0x04f284: ;
    if (!arg0[0x28]) goto label_0x04f290;
    return (arg0[0x28][0x10])(arg0[0x28]);

label_0x04f290: ;
    return arg1;
}

// [0x04f29c..0x04f37c] // Refs: TKKSConfig
DYVal hook_or_fn_0x04f29c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg1) goto label_0x04f370;
    r1 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"pieces_add");
    if (!r1) goto label_0x04f2e8;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(addPiecesImage:forScope:), arg1, 0);
    goto label_0x04f360;

label_0x04f2e8: ;
    r4 = DYMsg(arg0[0x20], @selector(hasPrefix:), @"pieces_add:");
    if (!r4) goto label_0x04f344;
    r5 = DYMsg(@"pieces_add:", @selector(length));
    r6 = DYMsg(arg0[0x20], @selector(substringFromIndex:), r5);
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(addPiecesImage:forScope:), arg1, r6);
    goto label_0x04f360;
    r9 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r10 = DYMsg(r9, @selector(saveNamedImage:forKey:), arg1, arg0[0x20]);
    if (!arg0[0x28]) goto label_0x04f370;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg0[0x20]);

label_0x04f370: ;
    return arg1;

label_0x04f344: ;
label_0x04f360: ;
    return (DYVal)DYVal();
}

// [0x04f37c..0x04f448] // Refs: DIDYskinImagePickerHelper, PHPickerConfiguration, PHPickerFilter, PHPickerViewController
DYVal hook_or_fn_0x04f37c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    if (!arg0) goto label_0x04f444;
    r1 = DYMsg(DYMsg(objc_getClass("DIDYskinImagePickerHelper"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setHandler:), arg1);
    g_data_0x88b938 = r1;
    r3 = DYMsg(DYMsg(objc_getClass("PHPickerConfiguration"), @selector(alloc)), @selector(init));
    r4 = DYMsg(r3, @selector(setSelectionLimit:), 1);
    r5 = DYMsg(objc_getClass("PHPickerFilter"), @selector(imagesFilter));
    r6 = DYMsg(r3, @selector(setFilter:), r5);
    r7 = DYMsg(r3, @selector(setPreferredAssetRepresentationMode:), 1);
    r8 = DYMsg(DYMsg(objc_getClass("PHPickerViewController"), @selector(alloc)), @selector(initWithConfiguration:), r3);
    r9 = DYMsg(r8, @selector(setDelegate:), r1);
    r10 = DYMsg(r8, @selector(setModalPresentationStyle:), 1);
    r11 = DYMsg(arg0, @selector(presentViewController:animated:completion:), r8, 1, 0);
    return r3;

label_0x04f444: ;
    return v0;
}

// [0x050468..0x050614] // Keys: DYInsDYskinDockGlow | Refs: NSArray, NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x050468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40, local_0x78;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r1, @selector(enabled));
    if ((r3 & 1)) goto label_0x05051c;
    r4 = DYMsg(r1, @selector(chatGlassEnabled));
    if ((r4 & 1)) goto label_0x05051c;
    r5 = DYMsg(r1, @selector(profileGlassEnabled));
    if ((r5 & 1)) goto label_0x05051c;
    r6 = DYMsg(r1, @selector(commentStyle));
    if (r6) goto label_0x05051c;
    r7 = DYMsg(r1, @selector(homeDockEnabled));
    if ((r7 & 1)) goto label_0x05051c;
    r8 = DYMsg(r1, @selector(floatingTabBarEnabled));
    if ((r8 & 1)) goto label_0x05051c;
    r9 = DYMsg(r1, @selector(userDetailStyle));
    if (r9) goto label_0x05051c;
    r10 = DYMsg(r1, @selector(profileGridGlassEnabled));
    if ((r10 & 1)) goto label_0x05051c;
    r11 = DYMsg(r1, @selector(profileGridGlowEnabled));
    if ((r11 & 1)) goto label_0x05051c;
    r12 = DYMsg(r1, @selector(sparklesEnabled));
    if ((r12 & 1)) goto label_0x05051c;
    r13 = hook_or_fn_0x45b354(r12, arg1, arg2, arg3);
    if (!(r13 & 1)) goto label_0x050550;

label_0x05051c: ;
    if (stack_chk_guard != v8) goto label_0x050610;
    return 1;
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 7);
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r15) goto label_0x050608;

label_0x0505cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0505dc;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = DYMsg(r2, @selector(boolForKey:), (*DYVal(v8))[0]);
    if ((r17 & 1)) goto label_0x050604;
    if ((0 + 1) < r15) goto label_0x0505d0;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r18) goto label_0x0505cc;
    goto label_0x050608;

label_0x050604: ;
    goto label_0x050520;

label_0x050610: ;

label_0x050520: ;
label_0x050550: ;
label_0x0505d0: ;
label_0x0505dc: ;
label_0x050608: ;
    return (DYVal)DYVal();
}

// [0x050614..0x050650] // Keys: DYInsDYskinMasterEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x050614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinMasterEnabled");
    return r2;
}

// [0x050650..0x050dcc] // Keys: DYInsDYskinAppearanceMode, DYInsDYskinBlurIntensity, DYInsDYskinChatEnabled, DYInsDYskinChatHidePushGuide | Refs: NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x050650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159;
    DYVal v2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r1, @selector(appearanceMode));
    r4 = DYMsg(r2, @selector(setInteger:forKey:), r3, @"DYInsDYskinAppearanceMode");
    r5 = DYMsg(r1, @selector(liquidGlassMode));
    r6 = DYMsg(r2, @selector(setInteger:forKey:), r5, @"DYInsDYskinGlassMode");
    r7 = DYMsg(r1, @selector(backgroundBlurIntensity));
    r8 = DYMsg(r2, @selector(setInteger:forKey:), r5, @"DYInsDYskinBlurIntensity");
    r9 = DYMsg(r1, @selector(sparklesEnabled));
    r10 = DYMsg(r2, @selector(setBool:forKey:), r9, @"DYInsDYskinSparkles");
    r11 = DYMsg(r1, @selector(chatTopMistEnabled));
    if ((r11 & 1)) goto label_0x050728;
    r12 = DYMsg(r1, @selector(chatBottomMistEnabled));
    if ((r12 & 1)) goto label_0x050728;
    r13 = DYMsg(r1, @selector(msgTopMistEnabled));
    if ((r13 & 1)) goto label_0x050728;
    r14 = DYMsg(r1, @selector(msgBottomMistEnabled));
    if ((r14 & 1)) goto label_0x050728;
    r15 = DYMsg(r1, @selector(profileTopMistEnabled));
    if ((r15 & 1)) goto label_0x050728;
    r16 = DYMsg(r1, @selector(profileBottomMistEnabled));
    if (!(r16 & 1)) goto label_0x050dbc;

label_0x050728: ;

label_0x05072c: ;
    r17 = DYMsg(r2, @selector(setBool:forKey:), v2, @"DYInsDYskinFeatherMistAll");
    r18 = DYMsg(r1, @selector(useSeparatePageWallpapers));
    r19 = DYMsg(r2, @selector(setBool:forKey:), r18, @"DYInsDYskinSeparateWallpapers");
    r20 = hook_or_fn_0x45b354(r19, r18, @"DYInsDYskinSeparateWallpapers");
    r21 = DYMsg(r1, @selector(homeDockEnabled));
    if (r20 == r21) goto label_0x050780;
    r22 = DYMsg(r1, @selector(setHomeDockEnabled:), r20);
    if ((r20 & 1)) goto label_0x050780;
    r23 = DYMsg(r1, @selector(floatingTabBarEnabled));
    if (!r23) goto label_0x050780;
    r24 = DYMsg(r1, @selector(setFloatingTabBarEnabled:), 0);

label_0x050780: ;
    r25 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinDockGlow");
    r26 = DYMsg(r1, @selector(homeDockGlowEnabled));
    if (r25 == r26) goto label_0x0507a4;
    r27 = DYMsg(r1, @selector(setHomeDockGlowEnabled:), r25);
    r28 = DYMsg(r1, @selector(floatingTabBarEnabled));
    if (!r28) goto label_0x0507b4;
    r29 = DYMsg(r1, @selector(setFloatingTabBarEnabled:), 0);

label_0x0507b4: ;
    r30 = DYMsg(r1, @selector(hiddenDockTabs));
    r31 = DYMsg(r30, @selector(count));
    if (!r31) goto label_0x0507d8;
    r32 = DYMsg(r1, @selector(setHiddenDockTabs:), NSArray0__struct);

label_0x0507d8: ;
    r33 = DYMsg(r1, @selector(dockTabSpacing));
    if (!r33) goto label_0x0507ec;
    r34 = DYMsg(r1, @selector(setDockTabSpacing:), 0);

label_0x0507ec: ;
    r35 = DYMsg(r1, @selector(dockShowsTitles));
    r36 = DYMsg(r2, @selector(setBool:forKey:), r35, @"DYInsDYskinDockShowTitles");
    r37 = DYMsg(r1, @selector(dockHidesUnreadBadges));
    r38 = DYMsg(r2, @selector(setBool:forKey:), r37, @"DYInsDYskinDockHideBadges");
    r39 = DYMsg(r1, @selector(dockIconPreset));
    r40 = DYMsg(r2, @selector(setInteger:forKey:), r39, @"DYInsDYskinDockIconPreset");
    r41 = DYMsg(r1, @selector(dockFabSide));
    r42 = DYMsg(r2, @selector(setInteger:forKey:), r41, @"DYInsDYskinDockFabSide");
    r43 = DYMsg(r1, @selector(dockFabMode));
    r44 = DYMsg(r2, @selector(setInteger:forKey:), r43, @"DYInsDYskinDockFabMode");
    r45 = DYMsg(r1, @selector(dockFabAction));
    r46 = DYMsg(r2, @selector(setInteger:forKey:), r45, @"DYInsDYskinDockFabAction");
    r47 = DYMsg(r1, @selector(dockAutoCollapseSeconds));
    r48 = DYMsg(r2, @selector(setInteger:forKey:), r47, @"DYInsDYskinDockAutoCollapseSec");
    r49 = DYMsg(r1, @selector(dockCollapseSide));
    r50 = DYMsg(r2, @selector(setInteger:forKey:), r49, @"DYInsDYskinDockCollapseSide");
    r51 = DYMsg(r1, @selector(dockCollapseIcon));
    r52 = DYMsg(r2, @selector(setInteger:forKey:), r51, @"DYInsDYskinDockCollapseIcon");
    r53 = DYMsg(r1, @selector(homeRailGlassStyle));
    r54 = DYMsg(r2, @selector(setInteger:forKey:), r53, @"DYInsDYskinHomeRailGlassStyle");
    r55 = DYMsg(r1, @selector(homeRailIconStyle));
    r56 = DYMsg(r2, @selector(setInteger:forKey:), r55, @"DYInsDYskinHomeRailIconStyle");
    r57 = DYMsg(r1, @selector(homeRailAutoCollapse));
    r58 = DYMsg(r2, @selector(setBool:forKey:), r57, @"DYInsDYskinHomeRailAutoCollapse");
    r59 = DYMsg(r1, @selector(homeRailAutoCollapseSeconds));
    r60 = DYMsg(r2, @selector(setInteger:forKey:), r59, @"DYInsDYskinHomeRailAutoCollapseSec");
    r61 = DYMsg(r1, @selector(homeRailVerticalOffset));
    r62 = DYMsg(r2, @selector(setInteger:forKey:), r61, @"DYInsDYskinHomeRailVerticalOffset");
    r63 = DYMsg(r1, @selector(enabled));
    r64 = DYMsg(r2, @selector(setBool:forKey:), r63, @"DYInsDYskinMsgEnabled");
    r65 = DYMsg(r1, @selector(headerMode));
    r66 = DYMsg(r2, @selector(setInteger:forKey:), r65, @"DYInsDYskinMsgHeaderMode");
    r67 = DYMsg(r1, @selector(messageListStyle));
    r68 = DYMsg(r2, @selector(setInteger:forKey:), r67, @"DYInsDYskinMsgListStyle");
    r69 = DYMsg(r1, @selector(chatTimelineSide));
    r70 = DYMsg(r2, @selector(setInteger:forKey:), r69, @"DYInsDYskinChatTimelineSide");
    r71 = DYMsg(r1, @selector(showBubbleWall));
    r72 = DYMsg(r2, @selector(setBool:forKey:), r71, @"DYInsDYskinMsgBubbleWall");
    r73 = DYMsg(r1, @selector(bubbleWallGravityEnabled));
    r74 = DYMsg(r2, @selector(setBool:forKey:), r73, @"DYInsDYskinMsgBubbleGravity");
    r75 = DYMsg(r1, @selector(boardCardStyle));
    r76 = DYMsg(r2, @selector(setInteger:forKey:), r75, @"DYInsDYskinMsgBoardCardStyle");
    r77 = DYMsg(r1, @selector(showDailySkylightCard));
    r78 = DYMsg(r2, @selector(setBool:forKey:), r77, @"DYInsDYskinMsgShowDaily");
    r79 = DYMsg(r1, @selector(showBoardPiecesCard));
    r80 = DYMsg(r2, @selector(setBool:forKey:), r79, @"DYInsDYskinMsgShowBoardPieces");
    r81 = DYMsg(r1, @selector(showCoupleCard));
    r82 = DYMsg(r2, @selector(setBool:forKey:), r81, @"DYInsDYskinMsgShowCouple");
    r83 = DYMsg(r1, @selector(showCountdownBar));
    r84 = DYMsg(r2, @selector(setBool:forKey:), r83, @"DYInsDYskinMsgShowCountdown");
    r85 = DYMsg(r1, @selector(chatGlassEnabled));
    r86 = DYMsg(r2, @selector(setBool:forKey:), r85, @"DYInsDYskinChatEnabled");
    r87 = DYMsg(r1, @selector(chatStyle));
    r88 = DYMsg(r2, @selector(setInteger:forKey:), r87, @"DYInsDYskinChatStyle");
    r89 = DYMsg(r1, @selector(chatShowTimelineAxisLine));
    r90 = DYMsg(r2, @selector(setBool:forKey:), r89, @"DYInsDYskinChatTimelineAxis");
    r91 = DYMsg(r1, @selector(chatHidePushGuide));
    r92 = DYMsg(r2, @selector(setBool:forKey:), r91, @"DYInsDYskinChatHidePushGuide");
    r93 = DYMsg(r1, @selector(chatHideQuickActionBar));
    r94 = DYMsg(r2, @selector(setBool:forKey:), r93, @"DYInsDYskinChatHideQuickBar");
    r95 = DYMsg(r1, @selector(chatNicknameMarqueeEnabled));
    r96 = DYMsg(r2, @selector(setBool:forKey:), r95, @"DYInsDYskinChatNicknameMarquee");
    r97 = DYMsg(r1, @selector(chatInputMarqueeEnabled));
    r98 = DYMsg(r2, @selector(setBool:forKey:), r97, @"DYInsDYskinChatInputMarquee");
    r99 = DYMsg(r1, @selector(telegramGroupHeaderEnabled));
    r100 = DYMsg(r2, @selector(setBool:forKey:), r99, @"DYInsDYskinChatTgGroupHeader");
    r101 = DYMsg(r1, @selector(telegramAvatarShape));
    r102 = DYMsg(r2, @selector(setInteger:forKey:), r101, @"DYInsDYskinChatTgAvatarShape");
    r103 = DYMsg(r1, @selector(telegramAvatarShapeMode));
    r104 = DYMsg(r2, @selector(setInteger:forKey:), r103, @"DYInsDYskinChatTgAvatarShapeMode");
    r105 = DYMsg(r1, @selector(telegramAvatarSize));
    r106 = DYMsg(r2, @selector(setInteger:forKey:), r103, @"DYInsDYskinChatTgAvatarSize");
    r107 = DYMsg(r1, @selector(telegramAvatarAlign));
    r108 = DYMsg(r2, @selector(setInteger:forKey:), r107, @"DYInsDYskinChatTgAvatarAlign");
    r109 = DYMsg(r1, @selector(telegramDateFormat));
    r110 = DYMsg(r2, @selector(setInteger:forKey:), r109, @"DYInsDYskinChatTgDateFormat");
    r111 = DYMsg(r1, @selector(telegramHeaderFontSize));
    r112 = DYMsg(r2, @selector(setInteger:forKey:), r109, @"DYInsDYskinChatTgHeaderFont");
    r113 = DYMsg(r1, @selector(telegramGroupSpacing));
    r114 = DYMsg(r2, @selector(setInteger:forKey:), r109, @"DYInsDYskinChatTgGroupSpacing");
    r115 = DYMsg(r1, @selector(telegramMessageSpacing));
    r116 = DYMsg(r2, @selector(setInteger:forKey:), r109, @"DYInsDYskinChatTgMsgSpacing");
    r117 = DYMsg(r1, @selector(telegramBubbleMargin));
    r118 = DYMsg(r2, @selector(setInteger:forKey:), r109, @"DYInsDYskinChatTgBubbleMargin");
    r119 = DYMsg(r1, @selector(telegramSmallTimeEnabled));
    r120 = DYMsg(r2, @selector(setBool:forKey:), r119, @"DYInsDYskinChatTgSmallTime");
    r121 = DYMsg(r1, @selector(telegramSmallTimeFontSize));
    r122 = DYMsg(r2, @selector(setInteger:forKey:), r119, @"DYInsDYskinChatTgSmallTimeFont");
    r123 = DYMsg(r1, @selector(telegramNamePillEnabled));
    r124 = DYMsg(r2, @selector(setBool:forKey:), r123, @"DYInsDYskinChatTgNamePill");
    r125 = DYMsg(r1, @selector(telegramNamePillAlpha));
    r126 = DYMsg(r2, @selector(setInteger:forKey:), r123, @"DYInsDYskinChatTgNamePillAlpha");
    r127 = DYMsg(r1, @selector(telegramRailEnabled));
    r128 = DYMsg(r2, @selector(setBool:forKey:), r127, @"DYInsDYskinChatTgRail");
    r129 = DYMsg(r1, @selector(telegramRailSide));
    r130 = DYMsg(r2, @selector(setInteger:forKey:), r129, @"DYInsDYskinChatTgRailSide");
    r131 = DYMsg(r1, @selector(telegramRailButtonSize));
    r132 = DYMsg(r2, @selector(setInteger:forKey:), r129, @"DYInsDYskinChatTgRailBtn");
    r133 = DYMsg(r1, @selector(telegramRailAlpha));
    r134 = DYMsg(r2, @selector(setInteger:forKey:), r129, @"DYInsDYskinChatTgRailAlpha");
    r135 = DYMsg(r1, @selector(telegramSparkEnabled));
    r136 = DYMsg(r2, @selector(setBool:forKey:), r135, @"DYInsDYskinChatTgSpark");
    r137 = DYMsg(r1, @selector(telegramHideNativeTime));
    r138 = DYMsg(r2, @selector(setBool:forKey:), r137, @"DYInsDYskinChatTgHideNativeTime");
    r139 = DYMsg(r1, @selector(profileGlassEnabled));
    r140 = DYMsg(r2, @selector(setBool:forKey:), r139, @"DYInsDYskinProfileEnabled");
    r141 = DYMsg(r1, @selector(profileMode));
    r142 = DYMsg(r2, @selector(setInteger:forKey:), r141, @"DYInsDYskinProfileMode");
    r143 = DYMsg(r1, @selector(profileBackgroundMode));
    r144 = DYMsg(r2, @selector(setInteger:forKey:), r143, @"DYInsDYskinProfileBgMode");
    r145 = DYMsg(r1, @selector(profilePurifyEnabled));
    r146 = DYMsg(r2, @selector(setBool:forKey:), r145, @"DYInsDYskinProfilePurify");
    r147 = DYMsg(r1, @selector(profileStatsGlowEnabled));
    r148 = DYMsg(r2, @selector(setBool:forKey:), r147, @"DYInsDYskinProfileStatsGlow");
    r149 = DYMsg(r1, @selector(profileGridGlassEnabled));
    r150 = DYMsg(r2, @selector(setBool:forKey:), r149, @"DYInsDYskinProfileGridGlass");
    r151 = DYMsg(r1, @selector(profileGridGlowEnabled));
    r152 = DYMsg(r2, @selector(setBool:forKey:), r151, @"DYInsDYskinProfileGridGlow");
    r153 = DYMsg(r1, @selector(userDetailStyle));
    r154 = DYMsg(r2, @selector(setBool:forKey:), (r153 != 0), @"DYInsDYskinUserDetailEnabled");
    if (!r153) goto label_0x050d8c;
    r155 = DYMsg(r1, @selector(userDetailStyle));
    r156 = DYMsg(r2, @selector(setInteger:forKey:), r155, @"DYInsDYskinUserDetailStyle");
    goto label_0x050da0;

label_0x050d8c: ;
    r157 = DYMsg(r2, @selector(integerForKey:), @"DYInsDYskinUserDetailStyle");
    if (r157 <= 0) goto label_0x050db4;
    r158 = DYMsg(r2, @selector(synchronize));
    return r1;

label_0x050db4: ;
    goto label_0x050d80;

label_0x050dbc: ;
    r159 = DYMsg(r1, @selector(userDetailTopMistEnabled));
    goto label_0x05072c;

label_0x0507a4: ;
label_0x050d80: ;
label_0x050da0: ;
    return (DYVal)DYVal();
}

// [0x050dcc..0x050f20] // Keys: DYInsDYskinChatEnabled, DYInsDYskinHomeRailEnabled, DYInsDYskinMsgEnabled, DYInsDYskinProfileEnabled | Refs: NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x050dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = hook_or_fn_0x050614(r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x050e70;
    r4 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinMsgEnabled");
    r5 = DYMsg(r1, @selector(setEnabled:), r4);
    r6 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinChatEnabled");
    r7 = DYMsg(r1, @selector(setChatGlassEnabled:), r6);
    r8 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinProfileEnabled");
    r9 = DYMsg(r1, @selector(setProfileGlassEnabled:), r8);
    r10 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinUserDetailEnabled");
    if (!r10) goto label_0x050eb0;
    r11 = DYMsg(r2, @selector(integerForKey:), @"DYInsDYskinUserDetailStyle");
    goto label_0x050eb4;
    r12 = DYMsg(r1, @selector(setEnabled:), 0);
    r13 = DYMsg(r1, @selector(setChatGlassEnabled:), 0);
    r14 = DYMsg(r1, @selector(setProfileGlassEnabled:), 0);
    r15 = DYMsg(r1, @selector(setUserDetailStyle:), 0);
    r16 = DYMsg(r1, @selector(setHomeDockEnabled:), 0);
    r17 = DYMsg(r1, @selector(setSparklesEnabled:), 0);
    r18 = DYMsg(r1, @selector(setProfileGridGlassEnabled:), 0);
    goto label_0x050f08;

label_0x050eb0: ;

label_0x050eb4: ;
    r19 = DYMsg(r1, @selector(setUserDetailStyle:), v2);
    r20 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinHomeRailEnabled");
    r21 = DYMsg(r1, @selector(setHomeDockEnabled:), r20);
    r22 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinSparkles");
    r23 = DYMsg(r1, @selector(setSparklesEnabled:), r22);
    r24 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinProfileGridGlass");
    r25 = DYMsg(r1, @selector(setProfileGridGlassEnabled:), r24);
    r26 = DYMsg(r2, @selector(boolForKey:), @"DYInsDYskinProfileGridGlow");

label_0x050f08: ;
    r27 = DYMsg(r1, @selector(setProfileGridGlowEnabled:), v2);
    return r1;

label_0x050e70: ;
    return (DYVal)DYVal();
}

// [0x050f20..0x050f6c]
DYVal hook_or_fn_0x050f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = hook_or_fn_0x4c2fec(v8, arg1, arg0[0x30], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x055808, arg0[0x30], arg3);
    return r1;
}

// [0x050f6c..0x05104c]
DYVal hook_or_fn_0x050f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    DYVal v21, v22, v30;
    r1 = hook_or_fn_0x4accec(arg0[0x20], v30, arg2, arg3);
    r2 = hook_or_fn_0x4c2740(v22, v21, ((r1 != 0) ? DYVal(@"已自定义 · 长按清除" ) : DYVal(@"默认")), &local_0x30);
    r3 = hook_or_fn_0x4c30f0(r2, &local_0x0, ((r1 != 0) ? DYVal(@"已自定义 · 长按清除" ) : DYVal(@"默认")), &local_0x30);
    return r2;
}

// [0x05104c..0x05112c]
DYVal hook_or_fn_0x05104c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    DYVal v21, v22, v30;
    r1 = hook_or_fn_0x4accec(arg0[0x20], v30, arg2, arg3);
    r2 = hook_or_fn_0x4c2740(v22, v21, ((r1 != 0) ? DYVal(@"已自定义 · 长按清除" ) : DYVal(@"默认")), &local_0x30);
    r3 = hook_or_fn_0x4c30f0(r2, &local_0x0, ((r1 != 0) ? DYVal(@"已自定义 · 长按清除" ) : DYVal(@"默认")), &local_0x30);
    return r2;
}

// [0x05112c..0x05115c] // GlobalBlock struct @ 0x73a208
DYVal __global_block_invoke_0x05112c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x050614(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x05114c;
    r2 = hook_or_fn_0x050468(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x051154;

label_0x051144: ;
    return v0;

label_0x05114c: ;
    r3 = hook_or_fn_0x45b354();
    if (!r3) goto label_0x051144;

label_0x051154: ;
    return hook_or_fn_0x05115c();
}

// [0x05115c..0x05119c]
DYVal hook_or_fn_0x05115c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x05117c;
    if (g_data_0x88b940 != -1) goto label_0x051184;

label_0x05117c: ;
    return v0;

label_0x051184: ;
    return DYCallSDK(dispatch_once, 0x88b940, __global_block_0x05119c);
}

// [0x05119c..0x051208] // GlobalBlock struct @ 0x73a228 | Refs: TKKSChatHook, TKKSCommentWallpaperHook, TKKSHomeHook, TKKSMessageHook
DYVal __global_block_invoke_0x05119c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("TKKSMessageHook"), @selector(installHooks));
    r2 = DYMsg(objc_getClass("TKKSChatHook"), @selector(installHooks));
    r3 = DYMsg(objc_getClass("TKKSProfileHook"), @selector(installHooks));
    r4 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(installHooks));
    r5 = DYMsg(objc_getClass("TKKSProfileGridCardHook"), @selector(installHooks));
    r6 = DYMsg(objc_getClass("TKKSCommentWallpaperHook"), @selector(installHooks));
    r7 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(installHooks));
    return DYMsg(objc_getClass("TKKSHomeHook"), @selector(installHooks));
}

// [0x051208..0x05122c] // GlobalBlock struct @ 0x73bac8 | Keys: DYInsDYskinImportShareCode
DYVal __global_block_invoke_0x051208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDYskinImportShareCode", @"导入分享码", @"粘贴应用", __global_block_0x05122c);
}

// [0x05122c..0x05132c] // GlobalBlock struct @ 0x73bae8 | Refs: UIPasteboard
DYVal __global_block_invoke_0x05122c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg2) goto label_0x051310;
    r1 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r2 = DYMsg(r1, @selector(string));
    r3 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"TKKS");
    if ((r3 & 1)) goto label_0x0512b4;
    r4 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"DYSKIN");
    if ((r4 & 1)) goto label_0x0512b4;
    r5 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(length));
    if (r5 < 21) goto label_0x051320;

label_0x0512b4: ;
    r6 = hook_or_fn_0x04eea0(arg2, @"导入 DySkin 分享码", @"粘贴好友分享的配置码即可一键应用", @"粘贴分享码...");
    return arg2;

label_0x051320: ;
    goto label_0x0512b8;

label_0x0512b8: ;
label_0x051310: ;
    return (DYVal)DYVal();
}

// [0x05132c..0x051408] // Refs: DAITheme, TKKSConfig
DYVal hook_or_fn_0x05132c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x18;
    DYVal v9;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x0513fc;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(importShareCode:errorMessage:), arg1, &local_0x18);
    if (!r3) goto label_0x0513b4;
    r4 = hook_or_fn_0x050650(r2, arg1, arg1, &local_0x18);
    goto label_0x0513f4;

label_0x0513b4: ;
    r5 = DYMsg(0, @selector(length));
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg0[0x20], @"xmark.circle", @"导入失败", ((r5 == 0) ? DYVal(@"分享码格式无效或已损坏。" ) : DYVal(0)), @"知道了", 0, @"分享码格式无效或已损坏。", v9);
    return arg1;

label_0x0513f4: ;
label_0x0513fc: ;
    return (DYVal)DYVal();
}

// [0x051408..0x05142c] // GlobalBlock struct @ 0x73ba88 | Keys: DYInsDYskinExportShareCode
DYVal __global_block_invoke_0x051408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDYskinExportShareCode", @"导出分享码", @"复制配置码", __global_block_0x05142c);
}

// [0x05142c..0x05157c] // GlobalBlock struct @ 0x73baa8 | Refs: DAITheme, NSString, TKKSConfig, UIPasteboard
DYVal __global_block_invoke_0x05142c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v9;
    if (!arg2) goto label_0x05156c;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(exportShareCode));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x0514d4;
    r4 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r5 = DYMsg(r4, @selector(setString:), r2);
    r6 = DYMsg(r2, @selector(length));
    if (r6 <= 64) goto label_0x051504;
    r7 = DYMsg(r2, @selector(substringToIndex:), 64);
    r8 = DYMsg(r7, @selector(stringByAppendingString:), @"...");
    goto label_0x05150c;
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg2, @"exclamationmark.triangle", @"导出失败", @"当前无可导出的 DySkin 配置。", @"知道了", 0, @selector(iconOnlyMode), v9);
    goto label_0x051568;

label_0x05150c: ;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已将 DySkin 配置分享码复制到剪贴板（不含壁纸与私人文案）：\n%@");
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg2, @"doc.on.clipboard", @"分享码已复制", r10, @"完成", 0, @selector(iconOnlyMode), v9);
    return arg2;

label_0x0514d4: ;
label_0x051504: ;
label_0x051568: ;
label_0x05156c: ;
    return (DYVal)DYVal();
}

// [0x05157c..0x051608] // GlobalBlock struct @ 0x73ba48 | Keys: DYInsDYskinUserDetailStyle
DYVal __global_block_invoke_0x05157c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinUserDetailStyle", @"他人主页装扮风格", @"", &local_0x28);
    r2 = hook_or_fn_0x4c3128(r1, &local_0x0, @"", &local_0x28);
    return r1;
}

// [0x051608..0x0516a4] // Keys: DYInsDYskinUserDetailStyle | Refs: DIDYskinPresetPreviewVC
DYVal hook_or_fn_0x051608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg2) goto label_0x051698;
    r1 = hook_or_fn_0x05115c(arg2, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0516e4(@"DYInsDYskinUserDetailStyle", arg1, arg2, arg3);
    r3 = DYMsg(DYMsg(objc_getClass("DIDYskinPresetPreviewVC"), @selector(alloc)), @selector(initWithTitle:kind:options:selectedIndex:onApply:), @"他人主页装扮风格", 3, arg0[0x20], (((r2 - 4) < -3) ? 0 : (r2 - 1)), __global_block_0x051730);
    r4 = DYMsg(arg2, @selector(navigationController));
    if (!r4) goto label_0x051690;
    r5 = DYMsg(arg2, @selector(navigationController));
    r6 = DYMsg(r5, @selector(pushViewController:animated:), r3, 1);
    goto label_0x051694;
    r7 = DYMsg(r5, @selector(presentViewController:animated:completion:), r3, 1, 0);

label_0x051698: ;
    return arg2;

label_0x051690: ;
label_0x051694: ;
    return (DYVal)DYVal();
}

// [0x0516a4..0x0516e4] // Keys: DYInsDYskinUserDetailStyle
DYVal hook_or_fn_0x0516a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinUserDetailStyle", arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(count));
    return DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), (((((r2 < r1) ? DYVal(r2 ) : DYVal(r1)) > 1) ? ((r2 < r1) ? DYVal(r2 ) : DYVal(r1)) : (0 + 1)) - 1));
}

// [0x0516e4..0x051730] // Refs: NSUserDefaults
DYVal hook_or_fn_0x0516e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), arg0);
    return r2;
}

// [0x051730..0x0517b4] // GlobalBlock struct @ 0x73ba68 | Keys: DYInsDYskinUserDetailEnabled, DYInsDYskinUserDetailStyle | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x051730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), (((v8 < 2) ? DYVal(v8 ) : DYVal(2)) + 1), @"DYInsDYskinUserDetailStyle");
    r3 = DYMsg(r1, @selector(synchronize));
    r4 = DYMsg(r1, @selector(boolForKey:), @"DYInsDYskinUserDetailEnabled");
    if (!r4) goto label_0x0517a4;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setUserDetailStyle:), (((v8 < 2) ? DYVal(v8 ) : DYVal(2)) + 1));

label_0x0517a4: ;
    r7 = hook_or_fn_0x4b5278();
    return r1;
}

// [0x0517b4..0x051808] // GlobalBlock struct @ 0x73ba08 | Keys: DYInsDYskinUserDetailEnabled
DYVal __global_block_invoke_0x0517b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinUserDetailEnabled", @"开启他人主页装扮", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x051808, 0, arg3);
    return r1;
}

// [0x051808..0x051920] // GlobalBlock struct @ 0x73ba28 | Keys: DYInsDYskinUserDetailEnabled, DYInsDYskinUserDetailStyle, DYInsStyleOtherProfileUI | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x051808(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x05115c(v30, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsDYskinUserDetailEnabled", arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = hook_or_fn_0x0516e4(@"DYInsDYskinUserDetailStyle", arg1, arg2, arg3);
    if (!r2) goto label_0x0518d0;
    r5 = DYMsg(r3, @selector(boolForKey:), @"DYInsStyleOtherProfileUI");
    if (!r5) goto label_0x0518d8;
    r6 = hook_or_fn_0x4c3bac(@"DySkin 他人主页装扮", @"他人主页 Ins 风格", &local_0x30, &local_0x8);
    goto label_0x051914;

label_0x0518d0: ;
    goto label_0x0518e8;
    r7 = DYMsg(r3, @selector(setInteger:forKey:), 0, @"DYInsDYskinUserDetailStyle");
    r8 = DYMsg(r3, @selector(synchronize));
    r9 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r10 = DYMsg(r9, @selector(setUserDetailStyle:), 0);
    r11 = hook_or_fn_0x4b5278(r9, 0, @"DYInsDYskinUserDetailStyle");
    r12 = hook_or_fn_0x37222c(@"他人主页装扮", NSConcreteStackBlock, 0, @"DYInsDYskinUserDetailStyle");
    return r3;

label_0x0518d8: ;
label_0x0518e8: ;
label_0x051914: ;
    return (DYVal)DYVal();
}

// [0x051920..0x051988] // Keys: DYInsDYskinUserDetailStyle, DYInsStyleOtherProfileUI | Refs: TKKSConfig
DYVal hook_or_fn_0x051920(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsStyleOtherProfileUI");
    r2 = DYMsg(r1, @selector(setInteger:forKey:), 0, @"DYInsDYskinUserDetailStyle");
    r3 = DYMsg(arg0[0x20], @selector(synchronize));
    r4 = hook_or_fn_0x45686c(r3, arg1, 0, @"DYInsDYskinUserDetailStyle");
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setUserDetailStyle:), arg0[0x28]);
    r7 = hook_or_fn_0x4b5278(r5, arg1, arg0[0x28], @"DYInsDYskinUserDetailStyle");
    return hook_or_fn_0x37222c(@"他人主页装扮", 1, arg0[0x28], @"DYInsDYskinUserDetailStyle");
}

// [0x051988..0x0519cc] // Keys: DYInsDYskinUserDetailEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x051988(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsDYskinUserDetailEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setUserDetailStyle:), 0);
    return hook_or_fn_0x4b5278(r3, arg1, 0, @"DYInsDYskinUserDetailEnabled");
}

// [0x0519cc..0x051a20] // GlobalBlock struct @ 0x73b9c8 | Keys: DYInsDYskinProfileGridGlow
DYVal __global_block_invoke_0x0519cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinProfileGridGlow", @"作品网格流光描边", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x051a20, 0, arg3);
    return r1;
}

// [0x051a20..0x051a5c] // GlobalBlock struct @ 0x73b9e8 | Keys: DYInsDYskinProfileGridGlow | Refs: TKKSConfig
DYVal __global_block_invoke_0x051a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinProfileGridGlow", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setProfileGridGlowEnabled:), r1);
    return r2;
}

// [0x051a5c..0x051ab0] // GlobalBlock struct @ 0x73b988 | Keys: DYInsDYskinProfileGridGlass
DYVal __global_block_invoke_0x051a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinProfileGridGlass", @"作品网格玻璃卡片", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x051ab0, 0, arg3);
    return r1;
}

// [0x051ab0..0x051aec] // GlobalBlock struct @ 0x73b9a8 | Keys: DYInsDYskinProfileGridGlass | Refs: TKKSConfig
DYVal __global_block_invoke_0x051ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinProfileGridGlass", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setProfileGridGlassEnabled:), r1);
    return r2;
}

// [0x051aec..0x051b40] // GlobalBlock struct @ 0x73b948 | Keys: DYInsDYskinProfileStatsGlow
DYVal __global_block_invoke_0x051aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinProfileStatsGlow", @"数据条流光边框", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x051b40, 0, arg3);
    return r1;
}

// [0x051b40..0x051b7c] // GlobalBlock struct @ 0x73b968 | Keys: DYInsDYskinProfileStatsGlow | Refs: TKKSConfig
DYVal __global_block_invoke_0x051b40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinProfileStatsGlow", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setProfileStatsGlowEnabled:), r1);
    return r2;
}

// [0x051b7c..0x051bd0] // GlobalBlock struct @ 0x73b908 | Keys: DYInsDYskinProfilePurify
DYVal __global_block_invoke_0x051b7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinProfilePurify", @"主页界面净化", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x051bd0, 0, arg3);
    return r1;
}

// [0x051bd0..0x051c0c] // GlobalBlock struct @ 0x73b928 | Keys: DYInsDYskinProfilePurify | Refs: TKKSConfig
DYVal __global_block_invoke_0x051bd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinProfilePurify", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setProfilePurifyEnabled:), r1);
    return r2;
}

// [0x051c0c..0x051c64] // GlobalBlock struct @ 0x73b8c8 | Keys: DYInsDYskinProfileBgMode
DYVal __global_block_invoke_0x051c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinProfileBgMode", @"主页背景来源", @[@"自定义共享壁纸", @"封面全屏延展流光"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x051c64, @[@"自定义共享壁纸", @"封面全屏延展流光"], arg3);
    return r1;
}

// [0x051c64..0x051ca0] // GlobalBlock struct @ 0x73b8e8 | Keys: DYInsDYskinProfileBgMode | Refs: TKKSConfig
DYVal __global_block_invoke_0x051c64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinProfileBgMode", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setProfileBackgroundMode:), r1);
    return r2;
}

// [0x051ca0..0x051d2c] // GlobalBlock struct @ 0x73b888 | Keys: DYInsDYskinProfileMode
DYVal __global_block_invoke_0x051ca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinProfileMode", @"我的主页装扮与预览", @"", &local_0x28);
    r2 = hook_or_fn_0x4c3128(r1, &local_0x0, @"", &local_0x28);
    return r1;
}

// [0x051d2c..0x051db8] // Keys: DYInsDYskinProfileMode | Refs: DIDYskinPresetPreviewVC
DYVal hook_or_fn_0x051d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg2) goto label_0x051dac;
    r1 = hook_or_fn_0x05115c(arg2, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0516e4(@"DYInsDYskinProfileMode", arg1, arg2, arg3);
    r3 = DYMsg(DYMsg(objc_getClass("DIDYskinPresetPreviewVC"), @selector(alloc)), @selector(initWithTitle:kind:options:selectedIndex:onApply:), @"我的主页装扮与预览", 2, arg0[0x20], r2, __global_block_0x051e0c);
    r4 = DYMsg(arg2, @selector(navigationController));
    if (!r4) goto label_0x051da4;
    r5 = DYMsg(arg2, @selector(navigationController));
    r6 = DYMsg(r5, @selector(pushViewController:animated:), r3, 1);
    goto label_0x051da8;
    r7 = DYMsg(r5, @selector(presentViewController:animated:completion:), r3, 1, 0);

label_0x051dac: ;
    return arg2;

label_0x051da4: ;
label_0x051da8: ;
    return (DYVal)DYVal();
}

// [0x051db8..0x051e0c] // Keys: DYInsDYskinProfileMode
DYVal hook_or_fn_0x051db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinProfileMode", arg1, arg2, arg3);
    if (((r1 >> 63) & 1)) goto label_0x051df4;
    r2 = DYMsg(arg0[0x20], @selector(count));
    if (r1 >= r2) goto label_0x051df4;
    r3 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), r1);
    goto label_0x051e04;

label_0x051df4: ;
    r4 = DYMsg(arg0[0x20], @selector(firstObject));

label_0x051e04: ;
    return v0;
}

// [0x051e0c..0x051e70] // GlobalBlock struct @ 0x73b8a8 | Keys: DYInsDYskinProfileMode | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x051e0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), arg1, @"DYInsDYskinProfileMode");
    r3 = DYMsg(r1, @selector(synchronize));
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(setProfileMode:), arg1);
    r6 = hook_or_fn_0x4b5278(r4, arg1, arg1, @"DYInsDYskinProfileMode");
    return r1;
}

// [0x051e70..0x051ec4] // GlobalBlock struct @ 0x73b848 | Keys: DYInsDYskinProfileEnabled
DYVal __global_block_invoke_0x051e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinProfileEnabled", @"开启我的主页装扮", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x051ec4, 0, arg3);
    return r1;
}

// [0x051ec4..0x051f9c] // GlobalBlock struct @ 0x73b868 | Keys: DYInsDYskinProfileEnabled, DYInsStyleProfileUI | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x051ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = hook_or_fn_0x05115c(v30, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsDYskinProfileEnabled", arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (!r2) goto label_0x051f64;
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsStyleProfileUI");
    if (!r4) goto label_0x051f64;
    r5 = hook_or_fn_0x4c3bac(@"DySkin 我的主页装扮", @"个人主页 Ins 风格", &local_0x28, &local_0x0);
    goto label_0x051f90;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(setProfileGlassEnabled:), NSConcreteStackBlock);
    r8 = hook_or_fn_0x4b5278(r6, @"个人主页 Ins 风格", NSConcreteStackBlock, &local_0x0);
    r9 = hook_or_fn_0x37222c(@"我的主页装扮", NSConcreteStackBlock, NSConcreteStackBlock, &local_0x0);
    return r3;

label_0x051f64: ;
label_0x051f90: ;
    return (DYVal)DYVal();
}

// [0x051f9c..0x051ff4] // Keys: DYInsStyleProfileUI | Refs: TKKSConfig
DYVal hook_or_fn_0x051f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsStyleProfileUI");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = hook_or_fn_0x45686c(r2, arg1, 0, @"DYInsStyleProfileUI");
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(setProfileGlassEnabled:), 1);
    r6 = hook_or_fn_0x4b5278(r4, arg1, 1, @"DYInsStyleProfileUI");
    return hook_or_fn_0x37222c(@"我的主页装扮", 1, 1, @"DYInsStyleProfileUI");
}

// [0x051ff4..0x052038] // Keys: DYInsDYskinProfileEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x051ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsDYskinProfileEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setProfileGlassEnabled:), 0);
    return hook_or_fn_0x4b5278(r3, arg1, 0, @"DYInsDYskinProfileEnabled");
}

// [0x052038..0x052090] // GlobalBlock struct @ 0x73b808 | Keys: DYInsDYskinChatTgHideNativeTime
DYVal __global_block_invoke_0x052038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatTgHideNativeTime", @"Duo 式 · 隐藏原生时间条", @"隐藏聊天中居中的原生时间胶囊（组头已有日期），只在 Duo 式排版下生效。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052090, @"隐藏聊天中居中的原生时间胶囊（组头已有日期），只在 Duo 式排版下生效。", arg3);
    return r1;
}

// [0x052090..0x0520cc] // GlobalBlock struct @ 0x73b828 | Keys: DYInsDYskinChatTgHideNativeTime | Refs: TKKSConfig
DYVal __global_block_invoke_0x052090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatTgHideNativeTime", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramHideNativeTime:), r1);
    return r2;
}

// [0x0520cc..0x052124] // GlobalBlock struct @ 0x73b7c8 | Keys: DYInsDYskinChatTgSpark
DYVal __global_block_invoke_0x0520cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatTgSpark", @"Duo 式 · 名字下方火花", @"调用抖音原生火花组件显示在名字胶囊下行，原生没有则不显示。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052124, @"调用抖音原生火花组件显示在名字胶囊下行，原生没有则不显示。", arg3);
    return r1;
}

// [0x052124..0x052160] // GlobalBlock struct @ 0x73b7e8 | Keys: DYInsDYskinChatTgSpark | Refs: TKKSConfig
DYVal __global_block_invoke_0x052124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatTgSpark", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramSparkEnabled:), r1);
    return r2;
}

// [0x052160..0x05218c] // GlobalBlock struct @ 0x73b788 | Keys: DYInsDYskinChatTgRailAlpha
DYVal __global_block_invoke_0x052160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgRailAlpha", @"Duo 式 · 悬浮钮组玻璃浓度", @"30% ~ 100%，默认 92%。调液态玻璃染色浓度，越高越实。", 30);
}

// [0x05218c..0x0521c8] // GlobalBlock struct @ 0x73b7a8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x05218c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramRailAlpha:), arg2);
    return r1;
}

// [0x0521c8..0x052200] // GlobalBlock struct @ 0x73b748 | Keys: DYInsDYskinChatTgRailBtn
DYVal __global_block_invoke_0x0521c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgRailBtn", @"Duo 式 · 悬浮钮大小", @"40 ~ 56pt，默认 48pt。", 40);
}

// [0x052200..0x052238] // GlobalBlock struct @ 0x73b768 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramRailButtonSize:), arg2);
    return r1;
}

// [0x052238..0x052290] // GlobalBlock struct @ 0x73b708 | Keys: DYInsDYskinChatTgRailSide
DYVal __global_block_invoke_0x052238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinChatTgRailSide", @"Duo 式 · 悬浮钮组位置", @[@"右侧", @"左侧"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052290, @[@"右侧", @"左侧"], arg3);
    return r1;
}

// [0x052290..0x0522cc] // GlobalBlock struct @ 0x73b728 | Keys: DYInsDYskinChatTgRailSide | Refs: TKKSConfig
DYVal __global_block_invoke_0x052290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinChatTgRailSide", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramRailSide:), r1);
    return r2;
}

// [0x0522cc..0x052320] // GlobalBlock struct @ 0x73b6c8 | Keys: DYInsDYskinChatTgRail
DYVal __global_block_invoke_0x0522cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatTgRail", @"Duo 式 · 悬浮钮组", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052320, 0, arg3);
    return r1;
}

// [0x052320..0x05235c] // GlobalBlock struct @ 0x73b6e8 | Keys: DYInsDYskinChatTgRail | Refs: TKKSConfig
DYVal __global_block_invoke_0x052320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatTgRail", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramRailEnabled:), r1);
    return r2;
}

// [0x05235c..0x052388] // GlobalBlock struct @ 0x73b688 | Keys: DYInsDYskinChatTgNamePillAlpha
DYVal __global_block_invoke_0x05235c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgNamePillAlpha", @"Duo 式 · 名字胶囊玻璃浓度", @"30% ~ 100%，默认 92%。调液态玻璃染色浓度，越高越实。", 30);
}

// [0x052388..0x0523c4] // GlobalBlock struct @ 0x73b6a8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052388(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramNamePillAlpha:), arg2);
    return r1;
}

// [0x0523c4..0x052418] // GlobalBlock struct @ 0x73b648 | Keys: DYInsDYskinChatTgNamePill
DYVal __global_block_invoke_0x0523c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatTgNamePill", @"Duo 式 · 名字胶囊", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052418, 0, arg3);
    return r1;
}

// [0x052418..0x052454] // GlobalBlock struct @ 0x73b668 | Keys: DYInsDYskinChatTgNamePill | Refs: TKKSConfig
DYVal __global_block_invoke_0x052418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatTgNamePill", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramNamePillEnabled:), r1);
    return r2;
}

// [0x052454..0x0524b0] // GlobalBlock struct @ 0x73b5e8 | Keys: DYInsDYskinChatTgSmallTimeColor
DYVal __global_block_invoke_0x052454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinChatTgSmallTimeColor", @"Duo 式 · 小时间颜色", @"", __global_block_0x052500);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x0524b0, @"", __global_block_0x052500);
    return r1;
}

// [0x0524b0..0x052500] // GlobalBlock struct @ 0x73b628 | Refs: TKKSConfig
DYVal __global_block_invoke_0x0524b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(telegramSmallTimeColorHex));
    r3 = DYMsg(r2, @selector(length));
    return ((r3 == 0) ? DYVal(@"自动" ) : DYVal(r2));
}

// [0x052500..0x052590] // GlobalBlock struct @ 0x73b608 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(telegramSmallTimeColorHex));
    r3 = hook_or_fn_0x05259c(arg2, @"Duo 式小时间颜色", r2, &local_0x8);
    return r1;
}

// [0x052590..0x05259c]
DYVal hook_or_fn_0x052590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setTelegramSmallTimeColorHex:), arg1);
}

// [0x05259c..0x0528c8] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSString
DYVal hook_or_fn_0x05259c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x30, local_0x70, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x0528a4;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(@[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe0, 16);
    if (!r2) goto label_0x052780;

label_0x052630: ;

label_0x052634: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x05264c;
    r3 = DYCallSDK(objc_enumerationMutation, @[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]]);

label_0x05264c: ;
    r4 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r6 = DYMsg(((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)), @selector(uppercaseString));
    r7 = DYMsg(r5, @selector(uppercaseString));
    r8 = DYMsg(r6, @selector(isEqualToString:), r7);
    if (!(r8 & 1)) goto label_0x0526d4;
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  ✓");
    goto label_0x0526dc;
    r10 = DYMsg(r5, @selector(length));
    if (!r10) goto label_0x0526ec;
    goto label_0x0526fc;
    r11 = DYMsg(((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)), @selector(length));

label_0x0526fc: ;
    r12 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r4, ((r11 == 0) ? 1 : (1 + 1)), &local_0x70);
    r13 = DYMsg(r1, @selector(addObject:), r12);
    if ((0 + 1) < r2) goto label_0x052634;
    r14 = DYMsg(@[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe0, 16);
    if (r14) goto label_0x052630;

label_0x052780: ;
    r15 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义十六进制色值...", 0, &local_0x30);
    r16 = DYMsg(r1, @selector(addObject:), r15);
    r17 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r18 = DYMsg(r1, @selector(addObject:), r17);
    r19 = DYMsg(((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)), @selector(length));
    if (!r19) goto label_0x05285c;
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前颜色：%@");
    goto label_0x052864;

label_0x05285c: ;

label_0x052864: ;
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), (0 + 1), @"paintpalette", r14, @"当前跟随明暗自动配色", r1);
    if (!r19) goto label_0x052888;
    if (stack_chk_guard != v8) goto label_0x0528c4;
    return (0 + 1);

label_0x0528c4: ;

label_0x0526d4: ;
label_0x0526dc: ;
label_0x0526ec: ;
label_0x052888: ;
label_0x0528a4: ;
    return (DYVal)DYVal();
}

// [0x0528c8..0x0528ec]
DYVal hook_or_fn_0x0528c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x28]) goto label_0x0528e8;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg2, arg3);

label_0x0528e8: ;
    return hook_or_fn_0x4b5278();
}

// [0x0528ec..0x052960]
DYVal hook_or_fn_0x0528ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19, v20, v22;
    r1 = hook_or_fn_0x04eea0(v19, v20, @"输入 6 位十六进制颜色，例如 #FF7EB6（留空恢复默认）", @"#4DA3FF");
    return v22;
}

// [0x052960..0x0529fc] // Refs: NSCharacterSet
DYVal hook_or_fn_0x052960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg1, @selector(stringByTrimmingCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x0529e0;
    r4 = DYMsg(r2, @selector(hasPrefix:), @"#");
    if ((r4 & 1)) goto label_0x0529e0;
    r5 = DYMsg(@"#", @selector(stringByAppendingString:), r2);

label_0x0529e0: ;
    if (!arg0[0x20]) goto label_0x0529ec;
    return (arg0[0x20][0x10])(arg0[0x20], r5);

label_0x0529ec: ;
    r6 = hook_or_fn_0x4b5278();
    return r5;
}

#pragma mark - @implementation TKKSSettingsViewController

@implementation TKKSSettingsViewController

// [0x04e820..0x04e88c]
+ (void)presentFromViewController:(id)presentFromViewController {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = hook_or_fn_0x3812a4(@"DySkin", presentFromViewController);
    if (!r1) goto label_0x04e878;
    r2 = DYMsg(@"DySkin", @selector(copy));
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, presentFromViewController);

label_0x04e878: ;
    return;
}

// [0x04e88c..0x04e910]
+ (void)presentNamedImagePickerForKey:(id)presentNamedImagePickerForKey fromViewController:(id)fromViewController completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x0;
    if (!fromViewController) goto label_0x04e8fc;
    r1 = DYMsg(presentNamedImagePickerForKey, @selector(length));
    if (!r1) goto label_0x04e8fc;
    r2 = hook_or_fn_0x04f37c(fromViewController, &local_0x0, presentNamedImagePickerForKey, fromViewController);
    return;

label_0x04e8fc: ;
    return;
}

// [0x04e910..0x04e9e4]
+ (void)presentCoupleNameEditorIsLeft:(BOOL)presentCoupleNameEditorIsLeft from:(id)from completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (!(presentCoupleNameEditorIsLeft & 1)) goto label_0x04e968;
    r2 = DYMsg(r1, @selector(coupleLeftName));
    goto label_0x04e980;

label_0x04e968: ;
    r3 = DYMsg(v0, @selector(coupleRightName));
    r4 = hook_or_fn_0x04eea0(from, @"编辑右侧昵称", 0, @"输入昵称");
    return;

label_0x04e980: ;
    return;
}

// [0x04e9e4..0x04ea88]
+ (void)presentCoupleInfoEditorFrom:(id)presentCoupleInfoEditorFrom completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(coupleStartDate));
    r3 = hook_or_fn_0x04eea0(presentCoupleInfoEditorFrom, @"纪念日开始日期", @"格式：yyyy-MM-dd", @"2024-05-20");
    return;
}

// [0x04ea88..0x04eb2c]
+ (void)presentCountdownEditorFrom:(id)presentCountdownEditorFrom completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(countdownTargetDate));
    r3 = hook_or_fn_0x04eea0(presentCountdownEditorFrom, @"倒计时目标日期", @"格式：yyyy-MM-dd", @"2026-12-31");
    return;
}

// [0x04eb2c..0x04ed38]
+ (void)presentBoardCardEditor:(NSInteger)presentBoardCardEditor from:(id)from completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (presentBoardCardEditor == 2) goto label_0x04ec54;
    if (presentBoardCardEditor == 1) goto label_0x04ebe8;
    if (presentBoardCardEditor) goto label_0x04ecbc;
    r2 = DYMsg(r1, @selector(coupleBondLabel));
    r3 = hook_or_fn_0x04eea0(from, @"编辑纪念日便签", 0, @"相爱 / 写点什么...");
    goto label_0x04ed18;

label_0x04ebe8: ;
    r4 = DYMsg(v0, @selector(dailyCustomQuote));
    r5 = hook_or_fn_0x04eea0(from, @"编辑日签文案", 0, @"输入自定义治愈签语（留空默认）");
    goto label_0x04ed18;

label_0x04ec54: ;
    r6 = DYMsg(v0, @selector(habitTitle));
    r7 = hook_or_fn_0x04eea0(from, @"编辑每日打卡标题", 0, @"每日喝水 & 早睡");
    goto label_0x04ed18;

label_0x04ecbc: ;
    r8 = DYMsg(v0, @selector(quickNoteText));
    r9 = hook_or_fn_0x04eea0(from, @"编辑手账便签", 0, @"写点什么...");

label_0x04ed18: ;
    return;
}

// [0x04ed38..0x04edd0]
+ (void)presentTitleSubtitleEditorFrom:(id)presentTitleSubtitleEditorFrom completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(piecesTitle));
    r3 = hook_or_fn_0x04eea0(presentTitleSubtitleEditorFrom, @"编辑 Pieces 标题", 0, @"Pieces");
    return;
}

// [0x04edd0..0x04ee68]
+ (void)presentQuoteEditorFrom:(id)presentQuoteEditorFrom completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(piecesQuoteZH));
    r3 = hook_or_fn_0x04eea0(presentQuoteEditorFrom, @"编辑中文寄语", 0, @"生活是由小小美好拼成的画");
    return;
}

@end
