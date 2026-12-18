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
    return [arg0[0x20] drawInRect:arg2];
}

// [0x04e6dc..0x04e75c] // Refs: UIImage
DYVal hook_or_fn_0x04e6dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal cond;
    r1 = [UIImage class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    r3 = hook_or_fn_0x04e5f0(((cond != 0) ? arg1 : 0), r1, arg2, arg3);
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;
}

// [0x04e75c..0x04e7f4] // Refs: UIImage
DYVal hook_or_fn_0x04e75c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x04e79c;
    r2 = [UIImage imageWithData:arg1];
    goto label_0x04e7a0;

label_0x04e79c: ;

label_0x04e7a0: ;
    r3 = hook_or_fn_0x04e5f0(0);
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x04ee94;
    r2 = [arg0[0x20] setPiecesQuoteZH:arg1];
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
    r1 = [UIAlertController alertControllerWithTitle:arg1 message:arg2 preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x30];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x0];
    r6 = [(id)r1 addAction:r5];
    r7 = [(id)arg0 presentViewController:r1 animated:1 completion:0];
    return arg3;

label_0x04efd8: ;
    return (DYVal)DYVal();
}

// [0x04efec..0x04f028]
DYVal hook_or_fn_0x04efec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 setPlaceholder:arg0[0x20]];
    r2 = [(id)arg1 setText:((arg0[0x28] == 0) ? @"" : arg0[0x28])];
    r3 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x04f028..0x04f0d0] // Refs: NSCharacterSet
DYVal hook_or_fn_0x04f028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    if (!arg0[0x28]) goto label_0x04f0c4;
    return (arg0[0x28][0x10])(arg0[0x28], ((r5 == 0) ? @"" : r5), r4, arg3);

label_0x04f0c4: ;
    return ((r5 == 0) ? @"" : r5);
}

// [0x04f0d0..0x04f108]
DYVal hook_or_fn_0x04f0d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x04f0fc;
    r2 = [arg0[0x20] setPiecesTitle:arg1];
    if (!arg0[0x28]) goto label_0x04f0fc;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f0fc: ;
    return arg1;
}

// [0x04f108..0x04f138]
DYVal hook_or_fn_0x04f108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] setCoupleBondLabel:((arg1 == 0) ? @"" : arg1)];
    if (!arg0[0x28]) goto label_0x04f130;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], ((arg1 == 0) ? @"" : arg1), arg3);

label_0x04f130: ;
    return v0;
}

// [0x04f138..0x04f168]
DYVal hook_or_fn_0x04f138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] setDailyCustomQuote:((arg1 == 0) ? @"" : arg1)];
    if (!arg0[0x28]) goto label_0x04f160;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], ((arg1 == 0) ? @"" : arg1), arg3);

label_0x04f160: ;
    return v0;
}

// [0x04f168..0x04f1a0]
DYVal hook_or_fn_0x04f168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x04f194;
    r2 = [arg0[0x20] setHabitTitle:arg1];
    if (!arg0[0x28]) goto label_0x04f194;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f194: ;
    return arg1;
}

// [0x04f1a0..0x04f1d8]
DYVal hook_or_fn_0x04f1a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x04f1cc;
    r2 = [arg0[0x20] setQuickNoteText:arg1];
    if (!arg0[0x28]) goto label_0x04f1cc;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f1cc: ;
    return arg1;
}

// [0x04f1d8..0x04f214]
DYVal hook_or_fn_0x04f1d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 length];
    if (r1 < 8) goto label_0x04f208;
    r2 = [arg0[0x20] setCountdownTargetDate:arg1];
    if (!arg0[0x28]) goto label_0x04f208;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f208: ;
    return arg1;
}

// [0x04f214..0x04f250]
DYVal hook_or_fn_0x04f214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 length];
    if (r1 < 8) goto label_0x04f244;
    r2 = [arg0[0x20] setCoupleStartDate:arg1];
    if (!arg0[0x28]) goto label_0x04f244;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg1, arg3);

label_0x04f244: ;
    return arg1;
}

// [0x04f250..0x04f29c]
DYVal hook_or_fn_0x04f250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x04f290;
    if (arg0[0x30] != 1) goto label_0x04f280;
    r2 = [arg0[0x20] setCoupleLeftName:arg1];
    goto label_0x04f284;

label_0x04f280: ;
    r3 = [(id)v0 setCoupleRightName:v2];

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
    r1 = [arg0[0x20] isEqualToString:@"pieces_add"];
    if (!r1) goto label_0x04f2e8;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 addPiecesImage:arg1 forScope:0];
    goto label_0x04f360;

label_0x04f2e8: ;
    r4 = [arg0[0x20] hasPrefix:@"pieces_add:"];
    if (!r4) goto label_0x04f344;
    r5 = [@"pieces_add:" length];
    r6 = [arg0[0x20] substringFromIndex:r5];
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 addPiecesImage:arg1 forScope:r6];
    goto label_0x04f360;
    r9 = [TKKSConfig shared];
    r10 = [(id)r9 saveNamedImage:arg1 forKey:arg0[0x20]];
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
    r1 = [[DIDYskinImagePickerHelper alloc] init];
    r2 = [(id)r1 setHandler:arg1];
    g_data_0x88b938 = r1;
    r3 = [[PHPickerConfiguration alloc] init];
    r4 = [(id)r3 setSelectionLimit:1];
    r5 = [PHPickerFilter imagesFilter];
    r6 = [(id)r3 setFilter:r5];
    r7 = [(id)r3 setPreferredAssetRepresentationMode:1];
    r8 = [[PHPickerViewController alloc] initWithConfiguration:r3];
    r9 = [(id)r8 setDelegate:r1];
    r10 = [(id)r8 setModalPresentationStyle:1];
    r11 = [(id)arg0 presentViewController:r8 animated:1 completion:0];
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
    r1 = [TKKSConfig shared];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r1 enabled];
    if ((r3 & 1)) goto label_0x05051c;
    r4 = [(id)r1 chatGlassEnabled];
    if ((r4 & 1)) goto label_0x05051c;
    r5 = [(id)r1 profileGlassEnabled];
    if ((r5 & 1)) goto label_0x05051c;
    r6 = [(id)r1 commentStyle];
    if (r6) goto label_0x05051c;
    r7 = [(id)r1 homeDockEnabled];
    if ((r7 & 1)) goto label_0x05051c;
    r8 = [(id)r1 floatingTabBarEnabled];
    if ((r8 & 1)) goto label_0x05051c;
    r9 = [(id)r1 userDetailStyle];
    if (r9) goto label_0x05051c;
    r10 = [(id)r1 profileGridGlassEnabled];
    if ((r10 & 1)) goto label_0x05051c;
    r11 = [(id)r1 profileGridGlowEnabled];
    if ((r11 & 1)) goto label_0x05051c;
    r12 = [(id)r1 sparklesEnabled];
    if ((r12 & 1)) goto label_0x05051c;
    r13 = hook_or_fn_0x45b354(r12, arg1, arg2, arg3);
    if (!(r13 & 1)) goto label_0x050550;

label_0x05051c: ;
    if ((*stack_chk_guard) != v8) goto label_0x050610;
    return 1;
    r14 = [NSArray arrayWithObjects:&local_0x40 count:7];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (!r15) goto label_0x050608;

label_0x0505cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0505dc;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);
    r17 = [(id)r2 boolForKey:(*v8)[0]];
    if ((r17 & 1)) goto label_0x050604;
    if ((0 + 1) < r15) goto label_0x0505d0;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsDYskinMasterEnabled"];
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
    r1 = [TKKSConfig shared];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r1 appearanceMode];
    r4 = [(id)r2 setInteger:r3 forKey:@"DYInsDYskinAppearanceMode"];
    r5 = [(id)r1 liquidGlassMode];
    r6 = [(id)r2 setInteger:r5 forKey:@"DYInsDYskinGlassMode"];
    r7 = [(id)r1 backgroundBlurIntensity];
    r8 = [(id)r2 setInteger:r5 forKey:@"DYInsDYskinBlurIntensity"];
    r9 = [(id)r1 sparklesEnabled];
    r10 = [(id)r2 setBool:r9 forKey:@"DYInsDYskinSparkles"];
    r11 = [(id)r1 chatTopMistEnabled];
    if ((r11 & 1)) goto label_0x050728;
    r12 = [(id)r1 chatBottomMistEnabled];
    if ((r12 & 1)) goto label_0x050728;
    r13 = [(id)r1 msgTopMistEnabled];
    if ((r13 & 1)) goto label_0x050728;
    r14 = [(id)r1 msgBottomMistEnabled];
    if ((r14 & 1)) goto label_0x050728;
    r15 = [(id)r1 profileTopMistEnabled];
    if ((r15 & 1)) goto label_0x050728;
    r16 = [(id)r1 profileBottomMistEnabled];
    if (!(r16 & 1)) goto label_0x050dbc;

label_0x050728: ;

label_0x05072c: ;
    r17 = [(id)r2 setBool:v2 forKey:@"DYInsDYskinFeatherMistAll"];
    r18 = [(id)r1 useSeparatePageWallpapers];
    r19 = [(id)r2 setBool:r18 forKey:@"DYInsDYskinSeparateWallpapers"];
    r20 = hook_or_fn_0x45b354(r19, r18, @"DYInsDYskinSeparateWallpapers");
    r21 = [(id)r1 homeDockEnabled];
    if (r20 == r21) goto label_0x050780;
    r22 = [(id)r1 setHomeDockEnabled:r20];
    if ((r20 & 1)) goto label_0x050780;
    r23 = [(id)r1 floatingTabBarEnabled];
    if (!r23) goto label_0x050780;
    r24 = [(id)r1 setFloatingTabBarEnabled:0];

label_0x050780: ;
    r25 = [(id)r2 boolForKey:@"DYInsDYskinDockGlow"];
    r26 = [(id)r1 homeDockGlowEnabled];
    if (r25 == r26) goto label_0x0507a4;
    r27 = [(id)r1 setHomeDockGlowEnabled:r25];
    r28 = [(id)r1 floatingTabBarEnabled];
    if (!r28) goto label_0x0507b4;
    r29 = [(id)r1 setFloatingTabBarEnabled:0];

label_0x0507b4: ;
    r30 = [(id)r1 hiddenDockTabs];
    r31 = [(id)r30 count];
    if (!r31) goto label_0x0507d8;
    r32 = [(id)r1 setHiddenDockTabs:NSArray0__struct];

label_0x0507d8: ;
    r33 = [(id)r1 dockTabSpacing];
    if (!r33) goto label_0x0507ec;
    r34 = [(id)r1 setDockTabSpacing:0];

label_0x0507ec: ;
    r35 = [(id)r1 dockShowsTitles];
    r36 = [(id)r2 setBool:r35 forKey:@"DYInsDYskinDockShowTitles"];
    r37 = [(id)r1 dockHidesUnreadBadges];
    r38 = [(id)r2 setBool:r37 forKey:@"DYInsDYskinDockHideBadges"];
    r39 = [(id)r1 dockIconPreset];
    r40 = [(id)r2 setInteger:r39 forKey:@"DYInsDYskinDockIconPreset"];
    r41 = [(id)r1 dockFabSide];
    r42 = [(id)r2 setInteger:r41 forKey:@"DYInsDYskinDockFabSide"];
    r43 = [(id)r1 dockFabMode];
    r44 = [(id)r2 setInteger:r43 forKey:@"DYInsDYskinDockFabMode"];
    r45 = [(id)r1 dockFabAction];
    r46 = [(id)r2 setInteger:r45 forKey:@"DYInsDYskinDockFabAction"];
    r47 = [(id)r1 dockAutoCollapseSeconds];
    r48 = [(id)r2 setInteger:r47 forKey:@"DYInsDYskinDockAutoCollapseSec"];
    r49 = [(id)r1 dockCollapseSide];
    r50 = [(id)r2 setInteger:r49 forKey:@"DYInsDYskinDockCollapseSide"];
    r51 = [(id)r1 dockCollapseIcon];
    r52 = [(id)r2 setInteger:r51 forKey:@"DYInsDYskinDockCollapseIcon"];
    r53 = [(id)r1 homeRailGlassStyle];
    r54 = [(id)r2 setInteger:r53 forKey:@"DYInsDYskinHomeRailGlassStyle"];
    r55 = [(id)r1 homeRailIconStyle];
    r56 = [(id)r2 setInteger:r55 forKey:@"DYInsDYskinHomeRailIconStyle"];
    r57 = [(id)r1 homeRailAutoCollapse];
    r58 = [(id)r2 setBool:r57 forKey:@"DYInsDYskinHomeRailAutoCollapse"];
    r59 = [(id)r1 homeRailAutoCollapseSeconds];
    r60 = [(id)r2 setInteger:r59 forKey:@"DYInsDYskinHomeRailAutoCollapseSec"];
    r61 = [(id)r1 homeRailVerticalOffset];
    r62 = [(id)r2 setInteger:r61 forKey:@"DYInsDYskinHomeRailVerticalOffset"];
    r63 = [(id)r1 enabled];
    r64 = [(id)r2 setBool:r63 forKey:@"DYInsDYskinMsgEnabled"];
    r65 = [(id)r1 headerMode];
    r66 = [(id)r2 setInteger:r65 forKey:@"DYInsDYskinMsgHeaderMode"];
    r67 = [(id)r1 messageListStyle];
    r68 = [(id)r2 setInteger:r67 forKey:@"DYInsDYskinMsgListStyle"];
    r69 = [(id)r1 chatTimelineSide];
    r70 = [(id)r2 setInteger:r69 forKey:@"DYInsDYskinChatTimelineSide"];
    r71 = [(id)r1 showBubbleWall];
    r72 = [(id)r2 setBool:r71 forKey:@"DYInsDYskinMsgBubbleWall"];
    r73 = [(id)r1 bubbleWallGravityEnabled];
    r74 = [(id)r2 setBool:r73 forKey:@"DYInsDYskinMsgBubbleGravity"];
    r75 = [(id)r1 boardCardStyle];
    r76 = [(id)r2 setInteger:r75 forKey:@"DYInsDYskinMsgBoardCardStyle"];
    r77 = [(id)r1 showDailySkylightCard];
    r78 = [(id)r2 setBool:r77 forKey:@"DYInsDYskinMsgShowDaily"];
    r79 = [(id)r1 showBoardPiecesCard];
    r80 = [(id)r2 setBool:r79 forKey:@"DYInsDYskinMsgShowBoardPieces"];
    r81 = [(id)r1 showCoupleCard];
    r82 = [(id)r2 setBool:r81 forKey:@"DYInsDYskinMsgShowCouple"];
    r83 = [(id)r1 showCountdownBar];
    r84 = [(id)r2 setBool:r83 forKey:@"DYInsDYskinMsgShowCountdown"];
    r85 = [(id)r1 chatGlassEnabled];
    r86 = [(id)r2 setBool:r85 forKey:@"DYInsDYskinChatEnabled"];
    r87 = [(id)r1 chatStyle];
    r88 = [(id)r2 setInteger:r87 forKey:@"DYInsDYskinChatStyle"];
    r89 = [(id)r1 chatShowTimelineAxisLine];
    r90 = [(id)r2 setBool:r89 forKey:@"DYInsDYskinChatTimelineAxis"];
    r91 = [(id)r1 chatHidePushGuide];
    r92 = [(id)r2 setBool:r91 forKey:@"DYInsDYskinChatHidePushGuide"];
    r93 = [(id)r1 chatHideQuickActionBar];
    r94 = [(id)r2 setBool:r93 forKey:@"DYInsDYskinChatHideQuickBar"];
    r95 = [(id)r1 chatNicknameMarqueeEnabled];
    r96 = [(id)r2 setBool:r95 forKey:@"DYInsDYskinChatNicknameMarquee"];
    r97 = [(id)r1 chatInputMarqueeEnabled];
    r98 = [(id)r2 setBool:r97 forKey:@"DYInsDYskinChatInputMarquee"];
    r99 = [(id)r1 telegramGroupHeaderEnabled];
    r100 = [(id)r2 setBool:r99 forKey:@"DYInsDYskinChatTgGroupHeader"];
    r101 = [(id)r1 telegramAvatarShape];
    r102 = [(id)r2 setInteger:r101 forKey:@"DYInsDYskinChatTgAvatarShape"];
    r103 = [(id)r1 telegramAvatarShapeMode];
    r104 = [(id)r2 setInteger:r103 forKey:@"DYInsDYskinChatTgAvatarShapeMode"];
    r105 = [(id)r1 telegramAvatarSize];
    r106 = [(id)r2 setInteger:r103 forKey:@"DYInsDYskinChatTgAvatarSize"];
    r107 = [(id)r1 telegramAvatarAlign];
    r108 = [(id)r2 setInteger:r107 forKey:@"DYInsDYskinChatTgAvatarAlign"];
    r109 = [(id)r1 telegramDateFormat];
    r110 = [(id)r2 setInteger:r109 forKey:@"DYInsDYskinChatTgDateFormat"];
    r111 = [(id)r1 telegramHeaderFontSize];
    r112 = [(id)r2 setInteger:r109 forKey:@"DYInsDYskinChatTgHeaderFont"];
    r113 = [(id)r1 telegramGroupSpacing];
    r114 = [(id)r2 setInteger:r109 forKey:@"DYInsDYskinChatTgGroupSpacing"];
    r115 = [(id)r1 telegramMessageSpacing];
    r116 = [(id)r2 setInteger:r109 forKey:@"DYInsDYskinChatTgMsgSpacing"];
    r117 = [(id)r1 telegramBubbleMargin];
    r118 = [(id)r2 setInteger:r109 forKey:@"DYInsDYskinChatTgBubbleMargin"];
    r119 = [(id)r1 telegramSmallTimeEnabled];
    r120 = [(id)r2 setBool:r119 forKey:@"DYInsDYskinChatTgSmallTime"];
    r121 = [(id)r1 telegramSmallTimeFontSize];
    r122 = [(id)r2 setInteger:r119 forKey:@"DYInsDYskinChatTgSmallTimeFont"];
    r123 = [(id)r1 telegramNamePillEnabled];
    r124 = [(id)r2 setBool:r123 forKey:@"DYInsDYskinChatTgNamePill"];
    r125 = [(id)r1 telegramNamePillAlpha];
    r126 = [(id)r2 setInteger:r123 forKey:@"DYInsDYskinChatTgNamePillAlpha"];
    r127 = [(id)r1 telegramRailEnabled];
    r128 = [(id)r2 setBool:r127 forKey:@"DYInsDYskinChatTgRail"];
    r129 = [(id)r1 telegramRailSide];
    r130 = [(id)r2 setInteger:r129 forKey:@"DYInsDYskinChatTgRailSide"];
    r131 = [(id)r1 telegramRailButtonSize];
    r132 = [(id)r2 setInteger:r129 forKey:@"DYInsDYskinChatTgRailBtn"];
    r133 = [(id)r1 telegramRailAlpha];
    r134 = [(id)r2 setInteger:r129 forKey:@"DYInsDYskinChatTgRailAlpha"];
    r135 = [(id)r1 telegramSparkEnabled];
    r136 = [(id)r2 setBool:r135 forKey:@"DYInsDYskinChatTgSpark"];
    r137 = [(id)r1 telegramHideNativeTime];
    r138 = [(id)r2 setBool:r137 forKey:@"DYInsDYskinChatTgHideNativeTime"];
    r139 = [(id)r1 profileGlassEnabled];
    r140 = [(id)r2 setBool:r139 forKey:@"DYInsDYskinProfileEnabled"];
    r141 = [(id)r1 profileMode];
    r142 = [(id)r2 setInteger:r141 forKey:@"DYInsDYskinProfileMode"];
    r143 = [(id)r1 profileBackgroundMode];
    r144 = [(id)r2 setInteger:r143 forKey:@"DYInsDYskinProfileBgMode"];
    r145 = [(id)r1 profilePurifyEnabled];
    r146 = [(id)r2 setBool:r145 forKey:@"DYInsDYskinProfilePurify"];
    r147 = [(id)r1 profileStatsGlowEnabled];
    r148 = [(id)r2 setBool:r147 forKey:@"DYInsDYskinProfileStatsGlow"];
    r149 = [(id)r1 profileGridGlassEnabled];
    r150 = [(id)r2 setBool:r149 forKey:@"DYInsDYskinProfileGridGlass"];
    r151 = [(id)r1 profileGridGlowEnabled];
    r152 = [(id)r2 setBool:r151 forKey:@"DYInsDYskinProfileGridGlow"];
    r153 = [(id)r1 userDetailStyle];
    r154 = [(id)r2 setBool:(r153 != 0) forKey:@"DYInsDYskinUserDetailEnabled"];
    if (!r153) goto label_0x050d8c;
    r155 = [(id)r1 userDetailStyle];
    r156 = [(id)r2 setInteger:r155 forKey:@"DYInsDYskinUserDetailStyle"];
    goto label_0x050da0;

label_0x050d8c: ;
    r157 = [(id)r2 integerForKey:@"DYInsDYskinUserDetailStyle"];
    if (r157 <= 0) goto label_0x050db4;
    r158 = [(id)r2 synchronize];
    return r1;

label_0x050db4: ;
    goto label_0x050d80;

label_0x050dbc: ;
    r159 = [(id)r1 userDetailTopMistEnabled];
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
    r1 = [TKKSConfig shared];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = hook_or_fn_0x050614(r2, arg1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x050e70;
    r4 = [(id)r2 boolForKey:@"DYInsDYskinMsgEnabled"];
    r5 = [(id)r1 setEnabled:r4];
    r6 = [(id)r2 boolForKey:@"DYInsDYskinChatEnabled"];
    r7 = [(id)r1 setChatGlassEnabled:r6];
    r8 = [(id)r2 boolForKey:@"DYInsDYskinProfileEnabled"];
    r9 = [(id)r1 setProfileGlassEnabled:r8];
    r10 = [(id)r2 boolForKey:@"DYInsDYskinUserDetailEnabled"];
    if (!r10) goto label_0x050eb0;
    r11 = [(id)r2 integerForKey:@"DYInsDYskinUserDetailStyle"];
    goto label_0x050eb4;
    r12 = [(id)r1 setEnabled:0];
    r13 = [(id)r1 setChatGlassEnabled:0];
    r14 = [(id)r1 setProfileGlassEnabled:0];
    r15 = [(id)r1 setUserDetailStyle:0];
    r16 = [(id)r1 setHomeDockEnabled:0];
    r17 = [(id)r1 setSparklesEnabled:0];
    r18 = [(id)r1 setProfileGridGlassEnabled:0];
    goto label_0x050f08;

label_0x050eb0: ;

label_0x050eb4: ;
    r19 = [(id)r1 setUserDetailStyle:v2];
    r20 = [(id)r2 boolForKey:@"DYInsDYskinHomeRailEnabled"];
    r21 = [(id)r1 setHomeDockEnabled:r20];
    r22 = [(id)r2 boolForKey:@"DYInsDYskinSparkles"];
    r23 = [(id)r1 setSparklesEnabled:r22];
    r24 = [(id)r2 boolForKey:@"DYInsDYskinProfileGridGlass"];
    r25 = [(id)r1 setProfileGridGlassEnabled:r24];
    r26 = [(id)r2 boolForKey:@"DYInsDYskinProfileGridGlow"];

label_0x050f08: ;
    r27 = [(id)r1 setProfileGridGlowEnabled:v2];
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
    r2 = hook_or_fn_0x4c2740(v22, v21, ((r1 != 0) ? @"已自定义 · 长按清除" : @"默认"), &local_0x30);
    r3 = hook_or_fn_0x4c30f0(r2, &local_0x0, ((r1 != 0) ? @"已自定义 · 长按清除" : @"默认"), &local_0x30);
    return r2;
}

// [0x05104c..0x05112c]
DYVal hook_or_fn_0x05104c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    DYVal v21, v22, v30;
    r1 = hook_or_fn_0x4accec(arg0[0x20], v30, arg2, arg3);
    r2 = hook_or_fn_0x4c2740(v22, v21, ((r1 != 0) ? @"已自定义 · 长按清除" : @"默认"), &local_0x30);
    r3 = hook_or_fn_0x4c30f0(r2, &local_0x0, ((r1 != 0) ? @"已自定义 · 长按清除" : @"默认"), &local_0x30);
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
    return DY_SDK_CALL(dispatch_once, 0x88b940, __global_block_0x05119c);
}

// [0x05119c..0x051208] // GlobalBlock struct @ 0x73a228 | Refs: TKKSChatHook, TKKSCommentWallpaperHook, TKKSHomeHook, TKKSMessageHook
DYVal __global_block_invoke_0x05119c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [TKKSMessageHook installHooks];
    r2 = [TKKSChatHook installHooks];
    r3 = [TKKSProfileHook installHooks];
    r4 = [TKKSUserDetailHook installHooks];
    r5 = [TKKSProfileGridCardHook installHooks];
    r6 = [TKKSCommentWallpaperHook installHooks];
    r7 = [TKKSTabBarHook installHooks];
    return [TKKSHomeHook installHooks];
}

// [0x051208..0x05122c] // GlobalBlock struct @ 0x73bac8 | Keys: DYInsDYskinImportShareCode
DYVal __global_block_invoke_0x051208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDYskinImportShareCode", @"导入分享码", @"粘贴应用", __global_block_0x05122c);
}

// [0x05122c..0x05132c] // GlobalBlock struct @ 0x73bae8 | Refs: UIPasteboard
DYVal __global_block_invoke_0x05122c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg2) goto label_0x051310;
    r1 = [UIPasteboard generalPasteboard];
    r2 = [(id)r1 string];
    r3 = [((r2 == 0) ? @"" : r2) containsString:@"TKKS"];
    if ((r3 & 1)) goto label_0x0512b4;
    r4 = [((r2 == 0) ? @"" : r2) containsString:@"DYSKIN"];
    if ((r4 & 1)) goto label_0x0512b4;
    r5 = [((r2 == 0) ? @"" : r2) length];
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x0513fc;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 importShareCode:arg1 errorMessage:&local_0x18];
    if (!r3) goto label_0x0513b4;
    r4 = hook_or_fn_0x050650(r2, arg1, arg1, &local_0x18);
    goto label_0x0513f4;

label_0x0513b4: ;
    r5 = [0 length];
    r6 = [DAITheme presentInsDialogFromViewController:arg0[0x20] symbolName:@"xmark.circle" title:@"导入失败" message:((r5 == 0) ? @"分享码格式无效或已损坏。" : 0) primaryButtonTitle:@"知道了" secondaryButtonTitle:0 onPrimary:@"分享码格式无效或已损坏。" onSecondary:v9];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 exportShareCode];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x0514d4;
    r4 = [UIPasteboard generalPasteboard];
    r5 = [(id)r4 setString:r2];
    r6 = [(id)r2 length];
    if (r6 ls 64) goto label_0x051504;
    r7 = [(id)r2 substringToIndex:64];
    r8 = [(id)r7 stringByAppendingString:@"..."];
    goto label_0x05150c;
    r9 = [DAITheme presentInsDialogFromViewController:arg2 symbolName:@"exclamationmark.triangle" title:@"导出失败" message:@"当前无可导出的 DySkin 配置。" primaryButtonTitle:@"知道了" secondaryButtonTitle:0 onPrimary:@selector(iconOnlyMode) onSecondary:v9];
    goto label_0x051568;

label_0x05150c: ;
    r10 = [NSString stringWithFormat:@"已将 DySkin 配置分享码复制到剪贴板（不含壁纸与私人文案）：\n%@"];
    r11 = [DAITheme presentInsDialogFromViewController:arg2 symbolName:@"doc.on.clipboard" title:@"分享码已复制" message:r10 primaryButtonTitle:@"完成" secondaryButtonTitle:0 onPrimary:@selector(iconOnlyMode) onSecondary:v9];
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
    r3 = [[DIDYskinPresetPreviewVC alloc] initWithTitle:@"他人主页装扮风格" kind:3 options:arg0[0x20] selectedIndex:(((r2 - 4) < -3) ? 0 : (r2 - 1)) onApply:__global_block_0x051730];
    r4 = [(id)arg2 navigationController];
    if (!r4) goto label_0x051690;
    r5 = [(id)arg2 navigationController];
    r6 = [(id)r5 pushViewController:r3 animated:1];
    goto label_0x051694;
    r7 = [(id)r5 presentViewController:r3 animated:1 completion:0];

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
    r2 = [arg0[0x20] count];
    return [arg0[0x20] objectAtIndexedSubscript:(((((r2 < r1) ? r2 : r1) > 1) ? ((r2 < r1) ? r2 : r1) : (0 + 1)) - 1)];
}

// [0x0516e4..0x051730] // Refs: NSUserDefaults
DYVal hook_or_fn_0x0516e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:arg0];
    return r2;
}

// [0x051730..0x0517b4] // GlobalBlock struct @ 0x73ba68 | Keys: DYInsDYskinUserDetailEnabled, DYInsDYskinUserDetailStyle | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x051730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setInteger:(((v8 < 2) ? v8 : 2) + 1) forKey:@"DYInsDYskinUserDetailStyle"];
    r3 = [(id)r1 synchronize];
    r4 = [(id)r1 boolForKey:@"DYInsDYskinUserDetailEnabled"];
    if (!r4) goto label_0x0517a4;
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 setUserDetailStyle:(((v8 < 2) ? v8 : 2) + 1)];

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
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = hook_or_fn_0x0516e4(@"DYInsDYskinUserDetailStyle", arg1, arg2, arg3);
    if (!r2) goto label_0x0518d0;
    r5 = [(id)r3 boolForKey:@"DYInsStyleOtherProfileUI"];
    if (!r5) goto label_0x0518d8;
    r6 = hook_or_fn_0x4c3bac(@"DySkin 他人主页装扮", @"他人主页 Ins 风格", &local_0x30, &local_0x8);
    goto label_0x051914;

label_0x0518d0: ;
    goto label_0x0518e8;
    r7 = [(id)r3 setInteger:0 forKey:@"DYInsDYskinUserDetailStyle"];
    r8 = [(id)r3 synchronize];
    r9 = [TKKSConfig shared];
    r10 = [(id)r9 setUserDetailStyle:0];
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
    r1 = [arg0[0x20] setBool:0 forKey:@"DYInsStyleOtherProfileUI"];
    r2 = [(id)r1 setInteger:0 forKey:@"DYInsDYskinUserDetailStyle"];
    r3 = [arg0[0x20] synchronize];
    r4 = hook_or_fn_0x45686c(r3, arg1, 0, @"DYInsDYskinUserDetailStyle");
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 setUserDetailStyle:arg0[0x28]];
    r7 = hook_or_fn_0x4b5278(r5, arg1, arg0[0x28], @"DYInsDYskinUserDetailStyle");
    return hook_or_fn_0x37222c(@"他人主页装扮", 1, arg0[0x28], @"DYInsDYskinUserDetailStyle");
}

// [0x051988..0x0519cc] // Keys: DYInsDYskinUserDetailEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x051988(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] setBool:0 forKey:@"DYInsDYskinUserDetailEnabled"];
    r2 = [arg0[0x20] synchronize];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 setUserDetailStyle:0];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setProfileGridGlowEnabled:r1];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setProfileGridGlassEnabled:r1];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setProfileStatsGlowEnabled:r1];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setProfilePurifyEnabled:r1];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setProfileBackgroundMode:r1];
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
    r3 = [[DIDYskinPresetPreviewVC alloc] initWithTitle:@"我的主页装扮与预览" kind:2 options:arg0[0x20] selectedIndex:r2 onApply:__global_block_0x051e0c];
    r4 = [(id)arg2 navigationController];
    if (!r4) goto label_0x051da4;
    r5 = [(id)arg2 navigationController];
    r6 = [(id)r5 pushViewController:r3 animated:1];
    goto label_0x051da8;
    r7 = [(id)r5 presentViewController:r3 animated:1 completion:0];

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
    r2 = [arg0[0x20] count];
    if (r1 >= r2) goto label_0x051df4;
    r3 = [arg0[0x20] objectAtIndexedSubscript:r1];
    goto label_0x051e04;

label_0x051df4: ;
    r4 = [arg0[0x20] firstObject];

label_0x051e04: ;
    return v0;
}

// [0x051e0c..0x051e70] // GlobalBlock struct @ 0x73b8a8 | Keys: DYInsDYskinProfileMode | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x051e0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setInteger:arg1 forKey:@"DYInsDYskinProfileMode"];
    r3 = [(id)r1 synchronize];
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 setProfileMode:arg1];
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
    r3 = NSUserDefaults.standardUserDefaults;
    if (!r2) goto label_0x051f64;
    r4 = [(id)r3 boolForKey:@"DYInsStyleProfileUI"];
    if (!r4) goto label_0x051f64;
    r5 = hook_or_fn_0x4c3bac(@"DySkin 我的主页装扮", @"个人主页 Ins 风格", &local_0x28, &local_0x0);
    goto label_0x051f90;
    r6 = [TKKSConfig shared];
    r7 = [(id)r6 setProfileGlassEnabled:NSConcreteStackBlock];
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
    r1 = [arg0[0x20] setBool:0 forKey:@"DYInsStyleProfileUI"];
    r2 = [arg0[0x20] synchronize];
    r3 = hook_or_fn_0x45686c(r2, arg1, 0, @"DYInsStyleProfileUI");
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 setProfileGlassEnabled:1];
    r6 = hook_or_fn_0x4b5278(r4, arg1, 1, @"DYInsStyleProfileUI");
    return hook_or_fn_0x37222c(@"我的主页装扮", 1, 1, @"DYInsStyleProfileUI");
}

// [0x051ff4..0x052038] // Keys: DYInsDYskinProfileEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x051ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] setBool:0 forKey:@"DYInsDYskinProfileEnabled"];
    r2 = [arg0[0x20] synchronize];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 setProfileGlassEnabled:0];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setTelegramHideNativeTime:r1];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setTelegramSparkEnabled:r1];
    return r2;
}

// [0x052160..0x05218c] // GlobalBlock struct @ 0x73b788 | Keys: DYInsDYskinChatTgRailAlpha
DYVal __global_block_invoke_0x052160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgRailAlpha", @"Duo 式 · 悬浮钮组玻璃浓度", @"30% ~ 100%，默认 92%。调液态玻璃染色浓度，越高越实。", 30);
}

// [0x05218c..0x0521c8] // GlobalBlock struct @ 0x73b7a8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x05218c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setTelegramRailAlpha:arg2];
    return r1;
}

// [0x0521c8..0x052200] // GlobalBlock struct @ 0x73b748 | Keys: DYInsDYskinChatTgRailBtn
DYVal __global_block_invoke_0x0521c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgRailBtn", @"Duo 式 · 悬浮钮大小", @"40 ~ 56pt，默认 48pt。", 40);
}

// [0x052200..0x052238] // GlobalBlock struct @ 0x73b768 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setTelegramRailButtonSize:arg2];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setTelegramRailSide:r1];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setTelegramRailEnabled:r1];
    return r2;
}

// [0x05235c..0x052388] // GlobalBlock struct @ 0x73b688 | Keys: DYInsDYskinChatTgNamePillAlpha
DYVal __global_block_invoke_0x05235c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgNamePillAlpha", @"Duo 式 · 名字胶囊玻璃浓度", @"30% ~ 100%，默认 92%。调液态玻璃染色浓度，越高越实。", 30);
}

// [0x052388..0x0523c4] // GlobalBlock struct @ 0x73b6a8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052388(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setTelegramNamePillAlpha:arg2];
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
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 setTelegramNamePillEnabled:r1];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 telegramSmallTimeColorHex];
    r3 = [(id)r2 length];
    return ((r3 == 0) ? @"自动" : r2);
}

// [0x052500..0x052590] // GlobalBlock struct @ 0x73b608 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 telegramSmallTimeColorHex];
    r3 = hook_or_fn_0x05259c(arg2, @"Duo 式小时间颜色", r2, &local_0x8);
    return r1;
}

// [0x052590..0x05259c]
DYVal hook_or_fn_0x052590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setTelegramSmallTimeColorHex:arg1];
}

// [0x05259c..0x0528c8] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSString
DYVal hook_or_fn_0x05259c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x30, local_0x70, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x0528a4;
    r1 = [NSMutableArray array];
    r2 = [@[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]] countByEnumeratingWithState:&local_0xa0 objects:&local_0xe0 count:16];
    if (!r2) goto label_0x052780;

label_0x052630: ;

label_0x052634: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x05264c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]]);

label_0x05264c: ;
    r4 = [v8[0] objectAtIndexedSubscript:0];
    r5 = [v8[0] objectAtIndexedSubscript:1];
    r6 = [((arg2 == 0) ? @"" : arg2) uppercaseString];
    r7 = [(id)r5 uppercaseString];
    r8 = [(id)r6 isEqualToString:r7];
    if (!(r8 & 1)) goto label_0x0526d4;
    r9 = [NSString stringWithFormat:@"%@  ✓"];
    goto label_0x0526dc;
    r10 = [(id)r5 length];
    if (!r10) goto label_0x0526ec;
    goto label_0x0526fc;
    r11 = [((arg2 == 0) ? @"" : arg2) length];

label_0x0526fc: ;
    r12 = [DAIInsDialogAction actionWithTitle:r4 style:((r11 == 0) ? 1 : (1 + 1)) handler:&local_0x70];
    r13 = [(id)r1 addObject:r12];
    if ((0 + 1) < r2) goto label_0x052634;
    r14 = [@[@[@"跟随系统自动配色", @""], @[@"纯白 (#FFFFFF)", @"#FFFFFF"], @[@"深墨 (#1C1C1E)", @"#1C1C1E"], @[@"晴空蓝 (#4DA3FF)", @"#4DA3FF"], @[@"樱花粉 (#FF7EB6)", @"#FF7EB6"], @[@"暖阳金 (#FFB340)", @"#FFB340"], @[@"薄荷绿 (#34C759)", @"#34C759"], @[@"丁香紫 (#AF52DE)", @"#AF52DE"]] countByEnumeratingWithState:&local_0xa0 objects:&local_0xe0 count:16];
    if (r14) goto label_0x052630;

label_0x052780: ;
    r15 = [DAIInsDialogAction actionWithTitle:@"自定义十六进制色值..." style:0 handler:&local_0x30];
    r16 = [(id)r1 addObject:r15];
    r17 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r18 = [(id)r1 addObject:r17];
    r19 = [((arg2 == 0) ? @"" : arg2) length];
    if (!r19) goto label_0x05285c;
    r20 = [NSString stringWithFormat:@"当前颜色：%@"];
    goto label_0x052864;

label_0x05285c: ;

label_0x052864: ;
    r21 = [DAITheme presentInsActionsDialogFromViewController:(0 + 1) symbolName:@"paintpalette" title:r14 message:@"当前跟随明暗自动配色" actions:r1];
    if (!r19) goto label_0x052888;
    if ((*stack_chk_guard) != v8) goto label_0x0528c4;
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
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)arg1 stringByTrimmingCharactersInSet:r1];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x0529e0;
    r4 = [(id)r2 hasPrefix:@"#"];
    if ((r4 & 1)) goto label_0x0529e0;
    r5 = [@"#" stringByAppendingString:r2];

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
    r2 = [@"DySkin" copy];
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, presentFromViewController);

label_0x04e878: ;
    return;
}

// [0x04e88c..0x04e910]
+ (void)presentNamedImagePickerForKey:(id)presentNamedImagePickerForKey fromViewController:(id)fromViewController completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x0;
    if (!fromViewController) goto label_0x04e8fc;
    r1 = presentNamedImagePickerForKey.length;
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
    r1 = [TKKSConfig shared];
    if (!(presentCoupleNameEditorIsLeft & 1)) goto label_0x04e968;
    r2 = [(id)r1 coupleLeftName];
    goto label_0x04e980;

label_0x04e968: ;
    r3 = [(id)v0 coupleRightName];
    r4 = hook_or_fn_0x04eea0(from, @"编辑右侧昵称", 0, @"输入昵称");
    return;

label_0x04e980: ;
    return;
}

// [0x04e9e4..0x04ea88]
+ (void)presentCoupleInfoEditorFrom:(id)presentCoupleInfoEditorFrom completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 coupleStartDate];
    r3 = hook_or_fn_0x04eea0(presentCoupleInfoEditorFrom, @"纪念日开始日期", @"格式：yyyy-MM-dd", @"2024-05-20");
    return;
}

// [0x04ea88..0x04eb2c]
+ (void)presentCountdownEditorFrom:(id)presentCountdownEditorFrom completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 countdownTargetDate];
    r3 = hook_or_fn_0x04eea0(presentCountdownEditorFrom, @"倒计时目标日期", @"格式：yyyy-MM-dd", @"2026-12-31");
    return;
}

// [0x04eb2c..0x04ed38]
+ (void)presentBoardCardEditor:(NSInteger)presentBoardCardEditor from:(id)from completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = [TKKSConfig shared];
    if (presentBoardCardEditor == 2) goto label_0x04ec54;
    if (presentBoardCardEditor == 1) goto label_0x04ebe8;
    if (presentBoardCardEditor) goto label_0x04ecbc;
    r2 = [(id)r1 coupleBondLabel];
    r3 = hook_or_fn_0x04eea0(from, @"编辑纪念日便签", 0, @"相爱 / 写点什么...");
    goto label_0x04ed18;

label_0x04ebe8: ;
    r4 = [(id)v0 dailyCustomQuote];
    r5 = hook_or_fn_0x04eea0(from, @"编辑日签文案", 0, @"输入自定义治愈签语（留空默认）");
    goto label_0x04ed18;

label_0x04ec54: ;
    r6 = [(id)v0 habitTitle];
    r7 = hook_or_fn_0x04eea0(from, @"编辑每日打卡标题", 0, @"每日喝水 & 早睡");
    goto label_0x04ed18;

label_0x04ecbc: ;
    r8 = [(id)v0 quickNoteText];
    r9 = hook_or_fn_0x04eea0(from, @"编辑手账便签", 0, @"写点什么...");

label_0x04ed18: ;
    return;
}

// [0x04ed38..0x04edd0]
+ (void)presentTitleSubtitleEditorFrom:(id)presentTitleSubtitleEditorFrom completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 piecesTitle];
    r3 = hook_or_fn_0x04eea0(presentTitleSubtitleEditorFrom, @"编辑 Pieces 标题", 0, @"Pieces");
    return;
}

// [0x04edd0..0x04ee68]
+ (void)presentQuoteEditorFrom:(id)presentQuoteEditorFrom completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 piecesQuoteZH];
    r3 = hook_or_fn_0x04eea0(presentQuoteEditorFrom, @"编辑中文寄语", 0, @"生活是由小小美好拼成的画");
    return;
}

@end
