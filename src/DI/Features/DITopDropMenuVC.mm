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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsTopDropMenuAnimStyle");
    return ((r2 < 6) ? DYVal(r2 ) : DYVal(0));
}

// [0x46e868..0x46ea58]
DYVal hook_or_fn_0x46e868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x150, local_0x198, local_0x60, local_0xf0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(rowViews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x198, 16);
    if (!r4) goto label_0x46ea38;

label_0x46e904: ;

label_0x46e908: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x46e918;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x46e918: ;
    r6 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    if ((arg0[0x28] - 1) > 4) goto label_0x46e9ec;
    return ((0x46e944 + (DYVal(0x5c23eb)[(arg0[0x28] - 1)] << 2)))(r6);
    r7 = DYCallSDK(CGAffineTransformMakeScale, r6);
    goto label_0x46ea10;
    r8 = DYCallSDK(CGAffineTransformMakeScale, r7);
    r9 = DYMsg(arg0[0x20], @selector(alignRight));
    r10 = DYCallSDK(CGAffineTransformMakeTranslation, r9);
    r11 = DYCallSDK(CGAffineTransformConcat, &local_0xf0, &local_0x60);
    goto label_0x46ea10;
    r12 = DYMsg(arg0[0x20], @selector(alignRight));
    r13 = DYMsg(v8[0], @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13, &local_0x60);
    r15 = DYCallSDK(CGAffineTransformMakeTranslation, r14, &local_0x60);
    goto label_0x46ea10;
    r16 = DYCallSDK(CGAffineTransformMakeScale, r15, &local_0x60);
    goto label_0x46ea10;
    r17 = DYMsg(arg0[0x20], @selector(alignRight));
    r18 = DYCallSDK(CGAffineTransformMakeTranslation, r17, &local_0x60);

label_0x46ea10: ;
    r19 = DYMsg(v8[0], @selector(setTransform:), &local_0xf0);
    if ((0 + 1) < r4) goto label_0x46e908;
    r20 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x198, 16);
    if (r20) goto label_0x46e904;
    if (stack_chk_guard != v8) goto label_0x46ea54;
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
    r1 = DYMsg(g_data_0x8907e8, @selector(setHidden:), 1);
    r2 = DYMsg(g_data_0x8907e8, @selector(setRootViewController:), 0);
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
    r1 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"open_my_profile");
    if (!r1) goto label_0x46eac8;
    g_data_0x890268 = 0;
    return DYMsg(arg0[0x28], @selector(openMyOwnProfile));

label_0x46eac8: ;
    r2 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"search");
    if (!r2) goto label_0x46eaec;
    g_data_0x890268 = 0;
    return hook_or_fn_0x3e55fc(r2, @"search");

label_0x46eaec: ;
    r3 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"like_video");
    if (!r3) goto label_0x46eb48;
    r4 = hook_or_fn_0x4ad214(@"like", @"like_video");

label_0x46eb30: ;
    return hook_or_fn_0x46ec98(((arg0[0x40] != 0) ? DYVal(v10 ) : DYVal(v9)), arg0[0x30]);

label_0x46eb48: ;
    r5 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"open_comment");
    if (!r5) goto label_0x46eb70;

label_0x46eb64: ;
    return hook_or_fn_0x4ad214();

label_0x46eb70: ;
    r6 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"collect_video");
    if (!r6) goto label_0x46ebd0;
    r7 = DYCallSDK(CACurrentMediaTime, r6, @"collect_video");
    g_data_0x8907f0 = (d0 + 1.8);
    r8 = hook_or_fn_0x4ad214(@"fav", @"collect_video");
    goto label_0x46eb30;

label_0x46ebd0: ;
    r9 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"share_video");
    if (!r9) goto label_0x46ebf0;
    goto label_0x46eb64;

label_0x46ebf0: ;
    r10 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"inspect_data");
    if (!r10) goto label_0x46ec14;
    return hook_or_fn_0x3b3b34(r10, @"inspect_data");

label_0x46ec14: ;
    r11 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"clean_cache");
    if (!r11) goto label_0x46ec38;
    return hook_or_fn_0x399e54(1, @"clean_cache");

label_0x46ec38: ;
    r12 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"open_toolbox");
    if (!r12) goto label_0x46ec58;
    return hook_or_fn_0x48e48c(r12, @"open_toolbox");

label_0x46ec58: ;
    r13 = DYMsg(arg0[0x20], @selector(isEqualToString:), @"open_settings");
    if (!r13) goto label_0x46ec84;
    r14 = DYCallSDK(dispatch_time, 0, 0x5f5e100, @"open_settings");
    return DYCallSDK(dispatch_after, r14, dispatch_main_q, __global_block_0x46edc0);

label_0x46ec84: ;
    return hook_or_fn_0x3cc508(arg0[0x20], arg0[0x38]);
}

// [0x46ec98..0x46edc0] // Refs: DAIVideoExtractor, DKPromptContent, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x46ec98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x46edac;
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTitle:), arg0);
    r4 = DYMsg(r2, @selector(setTone:), ((arg2 == 0) ? 1 : (1 + 1)));
    r5 = DYMsg(r2, @selector(setMaterialOverride:), 0);
    r6 = DYMsg(arg1, @selector(length));
    if (!r6) goto label_0x46ed58;
    r7 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, arg3);
    r8 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg1, r7);
    r9 = DYMsg(r8, @selector(imageWithRenderingMode:), 2);
    r10 = DYMsg(r2, @selector(setIcon:), r9);

label_0x46ed58: ;
    if (!arg3) goto label_0x46ed68;
    goto label_0x46ed8c;
    r11 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r12 = DYMsg(r11, @selector(windowScene));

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
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    return r1;
}

// [0x46edfc..0x46ee60]
DYVal hook_or_fn_0x46edfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890810 != -1) goto label_0x46ee48;

label_0x46ee1c: ;
    return DYVal(0x88fd48)[((arg0 != 0) ? DYVal(0xab8 ) : DYVal(0xac0))];

label_0x46ee48: ;
    r1 = DYCallSDK(dispatch_once, 0x890810, __global_block_0x46ef74);
    goto label_0x46ee1c;
    return (DYVal)DYVal();
}

// [0x46ee60..0x46ee6c]
DYVal hook_or_fn_0x46ee60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setBirthRate:), arg2);
}

// [0x46ee6c..0x46ee74]
DYVal hook_or_fn_0x46ee6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperlayer));
}

// [0x46ee74..0x46ee98]
DYVal hook_or_fn_0x46ee74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x46ee98..0x46eebc]
DYVal hook_or_fn_0x46ee98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x46eebc..0x46eee0]
DYVal hook_or_fn_0x46eebc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x46eee0..0x46ef04]
DYVal hook_or_fn_0x46eee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x46ef04..0x46ef50]
DYVal hook_or_fn_0x46ef04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYCallSDK(memcpy, &local_0x0, CATransform3DIdentity, 128, arg3);
    r3 = DYMsg(arg0[0x20], @selector(layer));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x46ef50..0x46ef74]
DYVal hook_or_fn_0x46ef50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x46ef74..0x46f028] // GlobalBlock struct @ 0x74e490 | Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal __global_block_invoke_0x46ef74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(r1, @selector(setScale:), 0);
    r4 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r5 = DYMsg(r4, @selector(imageWithActions:), __global_block_0x46f140);
    g_data_0x890800 = r5;
    r6 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r7 = DYMsg(r6, @selector(imageWithActions:), __global_block_0x46f028);
    g_data_0x890808 = r7;
    return r1;
}

// [0x46f028..0x46f140] // GlobalBlock struct @ 0x74e4f0 | Refs: NSArray, UIColor
DYVal __global_block_invoke_0x46f028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x20;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 3);
    r10 = DYCallSDK(CGGradientCreateWithColors, r2, r9, &local_0x0, 3);
    r11 = DYCallSDK(CGContextDrawRadialGradient, r1, r10, 0, 3);
    r12 = DYCallSDK(CGGradientRelease, r10, r10, 0, 3);
    r13 = DYCallSDK(CGColorSpaceRelease, r2, r10, 0, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x46f13c;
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
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 3);
    r10 = DYCallSDK(CGGradientCreateWithColors, r2, r9, &local_0x0, 3);
    r11 = DYCallSDK(CGContextDrawRadialGradient, r1, r10, 0, 3);
    r12 = DYCallSDK(CGGradientRelease, r10, r10, 0, 3);
    r13 = DYCallSDK(CGColorSpaceRelease, r2, r10, 0, 3);
    r14 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r15 = DYMsg(r14, @selector(moveToPoint:), 0);
    r16 = DYMsg(r14, @selector(addQuadCurveToPoint:controlPoint:), 0, 3);
    r17 = DYMsg(r14, @selector(addQuadCurveToPoint:controlPoint:), 0, 3);
    r18 = DYMsg(r14, @selector(addQuadCurveToPoint:controlPoint:), 0, 3);
    r19 = DYMsg(r14, @selector(addQuadCurveToPoint:controlPoint:), 0, 3);
    r20 = DYMsg(r14, @selector(closePath));
    r21 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r22 = DYMsg(r21, @selector(setFill));
    r23 = DYMsg(r14, @selector(fill));
    if (stack_chk_guard != stack_chk_guard) goto label_0x46f2f8;
    return r9;

label_0x46f2f8: ;
    return (DYVal)DYVal();
}

// [0x46f2fc..0x46f358] // Keys: DYInsTopDropMenuShowAuthor | Refs: NSUserDefaults
DYVal hook_or_fn_0x46f2fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsTopDropMenuShowAuthor");
    if (!r2) goto label_0x46f344;
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsTopDropMenuShowAuthor");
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"DYInsTopDropMenuOrder");
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r2, r5, @"DYInsTopDropMenuOrder", arg3);
    if (!(r6 & 1)) goto label_0x46f464;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r7) goto label_0x46f460;

label_0x46f3f4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x46f404;
    r8 = DYCallSDK(objc_enumerationMutation, r2);

label_0x46f404: ;
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x46f448;
    r11 = hook_or_fn_0x46f674(v8[0], r9);
    if (!r11) goto label_0x46f448;
    r12 = DYMsg(r4, @selector(containsObject:), v8[0]);
    if ((r12 & 1)) goto label_0x46f448;
    r13 = DYMsg(r3, @selector(addObject:), v8[0]);
    r14 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r7) goto label_0x46f3f8;
    r15 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r15) goto label_0x46f3f4;
    r16 = DYMsg(@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r16) goto label_0x46f4dc;

label_0x46f488: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x46f498;
    r17 = DYCallSDK(objc_enumerationMutation, @[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */]);
    r18 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r19 = DYMsg(r4, @selector(containsObject:), r18);
    if ((r19 & 1)) goto label_0x46f4c0;
    r20 = DYMsg(r3, @selector(addObject:), r18);
    r21 = DYMsg(r4, @selector(addObject:), r18);
    if ((0 + 1) < r16) goto label_0x46f48c;
    r22 = DYMsg(@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r22) goto label_0x46f488;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x46f4f8;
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"DYInsTopDropMenuEnabledMap");
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r4 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"search", @"media_download_main", @"custom_parse", @"save_audio", @"copy_desc", @"like_video", @"open_comment", @"collect_video", @"inspect_data"]);
    r5 = DYMsg(@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x46f654;

label_0x46f58c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x46f5a0;
    r6 = DYCallSDK(objc_enumerationMutation, @[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */]);
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r2, r8, @"id");
    if (!(r9 & 1)) goto label_0x46f604;
    r10 = DYMsg(r2, @selector(objectForKeyedSubscript:), r7);
    if (!r10) goto label_0x46f604;
    r11 = DYMsg(r10, @selector(boolValue));
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r11);
    goto label_0x46f624;

label_0x46f604: ;
    r13 = DYMsg(r4, @selector(containsObject:), r7);
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r13);
    r15 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r14, r7);
    if ((0 + 1) < r5) goto label_0x46f590;
    r16 = DYMsg(@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r16) goto label_0x46f58c;
    if (stack_chk_guard != v8) goto label_0x46f670;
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
    r1 = DYMsg(@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x46f6f4;

label_0x46f6b0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x46f6c0;
    r2 = DYCallSDK(objc_enumerationMutation, @[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */]);
    r3 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r4 = DYMsg(r3, @selector(isEqualToString:), arg0);
    if ((r4 & 1)) goto label_0x46f6fc;
    if ((0 + 1) < r1) goto label_0x46f6b4;
    r5 = DYMsg(@[@{@"i": @"magnifyingglass", @"id": @"search", @"t": @"打开搜索页"}, @{@"i": @"tray.and.arrow.down", @"id": @"media_download_main", @"t": @"保存无水印"}, @{@"i": @"wand.and.stars", @"id": @"custom_parse", @"t": @"接口解析"}, @{@"i": @"waveform", @"id": @"save_audio", @"t": @"提取音频"}, @{@"i": @"text.quote", @"id": @"copy_desc", @"t": @"复制文案"}, @{@"i": @"heart", @"id": @"like_video", @"t": @"点赞视频"}, @{@"i": @"bubble.left", @"id": @"open_comment", @"t": @"打开评论区"}, @{@"i": @"bookmark", @"id": @"collect_video", @"t": @"收藏视频"}, @{@"i": @"square.and.arrow.up", @"id": @"share_video", @"t": @"分享转发"}, @{@"i": @"chart.bar.xaxis", @"id": @"inspect_data", @"t": @"作品数据"}, @{@"i": @"link", @"id": @"copy_link", @"t": @"复制链接"}, @{@"i": @"rectangle.dashed", @"id": @"clean_screen", @"t": @"纯净清屏"}, /* +4 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x46f6b0;

label_0x46f6f4: ;
    goto label_0x46f700;
    if (stack_chk_guard != v8) goto label_0x46f718;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(systemVolumeSlider));
    if (!r1) goto label_0x46f7a4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(systemVolumeSlider));
    r3 = DYMsg(r2, @selector(setValue:), arg2);
    r4 = DYMsg(*(arg0 + 0x20), @selector(systemVolumeSlider));
    r5 = DYMsg(r4, @selector(sendActionsForControlEvents:), 64);
    return *(arg0 + 0x20);

label_0x46f7a4: ;
    return v0;
}

// [0x46f7ac..0x46f7e8] // GlobalBlock struct @ 0x74e2c0 | Refs: UIScreen
DYVal __global_block_invoke_0x46f7ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r2 = DYMsg(r1, @selector(setBrightness:), arg2);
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
    r3 = DYMsg(arg0[0x20], @selector(layer));
    r4 = DYMsg(r3, @selector(setBorderWidth:), (arg0[0x38] * 0.5));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(arg0[0x20], @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderColor:), r6);
    r9 = DYMsg(arg0[0x28], @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderWidth:), 1);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r6, arg3);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(arg0[0x28], @selector(layer));
    r14 = DYMsg(r13, @selector(setBorderColor:), r12);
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
    r2 = DYMsg(arg0[0x20], @selector(layer));
    r3 = DYMsg(r2, @selector(setBorderWidth:), 0.9);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(arg0[0x20], @selector(layer));
    r7 = DYMsg(r6, @selector(setBorderColor:), r5);
    return r4;

label_0x46f9c4: ;
    return v0;
}

// [0x46f9cc..0x46fa28]
DYVal hook_or_fn_0x46f9cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x46fa10;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x46fa10;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x46fa14;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x46fa10: ;
    return 0;

label_0x46fa14: ;
    return (DYVal)DYVal();
}

// [0x46fa28..0x46fb2c] // Refs: UIColor
DYVal hook_or_fn_0x46fa28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = hook_or_fn_0x492394(arg0[0x20], arg0[0x40], 1, arg3);
    r2 = DYMsg(arg0[0x20], @selector(layer));
    r3 = DYMsg(r2, @selector(setBorderWidth:), (arg0[0x30] * 0.5));
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(arg0[0x20], @selector(layer));
    r7 = DYMsg(r6, @selector(setBorderColor:), r5);
    r8 = hook_or_fn_0x492394(arg0[0x28], arg0[0x40], 1, arg3);
    r9 = DYMsg(arg0[0x28], @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderWidth:), (arg0[0x38] * 0.5));
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(arg0[0x28], @selector(layer));
    r14 = DYMsg(r13, @selector(setBorderColor:), r12);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DITopDropMenuVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(self, @selector(setRowViews:), r5);
    r7 = hook_or_fn_0x3cc308(r5, @selector(viewDidLoad), r5);
    r8 = DYMsg(self, @selector(setBoundAweme:), r7);
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(integerForKey:), @"DYInsTopDropMenuDimBackground");
    r11 = DYMsg(self, @selector(view));
    r12 = DYMsg(r11, @selector(bounds));
    r13 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_dimView = r13;
    r14 = DYMsg(self->_dimView, @selector(setAutoresizingMask:), 18);
    if (r10 == 1) goto label_0x46b01c;
    if (r10 != 2) goto label_0x46b038;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r16 = DYMsg(self->_dimView, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 17);
    r18 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r17);
    r19 = DYMsg(self->_dimView, @selector(bounds));
    r20 = DYMsg(r18, @selector(setFrame:), CGRectMake(0.0, 0.1, d2, d3));
    r21 = DYMsg(r18, @selector(setAutoresizingMask:), 18);
    r22 = DYMsg(r18, @selector(setUserInteractionEnabled:), 0);
    r23 = DYMsg(self->_dimView, @selector(addSubview:), r18);
    goto label_0x46b048;

label_0x46b01c: ;
    r24 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x46b044;

label_0x46b038: ;
    r25 = DYMsg(v0, @selector(clearColor));
    r26 = DYMsg(self->_dimView, @selector(setBackgroundColor:), r25);
    r27 = DYMsg(self->_dimView, @selector(setAlpha:), 0.0);
    r28 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dismissAnimated));
    r29 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r28);
    r30 = DYMsg(self, @selector(view));
    r31 = DYMsg(r30, @selector(addSubview:), self->_dimView);
    r32 = DYMsg(DYMsg(objc_getClass("MPVolumeView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(-200, d1, 100, 30));
    self->_hiddenVolumeView = r32;
    r33 = DYMsg(self->_hiddenVolumeView, @selector(setAlpha:), 0.01);
    r34 = DYMsg(self, @selector(view));
    r35 = DYMsg(r34, @selector(addSubview:), self->_hiddenVolumeView);
    r36 = DYMsg(self->_hiddenVolumeView, @selector(subviews));
    r37 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r37) goto label_0x46b164;

label_0x46b114: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x46b124;
    r38 = DYCallSDK(objc_enumerationMutation, r36);
    r39 = DYMsg(objc_getClass("UISlider"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r39);
    if ((r40 & 1)) goto label_0x46b154;
    if ((0 + 1) < r37) goto label_0x46b118;
    r41 = DYMsg(r36, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r41) goto label_0x46b114;
    goto label_0x46b164;

label_0x46b154: ;
    self->_systemVolumeSlider = /* weak */ (*DYVal(v8))[0];
    r42 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r42) goto label_0x46b1a8;
    r43 = DYMsg(r42, @selector(safeAreaInsets));
    r44 = DYMsg(r42, @selector(safeAreaInsets));
    goto label_0x46b1b0;

label_0x46b1a8: ;

label_0x46b1b0: ;
    r45 = DYMsg(self, @selector(view));
    r46 = DYMsg(r45, @selector(bounds));
    r47 = DYCallSDK(CGRectGetWidth, r46);
    r48 = DYMsg(self, @selector(view));
    r49 = DYMsg(r48, @selector(bounds));
    r50 = DYCallSDK(CGRectGetHeight, r49);
    r51 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, ((d10 - d8) - d11)));
    self->_scrollView = r51;
    r52 = DYMsg(self->_scrollView, @selector(setShowsVerticalScrollIndicator:), 0);
    r53 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r54 = DYMsg(self->_scrollView, @selector(setBackgroundColor:), r53);
    r55 = DYMsg(self->_scrollView, @selector(setClipsToBounds:), 0);
    r56 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleScrollBgTap:));
    r57 = DYMsg(r56, @selector(setCancelsTouchesInView:), 0);
    r58 = DYMsg(self->_scrollView, @selector(addGestureRecognizer:), r56);
    r59 = DYMsg(self, @selector(view));
    r60 = DYMsg(r59, @selector(addSubview:), self->_scrollView);
    r61 = DYMsg(self, @selector(buildRowsWithSafeTop:), self->_scrollView);
    r62 = DYMsg(self, @selector(animateEntrance));
    if (stack_chk_guard != @selector(searchChanged)) goto label_0x46b2a4;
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
    r1 = DYMsg(self, @selector(scrollView));
    r2 = DYMsg(handleScrollBgTap, @selector(locationInView:), r1);
    r3 = DYMsg(self, @selector(rowViews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x46b32c;

label_0x46b2f8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x46b308;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r7 = DYCallSDK(CGRectContainsPoint, r6);
    if ((r7 & 1)) goto label_0x46b338;
    if ((0 + 1) < r4) goto label_0x46b2fc;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x46b2f8;
    r9 = DYMsg(self, @selector(dismissAnimated));
    goto label_0x46b33c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x46b350;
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
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, v30, makeMyProfilePillAtY, clearGlass);
    r4 = DYMsg(@[@"AWEUserService", @"AWEAccountManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0x100), 16);
    if (!r4) goto label_0x46b5f0;

label_0x46b3cc: ;

label_0x46b3d0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x46b3e0;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserService", @"AWEAccountManager"]);

label_0x46b3e0: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x46b5d8;
    r6 = DYMsg(@[@"sharedService", @"sharedInstance", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x2e0, 16);
    if (!r6) goto label_0x46b5d8;

label_0x46b418: ;

label_0x46b41c: ;
    if ((*DYVal(v8)) == v9) goto label_0x46b434;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"sharedManager"]);

label_0x46b434: ;
    r8 = DYCallSDK(NSSelectorFromString, v8[0]);
    r9 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[0]), r8);
    if (!(r9 & 1)) goto label_0x46b570;
    r10 = DYMsg(DYCallSDK(NSClassFromString, v8[0]), r8, v2);
    if (!r10) goto label_0x46b570;
    r11 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x260, 16);
    if (!r11) goto label_0x46b4c0;

label_0x46b478: ;

label_0x46b47c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x46b48c;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x46b48c: ;
    r13 = hook_or_fn_0x46f9cc(r10, v8[0]);
    if (r13) goto label_0x46b600;
    if ((0 + 1) < r11) goto label_0x46b47c;
    r14 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x260, 16);
    if (r14) goto label_0x46b478;

label_0x46b4c0: ;
    r15 = hook_or_fn_0x46f9cc(r10, @"serviceImp");
    if (!r15) goto label_0x46b564;
    r16 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1e0, 16);
    if (!r16) goto label_0x46b564;

label_0x46b504: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x46b51c;
    r17 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x46b51c: ;
    r18 = hook_or_fn_0x46f9cc(r15, v8[0]);
    if (r18) goto label_0x46b5f8;
    if ((0 + 1) < r16) goto label_0x46b508;
    r19 = DYMsg(@[@"currentLoginUser", @"currentUser", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1e0, 16);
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
    r20 = DYCallSDK(objc_begin_catch);
    r21 = DYCallSDK(objc_end_catch, r20);
    goto label_0x46b570;
    r22 = DYMsg(@[@"sharedService", @"sharedInstance", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x2e0, 16);
    if (r22) goto label_0x46b418;
    if ((0 + 1) < (*DYVal(v8))) goto label_0x46b3d0;
    r23 = DYMsg(@[@"AWEUserService", @"AWEAccountManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0x100), 16);
    if (r23) goto label_0x46b3cc;

label_0x46b5f0: ;
    goto label_0x46b608;

label_0x46b608: ;
    r24 = hook_or_fn_0x46f9cc(@"nickname");
    r25 = DYMsg(objc_getClass("NSString"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25);
    if (!(r26 & 1)) goto label_0x46b65c;
    r27 = hook_or_fn_0x46f9cc(v0, @"nickname");
    goto label_0x46b664;
    r28 = DYMsg(@"", @selector(length));
    if (r28) goto label_0x46b680;

label_0x46b680: ;
    r29 = hook_or_fn_0x46f9cc(v0, @"userID");
    r30 = DYCallSDK(objc_opt_respondsToSelector, r29, @selector(description));
    if (!(r30 & 1)) goto label_0x46b6e0;
    r31 = hook_or_fn_0x46f9cc(v0, @"userID");
    r32 = DYMsg(r31, @selector(description));
    goto label_0x46b6e8;
    r33 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!v0) goto label_0x46b93c;
    r34 = DYMsg(@[@"avatarMedium", @"avatarThumb", @"avatarLarger", @"avatar168x168", @"avatar300x300"], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x260, 16);
    if (!r34) goto label_0x46b93c;

label_0x46b734: ;

label_0x46b738: ;
    if ((*DYVal(v8)) == (*DYVal(r34))) goto label_0x46b750;
    r35 = DYCallSDK(objc_enumerationMutation, @[@"avatarMedium", @"avatarThumb", @"avatarLarger", @"avatar168x168", @"avatar300x300"]);

label_0x46b750: ;
    r36 = hook_or_fn_0x46f9cc(v8[v9]);
    if ((((r36 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x46b8f8;
    r37 = DYMsg(objc_getClass("NSString"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37);
    if (!(r38 & 1)) goto label_0x46b7cc;
    r39 = DYMsg(r36, @selector(length));
    if (r39 < 9) goto label_0x46b7c4;
    r40 = DYMsg(r33, @selector(containsObject:), r36);
    if ((r40 & 1)) goto label_0x46b7c4;
    r41 = DYMsg(r33, @selector(addObject:), r36);
    goto label_0x46b8f8;
    r42 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0x100), 16);
    if (!r42) goto label_0x46b8f8;

label_0x46b7f4: ;

label_0x46b7f8: ;
    if ((*DYVal(v8)) == (*((r36 != 0) ? w8 : (0 + 1)))) goto label_0x46b810;
    r43 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x46b810: ;
    r44 = hook_or_fn_0x46f9cc(r36, v8[0]);
    r45 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45);
    if (!(r46 & 1)) goto label_0x46b8d0;
    r47 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x2e0, 16);
    if (!r47) goto label_0x46b8cc;

label_0x46b864: ;

label_0x46b868: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x46b878;
    r48 = DYCallSDK(objc_enumerationMutation, r44);

label_0x46b878: ;
    r49 = DYMsg(objc_getClass("NSString"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r49);
    if (!(r50 & 1)) goto label_0x46b8b0;
    r51 = DYMsg(v8[0], @selector(length));
    if (r51 < 9) goto label_0x46b8b0;
    r52 = DYMsg(r33, @selector(containsObject:), v8[0]);
    if ((r52 & 1)) goto label_0x46b8b0;
    r53 = DYMsg(r33, @selector(addObject:), v8[0]);
    if ((0 + 1) < r47) goto label_0x46b868;
    r54 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x2e0, 16);
    if (r54) goto label_0x46b864;
    if ((0 + 1) < r42) goto label_0x46b7f8;
    r55 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0x100), 16);
    if (r55) goto label_0x46b7f4;
    if ((0 + 1) < r34) goto label_0x46b738;
    r56 = DYMsg(@[@"avatarMedium", @"avatarThumb", @"avatarLarger", @"avatar168x168", @"avatar300x300"], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x260, 16);
    if (r56) goto label_0x46b734;
    r57 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), &local_0x150, &local_0x260);
    r58 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1d8, &local_0x1d0, 1);
    r59 = DYMsg(@"我", @selector(sizeWithAttributes:), r58);
    r60 = DYMsg(self, @selector(alignRight));
    if (!@selector(iconOnlyMode)) goto label_0x46bea0;
    r61 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d9 + -14) - (d9 + 46)), 14, (d9 * 0.46), 38));
    r62 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r63 = DYMsg(r61, @selector(setBackgroundColor:), r62);
    r64 = DYMsg(self, @selector(alignRight));
    r65 = DYMsg(self, @selector(alignRight));
    r66 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r67 = DYMsg(r66, @selector(setFrame:), CGRectMake(46, 0.0, 38, 38));
    r68 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r69 = DYMsg(r68, @selector(CGColor));
    r70 = DYMsg(r66, @selector(layer));
    r71 = DYMsg(r70, @selector(setShadowColor:), r69);
    r72 = DYMsg(r66, @selector(layer));
    r73 = DYMsg(r72, @selector(setShadowOpacity:), r69);
    r74 = DYMsg(r66, @selector(layer));
    r75 = DYMsg(r74, @selector(setShadowRadius:), r69);
    r76 = DYMsg(r66, @selector(layer));
    r77 = DYMsg(r76, @selector(setShadowOffset:), r69);
    r78 = DYMsg(r61, @selector(addSubview:), r66);
    r79 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r80 = DYMsg(r79, @selector(setFrame:), CGRectMake(0.0, 2, 38, 34));
    r81 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r82 = DYMsg(r81, @selector(CGColor));
    r83 = DYMsg(r79, @selector(layer));
    r84 = DYMsg(r83, @selector(setShadowColor:), r82);
    r85 = DYMsg(r79, @selector(layer));
    r86 = DYMsg(r85, @selector(setShadowOpacity:), r82);
    r87 = DYMsg(r79, @selector(layer));
    r88 = DYMsg(r87, @selector(setShadowRadius:), r82);
    r89 = DYMsg(r79, @selector(layer));
    r90 = DYMsg(r89, @selector(setShadowOffset:), r82);
    r91 = DYMsg(r61, @selector(addSubview:), r79);
    r92 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x88, r79, &local_0x1d0);
    r93 = DYMsg(r79, @selector(contentView));
    r94 = hook_or_fn_0x46fb2c(r93, &local_0x88, r79, &local_0x1d0);
    r95 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(4, 4, 30, 30));
    r96 = DYMsg(r95, @selector(layer));
    r97 = DYMsg(r96, @selector(setCornerRadius:), 15);
    r98 = DYMsg(r95, @selector(setUserInteractionEnabled:), 0);
    r99 = hook_or_fn_0x470174(r95, &local_0x88, 0, &local_0x1d0);
    r100 = DYMsg(r66, @selector(contentView));
    r101 = DYMsg(r100, @selector(addSubview:), r95);
    r102 = DYMsg(r95, @selector(bounds));
    r103 = DYCallSDK(CGRectInset, r102, &local_0x88, r95, &local_0x1d0);
    r104 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(15, 4, 30, 30));
    r105 = DYMsg(r104, @selector(layer));
    r106 = DYMsg(r105, @selector(setCornerRadius:), 13);
    r107 = DYMsg(r104, @selector(setClipsToBounds:), 1);
    r108 = DYMsg(r104, @selector(setContentMode:), 2);
    r109 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, &local_0x1d0);
    r110 = DYMsg(r104, @selector(setBackgroundColor:), r109);
    r111 = hook_or_fn_0x4703e4(r104, r33, @"", &local_0x1d0);
    r112 = DYMsg(r95, @selector(addSubview:), r104);
    r113 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, 0.0, 30, 34));
    r114 = DYMsg(r113, @selector(setText:), @"我");
    r115 = DYMsg(self, @selector(alignRight));
    r116 = DYMsg(r113, @selector(setTextAlignment:), ((r115 != 0) ? DYVal(2 ) : DYVal(0)));
    r117 = DYMsg(r113, @selector(setFont:), r57);
    r118 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r119 = DYMsg(r113, @selector(setTextColor:), r118);
    r120 = DYMsg(r113, @selector(setLineBreakMode:), 4);
    r121 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r122 = DYMsg(r121, @selector(CGColor));
    r123 = DYMsg(r113, @selector(layer));
    r124 = DYMsg(r123, @selector(setShadowColor:), r122);
    r125 = DYMsg(r113, @selector(layer));
    r126 = DYMsg(r125, @selector(setShadowOpacity:), r122);
    r127 = DYMsg(r113, @selector(layer));
    r128 = DYMsg(r127, @selector(setShadowRadius:), r122);
    r129 = DYMsg(r113, @selector(layer));
    r130 = DYMsg(r129, @selector(setShadowOffset:), r122);
    r131 = DYMsg(r79, @selector(contentView));
    r132 = DYMsg(r131, @selector(addSubview:), r113);
    r133 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r134 = DYMsg(r61, @selector(bounds));
    r135 = DYMsg(r133, @selector(setFrame:), CGRectMake(0.0, 1, 30, 34));
    r136 = DYCallSDK(objc_setAssociatedObject, r133, "dropActID", @"open_my_profile", 3);
    r137 = DYMsg(r133, @selector(addTarget:action:forControlEvents:), self, @selector(handleRowTap:), 64);
    r138 = DYMsg(r61, @selector(addSubview:), r133);
    goto label_0x46c2a0;

label_0x46bea0: ;
    r139 = DYMsg(v0, @selector(initWithFrame:), CGRectMake((d0 - d9), ((d1 + 41) + 14), (d9 * 0.56), 38));
    r140 = DYMsg(r123[0xbb0], @selector(clearColor));
    r141 = DYMsg(r139, @selector(setBackgroundColor:), r140);
    r142 = DYMsg(DYMsg(r79[0xc98], @selector(alloc)), @selector(initWithEffect:), 0);
    r143 = DYMsg(r139, @selector(bounds));
    r144 = DYMsg(r142, @selector(setFrame:), CGRectMake((d0 - d9), ((d1 + 41) + 14), (d9 * 0.56), 38));
    r145 = DYMsg(r123[0xbb0], @selector(blackColor));
    r146 = DYMsg(r145, @selector(CGColor));
    r147 = DYMsg(r142, @selector(layer));
    r148 = DYMsg(r147, @selector(setShadowColor:), r146);
    r149 = DYMsg(r142, @selector(layer));
    r150 = DYMsg(r149, @selector(setShadowOpacity:), r146);
    r151 = DYMsg(r142, @selector(layer));
    r152 = DYMsg(r151, @selector(setShadowRadius:), r146);
    r153 = DYMsg(r142, @selector(layer));
    r154 = DYMsg(r153, @selector(setShadowOffset:), r146);
    r155 = DYMsg(r139, @selector(addSubview:), r142);
    r156 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x50, r142);
    r157 = DYMsg(r142, @selector(contentView));
    r158 = hook_or_fn_0x46fb2c(r157, &local_0x50, r142);
    r159 = DYMsg(self, @selector(alignRight));
    r160 = DYMsg(DYMsg(r95[0xba8], @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d9 + -5) + -28), 5, 28, 28));
    r161 = DYMsg(r160, @selector(layer));
    r162 = DYMsg(r161, @selector(setCornerRadius:), 14);
    r163 = DYMsg(r160, @selector(setUserInteractionEnabled:), 0);
    r164 = hook_or_fn_0x470174(r160, &local_0x50, 0);
    r165 = DYMsg(r142, @selector(contentView));
    r166 = DYMsg(r165, @selector(addSubview:), r160);
    r167 = DYMsg(r160, @selector(bounds));
    r168 = DYCallSDK(CGRectInset, r167, &local_0x50, r160);
    r169 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 5, 28, 28));
    r170 = DYMsg(r169, @selector(layer));
    r171 = DYMsg(r170, @selector(setCornerRadius:), 12);
    r172 = DYMsg(r169, @selector(setClipsToBounds:), 1);
    r173 = DYMsg(r169, @selector(setContentMode:), 2);
    r174 = DYMsg(r123[0xbb0], @selector(colorWithWhite:alpha:), 2, v3);
    r175 = DYMsg(r169, @selector(setBackgroundColor:), r174);
    r176 = hook_or_fn_0x4703e4(r169, r33, @"");
    r177 = DYMsg(r160, @selector(addSubview:), r169);
    r178 = DYMsg(self, @selector(alignRight));
    r179 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d9 + -28) + -26), 0.0, 28, 38));
    r180 = DYMsg(r179, @selector(setText:), @"我");
    r181 = DYMsg(self, @selector(alignRight));
    r182 = DYMsg(r179, @selector(setTextAlignment:), ((r181 != 0) ? DYVal(2 ) : DYVal(0)));
    r183 = DYMsg(r179, @selector(setFont:), r57);
    r184 = DYMsg(r123[0xbb0], @selector(whiteColor));
    r185 = DYMsg(r179, @selector(setTextColor:), r184);
    r186 = DYMsg(r179, @selector(setLineBreakMode:), 4);
    r187 = DYMsg(r123[0xbb0], @selector(blackColor));
    r188 = DYMsg(r187, @selector(CGColor));
    r189 = DYMsg(r179, @selector(layer));
    r190 = DYMsg(r189, @selector(setShadowColor:), r188);
    r191 = DYMsg(r179, @selector(layer));
    r192 = DYMsg(r191, @selector(setShadowOpacity:), r188);
    r193 = DYMsg(r179, @selector(layer));
    r194 = DYMsg(r193, @selector(setShadowRadius:), r188);
    r195 = DYMsg(r179, @selector(layer));
    r196 = DYMsg(r195, @selector(setShadowOffset:), r188);
    r197 = DYMsg(r142, @selector(contentView));
    r198 = DYMsg(r197, @selector(addSubview:), r179);
    r199 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r200 = DYMsg(r139, @selector(bounds));
    r201 = DYMsg(r199, @selector(setFrame:), CGRectMake(0.0, 1, 28, 38));
    r202 = DYCallSDK(objc_setAssociatedObject, r199, "dropActID", @"open_my_profile", 3);
    r203 = DYMsg(r199, @selector(addTarget:action:forControlEvents:), self, @selector(handleRowTap:), 64);
    r204 = DYMsg(r139, @selector(addSubview:), r199);
    if (stack_chk_guard != 0x85e000) goto label_0x46c2d4;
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
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, v30, iD, title);
    r4 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), iD, title);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), (v29 - 0xa0), 1);
    r6 = DYMsg(((title == 0) ? DYVal(@"" ) : DYVal(title)), @selector(sizeWithAttributes:), r5);
    r7 = DYMsg(self, @selector(alignRight));
    if (!clearGlass) goto label_0x46c68c;
    r8 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -14) - (d8 + 44)), 14, 66, active));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r8, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(self, @selector(alignRight));
    r12 = DYMsg(self, @selector(alignRight));
    r13 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(((d8 + 44) + -36), 0.0, 66, active));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(r13, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowColor:), r16);
    r19 = DYMsg(r13, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowOpacity:), r16);
    r21 = DYMsg(r13, @selector(layer));
    r22 = DYMsg(r21, @selector(setShadowRadius:), r16);
    r23 = DYMsg(r13, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowOffset:), r16);
    r25 = DYMsg(r8, @selector(addSubview:), r13);
    r26 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r27 = DYMsg(r26, @selector(setFrame:), CGRectMake(0.0, 1, 66, 34));
    r28 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(r26, @selector(layer));
    r31 = DYMsg(r30, @selector(setShadowColor:), r29);
    r32 = DYMsg(r26, @selector(layer));
    r33 = DYMsg(r32, @selector(setShadowOpacity:), r29);
    r34 = DYMsg(r26, @selector(layer));
    r35 = DYMsg(r34, @selector(setShadowRadius:), r29);
    r36 = DYMsg(r26, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowOffset:), r29);
    r38 = DYMsg(r8, @selector(addSubview:), r26);
    r39 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x68, r26, (v29 - 0xa0));
    r40 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(10, 10, 16, 16));
    r41 = DYMsg(r40, @selector(setContentMode:), 1);
    r42 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, (v29 - 0xa0));
    r43 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((symbolName == 0) ? DYVal(@"sparkles" ) : DYVal(symbolName)), r42);
    r44 = DYMsg(r43, @selector(imageWithRenderingMode:), 2);
    r45 = DYMsg(r40, @selector(setImage:), r44);
    if (!active) goto label_0x46c89c;
    r46 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x46c8b4;

label_0x46c68c: ;
    r47 = DYMsg(v0, @selector(initWithFrame:), CGRectMake((d12 - d8), 14, 76, 34));
    r48 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r49 = DYMsg(r47, @selector(setBackgroundColor:), r48);
    r50 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r51 = DYMsg(r47, @selector(bounds));
    r52 = DYMsg(r50, @selector(setFrame:), CGRectMake((d12 - d8), 14, 76, 34));
    r53 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r54 = DYMsg(r53, @selector(CGColor));
    r55 = DYMsg(r50, @selector(layer));
    r56 = DYMsg(r55, @selector(setShadowColor:), r54);
    r57 = DYMsg(r50, @selector(layer));
    r58 = DYMsg(r57, @selector(setShadowOpacity:), r54);
    r59 = DYMsg(r50, @selector(layer));
    r60 = DYMsg(r59, @selector(setShadowRadius:), r54);
    r61 = DYMsg(r50, @selector(layer));
    r62 = DYMsg(r61, @selector(setShadowOffset:), r54);
    r63 = DYMsg(r47, @selector(addSubview:), r50);
    r64 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30, r50);
    r65 = DYMsg(r44, @selector(alignRight));
    r66 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -11) + -15), 9, 15, 15));
    r67 = DYMsg(r66, @selector(setContentMode:), 1);
    r68 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r69 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((@selector(iconOnlyMode) == 0) ? @"sparkles" : @selector(iconOnlyMode)), r68);
    r70 = DYMsg(r69, @selector(imageWithRenderingMode:), 2);
    r71 = DYMsg(r66, @selector(setImage:), r70);
    if (!active) goto label_0x46caec;
    r72 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x46cb04;

label_0x46c89c: ;
    r73 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x46c8b4: ;
    r74 = DYMsg(r44, @selector(setTintColor:), v0);
    r75 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r76 = DYMsg(r75, @selector(CGColor));
    r77 = DYMsg(r44, @selector(layer));
    r78 = DYMsg(r77, @selector(setShadowColor:), r76);
    r79 = DYMsg(r44, @selector(layer));
    r80 = DYMsg(r79, @selector(setShadowOpacity:), r76);
    r81 = DYMsg(r44, @selector(layer));
    r82 = DYMsg(r81, @selector(setShadowRadius:), r76);
    r83 = DYMsg(r44, @selector(layer));
    r84 = DYMsg(r83, @selector(setShadowOffset:), r76);
    r85 = DYMsg(r50, @selector(contentView));
    r86 = DYMsg(r85, @selector(addSubview:), r44);
    r87 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, 0.0, d2, 34));
    r88 = DYMsg(r87, @selector(setText:), title);
    r89 = DYMsg(self, @selector(alignRight));
    r90 = DYMsg(r87, @selector(setTextAlignment:), ((r89 != 0) ? DYVal(2 ) : DYVal(0)));
    r91 = DYMsg(r87, @selector(setFont:), r4);
    r92 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, v3);
    r93 = DYMsg(r87, @selector(setTextColor:), r92);
    r94 = DYMsg(r87, @selector(setLineBreakMode:), 4);
    r95 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r96 = DYMsg(r95, @selector(CGColor));
    r97 = DYMsg(r87, @selector(layer));
    r98 = DYMsg(r97, @selector(setShadowColor:), r96);
    r99 = DYMsg(r87, @selector(layer));
    r100 = DYMsg(r99, @selector(setShadowOpacity:), r96);
    r101 = DYMsg(r87, @selector(layer));
    r102 = DYMsg(r101, @selector(setShadowRadius:), r96);
    r103 = DYMsg(r87, @selector(layer));
    r104 = DYMsg(r103, @selector(setShadowOffset:), r96);
    r105 = DYMsg(r66, @selector(contentView));
    r106 = DYMsg(r105, @selector(addSubview:), r87);
    r107 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r108 = DYMsg(r47, @selector(bounds));
    r109 = DYMsg(r107, @selector(setFrame:), CGRectMake(0.0, 1, d2, 34));
    r110 = DYCallSDK(objc_setAssociatedObject, r107, "dropActID", iD, 3);
    r111 = DYMsg(r107, @selector(addTarget:action:forControlEvents:), self, @selector(handleRowTap:), 64);
    r112 = DYMsg(r47, @selector(addSubview:), r107);
    goto label_0x46cd4c;

label_0x46caec: ;
    r113 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x46cb04: ;
    r114 = DYMsg(r66, @selector(setTintColor:), v0);
    r115 = DYMsg(self[0xbb0], @selector(blackColor));
    r116 = DYMsg(r115, @selector(CGColor));
    r117 = DYMsg(r66, @selector(layer));
    r118 = DYMsg(r117, @selector(setShadowColor:), r116);
    r119 = DYMsg(r66, @selector(layer));
    r120 = DYMsg(r119, @selector(setShadowOpacity:), r116);
    r121 = DYMsg(r66, @selector(layer));
    r122 = DYMsg(r121, @selector(setShadowRadius:), r116);
    r123 = DYMsg(r66, @selector(layer));
    r124 = DYMsg(r123, @selector(setShadowOffset:), r116);
    r125 = DYMsg(r50, @selector(contentView));
    r126 = DYMsg(r125, @selector(addSubview:), r66);
    r127 = DYMsg(r44, @selector(alignRight));
    r128 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -15) + -30), 0.0, d2, 34));
    r129 = DYMsg(r128, @selector(setText:), title);
    r130 = DYMsg(r44, @selector(alignRight));
    r131 = DYMsg(r128, @selector(setTextAlignment:), ((r130 != 0) ? DYVal(2 ) : DYVal(0)));
    r132 = DYMsg(r128, @selector(setFont:), r4);
    r133 = DYMsg(self[0xbb0], @selector(colorWithWhite:alpha:), r4, v3);
    r134 = DYMsg(r128, @selector(setTextColor:), r133);
    r135 = DYMsg(r128, @selector(setLineBreakMode:), 4);
    r136 = DYMsg(self[0xbb0], @selector(blackColor));
    r137 = DYMsg(r136, @selector(CGColor));
    r138 = DYMsg(r128, @selector(layer));
    r139 = DYMsg(r138, @selector(setShadowColor:), r137);
    r140 = DYMsg(r128, @selector(layer));
    r141 = DYMsg(r140, @selector(setShadowOpacity:), r137);
    r142 = DYMsg(r128, @selector(layer));
    r143 = DYMsg(r142, @selector(setShadowRadius:), r137);
    r144 = DYMsg(r128, @selector(layer));
    r145 = DYMsg(r144, @selector(setShadowOffset:), r137);
    r146 = DYMsg(r50, @selector(contentView));
    r147 = DYMsg(r146, @selector(addSubview:), r128);
    r148 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r149 = DYMsg(r47, @selector(bounds));
    r150 = DYMsg(r148, @selector(setFrame:), CGRectMake(0.0, 1, d2, 34));
    r151 = DYCallSDK(objc_setAssociatedObject, r148, "dropActID", iD, 3);
    r152 = DYMsg(r148, @selector(addTarget:action:forControlEvents:), r44, @selector(handleRowTap:), 64);
    r153 = DYMsg(r47, @selector(addSubview:), r148);
    if (stack_chk_guard != 0x85e000) goto label_0x46cd70;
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
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, v30, makeSliderRowAtY, title);
    if (!clearGlass) goto label_0x46d104;
    r4 = DYMsg(self, @selector(alignRight));
    r5 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d10 + -14) + -192), 14, 192, clearGlass));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(r5, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(self, @selector(alignRight));
    r9 = DYMsg(self, @selector(alignRight));
    r10 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(44, 0.0, 192, clearGlass));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(r10, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowColor:), r13);
    r16 = DYMsg(r10, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowOpacity:), r13);
    r18 = DYMsg(r10, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowRadius:), r13);
    r20 = DYMsg(r10, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowOffset:), r13);
    r22 = DYMsg(r5, @selector(addSubview:), r10);
    r23 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r10, title);
    r24 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(10, 10, 16, 16));
    r25 = DYMsg(r24, @selector(setContentMode:), 1);
    r26 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, title);
    r27 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((title == 0) ? DYVal(@"slider.horizontal.3" ) : DYVal(title)), r26);
    r28 = DYMsg(r27, @selector(imageWithRenderingMode:), 2);
    r29 = DYMsg(r24, @selector(setImage:), r28);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r28, r26);
    r31 = DYMsg(r24, @selector(setTintColor:), r30);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(r24, @selector(layer));
    r35 = DYMsg(r34, @selector(setShadowColor:), r33);
    r36 = DYMsg(r24, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowOpacity:), r33);
    r38 = DYMsg(r24, @selector(layer));
    r39 = DYMsg(r38, @selector(setShadowRadius:), r33);
    r40 = DYMsg(r24, @selector(layer));
    r41 = DYMsg(r40, @selector(setShadowOffset:), r33);
    r42 = DYMsg(r10, @selector(contentView));
    r43 = DYMsg(r42, @selector(addSubview:), r24);
    r44 = DYMsg(self, @selector(alignRight));
    r45 = DYMsg(DYMsg(objc_getClass("DITopDropSliderPill"), @selector(alloc)), @selector(initWithFrame:title:symbol:clearGlass:alignRight:initialValue:), makeSliderRowAtY, 0, symbol, r44, splitStyle, initialValue);
    r46 = DYMsg(r45, @selector(setOnValueChanged:), splitStyle);
    r47 = DYMsg(r5, @selector(addSubview:), r45);
    goto label_0x46d170;

label_0x46d104: ;
    r48 = DYMsg(v0, @selector(alignRight));
    r49 = DYMsg(self, @selector(alignRight));
    r50 = DYMsg(DYMsg(objc_getClass("DITopDropSliderPill"), @selector(alloc)), @selector(initWithFrame:title:symbol:clearGlass:alignRight:initialValue:), makeSliderRowAtY, r33, r24, r49, v6, v7);
    r51 = DYMsg(r50, @selector(setOnValueChanged:), r10);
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsTopDropMenuGlassMode");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(integerForKey:), @"DYInsTopDropMenuLayoutStyle");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(objectForKey:), @"DYInsTopDropMenuRowSpacing");
    if (!r6) goto label_0x46d258;
    r7 = DYMsg(r5, @selector(doubleForKey:), @"DYInsTopDropMenuRowSpacing");
    goto label_0x46d25c;

label_0x46d258: ;
    r8 = hook_or_fn_0x46f2fc(r5);
    if (!r8) goto label_0x46d2e8;
    r9 = DYMsg(self, @selector(makeMyProfilePillAtY:clearGlass:splitStyle:), (0x4042000000000000 == 0), (v9 == 1), v4);
    r10 = DYMsg(self, @selector(scrollView));
    r11 = DYMsg(r10, @selector(addSubview:), r9);
    r12 = DYMsg(self, @selector(rowViews));
    r13 = DYMsg(r12, @selector(addObject:), r9);

label_0x46d2e8: ;
    r14 = hook_or_fn_0x4ad11c(&local_0x10f, &local_0x10e);
    r15 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r16 = DYMsg(r15, @selector(boolForKey:), @"DYInsAutoPlayNext");
    r17 = hook_or_fn_0x46f358(r15, &local_0x10e, @"DYInsAutoPlayNext");
    r18 = hook_or_fn_0x46f4fc(r17, &local_0x10e, @"DYInsAutoPlayNext");
    r19 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x190, 16);
    if (!r19) goto label_0x46d5f4;

label_0x46d3cc: ;

label_0x46d3d0: ;
    if ((*DYVal(v8)) == (*DYVal(v9))) goto label_0x46d3e0;
    r20 = DYCallSDK(objc_enumerationMutation, r17);

label_0x46d3e0: ;
    r21 = DYMsg(r18, @selector(objectForKeyedSubscript:), v8[0]);
    r22 = DYMsg(r21, @selector(boolValue));
    if (!r22) goto label_0x46d568;
    r23 = hook_or_fn_0x46f674(v8[0], v8[0]);
    if (!r23) goto label_0x46d564;
    r24 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"t");
    r25 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"i");
    r26 = DYMsg(v8[0], @selector(isEqualToString:), @"like_video");
    if (!r26) goto label_0x46d490;
    goto label_0x46d4d4;

label_0x46d490: ;
    r27 = DYMsg(v8[0], @selector(isEqualToString:), @"collect_video");
    if (!r27) goto label_0x46d574;

label_0x46d4d4: ;

label_0x46d4e4: ;
    r28 = DYMsg(self, @selector(makeCompactActionPillWithID:title:symbolName:active:yPos:clearGlass:splitStyle:), v8[0], ((0 != 0) ? DYVal(@"取消收藏" ) : DYVal(@"收藏视频")), ((0 != 0) ? DYVal(v9 ) : DYVal(v8)), 0, (v8 == 0), (v9 == 1), v8);
    r29 = DYMsg(self, @selector(scrollView));
    r30 = DYMsg(r29, @selector(addSubview:), r28);
    r31 = DYMsg(self, @selector(rowViews));
    r32 = DYMsg(r31, @selector(addObject:), r28);
    if ((0 + 1) < r19) goto label_0x46d3d0;
    goto label_0x46d5e0;

label_0x46d574: ;
    r33 = DYMsg(r28, @selector(isEqualToString:), @"auto_play");
    if (!r33) goto label_0x46d5ac;
    goto label_0x46d4e4;

label_0x46d5ac: ;
    r34 = DYMsg(r28, @selector(isEqualToString:), @"clean_screen");
    if (!r34) goto label_0x46d5d8;
    goto label_0x46d4e4;

label_0x46d5d8: ;
    goto label_0x46d4ec;

label_0x46d5e0: ;
    r35 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x190, 16);
    if (r35) goto label_0x46d3cc;
    r36 = DYMsg(self, @selector(view));
    r37 = DYMsg(r36, @selector(bounds));
    r38 = DYCallSDK(CGRectGetWidth, r37, &local_0xc0, &local_0x190);
    *&local_0xb8 = /* weak */ self;
    r39 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r40 = DYMsg(r39, @selector(boolForKey:), @"DYInsTopDropMenuShowVolume");
    if (!r40) goto label_0x46d720;
    r41 = DYMsg(objc_getClass("AVAudioSession"), @selector(sharedInstance));
    r42 = DYMsg(r41, @selector(outputVolume));
    r43 = DYMsg(self, @selector(makeSliderRowAtY:title:symbol:clearGlass:splitStyle:initialValue:onValueChanged:), @"音量", @"speaker.wave.2.fill", (objc_getClass("TKKSChatBackingState") == 0), (v9 == 1), &local_0x90, v7, &hook_or_fn_0x46f71c);
    r44 = DYMsg(self, @selector(scrollView));
    r45 = DYMsg(r44, @selector(addSubview:), r43);
    r46 = DYMsg(self, @selector(rowViews));
    r47 = DYMsg(r46, @selector(addObject:), r43);
    r48 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r49 = DYMsg(r48, @selector(boolForKey:), @"DYInsTopDropMenuShowBrightness");
    if (!r49) goto label_0x46d7f4;
    r50 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r51 = DYMsg(r50, @selector(brightness));
    r52 = DYMsg(self, @selector(makeSliderRowAtY:title:symbol:clearGlass:splitStyle:initialValue:onValueChanged:), @"亮度", @"sun.max.fill", (@selector(iconOnlyMode) == 0), (0x74e270 == 1), __global_block_0x46f7ac, v7, @selector(iconOnlyMode));
    r53 = DYMsg(self, @selector(scrollView));
    r54 = DYMsg(r53, @selector(addSubview:), r52);
    r55 = DYMsg(self, @selector(rowViews));
    r56 = DYMsg(r55, @selector(addObject:), r52);

label_0x46d7f4: ;
    r57 = DYMsg(self, @selector(scrollView));
    r58 = DYMsg(r57, @selector(bounds));
    r59 = DYCallSDK(CGRectGetHeight, r58);
    if (d9 <= (d11 + -16)) goto label_0x46d880;
    r60 = DYMsg(self, @selector(anchorTapY));
    if ((d11 + -16) <= 20) goto label_0x46d854;
    r61 = DYMsg(self, @selector(anchorTapY));
    goto label_0x46d860;

label_0x46d854: ;

label_0x46d860: ;
    r62 = DYMsg(self, @selector(rowViews));
    r63 = DYMsg(r62, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r63) goto label_0x46d8e4;

label_0x46d8a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x46d8b8;
    r64 = DYCallSDK(objc_enumerationMutation, r62);

label_0x46d8b8: ;
    r65 = DYMsg(v8[0], @selector(frame));
    r66 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(d0, (d12 + d1), d2, d3));
    if ((0 + 1) < r63) goto label_0x46d8ac;
    r67 = DYMsg(r62, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r67) goto label_0x46d8a8;
    r68 = DYMsg(self, @selector(scrollView));
    r69 = DYMsg(r68, @selector(setContentSize:), &local_0x50);
    if (stack_chk_guard != v8) goto label_0x46d934;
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
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), (v29 - 0xe0), v3);
    r2 = hook_or_fn_0x46e82c(r1, v30, (v29 - 0xe0));
    r3 = DYMsg(self, @selector(rowViews));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x46e448;
    r5 = DYMsg(self, @selector(rowViews));
    r6 = DYMsg(r5, @selector(firstObject));
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYMsg(self, @selector(rowViews));
    r9 = DYMsg(r8, @selector(lastObject));
    r10 = DYMsg(r9, @selector(frame));
    r11 = DYCallSDK(CGRectGetMidX, r8, v30, (v29 - 0xe0));
    r12 = DYCallSDK(CGRectGetMinY, r11, v30, (v29 - 0xe0));
    r13 = DYCallSDK(CGRectGetMaxY, r12, v30, (v29 - 0xe0));
    r14 = DYCallSDK(CGRectGetMaxY, r13, v30, (v29 - 0xe0));
    r15 = DYCallSDK(CGRectGetMinY, r14, v30, (v29 - 0xe0));
    if (r2 != 3) goto label_0x46de68;
    r16 = DYCallSDK(CGRectGetWidth, r15, v30, (v29 - 0xe0));
    r17 = DYMsg(self, @selector(scrollView));
    if (!r17) goto label_0x46de64;
    r18 = DYMsg(objc_getClass("CAEmitterLayer"), @selector(layer));
    r19 = DYMsg(r17, @selector(bounds));
    r20 = DYMsg(r18, @selector(setFrame:), CGRectMake(((d13 - d14) * 0.65), 180, d2, d3));
    r21 = DYMsg(r18, @selector(setEmitterPosition:), (v29 - 0xe0));
    r22 = DYMsg(r18, @selector(setEmitterSize:), (v29 - 0xe0));
    r23 = DYMsg(r18, @selector(setEmitterShape:), DYVal(kCAEmitterLayerRectangle));
    r24 = DYMsg(r18, @selector(setEmitterMode:), DYVal(kCAEmitterLayerSurface));
    r25 = DYMsg(r18, @selector(setRenderMode:), DYVal(kCAEmitterLayerAdditive));
    r26 = DYMsg(objc_getClass("CAEmitterCell"), @selector(emitterCell));
    r27 = hook_or_fn_0x46edfc(1, v30, DYVal(kCAEmitterLayerAdditive));
    r28 = DYMsg(r27, @selector(CGImage));
    r29 = DYMsg(r26, @selector(setContents:), r28);
    r30 = DYMsg(r26, @selector(setBirthRate:), r28);
    r31 = DYMsg(r26, @selector(setLifetime:), r28);
    r32 = DYMsg(r26, @selector(setLifetimeRange:), r28);
    r33 = DYMsg(r26, @selector(setVelocity:), r28);
    r34 = DYMsg(r26, @selector(setVelocityRange:), r28);
    r35 = DYMsg(r26, @selector(setEmissionRange:), r28);
    r36 = DYMsg(r26, @selector(setScale:), r28);
    r37 = DYMsg(r26, @selector(setScaleRange:), r28);
    r38 = DYMsg(r26, @selector(setScaleSpeed:), r28);
    r39 = DYMsg(r26, @selector(setAlphaSpeed:), r28);
    r40 = DYMsg(r26, @selector(setSpin:), r28);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r28, v3);
    r42 = DYMsg(r41, @selector(CGColor));
    r43 = DYMsg(r26, @selector(setColor:), r42);
    r44 = DYMsg(objc_getClass("CAEmitterCell"), @selector(emitterCell));
    r45 = hook_or_fn_0x46edfc(0, v30, r42);
    r46 = DYMsg(r45, @selector(CGImage));
    r47 = DYMsg(r44, @selector(setContents:), r46);
    r48 = DYMsg(r44, @selector(setBirthRate:), r46);
    r49 = DYMsg(r44, @selector(setLifetime:), r46);
    r50 = DYMsg(r44, @selector(setLifetimeRange:), r46);
    r51 = DYMsg(r44, @selector(setVelocity:), r46);
    r52 = DYMsg(r44, @selector(setVelocityRange:), r46);
    r53 = DYMsg(r44, @selector(setEmissionRange:), r46);
    r54 = DYMsg(r44, @selector(setScale:), r46);
    r55 = DYMsg(r44, @selector(setScaleRange:), r46);
    r56 = DYMsg(r44, @selector(setAlphaSpeed:), r46);
    r57 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r46, v3);
    r58 = DYMsg(r57, @selector(CGColor));
    r59 = DYMsg(r44, @selector(setColor:), r58);
    r60 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 2);
    r61 = DYMsg(r18, @selector(setEmitterCells:), r60);
    r62 = DYMsg(r17, @selector(layer));
    r63 = DYMsg(r62, @selector(addSublayer:), r18);
    r64 = DYCallSDK(dispatch_time, 0, 0xaba9500, r18, 2);
    r65 = DYCallSDK(dispatch_after, r64, dispatch_main_q, &local_0x180, 2);
    r66 = DYCallSDK(dispatch_time, 0, 0x4190ab00, &local_0x180, 2);
    r67 = DYCallSDK(dispatch_after, r66, dispatch_main_q, &local_0x100, 2);

label_0x46de68: ;

label_0x46df48: ;
    r68 = DYMsg(self, @selector(rowViews));
    r69 = DYMsg(r68, @selector(count));
    if (0 >= r69) goto label_0x46e448;
    r70 = DYMsg(self, @selector(rowViews));
    r71 = DYMsg(r70, @selector(objectAtIndexedSubscript:), 0);
    r72 = DYMsg(r71, @selector(setAlpha:), 0.0);
    if (r2 == 2) goto label_0x46e020;
    if (r2 != 1) goto label_0x46e084;
    r73 = DYMsg(self, @selector(alignRight));
    r74 = DYMsg(r71, @selector(bounds));
    r75 = DYCallSDK(CGRectGetWidth, r74, 0);
    r76 = DYCallSDK(CGAffineTransformMakeTranslation, r75, 0);
    r77 = DYMsg(r71, @selector(setTransform:), &local_0x180);
    r78 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x388, 0, v5, v6, v7, &hook_or_fn_0x46ee74);
    goto label_0x46e438;

label_0x46e020: ;
    r79 = DYCallSDK(CGAffineTransformMakeScale);
    r80 = DYMsg(r71, @selector(setTransform:), &local_0x180);
    r81 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), &local_0x180, &local_0x330, 0, v5, v6);
    goto label_0x46e438;

label_0x46e084: ;
    if (r2 != 3) goto label_0x46e124;
    r82 = DYMsg(self, @selector(alignRight));
    r83 = DYCallSDK(CGAffineTransformMakeScale, r82);
    r84 = DYCallSDK(CGAffineTransformMakeTranslation, r83);
    r85 = DYCallSDK(CGAffineTransformConcat, &local_0x180, &local_0x100);
    r86 = DYMsg(r71, @selector(setTransform:), &local_0x180);
    r87 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x2d8, 0, v5, v6, v7, &hook_or_fn_0x46eebc);
    goto label_0x46e438;

label_0x46e124: ;
    if (r2 == 5) goto label_0x46e218;
    if (r2 != 4) goto label_0x46e394;
    r88 = DYMsg(r71, @selector(frame));
    r89 = DYCallSDK(CGRectGetMidY, r88);
    r90 = DYMsg(self, @selector(alignRight));
    r91 = DYCallSDK(CGAffineTransformMakeScale, r90);
    r92 = DYCallSDK(CGAffineTransformMakeTranslation, r91);
    r93 = DYCallSDK(CGAffineTransformConcat, &local_0x180, &local_0x100);
    r94 = DYMsg(r71, @selector(setTransform:), &local_0x180);
    r95 = DYMsg(self, @selector(rowViews));
    r96 = DYMsg(r95, @selector(count));
    r97 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x280, 0, v5, v6, v7, 0x5c0000);
    goto label_0x46e438;

label_0x46e218: ;
    r98 = DYCallSDK(memcpy, &local_0x100, CATransform3DIdentity, 88);
    r99 = DYMsg(self, @selector(alignRight));
    r100 = DYCallSDK(CATransform3DTranslate, &local_0x100, CATransform3DIdentity, 88);
    r101 = DYCallSDK(memcpy, &local_0x228, &local_0x180, 88);
    r102 = DYCallSDK(memcpy, &local_0x100, &local_0x228, 88);
    r103 = DYMsg(self, @selector(alignRight));
    r104 = DYCallSDK(CATransform3DRotate, &local_0x100, &local_0x228, 88);
    r105 = DYCallSDK(memcpy, &local_0x228, &local_0x180, 88);
    r106 = DYCallSDK(memcpy, &local_0x100, &local_0x228, 88);
    r107 = DYCallSDK(CATransform3DScale, &local_0x100, &local_0x228, 88);
    r108 = DYCallSDK(memcpy, &local_0x228, &local_0x180, 88);
    r109 = DYMsg(r71, @selector(layer));
    r110 = DYCallSDK(memcpy, &local_0x180, &local_0x228, 88);
    r111 = DYMsg(r109, @selector(setTransform:), &local_0x180);
    r112 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0xd8, 0, v5, v6, v7, &hook_or_fn_0x46ef04);
    goto label_0x46e438;
    r113 = DYMsg(self, @selector(alignRight));
    r114 = DYCallSDK(CGAffineTransformMakeScale, r113, &local_0x228, 2, &local_0xd8);
    r115 = DYCallSDK(CGAffineTransformMakeTranslation, r114, &local_0x228, 2, &local_0xd8);
    r116 = DYCallSDK(CGAffineTransformConcat, &local_0x180, &local_0x100, 2, &local_0xd8);
    r117 = DYMsg(r71, @selector(setTransform:), &local_0x180);
    r118 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x80, 0, v5, v6, v7, 0x5c0000);

label_0x46e438: ;
    goto label_0x46df48;
    if (stack_chk_guard != v8) goto label_0x46e45c;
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
    r1 = DYCallSDK(objc_getAssociatedObject, handleRowTap, "dropActID", handleRowTap);
    r2 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r3 = DYMsg(r2, @selector(impactOccurred));
    r4 = DYMsg(self, @selector(boundAweme));
    if (!r4) goto label_0x46e4c8;
    goto label_0x46e4d8;

label_0x46e4c8: ;
    r5 = hook_or_fn_0x3cc308();
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(window));
    r8 = DYMsg(r7, @selector(windowScene));
    if (!r8) goto label_0x46e520;
    goto label_0x46e544;
    r9 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r10 = DYMsg(r9, @selector(windowScene));
    r11 = hook_or_fn_0x4ad11c((v29 - 0x41), (v29 - 0x42));
    r12 = hook_or_fn_0x4412bc(r11, (v29 - 0x42));
    r13 = DYMsg(self, @selector(dismissAnimated));
    r14 = DYCallSDK(dispatch_time, 0, 0x8583b00);
    r15 = DYCallSDK(dispatch_after, r14, dispatch_main_q, &local_0x8);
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
    r1 = DYMsg(self, @selector(isDismissing));
    if ((r1 & 1)) goto label_0x46e65c;
    r2 = DYMsg(self, @selector(setIsDismissing:), 1);
    r3 = hook_or_fn_0x4412bc(r2, 1);
    r4 = hook_or_fn_0x46e82c(r3, 1);
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x0, __global_block_0x46ea58, v4);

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


@end
