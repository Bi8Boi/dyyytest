// ============================================================================
//  DITopDropMenuVC.mm
//  Subsystem : DI / Features
//  Hierarchy : DITopDropMenuVC : UIViewController
//  Layout    : Binary Class @ 0x888ce8 | Instance Size: 72 bytes
//  Members   : 9 ivars, 9 properties, 29 methods, 30 helper/hook funcs
//  Pref Keys : DYInsAutoPlayNext, DYInsTopDropMenuAnimStyle, DYInsTopDropMenuDimBackground, DYInsTopDropMenuEnabledMap, DYInsTopDropMenuGlassMode, DYInsTopDropMenuLayoutStyle, DYInsTopDropMenuOrder, DYInsTopDropMenuRowSpacing (+3 more)
//  Class Refs: AVAudioSession, CAEmitterCell, CAEmitterLayer, DAIVideoExtractor, DITopDropSliderPill, DKPromptContent, MPVolumeView, NSArray (+27 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x46e82c..0x46e868] // Keys: DYInsTopDropMenuAnimStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x46e82c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsTopDropMenuAnimStyle"];
    return ((r2 < 6) ? r2 : 0);
}

// [0x46e868..0x46ea58]
DYVal hook_or_fn_0x46e868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x150, local_0x198, local_0x60, local_0xf0;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] rowViews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x150 objects:&local_0x198 count:16];
    if (!r4) goto label_0x46ea38;

label_0x46e904: ;

label_0x46e908: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x46e918;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x46e918: ;
    r6 = [v8[0] setAlpha:0.0];
    if ((arg0[0x28] - 1) hi 4) goto label_0x46e9ec;
    return ((0x46e944 + (0x5c23eb[(arg0[0x28] - 1)] << 2)))(r6);
    r7 = DY_SDK_CALL(CGAffineTransformMakeScale, r6);
    goto label_0x46ea10;
    r8 = DY_SDK_CALL(CGAffineTransformMakeScale, r7);
    r9 = [arg0[0x20] alignRight];
    r10 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r9);
    r11 = DY_SDK_CALL(CGAffineTransformConcat, &local_0xf0, &local_0x60);
    goto label_0x46ea10;
    r12 = [arg0[0x20] alignRight];
    r13 = [v8[0] bounds];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, &local_0x60);
    r15 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r14, &local_0x60);
    goto label_0x46ea10;
    r16 = DY_SDK_CALL(CGAffineTransformMakeScale, r15, &local_0x60);
    goto label_0x46ea10;
    r17 = [arg0[0x20] alignRight];
    r18 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r17, &local_0x60);

label_0x46ea10: ;
    r19 = [v8[0] setTransform:&local_0xf0];
    if ((0 + 1) < r4) goto label_0x46e908;
    r20 = [(id)r3 countByEnumeratingWithState:&local_0x150 objects:&local_0x198 count:16];
    if (r20) goto label_0x46e904;
    if ((*stack_chk_guard) != v8) goto label_0x46ea54;
    return r3;

label_0x46ea54: ;

label_0x46e9ec: ;
label_0x46ea38: ;
    return (DYVal)DYVal();
}

// [0x46ea58..0x46ea94] // GlobalBlock struct @ 0x74e330
DYVal __global_block_invoke_0x46ea58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!g_data_0x8907e8) goto label_0x46ea8c;
    r1 = [(id)g_data_0x8907e8 setHidden:1];
    r2 = [(id)g_data_0x8907e8 setRootViewController:0];
    g_data_0x8907e8 = 0;
    return g_data_0x8907e8;

label_0x46ea8c: ;
    return v0;
}

// [0x46ea94..0x46ec98]
DYVal hook_or_fn_0x46ea94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v10, v9;
    double d0 = 0.0;
    r1 = [arg0[0x20] isEqualToString:@"open_my_profile"];
    if (!r1) goto label_0x46eac8;
    g_data_0x890268 = 0;
    return [arg0[0x28] openMyOwnProfile];

label_0x46eac8: ;
    r2 = [arg0[0x20] isEqualToString:@"search"];
    if (!r2) goto label_0x46eaec;
    g_data_0x890268 = 0;
    return hook_or_fn_0x3e55fc(r2, @"search");

label_0x46eaec: ;
    r3 = [arg0[0x20] isEqualToString:@"like_video"];
    if (!r3) goto label_0x46eb48;
    r4 = hook_or_fn_0x4ad214(@"like", @"like_video");

label_0x46eb30: ;
    return hook_or_fn_0x46ec98(((arg0[0x40] != 0) ? v10 : v9), arg0[0x30]);

label_0x46eb48: ;
    r5 = [arg0[0x20] isEqualToString:@"open_comment"];
    if (!r5) goto label_0x46eb70;

label_0x46eb64: ;
    return hook_or_fn_0x4ad214();

label_0x46eb70: ;
    r6 = [arg0[0x20] isEqualToString:@"collect_video"];
    if (!r6) goto label_0x46ebd0;
    r7 = DY_SDK_CALL(CACurrentMediaTime, r6, @"collect_video");
    g_data_0x8907f0 = (d0 + 1.8);
    r8 = hook_or_fn_0x4ad214(@"fav", @"collect_video");
    goto label_0x46eb30;

label_0x46ebd0: ;
    r9 = [arg0[0x20] isEqualToString:@"share_video"];
    if (!r9) goto label_0x46ebf0;
    goto label_0x46eb64;

label_0x46ebf0: ;
    r10 = [arg0[0x20] isEqualToString:@"inspect_data"];
    if (!r10) goto label_0x46ec14;
    return hook_or_fn_0x3b3b34(r10, @"inspect_data");

label_0x46ec14: ;
    r11 = [arg0[0x20] isEqualToString:@"clean_cache"];
    if (!r11) goto label_0x46ec38;
    return hook_or_fn_0x399e54(1, @"clean_cache");

label_0x46ec38: ;
    r12 = [arg0[0x20] isEqualToString:@"open_toolbox"];
    if (!r12) goto label_0x46ec58;
    return hook_or_fn_0x48e48c(r12, @"open_toolbox");

label_0x46ec58: ;
    r13 = [arg0[0x20] isEqualToString:@"open_settings"];
    if (!r13) goto label_0x46ec84;
    r14 = DY_SDK_CALL(dispatch_time, 0, 0x5f5e100, @"open_settings");
    return DY_SDK_CALL(dispatch_after, r14, dispatch_main_q, __global_block_0x46edc0);

label_0x46ec84: ;
    return hook_or_fn_0x3cc508(arg0[0x20], arg0[0x38]);
}

// [0x46ec98..0x46edc0] // Refs: DAIVideoExtractor, DKPromptContent, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x46ec98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x46edac;
    r2 = [DKPromptContent new];
    r3 = [(id)r2 setTitle:arg0];
    r4 = [(id)r2 setTone:((arg2 == 0) ? 1 : (1 + 1))];
    r5 = [(id)r2 setMaterialOverride:0];
    r6 = [(id)arg1 length];
    if (!r6) goto label_0x46ed58;
    r7 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:arg3];
    r8 = [UIImage systemImageNamed:arg1 withConfiguration:r7];
    r9 = [(id)r8 imageWithRenderingMode:2];
    r10 = [(id)r2 setIcon:r9];

label_0x46ed58: ;
    if (!arg3) goto label_0x46ed68;
    goto label_0x46ed8c;
    r11 = [DAIVideoExtractor activeKeyWindow];
    r12 = [(id)r11 windowScene];

label_0x46ed8c: ;
    r13 = hook_or_fn_0x02e570(r2, r12, @"di_top_drop_feedback");
    return arg0;

label_0x46ed68: ;
label_0x46edac: ;
    return (DYVal)DYVal();
}

// [0x46edc0..0x46edd0] // GlobalBlock struct @ 0x74e2e0
DYVal __global_block_invoke_0x46edc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    g_data_0x890268 = 0;
    return hook_or_fn_0x48e474(v30, arg1, arg2, arg3);
}

// [0x46edd0..0x46edfc]
DYVal hook_or_fn_0x46edd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    return r1;
}

// [0x46edfc..0x46ee60]
DYVal hook_or_fn_0x46edfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890810 != -1) goto label_0x46ee48;

label_0x46ee1c: ;
    return 0x88fd48[((arg0 != 0) ? 0xab8 : 0xac0)];

label_0x46ee48: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x890810, __global_block_0x46ef74);
    goto label_0x46ee1c;
    return (DYVal)DYVal();
}

// [0x46ee60..0x46ee6c]
DYVal hook_or_fn_0x46ee60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] setBirthRate:arg2];
}

// [0x46ee6c..0x46ee74]
DYVal hook_or_fn_0x46ee6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperlayer];
}

// [0x46ee74..0x46ee98]
DYVal hook_or_fn_0x46ee74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x46ee98..0x46eebc]
DYVal hook_or_fn_0x46ee98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x46eebc..0x46eee0]
DYVal hook_or_fn_0x46eebc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x46eee0..0x46ef04]
DYVal hook_or_fn_0x46eee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x46ef04..0x46ef50]
DYVal hook_or_fn_0x46ef04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = DY_SDK_CALL(memcpy, &local_0x0, CATransform3DIdentity, 128, arg3);
    r3 = [arg0[0x20] layer];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x46ef50..0x46ef74]
DYVal hook_or_fn_0x46ef50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x46ef74..0x46f028] // GlobalBlock struct @ 0x74e490 | Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal __global_block_invoke_0x46ef74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [UIGraphicsImageRendererFormat defaultFormat];
    r2 = [(id)r1 setOpaque:0];
    r3 = [(id)r1 setScale:0];
    r4 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r5 = [(id)r4 imageWithActions:__global_block_0x46f140];
    g_data_0x890800 = r5;
    r6 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r7 = [(id)r6 imageWithActions:__global_block_0x46f028];
    g_data_0x890808 = r7;
    return r1;
}

// [0x46f028..0x46f140] // GlobalBlock struct @ 0x74e4f0 | Refs: NSArray, UIColor
DYVal __global_block_invoke_0x46f028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x20;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r1, arg1, arg2, arg3);
    r3 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r4 = [(id)r3 CGColor];
    r5 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r6 = [(id)r5 CGColor];
    r7 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r8 = [(id)r7 CGColor];
    r9 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r10 = DY_SDK_CALL(CGGradientCreateWithColors, r2, r9, &local_0x0, 3);
    r11 = DY_SDK_CALL(CGContextDrawRadialGradient, r1, r10, 0, 3);
    r12 = DY_SDK_CALL(CGGradientRelease, r10, r10, 0, 3);
    r13 = DY_SDK_CALL(CGColorSpaceRelease, r2, r10, 0, 3);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x46f13c;
    return r9;

label_0x46f13c: ;
    return (DYVal)DYVal();
}

// [0x46f140..0x46f2fc] // GlobalBlock struct @ 0x74e4d0 | Refs: NSArray, UIBezierPath, UIColor
DYVal __global_block_invoke_0x46f140(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x20;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r1, arg1, arg2, arg3);
    r3 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r4 = [(id)r3 CGColor];
    r5 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r6 = [(id)r5 CGColor];
    r7 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r8 = [(id)r7 CGColor];
    r9 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r10 = DY_SDK_CALL(CGGradientCreateWithColors, r2, r9, &local_0x0, 3);
    r11 = DY_SDK_CALL(CGContextDrawRadialGradient, r1, r10, 0, 3);
    r12 = DY_SDK_CALL(CGGradientRelease, r10, r10, 0, 3);
    r13 = DY_SDK_CALL(CGColorSpaceRelease, r2, r10, 0, 3);
    r14 = [UIBezierPath bezierPath];
    r15 = [(id)r14 moveToPoint:0];
    r16 = [(id)r14 addQuadCurveToPoint:0 controlPoint:3];
    r17 = [(id)r14 addQuadCurveToPoint:0 controlPoint:3];
    r18 = [(id)r14 addQuadCurveToPoint:0 controlPoint:3];
    r19 = [(id)r14 addQuadCurveToPoint:0 controlPoint:3];
    r20 = [(id)r14 closePath];
    r21 = [UIColor whiteColor];
    r22 = [(id)r21 setFill];
    r23 = [(id)r14 fill];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x46f2f8;
    return r9;

label_0x46f2f8: ;
    return (DYVal)DYVal();
}

// [0x46f2fc..0x46f358] // Keys: DYInsTopDropMenuShowAuthor | Refs: NSUserDefaults
DYVal hook_or_fn_0x46f2fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsTopDropMenuShowAuthor"];
    if (!r2) goto label_0x46f344;
    r3 = [(id)r1 boolForKey:@"DYInsTopDropMenuShowAuthor"];
    goto label_0x46f348;

label_0x46f344: ;
    return 1;

label_0x46f348: ;
    return (DYVal)DYVal();
}

// [0x46f358..0x46f4fc] // Keys: DYInsTopDropMenuOrder | Refs: NSArray, NSMutableArray, NSMutableSet, NSString
DYVal hook_or_fn_0x46f358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsTopDropMenuOrder"];
    r3 = [NSMutableArray array];
    r4 = [NSMutableSet set];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r5, @"DYInsTopDropMenuOrder", arg3);
    if (!(r6 & 1)) goto label_0x46f464;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x46f460;

label_0x46f3f4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x46f404;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x46f404: ;
    r9 = [NSString class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x46f448;
    r11 = hook_or_fn_0x46f674(v8[0], r9);
    if (!r11) goto label_0x46f448;
    r12 = [(id)r4 containsObject:v8[0]];
    if ((r12 & 1)) goto label_0x46f448;
    r13 = [(id)r3 addObject:v8[0]];
    r14 = [(id)r4 addObject:v8[0]];
    if ((0 + 1) < r7) goto label_0x46f3f8;
    r15 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x46f3f4;
    r16 = [@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r16) goto label_0x46f4dc;

label_0x46f488: ;
    if ((*v8) == (*v8)) goto label_0x46f498;
    r17 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */]);
    r18 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r19 = [(id)r4 containsObject:r18];
    if ((r19 & 1)) goto label_0x46f4c0;
    r20 = [(id)r3 addObject:r18];
    r21 = [(id)r4 addObject:r18];
    if ((0 + 1) < r16) goto label_0x46f48c;
    r22 = [@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r22) goto label_0x46f488;
    if ((*stack_chk_guard) != (*v8)) goto label_0x46f4f8;
    return r3;

label_0x46f4f8: ;

label_0x46f3f8: ;
label_0x46f448: ;
label_0x46f460: ;
label_0x46f464: ;
label_0x46f48c: ;
label_0x46f498: ;
label_0x46f4c0: ;
label_0x46f4dc: ;
    return (DYVal)DYVal();
}

// [0x46f4fc..0x46f674] // Keys: DYInsTopDropMenuEnabledMap | Refs: NSDictionary, NSMutableDictionary, NSNumber, NSSet
DYVal hook_or_fn_0x46f4fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 dictionaryForKey:@"DYInsTopDropMenuEnabledMap"];
    r3 = [NSMutableDictionary dictionary];
    r4 = [NSSet setWithArray:@[@"search", @"media_download_main", @"custom_parse", @"save_audio", @"copy_desc", @"like_video", @"open_comment", @"collect_video", @"inspect_data"]];
    r5 = [@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x46f654;

label_0x46f58c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x46f5a0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */]);
    r7 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r8, @"id");
    if (!(r9 & 1)) goto label_0x46f604;
    r10 = [(id)r2 objectForKeyedSubscript:r7];
    if (!r10) goto label_0x46f604;
    r11 = [(id)r10 boolValue];
    r12 = [NSNumber numberWithBool:r11];
    goto label_0x46f624;

label_0x46f604: ;
    r13 = [(id)r4 containsObject:r7];
    r14 = [NSNumber numberWithBool:r13];
    r15 = [(id)r3 setObject:r14 forKeyedSubscript:r7];
    if ((0 + 1) < r5) goto label_0x46f590;
    r16 = [@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r16) goto label_0x46f58c;
    if ((*stack_chk_guard) != v8) goto label_0x46f670;
    return r3;

label_0x46f670: ;

label_0x46f590: ;
label_0x46f5a0: ;
label_0x46f624: ;
label_0x46f654: ;
    return (DYVal)DYVal();
}

// [0x46f674..0x46f71c]
DYVal hook_or_fn_0x46f674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x46f6f4;

label_0x46f6b0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x46f6c0;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */]);
    r3 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r4 = [(id)r3 isEqualToString:arg0];
    if ((r4 & 1)) goto label_0x46f6fc;
    if ((0 + 1) < r1) goto label_0x46f6b4;
    r5 = [@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x46f6b0;

label_0x46f6f4: ;
    goto label_0x46f700;
    if ((*stack_chk_guard) != v8) goto label_0x46f718;
    return 0;

label_0x46f718: ;

label_0x46f6b4: ;
label_0x46f6c0: ;
label_0x46f6fc: ;
label_0x46f700: ;
    return (DYVal)DYVal();
}

// [0x46f71c..0x46f7ac]
DYVal hook_or_fn_0x46f71c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) systemVolumeSlider];
    if (!r1) goto label_0x46f7a4;
    r2 = [(id)*(arg0 + 0x20) systemVolumeSlider];
    r3 = [(id)r2 setValue:arg2];
    r4 = [(id)*(arg0 + 0x20) systemVolumeSlider];
    r5 = [(id)r4 sendActionsForControlEvents:64];
    return *(arg0 + 0x20);

label_0x46f7a4: ;
    return v0;
}

// [0x46f7ac..0x46f7e8] // GlobalBlock struct @ 0x74e2c0 | Refs: UIScreen
DYVal __global_block_invoke_0x46f7ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = UIScreen.mainScreen;
    r2 = [(id)r1 setBrightness:arg2];
    return r1;
}

// [0x46f7e8..0x46f80c]
DYVal hook_or_fn_0x46f7e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x492394(arg0[0x20], arg0[0x30], 1, arg3);
}

// [0x46f80c..0x46f924] // Refs: UIColor
DYVal hook_or_fn_0x46f80c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0;
    r1 = hook_or_fn_0x492394(arg0[0x20], arg0[0x40], 1, arg3);
    r2 = hook_or_fn_0x492394(arg0[0x28], arg0[0x40], 1, arg3);
    if (arg0[0x41] != 1) goto label_0x46f91c;
    r3 = [arg0[0x20] layer];
    r4 = [(id)r3 setBorderWidth:(arg0[0x38] * 0.5)];
    r5 = [UIColor colorWithWhite:1 alpha:arg3];
    r6 = [(id)r5 CGColor];
    r7 = [arg0[0x20] layer];
    r8 = [(id)r7 setBorderColor:r6];
    r9 = [arg0[0x28] layer];
    r10 = [(id)r9 setBorderWidth:1];
    r11 = [UIColor colorWithWhite:r6 alpha:arg3];
    r12 = [(id)r11 CGColor];
    r13 = [arg0[0x28] layer];
    r14 = [(id)r13 setBorderColor:r12];
    return r11;

label_0x46f91c: ;
    return v0;
}

// [0x46f924..0x46f9cc] // Refs: UIColor
DYVal hook_or_fn_0x46f924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = hook_or_fn_0x492394(arg0[0x20], arg0[0x30], 1, arg3);
    if (arg0[0x31] != 1) goto label_0x46f9c4;
    r2 = [arg0[0x20] layer];
    r3 = [(id)r2 setBorderWidth:0.9];
    r4 = [UIColor colorWithWhite:1 alpha:arg3];
    r5 = [(id)r4 CGColor];
    r6 = [arg0[0x20] layer];
    r7 = [(id)r6 setBorderColor:r5];
    return r4;

label_0x46f9c4: ;
    return v0;
}

// [0x46f9cc..0x46fa28]
DYVal hook_or_fn_0x46f9cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x46fa10;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x46fa10;
    r2 = [(id)arg0 valueForKey:arg1];
    goto label_0x46fa14;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg1, arg3);

label_0x46fa10: ;
    return 0;

label_0x46fa14: ;
    return (DYVal)DYVal();
}

// [0x46fa28..0x46fb2c] // Refs: UIColor
DYVal hook_or_fn_0x46fa28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = hook_or_fn_0x492394(arg0[0x20], arg0[0x40], 1, arg3);
    r2 = [arg0[0x20] layer];
    r3 = [(id)r2 setBorderWidth:(arg0[0x30] * 0.5)];
    r4 = [UIColor colorWithWhite:1 alpha:arg3];
    r5 = [(id)r4 CGColor];
    r6 = [arg0[0x20] layer];
    r7 = [(id)r6 setBorderColor:r5];
    r8 = hook_or_fn_0x492394(arg0[0x28], arg0[0x40], 1, arg3);
    r9 = [arg0[0x28] layer];
    r10 = [(id)r9 setBorderWidth:(arg0[0x38] * 0.5)];
    r11 = [UIColor colorWithWhite:1 alpha:arg3];
    r12 = [(id)r11 CGColor];
    r13 = [arg0[0x28] layer];
    r14 = [(id)r13 setBorderColor:r12];
    return r11;
}

#pragma mark - @implementation DITopDropMenuVC

@implementation DITopDropMenuVC

// [0x46aeb4..0x46b2a8] // Keys: DYInsTopDropMenuDimBackground
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x0, local_0x58;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [NSMutableArray array];
    r6 = [self setRowViews:r5];
    r7 = hook_or_fn_0x3cc308(r5, @selector(viewDidLoad), r5);
    r8 = [self setBoundAweme:r7];
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 integerForKey:@"DYInsTopDropMenuDimBackground"];
    r11 = [self view];
    r12 = [(id)r11 bounds];
    r13 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_dimView = r13;
    r14 = [self->_dimView setAutoresizingMask:18];
    if (r10 == 1) goto label_0x46b01c;
    if (r10 != 2) goto label_0x46b038;
    r15 = [UIColor colorWithWhite:18 alpha:v3];
    r16 = [self->_dimView setBackgroundColor:r15];
    r17 = [UIBlurEffect effectWithStyle:17];
    r18 = [[UIVisualEffectView alloc] initWithEffect:r17];
    r19 = [self->_dimView bounds];
    r20 = [(id)r18 setFrame:CGRectMake(0.0, 0.1, d2, d3)];
    r21 = [(id)r18 setAutoresizingMask:18];
    r22 = [(id)r18 setUserInteractionEnabled:0];
    r23 = [self->_dimView addSubview:r18];
    goto label_0x46b048;

label_0x46b01c: ;
    r24 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x46b044;

label_0x46b038: ;
    r25 = [(id)v0 clearColor];
    r26 = [self->_dimView setBackgroundColor:r25];
    r27 = [self->_dimView setAlpha:0.0];
    r28 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissAnimated)];
    r29 = [self->_dimView addGestureRecognizer:r28];
    r30 = [self view];
    r31 = [(id)r30 addSubview:self->_dimView];
    r32 = [[MPVolumeView alloc] initWithFrame:CGRectMake(-200, d1, 100, 30)];
    self->_hiddenVolumeView = r32;
    r33 = [self->_hiddenVolumeView setAlpha:0.01];
    r34 = [self view];
    r35 = [(id)r34 addSubview:self->_hiddenVolumeView];
    r36 = [self->_hiddenVolumeView subviews];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r37) goto label_0x46b164;

label_0x46b114: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x46b124;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);
    r39 = [UISlider class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r39);
    if ((r40 & 1)) goto label_0x46b154;
    if ((0 + 1) < r37) goto label_0x46b118;
    r41 = [(id)r36 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r41) goto label_0x46b114;
    goto label_0x46b164;

label_0x46b154: ;
    self->_systemVolumeSlider = /* weak */ (*v8)[0];
    r42 = [DAIVideoExtractor activeKeyWindow];
    if (!r42) goto label_0x46b1a8;
    r43 = [(id)r42 safeAreaInsets];
    r44 = [(id)r42 safeAreaInsets];
    goto label_0x46b1b0;

label_0x46b1a8: ;

label_0x46b1b0: ;
    r45 = [self view];
    r46 = [(id)r45 bounds];
    r47 = DY_SDK_CALL(CGRectGetWidth, r46);
    r48 = [self view];
    r49 = [(id)r48 bounds];
    r50 = DY_SDK_CALL(CGRectGetHeight, r49);
    r51 = [[UIScrollView alloc] initWithFrame:CGRectMake(0.0, d1, d2, ((d10 - d8) - d11))];
    self->_scrollView = r51;
    r52 = [self->_scrollView setShowsVerticalScrollIndicator:0];
    r53 = [UIColor clearColor];
    r54 = [self->_scrollView setBackgroundColor:r53];
    r55 = [self->_scrollView setClipsToBounds:0];
    r56 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleScrollBgTap:)];
    r57 = [(id)r56 setCancelsTouchesInView:0];
    r58 = [self->_scrollView addGestureRecognizer:r56];
    r59 = [self view];
    r60 = [(id)r59 addSubview:self->_scrollView];
    r61 = [self buildRowsWithSafeTop:self->_scrollView];
    r62 = [self animateEntrance];
    if ((*stack_chk_guard) != @selector(searchChanged)) goto label_0x46b2a4;
    return;

label_0x46b2a4: ;

label_0x46b044: ;
label_0x46b048: ;
label_0x46b118: ;
label_0x46b124: ;
label_0x46b164: ;
    return;
}

// [0x46b2a8..0x46b354]
- (void)handleScrollBgTap:(id)handleScrollBgTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self scrollView];
    r2 = [handleScrollBgTap locationInView:r1];
    r3 = [self rowViews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x46b32c;

label_0x46b2f8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x46b308;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] frame];
    r7 = DY_SDK_CALL(CGRectContainsPoint, r6);
    if ((r7 & 1)) goto label_0x46b338;
    if ((0 + 1) < r4) goto label_0x46b2fc;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x46b2f8;
    r9 = [self dismissAnimated];
    goto label_0x46b33c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x46b350;
    return;

label_0x46b350: ;

label_0x46b2fc: ;
label_0x46b308: ;
label_0x46b32c: ;
label_0x46b338: ;
label_0x46b33c: ;
    return;
}

// [0x46b354..0x46c2dc]
- (id)makeMyProfilePillAtY:(double)makeMyProfilePillAtY clearGlass:(BOOL)clearGlass splitStyle:(BOOL)splitStyle {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x1d8, local_0x1e0, local_0x260, local_0x2e0, local_0x50, local_0x88, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v8, v9, w1, w8;
    double d0 = 0.0, d1 = 0.0, d9 = 0.0;
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30, makeMyProfilePillAtY, clearGlass);
    r4 = [@[@"AWEUserService", @"AWEAccountManager"] countByEnumeratingWithState:&local_0x190 objects:(v29 - 0x100) count:16];
    if (!r4) goto label_0x46b5f0;

label_0x46b3cc: ;

label_0x46b3d0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x46b3e0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUserService", @"AWEAccountManager"]);

label_0x46b3e0: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x46b5d8;
    r6 = [@[@"sharedService", @"sharedInstance", @"sharedManager"] countByEnumeratingWithState:&local_0x150 objects:&local_0x2e0 count:16];
    if (!r6) goto label_0x46b5d8;

label_0x46b418: ;

label_0x46b41c: ;
    if ((*v8) == v9) goto label_0x46b434;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"sharedManager"]);

label_0x46b434: ;
    r8 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r8);
    if (!(r9 & 1)) goto label_0x46b570;
    r10 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r8, v2);
    if (!r10) goto label_0x46b570;
    r11 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0x110 objects:&local_0x260 count:16];
    if (!r11) goto label_0x46b4c0;

label_0x46b478: ;

label_0x46b47c: ;
    if ((*v8) == (*v8)) goto label_0x46b48c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x46b48c: ;
    r13 = hook_or_fn_0x46f9cc(r10, v8[0]);
    if (r13) goto label_0x46b600;
    if ((0 + 1) < r11) goto label_0x46b47c;
    r14 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0x110 objects:&local_0x260 count:16];
    if (r14) goto label_0x46b478;

label_0x46b4c0: ;
    r15 = hook_or_fn_0x46f9cc(r10, @"serviceImp");
    if (!r15) goto label_0x46b564;
    r16 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x1e0 count:16];
    if (!r16) goto label_0x46b564;

label_0x46b504: ;
    if ((*v8) == (*v8)) goto label_0x46b51c;
    r17 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x46b51c: ;
    r18 = hook_or_fn_0x46f9cc(r15, v8[0]);
    if (r18) goto label_0x46b5f8;
    if ((0 + 1) < r16) goto label_0x46b508;
    r19 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x1e0 count:16];
    if (r19) goto label_0x46b504;
    if ((0 + 1) < r6) goto label_0x46b41c;
    goto label_0x46b5c0;
    goto label_0x46b5a0;
    goto label_0x46b5a0;
    goto label_0x46b5a0;
    goto label_0x46b5a0;
    goto label_0x46b5a0;
    goto label_0x46b5a0;
    goto label_0x46b5a0;
    goto label_0x46b5a0;
    goto label_0x46b5a0;

label_0x46b5a0: ;
    if (w1 != 1) goto label_0x46c2d8;
    r20 = DY_SDK_CALL(objc_begin_catch);
    r21 = DY_SDK_CALL(objc_end_catch, r20);
    goto label_0x46b570;
    r22 = [@[@"sharedService", @"sharedInstance", @"sharedManager"] countByEnumeratingWithState:&local_0x150 objects:&local_0x2e0 count:16];
    if (r22) goto label_0x46b418;
    if ((0 + 1) < (*v8)) goto label_0x46b3d0;
    r23 = [@[@"AWEUserService", @"AWEAccountManager"] countByEnumeratingWithState:&local_0x190 objects:(v29 - 0x100) count:16];
    if (r23) goto label_0x46b3cc;

label_0x46b5f0: ;
    goto label_0x46b608;

label_0x46b608: ;
    r24 = hook_or_fn_0x46f9cc(@"nickname");
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25);
    if (!(r26 & 1)) goto label_0x46b65c;
    r27 = hook_or_fn_0x46f9cc(v0, @"nickname");
    goto label_0x46b664;
    r28 = [@"" length];
    if (r28) goto label_0x46b680;

label_0x46b680: ;
    r29 = hook_or_fn_0x46f9cc(v0, @"userID");
    r30 = DY_SDK_CALL(objc_opt_respondsToSelector, r29, @selector(description));
    if (!(r30 & 1)) goto label_0x46b6e0;
    r31 = hook_or_fn_0x46f9cc(v0, @"userID");
    r32 = [(id)r31 description];
    goto label_0x46b6e8;
    r33 = [NSMutableArray array];
    if (!v0) goto label_0x46b93c;
    r34 = [@[@"avatarMedium", @"avatarThumb", @"avatarLarger", @"avatar168x168", @"avatar300x300"] countByEnumeratingWithState:&local_0x150 objects:&local_0x260 count:16];
    if (!r34) goto label_0x46b93c;

label_0x46b734: ;

label_0x46b738: ;
    if ((*v8) == (*r34)) goto label_0x46b750;
    r35 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarMedium", @"avatarThumb", @"avatarLarger", @"avatar168x168", @"avatar300x300"]);

label_0x46b750: ;
    r36 = hook_or_fn_0x46f9cc(v8[v9]);
    if ((((r36 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x46b8f8;
    r37 = [NSString class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37);
    if (!(r38 & 1)) goto label_0x46b7cc;
    r39 = [(id)r36 length];
    if (r39 < 9) goto label_0x46b7c4;
    r40 = [(id)r33 containsObject:r36];
    if ((r40 & 1)) goto label_0x46b7c4;
    r41 = [(id)r33 addObject:r36];
    goto label_0x46b8f8;
    r42 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x1e0 objects:(v29 - 0x100) count:16];
    if (!r42) goto label_0x46b8f8;

label_0x46b7f4: ;

label_0x46b7f8: ;
    if ((*v8) == (*((r36 != 0) ? w8 : (0 + 1)))) goto label_0x46b810;
    r43 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x46b810: ;
    r44 = hook_or_fn_0x46f9cc(r36, v8[0]);
    r45 = [NSArray class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45);
    if (!(r46 & 1)) goto label_0x46b8d0;
    r47 = [(id)r44 countByEnumeratingWithState:&local_0x190 objects:&local_0x2e0 count:16];
    if (!r47) goto label_0x46b8cc;

label_0x46b864: ;

label_0x46b868: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x46b878;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r44);

label_0x46b878: ;
    r49 = [NSString class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r49);
    if (!(r50 & 1)) goto label_0x46b8b0;
    r51 = [v8[0] length];
    if (r51 < 9) goto label_0x46b8b0;
    r52 = [(id)r33 containsObject:v8[0]];
    if ((r52 & 1)) goto label_0x46b8b0;
    r53 = [(id)r33 addObject:v8[0]];
    if ((0 + 1) < r47) goto label_0x46b868;
    r54 = [(id)r44 countByEnumeratingWithState:&local_0x190 objects:&local_0x2e0 count:16];
    if (r54) goto label_0x46b864;
    if ((0 + 1) < r42) goto label_0x46b7f8;
    r55 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x1e0 objects:(v29 - 0x100) count:16];
    if (r55) goto label_0x46b7f4;
    if ((0 + 1) < r34) goto label_0x46b738;
    r56 = [@[@"avatarMedium", @"avatarThumb", @"avatarLarger", @"avatar168x168", @"avatar300x300"] countByEnumeratingWithState:&local_0x150 objects:&local_0x260 count:16];
    if (r56) goto label_0x46b734;
    r57 = [UIFont systemFontOfSize:&local_0x150 weight:&local_0x260];
    r58 = [NSDictionary dictionaryWithObjects:&local_0x1d8 forKeys:&local_0x1d0 count:1];
    r59 = [@"我" sizeWithAttributes:r58];
    r60 = [self alignRight];
    if (!@selector(iconOnlyMode)) goto label_0x46bea0;
    r61 = [[UIView alloc] initWithFrame:CGRectMake(((d9 + -14) - (d9 + 46)), 14, (d9 * 0.46), 38)];
    r62 = [UIColor clearColor];
    r63 = [(id)r61 setBackgroundColor:r62];
    r64 = [self alignRight];
    r65 = [self alignRight];
    r66 = [[UIVisualEffectView alloc] initWithEffect:0];
    r67 = [(id)r66 setFrame:CGRectMake(46, 0.0, 38, 38)];
    r68 = [UIColor blackColor];
    r69 = [(id)r68 CGColor];
    r70 = [(id)r66 layer];
    r71 = [(id)r70 setShadowColor:r69];
    r72 = [(id)r66 layer];
    r73 = [(id)r72 setShadowOpacity:r69];
    r74 = [(id)r66 layer];
    r75 = [(id)r74 setShadowRadius:r69];
    r76 = [(id)r66 layer];
    r77 = [(id)r76 setShadowOffset:r69];
    r78 = [(id)r61 addSubview:r66];
    r79 = [[UIVisualEffectView alloc] initWithEffect:0];
    r80 = [(id)r79 setFrame:CGRectMake(0.0, 2, 38, 34)];
    r81 = [UIColor blackColor];
    r82 = [(id)r81 CGColor];
    r83 = [(id)r79 layer];
    r84 = [(id)r83 setShadowColor:r82];
    r85 = [(id)r79 layer];
    r86 = [(id)r85 setShadowOpacity:r82];
    r87 = [(id)r79 layer];
    r88 = [(id)r87 setShadowRadius:r82];
    r89 = [(id)r79 layer];
    r90 = [(id)r89 setShadowOffset:r82];
    r91 = [(id)r61 addSubview:r79];
    r92 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x88, r79, &local_0x1d0);
    r93 = [(id)r79 contentView];
    r94 = hook_or_fn_0x46fb2c(r93, &local_0x88, r79, &local_0x1d0);
    r95 = [[UIView alloc] initWithFrame:CGRectMake(4, 4, 30, 30)];
    r96 = [(id)r95 layer];
    r97 = [(id)r96 setCornerRadius:15];
    r98 = [(id)r95 setUserInteractionEnabled:0];
    r99 = hook_or_fn_0x470174(r95, &local_0x88, 0, &local_0x1d0);
    r100 = [(id)r66 contentView];
    r101 = [(id)r100 addSubview:r95];
    r102 = [(id)r95 bounds];
    r103 = DY_SDK_CALL(CGRectInset, r102, &local_0x88, r95, &local_0x1d0);
    r104 = [[UIImageView alloc] initWithFrame:CGRectMake(15, 4, 30, 30)];
    r105 = [(id)r104 layer];
    r106 = [(id)r105 setCornerRadius:13];
    r107 = [(id)r104 setClipsToBounds:1];
    r108 = [(id)r104 setContentMode:2];
    r109 = [UIColor colorWithWhite:2 alpha:&local_0x1d0];
    r110 = [(id)r104 setBackgroundColor:r109];
    r111 = hook_or_fn_0x4703e4(r104, r33, @"", &local_0x1d0);
    r112 = [(id)r95 addSubview:r104];
    r113 = [[UILabel alloc] initWithFrame:CGRectMake(13, 0.0, 30, 34)];
    r114 = [(id)r113 setText:@"我"];
    r115 = [self alignRight];
    r116 = [(id)r113 setTextAlignment:((r115 != 0) ? 2 : 0)];
    r117 = [(id)r113 setFont:r57];
    r118 = [UIColor whiteColor];
    r119 = [(id)r113 setTextColor:r118];
    r120 = [(id)r113 setLineBreakMode:4];
    r121 = [UIColor blackColor];
    r122 = [(id)r121 CGColor];
    r123 = [(id)r113 layer];
    r124 = [(id)r123 setShadowColor:r122];
    r125 = [(id)r113 layer];
    r126 = [(id)r125 setShadowOpacity:r122];
    r127 = [(id)r113 layer];
    r128 = [(id)r127 setShadowRadius:r122];
    r129 = [(id)r113 layer];
    r130 = [(id)r129 setShadowOffset:r122];
    r131 = [(id)r79 contentView];
    r132 = [(id)r131 addSubview:r113];
    r133 = [UIButton buttonWithType:0];
    r134 = [(id)r61 bounds];
    r135 = [(id)r133 setFrame:CGRectMake(0.0, 1, 30, 34)];
    r136 = DY_SDK_CALL(objc_setAssociatedObject, r133, "dropActID", @"open_my_profile", 3);
    r137 = [(id)r133 addTarget:self action:@selector(handleRowTap:) forControlEvents:64];
    r138 = [(id)r61 addSubview:r133];
    goto label_0x46c2a0;

label_0x46bea0: ;
    r139 = [(id)v0 initWithFrame:CGRectMake((d0 - d9), ((d1 + 41) + 14), (d9 * 0.56), 38)];
    r140 = [r123[0xbb0] clearColor];
    r141 = [(id)r139 setBackgroundColor:r140];
    r142 = [[r79[0xc98] alloc] initWithEffect:0];
    r143 = [(id)r139 bounds];
    r144 = [(id)r142 setFrame:CGRectMake((d0 - d9), ((d1 + 41) + 14), (d9 * 0.56), 38)];
    r145 = [r123[0xbb0] blackColor];
    r146 = [(id)r145 CGColor];
    r147 = [(id)r142 layer];
    r148 = [(id)r147 setShadowColor:r146];
    r149 = [(id)r142 layer];
    r150 = [(id)r149 setShadowOpacity:r146];
    r151 = [(id)r142 layer];
    r152 = [(id)r151 setShadowRadius:r146];
    r153 = [(id)r142 layer];
    r154 = [(id)r153 setShadowOffset:r146];
    r155 = [(id)r139 addSubview:r142];
    r156 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x50, r142);
    r157 = [(id)r142 contentView];
    r158 = hook_or_fn_0x46fb2c(r157, &local_0x50, r142);
    r159 = [self alignRight];
    r160 = [[r95[0xba8] alloc] initWithFrame:CGRectMake(((d9 + -5) + -28), 5, 28, 28)];
    r161 = [(id)r160 layer];
    r162 = [(id)r161 setCornerRadius:14];
    r163 = [(id)r160 setUserInteractionEnabled:0];
    r164 = hook_or_fn_0x470174(r160, &local_0x50, 0);
    r165 = [(id)r142 contentView];
    r166 = [(id)r165 addSubview:r160];
    r167 = [(id)r160 bounds];
    r168 = DY_SDK_CALL(CGRectInset, r167, &local_0x50, r160);
    r169 = [[UIImageView alloc] initWithFrame:CGRectMake(14, 5, 28, 28)];
    r170 = [(id)r169 layer];
    r171 = [(id)r170 setCornerRadius:12];
    r172 = [(id)r169 setClipsToBounds:1];
    r173 = [(id)r169 setContentMode:2];
    r174 = [r123[0xbb0] colorWithWhite:2 alpha:v3];
    r175 = [(id)r169 setBackgroundColor:r174];
    r176 = hook_or_fn_0x4703e4(r169, r33, @"");
    r177 = [(id)r160 addSubview:r169];
    r178 = [self alignRight];
    r179 = [[UILabel alloc] initWithFrame:CGRectMake(((d9 + -28) + -26), 0.0, 28, 38)];
    r180 = [(id)r179 setText:@"我"];
    r181 = [self alignRight];
    r182 = [(id)r179 setTextAlignment:((r181 != 0) ? 2 : 0)];
    r183 = [(id)r179 setFont:r57];
    r184 = [r123[0xbb0] whiteColor];
    r185 = [(id)r179 setTextColor:r184];
    r186 = [(id)r179 setLineBreakMode:4];
    r187 = [r123[0xbb0] blackColor];
    r188 = [(id)r187 CGColor];
    r189 = [(id)r179 layer];
    r190 = [(id)r189 setShadowColor:r188];
    r191 = [(id)r179 layer];
    r192 = [(id)r191 setShadowOpacity:r188];
    r193 = [(id)r179 layer];
    r194 = [(id)r193 setShadowRadius:r188];
    r195 = [(id)r179 layer];
    r196 = [(id)r195 setShadowOffset:r188];
    r197 = [(id)r142 contentView];
    r198 = [(id)r197 addSubview:r179];
    r199 = [UIButton buttonWithType:0];
    r200 = [(id)r139 bounds];
    r201 = [(id)r199 setFrame:CGRectMake(0.0, 1, 28, 38)];
    r202 = DY_SDK_CALL(objc_setAssociatedObject, r199, "dropActID", @"open_my_profile", 3);
    r203 = [(id)r199 addTarget:self action:@selector(handleRowTap:) forControlEvents:64];
    r204 = [(id)r139 addSubview:r199];
    if ((*stack_chk_guard) != 0x85e000) goto label_0x46c2d4;
    return r139;

label_0x46c2d4: ;

label_0x46c2d8: ;
    r205 = __Unwind_Resume();

label_0x46b508: ;
label_0x46b564: ;
label_0x46b570: ;
label_0x46b5c0: ;
label_0x46b5d8: ;
label_0x46b5f8: ;
label_0x46b600: ;
label_0x46b65c: ;
label_0x46b664: ;
label_0x46b6e0: ;
label_0x46b6e8: ;
label_0x46b7c4: ;
label_0x46b7cc: ;
label_0x46b8b0: ;
label_0x46b8cc: ;
label_0x46b8d0: ;
label_0x46b8f8: ;
label_0x46b93c: ;
label_0x46c2a0: ;
    return (id)DYVal();
}

// [0x46c2dc..0x46cd74]
- (id)makeCompactActionPillWithID:(id)iD title:(id)title symbolName:(id)symbolName active:(BOOL)active yPos:(double)yPos clearGlass:(BOOL)clearGlass splitStyle:(BOOL)splitStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153;
    DYVal local_0x30, local_0x68;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30;
    double d12 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30, iD, title);
    r4 = [UIFont systemFontOfSize:iD weight:title];
    r5 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:(v29 - 0xa0) count:1];
    r6 = [((title == 0) ? @"" : title) sizeWithAttributes:r5];
    r7 = [self alignRight];
    if (!clearGlass) goto label_0x46c68c;
    r8 = [[UIView alloc] initWithFrame:CGRectMake(((d8 + -14) - (d8 + 44)), 14, 66, active)];
    r9 = [UIColor clearColor];
    r10 = [(id)r8 setBackgroundColor:r9];
    r11 = [self alignRight];
    r12 = [self alignRight];
    r13 = [[UIVisualEffectView alloc] initWithEffect:0];
    r14 = [(id)r13 setFrame:CGRectMake(((d8 + 44) + -36), 0.0, 66, active)];
    r15 = [UIColor blackColor];
    r16 = [(id)r15 CGColor];
    r17 = [(id)r13 layer];
    r18 = [(id)r17 setShadowColor:r16];
    r19 = [(id)r13 layer];
    r20 = [(id)r19 setShadowOpacity:r16];
    r21 = [(id)r13 layer];
    r22 = [(id)r21 setShadowRadius:r16];
    r23 = [(id)r13 layer];
    r24 = [(id)r23 setShadowOffset:r16];
    r25 = [(id)r8 addSubview:r13];
    r26 = [[UIVisualEffectView alloc] initWithEffect:0];
    r27 = [(id)r26 setFrame:CGRectMake(0.0, 1, 66, 34)];
    r28 = [UIColor blackColor];
    r29 = [(id)r28 CGColor];
    r30 = [(id)r26 layer];
    r31 = [(id)r30 setShadowColor:r29];
    r32 = [(id)r26 layer];
    r33 = [(id)r32 setShadowOpacity:r29];
    r34 = [(id)r26 layer];
    r35 = [(id)r34 setShadowRadius:r29];
    r36 = [(id)r26 layer];
    r37 = [(id)r36 setShadowOffset:r29];
    r38 = [(id)r8 addSubview:r26];
    r39 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x68, r26, (v29 - 0xa0));
    r40 = [[UIImageView alloc] initWithFrame:CGRectMake(10, 10, 16, 16)];
    r41 = [(id)r40 setContentMode:1];
    r42 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:(v29 - 0xa0)];
    r43 = [UIImage systemImageNamed:((symbolName == 0) ? @"sparkles" : symbolName) withConfiguration:r42];
    r44 = [(id)r43 imageWithRenderingMode:2];
    r45 = [(id)r40 setImage:r44];
    if (!active) goto label_0x46c89c;
    r46 = [UIColor whiteColor];
    goto label_0x46c8b4;

label_0x46c68c: ;
    r47 = [(id)v0 initWithFrame:CGRectMake((d12 - d8), 14, 76, 34)];
    r48 = [UIColor clearColor];
    r49 = [(id)r47 setBackgroundColor:r48];
    r50 = [[UIVisualEffectView alloc] initWithEffect:0];
    r51 = [(id)r47 bounds];
    r52 = [(id)r50 setFrame:CGRectMake((d12 - d8), 14, 76, 34)];
    r53 = [UIColor blackColor];
    r54 = [(id)r53 CGColor];
    r55 = [(id)r50 layer];
    r56 = [(id)r55 setShadowColor:r54];
    r57 = [(id)r50 layer];
    r58 = [(id)r57 setShadowOpacity:r54];
    r59 = [(id)r50 layer];
    r60 = [(id)r59 setShadowRadius:r54];
    r61 = [(id)r50 layer];
    r62 = [(id)r61 setShadowOffset:r54];
    r63 = [(id)r47 addSubview:r50];
    r64 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30, r50);
    r65 = [(id)r44 alignRight];
    r66 = [[UIImageView alloc] initWithFrame:CGRectMake(((d8 + -11) + -15), 9, 15, 15)];
    r67 = [(id)r66 setContentMode:1];
    r68 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r69 = [UIImage systemImageNamed:((@selector(iconOnlyMode) == 0) ? @"sparkles" : @selector(iconOnlyMode)) withConfiguration:r68];
    r70 = [(id)r69 imageWithRenderingMode:2];
    r71 = [(id)r66 setImage:r70];
    if (!active) goto label_0x46caec;
    r72 = [UIColor whiteColor];
    goto label_0x46cb04;

label_0x46c89c: ;
    r73 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x46c8b4: ;
    r74 = [(id)r44 setTintColor:v0];
    r75 = [UIColor blackColor];
    r76 = [(id)r75 CGColor];
    r77 = [(id)r44 layer];
    r78 = [(id)r77 setShadowColor:r76];
    r79 = [(id)r44 layer];
    r80 = [(id)r79 setShadowOpacity:r76];
    r81 = [(id)r44 layer];
    r82 = [(id)r81 setShadowRadius:r76];
    r83 = [(id)r44 layer];
    r84 = [(id)r83 setShadowOffset:r76];
    r85 = [(id)r50 contentView];
    r86 = [(id)r85 addSubview:r44];
    r87 = [[UILabel alloc] initWithFrame:CGRectMake(13, 0.0, d2, 34)];
    r88 = [(id)r87 setText:title];
    r89 = [self alignRight];
    r90 = [(id)r87 setTextAlignment:((r89 != 0) ? 2 : 0)];
    r91 = [(id)r87 setFont:r4];
    r92 = [UIColor colorWithWhite:r4 alpha:v3];
    r93 = [(id)r87 setTextColor:r92];
    r94 = [(id)r87 setLineBreakMode:4];
    r95 = [UIColor blackColor];
    r96 = [(id)r95 CGColor];
    r97 = [(id)r87 layer];
    r98 = [(id)r97 setShadowColor:r96];
    r99 = [(id)r87 layer];
    r100 = [(id)r99 setShadowOpacity:r96];
    r101 = [(id)r87 layer];
    r102 = [(id)r101 setShadowRadius:r96];
    r103 = [(id)r87 layer];
    r104 = [(id)r103 setShadowOffset:r96];
    r105 = [(id)r66 contentView];
    r106 = [(id)r105 addSubview:r87];
    r107 = [UIButton buttonWithType:0];
    r108 = [(id)r47 bounds];
    r109 = [(id)r107 setFrame:CGRectMake(0.0, 1, d2, 34)];
    r110 = DY_SDK_CALL(objc_setAssociatedObject, r107, "dropActID", iD, 3);
    r111 = [(id)r107 addTarget:self action:@selector(handleRowTap:) forControlEvents:64];
    r112 = [(id)r47 addSubview:r107];
    goto label_0x46cd4c;

label_0x46caec: ;
    r113 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x46cb04: ;
    r114 = [(id)r66 setTintColor:v0];
    r115 = [self[0xbb0] blackColor];
    r116 = [(id)r115 CGColor];
    r117 = [(id)r66 layer];
    r118 = [(id)r117 setShadowColor:r116];
    r119 = [(id)r66 layer];
    r120 = [(id)r119 setShadowOpacity:r116];
    r121 = [(id)r66 layer];
    r122 = [(id)r121 setShadowRadius:r116];
    r123 = [(id)r66 layer];
    r124 = [(id)r123 setShadowOffset:r116];
    r125 = [(id)r50 contentView];
    r126 = [(id)r125 addSubview:r66];
    r127 = [(id)r44 alignRight];
    r128 = [[UILabel alloc] initWithFrame:CGRectMake(((d8 + -15) + -30), 0.0, d2, 34)];
    r129 = [(id)r128 setText:title];
    r130 = [(id)r44 alignRight];
    r131 = [(id)r128 setTextAlignment:((r130 != 0) ? 2 : 0)];
    r132 = [(id)r128 setFont:r4];
    r133 = [self[0xbb0] colorWithWhite:r4 alpha:v3];
    r134 = [(id)r128 setTextColor:r133];
    r135 = [(id)r128 setLineBreakMode:4];
    r136 = [self[0xbb0] blackColor];
    r137 = [(id)r136 CGColor];
    r138 = [(id)r128 layer];
    r139 = [(id)r138 setShadowColor:r137];
    r140 = [(id)r128 layer];
    r141 = [(id)r140 setShadowOpacity:r137];
    r142 = [(id)r128 layer];
    r143 = [(id)r142 setShadowRadius:r137];
    r144 = [(id)r128 layer];
    r145 = [(id)r144 setShadowOffset:r137];
    r146 = [(id)r50 contentView];
    r147 = [(id)r146 addSubview:r128];
    r148 = [UIButton buttonWithType:0];
    r149 = [(id)r47 bounds];
    r150 = [(id)r148 setFrame:CGRectMake(0.0, 1, d2, 34)];
    r151 = DY_SDK_CALL(objc_setAssociatedObject, r148, "dropActID", iD, 3);
    r152 = [(id)r148 addTarget:r44 action:@selector(handleRowTap:) forControlEvents:64];
    r153 = [(id)r47 addSubview:r148];
    if ((*stack_chk_guard) != 0x85e000) goto label_0x46cd70;
    return r47;

label_0x46cd70: ;

label_0x46cd4c: ;
    return (id)DYVal();
}

// [0x46cd74..0x46d18c]
- (id)makeSliderRowAtY:(double)makeSliderRowAtY title:(id)title symbol:(id)symbol clearGlass:(BOOL)clearGlass splitStyle:(BOOL)splitStyle initialValue:(double)initialValue onValueChanged:(id /* block */)onValueChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x8;
    DYVal v0, v30, v6, v7;
    double d10 = 0.0;
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30, makeSliderRowAtY, title);
    if (!clearGlass) goto label_0x46d104;
    r4 = [self alignRight];
    r5 = [[UIView alloc] initWithFrame:CGRectMake(((d10 + -14) + -192), 14, 192, clearGlass)];
    r6 = [UIColor clearColor];
    r7 = [(id)r5 setBackgroundColor:r6];
    r8 = [self alignRight];
    r9 = [self alignRight];
    r10 = [[UIVisualEffectView alloc] initWithEffect:0];
    r11 = [(id)r10 setFrame:CGRectMake(44, 0.0, 192, clearGlass)];
    r12 = [UIColor blackColor];
    r13 = [(id)r12 CGColor];
    r14 = [(id)r10 layer];
    r15 = [(id)r14 setShadowColor:r13];
    r16 = [(id)r10 layer];
    r17 = [(id)r16 setShadowOpacity:r13];
    r18 = [(id)r10 layer];
    r19 = [(id)r18 setShadowRadius:r13];
    r20 = [(id)r10 layer];
    r21 = [(id)r20 setShadowOffset:r13];
    r22 = [(id)r5 addSubview:r10];
    r23 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, r10, title);
    r24 = [[UIImageView alloc] initWithFrame:CGRectMake(10, 10, 16, 16)];
    r25 = [(id)r24 setContentMode:1];
    r26 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:title];
    r27 = [UIImage systemImageNamed:((title == 0) ? @"slider.horizontal.3" : title) withConfiguration:r26];
    r28 = [(id)r27 imageWithRenderingMode:2];
    r29 = [(id)r24 setImage:r28];
    r30 = [UIColor colorWithWhite:r28 alpha:r26];
    r31 = [(id)r24 setTintColor:r30];
    r32 = [UIColor blackColor];
    r33 = [(id)r32 CGColor];
    r34 = [(id)r24 layer];
    r35 = [(id)r34 setShadowColor:r33];
    r36 = [(id)r24 layer];
    r37 = [(id)r36 setShadowOpacity:r33];
    r38 = [(id)r24 layer];
    r39 = [(id)r38 setShadowRadius:r33];
    r40 = [(id)r24 layer];
    r41 = [(id)r40 setShadowOffset:r33];
    r42 = [(id)r10 contentView];
    r43 = [(id)r42 addSubview:r24];
    r44 = [self alignRight];
    r45 = [[DITopDropSliderPill alloc] initWithFrame:makeSliderRowAtY title:0 symbol:symbol clearGlass:r44 alignRight:splitStyle initialValue:initialValue];
    r46 = [(id)r45 setOnValueChanged:splitStyle];
    r47 = [(id)r5 addSubview:r45];
    goto label_0x46d170;

label_0x46d104: ;
    r48 = [(id)v0 alignRight];
    r49 = [self alignRight];
    r50 = [[DITopDropSliderPill alloc] initWithFrame:makeSliderRowAtY title:r33 symbol:r24 clearGlass:r49 alignRight:v6 initialValue:v7];
    r51 = [(id)r50 setOnValueChanged:r10];
    return r50;

label_0x46d170: ;
    return (id)DYVal();
}

// [0x46d18c..0x46d98c] // Keys: DYInsAutoPlayNext, DYInsTopDropMenuGlassMode, DYInsTopDropMenuLayoutStyle, DYInsTopDropMenuRowSpacing
- (void)buildRowsWithSafeTop:(double)safeTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x10e, local_0x10f, local_0x110, local_0x190, local_0x50, local_0x90, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v4, v7, v8, v9;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsTopDropMenuGlassMode"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 integerForKey:@"DYInsTopDropMenuLayoutStyle"];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 objectForKey:@"DYInsTopDropMenuRowSpacing"];
    if (!r6) goto label_0x46d258;
    r7 = [(id)r5 doubleForKey:@"DYInsTopDropMenuRowSpacing"];
    goto label_0x46d25c;

label_0x46d258: ;
    r8 = hook_or_fn_0x46f2fc(r5);
    if (!r8) goto label_0x46d2e8;
    r9 = [self makeMyProfilePillAtY:(0x4042000000000000 == 0) clearGlass:(v9 == 1) splitStyle:v4];
    r10 = [self scrollView];
    r11 = [(id)r10 addSubview:r9];
    r12 = [self rowViews];
    r13 = [(id)r12 addObject:r9];

label_0x46d2e8: ;
    r14 = hook_or_fn_0x4ad11c(&local_0x10f, &local_0x10e);
    r15 = NSUserDefaults.standardUserDefaults;
    r16 = [(id)r15 boolForKey:@"DYInsAutoPlayNext"];
    r17 = hook_or_fn_0x46f358(r15, &local_0x10e, @"DYInsAutoPlayNext");
    r18 = hook_or_fn_0x46f4fc(r17, &local_0x10e, @"DYInsAutoPlayNext");
    r19 = [(id)r17 countByEnumeratingWithState:&local_0xc0 objects:&local_0x190 count:16];
    if (!r19) goto label_0x46d5f4;

label_0x46d3cc: ;

label_0x46d3d0: ;
    if ((*v8) == (*v9)) goto label_0x46d3e0;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x46d3e0: ;
    r21 = [(id)r18 objectForKeyedSubscript:v8[0]];
    r22 = [(id)r21 boolValue];
    if (!r22) goto label_0x46d568;
    r23 = hook_or_fn_0x46f674(v8[0], v8[0]);
    if (!r23) goto label_0x46d564;
    r24 = [(id)r23 objectForKeyedSubscript:@"t"];
    r25 = [(id)r23 objectForKeyedSubscript:@"i"];
    r26 = [v8[0] isEqualToString:@"like_video"];
    if (!r26) goto label_0x46d490;
    goto label_0x46d4d4;

label_0x46d490: ;
    r27 = [v8[0] isEqualToString:@"collect_video"];
    if (!r27) goto label_0x46d574;

label_0x46d4d4: ;

label_0x46d4e4: ;
    r28 = [self makeCompactActionPillWithID:v8[0] title:((0 != 0) ? @"取消收藏" : @"收藏视频") symbolName:((0 != 0) ? v9 : v8) active:0 yPos:(v8 == 0) clearGlass:(v9 == 1) splitStyle:v8];
    r29 = [self scrollView];
    r30 = [(id)r29 addSubview:r28];
    r31 = [self rowViews];
    r32 = [(id)r31 addObject:r28];
    if ((0 + 1) < r19) goto label_0x46d3d0;
    goto label_0x46d5e0;

label_0x46d574: ;
    r33 = [(id)r28 isEqualToString:@"auto_play"];
    if (!r33) goto label_0x46d5ac;
    goto label_0x46d4e4;

label_0x46d5ac: ;
    r34 = [(id)r28 isEqualToString:@"clean_screen"];
    if (!r34) goto label_0x46d5d8;
    goto label_0x46d4e4;

label_0x46d5d8: ;
    goto label_0x46d4ec;

label_0x46d5e0: ;
    r35 = [(id)r17 countByEnumeratingWithState:&local_0xc0 objects:&local_0x190 count:16];
    if (r35) goto label_0x46d3cc;
    r36 = [self view];
    r37 = [(id)r36 bounds];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, &local_0xc0, &local_0x190);
    *&local_0xb8 = /* weak */ self;
    r39 = NSUserDefaults.standardUserDefaults;
    r40 = [(id)r39 boolForKey:@"DYInsTopDropMenuShowVolume"];
    if (!r40) goto label_0x46d720;
    r41 = [AVAudioSession sharedInstance];
    r42 = [(id)r41 outputVolume];
    r43 = [self makeSliderRowAtY:@"音量" title:@"speaker.wave.2.fill" symbol:(TKKSChatBackingState == 0) clearGlass:(v9 == 1) splitStyle:&local_0x90 initialValue:v7 onValueChanged:&hook_or_fn_0x46f71c];
    r44 = [self scrollView];
    r45 = [(id)r44 addSubview:r43];
    r46 = [self rowViews];
    r47 = [(id)r46 addObject:r43];
    r48 = NSUserDefaults.standardUserDefaults;
    r49 = [(id)r48 boolForKey:@"DYInsTopDropMenuShowBrightness"];
    if (!r49) goto label_0x46d7f4;
    r50 = UIScreen.mainScreen;
    r51 = [(id)r50 brightness];
    r52 = [self makeSliderRowAtY:@"亮度" title:@"sun.max.fill" symbol:(@selector(iconOnlyMode) == 0) clearGlass:(0x74e270 == 1) splitStyle:__global_block_0x46f7ac initialValue:v7 onValueChanged:@selector(iconOnlyMode)];
    r53 = [self scrollView];
    r54 = [(id)r53 addSubview:r52];
    r55 = [self rowViews];
    r56 = [(id)r55 addObject:r52];

label_0x46d7f4: ;
    r57 = [self scrollView];
    r58 = [(id)r57 bounds];
    r59 = DY_SDK_CALL(CGRectGetHeight, r58);
    if (d9 <= (d11 + -16)) goto label_0x46d880;
    r60 = [self anchorTapY];
    if ((d11 + -16) <= 20) goto label_0x46d854;
    r61 = [self anchorTapY];
    goto label_0x46d860;

label_0x46d854: ;

label_0x46d860: ;
    r62 = [self rowViews];
    r63 = [(id)r62 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (!r63) goto label_0x46d8e4;

label_0x46d8a8: ;
    if ((*v8) == (*v8)) goto label_0x46d8b8;
    r64 = DY_SDK_CALL(objc_enumerationMutation, r62);

label_0x46d8b8: ;
    r65 = [v8[0] frame];
    r66 = [v8[0] setFrame:CGRectMake(d0, (d12 + d1), d2, d3)];
    if ((0 + 1) < r63) goto label_0x46d8ac;
    r67 = [(id)r62 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (r67) goto label_0x46d8a8;
    r68 = [self scrollView];
    r69 = [(id)r68 setContentSize:&local_0x50];
    if ((*stack_chk_guard) != v8) goto label_0x46d934;
    return;

label_0x46d934: ;
    goto label_0x46d97c;
    goto label_0x46d978;
    goto label_0x46d978;
    goto label_0x46d978;
    goto label_0x46d978;
    goto label_0x46d978;
    goto label_0x46d97c;
    goto label_0x46d978;
    goto label_0x46d978;
    goto label_0x46d978;
    goto label_0x46d978;
    goto label_0x46d978;

label_0x46d978: ;
    goto label_0x46d988;
    r70 = __Unwind_Resume(&local_0xb8);

label_0x46d25c: ;
label_0x46d4ec: ;
label_0x46d564: ;
label_0x46d568: ;
label_0x46d5f4: ;
label_0x46d720: ;
label_0x46d880: ;
label_0x46d8ac: ;
label_0x46d8e4: ;
label_0x46d97c: ;
label_0x46d988: ;
    return;
}

// [0x46d98c..0x46e460]
- (void)animateEntrance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118;
    DYVal local_0x100, local_0x180, local_0x228, local_0x280, local_0x2d8, local_0x330, local_0x388, local_0x80, local_0xd8;
    DYVal stack_chk_guard, v29, v3, v30, v5, v6, v7, v8;
    double d13 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [UIView animateWithDuration:(v29 - 0xe0) animations:v3];
    r2 = hook_or_fn_0x46e82c(r1, v30, (v29 - 0xe0));
    r3 = [self rowViews];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x46e448;
    r5 = [self rowViews];
    r6 = [(id)r5 firstObject];
    r7 = [(id)r6 frame];
    r8 = [self rowViews];
    r9 = [(id)r8 lastObject];
    r10 = [(id)r9 frame];
    r11 = DY_SDK_CALL(CGRectGetMidX, r8, v30, (v29 - 0xe0));
    r12 = DY_SDK_CALL(CGRectGetMinY, r11, v30, (v29 - 0xe0));
    r13 = DY_SDK_CALL(CGRectGetMaxY, r12, v30, (v29 - 0xe0));
    r14 = DY_SDK_CALL(CGRectGetMaxY, r13, v30, (v29 - 0xe0));
    r15 = DY_SDK_CALL(CGRectGetMinY, r14, v30, (v29 - 0xe0));
    if (r2 != 3) goto label_0x46de68;
    r16 = DY_SDK_CALL(CGRectGetWidth, r15, v30, (v29 - 0xe0));
    r17 = [self scrollView];
    if (!r17) goto label_0x46de64;
    r18 = CAEmitterLayer.layer;
    r19 = [(id)r17 bounds];
    r20 = [(id)r18 setFrame:CGRectMake(((d13 - d14) * 0.65), 180, d2, d3)];
    r21 = [(id)r18 setEmitterPosition:(v29 - 0xe0)];
    r22 = [(id)r18 setEmitterSize:(v29 - 0xe0)];
    r23 = [(id)r18 setEmitterShape:(*kCAEmitterLayerRectangle)];
    r24 = [(id)r18 setEmitterMode:(*kCAEmitterLayerSurface)];
    r25 = [(id)r18 setRenderMode:(*kCAEmitterLayerAdditive)];
    r26 = [CAEmitterCell emitterCell];
    r27 = hook_or_fn_0x46edfc(1, v30, (*kCAEmitterLayerAdditive));
    r28 = [(id)r27 CGImage];
    r29 = [(id)r26 setContents:r28];
    r30 = [(id)r26 setBirthRate:r28];
    r31 = [(id)r26 setLifetime:r28];
    r32 = [(id)r26 setLifetimeRange:r28];
    r33 = [(id)r26 setVelocity:r28];
    r34 = [(id)r26 setVelocityRange:r28];
    r35 = [(id)r26 setEmissionRange:r28];
    r36 = [(id)r26 setScale:r28];
    r37 = [(id)r26 setScaleRange:r28];
    r38 = [(id)r26 setScaleSpeed:r28];
    r39 = [(id)r26 setAlphaSpeed:r28];
    r40 = [(id)r26 setSpin:r28];
    r41 = [UIColor colorWithWhite:r28 alpha:v3];
    r42 = [(id)r41 CGColor];
    r43 = [(id)r26 setColor:r42];
    r44 = [CAEmitterCell emitterCell];
    r45 = hook_or_fn_0x46edfc(0, v30, r42);
    r46 = [(id)r45 CGImage];
    r47 = [(id)r44 setContents:r46];
    r48 = [(id)r44 setBirthRate:r46];
    r49 = [(id)r44 setLifetime:r46];
    r50 = [(id)r44 setLifetimeRange:r46];
    r51 = [(id)r44 setVelocity:r46];
    r52 = [(id)r44 setVelocityRange:r46];
    r53 = [(id)r44 setEmissionRange:r46];
    r54 = [(id)r44 setScale:r46];
    r55 = [(id)r44 setScaleRange:r46];
    r56 = [(id)r44 setAlphaSpeed:r46];
    r57 = [UIColor colorWithWhite:r46 alpha:v3];
    r58 = [(id)r57 CGColor];
    r59 = [(id)r44 setColor:r58];
    r60 = [NSArray arrayWithObjects:(v29 - 0xb8) count:2];
    r61 = [(id)r18 setEmitterCells:r60];
    r62 = [(id)r17 layer];
    r63 = [(id)r62 addSublayer:r18];
    r64 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500, r18, 2);
    r65 = DY_SDK_CALL(dispatch_after, r64, dispatch_main_q, &local_0x180, 2);
    r66 = DY_SDK_CALL(dispatch_time, 0, 0x4190ab00, &local_0x180, 2);
    r67 = DY_SDK_CALL(dispatch_after, r66, dispatch_main_q, &local_0x100, 2);

label_0x46de68: ;

label_0x46df48: ;
    r68 = [self rowViews];
    r69 = [(id)r68 count];
    if (0 >= r69) goto label_0x46e448;
    r70 = [self rowViews];
    r71 = [(id)r70 objectAtIndexedSubscript:0];
    r72 = [(id)r71 setAlpha:0.0];
    if (r2 == 2) goto label_0x46e020;
    if (r2 != 1) goto label_0x46e084;
    r73 = [self alignRight];
    r74 = [(id)r71 bounds];
    r75 = DY_SDK_CALL(CGRectGetWidth, r74, 0);
    r76 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r75, 0);
    r77 = [(id)r71 setTransform:&local_0x180];
    r78 = [UIView animateWithDuration:2 delay:&local_0x388 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:&hook_or_fn_0x46ee74];
    goto label_0x46e438;

label_0x46e020: ;
    r79 = DY_SDK_CALL(CGAffineTransformMakeScale);
    r80 = [(id)r71 setTransform:&local_0x180];
    r81 = [UIView animateWithDuration:&local_0x180 delay:&local_0x330 options:0 animations:v5 completion:v6];
    goto label_0x46e438;

label_0x46e084: ;
    if (r2 != 3) goto label_0x46e124;
    r82 = [self alignRight];
    r83 = DY_SDK_CALL(CGAffineTransformMakeScale, r82);
    r84 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r83);
    r85 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x180, &local_0x100);
    r86 = [(id)r71 setTransform:&local_0x180];
    r87 = [UIView animateWithDuration:2 delay:&local_0x2d8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:&hook_or_fn_0x46eebc];
    goto label_0x46e438;

label_0x46e124: ;
    if (r2 == 5) goto label_0x46e218;
    if (r2 != 4) goto label_0x46e394;
    r88 = [(id)r71 frame];
    r89 = DY_SDK_CALL(CGRectGetMidY, r88);
    r90 = [self alignRight];
    r91 = DY_SDK_CALL(CGAffineTransformMakeScale, r90);
    r92 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r91);
    r93 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x180, &local_0x100);
    r94 = [(id)r71 setTransform:&local_0x180];
    r95 = [self rowViews];
    r96 = [(id)r95 count];
    r97 = [UIView animateWithDuration:2 delay:&local_0x280 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x46e438;

label_0x46e218: ;
    r98 = DY_SDK_CALL(memcpy, &local_0x100, CATransform3DIdentity, 88);
    r99 = [self alignRight];
    r100 = DY_SDK_CALL(CATransform3DTranslate, &local_0x100, CATransform3DIdentity, 88);
    r101 = DY_SDK_CALL(memcpy, &local_0x228, &local_0x180, 88);
    r102 = DY_SDK_CALL(memcpy, &local_0x100, &local_0x228, 88);
    r103 = [self alignRight];
    r104 = DY_SDK_CALL(CATransform3DRotate, &local_0x100, &local_0x228, 88);
    r105 = DY_SDK_CALL(memcpy, &local_0x228, &local_0x180, 88);
    r106 = DY_SDK_CALL(memcpy, &local_0x100, &local_0x228, 88);
    r107 = DY_SDK_CALL(CATransform3DScale, &local_0x100, &local_0x228, 88);
    r108 = DY_SDK_CALL(memcpy, &local_0x228, &local_0x180, 88);
    r109 = [(id)r71 layer];
    r110 = DY_SDK_CALL(memcpy, &local_0x180, &local_0x228, 88);
    r111 = [(id)r109 setTransform:&local_0x180];
    r112 = [UIView animateWithDuration:2 delay:&local_0xd8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:&hook_or_fn_0x46ef04];
    goto label_0x46e438;
    r113 = [self alignRight];
    r114 = DY_SDK_CALL(CGAffineTransformMakeScale, r113, &local_0x228, 2, &local_0xd8);
    r115 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r114, &local_0x228, 2, &local_0xd8);
    r116 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x180, &local_0x100, 2, &local_0xd8);
    r117 = [(id)r71 setTransform:&local_0x180];
    r118 = [UIView animateWithDuration:2 delay:&local_0x80 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x46e438: ;
    goto label_0x46df48;
    if ((*stack_chk_guard) != v8) goto label_0x46e45c;
    return;

label_0x46e45c: ;

label_0x46de64: ;
label_0x46e394: ;
label_0x46e448: ;
    return;
}

// [0x46e460..0x46e464]
- (void)openMyOwnProfile {
    hook_or_fn_0x46a400(self);
    return;
}

// [0x46e464..0x46e5e0]
- (void)handleRowTap:(id)handleRowTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal v29;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, handleRowTap, "dropActID", handleRowTap);
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self boundAweme];
    if (!r4) goto label_0x46e4c8;
    goto label_0x46e4d8;

label_0x46e4c8: ;
    r5 = hook_or_fn_0x3cc308();
    r6 = [self view];
    r7 = [(id)r6 window];
    r8 = [(id)r7 windowScene];
    if (!r8) goto label_0x46e520;
    goto label_0x46e544;
    r9 = [DAIVideoExtractor activeKeyWindow];
    r10 = [(id)r9 windowScene];
    r11 = hook_or_fn_0x4ad11c((v29 - 0x41), (v29 - 0x42));
    r12 = hook_or_fn_0x4412bc(r11, (v29 - 0x42));
    r13 = [self dismissAnimated];
    r14 = DY_SDK_CALL(dispatch_time, 0, 0x8583b00);
    r15 = DY_SDK_CALL(dispatch_after, r14, dispatch_main_q, &local_0x8);
    return;

label_0x46e4d8: ;
label_0x46e520: ;
label_0x46e544: ;
    return;
}

// [0x46e5e0..0x46e664]
- (void)dismissAnimated {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v4;
    r1 = [self isDismissing];
    if ((r1 & 1)) goto label_0x46e65c;
    r2 = [self setIsDismissing:1];
    r3 = hook_or_fn_0x4412bc(r2, 1);
    r4 = hook_or_fn_0x46e82c(r3, 1);
    r5 = [UIView animateWithDuration:&local_0x0 animations:__global_block_0x46ea58 completion:v4];

label_0x46e65c: ;
    return;
}

// [0x46e664..0x46e670]
- (BOOL)alignRight {
    return self->_alignRight;
}

// [0x46e670..0x46e67c]
- (void)setAlignRight:(BOOL)alignRight {
    self->_alignRight = alignRight;
    return;
}

// [0x46e67c..0x46e688]
- (double)anchorTapY {
    return self->_anchorTapY;
}

// [0x46e688..0x46e694]
- (void)setAnchorTapY:(double)anchorTapY {
    self->_anchorTapY = anchorTapY;
    return;
}

// [0x46e694..0x46e6a0]
- (id)boundAweme {
    return self->_boundAweme;
}

// [0x46e6a0..0x46e6cc]
- (void)setBoundAweme:(id)boundAweme {
    self->_boundAweme = boundAweme;
    return;
}

// [0x46e6cc..0x46e6d8]
- (id)dimView {
    return self->_dimView;
}

// [0x46e6d8..0x46e704]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x46e704..0x46e710]
- (id)scrollView {
    return self->_scrollView;
}

// [0x46e710..0x46e73c]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x46e73c..0x46e748]
- (id)rowViews {
    return self->_rowViews;
}

// [0x46e748..0x46e774]
- (void)setRowViews:(id)rowViews {
    self->_rowViews = rowViews;
    return;
}

// [0x46e774..0x46e780]
- (id)hiddenVolumeView {
    return self->_hiddenVolumeView;
}

// [0x46e780..0x46e7ac]
- (void)setHiddenVolumeView:(id)hiddenVolumeView {
    self->_hiddenVolumeView = hiddenVolumeView;
    return;
}

// [0x46e7ac..0x46e7c8]
- (id)systemVolumeSlider {
    return self->_systemVolumeSlider;
}

// [0x46e7c8..0x46e7d8]
- (void)setSystemVolumeSlider:(id)systemVolumeSlider {
    self->_systemVolumeSlider = systemVolumeSlider;
    return;
}

// [0x46e7d8..0x46e7e4]
- (BOOL)isDismissing {
    return self->_isDismissing;
}

// [0x46e7e4..0x46e7f0]
- (void)setIsDismissing:(BOOL)isDismissing {
    self->_isDismissing = isDismissing;
    return;
}

// [0x46e7f0..0x46e82c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
