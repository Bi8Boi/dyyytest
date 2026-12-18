// ============================================================================
//  DIWorkDataPanelVC.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIWorkDataPanelVC : UIViewController <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x8875f0 | Instance Size: 320 bytes
//  Members   : 41 ivars, 45 properties, 100 methods, 54 helper/hook funcs
//  Pref Keys : DYInsCustomParseEnabled, DYInsCustomParseURL, DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
//  Class Refs: CAGradientLayer, CAShapeLayer, DIInsParsedResult, DIInsParsedStream, DIWorkDataAPIConfigVC, DIWorkDataWindow, DKMediaCandidate, DKMediaSaveItem (+39 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3aac98..0x3aad38] // Refs: NSData, NSDictionary, NSJSONSerialization, NSMutableDictionary
DYVal hook_or_fn_0x3aac98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3aad98(arg0, arg1, arg2, arg3);
    r2 = [NSData dataWithContentsOfFile:r1];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x3aad10;
    r4 = [NSJSONSerialization JSONObjectWithData:r2 options:0 error:0];
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, r2, 0);
    if (!(r6 & 1)) goto label_0x3aad0c;
    r7 = [(id)r4 mutableCopy];
    goto label_0x3aad28;

label_0x3aad10: ;
    r8 = [NSMutableDictionary dictionary];
    return r8;

label_0x3aad0c: ;
label_0x3aad28: ;
    return (DYVal)DYVal();
}

// [0x3aad38..0x3aad98] // Refs: NSJSONSerialization
DYVal hook_or_fn_0x3aad38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSJSONSerialization dataWithJSONObject:((arg0 == 0) ? NSDictionary0__struct : arg0) options:0 error:0];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3aad8c;
    r3 = hook_or_fn_0x3aad98(r2, arg1, ((arg0 == 0) ? NSDictionary0__struct : arg0), 0);
    r4 = [(id)r1 writeToFile:r3 atomically:1];

label_0x3aad8c: ;
    return r1;
}

// [0x3aad98..0x3aadf0]
DYVal hook_or_fn_0x3aad98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 stringByAppendingPathComponent:@"DYins_CustomParseConfig.json"];
    return r3;
}

// [0x3aadf0..0x3aae54]
DYVal hook_or_fn_0x3aadf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] cardGlass];
    r4 = [(id)r3 setAlpha:1];
    r5 = [arg0[0x20] cardGlass];
    r6 = [(id)r5 setTransform:&local_0x0];
    return r5;
}

// [0x3aae54..0x3ab008] // Refs: UIButton, UIFont, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x3aae54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v4, v5, v6;
    double d0 = 0.0, d2 = 0.0;
    r1 = [UIButton buttonWithType:1];
    r2 = [(id)r1 setFrame:CGRectMake(d0, 0.0, d2, 44)];
    r3 = [(id)r1 setBackgroundColor:arg3];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:22];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setBorderWidth:0.7];
    if (!v5) goto label_0x3aaf34;
    r8 = [(id)v5 CGColor];
    r9 = [(id)r1 layer];
    r10 = [(id)r9 setBorderColor:r8];
    r11 = [(id)r1 setTintColor:v4];
    r12 = [(id)r1 setTitleColor:v4 forState:0];
    r13 = [UIFont systemFontOfSize:v4 weight:0];
    r14 = [(id)r1 titleLabel];
    r15 = [(id)r14 setFont:r13];
    r16 = [(id)r1 setTitle:arg1 forState:0];
    r17 = [(id)arg2 length];
    if (!r17) goto label_0x3aafe8;
    r18 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:0];
    r19 = [UIImage systemImageNamed:arg2 withConfiguration:r18];
    r20 = [(id)r1 setImage:r19 forState:0];
    r21 = [(id)r1 setImageEdgeInsets:r19];

label_0x3aafe8: ;
    r22 = [(id)r1 addTarget:arg0[0x20] action:v6 forControlEvents:64];
    return r1;

label_0x3aaf34: ;
    return (DYVal)DYVal();
}

// [0x3ab008..0x3ab010]
DYVal hook_or_fn_0x3ab008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutCard];
}

// [0x3ab010..0x3ab018]
DYVal hook_or_fn_0x3ab010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutCard];
}

// [0x3aecc4..0x3aed30]
DYVal hook_or_fn_0x3aecc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] cardGlass];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = [arg0[0x20] cardGlass];
    r7 = [(id)r6 setTransform:&local_0x0];
    return r6;
}

// [0x3aed30..0x3aed6c] // GlobalBlock struct @ 0x749aa8
DYVal __global_block_invoke_0x3aed30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!g_data_0x88bc40) goto label_0x3aed64;
    r1 = [(id)g_data_0x88bc40 setHidden:1];
    r2 = [(id)g_data_0x88bc40 setRootViewController:0];
    g_data_0x88bc40 = 0;
    return g_data_0x88bc40;

label_0x3aed64: ;
    return v0;
}

// [0x3aed6c..0x3aedf4] // Refs: UIImpactFeedbackGenerator, UIPasteboard
DYVal hook_or_fn_0x3aed6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3aede0;
    r2 = [UIPasteboard generalPasteboard];
    r3 = [(id)r2 setString:arg0];
    r4 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r5 = [(id)r4 impactOccurred];
    r6 = [(id)arg1 length];
    r7 = hook_or_fn_0x3aaaf4(((r6 == 0) ? @"已复制" : arg1), 2, arg2, arg3);
    return arg0;

label_0x3aede0: ;
    return (DYVal)DYVal();
}

// [0x3aedf4..0x3aee18]
DYVal hook_or_fn_0x3aedf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) queryRemotePlayCountIfConfiguredWithTopPrompt:1];
    return *(arg0 + 0x20);
}

// [0x3aee18..0x3aee70]
DYVal hook_or_fn_0x3aee18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;
}

// [0x3aee70..0x3aef90] // Refs: DIWorkDataAPIConfigVC, DIWorkDataWindow, UIColor
DYVal hook_or_fn_0x3aee70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = hook_or_fn_0x3aef90(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x3aeea8;
    goto label_0x3aeec0;

label_0x3aeea8: ;
    r2 = [(id)r1 windowScene];
    if (!r2) goto label_0x3aef84;

label_0x3aeec0: ;
    if (!g_data_0x88bc48) goto label_0x3aeeec;
    r3 = [(id)g_data_0x88bc48 setAllowKeyInput:0];
    r4 = [(id)g_data_0x88bc48 setHidden:1];
    r5 = [(id)g_data_0x88bc48 setRootViewController:0];
    g_data_0x88bc48 = 0;
    r6 = [[DIWorkDataWindow alloc] initWithWindowScene:r2];
    r7 = [(id)r6 setAllowKeyInput:1];
    r8 = [(id)r6 setWindowLevel:1];
    r9 = [UIColor clearColor];
    r10 = [(id)r6 setBackgroundColor:r9];
    r11 = [DIWorkDataAPIConfigVC new];
    r12 = [(id)r11 setTargetScene:r2];
    r13 = [(id)r11 setPreviousKeyWindow:r1];
    r14 = [(id)r11 setOnSaved:arg0[0x28]];
    r15 = [(id)r6 setRootViewController:r11];
    g_data_0x88bc48 = r6;
    r16 = [(id)r6 makeKeyAndVisible];

label_0x3aef84: ;
    return r1;

label_0x3aeeec: ;
    return (DYVal)DYVal();
}

// [0x3aef90..0x3af1bc] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x3aef90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x100, local_0x180, local_0x200, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x3af094;
    r1 = [(id)arg0 windows];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf0) count:16];
    if (!r2) goto label_0x3af01c;

label_0x3aefd8: ;

label_0x3aefdc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3aefec;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x3aefec: ;
    r4 = [v8[0] isKeyWindow];
    if (!r4) goto label_0x3af004;
    r5 = [v8[0] isHidden];
    if (!r5) goto label_0x3af188;
    if ((0 + 1) < r2) goto label_0x3aefdc;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf0) count:16];
    if (r6) goto label_0x3aefd8;
    r7 = [(id)arg0 windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x80 objects:&local_0x200 count:16];
    if (!r8) goto label_0x3af090;

label_0x3af04c: ;
    if ((*v8) == (*v8)) goto label_0x3af05c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x3af05c: ;
    r10 = [v8[0] isHidden];
    if ((r10 & 1)) goto label_0x3af078;
    r11 = [v8[0] windowLevel];
    if (d0 == d8) goto label_0x3af188;
    if ((0 + 1) < r8) goto label_0x3af050;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x80 objects:&local_0x200 count:16];
    if (r12) goto label_0x3af04c;
    r13 = UIApplication.sharedApplication;
    r14 = [(id)r13 connectedScenes];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x40 objects:&local_0x180 count:16];
    if (!r15) goto label_0x3af180;

label_0x3af0d8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3af0e8;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);
    r17 = [UIWindowScene class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r17);
    if (!(r18 & 1)) goto label_0x3af168;
    r19 = [(*v8)[0] windows];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x100 count:16];
    if (!r20) goto label_0x3af160;

label_0x3af124: ;
    if ((*v8) == (*(*v8))) goto label_0x3af134;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);
    r22 = [(*v8)[0] isKeyWindow];
    if (!r22) goto label_0x3af148;
    r23 = [(*v8)[0] isHidden];
    if (!r23) goto label_0x3af190;
    if ((0 + 1) < r20) goto label_0x3af128;
    r24 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x100 count:16];
    if (r24) goto label_0x3af124;
    if ((0 + 1) < r15) goto label_0x3af0dc;
    r25 = [(id)r14 countByEnumeratingWithState:&local_0x40 objects:&local_0x180 count:16];
    if (r25) goto label_0x3af0d8;

label_0x3af180: ;
    goto label_0x3af198;
    goto label_0x3af198;
    if ((*stack_chk_guard) != v8) goto label_0x3af1b8;
    return 0;

label_0x3af1b8: ;

label_0x3af004: ;
label_0x3af01c: ;
label_0x3af050: ;
label_0x3af078: ;
label_0x3af090: ;
label_0x3af094: ;
label_0x3af0dc: ;
label_0x3af0e8: ;
label_0x3af128: ;
label_0x3af134: ;
label_0x3af148: ;
label_0x3af160: ;
label_0x3af168: ;
label_0x3af188: ;
label_0x3af190: ;
label_0x3af198: ;
    return (DYVal)DYVal();
}

// [0x3af1bc..0x3af310] // Refs: NSMutableArray, NSString
DYVal hook_or_fn_0x3af1bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v1, v3;
    r1 = [NSMutableArray array];
    r2 = [(id)arg1 length];
    if (r2) goto label_0x3af284;
    r3 = [(id)arg2 length];
    if (!r3) goto label_0x3af284;
    r4 = [NSString stringWithFormat:@"https://api.tikhub.io/api/v1/douyin/app/v3/fetch_video_statistics?aweme_ids=%@"];
    r5 = [(id)r1 addObject:r4];
    r6 = [NSString stringWithFormat:@"https://api.tikhub.dev/api/v1/douyin/app/v3/fetch_video_statistics?aweme_ids=%@"];
    r7 = [(id)r1 addObject:r6];
    r8 = [NSString stringWithFormat:@"https://api.tikhub.io/api/v1/douyin/app/v3/fetch_one_video?aweme_id=%@"];
    r9 = [(id)r1 addObject:r8];
    r10 = [NSString stringWithFormat:@"https://api.tikhub.dev/api/v1/douyin/app/v3/fetch_one_video?aweme_id=%@"];
    goto label_0x3af2e4;
    r11 = [(id)arg1 length];
    if (!r11) goto label_0x3af2f0;
    r12 = hook_or_fn_0x3afb40(arg1, arg0, @"https://api.tikhub.dev/api/v1/douyin/app/v3/fetch_one_video?aweme_id=%@", arg3);
    r13 = [(id)arg2 length];
    if (!r13) goto label_0x3af2e0;
    r14 = [(id)r12 containsString:@"{key}"];
    if (!r14) goto label_0x3af2e0;
    r15 = [(id)r12 stringByReplacingOccurrencesOfString:@"{key}" withString:arg2];
    goto label_0x3af2e4;

label_0x3af2e0: ;
    r16 = [(id)r1 addObject:r15];
    goto label_0x3af2f4;

label_0x3af2f0: ;

label_0x3af2f4: ;
    *arg3 = 0;
    return r1;

label_0x3af284: ;
label_0x3af2e4: ;
    return (DYVal)DYVal();
}

// [0x3af310..0x3af314]
DYVal hook_or_fn_0x3af310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x3af314..0x3af318]
DYVal hook_or_fn_0x3af314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x3af318..0x3af360]
DYVal hook_or_fn_0x3af318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x3af32c;
    return arg0;

label_0x3af32c: ;
    *(v8 + 0x18) = 1;
    if (!v0[0x30][0x8][0x28]) goto label_0x3af350;
    return [v0[0x30][0x8][0x28] dismiss];

label_0x3af350: ;
    return hook_or_fn_0x02e578(@"di_work_data_load", v0[0x20]);
}

// [0x3af360..0x3af364]
DYVal hook_or_fn_0x3af360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20][0x8][0x18];
}

// [0x3af364..0x3af4c8]
DYVal hook_or_fn_0x3af364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    if (!arg0[0x28][0x8][0x28]) goto label_0x3af38c;
    r1 = [arg0[0x28][0x8][0x28] dismiss];
    goto label_0x3af3a0;

label_0x3af38c: ;
    if (arg0[0x38] != 1) goto label_0x3af3a0;
    r2 = hook_or_fn_0x02e578(@"di_work_data_load", arg0[0x20]);
    if (!*(arg0 + 0x30)) goto label_0x3af4bc;
    r3 = [(id)*(arg0 + 0x30) setQueryingRemote:0];
    if (arg1 < 1) goto label_0x3af4a0;
    r4 = [(id)*(arg0 + 0x30) setPlayCount:arg1];
    r5 = [(id)*(arg0 + 0x30) setRemoteFailed:0];
    if (!arg2) goto label_0x3af4ac;
    r6 = hook_or_fn_0x3af844(arg2, @[@"digg_count", @"diggCount"], 0);
    r7 = hook_or_fn_0x3af844(arg2, @[@"comment_count", @"commentCount"], 0);
    r8 = hook_or_fn_0x3af844(arg2, @[@"collect_count", @"collectCount", @"favorite_count", @"favoriteCount"], 0);
    r9 = hook_or_fn_0x3af844(arg2, @[@"share_count", @"shareCount"], 0);
    r10 = hook_or_fn_0x3af844(arg2, @[@"download_count", @"downloadCount"], 0);
    if (!r6) goto label_0x3af450;
    r11 = [(id)*(arg0 + 0x30) setDiggCount:r6];

label_0x3af450: ;
    if (!r7) goto label_0x3af464;
    r12 = [(id)*(arg0 + 0x30) setCommentCount:r7];

label_0x3af464: ;
    if (!r8) goto label_0x3af478;
    r13 = [(id)*(arg0 + 0x30) setCollectCount:r8];

label_0x3af478: ;
    if (!r9) goto label_0x3af48c;
    r14 = [(id)*(arg0 + 0x30) setShareCount:r9];

label_0x3af48c: ;
    if (!r10) goto label_0x3af4ac;
    r15 = [(id)*(arg0 + 0x30) setDownloadCount:r10];
    goto label_0x3af4a8;

label_0x3af4a0: ;
    r16 = [(id)v0 setRemoteFailed:1];
    r17 = [(id)*(arg0 + 0x30) refreshStatGridValues];

label_0x3af4bc: ;
    return arg2;

label_0x3af3a0: ;
label_0x3af4a8: ;
label_0x3af4ac: ;
    return (DYVal)DYVal();
}

// [0x3af4c8..0x3af6fc] // Refs: NSMutableURLRequest, NSURL, NSURLSession
DYVal hook_or_fn_0x3af4c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x50;
    DYVal v4;
    if (!v4) goto label_0x3af50c;
    r1 = (v4[0x10])(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3af6e4;
    r2 = [(id)arg0 count];
    if (arg1 >= r2) goto label_0x3af5ac;
    r3 = [(id)arg0 objectAtIndexedSubscript:arg1];
    r4 = [NSURL URLWithString:r3];
    if (!r4) goto label_0x3af5f0;
    r5 = [NSMutableURLRequest requestWithURL:r4 cachePolicy:1 timeoutInterval:v4];
    r6 = [(id)r5 setValue:@"application/json, */*" forHTTPHeaderField:@"Accept"];
    r7 = [(id)arg2 length];
    if (!r7) goto label_0x3af650;
    r8 = [(id)arg2 lowercaseString];
    r9 = [(id)r8 hasPrefix:@"bearer "];
    if (!r9) goto label_0x3af608;
    goto label_0x3af624;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x50, @"bearer ", @"Accept");
    goto label_0x3af6e0;

label_0x3af5f0: ;
    r11 = hook_or_fn_0x3af4c8(arg0, (arg1 + 1), arg2, arg3);
    goto label_0x3af6e0;

label_0x3af608: ;
    r12 = [@"Bearer " stringByAppendingString:arg2];
    r13 = [(id)r5 setValue:r12 forHTTPHeaderField:@"Authorization"];
    if ((arg3 & 1)) goto label_0x3af64c;
    r14 = [(id)r5 setValue:arg2 forHTTPHeaderField:@"X-API-Key"];

label_0x3af650: ;
    r15 = [NSURLSession sharedSession];
    r16 = [(id)r15 dataTaskWithRequest:r5 completionHandler:&local_0x0];
    r17 = [(id)r16 resume];
    return arg0;

label_0x3af50c: ;
label_0x3af5ac: ;
label_0x3af624: ;
label_0x3af64c: ;
label_0x3af6e0: ;
label_0x3af6e4: ;
    return (DYVal)DYVal();
}

// [0x3af6fc..0x3af73c]
DYVal hook_or_fn_0x3af6fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x3af718;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if ((arg0[0x20] & 1)) goto label_0x3af734;

label_0x3af718: ;
    if (!arg0[0x28]) goto label_0x3af734;
    return (arg0[0x28][0x10])(arg0[0x28], 0, 0, arg0[0x28][0x10]);

label_0x3af734: ;
    return v0;
}

// [0x3af73c..0x3af844] // Refs: NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x3af73c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v8;
    if (!arg0[0x30]) goto label_0x3af76c;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if ((arg0[0x30] & 1)) goto label_0x3af830;

label_0x3af76c: ;
    if (arg3) goto label_0x3af818;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3af818;
    r2 = [NSJSONSerialization JSONObjectWithData:arg1 options:0 error:0];
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg1, 0);
    if (!(r4 & 1)) goto label_0x3af814;
    r5 = hook_or_fn_0x3af844(r2, @[@"play_count_exact", @"play_count", @"playCount", @"play_count_fuzzy", @"view_count", @"views"], 0, 0);
    if (!r5) goto label_0x3af814;
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 0, 0);
    goto label_0x3af830;

label_0x3af818: ;
    r7 = hook_or_fn_0x3af4c8((v8 + 1), arg0[0x38][0x48]);
    return arg1;

label_0x3af814: ;
label_0x3af830: ;
    return (DYVal)DYVal();
}

// [0x3af844..0x3afa54] // Refs: NSArray, NSDictionary
DYVal hook_or_fn_0x3af844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x158, local_0x4f, local_0x50, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x3afa30;
    if (arg2 == 7) goto label_0x3afa30;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x3af8e8;
    r3 = [(id)arg0 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xd8) count:16];
    if (!r3) goto label_0x3afa10;

label_0x3af8a4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3af8b4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x3af8b4: ;
    r5 = hook_or_fn_0x3af844(v8[0], arg1, (arg2 + 1));
    if (r5) goto label_0x3afa18;
    if ((0 + 1) < r3) goto label_0x3af8a8;
    r6 = [(id)arg0 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xd8) count:16];
    if (r6) goto label_0x3af8a4;
    goto label_0x3afa10;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7, &local_0x90, (v29 - 0xd8));
    if (!(r8 & 1)) goto label_0x3afa20;
    r9 = [(id)arg1 countByEnumeratingWithState:&local_0x50 objects:&local_0x158 count:16];
    if (!r9) goto label_0x3af978;

label_0x3af914: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3af924;
    r10 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x3af924: ;
    r11 = [(id)arg0 objectForKeyedSubscript:v8[0]];
    r12 = hook_or_fn_0x3afa98(r11, &local_0x4f, v8[0]);
    if (0 > 1) goto label_0x3afa28;
    if ((0 + 1) < r9) goto label_0x3af918;
    r13 = [(id)arg1 countByEnumeratingWithState:&local_0x50 objects:&local_0x158 count:16];
    if (r13) goto label_0x3af914;
    r14 = [@[@"statistics_list", @"statistics", @"stats", @"data", @"result", @"aweme_detail", @"aweme_list", @"video_info", @"item"] countByEnumeratingWithState:&local_0x0 objects:&local_0xd8 count:16];
    if (!r14) goto label_0x3afa10;

label_0x3af9a4: ;
    if ((*v8) == (*0)) goto label_0x3af9b4;
    r15 = DY_SDK_CALL(objc_enumerationMutation, @[@"statistics_list", @"statistics", @"stats", @"data", @"result", @"aweme_detail", @"aweme_list", @"video_info", @"item"]);
    r16 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    if (!r16) goto label_0x3af9f4;
    r17 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    r18 = hook_or_fn_0x3af844(r17, arg1, (arg2 + 1));
    if (r18) goto label_0x3afa2c;
    if ((0 + 1) < r14) goto label_0x3af9a8;
    r19 = [@[@"statistics_list", @"statistics", @"stats", @"data", @"result", @"aweme_detail", @"aweme_list", @"video_info", @"item"] countByEnumeratingWithState:&local_0x0 objects:&local_0xd8 count:16];
    if (r19) goto label_0x3af9a4;

label_0x3afa10: ;
    goto label_0x3afa2c;

label_0x3afa18: ;
    goto label_0x3afa2c;

label_0x3afa20: ;
    goto label_0x3afa30;
    if ((*stack_chk_guard) != v8) goto label_0x3afa50;
    return 0;

label_0x3afa50: ;

label_0x3af8a8: ;
label_0x3af8e8: ;
label_0x3af918: ;
label_0x3af978: ;
label_0x3af9a8: ;
label_0x3af9b4: ;
label_0x3af9f4: ;
label_0x3afa28: ;
label_0x3afa2c: ;
label_0x3afa30: ;
    return (DYVal)DYVal();
}

// [0x3afa54..0x3afa98]
DYVal hook_or_fn_0x3afa54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x3afa70;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);
    if ((arg0[0x28] & 1)) goto label_0x3afa90;

label_0x3afa70: ;
    if (!arg0[0x30]) goto label_0x3afa90;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x38], arg0[0x20], arg0[0x30][0x10]);

label_0x3afa90: ;
    return v0;
}

// [0x3afa98..0x3afb40] // Refs: NSNumber, NSScanner, NSString
DYVal hook_or_fn_0x3afa98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3afad0;
    if (!arg1) goto label_0x3afac4;
    *arg1 = 1;
    r3 = [(id)arg0 longLongValue];
    goto label_0x3afb30;
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x3afb24;
    r6 = [(id)arg0 length];
    if (!r6) goto label_0x3afb24;
    r7 = [NSScanner scannerWithString:arg0];
    r8 = [(id)r7 scanLongLong:&local_0x8];
    if (!r8) goto label_0x3afb20;
    if (!arg1) goto label_0x3afb14;
    *arg1 = 1;

label_0x3afb14: ;
    goto label_0x3afb30;

label_0x3afb24: ;
    if (!arg1) goto label_0x3afb30;
    *arg1 = 0;
    return 0;

label_0x3afac4: ;
label_0x3afad0: ;
label_0x3afb20: ;
label_0x3afb30: ;
    return (DYVal)DYVal();
}

// [0x3afb40..0x3afc58] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x3afb40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [NSString stringWithFormat:@"https://www.douyin.com/video/%@"];
    r2 = [NSCharacterSet URLQueryAllowedCharacterSet];
    r3 = [(id)r2 mutableCopy];
    r4 = [(id)r3 removeCharactersInString:@":/?#[]@!$&'()*+,;="];
    r5 = [(id)r1 stringByAddingPercentEncodingWithAllowedCharacters:r3];
    r6 = [(id)arg0 containsString:@"{url}"];
    if ((r6 & 1)) goto label_0x3afbe4;
    r7 = [(id)arg0 containsString:@"{id}"];
    if (!r7) goto label_0x3afc24;

label_0x3afbe4: ;
    r8 = [(id)arg0 stringByReplacingOccurrencesOfString:@"{url}" withString:((r5 == 0) ? r1 : r5)];
    r9 = [(id)r8 stringByReplacingOccurrencesOfString:@"{id}" withString:arg1];
    goto label_0x3afc38;
    r10 = [(id)arg0 stringByAppendingString:((r5 == 0) ? r1 : r5)];
    return r10;

label_0x3afc24: ;
label_0x3afc38: ;
    return (DYVal)DYVal();
}

// [0x3afc58..0x3afcd4] // Refs: NSString
DYVal hook_or_fn_0x3afc58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2, v8;
    if (arg0 < 0x5f5e100) goto label_0x3afc8c;
    goto label_0x3afcbc;
    if (arg0 < 0x2710) goto label_0x3afcb8;
    goto label_0x3afcbc;

label_0x3afcbc: ;
    r1 = [(id)v8 stringWithFormat:v2];
    return r1;

label_0x3afc8c: ;
label_0x3afcb8: ;
    return (DYVal)DYVal();
}

// [0x3afcd4..0x3afdd8] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL | Refs: NSCharacterSet, NSUserDefaults
DYVal hook_or_fn_0x3afcd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsWorkDataAPIKey"];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r1 stringForKey:@"DYInsWorkDataAPIURL"];
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r5 stringByTrimmingCharactersInSet:r6];
    r8 = [((r4 == 0) ? @"" : r4) length];
    if (!r8) goto label_0x3afdb4;
    goto label_0x3afdc0;
    r9 = [((r7 == 0) ? @"" : r7) length];
    return (r9 != 0);

label_0x3afdb4: ;
label_0x3afdc0: ;
    return (DYVal)DYVal();
}

// [0x3afdd8..0x3afeac] // Refs: UIView
DYVal hook_or_fn_0x3afdd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r2 = [(id)r1 setBackgroundColor:arg0[0x20]];
    r3 = [(id)r1 layer];
    r4 = [(id)r3 setCornerRadius:14];
    r5 = [(id)r1 layer];
    r6 = [(id)r5 setCornerCurve:(*kCACornerCurveContinuous)];
    r7 = [(id)r1 layer];
    r8 = [(id)r7 setBorderWidth:0.6];
    r9 = [arg0[0x28] CGColor];
    r10 = [(id)r1 layer];
    r11 = [(id)r10 setBorderColor:r9];
    r12 = [arg0[0x30] scrollContent];
    r13 = [(id)r12 addSubview:r1];
    return r1;
}

// [0x3afeac..0x3affd0] // Refs: UIButton, UIFont
DYVal hook_or_fn_0x3afeac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    r1 = [UIButton buttonWithType:0];
    r2 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, 18)];
    r3 = [(id)r1 setContentHorizontalAlignment:1];
    r4 = [(id)r1 setTitle:arg1 forState:0];
    r5 = [(id)r1 setTitleColor:arg0[0x20] forState:0];
    r6 = [UIFont monospacedDigitSystemFontOfSize:arg0[0x20] weight:0];
    r7 = [(id)r1 titleLabel];
    r8 = [(id)r7 setFont:r6];
    r9 = [(id)r1 titleLabel];
    r10 = [(id)r9 setLineBreakMode:4];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, r1, "copyVal", ((arg2 == 0) ? @"" : arg2), 3);
    r12 = DY_SDK_CALL(objc_setAssociatedObject, r1, "copyToast", ((arg3 == 0) ? @"已复制" : arg3), 3);
    r13 = [(id)r1 addTarget:arg0[0x28] action:@selector(handleCopyTaggedBtn:) forControlEvents:64];
    return r1;
}

// [0x3affd0..0x3b0058] // Refs: UIImage
DYVal hook_or_fn_0x3affd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x3b004c;
    r1 = [(id)arg1 length];
    if (r1 < 64) goto label_0x3b004c;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x3b0048;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x3b0048: ;
label_0x3b004c: ;
    return (DYVal)DYVal();
}

// [0x3b0058..0x3b00a0]
DYVal hook_or_fn_0x3b0058(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x28) setLoadedAvatarImage:arg0[0x20]];
    r2 = [(id)*(arg0 + 0x28) avatarIV];
    r3 = [(id)r2 setImage:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x3b00a0..0x3b0104]
DYVal hook_or_fn_0x3b00a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] cardGlass];
    r4 = [(id)r3 setAlpha:1];
    r5 = [arg0[0x20] cardGlass];
    r6 = [(id)r5 setTransform:&local_0x0];
    return r5;
}

// [0x3b0174..0x3b019c]
DYVal hook_or_fn_0x3b0174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bc50 != -1) goto label_0x3b0188;
    return arg0;

label_0x3b0188: ;
    return DY_SDK_CALL(dispatch_once, 0x88bc50, __global_block_0x3b033c);
}

// [0x3b019c..0x3b01f8] // GlobalBlock struct @ 0x749c08 | Keys: DYInsWorkDataAPIKey
DYVal __global_block_invoke_0x3b019c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsWorkDataAPIKey", @"作品数据 API Key（TikHub）", @"输入 API Key", 0);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3b01f8, @"输入 API Key", 0);
    return r1;
}

// [0x3b01f8..0x3b0204] // GlobalBlock struct @ 0x749c28 | Keys: DYInsWorkDataAPIKey
DYVal __global_block_invoke_0x3b01f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIKey", arg1, arg2, arg3);
}

// [0x3b0204..0x3b0260] // GlobalBlock struct @ 0x749bc8 | Keys: DYInsWorkDataAPIURL
DYVal __global_block_invoke_0x3b0204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsWorkDataAPIURL", @"作品数据第三方接口地址", @"留空自动走 TikHub", 0);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3b0260, @"留空自动走 TikHub", 0);
    return r1;
}

// [0x3b0260..0x3b026c] // GlobalBlock struct @ 0x749be8 | Keys: DYInsWorkDataAPIURL
DYVal __global_block_invoke_0x3b0260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3aaa1c(@"DYInsWorkDataAPIURL", arg1, arg2, arg3);
}

// [0x3b026c..0x3b02d8] // GlobalBlock struct @ 0x749b88 | Keys: DYInsCustomParseURL
DYVal __global_block_invoke_0x3b026c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2910(@"DYInsCustomParseURL", @"自定义解析接口地址", @"留空使用内置接口", 0);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3b02d8, @"留空使用内置接口", 0);
    return r1;
}

// [0x3b02d8..0x3b02e4] // GlobalBlock struct @ 0x749ba8 | Keys: DYInsCustomParseURL
DYVal __global_block_invoke_0x3b02d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3aaa1c(@"DYInsCustomParseURL", arg1, arg2, arg3);
}

// [0x3b02e4..0x3b0338] // GlobalBlock struct @ 0x749b48 | Keys: DYInsCustomParseEnabled
DYVal __global_block_invoke_0x3b02e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsCustomParseEnabled", @"自定义解析接口", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3b0338, 0, arg3);
    return r1;
}

// [0x3b0338..0x3b033c] // GlobalBlock struct @ 0x749b68
DYVal __global_block_invoke_0x3b0338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x3b033c..0x3b05cc] // GlobalBlock struct @ 0x749c48 | Keys: DYInsWorkDataAPIKey | Refs: NSArray, NSCharacterSet, NSString, NSUserDefaults
DYVal __global_block_invoke_0x3b033c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x58, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = hook_or_fn_0x3aac98(r1, arg1, arg2, arg3);
    r3 = [NSArray arrayWithObjects:&local_0x58 count:3];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x70 count:16];
    if (!r4) goto label_0x3b05ac;

label_0x3b03d0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b03e0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(id)r1 stringForKey:(*v8)[0]];
    r7 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r8 = [(id)r6 stringByTrimmingCharactersInSet:r7];
    r9 = [((r8 == 0) ? @"" : r8) length];
    if (!r9) goto label_0x3b0490;
    r10 = [(id)r2 objectForKeyedSubscript:(*v8)[0]];
    r11 = [(id)r10 isEqualToString:((r8 == 0) ? @"" : r8)];
    if ((r11 & 1)) goto label_0x3b0468;
    r12 = [(id)r2 setObject:((r8 == 0) ? @"" : r8) forKeyedSubscript:(*v8)[0]];

label_0x3b0468: ;
    r13 = hook_or_fn_0x3b05cc((*v8)[0]);
    r14 = [(id)r13 isEqualToString:((r8 == 0) ? @"" : r8)];
    if ((r14 & 1)) goto label_0x3b0574;
    r15 = hook_or_fn_0x3aab5c((*v8)[0], ((r8 == 0) ? @"" : r8), ((r8 == 0) ? @"" : r8));
    goto label_0x3b0574;

label_0x3b0490: ;
    r16 = hook_or_fn_0x3b05cc((*v8)[0]);
    r17 = [(id)r16 length];
    if (r17) goto label_0x3b04e4;
    r18 = [(id)r2 objectForKeyedSubscript:(*v8)[0]];
    r19 = [NSString class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, (*v8)[0]);
    if (!(r20 & 1)) goto label_0x3b04e4;
    r21 = [(id)r2 objectForKeyedSubscript:(*v8)[0]];
    r22 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r23 = [(id)r21 stringByTrimmingCharactersInSet:r22];
    r24 = [(id)r23 length];
    if (!r24) goto label_0x3b0570;
    r25 = [(id)r1 setObject:r23 forKey:(*v8)[0]];
    r26 = [(id)r2 objectForKeyedSubscript:(*v8)[0]];
    r27 = [(id)r26 isEqualToString:r23];
    if ((r27 & 1)) goto label_0x3b0548;
    r28 = [(id)r2 setObject:r23 forKeyedSubscript:(*v8)[0]];

label_0x3b0548: ;
    r29 = hook_or_fn_0x3b05cc((*v8)[0]);
    r30 = [(id)r29 isEqualToString:r23];
    if ((r30 & 1)) goto label_0x3b0570;
    r31 = hook_or_fn_0x3aab5c((*v8)[0], r23, r23);
    if ((0 + 1) < r4) goto label_0x3b03d4;
    r32 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x70 count:16];
    if (r32) goto label_0x3b03d0;
    if (!(1 & 1)) goto label_0x3b05b0;
    r33 = hook_or_fn_0x3aad38(r2, r23, &local_0x10, &local_0x70);
    goto label_0x3b05b0;
    if ((*stack_chk_guard) != 1) goto label_0x3b05c8;
    return r1;

label_0x3b05c8: ;

label_0x3b03d4: ;
label_0x3b03e0: ;
label_0x3b04e4: ;
label_0x3b0570: ;
label_0x3b0574: ;
label_0x3b05ac: ;
label_0x3b05b0: ;
    return (DYVal)DYVal();
}

// [0x3b05cc..0x3b06d0] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x3b05cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3b06a4;
    r2 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x8 count:5];
    r3 = DY_SDK_CALL(SecItemCopyMatching, r2, &local_0x0, &local_0x30, &local_0x8);
    if (r3) goto label_0x3b069c;
    if (!0) goto label_0x3b069c;
    r4 = [[NSString alloc] initWithData:0 encoding:4];
    r5 = [(id)r4 length];
    goto label_0x3b06a8;

label_0x3b06a4: ;
    if ((*stack_chk_guard) != v8) goto label_0x3b06cc;
    return 0;

label_0x3b06cc: ;

label_0x3b069c: ;
label_0x3b06a8: ;
    return (DYVal)DYVal();
}

// [0x3b06d0..0x3b0784] // Keys: DYInsCustomParseURL | Refs: NSCharacterSet, NSString, NSUserDefaults
DYVal hook_or_fn_0x3b06d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3b0174(arg0, arg1, arg2, arg3);
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 stringForKey:@"DYInsCustomParseURL"];
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"DYInsCustomParseURL", arg3);
    if (!(r5 & 1)) goto label_0x3b075c;
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r3 stringByTrimmingCharactersInSet:r6];
    r8 = [(id)r7 length];
    if (r8 < 9) goto label_0x3b0768;
    goto label_0x3b0770;

label_0x3b075c: ;
    goto label_0x3b0774;

label_0x3b0768: ;

label_0x3b0770: ;
    return @"https://black-lab-dd4b.in1996.workers.dev/?apikey=DYYY&url=";

label_0x3b0774: ;
    return (DYVal)DYVal();
}

// [0x3b0784..0x3b0b08] // Refs: DKPromptContent, NSMutableURLRequest, NSURL, NSURLSession
DYVal hook_or_fn_0x3b0784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x10, local_0x68, local_0xa8;
    DYVal v0, v29, v30, v4;
    r1 = hook_or_fn_0x3812a4(arg1, arg1, v30, arg3);
    if (!r1) goto label_0x3b0ad8;
    r2 = hook_or_fn_0x3b06d0(r1, arg1, v30, arg3);
    r3 = hook_or_fn_0x3b0b08(arg0, arg1, v30, arg3);
    r4 = [(id)r2 length];
    if (!r4) goto label_0x3b0ac4;
    r5 = [(id)r3 length];
    if (!r5) goto label_0x3b0ac4;
    r6 = hook_or_fn_0x3aef90(arg1, arg1, v30, arg3);
    if (!r6) goto label_0x3b0ac0;
    if (!arg1) goto label_0x3b0808;
    goto label_0x3b081c;

label_0x3b0808: ;
    r7 = [(id)r6 windowScene];
    r8 = hook_or_fn_0x3afb40(r2, r3);
    r9 = [NSURL URLWithString:r8];
    if (!r9) goto label_0x3b0a78;
    r10 = [DKPromptContent new];
    r11 = [@"正在解析" length];
    r12 = [(id)r10 setTitle:@"正在解析"];
    r13 = [(id)r10 setTone:0];
    r14 = [(id)r10 setProgressMode:2];
    r15 = [(id)r10 setProgressText:@"请求中"];
    r16 = [(id)r10 setCardAction:&local_0x68];
    r17 = hook_or_fn_0x02dd28(r10, r7, @"di_custom_parse");
    *((v29 - 0x98) + 0x28) = r17;
    r18 = hook_or_fn_0x3b0c80(arg0, r7, @"di_custom_parse");
    r19 = [NSMutableURLRequest requestWithURL:r9 cachePolicy:1 timeoutInterval:v4];
    r20 = [(id)r19 setValue:@"Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) AppleWebKit/605.1.15" forHTTPHeaderField:@"User-Agent"];
    r21 = [(id)r19 setValue:@"application/json, */*" forHTTPHeaderField:@"Accept"];
    r22 = [NSURLSession sharedSession];
    r23 = [(id)r22 dataTaskWithRequest:r19 completionHandler:&local_0x10];
    g_data_0x749cf0 = r23;
    r24 = [g_data_0x749cf0[0x28] resume];
    r25 = __Block_object_dispose(&local_0xa8, 8, r19, &local_0x10);
    r26 = __Block_object_dispose((v29 - 0xb8), 8, r19, &local_0x10);
    r27 = __Block_object_dispose((v29 - 0x98), 8, r19, &local_0x10);
    goto label_0x3b0ab4;
    r28 = [DKPromptContent new];
    r29 = [(id)r28 setTitle:@"接口 URL 格式无效"];
    r30 = [(id)r28 setTone:4];
    r31 = hook_or_fn_0x02e570(r28, r7, @"di_custom_parse", &local_0x10);
    return arg0;
    goto label_0x3b0af0;
    goto label_0x3b0af0;

label_0x3b0af0: ;
    r32 = __Block_object_dispose(&local_0xa8, 8);
    r33 = __Block_object_dispose((v29 - 0xb8), 8);
    r34 = __Block_object_dispose((v29 - 0x98), 8);
    r35 = __Unwind_Resume(v0, 8);

label_0x3b081c: ;
label_0x3b0a78: ;
label_0x3b0ab4: ;
label_0x3b0ac0: ;
label_0x3b0ac4: ;
label_0x3b0ad8: ;
    return (DYVal)DYVal();
}

// [0x3b0b08..0x3b0c10]
DYVal hook_or_fn_0x3b0b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8, w1;
    if (!arg0) goto label_0x3b0be8;
    r1 = [@[@"itemID", @"awemeID", @"aweme_id", @"awemeId"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x3b0be8;

label_0x3b0b50: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3b0b60;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"itemID", @"awemeID", @"aweme_id", @"awemeId"]);
    r3 = [(id)arg0 valueForKey:(*v8)[0]];
    r4 = hook_or_fn_0x3b3794(r3, (*v8)[0]);
    r5 = [(id)r4 length];
    if (r5 < 8) goto label_0x3b0b9c;

label_0x3b0b9c: ;
    if (!(r5 < 8)) goto label_0x3b0bf0;
    if ((0 + 1) < r1) goto label_0x3b0b54;
    goto label_0x3b0bd4;
    goto label_0x3b0bc0;

label_0x3b0bc0: ;
    if (w1 != 1) goto label_0x3b0c0c;
    r6 = DY_SDK_CALL(objc_begin_catch);
    r7 = DY_SDK_CALL(objc_end_catch, r6);
    goto label_0x3b0bb0;
    r8 = [@[@"itemID", @"awemeID", @"aweme_id", @"awemeId"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r8) goto label_0x3b0b50;
    goto label_0x3b0bf0;

label_0x3b0be8: ;
    if ((*stack_chk_guard) != v8) goto label_0x3b0c08;
    return @"";

label_0x3b0c08: ;

label_0x3b0c0c: ;
    r9 = __Unwind_Resume();

label_0x3b0b54: ;
label_0x3b0b60: ;
label_0x3b0bb0: ;
label_0x3b0bd4: ;
label_0x3b0bf0: ;
    return (DYVal)DYVal();
}

// [0x3b0c10..0x3b0c80] // Refs: DKPromptContent
DYVal hook_or_fn_0x3b0c10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x3b0c24;
    return arg0;

label_0x3b0c24: ;
    *(v8 + 0x18) = 1;
    r1 = [v0[0x30][0x8][0x28] cancel];
    r2 = [DKPromptContent new];
    r3 = [(id)r2 setTitle:@"已取消"];
    r4 = [(id)r2 setTone:5];
    if (!v0[0x38][0x8][0x28]) goto label_0x3b0c6c;
    r5 = [v0[0x38][0x8][0x28] finish:r2];
    goto label_0x3b0c74;

label_0x3b0c6c: ;
    r6 = hook_or_fn_0x02e578(@"di_custom_parse", v0[0x20]);

label_0x3b0c74: ;
    return r2;
}

// [0x3b0c80..0x3b10a8] // Refs: NSDate, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x3b0c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0xe, local_0xf;
    DYVal v2, v30, w1;
    if (!arg0) goto label_0x3b0f7c;
    r1 = [NSMutableDictionary dictionary];
    r2 = [(id)arg0 valueForKey:@"author"];
    r3 = [(id)r2 valueForKey:@"nickname"];
    r4 = hook_or_fn_0x3b3794(r3, v30, @"nickname", arg3);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x3b0d08;
    r6 = [(id)r1 setObject:r4 forKeyedSubscript:@"author"];

label_0x3b0d10: ;
    r7 = [(id)arg0 valueForKey:@"descriptionString"];
    r8 = hook_or_fn_0x3b3794(r7, @"descriptionString");
    r9 = [(id)r8 length];
    if (r9) goto label_0x3b0d78;
    r10 = [(id)arg0 valueForKey:@"desc"];
    r11 = hook_or_fn_0x3b3794(r10, @"desc");
    r12 = [(id)r11 length];
    if (!r12) goto label_0x3b0d8c;
    r13 = [(id)r1 setObject:r11 forKeyedSubscript:@"title"];
    r14 = [(id)arg0 valueForKey:@"createTime"];
    r15 = hook_or_fn_0x3afa98(r14, 0, @"createTime", @"title");
    if (((r15 > 0x174876e800) ? 1000 : r15) <= 0x3b9aca00) goto label_0x3b0e30;
    if (g_data_0x88f338 != -1) goto label_0x3b1024;

label_0x3b0de0: ;
    r16 = [NSDate dateWithTimeIntervalSince1970:v2];
    r17 = [(id)g_data_0x88f330 stringFromDate:r16];
    r18 = [(id)r1 setObject:((r17 == 0) ? @"" : r17) forKeyedSubscript:@"createTime"];
    r19 = [(id)arg0 valueForKey:@"statistics"];
    if (!r19) goto label_0x3b1010;
    r20 = [(id)r19 valueForKey:@"diggCount"];
    r21 = hook_or_fn_0x3afa98(r20, &local_0xf, @"diggCount", @"createTime");
    if (0 != 1) goto label_0x3b0eac;
    r22 = [NSNumber numberWithLongLong:r21];
    r23 = [(id)r1 setObject:r22 forKeyedSubscript:@"digg"];

label_0x3b0eac: ;
    r24 = [(id)r19 valueForKey:@"commentCount"];
    r25 = hook_or_fn_0x3afa98(r24, &local_0xf, @"commentCount");
    if (0 != 1) goto label_0x3b0f04;
    r26 = [NSNumber numberWithLongLong:r25];
    r27 = [(id)r1 setObject:r26 forKeyedSubscript:@"comment"];

label_0x3b0f04: ;
    r28 = [(id)r19 valueForKey:@"collectCount"];
    r29 = hook_or_fn_0x3afa98(r28, &local_0xf, @"collectCount");
    if (0 > 1) goto label_0x3b0f90;
    r30 = [(id)r19 valueForKey:@"favoriteCount"];
    r31 = hook_or_fn_0x3afa98(r30, &local_0xe, @"favoriteCount");
    if (0 >= 1) goto label_0x3b0f84;
    if (0) goto label_0x3b0f90;
    goto label_0x3b0fb8;
    goto label_0x3b1014;

label_0x3b0f84: ;

label_0x3b0f90: ;
    r32 = [NSNumber numberWithLongLong:r31];
    r33 = [NSDictionary0__struct setObject:r32 forKeyedSubscript:@"collect"];

label_0x3b0fb8: ;
    r34 = [(id)r19 valueForKey:@"shareCount"];
    r35 = hook_or_fn_0x3afa98(r34, &local_0xf, @"shareCount");
    if (1 != 1) goto label_0x3b1010;
    r36 = [NSNumber numberWithLongLong:r35];
    r37 = [NSDictionary0__struct setObject:r36 forKeyedSubscript:@"share"];
    return NSDictionary0__struct;

label_0x3b1024: ;
    r38 = DY_SDK_CALL(dispatch_once, 0x88f338, __global_block_0x3b3b00);
    goto label_0x3b0de0;
    goto label_0x3b1054;
    goto label_0x3b1054;
    goto label_0x3b107c;
    goto label_0x3b1054;
    goto label_0x3b1054;
    goto label_0x3b1054;

label_0x3b1054: ;
    if (w1 != 1) goto label_0x3b10a4;
    r39 = DY_SDK_CALL(objc_begin_catch);
    r40 = DY_SDK_CALL(objc_end_catch, r39);
    goto label_0x3b1014;
    if (w1 != 1) goto label_0x3b10a4;
    r41 = DY_SDK_CALL(objc_begin_catch, r40);
    r42 = DY_SDK_CALL(objc_end_catch, r41);
    goto label_0x3b0e30;

label_0x3b107c: ;
    if (w1 != 1) goto label_0x3b10a4;
    r43 = DY_SDK_CALL(objc_begin_catch);
    r44 = DY_SDK_CALL(objc_end_catch, r43);
    goto label_0x3b0d10;
    if (w1 != 1) goto label_0x3b10a4;
    r45 = DY_SDK_CALL(objc_begin_catch, r44);
    r46 = DY_SDK_CALL(objc_end_catch, r45);
    goto label_0x3b0d90;

label_0x3b10a4: ;
    r47 = __Unwind_Resume();

label_0x3b0d08: ;
label_0x3b0d78: ;
label_0x3b0d8c: ;
label_0x3b0d90: ;
label_0x3b0e30: ;
label_0x3b0f7c: ;
label_0x3b1010: ;
label_0x3b1014: ;
    return (DYVal)DYVal();
}

// [0x3b10a8..0x3b1544] // Refs: DIInsParsedStream, NSDictionary, NSJSONSerialization, NSMutableArray
DYVal hook_or_fn_0x3b10a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x10, local_0x58;
    if ((arg0[0x40][0x8][0x18] & 1)) goto label_0x3b1530;
    if (!arg3) goto label_0x3b113c;
    r1 = [(id)arg3 code];
    if (r1 == -0x3e7) goto label_0x3b1530;
    r2 = [(id)arg3 localizedDescription];
    r3 = [NSString stringWithFormat:@"网络错误：%@"];
    goto label_0x3b14d4;
    r4 = [(id)arg1 length];
    if (!r4) goto label_0x3b11a8;
    r5 = [NSJSONSerialization JSONObjectWithData:arg1 options:0 error:&local_0x58];
    if (0) goto label_0x3b12dc;
    if (!r5) goto label_0x3b12dc;
    r6 = hook_or_fn_0x3b15a8(r5, arg0[0x20], arg1, 0);
    if (!r6) goto label_0x3b11b8;
    goto label_0x3b12dc;

label_0x3b11a8: ;
    goto label_0x3b14d4;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7);
    if (!(r8 & 1)) goto label_0x3b11f0;
    r9 = [(id)r5 objectForKeyedSubscript:@"msg"];
    if (!r9) goto label_0x3b11fc;
    goto label_0x3b124c;

label_0x3b11f0: ;
    goto label_0x3b1274;

label_0x3b11fc: ;
    r10 = [(id)r5 objectForKeyedSubscript:@"message"];
    if (!r10) goto label_0x3b1228;
    goto label_0x3b124c;

label_0x3b1228: ;
    r11 = [(id)r5 objectForKeyedSubscript:@"error"];

label_0x3b124c: ;
    r12 = hook_or_fn_0x3b3794(r11);
    if (!1) goto label_0x3b1268;

label_0x3b1268: ;
    if (r9) goto label_0x3b1270;
    r13 = [(id)r12 length];
    if (!r13) goto label_0x3b12c8;
    r14 = [(id)r12 length];
    if (r14 ls 42) goto label_0x3b12d0;
    r15 = [(id)r12 substringToIndex:42];
    r16 = [(id)r15 stringByAppendingString:@"…"];
    goto label_0x3b12d4;

label_0x3b12c8: ;
    if (!0) goto label_0x3b14d4;
    if (arg0[0x50] != 1) goto label_0x3b14d4;
    r17 = [0 streams];
    r18 = [(id)r17 count];
    if (r18) goto label_0x3b14d0;
    r19 = [arg0[0x28] count];
    if (!r19) goto label_0x3b14d4;
    r20 = [NSMutableArray array];
    r21 = [arg0[0x28] objectForKeyedSubscript:@"videoURL"];
    r22 = hook_or_fn_0x3b3794(r21, @"videoURL");
    r23 = [(id)r22 length];
    if (!r23) goto label_0x3b13c8;
    r24 = [DIInsParsedStream new];
    r25 = [(id)r24 setLabel:@"本地无水印视频"];
    r26 = [NSString stringWithFormat:@"作品 ID %@"];
    r27 = [(id)r24 setDetail:r26];
    r28 = [(id)r24 setUrlString:r22];
    r29 = [(id)r24 setKind:0];
    r30 = [(id)r20 addObject:r24];

label_0x3b13c8: ;
    r31 = [arg0[0x28] objectForKeyedSubscript:@"coverURL"];
    r32 = hook_or_fn_0x3b3794(r31, @"coverURL");
    r33 = [(id)r32 length];
    if (!r33) goto label_0x3b1440;
    r34 = [DIInsParsedStream new];
    r35 = [(id)r34 setLabel:@"高清封面"];
    r36 = [(id)r34 setDetail:@"封面图片"];
    r37 = [(id)r34 setUrlString:r32];
    r38 = [(id)r34 setKind:1];
    r39 = [(id)r20 addObject:r34];

label_0x3b1440: ;
    r40 = [arg0[0x28] objectForKeyedSubscript:@"musicURL"];
    r41 = hook_or_fn_0x3b3794(r40, @"musicURL");
    r42 = [(id)r41 length];
    if (!r42) goto label_0x3b14b4;
    r43 = [DIInsParsedStream new];
    r44 = [(id)r43 setLabel:@"原声音乐"];
    r45 = [(id)r43 setDetail:@"音频直链"];
    r46 = [(id)r43 setUrlString:r41];
    r47 = [(id)r43 setKind:4];
    r48 = [(id)r20 addObject:r43];
    r49 = [(id)r20 count];
    if (!r49) goto label_0x3b14c4;
    r50 = [0 setStreams:r20];
    r51 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, r20);
    return arg1;

label_0x3b113c: ;
label_0x3b11b8: ;
label_0x3b1270: ;
label_0x3b1274: ;
label_0x3b12d0: ;
label_0x3b12d4: ;
label_0x3b12dc: ;
label_0x3b14b4: ;
label_0x3b14c4: ;
label_0x3b14d0: ;
label_0x3b14d4: ;
label_0x3b1530: ;
    return (DYVal)DYVal();
}

// [0x3b1544..0x3b1570]
DYVal hook_or_fn_0x3b1544(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
    return __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
}

// [0x3b1570..0x3b15a8]
DYVal hook_or_fn_0x3b1570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_dispose(arg0[0x48], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x40], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x3b15a8..0x3b3794] // Refs: DIInsParsedResult, NSArray, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x3b15a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311;
    DYVal local_0x190, local_0x1d0, local_0x210, local_0x250, local_0x290, local_0x2d0, local_0x318, local_0x34f, local_0x350, local_0x3d0, local_0x450, local_0x4d0;
    DYVal local_0x550, local_0x5d0, local_0x5f0;
    DYVal stack_chk_guard, v10, v29, v30, v8;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x3b1680;
    r3 = [(id)arg0 objectForKeyedSubscript:@"data"];
    r4 = [NSNull null];
    if (r3 == r4) goto label_0x3b1688;
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r5, @"data", arg3);
    r7 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"aweme_detail"];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"aweme_detail", arg3);
    if (!(r9 & 1)) goto label_0x3b1690;
    r10 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"aweme_detail"];
    goto label_0x3b1694;

label_0x3b1680: ;
    goto label_0x3b3770;

label_0x3b1688: ;
    goto label_0x3b3768;

label_0x3b1690: ;
    r11 = [DIInsParsedResult new];
    r12 = [(id)arg1 objectForKeyedSubscript:@"author"];
    r13 = hook_or_fn_0x3b3794(r12, @"author");
    r14 = [(id)r11 setAuthor:r13];
    r15 = [(id)r11 author];
    r16 = [(id)r15 length];
    if (r16) goto label_0x3b1728;
    r17 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"author"];
    r18 = hook_or_fn_0x3b3794(r17, @"author");
    r19 = [(id)r11 setAuthor:r18];

label_0x3b1728: ;
    r20 = [(id)r11 author];
    r21 = [(id)r20 length];
    if (r21) goto label_0x3b1804;
    r22 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"author"];
    r23 = [NSDictionary class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, @"author");
    if (!(r24 & 1)) goto label_0x3b1808;
    r25 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"author"];
    r26 = [(id)r25 objectForKeyedSubscript:@"nickname"];
    if (r26) goto label_0x3b17cc;
    r27 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"author"];
    r28 = [(id)r27 objectForKeyedSubscript:@"name"];

label_0x3b17cc: ;
    r29 = hook_or_fn_0x3b3794(r28);
    r30 = [(id)r11 setAuthor:r29];
    if (r26) goto label_0x3b17fc;

label_0x3b1808: ;
    r31 = [(id)arg1 objectForKeyedSubscript:@"title"];
    r32 = hook_or_fn_0x3b3794(r31, @"title");
    r33 = [(id)r11 setTitle:r32];
    r34 = [(id)r11 title];
    r35 = [(id)r34 length];
    if (r35) goto label_0x3b190c;
    r36 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"title"];
    if (!r36) goto label_0x3b1888;
    goto label_0x3b18d4;

label_0x3b1888: ;
    r37 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"desc"];
    if (!r37) goto label_0x3b18b4;
    goto label_0x3b18d4;

label_0x3b18b4: ;
    r38 = [0 objectForKeyedSubscript:@"desc"];

label_0x3b18d4: ;
    r39 = hook_or_fn_0x3b3794(r38);
    r40 = [(id)r11 setTitle:r39];
    if (!1) goto label_0x3b18fc;

label_0x3b18fc: ;
    if (r36) goto label_0x3b1904;
    r41 = [(id)arg1 objectForKeyedSubscript:@"createTime"];
    r42 = hook_or_fn_0x3b3794(r41, @"createTime");
    r43 = [(id)r11 setCreateTime:r42];
    r44 = [(id)r11 createTime];
    r45 = [(id)r44 length];
    if (r45) goto label_0x3b19bc;
    r46 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"create_time"];
    if (r46) goto label_0x3b1994;
    r47 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"createTime"];

label_0x3b1994: ;
    r48 = hook_or_fn_0x3b3794(r47);
    r49 = [(id)r11 setCreateTime:r48];
    if (r46) goto label_0x3b19b8;

label_0x3b19bc: ;
    r50 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"work_type"];
    if (r50) goto label_0x3b19f8;
    r51 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"media_type"];

label_0x3b19f8: ;
    r52 = hook_or_fn_0x3b3794(r51);
    r53 = [(id)r11 setWorkType:r52];
    if (r50) goto label_0x3b1a1c;
    r54 = [NSMutableArray array];
    r55 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"statistics"];
    r56 = [NSDictionary class];
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, r55, r56, @"statistics");
    if (!(r57 & 1)) goto label_0x3b1a7c;
    r58 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"statistics"];
    goto label_0x3b1b14;

label_0x3b1a7c: ;
    r59 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"stats"];
    r60 = [NSDictionary class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, r59, r60, @"stats");
    if (!(r61 & 1)) goto label_0x3b1ac8;
    r62 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"stats"];
    goto label_0x3b1b10;
    r63 = [0 objectForKeyedSubscript:@"statistics"];
    r64 = [NSDictionary class];
    r65 = DY_SDK_CALL(objc_opt_isKindOfClass, r63, r64, @"statistics");
    if (!(r65 & 1)) goto label_0x3b1b0c;
    r66 = [0 objectForKeyedSubscript:@"statistics"];
    goto label_0x3b1b10;

label_0x3b1b0c: ;
    r67 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"stats_cn"];
    r68 = [NSDictionary class];
    r69 = DY_SDK_CALL(objc_opt_isKindOfClass, r67, r68, @"stats_cn");
    if (!(r69 & 1)) goto label_0x3b1b68;
    r70 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"stats_cn"];
    goto label_0x3b1b6c;

label_0x3b1b68: ;
    r71 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"play_count_available"];
    r72 = [NSNumber class];
    r73 = DY_SDK_CALL(objc_opt_isKindOfClass, r71, r72, @"play_count_available");
    if (!(r73 & 1)) goto label_0x3b1ba8;
    r74 = [(id)r71 boolValue];
    goto label_0x3b1bac;

label_0x3b1ba8: ;

label_0x3b1bac: ;
    r75 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"play_count"];
    if (!r75) goto label_0x3b1be8;
    goto label_0x3b1c6c;

label_0x3b1be8: ;
    r76 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"playCount"];
    if (!r76) goto label_0x3b1c14;
    goto label_0x3b1c6c;

label_0x3b1c14: ;
    r77 = [0 objectForKeyedSubscript:@"play_count"];
    if (!r77) goto label_0x3b1c48;
    goto label_0x3b1c6c;

label_0x3b1c48: ;
    r78 = [0 objectForKeyedSubscript:@"播放量"];

label_0x3b1c6c: ;
    r79 = hook_or_fn_0x3afa98(r78, &local_0x34f);
    if (1) goto label_0x3b1fd4;
    if (1) goto label_0x3b1fdc;

label_0x3b1c84: ;
    if (!r75) goto label_0x3b1fe4;
    if (0 < 1) goto label_0x3b1d00;
    r80 = hook_or_fn_0x3afc58(r79);
    r81 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x80) count:2];
    r82 = [1 addObject:r81];
    r83 = [1 objectForKeyedSubscript:@"digg"];
    if (!r83) goto label_0x3b1d7c;
    r84 = [1 objectForKeyedSubscript:@"digg"];
    r85 = [(id)r84 longLongValue];
    r86 = hook_or_fn_0x3afc58(r85, @"digg", (v29 - 0x80));
    r87 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0xa0) count:2];
    r88 = [1 addObject:r87];

label_0x3b1d7c: ;
    r89 = [1 objectForKeyedSubscript:@"comment"];
    if (!r89) goto label_0x3b1dfc;
    r90 = [1 objectForKeyedSubscript:@"comment"];
    r91 = [(id)r90 longLongValue];
    r92 = hook_or_fn_0x3afc58(r91, @"comment");
    r93 = [NSDictionary dictionaryWithObjects:(v29 - 0xb0) forKeys:(v29 - 0xc0) count:2];
    r94 = [1 addObject:r93];

label_0x3b1dfc: ;
    r95 = [1 objectForKeyedSubscript:@"collect"];
    if (!r95) goto label_0x3b1e88;
    r96 = [1 objectForKeyedSubscript:@"collect"];
    r97 = [(id)r96 longLongValue];
    r98 = hook_or_fn_0x3afc58(r97, @"collect");
    r99 = [NSDictionary dictionaryWithObjects:(v29 - 0xd0) forKeys:(v29 - 0xe0) count:2];
    r100 = [1 addObject:r99];
    r101 = [1 objectForKeyedSubscript:@"share"];
    if (!r101) goto label_0x3b1f08;
    r102 = [1 objectForKeyedSubscript:@"share"];
    r103 = [(id)r102 longLongValue];
    r104 = hook_or_fn_0x3afc58(r103, @"share", (v29 - 0xe0));
    r105 = [NSDictionary dictionaryWithObjects:(v29 - 0xf0) forKeys:(v29 - 0x100) count:2];
    r106 = [1 addObject:r105];
    r107 = [(id)r11 setStats:1];
    r108 = [NSMutableArray array];
    r109 = [NSMutableSet set];
    r110 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"plove_media"];
    r111 = [NSDictionary class];
    r112 = DY_SDK_CALL(objc_opt_isKindOfClass, r110, r111, @"plove_media", (v29 - 0x100));
    if (!(r112 & 1)) goto label_0x3b1fec;
    r113 = [((r3 != r4) ? r3 : arg0) objectForKeyedSubscript:@"plove_media"];
    goto label_0x3b1ff0;
    if (!1) goto label_0x3b1c84;
    if (@selector(iconOnlyMode)) goto label_0x3b1c88;
    goto label_0x3b1c88;

label_0x3b1fec: ;
    r114 = [0 objectForKeyedSubscript:@"playback"];
    r115 = [NSDictionary class];
    r116 = DY_SDK_CALL(objc_opt_isKindOfClass, r114, r115, @"playback");
    if (!(r116 & 1)) goto label_0x3b2040;
    r117 = [0 objectForKeyedSubscript:@"playback"];
    goto label_0x3b2044;

label_0x3b2040: ;
    r118 = [0 objectForKeyedSubscript:@"streams"];
    r119 = [NSArray class];
    r120 = DY_SDK_CALL(objc_opt_isKindOfClass, r118, r119, @"streams");
    if (!(r120 & 1)) goto label_0x3b209c;
    r121 = [0 objectForKeyedSubscript:@"streams"];
    goto label_0x3b20a0;

label_0x3b209c: ;
    r122 = [0 countByEnumeratingWithState:&local_0x2d0 objects:&local_0x5f0 count:16];
    if (!r122) goto label_0x3b2598;

label_0x3b20d8: ;

label_0x3b20e0: ;
    if ((*v8) == (*v8)) goto label_0x3b20f0;
    r123 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3b20f0: ;
    r124 = [NSDictionary class];
    r125 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r124);
    if (!(r125 & 1)) goto label_0x3b213c;
    r126 = [v8[0] objectForKeyedSubscript:@"play_url"];
    if (!r126) goto label_0x3b2188;
    goto label_0x3b22b8;
    r127 = [0[0xb88] class];
    r128 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r127, @"play_url");
    if (!(r128 & 1)) goto label_0x3b2560;
    r129 = [0[0xb88] stringWithFormat:@"视频流 %lu"];
    r130 = (&local_0x318[0x10])(&local_0x318, r129, @"", v8[0]);
    goto label_0x3b2558;

label_0x3b2188: ;
    r131 = [(id)r129 objectForKeyedSubscript:@"playUrl"];
    if (!r131) goto label_0x3b21b4;
    goto label_0x3b22b8;

label_0x3b21b4: ;
    r132 = [(id)r129 objectForKeyedSubscript:@"watch_url"];
    if (!r132) goto label_0x3b21e4;
    goto label_0x3b22b8;

label_0x3b21e4: ;
    r133 = [(id)r129 objectForKeyedSubscript:@"stream_url"];
    if (!r133) goto label_0x3b221c;
    goto label_0x3b22b8;

label_0x3b221c: ;
    r134 = [(id)r129 objectForKeyedSubscript:@"preview_url"];
    if (!r134) goto label_0x3b2250;
    goto label_0x3b22b8;

label_0x3b2250: ;
    r135 = [(id)r129 objectForKeyedSubscript:@"url"];
    if (!r135) goto label_0x3b2284;
    goto label_0x3b22b8;

label_0x3b2284: ;
    r136 = [(id)r129 objectForKeyedSubscript:@"download_url"];

label_0x3b22b8: ;
    r137 = hook_or_fn_0x3b3794();
    if (1) goto label_0x3b2310;
    if (1) goto label_0x3b2318;

label_0x3b22d0: ;
    if (1) goto label_0x3b2320;

label_0x3b22d4: ;
    if (1) goto label_0x3b2328;

label_0x3b22d8: ;
    if (1) goto label_0x3b2330;

label_0x3b22dc: ;
    if (!r126) goto label_0x3b2338;
    r138 = [(id)r129 objectForKeyedSubscript:@"quality"];
    if (!r138) goto label_0x3b2340;
    goto label_0x3b23c4;
    if (!1) goto label_0x3b22d0;
    if (!r138) goto label_0x3b22d4;
    if (!1) goto label_0x3b22d8;
    if (!0) goto label_0x3b22dc;
    if (r126) goto label_0x3b22e0;
    goto label_0x3b22e0;

label_0x3b2340: ;
    r139 = [(id)r129 objectForKeyedSubscript:@"label"];
    if (!r139) goto label_0x3b2368;
    goto label_0x3b23c4;

label_0x3b2368: ;
    r140 = [(id)r129 objectForKeyedSubscript:@"gear_name"];
    if (!r140) goto label_0x3b2398;
    goto label_0x3b23c4;

label_0x3b2398: ;
    r141 = [(id)r129 objectForKeyedSubscript:@"name"];

label_0x3b23c4: ;
    r142 = hook_or_fn_0x3b3794();
    if (1) goto label_0x3b256c;
    if (1) goto label_0x3b2574;

label_0x3b23dc: ;
    if (!r138) goto label_0x3b257c;
    r143 = [(id)r129 objectForKeyedSubscript:@"size"];
    if (r143) goto label_0x3b2420;
    r144 = [(id)r129 objectForKeyedSubscript:@"data_size"];
    r145 = hook_or_fn_0x3afa98(r144, 0, @"data_size");
    if (r143) goto label_0x3b2430;
    r146 = [(id)r129 objectForKeyedSubscript:@"format"];
    if (r146) goto label_0x3b2470;
    r147 = [(id)r129 objectForKeyedSubscript:@"codec"];

label_0x3b2470: ;
    r148 = hook_or_fn_0x3b3794();
    if (r146) goto label_0x3b2488;
    r149 = [(id)r148 length];
    r150 = hook_or_fn_0x3b3a78(r145);
    r151 = [NSString stringWithFormat:@"%@%@%@"];
    r152 = [(id)r142 length];
    if (r152) goto label_0x3b2520;
    r153 = [NSString stringWithFormat:@"视频画质 %lu"];
    return (&local_0x318[0x10])(&local_0x318, r153, r151, r137);
    if (r152) goto label_0x3b253c;
    if ((0 + 1) < r122) goto label_0x3b20e0;
    goto label_0x3b2584;
    if (!((r145 != 0) ? @" · " : @"")) goto label_0x3b23dc;
    if (@selector(iconOnlyMode)) goto label_0x3b23e0;
    goto label_0x3b23e0;

label_0x3b2584: ;
    r154 = [((r145 != 0) ? @" · " : @"") countByEnumeratingWithState:&local_0x2d0 objects:&local_0x5f0 count:16];
    if (r154) goto label_0x3b20d8;
    r155 = [(id)r108 count];
    if (r155) goto label_0x3b3104;
    r156 = [0 objectForKeyedSubscript:@"url"];
    if (!r156) goto label_0x3b2658;
    r157 = [0 objectForKeyedSubscript:@"quality"];
    r158 = hook_or_fn_0x3b3794(r157, @"quality", &local_0x5f0);
    r159 = [(id)r158 length];
    r160 = [0 objectForKeyedSubscript:@"url"];
    r161 = hook_or_fn_0x3b3794(r160, @"url", &local_0x5f0);
    return (&local_0x318[0x10])(&local_0x318, ((r159 == 0) ? @"主视频流" : r158), @"", r161);
    r162 = [(id)r108 count];
    if (r162) goto label_0x3b3104;

label_0x3b2658: ;
    r163 = [(id)r152 objectForKeyedSubscript:@"video_list"];
    r164 = [(id)r152 objectForKeyedSubscript:@"qualities"];
    r165 = [(id)r152 objectForKeyedSubscript:@"videos"];
    r166 = [0 objectForKeyedSubscript:@"video"];
    r167 = [NSDictionary class];
    r168 = DY_SDK_CALL(objc_opt_isKindOfClass, r166, r167, @"video");
    if (!(r168 & 1)) goto label_0x3b2734;
    r169 = [0 objectForKeyedSubscript:@"video"];
    r170 = [(id)r169 objectForKeyedSubscript:@"bit_rate"];
    goto label_0x3b2734;

label_0x3b2734: ;
    r171 = [NSArray arrayWithObjects:&local_0x5d0 count:4];
    if (!(r168 & 1)) goto label_0x3b2764;
    r172 = [(id)r171 countByEnumeratingWithState:&local_0x290 objects:&local_0x550 count:16];
    if (!r172) goto label_0x3b30f8;

label_0x3b27a0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b27c0;
    r173 = DY_SDK_CALL(objc_enumerationMutation, r171);

label_0x3b27c0: ;
    r174 = [NSArray class];
    r175 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[v10], r174);
    if (!(r175 & 1)) goto label_0x3b30d8;
    r176 = [v8[v10] countByEnumeratingWithState:&local_0x250 objects:&local_0x4d0 count:16];
    if (!r176) goto label_0x3b30d0;

label_0x3b2804: ;

label_0x3b280c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b281c;
    r177 = DY_SDK_CALL(objc_enumerationMutation, v8[v10]);

label_0x3b281c: ;
    r178 = [NSDictionary class];
    r179 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r178);
    if (!(r179 & 1)) goto label_0x3b2870;
    r180 = [v8[0] objectForKeyedSubscript:@"play_url"];
    if (!r180) goto label_0x3b28b8;
    goto label_0x3b29e8;
    r181 = [0[0xb88] class];
    r182 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r181, @"play_url");
    if (!(r182 & 1)) goto label_0x3b3094;
    r183 = [0[0xb88] stringWithFormat:@"视频源 %lu"];
    return (&local_0x318[0x10])(&local_0x318, r183, @"", v8[0]);
    goto label_0x3b3090;

label_0x3b28b8: ;
    r184 = [(id)r183 objectForKeyedSubscript:@"playUrl"];
    if (!r184) goto label_0x3b28e8;
    goto label_0x3b29e8;

label_0x3b28e8: ;
    r185 = [(id)r183 objectForKeyedSubscript:@"watch_url"];
    if (!r185) goto label_0x3b291c;
    goto label_0x3b29e8;

label_0x3b291c: ;
    r186 = [(id)r183 objectForKeyedSubscript:@"stream_url"];
    if (!r186) goto label_0x3b2950;
    goto label_0x3b29e8;

label_0x3b2950: ;
    r187 = [(id)r183 objectForKeyedSubscript:@"video_url"];
    if (!r187) goto label_0x3b2984;
    goto label_0x3b29e8;

label_0x3b2984: ;
    r188 = [(id)r183 objectForKeyedSubscript:@"url"];
    if (!r188) goto label_0x3b29b4;
    goto label_0x3b29e8;

label_0x3b29b4: ;
    r189 = [(id)r183 objectForKeyedSubscript:@"download_url"];

label_0x3b29e8: ;
    r190 = hook_or_fn_0x3b3794();
    if (1) goto label_0x3b2b78;
    if (1) goto label_0x3b2b80;

label_0x3b2a00: ;
    if (1) goto label_0x3b2b88;

label_0x3b2a04: ;
    if (1) goto label_0x3b2b90;

label_0x3b2a08: ;
    if (1) goto label_0x3b2b98;

label_0x3b2a0c: ;
    if (!r180) goto label_0x3b2ba0;
    r191 = [(id)r190 length];
    if (r191) goto label_0x3b2ab0;
    r192 = [(id)r183 objectForKeyedSubscript:@"play_addr"];
    r193 = [NSDictionary class];
    r194 = DY_SDK_CALL(objc_opt_isKindOfClass, r192, r193, @"play_addr");
    if (!(r194 & 1)) goto label_0x3b2ab0;
    r195 = [(id)r183 objectForKeyedSubscript:@"play_addr"];
    r196 = [(id)r195 objectForKeyedSubscript:@"url_list"];
    r197 = [NSArray class];
    r198 = DY_SDK_CALL(objc_opt_isKindOfClass, r196, r197, @"url_list");
    if (!(r198 & 1)) goto label_0x3b2aac;
    r199 = [(id)r196 count];
    if (!r199) goto label_0x3b2aac;
    r200 = [(id)r196 firstObject];
    r201 = hook_or_fn_0x3b3794(r200, r197, @"url_list");
    r202 = [(id)r201 length];
    if (r202) goto label_0x3b2b44;
    r203 = [(id)r183 objectForKeyedSubscript:@"url_list"];
    r204 = [NSArray class];
    r205 = DY_SDK_CALL(objc_opt_isKindOfClass, r203, r204, @"url_list");
    if (!(r205 & 1)) goto label_0x3b2b40;
    r206 = [(id)r183 objectForKeyedSubscript:@"url_list"];
    r207 = [(id)r206 count];
    if (!r207) goto label_0x3b2b44;
    r208 = [(id)r183 objectForKeyedSubscript:@"url_list"];
    r209 = [(id)r208 firstObject];
    r210 = hook_or_fn_0x3b3794(r209, r204, @"url_list");

label_0x3b2b44: ;
    r211 = [(id)r183 objectForKeyedSubscript:@"level"];
    if (!r211) goto label_0x3b2ba8;
    goto label_0x3b2cb4;
    if (!r211) goto label_0x3b2a00;
    if (!0) goto label_0x3b2a04;
    if (!0) goto label_0x3b2a08;
    if (!0) goto label_0x3b2a0c;
    if (r208) goto label_0x3b2a10;
    goto label_0x3b2a10;

label_0x3b2ba8: ;
    r212 = [(id)r183 objectForKeyedSubscript:@"quality"];
    if (!r212) goto label_0x3b2bd8;
    goto label_0x3b2cb4;

label_0x3b2bd8: ;
    r213 = [(id)r183 objectForKeyedSubscript:@"label"];
    if (!r213) goto label_0x3b2c0c;
    goto label_0x3b2cb4;

label_0x3b2c0c: ;
    r214 = [(id)r183 objectForKeyedSubscript:@"gear_name"];
    if (!r214) goto label_0x3b2c40;
    goto label_0x3b2cb4;

label_0x3b2c40: ;
    r215 = [(id)r183 objectForKeyedSubscript:@"definition"];
    if (!r215) goto label_0x3b2c78;
    goto label_0x3b2cb4;

label_0x3b2c78: ;
    r216 = [(id)r183 objectForKeyedSubscript:@"name"];

label_0x3b2cb4: ;
    r217 = hook_or_fn_0x3b3794();
    if (1) goto label_0x3b2d08;
    if (1) goto label_0x3b2d10;

label_0x3b2ccc: ;
    if (1) goto label_0x3b2d18;

label_0x3b2cd0: ;
    if (1) goto label_0x3b2d20;

label_0x3b2cd4: ;
    if (!r211) goto label_0x3b2d28;
    r218 = [(id)r183 objectForKeyedSubscript:@"width"];
    if (!r218) goto label_0x3b2d30;
    goto label_0x3b2d94;
    if (!1) goto label_0x3b2ccc;
    if (!r218) goto label_0x3b2cd0;
    if (!0) goto label_0x3b2cd4;
    if (r211) goto label_0x3b2cd8;
    goto label_0x3b2cd8;
    r219 = [(id)r183 objectForKeyedSubscript:@"play_addr"];
    r220 = [NSDictionary class];
    r221 = DY_SDK_CALL(objc_opt_isKindOfClass, r219, r220, @"play_addr");
    if (!(r221 & 1)) goto label_0x3b2d8c;
    r222 = [(id)r183 objectForKeyedSubscript:@"play_addr"];
    r223 = [(id)r222 objectForKeyedSubscript:@"width"];
    goto label_0x3b2d94;

label_0x3b2d8c: ;
    r224 = hook_or_fn_0x3afa98(0, 0);
    if (!0) goto label_0x3b2da8;

label_0x3b2da8: ;
    if (r218) goto label_0x3b2db0;
    r225 = [(id)r183 objectForKeyedSubscript:@"height"];
    if (!r225) goto label_0x3b2de8;
    goto label_0x3b2e5c;

label_0x3b2de8: ;
    r226 = [(id)r183 objectForKeyedSubscript:@"play_addr"];
    r227 = [(id)g_data_0x7c2600 class];
    r228 = DY_SDK_CALL(objc_opt_isKindOfClass, r226, r227, @"play_addr");
    if (!(r228 & 1)) goto label_0x3b2e50;
    r229 = [(id)r183 objectForKeyedSubscript:@"play_addr"];
    r230 = [(id)r229 objectForKeyedSubscript:@"height"];
    goto label_0x3b2e58;

label_0x3b2e50: ;

label_0x3b2e58: ;
    r231 = hook_or_fn_0x3afa98(0);
    if (!0) goto label_0x3b2e70;

label_0x3b2e70: ;
    if (r225) goto label_0x3b2e78;
    r232 = [(id)r183 objectForKeyedSubscript:@"size"];
    if (!r232) goto label_0x3b2ea8;
    goto label_0x3b2f44;

label_0x3b2ea8: ;
    r233 = [(id)r183 objectForKeyedSubscript:@"data_size"];
    if (!r233) goto label_0x3b2ed0;
    goto label_0x3b2f44;
    r234 = [(id)r183 objectForKeyedSubscript:0];
    r235 = [NSDictionary class];
    r236 = DY_SDK_CALL(objc_opt_isKindOfClass, r234, r235, 0);
    if (!(r236 & 1)) goto label_0x3b2f34;
    r237 = [(id)r183 objectForKeyedSubscript:0];
    r238 = [(id)r237 objectForKeyedSubscript:@"data_size"];
    goto label_0x3b2f44;

label_0x3b2f34: ;
    r239 = hook_or_fn_0x3afa98(0, 0);
    if (!0) goto label_0x3b2f58;

label_0x3b2f58: ;
    if (!1) goto label_0x3b2f60;

label_0x3b2f60: ;
    if (r232) goto label_0x3b2f6c;
    r240 = [NSMutableArray array];
    if (r224 < 1) goto label_0x3b2fb4;
    r241 = [NSString stringWithFormat:@"%lld×%lld"];
    r242 = [(id)r240 addObject:r241];

label_0x3b2fb4: ;
    r243 = [(id)r217 containsString:@"MB"];
    if ((r243 & 1)) goto label_0x3b2ff0;
    r244 = [(id)r217 containsString:@"KB"];
    if ((r244 & 1)) goto label_0x3b2ff0;
    r245 = [(id)r217 containsString:@"GB"];
    if (!(r245 & 1)) goto label_0x3b30a0;
    r246 = [@"" length];
    if (!r246) goto label_0x3b3000;
    r247 = [(id)r240 addObject:@""];
    r248 = [(id)r217 length];
    if (r248) goto label_0x3b3038;
    r249 = [NSString stringWithFormat:@"视频画质 %lu"];

label_0x3b3038: ;
    r250 = [(id)r240 componentsJoinedByString:@" · "];
    return (&local_0x318[0x10])(&local_0x318, r249, r250, r210);
    if (r248) goto label_0x3b3070;
    if ((0 + 1) < r176) goto label_0x3b280c;
    goto label_0x3b30bc;

label_0x3b30a0: ;
    r251 = hook_or_fn_0x3b3a78(r249);
    goto label_0x3b2ff4;

label_0x3b30bc: ;
    r252 = [(id)r217 countByEnumeratingWithState:&local_0x250 objects:&local_0x4d0 count:16];
    if (r252) goto label_0x3b2804;

label_0x3b30d8: ;
    if ((v10 + 1) < v8) goto label_0x3b27a4;
    r253 = [(id)r171 countByEnumeratingWithState:&local_0x290 objects:&local_0x550 count:16];
    if (r253) goto label_0x3b27a0;

label_0x3b30f8: ;
    r254 = [@[@"play_url", @"playUrl", @"watch_url", @"stream_url", @"video_url", @"videoUrl", @"nwm_video_url", @"url"] countByEnumeratingWithState:&local_0x210 objects:&local_0x450 count:16];
    if (!r254) goto label_0x3b31cc;

label_0x3b3144: ;

label_0x3b3148: ;
    if ((*v8) == (*v8)) goto label_0x3b3158;
    r255 = DY_SDK_CALL(objc_enumerationMutation, @[@"play_url", @"playUrl", @"watch_url", @"stream_url", @"video_url", @"videoUrl", @"nwm_video_url", @"url"]);

label_0x3b3158: ;
    r256 = [(0 + 1) objectForKeyedSubscript:v8[0]];
    r257 = [NSString class];
    r258 = DY_SDK_CALL(objc_opt_isKindOfClass, r256, r257, v8[0]);
    if (!(r258 & 1)) goto label_0x3b31ac;
    r259 = [(0 + 1) objectForKeyedSubscript:v8[0]];
    return (&local_0x318[0x10])(&local_0x318, @"无水印视频", @"主直链", r259);
    if ((0 + 1) < r254) goto label_0x3b3148;
    r260 = [@[@"play_url", @"playUrl", @"watch_url", @"stream_url", @"video_url", @"videoUrl", @"nwm_video_url", @"url"] countByEnumeratingWithState:&local_0x210 objects:&local_0x450 count:16];
    if (r260) goto label_0x3b3144;

label_0x3b31cc: ;
    r261 = [(0 + 1) objectForKeyedSubscript:@"image_list"];
    r262 = [NSArray class];
    r263 = DY_SDK_CALL(objc_opt_isKindOfClass, r261, r262, @"image_list");
    if (!(r263 & 1)) goto label_0x3b3220;
    r264 = [(0 + 1) objectForKeyedSubscript:@"image_list"];
    goto label_0x3b3274;

label_0x3b3220: ;
    r265 = [(0 + 1) objectForKeyedSubscript:@"images"];
    r266 = [r264[0xc48] class];
    r267 = DY_SDK_CALL(objc_opt_isKindOfClass, r265, r266, @"images");
    if (!(r267 & 1)) goto label_0x3b3270;
    r268 = [(0 + 1) objectForKeyedSubscript:@"images"];
    goto label_0x3b3274;

label_0x3b3270: ;
    r269 = [0 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x3d0 count:16];
    if (!r269) goto label_0x3b3424;

label_0x3b32b4: ;

label_0x3b32b8: ;
    if ((*v8) == (*v8)) goto label_0x3b32c8;
    r270 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3b32c8: ;
    r271 = [NSString class];
    r272 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r271);
    if (!(r272 & 1)) goto label_0x3b32e4;
    goto label_0x3b331c;
    r273 = [NSDictionary class];
    r274 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r273);
    if (!(r274 & 1)) goto label_0x3b331c;
    r275 = [v8[0] objectForKeyedSubscript:@"url"];
    if (!r275) goto label_0x3b3324;
    goto label_0x3b3394;
    goto label_0x3b33c4;

label_0x3b3324: ;
    r276 = [0 objectForKeyedSubscript:@"url_list"];
    r277 = [NSArray class];
    r278 = DY_SDK_CALL(objc_opt_isKindOfClass, r276, r277, @"url_list");
    if (!(r278 & 1)) goto label_0x3b3384;
    r279 = [0 objectForKeyedSubscript:@"url_list"];
    r280 = [(id)r279 firstObject];
    goto label_0x3b338c;

label_0x3b3384: ;

label_0x3b338c: ;

label_0x3b3394: ;
    r281 = hook_or_fn_0x3b3794();
    if (!0) goto label_0x3b33b4;

label_0x3b33b4: ;
    if (r275) goto label_0x3b33bc;

label_0x3b33c4: ;
    r282 = [0 count];
    r283 = [NSString stringWithFormat:@"原图 %lu/%lu"];
    return (&local_0x318[0x10])(&local_0x318, r283, @"无水印图片", r281);
    if ((0 + 1) < r269) goto label_0x3b32b8;
    r284 = [0 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x3d0 count:16];
    if (r284) goto label_0x3b32b4;
    r285 = [(id)r284 objectForKeyedSubscript:@"live_photo_videos"];
    r286 = [NSArray class];
    r287 = DY_SDK_CALL(objc_opt_isKindOfClass, r285, r286, @"live_photo_videos", &local_0x3d0);
    if (!(r287 & 1)) goto label_0x3b3478;
    r288 = [(id)r284 objectForKeyedSubscript:@"live_photo_videos"];
    goto label_0x3b347c;

label_0x3b3478: ;
    r289 = [0 countByEnumeratingWithState:&local_0x190 objects:&local_0x350 count:16];
    if (!r289) goto label_0x3b357c;

label_0x3b34b0: ;

label_0x3b34b4: ;
    if ((*v8) == (*v8)) goto label_0x3b34c4;
    r290 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3b34c4: ;
    r291 = [NSString class];
    r292 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r291);
    if (!(r292 & 1)) goto label_0x3b34e0;
    goto label_0x3b3524;
    r293 = [NSDictionary class];
    r294 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r293);
    if (!(r294 & 1)) goto label_0x3b3524;
    r295 = [v8[0] objectForKeyedSubscript:@"url"];
    r296 = hook_or_fn_0x3b3794(r295, r293, @"url");
    goto label_0x3b3528;

label_0x3b3528: ;
    r297 = [NSString stringWithFormat:@"实况视频 %lu"];
    return (&local_0x318[0x10])(&local_0x318, r297, @"Live Photo", r296);
    if ((0 + 1) < r289) goto label_0x3b34b4;
    r298 = [0 countByEnumeratingWithState:&local_0x190 objects:&local_0x350 count:16];
    if (r298) goto label_0x3b34b0;
    r299 = [(0 + 1) objectForKeyedSubscript:@"music_url"];
    if (!r299) goto label_0x3b35bc;
    goto label_0x3b3610;

label_0x3b35bc: ;
    r300 = [(0 + 1) objectForKeyedSubscript:@"audio_url"];
    if (!r300) goto label_0x3b35f0;
    goto label_0x3b3610;

label_0x3b35f0: ;
    r301 = [(0 + 1) objectForKeyedSubscript:@"music"];

label_0x3b3610: ;
    r302 = hook_or_fn_0x3b3794(r301);
    if (!1) goto label_0x3b362c;

label_0x3b362c: ;
    if (r299) goto label_0x3b3634;
    r303 = [(id)r302 length];
    if (!r303) goto label_0x3b3660;
    r304 = (&local_0x318[0x10])(&local_0x318, @"原声音乐", @"音频直链", r302);

label_0x3b3660: ;
    r305 = [(0 + 1) objectForKeyedSubscript:@"cover"];
    if (r305) goto label_0x3b369c;
    r306 = [(0 + 1) objectForKeyedSubscript:@"cover_url"];

label_0x3b369c: ;
    r307 = hook_or_fn_0x3b3794(r306);
    if (r305) goto label_0x3b36b8;
    r308 = [(id)r307 length];
    if (!r308) goto label_0x3b36cc;
    r309 = [(id)r108 count];
    if (!r309) goto label_0x3b36e8;
    r310 = [(id)r307 length];
    if (!r310) goto label_0x3b370c;
    goto label_0x3b36f8;

label_0x3b36e8: ;
    return (&local_0x318[0x10])(&local_0x318, @"作品封面", @"封面图片", r307);

label_0x3b370c: ;
    r311 = [1 setStreams:(*v8)];
    if ((*stack_chk_guard) != v8) goto label_0x3b3790;
    return 1;

label_0x3b3790: ;

label_0x3b1694: ;
label_0x3b17fc: ;
label_0x3b1804: ;
label_0x3b1904: ;
label_0x3b190c: ;
label_0x3b19b8: ;
label_0x3b1a1c: ;
label_0x3b1ac8: ;
label_0x3b1b10: ;
label_0x3b1b14: ;
label_0x3b1b6c: ;
label_0x3b1c88: ;
label_0x3b1d00: ;
label_0x3b1e88: ;
label_0x3b1f08: ;
label_0x3b1fd4: ;
label_0x3b1fdc: ;
label_0x3b1fe4: ;
label_0x3b1ff0: ;
label_0x3b2044: ;
label_0x3b20a0: ;
label_0x3b213c: ;
label_0x3b22e0: ;
label_0x3b2310: ;
label_0x3b2318: ;
label_0x3b2320: ;
label_0x3b2328: ;
label_0x3b2330: ;
label_0x3b2338: ;
label_0x3b23e0: ;
label_0x3b2420: ;
label_0x3b2430: ;
label_0x3b2488: ;
label_0x3b2520: ;
label_0x3b253c: ;
label_0x3b2558: ;
label_0x3b2560: ;
label_0x3b256c: ;
label_0x3b2574: ;
label_0x3b257c: ;
label_0x3b2598: ;
label_0x3b2764: ;
label_0x3b27a4: ;
label_0x3b2870: ;
label_0x3b2a10: ;
label_0x3b2aac: ;
label_0x3b2ab0: ;
label_0x3b2b40: ;
label_0x3b2b78: ;
label_0x3b2b80: ;
label_0x3b2b88: ;
label_0x3b2b90: ;
label_0x3b2b98: ;
label_0x3b2ba0: ;
label_0x3b2cd8: ;
label_0x3b2d08: ;
label_0x3b2d10: ;
label_0x3b2d18: ;
label_0x3b2d20: ;
label_0x3b2d28: ;
label_0x3b2d30: ;
label_0x3b2d94: ;
label_0x3b2db0: ;
label_0x3b2e5c: ;
label_0x3b2e78: ;
label_0x3b2ed0: ;
label_0x3b2f44: ;
label_0x3b2f6c: ;
label_0x3b2ff0: ;
label_0x3b2ff4: ;
label_0x3b3000: ;
label_0x3b3070: ;
label_0x3b3090: ;
label_0x3b3094: ;
label_0x3b30d0: ;
label_0x3b3104: ;
label_0x3b31ac: ;
label_0x3b3274: ;
label_0x3b32e4: ;
label_0x3b331c: ;
label_0x3b33bc: ;
label_0x3b3424: ;
label_0x3b347c: ;
label_0x3b34e0: ;
label_0x3b3524: ;
label_0x3b357c: ;
label_0x3b3634: ;
label_0x3b36b8: ;
label_0x3b36cc: ;
label_0x3b36f8: ;
label_0x3b3768: ;
label_0x3b3770: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIWorkDataPanelVC

@implementation DIWorkDataPanelVC

// [0x3ab018..0x3ab4c8]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal cond, v0, v2, v3, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r8 = [self setDimView:r7];
    r9 = [self dimView];
    r10 = [(id)r9 setAutoresizingMask:18];
    r11 = [UIColor colorWithWhite:18 alpha:v3];
    r12 = [self dimView];
    r13 = [(id)r12 setBackgroundColor:r11];
    r14 = [self dimView];
    r15 = [(id)r14 setAlpha:0.0];
    r16 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleDismiss)];
    r17 = [(id)r16 setDelegate:self];
    r18 = [self dimView];
    r19 = [(id)r18 addGestureRecognizer:r16];
    r20 = [self view];
    r21 = [self dimView];
    r22 = [(id)r20 addSubview:r21];
    r23 = hook_or_fn_0x3a8c78(r20, @selector(viewDidLoad), r21, @selector(handleDismiss));
    r24 = [self view];
    r25 = hook_or_fn_0x457224(r24, @selector(viewDidLoad), r21, @selector(handleDismiss));
    if (cond != 0) goto label_0x3ab1a4;
    goto label_0x3ab25c;

label_0x3ab1a4: ;
    if (v8 >= 3) goto label_0x3ab1d0;
    goto label_0x3ab25c;
    r26 = hook_or_fn_0x038560(26, 0, 0);
    if (!r26) goto label_0x3ab23c;
    r27 = hook_or_fn_0x02b0e4(r26, 26, 0, 0);
    if (!r27) goto label_0x3ab23c;
    r28 = [UIGlassEffect effectWithStyle:(0 == 4)];
    r29 = [UIColor colorWithWhite:(0 == 4) alpha:0];
    r30 = [(id)r28 setTintColor:r29];
    if (r28) goto label_0x3ab258;

label_0x3ab23c: ;
    r31 = [UIBlurEffect effectWithStyle:16];

label_0x3ab258: ;
    r32 = [[UIVisualEffectView alloc] initWithEffect:r31];
    r33 = [self setCardGlass:r32];
    r34 = [self cardGlass];
    r35 = [(id)r34 layer];
    r36 = [(id)r35 setCornerRadius:26];
    r37 = [self cardGlass];
    r38 = [(id)r37 setClipsToBounds:1];
    r39 = [self cardGlass];
    r40 = [(id)r39 layer];
    r41 = [(id)r40 setCornerCurve:(*kCACornerCurveContinuous)];
    if (!0) goto label_0x3ab308;
    if (!1) goto label_0x3ab338;
    goto label_0x3ab34c;

label_0x3ab308: ;
    r42 = hook_or_fn_0x02b0e4();
    if ((r42 & 1)) goto label_0x3ab44c;
    r43 = [self cardGlass];
    r44 = hook_or_fn_0x45f55c(r43, 1, (0 == 4));
    goto label_0x3ab448;

label_0x3ab338: ;

label_0x3ab34c: ;
    r45 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r46 = [self cardGlass];
    r47 = [(id)r46 setBackgroundColor:r45];
    if (!(1 & 1)) goto label_0x3ab3c0;
    r48 = [self cardGlass];
    r49 = [(id)r48 layer];
    r50 = [(id)r49 setBorderWidth:0.5];
    goto label_0x3ab404;

label_0x3ab3c0: ;
    r51 = [self cardGlass];
    r52 = [(id)r51 layer];
    r53 = [(id)r52 setBorderWidth:0.5];

label_0x3ab404: ;
    r54 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r55 = [(id)r54 CGColor];
    r56 = [self cardGlass];
    r57 = [(id)r56 layer];
    r58 = [(id)r57 setBorderColor:r55];

label_0x3ab44c: ;
    r59 = [self cardGlass];
    r60 = [(id)r59 setAlpha:0.0];
    r61 = [self view];
    r62 = [self cardGlass];
    r63 = [(id)r61 addSubview:r62];
    r64 = [self rebuildCardUI];
    r65 = [self loadAvatarAsync];
    r66 = [self skipInitialRemoteQuery];
    if ((r66 & 1)) goto label_0x3ab4b8;
    r67 = [self queryRemotePlayCountIfConfiguredWithTopPrompt:0];
    return;

label_0x3ab1d0: ;
label_0x3ab25c: ;
label_0x3ab448: ;
label_0x3ab4b8: ;
    return;
}

// [0x3ab4c8..0x3ab50c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2;
    r1 = shouldReceiveTouch.view;
    r2 = [self dimView];
    return (r1 == r2);
}

// [0x3ab50c..0x3ab5a4]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, @selector(viewDidAppear:), viewDidAppear);
    r3 = [self cardGlass];
    r4 = [(id)r3 setTransform:&local_0x30];
    r5 = [UIView animateWithDuration:0x20000 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x3ab5a4..0x3ab6a8]
- (void)loadAvatarAsync {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    r1 = [self avatarURL];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3ab688;
    r3 = [self loadedAvatarImage];
    if (r3) goto label_0x3ab680;
    r4 = [self avatarURL];
    r5 = [NSURL URLWithString:r4];
    if (!r5) goto label_0x3ab67c;
    *&local_0x28 = /* weak */ self;
    r6 = [NSURLSession sharedSession];
    r7 = [(id)r6 dataTaskWithURL:r5 completionHandler:&local_0x0];
    r8 = [(id)r7 resume];

label_0x3ab680: ;
    return;

label_0x3ab688: ;
    return;
    goto label_0x3ab6a0;
    r9 = __Unwind_Resume(r5);

label_0x3ab67c: ;
label_0x3ab6a0: ;
    return;
}

// [0x3ab6a8..0x3ad6a0]
- (void)rebuildCardUI {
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
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408;
    DYVal local_0x128, local_0x168, local_0x1b0, local_0x1f8, local_0x210, local_0x228;
    DYVal stack_chk_guard, v0, v2, v29, v3, v5, v8;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self cardGlass];
    r2 = [(id)r1 contentView];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 copy];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x228 count:16];
    if (!r5) goto label_0x3ab76c;

label_0x3ab734: ;

label_0x3ab738: ;
    if ((*v8) == (*&local_0x1b0)) goto label_0x3ab748;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x3ab748: ;
    r7 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r5) goto label_0x3ab738;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x228 count:16];
    if (r8) goto label_0x3ab734;
    r9 = hook_or_fn_0x3a8c78(r4, &local_0x1b0, &local_0x228);
    r10 = [self view];
    r11 = hook_or_fn_0x457224(r10, &local_0x1b0, &local_0x228);
    if (r9 == 3) goto label_0x3ab828;
    if (((r9 == 3) & 1)) goto label_0x3ab828;
    r12 = [UIColor whiteColor];
    r13 = [UIColor colorWithWhite:&local_0x1b0 alpha:&local_0x228];
    r14 = [UIColor colorWithWhite:&local_0x1b0 alpha:&local_0x228];
    goto label_0x3ab898;

label_0x3ab828: ;
    r15 = [UIColor colorWithWhite:v2 alpha:v3];
    r16 = [UIColor colorWithWhite:v2 alpha:v3];
    r17 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x3ab898: ;
    r18 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r19 = UIScreen.mainScreen;
    r20 = [(id)r19 bounds];
    r21 = [self view];
    r22 = [(id)r21 safeAreaInsets];
    r23 = [self view];
    r24 = [(id)r23 safeAreaInsets];
    r25 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 54)];
    r26 = [self setTopBar:r25];
    r27 = [self cardGlass];
    r28 = [(id)r27 contentView];
    r29 = [self topBar];
    r30 = [(id)r28 addSubview:r29];
    r31 = [[UILabel alloc] initWithFrame:CGRectMake(16, 15, 82, 24)];
    r32 = [(id)r31 setText:@"作品数据"];
    r33 = [UIFont systemFontOfSize:@"作品数据" weight:v3];
    r34 = [(id)r31 setFont:r33];
    r35 = [(id)r31 setTextColor:r15];
    r36 = [self topBar];
    r37 = [(id)r36 addSubview:r31];
    r38 = [UIButton buttonWithType:1];
    r39 = [self setCloseBtn:r38];
    r40 = [self closeBtn];
    r41 = [(id)r40 setFrame:CGRectMake((d9 + -16), 13, 28, 28)];
    r42 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r43 = [UIImage systemImageNamed:@"xmark.circle.fill" withConfiguration:r42];
    r44 = [self closeBtn];
    r45 = [(id)r44 setImage:r43 forState:0];
    r46 = [self closeBtn];
    r47 = [(id)r46 setTintColor:r16];
    r48 = [self closeBtn];
    r49 = [(id)r48 addTarget:self action:@selector(handleDismiss) forControlEvents:64];
    r50 = [self topBar];
    r51 = [self closeBtn];
    r52 = [(id)r50 addSubview:r51];
    r53 = [UIButton buttonWithType:1];
    r54 = [self setInfoCopyBtn:r53];
    r55 = [self closeBtn];
    r56 = [(id)r55 frame];
    r57 = DY_SDK_CALL(CGRectGetMinX, r56, r53, @selector(handleDismiss));
    r58 = [self infoCopyBtn];
    r59 = [(id)r58 setFrame:CGRectMake((20 + -8), 12, 28, 30)];
    r60 = [self infoCopyBtn];
    r61 = [(id)r60 setBackgroundColor:r17];
    r62 = [self infoCopyBtn];
    r63 = [(id)r62 layer];
    r64 = [(id)r63 setCornerRadius:15];
    r65 = [self infoCopyBtn];
    r66 = [(id)r65 layer];
    r67 = [(id)r66 setBorderWidth:15];
    r68 = [(id)r18 CGColor];
    r69 = [self infoCopyBtn];
    r70 = [(id)r69 layer];
    r71 = [(id)r70 setBorderColor:r68];
    r72 = [self infoCopyBtn];
    r73 = [(id)r72 setTintColor:r15];
    r74 = [self infoCopyBtn];
    r75 = [(id)r74 setTitleColor:r15 forState:0];
    r76 = [UIFont systemFontOfSize:r15 weight:0];
    r77 = [self infoCopyBtn];
    r78 = [(id)r77 titleLabel];
    r79 = [(id)r78 setFont:r76];
    r80 = [self infoCopyBtn];
    r81 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:0];
    r82 = [UIImage systemImageNamed:@"doc.on.doc" withConfiguration:r81];
    r83 = [(id)r80 setImage:r82 forState:0];
    r84 = [self infoCopyBtn];
    r85 = [(id)r84 setTitle:@" 复制信息" forState:0];
    r86 = [self infoCopyBtn];
    r87 = [(id)r86 addTarget:self action:@selector(handleCopyAllInfo) forControlEvents:64];
    r88 = [self topBar];
    r89 = [self infoCopyBtn];
    r90 = [(id)r88 addSubview:r89];
    r91 = [UIButton buttonWithType:1];
    r92 = [self setDownloadBtn:r91];
    r93 = [self infoCopyBtn];
    r94 = [(id)r93 frame];
    r95 = DY_SDK_CALL(CGRectGetMinX, r94, r91, @selector(handleCopyAllInfo));
    r96 = [self downloadBtn];
    r97 = [(id)r96 setFrame:CGRectMake((11 + -6), 12, 28, 30)];
    r98 = [self downloadBtn];
    r99 = [(id)r98 setBackgroundColor:r17];
    r100 = [self downloadBtn];
    r101 = [(id)r100 layer];
    r102 = [(id)r101 setCornerRadius:15];
    r103 = [self downloadBtn];
    r104 = [(id)r103 layer];
    r105 = [(id)r104 setBorderWidth:15];
    r106 = [(id)r18 CGColor];
    r107 = [self downloadBtn];
    r108 = [(id)r107 layer];
    r109 = [(id)r108 setBorderColor:r106];
    r110 = [self downloadBtn];
    r111 = [(id)r110 setTintColor:r15];
    r112 = [self downloadBtn];
    r113 = [(id)r112 setTitleColor:r15 forState:0];
    r114 = [UIFont systemFontOfSize:r15 weight:0];
    r115 = [self downloadBtn];
    r116 = [(id)r115 titleLabel];
    r117 = [(id)r116 setFont:r114];
    r118 = [self downloadBtn];
    r119 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:0];
    r120 = [UIImage systemImageNamed:@"arrow.down.circle" withConfiguration:r119];
    r121 = [(id)r118 setImage:r120 forState:0];
    r122 = [self downloadBtn];
    r123 = [(id)r122 setTitle:@" 下载原画" forState:0];
    r124 = [self downloadBtn];
    r125 = [(id)r124 addTarget:self action:@selector(handleDownloadOriginal) forControlEvents:64];
    r126 = [self topBar];
    r127 = [self downloadBtn];
    r128 = [(id)r126 addSubview:r127];
    r129 = [[UIScrollView alloc] initWithFrame:CGRectMake(11.5, 12, 28, 30)];
    r130 = [self setScrollView:r129];
    r131 = [self scrollView];
    r132 = [(id)r131 setShowsVerticalScrollIndicator:0];
    r133 = [self cardGlass];
    r134 = [(id)r133 contentView];
    r135 = [self scrollView];
    r136 = [(id)r134 addSubview:r135];
    r137 = [[UIView alloc] initWithFrame:CGRectMake(11.5, 12, 28, 30)];
    r138 = [self setScrollContent:r137];
    r139 = [self scrollView];
    r140 = [self scrollContent];
    r141 = [(id)r139 addSubview:r140];
    r142 = (&local_0x168[0x10])(&local_0x168, r140, @selector(handleDownloadOriginal));
    r143 = [[UIView alloc] initWithFrame:CGRectMake(12, 12, 56, 30)];
    r144 = [(id)r143 layer];
    r145 = [(id)r144 setCornerRadius:28];
    if (!r143) goto label_0x3ac3a0;
    r146 = [(id)r143 bounds];
    r147 = DY_SDK_CALL(CGRectIsEmpty, r146, r140, @selector(handleDownloadOriginal));
    if ((r147 & 1)) goto label_0x3ac3a0;
    r148 = CAGradientLayer.layer;
    r149 = [(id)r143 bounds];
    r150 = [(id)r148 setFrame:CGRectMake(28, 12, 56, 30)];
    r151 = [UIColor colorWithRed:r140 green:@selector(handleDownloadOriginal) blue:64 alpha:v5];
    r152 = [(id)r151 CGColor];
    r153 = [UIColor colorWithRed:r140 green:@selector(handleDownloadOriginal) blue:64 alpha:v5];
    r154 = [(id)r153 CGColor];
    r155 = [UIColor colorWithRed:r140 green:@selector(handleDownloadOriginal) blue:64 alpha:v5];
    r156 = [(id)r155 CGColor];
    r157 = [UIColor colorWithRed:r140 green:@selector(handleDownloadOriginal) blue:64 alpha:v5];
    r158 = [(id)r157 CGColor];
    r159 = [NSArray arrayWithObjects:(v29 - 0xc8) count:4];
    r160 = [(id)r148 setColors:r159];
    r161 = [(id)r148 setStartPoint:r159];
    r162 = [(id)r148 setEndPoint:r159];
    r163 = CAShapeLayer.layer;
    r164 = [(id)r163 setLineWidth:r159];
    r165 = [UIColor clearColor];
    r166 = [(id)r165 CGColor];
    r167 = [(id)r163 setFillColor:r166];
    r168 = [UIColor blackColor];
    r169 = [(id)r168 CGColor];
    r170 = [(id)r163 setStrokeColor:r169];
    r171 = [(id)r143 bounds];
    r172 = DY_SDK_CALL(CGRectInset, r171, r169, 4);
    r173 = [UIBezierPath bezierPathWithRoundedRect:r169 cornerRadius:4];
    r174 = [(id)r173 CGPath];
    r175 = [(id)r163 setPath:r174];
    r176 = [(id)r148 setMask:r163];
    r177 = [(id)r143 layer];
    r178 = [(id)r177 addSublayer:r148];
    r179 = [(id)r142 addSubview:r143];
    r180 = [[UIImageView alloc] initWithFrame:CGRectMake(3, 3, 50, 30)];
    r181 = [self setAvatarIV:r180];
    r182 = [self avatarIV];
    r183 = [(id)r182 layer];
    r184 = [(id)r183 setCornerRadius:25];
    r185 = [self avatarIV];
    r186 = [(id)r185 setClipsToBounds:1];
    r187 = [self avatarIV];
    r188 = [(id)r187 setContentMode:2];
    r189 = [UIColor colorWithWhite:2 alpha:4];
    r190 = [self avatarIV];
    r191 = [(id)r190 setBackgroundColor:r189];
    r192 = [self loadedAvatarImage];
    if (!r192) goto label_0x3ac4b0;
    r193 = [self loadedAvatarImage];
    r194 = [self avatarIV];
    r195 = [(id)r194 setImage:r193];

label_0x3ac4b0: ;
    r196 = [self avatarIV];
    r197 = [(id)r143 addSubview:r196];
    r198 = [UIButton buttonWithType:1];
    r199 = [(id)r198 setFrame:CGRectMake(9, 74, 62, 22)];
    r200 = [(id)r198 setTitle:@"保存头像" forState:0];
    r201 = [(id)r198 setTitleColor:r16 forState:0];
    r202 = [UIFont systemFontOfSize:r16 weight:0];
    r203 = [(id)r198 titleLabel];
    r204 = [(id)r203 setFont:r202];
    r205 = [(id)r198 addTarget:self action:@selector(handleSaveAvatar) forControlEvents:64];
    r206 = [(id)r142 addSubview:r198];
    r207 = [[UILabel alloc] initWithFrame:CGRectMake(80, 12, 62, 22)];
    r208 = [self nickname];
    r209 = [(id)r208 length];
    if (!r209) goto label_0x3ac5b0;
    r210 = [self nickname];
    goto label_0x3ac5b8;

label_0x3ac5b0: ;

label_0x3ac5b8: ;
    r211 = [self workTypeTag];
    r212 = [(id)r211 length];
    if (!r212) goto label_0x3ac5f0;
    r213 = [self workTypeTag];
    goto label_0x3ac5f8;

label_0x3ac5f0: ;

label_0x3ac5f8: ;
    r214 = [NSString stringWithFormat:@"%@ [%@]"];
    r215 = [(id)r207 setText:r214];
    if (!r212) goto label_0x3ac62c;
    if (!r209) goto label_0x3ac638;
    r216 = [UIFont systemFontOfSize:r214 weight:v3];
    r217 = [(id)r207 setFont:r216];
    r218 = [(id)r207 setTextColor:r15];
    r219 = [(id)r142 addSubview:r207];
    r220 = [self douyinID];
    r221 = [(id)r220 length];
    if (!r221) goto label_0x3ac6ec;
    r222 = [self douyinID];
    goto label_0x3ac6f4;

label_0x3ac6ec: ;

label_0x3ac6f4: ;
    r223 = [NSString stringWithFormat:@"抖音号: %@"];
    r224 = [self douyinID];
    r225 = (&local_0x128[0x10])(&local_0x128, r223, r224, @"已复制抖音号");
    r226 = [(id)r142 addSubview:r225];
    if (!r221) goto label_0x3ac76c;
    r227 = [self uid];
    r228 = [(id)r227 length];
    if (!r228) goto label_0x3ac7a4;
    r229 = [self uid];
    goto label_0x3ac7ac;

label_0x3ac7a4: ;

label_0x3ac7ac: ;
    r230 = [NSString stringWithFormat:@"UID: %@"];
    r231 = [self uid];
    r232 = (&local_0x128[0x10])(&local_0x128, r230, r231, @"已复制 UID");
    r233 = [(id)r142 addSubview:r232];
    if (!r228) goto label_0x3ac828;

label_0x3ac828: ;
    r234 = [self secUID];
    r235 = [(id)r234 length];
    r236 = [self secUID];
    if (r235 ls 18) goto label_0x3ac8a8;
    r237 = [(id)r236 substringToIndex:18];
    r238 = [NSString stringWithFormat:@"secUID: %@… (点按复制)"];
    goto label_0x3ac8fc;

label_0x3ac8a8: ;
    r239 = [(id)v0 length];
    if (!r239) goto label_0x3ac8d0;
    r240 = [self secUID];
    goto label_0x3ac8d8;

label_0x3ac8d0: ;

label_0x3ac8d8: ;
    r241 = [NSString stringWithFormat:@"secUID: %@"];
    if (!r239) goto label_0x3ac900;

label_0x3ac900: ;
    r242 = [self secUID];
    r243 = (&local_0x128[0x10])(&local_0x128, r241, r242, @"已复制 secUID");
    r244 = [(id)r142 addSubview:r243];
    r245 = [@[@{@"k": @"播放量", @"t": @"play"}, @{@"k": @"点赞量", @"t": @"digg"}, @{@"k": @"评论量", @"t": @"comm"}, @{@"k": @"收藏量", @"t": @"coll"}, @{@"k": @"分享量", @"t": @"share"}, @{@"k": @"下载量", @"t": @"down"}] count];
    if (0 >= r245) goto label_0x3acdc4;
    r246 = [[UIView alloc] initWithFrame:CGRectMake(122, 68, 16, 60)];
    r247 = [(id)r246 setBackgroundColor:r17];
    r248 = [(id)r246 layer];
    r249 = [(id)r248 setCornerRadius:13];
    r250 = [(id)r246 layer];
    r251 = [(id)r250 setCornerCurve:(*kCACornerCurveContinuous)];
    r252 = [(id)r246 layer];
    r253 = [(id)r252 setBorderWidth:13];
    r254 = [(id)r18 CGColor];
    r255 = [(id)r246 layer];
    r256 = [(id)r255 setBorderColor:r254];
    r257 = [self scrollContent];
    r258 = [(id)r257 addSubview:r246];
    r259 = [[UILabel alloc] initWithFrame:CGRectMake(4, 6, 16, 15)];
    r260 = [@[@{@"k": @"播放量", @"t": @"play"}, @{@"k": @"点赞量", @"t": @"digg"}, @{@"k": @"评论量", @"t": @"comm"}, @{@"k": @"收藏量", @"t": @"coll"}, @{@"k": @"分享量", @"t": @"share"}, @{@"k": @"下载量", @"t": @"down"}] objectAtIndexedSubscript:0];
    r261 = [(id)r260 objectForKeyedSubscript:@"k"];
    r262 = [(id)r259 setText:r261];
    r263 = [UIFont systemFontOfSize:r261 weight:@"已复制 secUID"];
    r264 = [(id)r259 setFont:r263];
    r265 = [(id)r259 setTextColor:r16];
    r266 = [(id)r259 setTextAlignment:1];
    r267 = [(id)r246 addSubview:r259];
    r268 = [[UILabel alloc] initWithFrame:CGRectMake(4, 22, 16, 22)];
    r269 = [UIFont monospacedDigitSystemFontOfSize:r259 weight:@"已复制 secUID"];
    r270 = [(id)r268 setFont:r269];
    r271 = [(id)r268 setTextColor:r15];
    r272 = [(id)r268 setTextAlignment:1];
    r273 = [(id)r268 setAdjustsFontSizeToFitWidth:1];
    r274 = [(id)r268 setMinimumScaleFactor:1];
    r275 = [(id)r246 addSubview:r268];
    r276 = [@[@{@"k": @"播放量", @"t": @"play"}, @{@"k": @"点赞量", @"t": @"digg"}, @{@"k": @"评论量", @"t": @"comm"}, @{@"k": @"收藏量", @"t": @"coll"}, @{@"k": @"分享量", @"t": @"share"}, @{@"k": @"下载量", @"t": @"down"}] objectAtIndexedSubscript:0];
    r277 = [(id)r276 objectForKeyedSubscript:@"t"];
    r278 = [(id)r277 isEqualToString:@"play"];
    if (!r278) goto label_0x3accd4;
    r279 = [self setPlayValLbl:r268];
    r280 = [[UILabel alloc] initWithFrame:CGRectMake(4, 22, 16, 12)];
    r281 = [self setPlaySubLbl:r280];
    r282 = [UIFont systemFontOfSize:r280 weight:@"已复制 secUID"];
    r283 = [self playSubLbl];
    r284 = [(id)r283 setFont:r282];
    r285 = [self playSubLbl];
    r286 = [(id)r285 setTextColor:r16];
    r287 = [self playSubLbl];
    r288 = [(id)r287 setTextAlignment:1];
    r289 = [self playSubLbl];
    r290 = [(id)r246 addSubview:r289];
    goto label_0x3acd88;

label_0x3accd4: ;
    r291 = [(id)r277 isEqualToString:@"digg"];
    if (!r291) goto label_0x3accf4;
    r292 = [self setDiggValLbl:r268];
    goto label_0x3acd70;

label_0x3accf4: ;
    r293 = [(id)r277 isEqualToString:@"comm"];
    if (!r293) goto label_0x3acd18;
    r294 = [self setCommValLbl:r268];
    goto label_0x3acd70;

label_0x3acd18: ;
    r295 = [(id)r277 isEqualToString:@"coll"];
    if (!r295) goto label_0x3acd38;
    r296 = [self setCollValLbl:r268];
    goto label_0x3acd70;

label_0x3acd38: ;
    r297 = [(id)r277 isEqualToString:@"share"];
    if (!r297) goto label_0x3acd54;
    r298 = [self setShareValLbl:r268];
    goto label_0x3acd70;

label_0x3acd54: ;
    r299 = [(id)r277 isEqualToString:@"down"];
    if (!r299) goto label_0x3acd70;
    r300 = [self setDownValLbl:r268];

label_0x3acd70: ;
    r301 = DY_SDK_CALL(objc_setAssociatedObject, r246, "statTag", r277, 3);
    r302 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handlePlayCellTap)];
    r303 = [(id)r246 addGestureRecognizer:r302];
    goto label_0x3aca00;

label_0x3acdc4: ;
    r304 = [self refreshStatGridValues];
    r305 = [self fetchTime];
    r306 = [(id)r305 length];
    if (!r306) goto label_0x3ace0c;
    r307 = [self fetchTime];
    goto label_0x3ace18;

label_0x3ace0c: ;

label_0x3ace18: ;
    r308 = [self awemeID];
    r309 = [(id)r308 length];
    if (!r309) goto label_0x3ace54;
    r310 = [self awemeID];
    goto label_0x3ace60;

label_0x3ace54: ;

label_0x3ace60: ;
    r311 = [self descText];
    r312 = [(id)r311 length];
    if (!r312) goto label_0x3ace94;
    r313 = [self descText];
    goto label_0x3ace9c;

label_0x3ace94: ;

label_0x3ace9c: ;
    r314 = [self ipLocation];
    r315 = [(id)r314 length];
    if (!r315) goto label_0x3aced0;
    r316 = [self ipLocation];
    goto label_0x3aced8;

label_0x3aced0: ;

label_0x3aced8: ;
    r317 = [self publishTime];
    r318 = [(id)r317 length];
    if (!r318) goto label_0x3acf0c;
    r319 = [self publishTime];
    goto label_0x3acf14;

label_0x3acf0c: ;

label_0x3acf14: ;
    r320 = [NSString stringWithFormat:@"获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@"];
    if (!r318) goto label_0x3acf48;
    if (!r315) goto label_0x3acf54;
    if (!r312) goto label_0x3acf60;
    if (!r309) goto label_0x3acf70;
    if (!r306) goto label_0x3acf88;
    r321 = [NSMutableParagraphStyle new];
    r322 = [(id)r321 setLineSpacing:@"获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@"];
    r323 = [UIFont systemFontOfSize:@"获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@" weight:v3];
    r324 = [(id)r15 colorWithAlphaComponent:@"获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@"];
    r325 = [NSDictionary dictionaryWithObjects:&local_0x210 forKeys:&local_0x1f8 count:3];
    r326 = [[NSAttributedString alloc] initWithString:r320 attributes:r325];
    r327 = [(id)r326 boundingRectWithSize:3 options:0 context:3];
    r328 = (&local_0x168[0x10])(&local_0x168, 3, 0);
    r329 = [[UILabel alloc] initWithFrame:CGRectMake(12, 11, d2, d3)];
    r330 = [(id)r329 setAttributedText:r326];
    r331 = [(id)r329 setNumberOfLines:0];
    r332 = [(id)r328 addSubview:r329];
    r333 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCopyAllInfo)];
    r334 = [(id)r328 addGestureRecognizer:r333];
    r335 = (&local_0x168[0x10])(&local_0x168, r333, @selector(handleCopyAllInfo));
    r336 = [[UILabel alloc] initWithFrame:CGRectMake(12, 9, d2, 16)];
    r337 = [(id)r336 setText:@"作品链接（点按复制）："];
    r338 = [UIFont systemFontOfSize:@"作品链接（点按复制）：" weight:@selector(handleCopyAllInfo)];
    r339 = [(id)r336 setFont:r338];
    r340 = [(id)r336 setTextColor:r16];
    r341 = [(id)r335 addSubview:r336];
    r342 = [[UILabel alloc] initWithFrame:CGRectMake(12, 28, d2, 22)];
    r343 = [self workLink];
    r344 = [(id)r343 length];
    if (!r344) goto label_0x3ad1bc;
    r345 = [self workLink];
    goto label_0x3ad1c4;

label_0x3ad1bc: ;

label_0x3ad1c4: ;
    r346 = [(id)r342 setText:@""];
    if (!r344) goto label_0x3ad1d8;
    r347 = [UIFont monospacedDigitSystemFontOfSize:@"" weight:v3];
    r348 = [(id)r342 setFont:r347];
    r349 = [(id)r342 setTextColor:r15];
    r350 = [(id)r342 setLineBreakMode:5];
    r351 = [(id)r335 addSubview:r342];
    r352 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCopyWorkLink)];
    r353 = [(id)r335 addGestureRecognizer:r352];
    r354 = [self scrollContent];
    r355 = [(id)r354 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r356 = [self scrollView];
    r357 = [(id)r356 setContentSize:r352];
    r358 = [UIButton buttonWithType:1];
    r359 = [self setBottomConfigBtn:r358];
    r360 = [self bottomConfigBtn];
    r361 = [(id)r360 layer];
    r362 = [(id)r361 setCornerRadius:14];
    r363 = [self bottomConfigBtn];
    r364 = [(id)r363 layer];
    r365 = [(id)r364 setCornerCurve:(*kCACornerCurveContinuous)];
    r366 = [self bottomConfigBtn];
    r367 = [(id)r366 layer];
    r368 = [(id)r367 setBorderWidth:14];
    r369 = [(id)r18 CGColor];
    r370 = [self bottomConfigBtn];
    r371 = [(id)r370 layer];
    r372 = [(id)r371 setBorderColor:r369];
    r373 = [self bottomConfigBtn];
    r374 = [(id)r373 setBackgroundColor:r17];
    r375 = [self bottomConfigBtn];
    r376 = [(id)r375 setTintColor:r15];
    r377 = [self bottomConfigBtn];
    r378 = [(id)r377 setTitleColor:r15 forState:0];
    r379 = [UIFont systemFontOfSize:r15 weight:0];
    r380 = [self bottomConfigBtn];
    r381 = [(id)r380 titleLabel];
    r382 = [(id)r381 setFont:r379];
    r383 = [self bottomConfigBtn];
    r384 = [(id)r383 titleLabel];
    r385 = [(id)r384 setAdjustsFontSizeToFitWidth:1];
    r386 = [self bottomConfigBtn];
    r387 = [(id)r386 titleLabel];
    r388 = [(id)r387 setMinimumScaleFactor:1];
    r389 = [self bottomConfigBtn];
    r390 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:0];
    r391 = [UIImage systemImageNamed:@"key.fill" withConfiguration:r390];
    r392 = [(id)r389 setImage:r391 forState:0];
    r393 = [self bottomConfigBtn];
    r394 = [(id)r393 addTarget:self action:@selector(handleOpenAPIConfig) forControlEvents:64];
    r395 = [self cardGlass];
    r396 = [(id)r395 contentView];
    r397 = [self bottomConfigBtn];
    r398 = [(id)r396 addSubview:r397];
    r399 = [self refreshBottomConfigButtonTitle];
    r400 = [self cardGlass];
    r401 = [(id)r400 setFrame:CGRectMake(((d3 - (d8 + 70)) * 0.5), 0.5, 360, d3)];
    if ((r9 - 1) < 3) goto label_0x3ad5c0;
    r402 = hook_or_fn_0x02b0e4(r400, r397, @selector(handleOpenAPIConfig));
    if ((r402 & 1)) goto label_0x3ad5c0;
    r403 = [self cardGlass];
    r404 = hook_or_fn_0x45f670(r403, r397, @selector(handleOpenAPIConfig));

label_0x3ad5c0: ;
    r405 = [self scrollView];
    r406 = [(id)r405 setFrame:CGRectMake(0.0, 54, d2, d3)];
    r407 = [self bottomConfigBtn];
    r408 = [(id)r407 setFrame:CGRectMake(16, 8, d2, 40)];
    if ((*stack_chk_guard) != 0x4044000000000000) goto label_0x3ad69c;
    return;

label_0x3ad69c: ;

label_0x3ab76c: ;
label_0x3ac3a0: ;
label_0x3ac62c: ;
label_0x3ac638: ;
label_0x3ac76c: ;
label_0x3ac8fc: ;
label_0x3aca00: ;
label_0x3acd88: ;
label_0x3acf48: ;
label_0x3acf54: ;
label_0x3acf60: ;
label_0x3acf70: ;
label_0x3acf88: ;
label_0x3ad1d8: ;
    return;
}

// [0x3ad6a0..0x3ad6f0]
- (void)refreshBottomConfigButtonTitle {
    DYVal r1, r3, r4, tmp2;
    r1 = hook_or_fn_0x3afcd4(self);
    tmp2 = ((r1 != 0) ? @" 作品数据接口已配置（点此修改 / 清空 / 刷新）" : @" 填 1 个 TikHub Key 查精确播放量（点此配置 / 获取 Key）");
    r3 = [self bottomConfigBtn];
    r4 = [(id)r3 setTitle:tmp2 forState:0];
    return;
}

// [0x3ad6f0..0x3ad978]
- (void)refreshStatGridValues {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v30;
    r1 = [self playCount];
    if (r1 < 1) goto label_0x3ad778;
    r2 = [self playCount];
    r3 = [NSString stringWithFormat:@"%lld"];
    r4 = [self playValLbl];
    r5 = [(id)r4 setText:r3];
    r6 = [self playCount];
    if (r6 < 0x2710) goto label_0x3ad798;
    r7 = [self playCount];
    r8 = hook_or_fn_0x3afc58(r7, v30, r3);
    goto label_0x3ad7a0;

label_0x3ad778: ;
    r9 = [self queryingRemote];
    if (!(r9 & 1)) goto label_0x3ad7c8;
    goto label_0x3ad808;

label_0x3ad798: ;

label_0x3ad7a0: ;
    r10 = [self playSubLbl];
    r11 = [(id)r10 setText:@"精确播放"];
    if (@"TikHub / API" > 0x270f) goto label_0x3ad834;
    goto label_0x3ad838;

label_0x3ad7c8: ;
    r12 = hook_or_fn_0x3afcd4();
    if (!r12) goto label_0x3ad7f8;
    r13 = [self remoteFailed];
    goto label_0x3ad808;

label_0x3ad7f8: ;

label_0x3ad808: ;
    r14 = [self playValLbl];
    r15 = [(id)r14 setText:@"需配 Key"];
    r16 = [self playSubLbl];
    r17 = [(id)r16 setText:@"点此配置 Key"];

label_0x3ad838: ;
    r18 = [self playSubLbl];
    r19 = [(id)r18 setHidden:0];
    r20 = [self diggCount];
    r21 = [NSString stringWithFormat:@"%lld"];
    r22 = [self diggValLbl];
    r23 = [(id)r22 setText:r21];
    r24 = [self commentCount];
    r25 = [NSString stringWithFormat:@"%lld"];
    r26 = [self commValLbl];
    r27 = [(id)r26 setText:r25];
    r28 = [self collectCount];
    r29 = [NSString stringWithFormat:@"%lld"];
    r30 = [self collValLbl];
    r31 = [(id)r30 setText:r29];
    r32 = [self shareCount];
    r33 = [NSString stringWithFormat:@"%lld"];
    r34 = [self shareValLbl];
    r35 = [(id)r34 setText:r33];
    r36 = [self downloadCount];
    r37 = [NSString stringWithFormat:@"%lld"];
    r38 = [self downValLbl];
    r39 = [(id)r38 setText:r37];
    return;

label_0x3ad834: ;
    return;
}

// [0x3ad978..0x3adcb0] // Keys: DYInsWorkDataAPIKey, DYInsWorkDataAPIURL
- (void)queryRemotePlayCountIfConfiguredWithTopPrompt:(BOOL)topPrompt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x70, local_0x78, local_0xb0;
    DYVal v0, v29;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsWorkDataAPIURL"];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r1 stringForKey:@"DYInsWorkDataAPIKey"];
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r5 stringByTrimmingCharactersInSet:r6];
    r8 = [((r4 == 0) ? @"" : r4) length];
    if (r8) goto label_0x3ada64;
    r9 = [((r7 == 0) ? @"" : r7) length];
    if (!r9) goto label_0x3adc6c;

label_0x3ada64: ;
    r10 = [self awemeID];
    r11 = hook_or_fn_0x3af1bc(r10, ((r4 == 0) ? @"" : r4), ((r7 == 0) ? @"" : r7), (v29 - 0x59));
    r12 = [(id)r11 count];
    if (!r12) goto label_0x3adc54;
    r13 = [self setQueryingRemote:1];
    r14 = [self setRemoteFailed:0];
    r15 = [self refreshStatGridValues];
    r16 = [self refreshBottomConfigButtonTitle];
    r17 = [self targetScene];
    if (!topPrompt) goto label_0x3adbb4;
    r18 = [DKPromptContent new];
    r19 = [(id)r18 setTitle:@"正在解析"];
    r20 = [(id)r18 setTone:0];
    r21 = [(id)r18 setProgressMode:2];
    r22 = [(id)r18 setProgressText:@"请求中"];
    r23 = [(id)r18 setCardAction:&local_0x78];
    r24 = hook_or_fn_0x02dd28(r18, r17, @"di_work_data_load", (v29 - 0x59));
    *(&local_0xb0 + 0x28) = r24;

label_0x3adbb4: ;
    *&local_0x70 = /* weak */ self;
    r25 = hook_or_fn_0x3af4c8(r11, 0, ((r7 == 0) ? @"" : r7), self);
    r26 = __Block_object_dispose(&local_0xb0, 8, ((r7 == 0) ? @"" : r7), self);
    r27 = __Block_object_dispose((v29 - 0x80), 8, ((r7 == 0) ? @"" : r7), self);
    return;
    r28 = [self setQueryingRemote:0];
    r29 = [self setRemoteFailed:0];
    r30 = [self refreshStatGridValues];
    r31 = [self refreshBottomConfigButtonTitle];
    goto label_0x3adc58;
    goto label_0x3adca4;
    goto label_0x3adca0;

label_0x3adca0: ;
    r32 = __Block_object_dispose(&local_0xb0, 8);
    r33 = __Block_object_dispose((v29 - 0x80), 8);
    r34 = __Unwind_Resume(v0, 8);

label_0x3adc54: ;
label_0x3adc58: ;
label_0x3adc6c: ;
label_0x3adca4: ;
    return;
}

// [0x3adcb0..0x3add28]
- (void)handleOpenAPIConfig {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v29;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    *(v29 - 0x18) = /* weak */ self;
    r3 = [self targetScene];
    r4 = hook_or_fn_0x3aee18(r3, &local_0x0, 0);
    return;
    r5 = __Unwind_Resume((v29 - 0x18), &local_0x0, 0);
    return;
}

// [0x3add28..0x3addac]
- (void)handlePlayCellTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self playCount];
    if (r1 < 1) goto label_0x3add98;
    r2 = [self playCount];
    r3 = [NSString stringWithFormat:@"%lld"];
    r4 = [self targetScene];
    r5 = hook_or_fn_0x3aed6c(r3, @"已复制播放量", r4);
    return;

label_0x3add98: ;
    [(id)r4 handleOpenAPIConfig];
    return;
}

// [0x3addac..0x3adf78]
- (void)handleStatCellTap:(id)handleStatCellTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = handleStatCellTap.view;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, "statTag", handleStatCellTap);
    r3 = [(id)r2 isEqualToString:@"digg"];
    if (!r3) goto label_0x3ade34;
    r4 = [self diggCount];
    r5 = [NSString stringWithFormat:@"%lld"];
    r6 = [self targetScene];
    goto label_0x3adf5c;

label_0x3ade34: ;
    r7 = [(id)r2 isEqualToString:@"comm"];
    if (!r7) goto label_0x3ade80;
    r8 = [(id)r6 commentCount];
    r9 = [NSString stringWithFormat:@"%lld"];
    r10 = [(id)r6 targetScene];
    goto label_0x3adf5c;

label_0x3ade80: ;
    r11 = [(id)r2 isEqualToString:@"coll"];
    if (!r11) goto label_0x3adecc;
    r12 = [(id)r10 collectCount];
    r13 = [NSString stringWithFormat:@"%lld"];
    r14 = [(id)r10 targetScene];
    goto label_0x3adf5c;
    r15 = [(id)r2 isEqualToString:@"share"];
    if (!r15) goto label_0x3adf14;
    r16 = [(id)r14 shareCount];
    r17 = [NSString stringWithFormat:@"%lld"];
    r18 = [(id)r14 targetScene];
    goto label_0x3adf5c;

label_0x3adf14: ;
    r19 = [(id)r2 isEqualToString:@"down"];
    if (!r19) goto label_0x3adf6c;
    r20 = [(id)r18 downloadCount];
    r21 = [NSString stringWithFormat:@"%lld"];
    r22 = [(id)r18 targetScene];
    r23 = hook_or_fn_0x3aed6c(r21, @"已复制下载量", r22);

label_0x3adf6c: ;
    return;

label_0x3adecc: ;
label_0x3adf5c: ;
    return;
}

// [0x3adf78..0x3ae000]
- (void)handleCopyTaggedBtn:(id)handleCopyTaggedBtn {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, handleCopyTaggedBtn, "copyVal", handleCopyTaggedBtn);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, handleCopyTaggedBtn, "copyToast", handleCopyTaggedBtn);
    r3 = [(id)r1 length];
    if (!r3) goto label_0x3adff0;
    r4 = [self targetScene];
    r5 = hook_or_fn_0x3aed6c(r1, r2, r4);
    return;

label_0x3adff0: ;
    return;
}

// [0x3ae000..0x3ae050]
- (void)handleCopyWorkLink {
    DYVal r1, r2, r3;
    r1 = [self workLink];
    r2 = [self targetScene];
    r3 = hook_or_fn_0x3aed6c(r1, @"已复制作品链接", r2);
    return;
}

// [0x3ae050..0x3ae2d4]
- (void)handleCopyAllInfo {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = [self playCount];
    if (r1 < 1) goto label_0x3ae098;
    r2 = [self playCount];
    r3 = [NSString stringWithFormat:@"%lld"];
    goto label_0x3ae0a4;

label_0x3ae098: ;

label_0x3ae0a4: ;
    r4 = [self nickname];
    r5 = [self workTypeTag];
    r6 = [self douyinID];
    r7 = [self uid];
    r8 = [self secUID];
    r9 = [self diggCount];
    r10 = [self commentCount];
    r11 = [self collectCount];
    r12 = [self shareCount];
    r13 = [self downloadCount];
    r14 = [self fetchTime];
    r15 = [self awemeID];
    r16 = [self descText];
    r17 = [self ipLocation];
    r18 = [self publishTime];
    r19 = [self workLink];
    r20 = [(id)r19 stringWithFormat:@"作者: %@ [%@]\n抖音号: %@\nUID: %@\nsecUID: %@\n播放量: %@ | 点赞: %lld | 评论: %lld | 收藏: %lld | 分享: %lld | 下载: %lld\n获取时间: %@\n作品ID: %@\n作品文案: %@\n发布属地: %@\n发布时间: %@\n作品链接: %@"];
    r21 = [self targetScene];
    r22 = hook_or_fn_0x3aed6c(r20, @"已复制完整作品信息", r21);
    return;
}

// [0x3ae2d4..0x3ae430]
- (void)handleSaveAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = [self avatarURL];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3ae3f8;
    r3 = [self avatarURL];
    r4 = [NSArray arrayWithObjects:&local_0x10 count:1];
    r5 = [DKMediaCandidate candidateWithURLs:r4 tag:@"author_avatar"];
    r6 = [NSArray arrayWithObjects:&local_0x8 count:1];
    r7 = [DKMediaSaveItem itemWithKind:1 primary:r6];
    r8 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r9 = [self targetScene];
    r10 = hook_or_fn_0x4e972c(r8, @"作品数据·保存头像", r9, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3ae42c;
    return;

label_0x3ae3f8: ;
    r11 = [(id)r9 targetScene];
    r12 = hook_or_fn_0x3aaaf4(@"未获取到作者头像地址", 3, r11);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3ae42c;
    return;

label_0x3ae42c: ;
    return;
}

// [0x3ae430..0x3ae57c]
- (void)handleDownloadOriginal {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [self aweme];
    if (!r1) goto label_0x3ae4a4;
    r2 = [self aweme];
    r3 = hook_or_fn_0x4e303c(r2);
    r4 = hook_or_fn_0x4ea7a8(r3);
    if (!(r4 & 1)) goto label_0x3ae4d8;
    r5 = hook_or_fn_0x4ea998(r3, 1);
    goto label_0x3ae518;

label_0x3ae4a4: ;
    r6 = [self targetScene];
    r7 = hook_or_fn_0x3aaaf4(@"未找到可保存的媒体", 3, r6);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3ae578;
    return;

label_0x3ae4d8: ;
    r8 = hook_or_fn_0x4eab40(r6);
    if (!r8) goto label_0x3ae510;
    r9 = [NSArray arrayWithObjects:&local_0x0 count:1];
    goto label_0x3ae514;
    r10 = NSArray0__struct.count;
    r11 = [self targetScene];
    if (!r10) goto label_0x3ae548;
    r12 = hook_or_fn_0x4e972c(NSArray0__struct, @"作品数据·下载原画", r11, 1);
    goto label_0x3ae55c;

label_0x3ae548: ;
    r13 = hook_or_fn_0x3aaaf4(@"未找到可保存的媒体", 4, r11);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3ae578;
    return;

label_0x3ae578: ;

label_0x3ae510: ;
label_0x3ae514: ;
label_0x3ae518: ;
label_0x3ae55c: ;
    return;
}

// [0x3ae57c..0x3ae5cc]
- (void)handleDismiss {
    DYVal r1;
    DYVal local_0x8;
    DYVal v4;
    r1 = [UIView animateWithDuration:&local_0x8 animations:__global_block_0x3aed30 completion:v4];
    return;
}

// [0x3ae5cc..0x3ae5e8]
- (id)targetScene {
    return self->_targetScene;
}

// [0x3ae5e8..0x3ae5f8]
- (void)setTargetScene:(id)targetScene {
    self->_targetScene = targetScene;
    return;
}

// [0x3ae5f8..0x3ae604]
- (id)aweme {
    return self->_aweme;
}

// [0x3ae604..0x3ae630]
- (void)setAweme:(id)aweme {
    self->_aweme = aweme;
    return;
}

// [0x3ae630..0x3ae63c]
- (id)awemeID {
    return self->_awemeID;
}

// [0x3ae63c..0x3ae648]
- (void)setAwemeID:(id)awemeID {
    self->_awemeID = awemeID;
    return;
}

// [0x3ae648..0x3ae654]
- (id)workTypeTag {
    return self->_workTypeTag;
}

// [0x3ae654..0x3ae660]
- (void)setWorkTypeTag:(id)workTypeTag {
    self->_workTypeTag = workTypeTag;
    return;
}

// [0x3ae660..0x3ae66c]
- (id)nickname {
    return self->_nickname;
}

// [0x3ae66c..0x3ae678]
- (void)setNickname:(id)nickname {
    self->_nickname = nickname;
    return;
}

// [0x3ae678..0x3ae684]
- (id)douyinID {
    return self->_douyinID;
}

// [0x3ae684..0x3ae690]
- (void)setDouyinID:(id)douyinID {
    self->_douyinID = douyinID;
    return;
}

// [0x3ae690..0x3ae69c]
- (id)uid {
    return self->_uid;
}

// [0x3ae69c..0x3ae6a8]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x3ae6a8..0x3ae6b4]
- (id)secUID {
    return self->_secUID;
}

// [0x3ae6b4..0x3ae6c0]
- (void)setSecUID:(id)secUID {
    self->_secUID = secUID;
    return;
}

// [0x3ae6c0..0x3ae6cc]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x3ae6cc..0x3ae6d8]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x3ae6d8..0x3ae6e4]
- (id)loadedAvatarImage {
    return self->_loadedAvatarImage;
}

// [0x3ae6e4..0x3ae710]
- (void)setLoadedAvatarImage:(id)loadedAvatarImage {
    self->_loadedAvatarImage = loadedAvatarImage;
    return;
}

// [0x3ae710..0x3ae71c]
- (id)fetchTime {
    return self->_fetchTime;
}

// [0x3ae71c..0x3ae728]
- (void)setFetchTime:(id)fetchTime {
    self->_fetchTime = fetchTime;
    return;
}

// [0x3ae728..0x3ae734]
- (id)descText {
    return self->_descText;
}

// [0x3ae734..0x3ae740]
- (void)setDescText:(id)descText {
    self->_descText = descText;
    return;
}

// [0x3ae740..0x3ae74c]
- (id)ipLocation {
    return self->_ipLocation;
}

// [0x3ae74c..0x3ae758]
- (void)setIpLocation:(id)ipLocation {
    self->_ipLocation = ipLocation;
    return;
}

// [0x3ae758..0x3ae764]
- (id)publishTime {
    return self->_publishTime;
}

// [0x3ae764..0x3ae770]
- (void)setPublishTime:(id)publishTime {
    self->_publishTime = publishTime;
    return;
}

// [0x3ae770..0x3ae77c]
- (id)workLink {
    return self->_workLink;
}

// [0x3ae77c..0x3ae788]
- (void)setWorkLink:(id)workLink {
    self->_workLink = workLink;
    return;
}

// [0x3ae788..0x3ae794]
- (NSInteger)playCount {
    return self->_playCount;
}

// [0x3ae794..0x3ae7a0]
- (void)setPlayCount:(NSInteger)playCount {
    self->_playCount = playCount;
    return;
}

// [0x3ae7a0..0x3ae7ac]
- (NSInteger)diggCount {
    return self->_diggCount;
}

// [0x3ae7ac..0x3ae7b8]
- (void)setDiggCount:(NSInteger)diggCount {
    self->_diggCount = diggCount;
    return;
}

// [0x3ae7b8..0x3ae7c4]
- (NSInteger)commentCount {
    return self->_commentCount;
}

// [0x3ae7c4..0x3ae7d0]
- (void)setCommentCount:(NSInteger)commentCount {
    self->_commentCount = commentCount;
    return;
}

// [0x3ae7d0..0x3ae7dc]
- (NSInteger)collectCount {
    return self->_collectCount;
}

// [0x3ae7dc..0x3ae7e8]
- (void)setCollectCount:(NSInteger)collectCount {
    self->_collectCount = collectCount;
    return;
}

// [0x3ae7e8..0x3ae7f4]
- (NSInteger)shareCount {
    return self->_shareCount;
}

// [0x3ae7f4..0x3ae800]
- (void)setShareCount:(NSInteger)shareCount {
    self->_shareCount = shareCount;
    return;
}

// [0x3ae800..0x3ae80c]
- (NSInteger)downloadCount {
    return self->_downloadCount;
}

// [0x3ae80c..0x3ae818]
- (void)setDownloadCount:(NSInteger)downloadCount {
    self->_downloadCount = downloadCount;
    return;
}

// [0x3ae818..0x3ae824]
- (BOOL)queryingRemote {
    return self->_queryingRemote;
}

// [0x3ae824..0x3ae830]
- (void)setQueryingRemote:(BOOL)queryingRemote {
    self->_queryingRemote = queryingRemote;
    return;
}

// [0x3ae830..0x3ae83c]
- (BOOL)remoteFailed {
    return self->_remoteFailed;
}

// [0x3ae83c..0x3ae848]
- (void)setRemoteFailed:(BOOL)remoteFailed {
    self->_remoteFailed = remoteFailed;
    return;
}

// [0x3ae848..0x3ae854]
- (BOOL)skipInitialRemoteQuery {
    return self->_skipInitialRemoteQuery;
}

// [0x3ae854..0x3ae860]
- (void)setSkipInitialRemoteQuery:(BOOL)skipInitialRemoteQuery {
    self->_skipInitialRemoteQuery = skipInitialRemoteQuery;
    return;
}

// [0x3ae860..0x3ae86c]
- (id)dimView {
    return self->_dimView;
}

// [0x3ae86c..0x3ae898]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x3ae898..0x3ae8a4]
- (id)cardGlass {
    return self->_cardGlass;
}

// [0x3ae8a4..0x3ae8d0]
- (void)setCardGlass:(id)cardGlass {
    self->_cardGlass = cardGlass;
    return;
}

// [0x3ae8d0..0x3ae8dc]
- (id)topBar {
    return self->_topBar;
}

// [0x3ae8dc..0x3ae908]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x3ae908..0x3ae914]
- (id)closeBtn {
    return self->_closeBtn;
}

// [0x3ae914..0x3ae940]
- (void)setCloseBtn:(id)closeBtn {
    self->_closeBtn = closeBtn;
    return;
}

// [0x3ae940..0x3ae94c]
- (id)downloadBtn {
    return self->_downloadBtn;
}

// [0x3ae94c..0x3ae978]
- (void)setDownloadBtn:(id)downloadBtn {
    self->_downloadBtn = downloadBtn;
    return;
}

// [0x3ae978..0x3ae984]
- (id)infoCopyBtn {
    return self->_infoCopyBtn;
}

// [0x3ae984..0x3ae9b0]
- (void)setInfoCopyBtn:(id)infoCopyBtn {
    self->_infoCopyBtn = infoCopyBtn;
    return;
}

// [0x3ae9b0..0x3ae9bc]
- (id)scrollView {
    return self->_scrollView;
}

// [0x3ae9bc..0x3ae9e8]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x3ae9e8..0x3ae9f4]
- (id)scrollContent {
    return self->_scrollContent;
}

// [0x3ae9f4..0x3aea20]
- (void)setScrollContent:(id)scrollContent {
    self->_scrollContent = scrollContent;
    return;
}

// [0x3aea20..0x3aea2c]
- (id)avatarIV {
    return self->_avatarIV;
}

// [0x3aea2c..0x3aea58]
- (void)setAvatarIV:(id)avatarIV {
    self->_avatarIV = avatarIV;
    return;
}

// [0x3aea58..0x3aea64]
- (id)playValLbl {
    return self->_playValLbl;
}

// [0x3aea64..0x3aea90]
- (void)setPlayValLbl:(id)playValLbl {
    self->_playValLbl = playValLbl;
    return;
}

// [0x3aea90..0x3aea9c]
- (id)playSubLbl {
    return self->_playSubLbl;
}

// [0x3aea9c..0x3aeac8]
- (void)setPlaySubLbl:(id)playSubLbl {
    self->_playSubLbl = playSubLbl;
    return;
}

// [0x3aeac8..0x3aead4]
- (id)diggValLbl {
    return self->_diggValLbl;
}

// [0x3aead4..0x3aeb00]
- (void)setDiggValLbl:(id)diggValLbl {
    self->_diggValLbl = diggValLbl;
    return;
}

// [0x3aeb00..0x3aeb0c]
- (id)commValLbl {
    return self->_commValLbl;
}

// [0x3aeb0c..0x3aeb38]
- (void)setCommValLbl:(id)commValLbl {
    self->_commValLbl = commValLbl;
    return;
}

// [0x3aeb38..0x3aeb44]
- (id)collValLbl {
    return self->_collValLbl;
}

// [0x3aeb44..0x3aeb70]
- (void)setCollValLbl:(id)collValLbl {
    self->_collValLbl = collValLbl;
    return;
}

// [0x3aeb70..0x3aeb7c]
- (id)shareValLbl {
    return self->_shareValLbl;
}

// [0x3aeb7c..0x3aeba8]
- (void)setShareValLbl:(id)shareValLbl {
    self->_shareValLbl = shareValLbl;
    return;
}

// [0x3aeba8..0x3aebb4]
- (id)downValLbl {
    return self->_downValLbl;
}

// [0x3aebb4..0x3aebe0]
- (void)setDownValLbl:(id)downValLbl {
    self->_downValLbl = downValLbl;
    return;
}

// [0x3aebe0..0x3aebec]
- (id)bottomConfigBtn {
    return self->_bottomConfigBtn;
}

// [0x3aebec..0x3aec18]
- (void)setBottomConfigBtn:(id)bottomConfigBtn {
    self->_bottomConfigBtn = bottomConfigBtn;
    return;
}

// [0x3aec18..0x3aecc4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
